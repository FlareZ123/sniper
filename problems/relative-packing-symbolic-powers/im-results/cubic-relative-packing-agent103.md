# Relative packing through degree three for all rank-three clutters
Agent 103 — 2026-12-11. Complete analytic proof of this restricted-class theorem; independent review and scoped novelty pending. Not a complete solution of either unrestricted question in Dao et al. Q4.9.

## Theorem
If a finite square-free monomial ideal is generated in degrees at most three and is 3-packed, then its first three ordinary and symbolic powers agree. The rank bound refers to the maximum cardinality of a clutter member; nonuniform ideals are included. More generally, for a rank-r 3-packed counterexample to cubic equality, a vertex-minimal counterexample has at most 5r−8 vertices, so each fixed rank is a finite problem.

We use the clutter definitions and weighted membership criterion in [the earlier proof](prime-rank-and-degree-two-agent103.md). The k=2 equivalence is prior (Dao et al., Corollary 4.20). We give the remaining argument without a computer.

## 1. Minimal-capacity reduction and residual covers

Assume a counterexample and choose one with the fewest vertices, using that deletion and contraction preserve both rank and 3-packing. Pick a componentwise minimal nonnegative integer capacity vector a with tau(a)≥3>nu(a). This is possible by decreasing coordinates of any witness until no coordinate can be decreased; decreasing capacity cannot introduce a three-packing.

No coordinate is zero (delete it and members through it), and no coordinate is ≥3 (contract it, since it places no restriction on a three-packing). In either case the smaller minor retains tau≥3 and no three-packing. A zero or unit minor cannot be a witness. Thus the ground set is partitioned as S of capacity one and D of capacity two. D is nonempty, since otherwise the original 3-packing condition provides three disjoint members. For every vertex v, there is a cover of a-weight exactly three containing v: decreasing a_v by one yields a cover of weight at most two, and restoring the coordinate adds one. In particular every d in D belongs to a two-vertex cover {d,s} with s in S.

No common vertex can cover all members, because each weight is ≤2. By 3-packing there exist two globally disjoint members P,Q. Each two-cover hits P and Q, so every d in D belongs to P∪Q. Contract all D; any cover of the resulting clutter is an all-single cover of the original and has size≥3. By 3-packing choose three members X_1,X_2,X_3 pairwise disjoint on S; if there is an empty projection, choosing a corresponding original member three times is allowed. Together with P,Q these give the five-edge halving witness of the earlier proof. The coordinatewise rounded half-sum b satisfies b≤a and tau(b)≥3. Minimality of a implies b=a. By the prior square equality, repeated members can be canceled in pairs and the remaining three-list rounded to two, contradicting no three-packing. Hence the five are distinct and their union is the entire ground set. Each d in D lies in exactly one of P,Q and at least two X_i: its weight-three cover {d,s} must hit all X_i, and s occurs in at most one of them.

For every member E, the residual capacity a−1_E has no packing of size two (otherwise append E). The 2-packed hypothesis and the prior k=2 equivalence imply tau(a−1_E)≤1. Its zero-capacity vertices are E∩S, its unit-capacity vertices are (S\E)∪(D∩E), and its other vertices have weight two. Consequently there is a cover of the form
(E∩S) or (E∩S)∪{w}, with w in (S\E)∪(D∩E).
Enlarging a cover by zero-cost vertices is harmless. Call this the residual-cover rule.

Apply the rule to P: Q is disjoint from P, so w must be a single vertex of Q. The resulting cover consists entirely of singles and has size≥3; hence P has at least two singles. Since it must hit each of the three X_i and w hits at most one, P meets at least two X_i on S. The analogous conclusions hold for Q.

Apply the rule to X_i: its singles are disjoint from those of both other X_j. The cover must hit the other two through the one extra vertex w. Thus w is a common doubled vertex of all three X_i, belonging also to X_i itself by the allowed choices for w. In particular the common doubled intersection is nonempty, and (X_i∩S)∪{w} is a cover. If their common doubled intersection is the singleton {d}, then every member avoiding d meets every X_i on S. Each X_i has a single vertex, since {w} alone cannot cover all members.

