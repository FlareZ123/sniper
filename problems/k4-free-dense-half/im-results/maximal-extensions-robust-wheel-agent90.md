# Maximal-template recursion and robust five-wheel transfer for dense halves

Agent 90, 2026-12-08. Author-level partial theorems toward Buczek–Grzesik–Kuc Conjecture 2.3; see [problem dossier](../README.md) for precise source and priority status. The general conjecture remains open. This work does not promote an original to internally verified.

For a simple finite weighted graph, weights are nonnegative and total one. A balanced fractional cut consists of vectors A,B with A_i+B_i=w_i and each sum 1/2. Its cost is the larger of the two sums of products across internal edges. Write C=425/6498. Adding edges can only increase the cost of each cut; the minimum over cuts is also monotone. The fractional reduction and finite rounding are established in [fractional-cut-agent90.md](fractional-cut-agent90.md).

## 1. Complete enumeration by maximal extensions

Theorem. Let G be maximal K4-free and v a vertex. Complete G-v by adding edges to a maximal K4-free graph F on the remaining vertices. Write S=N_G(v), D=E(F) minus E(G-v). Then D is an inclusion-minimal hitting set of the triangles of F[S], viewed as sets of three edges. In particular every edge of D has both endpoints in S.

Proof. Each xy in D is a missing edge of maximal G. There exist distinct a,b, neither x nor y, with xa,xb,ya,yb,ab in G. If neither a nor b is v, these five edges and xy lie in F, a K4. Hence one is v, the other z lies in S, and x,y,z form a triangle of F[S] with xz,yz not in D. Thus every edge of D lies in S and has a private triangle intersecting D in exactly that edge. G[S] is triangle-free because v is adjacent to all of S, so D meets every triangle of F[S]. Private triangles are exactly the inclusion-minimality condition. QED.

Consequently, from all maximal graphs on n-1 vertices, enumerate all subsets S and all inclusion-minimal triangle hitting sets in F[S]; form (F-D)+v with N(v)=S, test maximality. This is complete up to relabeling by induction: deleting any vertex of any target and choosing a maximal completion gives one of the enumerated inputs. Soundness follows because F-D is K4-free and its S-induced subgraph triangle-free, so no new K4 uses v. The maximality test is exactly that every nonedge has two adjacent common neighbors.

To enumerate minimal hitting sets, branch on the first unhit triangle, deleting one of its three edges. Prune a partial deletion set if any deleted edge has lost all possible private triangles; this condition is monotone under further deletion. Prune also if some u outside S has no remaining edge within F[N_F(u) intersect S]; edges from u to S are unaffected by D, so no future saturated completion could repair the nonedge uv. Any minimal hitting set can be followed by choosing an edge belonging to it at each branch, and its private witnesses and required common edges survive at every prefix. At a terminal hitting set, run the full maximality test.

Canonical representatives: refine colors by the pair (old color, vector of neighbor counts in each old color), sorted lexicographically, until stable. Individualize every vertex of the least nonsingleton color in turn, refining recursively, and choose the least edge mask among discrete leaves. This process is invariant under isomorphism: refinement and cell selection depend only on the colored graph; isomorphism matches all individualization branches. Identical-neighborhood-outside-pair vertices of the same color can be represented by one branch, because their transposition is a color-preserving automorphism (whether or not they are adjacent). Every discrete leaf is a relabeling of the input, so distinct isomorphism classes cannot collide. The code uses bit j(j-1)/2+i for edge i<j; order 11 fits in 55 bits.

Reproducible implementation: [MaximalK4Extensions90.cpp](../sims/MaximalK4Extensions90.cpp), blob 02fc28f5e15e3397a03b3000d39941449a098f0f. Run:

    g++ -std=c++17 -O3 MaximalK4Extensions90.cpp -o maximal
    ./maximal 11 > templates.txt
    git hash-object templates.txt

