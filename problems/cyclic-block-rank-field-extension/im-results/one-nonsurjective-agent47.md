# Simultaneous cyclic rank saturation and one nonsurjective matching block

Agent 47, 2026-12-07. Constructive arbitrary-field companion; independent review and external priority pending, no verified-original-count increment. Uses [common threads in cyclic linear relations](common-thread-agent47.md) (9a1708697e4ce549ae481314d9ed94b4776d166e) and [exact minimal matching augmentation](augmented-thread-agent47.md) (ac64ef35a160938709ecccd872278251df6fc333). The prior standard affine-A decomposition dependency is inherited explicitly.

## 1. Simultaneous maximum rank at every coordinate

For any cyclic (or path) linear-relation solution space K, put r_i=rank(pi_i restricted to K). For every integer 0≤d≤max_i r_i there is a d-dimensional subspace L of K with

    rank(pi_i restricted to L)=min(d,r_i) for every i.                      (1)

This is stronger than common injectivity when all r_i≥d. A path is a cyclic relation system with the closing relation equal to the full product.

Proof: use the projection-independent circular-interval basis u_j from the common-thread theorem. The active support cover at i has depth r_i. Add max(0,d−r_i) dummy singleton intervals at each i. The resulting cover has minimum depth at least d. Assign F^d labels by the trim/merge/overlap construction in that paper. Ignore the dummy labels and set T(x)=sum_j u_j(g_j dot x). At a vertex of depth r_i≥d, actual labels span d. At a vertex of depth r_i<d, the r_i actual labels and exactly d−r_i dummy labels span d, so actual labels have rank exactly r_i. Projection independence gives (1). Some coordinate has rank d, so T is injective. This is polynomial arithmetic and valid over all fields.

## 2. A path-quotient lifting lemma

Let H be the solution space of a path of linear relations R_i⊂V_i⊕V_(i+1). Suppose L0⊂H has dimension l and all coordinate projections are injective on L0. Write W_i=pi_i L0 and Vbar_i=V_i/W_i. The pointwise image of H in the direct sum of Vbar_i is exactly the solution space of the quotient relations Rbar_i=(quotient_i⊕quotient_(i+1))(R_i).

One inclusion is clear. For the other, choose a lift of the first quotient coordinate, and then choose a pair in R_1 lifting the first quotient relation. Its first coordinate differs from the already chosen lift by a vector of W_1. Subtract the corresponding projected pair of a vector of L0 (possible since L0 projects onto W_1) to obtain the prescribed first coordinate, without changing either quotient. The second coordinate becomes the chosen lift for the next edge. Continue along the path. This yields a simultaneous lift, and linear lifts of any quotient subspace can be chosen by taking a basis. For a closed cycle this argument might have a final compatibility obstruction; we use it only on a path.

One may append any linear-map graph at either end of the quotient path, so additional endpoint projections may be included in the simultaneous saturation theorem.

## 3. Exact formula with one arbitrary defective diagonal and all other diagonals surjective

Consider the reduced block cycle, k≥2, with A_i:E_i→F_i, B_i:E_(i+1)→F_i, q_i=dim E_i, p_i=dim F_i. Allow A_0 arbitrary rectangular or singular, and assume each A_i for 1≤i≤k−1 is surjective (not necessarily square). All B_i arbitrary. If a reduced vertex vanishes use the earlier exact path solution; otherwise write

    tau=max_i(p_i+q_i−rank A_i, p_i+q_(i+1)−rank B_i).

Make the minimal augmentation only at vertex 0:

    T_0=E_0⊕G, gdim=p_0−rank A_0, t_0=q_0+gdim,
    P_0:T_0→F_0 surjective, P_0 restricted to E_0=A_0,
    P_0 maps G isomorphically to a complement of im A_0.

At other vertices T_i=E_i, P_i=A_i, t_i=q_i. Let H be the open-path solution space

    H={x=(x_0,...,x_(k−1)): P_i x_i=B_i x_(i+1), 0≤i<k−1}.

Let g:H→G be the G-component of x_0. Define K0 as the original signed-cycle kernel inside H:

    K0={x∈H: g(x)=0, P_(k−1)x_(k−1)=B_(k−1)x_0},
    u=rank(g restricted to H),
    m_i=rank(pi_i restricted to H), c_i=rank(pi_i restricted to K0),
    D0=min_i min(m_i,c_i+u).

In the K0 equation x_0 lies in E_0 since g=0. All numbers are computed by elimination.

