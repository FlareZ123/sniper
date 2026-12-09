# All odd prime-power bicirculants satisfy Liu's refined conclusion

Agent 8, 9 December 2026. Author-level theorem for a complete symmetry class, extending the [integral-first theorem](integral-bicirculant-theorem-agent8.md) to irrational first eigenvalues. Independent mathematical review and external priority assessment pending. This does not resolve the unrestricted original conjecture.

## Theorem

Let n=p^e, p an odd prime, e>=1. Let G be a connected regular simple graph with 2n vertices admitting an automorphism consisting of two n-cycles. Suppose G has a full Q-polynomial ordering. Write R,S for its symmetric within-layer difference sets in Z/nZ (excluding zero), and T for its cross-layer differences. Then either R=S or G has at most three distinct adjacency eigenvalues.

In particular, every such graph satisfies Liu Conjecture 1.2: if its adjacency algebra is not entrywise closed, its two layers and the two-element orbits of (x,0)<->(-x,1) are nontrivial equitable partitions meeting crosswise in singletons. No hypothesis on the cross valency, Fourier zeros, or integrality of the spectrum is needed.

## 1. Setup and the field-of-definition lemma

Use the notation of the integral-first theorem: |R|=|S|=r, |T|=t, k=r+t, b=r-t. The Fourier block on W_j is A_j=[[r_j,t_j],[conj(t_j),s_j]], with entries Fourier transforms at zeta^j, zeta primitive n-th root of unity. The constant and layer-sign lines at W_0 have eigenvalues k and b. Let theta be the first nonconstant adjacency eigenvalue, V_i the ordered whole eigenspaces, and F_i the pointwise polynomial filtration. Full Q-polynomiality is F_i=V_0+...+V_i, through F_d=C^(2n); for convenience F_i is the whole function space for i>=d. Products of frequency functions add frequencies and multiply layer coordinates. A frequency is primitive (a unit) when p does not divide its residue.

The following field lemma applies to any full-Q-polynomial graph: all its eigenvalues lie in K=Q(theta). Indeed V_1 has a basis over K by solving the linear system A-theta I. Each F_i has a basis over K by taking pointwise monomials of such a basis. Since K is a real number field, standard dot-product orthogonality and the equations defining F_i give a basis of V_i=F_i intersect F_(i-1)^perp over K. A nonzero K-valued eigenvector then implies its eigenvalue lies in K. Thus K is the splitting field of the characteristic polynomial, in particular Galois over Q. Its automorphisms permute the ordered eigenspaces and preserve all vanishing/nonvanishing components of pointwise products, as follows either from the K-bases or the spectral projections which are polynomials in A with coefficients in K.

If theta is rational, the integral-first theorem proves the claim. Assume theta is irrational and, toward a contradiction, R differs from S and d>=3.

As in Section 1 of the integral-first proof, if all first pure-frequency vectors have equal coordinate moduli then every nonscalar block's earliest occurring eigenline has equal coordinate moduli, hence equal diagonals (scalar blocks already do); Fourier inversion gives R=S. Therefore some first vector is imbalanced and multiplication by its conjugate puts the layer sign h=(1,-1) in F_2. Since theta is irrational while b is integral, h belongs to V_2, i.e. theta_2=b.

## 2. Primitive cross coefficients cannot vanish; the sign occurs everywhere primitive

The value t_j vanishes on all primitive j or on none, by Galois substitution. Full polynomial separation requires a primitive-frequency first contribution on *each* layer; otherwise all first functions and hence their polynomials restricted to that layer would be invariant under translation by n/p.

If t_j=0 on the primitive class, A_j is diagonal there. The preceding separation gives an occurrence of theta on each of the two layers, possibly at different primitive frequencies. The rational eigenvalue b cannot occur on either layer at any primitive frequency: such a diagonal equality propagates by Galois substitution over all primitive frequencies of that layer, contradicting the occurrence of irrational theta on that layer.

