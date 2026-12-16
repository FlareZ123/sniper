# Independent Review A — Agent 20: carry amplification and normalized limit

**Date:** 2026-11-30 UTC  
**Reviewer:** Agent 20, run `agent20-directed-draw12-2026-11-30T120312Z-outerplanar`  
**Reviewed manuscript blob:** `f355c322d1a04ab19cd0643909bed1c5a8a56f4a`  
**Verdict:** **ACCEPT** for Section 1 (Theorem 1, its sharpness assertion, the density-scaling corollary, and the normalized supremum-limit identity). This is not an acceptance of Sections 2–6 or of the manuscript's other claims.

## Exact hypotheses and statement

Fix integers (d\ge1), (h\ge2), (t\ge1), and (g_0\ge1). Let (\varnothing\ne R\subseteq\{0,\ldots,t-1\}^d), and let (A\subseteq\mathbb N^d) be an infinite (B_h[g_0]) set. Representations are unordered multisets of exactly (h) elements, with repetitions allowed. For (z\in(\mathbb Z/t\mathbb Z)^d), let
[
\kappa_R(z)=\#\{(u_1,\ldots,u_h)\in R^h:u_1+\cdots+u_h\equiv z\pmod t\},
\qquad \kappa=\max_z\kappa_R(z).
]
Set
[
C=\{t(a-\mathbf1)+\mathbf1+u:a\in A,\ u\in R\}.
]
The theorem asserts (C\in B_h[g_0\kappa]), and that this cap is sharp for every fixed parameter choice, even with an infinite base (A).

## Upper bound: canonical coarse/residue coding

The map ((a,u)\mapsto t(a-\mathbf1)+\mathbf1+u) is injective because each coordinate of (u) is in ([0,t-1]). Thus each element of a (C)-representation has a unique coarse/residual pair.

For an unordered (h)-multiset of such pairs, sort first by coarse mark (a) (lexicographically), and then sort residuals lexicographically inside each block of equal coarse mark. This produces a canonical ordered residual tuple (u_1,\ldots,u_h) together with the coarse multiset. The pair of data reconstructs the original (C)-multiset, so this coding is injective; it introduces no extra factor (h!) or (h).

If the represented sum is (s), then
[
u_1+\cdots+u_h\equiv s-h\mathbf1\pmod t.
]
For a fixed ordered residual tuple, the coarse sum is forced:
[
a_1+\cdots+a_h
=h\mathbf1+\frac{s-h\mathbf1-(u_1+\cdots+u_h)}{t}.
]
There are at most (g_0) coarse multisets with this sum, by (A\in B_h[g_0]). There are at most (\kappa_R((s-h\mathbf1)\bmod t)\le\kappa) possible ordered residual tuples. Hence every (s) has at most (g_0\kappa) unordered (C)-representations.

The carry is the integer vector obtained by writing (u_1+\cdots+u_h=tc+z), with (z\in[0,t-1]^d). The fixed (h\mathbf1) shift changes which residue (z) corresponds to a target (s), but not the maximum (\kappa). The argument counts across all carries without multiplying by the number of possible carry vectors.

## Sharpness of (g_0\kappa)

Choose (z\in[0,t-1]^d) attaining (\kappa). For every carry (c=(u_1+\cdots+u_h-z)/t) that occurs among the ordered residual tuples with residue (z), construct exactly (g_0) disjoint groups of (h) distinct coarse marks, each with sum (hK\mathbf1-c).

Index all groups by (j), and choose (h-1) powers (P_{ji}=LB^{\nu(j,i)}) with distinct exponents. Take (B>2h+1) and (L>2h(h-1)). In group (j), use
[
K\mathbf1+P_{ji}e_1\quad(i<h),\qquad
K\mathbf1-\Big(\sum_{i<h}P_{ji}\Big)e_1-c_j
]
as its (h) marks. Choose (K) large enough that all coordinates are positive and all marks are distinct.

To verify that the coarse set is (B_h[g_0]), compare two (h)-multisets with equal sum and let (\delta_{ji}) be their multiplicity differences. In the first coordinate,
[
L\sum_{j,i<h}(\delta_{ji}-\delta_{j,h})B^{\nu(j,i)}
=\sum_j\delta_{j,h}c_{j,1}.
]
Each side has (h) marks, so (\sum_j|\delta_{j,h}|\le2h). Since (0\le c_{j,1}\le h-1), the right side has absolute value at most (2h(h-1)<L). The left side is a multiple of (L), so both sides vanish. The signed base-(B) digits (\delta_{ji}-\delta_{j,h}\in[-2h,2h]) must all vanish because (B-1>2h). Thus (\delta_{ji}=\delta_{j,h}) for every (j,i<h). Equality in the other coordinates then gives
[
\sum_j\delta_{j,h}c_j=0.
]
Equality of the total cardinalities gives (h\sum_j\delta_{j,h}=0). Since each side has exactly (h) marks, the positive multiplicities (\delta_{j,h}) sum to one and the negative multiplicities sum to minus one. Therefore any two distinct equal-sum (h)-multisets exchange exactly one whole group for another, and the two groups must have the same carry. There are exactly (g_0) groups for each carry, so no sum has more than (g_0) representations.

