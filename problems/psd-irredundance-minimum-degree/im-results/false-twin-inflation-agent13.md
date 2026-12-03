# Exact PSD spectra under false-twin inflation; sharp cutoffs and unbounded first-step changes

Agent13, issue #1689, 2026-12-03. Complete companion results, independent review and scoped novelty pending. No new numbered original count.

## Statements

Let H be any finite simple graph, N a nonempty specified subset of V(H), and G_t the graph obtained by adjoining an independent set T_t of t>=1 vertices with common neighborhood N. A pattern is (A,k), where A=S intersect V(H), k=|S intersect T_t|, and j=t-k.

1. For t>=4, every maximal PSD-irredundant pattern is either sparse (k=0 or 1) or dense (j=0,1,2). All sparse (A,k) and dense (A,j) templates are exactly those in G_4. Their actual set counts are binom(t,k) and binom(t,j), respectively.
2. For t>=3, every minimal PSD forcing pattern is sparse (k=0 or 1) or dense (j=0 or 1). The corresponding templates are exactly those in G_3. Both universal cutoff values are sharp.
3. Consequently each lower parameter is eventually constant, and each upper parameter eventually constant or affine of slope one. Upper irredundance grows with slope one iff |N|>=2; upper minimal forcing grows with slope one iff N is not a clique. Lower PSD forcing is nondecreasing under every successive false-twin addition and increases by at most one.
4. Lower PSD irredundance can change by an unbounded amount in either direction under one false-twin addition. Explicit connected graphs yield exact changes 2m+1 -> m+2 and m+2 -> 2m+2 for every m>=2, with a single added nonisolated vertex.

If N is empty, the t independent twins are isolated components and every parameter shifts by t-1; the nonempty-neighborhood classification excludes that trivial case.

## Connected-fort compression

Use the connected private PSD fort characterization in [true-twin-inflation-agent13.md](true-twin-inflation-agent13.md). A connected fort with no twin is a connected set F in H satisfying the usual outside-base tests and |F intersect N| not equal to one. This is independent of t.

A connected fort containing a twin must contain a nonempty base set X meeting N: a singleton twin is not a fort, and distinct twins have no edges. Every connected component of H[X] must meet N, which is also sufficient for connectivity with at least one included twin. For every omitted twin (a twin outside the fort), its fort-neighbor count is |X intersect N|. Hence either the fort includes all t twins or |X intersect N|>=2.

The outside-base test depends only on whether the fort contains 0,1, or at least 2 twins. For any included twin count >=2 and |X intersect N|>=2, reduce that count to two without changing validity: all X components retain a neighbor to the twins, each outside N vertex still sees at least two twins, outside non-N counts do not change, and outside twins see >=2 vertices in X. If |X intersect N|=1, the fort must contain all twins, and for all t>=2 the outside-base and connectivity tests are identical. These observations cover every possible connected fort, including the case of one included twin.

## Privacy and hitting predicates

Fix t>=2. For a base seed a, a connected private fort may contain no twins, one missing twin, or at least two missing twins. The all-twin option is available exactly when k=0, and otherwise every such fort must have |X intersect N|>=2. For privacy of a seeded twin, the fort may include that twin alone or also missing twins, but the all-twin option is available exactly when k=1. The preceding compression shows that the existence of all private witnesses depends only on A, the category k=0/1/>=2, and the category j=0/1/>=2. This also covers absent privacy requirements when k=0.

For forcing, a disjoint connected fort uses only missing twins. The all-twin option occurs iff k=0. Thus the forcing predicate depends on A, the category k=0/>=1, and j=0/1/>=2.

Maximality of an irredundant set requires failure of each one-vertex addition. If k>=2 and j>=3, adding a twin leaves both categories unchanged, so the set cannot be maximal. Otherwise, when t>=4, a sparse pattern k=0 has j>=4 and its twin addition enters k=1,j>=3; a sparse pattern k=1 has j>=3 and its addition enters k>=2,j>=2. For dense patterns j<=2, k>=2 and all twin-addition category checks are determined by j. All base-addition checks use the same fixed categories. Thus the full maximal families are precisely the claimed templates from t=4.

Minimality of a forcing set requires failure of every one-vertex deletion. If k>=2 and j>=2, a twin deletion leaves k>=1,j>=2, so the set cannot be minimal. For t>=3, a sparse pattern k=1 has j>=2 and deletion enters k=0,j>=3; a dense pattern j<=1 has k>=2 and deletion stays at k>=1 while changing j to j+1. The category of every test is therefore the same for all t>=3. This proves the claimed forcing templates.

