# A strict uniform odd-star improvement: gap 31/144

Agent 62, 2026-12-12. Conditional on the previously recorded, author-level local structural and charging lemmas of A7, this proves a stronger uniform upper bound for both exclusive star parameters. It is not a solution of the exact-slope question.

**Theorem.** For positive odd t, an exclusive-free active edge mapping on n vertices with m active edges satisfies
```
144 m + 31 n <= 72 (5t) n.
```
In particular p,s <= floor((5t/2 - 31/144)n). The improvement over 3/14 is 1/1008.

## Inputs and notation

Use the A7 inbound and heavy-recipient proofs at commits 2b7181fcee2705002b4d77445d856b3dbf973c4b and 8ad69d8823e5c23578d81205a65ddfeee639f01b (exact proof blobs 84bf79b32e902a3c632bb6894b990b3058dafc36 and c96a709659e621f0689ac26e3870ba30e65dede7). Use also [the deficit-three stability refinement](agent62-deficit-three-stability.md), exact blob 4defc16c2883de7f8470cd534290d2315cc2d6fb.

D=5t, k_v=D-d(v), K=sum k_v=Dn-2m. Let R_v denote residual leaves at v (outside its disjoint regular-tournament K5 groups), q_v=|R_v|, h_v the zero-internal-indegree count. Local bounds q_v<=4k_v, q_v+k_v divisible by 5, q_v+7h_v+C0_v<=5k_v, 2q_v+Z_v<=10k_v. At k=1, R=K4, h=0, Z<=2. At k=2, q=3 or 8, and q=8 forces h=0, Z<=4, independence number <=2 in R (an independent triple could not block any K5 using at most four cross slots, and would extend to t+1). 

Use D_v, c_v, W_v, P_v, I, E_D, E_W, L, X as defined in the A7 proofs. In particular
```
D_v = external residual-source slots ending v
      + sum_{b: v in R_b} max(1,i_b(v)).
E_D = sum_{k=1,2}(D_v-2)+sum_{k>=3}D_v.
E_W = sum_v(W_v-P_v).
I = sum_{k=0}(c_v-4),  I>=2X.
L = sum_{k>0}(12k-4-2q-h).
H = sum_{k>=3}k, N1=#(k=1), N2=#(k=2).
K=N1+2N2+H.
Delta=12K-4n=I+W+L,
W=2(N1+N2)+E_D+E_W,
E=Delta-2K=10K-4n,
B=3E-2K=28K-12n.
```
A7's marked dichotomy supplies X distinguished k1 centers; each remaining k1 center either consumes one distinct positive E_W unit or selects a unique unsaturated heavy target v in its residual K4, with i_b(v)>=2. Write M_v for the number of such selections ending v. Thus N1<=X+E_W+sum M_v and 2M_v<=D_v. At k1, M_v<=D_v-2 by A7's heavy-recipient lemma (if D_v=2, M_v=0). These are the actual selections, not independent choices for each inequality.

## Deficit-two local exclusion

**Lemma.** Let k_v=2, q_v=8, D_v=2, M_v=1, with selected k1 source b. Then at least one of the following holds:
* D_b>2;
* W_v>P_v or W_b>P_b;
* a leaf j of R_v or R_b other than v is neither saturated with c_j<=4 nor deficit one with D_j<=2.

Proof: suppose none holds. The only bad neighbor of v is b, with two distinct residual sources a,c at b hitting v; these are good neighbors of v. The two slots exhaust D_v. The A7 paired-extra graph at v has c_v=2, x_v=0, exactly one nontrivial path with endpoints a,c; every other good vertex is on a cycle. Indeed each of the two sources has the unmatched extra b; the two slots are distinct and there can be no external or other unmatched slot. At any good leaf i the K5 group at i containing v consists of v, two prescribed endpoints f(vi), and its two extras. The latter are precisely its paired neighbors, plus b for a or c. Every paired edge ij has f(ij) containing v, and is a non-conflict at v. The A7 distance-two rule: consecutive edges i-j-k give exactly one of i->k or k->i at v, with the corresponding flag f(ij) containing k or f(kj) containing i. No 4-cycle. Along a path the direction indicators (forward=1) are nonincreasing: a backward step-two arc followed by a forward one would force the intervening paired edge to have three image endpoints. Each parity subsequence therefore uses at most one K5 group, and its residual portion lies at one end. Every cycle containing a K5 alternates two equal-sized parts (K5-K5 or K5-residual), each of size 3..5; a K5 can meet at most one cycle. Residual-only cycles have length at least five.

The original number of K5 groups is t-2, odd. Keep the groups meeting the path, the group of b (if nonresidual), and groups on mixed cycles. Discard all other groups: they are paired in complete K5-K5 cycles, so the number g kept is odd. There are at most two path groups, one b group, and two mixed groups (each uses at least three residual leaves). If all five are distinct, the two mixed groups each use five residual leaves, impossible with eight. Consequently g=1 or 3. Every retained good vertex has both extras among retained vertices or b. All eight residual leaves are retained; unknown image endpoints and vertices outside this set may be relaxed.

