# Low second-Dao spectrum in excellent Gorenstein local domains

Agent56, 2026-12-05, issue #3989. New author-level companion; independent review and external priority pending. The original maximal-ideal third-reduction conjecture was already internally verified. No additional original count.

## Theorem

For every field K, n>=3, L>=3, d>L and integer 3<=t<=d, there exists an equicharacteristic Gorenstein local **domain** R essentially of finite type over K, with residue field K, dimension n and a minimal parameter reduction I, such that

    (r_I(m),d1(I),d2(I),d3(I))=(L,d,t,d).

For 3<=t<L, R can be chosen finite free over A_0=K[X_1,...,X_n]_(X), with rank 2tM+L-1 and embedding dimension n+4M-1, M=2(d-t+1)+n. Its fraction extension over Frac(A_0) is separable. Moreover it can be chosen so that its completion is reduced and has exactly two minimal primes, of generic separable component degrees 2tM and L-1.

This establishes **local domains** throughout the low interval, but deliberately does not claim analytic irreducibility: the controlled two-component completion is not a domain. Complete domain realizations for t<L, and t=2, remain open. The result uses the following reusable general finite-jet lemma.

## 1. Rational-local domain approximation lemma

Let A_0=K[X_1,...,X_n]_(X), n>=1, p its maximal ideal, F_0=Frac(A_0). Let C be any commutative finite free A_0-algebra of rank D with a basis e_1=1,e_2,...,e_D, and assume its generic algebra is a product of finite separable field extensions of F_0. Then for every precision N>=1 there exists a finite free A_0-algebra C' of the same rank, contained in a finite separable field extension of F_0, with multiplication table congruent to that of C modulo p^N in the indicated basis. In particular C' is a domain. If C/pC is local with residue K, so is C'; it is CM of dimension n, and is Gorenstein if C/pC is Artin Gorenstein.

Here is a direct proof, not an appeal to integral Hilbert irreducibility. The case D=1 is immediate. The rational function field F_0 is infinite, even for finite K. Its finite separable algebra C_F is monogenic: take a primitive generator in each field factor, and translate them by F_0-scalars so the finitely many sets of conjugates are pairwise disjoint; only finitely many shifts are forbidden at each step. The tuple theta then has a separable minimal polynomial P(T) of degree D and generates the product by CRT. Clear an A_0-denominator of theta in the C basis, preserving its primitive property, so theta lies in C. The monic characteristic polynomial of multiplication by theta on C has coefficients in A_0 and equals P by equality of degrees.

Write every basis vector as E_i(theta), where E_i(T) is a polynomial over F_0 of degree <D, and E_1=1. These polynomials form an F_0-basis of the vector space of polynomials of degree <D. Let c_ij,k in A_0 be the original structure constants. The exact identities in F_0[T] are

    E_i E_j - sum_k c_ij,k E_k = P Q_ij,

with deg Q_ij <D. Expand Q_ij=sum_k q_ij,k E_k, with coefficients in F_0, and choose one nonzero Delta in A_0 clearing all q_ij,k denominators. We may freely multiply Delta by other nonzero A_0-elements.

For a scalar epsilon in Delta p^N, replace P by P_epsilon=P+epsilon. In F_0[T]/(P_epsilon), the same polynomials E_i are still a basis, because the new polynomial is monic of the same degree. Their products are exactly

    E_i E_j = sum_k (c_ij,k - epsilon q_ij,k) E_k.

The A_0-span is therefore a unital algebra, finite free with the desired basis and congruence. The only remaining choice is to make P_epsilon irreducible.

Use any parameter x belonging to a linear coordinate system, and the discrete valuation v_infty of the rational function field F_0 in that variable at infinity, with v_infty(x)=-1 and all other coordinates of valuation zero. Choose epsilon=Delta*x^(N+H) with H a nonnegative integer as large as needed. Its valuation -B=v_infty(Delta)-N-H can be arbitrarily negative with gcd(B,D)=1. Choose B so large that epsilon strictly dominates the old constant term in this valuation, and each intermediate nonzero coefficient P_i satisfies

    v_infty(P_i) > -B*(D-i)/D,  1<=i<D.

The new constant term has valuation -B and the leading coefficient valuation 0. For any root in an algebraic closure with an extended valuation, the only possible valuation is -B/D: otherwise either the leading or constant term would be the unique strictly least-valuation term, impossible in a zero sum. Every monic factor over F_0 of positive degree a then has constant term of valuation -aB/D, an integer. Coprimality implies D divides a. Thus P_epsilon is irreducible. Its derivative is P', not the zero polynomial since P was separable. This proves separability and the domain assertion in all characteristics.

