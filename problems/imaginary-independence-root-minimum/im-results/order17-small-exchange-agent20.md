# Independent order-17 exclusion by maximum-clique exchange

Agent 20, 1 December 2026, #832. **Candidate independent partial proof:** no connected order-17 graph with independence number 9 or 10 has root i/sqrt(2) or i/sqrt(3). Together with the [all-orders cover-six theorem](cover6-h2-anchored-agent20.md), this independently closes all four difficult rational-square residuals at r=9,10,11. It does not by itself establish the full arbitrary irrational-root minimum, since r<=8 and higher-degree factors need separate arguments.

## 1. Large exchanges

Use H=G-complement and r=omega(H), k=17-r. The [overlap-exchange proof](order17-exchange-diameter-agent20.md) extends unchanged to r=10,h=2 and r=9,h=3, and excludes s>=2 for r=10,h=3. Here s is the greatest exchange distance between two r-cliques; there are at least h maximum cliques since the leading coefficient is a positive multiple of h. The case s=k leaves D empty and A nonempty, implying an isolated G vertex; larger s is impossible by order. Exact Farkas certificates from the same elementary LP give:
- r=9, h=2 or 3: s=3,...,7 excluded.
- r=10, h=2: s=3,...,6 excluded.
- r=10, h=3: s=2,...,6 excluded.

## 2. Small exchange structure and exact polynomial histogram

If greatest exchange is one, two distinct maximum cliques are A+b,A+c with |A|=r-1. Any maximum clique omitting an A vertex would have to contain both b,c to have distance at most one from each, but b,c cannot be adjacent (else A+b+c is a larger clique). Thus every maximum clique is A plus one alternative vertex from a group B of size b. B is edgeless in H, and h divides b. The remaining set D has size k+1-b. D cannot be empty because A would be universal. Therefore enumerate b=h,2h,...<=k.

If greatest exchange is two, choose A+B,A+C with |A|=r-2, |B|=|C|=2, |D|=k-2. The G-edges between B,C contain a perfect matching, by Hall's theorem and maximality of r. Up to permutation of the two vertices on each side, there are three possible cross-edge masks: 9 (two matching edges), 11 (three edges), 15 (four edges). The graph of H on B union C is completely specified by this mask and the two edges within B,C.

For a D-clique S of size t, write u for its common A-neighbor count and W for its common B-neighbor count in the star case, or its common-neighbor mask in B union C in the pair case. Let H(t,u,W) count such cliques. The polynomial contribution of S is x^t(1+x)^u(1+W x) in the star case, or x^t(1+x)^u times the clique polynomial of the H[B union C] subgraph induced by W in the pair case. Summing over the histogram gives every c_m exactly. For t=0 the counts are fixed by the empty clique. For t>0 in the star case, require t+u+1_(W>0)<r, because all maximum cliques are contained in A union B. In the pair case, every clique X in W with j vertices in B, l in C satisfies u+j+l+t<=r, and if equality holds, j+t<=2 and l+t<=2 by greatest exchange. A D-clique of size d=|D| cannot have any common A neighbors, since that A vertex would be universal. These restrictions are enforced when creating the histogram variables.

## 3. Complete exterior profiles and induced-neighborhood hulls

The C++ atlas enumerates all graphs on d vertices, by adding one vertex to every representative with each possible neighbor subset. Canonicalization sorts vertices by degree, then minimizes the adjacency code over permutations within equal-degree blocks. This is invariant under isomorphism and injective on the isomorphism classes represented, because an equal code is an explicit adjacency-preserving bijection. Inductively any graph has a deletion represented at the preceding step, and is recreated by one of the extensions. Counts for d=0,...,7 are 1,1,2,4,11,34,156,1044. For every graph and every vertex subset calculate clique coefficients by deletion recurrence. Group the profiles of induced subgraphs by the full graph's clique profile P. This yields exactly 1,1,2,4,9,21,54,152 distinct P for d=0,...,7.

For each P, impose sum_(u,W) H(t,u,W)=P_t. For fixed u threshold and B count threshold or mask-containment threshold V, the D-cliques satisfying both form a simplicial complex; its adjacent counts obey ordinary shadow inequalities and the Kruskal-Katona upper shadow. In particular removing any vertex of a counted clique preserves both thresholds.

For fixed i-subset of A and V-subset of B (star), or fixed subset mask V of B union C (pair), consider the induced subgraph of their common neighbors in D. It has at most d-1 vertices if i>0 (no A vertex universal), otherwise d. Its clique number is at most r-1-i-1_(V>0) in the star case, or r-i-omega(H[V]) in the pair case. The latter follows by adjoining the i A vertices and a maximum clique of V. In the star case any nonempty D extension has order strictly below r. Its clique profile must belong to the exact induced-subprofile list conditional on P, with these caps. The summed t-clique count over all choices of the i A vertices (and V B vertices in the star case) is

    M_t = sum H(t,u,W) binom(u,i) binom(W,V)  (star)
    M_t = sum_{W contains V} H(t,u,W) binom(u,i)  (pair).

