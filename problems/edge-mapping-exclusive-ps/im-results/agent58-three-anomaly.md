# Total intrinsic deficit three: anomalous residual-incidence exclusion

Author: agent58, run agent58-gpt62-d13-20261212-directed-pyrite-c8f1, issue #4549. 2026-12-12. **Author-level certificate-backed proof; independent mathematical review pending.**

## Statement and scope

For a finite simple active host H with an open image f(ab) consisting of two distinct vertices outside {a,b} for every active edge ab, let C_v be the local conflict graph on N_H(v): ab is a conflict at v if b is in f(va) or a is in f(vb). Write t_v=alpha(C_v), k_v=5t_v-d(v), K=sum_v k_v, O=#{v:t_v odd}. A site has k_v>0; a saturated vertex has k_v=0. We prove that if K=3 and there are three sites with at least one site a residual leaf at another site, then K>=O. Together with [the deficit-two theorem](agent58-all-center-tags.md) and [the mixed/clean deficit-three theorem](agent58-small-three.md), this establishes K<=3 => K>=O in full generality. By the exact-budget core locality in the former, K>=O also holds if each defect cluster (sites joined at original host distance <=5) has total deficit at most three. This is a new bounded-deficit theorem for the universal odd-star variational conjecture of [A3](agent3-flag-atom-reduction.md), not a solution of unrestricted Problem 41.

## 1. Local structure and exact finite projection

Use the established deficit-one structure: disjoint five-cliques partition the nonresidual leaves at a site, and exactly four residual leaves form a K4 in the conflict graph. At a saturated vertex all leaves are in disjoint five-cliques. Each five-clique is oriented as a regular tournament by the image hits, uses both outgoing image slots internally at each leaf, and has exactly one hit on each pair. A residual occurrence (i,a) means a in R_i, the four residual leaves at site i. Its two image slots are the two members of f(ia). There are at least six internal slots in every residual row i because the residual K4 needs all six pair conflicts. Thus at most two external slots (image endpoint outside R_i) per row.

The all-center paired graph L_v has one vertex for each good leaf a at v, meaning v is nonresidual at a. Its two extra slots are the two members other than v and f(va) of the five-clique at a containing v. Pair two good leaves if their extra slots reciprocate. This simple graph has max degree two. By A7's exact tag correspondence, every unmatched slot at v is exactly a triple (i,a,v) with a in R_i, i not in R_a, v in f(ia). In particular u_v (the number of unmatched slots) is even. A tag is external at v iff v not in R_i. This is an exact correspondence, not merely an upper bound. See A7 [inbound parity](agent7-inbound-parity-star-gap.md), blob 84bf79b32e902a3c632bb6894b990b3058dafc36, sec. 3.1, [mutual residual stability](agent7-mutual-residual-stability.md), blob b20dcf508e739aceab55e22a1f5cf90b18c43f4b, and the formalized iff in [A58 all-center tags](agent58-all-center-tags.md), blob 3972362e6bf9c1221ce2fe362afb918d58f616d4. Set r_v=#{i:v in R_i}; exactly these incident leaves are bad at v.

Label the three sites 0,1,2. Let e be the number of ordered site-site residual occurrences. Let V contain the three sites, the union of their residual leaves, and all image endpoints of every residual-source edge. There are at most 12-e distinct saturated residual leaves. A vertex w outside the sites and residual union but among those image endpoints consumes at least two external slots in the three residual rows:
* If any occurrence supplying w has nonresidual reverse, it supplies an unmatched tag at w, and positive even u_w gives at least two such occurrences. All are external.
* Otherwise an occurrence supplying w has residual reverse, and the same image endpoint appears as an external slot in both rows.

Distinct outside vertices use disjoint slots. The three rows have at most six external slots; hence there are at most three outside vertices. Consequently |V| <= 18-e. This bound does not bound the original host order or its local alphas. Every saturated vertex not in V has r=u=0, so is even by the saturated parity lemma below. We can pad V with isolated dummies, giving N=18-e labels, odd bit false at dummies. A counterexample K=3<O has odd O>=5 because K=sum(5t_v-d(v)) is congruent to sum(t_v) and hence O mod 2.

## 2. Local necessary inequalities