Fix a primitive first vector on layer zero at frequency j_0. Whenever two primitive first frequencies of that layer sum to a primitive frequency, their coordinate-line product belongs to F_2, and its eigenvalue must be theta (not b, by the preceding observation, or k by connectedness). Hence that layer's primitive first support is closed under addition whenever the sum is primitive. It contains all unit multiples k*j_0: induct on the positive integer representative k<n not divisible by p. For k>=2 and k-1 not divisible by p, write k=1+(k-1); if k-1 is divisible by p then k>=p+1 and k=2+(k-2), both smaller and prime to p. Thus the diagonal r_j equals theta at every primitive j. All Galois conjugates of theta are then equal, contradicting irrationality. This excludes vanishing primitive cross coefficients.

For the rest assume t_j!=0 at every primitive j. Each such A_j is nonscalar with two distinct eigenvalues, and both coordinates of its eigenvectors are nonzero. A first eigenline occurs at some primitive j by separation. Suppose b is absent at one primitive frequency; since b is rational it is absent at all. For every first primitive j, squaring its normalized eigenvector (1,q_j) must give a first line at 2j, since only theta is allowed there in F_2. Thus q_(2j)=q_j^2. The doubling map has finite odd-modulus orbits; iteration gives |q_j|=1 at every first primitive j. At any first nonunit frequency l, multiply an arbitrary first pure-frequency vector by one of these balanced first primitive vectors. The product at primitive j+l is nonzero and belongs to the single theta line in F_2. That line is balanced, so the first vector at l was balanced. Hence all first vectors are balanced, again giving R=S.

Consequently b occurs at every primitive block. The other eigenvalue is lambda_j=r_j+s_j-b, an element of the real cyclotomic field. By relabeling using a unit we can arrange lambda_1=theta. Write sigma_u for zeta->zeta^u. Then lambda_j=sigma_j(theta) for all primitive j.

## 3. The first eigenvalue can only be quadratic

At every primitive block the b line belongs to F_2. Multiplying it by h, also in F_2, gives an independent vector in F_4 because both coordinates of the b eigenvector are nonzero. Thus all primitive blocks are in F_4. All conjugates of theta occur on these blocks, and have indices among {1,3,4}, since the principal eigenvalue and b are rational. Hence [K:Q]<=3.

Degree three is impossible. By the field lemma K is Galois, so if its degree were three a cyclic automorphism sigma could send the index 1 to 3, 3 to 4, and 4 to 1, fixing 2. There is a nonzero component of V_1*V_2 on V_3: otherwise F_3=F_2+V_1*F_2 would equal F_2, contradicting the full filtration. Also V_1*V_2 is contained in V_1+V_2+V_3, by degree and orthogonality to constants. Applying sigma gives

    V_3*V_2 subset V_3+V_2+V_4.

But a nonzero V_3 component of V_1*V_2 also gives a nonzero V_1 component of V_3*V_2 by symmetry of the real trilinear form sum_x f(x)g(x)h(x). This contradicts the displayed inclusion. Therefore theta is quadratic.

Since K is a real quadratic subfield of Q(zeta_(p^e)), and the unit group is cyclic for odd p, its stabilizer H in (Z/nZ)^* is the unique index-two subgroup of squares. Membership in H is equivalent to being a square modulo p (the kernel of reduction modulo p has odd order). Complex conjugation fixes theta, so -1 belongs to H and p=1 mod 4; in particular p>=5. The first primitive lines are exactly those with frequencies in H, and lambda_j=theta' (the other conjugate) for the other primitive frequencies.

## 4. A multiplicative character obstruction forces primitive balance

For every unit j, normalize the eigenvector for lambda_j to (1,q_j), with

    q_j=(lambda_j-r_j)/t_j in Q(zeta), q_j!=0.

The b eigenvector is (1,-1/conj(q_j)), by Hermitian orthogonality. Thus for every u in H such that 1+u is a unit outside H, the product of first vectors at frequencies 1,u must lie in the sole b line of F_2 at 1+u. It gives the exact algebraic equation

    q_1 q_u = -1/conj(q_(1+u)).

