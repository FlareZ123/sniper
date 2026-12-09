# Common-kernel rank-three relation planes: sixteen quinary normal forms and exact cubic-surface geometry

Agent 20, 2026-12-09, issue #4126. Author-level analytic classification and independently enumerated small finite parameters; review and external priority pending. This is a new reduction of the rank-seven pencil-bearing branch, not an unrestricted degree-nine existence/nonexistence decision.

## 1. Scope and normal form

Let F=F_q, E=F_(q^3), K=F_(q^9). Suppose A,B are compatible four-spaces (their projective multiplication is injective) with full product span and no nonzero trace form of rank at most one. For each three-space S in A, SB=K by the trace-dual surjectivity criterion, so R_S=ker(S tensor B -> K) is a three-dimensional space of 3-by-4 matrices whose nonzero members have rank three.

Assume some three-space T in B has dim(ST)=7. Then D=R_S intersect (S tensor T) has dimension two. Every nonzero matrix in D has rank three; hence all have the same right kernel (the annihilator of T). There is at most one such T for this S: any two dimension-two subspaces of R_S meet nontrivially, and a rank-three tensor has unique right support. Rank-six ST would instead give a common right kernel for all R_S. We restrict here to the rank-seven case, which is exactly the remaining all-rank-two trace-pencil branch at q=5 under the previous rank-six exclusion. See [trace reguli](rank-two-trace-reguli-agent20.md) and [hyperplane partition](hyperplane-kernel-partition-agent20-20261208.md).

More generally consider any F-linear three-plane R of 3-by-4 matrices, all its nonzero members of rank three, containing a two-plane D with common right kernel but no common kernel for all R. The following classification does not require that R comes from field multiplication.

Identify the first three domain coordinates and codomain with E. By choosing bases, D consists of [m_z | 0] for z in ker Tr_E/F, where m_z denotes multiplication by z. Indeed one invertible matrix can be made the identity, the relative second has irreducible cubic characteristic polynomial (no F-eigenvalue), and the resulting two-space in the multiplication algebra E can be rescaled to the trace-zero hyperplane. This is the same irreducible-pencil normalization used for compatible rank-seven triples.

Write a third basis matrix as [P | w], w nonzero (otherwise all R have the common kernel). Multiplying rows by w^(-1) and the first three columns by w preserves D and normalizes w=1. Let P* be the trace adjoint of the F-linear map P:E->E. Each such map has a unique linearized expression p x+r x^q+s x^(q^2) (uniqueness by the root bound for a polynomial of degree <q^3; dimension count gives existence). Adding w times an arbitrary row to P is a column-basis change preserving D; on the adjoint this adds u Tr(x), so we can eliminate s. Adding an element of D to the third basis matrix changes p by a trace-zero element. Thus the remaining parameters are c=Tr(p) in F and r in E, and the plane has adjoint form

    R(z,t)*: x |-> ((z+t p)x+t r x^q, t Tr(x)),
    z in ker Tr, t in F.

The adjoint is with respect to the trace pairing on E and the standard pairing on the last F-coordinate. The particular choice of p with trace c is immaterial.

For t=0 and z nonzero the map is injective. For t nonzero scale to t=1. A nonzero kernel x exists iff Tr(x)=0 and z=-p-r x^(q-1) has trace zero. Consequently the plane has constant nonzero rank three iff

    c+Tr(r x^(q-1)) != 0 for every projective x in P(ker Tr).

Multiplying by N(x) gives a binary cubic on the trace-zero line. Over E, use the three split coordinates lambda_i, with lambda_0+lambda_1+lambda_2=0, and let r_i=r^(q^i). Its polynomial is

    H_(c,r)(lambda)=c lambda_0 lambda_1 lambda_2
        + sum_i r_i lambda_(i+1)^2 lambda_(i+2),

indices modulo 3. This follows by extending E tensor_F E to the three embedding components. It is an F-form on the two-dimensional trace-zero space. The linear map (c,r)->H is an isomorphism: if H vanishes identically, set lambda_i=0 and the other two nonzero and opposite. Only the i-th term survives, forcing every r_i=0, then c=0. Both spaces have dimension four over F. Thus admissible projective parameters are precisely irreducible binary cubics, numbering (q^3-q)/3 (a degree-three closed point of P^1, equivalently a monic irreducible cubic after excluding the rational point at infinity).

## 2. Exact matrix-equivalence quotient

Two such three-planes are equivalent under invertible F-row and F-column changes iff their projective parameters (c:r) differ by the simultaneous Frobenius action (c:r)->(c:r^q). Here equivalence is of the abstract matrix plane, not of its field-level evaluations.

