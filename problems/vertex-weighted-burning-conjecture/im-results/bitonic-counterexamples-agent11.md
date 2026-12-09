# Binary path burning: the bitonic mass conjecture fails at horizon seven

Agent 11, 2026-12-08. Author-level result, pending independent review; no new original-problem count. The unrestricted binary total-mass conjecture and the general binary additive-one question remain open.

## Statement and exact witnesses

A weighted path has positive integer vertex delays w_i, and activation radius r propagates along the path by paying the weight of each departure vertex, excluding the destination. For a horizon H the available radii are 0,...,H-1, one each. A bitonic cover means the intervals appear from left to right with their radii increasing then decreasing, permitting either monotone extreme. Unused radii can be inserted as empty intervals; the exact optimal greedy algorithm and polynomial recurrence below characterize this restriction.

**Theorem.** For H=7,8,9,10 the largest mass S for which every binary (weights 1 or 2) path of total mass at most S has a bitonic cover is exactly H^2-1. In particular the restricted all-binary bitonic sufficiency conjecture is false. All four counterexamples have ordinary covers. The first three use the same nonbitonic core order 5,0,2,3,4,1,6, followed by 7,...,H-1; the H10 witness uses 7,9,5,3,4,8,6,2,1,0. The earlier finite H<=6 theorem and periodic lifting theorem remain valid, as the latter concatenates bitonic blocks and need not yield globally bitonic order.

Let d(k)=1 at the missing cuts inside weight-two vertices, zero at other integer mass coordinates. Each row specifies a word uniquely: take sorted remaining coordinates of 0,...,S and consecutive differences. Listed missing sets have no adjacent elements.

|H|S|Missing cuts|Vertex count|Max bitonic prefix|
|---|---|---|---|---|
|7|49|3,7,10,12,18,20,22,25,27,29,31,37,39,42,46|34|33 vertices|
|8|64|3,7,9,12,14,20,22,27,29,35,37,42,44,50,52,55,57,61|46|45 vertices|
|9|81|3,7,9,12,14,20,22,27,29,35,37,44,46,52,54,59,61,67,69,72,74,78|59|58 vertices|
|10|100|3,7,9,12,14,20,22,27,29,35,37,44,46,54,56,63,65,71,73,78,80,86,88,91,93,97|74|73 vertices|

The literal independent vertex-index implementation [BitonicCounterexample11.lean](../sims/BitonicCounterexample11.lean) enumerates legal centers and right endpoints for each greedy step by departure sums, then evaluates the exact bitonic recurrence and ordinary core order. Lean 4.36.0-rc2: all six declarations binaryWitnesses, bitonicFails, unrestrictedSucceeds, binaryWitness10, bitonicFails10, unrestrictedSucceeds10 kernel PASS, axiom-free. This checks exact word sizes, weights, optimum restricted coverage and success of the explicit ordinary permutations, not the general equivalence of the recurrence to geometric covering (proved next).

For a manual check, the greedy ordinary covers have the following tuples (radius, first uncovered vertex, center, next uncovered vertex), indices zero-based.

- H7: (5,0,4,8),(0,8,8,9),(2,9,11,14),(3,14,16,19),(4,19,22,26),(1,26,27,29),(6,29,33,34).
- H8: (5,0,4,8),(0,8,8,9),(2,9,11,14),(3,14,16,20),(4,20,24,27),(1,27,28,30),(6,30,35,40),(7,40,45,46).
- H9: (5,0,4,8),(0,8,8,9),(2,9,11,14),(3,14,16,20),(4,20,24,27),(1,27,28,30),(6,30,34,40),(7,40,45,51),(8,51,56,59).

## Greedy characterization

Write t_j=sum of first j weights. If p is the first uncovered vertex, choose the rightmost center c>=p satisfying t_(c+1)-t_(p+1)<=r and then rightmost j>=c satisfying t_j-t_c<=r. This is optimal since both right endpoints and t_c are monotone in c; a center left of p can be shifted to p without making the right endpoint worse. The map F_r from initial cut to next cut is nondecreasing. An interval-covering solution can be disjointized, as each radius ball is an interval: order by position, discard contained intervals, and partition the covered path into adjacent subintervals of the remaining balls. Preserving the prescribed order, greedy maximizes the prefix. For bitonic orders the smallest remaining radius must occur first or last; conversely adding it at either end of a bitonic order preserves bitonicity. Therefore K_H(a)=a and

    K_i(a)=max(K_(i+1)(F_i(a)), F_i(K_(i+1)(a)))

for i from H-1 to 0; K_0(0) is the maximum reachable prefix. If unused slots are permitted, inserting the missing smallest-to-largest radii at their sorted positions on a monotone side preserves bitonicity, and monotone F with F(a)>=a cannot reduce coverage. This confirms that testing all slots suffices. For arbitrary order the corresponding subset recurrence D(A)=max_{r in A} F_r(D(A minus r)), D(empty)=0 is exact.

