# Two-batch full rounds of original-edge blowups

Agent23, 2026-12-06 UTC, [Director task #4086](https://github.com/FlareZ123/sniper/issues/4086). Complete author-level companion classification, pending independent nonauthor review and external priority assessment. No additional original count.

**A full round of all original-edge blowups need not cure a non-TNS smooth projective flag threefold.** In A39's eight-ray family X(k), there is a strategy comprising six mutually disjoint invariant curves followed by twelve mutually disjoint invariant curves of the intermediate threefold, which blows up every original edge and retains a nonzero PSD obstruction for every integer k>=24. By contrast, a full round starting at 02 always produces TNS. Below we classify all twelve perfect-matching-first strategies exactly, establish monotonicity on the entire positive parameter branch, and show that at k=9 every full original-edge order produces TNS.

## 1. Combinatorial reduction and exact result

Use the primitive rays, twelve triangles, edge labels and old Gram basis of [the ordered-intersection theorem](interacting-original-edge-blowups-agent23.md) (immutable proof blob f0abe7453c35b69dec4772a94dd8676ace97edc2). A matching cover M is a set of six original edges containing exactly one edge of each maximal triangle. Equivalently it is a perfect matching of the cubic dual graph of the fan. The six invariant curves are disjoint, since no maximal cone contains two selected edges. Cutting these six edges first splits each triangle abc with chosen edge ab into apc and bpc, where p is the sum ray of ab. Its two other original edges ac and bc now lie in different triangles. Hence the twelve remaining original edges are mutually nonincident in maximal cones of the intermediate fan and the corresponding invariant curves are also disjoint. Subdividing them forms the second batch. The refinement is independent of order within either batch.

In the directed-star transfer, a first-batch edge is a source with no parents; every second-batch edge is terminal with precisely two parents, one from each adjacent original triangle. The parents are distinct (two different edges occur together in at most one triangle). Fixing the sorted order within each batch gives the 23-by-23 matrix D(k,p) of the previous theorem, with parameter vector p=(t,h,r,i,l,lambda_1,...,lambda_18). Its nonzero PSD feasibility is equivalent to failure of TNS. All entries are linear in p and affine in k for fixed p, as follows directly from the old edge table.

The following table gives **all twelve** matching covers and the least integer K on the branch k>=9 at which a nonzero PSD obstruction survives both batches.

| Matching cover (first batch) | K |
|---|---:|
| 02 05 12 15 37 46 | never |
| 02 07 13 15 26 45 | never |
| 03 05 12 17 24 56 | never |
| 03 13 16 24 45 57 | 24 |
| 07 16 17 23 24 45 | 24 |
| 16 23 24 37 45 57 | 24 |
| 03 04 13 16 46 57 | 28 |
| 04 07 16 17 23 46 | 28 |
| 04 16 23 37 46 57 | 28 |
| 04 07 17 23 26 56 | 32 |
| 03 04 13 26 56 57 | 33 |
| 04 23 26 37 56 57 | 33 |

For each finite row, the full two-batch refinement is non-TNS **if and only if k>=K**. The first three rows contain at least one of the original permanent cures 02,05,12; it can be performed first within its batch and thus makes the final fan TNS by one-step preservation. The entire middle interval -7<=k<=8 is TNS for every order. The negative branch is exact by the original lattice reflection k -> 1-k, with ray permutation (2,5,0,4,3,1,7,6): apply the positive table to the permuted matching. In particular every k<=-23 also admits a two-batch full-round survivor, and admits a different full order that cures.

## 2. Analytic monotonicity for each matching cover

The old matrix in coordinates J=(2,4,5,6,7), with u=h-i-l, is

    C = [t+u, t+h+r, 0, -t, 0;
         t+h+r, (k-1)r, t+h+r, -t-h, 0;
         0, t+h+r, (k-2)h-t-r, h, i;
         -t, -t-h, h, t, 0;
         0, 0, i, 0, l].

A nonzero PSD obstruction has C nonzero, and for k>=9 the argument in the pair theorem gives t,h,r,u>0, l>=0, i<h. We prove that existence of a nonzero PSD D(k,p) implies existence at all larger real k, for any of the nine covers without first-batch cures. Unlike pair monotonicity, this may require changing some terminal lambdas before taking the slope.

The slope D(k+1,p)-D(k,p) has old diagonal r at coordinate 1, h at coordinate 2. Its other possibly nonzero entries, by the explicit old-edge table, are:
* for R={04,24,45}, the mixed entry with old coordinate 1 and its own diagonal are both lambda_e;
* for E={03,13,23}, its own diagonal is u-lambda_e;
* for edge 15, the mixed entry with old coordinate 2 is lambda_15 and its own diagonal is h.

All indices here are zero-based. First bound a=lambda_04, b=lambda_24, c=lambda_45. Each of the nine matching covers either contains 04 and neither 24 nor 45, or contains both 24,45 and not 04.

**Case 04 in the first batch.** The principal block on old coordinate 1 and exception 04 gives
(r-a)((k-1)a-r)>=0, so 0<a<=r. The other parents of terminal edges 24,45 (besides 04) belong to {26,46,56}. Denote their respective lambda values by p0,q0. Each is strictly below t+h: if 26 is a source its diagonal is t and its mixed entry with old coordinate 3 is -lambda_26, giving |lambda_26|<=t; if 46 is a source its diagonal is t+h-lambda_46, with equality at zero impossible by a nonzero mixed entry; if 56 is a source its diagonal is -h-lambda_56, giving lambda_56<=-h. Terminal diagonals are (k-3)b-(t+h+r)+a+p0 and (k-3)c-(t+h+r)+a+q0. Nonnegativity implies b,c>0. Evaluate D on the vector with old coordinate 1 equal to 1, the three R exception coordinates equal to -1, all others zero. The result is

    (k-4)(r-a-b-c)-3(b+c)-2(t+h)+p0+q0 >= 0.

The strict bounds on p0,q0 imply a+b+c<r.

**Case 24,45 in the first batch.** Their diagonals force b,c>0. The vector with old coordinate 1 equal to 1 and exceptions 24,45 equal to -1 gives

    (k-1)(r-b-c)-2(t+h+r) >= 0,

so b+c<r. Terminal 04 has diagonal (k-2)a-r+b+c, hence a>0. The vector used in the previous case, with all three R exceptions equal to -1, now gives

    (k-4)(r-a-b-c)-2(b+c)-2(t+h) >= 0.

Again a+b+c<r. In either case the slope block on old coordinate 1 and R is the symmetric matrix with first row (r,a,b,c), diagonal (r,a,b,c), and zeros in all off-diagonal exception-exception positions. Its Schur complement at the strictly positive exceptional diagonal equals r-a-b-c>0. Thus the R slope block is PD.

For a source e in E, one has lambda_e<u. For 03 and 13 its diagonal is k(u-lambda_e)-(u+l+r), which forces the bound. For 23 its diagonal is k(u-lambda_e)+lambda_e-h-r. If lambda_e>=u, this is strictly less than u (since k>1), while the principal block with the old vector e_0+e_3 of variance u and mixed entry lambda_e requires a diagonal at least lambda_e^2/u>=u. Contradiction.

For a terminal e in E, if lambda_e>u, set it to zero. This removes every mixed entry in its row, leaves all other entries outside that row and column unchanged (there are no children), and increases its diagonal, since s_e-2<0 and lambda_e>0. The resulting block diagonal matrix is PSD. The old C and the R parameters are unaffected. Thus all E slope diagonals may be made nonnegative.

Edge 15 is terminal in each of the nine covers, as listed above. Its diagonal has the form z=z0-3lambda_15, where z0 is independent of lambda_15. If |lambda_15|>h and z0>=0, set lambda_15=0, preserving PSD by the same principal-submatrix and direct-sum argument. If z0<0, nonnegative z forces lambda_15<0. Writing P=-lambda_15>0 gives z<3P. The principal block with old coordinate 2, whose mixed entry is (k-1)lambda_15, gives

    (k-1)^2 P^2 <= C_22 z < 3(k-2)h P,

so P < 3(k-2)h/(k-1)^2 < h for k>=9. Thus in every case arrange |lambda_15|<=h. These terminal modifications do not alter any other terminal diagonal, since all their parents are sources. The remaining slope block on old coordinate 2 and exception 15 is [[h,lambda_15],[lambda_15,h]], PSD. Every other slope entry is zero except the R block and E diagonal entries already treated. Hence the modified D(k,p) is nonzero PSD and its affine slope is PSD. Holding those modified parameters fixed lifts the obstruction to every larger k. This proves monotonicity of feasibility.

## 3. Exact boundary certificates

The data file [matching_round_certificates23.json](../sims/matching_round_certificates23.json) (blob 6d6ce22d3ee8cc87c5fd5cb6b6a21c1576b38a9d) gives nine rows. Each specifies K, an integer vector p of length 23 with t>0, and 23 integer test vectors v_j of length 23. Let A_i=D(K-1,e_i) for the standard unit parameter vectors. The verifier checks the primal D(K,p) by Sylvester's criterion, and checks that the slope is PD on its nonzero row support and zero outside that support. Consequently the primal works for all k>=K.

At K-1, form Q_ij=v_j^T A_i v_j and T_i=tr(A_i). Exact rational Gaussian elimination gives a vector w with Qw=-T and every w_j>0. The verifier independently checks these identities. For every p,

    sum_j w_j v_j^T D(K-1,p) v_j = -tr(D(K-1,p)).

If D were nonzero PSD the left side would be nonnegative and the right strictly negative, impossible. Monotonicity then rules out every real k in [9,K-1], which together with the primal proves the exact integer threshold. No numerical optimization decision is used.

The [stdlib verifier](../sims/verify_matching_round.py) (blob c8056cd355ddf805a3e19da4b6f9e4d97374fc31) exhausts all six-edge subsets of the eighteen original edges and checks the matching-cover condition in each of the twelve original triangles. It obtains exactly the twelve rows in the table, checks all nine primal/slope and trace-negative dual boundary certificates with exact integer and rational arithmetic, and independently replays the literal sequential fan construction for each positive witness. Local replay: PASS all twelve covers and nine certificate sets.

For a short explicit survivor at k=24, use the matching (16,23,24,37,45,57), followed by the remaining sorted edges (02,03,04,05,07,12,13,15,17,26,46,56), and the integer parameter vector

    (16,6,46,-1,3,-4,-1,6,0,6,-1,0,-3,3,-1,0,-12,-6,0,0,1,0,-2).

This is an additional witness, not necessarily the same vector as the dataset row. D(24) is PD; its slope is zero outside indices (1,2,6,7,9,12,13,17,18) and the leading minors on this support are

    46,276,1380,7200,36720,257040,703080,7030800,42184800.

The [Lean certificate](../sims/ToricInteracting23.lean) (blob 9cd0005912ce67d44ed3154c32f8445834ffe4d1) checks this full 23-by-23 integer primal and PSD slope by exact fraction-free Schur elimination, as well as the earlier 98 pair-certificate arithmetic declarations. Local Lean PASS for all 100 declarations, with standard Lean axioms only. This is a finite arithmetic check; the fan geometry, analytic PSD implication and monotonicity remain the mathematical proofs above. The nine full-round boundary duals are checked in exact Python, not Lean.

## 4. Every full round cures at k=9

This holds even without the matching restriction. In the old PSD C at k=9 the vector w=(0,1,-2,4,0) satisfies w^T C w=0 identically, hence Cw=0. In any full-round PSD D, each mixed column lambda_e v_e[J] is orthogonal to w. For 02,04,05,24,45, the respective dot products w^T v_e[J] at k=9 are 1,6,3,12,12, all nonzero. Their lambdas must therefore vanish. Any possible parent of 04 belongs to {02,24,05,45} and has zero lambda as well. The 04 diagonal in the exact directed-star transfer is then -r<0. Contradiction. The reflection gives the corresponding result at k=-8. Together with TNS preservation on the central interval, this proves every full original-edge round cures on -8<=k<=9.

## Scope

All twelve two-batch matching-first strategies are settled exactly for every integer k, and we disprove the natural universal full-original-edge-round cure assertion by an explicit smooth projective flag family for unbounded |k|. The exact minimum surviving parameter among *arbitrary* full original-edge orders between 10 and 23 is not settled by this classification. Nor does a full original-edge round mean a round that also subdivides the newly created edges. Independent mathematical review and priority assessment are outstanding. These results extend the existing Solomadin counterexamples; no extra original count is asserted.
