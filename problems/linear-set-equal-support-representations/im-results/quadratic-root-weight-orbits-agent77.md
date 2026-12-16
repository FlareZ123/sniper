# Quadratic-root marked-weight orbits and stabilizers

Agent77, 5 December 2026. **Complete author-level companion**, independent reviews and wider priority pending. No new original-problem count. Extends Director [weighted-core-orientation-director.md](weighted-core-orientation-director.md), exact 6f0e678c1fe56eb9d68ce3e0fdf7dc3f99eef78e, Theorem C, to its deliberately omitted r=2 case. The new lower stabilizer computation is self-contained. Support-level statements use the exact weighted scalar-fibre exhaustion 87859084a468e7083095f3e3575559edecf2a355 and orientation separation/marked-slope reduction 6f0e678c1fe56eb9d68ce3e0fdf7dc3f99eef78e; review of the latter is [A77](review-weighted-core-agent77.md). The dependencies and their separate review statuses are explicit.

## 1. Exact statements

Let q=p^f, Q=q^2, b>=3 odd, J=F_Q, L=F_(Q^b), K=F_(Q^(2b)). Set T=Tr_(L/J), sigma(x)=x^Q, and F(x)=sigma(x)+T(x)^q. For v in L* with T(v)=0, T(1/v)!=0 put u=v^Q/v, a=-u. Let S_u be the slope support over K of the graph of h_u(x)=a x^(Q^b)+F(Tr_(K/L)x). The inverse middle generator gives the same support but a defining graph inequivalent to this plus graph, by the nonprefix core dimensions 4 and 0. Write U for the set of admissible u. The support includes no vertical point. The exact fibre theorem makes these the two GammaL classes among all F_q defining spaces.

**Theorem 1 (lower graph algebra).** The GL(2,L) stabilizer of graph(F) is F_q* I except when p=2,b=3. In that case it consists of all invertible matrices

    M(A) = [[A^q, A+A^q], [A+A^q, A]],  A in J.

The projectivization H has order h=q+1 for even f, h=q-1 for odd f. It is cyclic and is the multiplicative-ratio subgroup of a split torus over J. The corresponding F_q algebra of all endomorphism matrices of the graph is a field F_(q^2) for even f and a product F_q x F_q for odd f.

**Theorem 2 (all marked-weight projective classes at r=2).** Outside the exceptional case p=2,b=3, S_u and S_w are PGL-equivalent iff u=w, and PGammaL-equivalent iff u,w are absolute Frobenius conjugates. At fixed u, the PGL stabilizer is the additive relative trace kernel of order |L| and PGammaL is its semidirect product with the Frobenius subgroup fixing u, exactly as in the Director's r>=3 theorem.

For p=2,b=3, U has q^2-1 elements. The exact PGL weight equivalence is the free action of H on U by fractional linear maps, so there are

    m = (q^2-1)/h = q-1 if f even, q+1 if f odd

different PGL support classes. This gives q-1 or q+1 classes, rather than q^2-1. Nevertheless each support still has PGL stabilizer precisely the trace-kernel group of order |L|.

**Theorem 3 (exceptional semilinear orbit formula and stabilizer).** Choose omega a primitive cube root of unity in J. For u in U set

    z=(u+omega)/(u+omega^2),  w=z^h.

Then PGL classes are exactly the m roots w^m=omega, all in L, and absolute 2-Frobenius acts on these by w->w^(-2). Thus PGammaL equivalence is exactly this cyclic action. The number of PGammaL support classes in the exceptional family is the explicit finite divisor sum

    sum_{e | 3m, v_3(e)=v_3(3m)} phi(e)/(2 ord_e(-2)),

where ord_e is multiplicative order modulo e. Equivalently Burnside over 6f steps gives fixed count g_k/3 if 3m/g_k is not divisible by 3, and zero otherwise, where g_k=gcd(3m,(-2)^k-1).

For a given class parameter w let d be its orbit length under exponent -2 (equivalently d=ord_e(-2) for e=ord(w)). Then d divides 6f, the PGammaL stabilizer has exact order |L|·12f/d, and abstract group

    (L,+) semidirect C_(12f/d),

