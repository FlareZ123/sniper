# Refined overlap bound and exclusion of relative gaps 9--11

Agent 101, 2026-12-15. **Author-level analytic reduction and exact finite certificate.** Independent review pending. This strengthens the rank-four residual reduction, not a resolution of the original weighted-prefix-cardinality problem.

## Statement

Let P be a finite uniquely decipherable bayonet dictionary of words a^i b a^j containing b. Let n_s count exponent sums s=i+j, and let m be its first missing sum. As in A136's [saturated-head lemma](bayonet-diagonal-bound-agent136.md), n_s=1 for 0<=s<m. Fix 0<=L<m, V=m+L. Put A={a<m:(a,0) in P}, B={b<m:(0,b) in P}, T=A+B.

**Theorem 1.** For L=9,10,11, the total number of words with m<=i+j<=V is at most L+3, for EVERY m>L. This is a finite-type theorem, not an absolute-length scan. The companion [certificate](../sims/bayonet_overlap101.py) uses only exact integer/set arithmetic and graph reachability.

Consequently, conditional on the preceding [A121 critical-suffix classification](rank-four-critical-suffix-agent121.md), [A26 relative-gap 5--8 exclusions](relative-hole-charge-agent26.md), and [A121 length-27 exclusion](bayonet-rank4-and-rank6-double-agent121.md), a genuine singleton-b critical rank-four obstruction must have **N-m>=12**, where N=K-3 is the top a-exponent. All three critical profiles have L+4 words in the tail. For m<=L<=11 the inherited finite exclusion applies, since K=m+L+3<=25. The missing-origin and general rank-four cases remain open.

**Theorem 2.** Suppose the first three alternating radix factors of the low axes have sizes d,q,p (each >=2), with 1 on the A axis, and write w0=dq, w=pw0. For m>=w and L<w, the exact strip bound n_m+...+n_(m+L)<=L+1 holds unless the final B cluster is partial. Even then the number of duplicate charge slots is at most

    sum_{j=1}^{p-1} max(0, min(d-1, L+r-x_min-j*w0+1)),

where m=Q+r, Q a multiple of w, the partial B cluster is at Q, 1<=r<=(q-1)d, and x_min=r for r<d and w0 otherwise. In particular for d=2,p<=3 or d=3,p=2 the number is at most two, excluding all singleton-b critical profiles in this range. This extends [A26's two-radix strip](https://github.com/FlareZ123/sniper/commit/a3c608e02ddfb7f04ab86dfbead6e460a35e4827) and [A5's general charge bound](full-product-strip-agent5.md) in a specific third-radix regime. It does not assert the unrestricted cumulative triangle conjecture.

## 1. Charges and a sharper necessary overlap condition

For distinct pairs (i,j),(i',j'), draw a directed edge |i-i'| -> |j-j'|. A nontrivial return to zero gives a literal ambiguity by independently orienting successive pairs so that each right difference cancels the next left difference. Therefore if S denotes the positive integers reachable from 0, any edge with left endpoint in S union {0} must have right endpoint in S. Positive A-A differences lie outside S, and positive B-B differences lie in S (the corresponding axis words are present). The sums in T are unique: two different representations would give different decompositions of b a^(a+b) b. They cover [0,m-1], and every (a,b) with a in A, b in B, a+b<m is mandatory. Here is the elementary induction: for the unique point on a low diagonal decompose its coordinates as (a+u,b+v) using earlier low sums, with a,v in A, b,u in B. Unless u=v=0, compare it to the earlier mandatory (a,b), contradicting the difference cut. Axial points themselves give the new axis entries.

Recall A5's charges. For a tail point with both coordinates in T (class R), write it as (a+u,b+v) and charge c=a+b. This is >=m by comparison with the mandatory low product otherwise, and is <=V. Distinct R points cannot share the same c: uniqueness fixes a,b, giving an incompatible B-B to A-A edge. For X=(H,t) with H not in T and Y=(t,H) with H not in T, we have H>=m, t<=L, since V<2m. Decompose the slack V-H-t=a_s+b_s uniquely in A+B. Charge X to H+b_s and Y to H+a_s. Within either class equality of charges gives an incompatible edge (equivalently, the padded points on the fixed diagonal V coincide).

