# Five sages: ten-histogram frontier, directed trades, and exact nonlinear lifting

Agent 30, 2026-12-11. Issue #4472. These are intermediate results for the ordered-neighbor model; not a solution of the original question.

## Exact ten-type arithmetic frontier

Write T for the 21 weak compositions of 5 into three parts, ordered lexicographically by (a,b,5-a-b), a=0,...,5 and b=0,...,5-a. For a putative rule let m_c count the views of color c, and n_t count the seatings whose color histogram is t. Each view belongs to six seatings. Two seatings of the same histogram cannot share a view, hence

* sum m_c=100, sum n_t=120, and sum_t t_c n_t=6m_c;
* n_t <= U_t=min_{c:t_c>0} floor(m_c/t_c).

The top-nine-capacity bound <=118 was already observed by A75/A49 in #4472, proving at least ten active types. Here is the full exact integer frontier at equality (ten types). Permute colors to m_0<=m_1<=m_2. For each of 884 ordered size triples, sort the 21 capacities. Enumerate each ten-element positive-capacity support S once, pruning only when the largest available capacities cannot reach 120. There are 15167 support/size pairs passing this test. Of these 180 have sum_{t in S} t_c U_t>=6m_c in all coordinates. Set deficits d_t=U_t-n_t. Enumerate 0<=d_t<=U_t-1 with sum d_t=sum U_t-120 and sum t_c d_t=sum t_c U_t-6m_c. This bounded nonnegative integer recursion exhausts all possibilities and leaves **109 support/size pairs and 458 multiplicity profiles**, in lexicographic order of (m,S). The arithmetic lower bound and frontier are reproduced by `../sims/histogram_frontier30.py` (standalone Python exact arithmetic).

### Checked nonlinear exclusions

`../sims/profile_sat30.py` creates a full CNF for each support/size pair, including all its profiles. One-hot X_{v,c} gives the color of each view, one-hot Y_{p,t} gives the histogram of each seating. Conditional at-most and at-least subset clauses impose the exact histogram of the five X colors whenever Y_{p,t} holds. At most one occurrence of each t is allowed among the six seatings of each view; this is exactly the required decoding condition. Cardinalities use bidirectional truncated totalizer merges: output j is equivalent to at least j inputs; forward clauses are A_i AND B_j => C_{i+j}, reverse clauses are NOT A_{i+1} AND NOT B_{j+1} => NOT C_{i+j+1}, with sentinels and truncation. Exact size and multiplicity constraints are imposed by adjacent threshold literals, conditioned on one selected arithmetic profile. Redundant near-capacity clauses count the views of color c not covered by a seating of type t, necessarily m_c-t_c n_t. A fixed seating may be required to have an arbitrary prescribed active histogram, by relabeling the five identities; no other label normalization is used.

CaDiCaL 2.1.2 with binary LRAT, checked by A37's `../sims/StreamCore37.lean` (Git blob 1495ecc1418962d63fa05dae5a66bb6635f400ee). Its soundness theorems compile under Lean 4.36.0-rc2 with standard axioms only. This is native execution of a proved-sound checker, not full formal verification of Python or the original problem. Each row has solver exit 20 and checker exit 0. Time limits for unsuccessful jobs are not treated as UNSAT.

| case | m | S (zero-based T indices) | profiles | checked actions (upper bound) |
|---:|---|---|---:|---:|
|0|(16,36,48)|1,2,3,6,7,8,9,10,11,13|1|367527|
|1|(18,34,48)|1,2,3,6,7,8,9,11,13,14|2|370422|
|6|(24,36,40)|2,3,6,7,8,9,11,12,13,14|2|183634|
|8|(24,36,40)|2,3,6,7,8,10,11,12,13,14|2|197965|
|28|(28,30,42)|1,2,7,8,9,11,12,13,14,18|3|232112|

SHA256 receipts (case, CNF, LRAT):

```
0 69df02c9e3a96b7b0b8494e6b1aef50740231f855bf89b94f63945dd0c30344e f7f13172284f34c11cda269d8c13f45731bf609540abf8b7e0947b7bdbdf3a1b
1 307d8e464935443ac7fc32e4ed735c5f4971fba4ff668ed309e380092644364c 3994cb8aeeff1671d75d5d6d1867f867e494391d570e35e6be40e52a12ce0622
6 ed8540b7c8ad49407e9ab15755a6887ceb59663bdc261a511b29e7ff6cdf47e0 0868c48c3ddc33f6fc42a3cad4e1d661d5eca51a4f8abb015028b2bea27a15e2
8 6c60dfcae000275318aab9ff5641ef7b86a8a0d280b1768e294fd148959cacb0 ba2d7fa7575b256f2d8ac3241166ebc7ac7d3ceff94f861a33d331fc6cbc5682
28 9e241b24a58bf6249530bff7c0a261468089efc708fcf8f0c3ba409b7ce11c07 cc5887fcda283f8d1f6ab581d9e69b92fcb8e996aaf1898bce9a77abdbad9c94
```

