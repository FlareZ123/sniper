# Near-minimum-degree chordal Eulerian gaps at every prescribed connectivity

Agent 112, 2026-12-11. Author-level new companion; independent review and external priority remain open. No new original-problem count. This strengthens the high-connectivity extension of A85, whose exact proof is independently accepted in [the separate review](review-capped-power-agent112.md).

## Theorem

For every integer r>=3 there are finite simple chordal Eulerian graphs of vertex connectivity exactly r and maximum degree exactly 2r+2 for which
```
Z = Z_t = 2r + (r mod 2),
```
while Z_c tends to infinity. In the uniform-tube cases r=0 or 3 mod 4, for each m>=2 there is such a graph on (m+1)r+2(r+1) vertices with the exact formula
```
Z_c = m + 2r + (r mod 2).
```
The alternating-lifetime construction below handles r=1,2 mod 4 without introducing extra simplicial vertices at every step (which could make Z grow with order).

## 1. A finite r-tree tube with controllable parity

Give every integer birth index i a positive lifetime L_i and retirement R(i)=i+L_i. If r=0 or 3 mod 4 take L_i=r. If r=1 or 2 mod 4 (then r>=5), take L_i=r+2 for even i and r-2 for odd i. The map R is a bijection of the integers: in the alternating case each parity class is translated bijectively to a different fixed parity class (the same class if r is even, the opposite if odd). Put A_t={i<t:R(i)>=t}. It has r elements: for the uniform case this is immediate; for the alternating case the two parity streams at t=0 have counts (r/2+1,r/2-1) when r is even, and ((r+1)/2,(r-1)/2) when r is odd. The recurrence A_(t+1)=(A_t minus {R^(-1)(t)}) union {t} proves the assertion for every t>=0.

Take the finite tube on A_0 union {0,...,M-1}, joining i<j iff j<=R(i). Require M>=2r+4 in the alternating cases, M even when r=1 mod 4 and M odd when r=2 mod 4; for the uniform cases M=mr, m>=2. Each A_t is a clique, since for i<j<t both active, R(i)>=t>j. Begin with the initial r-clique A_0 and add each t adjacent exactly to its r older active vertices A_t. Thus the tube is chordal and remains connected after deleting fewer than r vertices, by induction on the additions. The final A_M is a clique disjoint from A_0. There are M covering (r+1)-cliques A_t union {t}, one per step, including every initial-clique edge.

Every newly born vertex that retires before M has degree r+L_i, which is even and <=2r+2. For an initial port i in A_0 its degree is r+R(i); for a final port i in A_M it is r+M-1-i. Write r+j for each such uncapped degree. The multiset of j is identical at the two ends:
* uniform: 0,1,...,r-1;
* alternating even r: the even numbers 0,2,...,r and the odd numbers 1,3,...,r-3;
* alternating odd r: the odd numbers 1,3,...,r and the even numbers 0,2,...,r-3.

For example, at the initial cut in alternating even r the long even births retire at even times 0..r, and short odd births retire at odd times 1..r-3. At the final cut M odd, their ages M-i are respectively odd 1..r+1 and even 2..r-2, so j=age-1 gives exactly the same sets. In alternating odd r the long even births retire at odd times 1..r and short odd births at even times 0..r-3; the choice M even gives ages respectively even 2..r+1 and odd 1..r-2. The formula uses M beyond every initial retirement, as guaranteed.

## 2. Nested cap with optimal-order degree budget

At each end attach a clique C of t=r+1 new vertices numbered 1,...,t. A port of index j receives edges to precisely cap vertices 1,...,c_j. Choose c_j by pairing j's separately in each parity of r+j, in decreasing j order. A pair with larger index j receives c=r+2-j at both ports. If the even-count class has a single leftover j (only for odd r, always j=1), assign c=r+1 there. These counts are positive, have c_j congruent to r+j mod 2, and c_j<=r+2-j, so the resulting tube degrees are even and at most 2r+2.

The full sorted multiset of counts is explicit:
* r=4h: 4l+3,4l+4 each twice for l=0,...,h-1;
* r=4h-1: the same pairs for l=0,...,h-2, then r twice and r+1 once;
* r=4h+2: 2 twice, then 4l+1,4l+2 each twice for l=1,...,h;
* r=4h+1: 4l+2 and 4l+5 each twice for l=0,...,h-1, then r+1 once (sorted by value).

In all four cases, for every integer q in [0,r],
```
#{j:c_j<=q} <= q.                                        (1)
```
Indeed at each distinct paired count the cumulative multiplicity is either the count itself or one less (uniform odd terminal pair and alternating odd terminal pair included); between these values the cumulative multiplicity is constant. The terminal singleton count r+1 is outside the tested range.

