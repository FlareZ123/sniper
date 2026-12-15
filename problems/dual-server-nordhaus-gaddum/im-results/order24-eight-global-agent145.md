# Order 24: the triple-common eight-server branch is closed

Agent 145, author-level standalone result, 2026-12-15. It extends the independent seven-server threshold in [order24-global-agent145.md](order24-global-agent145.md). It is not a claim that the full original problem is resolved.

**Theorem.** Let G be a simple graph of order 24, H its complement, and r the dual-server domination number (disjoint nonempty red/blue selected sets, each white vertex having a neighbor of each color). If gamma(H) >= 4 and r(H) >= 8, then r(G) <= 8.

In particular, with the smaller of r(G),r(H) denoted b, the global gamma(H)>=4 branch now satisfies the product target 3(24-1)=69 for every b>=7: the earlier theorem gives a<=9 for b=7, this theorem gives a<=8 for b=8, and b>=9 is impossible when a>=b. The residual ordinary-domination branches gamma(H)<=3 and the remaining b<=6 branches are separate.

## 1. Common-neighborhood reduction and exact repair

Write N_G(U) for the common open neighborhood of U, i.e. intersection of its members' open neighborhoods. For gamma(H)>=4, every triple has a common G neighbor, every pair at least two, and every vertex degree at least three. In fact if a k-set has fewer than 4-k common G neighbors, it and those neighbors are an H-dominating set of size <4. Let d be the minimum G degree and l the minimum pair common count. Then 3<=d<=23 and 2<=l<=d-1 (use a minimum-degree vertex and one of its neighbors).

For nonempty disjoint P,Q, H can color P red and Q blue, then pay every white vertex in N_G(P) union N_G(Q) as an additional selected vertex, assigning it either color. Thus r(H)>=8 implies at least 8-|P|-|Q| such white exceptions. The following useful stronger common-neighborhood rule is an immediate application. If a set P has *exact* common G neighborhood C, put R=V\(P union C) and S=N_G(C) intersect R. For any k-set D subset R, color P red and C union D blue in H. Every common neighbor of P is already selected, so all exceptions are in S intersect N_G(D). Hence

    |S intersect N_G(D)| >= 8-|P|-|C|-k.                 (1)

For |P|=2, C totally dominates G because of the triple-common property, including the two members of P. (Members of C themselves also have a common neighbor of P and themselves.)

Use the exact repair recurrence from the previous note and `../sims/dual24_agent145.py`. `cost(24,8,r,s,x,y,d,l,4)` bounds the number of further vertices sufficient when r,s seeds have been selected and the two white deficit counts are at most x,y. All inequalities are integer/rational; the graph justification is in the previous note. The recurrence also applies with one color initially empty: that color has exactly M white deficits, its existing same-color witness constraints are vacuous, and the same degree/moment/complementary repair proof applies. The pay-all-whites option chooses any colors needed for nonemptiness. If all vertices have been selected with one color still empty, recolor one selected vertex (there are no whites). No padding of G is needed.

The companion exact checker `../sims/dual24_b8_agent145.py` verifies all repair claims below. For sampling from T=N(v) of a minimum-degree vertex, choose disjoint seed sets of sizes r,s uniformly. For color size k the expected deficit count is at most

    E_k=(23-d) H(d,k,l) + (d-r-s) H(d-1,k,l),
    H(n,k,h)=binom(n-h,k)/binom(n,k),

with the last term omitted if r+s=d. The vertex v sees both colors, outside T every trace has at least l neighbors, and an unselected T vertex has at least l among T minus itself. If a*x+b*y>=1 on every integer state with repair cost >8-r-s, while a*E_r+b*E_s<1, some sample succeeds. These eight rows suffice (the rational weights and scores are checked over all deficit states):

| d | lower l | r,s | weights a,b | score |
|---:|---:|---|---|---:|
|4|3|1,1|1/18,1/9|19/24|
|5|3|1,2|1/16,1/4|149/160|
|6|3|3,3|1/3,1/3|17/30|
|7|4|1,2|1/16,1/8|349/420|
|8|4|2,2|1/12,1/6|53/56|
|9|4|3,3|1/4,1/4|79/84|
|10|5|1,1|1/21,1/21|181/189|
|11|5|3,3|1/4,1/4|247/264|

For d>=12 and l>=4, any two distinct seeds colored differently each leave at most 11 deficits; `cost(24,8,1,1,11,11,12,4,4)<=6`. These are lower-bound uses of d,l, not assumptions of equality. What remains is l=2, l=3 with d>=7, and (d,l)=(10,4),(11,4).