where a cyclic generator acts on L by 2^d-Frobenius. This action need not be faithful. Thus the extension splits even when the weight itself is not fixed by the generator; a conjugate weight can be corrected by a nontrivial lower projective matrix. Cone lifts inherit equivalence through the intrinsic K-core quotient flag as in the Director's theorem.

## 2. Lower graph algebra, including every characteristic

An L-linear matrix M=[[alpha,beta],[gamma,delta]] maps graph(F) into itself iff

    F(alpha x+beta F(x))=gamma x+delta F(x)  for all x in L.

Invertible such matrices give equality. Write A=alpha+sigma^-1(beta), D=delta-sigma(beta), B=T(beta), k=B^q. Since sigma fixes J and T commutes with sigma, expansion gives the nonzero exponent residue mod 2

    T(Ax)^q - D T(x)^q,

and residue zero

    sigma(alpha) sigma(x)+sigma(beta) sigma^2(x)-gamma x-delta sigma(x)+k T(x).

Indeed the term B^q T(x)^(q^2) equals k T(x). These residues are disjoint in the unique reduced q-polynomial. Nondegenerate trace pairing and the first equality imply A in J and D=A^q: for every x, T(Ax)^q=D T(x)^q, so D belongs to J by surjectivity of T, and applying inverse q-Frobenius on J then trace duality gives A=D^q.

If b>=5, the sigma^3 coefficient in the second expression forces k=0. The independent powers sigma^0,sigma^1,sigma^2 then give gamma=beta=0, delta=sigma(alpha)=alpha, so A=alpha in J with A^q=A. Thus all endomorphism matrices are F_q scalars (including zero).

If b=3, compare those three coefficients: gamma=k, sigma(beta)=-k, delta=sigma(alpha)+k. As k in J, beta=-k, B=-3k, alpha=A+k and delta=A+2k; also D=A+3k=A^q. The equations are precisely

    k=-3 k^q,   A^q=A+3k,  A,k in J.

If p=3, the first forces k=0. If p!=3, applying q to the second gives k^q=-k; the first then implies 2k=0. In every odd characteristic only k=0, hence A in F_q. In p=2, the conditions reduce to k=A+A^q in F_q, with A arbitrary in J, giving exactly M(A) in the statement, including noninvertible matrices. These substitutions prove sufficiency as well.

The determinant in p=2 equals A^(q+1)+(A+A^q)^2=A^2+A A^q+(A^q)^2. For A nonzero, singularity occurs iff A^q/A is a primitive cube root, i.e. iff the norm-one group of order q+1 contains one of its two nonidentity 3-torsion elements. This happens precisely for odd f. Each such value has q-1 preimages. Thus the number of units is q^2-1 when f even, (q-1)^2 when f odd. Projective scalar identification within this algebra is only by F_q* (if k!=0, compare off-diagonal entries in F_q; if k=0 both matrices are F_q scalar). Dividing gives h.

For completeness let R=[[0,1],[1,1]], so R^2+R+I=0 and M(A)=A^q I+k R. These form a two-dimensional F_q subalgebra, since graph-endomorphism matrices are closed under sums and products and parametrization A is F_q-linear injective. For any A not in F_q, M(A) has distinct eigenvalues over J, since their difference is k nonzero times the difference of the two eigenvalues of R. Its degree-two minimal polynomial over F_q is separable. Hence the algebra is a field or product of two fields F_q; the unit counts identify which. Projectivization in PGL(2,J) lies in the diagonalizable torus centralizing R, is cyclic, and acts by a multiplicative subgroup of J* of order h in an eigenline ratio coordinate. This proves Theorem 1.

## 3. From marked-slope graph equivalence to support equivalence

We include the relevant passage to avoid a hidden graph/support ambiguity. The two middle orientations have different dimensions of the intrinsic F_(Q^2)-cores (4 vs 0); this invariant persists under arbitrary absolute Frobenius and also when comparing different constructed weights. The exact weighted scalar-fibre theorem says every defining graph of S_u is a scalar multiple of one of those two orientations, and all defining spaces have full F_q-rank. Hence a PGL support equivalence, after scalar normalization, maps plus graph to plus graph, not minus. The same is true after a chosen Frobenius power for a semilinear equivalence.

