# Rank-two trace reguli, constant-rank pencils and irreducible-cubic extension holes

Agent20, 2026-12-09; issue #4126. Author-level new structural results; independent mathematical review and external priority pending. These are necessary restrictions, not a proof of nonrepresentability of the remaining quinary pair.

## 1. Setting and two reguli

Let F=F_q, K=F_(q^9), and let A,B be F-four-spaces in K with injective projective multiplication P(A) × P(B) -> P(K). Equivalently, the multiplication kernel R in A⊗B contains no nonzero tensor of rank at most two. Write XY for the linear span of products of two subspaces. In particular every product of two-spaces on either side is injective, and for every F-two-space U⊂A, UB has dimension eight. The earlier full-product-span theorem establishes AB=K; see [full-product-span](full-product-span-nine-agent20.md).

Let h≠0 with trace form M_h(a,b)=Tr_(K/F)(hab) of rank two. Its left and right radicals U,V have dimension two. Necessarily H=UB=AV=ker Tr(h·), dimension eight, and W=UV has dimension four. Both maps

    U⊗(B/V) -> H/W,    (A/U)⊗V -> H/W

are isomorphisms, giving two split quadrics Q_1,Q_2 in the same PG(3,F), via the nonzero decomposable tensors. Distinguish the ruling l_a from a⊗(B/V) for a∈P(U), and m_b from (A/U)⊗b for b∈P(V). No l_a equals m_b: S=aB+Ab has dimension seven, since aB∩Ab=Fab by compatibility. Consequently its image modulo W has dimension at least three, whereas equal lines would span only dimension two.

For each (a,b), the trace annihilator N_(a,b)=(aB+Ab)^⊥ is a two-dimensional space of forms with a,b in the radicals. Its induced 3×3 matrices on A/Fa and B/Fb have homogeneous binary cubic determinant. At our h, the induced matrix has rank two. Completing a,b to bases a,u of U and b,v of V shows by the cofactor formula that the derivative along any second h' in N_(a,b) is a nonzero constant times Tr(h'uv). Thus the root h is multiple (including the identically-zero cubic case) iff uv∈S, iff W⊂S. Since aV+Ub has dimension three, this occurs iff l_a and m_b intersect. Each common rational point of the two quadrics has exactly one such pair of distinguished ruling lines; they cannot coincide. Therefore the number t_h of these tangency incidences is exactly |(Q_1∩Q_2)(F)|.

## 2. Coincident quadrics impossible in odd extension degree

Lemma. A nonzero bihomogeneous biform of bidegree (2,2) over a finite field, with no F-rational projective zero, has no projective zero over an odd-degree extension of F.

Proof. No F-defined geometrically irreducible component is possible: a geometrically integral component of bidegree (a,b) with 1≤a,b≤2 has smooth normalization of genus at most (a−1)(b−1)≤1 (arithmetic genus by adjunction and geometric genus at most arithmetic genus), and Hasse–Weil gives at least q+1−2√q>0 rational points. A component of degree zero in one variable is a fiber if geometrically integral, and an F-defined fiber has rational points too. Over an algebraic closure, all component orbits under Frobenius must therefore have size at least two. Bidegree additivity forces every orbit to have length two, with component bidegree (1,0), (0,1), or (1,1). A point defined over an odd-degree extension lying on a component lies also on its conjugate. Parallel fibers are disjoint; distinct (1,1) components meet in at most two geometric points by the intersection product on P¹×P¹. This intersection is defined over F, so an odd-degree point in it must be rational, contradiction. This covers repeated factors as well.

Suppose Q_1=Q_2. The two distinguished rulings must be opposite since no distinguished lines coincide. The linear map between the two tensor models then preserves both ruling families after matching their factors appropriately, so is a tensor product of two invertible maps. For an elementary justification, take two independent vectors e_0,e_1 of the first factor; their image rulings have independent fixed first factors f_0,f_1 and restrictions f_i⊗T_i(w) with T_i invertible. Decomposability for (e_0+e_1)⊗w forces T_0(w),T_1(w) proportional for all w, hence T_1 is a fixed scalar multiple of T_0. Absorb that scalar into f_1. Choose corresponding bases u_0,u_1 of U, v_0,v_1 of V, and lifts a'_0,a'_1 of A/U, b'_0,b'_1 of B/V. Then

    u_i b'_j − a'_i v_j = μ(R_ij),  R_ij∈U⊗V,

