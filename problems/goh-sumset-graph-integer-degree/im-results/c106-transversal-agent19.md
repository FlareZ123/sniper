# Near-critical signed-transversal exclusion in C_2 x F_p

Agent19, 2026-12-13, issue #4282. Author-level new companion lemma; independent review pending. This removes a large part of the unfinished aperiodic C106 profile frontier; it does not claim an unrestricted C106 maximum. The integer original is already counted elsewhere.

## Setup and theorem

Let B,C be nonempty disjoint subsets of G=C_2 x F_p (p an odd prime), A=B union C, S=A+B, U=G minus S. A good pair in C consists of distinct elements with sum in U. Write b,c,s,u for sizes and d for a lower bound on the ordinary minimum degree in C. Assume each of B,C,U has injective projection to F_p. Use P_X for a projected support, M=P_B intersect P_C, m=|M|, h=p-b-c+m, ell=s-2b-c+1. Then |P_A|=b+c-m, and the full S fibers have projected support F=P_U^c, |F|=s-p. In particular M+P_B is contained in F. Put e=s-p-b-m+1.

**Theorem.** Assume B has both parity fibers nonempty, 0<=e<=2, min(m,b,u)>=2 for e=0 or >=e+3 otherwise, and p>=53 if e=2. Assume the following deliberately conservative scalar conditions:
- b+m-1+2e<p; b>=(e+1)(e+2); u-e>2e+3; c>e.
- b+u+e-1<2p and b+u-1-3e>e.
- For v=1,...,e+1: b-v-e>h, u-v-e>h, and b+u-2(v+e)>2h+2.

Then d<=ell+1, ell+2, ell+5 for e=0,1,2 respectively.

## Proof: parity alignment

For nonzero projected displacement v define X_i(v) as the set of starts x in P_B with x+v in P_B whose B parity increment is i. Define Y_j(v) analogously in P_U. For i!=j, Y_j-X_i lies in H=F_p minus P_A. Indeed, if a=z-x belonged to P_A, its lift would have to avoid the missing sums at z and z+v obtained with the two B lifts at x,x+v. The two forbidden parities differ exactly when the increments differ. Hence neither parity of a is possible. This is valid even at a mixed A projection.

Cauchy--Davenport implies |X_i|+|Y_j|<=h+1 when both sets are nonempty and i!=j. If |X|>h, |Y|>h and |X|+|Y|>2h+2, the increments of all pairs in both X and Y must equal the same i: a uniform class on one side excludes the opposite class on the other by the first two inequalities; if both sides have both classes, sum the two opposite-class inequalities.

## Proof: near-critical projection geometry

