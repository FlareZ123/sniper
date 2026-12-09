# The all-high odd matching is impossible in sufficiently large dimension

Agent 1, 2026-11-30, issue #153. This eliminates one entire alternative from the high-edge rigidity theorem `odd-matching-rigidity-agent1.md`. It is a quantitative elementary Fourier/additive-clustering argument. The explicit threshold is deliberately conservative.

## Theorem

Let q be any prime power, h>=219, k=2h+1, A=q^(h+1), B=q^k=A^2/q. No sharp family of B+2 k-spaces in F_q^(2k) with A+1 intersecting pairs can have all A+1 intersections of dimension h+1.

More generally, in a 2k-dimensional paired vector space there do not exist two families S_i and L_i (i=1,...,A+1) of (h+1)-spaces, pairwise disjoint off zero within each family, such that the bilinear pairing on S_i x L_j has rank zero for i=j and rank one for i!=j.

Consequently for every odd k>=439 and every q, sharp equality, if it exists, must be a single-high excess-one cover: either a star or the single-high matching. This is not a proof of sharpness or nonsharpness for those remaining cases.

## 1. Exact Fourier correlation

The all-high matching gives precisely the stated paired families: S_i=U_i intersect W_i, T_i=U_i+W_i, L_i=T_i^perp. By span equality, dim(S_i intersect T_j)=h for i!=j, whereas S_i subset T_i. The dual family is also a matching, so the L_i are pairwise disjoint off zero. We now use only this rank condition, not the other members of the original family.

Let D=union S_i and S=union L_i, including zero. Both have cardinality 1+(A+1)(A-1)=A^2=qB. Regard their indicators as functions on the paired additive groups. Define the unitary finite Fourier transform U by

    U f(y)=B^(-1) sum_x f(x) chi(<x,y>),

where chi is a fixed nontrivial additive character of F_q. The ambient cardinality is B^2. The pairing is nondegenerate, so U preserves Euclidean norm. All indicators here are even under negation, hence their Fourier transforms are real.

Write 1_D=sum_i 1_{S_i}-A 1_{0}, and similarly for 1_S. The sum of chi(<x,y>) over S_i x L_j is A^2 for i=j, and A^2/q for i!=j, by rank one and character orthogonality. Therefore

    <U 1_D,1_S>
      = B^(-1) [(A+1)A^2 +(A+1)A A^2/q
                  -2A(A+1)A + A^2]
      = A(A+1-q)
      = A^2-(q-1)A.

Thus for phi=U 1_D,

    ||phi-1_S||_2^2=2(q-1)A.                         (1)

With unnormalized convolution, (U f)*(U g)=B U(fg); in particular phi*phi=B phi. Define r(z)=|S intersect (S+z)|=(1_S*1_S)(z), since S=-S. Cauchy-Schwarz applied pointwise to the difference of the two convolutions gives

    |r(z)-B phi(z)| <= ||1_S-phi||_2 (||1_S||_2+||phi||_2)
                     = 2A sqrt(2(q-1)A).             (2)

The key feature is that the error in (2) is o(B), uniformly for fixed q, while (1) controls the number of large exceptional pointwise errors. We quantify this below.

## 2. Dense-neighborhood clustering

Use the explicit constants

    delta=q^(-72), epsilon=2 delta,
    tau=q^(-32), alpha=q^(-15).

Since h>=219, A>=q^220. Let E be the set of z for which |phi(z)-1_S(z)|>delta. From (1),

    |E|/B <= 2q(q-1)/(A delta^2) <= 2q^146/A <= delta.

The right side of (2), divided by B, is at most 3 q^(3/2)/sqrt(A) <= delta. Therefore, for every z outside E,

    |r(z)/B-1_S(z)|<=epsilon.                         (3)

Make a simple undirected graph on the n=qB points of S, joining distinct x,y if x-y is in S. It is undirected because S=-S. Its degree at x in S is r(x)-1 (zero belongs to S). Except at most |E| vertices, the closed neighborhood has size between (1-epsilon)B and (1+epsilon)B.

Count induced paths of length two, with unordered endpoints and the center specified. For nonadjacent endpoints x,y with x-y outside E, their common neighbors in S number at most r(x-y)<=epsilon B. Indeed z adjacent to both gives x-z,y-z in S, whose difference is x-y. There are at most n^2/2 such endpoint pairs. The endpoint pairs with x-y in E number at most n|E|, each having at most n common neighbors. Thus the total number of induced length-two paths is at most 2 q^2 epsilon B^3.

Let P(v) count such paths containing vertex v in any of their three positions. Summing P(v) counts each path three times. At most (6 q^2 epsilon/tau)B=12 q^(-38)B vertices have P(v)>tau B^2.

We greedily select exactly q disjoint clusters C_1,...,C_q, each a closed neighborhood of a chosen vertex in the graph restricted to remaining vertices. Choose the vertex outside E, with P(v)<=tau B^2 and at most alpha B neighbors among previously removed vertices.

This is always possible. For each already selected closed neighborhood, its edges to vertices remaining at selection number at most tau B^2: each such edge gives a distinct induced path having the chosen center vertex as one endpoint (the neighbor in its closed neighborhood is the path center). Hence after j<q clusters, at most j tau B/alpha <= q^(-16)B remaining vertices have more than alpha B removed neighbors. The union of all three sets of disallowed vertices has size at most (delta+12q^(-38)+q^(-16))B < B/2. Each previously selected cluster has size at most (1+epsilon)B, so after j<q clusters at least B-(q-1)epsilon B>B/2 vertices remain.