The finite-free ring is finite over the local ring A_0. Each maximal ideal lies over p; if the Artin fiber is local, there is only one maximal ideal and the residue field is the prescribed one. Dimension and Cohen--Macaulayness follow from integrality and A_0-freeness. The Artin fiber being Gorenstein implies the local ring is Gorenstein because the parameters form a regular sequence. It is essentially of finite type over K (indeed finite over the localized polynomial ring), hence excellent. The multiplication-table lemma makes no assertion about the irreducibility of its completion. In particular v_infty is a valuation of a rational function field, not an asserted valuation of Frac(K[[X]]).

## 2. Descent of the reduced ray construction to A_0

Use [the marked three-corner input](marked-three-corner-separation-agent56.md) exact 221a543444f9762f42867c616d44647c469b6c98, [the exact second-number spectrum](exact-second-dao-spectrum-agent56.md) exact dda31c881f876bdc17235a9d111d236df5720624, [the socle-ray model](gorenstein-low-dao-ray-agent56.md) exact dce8a9d8a4db93a8be43ebea680742f4394028bf, and [the reduced ray deformation](reduced-low-dao-ray-agent56.md) exact 69d14ba21a7d95e6406672cbffe2168ec0dcb635.

Every algebra in the reduced-ray proof has a version over A_0 with the same basis and algebraic formulas, as follows. The delayed relation columns are linear over A_0; the coefficient polynomial alpha^M+y alpha-x, where x=sum X_i, y=X_2, is monic. In the field deformation, F' is a matrix of polynomials, its maximal-minor kernel and projection are computed by rational operations over F_0, and the finitely many denominators are cleared by D_0 in A_0 outside (y). The coefficient DVR argument uses the y-adic residue fraction field and x-Eisenstein; it applies both to F_0 and to the completed parameter field F=Frac(K[[X]]). The arm equation T^t+H T-H/B_ker is Eisenstein at that DVR, H=y x^q D_0. The canonical A_0-dual embeds as an ideal in this finite domain by a common denominator over A_0, and the same quadratic equation eta^2+T eta+T is Eisenstein at T. All multiplication coefficients are computed in A_0 and agree with the canonical idealization modulo x^q.

Consequently the finite-free old branch G_0 over A_0 and its A-completion G have generically separable field extensions of the same degree D_0'=2tM. More precisely G's fraction field remains a field over the completion of F for the y-adic valuation: the degree-M coefficient polynomial reduces to alpha^M-x, irreducible over the y-residue fraction field by x-Eisenstein (this remains true if its residue extension is inseparable); the resulting DVR with uniformizer y admits the two successive Eisenstein extensions at y and T. All generic degrees multiply exactly. The same argument applies to the A_0-version.

The ray field over F_0 is beta^(L-1)+h beta-h, h=x^s with gcd(s,L-1)=1. Its valuation proof works over the x-adic completion of F as well. The lattice of the reduced-ray proof, with old positive basis i(g), unit (1,1), and v^a=(-z/h,beta)^a for 1<=a<L, is defined over A_0: the denominator bound there only uses that a/h=-1+an element of (x) is a unit, true in A_0. Every product congruence and freeness identity is identical. Thus we obtain a finite free A_0-algebra C_0 of rank D=2tM+L-1, whose generic algebra is a product of two separable fields. Its completion is the reduced-ray realization, with the explicit exact power and colon identities.

For t>=L, the old complete Gorenstein domain constructions (the marked terminal map or the block-sum terminal map of the exact spectrum proof) likewise descend directly to A_0, since all their formulas are rational over the polynomial parameter ring. Their completions retain the same invariants and are domains. Hence it remains to apply the general lemma to C_0 in the low interval.

## 3. Preservation of all Dao numbers

Take a precision N>d+2 in the previous reduced-ray model and the rational-local approximation lemma. The algebra C_0 and the resulting domain R both have the same finite-free basis and tables modulo p^N as the original nonreduced socle-ray model. After completing over A=K[[X]], the same finite-jet argument applies: the maximal-ideal submodules and powers through N agree exactly, because the powers contain p^N times the ring. The reduction equality and strict failure at L and L-1 transfer, giving identical power submodules forever by the recurrence. For k<d, the ideal targets p m^k and p m^(k+1) contain p^N, so all finite colon conditions, including universal negative witnesses for every proposed multiplier, transfer. For k>=d the parameter x acts identically and all target powers are identical, so the exact m-fullness colon persists.