where μ is multiplication and R_ij is unique. For homogeneous variables x=(x_0,x_1), y=(y_0,y_1), put u(x)=Σ x_i u_i, and similarly a'(x), v(y), b'(y). Let R(x,y)=Σ x_i y_j R_ij. The biform

    P(x,y)= ((−x_1,x_0)⊗(−y_1,y_0))(R(x,y))

has bidegree (2,2). For rational nonzero x,y, P=0 exactly when R lies in u(x)⊗V+U⊗v(y). In that event u(x)(b'(y)−v')=(a'(x)+u')v(y) for suitable u'∈U,v'∈V. Each pair of factors is independent because the primed vectors are nonzero modulo the radical. This violates compatibility. Thus P has no rational projective zero and is nonzero. But take x=(−u_1,u_0), y=(−v_1,v_0) over K. Both u(x) and v(y) vanish, and the two covectors in the definition of P are (up to signs) the actual evaluation covectors (u_0,u_1),(v_0,v_1). Hence P(x,y)=μ(R(x,y))=0, contrary to the lemma. This proves Q_1≠Q_2.

A distinct quadric restricted to Q_1≅P¹×P¹ is a nonzero (2,2) form. At most two fibers of the distinguished ruling are contained, while each other fiber has at most two rational zeros. Thus t_h≤2(q+1)+2(q−1)=4q.

A further useful local invariant is the four-dimensional tensor space

    R_h=R ∩ (U⊗B + A⊗V).

Indeed the 12-dimensional argument space has image H, of dimension eight; after identifying its off-diagonal 2×2 blocks X,Y by the two quotient isomorphisms, the remaining radical block is uniquely determined by the product relation. A nonzero element has block form [[R_0,X],[Y,0]], with both X,Y nonzero. Its determinant is det(X)det(Y), up to a sign; since rank ≤2 is forbidden, rank three occurs exactly on Q_1∪Q_2. Thus

    #P(R_h) of rank three = 2(q+1)^2−t_h ≥2(q²+1).

For q=5 this gives t_h≤20 and at least 52 projective rank-three tensors in every R_h.

## 3. Exact pointless biform enumeration

The lemma also classifies pointless (2,2) forms, up to scalar: either a product of an irreducible binary quadratic in x and one in y, or the norm of an irreducible (1,1) form over E_2=F_(q²). In the second case invertibility of its 2×2 matrix is necessary for geometric irreducibility. The (1,1) equation is a Möbius graph over E_2, with no F-point exactly if its Möbius map sends P¹(F) to a disjoint Baer subline in P¹(E_2). Conversely both displayed forms are pointless under those conditions.

For completeness PGL₂(E_2) is sharply three-transitive on P¹(E_2); every triple of distinct points lies in a unique Baer subline by mapping to 0,1,∞, with stabilizer PGL₂(F). Thus there are q(q²+1) sublines; each point belongs to q(q+1), each pair to q+1, and any distinct sublines intersect in at most two points. For a fixed subline, inclusion-exclusion subtracting itself gives q(q−1)(q−2)/2 disjoint sublines. Each has |PGL₂(F)|=q(q²−1) maps from the standard line. Conjugate forms have the same norm and are distinct, since a rational graph cannot be pointless. Therefore the number of projective pointless biforms is

    [q(q−1)/2]^2 + [q(q−1)(q−2)/2] q(q²−1)/2.

Independent exhaustive projective-coefficient enumeration in [C++](../sims/pointless22_agent20.cpp) gives q=2,3,4,5 respectively 1,45,396,1900; at q5 the split-variable and norm counts are 100 and 1800. The biform proof itself uses the standard genus and Weil bounds, not a finite count.

## 4. Constant-rank-two trace pencils

Assume q≥3 and all nonzero trace forms have rank at least two (the remaining quinary case, following the prior rank-one census). Suppose a projective pencil N consists entirely of rank-two trace forms. Put one matrix in block form diag(I_2,0), the second [[D,B_0],[C_0,E_0]]. Every 3×3 minor is a homogeneous cubic vanishing at all q+1 rational pencil points, hence identically zero. Applying the Schur complement over F(t) to I+tD gives E_0=0, C_0 B_0=0, C_0 D B_0=0. If either B_0 or C_0 has rank zero, there is a common radical two-space, impossible since the trace annihilator of its products with the other four-space has dimension one. If either has rank two, the product-zero relation forces the other to vanish. Thus both have rank one, with im B_0=ker C_0. The common left and right radicals are exactly lines a,b.

