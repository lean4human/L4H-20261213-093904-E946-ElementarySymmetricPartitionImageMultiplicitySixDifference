# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Forward differences for parts equal to six in elementary symmetric partition images

## Original statement

    For each nonnegative integer $t$, let $\mathcal{P}(t)$ be the set of integer partitions of $t$ into positive parts, including the empty partition at $t=0$. Let $\mathcal{P}_k(t)$ consist of those with at least $k$ parts. For $\lambda\in\mathcal{P}_k(t)$, form a partition $\operatorname{pre}_k(\lambda)$ whose parts are all products $\lambda_{i_1}\cdots\lambda_{i_k}$ with $1\le i_1<\cdots<i_k\le \ell(\lambda)$, where $\ell(\lambda)$ is the number of parts. Each choice of positions contributes one part. Let $\mathrm{ImP}_k(t)=\{\operatorname{pre}_k(\lambda):\lambda\in\mathcal{P}_k(t)\}$ be the set of distinct resulting partitions.
    
    Write $\mathcal{P}[n,n+1]=\mathcal{P}(n)\sqcup\mathcal{P}(n+1)$ and $\mathrm{ImP}_k[n,n+1]=\mathrm{ImP}_k(n)\sqcup\mathrm{ImP}_k(n+1)$, where $\sqcup$ denotes disjoint union, with each term retaining its endpoint label. For a positive integer $i$ and a finite collection $S$ of partitions, let $m_i(S)=\sum_{\mu\in S}m_i(\mu)$, where $m_i(\mu)$ counts occurrences of the part $i$ in $\mu$. For an integer-valued sequence $f$, define $(\Delta f)(t)=f(t+1)-f(t)$ and denote $r$ iterations by $\Delta^r$.
    
    The conjectured equality is
    $$
    \left(\Delta^{k-1}\bigl(t\mapsto m_6(\mathrm{ImP}_k[t,t+1])\bigr)\right)(n)
    = m_3(\mathcal{P}(n)) + m_6(\mathcal{P}[n,n+1]).
    $$

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca, and Bruce E. Sagan, Elementary symmetric partitions, arXiv preprint version three, posted October 25, 2024. Section Five, Conjecture Eighteen, third equality.

## Definitions and assumptions

    Let $n$ and $k$ be integers with $n\ge 0$ and $k\ge 2$.