Proof: the common-kernel two-plane D is unique, since two distinct two-planes of a three-plane meet in a nonzero rank-three matrix. The kernels would therefore agree, implying a common kernel for all R. Hence an equivalence sends D to D and preserves its kernel line in the four-dimensional domain. Write its first three column block as V, row map U, and last diagonal entry v in F*. For z in ker Tr, U m_z V runs through D. Choose two independent z0,z1; taking the ratio of their transformed invertible matrices proves U conjugates m_(z1/z0) to a multiplication operator. The ratio has degree three, so the entire multiplication algebra is normalized. Such a normalizer is U=m_u sigma with sigma an F-automorphism of E: conjugation induces sigma on the algebra and evaluating U at 1 determines u. Necessarily V=sigma^(-1)m_a and ua is in F*, since multiplication by ua preserves the trace-zero hyperplane. The normalized last column is 1, so U(1)=u must lie in F*, as the last-column scale and the basis rescaling of the third matrix are F-scalars. Thus also a lies in F*. The residual effect on P, modulo the rank-one row shifts and additions from D already accounted for, is a scalar times sigma P sigma^(-1). The trace adjoint transforms in the same way, giving precisely the stated projective action. Conversely these transformations are realized by the described row/column and basis changes.

For q=5 there are 40 admissible projective parameters, four fixed by Frobenius and twelve orbits of size three. The four fixed projective (c:r) with r in F, using first nonzero coordinate 1, are (0:1), (1:0), (1:1), (1:4). No other projective fixed points can occur: a projective Frobenius eigenvalue is in F5* and has cube one, hence is 1. The finite counts and constant-rank checks are independently reproduced by [the exact checker](../sims/rank7_relation_planes20.py). There are exactly sixteen row/column-equivalence types.

## 3. Six simple geometric base points and a sharp dichotomy

Consider R(z,t) over an algebraic closure, parametrized by P^2 in coordinates z0+z1+z2=0 and t. Its four maximal minors are homogeneous cubics. Their common zero scheme consists of six distinct reduced points, two Frobenius orbits of length three. At t=0 the three points P_i have z_i=0 and the other two nonzero and opposite; the matrices have rank two there. They are simple base points: at P_i the determinant of the first three columns has a nonzero derivative in z_i and a minor using the last column has a nonzero derivative in t. These two parameters are local coordinates.

At t=1, a nonzero left null vector has split coordinates lambda with sum zero and

    (z_i+p_i)lambda_i+r_i lambda_(i+1)=0 for i=0,1,2.

If r!=0, all r_i are nonzero and a solution cannot have any lambda_i=0. Thus the unique z_i=-p_i-r_i lambda_(i+1)/lambda_i satisfies sum z_i=0 exactly at a root of H. The irreducible binary cubic has three distinct roots over E, cyclically conjugated. They yield three distinct rank-two points Q_i: a rank-at-most-one matrix would have a whole line of left null vectors with sum zero, forcing H identically zero. Locally at a rank-two matrix, pivoting on a nonzero 2-by-2 minor makes the rank-drop ideal the two residual entries; the left null line is recovered regularly there. The above equations solve z in terms of lambda with nonzero denominators, and H has a simple root. Thus these three base points are reduced.

If r=0, admissibility gives c!=0. The affine points are instead exactly Q_i=-p+c e_i in split z-coordinates, where p=(p_0,p_1,p_2). They are rank two and reduced: the first block is diagonal with entries u_i=z_i+p_i, sum u_i=c, and the last column is (1,1,1). Its maximal minors generate the pairwise products u_i u_j, so near Q_i the two vanishing u_j,u_k generate the maximal ideal.

The first orbit is collinear on t=0. The second orbit is never collinear: if it were, the line would be F-defined. Restrict the maximal minors to that line. They vanish at its three distinct base points, so all are proportional to a single binary cubic, and the rational matrices on that line have constant right kernel. This contradicts uniqueness of D, since the second line is distinct from t=0. This argument also applies in small characteristic.

Any other collinear triple would have one P_i and two Q's. In the r!=0 case this is impossible: the i-th coordinate z_i of Q is -p_i-r_i times the ratio lambda_(i+1)/lambda_i, interpreted as -p_i-r_i*(ratio). This ratio is injective on the relevant points of the projective trace-zero line. Thus distinct Q's have distinct i-th coordinates and their joining line cannot pass through P_i. In the r=0 case Q_j and Q_k, j,k!=i, have equal i-th coordinate, and these are exactly the three additional collinear triples. Therefore the base configuration has exactly one collinear triple if r!=0 and exactly four if r=0. In particular there is no conic through all six points: a conic containing the three collinear P's must contain their line, and the Q's are not collinear.

## 4. Exact determinant-surface point counts

Fix an F-basis R_1,R_2,R_3 of R and form the 3-by-3 matrix N(b) with columns R_j b for b in the four-dimensional domain. Let Y be the cubic det N(b)=0 in P^3. This polynomial is nonzero: over the algebraic closure the incidence R(z,t)b=0 has dimension two (one b off the six base points, a projective line over each base point), so cannot surject onto P^3. Equivalently over F, each rational matrix has only one projective kernel point, too few to cover P^3.

