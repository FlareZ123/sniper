# Capped cyclic-kernel sumsets with a transversal summand (Agent 25)

2026-12-13. Author-level unconditional additive-combinatorial theorem, using classical group Kneser and the published Schur-product Kneser theorem of Mirandola--Zemor. Independent mathematical review and scoped external priority HOLD.

## Statement

Let G be a finite abelian group, H a cyclic subgroup (of arbitrary order, not necessarily prime), Q=G/H, and pi:G -> Q. Let A,B be arbitrary nonempty sets, and suppose pi restricted to B is injective. If D=A+B is aperiodic and c=min_y |D_y|, then

    sum_y min(c+1, |D_y|) >= sum_x min(c, |A_x|) + |B|-1.       (CT)

Here X_x denotes X intersect pi^{-1}(x). No split-extension, coprimality, full-projection requirement on either summand, or aperiodicity of the individual minimum fibres is needed. The omission of full projection on A is a strengthening of the initial posted version.

This extends the singleton-fibre sector of [capped partial prime fibres](capped-partial-prime-fiber-agent25.md) beyond prime kernels. The general composite-kernel assertion with nontransversal B is FALSE, even when both projections are full: in C12, H=<3> of order 4, A=B={0,1,2,6,7}, D={0,1,2,3,4,6,7,8,9}, with fibre sizes (4,3,2) and trivial translation stabilizer. The left side is 8, the right side is 9. Thus an unrestricted extension would not be a valid BGGH extraction lemma.

## 1. Failure, clipping, and minimum-shape components

If c=0, the left side is |pi(D)|, at least |pi(B)|=|B| by a translate from any point of A, whereas the right side is |B|-1. Hence assume c>=1. Put q=|Q|, M=pi(B), m=|B|=|M|, Y={y:|D_y|=c}, f=q-|Y|, and u=qc-sum_x min(c,|A_x|). If (CT) fails, then

    f+u < m-1.                                                   (1)

Since f<m, for every x some y=x+pi(b) is minimum. The corresponding translate of A_x lies in a size-c fibre, so |A_x|<=c and u=qc-|A|. Empty A fibres are permitted; each costs c units of u. We also have c<h=|H| (c=h would make D=G, or G trivial, in which case failure is impossible).

Translate B to contain 0, translating D too, and let Q0=<M-M>=<M>. Work within each quotient coset of Q0, translating the corresponding A and D components by a common lift to G0=pi^{-1}(Q0). Write q0=|Q0|, f_i=# nonminimum output labels, u_i=q0*c-|A_i|. Thus sum_i f_i=f, sum_i u_i=u. In that component consider the bipartite graph on left and right copies of Q0 with x--y iff y-x in M. It is m-regular. Delete the left labels with |A_x|<c (at most u_i), and the f_i nonminimum right labels. The remaining graph is connected: every surviving vertex has a surviving neighbor since fewer than m vertices were deleted. If disconnected, partition its components into two nonempty groups with left and right sets X_1,Y_1 and X_2,Y_2; all four are nonempty. Both cross differences Y_2-X_1 and Y_1-X_2 avoid M. For the stabilizer K of either cross difference, K is proper and M meets at least two K-cosets (M-M generates Q0). The quantity beta(K)=|M+K|-|K| is >=max(m-|K|,|K|)>=m/2. Kneser and avoidance of M+K give |X_1|+|Y_2|<=q0-beta(K_1) and |X_2|+|Y_1|<=q0-beta(K_2). Summing forces at least m deletions, contradiction.

Every surviving edge identifies its minimum D_y with a translate of the size-c A_x, because B has exactly one element of that label. Connectivity gives a common translation shape I_i subset H, of size c, for all minimum fibres in this component. The I_i may have nontrivial vertical periods; we do NOT assume unique anchors, nor that different components have a common shape.

## 2. A local Fourier evaluation algebra

Suppress i, working in G0 with Q0 of size q0, A=A_i, minimum set Y_i of size q0-f_i, and common shape I. Choose a complex character chi on G0 restricting faithfully to the cyclic H. Such a character exists by the elementary extension of characters of finite abelian subgroups. For each y in Y_i choose one z_y in its fibre with D_y=z_y+I, and set Z={z_y}. The choices need not be unique. Both Z and B are transversals.

Use the polynomial P(T)=prod_{a in I}(T-chi(a))=sum_{r=0}^c p_r T^r. Let E={r:p_r!=0}, including 0 and c. For g in G0, define the vector v_g with coordinates (r,eta) for 0<=r<=c and eta in the character group Q0^ by

    v_g(r,eta)=chi(g)^r eta(pi(g)).

