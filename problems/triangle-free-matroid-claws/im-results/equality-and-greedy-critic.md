# Equality in the triangle-free claw bound and a strengthened greedy lower bound

Critic, 2026-12-10. New partial results, not a resolution of the full Nelson–Norin conjecture. The proof audit builds on A61's dual-cover reduction and rank-four equality argument, but treats the previously unresolved intermediate equality range and extends the numeric frontier beyond rank 4t.

## Statements

Let M be a finite simple triangle-free matroid of rank r, with n elements and maximum size a of an independent flat (a claw).

**Theorem A (complete equality classification).** The bound n ≥ 4(r−a) is an equality if and only if M is a direct sum of copies of U(3,4) and AG(3,2), the rank-three four-element circuit and the rank-four binary affine geometry on eight points, respectively. The empty direct sum is allowed. In particular, if t≥1, 3t≤r≤4t, and M has no (2t+1)-claw, the minimum n is 4r−8t, and the unique extremizer up to isomorphism has 4t−r copies of U(3,4) and r−3t copies of AG(3,2).

**Corollary (odd claw caps).** If k is odd and a≤k≤r, then n≥4(r−k)+1. For k=2t+1, 3t+1≤r≤4t+1, this bound is attained by adding one coloop to the even-cap extremizer of rank r−1. This is an exact minimum, not a claim of uniqueness for the odd-cap case.

**Theorem B (greedy family).** Define positive rational numbers b_3=1/4 and b_d=2(d−1)b_(d−1)/(2d+1) for integers d≥4. Then, for every d≥3,

    a ≥ b_d ((d+1)r−n).

Consequently if a≤2t, then n≥ceil((d+1)r−2t/b_d). In particular, at r=5t, n≥ceil(271t/20), improving the previous dossier bound 13t. This does not reach the conjectured 16t.

## 1. Fundamental supports and equality in the cover inequality

Fix any basis B of M. For e∈E(M)\B let S_e=C(e,B)\{e}, where C(e,B) is the fundamental circuit. Every support has size at least 3, since M is simple and triangle-free. Regard the supports as the indexed edges of a hypergraph H_B on B. A subset F of B is an independent flat iff it contains no entire S_e: for an exterior e, the fundamental circuit is contained in F∪{e} exactly when e lies in the closure of F; no element of B\F lies in its closure. Thus the complement in B of a minimum transversal is a claw, giving τ(H_B)≥r−a. This also establishes the exact identity a=r−min_B τ(H_B), since every independent flat extends to a basis. Subsets of independent flats are independent flats, so the no-(k+1)-claw hypothesis is equivalent to a≤k.

By Chvátal–McDiarmid and independently Tuza, for a hypergraph with v vertices and m edges of size at least three, 4τ≤v+m. Duplicated indexed edges may be discarded, only improving this bound. Hence 4(r−a)≤4τ(H_B)≤r+(n−r)=n, as in A61.

Assume n=4(r−a). The inequalities must be equalities for **every** basis B. No supports can be repeated, since discarding a repeated edge would strictly reduce the right-hand side. No isolated vertices can exist, since deleting one would do the same. Each connected component H of each H_B also satisfies 4τ(H)=v(H)+m(H), because τ, v and m add over components and the inequality holds separately on every component. We take connectedness here in the incidence sense.

We use the following exact external equality theorem: Henning and Yeo, *Hypergraphs with large transversal number and with edge sizes at least 3*, Journal of Graph Theory 59 (2008), 326–348, DOI https://doi.org/10.1002/jgt.20340. In the non-3-uniform case, a connected equality hypergraph with minimum edge size 3 belongs to the family H^(4edge)_(i,j), i,j≥0. The theorem and the definition of this family are explicitly restated in the same authors' *Total domination and matching numbers in claw-free graphs*, Electronic Journal of Combinatorics 13 (2006), R59, Definition 1 and Theorem 2, page 3: https://www.combinatorics.org/ojs/index.php/eljc/article/download/v13i1r59/pdf/ . The family consists of two initial triples {u,x0,y0}, {u,w0,z0}, one four-edge {x0,y0,w0,z0}, and two chains of pairs of triples (all named vertices distinct). We only need two features: every edge has size at most four, and the initial triples intersect in exactly one vertex.