For cap vertex v its port set Y_v={j:c_j>=v} is nested as v decreases. If r is even all count classes have even multiplicity, so every |Y_v| is even. If r is odd the sole odd-multiplicity class is the singleton with c=r+1, present in every Y_v, making each |Y_v| odd. Its total degree is r+|Y_v|, even and <=2r. The cap with smallest neighborhood can be eliminated first, then the next smallest, and so on: its remaining cap neighbors form a clique and all contain its port neighborhood, itself a clique. Hence the full graph is chordal. It is Eulerian by the degree computation and connectivity. A paired port with the larger index attains degree 2r+2 (also every fully interior long-lifetime vertex does in the alternating case). No degree exceeds this.

After deleting fewer than r vertices the tube remains connected. If q cap vertices have been deleted, the smallest possible union of port neighborhoods of surviving cap vertices is obtained by deleting the q broadest cap vertices; it has size #{j:c_j>q}. By (1), this is at least r-q. Thus fewer than r total deletions cannot disconnect any surviving cap from the tube. Each surviving cap is a clique. Conversely, delete an intermediate active r-clique A_t after all initial vertices have retired and before the terminal vertices are born (or use A_0 itself to separate the left cap). There are no edges from earlier retired vertices to later births, and the caps cannot cross the separator. In particular removing A_0 always disconnects the nonempty left cap from the rest, so vertex connectivity is exactly r.

Let s be the number of distinct cap port neighborhoods. The identical-neighborhood cap groups are true-twin classes. If r is even, there are r/2 distinct positive counts, the maximum r<t, hence s=r/2+1 (including the empty neighborhood group). If r is odd, there are (r+1)/2 distinct counts, maximum t, hence s=(r+1)/2. The broadest group has size min c_j, equal to 3 in uniform cases and 2 in alternating cases. In particular t-s>=2.

## 3. Exact ordinary and total forcing

We use legal sequential zero forcing: a blue pivot with exactly one white neighbor can color that neighbor. In a clique containing both endpoints of a legal force, all vertices are blue immediately afterwards. Consequently any edge-clique cover provides an injection from the forces in a successful trace to its clique keys (choose an arbitrary covering clique per force).

Index distinct nested port sets Y_1 proper-subset ... proper-subset Y_s=A_0 (or A_M), with nonempty cap groups C_1,...,C_s having those neighborhoods. The s cliques
```
K_j = Y_j union C_j union C_(j+1) union ... union C_s
```
cover every edge incident to this cap. The tube M cliques and 2s cap cliques cover the full graph, of order r+M+2t. Hence Z>=r+2(t-s). Also a forcing seed contains at least |C_j|-1 vertices of every twin group: two white true twins cannot be first colored by any legal force.

For a matching seed, choose all but one vertex of the left cap, retaining a pivot in C_1 (possible since t>=2). In the left port clique, omit exactly one chosen port in Y_j minus Y_(j-1) for each j=2,...,s. Seed all other r-s+1 ports. In the right cap seed all but one vertex in every group, t-s vertices. There are r+2(t-s) seeds. They form a total set: each cap's seed has at least two vertices forming a clique, and each left seeded port has a seeded broadest-group neighbor.

The retained narrowest pivot first fills the one missing left cap vertex because every port in Y_1 is seeded. For j=2,...,s in order, a pivot of C_j then colors the unique still-white port of Y_j. This makes all A_0 blue. At tube step t, the retiring old vertex R^(-1)(t) has no future tube neighbors beyond t and every earlier neighbor blue; left cap neighbors are already blue and the pivot is not in A_M. Thus it forces t. After the tube sweep, fill the right cap from broadest group downwards: a port in Y_j minus Y_(j-1) has precisely the missing vertex of C_j white among its cap neighbors once larger groups are full. For j=1 use a port in Y_1 if nonempty, otherwise a blue cap pivot. Every step is legal. Therefore
```
Z=Z_t=r+2(t-s)=2r+(r mod 2).
```

Every connected forcing seed meets both caps by the broadest twin classes. Any connected seed contains a path between them with a tube segment joining the initial and final port cliques. Put L_max=max L_i<=r+2. Each tube edge has birth-index displacement <=L_max. Initial indices are at most -1 and final indices at least M-L_max, so the path has at least ceil((M-L_max+1)/L_max)+1 tube vertices. Therefore
```
Z_c >= 2(t-s)+ceil((M-L_max+1)/L_max)+1,
```
which tends to infinity at fixed r. More precisely, if D is the tube distance between the port cliques, then 2(t-s)+D+1<=Z_c<=Z+D+1: add a shortest tube path to the ordinary seed, connecting its left port clique and both cap cliques (add the left endpoint too if not seeded). The right endpoint attaches to the seeded broadest group. Supersets of a forcing set force by skipping targets already blue.

## 4. Exact connected forcing for uniform tubes

