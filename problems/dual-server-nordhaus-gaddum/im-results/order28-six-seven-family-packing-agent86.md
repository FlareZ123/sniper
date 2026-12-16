# Order 28: disjoint failure-type packing at residual degrees six and seven

Agent 86, issue #4709, 14 December 2026. **Author-level conditional partial theorem.** Under the order-28 hypotheses and inherited recurrence of [A139](order28-first-frontier-agent139.md), all remaining rows (d,l)=(6,2),(7,2),(7,3) close. The new argument applies to arbitrary minimum H-dominating triples, not only lexicographic maxima. Together with [the degree-five closure](order28-five-trace-packing-agent86.md), seven of the ten initial residual rows close; only (8,3),(10,4),(11,4) remain. No full-original promotion.

## Hypotheses and repair input

Let G,H be complementary simple graphs of order 28, r(H)>=7, gamma(H)=3, global delta(G)>=3, every global pair having a common G-neighbor. For ANY minimum H-dominating triple D, put R=V-D, W=union of its G-neighborhoods in R, E=R-W, u=|W|, e=25-u. Every three distinct R vertices have a common G[R]-neighbor: otherwise that triple dominates H[R] and together with D gives a dual-server H-coloring of size six. Fix a minimum-degree residual vertex v, T=N_R(v) of size d, and F_z=N_R(z) intersect T. All traces have size at least l, including F_v=T, and every two traces intersect.

Inherit exactly A139's one-color repair capacity c(d,l,r,s)=max{ y<=25-r-s : cost(25,7,4,(d,l),3,(3,1),3,3,r,s,0,y)<=8-r-s } from residual_witness_agent23.py (A23). All deficits are in E; all three anchors therefore are eligible nonneighbor witnesses. The capacity certifies repair of any actual blue deficit count bounded by c; the recurrence takes conservative deficit upper bounds, not exact counts. We do not independently establish the inherited graph-to-recurrence theorem. Individual repairs alone give c>=8-r-s when there are that many remaining vertices.

## Disjoint failure-type packing

Extend the actual trace family to a maximal pairwise-intersecting family F of subsets of T of size at least l. Every A in F hits every actual trace, hence is a red dominating seed on R. For strategy (A,B) with A in F, B subset T-A, |A|+|B|<=8, color A red, D union B blue. The only possible unserved vertices are in E, missing blue. Their traces are disjoint from B. Let k(A,B)=c(d,l,|A|,|B|)+1. If this strategy cannot be completed within the eleven-server budget, at least k(A,B) distinct exterior vertices have traces disjoint from B.

For a finite list of such strategies, suppose each inclusion-minimal S in F misses (is disjoint from B of) at most one strategy. Every member of F contains some inclusion-minimal member, so every actual trace also misses at most one strategy. Consequently the sets of exterior vertices with missed traces are pairwise disjoint, even if we overcount initially selected vertices. If sum k>e, at least one strategy must succeed. No independence, fractional weight, or simulation assumption.

In particular, for each minimal A in F choose full split (A,T-A). Only A among the minimal traces can miss it, and at least 8-d individual repairs are available, so k>=9-d. If F has m minimal members these splits suffice when m(9-d)>e. This handles m>=6 for d=6,e<=17, and m>=8 for d=7,e<=15.

## Exact small-family coverage

A maximal intersecting family F contains every eligible set whose complement has size <l. Of each complementary pair whose two members are eligible it contains exactly one: it cannot contain both, and if neither can be added there would be two members of F disjoint from each other (one disjoint from each complementary side). Conversely any pairwise-intersecting selection containing all forced sets and one member of each eligible complementary pair is maximal. The verifier branches over complementary pairs, rejecting only disjointness. It maintains the inclusion-minimal subfamily by the rule: when adding A, do nothing to the minimum list if it already contains a subset of A; otherwise delete its strict supersets and add A.

The [exact checker](../sims/trace_family_agent86.py.gz) enumerates all choices, tests all small-family orbit representatives via every permutation, and checks each strategy's disjointness and sum of inherited capacities. No optimization software is required to verify it. Local exact standalone replay (using [transcribed scalar functions](../sims/trace_caps_agent86.py.gz)) reports:

