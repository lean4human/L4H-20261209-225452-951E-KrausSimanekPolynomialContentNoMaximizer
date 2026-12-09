# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kraus–Simanek Conjecture 2.1 on non-attainment of Bergman polynomial content

## Original statement

    For every positive integer $N$, there exists an integer $n\ge 3$ such that $\rho_N$ has no maximizer among all simple planar $n$-gons of area $1$. The comparison class includes both convex and nonconvex polygons.

## Source or original work

    Adam Kraus and Brian Simanek, “New Perspectives on Torsional Rigidity and Polynomial Approximations of Z-bar”, arXiv:2309.16450v1 (28 September 2023). §2, Conjecture 2.1 (p. 3). The definition of ρ_N is in §1 (p. 2).

## Definitions and assumptions

    An $n$-gon is the bounded open region enclosed by a simple closed polygonal chain of $n$ sides in $\mathbb C$. Nonadjacent edges are disjoint, adjacent edges meet at their common vertex only, and consecutive triples of vertices are noncollinear. Let $dA$ denote planar Lebesgue measure. For such a region $\Omega$, the square of its Bergman $N$-polynomial content is
    $$
    \rho_N(\Omega)=\inf_{p\in\mathbb C[z],\ \deg p\le N}\int_\Omega |\overline z-p(z)|^2\,dA(z).
    $$
    The infimum includes the zero polynomial.