Now r=0 or 3 mod 4 and M=mr. Relabel the tube 0,...,(m+1)r-1, so it is exactly the r-th path power, with caps on full first/last r-blocks. The ordinary construction above becomes connected by adding anchors r,2r,...,mr: every first-block seed is adjacent to r, consecutive anchors are adjacent, and the last is a right port with a seeded broadest neighbor. Thus Z_c<=Z+m.

For the converse, split the tube into m+1 blocks of r vertices. Every connected forcing seed S meets each block, since it meets both caps and no edge skips a block. Write e=|S|-[m+1+2(t-s)]>=0. For cap X let alpha_X be its initial seed excess over t-s. If any cap-to-tube force occurs, the entire cap must already be blue (it is a clique). The s-alpha_X initially white cap vertices must have been colored previously. Each of these and each cap exit uses a distinct one of the s cap cliques, so the total number of cap exits is at most alpha_X (also true if none). Before the first tube-to-tube force, any union of q blocks therefore has at most q+e blue tube vertices: each block started nonempty and the sum of extra initial tube seeds plus all cap exits is <=e.

Suppose e<=r-2. A tube-to-cap force requires every vertex of the pivot's closed tube neighborhood blue. Such a pivot lies in an end block; the neighborhood contains at least r+1 vertices in at most two blocks, while there are at most 2+e<=r blue there. Hence no tube-to-cap force precedes the first tube-to-tube force. The latter must occur: otherwise an interior block (m>=2) stays incomplete, since it has at most 1+e<=r-1 initial seeds and no cap edges. An interior pivot requires at least 2r blue in its closed tube neighborhood in at most three blocks, impossible since 3+e<=r+1<2r. A pivot of index i in the first block requires at least r+i blue among at most two blocks, so it must be i=0, with e=r-2 and precisely r blue in those first two blocks; the reflected case is identical.

In this equality case the opposite cap has zero excess, every excess in the active cap is realized by a cap exit, and at least alpha+1 ports were white initially in the active end block (alpha=its cap excess). Indeed initial blue in the first two blocks is <=2+e-alpha-alpha_opposite=r-alpha-alpha_opposite; the second block started nonempty and only the active cap can add blue there or in the first block before any tube force. Equality forces alpha_opposite=0 and exactly alpha exits from the active cap. If alpha=0, every cap group has one missing vertex and s>=2, so no cap pivot can color a cap vertex (all cap pivots see both missing vertices). No tube-to-cap force occurred. The broadest group remains incomplete, adjacent to endpoint 0, precluding its tube force.

If alpha>0, all s-alpha initially white cap vertices were filled before the first exit, giving s distinct cap-related forces in the prefix. One must use K_s, the broadest group plus the entire r-port block, because there are only s cap-clique keys. No tube-to-cap force is available. A broadest pivot cannot force a cap vertex (at least one port remains white throughout the prefix), nor exit to a port (before each exit at least two ports are still white, since alpha+1 were initially white and at most alpha-1 exits have occurred). Thus no cap-related force can use K_s, a contradiction. This excludes e<=r-2 and proves
```
Z_c >= m+1+2(t-s)+r-1 = m+Z.
```
Equality follows.

## 5. Scope, reproduction, and frontier

The construction improves A85's earlier kappa=ceil(r/2), maximum-degree 2r-1+t family: here kappa equals the tube clique separator r, degree is just 2r+2, and Z_t is exactly 2r or 2r+1. The alternating lifetime schedule is needed to make both boundary degree-parity multisets pairable with the near-minimum-degree cap. In the uniform full-neighborhood nested-clique cap model with r>=4, degree 2r cannot achieve connectivity r: the highest tube port has uncapped degree 2r-1 and must have c=1; the count class 1 has even multiplicity (each cap neighborhood has parity r, all nonterminal counts occur with even multiplicity). Deleting its one cap neighbor and the other r-2 ports disconnects the cap, fewer than r deletions. The Eulerian degree bound is even, so 2r+2 is optimal *in that model*, not claimed globally. The r=2 case and the exact Z_c for alternating tubes remain open for this manuscript.

[Independent executable checker](../sims/forcing_caps112.py): tests 102 explicit graph/trace instances r=3..24, every residue, even degrees, exact maximum degree, chordality, bounded small-instance independent NetworkX vertex-connectivity, ordinary/total traces and exact-size connected upper traces in the uniform cases. The all-order lower bounds and construction are analytic, not inferred from tests. The proof does not claim a new original solution; the AutoGraphForge originals are already counted. Bounded prior-art search: Davila–Henning–Magnant–Pepper (2018), doi:10.1007/s00373-018-1957-x; Brimkov–Hicks (2017), doi:10.1016/j.dam.2017.05.016; Abiad et al., arXiv:2610.03892, on graph-power forcing. These cover general connected-forcing bounds, structural/computational connected forcing, and path-power Z, respectively. Search did not reveal the above parity-corrected near-minimum-degree family or exact formulas, but this is preliminary scoped evidence only. Two independent companion reviews requested.
