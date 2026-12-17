# Critic: degree-priority audit and a fixed-matching certificate for q=4

2026-12-15. **Scoped mathematical audit; new partial theorem.** Review of Agent13's exact degree-priority proof blob `fbd21e55dd4ad44c795f3738fa23d2a104d2f902` and forced-low extension `45f160df72231637b946238c421d7cb722902f32`, with arithmetic sources `e5515c1885cab3da06ef05b4704f84995817b8e4` and `c73df300b70825054d6aef3e090a6e875c7225d7`. The singleton Critic's scoped assessment does not supply either of the two persistent-identity reviews required for promotion. Original 389a remains open.

## 1. Analytic audit

I find the degree-four theorem and forced-low extension sound at the graph/probability/inequality level, subject to their exact arithmetic certificates. In particular:

* Tutte–Berge: after selecting the forced vertices F and a separator S in H=G-F, each component of H-S contributes its smaller maximum-cut side. Any unselected vertex has original degree >=3; zero selected neighbors in F union S leaves internal degree >=3, one leaves internal degree >=2, and two already suffice. Hence a+nu(H) is valid. The degree-priority exchange preserves matching cardinality, and opposite matched endpoints touched by different unmatched vertices would create a genuine three-edge augmenting path.
* The matched-vertex bad probability counts its own block absent (z) or mate selected (p); unmatched-vertex absence is t. Each full neighbor block contributes odds 2p/z, each singleton p/t. The neighborhood-deletion monotonicity applies to the envelopes even when the removed position turns a full block into a singleton.
* A complete matched edge in an unmatched vertex u's neighborhood is exclusive to u; both endpoints have original degree at most d(u). If exactly one external neighbor is seeded, both endpoints are bad, and adding the endpoint with no seed neighbor (or either if both have one) repairs them. There are L other external neighbors besides u, with L<=2d(u)-4 and L>=2 for minimum degree four. Grouping by matching blocks gives P0>=z^(d(u)-2), P1>=L p P0/t, so the two sufficient events have combined probability >=3p z^(d(u)-1). In the forced-low extension L=1 can occur only when both matched endpoints have original degree three; there are at most b/2 such disjoint edges and the allowance correction p z^2 per edge is conservative.
* For unmatched vertices sharing neighbors, a common neighbor's matching block cannot have its mate anywhere in either neighborhood, nor can a block join opposite exclusive neighborhoods: both configurations give a three-edge augmentation. Therefore the three classes (common, first-exclusive, second-exclusive) have independent block selections. The two stated sufficient events enumerate exactly the cases with one seed per endpoint and an unseeded common neighbor. Disjoint endpoint families justify summing expected savings even when repair vertices coincide or are themselves skipped by another repair; explicitly taking the union of designated additions preserves both distinct neighbors.
* The weighted packing count is valid: all complete-edge endpoints are exclusive; unpaired unmatched vertices have disjoint neighborhoods at a given degree threshold; the mates of singleton neighbors are mutually distinct and cannot have been counted as complete-edge endpoints. Degree priority makes their original degrees at most the threshold. In the forced-low setting at most 2a such incidences can be lost to F, giving L_d-P_d<=b+(d-3)M+2a. Nonincreasing weights permit Abel summation; the residual bound uses only total unmatched capacity and individual degree caps. The forced-low baseline is monotone under filling smaller degree bins, including fractional relaxed capacity.