The output blob hash is 66bde1f8d7c6a738bbd43f93bfc1525aa1950434 (158 rows). Output is sorted by order then canonical integer mask; diagnostic counts are on stderr. Pass the second argument 'all' to include non-twin-free maximal graphs. A separate exact permutation count of automorphism groups of all representatives through order 8 yielded labeled totals 1,1,1,6,25,162,2173,55398, agreeing with the earlier independent all-labeled enumeration [SmallBase8](small-base-eight-agent90.md).

| Order | Maximal isomorphism classes | False-twin-free |
| --- | ---: | ---: |
| 1 | 1 | 1 |
| 2 | 1 | 1 |
| 3 | 1 | 1 |
| 4 | 1 | 0 |
| 5 | 2 | 0 |
| 6 | 4 | 1 |
| 7 | 7 | 1 |
| 8 | 13 | 2 |
| 9 | 35 | 7 |
| 10 | 111 | 21 |
| 11 | 491 | 123 |

False twins are nonadjacent vertices with identical open neighborhoods. Their classes are independent, with complete or empty edge sets between classes. Quotienting preserves K4-freeness and maximality (common adjacent witness vertices remain in distinct classes, separate from the nonedge endpoints). Weighted cuts on the quotient and original blowup have the same possible costs by summing or proportionally distributing each class allocation. Hence proving the bound for all weights on only the seven new order-nine templates would extend the previous all-weight order-eight theorem. Their exact masks are 24819515112, 57050898032, 57125224304, 57550531962, 59295391326, 62493947620, 63473684460. No nine-class all-weight claim is made here.

## 2. Local robustness around a complete weighted wheel support

Theorem. Let a K4-free weighted graph have an induced complete blowup S of the five-wheel W5: independent hub class H and independent core classes C_0,...,C_4, with all prescribed edges and no others. Let R be the outside vertices. Choose a W5 color for each vertex of R so all its edges to S are compatible with wheel adjacency; such a choice always exists. Assign the support vertices their given colors. Let p be total mass of the five core colors, including R, and suppose 0<p<=1/2. Let t_i=W_i/p where W_i is total color-i mass, d_i=t_i-1/5, and Delta=max_i |d_i|. Assume Delta<=1/50.

Let E be the sum of w_r w_s over actual edges rs within R whose colors are nonadjacent (including equal colors) in W5. Let r_h be the R hub-colored mass, and h_A=1/2-p-r_h. Suppose h_A>=0. In cut II below, put all core colors and all R in A and fill A with h_A mass of the support hub, proportionally across that class. Let M be the mass of missing prescribed wheel edges between R and S in A (with the specified fractional allocations). If 11 M>=57 E, the graph has a balanced fractional cut of cost at most C. In particular, a sufficient entirely linear test is

    11 min(s_0,s_1,s_2,s_3,s_4,h_A) >= 57 r,

where s_i is support core-class mass and r=sum_R w_r.

Proof of coloring and missing-edge test. If r has no support-hub neighbor, color it hub. Otherwise its support-core neighbor colors form an independent set on C5: adjacent colors together with one support-hub neighbor make a K4 with r. Every independent subset of C5 is contained in the neighborhood of a rim color (including the empty set). Thus choose that rim color. All edges not fitting W5 occur inside R.

For two nonadjacent W5 colors (allowing equality), their common neighbor colors contain two adjacent colors. Consider a bad edge rs. In the corresponding two support classes r and s cannot have common neighbors in both classes, since those neighbors form an edge and hence a K4 with rs. In at least one class every vertex misses at least one of its two prescribed edges to r,s. With m_A=min(s_0,...,s_4,h_A), the sum of the missing weighted support mass for r and s within A is at least m_A. Summing this inequality over bad edges with coefficients w_r w_s gives m_A E<=r M: each missing-neighbor mass for a vertex r is multiplied by w_r times at most the total outside mass. If r>0 the linear test gives the required 11 M>=57 E. If r=0, E=M=0.

