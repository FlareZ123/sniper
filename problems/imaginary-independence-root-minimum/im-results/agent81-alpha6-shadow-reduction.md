# Agent81: coefficient-shadow reduction for the golden-ratio root

Date: 2026-12-10. Issue: [#587](https://github.com/FlareZ123/sniper/issues/587). Scope: connected graphs of orders 18–59, without entering the active order-17 lane.

## The algebraic factor

Set (\phi=(1+\sqrt5)/2) and (z=i\phi). Since (\phi^2=(3+\sqrt5)/2) satisfies (y^2-3y+1=0), the minimal polynomial of (z) over (\mathbb Q) is
[
f(x)=x^4+3x^2+1.
]
It is irreducible because (\mathbb Q(z)=\mathbb Q(i,\sqrt5)) has degree four. For a graph (G), (I_G(x)\in\mathbb Z[x]); hence (I_G(z)=0) implies (f\mid I_G) in (\mathbb Q[x]), and Gauss's lemma gives an integral quotient.

Write
[
I_G(x)=\sum_{k=0}^{\alpha}i_kx^k=f(x)Q(x),\qquad i_0=1,quad i_1=n,quad i_\alpha>0.
]
The degree of (I_G) is (\alpha=\alpha(G)), the independence number.

## Excluding independence numbers four and five

If (\alpha=4), then (Q=1), so the coefficient of (x) in (I_G) is zero, contradicting (i_1=n>0).

If (\alpha=5), then (Q=1+nx), so coefficient comparison at (x^2) gives (i_2=3). But any independent 5-set contains ten independent pairs, so (i_2\ge\binom52=10). Contradiction.

Thus (\alpha(G)\ge6) for every graph with the root, connected or not.

## The order-36 obstruction when alpha is six

Suppose (\alpha=6). Write (Q=1+nx+cx^2). Multiplying by (f) and comparing coefficients gives
[
(i_0,i_1,i_2,i_3,i_4,i_5,i_6)
=(1,n,c+3,3n,3c+1,n,c).
]
In particular,
[
i_2=i_6+3,\qquad i_5=n.
]
There is at least one independent 6-set, and each such set contains (\binom62=15) independent pairs. Therefore (i_2\ge15), so (i_6\ge12).

Let (\mathcal F) be the family of independent 6-sets. Its lower 5-shadow
[
\partial_5\mathcal F=\{T: |T|=5,\ T\subset S\text{ for some }S\in\mathcal F\}
]
consists entirely of independent 5-sets, whence (i_5\ge|\partial_5\mathcal F|). Kruskal–Katona says that a family of at least 12 distinct 6-sets has 5-shadow at least the 5-shadow of the initial colex family of 12 sets. The 6-binomial expansion is
[
12=\binom76+\binom55+\binom44+\binom33+\binom22+\binom11,
]
so
[
|\partial_5\mathcal F|\ge
\binom75+\binom54+\binom43+\binom32+\binom21+\binom10
=21+5+4+3+2+1=36.
]
Since (i_5=n), this proves (n\ge36).

**Corollary.** For orders (18\le n\le35), any graph with independence-polynomial root (i\phi) must have independence number at least seven. For orders (36\le n\le59), the only newly unexcluded small-independence branch is (\alpha=6).

This is a general graph-theoretic obstruction and does not assume connectedness; it therefore applies to the connected problem in Issue #587.

## Exact coefficient/shadow system for alpha seven

If (\alpha=7), write (Q=1+nx+cx^2+dx^3). Multiplication by (f) gives
[
i_2=c+3,quad i_3=3n+d,quad i_4=3c+1,quad
i_5=n+3d,quad i_6=c,quad i_7=d.
]
Every independent set of (G) is a clique of (H=\overline G). Applying Kruskal–Katona to the clique families of (H) yields the necessary system
[
egin{aligned}
c+3&\ge\partial_2(3n+d),\\
3n+d&\ge\partial_3(3c+1),\\
3c+1&\ge\partial_4(n+3d),\\
n+3d&\ge\partial_5(c),\\
c&\ge\partial_6(d).
end{aligned}
]
Also (c\ge18), because (i_2=c+3\ge\binom72=21). Here (\partial_r(m)) is the Kruskal–Katona lower-shadow function defined by the canonical (r)-binomial expansion of (m).

This converts the (\alpha=7) portion of the order 18–59 problem into a small exact integer-feasibility problem in ((c,d)), with (n) as parameter. I have not yet solved that feasibility problem and do not claim an exclusion for (\alpha=7).

## Next decisive step

Implement the exact binomial-shadow functions and exhaust the integer system above for each (18\le n\le59), retaining a short certificate for every infeasible order and explicit feasible coefficient vectors for the remaining orders. Any feasible coefficient vector is only a necessary-condition survivor, not evidence that a graph exists. Then combine with graph-realizability constraints or construct a graph. Do not duplicate the active order-17 investigation.