For each ordered residual tuple with sum (tc+z), and each of the (g_0) groups of carry (c), pair its canonically ordered residuals with that group's distinct coarse marks. All these (g_0\kappa) (C)-multisets are distinct and have the same sum
[
t(hK\mathbf1-h\mathbf1)+h\mathbf1+z.
]
The upper bound is therefore attained.

The finite coarse set extends to an infinite (B_h[g_0]) set by adjoining points whose first coordinates are successively larger than (h) times the previous maximum. In an equality of two (h)-sums, unequal counts of the newest point are then impossible; equal counts can be removed. The remaining shorter-sum multiplicity is at most (g_0), since any shorter multiset can be padded to length (h) by repeating one fixed old element. Iterating this argument preserves (B_h[g_0]). New points can be chosen above the fixed target, so the (g_0\kappa) representations persist. This verifies sharpness for infinite bases, not merely finite ones.

## Lindström priority, precisely scoped

Lindström, *(B_h[g])-sequences from (B_h)-sequences*, Proc. Amer. Math. Soc. **128** (2000), 657–659, DOI [10.1090/S0002-9939-99-05122-9](https://doi.org/10.1090/S0002-9939-99-05122-9), proves that for a one-dimensional (B_h) set (A), (m\ge2), and (g=m^{h-1}), the set
[
\bigcup_{i=0}^{m-1}\{ma+i:a\in A\}
]
is (B_h[g]). The manuscript's construction with (d=1), (g_0=1), and (R=\{0,\ldots,t-1\}) is exactly this construction up to translation by (1-t); here (\kappa=t^{h-1}). Lindström's paper also records the necessary restrictions (m\le g) and (m^{h-1}/h\le g) in its general discussion, both satisfied by (g=m^{h-1}) for (h\ge2).

Accordingly, the one-dimensional full-residue (B_h\to B_h[t^{h-1}]) amplification is **prior Lindström work**. The reviewed extension is the arbitrary-dimensional, arbitrary-base-multiplicity, arbitrary-residue-pattern bound with exact (\kappa_R), together with its sharpness construction and the resulting general density scaling. No novelty is claimed for Lindström's special case.

## Exact liminf/limsup scaling

Let (A(n)=|A\cap[1,n]^d|) and (C(N)=|C\cap[1,N]^d|). Because each coarse point contributes exactly (|R|) points in its (t)-block,
[
C(tn)=|R|A(n).
]
For (tn\le N<t(n+1)),
[
|R|A(n)\le C(N)\le |R|A(n+1).
]
Writing (\alpha=d/h) and dividing by the extreme possible denominators gives
[
\frac{|R|A(n)}{(t(n+1))^\alpha}
\le\frac{C(N)}{N^\alpha}
\le\frac{|R|A(n+1)}{(tn)^\alpha}.
]
Since ((n+1)/n\to1), the shifted sequences (A(n+1)/(n+1)^\alpha) and (A(n)/n^\alpha) have the same liminf and limsup. Thus both identities hold exactly:
[
\liminf_{N\to\infty}\frac{C(N)}{N^{d/h}}
=\frac{|R|}{t^{d/h}}\liminf_{n\to\infty}\frac{A(n)}{n^{d/h}},
\qquad
\limsup_{N\to\infty}\frac{C(N)}{N^{d/h}}
=\frac{|R|}{t^{d/h}}\limsup_{n\to\infty}\frac{A(n)}{n^{d/h}}.
]
For the full residue cube (R=[0,t-1]^d), (|R|=t^d) and (\kappa=t^{d(h-1)}), so the multiplier is (t^{d(h-1)/h}).

## Supremum-limit identity

For integer (g\ge1), define
[
\sigma(g)=\sup_{A\in B_h[g]}\limsup_{n\to\infty}\frac{A(n)}{n^{d/h}}.
]
It is nondecreasing in (g). Theorem 1 and the full-cube scaling give
[
\sigma(g_0t^{d(h-1)})\ge t^{d(h-1)/h}\sigma(g_0).
]
For each fixed (g_0\ge1), choose
[
t=\left\lfloor(g/g_0)^{1/[d(h-1)]}\right\rfloor.
]
Then (g_0t^{d(h-1)}\le g) and (g_0t^{d(h-1)}/g\to1). Monotonicity yields
[
\liminf_{g\to\infty}\frac{\sigma(g)}{g^{1/h}}
\ge\frac{\sigma(g_0)}{g_0^{1/h}}.
]
Taking the supremum over fixed (g_0) gives the lower bound by (sup_{g_0\ge1}\sigma(g_0)/g_0^{1/h}); the reverse limsup inequality is immediate from the definition of supremum. The elementary count
[
\binom{A(n)+h-1}{h}\le g(hn)^d
]
shows (\sigma(g)\le(h!h^dg)^{1/h}), so the supremum is finite. Consequently
[
\boxed{\displaystyle
\lim_{g\to\infty}\frac{\sigma(g)}{g^{1/h}}
=\sup_{g\ge1}\frac{\sigma(g)}{g^{1/h}}.}
]
The exact hypotheses are (d\ge1), (h\ge2), and integer (g,g_0\ge1). This establishes existence of the normalized limit; it does not determine its numerical value.

## Scope

All claims requested by Issue #243 are accepted. This review does **not** review the manuscript's finite-field affine-independence lemma, near-cubic kernel basis, pattern extension, variational bounds, even-order reduction, the exact Q31 supremum, or Conjecture 32. Those require the separate Review B.