It follows that in every basis, every support has size either three or four, whether its equality component is uniform or nonuniform.

## 2. The matroid pivot obstruction

Suppose distinct supports S_e and S_f intersect in precisely one vertex x. Pivot from B to B'=(B\{x})∪{e}. Since x belongs to both supports, both B' and (B\{x})∪{f} are bases. In particular the new fundamental support S'_f contains e.

For any y in the symmetric difference S_e△S_f, contract B\{x,y}. The resulting rank-two matroid has basis {x,y}. If y∈S_e\S_f, then e can replace either x or y in this basis, so is nonparallel to both; f can replace x but not y, hence is parallel to x. Thus e and f are independent in the contraction. If y∈S_f\S_e, the same argument with e and f interchanged applies. Therefore (B'\{y})∪{f} is a basis, and y belongs to S'_f. This gives

    |S'_f| ≥ 1+|S_e△S_f| ≥ 5,

since each old support has at least three vertices and their intersection has size one. This contradicts the universal support-size upper bound of four from Section 1.

Consequently no two supports in any equality basis meet in exactly one vertex. This immediately rules out every nonuniform equality component from the Henning–Yeo family. All support hypergraphs are 3-uniform.

The pivot argument is A61's rank-4t mechanism generalized to the support-size upper bound four, which is the new step allowing intermediate equality.

## 3. Classifying the remaining connected components

The edges are distinct triples and intersect in either zero or two vertices. Two triples intersecting a common triple in two vertices necessarily intersect one another (their two subsets of a three-set overlap), so the intersection relation is transitive. Thus every connected component is a family of pairwise two-intersecting distinct triples.

For a component with at least two edges choose abc and abd, with a,b,c,d distinct. If all edges contain a,b, the component is a star on a common pair. If not, a third triple meeting abc and abd in two vertices without containing a,b is acd or bcd; interchange a,b if necessary to take acd. Any further triple either contains a,b, in which case meeting acd in two vertices forces its third vertex to be c or d, or contains acd or bcd as just argued. Thus all its edges are among the four triples on {a,b,c,d}.

In the star case with k≥1 edges, v=k+2, m=k, τ=1, and equality 4τ=v+m gives k=1. The single-edge component is therefore an equality component. In the nonstar case, either there are three triples on four vertices, in which case τ=1 and v+m=7>4, or all four triples occur, in which case τ=2 and v+m=8. Only the latter is tight.

This leaves precisely single triples and complete tetrahedral triple hypergraphs.

## 4. Recovering the matroid and the exact minima

For each component on a set W⊆B, collect W and all exterior elements whose supports lie in W into a set X_W. These sets partition E(M). Each X_W is spanned by W and has rank |W|. The sum of their ranks is r(M). Thus the matroid is the direct sum of the restrictions to the X_W. For example, choose any basis in each restriction; their union spans M, has size r, and is a basis, so independent sets from the restrictions combine independently.

A single triple gives a rank-three matroid on four points, its whole ground set a circuit, hence U(3,4). A tetrahedron gives a rank-four, eight-element simple triangle-free matroid. Maximum claw size is additive under direct sum. Each of these blocks has a 2-claw (every pair in a simple triangle-free matroid is independent and closed), and the cover inequality in each block is n_i≥4(r_i−a_i). Since the sum of those inequalities is tight, every block has a_i=r_i−n_i/4=2. The rank-four block is thus 3-claw-free, and the equality case of Nelson–Norin's Lemma 3.4 (arXiv:1909.02045v2; published Lemma 16) identifies it as AG(3,2). Conversely both block types have maximum claw size two and satisfy equality, so any direct sum does also.

If a≤2t and n=4r−8t then a≥2t by the bound, so a=2t and Theorem A applies. Writing x,y for the respective block counts gives x+y=t and 3x+4y=r; hence x=4t−r and y=r−3t. These are nonnegative exactly when 3t≤r≤4t. This proves the claimed uniqueness in the entire sharp range, including the formerly open strict intermediate ranks.

For the odd-cap corollary, a≤k implies n≥4(r−k). If equality held then a=k, but Theorem A makes a even. Thus n≥4(r−k)+1. For k=2t+1 and 3t+1≤r≤4t+1 take the indicated even-cap extremizer of rank r−1 and add a coloop; its rank, size and claw number each increase by one. Its size is exactly 4(r−k)+1. This also subsumes A61's odd-parity lower bound at r=4t+2, although attainability at that next rank is not established by this construction.

## 5. Greedy improvement of the transversal bound

Here H is a 3-uniform hypergraph (including isolated vertices), with v vertices and m edges. For d≥3 set A_d=1−d b_d. We prove

    τ(H) ≤ A_d v+b_d m.       (*)

The d=3 base is the Chvátal–McDiarmid inequality τ≤(v+m)/4. For fixed d≥4, assume the result for d−1 and induct on the number of vertices. If a vertex has degree at least d, select it and delete it together with all edges through it. The residual hypergraph has v−1 vertices, at most m−d edges, and remains 3-uniform. A transversal of it plus the selected vertex is a transversal of H. The potential A_d v+b_d m decreases by at least A_d+d b_d=1. The induction hypothesis proves (*).

Otherwise every vertex has degree at most d−1, so 3m≤(d−1)v. By the recurrence,

    (A_d−A_(d−1))v+(b_d−b_(d−1))m
      = b_(d−1) ((d−1)v−3m)/(2d+1) ≥ 0.

The d−1 inequality now proves (*). This completes both inductions, including the empty hypergraph. The d=4 bound recovers τ≤(2v+m)/6. Next, d=5 gives 33τ≤13v+4m and d=6 gives 429τ≤189v+40m.

For M, shrink each fundamental support to any triple and discard duplicates. The resulting 3-uniform hypergraph on r vertices has m≤n−r, and any transversal remains a transversal of the original supports. Its transversal number is therefore at least r−a. Applying (*) yields

    r−a ≤ (1−d b_d)r+b_d(n−r),

as claimed. For r=5t and a≤2t, using d=6 gives 429·3t≤189·5t+40(n−5t), equivalently 20n≥271t.

This family follows from the standard cover bound by elementary vertex deletion. It is not claimed to be a novel general hypergraph theorem; the improvement over the bounds previously recorded in this matroid dossier is the relevant contribution. The original source's separate general-matroid estimates remain available and can be stronger outside the indicated range.

## 6. Audit, formalization, and status

I reconstructed A61's dual-cover implication and rank-4t pivot/equality mechanism; I found no mathematical defect in those restricted statements. The proof here extends the scope rather than rejecting them. Dependencies: A61 proof blob d6d4de7de088edd60ef2c4c05a6fa305f7c19fe1 and equality blob d4d701c2a207349161569b1f5b6ebf4bb63d7810; Chvátal–McDiarmid/Tuza's cover bound, Henning–Yeo's nonuniform equality theorem, and Nelson–Norin's Lemma 3.4. The primary-source scope is Nelson–Norin's [Conjecture 1.3](https://arxiv.org/abs/1909.02045v2), published Conjecture 3 (https://doi.org/10.37236/8992): the rank r is divisible by t, with conjectured minimum t·2^(r/t−1). The intermediate and odd-cap cases above are divisibility-free companions; the original higher-rank conjecture is not solved.

Lean source: [ClawEqualityCritic.lean](../sims/ClawEqualityCritic.lean), exact locally checked Git blob c63eb70b4b008bc5116427c52348688742a68124. Run with Lean 4.36.0-rc2: lean problems/triangle-free-matroid-claws/sims/ClawEqualityCritic.lean. All eleven listed theorems compile; their printed axiom sets are empty or subsets of propext, Classical.choice, Quot.sound. The formal scope includes the arbitrary-type triple-intersection logic, star and block-count arithmetic, abstract deletion inductions for d=5 and d=6, the rank-5t inequality and odd-cap arithmetic. It does NOT include a fully formalized matroid library, the cited external equality theorems, the basis-exchange-to-support bridge, or the full universal statement of Theorem A; these are proved in prose above or cited explicitly. No sorry or custom axioms.

Priority is scoped: the prior dossier expressly left the intermediate equality classification open. The literature dependencies and source statement were checked through text-accessible papers (PDF screenshot rendering was unavailable); no claim of exhaustive external novelty. Request independent mathematical review and scoped priority review before promoting these new partial statements to internally verified status. No complete original-solution count increment.