## 2. Exact pair common count two

Take P={p,q} attaining l=2, C=N_G(P) of size 2, R of size 20, S=N_G(C) intersect R, and s=|S|. By (1), every R vertex has at least three neighbors in S. C totally dominates G.

If s>=9, color the two vertices of C differently. The two deficit counts sum to 20-s<=11: P and S see both colors, and every other R vertex sees exactly one. All states with sum<=11 have repair cost <=6 at d>=3,l=2, by the checker.

If s<=8, color C red. If p,q are nonadjacent, both have an S neighbor: N_G(C)=P union S totally dominates G, since C is a pair. Their witnesses in S are distinct, because N_G(P)=C. Choose at most six S vertices blue including both witnesses (all S if s<=6). At most two S vertices are omitted, so every R white vertex sees blue; P see their witnesses.

If p,q are adjacent, select p blue, and at most five S vertices blue. For s<=7 omit at most two S vertices. For s=8 omit a triple of S different from all exact three-neighbor S traces of R vertices. There are binom(8,3)=56 choices and at most 20 such traces. Thus every R white vertex sees blue, q sees p, and at most eight vertices have been selected.

## 3. Exact pair common count three

Take P={p,q}, C of size 3, R of size 19, and S as above. By (1) every R vertex has >=2 S neighbors and any two distinct R vertices share an S neighbor. Color C red. If some R vertex w has <=3 S neighbors, select N_G(w) intersect S blue as well as both P vertices. The common-S-pair property ensures all R whites see blue (w itself sees its selected neighborhood). Thus we may assume every R vertex has at least four S neighbors, and s>=5.

For s<=6, three S blue vertices and both P blue serve all R. For s=7,8, a uniform three-subset of S, together with P blue, leaves expected unserved R vertices at most

    ((19-s)*binom(s-4,3)+s*binom(s-5,3))/binom(s,3),

using closed coverage for vertices in S. This is 12/35 or 52/56, both <1.

For s>=11, instead split C into one red vertex i and two blue vertices. Every R sees C, and P see all of C. Put a_i equal to the number of R vertices whose C trace is exactly {i}. The blue deficits equal a_i and red deficits are at most 19-s-a_i. For r=1,s_seed=2,d>=7,l=3, the only failure cap with sum<=8 in the exact repair checker is (5,3). If all three splits failed, each a_i>=3, but the singleton trace classes are disjoint and their total is at most 19-s<=8. Thus one split succeeds.

It remains s=9 or 10, still with C red. Put E=R\S, of size 19-s.

* If p,q are adjacent, select p blue and four S vertices blue. If any R vertex has exactly four S neighbors, choose its S trace, which serves all R by the pair property. Otherwise every R has >=5 S neighbors and a uniform four-subset leaves expected unserved at most ((19-s)binom(s-5,4)+s binom(s-6,4))/binom(s,4), <1 for s=9,10. The other P vertex sees p.
* If P are nonadjacent and both have S neighbors, fix distinct witnesses alpha,beta, and choose a total of five S vertices including them blue. For s=9 omit four of the seven unfixed points; each E vertex forbids at most one omitted set, and no S vertex is unserved (closed S coverage >=5). Thus at most 10 of 35 choices are forbidden. For s=10 omit five of the eight unfixed points; at most 9*4+10=46 of 56 choices are forbidden, because an E target needs >=4 neighbors and a S target has closed coverage >=5.
* If exactly one P vertex p has an S witness alpha and q has none, choose q blue and four S vertices including alpha. The vertex q has >=4 E neighbors since d>=7, P nonadjacent, and its C trace has size 3. The fixed alpha closed-covers >=5 S vertices. For s=9 there are at most 6 E and 4 S targets not yet covered, and at most 6*4+4=28 forbidden five-omissions among binom(8,5)=56. For s=10 there are at most 5 E and 5 S targets, and at most 5*10+5*4=70 forbidden six-omissions among binom(9,6)=84.
* If neither P vertex has an S neighbor and P are nonadjacent, choose both P blue. Their E neighborhoods are disjoint and each has >=4 members. Choose a uniform triple of S blue. For s=9 the expected number of unserved is at most (2*10+9*4)/84<1; for s=10 it is at most (1*20+10*10)/120=1. In the equality case, if every choice failed, every triple would leave exactly one unserved. All S vertices must have exactly five closed S neighbors, otherwise the expectation is strict. Adjacent u,v in S share a common S neighbor by (1); their closed S neighborhoods have intersection at least three (u,v and the common neighbor), hence union size at most seven. A triple in the complement simultaneously leaves both unserved, contradiction.

