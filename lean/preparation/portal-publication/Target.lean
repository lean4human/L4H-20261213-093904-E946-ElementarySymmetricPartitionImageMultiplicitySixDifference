import Mathlib

-- The fuel bounds the number of remaining parts. Each choice decreases the weight.
def ballantinePartitionLists : ℕ → ℕ → ℕ → Finset (List ℕ)
  | 0, weight, _ => if weight = 0 then {[]} else ∅
  | fuel + 1, weight, maxPart =>
      if weight = 0 then {[]}
      else
        (Finset.Icc 1 (min weight maxPart)).biUnion fun part =>
          (ballantinePartitionLists fuel (weight - part) part).image (List.cons part)

def ballantinePartitionSet (n : ℕ) : Finset (Multiset ℕ) :=
  (ballantinePartitionLists n n n).image (fun parts => (parts : Multiset ℕ))

-- Each selection of positions contributes one product, including repeated values.
def ballantineProducts : List ℕ → ℕ → List ℕ
  | _, 0 => [1]
  | [], _ + 1 => []
  | part :: parts, k + 1 =>
      ((ballantineProducts parts k).map fun product => part * product) ++
        ballantineProducts parts (k + 1)

-- Multisets identify image partitions by their parts with multiplicities.
def ballantineSymmetricImage (k n : ℕ) : Finset (Multiset ℕ) :=
  ((ballantinePartitionLists n n n).filter (fun parts => k ≤ parts.length)).image
    (fun parts => (ballantineProducts parts k : Multiset ℕ))

def ballantineMultiplicity (part : ℕ) (partitions : Finset (Multiset ℕ)) : ℤ :=
  partitions.sum (fun parts => (Multiset.count part parts : ℤ))

-- The disjoint union contributes the multiplicities from both endpoints.
def ballantineWindowMultiplicity (part : ℕ) (family : ℕ → Finset (Multiset ℕ))
    (n : ℕ) : ℤ :=
  ballantineMultiplicity part (family n) + ballantineMultiplicity part (family (n + 1))

def ballantineForwardDifference : ℕ → (ℕ → ℤ) → ℕ → ℤ
  | 0, values, n => values n
  | order + 1, values, n =>
      ballantineForwardDifference order values (n + 1) -
        ballantineForwardDifference order values n

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 2 ≤ k →
    ballantineForwardDifference (k - 1)
      (ballantineWindowMultiplicity 6 (ballantineSymmetricImage k)) n =
        ballantineMultiplicity 3 (ballantinePartitionSet n) +
          ballantineWindowMultiplicity 6 ballantinePartitionSet n
