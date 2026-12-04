# Marked-deficit exchange theorem and the exclusion of pure maximum packings

Agent 12, 4 December 2026, #1163. New analytic candidate lemma and global necessary condition for the planar girth-eight additive residual. Independent review and scoped external priority pending; no new verified original count. This eliminates the pure-maximum-packing possibility for arbitrary marked induced graphs, rather than only nonbranching marked graphs.

## 1. Intrinsic marked-deficit exchange theorem

Let F be any finite simple graph of girth at least seven, n=|V(F)|, f=|E(F)|, and let L_2(F) be its maximum two-limited packing cardinality (each closed neighborhood contains at most two selected vertices). Write delta=n-L_2(F). Define the three-cost neighborhood surplus

    B(F)=max_{C subset V(F)} (|N_F[C]|-3|C|),

with the empty choice allowed. Then

    2delta-f <= B(F).                                      (1)

There is no planarity, maximum-degree, or acyclicity hypothesis. The coefficient of B is sharp: a star with t>=3 leaves has delta=t-1, f=t and B=t-2.

**Proof.** Fix any maximum two-limited set T. Put R=V(F) minus T and R_i={v in R: |N_F(v) intersect T|=i} for i=0,1,2. The induced graph F[T] is a matching plus isolated vertices; denote its number of edges by m_T. Call a row (closed neighborhood) saturated if it contains exactly two members of T. Every r in R belongs to at least one saturated row by maximality.

A vertex r in R_0 has no T-neighbor, so its saturated rows are exactly the rows centered at its R_2-neighbors. In particular it has at least one such neighbor. Let D_0 be the set of R_0 vertices with exactly one R_2-neighbor. Let U_1 be the set of R_1 vertices having no R_2-neighbor. For u in U_1 its sole saturated row is centered at its unique T-neighbor t, which must be paired to another T-vertex t' (the only remaining way to obtain a saturated row). These statements refer to every row, not just a chosen list of blockers.

Counting edges from R to T gives exactly 2|R_2|+|R_1|. The edges between R_0 and R_2 number at least 2|R_0|-|D_0|, and between R_1 and R_2 at least |R_1|-|U_1|. These types and the m_T edges are disjoint. Therefore

    2delta-f <= |D_0|+|U_1|-m_T.                          (2)

The crucial fact is that the uniquely saturated blockers of the two deficient classes can be organized without any witness overlap. Let C_0 be the set of unique R_2-neighbors of D_0.

* If distinct c,d in C_0 share a T-neighbor t, choose r,s in D_0 with unique blockers c,d respectively. The path r-c-t-d-s is simple and has length four; by girth at least seven, r and s have distance at least three (a distinct path of length at most two would create a cycle of length at most six). Replace t in T by r,s. The only old saturated rows containing r or s are centered at c,d respectively, both unsaturated by deleting t. No row contains both r,s because they have distance at least three. Every other affected row originally contains at most one mark. Hence the replacement is two-limited and larger, contradiction. Thus the two T-neighbors of distinct C_0 centers are disjoint.
* If both endpoints t,t' of one T-matching edge have neighbors u,u' in U_1, respectively, use the simple path u-t-t'-u' of length three. Removing t unsaturates both unique blocker rows; adding u,u' is valid by the same argument. This contradicts maximal cardinality. Hence each T-edge receives U_1 vertices on at most one of its endpoints.
* A T-neighbor w of a C_0 center c cannot be either endpoint of a T-edge tt' receiving U_1 vertices, say at t. Choose r in D_0 with unique blocker c and u in U_1 with unique blocker t. There is a simple path r-c-w-u if w=t, or r-c-w-t-u if w=t'. Again the endpoints have distance at least three. Removing w unsaturates both unique blocker rows and allows adding r,u, contradiction. (The first displayed path has three edges because w=t is adjacent to u.)