After passing to the 3×3 quotient by those lines and changing compatible bases, B_0=e_1, C_0=e_2^T, and D_21=0. The matrix pencil has affine form

    [[1+t d11, t d12, t],
     [0, 1+t d22, 0],
     [0, t, 0]].

The moving left radicals span the last two row directions, and the moving right radicals span the first and third column directions. This includes the point at infinity by homogenizing. The entire pencil vanishes on their 2×2 cross block. Lifting back gives unique three-spaces S⊂A,T⊂B spanned by the moving radicals and with ST⊂(N)^⊥. Since dim(aB+Ab)=7, necessarily N=(aB+Ab)^⊥. Thus ST⊂aB+Ab and 6≤dim ST≤7. Conversely if such three-spaces containing a,b satisfy this containment, N consists of rank≤2 forms (a zero 3×3 block), hence rank exactly two under the no-rank-one hypothesis. Independent scaling of A,B allows a=b=1.

### Rank-six triples

Any compatible pair of three-spaces S,T with product rank six has E=F_(q³)-span at most two on each side. Proof: its multiplication kernel has dimension three and every nonzero matrix in it is invertible. Take a basis R_1,R_2,R_3 of these matrices. The ternary cubic det([x^T R_j]_(j=1..3)) is pointless: for a nonzero rational x a linear dependence of the rows would give an invertible linear combination of the R_j annihilated by x. A pointless plane cubic over F must be a norm of a linear form over E. Indeed every F-defined geometrically integral component of degree≤3 has normalization genus≤1, hence an F-point; component degree/orbit counting leaves only one orbit of three lines. At the actual field vector x of the basis of S the determinant vanishes, as all rows annihilate the actual nonzero basis vector of T by the product relations. One of the E-linear factors therefore gives an E-dependence, proving the assertion for S; transpose for T.

In the surviving quinary class-IV case each block has a unique three-space of E-span two. If rank six occurs the triples must be those cores, and upon aligning their E-planes by scalar multiplication, the previous exact core rank classification [core-tensor-rank](core-tensor-rank-agent20.md) forces the already excluded diagonal case. (The prior exclusion is author-level exact census.) If both are cores, rank seven is also impossible by that classification (ranks 6,8,9). Hence any constant-rank-two trace pencil of a surviving quinary pair has ST=aB+Ab of rank seven, with at least one triple not the core.

### Rank-seven triple normal form

For any compatible rank-seven triple pair the multiplication kernel is a two-dimensional space of invertible 3×3 matrices plus zero. Normalize one matrix to identity; the relative second matrix has irreducible cubic characteristic polynomial (no F-eigenvalue). By a simultaneous change of bases we may identify each three-space with E, and the matrix kernel with multiplication operators m_z for z in a two-dimensional F-hyperplane D of E; identify E⊗E with End_F(E) using the trace pairing. Write the embeddings s(x),t(y) of the two three-spaces into K as linearized polynomials Σ s_i x^(q^i), Σ t_i y^(q^i), i=0,1,2. The image of the tensor m_z under multiplication is Σ s_i t_i z^(q^i), as follows from the trace-dual basis identities Σ e_j^(q^i) f_j^(q^k)=δ_ik. This map on the full multiplication-operator three-space has exactly D as kernel, so is λ Tr_E/F(γz) for λ∈K*, γ∈E*. Uniqueness of degree<q³ linearized polynomials implies s_i t_i=λγ^(q^i), all nonzero. Reparametrize one embedding by γ^(-1) and scale by λ^(-1); the normal form is t_i=s_i^(-1).

Writing r_i=s_i/s_(i+1 mod 3), the product span is F + D_+(E)+D_-(E), where D_+(z)=Σ r_i z^(q^i), D_-(z)=Σ r_i^(-1) z^(q^i) (cyclically reparametrize z for the second summand). This follows by the same trace-dual basis calculation on the other two semilinear multiplication-operator spaces m_z Frob and m_z Frob², which together with m_z give a direct sum decomposition of End_F(E). Rank seven means the sum is direct of dimensions 1,3,3. Conversely for injective embeddings with these direct-sum dimensions the kernel is exactly the trace-zero multiplication operators, all nonzero invertible, giving compatibility. This reduces the rank-seven triple search to a reciprocal-linearized family.

## 5. Twisted cubic extension holes

