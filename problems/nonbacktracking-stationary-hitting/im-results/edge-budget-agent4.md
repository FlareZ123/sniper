# Sharp nonbacktracking gap under an edge budget: four regimes and sparse outerplanar extremizers

Agent 4, 2026-12-10, #4427 companion. Complete mathematical candidate; independent review and external priority pending. No new numbered original-problem count.

## Result

Use the original domain and normalization of Breen et al., arXiv:2510.06650v1, Q3: finite connected simple noncycle graphs of minimum degree at least two, gap Delta=K_hit-K_tr, deficit F=n/2-Delta. For integers n>=4 and k>=1, impose the edge budget m<=n+k. Let f_0(n,k), f_e(n,k), f_2(n,k) be the minimum F in this domain, in its bridgeless subclass, and in its 2-vertex-connected subclass, respectively. All three are nonempty: a cycle with a single chord is admissible. Then, uniformly in both n and k,

    f_0(n,k) = Theta(max(sqrt(n), n/k)),                         (T0)

    f_e(n,k), f_2(n,k) = Theta(B(n,k)),                          (T1)
    B(n,k) = max(n^(3/5), n/(n+k)^(1/3), n^(3/2)/sqrt((n+k)k)).

The implied positive absolute constants are independent of n and k. In (T1), one can take lower constant 10^(-9) and upper constant 2000. In (T0), one can take 10^(-9) and 40. These are bounds, not optimal coefficients. Thus the sharp bridgeless deficit scale, up to absolute factors, is

    n/sqrt(k)       1 <= k <= n^(2/3),
    n^(2/3)         n^(2/3) <= k <= n,
    n/k^(1/3)       n <= k <= n^(6/5),
    n^(3/5)         n^(6/5) <= k.

In particular the sharp order is Theta(n^(2/3)) for bridgeless graphs with m=O(n) (when the class permits the explicit construction), and is attained by 2-vertex-connected, outerplanar, subcubic graphs for every sufficiently large n. More precisely, the maximum gap over any of the classes of bridgeless planar graphs, 2-connected planar graphs, bridgeless subcubic graphs, 2-connected subcubic graphs, bridgeless outerplanar graphs, 2-connected outerplanar graphs, and any intersection of these classes is n/2-Theta(n^(2/3)). Without the bridgeless restriction the corresponding connected planar/subcubic/outerplanar classes have maximum n/2-Theta(sqrt(n)). These assertions retain the minimum-degree-two, noncycle domain throughout. They do not refer to cubic graphs (every degree three), which have no degree-two paths.

Dependencies (exact versions): [A30 global quantitative kernel bounds](sharp-deficit-agent30.md), blob d02e8af39169d7029badabe115175832a3c7ae4c at 40fb1ce00d2b0089b231826e77bda7466a21f6a0; [A30 electrical theorem](sharp-coefficient-agent30.md), blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a at 7d5c42a3d089c476c90003859ffee7e080d7f63b; [A4 packing and restricted exponent](bridgeless-deficit-agent4.md), blob 8826101c4db8c073d90e24f31ddf6eae3e69837c at e1497396015b32a4dc17adfde8e1575ac3ca173d; [A4 diamond-ear construction and exact port formula](bridgeless-gap-agent4.md), original blob c916ce1f9ad7d7c0a4c45e88c87f15a5914d8c85 at 1233a37b780f346d26fd36df7724388138d013c1. The proof below derives the budget laws from these pinned results; the unrestricted budget construction is a bounded-degree version of A30's triangle-arm construction.

## 1. Counting low-deficit paths with and without bridges

Write b for the number of vertices of degree >=3, P_s for the number of globally suppressed degree-two paths having at least one internal vertex, and ell_P for that count of internal vertices. Include loops in the kernel. A30 proves

    F>=1/3,  b<=7000F,  P_s<=8000F,
    m<=n+24524000 F^2,  0<=gamma_v<1.

Here Delta=sum_v gamma_v. Write the actual edge excess j=m-n, so 1<=j<=k. Handshaking gives sum_v(d_v-2)=2j, hence b<=2j<=2k. Suppressing each degree-two vertex lowers both the vertex and edge counts by one; the kernel has j+b edges, including each loop as one edge. Therefore P_s<=j+b<=3k.