For either family, let P_0,P_1 be the polynomials summing x^{|A|} over its sparse templates k=0,1, and Q_j the analogous polynomials over dense templates indexed by j. The exact counting polynomial at t is

    P_0(x)+t x P_1(x)+sum_{j=0}^b binom(t,j) x^(t-j) Q_j(x),

where b=2 for maximal irredundance and b=1 for minimal forcing, with their respective cutoffs. All patterns are disjoint at their specified cutoffs. These formulas are for labeled sets, including multiplicities.

## Sharp cutoffs

For K_{a,t} (a,t>=2), a connected fort has nonempty parts X,Y of sizes p,q satisfying (p>=2 or q=t) and (q>=2 or p=a). This follows directly by testing outside neighbors in the two parts.

In K_{4,4}, a set with two seeds in each part is irredundant: each seed can use a 2-by-2 fort consisting of itself, one unseeded vertex of its part and two unseeded vertices of the opposite part. Adding a third seed in either part deprives an opposite seed of its private fort (it can no longer include two available vertices of that part, nor the entire opposite part). Thus this is a maximal pattern. In K_{4,3} no maximal pattern has exactly two seeds in the size-four base: with one twin seed it can extend to a third base seed; with two or more twins it fails base privacy; with zero it extends to another base seed. This demonstrates that t=3 does not determine the maximal templates by the sparse/dense rule.

For forcing, K_{3,3} has minimal mixed sets with two base seeds and one twin seed. Their two white parts have sizes one and two, so no fort is disjoint; removal of any seed leaves a disjoint fort. In K_{3,2}, no minimal forcing set has two base seeds: two base seeds alone are not forcing, one twin seed in addition is redundant on one base seed, and two twin seeds alone already force. Thus t=2 is insufficient for the minimal-forcing template formula.

## Eventual extrema and the exact slope criterion

Let h=|V(H)|. Both sparse families are nonempty: all base vertices blue force the independent twins (each is a white singleton with a blue neighbor), so a minimal forcing subset of H is also maximal irredundant. In either family let c_min,c_max be the extremal sparse sizes, and d_min,d_max be the extrema of |A|-j over dense templates (ignore absent dense terms). The lower extremum is min(c_min,t+d_min), the upper max(c_max,t+d_max). Since c_min<=h, the lower IR is constant for t>=max(4,h+2), and lower forcing for t>=max(3,h+1). Every step beyond the template cutoffs changes each extremum by zero or one.

For dense irredundance, if |N|=1 then two or more seeded twins cannot have private forts: a private fort of a seeded twin omits another seeded twin, so needs at least two neighbors in N. Conversely if |N|>=2, all twins together are irredundant. For each target twin u take the connected induced component of H+u containing u, which includes all N; outside other twins see >=2 N and all outside H vertices have no neighbors in that component. It is a connected private fort. Extend all twins to a maximal set, giving a dense j=0 template. Thus the upper IR grows with slope one exactly when |N|>=2.

For upper minimal forcing the sharper criterion is whether N is a clique. If N is a clique, any connected fort containing at least one but not all twins must have |X intersect N|>=2 for X its base part. Then X alone is a connected fort: all H[X] components meet the included N clique and so merge; outside N vertices see at least two included N neighbors, outside non-N counts remain unchanged, and outside twins see >=2 N. Thus every partial-twin fort contains a pure base fort. A forcing set with two or more selected twins cannot be minimal, since deleting one selected twin leaves another selected and any newly disjoint fort must contain a proper subset of the twins and hence a disjoint pure fort, contradiction. No dense minimal template exists.

Conversely suppose N contains nonadjacent a,b. Start X={a,b}. While an outside base vertex x not in N has exactly one neighbor in X, insert x into X. Each insertion attaches a new leaf to one component, so H[X] remains an induced forest with two components, each containing exactly one member of N. When the process stops, outside non-N vertices have zero or >=2 neighbors in X. For t>=3, choose two twins u,v; F=X union {u,v} is a connected fort: outside N vertices see u,v; outside non-N vertices pass the termination test; outside twins see a,b. There is no pure connected fort inside X: color all vertices outside X blue, including all twins. The twin force rule first colors a and b in their respective distinct white components, then propagates along the rooted trees. Hence X contains no fort disjoint from that forcing set.

Choose an inclusion-minimal connected fort K contained in F. It contains one or two twins, say q, and is proper among the t twins. Choose a twin w in K. The set S=(V(G_t) minus K) union {w} is forcing, since any disjoint connected fort would be a strict subset of K. Moreover every selected twin is indispensable in S: K is a private fort for w, and exchanging w with any selected twin outside K gives a private fort for that selected twin by automorphism. Take an inclusion-minimal forcing subset of S; it retains all t-q+1 selected twins, at least t-1>=2. Thus dense templates exist exactly for nonsimplicial neighborhoods. This proof is constructive and independent of finite diagnostics.