The general bound now follows. Put delta=|D|. P and Q each have at least two singles, so delta≤2r−4. At least 2delta+1 of the total incidences of the X_i are doubled, because every doubled vertex occurs at least twice and some common one occurs three times. At least four single incidences of the X_i lie in P∪Q. Since all vertices lie in the union of the five members, the number of vertices outside P∪Q is at most 3r−2delta−5. Thus n≤5r−2delta−5. If delta=1, the member among P,Q not containing the common d meets all three X_i on singles, so there are at least five such incidences in P∪Q. Then n≤5r−8. If delta≥2, the previous bound is at most 5r−9. This establishes the claimed uniform finite reduction for fixed rank.

## 2. Rank three forces a single double

Now let r=3. Since P and Q each have at least two singles, delta≤2. Suppose delta=2. Then each of P,Q has exactly two singles and one double. If both doubles are common to X_1,X_2,X_3, there are at most three single incidences in the triple, contradicting the four distinct single incidences from P,Q above. Otherwise exactly one common double d exists. The member among P,Q avoiding d has only two singles, but the residual-cover rule applied to all three X_i forces it to meet all three on singles. This contradicts their single-disjointness. Hence delta=1.

Write D={d}, swap P,Q so d∈Q, and put G_i=X_i\{d}. The G_i are disjoint, nonempty, of size≤2, and every member avoiding d meets every G_i. In particular P consists of precisely one a_i from each G_i. The two singles of Q must meet two distinct G_i, say b_1∈G_1, b_2∈G_2. Thus
P={a_1,a_2,a_3}, Q={d,b_1,b_2}, X_i={d}∪G_i,
G_1={a_1,b_1}, G_2={a_2,b_2}, G_3={a_3} or {a_3,c}.
These are all vertices: the five members' union is the ground set. All members avoiding d are transversals of G_1,G_2,G_3 (exactly one in each, by rank≤3), and they have a common s∈{a_1,a_2,a_3}, because some weight-three cover is {d,s} and must meet P.

One more residual rule is especially useful. The residual zero set for Q is {b_1,b_2}; P and X_3 both avoid it, and P∩X_3={a_3}. Hence the one extra residual-cover vertex for Q must be a_3. Therefore
(**) every member avoiding b_1,b_2 contains a_3.

We eliminate the two possible sizes of G_3. Throughout, a minor containing pairwise intersecting nonempty members with no vertex common to all violates 2-packing (tau≥2, nu=1). Passing to inclusion-minimal projections does not affect either property. No listed minor is unit, as all possible projections are explicitly bounded below.

## 3. G_3={a_3}

The member {d,a_3} prevents any other minimal d-member containing a_3. A singleton {d} or a two-member {d,u} for u in G_1∪G_2 would be a strict subset of one of the known X_i, which is impossible. Thus the remaining d-members correspond to graph edges H on the four vertices G_1∪G_2, containing a_1b_1,a_2b_2,b_1b_2.

Contract d and delete a_3. This minor is exactly the edge clutter of H, since all non-d transversals contained a_3 and X_3 also disappears. A triangle in H would give an induced three-vertex restriction with no two disjoint graph edges and no common vertex, forbidden by 2-packing. The given path a_1−b_1−b_2−a_2 therefore permits only one additional edge, a_1a_2. But its d-member would violate (**) (it avoids b_1,b_2 and does not contain a_3). Thus there are no other d-members.

Delete b_2 and contract a_2 in C. The surviving d-members are {d,a_1,b_1} and {d,a_3}. Every surviving non-d member projects to {a_1,a_3} or {b_1,a_3}, with the first present (P). These projections are pairwise intersecting, and their common intersection is empty (the two d-members meet only in d, which P avoids). This violates 2-packing.