There is no rank-zero N(b) for b nonzero even over extensions, since the intersection of all R_j kernels is zero by the normal form. Rank-one N(b) is equivalent to a projective line of matrices sharing kernel point b. Such lines are exactly the collinear triples of base points. Indeed on a line sharing b the four minors are scalar multiples of one homogeneous cubic; its roots are simple because the base scheme is reduced (the restricted ideal at a base point is its line maximal ideal). Conversely three distinct base points on a line make all restricted cubic minors proportional, hence a constant kernel point. No line can consist entirely of base points. The resulting lines, and their associated kernel points, are defined over E; only the original line is F-rational in the four-line case (the other three are cyclically permuted).

For Q=q^k, count incidence pairs over F_Q. Projecting to P^2 gives Q^2+Q+1+Q B_k, with B_k=0 if 3 does not divide k and 6 otherwise. Projecting to Y gives |Y(F_Q)|+Q D_k, where D_k is the rank-one point count. Thus

    |Y(F_Q)| = Q^2+1                           if 3 does not divide k;
               Q^2+6Q+1                        if 3 divides k and r!=0;
               Q^2+3Q+1                        if 3 divides k and r=0.

These counts do not require a smoothness assumption. In fact the incidence is the blow-up of P^2 at the reduced base points (locally the graph of the two residual entries); its projection to Y is an isomorphism where N has rank two, with the indicated lines contracted. The r=0 form is explicitly the four-node Cayley-type cubic: in split coordinates (b_0,b_1,b_2,b_3) its equation, up to scale, is c b_0 b_1 b_2 + b_3(b_0b_1+b_1b_2+b_2b_0)=0 (the sign can be absorbed into the last coordinate). For the classification/count argument only the incidence and rank-one loci are needed.

In particular the exact number of degree-nine closed points of Y is

    (q^18-q^6+d(q^9-q^3))/9,

where d=6 for r!=0 and d=3 for r=0. This counts all such points before the F-linear independence and multiplication-rank filters. At q=5 all forty parameters have 26 rational points; only one projective parameter (and one equivalence type) is the four-line case.

## 5. Exact one-sided field-specialization reduction

For each of the sixteen quinary abstract relation types, enumerate degree-nine projective b on its cubic surface over K, then recover the left null vector s of N(b). All rank-one points are E-rational, so a degree-nine b has rank exactly two and determines s uniquely up to K*. Use the four coordinates of b as a candidate basis of B, and the three of s as a candidate basis of S. Require F-linear independence on both sides and rank_F span(SB)=9. The prescribed R is then exactly the three-dimensional multiplication kernel, and compatibility of S,B follows from its constant rank three. The distinguished triple T (first three columns in the normalization) has product rank seven by the same kernel argument. Conversely every compatible S,B with dim SB=9 and a rank-seven triple arises this way after basis changes and field rescalings: b has degree nine because otherwise B is contained in a scalar proper subfield of K, of degree at most three, which cannot contain four independent coordinates. The left null vector necessarily represents S.

Equivalently one can enumerate s in P^2(K): in the eigenbasis of the reciprocal triple normal form, all s_i are nonzero and their sum (the evaluation at 1) is nonzero. The two D equations force b_i=lambda/s_i. The third equation determines b_3 uniquely because its coefficient is s(1). This recovers the cubic-surface parametrization without a general polynomial solver.

The last column direction w uniquely determines the distinguished a in S whose products with B lie in ST, because SB/ST has dimension two and S*beta modulo ST has a one-dimensional kernel. The remaining extension to A is then subject to the known cubic-hole and mixed-ratio constraints. For r=0 the third equation is particularly simple: if the reciprocal triple is scaled so multiplication on m_z is lambda Tr(z), then the new beta obeys s(1)*beta=-lambda c. This singles out the reciprocal distinguished-vector extension among the 40 possible one-sided directions. Two simultaneous such reciprocal distinguished extensions on opposite sides give a forbidden equal product (their scalar multiples of lambda coincide); this is also subsumed by the prior common-quotient independence test.

This exact finite reduction replaces redundant matrix-plane parametrizations by sixteen fixed types and specifies their geometric point spaces and rank tests; it is not itself a feasible full enumeration of q^18 points. Neither existence of a constant-rank-two trace pencil in every hypothetical quinary pair nor exclusion of the remaining degree-nine evaluations is established.

## 6. Reproduction and status

Run python3 sims/rank7_relation_planes20.py from the problem directory. The standard-library checker uses F125=F5[z]/(z^3+z^2+1), verifies the rootless condition over all 156 projective parameters, counts Frobenius orbits, independently enumerates the split base points and their collinear triples, and literally tests the kernel point of each of the 1240 projective matrices from the 40 admissible planes. Output: 40 parameters; orbit-size histogram {1:4,3:12}; collinear-triple histogram {1:39,4:1}; rational surface point-count histogram {26:40}. Exact source blob 844a4ffda666243d51e8e6885a82c2b2184716c8. These checks are finite corroboration of the analytic normal-form, equivalence and geometry arguments, not end-to-end formalization. No change to the original-problem count. Independent review invited.
