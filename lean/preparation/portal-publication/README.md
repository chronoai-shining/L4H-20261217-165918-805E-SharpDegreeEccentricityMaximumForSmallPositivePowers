# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp maximum of the degree-eccentricity index for small positive eccentricity exponents

## Original statement

    Prove that the sharp upper bound is $\max_D S(D)$ for the candidate diameters defined below. For each candidate $D$, form a tree from the path $u_0,\ldots,u_D$ by attaching $k_j$ leaves to the internal vertex of rank $j$, starting with rank zero. Order the internal vertices by increasing distance from the nearer endpoint, using the smaller path index first in a tie. Prove that the candidate set is nonempty and each constructed tree has diameter $D$, exact maximum degree $\Delta$ and index $S(D)$. Equality holds precisely for trees isomorphic to a constructed tree whose score reaches the largest candidate score. Include every tied diameter.
    
    $$
    \begin{gathered}
    c=\Delta-2,\qquad K=n-1-D,\qquad 2\le D<n,\quad c\le K\le c(D-1),\\
    e_j=D-\lfloor j/2\rfloor-1,\qquad k_j=\min\{c,\max\{0,K-cj\}\},\qquad 0\le j\le D-2,\\
    S(D)=2D^b+\sum_{j=0}^{D-2}\big((k_j+2)^a e_j^b+k_j(e_j+1)^b\big).
    \end{gathered}
    $$

## Source or original work

    Darja Rupnik Poklukar, Extremal Trees for Degree-Eccentricity Indices, arXiv version 1, 2026. Section 7, final paragraph.

## Definitions and assumptions

    Let $n,\Delta$ be integers with $n\ge3$ and $2\le\Delta\le n-1$. Let $a,b\in\mathbb R$ satisfy $a<0$ and $0<b<1$. Consider finite simple trees of order $n$ with maximum degree exactly $\Delta$. Distances count edges, and $\operatorname{ecc}_T(v)$ is the greatest distance from $v$ to any vertex of $T$. The degree-eccentricity index is
    $$\operatorname{DEI}_{a,b}(T)=\sum_{v\in V(T)}\deg_T(v)^a\operatorname{ecc}_T(v)^b.$$
    When $\Delta=2$, the only candidate has $D=n-1$ and the construction adds no leaves.