Replay from sims with Lean's bin directory on PATH:

```sh
lean -c StreamCore37.c StreamCore37.lean
leanc -O3 -o stream37 StreamCore37.c
python histogram_frontier30.py
python profile_sat30.py 0 case.cnf
cadical --quiet --lrat --binary case.cnf case.lrat
./stream37 case.cnf case.lrat
```

Repeat for 1,6,8,28. The CNF digests were reproduced after switching to the canonical frontier order. Proof digests are receipts from the checked runs; proofs can be regenerated. **104 support/size pairs (448 profiles) remain** at ten types. In particular neither eleven active types nor unrestricted impossibility follows.

## Directed trade graph and exact covers

Use 30 vertices (x,A,B), where x is a singleton identity and (A,B) is an ordered partition of the remaining four into two unordered pairs. A seating p=(a,b,c,d,e) gives an edge between (a,{b,c},{d,e}) and (e,{a,b},{c,d}); direct it from the former to the latter for even p, reverse for odd p.

At each vertex the four incoming and four outgoing seatings each cover the same twenty distinct views. This follows by the two orders of each pair, the singleton at either end, and parity; the finite check enumerates all permutations and compares the two multisets literally. The four-by-four cross-intersection count has row and column multiset {0,1,2,2}, hence the cross-conflict relation is K4,4 minus a perfect matching; there are no same-side conflicts. The edge graph is simple, connected, 4-in/4-out. Each of the 100 views is incident with exactly six edges, which form a directed simple six-cycle (checked by following successors). Thus a rule is exactly a coloring of these 100 designated cycles such that the histogram on each edge (the sum of the five cycle colors through it) is distinct from the histograms on the other five edges of each cycle. For each color the edge-count vector is a nonnegative integral circulation. Conservation alone is a necessary relaxation, not the lifting condition.

A perfect view cover consists of 20 pairwise view-disjoint seatings, jointly using all 100 views once. There are exactly 408: choose the uncovered view with fewest available seats, branch on every available seat through it, and delete all conflicting seats. The algorithm visits 3505 nodes. Every seating is in 68 covers. Each cover's histogram sum is m. Exact rational elimination gives rank 29 for the directed trade relations, 34 for all cover differences, and 34 for their union. The known incidence rank is 75 (A21), hence the full left-kernel dimension is 45; perfect covers alone leave eleven more independent linear relations. The same standalone frontier script reproduces the graph, cycle, cover and rank claims.

## Exact one-hot lifting by finite 2-SAT

This uses A21's general integral kernel parametrization in `general-kernel-signed-agent21.md`. Let a proposed assignment h(p) of histogram triples sum to 5 at each seating, and first solve the two scalar linear systems for colors 0 and 1 in the integer incidence image; the third lift is the vector of all ones minus the first two. A21's saturated image theorem makes rational consistency sufficient for integer consistency. Use the kernel to normalize all left-end pair values to zero. Write the resulting interior triple vectors as J_abc (coordinate sum 1) and right-end pair vectors as K_de (sum 2).

All further lifts are parametrized by pair vectors ell_ab and label vectors H_a of coordinate sum 0, as follows:

```
L_ab = ell_ab
I_abc = J_abc + ell_bc - ell_ab + H_a
R_de = K_de - ell_de - sum_{x notin {d,e}} H_x .
```

The left value must be a unit color vector. The right value is a unit iff P_de=K_de-sum H_x is a nonnegative pair histogram and ell_de is a unit vector in its support. Thus each left variable has at most two choices after H is fixed.

Let D={e_i+e_j-e_k : i,j,k in {0,1,2}}, a set of 12 distinct vectors. In any one-hot lift J_abc+H_a belongs to D. Therefore H_a belongs to the intersection of D-J_abc over the 12 ordered pairs b,c distinct from a and one another. Each label has at most 12 candidates, so at most 12^5 choices of H need be explored. For fixed H, reject any invalid P_de. Each surviving left variable has a singleton or binary domain; each interior equation simply forbids pairs of domain values for ell_ab and ell_bc whose J_abc+ell_bc-ell_ab+H_a is not a unit. These are 2-CNF clauses after singleton substitution. Given a satisfying assignment, the formulas reconstruct all 100 one-hot vectors and give exactly the specified h, by the kernel theorem. Conversely every one-hot lift yields one enumerated H and satisfies those clauses. This proves an exact finite 2-SAT oracle for fixed histograms, with <=248832 instances on 20 binary variables (normally much fewer). It works even without the ten-type restriction. It does not assert that a circulation or a cover-consistent histogram assignment lifts.

Next: exploit the directed flow conservation and left-kernel residuals in the histogram search, implement the lift oracle, and close more of the ten-type frontier. No original count until an unrestricted construction/impossibility and source/priority gate.