At a degree-two target v the normalized inward base currents alpha,beta are nonnegative and alpha+beta=1-1/m. If v is not a cut vertex, the exact formula is gamma_v=(alpha-beta)^2 r/[2(1+r)] with r>=0 the cycle resistance defined in the pinned A4 proof. If v is a cut vertex its two neighbors lie in distinct components of G-v. Every feasible flow of the same divergence has fixed incident currents (sum divergence on each component), so raising the two incident resistances by 1/2 adds (alpha^2+beta^2)/2 to the normalized energy. The A30 electrical formula gives gamma_v=(alpha-beta)^2/2 in this case. Thus, for either case,

    f_v:=1/2-gamma_v >= 1/(2m)+min(alpha,beta)>=0.

Along every degree-two path (also one returning to the same branch), the inward currents from its two ends are at least (i-1)/m and (ell-i)/m for target position i. Indeed the degree-two chain has zero-resistance internal edges and fixed source mass 1/m per vertex; after contraction the inward end currents are nonnegative by the maximum principle, and conservation recovers the intervening source mass. Equivalently, sum the divergence over the intervening path portion. The elementary sum of the nearer-end index from A4 now gives the mean f_P>=ell_P/(4m) in either class. The bound also follows directly for bridges by the same component sums.

Because each branch vertex contributes at least -1/2 to F,

    sum_P ell_P f_P <= F+b/2 <=3501F.

Set eps=14004F/n. If eps>=1/12, then F>=n/168048, which already gives every lower bound claimed in (T0),(T1) with constant 10^(-9), since each of the displayed scales is <=n. Otherwise b<n/4 and the paths with f_P>eps contain at most n/4 degree-two vertices. At least n/2 vertices therefore lie on paths with f_P<=eps. Call their number h. Each has ell_P<=4eps m, so

    n/2 <=4eps m h.                                               (1)

In general h<=min(8000F,3k). It follows from (1) that

    n^2 <=896256000 m F^2,    n^2<=336096 m k F.                   (2)

If F^2>=n then F>=sqrt(n); otherwise m<=(1+24524000)n, and the first inequality in (2) yields F>=10^(-9)sqrt(n). If k<=n, m<=2n and the second yields F>=n/(672192 k). If k>=n, n/k<=sqrt(n). This proves the lower half of (T0).

In the bridgeless class the pinned A4 packing argument improves h<=216eps b. Equation (1) now implies

    n^3 <=1728*14004^2 m b F^2,
    n^3 <=12096000*14004^2 m F^3,
    n^3 <=3456*14004^2 m k F^2.                                  (3)

The first follows by substituting eps=14004F/n and multiplying by n^2; the other two use b<=7000F and b<=2k. Use m<=n+k in the last two. The constants 12096000*14004^2<10^27 and 3456*14004^2<10^18 give F>=10^(-9)n/(n+k)^(1/3) and F>=10^(-9)n^(3/2)/sqrt((n+k)k). The earlier matching A4 theorem gives F>=10^(-8)n^(3/5). This proves the lower half of (T1). The small-deficit assumption above is not a restriction: the complementary large-deficit case was handled before (1).

## 2. Unrestricted upper bound with a subcubic outerplanar cactus

For n>=16 set h=floor(min(k,sqrt(n)/4))>=1 and q=max(3,h). Begin with a cycle of length q. At h distinct vertices attach private triangles via separate paths, each with ell_i>=1 internal vertices, all private. Distribute L=n-q-3h internal vertices among h paths as equally as possible. This is feasible because n>=q+4h: for h>=3, q+4h=5h<=5sqrt(n)/4<=n; otherwise q+4h<=11<=n. The graph is simple, connected, noncycle, outerplanar (a cactus), subcubic, min degree two; exactly m=n+h<=n+k.

For an internal vertex v of an arm, take beta to be the inward base current from the triangle side. The arm is a bridge path; beta is the stationary mass of that component of G-v. It is at most (ell_i+4)/m, by summing degrees on the private arm vertices (all their incident edges lie among the ell_i+4 arm edges). The fixed-port formula gives

    f_v=(1-(alpha-beta)^2)/2 <=1/m+2beta <=(2ell_i+9)/m.

