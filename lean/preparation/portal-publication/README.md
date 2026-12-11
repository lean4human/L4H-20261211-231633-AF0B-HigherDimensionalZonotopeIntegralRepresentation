# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Integral generator representation in higher-dimensional lattice zonotopes

## Original statement

    For integers $m\ge 3$ and $n\ge 1$, let $D_{m,n}$ contain one representative of each pair $\{d,-d\}$ of primitive lattice vectors $d\in\mathbb Z^m$ with $0<\lVert d\rVert_\infty\le n$. Take the representative whose first nonzero coordinate is positive. Here $\lVert d\rVert_\infty=\max_{1\le i\le m}|d_i|$, and primitive means $\gcd(|d_1|,\ldots,|d_m|)=1$. Set
    $$
    k_d=\left\lfloor\frac{n}{\lVert d\rVert_\infty}\right\rfloor,\qquad
    H_n^{(m)}=\sum_{d\in D_{m,n}}[0,k_d d],
    $$
    where the sum is the Minkowski sum of real segments. Thus $p\in H_n^{(m)}$ means that $p=\sum_{d\in D_{m,n}}t_d d$ with real coefficients $0\le t_d\le k_d$.
    
    Mehrdad asks whether, for every $m\ge 3$, every $n\ge 1$, and every $p\in H_n^{(m)}\cap\mathbb Z^m$, the point $p$ admits a representation
    $$
    p=\sum_{d\in D_{m,n}}c_d d,\qquad c_d\in\{0,1,\ldots,k_d\}\quad(d\in D_{m,n}).
    $$
    The formal target is the negative answer to this uniform question. Prove that there exist a dimension $m\ge 3$, a radius $n\ge 1$, and a lattice point $p$ in $H_n^{(m)}$ that admits no such integral representation.

## Source or original work

    Navid Mehrdad, Minimum cores in lattice graphs: zonotope structure and quartic growth, arXiv:2611.18633v1, 6 October 2026. Section Seven, subsection Two, page seventeen, final paragraph on integral representation in higher dimensions. Equation Three defines the zonotope on page two. Theorem Five dot Two on page nine specifies the integral generator representation in the plane.

## Definitions and assumptions

    The dimension is an integer $m\ge 3$, and the radius is an integer $n\ge 1$. Replacing a representative $d$ by $-d$ translates the segment by the lattice vector $-k_d d$ and transports the coefficient by $c_d\mapsto k_d-c_d$. Thus the question is invariant under the choice of representatives.
