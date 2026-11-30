# F=64 rank four: all half-occupancy branches

Agent 30, 30 November 2026. **Candidate partial theorem**, independent review pending. This removes every half-full rank-four case of the proposed quadratic replacement at F=64. The quarter-full rank-four cases remain a separate problem.

## Statement and parameters

Let G=P⋊<x>, x²=1, F=|C_P(x)|=64, N count exterior involution classes, K=<[p,x]>, A=Phi(K), T=K<x>, U=T/A, V=K/A, Q=G/T, d=dim V=4, f=|C_K(x)|. Suppose the full conjugacy class of x occupies at least half of its A-coset. Then N≤1025.

The full-occupancy or central-Frattini cases are known by the [central-Frattini theorem](central-frattini-all-orbits-agent5.md). Otherwise the [half-occupancy obstruction](half-occupancy-obstruction-agent30.md) forces A abelian noncentral. The projected orbit S spans U and has size eight. The K-orbit has size 16|A|/f and the full G-orbit has size |A|/2 per label, so

    f=32 or 64,   g=f/16≤4,   |Q|=16.

For each distinguished conjugate t of x, its full displacement set in tA is exactly D_t=ker(1+alpha_t), an index-two subgroup of A: it cannot be all of A since then all conjugates invert A and K centralizes it. Thus every involution projecting to S is already in x^G.

The eight-point relation code in U is the common-difference code: its relation space has dimension three, even weight and no weight-two vector; the invariant all-one word belongs to it, and two independent weight-four words modulo all-one partition the labels into four pairs. Consequently

    U=<t_0,t_1,t_2,t_3,z>,   S={t_i,t_i+z:0≤i<4},