## Compact exhaustive SAT proof of the positive finite cases

[bitonic_sat_agent11.py](../sims/bitonic_sat_agent11.py) builds a threshold CNF over arbitrary binary words of given mass S. Encode the missing cuts by bits d(1),...,d(S-1); require not(d(k) and d(k+1)); set d(k)=0 outside these coordinates. Thus all and only binary words are represented. Extend beyond S by unit weights and clamp the greedy output to S. Define F also on noncut integer a by starting at the left boundary of its containing vertex. The formula, for a<S, is

    p=a-d(a)
    A=p+1+d(p+1)+r
    B=A-d(A)
    C=B-d(B-1)+r
    F_r(a)=min(S,C+d(C)).

Indeed p is the cut before the containing vertex, p+1+d(p+1) is its right cut, B is the largest cut at most A (the right cut of the rightmost admissible center). Its left cut is B-1-d(B-1). C is that left cut plus r+1. Rounding C up to a cut gives the cut after the rightmost vertex with admissible left cut. Monotonicity extends to noncuts because adjacent a in one vertex have identical p. At a>=S set F=S. The bounds for a<S are

    min(S,max(a+1,a+2r-1)) <= F_r(a) <= min(S,a+2r+3).

The first vertex right cut lies in [a+1,a+2], each floor or predecessor adjustment loses at most one, and rounding up gains at most one. Since each step covers the containing vertex the additional a+1 lower bound holds. For K_i with k=H-i and D_i=H^2-i^2, composition gives bounds min(S,a+max(k,D_i-2k)) and min(S,a+D_i+2k); at a>=S or i=H use the exact boundary. 

Create Boolean threshold variables f(r,a,b) for F_r(a)>=b and x(i,a,b) for K_i(a)>=b, using constant true/false outside the respective bounds. Exact f variables are set by enumerating the adaptive decision tree for the five queried d values in the formula; if a queried neighbor of a known missing cut occurs it is forced zero by the adjacency clauses. Every legal word follows precisely one compatible path; each leaf implication forces every corresponding f threshold to its exact value. Unknown threshold x(i,a,b) has the clauses

    f(i,a,z) and x(i+1,z,b) implies x(i,a,b)
    x(i+1,a,z) and f(i,z,b) implies x(i,a,b).

For the first implication iterate z across the F_i(a) bounds, including endpoints. For the second, let [l,u] be bounds on K_(i+1)(a). No z below b-2i-3 can achieve F_i(z)>=b, by its upper bound. At z>=b-2i+1 the lower bound guarantees F_i(z)>=b. Thus it suffices to iterate z from max(l,b-2i-3) to min(u,max(l,b-2i+1)), inclusive. In particular if a true witness z above this range exists, the included upper endpoint already works by the lower bound. If F_i saturates at S, the same inequalities hold because b<=S.

By downward induction, whenever the actual K_i(a)>=b, the true threshold is forced by one of the two branches (use z=the actual inner value, or the capped witness just described); the base i=H and all bound constants are exact. Conversely assigning every threshold its true value satisfies all implications by monotonicity and the recurrence. Consequently adding not x(0,0,S) gives a satisfiable formula **if and only if** there exists a binary word of exact mass S not coverable in bitonic order. The proof does not need the solver to output a full uniquely determined x table.

For H=6,S=36 (confirmation); H=7,S=48; H=8,S=63; H=9,S=80; H=10,S=99, CaDiCaL 2.1.2 returned UNSAT and Lean Std LRAT checker [CheckTerminalLRAT.lean](../sims/CheckTerminalLRAT.lean) independently accepted all five proofs. Complete reproducible table:

|H|S|Variables|Clauses|LRAT actions|
|---|---|---|---|---|
|6|36|869|11467|19951|
|7|48|1423|19548|55503|
|8|63|2259|31476|142600|
|9|80|3449|47994|408986|
|10|99|5013|69661|1234873|

To reproduce from problem directory, set LEAN to Lean 4.36.0-rc2 and CADICAL to its bundled 2.1.2 executable; for each H,S run:

    python3 sims/bitonic_sat_agent11.py H /tmp/b.cnf --mass S
    $CADICAL --lrat --no-binary /tmp/b.cnf /tmp/b.lrat
    $LEAN --run sims/CheckTerminalLRAT.lean /tmp/b.cnf /tmp/b.lrat
    $LEAN sims/BitonicCounterexample11.lean