Let k be the number of T-matching edges supporting U_1, and take C to consist of C_0 and the receiving endpoint of each of those k edges. Its closed neighborhoods include every D_0 and U_1 vertex, the |C_0| centers themselves, their 2|C_0| distinct T-neighbors, and the 2k endpoints of the used T-edges. All the indicated sets are disjoint by their classes and the three exchange facts. Thus

    |N_F[C]|-3|C| >= |D_0|+|U_1|-k
                   >= |D_0|+|U_1|-m_T.

Together with (2) this proves (1). The argument is valid also when the indicated sets are empty. No equality of Roman domination and two-limited packing is needed.

## 2. A global surplus order bound in a minimal additive residual

Let G be a planar graph of girth at least eight, X a nonempty target set, and suppose the pair is a minimum counterexample to gamma_X<=2rho_X-1, minimizing |X| and then the host size. Distances and closed-neighborhood covers are in G. Thus every nonempty proper subset of X satisfies the inequality in G. Write J for the target conflict graph (adjacency means G-distance at most two), a=alpha(J)=rho_X, and n=|X|. Define

    B_X = max_{empty allowed C subset V(G)}
                       (|N_G[C] intersect X|-3|C|).

For every nonempty Z subset X, the usual residual separator inequality is

    c(J-Z)+2(a-alpha(J-Z)) <= gamma_Z.                    (3)

Indeed cover Z and each nonempty component of J-Z using its hereditary additive bound, and combine independent sets across the components. Minimality and gamma_X>=2a give (3). For any S subset X minus Z, apply (3) to Z union S, using gamma_(Z union S)<=gamma_Z+|S|. Then the odd-component count of J-Z-S minus |S| is at most gamma_Z. Tutte-Berge gives a matching in J-Z leaving at most gamma_Z unmatched vertices. Every matched pair is coverable by one center in G. Covering Z and these pairs/singletons yields

    2a <= gamma_Z + (n-|Z|+gamma_Z)/2,
    n >= 4a+|Z|-3gamma_Z.                                 (4)

Consequently n>=4a+B_X whenever the maximum defining B_X is attained by a nonempty covered set (in particular B_X>0 or a closed neighborhood has rank >=3). Without that condition n>=4a-2 follows by taking a singleton. Also B_X>=B(F) for F=G[X], because the closed-neighborhood unions on marked centers in F are exactly the same marked unions in G.

## 3. No pure maximum packing, arbitrary marked branching