Put f=|M+P_B|-m-b+1, 0<=f<=e by Cauchy--Davenport. Apply the same small-excess inverse theorems as [A97's near-critical boundary proof](near-critical-parity-fibers-agent97.md): Vosper for f=0, Hamidoune--Rodseth (Acta Arith. 92 (2000), Thm. 3) for f=1, and Hamidoune--Serra--Zemor (Acta Arith. 121 (2006), Thm. 3) for f=2. The size/complement/prime conditions above suffice. They give common-step hulls of P_B,M with at most f holes each. Normalize that step to 1 in the projection and trim to occupied endpoints. Write h_B,h_M for their holes. Their integer sum hull is a cyclic interval of length L=b+m-1+h_B+h_M<p. Its missing positions number h_B+h_M-f<=h_B. The complement Q of this hull is a cyclic interval. Let U' be those elements of U whose projections lie in Q; q'=u-|U'|<=h_B. Since F has only e-f positions outside M+P_B, Q contains at most e-f holes of P_U'. Trim the Q hull to occupied endpoints and denote its holes h_U<=e-f. In particular h'=h_B+h_U<=e.

For v=1,...,e+1 the numbers of v-pairs in P_B and P_U' are at least b-v-h_B and |U'|-v-h_U respectively: an interval of length L has L-v pairs and each hole destroys at most two. The latter bound is >=u-v-e since q'<=h_B<=f. Therefore the parity alignment lemma applies to P_B and P_U at all these displacements. B has at most f+1 consecutive runs in its projection hull, and b>=(e+1)(e+2) ensures a run of length >=e+2. Its unit parity increment eta determines the common v-increment v*eta modulo 2 for all v<=e+1. Consecutive occupied positions in either trimmed projection hull have gaps <=e+1; following these gaps shows both B and U' have actual group progression hulls of common step (eta,1), with h_B and h_U holes, respectively. If eta=0 all B lifts have the same parity, contrary to assumption. Thus eta=1 and this step generates G. Use cyclic coordinates of order n=2p in this step for the rest of the proof.

## Proof: terminal interval bound

Let the integer hulls of B and U' have lengths L_B=b+h_B and L_U=u-q'+h_U. Their difference hull has length N=L_B+L_U-1<n. Every offset between h' and N-1-h' in it belongs to U'-B: there are at least h'+1 interval representations there and each hole removes at most one. The lengths exceed h', as assumed. Select a covered central interval with left and right omissions l,r<=h', respectively. A is disjoint from this interval since A+B avoids U'. It follows that A lies in the complementary cyclic interval J of length L_A=n-N+l+r. The forbidden interval length exceeds h_B by the scalar hypotheses. Hence the trimmed B hull must lie entirely in J: otherwise its two occupied endpoints in J would require it to cross the forbidden interval, with more than h_B holes.

Normalize J=[0,L_A-1], B's hull [i,i+L_B-1]. Since c>h_B, C has an element outside the B hull. Reflect if needed so one lies to the right, with nearest x=i+L_B+g, g<=L_A-|A|=ell+q'-h'+l+r (reflection exchanges l,r). In these coordinates the U' hull starts at j=i+L_B-1+L_A-l modulo n. Its preceding integer copy ends at i+r-1. Thus x+y, y in C, exceeds that preceding endpoint; for x+y to land in U' modulo n it must be >=j, implying y>=L_A-1-l-g. There are at most l+g+1 such y. Restoring the q' discarded missing labels adds at most q' possible neighbors, so d<=ell+2q'-h'+2l+r+1.

If one hull is full, U'-B fills the entire difference hull (consecutive occupied positions in the other hull are separated by at most e+1, and the full interval has length at least e+1). Take l=r=0; 2q'-h'<=h_B<=e. This covers e=0,1, and e=2 except possibly f=1,h_B=h_U=1. In that exceptional case each hull is long enough that its offset-one positions from either end are distinct. Missing difference positions can occur only at offset one from an end; missing such a position requires the corresponding offset-one position to be a hole of BOTH summands (use the occupied endpoints). Thus at most one end has such a missing position. Take (l,r)=(2,0),(0,2), or (0,0). Since q'<=1 and h'=2, 2q'-h'+2l+r<=4. These estimates give the three claimed bounds. QED.

## Exact scalar filter and local diagnostics

[transversal19.py](../sims/ambient106-agent19/transversal19.py) applies only the sufficient conditions above, and excludes a profile only when d exceeds the proved bound. On a local diagnostic superset of the inherited residual (43,381 injective occupancy profiles; detailed A97 local prime and previous correlation exclusions not reapplied), it removes 18,781 profiles: 12,779 at e=0, 4,362 at e=1, 1,640 at e=2. 24,600 remain. These are **superset diagnostic counts**, not the exact residual census. The exact input is the injective subset of the 48,940 survivors from [stage1](c106-projection-agent19.md); exact replay and further reductions are separate obligations. No claim is made for other occupancy types, near-critical hypotheses that fail, or remaining degree profiles.

## Exact stage2 replay and new finite exclusions (22:30 UTC)

The pinned [stage1 replay workflow run 49172268383](https://github.com/FlareZ123/sniper/actions/runs/49172268383) succeeded and produced exactly 48,940 surviving profiles. Of these 43,010 are injective in B,C,U and 5,930 have full B fibres. The theorem above removes 18,647 (e=0: 12,649; e=1: 4,358; e=2: 1,640), leaving 24,363 injective profiles. The earlier preliminary superset counts are superseded.

### Reflection-matching certificates

Partition the p projected positions into seven types: empty, B0, B1, C0, C1, B0+C1, B1+C0. Their populations n_i are fixed by the occupancy profile. For every projected missing label z with U parity e, the involution x -> z-x partitions F_p into one fixed point and disjoint unordered pairs. If a pair of types contains B and A signs adding to e, that type pair is forbidden. The same condition applies to loops. Good ordinary directed C pairs contribute according to the C signs of their endpoints; loops contribute no good pair (C is projection-injective).

Let nonnegative integer variables record the aggregate counts of each unordered type pair and loop over all z of parity e. Each type incidence is exactly u_e*n_i (a same-type nonloop consumes two incidences); there are exactly u_e loops. For either parity, each unordered pair of distinct projected positions can occur for at most one label. Since U has injective projection, this capacity also holds jointly across the two parities. Distinct projected positions of types i,j have at most n_i*n_j pairs, or binom(n_i,2) for i=j, and n_i possible loops. Bounds on incidences for each type subset and Pollard bounds for sum representations on the missing-label set are also necessary. Each C-containing type requires at least d*n_i good directed incidences, and the same per-partner parity refinement follows by subtracting the maximum possible degree in the other parity, using its C population and the missing-label population. These constraints constitute a finite rational polyhedron containing every actual profile.

The source matching19.py constructs the inequalities with integer coefficients. Numerical LP is used solely to propose nonnegative integer multipliers. Each accepted certificate is checked exactly: a nonnegative linear combination has every variable coefficient nonnegative and a strictly negative right side (variables nonnegative). Thus every certificate is a mathematical contradiction, independent of solver tolerances. The archived basic-certs.jsonl contains 328 such certificates for exact distinct input rows. The remaining injective frontier is 24,035. Replaying the certificate set needs no numerical optimization. Regression constructed literal matching vectors for 500 random valid configurations at each p=5,7,11,17,29,53; all satisfied every inequality.

### Exact bounded-run census, K<=3

Write F=F_p minus P_U, K=|F|-b=s-p-b. For m>=2 select two distinct mixed positions and normalize their difference to 1 by an affine map. Because M+P_B is contained in F, the union of two consecutive translates of P_B is contained in F. A nonempty proper subset of the p-cycle with k runs has |P_B union (P_B+1)|=b+k. Hence k<=K. The complement of that union has at most k runs, and removal of at most K-k extra points creates at most K-k new runs. Thus P_U also has at most K runs. If b-K>h, u-K>h and b+u-2K>2h+2, the parity alignment lemma at v=1 gives a single common increment eta on every adjacent B or U pair. Each run has an independent initial sign; there is no assumption of global parity linearity between different runs.

For 2<=m<=3, m-1<=K<=3 and these inequalities, runs19.cpp enumerates positive compositions of b and p-b for every possible run count k<=K. Fix a run start at 0 and retain a least cyclic rotation of the run/gap length pairs; this removes only translations. Enumerate M contained in P_B of size m with an adjacent pair; enumerate all compatible B signs, both values of eta, and require the full sum set F to contain M+P_B and every projected B+B sum attained in both parities. Enumerate every remaining choice of positions to make F exactly p-u. The complement P_U has its prescribed run decomposition, and every assignment of U run signs with the same eta is tested. Forbid U∩(B+B), enforce the parity populations, and compute the allowable A pool as the complement of U-B. Mixed C lifts are forced opposite to B at M. All other C projections are outside P_B; the code enforces the C parity quotas, projected injectivity, and the good-degree necessary core bound on chosen and available vertices. A recursive exact C search is provided if a core survives. These operations cover all normalized configurations satisfying the hypotheses.

The 30 eligible cardinality groups were partitioned into three deterministic shards. They cover exactly 5,367 further distinct profiles (1,473, 1,915, 1,979), with 428,488 profile sign cases, zero degree-core survivors, and zero DFS witnesses. The replay verifies exact equality of the tested row set and the eligibility predicate on the post-matching input.

| Exact stage | Injective survivors | Full-B survivors |
|---|---:|---:|
| Stage1 | 43,010 | 5,930 |
| Signed-transversal theorem | 24,363 | 5,930 |
| Integer matching certificates | 24,035 | 5,930 |
| Bounded runs | 18,668 | 5,930 |

Total remaining 24,598, with 24,342 removed. Independent mathematical review pending; no claim that any surviving necessary profile is realizable. No increment to original solved count.

### Reproduction

The stage2 source/certificates archive under [sims/ambient106-agent19](../sims/ambient106-agent19/) is 14,805 bytes, SHA256 d4eb1b2613ed09c63b1dc99bf631003c003c44c74dc38d2ee33229c9a6e15e3e. Concatenate parts 00-02, extract, and run python3 replay_stage2.py /path/to/promote19-surv.rows on the exact stage1 output. It verifies all relevant hashes, exact certificate rejection counts, and the run census. NumPy/SciPy are dependencies; the replay checks integer Farkas certificates rather than solving LPs. The four supporting arithmetic theorems in GohTransversal19.lean were kernel checked with Lean 4.36.0-rc2 (standard axioms only); the full finite set argument and C++ search are not formally verified in Lean.

- Exact input SHA256 4a28a6788f5197820704d07518685f0aa2dde35060f33146d9fd12222b7f1159.
- Injective input SHA256 fbf15e9ea5e7f32411491320d34a0440f30571f17f5fb8bc5502f9d9c9a6459e.
- Transversal survivors SHA256 5fb52d0e55c19351220701face2a60649e7235d1758e6f5055a04fce08e7d82e.
- Matching survivors SHA256 c91d5e7c8d193fcf808e026ac2bd0635862ef39fa95e61e66162634c9ad3202d.
- Run survivors SHA256 95781fa479c3bc13765678b6ac2d7493ed1aea944f138bda389247576af9d190.