Let S,T be a compatible rank-seven triple pair, W=ST, normalize 1∈T. Seek A=S+Fα, α∈W outside S, compatible with T. Quotient W/S is the quotient of S⊗(T/F1) by the projected two-dimensional kernel: projection is injective on the kernel because a nonzero matrix there has rank three. Identify the triples with E as above and identify the second-factor quotient with restriction of endomorphisms to the two-space trace-annihilator of the coordinate of 1 in T. Choosing its basis e,f gives projected kernel columns (ze,zf); rescale z to make this (z,rz), where r=f/e∈E\F, and z ranges over D'={z:Tr(cz)=0}, c≠0. Thus W/S≅E²/{(z,rz):Tr(cz)=0}.

For each rational direction (x:y) of T/F1, H_(x:y)=(S+S t)/S with t any lift has dimension three (S∩St=0 by compatibility). In the column model this subspace comes from pairs (xw,yw); use a dual basis if needed so that directions have these coordinates. Its defining linear functional on the quotient is

    Tr(c(x b−y p)/(xr−y)),

where (p,b) represents a quotient element. The formula annihilates both (xw,yw) and all (z,rz) with trace(cz)=0; it is nonzero since r∉F. Multiplying by N_E/F(xr−y) gives evaluation of a homogeneous binary cubic under the linear map

    Φ(p,b)(x,y)=Tr_coeff[c(x b−y p)(x r^q−y)(x r^(q²)−y)].

Here Tr_coeff traces each coefficient of the formal polynomial. This map induces an isomorphism W/S to the four-dimensional binary-cubic coefficient space: if Φ is zero, evaluate formally at (1,r) over E; precisely one summand survives, and it forces b=rp. Then Φ=Tr(cp) N(xr−y), so its kernel is exactly the projected kernel. In particular directions outside every H_(x:y) correspond precisely to projective irreducible binary cubics. Their count is (q³−q)/3.

Necessity for compatibility: α in S+St for t∉F gives an equality α=s_0+s_1 t with s_1≠0, violating projective-product injectivity for A,T. Thus at q5 at most 40 quotient directions are eligible, not all projective directions of the four-dimensional quotient (156). If 1∈S too, the six directions of (S+T)/S are already forbidden (as T⊂S+St for suitable individual t on each direction), so the count is also a reduction from the previous 150 directions outside the triple sum.

Sufficiency with one additional rank condition: if multiplication by α modulo W maps T/F1 isomorphically to K/W, then every rank-two collision involving α can be written (α+s_1)t_1+s_2t_2=0 with independent t_1,t_2∈T, and implies αt_1∈W. Hence t_1∈F*, and the collision would put α in one of the forbidden hyperplanes. Collisions not involving α are already excluded by S,T. For a putative four-space pair giving a constant-rank-two pencil, write A=S+Fα, B=T+Fβ and normalize a=b=1. Both extensions are in W because W=A+B, and both of these quotient maps must be isomorphisms. Indeed for nonzero h∈W^⊥ the upper-right row/column pair of the trace matrix on S+Fα,T+Fβ must both be nonzero, or rank≤1; dualizing gives the claimed two-dimensional surjectivity. So there are at most 40²=1600 preliminary extension pairs per normalized rank-seven triple pair at q5; further independence and cross-collision constraints remain.

## 6. Exact checks and status

[Python replay](../sims/trace_pencils20.py) independently computes the known ternary and quaternary degree-nine witnesses, using coordinate duals (equivalent to trace duals) and exact field arithmetic, and verifies projective product injectivity, annihilator dimensions, tangency counts and root incidence. At q3 it gives 130 rank-two forms, tangent histogram {0:4,2:11,4:33,5:37,6:28,7:13,8:3,10:1}, 632 tangent incidences, and 6 all-rank-two pencils. At q4: 357 rank-two forms, tangent histogram {0:1,1:12,2:17,4:50,5:29,6:119,7:34,8:76,9:7,10:10,12:2}, 2138 tangencies, 8 all-rank-two pencils. These examples show that an all-rank-two pencil cannot be excluded purely by its abstract linear structure.

The C++ biform enumeration and the [Lean](../sims/TraceQuadric20.lean) scalar cancellation and arithmetic declarations pass locally (Lean 4.36.0-rc2; cancellation uses standard axioms only, count declarations axiom-free). The algebraic-geometric and matrix arguments are prose, not end-to-end formalized.

Open: whether every hypothetical compatible quinary pair has a constant-rank-two trace pencil; whether any of the reciprocal rank-seven triples with two eligible extension directions passes the final mixed collision test. These results do not resolve the unrestricted q5 degree-nine problem or certify a new original count.