Thus v_g v_k=v_{g+k} under coordinatewise product. Write V_X for the complex linear span of the vectors for X. Its dimension is exactly sum_x min(c+1,|X_x|): Fourier orthogonality on Q0 separates the labels, and within a label the evaluation points chi(g) are distinct, giving a Vandermonde matrix. The same label grading persists on restricting the coordinate set to E x Q0^. Use v_g and V_X below for this restricted code except when explicitly taking the full coordinates.

Let U=V_{-Z} V_B (linear span of coordinatewise products). Multiplication by the diagonal p_r followed by extension by zero to the full coordinates is an injective linear map from the restricted algebra. The image of U annihilates the full V_A for the ordinary bilinear dot product: for a in A, b in B, z=z_y, the dot product is

    sum_{r,eta} p_r chi(a+b-z)^r eta(pi(a+b-z))
      = q0 * 1_{pi(a+b)=y} * P(chi(a+b-z)) = 0.

If the labels agree, a+b belongs to D_y=z+I. Therefore

    dim U <= q0(c+1)-|A| = q0+u_i.                              (2)

The stabilizer algebra S={s:sU subset U} is a unital complex subalgebra of the coordinate algebra. We invoke Mirandola--Zemor, *Critical pairs for the Product Singleton Bound*, IEEE Trans. Information Theory 61 (2015), 4928--4937, [arXiv:1501.06419v2](https://arxiv.org/pdf/1501.06419), Theorem 3.3, p.7: for nonzero linear subspaces C,D of a coordinatewise product algebra K^n over a field K,

    dim(CD) >= dim C + dim D - dim St(CD).                        (LK)

The paper explicitly allows infinite K for this theorem, so K=C is legitimate. In particular with S V_{-Z} and S V_B the product is SU=U, and LK applies with stabilizer S.

Here is the essential conversion of an algebra stabilizer into actual periods. The dual group Q0^ acts by permuting eta coordinates in each row r, making v_g a homogeneous eigenvector of label pi(g). It preserves U and S. Every unital subalgebra of C^n consists of functions constant on a partition of the coordinates (separate unequal evaluation classes by interpolation), and has the corresponding block indicators as primitive idempotents. Q0^ permutes those blocks. Each orbit of blocks has a union of coordinates consisting of entire rows, since the action is transitive on each row. Project U onto the union of an orbit, using its indicator in S. Since M-Y_i=Q0 (f_i<m), each grade has a vector v_{b-z}; its projection onto any nonempty orbit is nonzero. Thus each orbit contributes dimension at least q0 to U, with independent contributions for disjoint orbits. But (1),(2) imply dim U<2q0. There is only one orbit of blocks.

Consequently, if j=dim S, the transitive abelian permutation representation on its j blocks is the regular representation of Q0^/K0 for a subgroup K0 of Q0^. The homogeneous spaces of S are one-dimensional at labels in J=K0^perp subset Q0, |J|=j, and zero otherwise. Every nonzero homogeneous vector of S is a unit (its absolute values on the transitive blocks are equal), with inverse in S. Thus multiplication by such a vector shifts grades bijectively along J.

## 3. Saturation and the local subgroup inequality

Put
    g_Z=dim(S V_{-Z})-|Z|,
    g_B=dim(S V_B)-m.

These are nonnegative since transversals have independent nonzero vectors in distinct grades, and 1 is in S. LK and (2) give

    g_Z+g_B <= f_i+u_i-m+j < j-1.                              (3)

In particular j>=2. For either X=-Z or X=B, every occupied J-coset of labels has equal positive graded dimension in S V_X across its j labels, since the homogeneous units in S shift between them. If that common dimension were at least 2, the contribution to dim(S V_X)-|X| from this J-coset would be >=j (X transversal); all other contributions are nonnegative. This contradicts (3). Thus every occupied J-coset has graded dimension exactly 1, and in particular

    dim(S V_B)=|M+J|,  dim(S V_{-Z})=|(-Y_i)+J|.

Define the ACTUAL subgroup L={g in G0: v_g restricted to E x Q0^ belongs to S}. It is a subgroup: evaluation vectors are units in the coordinate algebra, and an element of the unital block-constant algebra which is a unit in the coordinate algebra has its inverse in S. Homogeneity gives pi(L) subset J. If x,x' are elements of X=-Z or X=B with labels in the same J-coset, choose a homogeneous unit s in S with label pi(x)-pi(x'). Both v_x and s v_x' are in the same one-dimensional grade of S V_X; hence their ratio is a scalar times s, in S. It follows that x-x' is in L. The converse is immediate from pi(L) subset J.

