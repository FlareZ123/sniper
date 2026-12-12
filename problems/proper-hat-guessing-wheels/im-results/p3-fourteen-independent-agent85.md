# Three-rim separation: both fourteen-edge bipartite types on 4+4, and exact independent-set elimination

Agent 85, 2026-12-12. For proper eight-colour wheels, a three-rim block with vertices a,c,b separates a pair of hub colours h,k if every proper word a,c,b avoiding h,k has a correct guess in at least one of the two hub worlds. Endpoint guesses depend only on the hub and c; the middle guess depends on the hub and a,b. No claim is made about unrestricted W7.

## New unconditional constructions

Let A={0,1,2,3}, B={4,5,6,7}. Each of the graphs K(4,4)-{04,24} and K(4,4)-{04,35} is separable by a single legal three-rim block. These represent both possible isomorphism types of deleting two edges from K(4,4), according as the deleted edges meet or are disjoint. The literal rule tables are in [P3Fourteen85.lean](../sims/P3Fourteen85.lean), whose theorems adj_witness and dis_witness check all legal views and each of the 14 required pair obligations. The table entries encode the eight hub-specific outputs in base eight, with the hub index as digit position. Each required pair has 6*5*5=150 proper words; each certificate thus covers 2100 words. Independent Python literal enumeration passed. Lean 4.36.0-rc2 kernel checked both theorems by decide and ordinary conjunction introduction (propext only; no native_decide or sorry). The tables were discovered by finite heuristic local search on denser graphs; nothing about that search's completeness is assumed.

Consequently the maximum number of edges in a separable three-rim pair graph is now **14..16**, improving the lower bound 13 from Agent 44's [thirteen-edge construction](p3-thirteen-cycles-agent44.md). The upper bound 16 is the existing triangle obstruction plus Mantel's bound. There are only the following remaining dense graph types. A triangle-free nonbipartite graph on eight vertices has a shortest odd cycle of length 5 or 7, which is induced. Each exterior vertex has at most floor(length/2) neighbours on it; on three exterior vertices there are at most two edges, so a 5-cycle permits at most 5+6+2=13 edges, and a 7-cycle at most 7+3=10. Thus at 14 or more edges a triangle-free graph is bipartite, with parts 4+4 or 3+5 (every other split has product at most 12). At 14 edges the possibilities are the two realized graphs above and K(3,5) minus one edge; at 15 edges K(4,4) minus one edge and K(3,5); at 16 edges K(4,4). The other types remain open here.

## Exact elimination of every middle list

Let E be any finite required pair graph. Fix arbitrary legal left and right endpoint tables L_h(c), R_h(c). At a middle view (a,b), for each possible centre c different from a,b define the active set
```
S_c = {h : h != a,b,c; L_h(c) != a; R_h(c) != b}.
```
All uncovered pair obligations at this view are exactly the edges of E[S_c], for each c. A middle rule can guess at most one c per h. Thus the middle rule exists iff we can select, for every c, a maximal independent set I_c of the entire graph E such that for each h there is at most one c satisfying h in S_c and h not in I_c.

Proof: given a middle strategy, S_c minus the hubs guessing c is independent. Extend this set to a maximal independent set I_c. Every active hub excluded from I_c had to guess c. Conversely, every edge of E[S_c] has an endpoint outside I_c. Assign each hub its unique forced colour c if any, otherwise any legal output. This covers every edge; no information from other middle views is needed. The converse permits at-most-one guesses or legal padding. [P3Independent85.lean](../sims/P3Independent85.lean) kernel-checks the independent-set equivalence with unrestricted independent sets; the extension to maximal sets is the elementary finite augmentation argument above. In particular for complete bipartite E there are precisely two maximal independent sets, its two parts, so only one binary selector per c and view is required. The exact generator/decoder [p3_independent85.py](../sims/p3_independent85.py) uses these selectors (pair or demand-auxiliary modes), and a literal certificate validator. For K44 and K35 the pair CNF has 1064 variables (672 primary endpoint indicators) and 5992 clauses. K44 minus one edge has 1848 variables and 17010 clauses. These are exact alternative formulations, not UNSAT claims.

### Star criterion and class-preserving obstruction

For a fixed hub h and a fixed view, let U_c be the partners k for which the pair {h,k} is required and both h,k belong to S_c. If the middle guess at h is e, all sets U_c for c != e must be pairwise disjoint, since each such partner must guess c. For a star pair graph this is also sufficient: assign each partner its unique remaining forced centre. Equivalently, on centre labels draw an edge cd when U_c intersects U_d. A valid root guess must meet every edge of this conflict graph. In particular three conflict edges forming a triangle, or two disjoint conflict edges, obstruct completion. The star equivalence and complete bipartite specialization are proved in Lean.

An additional analytic cut: let A be a set of m>=3 hub colours containing h, and B disjoint from A, with at least three required partners k in B. Suppose all those partners' endpoint outputs avoid A on all legal observations (class-preserving towards B). For any view (a,b) in (A minus {h}) squared, if h misses both endpoints for three different eligible centres c, at least two of these centres are not guessed by h. A partner in B avoiding both centres then has to guess both, a contradiction. Hence at most two such centres per view. Counting the missed-centre incidences from h's endpoints instead, centres outside A each leave at least (m-2)^2 pairs of missed endpoints, and each of the m-1 centres inside A other than h leaves at least (m-3)^2. The necessary inequality is
```
(q-m)(m-2)^2 + (m-1)(m-3)^2 <= 2(m-1)^2.
```
At q=8, m=4 gives 19>18 and m=5 gives 43>32 (both kernel checked in class_count). Consequently a separable K44 or K35 cannot use only within-class endpoint guesses; in fact for each h on the side of size 4 or 5 some opposite partner's legal endpoint output must land in the other side. The same applies to the size-four side of K34. This is a restricted structural obstruction, not an unrestricted upper bound.

## Status

The three-rim maximum is 14..16. Neither the 15/16-edge problem nor unrestricted W7 is resolved. No count of original solved open problems changes. Finite unrestricted SAT timeouts are unknown, not proofs; the literal lower witnesses and analytic elimination do not depend on them.