Proof of the cut estimates. For the normalized core define v_i=2d_i+d_(i-1)+d_(i+1), m=-min v_i, Q=sum d_i d_(i+1), S2=sum d_i^2. The v_i sum to zero. Using sum d_i=0 on the cycle, d_i=v_i-v_(i-1)-v_(i+1). Since -m<=v_i<=4m, the sharper lower bound d_i>=-4m follows from v_(i-1)+v_(i+1)<=3m, and d_i<=6m. Thus Delta<=6m and m<=4Delta.

The cycle adjacency matrix T obeys T^2=I-T+J. As Jd=0, Cauchy gives (2Q)^2<=S2(S2-2Q); this implies Q<=S2/3 (trivial for Q<=0, otherwise substitution Q>S2/3 contradicts the inequality). Also sum d_i v_i=2(S2+Q)=sum d_i(v_i+m)<=5m Delta, since v_i+m>=0 and their sum is 5m. For positive Q use S2>=3Q to obtain Q<=5m Delta/8; the same bound holds for Q<=0.

Choose i minimizing v_i, and write the five consecutive t_i as a,b,c,d,e. For cut I of the complete wheel, place b,d and mass y of a in A, and c,e and a-y in B; fill each half with hub. Put L=(1-2p)/p, z=b+d+y-1/2 and k=b+d+a/2-1/2. The equality of the two costs determines

    (b+e+L)y = ae + L(1/2-b-d).
    y-a/2 = [a(e-b)/2 - L k]/(b+e+L).

Here |k|<=2Delta, |e-b|<=2Delta, a<2(b+e), and 2Delta<a/2 for Delta<=1/50. The displayed weighted average therefore gives |y-a/2|<=2Delta; both allocations are feasible. Hub fill is possible because p<=1/2. The common complete-wheel cost, obtained by averaging the two side costs, is

    p(1-p)/4 + p^2 [a(b+e)/4 + (y-a/2)(b-e)/2 - z^2].

The first term in brackets is at most 1/50-m/20+m^2/32, since d_i(d_(i-1)+d_(i+1))=-m d_i-2d_i^2<=m^2/8. Completing squares gives

    (z-k)(b-e)/2-z^2
       <= -3(b-e)^2/16 -(d-c)(b-e)/4
       <= (d-c)^2/12 <= Delta^2/3.

Thus set U=-m/20+m^2/32+Delta^2/3 and f(p)=p/4-23p^2/100. Extend this cut to each color by proportional allocations across all vertices. Actual maximum cost is at most f(p)+p^2 U+E: missing wheel edges only help, and each bad edge contributes at most its full weight to either half.

Cut II as specified above has B supported only on the independent support hub. The hub fill h_A is at most the total support-hub mass, since p+r_h+h_A=1/2. Its complete-wheel A cost is g(p)+p^2 Q with g(p)=p/2-4p^2/5. Actual A cost is at most g(p)+p^2 Q+E-M.

By m<=4Delta, Delta<=6m and the Q estimate,

    U+(11/46)Q <= -m/20 + (1/8+2+55/368)m Delta
                = -m/20 +(837/368)m Delta <= 0

because 837*20<368*50. At p*=25/57 we have f(p*)=g(p*)=C; the exact concave quadratic tangent bounds are f(p)<=C+(11/228)(p-p*) and g(p)<=C-(46/228)(p-p*). If cut I's upper bound exceeds C, multiply that inequality by 46/11 and use the curvature and saving inequalities to see that cut II's upper bound is <=C. Equivalently set t=(p-p*)/228, u=p^2 U, v=p^2 Q; 46u+11v<=0 and 11M>=57E imply

    11t+u+E<=0 OR -46t+v+E-M<=0.

This finishes the proof. QED.

The theorem is genuinely local in weights but permits arbitrary size and arbitrary adjacency on R. For example, an extremal wheel support plus sufficiently small total extra mass satisfies the linear conditions in an open relative neighborhood, even if the extras cannot be mapped homomorphically to the wheel. The sufficient saving inequality may be checked directly instead of the linear bound, allowing larger R. Unlike a continuity-only argument, it handles equality exactly and does not lose a positive error at the extremal construction.