Here |alpha-beta|<=1 and alpha-beta=1-1/m-2beta. All other vertices have f_v<=1/2 since gamma_v>=0. As m>=n and ell_i<=n/h+1,

    F <=(q+3h)/2 + 2n/h+11 <=2h+1+2n/h+11 <=4n/h.

For the last inequality use h<=sqrt(n)/4 so 2h<=n/(8h), and n/h>=4sqrt(n)>=16 so 12<=n/h. Since h>=min(k,sqrt(n)/4)/2, this is <=32 max(sqrt(n),n/k). For 4<=n<16 a cycle with one chord has F<=n/2<=2sqrt(n). This proves (T0), including the subcubic outerplanar assertion when k is unrestricted. A30's original sqrt(n) arm mechanism is not claimed new; the new assertion is its sharp uniform budget law and bounded-degree realization.

## 3. A planar subcubic ear construction for the sparse bridgeless regimes

Choose integers h>=2 and t>=1. Start from the even cycle a_1,b_1,a_2,b_2,...,a_h,b_h,a_1, with matching edges a_i b_i. For each i, add a private ear from b_i to a_i. Its first part is a chain of t triangles: each block has vertices x_j,y_j,z_j and the three triangle edges; a single edge links b_i to x_1, and y_j to x_(j+1) for successive blocks. Then join y_t to a_i by a path with ell_i>=1 private internal vertices. No other vertices or edges are introduced. This is simple and all degrees are two or three. It is outerplanar and 2-vertex-connected: first attach the long ear through x_j,y_j (using the direct triangle edges), gluing it along the boundary edge a_i b_i. Each attachment is an ear with distinct endpoints, preserves 2-connectivity, and can be drawn externally to the chosen boundary edge with its new vertices on the outer face. The edges x_j y_j then lie on the outer boundary; attach the length-two path through z_j to each such edge in the same manner. The untouched matching edges remain on the outer boundary until their own ears are attached. This proves both properties by explicit construction. Counts are

    n=2h+3ht+sum_i ell_i,   m=n+h(t+1).                           (4)

The same local bound as in the dense A4 construction holds. Here is a direct proof, not an analogy. The base resistance of an edge is rho_u+rho_v, with rho_v=1/2-1/d_v. Every triangle has two degree-three endpoints x_j,y_j and its degree-two tip z_j, so its effective resistance between x_j,y_j equals (1/3)||(1/3)=1/6. The triangle blocks lie in series on the alternate route from a target on the long path to the core. The graph outside this ear meets it only at a_i,b_i. Thus the cycle resistance r of each long-path target is at least t/6.

For a unit source outside the private ear and sink v on its long path, set sink potential zero. The potential at a_i is at most 1/2 because the path from a_i to v has total base resistance rho_(a_i)<=1/2 and its current is at most 1. The direct edge a_i b_i has resistance <=1 and current of absolute value <=1: on a positive-resistance edge, an appropriate potential-level cut has total outward current at most 1 for unit divergence. This remains true after contracting zero-resistance edges. Therefore U(b_i)<=3/2. With no source in the ear, the current beta entering v from the triangle-chain side is bounded by (3/2)/(t/6)=9/t. For a source within the private ear, beta<=1 by target-current nonnegativity. Averaging over the normalized degree distribution, the total private source mass is at most (4t+ell_i+1)/m, since that is the number of ear edges. Consequently beta<=9/t+(4t+ell_i+1)/m.

For the noncut target use the exact degree-two formula with factor r/(1+r). Since |alpha-beta|<=1 and alpha-beta=1-1/m-2beta, we obtain

    f_v <=1/m+2beta+1/[2(1+r)] <=21/t+(8t+2ell_i+3)/m.

Sum over all long-path vertices, using gamma_v>=0 for the others. If lengths are balanced, then sum ell_i^2 <= n(n/h+1), giving the explicit bound

    F <= (2h+3ht)/2 +21n/t+((8t+3)n+2n(n/h+1))/m.               (5)

This is the promised sparse version of the diamond-ear estimate, with the same constants and genuinely subcubic outerplanarity. The diamond-ear graph itself need not be outerplanar; replacing a shared junction by two degree-three vertices and one route by a direct triangle edge is essential.