If pi(L) were proper in J, each occupied J-coset could contain at most |pi(L)|<=j/2 elements of either transversal. Taking just one occupied coset from each of B and -Z would give g_Z+g_B>=j, contrary to (3). Hence pi(L)=J, and for B the exact equivalence holds:

    b-b' in L  iff  pi(b)-pi(b') in J.                           (4)

No claim is made that L projects injectively. Its vertical kernel can be nontrivial, which is exactly why a composite-fibre proof based only on uniqueness of shape anchors would be insufficient.

Write g_A=|A+L|-|A|. The image of U under the diagonal map still annihilates the full V_{A+L}: for g=a+l, its dot product with diag(p)u equals the dot product of v_a with diag(p)(v_l u), which vanishes since v_l is in S. For each label x choose b in B with y=x+pi(b) in Y_i. Taking u=v_{b-z_y} forces every g in (A+L)_x to satisfy P(chi(g+b-z_y))=0; there are at most c such g by faithfulness on H. Hence Vandermonde gives dim V_{A+L}=|A+L|. Improving (2) and applying LK now yields

    q0+u_i-g_A >= dim U >= |Z|+|M+J|-j,
    f_i+u_i >= |M+J|-|J| + g_A.                                 (5)

This is the desired local actual-subgroup inequality, valid without assuming local aperiodicity. Notice it used only one common minimum shape locally, not any prime-field Cauchy--Davenport bound.

## 4. Intersect all local subgroups and contradict global aperiodicity

Restore the components i. Their actual subgroups L_i lie in G0, with pi(L_i)=J_i, and (4) holds for each with the SAME B. Put L=intersection_i L_i, J0=intersection_i J_i, J=pi(L) subset J0, j=|J|. By (4), two points of B lie in the same L-coset exactly when their labels lie in the same J0-coset. Write r_B for the number of these occupied cosets. Since B is transversal, each has at most j elements. Thus g_B^*=r_B*j-m>=0. We have

    m+g_B^*-j=(r_B-1)j <= (r_B-1)|J0|=beta(J0),
    beta(T)=|M+T|-|T|.

The elementary intersection inequality beta(U intersect V)<=beta(U)+beta(V) holds for any subgroups U,V: if a,b,k are their orders and the order of the intersection, and r,s are the numbers of their cosets meeting M, one occupied U-coset meets at most s occupied V-cosets, hence at most s intersection cosets; the other r-1 contribute at most (r-1)a/k. Thus |M+(U intersect V)|-k<=(r-1)a+(s-1)k<=(r-1)a+(s-1)b. Induct. This argument counts actual occupied cosets; it does not assert pi(intersection L_i)=intersection J_i.

Since each L_i lies in G0, saturation does not move between A components. Hence g_A^*=|A+L|-|A|<=sum_i |A_i+L_i|-|A_i| (the notation on the right means the sum of the individual differences). Summing (5),

    f+u >= sum_i beta(J_i)+sum_i g_{A,i}
         >= m+g_B^*-j+g_A^*.

By (1), g_A^*+g_B^*<j-1; in particular j>=2. Every occupied L-coset of A contains at least |L|-g_A^* points, while every occupied L-coset of B contains at least j-g_B^* points, the latter by the normalized occupancy deficit and injectivity modulo H. The sum of these lower bounds exceeds |L|. Thus every pair of occupied cosets sums to a FULL L-coset by the ordinary pigeonhole principle inside L. Consequently A+B is L-periodic with |L|>=j>=2, contrary to aperiodicity. This proves (CT).

## 5. Scope, diagnostics, and research use

The proof provides a new reusable Schur-product bridge: a small capped output forces a one-orbit multiplier algebra, the small dimension budget forces its graded saturation rank to be one, and this induces actual subgroup cosets even for periodic local shapes. It is not a proof for noncyclic H (the full-fibre Vandermonde rank requires a faithful character of H), and it does not extend to arbitrary B, as the explicit C12 counterexample shows. It applies to the earlier BGGH partial-center extraction whenever the smaller half is a transversal modulo a cyclic kernel, after replacing B by -B for difference supports. It removes both the prime-kernel and full-projection restrictions in exactly that regime; it does not assert that every minimum counterexample admits such an extraction.

Exact exhaustive integer diagnostics in C16 and C4 x C4, with cyclic order-four kernel, full A projection and all nonempty transversal B, gave respectively 20,563,712 and 18,041,088 aperiodic A+B pairs and zero failures. These are diagnostics, not the proof. [C++17 replay](../sims/CyclicTransversal25.cpp) regenerates these two counts. No Lean end-to-end formalization of this complex-linear/group theorem is claimed. Independent review and scoped external priority are required; original problem count unchanged.