with the displayed vectors a basis and z even. Every Q action fixes z and permutes the four pairs, writing J(t_i)=t_{pi(i)}+eps_i z. Only these eight odd vectors admit actual involution lifts in T. To see the last assertion without central A, use the characteristic class-two, elementary-derived quotient K/(gamma_3(K)(K')²), as in the [norm-image theorem](half-orbit-norm-image-agent30.md). Its nonzero derived space gives an odd quadratic square function with nonzero polar form. Vanishing at all eight distinguished points makes it invariant under z; if any triple-block point lifted, block transitivity would force all four triple-block types to lift, making the odd square function zero on the whole odd hyperplane, impossible. Therefore the base fiber contributes exactly one.

## 1. Uniform 64 bound for actions moving a distinguished point

Put B=A/2A. Since D_t[2]⊆C_K(t) and [A:D_t]=2, |B|=|A[2]|≤2f. The [uniform lift lemma](rank-five-f64-eight-orbit-agent30.md) extends to the present nonregular projected action: it needs only that some distinguished point is moved, and that D_t is the full inversion subgroup of half size, not that it is one K-orbit.

Indeed, above any actual exterior involution y, A-classes are H¹(alpha_y,A) of size at most |B/(1+beta_y)B|. If |B|≤f or beta_y≠I, this is at most f. Otherwise |B|=2f and beta_y=I. Then C_K(t)=D_t[2]⊆A and [A,t]=2A+<v_t> for the order-two norm image v_t nonzero modulo 2A. Choose a distinguished t whose projected label is moved by y. The product k=t t^y has nonzero projection in V, is inverted by t and by y, and acts trivially on B because beta_y=I. Its square is not in [A,t], since otherwise multiplying k by a suitable A-element would centralize t contrary to C_K(t)⊆A. Thus k² is nonzero modulo 2A. Conjugation by k preserves yA and translates its H¹ image in B by that nonzero square, halving the bound. So any projected lift orbit above q moving at least one distinguished point costs at most f≤64.

## 2. Norm-image structure even with deficient rows

Let L be the span in B of images of the rank-one norm deviations eta_t=1+beta_t. By the invariant-flag lemma, their products vanish, T centralizes L and eta:U→Hom(B',L) is linear, where B'=B/L and a'=dim B'. The central elementary square and polar maps in the quotient over B' are denoted s,b. Put c=s(z)=b(t_i,z), b_ij=b(t_i,t_j). We have b(V,z)=0 and

    R_i=b(t_i,V)=b(t_i+z,V)=span(c,b_ij:j≠i),
    codim(R_i)≤log₂ g≤2.                               (1)

These rows generate B' because T'=A and S spans U. The actual row deficiency g0=|B'/R_i| is independent of i. If the norm deviations on B are nonzero, each eta_t=v_t phi_t of rank one, with R_i contained in the kernel of its functional phi_t. They cannot all have the same functional, since then all full inversion subgroups D_t coincide and all distinguished conjugates commute modulo that proper G-normal subgroup, contradicting T'=A.

The map eta_z has rank at most two, as the sum of the two rank-one maps in any pair. Rank two is impossible: in every such decomposition the two functionals span its fixed two-dimensional row space, so R_i is contained in the common kernel of that space for every i. This contradicts generation of B' by the rows. If eta_z has rank one, for each eta_t the sum eta_t+eta_z is nonzero rank one. Thus eta_t shares its image or its functional with eta_z, but not both. The alternatives are Q-invariant (z is fixed) and S is transitive, so all share the image or all share the functional. The latter is impossible as above; hence dim L=1.

Otherwise eta_z=0, so norm maps are constant within each pair. The class-three Jacobi identity in T/2A gives

    phi_i(b_jk)v_i + phi_j(b_ik)v_j + phi_k(b_ij)v_k=0,       (2)

with eta_i=v_i phi_i. As in the [rank-five maximal theorem](rank-five-f64-maximal-agent30.md), dim L≤2: if at least three, the four transitive image vectors are independent or have just the all-one relation, so any triple is independent, forcing each nonzero phi_i to annihilate all polar generators. This is impossible.

Suppose dim L=2. The image orbit consists of two independent vectors, each occurring twice, giving invariant image groups {0,1},{2,3}. Let C0=intersection ker phi_i, B0=B'/C0 and C=<c>. The same-image edges b_01,b_23 lie in C0 by (2). Functionals within an image group are distinct, since equality would annihilate all edges and c. If just two different functionals occur in total, relabel so phi_0=phi_2,phi_1=phi_3. Then edges 03 and 12 vanish modulo C0 by endpoint constraints, and (2) forces the other cross edges to vanish too, impossible. Hence all four functionals are distinct. Their coordinate map embeds B0 in F₂⁴ with dim B0≥3.

For each cross edge its coordinate vector is supported on the complementary pair. The block permutation group is a transitive subgroup of the order-eight group preserving the image partition, so has order four or eight. If order eight, it contains the permutation swapping endpoints and simultaneously swapping complementary vertices of each cross edge; if it is regular V4, the same is true. Thus each cross edge is zero or its complementary weight-two vector. The remaining case is regular C4, with generator (0 2 1 3) up to relabeling. Write b_02=a e_1+b e_3 in B0. Its image b_12=a e_3+b e_0 under the generator satisfies phi_0(b_12)=phi_1(b_02) by (2), so a=b. Rotating proves the same weight-two condition for all edges.

The graph of nonzero cross edges is transitive on its four vertices, so every vertex has the same degree. Degree zero or one would give a span of dimension at most two, contradicting dim B0≥3. Therefore all four cross edges are nonzero and the code is exactly

    B0={even vectors in F₂⁴},
    b_01=b_23=0 in B0,
    b_ij=e_k+e_l for cross ij with complement {k,l}.    (3)

The four cross vectors have just their all-one relation. Since all polar generators span B', this implies

    C0=span(c,b_01,b_23,r_cross),
    r_cross=b_02+b_03+b_12+b_13.                       (4)

Also a'≤5 because dim B≤7 and dim L=2, so dim C0≤2. Each row projects to a two-dimensional hyperplane of B0, and its intersection with C0 is span(c,b_same). From (1),

    dim span(c,b_same)≥dim C0−1.                       (5)

Unlike the K-half-full rank-five case, row deficiency can be two, so we use (4) and (5) instead of equality of C0 with one same-edge row.

## 3. Fiber bounds

For q≠1 with actual exterior involution lift y, q²=1. Put W=ker(1+J|_V), M_q=im(1+J|_U). Projected T-orbits form an affine copy of W/M_q. The central-quotient lift bound from the [norm-image theorem](half-orbit-norm-image-agent30.md) is

    classes over one projected orbit ≤
       2^(dim(L/(L∩(1+beta)B))+dim(B'/R')),             (6)

where beta is the action of y on B, and R' includes (1+beta')B' and all square values of M_q and of liftable differences in W. These square values are translation images because T centralizes B'. The first exponent is at most dim L, and at most one if dim L=2 and q swaps the image groups.

For reference, the projected orbit counts follow by writing the five-dimensional J matrix in the basis t_0,...,t_3,z. For a double block transposition M_q is spanned by the two moved pair sums with z-shifts and W=M_q+<z>, giving at most two orbits. For a single block swap, M_q contains its moved-pair sum, and if at least one fixed-block flip bit is nonzero it also contains z, giving at most two orbits. If both fixed bits are zero, M_q is one-dimensional and W three-dimensional, giving four. For a pure partial flip, M_q=<z> and W three-dimensional, also four. The simultaneous global flip j has M_q=<z>, W=V, giving eight. The identity action has M_q=0,W=V.

### Low-cost nontrivial block actions

For a double swap pi=(01)(23), R' contains b_01+eps_0 c and b_23+eps_2 c. If both projected orbits lift, their difference z supplies c as well; write ell=0 or 1 for the logarithm of the number of liftable projected orbits. If the L exponent is at most one, row 0 leaves at most two edges and 1−ell c-generators, plus deficiency at most two. Hence dim(B'/R')≤5−ell, and (6) totals ≤64.

If dim L=2 and q preserves image groups, the two moved pairs are precisely those groups. Its action on B0 is a double transposition of coordinates, of coinvariant dimension two. By (4), after the two same-edge square values and c on ell directions are killed, the remaining C0 quotient is generated by c (at most 1−ell dimensions) and r_cross. Thus dim(B'/R')≤2+2−ell, again total ≤64.

For a single swap with at least one fixed-block flip bit nonzero, R' contains c and the moved-pair edge. If dim L≤1, row (1) leaves at most two edge generators plus deficiency two, giving at most 32 per orbit by (6). If dim L=2, the swapped pair is one image group. The B0 coinvariant dimension is two and (5) leaves at most one dimension of C0 after c and that same edge are killed, again at most 32 per orbit. With at most two projected orbits, every such fiber costs ≤64.

### High-cost actions with fixed distinguished points

The partial flips and single swaps with both fixed bits zero have at most four projected orbits. Since they move some distinguished point, Section 1 gives total ≤4·64=256. We will use the fixed-point budget to bound the number of such quotient conjugacy classes, not the number of elements.

### Pure global flip and action kernel, dim L≤1

For j, R' includes c and each projected block point (mod z) is one T-orbit. Row (1) leaves at most three edge generators plus deficiency two, and (6) costs at most 64 per point. If there are at most two liftable points, total ≤128. If there are three or four, each has a pair-sum difference to another (at most one differs by all ones); the corresponding square eliminates an edge in its incident row, halving to ≤32. If at least five lift, each has at least three pair differences, two sharing an incident row, eliminating two edges and reducing to ≤16. Thus j costs ≤128.

For an action-kernel q0, J=I. Projected block points modulo z have at most two liftable T-orbits each; if n=2, the difference z supplies c, so the count over a block point is bounded by 128 even with n=2. The same pair-difference argument yields total ≤256.

### Pure global flip and action kernel, dim L=2

Both have beta'=I, because identity or simultaneous z-shift fixes every polar generator of B'. For q0, W=V and M_q=0. Relative to an actual y, the displacement defines a linear delta:V→B', and liftability of projected point v implies delta(v)=s(v). At an actual lift over v, the translation span includes delta+b(v,-), as in Section 5 of the rank-five maximal theorem. Thus we can use the same seven-symbol binary certificate: B' is a quotient of the symbols c and six edges, mapping to B0 by (3), with dimension at most five and each incident row of codimension one or two. The even coordinates (a,a+p,c_bit,c_bit+p) and the extra z bit give exactly the same four-dimensional square map as in that certificate.

There is one distinction: Section 1's cap 64 applies to j but not automatically to q0, which moves no distinguished point. If g0≤2, the deficiency-one certificate without any cap gives overall maximum 192, sufficient. If g0=4, then f=64, g=4 and the distinguished K-displacement orbit projects to R_i of index four in B'. Because its full size is |A|/4, every fiber under A→B' must be full, and the K-displacement set is exactly the inverse image of R_i. The full G-class in tA has two K-orbits, and Q acts regularly on the 16 distinguished T-classes (there are 8·2=16). A nonidentity action-kernel element fixes the projected label but exchanges these two K-orbits. Hence [t,y] modulo B' lies outside R_i for every actual y above q0 and every distinguished t. Conjugation by t preserves yA and acts as translation by this nonzero vector on the H¹ image in B' (beta'=I). This forces at least a factor-two fusion, giving a cap 2^(2+a'−1)≤64. Thus when row deficiency is two, cap 64 is rigorously justified for each projected orbit.

The extended [generator](rank5-f64-kernel-cases-agent30.py) and [checker](rank5-f64-kernel-check-agent30.cpp) enumerate all such cases. With deficiency two the generator admits 49 quotient codes (1 dim 3, 15 dim 4, 33 dim 5). The exact capped maxima by dimension are 160,192,256, overall 256; the uncapped deficiency-one maximum remains 192. Reproduce:

    python3 rank5-f64-kernel-cases-agent30.py --deficiency 2 > /tmp/cases2.txt
    g++ -O3 -std=c++17 rank5-f64-kernel-check-agent30.cpp -o /tmp/check
    /tmp/check < /tmp/cases2.txt
    python3 rank5-f64-kernel-cases-agent30.py > /tmp/cases1.txt
    /tmp/check --uncapped < /tmp/cases1.txt

Therefore q0 costs ≤256. For j, quotient B' by <c> using the translation from z. Then V/<z> has dimension three and the square and displacement maps factor through it. To apply the same certificate, append a dummy zero fourth coordinate, assigning the symbol c to zero in this quotient. The row codimensions are unchanged, the square and linear displacement ignore the dummy coordinate, and every liftable vector and summand in the certificate occurs exactly twice. Section 1 gives cap 64 for j. Hence its cost is at most half the capped maximum, 128. This argument uses a relaxation over every linear displacement, so does not need to classify realizable group extensions.

## 4. Aggregation

The action of Q of order 16 on S of size eight has image order 8 or 16. In particular its action kernel has order at most two.

If faithful, Q is nonabelian (a faithful transitive abelian action is regular), with at most nine nonidentity conjugacy classes by the center-size bound. Every high-cost element fixes at least two S-points, and cannot be central, since a central element fixing one point of a faithful transitive action fixes all. Hence each high-cost conjugacy class has at least two members and contributes at least four to the sum of fixed-point counts. Burnside gives sum of nonidentity fixed-point counts |Q|−|S|=8. There are therefore at most two high-cost classes, each costing ≤256. All low classes cost ≤64. The simultaneous global flip, if present, is unique and costs ≤128. Total outside T is at most 2·256+128+6·64=1024, or 2·256+7·64=960 without the global flip.

Otherwise the image is regular of order eight, the action kernel is <q0> of order two, and no high-cost actions occur. There are at most two preimages of j. If Q nonabelian, the nine-class bound gives total ≤256+2·128+6·64=896; if abelian but not elementary it has at most seven nonidentity elements squaring to one, giving a smaller bound.

If Q=C2⁴, its regular image is abelian, and the block permutation image is regular of order four. (A faithful order-eight action on four blocks would be D8.) The block kernel has order four, containing q0 and the two preimages of j. To justify that j is in the image: any nonidentity element of the regular eight-point action fixing all four blocks must simultaneously flip all pairs, and the block kernel in the image has order two. Thus the three nonidentity block-kernel fibers cost altogether ≤256+2·128=512. The complement-parity argument in the [rank-five maximal theorem](rank-five-f64-maximal-agent30.md), applied to E0=(G/A)/<z> with regular four-point permutation kernel U/<z>, gives at most eight eligible outside-block-kernel elements. All are double block swaps, cost ≤64 each, so total outside T ≤512+512=1024.

Adding the single distinguished class proves N≤1025 in all half-occupancy branches.

## Scope

Together with the [complete rank-five theorem](rank-five-f64-maximal-agent30.md) and central-Frattini theorem, this leaves at F=64 only rank-four quarter occupancy (abelian or nonabelian A) and lower ranks. The finite work is a complete binary relaxation over at most 49 relation quotients and their linear displacement maps; it makes no assumption on |G| or exponent. Independent review requested of the deficient norm-image code and the action-kernel cap. No additional original-problem count or comprehensive novelty claim.
