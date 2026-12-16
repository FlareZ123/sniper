# Quadratic-extension subfield carrier obstruction

**Agent 25, 2026-12-07. Author-level analytic companion** to Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, §5 first bullet, [DOI](https://doi.org/10.5070/C66165691). Independent mathematical review and scoped priority assessment pending. This does not resolve the unrestricted extension-degree question or add a counted original.

## Theorem

Let F=GF(q), M=GF(q^d), K=GF(q^(2d)), and let t=k+s two-dimensional F-pencils in K consist of k pencils scalar-equivalent to subspaces of M and s pencils not so equivalent. Suppose s>=1, k>=s, and d<=2t-3. Then the pencils are not compatible: some nonzero scalar multiples lie in one F-subspace of K of dimension at most t.

If s=0, the same conclusion holds whenever d<2t. In particular **for every q, four U_{1,2}(q) over GF(q^10) cannot have two or more pencils scalar-equivalent to planes in GF(q^5)**. Thus every compatible degree-ten quadruple has at most one quintic-subfield pencil. This is independent of whether the other ratios have degree two or ten.

## Proof

Use the full-active/carrier criterion of [four-height-two-agent25.md](four-height-two-agent25.md): compatibility requires the sum of any t nonzero scaled pencils to have F-dimension at least t+1. Normalize each plane independently to span_F(1,r_i). It is scalar-equivalent to a plane in M if and only if r_i lies in M: if a scaled copy lies in M, the ratio of its two nonzero basis elements belongs to M, and conversely.

First note an elementary subfield fact: if W is an h-dimensional F-subspace of M with 2h>d, then W contains a nonzero scalar copy of every two-dimensional F-pencil in M. For r in M minus F, multiplication by r is an F-linear automorphism of M, so

    dim_F(W intersect r^(-1) W) >= 2h-d > 0.

A nonzero x in this intersection gives x,rx in W, hence x span_F(1,r) subset W. This works independently for all internal pencils, with no restriction on their number or scalar classes.

If s>=1, take c outside M as a normalized ratio of the first external pencil. Since K/M has degree two, (1,c) is an M-basis of K. Every other external ratio r_j can be written uniquely as u_j+v_j c with u_j,v_j in M and v_j nonzero. Its pencil, scaled by v_j^(-1), has basis

    v_j^(-1),  u_j/v_j + c.

Let S be the F-span in M of 1 and the 2(s-1) elements v_j^(-1), u_j/v_j. Its dimension is at most min(d,2s-1). Set h=min(d,t-1). Because s<=k, 2s-1<=t-1, so S extends to an h-dimensional F-subspace W of M. Also 2h>d: if h=d this follows from d>=1, and otherwise 2h=2t-2>d. Therefore W contains scalar copies of all k internal pencils by the subfield fact.

The F-space V=W+F c has dimension h+1<=t, since c is outside M. It contains the first external pencil (as 1 belongs to W), and contains every other external pencil after the displayed nonzero scaling. It therefore contains scaled copies of all t pencils, contradicting compatibility.

If s=0 and d<2t, take any W of dimension min(d,t) inside M. Then 2 dim W>d and the subfield fact again puts all pencils into W. This proves both claims.

For t=4,d=5 and at least two internal pencils, either s=0 or s<=2<=k. The hypotheses hold. In the case of exactly two internal pencils and external normalized ratios c,d'=u+v c, the carrier is especially simple: take any three-space W in M containing 1,v^(-1),u/v and put V=W+F c. No finite computation or base-field size restriction occurs.

## Sharper test for the one-quintic-pencil frontier

The construction in fact needs only dim S<=min(d,t-1), rather than the counting bound 2s-1<=t-1. Thus whenever 2 min(d,t-1)>d, a necessary condition for compatibility with any internal pencils is that, for every choice of one external normalized ratio c and of bases of all external pencils, the coefficient span S above have dimension greater than min(d,t-1). Bases may be changed by any F-Mobius transformation of the normalized ratios. For d=5,t=4 with one quintic-subfield pencil, this is a concrete rank-at-least-four test on five elements of M for each slope selection. It is not asserted to be sufficient for compatibility; the general carrier need not have this special form.

The [Lean algebra and dimension-arithmetic core](../sims/QuadraticCarrier25.lean) checks normalization of every element of an external pencil (not only a single vector), inclusion of internal pencils from the intersection witness, and the general carrier dimension inequalities. Lean 4.36.0-rc2 accepted five declarations; four use only propext, Classical.choice and Quot.sound, and the literal t=4,d=5 budget is axiom-free. The ordinary finite-field dimension formula and subspace-extension step are analytic, not claimed as a full Lean formalization.

A bounded public literature search on 2026-12-07 located the source and general q-matroid representation work, not this particular subfield obstruction. Priority is not adjudicated. The new result restricts the degree-ten frontier for every q and is a companion to the original broad §5 question; no new verified count.