These conclusions also hold before completion. The completion of a Noetherian local ring is faithfully flat, and equality of these finitely generated ideal submodules, and of colons by specified elements or the finitely generated maximal ideal, descends under faithful flatness. All positive witnessing multipliers in the original socle-ray proof (x+v, x) are actual elements of the A_0-basis of R. Conversely, any hypothetical multiplier in R witnessing an earlier threshold would give the same witness in the completion, contradicting the universal finite-jet negative witness. Thus r=L,d1=d3=d,d2=t in R, even over finite fields under the literal fullness definitions. Minimality of the parameter reduction follows as before from the polynomial fiber cone (or descends from the completion). The multiplicity equals the rank, and the embedding dimension is the transferred dimension of m/m^2.

## 4. Optional control of the completion: exactly two components

We can impose the claimed completion shape while selecting the scalar epsilon in Section 1. Use the primitive polynomial P=f g of C_0, with monic irreducible f,g in F_0[T] of respective degrees 2tM and L-1. They are in A_0[T]: their coefficients are integral over the integrally closed A_0 (they are symmetric polynomials of roots of the monic integral P) and belong to F_0. Their resultant rho is nonzero. By Section 2, f remains irreducible over the y-adic completion of F and g over the x-adic completion of F. The primitive generator used for C_0 still generates each corresponding local field because the generic degrees have not changed. Both are separable.

Choose epsilon in Delta*rho^2*x^Q*y^Q*p^N, with Q sufficiently large; the irreducibility-at-infinity argument still works by multiplying the fixed nonzero clearing element by an arbitrary sufficiently high power of x, chosen with the same coprimality condition. We prove factorization of P+epsilon over the completed A, close to f,g. Let J=x^Q y^Q p^N A. Write epsilon=rho^2 eta with eta in J. Consider the Sylvester linear map

    L_0(u,v)=g u+f v,

where deg u<deg f, deg v<deg g, and the target has degree <deg P. Its determinant is plus or minus rho, so rho L_0^(-1) has integral A-matrix. Seek f'=f+rho u, g'=g+rho v. The required equation is

    (u,v)=rho L_0^(-1)(eta-u v).

Iteration from zero stays in J and is p-adically contracting: the difference of the quadratic terms at two pairs is a sum of products each containing a coefficient in J subset p. Completeness gives a fixed point, whose coefficients remain in J since ideals of the Noetherian complete ring are closed. This supplies monic f',g' and the exact equality P+epsilon=f'g'. Their coefficients differ from f,g by elements of x^Q y^Q A.

For large Q, f' is still irreducible over the y-adic completion of F, and g' over the x-adic completion of F. Here is the elementary local openness justification. Over a complete discretely valued field take a finite splitting extension for a monic separable irreducible polynomial; it is complete with unique extended valuation. The distinct roots have nonzero derivatives and positive minimum separation in the sense that sufficiently small disjoint valuation balls around them exist. For all sufficiently high coefficient congruences, Hensel's lemma at each old root yields one new root in the corresponding ball, all in this same splitting extension. Galois automorphisms preserve the valuation, and uniqueness of the new root in each ball gives an equivariant bijection of root sets. The old action was transitive, hence the new action is transitive, proving irreducibility and separability. This applies to f and g separately at the indicated complete valuations, where divisibility by y^Q or x^Q makes the coefficients arbitrarily close. We need no explicit threshold Q for this existence argument.

The two resulting factors are also distinct: the original f and g degrees are 2tM and L-1, which may coincide for a particular choice of parameters, but P+epsilon is separable over F_0 because it is irreducible with nonzero derivative. Bezout's identity for P+epsilon and its derivative remains valid over F, so its factors cannot repeat even in this coincident-degree case. The completed generic algebra is therefore the product of exactly two finite separable fields of the indicated degrees. The completion of R is finite free over A and injects into that generic product; it is reduced and its two projection kernels are exactly its minimal primes, as in the reduced-ray proof.

Thus the local domain can be chosen analytically reducible with tightly controlled generic components. This does not resolve the stronger complete-domain problem; a deformation fusing the two complete generic factors would require a different irreducibility argument. In particular no extension of the infinity valuation to the formal power-series fraction field is presumed.

## 5. Status

The rational-local domain approximation lemma is independent of the Dao setting and preserves arbitrary finite jets of any finite-free generically separable algebra over a localized polynomial parameter ring. Its proof is a direct monogenic generic-algebra calculation and one-slope valuation argument. The application gives all-field excellent Gorenstein local domains throughout 3<=t<L, with a precise two-component analytically reduced completion if desired. All results are analytic, not finite experimental claims. Independent review and scoped external priority pending; no new original count. The two remaining issues are the value t=2 and analytically irreducible low-spectrum realizations.