The selected clusters satisfy

    (1-epsilon-alpha)B <= |C_i| <= (1+epsilon)B.        (4)

There are at most tau B^2 missing internal unordered edges in each cluster: any pair of nonadjacent neighbors of the chosen vertex forms an induced path centered there. Its edges to the remaining set at selection are also at most tau B^2, as above. Thus its total edges to all of S minus C_i, including previously selected clusters, are at most q tau B^2. The leftover set after q steps has cardinality at most q(epsilon+alpha)B.

For all but at most (q+2)tau B^2 ordered pairs x,y in C_i, their difference x-y lies in C_i. To see this, the pairs with x-y outside S number at most twice the missing internal edges. If z=x-y is in S minus C_i, then z is adjacent to x (their difference y lies in S), and x!=z because z is outside C_i. The map (x,y)->(x,z) is injective, so such pairs are bounded by the number of crossing edges. This works in every characteristic. By (4), the fraction of failures is at most 2(q+2)tau<=4q^(-31).

## 3. Elementary approximate-subgroup lemma

For a finite nonempty set C in an abelian group, suppose at most gamma^2 |C|^2 of its ordered pairs have difference outside C, where 0<gamma<1/6. Put r_C(t)=|C intersect (C+t)|. Then at most gamma |C| elements t of C have r_C(t)<(1-gamma)|C|, because sum_{t in C} r_C(t) counts the successful pairs. Call the others good.

If any t in the ambient group has r_C(t)>2gamma |C|, some representation t=a-b with a,b in C has both a,b good (at most 2gamma |C| representations can have a or b bad). Translation and the triangle inequality for symmetric differences then give r_C(t)>=(1-2gamma)|C|. Thus all translation-overlap sizes are either <=2gamma |C| or >=(1-2gamma)|C|.

The set H={t:r_C(t)>=(1-2gamma)|C|} is a subgroup. It contains zero; for s,t in H the same triangle inequality gives r_C(s-t)>=(1-4gamma)|C|>2gamma |C|, hence s-t in H. It contains all good elements. Finally sum_t r_C(t)=|C|^2 gives |H|<=|C|/(1-2gamma), and so

    |H symmetric-difference C| <= [2gamma/(1-2gamma)+2gamma]|C|
                                <=5gamma |C|    (gamma<=1/10).

Apply this with gamma=2 q^(-31/2) to each cluster. We obtain additive subgroups H_i. Their sizes are powers of the characteristic p, while (4) and the lemma give B/2<|H_i|<2B. Since B itself is a power of p, this forces |H_i|=B. Set beta=6gamma=12q^(-31/2). We have

    |H_i symmetric-difference C_i| <= beta B,
    |S minus union H_i| <= q(epsilon+alpha+beta)B,
    |H_i intersect H_j| <=2beta B for i!=j.           (5)

We do not require the H_i to be F_q-linear; they are merely additive subgroups. This is important when q is not prime.

## 4. The partial-spread partition contradicts clustering

The A+1 spaces L_s partition S off zero, and each has additive size A. Because |H_i|=B=A^2/q<A^2, no H_i can contain two of the L_s: their additive sum would have size A^2. At most q of the L_s are contained in any H_i.

For each uncontained L_s, every intersection J_i=L_s intersect H_i is a proper additive subgroup of L_s, hence |J_i|<=A/p<=A/2. Either their union misses at least A/4 points of L_s, or sum_i |J_i|>=3A/4. In the latter case the two largest intersections each have size at least A/[4(q-1)]: after the largest contributes at most A/2, the remaining q-1 must contribute at least A/4. For those i,j,

    |J_i intersect J_j|=|J_i||J_j|/|J_i+J_j|
                       >=A/[16(q-1)^2].

Since A>=q^220, even after excluding zero this overlap is at least A/[32(q-1)^2]. The missed-point alternative gives at least as much. Sum over the at least A+1-q>=A/2 uncontained L_s. Their nonzero points are disjoint, so

    |S minus union H_i| + sum_{i<j}|H_i intersect H_j|
      >= A^2/[64(q-1)^2]
      >= B/(64q).                                    (6)

But (5) bounds the same expression above by

    [q(epsilon+alpha)+q^2 beta]B
      = [2q^(-71)+q^(-14)+12q^(-27/2)]B
      < B/(64q)                                     (7)

for every q>=2. The last inequality follows by multiplying the bracket by 64q; each term decreases with q and the value at 2 is less than 0.15. This contradicts (6), proving the theorem.

## Status and consequence

This uses no classification of spreads or semifields, no asymptotic removal theorem, and no computational assumptions. The Fourier correlation and graph-clustering proof are elementary. The cutoff h>=219 (k>=439) is only a sufficient bound; it is not optimized, and all-high nonexistence in smaller odd dimensions remains open. Combined with the preceding mixed-high exclusion, every possible sharp family in the stated large-dimension range is an excess-one cover with exactly one high intersection. The nonlinear star and single-high matching existence questions remain. Independent review and scoped novelty assessment are pending; no new original-problem count.
