# Unrestricted lower bound by range-sensitive tilted rounding (Agent 89, 2026-12-10)

## Statement and status

Let C be the infimum of areas of convex covers for graphs of the unit ball of H^1_0([0,1]), allowing translations, shear, and horizontal/vertical reflection, as in the dossier and [thin-limit reduction](thin-limit-agent98.md). Then **C >= 46/125 = 0.368**. This improves the previously established 29/80 certificate of [Agent 98](improved-global-lower-agent98.md). It is an author-checked computer-assisted companion lower bound for Ognissanti Q5.3, not a solution of its exact-value question; external priority and independent review remain open. No original-problem count change.

The key new lemma uses the diameter of the *joint* vector of rounding errors, not a uniform two-sided enlargement by the greatest individual radius. This permits less expensive subdivision. Both complete thresholds below use horizontal subdivision; the separate vertical-only approach of #4455 is not assumed to be complete.

## 1. Normalization and shift constraints

Suppose a universal compact convex body K has area A<T, where 1/4<T<1/2. Normalize the placement of the fixed piecewise-linear parabola P(t)=(12/7)t(1-t), interpolated at t=j/24, to be P itself. This is possible by composing the permitted motions and shears, which preserve area, convexity and universality. K includes the base [0,1] x {0}. Every graph in the fixed 83-orbit rational pool has zero endpoints and squared H^1 seminorm at most one; the checker recomputes these exact inequalities. Its oriented placements have knots (s_i+t, y_i(t)+(1-t)e_i0+t e_i1). The anchor has s_0=e_00=e_01=0.

Let W be horizontal width and H_K=max_x(U(x)-L(x)), where U,L are upper and lower vertical sections. A placement of the unit-energy centered tent forces H_K>=1/2: its vertex is vertically displaced from its endpoint chord by 1/2, even after the permitted affine transformations. By concavity of thickness, its integral is at least W H_K/2, so W<=4A<4T, and H_K<=2A/W. Every selected graph has unit horizontal span; all shifts, including the anchor, therefore have pairwise difference <=D=4T-1. The extreme upper and lower points, together with the anchor base, form two triangles of disjoint interiors, whence the ordinary vertical span is <=2A<M=2T and every ordinate lies in [-M,M].

There is an affine function ell(x)=alpha*x+beta with U-H_K <= ell <= L on the horizontal support interval, by separation of the hypograph of the concave function U-H_K and the epigraph of the convex function L (or the affine sandwich theorem). At x=0,1, -H_K<=ell(x)<=0, hence |alpha|<=H_K. In coordinates (x,y-ell(x)), the ordinary vertical span of K is exactly H_K.

## 2. New range lemma

At a branch node each s_i belongs to a closed interval [a_i,b_i], including [a_0,b_0]=[0,0]. Write m_i=(a_i+b_i)/2, r=max_i(b_i-a_i)/2. Given any compatible actual shifts, let d_i=m_i-s_i, d_-=min_i d_i and d_+=max_i d_i. Since d_0=0, d_-<=0<=d_+. For distinct i,j,

    d_i-d_j = m_i-m_j+s_j-s_i
              <= m_i-m_j+min(D,b_j-a_i).

Thus d_+-d_-<=R, where

    R=max(0, max_{i != j}[m_i-m_j+min(D,b_j-a_i)]).

Every term is at most (b_i-a_i+b_j-a_j)/2 <=2r; R>=0 by definition. It can be substantially smaller than 2r.

Translate each placed graph by (d_i,alpha*d_i); it now has horizontal shift m_i and still has arbitrary affine endpoint ordinates. All rounded graphs, including the unchanged anchor, belong to

    K'=K+[d_-,d_+]*(1,alpha).