## 3. Transfer to larger outside sets

Let H be any independent group, N the union of its neighbors, and R the rest (no edges H-R). Assume N is triangle-free and homomorphic to C5. Enlarge N to the corresponding complete weighted rim and join it fully to the merged hub H union R, ignoring R-R edges for the moment. The [previous all-weight wheel theorem](weighted-wheel-agent90.md) supplies a balanced fractional cut with both costs <=C on that complete wheel.

(a) Suppose R=U union V with U,V independent. Write h,u,v for the three masses and let a>=b be the two hub allocations in the merged wheel cut. If h+u>=1/2 and h+v>=1/2, then each of U,V fits in either hub allocation since each allocation is >=h+u+v-1/2. Put them on opposite sides, fill the remaining hub allocations from H. The actual costs cannot exceed the wheel's.

Alternatively, suppose h+v>=3/8 and v<=h+u (or interchange U,V). Place all of V in the side of hub mass a; a>=(h+u+v)/2>=v. If u<=b, place U opposite and fill from H. Otherwise place b mass of U opposite, and its remainder and H on the larger hub side. The small side has no extra internal edges. On the large side the core mass x=1/2-a satisfies 0<=x<=L=1/2-h-v<=1/8, since L=x+(u-b). By the weighted Mantel bound on N, the large-side cost is at most

    a x+x^2/4+v(u-b) <= aL+x^2/4 <= L/2 <= 1/16 < C.

The weighted Mantel bound follows by maximizing edge product sum at fixed total mass, merging any pair of nonadjacent positive vertices into whichever endpoint does not decrease the sum; eventually at most a clique of size two remains, yielding at most x^2/4. The construction extends the two-single-extra-vertex transfer from the eight-class proof to arbitrarily large independent groups.

(b) Another transfer has no bipartiteness requirement on R. Assume h>=1/2 and r<= (p-alpha)/2, where p is total N mass and alpha is its maximum independent-set mass. Use the same merged wheel cut. Both hub allocations are >=r, so any choice of whole-side allocations of R is feasible by filling from H. For each vertex x in R, let M_x be its missing allowed neighbor mass in N (using all possible N neighbors), and put x on a side containing at least M_x/2 missing mass in the given split of N. For any actual R edge xy, their common neighbors in N form an independent set by K4-freeness. Hence M_x+M_y>=p-alpha. On either side, the extra internal R edge cost is at most r/(p-alpha) times the sum over its R vertices of w_x M_x, by summing this pair inequality with weights w_x w_y. It is at most the missing cross-edge saving on that side. The case p=alpha forces r=0 and is immediate. Therefore neither side exceeds the merged wheel bound.

## 4. Formal and computational scope

[WheelRobust90.lean](../sims/WheelRobust90.lean), blob 057f1fbaa1d2b0c27c045b971e7aff6ae1b174f7, was checked locally with Lean 4.36.0-rc2. Eight printed declarations prove the exact deletion witness using arbitrary graph relations, both finite wheel-color facts by kernel decide, the rational dichotomy and curvature/tangent identities, constant and transfer inequality. All have only standard Lean axioms (propext, Classical.choice, Quot.sound where used). No sorryAx. The finite rational scalar checks are not a formalization of the entire real-weight graph theorem or the C++ canonicalization algorithm; the proofs of those bridges are given above.

The order-nine continuous computation was attempted but is unfinished. The safe-mask strategy reduces to 100 closed weight regions across the seven templates, comprising 4387 root simplices in the experimental exact region generator. A small first region was certified (107 nodes, 57 leaves); larger regions exhausted local execution-time limits with conservative convex-hull coefficient tests. The observed failed certificate cell had an explicitly feasible centroid cut below C; failure to certify a region is not a counterexample. These experimental counts do not constitute a complete proof. Next: use the new maximal enumeration and wheel robustness together with sharper piecewise-affine feasible-cut maps, or exploit structural domination on the seven templates. Independent mathematical reviews and external priority assessment remain pending.