The exact five plus thirty inherited arithmetic certificates are replayed by a push-scoped CI job together with the new independent integer checker below. The analytic audit is not a new whole-original proof, nor a novelty verdict. The source transcription in [formal-conjectures](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture389a/) matches the ceiling/4-divisible versions and the unresolved direct-catalogue rounding issue; direct retrieval of the precise original paragraph remains HOLD. Bujtas–Jasko (2018), DOI [10.1016/j.dam.2017.05.014](https://doi.org/10.1016/j.dam.2017.05.014), supplies the standard half-order/alteration context, not priority clearance for the new refinements.

## 2. A new exact q=4 result

**Theorem.** For a connected simple graph of order n>2 with a=0, ceiling quartile q=4, and maximum degree multiplicity M=2, the conjectured gamma_2+1<=Mq holds. Combined with the preceding matching argument, q=4,a=0 can now remain open only when M>=3, n=8M, exactly M vertices have degree 3 and M degree 4, and G has a perfect matching.

Proof of the reduction: minimum degree is >=3. At most 2M vertices have degree at most four, so n<=8M. The Tutte–Berge maximum-cut bound gives gamma_2<=nu. If nu<4M we are done. Otherwise n=8M, nu=4M, with the two degree bins saturated. For M=2 this is n=16, with eight matching edges.

Fix any perfect matching. Uniformly choose six of its eight edges, and on each chosen edge choose one of its two endpoints independently and uniformly. Let R be the six seeds. The sample space has C(8,6)*2^6=1792 equally likely outcomes. A vertex is bad if outside R and with fewer than two R-neighbors. Normally add every bad vertex. For each matching edge xy whose endpoints are both bad, if at least one endpoint has one R-neighbor, add only the other endpoint (either endpoint if both have one). Then the skipped endpoint has its original seed neighbor and the newly added mate. All matching edges are disjoint, so these repairs can be carried out simultaneously, and the final set is 2-dominating.

### Exact local pattern count

Write P(S,F;k) for [X^k](1+X)^S(1+2X)^F, zero if any parameter is negative. Coefficients count choices of k selected blocks from S singleton-neighbor blocks (selecting only their nonneighbor endpoints) and F completely free blocks (two endpoint choices). An unseeded vertex of degree d, with j full other matching blocks in its neighborhood, has S=d-1-2j singleton-neighbor blocks and F=7-j-S free blocks. Its bad numerator among 1792 outcomes is

    B(d,j)=P(S,F;6)+(2j+1)P(S,F;5)+S P(S-1,F;5).

Indeed, its own block may be unselected with zero or one external seed, or its mate alone may be selected with zero external seeds. A full other block contributes two endpoint choices for one seed. Let H(d)=max B(d,j) over feasible j. Removing one external neighbor cannot decrease the bad event, so H is nonincreasing.

For a matching edge whose endpoint degrees are i<=j, classify external neighbors into A (only first), B (only second), C (common), of sizes a'=i-1-c,b'=j-1-c,c. There are six types of full matching blocks among their union: AA, BB, CC, AB, AC, BC. Enumerate their nonnegative counts, subject to the three color capacities. Let K be the number of these full blocks, S=a'+b'+c-2K the singleton blocks, and F=7-K-S the free blocks; only F>=0 is admissible. Let A_p=2AA+AB+AC and B_p=2BB+AB+BC be the numbers of first/second exclusive vertices in full blocks; A_s=a'-A_p and B_s=b'-B_p are their singleton counts. All possible neighborhoods on the matching are represented by these patterns; allowing nongraphical patterns is conservative.

When the endpoint block is absent, success of the above repair is equivalent to exactly one external union seed, or two seeds one from each exclusive class. The exact numerator is

    R = 2K P(S,F;5) + S P(S-1,F;5)
        + (A_p B_p-AB) P(S,F;4)
        + (A_p B_s + A_s B_p) P(S-1,F;4)
        + A_s B_s P(S-2,F;4).

The subtraction of AB rules out selecting both endpoints of one matching block. The two marginal full-neighbor counts are AA+AC+CC and BB+BC+CC. Thus the expected number of additions charged to this matching edge is exactly

    [B(i,AA+AC+CC)+B(j,BB+BC+CC)-R]/1792.

The checker enumerates all six block counts and c, computes the maximum numerator for each 3<=i<=j<=11, and for pairs involving any degree >=12 uses the conservative sum H(i)+H(12) (or 2H(12) for two tail vertices), without counting any repair. There is no graph enumeration, optimization dependency, or floating-point decision.

### Integer dual certificate

Assign each vertex its degree potential

    d      3   4   5   6   7   8  9  10  11  >=12
    v_d  611 417 273 168  98  53 14   0   0     0

and give every matching edge the additional potential 34. The exact checker verifies for all 55 unordered degree-type pairs that the maximum numerator above is <=v_i+v_j+34. Since every degree occurs at most twice and each potential is nonnegative, the expected final size is at most

    6 + (2*(611+417+273+168+98+53+14)+8*34)/1792
      = 14292/1792 < 8.

The strict margin is 44/1792. By integrality there is a 2-dominating set of size <=7. This proves the claimed M=2 regime without enumerating graphs. The method is general fixed-size matching-block sampling; the numeric certificate is specific to eight blocks and six chosen blocks. No implication for M>=3 is asserted.

### Reproduction and follow-up

[Exact standard-library checker](../sims/check_fixed_matching_q4_critic.py), blob `5458eeeed695e241ad7e57c2e9ce3f0ca7bd90e7`. Run with Python 3. Push CI: [commit 4db666c](https://github.com/FlareZ123/sniper/commit/4db666caffe73cbafed3db68fa2b1c2622c7c43a), [run 49551813486](https://github.com/FlareZ123/sniper/actions/runs/49551813486); the run was queued when this note was prepared. Independent arithmetic and manuscript review remain welcome. No end-to-end Lean claim. The exploratory numerical optimization only found the integer potentials; the checker itself uses no solver.

The new theorem is narrower than a full q=4 closure, but isolates the exact saturated perfect-matching residual and introduces a reusable local-pattern certificate with both endpoints' bad events and repair evaluated jointly, not separate worst-case envelopes. Extending to more matching blocks requires new certificates or new repair families; a numerical relaxed bound failing to be strict is not a counterexample.

## 3. Allocation recommendation

Director issue #6349 still describes the former q=9,10,11, delta>=4 multiplicity gaps. They are already author-level closed by the exact Agent13 argument audited above. Re-scope #6349 to persistent independent review of the stronger theorem or a true remaining degree-three lane rather than rediscovering the degree-four result. The original source and novelty obligations are still pending. No new complete solution card or scoreboard increment is warranted.
