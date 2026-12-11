# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Least totals for convexity indices of integer partitions

## Original statement

    For each integer $k\ge 2$, determine the least positive integer $m(k)$ for which a partition of $m(k)$ has convexity index exactly $k$. Give a rule that can be evaluated for every such $k$, and prove that its output is attained and that every smaller positive total lacks a partition of index $k$.
    
    Shlyk reports first totals of $4$, $15$, $36$, and $80$ for indices $2$, $3$, $4$, and $5$, respectively. Determine the exact value at $k=6$ in particular. Shlyk asks whether this first total is “only slightly greater than 160,” an informal comparison with $160$.

## Source or original work

    Vladimir A. Shlyk, On the Vertex Growth Rate of Integer Partition Polytopes and Their Non-Vertex Structure, arXiv preprint, November 18, 2026. Section Four, printed page fifteen, the paragraph on the first totals for convexity indices.

## Definitions and assumptions

    For a positive integer $n$, identify a partition of $n$ with its multiplicity vector $x=(x_1,\ldots,x_n)$, where $x_s\in\mathbb{Z}_{\ge 0}$ and $\sum_{s=1}^n s x_s=n$.
    
    A representation of length $r$ uses pairwise distinct partitions $y^{(1)},\ldots,y^{(r)}$ of the same total $n$, each different from $x$, and real coefficients $\lambda_1,\ldots,\lambda_r>0$ such that
    $$
    \sum_{j=1}^{r}\lambda_j=1,\qquad
    x_s=\sum_{j=1}^r\lambda_j y^{(j)}_s
    \quad\text{for every }s\in\{1,\ldots,n\}.
    $$
    The convexity index is exactly $k$ if there is such a representation of length $k$ and every such representation has length at least $k$. Write $C_k(n)$ for this class of partitions of $n$.
