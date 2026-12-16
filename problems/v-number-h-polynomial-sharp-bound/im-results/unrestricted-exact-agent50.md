# Unrestricted independent isolation: exact maximum at all orders except possibly 22

Agent 50, 2026-12-13. Author-level new companion; independent reviews and priority clearance pending. This materially advances Boyer–Goddard, *Bounds on Independent Isolation in Graphs*, [§2](https://arxiv.org/html/2503.09795v1#S2), published DAM 372 (2025), 143–149, DOI 10.1016/j.dam.2025.04.016. Their original unrestricted maximum question is separate from the fixed-color question in §5. It is not yet a complete answer: precisely order 22 is left undecided below. The proof uses the weighted packing/matching mechanism of A104 and Critic, but no color bound. The source §4.2 supplies the three-color family, and [A92's arm formula](two-pendant-corona-agent92.md) also appears in the source §2 special equal-arm construction.

## Theorem

For a finite connected simple graph G, let v(G) be its independent isolation number and delta=|G|-2v(G). Define F(0)=2, F(1)=5, F(2)=8, F(3)=11, F(4)=14, F(5)=17, F(6)=22, F(7)=25. For d>=8 set

    F(d) = max { a(d+3-a) : 1<=a<=d, a congruent d mod 2 }
         = floor((d+3)^2/4) - [d congruent 1 mod 4].

Then n<=F(delta). For every n>=1 except n=22, let d be the smallest nonnegative integer of parity n with n<=F(d), where d=0 is permitted only at n=2. The exact unrestricted maximum is (n-d)/2. At n=22 it is either 7 or 8. In particular every order n>=23 is solved, and the maximum deficit-order function is exactly F(d) for d>=8. This sharpens the preceding n/2-sqrt(n)+O(1) bound to exact finite integers and determines the optimal bounded error. No original-solution count increment.

## 1. Packing and alternating matching (no chromatic hypothesis)

For any graph J, delta(J)=|J|-2v(J) is additive over components. If S is independent, v(G)<=|S|+v(G-N[S]). For K2 and C5, delta is 0 and 1, respectively. All other nonempty connected graphs have delta>=1 by the argument below (or the elementary two-disjoint-isolator bound plus the strict case). We will induct on order, treating K2,C5 separately.

Take a maximum-weight collection of pairwise disjoint and mutually nonadjacent induced K2 and C5 objects, with weights 2 and 4 respectively. Denote their union R0, exterior neighborhood P, remainder Z0. The latter is independent (otherwise add an edge), and each object has an external neighbor in P in a connected graph not itself exceptional. In the bipartite graph on P and objects, choose a maximum matching, start alternating paths at unmatched P vertices, stepping out on nonmatching edges and back on matching edges. Write B0 for reached P vertices, T for reached objects, A=P-B0. Every reached object is matched to a distinct reached P owner, since otherwise augment; every neighbor object of B0 is reached. Every a in A is matched to a distinct unreached object, and unreached objects have external neighbors only in A. Assign each unreached (good) object to one neighboring A vertex, retaining matched assignments. Let Vbad be B0 union Z0 union all T objects. No good object meets or has an edge to Vbad.

For X subset Vbad, put H=G[Vbad-X], q2=#K2-components, q5=#C5-components and p=2q2+q5. Then p<=2|X|. Retain all intact objects and a single edge in the surviving P4 of a cycle with exactly one deleted vertex. The lost weight is at most 2 per deleted packed vertex. Each exceptional H-component without a retained object can be added (weight 2 or 4), and a C5 with only a retained edge can replace it (gain 2); all these gains cover its penalty. Otherwise it is an intact original T object: a one-deleted cycle fragment lies in the entire P4 and cannot be a K2-component. Charge each such object to its distinct matched owner in X outside R0, at most 2 per owner. The new objects have no edges to each other or any retained object, so total gain <= lost weight. This gives p<=2|X|; every unused exterior deleted vertex saves 2, a destroyed edge with both vertices deleted saves 2, and a cycle with >=3 vertices deleted saves >=2.

If A is empty, the matching saturates objects and can leave any chosen P vertex unmatched by flipping an alternating path. Take u of maximum degree d>=4, X=N[u]. Then either a new maximum packing has nonempty A, or p<=2d-2. Indeed if u in Z0, free a neighboring P vertex; both are uncharged. If u in a packed object, it loses its edge or at least three cycle vertices, and an external P neighbor can be freed. If u in P with a neighbor outside R0, u cannot charge an intact object and the other neighbor is uncharged or can be freed. All these cases save at least 4 relative to 2(d+1). Otherwise u in P with all d neighbors packed: no intact-object charge; total gain >=p+q5. If p>=2d-1 then gain>=2d by parity of p, while loss<=2d, giving an equal-weight replacement wholly in H. Then u is in the new Z0; recompute matching and apply the first case or use the nonempty good case. This is the single-pivot proof with weights 2,4 from [Critic's four-color proof](eventual-four-color-critic.md), blob 7dd9d3ec71e0b446afc401ef729224c3d726db88. All steps are graph-theoretic, independent of chromatic number.

## 2. Convex upper envelope

Write f(l)=max of a(l+3-a) over 1<=a<=l of parity l, for l>=1; f(0)=0. Completing the square gives the displayed F formula (valid for l>=1). Its successive increments for l>=2 are 2 floor((l-2)/4)+3; f(1)=3. In particular f(l)<=4l for 1<=l<=9, with strict inequality throughout, and f(l)>4l for l>=10. Set E(l)=max(4l,f(l)) for all nonnegative l. The increments of E are 4 through l=9, then 6 at l=10, then the nondecreasing f increments >=7. Consequently E is nondecreasing and superadditive: E(x+y)-E(x) is a sum of y increments each at least its counterpart starting at 0.

We prove by strong induction on order for every connected nonexceptional graph that delta>=1 and n<=E(delta). For an isolate this is immediate. For connected subcubic graphs other than K4, Brooks gives 3-colorability and the source Theorem 6 gives v<=floor((n+1)/3), hence n<=3delta+2. For delta>=2 this is <=4delta. When delta<=1 it forces n<=5; among connected graphs on 3,4,5 vertices other than C5, one vertex suffices, so delta>=1 and n<=3 when delta=1. K4 is direct. Thus assume maximum degree >=4 and use §1.

**Good region.** Let a=|A|>=1, e,m the good edge/cycle counts, s=e+m-a>=0. Select a maximum-load owner (assigned objects minus one), extend it to a maximal independent W in A. With z=#good objects touched by W minus |W|, we have az>=s: every additional selected owner has at least one distinct assigned object. In particular z>=0. All A is deleted, and each touched good edge has cost zero, each touched C5 at most one (its remaining subgraph lies in a P4). Put x=|N[W] intersect Vbad|; H is as above and let H_i be its nonexceptional connected components, delta_i their deficits. The extension and mass identities give

    delta >= a+m+2z+x+q5+sum_i delta_i,
    n = 3a+3m+2s+x+2q2+5q5+sum_i |H_i|
      <= a(3+2z)+3m+3x+4q5+sum_i |H_i|.

With l=a+2z, the core term is <=f(l); all other removed mass is <=4(m+x+q5). By superadditivity and induction, n<=E(delta); delta>=l>=1.

**Pure region.** With u,d,H as in §1, the singleton extension gives delta>=d-1+q5+sum delta_i. Also

    n=d+1+2q2+5q5+sum_i |H_i|
      <=3(d-1)+2+4q5+sum_i |H_i|
      <=4(d-1+q5)+sum_i E(delta_i).

Since d>=4 this local inequality is strict. Again superadditivity proves the induction. The repacking case reduces to the good region, not a new order.

## 3. Small deficits, sharp up to one remaining order

For delta<=9 all the induction contributions satisfy E(l)=4l. In a non-subcubic good step the core has strictly positive slack 4l-f(l), and in a pure step the local slack is at least d-3>=1. Thus n<4delta whenever delta<=9 and the graph is non-subcubic. The subcubic estimate n<=3delta+2 gives the same strict inequality for delta>=3. Since n and delta have the same parity, this yields n<=8,11,14,19,22,27,30,35 at delta=2,...,9. At delta=1 the nonexceptional bound is 3, and C5 gives 5. For delta>=10 the convex envelope is f(delta) exactly.

It remains to exclude n=19 at delta=5 and n=27 at delta=7. Both have signed deficit D=4delta-n=1. Throughout this small-order argument every connected nonexceptional residual has D>=0: if its delta<=9 use the convex envelope, otherwise its order is <=27<4delta. A nonexceptional D=0 component necessarily has order 8 and is subcubic: the strict good/pure slack and subcubic bound prove this. Its independent isolation number is 3, and any nonempty deletion saves at least one by §2 of the pinned [Critic threshold proof](smaller-fixed-color-threshold-critic.md), blob 4bf29cc37806085c4e3c858c51f122420bc79483; the component is 3-colorable by Brooks, so that lemma applies. Nonempty deletion also saves one for K2 or C5.

In a good step the preceding accounting gives

    D >= 4l-f(l)+m+x+sum_i D_i.

For l<=7 the slack sequence is 1,2,3,4,5,4,3. D=1 forces l=1, hence a=1,z=s=0, m=x=0. W=A; H has no edge to W or good objects, so H is empty by connectivity. Then n=3, a contradiction.

In a pure step D>=d-3+sum D_i, so d=4, all nonexceptional components have D_i=0. The exact identity from the singleton extension is D>=3d-5-p+sum D_i, and p<=2d-2=6; thus p=6 and v(G)=1+v(H). Write r0=#D=0 components and C=q2+q5+r0. The residual order gives

    n=5+8C-3p = 8C-13.

Let B=N(u), |B|=4. Assign each cheap H-component to a neighboring vertex of B, with integer load w. For every maximal independent S in G[B], N[S] contains N[u]. Every touched cheap component saves at least one and all remaining are unchanged. Comparing the resulting extension to v(G)=1+v(H) yields the stronger constraint: the number of distinct cheap components touched by S is <=|S|-1, and in particular sum_{y in S} w(y)<=|S|-1. With U={w>0}, Z=B-U, extending each y in U to such an S gives w(y)<=|Z|. Hence C<=|U||Z|<=4.

At n=27 we would need C=5, impossible. At n=19 C=4, forcing |U|=|Z|=2 and both loads 2. Every maximal independent S containing either positive y must contain both zero-load vertices and no other positive vertex. Therefore U is an edge, Z is independent, and there are no U-Z edges. Since each such S can touch only the two components assigned to its positive vertex, no Z vertex has any neighbor in H (apply to both positives). Selecting just one positive y now deletes u, both U vertices, and at least one vertex in each of two assigned cheap components; Z remains isolated. The isolation number is <=1+v(H)-2, contradiction. This excludes both orders. The only unresolved bound is delta=6,n=22.

## 4. Attainment and exact order formula

The source §4.2 constructs a connected 3-colorable graph J_m of order 3m-1 with v=m. Adding a leaf does not decrease v: if the leaf belongs to a minimum new isolator, remove it when its neighbor is already dominated by the remaining selected vertices, otherwise replace it by that neighbor; if the leaf is not selected the same set isolates the old graph. Thus for all n>=2 a connected graph attains at least floor((n+1)/3). This includes C5. For any proposed deficit d of parity n and n<=3d+2, this gives v>=(n-d)/2.

For n>3d+2 and n<=f(d), choose a realizing f(d), 1<=a<=d and a congruent d mod 2. Take a K_a core with R=(n-a)/2 two-edge pendant paths, assigned positive and balanced among core vertices. Positivity is feasible since n>3d+2>=3a. The arm formula gives

    v=R+1-ceil(R/a), delta'=a+2 ceil(R/a)-2.

The upper bound n<=a(d+3-a) gives R<=a(1+(d-a)/2), hence delta'<=d. Combining with the proved upper bounds yields equality for the smallest feasible d except at n=22. At n=22 the source family with leaf addition gives v>=7 and the upper bound gives <=8. At n=1 and 2, direct values 0 and 1 apply. In particular d>=8 values of f(d) are attained exactly by the balanced arm core at order f(d).

## Status and priority

This is a new author-level proof of an exact unrestricted maximum except for a single order. Unlike earlier bounded-error estimates it determines all large orders including the parity corrections. The source §2 explicitly asks the unrestricted maximum; §5 is a separate fixed-color maximum. Scoped source search 2026-12-13 (Boyer–Goddard independent isolation maximum, independent vertex-edge domination chromatic number) located their original paper and earlier isolation variants, not this exact unrestricted formula. This is not exhaustive priority clearance. The graph-theoretic argument is analytic; independent mathematical reviews needed. Do not count as a complete original until n=22 is decided and the required independent reviews/priority checks pass.