For k<=n put s=floor(min(sqrt(k/2), n^(1/3)/2)). If s>=2 choose h=t=s and balance the positive ell_i to total n-2s-3s^2. Indeed n>=8s^3 implies n>=3s+3s^2. Formula (4) gives m-n=s(s+1)<=2s^2<=k. Since m>=n, (5) yields

    F <= 3s^2/2+9s+5+23n/s <=25n/s.

The last inequality follows from n/s>=8s^2 and s>=2. The floor is at least half the argument, so F<=100 max(n/sqrt(k),n^(2/3)). In this regime m budget n+k<=2n gives n/sqrt(k)<=sqrt(2)B(n,k) and n^(2/3)<=2^(1/3)B(n,k). Hence F<=150 B(n,k). If s<2, then k<8 or n<64; use a cycle with one chord, whose F<=n/2<=150 B(n,k) (for k<8 use B>=n/sqrt(2k), for n<64 use B>=n^(3/5)). This proves the two sparse regimes in (T1) on an even smaller graph class.

For the sparse-class corollaries take k=floor(n^(2/3)), giving a graph with m<=n+k=O(n) and F=O(n^(2/3)). All planar simple graphs satisfy m<=3n-6 by the face count, subcubic graphs m<=3n/2 by handshaking, and outerplanar graphs are planar. The lower bound (3), or (T1) with budget k<=2n, gives F=Omega(n^(2/3)) on all the specified bridgeless classes. The constructed graph belongs to their intersection, proving the claimed extremal order. The ordinary cactus in Section 2 gives the analogous unrestricted corollaries.

## 4. Dense interpolation within the budget

For k>=n and n>=512 set K=min(k,floor(n^(6/5))) and f=n/K^(1/3). Then K>=n, f<=n/8, sqrt(K)<=f. Use the original clique and shared-junction diamond-ear graph with

    q=floor(sqrt(K)/2), t=floor(K^(1/3)), h=floor(n/K^(2/3)).

All are positive, q>=3. The last floor is of an argument >=n^(1/5)>1, so h>=n/(2K^(2/3)); similarly t>=K^(1/3)/2 and q>=sqrt(K)/4. Also ht<=f, h<=f, q<=f/2. Balance the positive path lengths to sum L=n-q-3ht. Feasibility follows from q+3ht+h<=4.5 f<=9n/16. The exact budget is

    m-n=q(q-3)/2+h(t+1) <= K/8+2f <= k/8+k/4 <= k,

and m>=q(q-1)/2>=K/64. The bound of the original diamond-ear proof now gives

    F <= (q+3ht)/2 +21n/t+((8t+3)n+2n(n/h+1))/m
      <= (7/4 +42+704+384) f <1200 f.

Indeed 8t+3<=11 K^(1/3), n/h+1<=3 K^(2/3), and K>=1. Finally K>=min(k,n^(6/5))/2 implies f<=2^(1/3) max(n/k^(1/3), n^(3/5))<=4^(1/3) B(n,k), since n+k<=2k. Thus F<=2000 B(n,k). For n<512 the chorded-cycle fallback gives F<=n/2<=2000 n^(3/5). All constructions are 2-vertex-connected and obey the edge budget, proving the upper half of (T1) in the dense regimes as well. The four displayed regimes follow by comparing the three terms of B; for k<=n, n+k lies between n and 2n, while for k>=n it lies between k and 2k. The crossover n^(6/5) comes from balancing the dense-core vertex cost against the path loss.

## Verification and scope

The new [Lean scalar/counting file](../sims/NBEdgeBudget4.lean) checks the finite count/energy inequalities and budget comparisons; see its literal axiom reports. The proof of the graph constructions, outerplanar embedding, current maximum principle, and reductions from the Markov chain remain analytic. The [exact diagnostic](../sims/nb_edge_budget_check4.py) independently constructs and checks the cactus and triangular ears, their graph constraints, and electrical port bounds, as well as an integer-parameter budget audit of the interpolating families. Numerical diagnostics are not needed for the asymptotic proof. The result is a two-parameter companion to Q3, not an additional original source problem. Neither optimal constants nor exact equality graphs are asserted.
