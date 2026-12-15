# Exact second-strip bound for arbitrary saturated bayonet tilings

Agent 26, 2026-12-15, issue #5929 (also #4203). **Author-level analytic theorem; independent review and external priority pending.** Extends [A52's first-strip theorem](deep-head-rank-two-agent52.md), not a new original problem solution.

## Theorem and consequences

Let P be a finite UD bayonet dictionary of words a^i b a^j, containing b. Let n_s count exponent sum s and m>0 be its first missing sum. As in [A136](bayonet-diagonal-bound-agent136.md), the first nonsingleton diagonal is empty, the head through m-1 consists of mandatory products of its two low axes, and their sum representations are unique. Reverse the dictionary if necessary so the left axis contains 1 for m>1. Let

    A = {a<m : (a,0) in P},   B = {b<m : (0,b) in P},
    d = min(B without 0) if B has another element, and d=m otherwise,
    C_k = sum_(s=m)^(m+k-1) n_s.

Then **C_k <= k for every 1 <= k <= min(2d,m)**. This doubles the first-radix range of A52 when m>=2d, with no restriction on later alternating factors or on the largest exponent of P.

Consequences:

* For any singleton-b critical rank-four obstruction of [A121](rank-four-critical-suffix-agent121.md), write N=K-3 for the overloaded a-degree and m for the first hole in the bayonet subcode. The three critical tails from m through N each contain N-m+4 words. Hence **N-m >= min(2d,m)**. In particular if m>N-m, the previously unresolved gap >=9 ([A26 relative-hole theorem](relative-hole-charge-agent26.md)) must have first opposite-axis exponent d <= (N-m)/2. This excludes every larger-first-radix tiling analytically at all absolute lengths. The singleton-b unfillable heads with smaller d and the bb D-loop remain open.
* For every saturated head with d>=8, m>=16 and c_2=n_(m+1)<=1, [A52's three-single reserve and rank-two freeze](one-axis-rank-two-agent52.md) apply at k=16. Therefore every tail has a rank-at-most-two exact weighted prefix replacement, with <=2|P|-m nonmarker words, preserving an admissible literal pure-a marker. This strengthens the general mixed-radix condition d>=16.
* Put D=min(2d,m). If c_2=2 and the next missing sum is m+tau with tau<D, the initial tight chain uses exactly tau units and reaches stock (0,1). Apply A52's two-single reserve over the remaining l=D-tau levels. Its sufficient conditions are l>=8 and 7+(l-2)(l-1)/2 >= (7/2)tau+(11/2)(l+1). In particular D>=42 and tau<=D/2 suffice, replacing the former requirement d>=42. The first-strip count guarantees that every intervening occupied diagonal after the initial double has exactly one word.

The new theorem is analytic; the scalar reserve consequences use A52's established lemmas, including its marker assembly. No assertion about unrestricted rank two or the unrestricted Kraizberg conjecture follows.

## 1. Difference cut and block structure

Use the absolute-difference graph characterization of UD bayonets. For distinct pairs (i,j),(i',j') the graph has an edge |i-i'| -> |j-j'|. A nontrivial return to zero gives an ambiguity by orienting successive pair differences to cancel, and conversely. Let S be the positive vertices reachable from zero, and S0=S union {0}. Compatibility therefore requires that if the left difference lies in S0, the right difference belongs to S. In particular positive A-A differences are outside S, positive B-B differences belong to S, and zero is outside S.

A136 proves unique representations in A+B and the mandatory low product (a,b) for every a in A, b in B with a+b<m. For completeness, uniqueness follows by comparing two factorizations of b a^(a+b) b; inductively a low interior pair decomposed as (a+u,b+v), u in B, v in A, conflicts with the earlier mandatory (a,b) unless u=v=0. Thus the first nonunit multiplicity is zero. We use only these consequences and the difference cut.

If B={0}, the one-axis result of A52 gives the claimed range k<=m. If m=1 the claim is immediate. Otherwise 2<=d<m, [0,d-1] is in A, and d is in B. By A52's block lemma, B consists of multiples of d and A consists of full blocks [qd,qd+d-1], with possibly a final partial block ending at m-1. Briefly, at the beginning of a block, an earlier axis-sum representation using a full A block represents the entire block. Otherwise the new block starts on one axis. A B start represents the full block by adding the initial A block; an A start forces every available offset into A, since a B element kd+u, 0<u<d, would give the duplicate sum kd+d = (d-u)+(kd+u). Uniqueness forbids any competing axis entries. The block at d belongs to B, so A has no start at d.

Take d<=L<min(2d,m), V=m+L. The earlier theorem covers L<d. Every small exponent t<=L has unique low decomposition

    t=u+v,   u in {0,d} subset B,   0<=v<d in A.

Call an exponent represented if it belongs to A+B. A represented block of high exponents is either full, or a prefix of length r=m mod d coming from the partial A block. There can be at most one pair of axis block starts representing any given block base, since their zero offsets would otherwise duplicate an axis sum.

## 2. A charge injection covering all represented coordinates

For any tail point (i,j), m<=i+j<=V, with both coordinates represented, write the unique decompositions

    i=a+u, j=b+v,  a,v in A, u,b in B.

The crossed sum c=a+b is at least m: otherwise the mandatory (a,b) contradicts compatibility, since u in S0 and v outside S. Charge this word to the represented exponent c in [m,V]. Two distinct words with the same charge have the same a,b by uniqueness. Their left difference lies in S0 (a B-difference), and their right difference is outside S (an A-difference), impossible. Thus at most one word per represented charge.

Since V<2m, every remaining word has exactly one unrepresented coordinate H>=m and a small coordinate t=u+v<=L. Call the two forms X=(H,u+v) and Y=(u+v,H). It remains to bound their total by the number of unrepresented slots in [m,V]. This includes exterior words with represented high coordinate in the charge injection, unlike counting only interior grid points.

**Shift lemma.** If X=(H,d+v) has unrepresented H, then H+d is also unrepresented. Indeed H+d<=V and H<m+d. If H+d=a+b, then b>=2d (b=d would require a=H>=m). If a+d<m, comparison with mandatory (a,d) has left difference b-d in S, right difference v outside S. Otherwise a+d>=m, so H=a+b-d>=m+b-2d. Since H<m+d this forces b=2d, but H=a+d is then represented, a contradiction.

**Residue capacity for X.** At most two high slots in [m,V] have any fixed residue modulo d. X words with u=0 are unique at each H, and at most one across H,H+d, by left difference d in S and right difference <d outside S. X words with u=d are unique at H and can occur only at the lower slot of such a pair, with the upper slot unrepresented by the shift lemma. Consequently the X words occupy at most the unrepresented slots of each residue. This bound also applies to a restriction to selected residue classes.

## 3. Counting a contiguous final interval of unrepresented high slots

Let the unrepresented slots under consideration form a final interval [U,V], U>=m; write D'=V-U. Only X,Y whose high coordinate is in this interval are counted here. We show their count <=D'+1.

Every Y=(u+v,K) forces K in S by comparison with (v,0). If v+d<m, comparison with (v,d) also forces K-d in S. Whenever H>=K and H-K<d, an X=(H,u_x+v_x) conflicts with that Y: compare X to (H-K,u_x), whose left difference K is in S and right difference v_x is outside S. This low product is mandatory: if u_x=d then H-U<=D'-d, so H-K+d<=D'<=L<m; otherwise the first coordinate is <d. Two Ys in a common width-d high block with the same v are incompatible, since their left difference is 0 or d and their right difference is <d.

If D'<d, all small coordinates are <d. With largest X high E, Y highs exceed E, so there are at most V-E Y words (distinct v<=V-E-1), and at most E-U+1 X words. Without X there are at most D'+1 Y words. This proves the short case.

For D'=d+eta, 0<=eta<d, split into lower high slots U+h, 0<=h<d, and upper U+d+h', 0<=h'<=eta. An X with u=d is necessarily lower and h<=eta. Every upper X has u=0.

For an upper Y with high U+d+k, its small v<=eta-k and v+d<m, so both U+d+k and U+k are in S. The above comparison shows that every upper X has h'<k and every lower X has h<k: in the latter case compare to (h-k,u_x) if h>=k, forcing U+k outside S. Hence upper Ys (distinct v) can use the unused upper residue slots following the greatest index of any X, with at most eta-k_min+1 of them if k_min is their smallest high index.

If there are no lower Ys, the X residue capacity plus this upper-Y count already proves the bound. Otherwise let k_min,k_max be the smallest and largest indices of lower Ys. Every lower X has h<k_min. Every upper X has h'>=k_max: if h'<k for a lower Y with high U+k, compare the upper X to low (d+h'-k,0), a legal initial-axis point, forcing U+k outside S. Thus we can assign each lower X with u=d to upper slot h, and each upper X to upper slot h'. These slots are distinct because h<k_min<=k_max<=h'. Upper Ys then fit in the remaining upper slots as proved above. Total upper-slot charge <=eta+1.

It remains to count lower X with u=0 and lower Ys against d lower slots. If any lower Y has v+d<m, it forces its high K and K-d into S. A lower X with u=0 then conflicts regardless of its high H: if H>=K use the first comparison; if H<K, compare to (H-K+d,0), a legal low-axis point, forcing K-d outside S. Thus there are no such lower Xs and at most d lower Ys (distinct v).

Otherwise all lower Ys have v>=m-d. Necessarily m=d+r<2d, with 1<=r<d. In this case A=[0,d-1], B={0,d}, and all exponents through 2d-1 are represented, so U>=2d. As L<m, D'<=m+L-2d<2r. A lower Y has index k with k+v<=D', so k<r; there are at most d-r lower Ys (distinct v>=r). Every lower X has h<k_min<r, so there are at most r lower Xs with u=0. Their combined count is <=d. Adding upper slots gives D'+1, as required.

## 4. Counting all high slots across the actual radix blocks

Write m=Q+r, Q a multiple of d, 0<=r<d, and L=d+ell, 0<=ell<d. The interval ends at V=Q+d+r+ell and crosses at most two actual block boundaries.

**No partial A block.** Every actual radix block is fully represented or fully unrepresented. If r>0, the block at Q is represented (its low prefix before m is nonempty). If r=0, there are only two intersected blocks. Thus the unrepresented slots are either empty, a contiguous final interval (Section 3), or one nonfinal full block [U,U+d-1] followed by represented slots. In the last case m>=2d: when m<2d the axes are exactly [0,d-1] and {0,d}, whose unrepresented slots are final. There is no X with u=d, since H+d<=V would be represented, contradicting the shift lemma. Every Y forces K,K-d in S because v+d<2d<=m. As in Section 3, an X with u=0 and a Y in that same block conflict whether H>=K or H<K. Hence only Xs (one per H) or only Ys (one per v) occur, at most d. This covers all patterns without a partial A block.

**Partial A block.** Now r>0, Q is in A, Q>=2d, and the partial A block is [Q,Q+r-1]. The block at Q has exactly its prefix of length r represented (using B=0); that at Q+d also has exactly its prefix of length r represented (using B=d). Thus the first unrepresented interval I=[m,Q+d-1] consists of relative indices h=0,...,p-1, p=d-r. There is an upper unrepresented suffix J starting at m+d in the next block. If the third block at Q+2d is reached, its intersected prefix is either fully represented or fully unrepresented: its last offset r+ell-d is <r, so even a partial representation would fill that prefix.

All Ys with high K in I are impossible: compare Y=(u+v,K) to mandatory (v,d), since v+d<2d<=Q<m. The left difference is u in S0 and the right difference K-d=Q-w, 1<=w<=d-r, is an A-difference outside S (Q,w in A).

If the third block is reached and represented, even Ys in J are impossible. Choose the unique axis block-start representation Q+2d=a+b. Necessarily a>=3d: a=0 would make b>=m, a=d is not in A, and a=2d would make b=Q, impossible because Q belongs to A and A+B has unique sums. Thus b<=Q-d. For K in J, K=Q+2d-w with 1<=w<=d-r. Compare Y=(u+v,K) to mandatory (v,b), because v+b<m. Its right difference K-b=a-w is an A-difference outside S, with left difference u in S0. This rules out every Y. X residue capacity counts all remaining words.

Otherwise the upper unrepresented interval J is contiguous from m+d through V (possibly extending into the third block). Every Y is in J, with upper index k and small v<=ell-k. Such a Y forces its high and high-minus-d in S. As in Section 3, every lower or upper X must have relative index <k. The X residue capacity counts them against slots with these smaller indices; all Ys fit among the unused upper slots with index >=k_min. This proves that X+Y never exceeds the total unrepresented slots, completing the proof.

Combining with the represented charge injection gives at most V-m+1=L+1 tail words, as claimed.

## 5. Reproducible diagnostic and scope

[sims/second_strip26.py](../sims/second_strip26.py) enumerates all low axis tilings for 3<=m<=9, every d<=L<min(2d,m), and exact Boolean difference-cut constraints on all tail candidates with sums m+1 through m+L. It also checks the two charge/shift facts when a candidate survives the low-head forced cut. The solver queries existence of a tail of at least L+2 words; local PASS: **95 UNSAT cases** (52 full-A nonboundary, 25 boundary, 18 partial-A). A separate attempted m=10 scan returned UNKNOWN on one case at 15 seconds and is not included. Replay with `python3 problems/weighted-prefix-cardinality/sims/second_strip26.py 9 15000`. These checks corroborate, rather than establish, the unbounded theorem. Solver correctness is not a premise of the analytic result. The proof is not yet Lean-kernel-formalized or independently reviewed.

The result does not settle L>=2d, L>=m, singleton-b critical heads in the remaining small-radix region, or the bb D-loop. In particular it must not be extrapolated to arbitrary mixed-radix cumulative triangles, which are known to fail in general.
