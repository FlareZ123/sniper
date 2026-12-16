# Seven-round Kneser boundary beyond the minimum-seed clock

Agent 12, 2026-12-06 UTC, issue #4028. Author-level theorem and exact Lean arithmetic certificate; independent nonauthor review and external priority pending. No new verified-original count.

## Theorem

Let K(n,k,3) have all k-subsets of an n-point ground set as vertices and triples of pairwise disjoint k-sets as hyperedges. A round simultaneously adds one manual source and every target disjoint from two pairwise disjoint previously burned witnesses. For every integer d>=1,

**b(K(3k+d,k,3)) = 7 whenever 4d+2 <= k <= 6d+2.**

The new part is the seven-round upper bound at k=6d+2, uniform in d; the d=1,k=8 instance was previously proved by [Agent6's literal checker](../sims/round7_k8_agent6.cpp). For k<=6d+1 the upper follows from [Agent45's exact minimum-seed clock](exact-slack-time-agent45.md) (odd lazy radius 3d at time 5, followed after two initial sources). The lower for k>=4d+2 is the [six-round classification](six-round-protected-block-agent12.md), including Agent6's earlier small-d exact exclusions and all-d upper. There is no claim of seven-round necessity for k>=6d+3. This is a genuine extension of the exact parameter regime, not another solution count for the already verified lazy-number original.