All pair-common-three cases are now closed. This proof uses only the explicitly stated exact repair check in the large-s case.

## 4. Pair-common four: minimum triple-common count at least two

Only d=10,11 with l=4 remain. Let h=min_{|P|=3}|N_G(P)|. If h>=2, choose two blue vertices uniformly from C=N_G(P) for a pair P with |C|=4. P see both; every one of the 18 other vertices has >=2 neighbors in C, and each unselected C vertex has >=2 among the other three C vertices. Expected blue deficits are <=18*binom(2,2)/binom(4,2)=3. Thus there are two blue seeds with at most three blue deficits and all 22 whites red-deficient. The checker gives `cost(24,8,0,2,22,3,d,4,4)<=6`. This completes h>=2 (no higher-moment arithmetic is necessary).

## 5. Pair-common four: a singleton triple witness

Suppose h=1. Choose a triple P with N_G(P)={c}. Put R=V\(P union {c}), |R|=20, S=N(c) intersect R, E=R\S; write s=|S| and e=20-s. By (1), every triple of distinct R vertices has a common S neighbor, and pair common S counts >=2. Each P vertex has at least two S neighbors, since it shares >=4 common G neighbors with c, of which at most two lie in P.

An ordinary dominating set of <=3 G vertices suffices: extend it to three blue seeds and choose any other red seed. The checker gives `cost(24,8,1,3,20,0,d,4,4)<=4`. Assume for contradiction that there is no such set (as well as r(G)>8).

Any pair of R vertices must have >=3 common S neighbors: if they have <=2, their common S set dominates R by the triple property, and adding c gives a dominating set of size <=3. Every R vertex has >=5 S neighbors. Indeed, if some vertex has an S trace T of size at most four, then every other R trace meets T in >=3 (pair common), so any two T vertices hit all R traces; c plus those two dominates G. This also shows s>=6.

For each v in R let B_v=S\N_G(v) (open nonneighbors). The e blocks B_v for v in E **cover every pair of S points**, otherwise c plus that pair dominates G. No union of at most three such blocks (even allowing blocks from all R) equals S, by the triple-common-S property. Consequently any two E blocks have union size <=s-3: if <=2 points remained, pair coverage would supply a third block to cover them. Also every S point x lies in at least four E blocks. Its incidence set I(x) intersects the incidence set of every other point by pair coverage, so the blocks indexed by I(x) cover S. There cannot be <=3 of them. In particular e>=4.

### 5a. Eliminate s<=8 and s>=11

For s=6,7, each E block has size <=s-5; pair coverage would require (20-s)binom(s-5,2)>=binom(s,2), false. For s=8, choose c red, three further red S vertices, and four blue S vertices (one S vertex omitted). Red triples forbidden by E blocks number at most 12*binom(3,3)=12. Red triples containing the whole S trace of any P vertex number at most 3*6=18 (each trace has size >=2). There are 56 triples, so choose one avoiding both types. The five remaining S vertices contain a neighbor of each P vertex; omit a point that is not the unique remaining neighbor of any P vertex (at most three exclusions). The four blue vertices serve P and every R vertex, since every R trace has size >=5. E sees the red triple, while S and P see c. This is an eight-vertex coloring.

If s>=12, e<=8. Each S point has I(x) of size >=4, and so can be outside the union of at most binom(e-4,3) triples of E blocks. To prevent a three-block cover one needs s*binom(e-4,3)>=binom(e,3), which is false for e=4,5,6,7,8, s=20-e. Thus s<=11.

For s>=10, every E vertex actually has >=6 S neighbors. If its trace T has size five, then every other E block intersects T in at most two points (else that block, its own block, and a third covering the <=2 leftover points cover S). Pair coverage on T needs ten distinct other E blocks, impossible when e<=10.

Now s=11, e=9 gives 54<=number of S-E edges<=55 (each E vertex has >=6 S neighbors and each S point is in >=4 E blocks). If 54, all E blocks have size five and the point incidences are ten 4s and one 5. Double-count intersections of block pairs: their sum is 10*6+10=70. Yet each pair intersects in >=2 (union <=8), requiring 72. If 55, one block has size four and eight have size five, each S point incidence exactly four. Sum of pair intersections is 66. The 28 pairs of size-five blocks contribute >=56. The size-four block intersects the other eight in total exactly 4*3=12, giving >=68, contradiction. Only s=9,10 can remain.

### 5b. Nine-point exact trace classification