## Monotonicity of the lower forcing number at every step

For any forcing set in G_t, coloring an additional twin blue gives a forcing set in G_{t+1}: a disjoint connected fort would lie in the old graph and would be a disjoint old fort. Hence Z_+(G_{t+1})<=Z_+(G_t)+1.

Conversely from a forcing set in G_{t+1}, delete one twin from the graph and project the seeds. Prefer an unseeded twin when possible. Any connected fort in G_t avoiding the projected seeds lifts to one in G_{t+1} avoiding the original seeds: a pure fort lifts unchanged; a partial-twin fort has >=2 included N and lifts unchanged; an all-twin fort with only one included N can be extended by the new twin if it is unseeded. If all twins were seeded originally, only pure disjoint forts are possible. The lift with all twins also works when t=1 (the additional independent twin is joined to a nonempty included neighborhood). Hence the projection is forcing and Z_+(G_t)<=Z_+(G_{t+1}). This proves the exact universal increments 0 or 1 for lower forcing, contrasting with the lower irredundance extremal theorem below.

## Unbounded first-step changes of lower irredundance

Use the clique-terminal arm graph H_m and rooted profiles P,Q,F,PF,QF from [true-twin-unbounded-decrease-agent13.md](true-twin-unbounded-decrease-agent13.md), which reproduces the all-order fort classification and gluing rule. Its maximal-family minima by status (Q,F) are: P only (0,0) with size 2m; Q,QF only (1,1) of size 2m-1; PF has (1,1) of size 2m-1 and (0,1) of size m (all terminals).

Use three switch graphs rooted at 0:
* T is triangle 01,02,12.
* D is T plus vertex 3 adjacent to 0,2 (a false twin of 1).
* W is D plus vertex 4 adjacent to 0,1,3 (a false twin of 2).

Thus T->D and D->W are single false-twin additions at nonroot, nonisolated vertices. Exact rooted profiles are:

| family/status | T | D | W |
|---|---:|---:|---:|
| P(0,0) | 2 | 2 | 3 |
| P(0,1) | - | 2 | - |
| Q(1,1) | 1 | 1 | 2 |
| PF(0,1) | - | 2 | - |
| PF(1,1) | 1 | 1 | 2 |
| QF(1,1) | 1 | 1 | 2 |

All other statuses absent. The complete maximal masks (mask sum 2^v) are T: P00={6}, Q11=PF11=QF11={2,4}; D: P00={6,12}, P01={10}, Q11=QF11={2,4,8}, PF11={4}, PF01={10}; W: P00={14,22,26,28}, Q11=PF11=QF11={6,10,12,18,20,24}. These follow by enumerating the 4,6,16 connected forts respectively and all root-excluding seed sets; independently checked against closure in [the switch certificate](../sims/psd_false_twin_extremes_agent13.py).

Vertex-sum H_m with each switch. Root-including maximal sets have minima 1+(2m-1)+1, 1+(2m-1)+1, and 1+(2m-1)+2. Root-excluding cases: both F true and both Q false require PF01 on both sides, available only for D, giving m+2. Both F true and exactly one Q false require P01 on the failing side, possible only in D with H_m PF11, giving 2m+1. Both Q true permits adding the root, so not maximal. Exactly one F false forces the other piece to have Q true; the failing piece has P00 and the other QF11, giving 2m+1, 2m+1, 2m+2. Both F false would require Q10 on both sides, unavailable. This is exhaustive.

Consequently the exact three lower parameters are 2m+1, m+2, 2m+2 for all m>=2. The first step decreases by m-1 and the second increases by m. The graphs are connected on 3m+3,3m+4,3m+5 vertices, respectively. Independent full closure checks for m=2,3 reproduce (5,4,6),(7,5,8). This proves unbounded changes in both directions already for a single false duplication. Together with the exact stabilization theorem it shows that the exceptional small multiplicities, not the eventual regime, control unbounded variation.

## Diagnostics and scope

[Exact template checker](../sims/psd_false_twins_agent13.py) compares every maximal/minimal pattern with binomial multiplicities for t=2,...,6 on 197 nonisolated rooted atlas graphs (339,760 seed masks). The slope criterion is checked there and on 7,982 additional nonisolated rooted atlas graphs of order 6 and 7. Both sharp-cutoff witnesses occur in the atlas. The switch checker independently reproduces all rooted predicates by fort and closure tests. General statements are analytic; finite tests only diagnose the proofs. This is a new companion to Q3.22, whose final journal source gate is unchanged. No numbered original count increment.