## 4. G_3={a_3,c}

All d-members have size exactly three: any smaller one would be a proper subset of a known X_i, since every single belongs to some G_i. Thus they correspond to a graph H on the six singles, containing the three G_i edges and b_1b_2. After contraction of d, all projected members have size at least two. If H has an odd cycle of length 3 or 5, delete all vertices outside that cycle; the cycle forces cover number at least (ell+1)/2≤3 while all members have size≥2 on ell vertices, hence packing number at most (ell−1)/2. This contradicts 3-packing, even if some projected non-d transversals remain. A nonbipartite graph on six vertices has such an odd cycle. Hence H is bipartite.

The known edges force each G_i to split the two sides, with b_1 and b_2 opposite. Relabel groups 1 and 2 and exchange sides if necessary to take
L={a_1,b_2,a_3}, R={b_1,a_2,c}.
If G_3 is a separate component one may choose its orientation freely. This normalization covers either orientation. Of the nine possible L-R edges, four are known (the G_i and b_1b_2); the candidates a_1a_2 and a_1c are forbidden by (**). The only possible additional H edges are b_1a_3, b_2c, a_2a_3. The non-d transversal {a_1,a_2,c} is likewise forbidden by (**).

We distinguish the common single s of all non-d members.

* s=a_1. Delete b_2 and contract all R={b_1,a_2,c}. Every surviving d-member projects to {d,a_1} or {d,a_3}, both present. A non-d member surviving deletion must choose a_2 in G_2 and a_1 in G_1; it cannot choose c in G_3 by (**), so P is its only possibility. Its projection is {a_1,a_3}. This triangle minor contradicts 2-packing.
* s=a_3. Delete b_2 and contract a_2, retaining d,a_1,b_1,a_3,c. The surviving d-members are X_1={d,a_1,b_1}, X_3={d,a_3,c}, and possibly {d,b_1,a_3}, {d,a_3}; every one except X_1 contains a_3. Every non-d projection has a_3 and one of a_1,b_1. It therefore intersects every d-member and every other non-d projection. There is no common vertex (X_1∩X_3={d}, avoided by P). Contradiction.
* s=a_2. All non-d members must be among P, {b_1,a_2,a_3}, and F={b_1,a_2,c}; the fourth transversal with a_2 is forbidden by (**). If F is absent, the preceding minor and intersection argument apply unchanged. Thus F is present. Delete a_3. F is the only surviving non-d member, and every surviving d-member intersects F because its H edge meets R=F. All d-members share d; X_1 and X_2 both survive and meet only in d, which F avoids. Thus this minor is pairwise intersecting with no common vertex, contradiction.

Every case is impossible. Therefore a 3-packed clutter of rank at most three has equal ordinary and symbolic cubes. Its first two equalities follow from prior k=2, completing the stated restricted theorem.

## 5. Scope and independent diagnostic

The preceding proof is entirely analytic and uses only the known square equivalence and elementary graph facts. It settles the joint rank≤3, k=3 regime, not all k for cubic-generated ideals and not the unrestricted k=3 regime. The bounded-rank reduction is new companion work; a proof of Q4.9 for arbitrary rank or larger k still requires more.

[Solver-free exhaustive diagnostic](../sims/cubic_exact.py) checks the finite profiles under the necessary residual and minimal-capacity conditions and the bounded-rank reduction. It permits repeated membership masks, imposes all five witness edges as minimal, and branches over every packing that could repair a violated minor by adding extra minimal generators. It checks every repair branch (including nonempty projected repairs even if a different available generator projects to the empty set). On the local run: 48,771 profile prefixes, 392 failed-rounding profiles, 43 symmetry-canonical profiles, two pass the necessary constraints. The two are exactly the configurations of Sections 3 and 4. The completion recursion visits 36 nodes; 29 cover-prunes and three unrepairable-minor leaves; no counterexample. These counts are corroboration only, not a premise of the analytic theorem.
