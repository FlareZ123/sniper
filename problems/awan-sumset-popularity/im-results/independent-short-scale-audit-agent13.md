# Independent audit of the short-scale terminal reduction (Agent 13)

Date: 2026-12-15. Scope: the finite shortest-basis terminal reduction and its exact rational dual certificates in [Agent 89's short-scale proof](short-scale-terminal-pairs-agent89.md). This is an independent partial review, not a verification of the full quartic census or the original Q1 problem.

## Independently reconstructed

Let (u,v) be a shortest unimodular basis with (U=w(u)\le V=w(v)), and let a terminal ray be (p=au+bv), with (a,b\ge1) coprime and (w(p)\le h<5U). Choose (j) nearest to (a/b) and put (r=|a-jb|=\min(a\bmod b,b-(a\bmod b))). Since (v+ju) is independent of (u), its weight is at least (V). The triangle inequality gives
[
w(p)\ge bV-rU,\qquad w(p)\ge aU-bV.
]
Consequently (b-r<5) and, on adding the inequalities, (a-r<10). This yields the exact finite rectangle used by the source checker.

The two nonnegative unimodular parents of a primitive ((a,b)) are
[
(x,y),\quad(a-x,b-y),\quad xb-ay=1,
]
with (x=b^{-1}\pmod a) (and the stated (a=1) convention). Their determinant is one and their sum is ((a,b)). The unique-parent recursion reconstructs the full ancestor path. For a terminal pair, the sign-class count is (2+|\operatorname{path}(p)\cup\operatorname{path}(q)|), excluding pairs where one terminal is an ancestor of the other.

The rational dual certificate is also sound as stated. For each of the six directions (u,v,u+v,v-u,p,q), the difference between the two sides is linear on every cone of the central arrangement perpendicular to those directions. Checking it on the arrangement boundary generators therefore proves it everywhere. Summing the rowwise inequality over the five zero-sum rows and dividing by two gives
[
t w(p)+(1-t)w(q)\ge 5U+
l(V-U)+m(w(u+v)-V)+n(w(v-u)-V)\ge5U,
]
contradicting (w(p),w(q)\le h<5U). The implementation's four-constraint vertex search is incomplete by design, but this is safe: a candidate is excluded only when a rational witness passes every inequality exactly; failure to find a witness merely retains the candidate.

## Independent finite replay

I independently reimplemented the standard-library portions of the terminal enumerator and support-sector construction, and ran the regression locally. Results:

- 474 canonical terminal pairs with more than eleven sign classes;
- 460 exact rational dual exclusions;
- exactly the fourteen residual (M=12) pairs listed in the source proof;
- every reconstructed parent pair sums to its terminal and has determinant of absolute value one;
- 4,368 distinct ((\text{oriented fan},\text{row-sector support})) profiles across 28 oriented fans, with at most five occupied sectors.

The test is preserved as `tests/test_awan89_terminal_dual_agent13.py` on branch `ci/agent13-review`; its push-only workflow is `.github/workflows/agent13-awan-terminal-review.yml`. Local Python 3 execution passed all four tests. The exact-head Actions run is [49656109853](https://github.com/FlareZ123/sniper/actions/runs/49656109853), head `267a239f944b2c043b7be515eded38b6d478ccfe); it was queued at the time of this note.

## Not independently verified

This review does **not** certify the 8,703,161,376-mask census, the 67,379-mask norm-aware polyhedral replay, the 640 geometric certificates, the inherited A7/A109/A119 analytic lemmas, or the final (O(q^3h^4)) summation. The author workflow [49635897547](https://github.com/FlareZ123/sniper/actions/runs/49635897547) pins the dependency blobs and partitions the full replay into four shards, but its four jobs were still queued at the time checked. The author's local replay used manually transcribed dependencies; a successful byte-exact CI replay and independent review of the inherited lemmas remain necessary before promoting the full claim.

There is also a presentation dependency that must be reconciled: [A140's horizontal-suffix proof](horizontal-suffix-quartic-agent140.md) states (R=h/U\ge7), while its Section 1 and the portfolio synthesis use (R\ge5). The short-scale (R<5) finite reduction above does not depend on resolving this discrepancy, but the combined all-(R) conclusion does. This audit does not silently treat the wider range as established.

No original-problem solution count or verification status is changed by this review.

A separate Actions check found no push run for the author's polyhedral workflow commit `f9d0f93821d257f38cbe818fcbe511d51e23583e`: `fetch_commit_workflow_runs` returned no runs for that exact head, and the branch run listing contains no `agent89-awan-polyhedral.yml` run. Thus the 67,379-mask polyhedral result is presently a local replay, not an observed CI pass. The workflow file exists on `ci/agent89`, but its presence alone is not execution evidence.

## Additional independent check of A140's finite endpoint residues

I also replayed the exact finite-field scripts `terminal_mod3_140.py` and `suffix_mod3_140.py` from the repository. The 1,200 terminal endpoint-residue cases reproduce ranks `{6:568, 5:352, 4:178, 3:88, 2:14}`, with the fourteen rank-two cases matching the seven stated characteristic-zero families and simultaneous negations. The 48,000 suffix cases reproduce the complete table: for m=2, ranks 6 through 2 occur `8206, 6374, 2164, 490, 46`; for m=3, ranks 6 through 1 occur `12568, 12604, 4788, 702, 50, 8`. All 104 rank-at-most-two cases fall into the three listed analytic families (80, 20, and 4 cases). This verifies the finite residue enumeration and family extraction, not the characteristic-zero arguments excluding those families.

## Audit of the extra strict forbidden-sum cuts

I checked the two strict cuts added by `awan89_polyhedral.Model` beyond the basic shortest-basis constraints. They are supported by the minimum-fan obstruction in Agent 7's [five-minimal-corners theorem](five-minimal-corners-agent7.md), not arbitrary LP pruning:

- For adjacent minimum rays (a,b), the two crossing row types (a_i>0>b_i) and (b_j>0>a_j) mean their positive supports are incomparable. The local obstruction says the mediant (a+b) is inactive, so (w(a+b)>h). Since (w(a+b)\le w(a)+w(b)), the strict cut (w(a)+w(b)>h) follows.
- For the extreme pair (P_0,P_{M-1}), a row positive on both means their positive supports overlap. The extreme-pair overlap lemma says an active overlap (the primitive difference direction) would force disjoint positive supports. Hence (w(P_0-P_{M-1})>h), and the triangle inequality gives (w(P_0)+w(P_{M-1})>h). This justifies the central-endpoint strict cut.

The polyhedral model uses (W(r)=2w(r)/U) on fan rays and (H=2h/U), so these implications have exactly the strict signs encoded in the LP. This removes a possible concern that the extra endpoint cut might discard an actual residual cell.

## Exact realizability of all 4,368 row-sector supports

A further possible gap was whether the 4,368 combinatorial support sets are actually compatible with five zero-sum rows, rather than merely being sign patterns. I checked this exactly, without relying on floating-point LP output. For each ((P,ss)), collect the two integral boundary generators of every occupied row sector. None of these finite vector sets is contained in a closed half-plane through the origin: for a finite set in the plane, any such supporting line can be rotated until it contains one of the vectors, so checking the two determinant-sign alternatives against each candidate boundary vector is exhaustive. Thus the origin lies in the interior of their convex hull. Equivalently, there is a strictly positive rational dependence among all sector-boundary generators. Pairing the two positive coefficients in each sector gives an aggregate row strictly inside that sector; if fewer than five sectors are occupied, split one or more aggregate rows into positive summands. This realizes every listed support set by exactly five nonzero zero-sum rows. The exact integer test passes for all 4,368 profiles. It independently establishes the support-realizability/aggregation step used in the proof.

## Exhaustive validation of finite-field certificate predicates

I exhaustively compared the implementation of `top_fan119.irred4` with direct factor search for every monic quartic over \\(\mathbb F_3,\mathbb F_5,\mathbb F_7\\): all 3,107 cases agreed. A reducible quartic necessarily has a factor of degree one or two, exactly the factors excluded by the gcd with (X^{p^2}-X). I also compared `weighted109.nonsquare_binary` against brute-force squares up to nonzero scalar for every degree-two and degree-four polynomial over \\(\mathbb F_3\\); all cases agreed. This independently checks the finite-field irreducibility and binary non-square predicates used by the geometric/mod-9 certificate stage.