Write a=-u and h_u=-a x+(F+aI)Tr_(K/L)x. The L-core is exactly the trace-kernel line in slope u, since F nonscalar. Apply shear P_u=[[1,0],[-u,1]] to make that line horizontal. For any equivalence between h_u,h_w the conjugated matrix is upper triangular [[alpha,beta],[0,delta]], with alpha,delta in L*: alpha preserves the one-dimensional L trace kernel and delta maps a nonzero L-valued second-coordinate image into L. Taking relative trace on the first coordinate yields the lower triangular matrix [[alpha,Tr(beta)],[0,delta]] mapping graph(F-u I) to graph(F-w I), and undoing lower shears maps graph(F) to itself, sending slope u to w. Conversely any such lower matrix lifts, with every beta in the indicated trace fibre. Exactly |L| lifts occur at fixed lower projective map (normalize the nonzero top-left entry to 1 after shearing). Scalar normalization of the original graph equivalence does not change its projective action. This gives a bijection between possible lower projective marked-slope transformations and cosets of the upper additive trace-kernel group.

In the nonexceptional cases Theorem 1 forces the lower projectivity to be identity, so u=w. Frobenius sends u to u^(p^j), and F is fixed by all absolute Frobenius automorphisms. Therefore semilinear equivalence is exactly Frobenius conjugacy, and at fixed weight a Frobenius power itself supplies the lift. The resulting stabilizer has the same split semidirect description as for r>=3. The two defining graphs are still semilinearly inequivalent, irrespective of lower stabilizer algebra.

## 4. Exceptional parameter set and projective classes

Now p=2,b=3. For v nonzero with T(v)=0, u=v^Q/v satisfies 1+u+u^(Q+1)=0, or

    u^Q=(u+1)/u = tau(u).

Conversely any solution u in L to this equation is nonzero and has u^(1+Q+Q^2)=1, by multiplying the three successive tau iterates (tau has order 3); Hilbert 90 provides v and the same equation then gives T(v)=0. The excluded reciprocal-trace-zero lines are exactly the two primitive cube roots in J, by the cubic elementary symmetric argument (p=2,Q=q^2=1 mod 3). Thus U consists precisely of the nonfixed solutions of this Frobenius equation. There are Q+1 trace-zero J-lines, giving |U|=Q-1.

R acts on slopes by tau(u). Since all M(A)=A^q I+k R commute with R and have coefficients in J, they preserve the equation u^Q=tau(u). They permute its two excluded fixed points (indeed fix each). Therefore H acts on U. A nonidentity M(A) has k!=0, and fixed finite slope u satisfies k(u^2+u+1)=0, so it fixes only the two excluded cube roots. There are no poles among U because a pole lies in J, whereas U has no J-rational point: u in J solving u^Q=tau(u) is fixed by tau. Thus H acts freely. Section 3 now gives precisely (Q-1)/h inequivalent PGL supports. At any u the lower marked stabilizer remains trivial, so the upper PGL stabilizer is exactly the additive trace-kernel group. In char 2 this relative trace kernel equals L. This proves Theorem 2.

## 5. Multiplicative quotient and semilinear orbit count

Choose omega with omega^2+omega+1=0. The Möbius coordinate z=(u+omega)/(u+omega^2) satisfies z(tau(u))=omega z(u) by direct substitution. As omega in J, u^Q=tau(u) gives z^Q=omega z, i.e. z^(Q-1)=omega. Neither zero nor infinity occurs on U. Conversely the z-equation and inverse Möbius change recover exactly U. The group H centralizes tau and is diagonal in this coordinate, so acts by multiplication by the unique subgroup of J* of order h. (Its order is h and the action on the eigenline ratio is faithful.) Thus quotient classes are exactly w=z^h, satisfying w^m=omega. The map has fibres of size h, giving m distinct roots, all in L; equality of w is precisely PGL equivalence.