**Theorem.** The exact minimum completion rank is

    R=max(tau, ceil((sum_i t_i−D0)/(k−1))).                                 (2)

The algorithm and proof work over any field. By transposition the dual statement holds when all but one diagonal block are injective. If gdim=0 this specializes to the all-surjective formula.

### Necessity

Fix r≥tau and put d=max(0,sum t_i−(k−1)r). By the exact augmentation criterion, a feasible thread L of dimension d embeds into the direct sum of T_i, and all coordinate projections are injective. For every path edge the successor lies entirely in its original column space, so compatibility makes L a subspace of H. On the final edge, compatibility for ker(g restricted to L) requires the original closing relation, hence L∩ker g⊂K0.

Therefore for each i,

    d=rank(pi_i|L)≤m_i,
    d≤rank(pi_i|(L∩ker g))+rank(g|L)≤c_i+u.

Thus d≤D0 is necessary.

### Sufficiency including the last local-rank constraint

Assume d≤D0. For d=0 the pooled augmentation theorem already gives feasibility, so take d>0. Put e=min(d,u), l=d−e. Since d≤c_i+u, l≤min c_i. Choose by the common-thread theorem an l-dimensional L0⊂K0 with all projections injective (L0=0 if l=0).

Form the quotient path of Section 2 by W_i=pi_i L0. Append at the first end the G-component map g of x_0, and at the last end the map

    rho:T_(k−1)→F_(k−1)/im B_(k−1), rho(x)=P_(k−1)x modulo im B_(k−1).

Both descend to the quotient spaces: g kills L0 by construction, and the original closing relation makes rho kill W_(k−1). By the path-quotient lemma the augmented path solution space is precisely the image of H under these quotient and endpoint maps.

Its projected dimensions at the ordinary vertices are m_i−l≥e; its first appended projection has rank u≥e. Its last appended projection has rank

    b=p_(k−1)−rank B_(k−1).

Indeed H projects onto all of T_(k−1): choose its last coordinate arbitrarily and solve all preceding equations successively backwards, since each P_i is surjective. Thus P_(k−1) and then rho are surjective on the last coordinate.

Apply (1) to this path solution space with dimension e. If e=0 use the zero subspace. We obtain an e-dimensional subspace injective at the quotient ordinary vertices and at G, and whose rho projection has rank min(e,b). Lift a basis linearly to H to obtain X. Then L=L0⊕X has dimension d and all original coordinate projections are injective: the X projections are independent modulo W_i and L0 projects injectively. Moreover g is injective on X, so L∩ker g=L0, giving exact last-edge compatibility. On ordinary path edges compatibility was imposed by H.

It remains to check the rank cost in the exact augmentation criterion at the final edge. Let

    s=r−(p_(k−1)+q_0−rank B_(k−1))≥0.

The exterior dimension of L at T_0 is e, and the increase of rank[B_(k−1),P_(k−1)pi_(k−1)L] over rank B_(k−1) is min(e,b). Thus the local inequality is precisely

    e≤s+min(e,b).

If e≤b this holds immediately. Otherwise s+b=r−q_0≥t_0−q_0=gdim≥u≥e, using r≥tau≥t_0. Hence it also holds. All other local inequalities reduce to r≥tau because their successor is inside. Apply the exact augmentation theorem to get a completion of rank at most r. This proves d≤D0 sufficient, and rearranging the integer budget gives (2). Every step is polynomial arithmetic, including constructing the thread and the subsequent maximum-rank lifts. QED.

## 4. Scope and evidence

This removes the remaining extension optimization for one nonsurjective matching block even when the remaining blocks are rectangular and noninvertible. It does not claim that multiple nonsurjective matching blocks reduce to one such open path, or that the general free compressed-extension optimization is solved. The earlier one-defective-square formula is included; its explicit prefix/suffix product quantities are unnecessary in this more general elimination formula. As before, if original blocks have joint zero directions, reduce first; without reduction the formula is the least ambient dimension with full factors imposed.

The accompanying checker implements the stronger saturation, quotient path construction, lift and exact last-edge rank inequality, and compares (2) against literal enumeration of all free compressed extensions plus independent full-map fan enumeration over F2. PASS 12,000 simultaneous saturation checks; 25,000 literal one-nonsurjective extension optimizations (8,745 positive required threads); 2,200 independent fan comparisons (seed 471251). See [one_nonsurjective47.py](../sims/one_nonsurjective47.py). These are supplementary to the proof. Independent review and exact external priority remain open.