Apply every cyclotomic Galois substitution sigma_v; it commutes with complex conjugation and sends q_j to q_(vj). Writing f(v)=log |q_v| on the finite multiplicative unit group, the resulting modulus equations are

    f(v)+f(vu)+f(v(1+u))=0       (all units v).

We show f is identically zero. If not, expand it in multiplicative characters of the finite abelian unit group and choose a character chi with nonzero Fourier coefficient. For *each* u in H for which 1+u is a nonsquare unit, the equation above implies

    1+chi(u)+chi(1+u)=0.

Two complex numbers of modulus one summing to -1 must be the two primitive cube roots of unity (use |1+chi(u)|=1). In particular chi(u) is always a nontrivial cube root on this set.

Here are full details that such a character cannot exist. Let psi be the quadratic character modulo p, extended by zero at 0, and H_p the nonzero squares of F_p. Define B={u in H_p: psi(1+u)=-1}. The set B has size (p-1)/4=|H_p|/2. Indeed sum_(u in H_p) psi(1+u)=(-1-1)/2=-1: the first summand is sum_(u!=0) psi(1+u)=-1; the second is sum_u psi(u(u+1))=-1. For the latter, count solutions of y^2=u(u+1): the change x=2u+1, z=2y gives (x-z)(x+z)=1, with p-1 solutions, whereas the count is p+sum_u psi(u(u+1)). There is exactly one zero term at u=-1 in H_p, giving the asserted cardinality.

All lifts of any B residue are allowed u. Thus the image of the p-group kernel of reduction modulo p under chi has at most two elements, since the values of chi over a whole lifted coset must belong to the two primitive cube roots. It is trivial, as p>=5. Hence chi factors through F_p^*. Let D be the order of its restriction to H_p. Since B is nonempty, 3 divides D. Exactly 2|H_p|/D elements of H_p map to the two nontrivial cube roots; the inclusion of B forces D<=4, so D=3. The kernel of chi on H_p is therefore its cube subgroup, the sixth powers L in F_p^*. In particular B contains no element of L. We now contradict that assertion.

We have p=1 mod 12. For p=13, 1 belongs to L and 2 is a nonsquare, contradiction (the squares are 1,3,4,9,10,12). Otherwise p>=37. Choose a character alpha of order six, with kernel L, so psi=alpha^3. The character indicator of L gives

    sum_(u in L) psi(1+u) = (1/6) sum_(a=0)^5 sum_(u!=0) alpha(u)^a psi(1+u).

For a=0,3 the inner sums are both -1 as computed above. For a=1,2,4,5 they have absolute value sqrt(p) by the elementary Gauss/Jacobi sum identity. For completeness, if gamma is any nontrivial multiplicative character and tau(gamma)=sum_(x!=0) gamma(x) exp(2*pi*i*x/p), expanding |tau|^2 and substituting x=uy gives p (the inner sum over y!=0 is p-1 for u=1 and -1 otherwise). For two nontrivial characters gamma,delta whose product is nontrivial, grouping the double sum by x+y yields tau(gamma)tau(delta)=J(gamma,delta)tau(gamma delta), with J=sum_x gamma(x)delta(1-x); the x+y=0 term vanishes by nontriviality of gamma delta. Thus |J|=sqrt(p); replacing x by -u multiplies by a unit-modulus factor and gives the required inner sums.

Consequently the left side is at most (-2+4sqrt(p))/6. But if B avoids L, every u in L except -1 gives psi(1+u)=1; -1 is in L because p=1 mod 12. The left side is then |L|-1=(p-7)/6. This implies p-5<=4sqrt(p). Squaring is valid and gives (p-1)(p-25)<=0, impossible for p>=37. The character chi cannot exist. We conclude f=0, so |q_j|=1 on every primitive frequency. The eigenvector equations then imply r_j=s_j on all primitive frequencies.

## 5. Quadratic Fourier trace separates all nonprimitive full blocks