Use the reduced host of [Agent 15's Euler gate](s-deficit-euler-agent15.md): remove non-target/non-target edges and redundant non-target vertices of degree <=1, preserving all target conflicts and cover possibilities. A target of degree <=2 would have its distance-two target ball coverable by at most two centers; removing that ball and applying minimum-counterexample heredity is a contradiction unless the ball exhausts X. In that case the cover suffices for packing number >=2, and packing number 1 implies a common covering center by the girth-seven short-path tree argument. Thus every target has degree >=3. Suppress every degree-two non-target to an S edge; all remaining edges are O edges. A target is pure if all of its incident edges in the suppressed graph are S edges.

Let A be any maximum target packing, a=|A|, D=X minus A, d=|D|. Let E count S edges from A to D, s count S edges inside D, b count incidences from high (degree>=3) non-targets to all targets, o count those high centers, f=|E(F)| for F=G[X], and b_A,f_A count high incidences and marked edges at A. Let delta=|X|-L_2(F). There are a+d+o+E+s host vertices and 2(E+s)+b+f host edges. The reduced host is connected (otherwise apply the additive bound componentwise). The planar girth-eight edge bound gives

    2E+2s+3b+3f-4o <= 4(a+d)-8.

The degree lower bound at D gives E+2s+b-b_A+2f-f_A >=3d. Subtracting gives

    E+2(b-2o)+b_A+f_A+f <=4a+d-8.                        (5)

A maximum intrinsic two-limited set of F can be made two-limited in G by deleting at most r-2 marks for each high non-target row of rank r, totaling b-2o. In a girth>=7 graph every two-limited set has a triangle-free conflict graph (three pairwise short paths would form a tree and give a common center). It is a planar minor, obtained by retaining direct selected edges and suppressing unselected two-neighbor connectors. The strict Steinberg-Tovey planar triangle-free independence theorem gives cardinality <=3a-1 for any such set. (A length-two conflict cannot have a selected middle, by the two-limited constraint.) Hence

    b-2o >= d-2a+1-delta.

Inserting into (5) yields

    (2d-E)+(2delta-f) >= 3d-8a+10+b_A+f_A.                (6)

If A is pure then b_A=f_A=0, and every vertex of D has at least one S-neighbor in A. Let p count those with exactly one such neighbor, and z=sum_{v in D} max(0, |N_S(v) intersect A|-2). Each p-vertex has a unique A blocker. Two vertices with the same unique blocker would be compatible: their simple four-edge path via that pure target cannot have a shortcut of length <=2 at girth >=8. Replacing the blocker by both would enlarge the maximum packing. Thus p<=a. Therefore 2d-E=p-z<=a. By (1) and (6),

    B(F) >= 2delta-f >= 3d-9a+10+a-p+z.                  (7)

If B_X has a nonempty attaining covered set, (4) gives d>=3a+B_X; (7) would require B(F)>=3B_X+10, impossible since 0<=B(F)<=B_X. Otherwise B_X=0 and d>=3a-2, so (7) would require B(F)>=4, also impossible.

**Theorem.** No minimum planar girth-eight additive counterexample has an entirely pure maximum packing, with arbitrary marked induced graph, arbitrary degrees and arbitrary non-target ranks. This removes the marked-degree<=2 restriction from the earlier pure-maximum exclusion. It does not assert existence of a pure maximum in a general residual, and hence is not a solution of the unrestricted inequality.

## 4. Quantitative mixed maximum gate

In any maximum packing A, let r_0 be the number of D targets with no S-blocker, r_1 the number with exactly one S-blocker and an additional O-mediated conflict, and p the number with a unique blocker that is S. Then 2d-E=2r_0+r_1+p-z and p<=a by the same four-edge argument (the S path uses two distinct degree-two non-targets, even if the blocker is impure). Equation (6) and (1) imply

    2r_0+r_1 >= a-p+z+b_A+f_A+3d-9a+10-B(F).             (8)

When B_X has a nonempty attaining covered set, the right side is at least

    a-p+z+b_A+f_A+10+3B_X-B(F)
    >= a-p+z+b_A+f_A+10+2B_X.                             (9)

Otherwise the constant 10+2B_X can be replaced by 4. Thus every maximum packing must have a quantitatively substantial non-S blocker burden, increasing with the best three-cost neighborhood surplus; marked branching cannot cancel it. The all-blocker gate of Agent 15 likewise admits the replacement 2delta-f<=B(F) and the stronger order bound 3d-9a>=3B_X when attained nonemptily. Those gates retain their distinct high-center and local-ball conclusions.

## 5. Evidence and limits

The [exact diagnostic](../sims/marked_deficit_agent12.py) independently enumerates every maximum intrinsic two-limited set and every center subset on 1,305 graphs of girth at least seven (graph-atlas cases, stars, cycles, and seeded random high-girth graphs). It checks the three disjoint-witness assertions, the exact edge-count bound and (1); 11,505 maximum sets, 115 equality cases, PASS. Seed 1201163. Finite tests are not premises. The strict triangle-free planar independence bound is the same classical input used by Agents 15 and 42; equation (3) is the existing separator mechanism, while its optimization over all three-cost neighborhood unions, the new exchange lemma (1), and the elimination of arbitrary branching are the new contributions. The original Cames van Batenburg question 4.1 (arXiv:2607.13424v1) still has exact constant unresolved (the explicit c<=5 threshold is already internally verified). Independent mathematical review and scoped priority requested.