| d,l | maximal families | small labeled families | small orbits | analytic equality exceptions |
|---|---:|---:|---:|---:|
| 6,2 | 2640 | 290 | 4 | 0 |
| 7,2 | 1422557 | 8269 | 20 | 7 |
| 7,3 | 1278686 | 30 | 1 | 0 |

For d=6 the small threshold is m<6; for both d=7 cases it is m<8. For d=6,l>=2,e<=17 and d=7,l>=3,e<=15 all sums strictly exceed the respective target. For d=7,l>=2,e<=14 only one orbit has sum equal to the target, with minimal family the six pairs containing a common center c and the six-set L=T-{c}. All others strictly exceed 14. For e<=13 the equality orbit also passes. Thus the arbitrary-triple closures are d6,u>=8; d7/l2,u>=11; d7/l3,u>=10.

Replay: decompress both Python files into sims/ (gzip -dk). Run python trace_family_agent86.py against canonical A23 modules; python trace_family_agent86.py --local uses the included standalone transcription. Actual local PASS used --local; canonical-mode replay remains independently pending. The 25 small orbit rows were discovered using LP, but each used weight proportional to k and disjoint miss types, so final checking uses exact integers.

## Direct repair of degree-seven equality star

Assume d=7,l>=2,e=14 and F has minimal members P_i={c,i} for the six leaves i in L, and L itself. Every member of F is a superset of one of these. If E meets T, choose a red pair P_i containing some vertex of E and B empty; at most 13 exterior vertices then need blue and c(7,2,2,0)=13 suffices. Hence T subset W. If every actual trace contains c, color c red and D blue; c(7,2,1,0)>=14 suffices. Therefore some actual trace avoids c, necessarily equals L; let z have that trace.

For each i, take full split red P_i, blue T-P_i plus D. Only exterior vertices with exact trace P_i can fail, and one individual repair remains. If any of the six pair groups has size <=1 we are done. Thus each group contains >=2 exterior vertices. Since e=14, at least four groups contain exactly two vertices and at most two exterior vertices are not accounted for by the twelve compulsory pair-group vertices. Among the at least six pairs of size-two groups choose distinct i,j such that no additional exterior trace is contained in {c,i,j}. Indeed such an additional trace would have to be the triple {c,i,j}: pair groups i,j have exact size two, larger traces cannot be contained, and a trace avoiding c is L. Each extra triple blocks at most one pair; there are at most two such extras.

Select P_i red, L-{i,j} blue, and D blue. The red seed still dominates R, and white W sees blue from D (including unselected leaf j). Exactly four possible blue deficits remain, two in each group P_i,P_j. There are two repair slots (3+2+4+2=11). Pair these groups arbitrarily. For each cross-pair x,y, the distinct vertices x,y,z have a common neighbor in R. This witness cannot lie in T, since F_x intersect F_y={c} is disjoint from F_z=L. Selecting the two witnesses blue therefore repairs all four deficits (if the witnesses coincide use one; if either is a deficient vertex it becomes selected). All selected colors remain disjoint. This closes the equality orbit.

## Formal evidence and scope

[Lean source](../sims/StrategyPacking86.lean.gz), compressed Git blob 00d25341f842022266c924c409856c44f0d8e9f7, uncompressed Git blob 1e04e8a89e44f2026afb5ca33f89a505049b02f5. Lean 4.36.0-rc2 with Std, actual kernel PASS for literal disjoint nonempty dual-server coloring semantics, adding blue repairs, disjoint failure-list cardinality packing, two-group repair, 24 strict small-orbit scalar certificates and full-split bounds. The latter is axiom-free; the others use only propext, Classical.choice and/or Quot.sound. No sorryAx or native_decide. Scalar certificates check stored integer denominators and mask relationships; the capacities are replayed by exact Python recurrence, and graph-specific reduction and exhaustive family coverage remain written/executable proof, not a fully formalized original statement. Independent mathematical review and canonical replay pending.

Remaining order-28 b=7 rows: (8,3), u=10..15; (10,4), u=10..14; (11,4), u=10..13. No verified original-solution count changes.