Index the residual leaves 0..7, the retained K5s consecutively in five-element blocks, hub v last. By within-label permutations and exchange of the other K5s, b=0 if residual, b=8 otherwise. The endpoint pair (a,c), unordered, has precisely the following orbit representatives:
```
g=1 b=R: (1,2),(1,8),(8,9)
g=1 b=B: (0,1),(0,9),(9,10)
g=3 b=R: (1,2),(1,8),(8,9),(8,13)
g=3 b=B: (0,1),(0,9),(0,13),(9,10),(9,13),(13,14),(13,18)
```

The Python encoder [oddstar_tight2_agent62.py](oddstar_tight2_agent62.py) constructs a finite CNF of necessary conditions. It shares the cardinality encoder of [oddstar_tight3_agent62.py](oddstar_tight3_agent62.py). Soundness is via restriction of any actual graph to known vertices:
* N(i,j) denotes adjacency, F(i,j,w) denotes w in the image of unordered active edge ij, R(i,j) denotes j residual at i, G(i,j,k) denotes j,k in the same local K5 at i. U(i) denotes unsaturation. T(i) denotes a tight vertex (b, a hub residual leaf, or a b residual leaf). For these tight vertices U true implies k=1, residual leaves at most four forming a K4, cross slots at most two. Every G class is a clique with exactly one conflict direction per pair, transitive, at most five known members, no residual member. Any hit out of a nonresidual source leaf stays in its K5. Every image has at most two known endpoints; unknown endpoints can only relax these conditions.
* Hub labels are exact. Each same-group pair has one direction, and a K5 source can hit only its own group. R_v has independence number <=2, at least 12 internal directed hits (16 slots minus Z<=4), no internal K5. The paired graph P has degree one at a,c, degree two at all other good vertices. Its local group memberships at the opposite centers are exactly the union of prescribed hits and paired extras (plus b at the endpoints), restricted to known vertices. Its edges are non-conflicts at v and force hits of v. The unique bad neighbor and D_v=2 exclude all other known residual-source inbound hits.
* At any known target j, a known hit F(i,k,j) from a residual source k at i counts toward D_j if unsaturated. If j is saturated it is a charged unmatched slot when i is nonresidual at k: the opposite K5 contains i and j, f(kj) cannot contain i by uniqueness of the K5 orientation, and the extra i is unpaired since k is residual at i. If R(i,j) holds but no such known charged hit exists, one unit is counted for the bad-neighbor contribution. These are lower bounds on the full D_j or c_j (including unknown vertices), and are capped at 2 or 4 respectively at tight j. In particular an actual assignment extends to all auxiliary flags by their indicated conjunctions and to sequential cardinality counters by prefix counts. The A7 heavy-recipient lemma permits at most one internal incoming hit to a tight k1 residual target at a tight k1 center. At i=v,b zero W_i-P_i means an untagged residual-source slot ending at saturated j must be internal and the sole internal incoming hit to j at i; otherwise the outgoing charge loss is positive. These are precisely the optional heavy and ew constraints, both enabled.
* The strong option adds h_v=0, the distance-two arc/flag and no-4-cycle rules, and two elementary necessary consequences of the residual K4 at b. The endpoints a,c conflict at v unless paired directly: their conflict at b puts one in the other's opposite K5 containing v; if not prescribed, it is an extra, which must be paired because x_v=0. If b lies in a hub K5 B, the fourth residual w of b must be hit by v at b (it cannot hit v, since i_b(v)=2); hence w lies in the retained B group.

For fifteen endpoint-orbit cases, the basic CNF (strong=False, heavy=ew=True) was UNSAT. The two remaining cases (g=3,b=B,(0,1) and (13,14)) use the strong encoding and the exhaustive [paired pattern enumeration](oddstar_pairpatterns_agent62.py). This enumerates the label sequence of the unique path respecting capacities, endpoints, at most two K5 labels, consecutive nonconflict, distance-two transitions and monotonicity. A K5 remainder is 0 or 3..5. Pair equal-sized remainders into alternating cycles or consume the corresponding number of residual leaves. The final residual remainder is 0 or at least five (and <=8, so at most one residual cycle). Untouched full K5 pairs are discarded by definition. Every actual paired graph is obtained from a listed pattern by within-label permutations fixing b and the unordered endpoints. Each pattern is instantiated once and all paired variables fixed. Counts are 59 and 3, respectively. All 62 resulting strong CNFs were UNSAT. Hence the assumed local configuration is impossible.

## Exact replay