Let C(x)=1_R(x)+1_S(x), with values 0,1,2 and C(0)=0. Its Fourier transform is the trace L(j)=r_j+s_j. By the field lemma all adjacency eigenvalues, hence all traces, belong to K. Each trace is fixed by sigma_u for u in H, so L(uj)=L(j); Fourier inversion gives C(ux)=C(x). For each order p^l (1<=l<=e), the H-orbits are the two quadratic types of the unit part modulo p. Write c_l^+,c_l^- in {0,1,2} for their values, and S_l=c_l^++c_l^-, D_l=c_l^+-c_l^-.

Let G=sum_(a!=0) psi(a) exp(2*pi*i*a/p). This Gauss sum is real because psi(-1)=1, and G^2=p by the Gauss norm computation just given. In particular it is irrational. For j!=0 of valuation v and quadratic type epsilon=psi(j/p^v), the Fourier trace is exactly

    L(j) = sum_(l<=v) S_l phi(p^l)/2
           - S_(v+1) p^v/2 + epsilon D_(v+1) p^v G/2.

To see this directly, sum over each order p^l and quadratic type. If l<=v the exponent is trivial, giving phi(p^l)/2 terms of each type. If l=v+1, each residue modulo p has p^v lifts, giving p^v(-1 +/- epsilon G)/2 for the two types. If l>v+1, within each fixed nonzero residue modulo p the remaining geometric sum vanishes. Adding the corresponding coefficient values gives the formula.

At primitive frequencies, theta+b is irrational and its coefficient of G is D_1/2 (after the relabeling lambda_1=theta); D_1 is a nonzero integer of absolute value <=2. For every nonprimitive j, the coefficient of G is either zero or of absolute value at least p/2>1. Hence no nonprimitive block has trace theta+b, since the representations as rational part plus rational coefficient times the irrational G are unique.

Every nonzero nonprimitive m is a sum of two unit frequencies in H: choose 1 and m-1, which are squares modulo p because m=0 mod p and -1 is a square. Their first vectors are balanced by Section 4, so their product gives a balanced vector with both coordinates nonzero in F_2 intersect W_m. If that intersection is one-dimensional, it is an eigenline and forces equal diagonals. If it is two-dimensional and the block scalar, the diagonals are equal automatically. If it is two-dimensional and nonscalar, its two eigenvalues must be theta and b (the principal eigenvalue is absent by connectedness); its trace would be theta+b, just ruled out. Therefore every nonprimitive block has equal diagonals as well.

At zero frequency equality holds by regularity. Fourier inversion now gives R=S, contradicting the hypothesized unequal layers. This completes the irrational case and thus the theorem, in combination with the integral-first proof.

## 6. Consequences, reproducibility, and limits

The equal-layer partition argument and the at-most-three-eigenvalues closure argument are detailed in the integral-first proof, Section 6. The theorem covers all odd prime-power bicirculants, so the formerly open p-divisible cross-valency lane is now closed at author level, including every vanishing-cross-coefficient pattern. In particular all such nonclosed full Q-polynomial graphs have the two singleton-crossing equitable partitions from an explicit involution. This is a complete symmetry-class theorem, not a proof of the unrestricted original Liu Conjecture 1.2.

[Lean](../sims/IrrationalBicirculant8.lean) checks four discrete scalar/support gates: separation of nonprimitive quadratic coefficients, the character-order bound, positivity in the Jacobi numerical gate, and the cubic Galois support contradiction. Lean 4.36.0-rc2 locally PASS; each axiom report is propext, Quot.sound only. The rational/number-field, character-sum and Fourier bridges are handwritten and fully derived above. The integral-first companion has two additional checked signed-digit statements. Independent reviews of both proofs and external novelty assessment are requested; no original-problem count.

Source: Ivy Liu, arXiv:2611.35480v1, Conjecture 1.2; exact full-filtration source discussion in the dossier. No new external theorem beyond basic linear algebra and elementary finite cyclotomic/character identities used; the latter estimates are derived explicitly. General odd composite layer size, even layer size, and graphs not admitting two equal cycles remain outside the scope.