After the determinant-one shear removing ell, Minkowski addition is by a horizontal segment. Every nonempty horizontal section grows by d_+-d_-, except possibly at endpoints of the height interval (which have zero measure); Fubini gives

    area(K')=A+(d_+-d_-)*H_K <= A+R H_K.

The span w of the rounded knot abscissae is at most W+R (the x-width of K'). Also W>=1+max_i a_i-min_i b_i, and W>=1. Therefore

    Wmin=max(1,1+max_i a_i-min_i b_i,w-R),
    H=M/Wmin >= H_K,
    area(K') < T+R H.

Every ordinate of K' is bounded in absolute value by B=M+r H, using |d_i|<=r and |alpha|<=H. This proves both the new area penalty and the new width-dependent bound, without assuming independent extreme rounding errors are simultaneously attainable. The previous uniform rounding argument is recovered by replacing R with 2r.

## 3. Exact LP leaf proof

Let X_0<...<X_(N-1) be the rational rounded knot abscissae. Introduce U_j,L_j at these abscissae and two free endpoint ordinates for each nonanchor graph. Impose U discretely concave, L discretely convex (cross-multiplied slope inequalities), U>=L at both extreme abscissae, and every rounded knot between L and U. Let c.z be the trapezoidal area of thickness at these abscissae. Actual boundary values of K' and actual endpoint ordinates give feasible variables z in [-B,B]^n: by concavity of thickness the trapezoidal area is at most area(K'). In particular c.z<T+RH.

For rows A_i.z<=b_i and integer nonnegative weights w_i, Q=10^10, the following is an exact lower bound on c.z:

    (-sum_i w_i*b_i - B*sum_j |Q*c_j+sum_i w_i*A_ij|)/Q.

Indeed add and subtract sum_i w_i A_i.z, and minimize the remaining linear functional over the box [-B,B]^n. Subtract RH from this lower bound. If the result is >=T then the whole shift branch is impossible. There is no assumption of floating-point LP correctness, exact feasibility, or exact optimality; HiGHS merely proposes nonnegative integer weights.

The row construction is unchanged from midpoint98.py; range_skeleton89.py replaces the analytic constants and rechecks every rational dual. It accepts a literal JSONL stream of weights, or regenerates weights with SciPy/HiGHS and accepts only when the exact inequality passes.

## 4. Branch coverage and complete replay

All intervals and all split points are rational and closed. Intersect each current [a_i,b_i] with [max_j a_j-D,min_j b_j+D], including the fixed anchor; this never excludes a compatible shift. An empty restriction is an impossible branch. The first nonanchor is the antisymmetric zigzag S; its two orientations are exchanged by x -> 1-x, which preserves P, so one suffices. For each further graph addition enumerate all distinct orientations and initialize its shift interval to the same full compatible window. Bisection covers both closed halves. If a body of area <T existed, choose its actual placements and follow some child at every addition/split; an empty or certified terminal branch is impossible. Thus a finite complete tree whose every terminal node is certified proves C>=T.

The old 29/80 complete tree was used **only as a guide to branch choices**. All restrictions, new children, width constants and all leaf inequalities were recomputed at the new T=73/200, not imported from the old threshold. Further bisecting the longest shift intervals first produced the following complete 73/200 tree (no additional graph choices needed):

- 63,094 nodes, 31,799 rational-dual leaves, zero unresolved frontier, maximum depth 48.
- 379 graph-addition nodes, 30,916 bisection nodes (8,105 new bisections beyond the old guide).
- Minimum corrected rational leaf value 679311215030635189/1861125000000000000 = 0.3650003170290202..., strictly greater than 73/200.
- Full standard-library replay of the actual literal dual stream passed all 31,799 leaves. Local literal stream SHA-256 f68374d1387d779deb32f2a15a14c241dce86e0a084b3482dc23fe37971bbd2b. The weights stream is large and not stored in git; the compact fixed tree deterministically specifies every branch, and the LP solver can regenerate weights independently. The stored compressed replacement stream is a lossless encoding of the full tree relative to the old guide, not an instruction to trust old bounds.
- Reconstructed preorder SHA-256 97807b206dff0c45fbc83510ff312833b888ed8bdf39e7acafc8ffeb1a7e6ecd. The checker validates the graph energies, base/delta/tree hashes, tree size, complete stack exhaustion, and every leaf's exact dual.

Reproduce from the problem's sims/lifted_lower98 directory (run without -O):

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python range_skeleton89.py
    python range_skeleton89.py --write-certificate /tmp/range89.jsonl
    python range_skeleton89.py --certificate /tmp/range89.jsonl

For parallel replay, use --part k --parts n for each k=0,...,n-1; the checked leaf subsets are disjoint and exhaustive. Do not mix the original 29/80 verifier and the new 73/200 model, as their area penalties differ.

The same procedure, with T=46/125, gives the stronger complete certificate:

- 169,302 nodes, 84,903 rational-dual leaves, zero unresolved frontier, maximum depth 53; 379 graph-addition nodes, 84,020 bisection nodes (61,209 new bisections beyond the old guide). No additional graph choices beyond the original guide.
- Minimum corrected rational leaf value 110960087358743022244921/301521920000000000000000 = 0.3680000689792073..., strictly greater than 46/125.
- Full standard-library literal-weight replay passed all 84,903 leaves. Literal stream SHA-256 62dd7d3bbc2093de6ab888886799ae0fe773cc075390767a889ef6240a7c610b; reconstructed preorder SHA-256 cac203c74489a2f07389ee504646ec94212e4f9fe9d1f478f4d6d8d3d044ba1e.
- Fixed compressed replacement forest: `global368_range89.json` (bzip2-compressed byte stream; the updated checker accepts both codecs). Run `python range_skeleton89.py global368_range89.json` or use disjoint partitions. The earlier 73/200 fixture remains available.

Earlier independent local literal replays within this run also passed T=363/1000 (48,258 nodes, 24,381 leaves) and 91/250 (53,834 nodes, 27,169 leaves). These are superseded by the new stronger bound.

## 5. Scope

This is an unrestricted lower bound, no width-one or symmetry assumption on K. It does not determine the exact constant. The proof uses the existing thin-limit normalization and A98 graph-pool/LP structure with a new error-range estimate. The geometric reasoning above is analytic; the finite calculation is an exact rational computer-assisted proof, not a full Lean formalization. Independent review, a stronger threshold, and an efficient all-vertical branching certificate remain worthwhile.

Formal scalar supplement: [`ThinRangeVertical89.lean`](../sims/ThinRangeVertical89.lean) checks the joint rounding error inequality in Lean 4.36.0-rc2, with no `sorry`; full geometric and certificate proof remains analytic and exact computational.