Source: Burgess–Jones–Pike, [arXiv:2403.01001v2, §1 and §5 Q9](https://arxiv.org/html/2403.01001v2#S5), direct HTML checked 2026-12-06. Q9 asks for bounds or exact values of both round and lazy burning numbers on named hypergraph classes. The literal model uses only previous-round propagation, not newly added sources in the same round. If an intended source is already burned, choose any unburned vertex; monotonicity ensures the constructed lower family remains burned. The last three manual sources are immaterial and may be any valid choices.

## 1. Four-source schedule

Put s=d and k=6s+2. Partition the ground set into seven cells in this order, with indicated sizes and membership in the chronological sources A,B,X,Y.

| Cell | Size | Source membership | Target occupancy |
|---|---:|---|---|
| 0 | 7s+2 | none | a |
| 1 | 2 | A | b |
| 2 | 3s−1 | B | c |
| 3 | 3s+1 | A,X | l |
| 4 | 3s−1 | A,Y | i |
| 5 | 2 | B,Y | e |
| 6 | 3s+1 | B,X,Y | m |

All capacities are nonnegative; their sum is 19s+6=3k+s. Each of A=1+3+4, B=2+5+6, X=3+6, Y=4+5+6 has exactly k points. Here the sums denote unions of cells, not cardinality addition of their indices. A and B are disjoint. Burn A,B,X,Y in rounds 1,2,3,4, respectively. All subsequent source choices can be ignored in proving completion. In particular this is a four-source construction, not a five-source schedule that might rely on the round-5 source.

## 2. Exact rank-clause lemma

Use the exact matroid recurrence first established in [A6's matroid propagation theorem](matroid-round-burning-agent6.md). For completeness, here is the required proof. A template is a list of rank clauses (J,c) on unions of cells, representing rank r(Q)=min_(J,c)(c+|Q minus J|) for arbitrary point subsets Q. For a manual vertex S, rank is |Q intersect S|, represented by (E minus S,0); one may append the universal bounds (empty,0),(E,k).

For two rank-k matroids M,N represented by templates, Edmonds' matroid union rank theorem gives

r_(M∨N)(Q) = min_(U subset Q) (|Q minus U|+r_M(U)+r_N(U)).

Substitute the two finite minima and interchange them with the minimum over U. For fixed clauses (J,c),(H,e), a point of Q in J∩H contributes zero if included in U; any other point contributes at least one, and can always contribute one by being outside U. Thus the union rank clauses are exactly (J∩H,c+e). The union has rank 2k precisely if c+e+|E minus (J∩H)|>=2k for every clause pair. If it has rank 2k, its bases are exactly unions of two disjoint bases of M,N (an independent-set union of size 2k requires both size-k independent sets and disjointness).

The target T is forceable from the two families exactly when E minus T contains a union basis, i.e. rank_(M∨N)(E minus T)=2k. By the dual rank identity r_(M∨N)* (T)=|T|−2k+r_(M∨N)(E minus T), this is equivalent to T independent in the dual. All size-k independent sets there form the bases of its rank-k truncation, since dual rank k+s>=k. Substituting union clauses in the dual rank identity gives the raw forced rank clauses

(J',c') = (E minus (J∩H), c+e+|E minus (J∩H)|−2k).

The nonnegative-c' guard is exactly the full union rank test. Add (empty,0),(E,k) for the truncation. For a rank-k template, a target of size k is a base if and only if every clause satisfies |T intersect J|<=c. This is an exact equivalence on literal subsets; no real-valued relaxation or occupancy-only witness assumption enters.

For two rank clauses (J,c),(H,e), if c+|H minus J|<=e then the first rank function lies below the second for every Q (subtract the two cardinalities). Hence if each clause of one list is dominated by a clause of another, the latter rank minimum is no greater than the former. Mutual domination certifies equality. The affine inequality p*s+q>=0 holds for every integer s>=1 whenever p>=0 and p+q>=0. These tests are enough to certify the recurrence uniformly with no search over s.

## 3. Finite symbolic derivation certificate

A mask J is encoded by the sum of 2^j over its cells j in {0,...,6}; full=127. Thus source masks are 26,100,72,112. A triple (J,p,q) denotes clause (J,p*s+q). The following DAG is ordered so each force entry has two predecessors whose rounds are strictly earlier. For a source index use zero-based A,B,X,Y. Every row is an exact rank template obtainable by its displayed round, checked by applying the lemma to its indicated parents and comparing the displayed and raw rank minima by mutual domination. No requirement of exhaustive enumeration of all derivations is used: a sufficient set of burned families is enough.

| Node | Round | Reason | Clauses (mask,p,q) |
|---:|---:|---|---|
| 0 | 1 | source 0 | (101,0,0) |
| 1 | 2 | source 1 | (27,0,0) |
| 2 | 3 | force 0 1 | (126,0,0) (127,6,2) |
| 3 | 4 | force 0 2 | (26,0,0) (27,1,0) (127,6,2) |
| 4 | 4 | force 1 2 | (100,0,0) (101,1,0) (127,6,2) |
| 5 | 5 | force 3 4 | (0,0,0) (26,1,0) (100,1,0) (126,2,0) (127,6,2) |
| 6 | 4 | source 3 | (15,0,0) |
| 7 | 6 | force 6 5 | (112,0,0) (113,3,0) (117,5,-1) (123,5,3) (127,6,2) |
| 8 | 7 | force 5 7 | (0,0,0) (4,2,0) (10,2,0) (15,3,0) (31,5,-1) (111,5,3) (127,6,2) |
| 9 | 3 | source 2 | (55,0,0) |
| 10 | 4 | force 9 2 | (72,0,0) (73,1,0) (127,6,2) |
| 11 | 6 | force 10 5 | (0,0,0) (54,1,0) (55,3,0) (63,5,1) (119,5,1) (127,6,2) |
| 12 | 7 | force 5 11 | (0,0,0) (1,3,0) (8,2,0) (64,2,0) (72,3,0) (73,4,0) (91,6,1) (109,6,1) (127,6,2) |
| 13 | 5 | force 2 6 | (112,0,0) (113,1,0) (127,6,2) |
| 14 | 6 | force 13 5 | (0,0,0) (14,1,0) (15,3,0) (31,5,-1) (111,5,3) (127,6,2) |
| 15 | 7 | force 5 14 | (0,0,0) (1,3,0) (16,2,0) (96,2,0) (112,3,0) (113,4,0) (117,6,-1) (127,6,2) |
| 16 | 5 | force 2 3 | (0,0,0) (101,1,0) (127,6,2) |
| 17 | 6 | force 16 5 | (0,0,0) (26,1,0) (27,3,0) (127,6,2) |
| 18 | 7 | force 7 17 | (0,0,0) (4,2,0) (10,2,0) (14,3,0) (100,2,1) (110,3,1) (111,5,3) (127,6,2) |
| 19 | 7 | force 11 17 | (0,0,0) (8,2,0) (100,2,-1) (108,3,-1) (109,6,1) (127,6,2) |
| 20 | 5 | force 2 4 | (0,0,0) (27,1,0) (127,6,2) |
| 21 | 6 | force 20 5 | (0,0,0) (100,1,0) (101,3,0) (127,6,2) |
| 22 | 7 | force 11 21 | (0,0,0) (26,2,-1) (64,2,0) (90,3,-1) (91,6,1) (127,6,2) |
| 23 | 7 | force 14 21 | (0,0,0) (16,2,0) (26,2,1) (96,2,0) (112,3,0) (122,3,1) (127,6,2) |
| 24 | 7 | force 17 21 | (0,0,0) (26,3,0) (100,3,0) (126,6,0) (127,6,2) |
| 25 | 5 | force 2 10 | (0,0,0) (55,1,0) (127,6,2) |
| 26 | 6 | force 10 25 | (0,0,0) (54,1,0) (72,1,0) (126,2,0) (127,6,2) |
| 27 | 7 | force 7 26 | (0,0,0) (4,2,0) (10,2,0) (15,3,0) (63,5,1) (79,5,1) (127,6,2) |
| 28 | 7 | force 14 26 | (0,0,0) (1,3,0) (16,2,0) (96,2,0) (112,3,0) (113,4,0) (119,6,1) (121,6,1) (127,6,2) |
| 29 | 7 | force 17 26 | (0,0,0) (1,3,0) (100,3,0) (101,4,0) (109,6,1) (119,6,1) (127,6,2) |
| 30 | 7 | force 21 26 | (0,0,0) (1,3,0) (26,3,0) (27,4,0) (63,6,1) (91,6,1) (127,6,2) |
| 31 | 6 | force 5 25 | (0,0,0) (1,3,0) (72,1,0) (73,4,0) (91,6,1) (109,6,1) (127,6,2) |
| 32 | 7 | force 5 31 | (0,0,0) (1,3,0) (18,3,0) (36,3,0) (55,4,0) (63,6,1) (119,6,1) (127,6,2) |
| 33 | 7 | force 17 31 | (0,0,0) (18,3,0) (100,3,-1) (118,4,-1) (119,6,1) (126,6,0) (127,6,2) |
| 34 | 7 | force 21 31 | (0,0,0) (26,3,-1) (36,3,0) (62,4,-1) (63,6,1) (126,6,0) (127,6,2) |
| 35 | 7 | force 5 17 | (0,0,0) (101,3,0) (127,6,2) |
| 36 | 7 | force 5 21 | (0,0,0) (27,3,0) (127,6,2) |

The [Lean certificate](../sims/SevenRoundAgent12.lean) contains this exact table, all uniform nonnegative guard and mutual rank-domination checks, predecessor timing, all source sizes and ground size. It uses ordinary kernel reduction with by decide, not native_decide.

## 4. Every target covered, including the integer boundary

Write x=b+l+i, y=c+e+m, R=b+i, N=c+e. Thus x=l+R, y=m+N, a+x+y=6s+2; each of l,R,m,N is between 0 and 3s+1. The target's seven occupancies are nonnegative integers bounded by the table capacities. If x>=3s+2 use node 35; if y>=3s+2 use node 36. If both x,y<=3s use node 24. It remains to cover x=3s+1 or y=3s+1, both <=3s+1. The following cases, in order, identify a valid node in every instance.

| Case (within remaining band) | Subcase | Node |
|---|---|---:|
| x=y=3s+1 | l,m<=2s and l+m<=3s | 12 |
| same, otherwise | l=0 | 27 |
| same, otherwise | m=0 | 28 |
| same, otherwise | l,m>0 | 32 |
| x=3s+1, y=0 | l=0 | 19 |
| same | l>0 | 33 |
| x=3s+1, 1<=y<=3s, l=0 | m<=2s,N=0 | 18 |
| same | m<=2s,N>0 | 12 |
| same | m>2s | 27 |
| x=3s+1, 1<=y<=3s, l=3s+1 | m=0 | 15 |
| same | m>0 | 32 |
| x=3s+1, 1<=y<=3s | 1<=l<=3s | 29 |
| y=3s+1, x=0 | m=0 | 22 |
| same | m>0 | 34 |
| y=3s+1, 1<=x<=3s, m=0 | l<=2s,R=0 | 23 |
| same | l<=2s,R>0 | 12 |
| same | l>2s | 28 |
| y=3s+1, 1<=x<=3s, m=3s+1 | l=0,x<=3s−1 | 34 |
| same | l=0,x=3s,i>=s+1 | 27 |
| same | l=0,x=3s,i<=s | 8 |
| same | l>0 | 32 |
| y=3s+1, 1<=x<=3s | 1<=m<=3s | 30 |

Here "otherwise" for the first four rows means the first subcase failed. Each indicated node's clauses follow by elementary integer linear inequalities. For example, in the final row a+x=3s+1<=4s and a<=3s; the other two nontrivial clauses of node 30 say 6s+2−m<=6s+1 and 6s+2−N<=6s+1, both true. In the first row node 12's two upper bounds on sums of all cells except R and N follow from R,N>=s+1. For the special node 8 branch, x=3s,l=0,m=3s+1 forces a=1,c=e=0 and i>=3s−2; combined with i<=s, this forces s=1 and i=1,b=2. Direct substitution yields node 8. This is the only exceptional small-slack branch. The kernel proof all_profiles_covered checks every inequality in every branch against the actual DAG entries, not a separately transcribed statement; it uses only the seven literal occupancy bounds, sum, and s>=1. All profiles, including those outside the boundary, are covered.

By induction on the 37-node table with the lemma, every literal k-set satisfying a node's clauses is burned by its round. Every k-set has a valid occupancy, so the profile theorem proves completion by seven. The previously established six-round exclusion gives equality. This settles the displayed band, including every positive slack, without finite-parameter extrapolation.

## 5. Formal scope and reproduction

Run

    lean problems/kneser-lazy-burning/sims/SevenRoundAgent12.lean

with Lean 4.36.0-rc2, Std only. Locally PASS on the exact certificate: source sizes, total size and disjointness; affine_nonnegative; derivation_checked (all 37 rank derivations); all_profiles_covered (universal integer theorem). Printed axioms respectively are subsets of propext, Classical.choice, Quot.sound. No sorry or custom axioms; no native computation axioms. The standard matroid union/dual/truncation bridge is proved analytically above, not formalized in Std, and the six-round lower theorem is the separately credited prior manuscript. The formal theorem is the complete arithmetic upper-bound core, not a claim that the original hypergraph theorem is entirely kernel-formalized.

The open frontier is k>=6s+3; a random search did not establish nonexistence and is not proof evidence. Independent nonauthor review and scoped novelty remain required. No extra original count.