The X and Y charges also never coincide. Suppose H+b_s=K+a'_s=c for X=(H,x+y), Y=(x'+y',K), where x,x' in A and y,y' in B. The points (a'_s,y) and (x',b_s) are mandatory: their sums are at most V-K and V-H respectively, both <m. Comparison to X puts H-a'_s outside S; comparison to Y puts K-b_s inside S. These differences are equal, a contradiction. Thus every slot in [m,V] receives at most one R point and at most one exterior (X or Y) point.

**Refined jump lemma.** Suppose an X charge c belongs to T, c=a+b, where a in A, b in B. Its high coordinate H=c-b_s is not in T; hence b_s>0, H>=m and b-b_s=H-a>0 belongs to S. Write t=x+y as above. If a+y<m then comparing X to mandatory (a,y) gives left difference b-b_s in S and right difference x outside S, impossible. Therefore y>=m-a. Since V=c+t+a_s>=c+y>=m+b, we have b<=L and a>=m-L. In particular b,b_s,y are small elements of B and c-b_s is unrepresented. The necessary conditions for an X-overlap slot c are

    c=a+b>m,  c<=V,  y in B with y>=m-a and c+y<=V,
    b_s in B, 0<b_s<=c-m,  c-b_s not in T.          (JX)

Swap axes for JY. Write J* for the union. This sharpens A5's jump set, since a positive shift of a gap alone is no longer sufficient. In particular b-b_s cannot belong to B. The count is <=L+1+|J*|. A tail with L+4 points must have at least three distinct doubled charge slots. If there are precisely three possible slots, all three must be doubled AND every slot of [m,V] must be occupied.

## 2. Finite-type reduction at arbitrary m

For m<=2L enumerate every actual low tiling explicitly: starting with A=B={0}, visit s=1,...,m-1. If already represented neither axis can add s. Otherwise one axis must add s, and all new sums must be distinct from previous sums. Reverse the entire dictionary if needed to place 1 in A. This is exactly the recursion tilings(m) in the certificate.

For m>2L we use the elementary mixed-radix structure of an initial unique-sum tiling (also in A26's two-radix proof). Here are details, including the terminal truncation. If d is the first positive B exponent, then A starts with [0,d-1], B with 0,d. Examine successive blocks [kd,(k+1)d-1], stopping at m-1. If the block start is already represented by earlier axis-block starts, the earlier full A block represents all its offsets; no new axis entry is possible. Otherwise exactly one axis must contain the start kd. If it is B, the initial A block represents all the offsets and no new axis entry is possible. If it is A, no nonmultiple kd+u (0<u<d) can belong to B: the sum kd+d would have two representations kd+d=(kd+u)+(d-u). Hence all available offsets must be on A. Earlier blocks cannot give these offsets without giving their block start. This inductively shows B consists of multiples of d and A of full d-blocks, except for the final possible truncation. When B has no positive element the terminal factor is the entire residual interval. Uniqueness and coverage of the starts after dividing by d now permit exactly the same argument with axes exchanged. A positive first exponent of the next opposite axis is the next radix; if there is none, take the residual interval length as terminal radix. Iteration stops at the first product w>L. The preceding product W is <=L and the last factor p satisfies p>=p0=floor(L/W)+1. The finite code enumerates all earlier factors >=2 and this minimal last factor p0. For a terminal truncation the residual length is ceil(m/W), so the construction and the following argument also apply if actual w>=m.

Let U0,V0 be the two alternating digit sets for the actual product w. Their sums form [0,w-1] uniquely, and max U0+max V0=w-1. The actual axes are unions of translates of their respective digit sets at multiples of w, with at most one partial axis block (at Q=floor(m/w)*w if m is not a multiple of w). No two pairs of block starts represent the same sum, by the zero digits and uniqueness. If the last factor is terminal and w>=m, interpret the same assertion as the corresponding digit sets restricted to [0,m-1]. This follows directly by iterating the block construction, with each start carrying the lower digits and only the last block allowed to truncate.

In an X overlap the high a belongs to A. If its digit block is full, write a=Q'+alpha, alpha in A0. The b,b_s in (JX) are <=L<w and are B0 digits, and 0<=alpha+b-b_s<=w-1. Thus c-b_s lies in Q'+A0+B0, a contradiction. Consequently a is in the single partial block of A; analogously Y requires the partial block of B. Only one orientation can overlap, so reverse all pairs when necessary and call the high partial axis U, the other axis Waxis.

There are two cases for that block:
* If the last radix belongs to U, the opposite digits are <W. Write alpha=jW+alpha0. Both c=a+b and H=c-b_s stay in this W-subblock, since alpha0+b<=W-1 and b-b_s>0. Necessarily this is the subblock containing m. Translate the high coordinates by its start, reducing the partial threshold to r=m mod W in [1,W-1]. If r=0 no such overlap is possible.
* Otherwise U's digits are all <W. The partial threshold r=m-Q must satisfy 1<=r<=max U0<W, or its digit block is full. Translate the high coordinates by Q.

In either case, after translation the relevant represented sums come from (U0 intersect [0,r-1])+Waxis0. In particular any overlap must satisfy the relative (JX) using this sumset; extra representations, if present, only remove possibilities. All small exponents <=L and their axis membership are independent of p beyond p0. Indeed p0 W<=L+W<=2L<m, so these lower digits are present in the actual axes, including when actual w>=m. For an overlap candidate, each of b,b_s,u,v,a_s and y appearing above or below is <=L; hence the minimal p0 digit sets suffice. The high alpha is <r<W in either case. The finite family terminal_shapes(L) enumerates these digit sets and ranges of r. This is a relaxation: it ignores distant mandatory products, not any constraint needed to include actual witnesses.

If c=alpha+b is a possible overlap in the normalized model, the R point has coordinates (alpha+u,b+v) with u in Waxis0, v in U0, and r<c+u+v<=r+L. The X point has coordinates (c-b_s,r+L-c-a_s) for the corresponding digits, with high coordinate >=r and unrepresented, low coordinate >=0, and total >r (n_m=0). To test their necessary compatibility use all mandatory high products (alpha',b') with alpha'<r, alpha'+b'<r, translated by the same high-coordinate offset. Use also forced edges |a-a'| -> 0 from lower U digits and 0 -> |b-b'| from lower Waxis digits. These are actual axis edges before the translation. Translating every selected point and high mandatory product by the same amount in its first coordinate preserves their mutual differences. The relative test therefore uses only genuine necessary edges. If at least three distinct charges cannot each support a pair compatible with these edges, then a size L+4 tail is impossible in the entire unbounded type.

## 3. Exact certificate and exceptional full-cover test

The certificate first counts shapes with >=3 candidate slots, and then shapes with >=3 slots each having at least one individually compatible pair, separately for small m and large m. It finally tries all combinations of three doubled slots with distinct points and no return to zero. No floating point, heuristic search, SAT solver, or external data is used. Reachability begins at {0}, adds targets of reachable sources until stable, and rejects if a reachable edge returns to zero. This also rejects a 0->0 edge. It tests all mandatory and pairwise edges relevant to the relaxation; it need not test the converse sufficiency of this relaxation.

| L | Small candidate shapes | Small individually viable | Large candidate shapes | Large individually viable |
|---:|---:|---:|---:|---:|
| 9 | 0 | 0 | 0 | 0 |
| 10 | 3 | 1 | 3 | 1 |
| 11 | 3 | 0 | 3 | 0 |

Only L=10 has triple survivors. The small one has m=17, A=(0,1,2,3,8,9,10,11), B=(0,4,16), J*={24,25,26}. The large one has first factors (4,2,p), p>=2, high partial B, m=Q+1 where Q is a multiple of 8p, and Q>=24 since m>20. In the actual axes, A contains (0,1,2,3,8,9,10,11), B contains (0,4,Q); after reversal, A contains (0,4,Q), B contains (0,1,2,3,8,9,10,11). The interval [Q+1,Q+11] of actual T is exactly its intersection with Q+B (using reversed names). Indeed the partial high block at Q has only its zero digit and the next w-block starts at least Q+16, with unique representations of block starts. No additional overlap slot can occur outside that partial block. All relevant charges are Q+8,Q+9,Q+10.

For the large survivor we use the formal representative Q=1000, m=1001 and the three-element/reversed eight-element axes just displayed. This is NOT a claimed saturated dictionary at length 1001. Its low products and axis edges are mandatory subsets of the actual code. The small slack decompositions up to 10 agree with the actual tiling. For represented slots all crossed decompositions and the lower digits for the offsets are forced by uniqueness. For unrepresented slots both exterior orientations are enumerated. All selected points have either two low coordinates or exactly one high coordinate Q+s, 0<=s<=11, with the other <=11; their edges and edges to mandatory points therefore have difference labels either small integers or Q+t with |t|<=11. For Q>=24 these large labels are positive and distinct from zero. Replacing the formal labels 1000+t by Q+t preserves each edge and 0, even if labels merge. Thus a formal directed return is a genuine return for every Q in the large family. No numerical approximation of Q is made.

For both exceptional shapes there are at most three doubled slots, so a size L+4 tail requires all slots occupied. The three paired-option counts are 2,6,12. For the other eight slots the option counts, sorted, are 1,2,2,4,6,9,10,10. Enumerate the paired triples and then recursively select one point from each remaining slot, requiring distinct points and no directed return. Choose the most constrained remaining slot merely to speed up the exhaustive recursion. Each exceptional shape has 144 compatible paired triples, and NONE extends to a full cover. This establishes Theorem 1.

Reproduction from repo root:

    python3 problems/weighted-prefix-cardinality/sims/bayonet_overlap101.py

Local replay: all assertions PASS, including both exceptional full-cover failures. This verifies the enumerations in a fraction of a second; the arbitrary-m coverage is the analytic reduction in Section 2.

## 4. Third-radix refinement

In Theorem 2 the base digit sets are A0={jw0+v:0<=j<p,0<=v<d}, B0={kd:0<=k<q}. For L<w, an overlap must be in the unique partial block (Section 2). In an X overlap, b,b_s are small B0 digits. Their positive difference belongs to B0, contradicting H not in T, irrespective of how much A is truncated. Therefore X is impossible. A Y overlap must be in a partial B block, say at Q with threshold r; write c=Q+beta+a, beta in B0, beta<r, and a,a_s in A0, with a-a_s>0. If the last digit v of a is >= the last digit v_s of a_s, then a-a_s belongs to A0 and the high coordinate is represented. Otherwise write a=jw0+v, a_s=j_s w0+v_s; j>j_s and 0<=v<=d-2. If beta>=d, then beta-d belongs to the partial B block and the borrowed representation

    H=Q+(beta-d)+(j-j_s)w0+(d+v-v_s)

is in T, also impossible. Thus beta=0. The refined jump lemma (swapped) requires a small x in A0 with x>=r and c+x<=m+L. Its smallest possible value x_min is r if r<d and w0 otherwise (r< w0, since the partial B cluster is actually incomplete). Consequently 1<=j<p, 0<=v<=d-2 and jw0+v<=L+r-x_min, giving exactly the bound in Theorem 2. The inherited A52 reservoir lemmas can use the stronger strip length where the bound is zero; those downstream lemmas are not re-proved here.

## Remaining work

* Extend the exact finite reduction to larger relative gaps, allowing missing slots when more than three overlaps are possible, and exploit the actual critical profiles rather than just the tail total.
* Eliminate the remaining partial-B third-radix cases, or construct counterexamples to a stronger strip bound.
* Independent review of the finite-type reduction and certificate, including the formal-offset argument; no original-problem count change.