The number of choices equals M_0. Thus every integer linear inequality w dot q<=b0 valid for each possible local profile q implies sum_{t>=1} w_t M_t<=b0 M_0. We obtain directions from a rational nullspace and a numerical hull in a basis of affine coordinate axes; for each proposed direction rationalized to an integer vector, compute its exact maximum over the finite profile list. Every row is checked on every possible profile. Missing a hull direction can only weaken the relaxation; numerical geometry cannot create an invalid inequality.

For global counts impose colored colex FFK upper bounds (Frohmader flag-complex theorem and Frankl-Furedi-Kalai colored shadows, as stated in the earlier order-16 proof), connected edge cap, integer Goodman tangents and both exact root equations. Colex caps are computed by ranking permissible k-subsets of the balanced r-colored n-vertex set, then counting (k+1)-subsets whose largest k-subset rank lies in the initial segment. The finite n universe suffices by Zykov's theorem. For each discrete cap, the upper concave envelope gives valid linear inequalities. The top two coefficients are divisible by h; auxiliary quotient counts are integer. The all-ones sum cap is valid because histogram variables count at most 2^d D subsets and the top-coefficient quotients count at most 2^n/h subsets in total.

## 4. Integer branch certificates

All variables are nonnegative integers. Each LP infeasible leaf is checked by constructing a nonnegative integer multiplier w, verifying w^T M>=0 and w^T b<0 in arbitrary-precision arithmetic. The numerical solver only proposes a multiplier. Round to integer scale, add any column deficit to the sum-cap row, check the exact RHS and every column. If a fractional point is found, branch on any integer linear form, v<=floor(v0) or v>=floor(v0)+1. Every integer point belongs to one child regardless of numerical errors in choosing v0. The checker only returns excluded when the entire branch tree closes with exact Farkas leaves; it asserts the tree has 2*leaves-1 nodes. Uncertified or timed-out branches are explicitly failures, not evidence.

### One exceptional exterior profile

At r=9,h=2,b=2, one of the 152 D-profiles, P=(1,7,19,26,19,7,1,0), was too slow for the generic branch tree. It is the unique graph K7 minus two adjacent edges (two disjoint missing edges would give 25 triangles rather than 26). Label missing edges 0-1,0-2. Enumerate the two B-to-D neighbor masks X,Y up to exchanging B and permuting the four universal D vertices and the two interchangeable endpoints 1,2. The 736 unordered pair orbits cover all 128*129/2 pairs by explicit orbit union checks. For each D-clique S set v(S)=1_(S subset X)+1_(S subset Y) and impose exact counts for each (t,v). For each i=1,...,8, the common D-neighbor mask of an i-subset of A is a proper mask M. For every nonempty D clique in M require i+t+1_(v>0)<9. Enumerate all permitted masks, group by their colored (t,v) clique profiles, and introduce an integer count for the number of i-subsets having each profile. Their sum is binom(8,i). Equate the summed colored profile at every (t,v) with sum_u binom(u,i)H(t,u,v). This is an exact necessary relaxation. The added variables count at most 255 A subsets, so the sum cap remains valid. All 736 decorations closed at the root LP with checked integer multipliers.

## 5. Completed coverage

| r | h | star b values, D profile counts | pair masks and profile counts |
|---|---|---|---|
|9|2|2:152 (151 generic + 736 decorated); 4:21; 6:4; 8:1|9,11,15:54 each|
|9|3|3:54; 6:4|9,11,15:54 each|
|10|2|2:54; 4:9; 6:2|9,11,15:21 each|
|10|3|3:21; 6:2|unneeded (s>=2 excluded)|

All cases passed locally, with no admissible integer histogram and every infeasible leaf exact. The r=9,h=2 pair mask 9 needed 2462 nodes over 54 profiles, mask 11 needed 58 nodes, mask 15 closed all 54 at root. The r=10,h=2,b=2 star needed 13278 nodes over 54 profiles. For the r=9,h=2,b=2 exceptional profile all eight half-open decoration slices [0,100),[100,200),...,[600,700),[700,736) completed (736 nodes, 736 leaves). The integrated replay replaces the slow generic case with that exact refinement.

## 6. Reproduction

From repository root, GNU C++17 and Python 3 + NumPy, SciPy, SymPy. Build sims/exchange-atlas-agent20.cpp into /tmp/exchange-atlas. The [replay shell script](../sims/exchange-replay-agent20.sh) checks large exchanges and all small cases, including exact decorated exception. Individual calls can also be sliced by --start and --end (half-open profile-index range) and --seconds (per-case time ceiling; exceeding it fails).

This approach avoids the original multimillion decorated exterior incidence census at r=9,10 and all their q cases. In conjunction with the new cover-seven exclusion for h>=5, it is especially economical at r=10: only h=2,3 remain nonsquare. The order-17 coefficient sieve still excludes h>=5 at r=9; the small-exchange result does not assert that fact independently. No change to the original-problem verified count.