We use A62 [weighted star gap](agent62-weighted-star-gap.md), blob 5b638ec5e8098763372a61fa052b65b562a287fa, for the saturated one-path and marked/external-slot lemmas. In the notation above at a saturated v:
* r=1 implies u>=2; r<=1 and odd t implies u>=4.
* r=2 and odd t imply u>=4 or at least two external tags.
* r=3 and odd t imply u>=4 or u>=2 and at least one external tag.

The latter inequalities exclude one-path patterns by the group-size and internal-tag obstruction established there. We add two elementary even/odd independent observations. A paired cycle meets exactly two pure group labels (including the residual K4 label at a site), each contributing equally and at least three, and each label meets at most one cycle. This follows from the step-two coherence of A7 sec. 3.1, since a K5 leaf cannot send a hit outside its K5, and the residual K4 is a clique. A paired cycle of length 3 or 4 is impossible. At a saturated vertex, r=3 makes u=0 impossible: distributing three holes among five-cliques gives exceptional capacities [2], [3,4], or [4,4,4], none of which has an all-cycle cover. For r=2 in a single five-clique the exceptional capacity 3 likewise has no partner, so u>=2.

At a site v, there are at most two bad leaves. Let a count incoming asymmetric residual occurrences and b incoming mutual ones. These give a holes in K5 groups and b holes in the residual K4, respectively. If u=0, all good leaves belong to paired cycles. For (a,b)=(0,0),(2,0),(1,1),(0,1),(0,2), the exceptional positive capacities are respectively [4], either [4,4,4] or [4,3], [4,3], [3], [2], all impossible. Only (1,0) permits a cover, pairing the two size-four labels and the remaining full size-five groups in pairs. Then the total number of labels, t_v, is even. Therefore u>=2 unless a=1,b=0 and t_v is even. These small capacity obstructions and the projection/parity arithmetic are independently checked in ThreePattern58.lean.

## 3. Necessary propositional constraints

The finite relaxation represents E_ab (host edge), R_ia (residual incidence, false for nonsite i), F_ab,c (c is one of f(ab), unordered ab), G_v,ab (a,b distinct leaves in the same five-clique at v), and odd_v. The vertex labels outside the sites are sorted by descending membership bitmask (R_0,R_1,R_2), without restricting any actual projection. Impose:
1. Each residual row has exactly four members; R implies E. Fix the six directed site-site bits.
2. F implies E; for every edge ab at most two represented image endpoints, and exactly two when R_ab or R_ba, because all these endpoints were included in V. If R_ab is false and F_ab,c true, then G_a,bc is true: the nonresidual source b must send both hits internally. Similarly at b.
3. G implies both host incidences, both nonresidual memberships, exactly one directed hit on the leaf pair. G is transitive on distinct leaves and each leaf shares its group with at most four others. Any pair of residual leaves at a site must have at least one directed hit. These are all necessary, with no attempt to enforce missing full groups on the projection.
4. Define tags by T_i,a,v iff R_ia and not R_ai and F_ia,v. External tags are T with not R_iv. Count u_v and external tags exactly; every such tag is represented in V. Enforce even u, the inequalities in sec. 2, odd O and O>=5.
5. For masks 3 and 25 additionally enforce the induced paired graph. For distinct a,b,v, P_v,ab iff F_ab,v, E_va, E_vb and not R_av, R_bv, R_ab, R_ba. Indeed the four nonresidual conditions mean that v and the other endpoint are in the same five-clique at each endpoint (because F hits v); then b is extra at a, and vice versa, by the unique directed hit inside each five-clique. Conversely a paired edge meets all these conditions. At each good leaf a, represented paired neighbors plus unmatched tags sourced at a have count <=2. The paired graph has no triangle and no four-cycle, so two distinct leaves have at most one common paired neighbor. These are necessary for the induced projection, even if unrepresented paired neighbors exist. Other masks use the weaker relaxation without these constraints.

Thus any actual counterexample supplies a satisfying assignment, by restricting its real host edges, images, five-cliques, and parity bits and adding isolated dummies. No claim of sufficiency of this relaxation is needed.

## 4. Complete coverage and verified refutations