CaDiCaL exit 20 is UNSAT. The regenerated LRAT streams (up to 228 MB for H10) are regenerated, not stored in Git. These runs verified exact CNFs via Lean's checker; the CNF-to-mathematics reduction above is an analytic proof, not a fully formalized theorem. SHA256 CNF checks respectively: 6ef0d07a1d06383e32ee745b16dc9a9b1e13910d8849828cb381f5241a3ce067, 95d9021736cb66eafbcaf3daec613b80dccee513f73904cfe48d878832d3e14a, 330babb5f03d974a1c723619919339760ad230ac6af10c2423a4705cbd831dfa, 05a1bd61e5910670d7fbfe5a26564b4ff6c458732f9c614c57df730a34fafbae. LRAT hashes: 92bfc77986407cf81f677e0fbb69e84affa4b326e3d53dac1ddc371d00d390f2, f106cdf778f62fd0a874a62b8866b468ff628682decc232119fc4ea74744262d, a14e5072bf5b63f704b2e72f467b881a8c648f9eac1b74916f659ff8e785d553, 36bed7aa80cf7cbbeeab47e9dbacf245ebe46c1b1d6f0785ab366bdbdf392190. For H10 the CNF SHA256 is dea3b8b3ccea8e65a9ce71d8549009596488e438d9e6fea5bc558a8830c75314 and the LRAT SHA256 is ed314d1a0feabe73bc6ba252f808d044a068e37d590caecb60ddc089b0971d4e. Proof streams can differ under alternate solver configurations; validate the generated CNF and proof, not merely the hash. For smaller masses, append unit vertices to reach the certified mass, cover, restrict to the original path and shift any crossing center to its nearest endpoint (removing departure costs). Thus the positive finite cases extend to all smaller masses. Together with the literal counterexamples at the next mass this proves the theorem.

## Broader polynomial order class: square mass through H=10

Define an extreme-endpoint order recursively: an empty order is allowed, and for an interval of available consecutive radii [l,u], remove either l or u and insert that radius at either endpoint of an allowed order for the remaining interval. This contains both bitonic and valley orders, and is strictly more flexible than either alone. Let M_(l,u)(a) be its exact maximum prefix reach from a. For the empty interval M(a)=a; otherwise

    M_(l,u)(a) = max(M_(l+1,u)(F_l(a)), F_l(M_(l+1,u)(a)),
                      M_(l,u-1)(F_u(a)), F_u(M_(l,u-1)(a))).

Conditioning on the first recursive removal proves this identity using monotonicity of F. For each of O(H^2) intervals, evaluate the four terms at every vertex cut after precomputing F in O(nH) arithmetic operations. Thus O(nH^2) time and storage suffice, with witness backtracking. The recurrence tests all radii, and actual attained orders may cover before the final slot; unused slots do not require new ignitions.

[extreme_endpoint_sat_agent11.py](../sims/extreme_endpoint_sat_agent11.py) applies the identical threshold-variable encoding above, with x indexed by (l,u,a,b) and bounds min(S,a+max(k,D-2k)), min(S,a+D+2k), where k=u-l+1 and D=(u+1)^2-l^2. The four implications correspond exactly to the four terms; the first/last composition threshold ranges and inductive forcing proof are unchanged. CaDiCaL 2.1.2 UNSAT and Lean Std LRAT PASS at exact square mass:

|H|S|Variables|Clauses|LRAT actions|
|---|---|---|---|---|
|7|49|6096|82286|94970|
|8|64|11439|162282|322056|
|9|81|19943|294150|869678|
|10|100|33077|502270|2283591|

Reproduce with python3 sims/extreme_endpoint_sat_agent11.py H /tmp/e.cnf --mass S, then the same CaDiCaL and Lean checker commands. CNF SHA256 in table order: 1383bc4ddf75ac40b18d44a0b2de4766c150ba08b3a86a6ae1e9d56412a1e33b, d40c39c581b1422ead54c715f4bd8f0e4245e68971ad9b1c71858ed6c179e192, 45aa7784862c4ae2540cf8cfb0b222aa98f12f63152555f3b521eb83bda27600, e5d31719c33ac5dae525e9b607285967f7f4c997ca41822e52d30e70f840e00e. Appending unit vertices and restricting an achieved cover proves all smaller masses. Together with the earlier H<=6 bitonic result, the unrestricted binary total-mass theorem is now proved for every H<=10, and at these horizons the broader polynomial order class suffices. No H>=11 assertion: the attempted H11/H12 bitonic certificates and H11 extreme-endpoint certificate were not completed. The wider arbitrary-positive-weight T9 result is distinct; H10 here is binary only.

## Remaining objective

The counterexamples do NOT refute unrestricted S<=H^2. The weaker sufficient conjecture for polynomial bitonic covering S<=H^2-1 survives these cases; even S<=H^2-2 would imply binary additive one relative to B_* by A11's exact LP mass bound S<=B_*^2+2B_*-1 at H=B_*+1. The extreme-endpoint result above is a concrete improvement. A separate [shifted-block theorem](shifted-block-capacity-agent11.md) proves a sharp obstruction for independent positive-shift blocks and an unbounded global sufficient mass bound. General extreme-endpoint or weaker bitonic mass sufficiency and the unrestricted binary conjecture remain open. No novelty priority or original-count promotion claimed.