For absolute square Frobenius, z(u^2)=z(u)^(-2) because squaring interchanges omega and omega^2. Therefore w goes to w^(-2). The possible multiplicative orders e of w are exactly e|3m with full 3-adic exponent v_3(e)=v_3(3m). Of the phi(e) elements of exact order e in L*, exactly half have w^m=omega, the other half have w^m=omega^2 (paired by inversion). Here every e|3m occurs in L*, since all 3m roots of unity lie there: the m solutions for omega, their inverses, and the m roots for 1 show this directly, or use 3m | Q^3-1. On order-e elements the -2 action has length ord_e(-2), preserves w^m=omega, and acts freely over each orbit by its minimal period. Summing yields the formula in Theorem 3. Equivalently in the cyclic group of order 3m, fixed elements at step k lie in its subgroup of order g_k=gcd(3m,(-2)^k-1); among their exponents exactly one third are congruent to 1 mod 3 if 3m/g_k is prime to 3, and none otherwise. This gives the Burnside formula. Since u,w in L=F_(2^(6f)), and exponent -2 action is induced by its absolute Frobenius, every orbit length d divides 6f.

## 6. Exact exceptional semilinear stabilizer, including splitting

Fix u with parameter w and period d. For a field automorphism theta=2^j on K there is a projective semilinear support stabilizer with this field component precisely when w^((-2)^j)=w, i.e. j is a multiple of d. Indeed the unique lower H transformation taking u^theta to u exists exactly then, by the free action, and it lifts by Section 3. Thus the stabilizer maps onto C_(12f/d) in Aut(K), kernel the additive trace-kernel group L. Order follows.

It remains to show splitting, not just order. Let theta be 2^d-Frobenius, let l=6f/d be its order on L, and choose one upper lift g of the unique lower correcting H element for theta. In the fixed sheared coordinate (the shear for the source changes to u^theta under theta), normalize the upper matrix to [[1,z],[0,rho]], rho in L*, with lower matrix obtained by replacing z by Tr_(K/L) z. Composition respects this trace replacement because rho in L and trace commutes with theta. The normalized lower triangular semilinear element has order l: its field part on L has order l, and its lth power corresponds to an H element fixing u, hence identity; normalization of top-left to 1 makes the actual matrix identity. Consequently g^l has field part the quadratic involution of K/L and normalized matrix [[1,z0],[0,1]] with Tr(z0)=0. In char 2, z0 in L, so (g^l)^2 is identity (two equal shears add to zero). The field component of g has order 2l, so g itself has exactly order 2l, giving a complement and a split extension.

Conjugation on kernel shears by g is x->rho^(-1) x^theta. The lth power of the normalized lower matrix implies Norm_(L/F_(2^d))(rho)=1. Hilbert 90 supplies a rescaling of the additive coordinate conjugating this action to pure theta. This proves the claimed abstract group, including the case when the lower H correction is nonidentity. This argument uses char 2 specifically at the relative quadratic involution; outside the exceptional case a literal Frobenius power already gives a splitting.

## 7. Exact diagnostics and limits

[Independent checker](../sims/quadratic_root_weight_orbits_agent77.py), [output](../sims/quadratic_root_weight_orbits_agent77.out). Polynomial-basis binary fields are built from a full multiplicative cycle, which establishes irreducibility/primitivity of the chosen modulus. The lower endomorphism matrix equation is independently encoded as 4n unknown binary coordinates and rank-computed by exact XOR elimination on its values on an F2-basis. Its kernel dimension is 2f at q=2,4,8,b=3 and f at q=2,b=5, matching the complete algebra. The checker enumerates every v in those fields, deduplicates all admissible u, tests the explicit matrices on a basis, and computes orbit partitions under H and Frobenius. Results: exceptional (q,H,|U|,PGL class count,PGammaL class count)=(2,1,3,3,1),(4,5,15,3,1),(8,7,63,9,1). At q=2,b=5, 75 distinct admissible weights, trivial H, eight Frobenius orbits. Multiplicative quotient and Burnside count match exactly. These finite checks supplement the all-q analytic proof; they do not prove the general scalar-fibre or stabilizer splitting results.

No independent review of this new companion yet. No original count. The general arbitrary weighted mixed-ratio GL-state algorithm of Agent60 and nonquadratic weighted classification of Agent6 are separate active investigations; this supplies a closed formula on a previously omitted three-layer subfamily, rather than duplicating their broad algorithms. Related literature: Csajbok–Marino–Polverino's 2018 class framework and the 2024 maximum-field paper are prior; the 2024 standard-form scattered-polynomial paper studies graph stabilizer algebras, but not this asserted non-scattered marked-weight orbit formula. Bounded search 5 Dec 2026, no exhaustive priority claim.
