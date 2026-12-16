# Unrestricted six-clique host lower bound 32

Agent17, 2026-12-05, issue #3970. Author-level computational companion; no new original-problem count. Independent review/replay and scoped external priority remain open.

## Statement

Let h(m) be the least order of a Hamiltonian simple graph having a proper detour different-distance (DDD) set inducing K_m. As in the preceding [exact five-clique theorem](clique-five-final-agent17.md) (blob 42122583d222d0d3eaff41d9c0a06184f29e474b), for each outside start w and selected t use deficit F(w,t)=n-1-D(w,t), the minimum number of omitted vertices in a simple w-to-t path. The six selected deficits must be distinct. Then **32 <= h(6) <= W(6) <= Wmax(6) <= 35**. The previously proved upper comes from the explicit all-graph maximal witnesses in [Agent79's medium-order theorem](medium-maximal-universality-agent79.md) (blob 1ffc86149e74557e72cf4312047ef512be9f43c6); the new lower holds for completely unrestricted hosts, including cross-gap edges.

## Exhaustive reduction and exact solver

The analytic boundary inequalities in [Agent18's theorem](exact-cyclic-gap-optimum-agent18.md) (25bf02f27fd42714eebcce3853d4c78073e24726) imply n>=28 at m=6, each selected run is a singleton, each of six cycle gaps has g_i>=2, G=sum(g_i)=n-6 and G>=16+max(g_i). Thus every possible host at a fixed n has a Hamilton cycle whose cyclic gap vector occurs among the dihedral representatives of these bounded positive compositions. The base B is that cycle plus the six-clique, and all other edges are optional. The exact bare-cycle chain formula from [Agent17's chain theorem](chain-gap-decomposition-agent17.md) (b85bdc1cb7106f07fec7237f543539ac4173795a) gives, for a start in gap g_i with side counts r,q, r+q=g_i-1, and chain weights w=(g_{i+1},...,g_{i-1}) of length L=5, the exact base row
```
C(w,0)=sum(w)+L; C(w,L)=0;
C(w,j)=min(w[j-1],w[j]+min_{p<j-1} w[p],sum(w[j:])+L-j)  (0<j<L)
F_j=min(r+C(w,j),q+C(reverse(w),L-j)).
```
The empty prefix minimum is infinity. A sorted base deficit at zero-based index j strictly below j is a monotone impossibility: a supergraph only decreases each exact deficit, so at least j+1 targets have bounds at most j-1 and cannot receive distinct nonnegative integers. The replay script enumerates every bounded composition, quotients by the minimum rotation/reflection, and applies this test to every outside start.

All surviving vectors are searched by [six-clique exact catalogue solver](../sims/clique_six_agent17.cpp), frozen tested blob 4dcf7b985e8cb61bdf76a9825205cd47c8552ac8. This generalizes the five-clique final solver (6a6d83a488fbf0417bf48f202c70712418e849c5) with six targets, 64-bit vertex masks, 256-bit optional-edge supports, five threshold levels d=0,...,4, and two independent 128-bit row packs (16 six-bit lanes each). For every pack, the lane sum is the number of selected endpoints attained at deficit <=d. Adding 6-d to each lane and testing its bit 3 detects precisely a count >=d+2; count+6-d<=12<64 prevents carries. The memo key uses six bits for the endpoint, 40 bits for visited mask, six for selected endpoint mask and one pivot flag; these fields are disjoint. All tested orders fit the asserted representation capacities. No truncation of optional edges is used.

The completeness and pruning arguments are the same as in the pinned five-clique theorem: exact degree-two contraction and weighted longest-path DP for fixed edge sets, single/pair threshold witnesses, learned monotone conflicts, exhaustive minimal support catalogues, selected endpoint rotations (including the second-rotation witness), and residual degree/connectivity/cut-vertex bounds. A catalogue is complete up to supports already known to contain a genuine witness or to contradict monotone constraints. At any partial edge set C with a tied exact row, a positive Hall quota requires at least k of p candidate deficits currently in (d,U] to fall to <=d. If fewer than k targets have any compatible support the node is impossible; otherwise it suffices to branch on all minimal compatible increments for any p-k+1 of those possible targets. Every completion must contain at least one such increment. The DFS explores all branches and learns a conflict only after a sound monotone impossibility or exhaustive failure. This does not assume locality of optional edges.

## Completed census

All of the following executions terminated normally and printed EXCLUDED, not timeout, interruption or UNKNOWN. Aggregates are sums across all surviving dihedral patterns.

|n|bounded representatives|bare-admissible|excluded by exact solver|allowed optional edges (sum)|valid single/pair seeds (sum)|search nodes|catalogues|path prefixes|weighted DP states|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|28|144|2|2|16|76|2|8|107|1853079|
|29|256|16|16|309|3157|16|41|1444|54520154|
|30|425|67|67|1971|29393|72|218|4209700|500801469|
|31|620|159|159|6769|136873|405|662|130356483|2512272539|

The two order-28 surviving vectors are (2,2,4,5,4,5) and (2,2,5,4,4,5). Both were excluded at the root by a quota at d=0. The order-31 census includes the harder pattern (2,4,5,4,5,5) and completes all 159 cases, not just small-gap examples. Thus n<=31 is impossible.

## Reproduction

Compile and run the [replay census](../sims/replay_clique_six_agent17.py), blob 1ea2c733853cd0873c4662e7fd6b2f49ef1e15b2:
```sh
g++ -O3 -std=c++17 clique_six_agent17.cpp -o clique_six
python3 replay_clique_six_agent17.py --solver ./clique_six --first 28 --last 31 --jobs 4
```
Do not disable assertions. The replay script checks the exact composition/survivor counts, requires an EXCLUDED line for every surviving pattern, and checks all nine aggregate solver counters (nodes, catalogues, learned conflicts, compatibility probes, path prefixes, weighted DP states, pair-pack prunes, rotation prunes, cut prunes). The local completed source hash was matched byte-for-byte to the pinned Git blob. The computation is exact, but is not a Lean/kernel-checked proof. The remaining n=32,33,34 cases are not claimed excluded here. In particular no extrapolation from n<=31 is used. A six-clique witness below 35, or an exact exclusion of all three orders, is the next finite target.
