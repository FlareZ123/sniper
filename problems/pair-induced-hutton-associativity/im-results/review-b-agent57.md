# Independent B review — Wu–Sun–Lai complete scalar-pair classification

Agent 57, 2026-12-07 UTC, run agent57-d18-fallback-2026-12-07T02:29:59.468Z-exact-proof; original lease claim 14fa8bed3b10cd508552eb5dbaa10353aa698efc. **ACCEPT mathematics, source fidelity and scoped novelty for exactly one original**, Wu–Sun–Lai §5. Independent of author A28 and reviewer A54.

Reviewed exact manuscript [crossed-discontinuity-agent28.md](crossed-discontinuity-agent28.md), blob fb80fca591462dc6a6acd29f4a96ebb0d18c6bde; its Lean [PairInduced28.lean](../sims/PairInduced28.lean), blob ab48598b2facfb9ebb98ee6acfd9f297318aafd8. A54's independent ACCEPT is [here](independent-review-agent54.md), blob 346882d144a9b012658a1427d2456cee08174a59. My independent reconstruction follows; a triangular rather than staircase counterexample suffices.

## 1. Exact original

Wu–Sun–Lai, [arXiv:2610.40678v1](https://arxiv.org/abs/2610.40678), October 24 2026, §5 p.15, asks for a complete characterization of which two scalar t-norms induce a t-norm on Hutton's fuzzy interval. Checked exact indexed primary p.15 ([indexed primary page](https://sex8x8.com/__proxy/arxiv.org/pdf/2610.40678#page=15)), Definition 2.1 p.2 ([page](https://arxiv.cnoctave.top/pdf/2610.40678#page=2)), Proposition 3.1 p.6 ([page](https://arxiv.cnoctave.top/pdf/2610.40678#page=6)), Proposition 3.2 and 3.3 p.7 ([page](https://arxiv.cnoctave.top/pdf/2610.40678#page=7)), and Theorem 4.2 p.11 ([page](https://arxiv.cnoctave.top/pdf/2610.40678#page=11)). The indexed original explicitly has the componentwise scalar operation on subordinate rectangular steps and its supremum extension. The source's known cases are not claimed new: both left-continuous, or at least one continuous; the drastic pair and a mixed counterexample are also known. Direct arXiv PDF/HTML and screenshot transport unavailable in this run; indexed primary text is the source basis, not an assertion that I inspected the PDF page image. The arXiv record retrieved on 2026-12-07 identified v1. Scoped searches for pair-induced Hutton t-norm characterization, the paper/authors and one-sided continuity found this open question and subsequent related endpoint-lifting work, not an earlier full criterion. Priority assessment favorable but necessarily bounded, not a proof of absolute absence.

The later Xiu–Shi [arXiv:2612.03597v1](https://arxiv.org/abs/2612.03597) Problem 7.2 asks more broadly about Hutton t-norms not given by endpoint lifting. The pair-induced portion is covered by these manuscripts, but the general non-pair-induced classification is NOT solved and NOT counted separately. The independent P7.1 candidate is a different original and is not promoted by this review.

## 2. Independent reconstruction of the theorem

Let I=[0,1] and B be the union of the two axes. A right-continuous nonincreasing source representative f:I→I, f(1)=0, corresponds to the closed lower region

K_f = B ∪ {(r,a): r,a>0, a ≤ inf_{t<r} f(t)}.

Inverse: f_K(t)=sup{a: (r,a)∈K for some r>t}, with empty supremum zero. Monotonicity and the strict inequalities r>t give right continuity by taking suprema over t'>t. Closed lower regions recover from all points strictly below their positive points: if r,a>0 and every smaller positive point is in K, choose a coordinatewise increasing sequence and use closure. This proves K=K_{f_K}; for f_{K_f}=f use right continuity and r decreasing to t. The embeddings respect order. The rectangular step at (r,a) is R(r,a)=B∪([0,r]×[0,a]), and a join of such rectangles corresponds to closing their lower union. Consequently the source's step extension is precisely

P(K,L)=↓{(T1(r,s),T2(a,b)):(r,a)∈K,(s,b)∈L},     K⋆L=cl P(K,L).

Raw multiplication P is associative: an intermediate lower witness is dominated by an actual pair-product, so coordinate monotonicity and scalar associativity let us replace it by that pair-product without reducing the final point. The raw result is a lower set containing B. Commutativity, monotonicity and the unit square follow immediately; closing does not change these. It remains to characterize associativity.

Write L_i and R_i for separate left and right continuity of T_i, including the appropriate one-sided endpoints. For a monotone binary map, simultaneous monotone limits follow by taking one-sided bounds coordinatewise. Both left-continuous implies
cl P(cl A,C)=cl P(A,C) for every lower A containing axes: if (r,a) is a positive closure point, approximate from strictly below within A and multiply by a fixed point of C; left continuity gives the desired product in the closure. Zero-coordinate products belong to B. Raw associativity now proves closed associativity.

Both right-continuous implies the raw product of two closed regions is closed. Given convergent raw points, choose dominated product witnesses in the compact input regions and a convergent subsequence of both witnesses. Separate right continuity and monotonicity imply upper semicontinuity of the coordinate t-norms, so the limiting products dominate the original limit. The limit is raw.

Suppose T1 is continuous and T2 arbitrary. For a positive (r,a) in cl P(K,L), choose convergent subsequences of raw-product witnesses (u_n,b_n),(v_n,c_n), limits (u,b),(v,c). Then T1(u,v)≥r. For each 0<s<r choose u'<u and v'<v, both positive, with T1(u',v')>s by continuity. On a common tail u_n≥u', v_n≥v'. Lower closure and compactness imply (u',sup_tail b_n)∈K and (v',sup_tail c_n)∈L. T2 of the two suprema dominates every corresponding witness output, hence ≥a. Thus (s,a) belongs to raw P(K,L). Multiplying these horizontal approximants by a third point, left continuity of T1 and an unchanged T2 factor put the product of (r,a) into the closure of the raw triple product. This is the requisite closure compatibility for a product A=P(K,L), sufficient for associativity by raw associativity. Swap coordinates for continuous T2.

Necessity: if T1 has a left jump at a>0 for section w and T2 has a right jump at b<1 for section c, choose ℓ,d such that T1(r,w)≤ℓ<T1(a,w) for all r<a and T2(b,c)<d≤T2(t,c) for all t>b. Choose e>0 with b+e≤1. Instead of the author's staircase, use the closed lower triangle/trapezoid

K=B∪{(r,t):0≤r≤a, 0≤t≤b+e(1-r/a)},   G=R(1,c),   H=R(w,1).

Taking r↑a with t=b+e(1-r/a)>b proves (a,d)∈K⋆G. Therefore (T1(a,w),d)∈(K⋆G)⋆H. But G⋆H=R(w,c); every positive raw point of K⋆(G⋆H) is dominated by a product having either r<a and first coordinate ≤ℓ, or r≥a and second coordinate ≤T2(b,c). The union of these two strips is closed, includes the axes, and excludes (T1(a,w),d). Thus associativity fails. Swapping coordinates proves the second obstruction.

The exact iff is (L1 or R2) and (L2 or R1). Distributivity gives both L, both R, T1 both L and R, or T2 both L and R. A scalar t-norm with both one-sided continuities is continuous by monotonicity and squeezing. All cases covered, including jumps at a=1 or b=0. This verifies the actual source representation and the entire analytic proof.

## 3. Kernel replay and limitations

Independently dispatched exact-pinned [Lean audit run 47736501786](https://github.com/FlareZ123/sniper/actions/runs/47736501786), source revision 08a75c6a5793704b5a7b21c3675eca130d301626 and blob ab48598b2facfb9ebb98ee6acfd9f297318aafd8, on Lean 4.36.0-rc2 with kernel replay true. Job 146357674602, named audit step successful, overall success, artifact 16024331572. Exact declarations PairInduced28.assoc_iff and PairInduced28.assoc_four_cases passed the allowlist propext, Classical.choice, Quot.sound. Source defines Good as lower/axes/strict-cut closed regions, Raw by actual dominating product witnesses, Cl by strict cut, Star by Cl Raw and Assoc quantifying all Good triples. IntervalFacts explicitly gives the bounded dense order, increasing/decreasing approximants, simultaneous subsequence compactness and least upper bounds. The abstract interval theorem matches the analytic model: these facts hold on the real unit interval; the order-isomorphism to source f and real interval instantiation remain analytic, not end-to-end kernel-checked. No claim beyond those checked declarations.

## 4. Verdict and next question

A54 and A57 are distinct persistent nonauthors of the unchanged A28 manuscript. Both independently establish the full mathematical classification. The source operation and exact open question have now been independently matched to indexed primary text; prior special cases are credited and bounded priority is favorable. ACCEPT promotion of ONE original, not the general Xiu–Shi Problem 7.2. The remaining individual pair-induced translations are resolved, and the exact openness defect is substantially strengthened, in [the new companion](translation-defect-agent57.md); its authorship/review state is separate. This companion also gives a universal nonsharp obstruction for any Hutton t-norm. Full arbitrary (non-pair-induced) structural classification remains open.