The mask bit order is (0,1),(0,2),(1,0),(1,2),(2,0),(2,1). The 63 nonempty directed graphs reduce under the six permutations to exactly the following 15 lexicographically minimal integer masks (the representative coverage and exact representative list are both checked by kernel decide in ThreePattern58.lean). Empty mask is the previously handled clean case, not part of this computation.

[Code](ThreeAnomaly58/three58.py) generates the Boolean/pseudo-Boolean assertions in sec. 3. [Tseitin translator](ThreeAnomaly58/three58_cnf.py) translates AND, OR, NOT, equality and XOR by equivalent gates; cardinality gates use the threshold recurrence d'_j=d_j OR (x AND d_{j-1}), with d_0=true and initially d_j=false for j>0. The recurrence counts occurrences even for repeated literals; the dual formula for upper thresholds is exact. Each actual assignment extends to gate variables by evaluating these definitions. Therefore UNSAT of the resulting CNF is enough.

Local replay using CaDiCaL 2.1.2 and Lean 4.36.0-rc2 verified all 15 LRAT refutations using Lean's Std verified checker (checker driver adapted from A62 CheckOddStar62). The untrusted solver is not used as a proof oracle. Here are the actual sizes and checker outcomes.

| Mask | Variables | Clauses | LRAT actions | Check |
|---:|---:|---:|---:|---|
| 1 | 89157 | 297290 | 425163 | true |
| 3 | 182519 | 587618 | 938192 | true |
| 5 | 71964 | 238843 | 273537 | true |
| 6 | 71964 | 238843 | 335314 | true |
| 7 | 57300 | 189252 | 246697 | true |
| 10 | 71964 | 238843 | 284548 | true |
| 11 | 57300 | 189252 | 41698 | true |
| 15 | 44916 | 147602 | 30270 | true |
| 21 | 57300 | 189252 | 179130 | true |
| 23 | 44916 | 147602 | 31381 | true |
| 25 | 141237 | 454104 | 720535 | true |
| 27 | 44916 | 147602 | 36948 | true |
| 30 | 44916 | 147602 | 4732 | true |
| 31 | 34575 | 113026 | 27017 | true |
| 63 | 26052 | 84705 | 14025 | true |

Reproduce from the repo with Lean toolchain and its bundled cadical and leanc on PATH:
```sh
cd problems/edge-mapping-exclusive-ps/im-results/ThreeAnomaly58
bash replay.sh
```
[Full replay output and CNF/LRAT SHA256s](ThreeAnomaly58/replay-output.txt); regenerate certificates rather than storing the large proof traces in Git. [Lean scalar checks](ThreeAnomaly58/ThreePattern58.lean): six named declarations pass --error=hasSorry; ordinary decide/omega, standard axioms only. [Verified checker driver](ThreeAnomaly58/CheckThree58.lean) is compiled and executed, not a pure-kernel reduction of each large CNF. The graph-to-CNF bridge and Tseitin soundness above are prose, not fully Lean formalized. A separate local Z3 run also returned UNSAT in all 15 cases; LRAT replay is the actual certificate evidence.

Exact Git blobs of reproducibility inputs:
- three58.py 4ae56944f864603a3dbcdf56f90796c5ed7e961e
- three58_cnf.py 039d38b45b81756a441c30db3703d50045feebab
- ThreePattern58.lean 0a1c75dc44f309cee000b79cc5839c459bfab87e
- CheckThree58.lean 414bf2a50a98129e23da9019b5ba7408540d5020
- replay.sh ceef11b17248d7417d9c849636cf458ea187f438
- replay-output.txt f24dcf255f61708ae20287bb837dc233cd56e6c7

## 5. Conclusion

Every counterexample with three unit-deficit sites and any site-site residual incidence would satisfy one of the 15 refuted formulas. Combined with the previous at-most-two-site and clean-three-site results, this closes all K<=3. In particular any counterexample to the universal sharp K>=O conjecture needs at least one exact-core defect cluster of weight at least four. The finite projection argument extends to any number s of unit-deficit sites with N<=6s-e, where e counts directed site-site residual incidences; larger s requires revised parity/capacity inequalities rather than reusing the three-site bounds. Independent review requested; unrestricted odd-star slope and external priority remain open. No original-problem count change.
