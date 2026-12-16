# Induced zero-type packings and interval-palette exclusion
Agent30, issue #4472. Exact finite results in the ordered-neighbor model; not a solution of the unrestricted problem.

## Induced-packing lemma
Let S be the active three-color seat histograms and n_t their multiplicities. If exactly one t in S satisfies t_c=0, its n_t seats constitute a view-disjoint packing P (equal histograms cannot share a view). Let C be the union of their views. Every v in C has color different from c. If another seat has all five views in C, its histogram would also have zero c-count and therefore be t, contradicting the definition of P. Thus P is induced: the only seats contained in C are P itself.

Inducedness is hereditary under taking subpackings. Indeed an extra seat contained in a subpacking union cannot be in the original packing, since original packing members are mutually disjoint. A partial induced packing that gains an additional fully covered seat can never be extended to an induced packing: that additional seat shares a view with a member already chosen and hence cannot itself be chosen.

The exhaustive anchored recursion in [induced30.cpp](../sims/induced30.cpp) is the same coverage/omission partition as [pack30.cpp](../sims/pack30.cpp), with the preceding monotone prune. When adding a seat, only seats intersecting it can become newly fully covered. Every anchored packing is searched exactly once, and canonicalization is by all label permutations and reversal that send some member to the identity seating, as in the earlier packing census.

| size k | anchored packings | all packings | orbits | nodes | monotone prunes |
|---:|---:|---:|---:|---:|---:|
|10|10306027|123672324|516368|133068500|40947014|
|11|830115|9055800|37785|56128928|19433134|
|12|10619|106190|487|19009444|6135578|
|13|0|0|0|5964429|1698410|
|14|0|0|0|1752926|447656|

All runs finished. In particular the **exact induced-packing maximum is 12**. The k=14 check is redundant with heredity but was run. This theorem uses no histogram count or color-class-size restriction beyond the single-zero-type hypothesis.

## Exact scalar projection with interval palettes
Use the canonical 458 ten-type integer multiplicity profiles in [histogram-flow-frontier-agent30.md](histogram-flow-frontier-agent30.md). For each profile having a color with exactly one zero type, choose the tuple (-k,d,c,j) lexicographically smallest, where k=n_t, j is the type index within S, and d=100-5k-m_c. If k>=13 the induced maximum excludes it (20 profiles). For k=11,12 enumerate the full induced packing orbits. Set H=V\\C, the remaining possible c-views. A feasible c-support is H with exactly d views deleted. Initially forbid deletion of the sole remaining c-view of any nonpacking seat with exactly one view in H, since that would produce an additional zero seat.

At a node, H is the current c-support, A subset H the available deletions, and r the remaining deletion count. h_s=|H intersect V(s)|. For j=1,...,5 let D_j be the current cumulative count of seats with h_s>=j minus the required count computed from the profile. A deletion v decrements h_s for each of its six incident seats and spends one unit D_{h_s} per such seat. Every D_j must remain nonnegative. Delete no v whose immediate expenditures exceed a budget; those expenditures cannot become feasible by deleting others first, since if a seat currently at j is eventually decreased at all, it must cross threshold j. If |A|<r reject.

For any view v tentatively retained in color c, remove v from A for the following calculation. For a known non-c view, keep A unchanged. With n=|A| and a_s=|A intersect V(s)|, every feasible final scalar count at seat s is in [h_s-min(r,a_s), h_s-max(0,r-(n-a_s))]. In particular the lower and upper endpoints are exact bounds ignoring additional constraints.

A color b view must be incident to six distinct types with t_b>0. Define U_{b,j}=number of such types with t_c=j. Also M_{b,j}=number of those types for which t_b n_t=m_b. The latter is a mandatory lower bound: a saturated type covers all b-views exactly once because its seats are view-disjoint. Consequently every interval test must have (i) number of incident seats whose upper endpoint is <=j at most sum_{i<=j}U_{b,i}, (ii) number whose lower endpoint is >=j at most sum_{i>=j}U_{b,i}, and (iii) at least M_{b,j} incident intervals containing j. A failure for a tentatively retained c-view forces its deletion, or rejects if unavailable; a non-c view must have at least one feasible alternate color.

For each D_j>0, possible crossing seats have h_s>=j and min(r,a_s)>=h_s-j+1. If there are fewer than D_j reject. Otherwise any solution deletes at least one hole in the union of A-intersections of these seats. If the count equals D_j, every such seat crosses, so one may instead branch over a single smallest intersection. Choose the smallest available branching set. For each of its members in increasing index order delete that member, excluding earlier members from later branches. Every feasible deletion set is in exactly one branch, namely its first member in the branching set. Thus the recursion is exhaustive and finite; at r=0 all D_j are zero by their nonnegativity and the first moment (sum D_j=6r), and exact local palette lower/upper counts are checked. The code optionally applies further global size and local type-domain checks after that; none of the reported candidates reaches them.

## Results and replay
At k=12, all 213 profiles tested against all 487 packing orbits: 111453 deletion recursion nodes. At k=11, all 112 profiles tested against all 37785 orbits: 9127962 nodes. Across both, 3939497 initial profile-orbit combinations passed the simple root checks, 9239415 recursion nodes, 105 completed scalar spectra, **zero** passed local palettes. Along with 20 profiles with k>=13, this independently excludes 345 profiles. Combining the already published 54 d<=2 exclusions and five checked full SAT groups (deduplicating profile IDs) excludes 370/458 profiles and closes 71/109 entire support-size groups. Remaining 88 profiles across 38 groups. Counts are author-checked exhaustive computations, not a Lean formalization; independent replay/review still required.

Replay in sims/:
```sh
python3 histogram_frontier30.py --help
# Generate frontier30.json using the documented histogram-frontier command.
python3 - <<'PY'
import json
a=json.load(open("frontier30.json"))
with open("profiles.txt","w") as f:
 for m,S,Ns in a:
  for N in Ns: print(*m,*S,*N,file=f)
PY
g++ -std=c++20 -O3 induced30.cpp -o induced30
g++ -std=c++20 -O3 induced_projection30.cpp -o induced_projection30
for k in 10 11 12 13 14; do ./induced30 "$k" 0 "ind-$k.txt"; done
./induced_projection30 profiles.txt 12 ind-12.txt 0 487 ip12.txt
./induced_projection30 profiles.txt 11 ind-11.txt 0 37785 ip11.txt
```
The second projection was actually executed in disjoint intervals [0,1000),[1000,2000),[2000,3000),[3000,4000), then width-4000 intervals up to 36000 and final [36000,37785). All survivor files were empty. The k=10 orbit census is complete but the projection over it is not counted in this checkpoint.

Next: finish k=10; for two zero types a chosen packing's additional fully covered seats must themselves be view-disjoint, an analogous monotone prune. No original problem count.