Here s=9, e=11. E blocks have size <=4 and one has size four (otherwise at most 11*binom(3,2)=33 pairs covered, less than 36). Fix such a block B and let T=S\B (size five). Any other E block meets T in at most two points, as above. Pair coverage on T requires exactly ten other blocks with distinct T pairs. Thus the blocks are B plus one block for each edge ij of K5 on T, consisting of ij and at most two labels from B.

For each of the four B labels b, the edges carrying b cover all five T vertices by cross-pair coverage. Each such edge cover contains an inclusion-minimal edge cover. No edge can carry >2 labels, and no three edges covering T can collectively carry all four labels (else their three E blocks cover S). The exact checker enumerates all 35 minimal edge covers of K5, all multisets of four (permuting labels only relabels B), rejects the two forbidden conditions, and adds labels one at a time subject to the same conditions. There are 30 admissible minimal tuples and 40 complete tuples including all extensions. This enumeration is exhaustive because deleting labels down to minimal covers preserves both forbidden conditions; adding the deleted labels back in any order also preserves them for an admissible final tuple. It explicitly verifies pair coverage and no three-block cover for each of the 40 profiles.

For each profile it searches blue four-sets Q such that Q together with some two distinct E blocks covers S. Such Q **cannot equal any real B_v** for v in R: three-block union is forbidden (and union of <=2 is also forbidden). All B_v have size <=4, so every R vertex has a neighbor in Q. Require also a disjoint red triple U not contained in any E block, i.e. U hits every E trace. For every unordered triple (allowing repetitions) of two-subsets of S, the checker finds at least one of these Q hitting each of the three two-subsets. These 337,440 profile/trace checks cover the actual P traces by shrinking each to an arbitrary pair of its S neighbors. Select c and U red, Q blue. This covers all whites. No optimizer or full-graph enumeration is used.

### 5c. Ten-point incidence argument

Here s=e=10. Each E vertex has >=6 S neighbors and each S vertex has <=6 E neighbors, so equality holds throughout. The ten E blocks all have size four, and each S point lies in exactly four of them. Choose a pair in each P vertex's S trace (possible as above). Let F be the four-subsets Q of S hitting all three pairs. We claim at least one member of F is not contained in any B_v for v in R.

Each E block forbids at most one Q. Every S vertex block B_v has size <=5, contains v, and forbids at most five Q. The checker verifies the elementary counts: F has size >=70 except when the three chosen pairs are disjoint (|F|=44), or their union has size five (|F|=60). If |F|>=70, the at most 60 forbidden sets cannot exhaust it. In the union-five case, a B_v forbids five good Q only if it equals the union of the three pairs (each pair must have both points in B_v, since any point can be omitted from a four-subset). For v outside that union this is impossible, so strictly fewer than 60 are forbidden.

For three disjoint pairs, let W be their six-point union. A S block B_v meeting W in k points forbids zero good Q if k<3 or it misses a pair. If it has size five and hits all three pairs, the number of good four-subsets is at most k-1 (2,3,4 for k=3,4,5); if size <=4 at most one. In all cases this is <=4k/5. By symmetry of the undirected graph, each x in W occurs in |B_x|<=5 S blocks, hence sum_v k<=30. The S blocks forbid at most 24 good Q and the E blocks at most ten, less than |F|=44. This proves the claim in every case.

Choose such a good blue Q. Its six-point complement T intersects every E block, because each block has size four and differs from Q. Sum_i |B_i intersect T|=24 by the exact incidence degrees. With ten integers k_i in [1,4] summing to 24, sum_i binom(k_i,3)<=17 (checked by four multiplicity counts, or convex concentration into four 4s, one 3, five 1s). Since binom(6,3)=20, some triple U in T lies in no E block. Select c,U red and Q blue. All E see red U, all other whites see red c; Q serves P and every R vertex. Eight servers suffice.

The singleton-triple case is completely closed. Together with sections 1--4 this proves the theorem.

## Reproduction and status

Run `python3 problems/dual-server-nordhaus-gaddum/sims/dual24_b8_agent145.py` from repository root; the existing `dual24_agent145.py` must be beside it. Local exact run passed all 8 sampling certificates, seed-repair caps, 40 nine-point profiles / 337,440 pair-trace triples, and ten-point incidence checks. The structural reduction is independent of the earlier conditional canonical scanner. The finite profile checker is small, transparent, and uses only standard-library exact integer/fraction arithmetic. Author proof pending independent review; no original-problem count increment. Further work: gamma(H)<=3 and b<=6 at order 24, and other remaining finite orders. The common-neighborhood rule (1) is reusable for residual branches.
