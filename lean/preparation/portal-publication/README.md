# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.9(a) on bounded orbits of subcritical periodic up-down maps

## Original statement

    For every integer $k\ge 1$ and every set $S$ of positive integers periodic modulo $2^k$, suppose $\pi_C(S)<\log_3 2$ for every closed class $C$ of the residue graph $R_k(S)$. Must every positive-integer orbit of $T_S$ be bounded? In terms of the iterates, the conclusion is
    $$
    \forall x\in\mathbb{Z}_{>0}\ \exists B\in\mathbb{Z}_{\ge 0}\ \forall n\in\mathbb{Z}_{\ge 0},\qquad T_S^n(x)\le B
    $$

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.9(a) under “Typical and periodic sets,” printed and PDF p. 33. Definition 1.1 and the meaning of boundedness are on p. 2. Definition 5.3 specifies the residue graph and chain on p. 21, and Definition 5.8 specifies closed classes and effective up-frequency on p. 23.

## Definitions and assumptions

    Put $M=2^k$ and let $V=\mathbb{Z}/M\mathbb{Z}$. Periodicity means that there is a subset $A\subseteq V$ with $S=\{x\in\mathbb{Z}_{>0}:x\bmod M\in A\}$. For $x\in\mathbb{Z}_{>0}$ define
    $$
    U(x)=\left\lceil\frac{3x}{2}\right\rceil,\qquad D(x)=\left\lceil\frac{x}{2}\right\rceil,\qquad
    T_S(x)=
    \begin{cases}
    U(x), & x\in S,\\
    D(x), & x\notin S.
    \end{cases}
    $$
    Here $T_S^n$ denotes the $n$-fold iterate, with $T_S^0$ the identity.
    
    For $r\in V$, let $\widehat r$ be its representative in $\{1,\ldots,M\}$, so the zero residue is represented by $M$. Write $g(r)=T_S(\widehat r)\bmod M$. The graph $R_k(S)$ has vertex set $V$ and the two edges
    $$
    r\longrightarrow g(r),\qquad r\longrightarrow g(r)+M/2
    $$
    at each vertex $r$, with both destinations interpreted modulo $M$. The residue chain follows each edge with probability $1/2$. Write $P(r,s)$ for its transition probability from $r$ to $s$, equal to zero when there is no edge.
    
    A closed class $C$ is a nonempty subset of $V$. Any two vertices in $C$ must be able to reach one another by directed paths inside the class, and both successors of each vertex of the class must also belong to it. The chain restricted to $C$ has a unique stationary distribution $\mu_C\colon C\to[0,1]$, characterized by
    $$
    \sum_{r\in C}\mu_C(r)=1,\qquad
    \mu_C(s)=\sum_{r\in C}\mu_C(r)P(r,s)\quad(s\in C).
    $$
    The effective up-frequency and the threshold are
    $$
    \pi_C(S)=\sum_{r\in C\cap A}\mu_C(r),\qquad \log_3 2=\frac{\log 2}{\log 3}.
    $$