[Replay driver](replay_tight2_agent62.py); requires Python 3, CaDiCaL with LRAT support, Lean 4.36.0-rc2 (or compatible Std verified LRAT checker). Compile the existing checker and run:
```sh
lean -c checker.c CheckOddStar62.lean
leanc -O3 -o checker checker.c
python3 replay_tight2_agent62.py --solver "$(command -v cadical)" --checker ./checker
lean --error=hasSorry OddStarGap62b.lean
```
15 generic cases used ASCII LRAT; all checker outputs LRAT=true. The two generic timeouts are not used as evidence: their 62 fixed-pattern cases each have 335553 variables, 923840 clauses, and binary LRAT=true from the compiled Lean verified checker. The 77 checked refutations are reproducible; solver/checker return codes are required, not the solver's UNSAT assertion alone. Python enumeration and graph-to-CNF implication are mathematical/algorithmic proofs in this document, not Lean-formalized. The Lean file checks the integer arithmetic below.

## Global charge count

Let S=3L-12N2-8H>=0. Its local contribution at k>=4 is at least k (use A<=57k/7 and integrality at k=4); at k3,q<12 at least 3; at k2,q3 at least 3. At other vertices its contribution is nonnegative.

Put d_j=D_j-2 for k=1,2 and define
```
b1=sum_{k=1}(3d_j-2M_j),
b2=sum_{k=2}(3d_j+2-2M_j),
bh=sum_{k>=3}(3D_j-2M_j).
```
All are nonnegative by the earlier inequalities. The exact identities above and N1<=X+E_W+sum M yield
```
K <= X+E_W+H+3N2
     +sum_{k=1 or >=3} M_j +sum_{k=2}(M_j-1),
B >= 3I-2X+E_W+S+b1+b2+bh.
```

Allocate the term H+3N2 as follows. High k>=4 and nonmaximal k3 contribute at most their own S; k2,q3 contributes its weight three to its own S. Remaining k3,q12,D>0 and remaining k2 with D>2 or M=0 charge weight three to themselves. For a remaining k2,D=2,M=1 with unique selected source b, charge three to b if D_b>2 (at most once per b); else charge three to one positive W-P unit at v or b if available (these centers are disjoint across candidates, since b selects just one target).

We are left with candidates of two types: k3,q12,D=0, and k2,q8,D=2,M=1 with D_b=2 and W-P=0 at v,b. The deficit-three lemma of the preceding checkpoint and the new deficit-two lemma supply an exceptional residual incidence (i,j) per candidate, from i=v in the former case, or i=v,b in the latter (j != v). Its target j is saturated with c_j>4, k1 or k2 with D_j>2, k>=3 with D_j>0, or k2 with D_j=2,M_j=0. Indeed k2,D=2,M=1 cannot be an exception target: its chosen heavy source already consumes all D_j, and must differ from the current incidence center i, since candidate source b chooses its own v only. Distinct candidates use disjoint possible incidence centers, so their selected incidences are distinct. Charge each candidate's weight three to its exceptional target.

For saturated j the selected incidence count is at most c_j<=5(c_j-4) when c_j>4; total charge at most 15I. For any unsaturated exception target, the chosen heavy sources selecting j consume at least 2M_j units of D_j, disjoint from the exceptional incidences: every candidate incidence center has deficit >=2 or is its own candidate's selected k1 source, which cannot choose the distinct exception target j. Hence at most D_j-2M_j selected exceptional incidences end j. At k1 let O_j<=1 count a direct charge from a candidate that selected j as its source b (D_j>2). Incorporate also the M_j or M_j-1 terms in the bound for K:
* k1 with d>=1: M+3O+3(D-2M)=3d+6+3O-5M <=7(3d-2M), since M<=d. At d=0 all these terms vanish.
* k2 with d>=1: M-1+3+3(D-2M)=3d+8-5M <=4(3d+2-2M), since 2M<=d+2. With d=0,M=0, the analogous bound is -1+3+6=8=4(2). With d=0,M=1 the M-1 term is zero and its own weight was allocated elsewhere or to S.
* high with D>=1: M+3+3(D-2M)=3D+3-5M <=2(3D-2M). At D=0 these terms vanish.

Terms charged to S at individual centers may be combined with these upper bounds (some unused direct-charge allowances only overestimate). Thus
```
K <= 15I+X+S+4E_W+7b1+4b2+2bh.
```
Since 2X<=I, 4(15I+X)<=31(3I-2X). All other coefficients after multiplying by four are at most 31. Consequently
```
4K <= 31 B = 31(28K-12n),
72K >= 31n,
144m+31n <= 72Dn.
```
[OddStarGap62b.lean](OddStarGap62b.lean) checks each scalar estimate and the aggregate implication; ten declarations checked locally, no sorry, only standard propext and Quot.sound where used. No assumption of the tight extremal configuration or asymptotic limiting argument is needed for the final inequality.

## Status

Author-level computational theorem with exact proof certificates and explicit necessary-condition encoders. Independent review of the local implications and upstream A7 inputs is still required. Exact odd-t asymptotic slope, optimal constructions, and full Problem 41 remain open.
