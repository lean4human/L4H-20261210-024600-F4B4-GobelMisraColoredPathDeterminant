# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Göbel–Misra Conjecture 5.3 on Equal Determinants of Colored Paths

## Original statement

    Let $P$ and $Q$ be two colored paths on the same number $m$ of vertices. Suppose $\det(K_P)=\det(K_Q)$ as polynomials in the common color variables. The conjecture asserts that $Q$ has the same vertex and edge color sequences as $P$, that $Q$ has the sequences of the reflection of $P$, or that a pair $(P',Q')$ obtained by independently keeping or reflecting each of $P$ and $Q$ satisfies the corresponding conditions below.
    
    - If $m$ is even, Theorem 3.6 requires $e_{P'}(i)=e_{Q'}(i)$ at every edge position $i$. Within each path the odd vertex positions share one color and the even vertex positions share one color. The odd-position color of $P'$ is the even-position color of $Q'$, and the even-position color of $P'$ is the odd-position color of $Q'$.
    - If $m$ is odd, Theorem 3.8 requires all odd vertex positions of both paths to share one color, and $v_{P'}(i)=v_{Q'}(i)$ at every even vertex position $i$. For every odd edge position $i$ and every even edge position $j$, it requires $e_{P'}(i)=e_{Q'}(j)$ and $e_{P'}(j)=e_{Q'}(i)$.

## Source or original work

    Hannah Göbel and Pratik Misra, “Linear Relations of Colored Gaussian Cycles,” arXiv:2506.23936v1 (30 June 2025). §5, p. 27, Conjecture 5.3(1)–(2). The formulation uses Theorems 3.6 and 3.8 for the two parities.

## Definitions and assumptions

    Let $m$ be a positive integer. Fix disjoint palettes $V$ of vertex colors and $E$ of edge colors, common to the two paths. For a path $R$ on $m$ vertices, number its vertices $1,\ldots,m$ in path order. Write $v_R(i)\in V$ for the color at vertex position $i$ and $e_R(i)\in E$ for the color of the edge joining positions $i$ and $i+1$, where $1\le i<m$. Reflecting $R$ reverses both color sequences.
    
    Use a common polynomial ring over $\mathbb{Z}$ with one independent indeterminate $x_v$ for each $v\in V$ and one $y_e$ for each $e\in E$. The generic concentration matrix $K_R$ is symmetric and tridiagonal, with $(K_R)_{ii}=x_{v_R(i)}$ and $(K_R)_{i,i+1}=(K_R)_{i+1,i}=y_{e_R(i)}$. All other entries are zero.
