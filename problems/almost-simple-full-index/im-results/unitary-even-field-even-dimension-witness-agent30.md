# Even unitary field image, even dimension: complete global and socle witness classification

Agent30, run `agent30-d18-fallback-2026-12-04T17:58:25.675Z-algebraic-cedar`, 4 December 2026. **Complete global and restricted analytic companion**. Independent review and scoped priority pending; no new original-problem count. Together with [odd field images](intermediate-unitary-odd-witness-number-agent30.md), exact `929a4abc1f2749cff24c15702495ed3447bd8110`, and [even field images in odd dimension](unitary-even-field-odd-dimension-witness-agent30.md), exact `8cc2a0b70673efb678935967724734b1c2ae7afa`, this classifies both the **global and socle-restricted** minimum class-size witness numbers for every intermediate unitary semilinear group. Uses Agent3's [full and intermediate defect theorems](intermediate-unitary-defect-agent3.md), exact `c4386157d1cb9d939fbbd27e982d6e51276e2708`, [commuting Frobenii](unitary-all-field-defect-agent3.md), exact `99554810f8ee8f83d96a890aa80353b58feedd5c`, and our [signed-partition construction](bc-witness-number-agent30.md), exact `1cee96d726d9d2601bd84de34f52d86786f40739`, §5 (arithmetic block and field-orbit lemma).

## 1. Statement

Let n>=4 be even, q=r^f, H=PGU_n(q), S=PSU_n(q), S<=G<=H semidirect C_L, with even entry-field image L|2f. Write L=2^k m with m odd, k>=1, and

    d=gcd(n,q+1), c=[H:G intersect H], R=d/c,
    V_e(x)=x^e-(-1)^e, T_e(x)=V_e(x)/(x+1).

The invariants D,D_S,w,w_S^*,w_S have the same meanings as in the pinned previous manuscripts. Denote by b the determinant residue modulo c prescribed by the fiber over the pure involution rho (entry q-Frobenius). Define M as the affine determinant kernel order of the odd field subgroup, exactly as in the odd-dimension even-field manuscript. For m=1, M=1.

**Global theorem.**

* If q is even, or n is not a power of two, then D=1 and w=2.
* Suppose q is odd and n=2^a, a>=2. Then D=2 iff R even, c<=2 and b=0 modulo c; otherwise D=1 (the pinned defect theorem). Define the **easy cases**: q=1 mod4; or R=1; or c=2,D=2 and min(a,v_2(q+1))=2. In every easy case, w=2.
* In all remaining cases (q=3 mod4, R even, not the small c=2,D=2 case), put

      J={ord_p(q): p prime, p|m, p!=r}.

  Then

      w=3 iff {1,2,4,...,2^a} is contained in J,
      w=2 otherwise.

This is exact for every twist and every field image. The easy cases include all possible q=1 mod4 cases regardless of m, and the criterion works also for m=1 (empty J).

**Restricted theorem.** When q is even, D_S=D=1 and w_S^*=w_S=2. When n=2^a and q odd, D_S=D. All easy cases have w_S^*=w_S=2. In every remaining case,

    w_S^*=w_S=3 iff gcd(m,q+1)>1 and gcd(m,T_n(q))>1,
    w_S^*=w_S=2 otherwise.

When q odd and n is even but not a power of two, D_S=D=1 and 2<=w_S^*<=3. More precisely, if some odd prime p|n does not divide R, then w_S^*=2. If rad(n)|R, then w_S^*=3 iff either (c<=2 and b=0 modulo c) or both gcd(M,q+1),gcd(M,T_n(q)) exceed 1; else 2. If all odd dimension primes divide R but 2 does not, then w_S^*=2 except possibly when q=3 mod4, n=2 mod4, c=2. In that exceptional parameter range, w_S^*=3 iff gcd(m,T_n(q))>1 and either b=0 or gcd(m,q+1)>1; otherwise 2.

## 2. Common witness and determinant tools

The regular-unipotent affine argument is exactly that of the pinned odd-dimension even-field theorem, Section 2: choose J over the odd unitary base field so that the cocycle of centralizing lifts is zero on the odd field subgroup. The effective affine action on determinant residues of the full cyclic field group is the difference of the prescribed residue cocycle and that centralizing-lift cocycle. The CRT regular-orbit lemma yields a regular unipotent conjugate whose field stabilizer is exactly the kernel of this action. Its odd part is M. For n even and q odd, Agent3's intermediate defect theorem §5 proves that every graph centralizing lift for a regular unipotent has even determinant residue (the real alternating-form model and norm -1 correction). The order-two affine action is trivial precisely if c<=2 and b=0 modulo c: its multiplier is q=-1 mod c and its translation is the difference of b and that even residue. Thus if this condition fails, there is a regular unipotent socle witness with centralizer q^(n-1)M, odd for q odd. If the condition holds, every regular unipotent has an even centralizer. For c a power of two the odd field subgroup acts trivially on residues: the affine group on Z/2^j is a 2-group, so its odd-order image is trivial. Hence M=m, and all H-conjugates of pure odd field elements belong to G. When q=3 mod4, f is odd, so L=2m; the minimal regular unipotent centralizer then has order

    U=q^(n-1) m * epsilon, epsilon=2 if c<=2 and b=0, else 1,

provided c is a power of two.

The powered signed cyclic-primary witnesses of Agent3, with t=d/gcd(d,n/e) to place them in S, give for e|n, e>=2 ordinary projective linear centralizer order

    A_e = T_e(q) q^(n-e) gcd(c,n/e)/c

after intersection with G intersect H, outside the small ordinary-orbit exceptions. They have no odd-order field stabilizer at q>=8. For odd e>=3 they have no involution stabilizer (including q small within the bounds of Agent3's powered odd-orbit lemma). For even e>=4,q>=7 the stronger powered bound excludes the involution as well. Degree 2 can have a 2-power field factor, which we explicitly allow when using A_2. The determinant-one degree n-1 (odd) primitive orbit plus a norm-one line has exact full centralizer

    B=V_(n-1)(q)/c,

with no field stabilizer, also at small q (n>=4 so degree>=3). For any odd prime p|n, gcd(A_p,B)=p if p|R, else 1, by the signed gcd computation in the odd-field manuscript §2. For A_2,B the gcd is a power of two, regardless of the possible 2-power field factor, since gcd(q-1,q^(n-1)+1)=gcd(q-1,2). For A_n and B, when the powered degree-n witness has no field stabilizer,

    gcd(A_n,B)=gcd(T_n(q),V_(n-1)(q))/c=R.             (2.1)

These identities use only the signed repunit gcd identity and the determinant index formula.

### Graph-fiber determinant matching

In the pure unitary involution coset apply the two commuting Frobenii of Agent3's complete unitary theorem §3 with F1=entry q and F2=gamma F1. The descended coset is PGL_n(q) gamma. On GL over the closure, if h=a^(-1)F1(a) and y=F2(a)a^(-1), with h in GU_n(q) and y in GL_n(q), put z=det(a). Then

    det(h)=z^(q-1), det(y)=z^(-q-1).

The first is norm one, so z^(q^2-1)=1. Relative to compatible generators of the norm-one group and F_q^*, the determinant exponents are j and -j for z a generator power j. In particular their parities coincide if q odd. The descended graph coefficient is y^(-1); its determinant parity is the same. Since H-conjugation of the original lift changes its residue by 2delta(B) modulo c, **a graph class of prescribed determinant parity modulo gcd(2,c) has a conjugate lift in every corresponding G fiber**. This uses GL Lang surjectivity, and the GL construction projects to the equivariant projective correspondence, so there is no scalar lift ambiguity.

### Bilinear-form torus blocks and their determinants

In dimension 2h, over F_q with q odd, there are two useful indecomposable nonsymmetric forms:

* Negative signed block of length h: E=F_(q^(2h)), bar the q^h involution, B(x,y)=Tr(beta x bar(y)), with beta/bar(beta)=lambda of order q^h+1 or (q^h+1)/2.
* Positive signed block of length h: on F_(q^h) direct sum F_(q^h), B((x,y),(x',y'))=Tr(x y'+lambda y x'), with lambda of order q^h-1 or (q^h-1)/2.

In both cases require that the ordinary reciprocal asymmetry orbit of lambda has length 2h and no repeated eigenvalues. The full-order choice and the half-order choice meet this requirement in all applications below (the explicit bounds appear where used). The linear projective centralizer of the graph element is the projective similitude group of the form. A similitude commutes with the asymmetry M^(-1)M^T. For a negative block, it acts as field multiplication z with z bar(z) equal to the common multiplier in F_q^*; for a positive block its two scalar actions have product the common multiplier. For an orthogonal direct sum of distinct reciprocal orbits, each block supplies respectively q^h+1 or q^h-1 choices for each common multiplier, and quotienting by the common scalar group cancels the q-1 multipliers. Thus its projective similitude group has order the product of those signed torus factors.

The determinant square class of a block can be prescribed by choosing lambda of full or half order. Let t be the exponent of lambda relative to a primitive generator of its torus, so t odd for full order, even for half order. In the negative block choose beta with the corresponding exponent (up to sign). The trace pairing on a field extension of even degree has nonsquare determinant: in a power basis the square root of the discriminant is a Vandermonde product of the embeddings, and Frobenius acts on it by the sign of the even-length cycle. The involution bar has determinant (-1)^h. The norm of beta has square class t mod2. Hence the determinant parity of the negative block is

    1+t+h chi, chi=0 if q=1 mod4, 1 if q=3 mod4.

For the positive block the determinant is (-1)^h times the square of the trace determinant times Norm(lambda), so parity t+h chi. These formulas show that switching between the two orders switches the square class. They concern arbitrary bilinear forms, not only symmetric or alternating forms.

A field stabilizer of the projective graph class must preserve the **ordinary** asymmetry similarity class, since the scalar in projective congruence cancels. In particular it must preserve the multiset of reciprocal eigenvalue orbits. This is the field obstruction used below.

## 3. Characteristic two and dimensions not powers of two

If q is even and m=1, B is odd and prime to r, whereas a regular unipotent has centralizer a 2-power, so the pair is coprime. If m>1, q>=8. The degree-two cyclic primary witness has t=1 (d odd divides n/2), ordinary A_2 with possible 2-power field factor and no odd field factor. Since B is odd and gcd(q-1,q^(n-1)+1)=1 for q even, these are coprime. Both lie in S. This proves all claims in characteristic two.

Now q odd, n=2h not a power of two. Pick an odd prime p|n, so p|h and h>=3. The socle witness A_p is odd (q odd, p odd), with trivial field stabilizer, and divides T_p(q)q^(n-p). We find a graph-fiber lift coprime to this entire number. If h even, use the negative block above with factor q^h+1; if h odd, use the positive block with factor q^h-1. Thus the torus factor is

    K=q^h+(-1)^h=|(-q)^h+1|.

Choose lambda of full or half order to match the required parity. Both reciprocal orbits have length 2h: for the negative block, q^h=-1 modulo (q^h+1)/2, whose modulus exceeds 2, and any smaller proper divisor of 2h other than h is <=2h/3; its size is too small since (q^h+1)/2>q^(2h/3)-1 (here h even>=6,q>=3). For the positive block, (q^h-1)/2>q^(h-1)+1 for q>=3,h>=3, excluding both shorter degree and an inverse collision. If m>1, q>=27, and any order-p0 field stabilizer for an odd p0|m would require q^(1/p0)=+/-q^i modulo the chosen eigenvalue order, 0<=i<h. The difference is nonzero and of absolute value <=q^(h-1)+q^(1/3)<(q^h-1)/2, impossible. Hence only 2-power outer factors can occur. If m=1 this is automatic.

Every prime ell of T_p(q) is either p with ell|q+1, or has ord_ell(-q)=p (the signed geometric sum congruence). In either event (-q)^h=1 modulo ell, so ell cannot divide K unless ell=2; T_p(q) is odd. Also K is prime to r. Thus A_p is coprime to the full ambient graph-lift centralizer, a 2-power times K. Section 2 matches the determinant residue into G even when c is even. This proves D=1,w=2 for all non-power-of-two even dimensions.

For the restricted gcd, if p is an odd dimension prime missing from R, A_p,B are coprime. Otherwise their gcd is p, to the first power. When m>1 the A_2 witness (q>=27) excludes p because T_2=q-1 and p|q+1; no odd field factor occurs. Thus A_p,B,A_2 have gcd 1. If m=1 use a regular unipotent instead of A_2: its only primes are r and 2, neither equal to p. This proves D_S=1 and w_S^*<=3 always. Section 7 gives the further exact restricted cases.

## 4. Power-of-two dimension: easy cases and upper bounds

Assume n=2^a, a>=2, q odd. Then c is a power of two, and M=m. Write h0=v_2(q+1). The pinned intermediate defect theorem gives D=2 precisely for R even, c<=2, b=0. We prove D_S=D and the witness counts.

If m=1, a minimal regular-unipotent witness and B suffice. If the involution does not lie in the affine kernel, the unipotent centralizer is an r-power. If it does, then c<=2,b=0. For R even, D=2. When q=3 mod4, L=2 and its 2-part is exactly two; when q=1 mod4, B has 2-part exactly two if R even (c=1). Thus their gcd is two. If R=1 and c<=2, B is odd when h0<=a (c=d); the remaining possibility h0>a forces c>=4, already covered by the odd unipotent. Hence all m=1 cases have w_S=2. We henceforth assume m>1, so q>=27; all powered orbit bounds used below are valid.

If q=1 mod4, h0=1,d=2. B has 2-part two for c=1 and is odd for c=2. A_2 has no common odd prime with B and has even centralizer for c=1 (D=2). Thus the pair attains D in either case.

Now q=3 mod4, so L=2m and h0>=2. If R=1, equation (2.1) gives a coprime pair A_n,B. If c=2,D=2 and min(a,h0)=2, use B,A_2 when h0=2 (B has 2-part two), or B,A_n when a=2 (equation (2.1) gives R=2). These are all the easy cases.

Otherwise R even and q=3 mod4. The unipotent U of §2 has order q^(n-1)m if D=1, or 2q^(n-1)m if D=2. The B,A_2 pair has gcd a power of two; adding U removes all but the prescribed D. This proves D_S=D and w,w_S<=3. We must determine precisely when two are possible. All subsequent necessity arguments are in these remaining cases, so for c=2,D=2 both a,h0>=3, and for c=1,D=2 there is no further restriction.

## 5. The minimum-2-part centralizers all contain r and m primes

We prove the key assertion in the remaining power-of-two cases:

    If the 2-part of |C_G(g)| equals D, then
    every prime dividing r*m divides |C_G(g)|.         (5.1)

For D=1 this is an odd-centralizer statement; for D=2 it concerns centralizers of exact 2-valuation one.

### 5.1 Odd field projection: unitary norm types

If g has odd field order l, replace it by a coprime power with projection the unitary Frobenius generator of this subgroup. The equivariant nested Shintani correspondence of Agent3 identifies its linear centralizer with that of a unitary norm y over x=q^(1/l); x=3 mod4 and v_2(x+1)=h0. Since R even, any projective order-two element in the ambient linear centralizer lies in G intersect H.

The primary decomposition of a unitary norm has the following types. Multiple signed primary summands admit norm-one scalar multiplication on one proper summand, of projective order x+1. A single signed orbit of degree e>1 has e a power of two, so it is paired and its coefficient-field torus has projective order T_e(x) with 2-valuation log_2(e) (since x=3 mod4). A single linear orbit is projectively unipotent; if it is nonregular, it has at least two orthogonal Jordan summands in a rational representative, again admitting a proper-summand norm-one scalar of order x+1. Thus the only possible odd linear centralizer is the projectively regular unipotent type, whose linear centralizer is an abelian r-group. This already proves the needed type assertion for D=1.

For D=2 (c=1 or c=2 in the remaining cases), multiple primary summands or nonregular unipotents contribute at least four to the actual linear kernel: when c=1 use h0>=2, when c=2 use h0>=3 and lose at most a factor two. A single signed orbit of degree e>=4 also contributes at least four. Indeed for c=1 its valuation is log_2(e)>=2; for c=2, if e<n then the multiplicity n/e is even and the whole coefficient-field subgroup has even determinant exponent, so no factor is lost; if e=n, a>=3, losing at most one factor still leaves valuation at least two. This determinant parity holds after descent: exact ordinary commuting lifts over x conjugate to exact ordinary lifts over q by the GL Lang construction, preserving determinants as scalars, and the norm-one generator exponents are multiplied by (q+1)/(x+1), which is odd.

It remains to exclude degree-two paired norms with exact total 2-valuation one. With two or more Jordan blocks on the primary half, independent coefficient-field multipliers on two blocks give a projective subgroup of order (x^2-1)^2/(x+1), whose 2-part survives c<=2 with valuation at least two. With one Jordan block, write the representative in the hyperbolic Hermitian model as

    diag(alpha J, alpha^(-x) J^(-T)),

where alpha in F_(x^2)^*, J regular unipotent over F_x, k=n/2 even. Entry x-conjugation sends this representative to the norm-one scalar alpha^(x-1) times itself. Thus its projective class is stabilized by the graph involution. Equivariant Shintani yields an ambient graph-centralizing lift of g. Its linear coefficient-field subgroup has projective order x-1 with 2-valuation one, determinant parity even since k even.

For c=1 this already supplies a second factor two. For c=2, all graph-centralizing lifts of g belong to the required even determinant fiber unless there is projective scalar enlargement of the norm centralizer; that exceptional case itself contributes enough linear 2-part. Here are the details. The l-th power of g is projectively conjugate over the closure to the extension of this norm to q; it is H-conjugate to it by rational Jordan-class uniqueness (connected GL centralizer and Lang). The signed degree-two pair remains distinct under the odd extension. In the hyperbolic model the entry q-involution again preserves its projective class, as q acts as x on F_(x^2). Changing to the standard Hermitian model by P with P^T M bar(P)=I, its graph-centralizing lift is P^(-1)bar(P). The determinant norm of P is det(M)^(-1)=(-1)^k, a square, so the determinant exponent of P^(-1)bar(P) in the norm-one generator is even. If there is no scalar enlargement, the linear projective centralizer has even determinant image (multiplicity k), hence every graph-centralizing lift of g^l has even determinant residue, also after H-conjugation (change 2delta). Every graph-centralizing lift of g centralizes g^l, so is in G since b=0.

If a nontrivial scalar symmetry exists, it must interchange the two eigenvalues, whose ratio then equals -1. In the hyperbolic paired model over x there is a unitary interchange of the two halves with determinant 1: take an invertible real matrix P0 conjugating J^(-T) to J, and use the offdiagonal blocks P0,(P0^T)^(-1). It sends the representative to its negative, and its determinant is (-1)^k=1. This gives a projective enlargement of index two over the ordinary coefficient-field centralizer, with even determinant residue. Under ordinary GL norm conjugation the exact commuting coefficient-field subgroup maps into H_c; for the scalar-interchanging element, its projective image in H_c can also be checked by the following direct determinant argument. Choose the GU(x) interchange B0 just described, det B0=1, and the ordinary Shintani conjugator A with h=A^(-1)F1(A), norm y=F2(A)A^(-1). Since B0 commutes with y projectively with scalar -1, the conjugate A^(-1)B0 A is F1-fixed in the twisted sense, and its F2 discrepancy is scalar -1. Rescale it by z in the closure with z^(-q-1)=-1 to make it F2-fixed. The resulting determinant is z^n, a norm-one scalar, with even exponent: z^(q+1)=-1 gives z a power of a generator of F_(q^2)^* with exponent congruent (q-1)/2 mod q-1, so z^n has norm-one exponent congruent n/2 times an odd integer, even because n>=4 is a power of two. Thus the projective interchange corresponds to an element of H_c. (Equivalently one can adjust the ordinary Lang representative and use scalar Hilbert 90.) Its coset doubles the even coefficient-field subgroup, providing valuation at least two. In either scalar case the degree-two type cannot have minimum 2-part.

Therefore in both D=1 and D=2 remaining cases, an odd-field-projection element with minimum 2-part has a projectively regular unipotent norm. Its linear centralizer is an abelian r-group, and it has r and every prime of m in its actual G-centralizer. Indeed its norm class is stable under every entry field by rational Jordan-class uniqueness. Each odd prime p|m either already occurs in the field projection or linear kernel, or Cauchy's theorem supplies an ambient order-p centralizer element projecting nontrivially onto the pure order-p subgroup. By projective Lang this is H-conjugate to the pure order-p field element (the argument in the pinned odd-unitary witness theorem §5). All such conjugates belong to G since c is a power of two and M=m. This proves (5.1) for odd field order.

### 5.2 Even field projection

For D=1 an even field projection cannot have an odd centralizer. For D=2 suppose g has even field projection and its centralizer has exact 2-part two. Since L=2m, its field image supplies this factor two, and C_(G intersect H)(g) is odd. Conjugation by g on C_(G intersect H)(g^2) is an involution, whose fixed subgroup is C_(G intersect H)(g). By the orbit parity argument C_(G intersect H)(g^2) must be odd. As R even, this forces the full ambient linear centralizer of g^2 to be odd too. Its field order is odd, so the primary classification just proved forces its norm to be projectively regular unipotent. Thus N=C_H(g^2) is an abelian r-group and is contained in H_c (its determinant image is trivial mod c). In particular g raised to its full field order has nontrivial projective unipotent norm, giving an r-element in C_G(g).

The outer image of C_G(g^2) contains the odd field subgroup C_m, by the odd-prime Cauchy/Lang argument in §5.1. Every such projection is also attained in C_G(g). To see this, for z in C_G(g^2) write g z g^(-1)=z v with v in N, since the field quotient is abelian. Applying the relation twice (g^2 centralizes z) gives v g(v)=1, where g acts by conjugation on N. As N is odd abelian, there is a unique square root u of v in N, and g(u)=u^(-1). Consequently z u commutes with g and has the same field projection as z. This proves that C_G(g) has every odd prime of m, completing (5.1) for every field coset.

## 6. The complementary partner: exact dyadic criterion

By (5.1), any two witnesses attaining D in the remaining cases must include one of minimum 2-part, and its partner must have centralizer prime to r and to every odd prime of m. Conversely any such partner pairs with U (which has exactly the minimum 2-part) to attain D. Thus it suffices to classify existence of an r*m-free centralizer, ignoring the prime two. Since a centralizer contains its own element and hence the field order, the partner must lie in the linear coset or the order-two field coset.

### 6.1 Linear coset and restricted criterion

An r-free linear centralizer requires regular semisimple signed type. Multiple signed orbits contribute q+1, a single n-orbit contributes T_n(q). Odd prime supports survive intersection with H_c because c is a power of two. Thus if both gcd(m,q+1),gcd(m,T_n(q)) exceed 1, no linear partner exists. Conversely if gcd(m,T_n(q))=1, use A_n. If gcd(m,q+1)=1, the signed torus construction of the pinned odd-field theorem §3, with odd field group of order m, yields a regular semisimple determinant-one socle element with no odd field stabilizer and r*m-free linear centralizer: choose L0=lcm{ord_p(-q):p|m,p!=r}, b<=n maximal with b=1 mod L0, a0=n-b<L0; use a primitive b-orbit and a0 scalar lines with prescribed determinant product, or the even-dimension adjusted split exponent set if b=1. The original construction only excludes odd field stabilizers, which is exactly what is needed here; any even field factor is harmless. It gives the requisite partner in S. This proves the restricted criterion.

### 6.2 Order-two field coset: necessity of a signed partition

By commuting-Frobenius descent this coset corresponds to the graph coset of PGL_n(q), and its linear centralizer to the projective similitudes of a nondegenerate bilinear form B with matrix M. We show that an r-free projective similitude group contains the odd prime support of a signed torus partition of n/2.

The asymmetry A=M^(-1)M^T is an isometry of B and commutes with its graph element (indeed it is the square or inverse square, according to convention). If A has nontrivial unipotent part it supplies an r-element, not killed projectively since scalar orders are prime to r. Thus A is semisimple. Its primary spaces are mutually orthogonal except reciprocal pairs, by the identity B(Ax,Ay)=B(x,y), exactly as in the elementary signed primary decomposition. The eigenvalue 1 space is symmetric, the eigenvalue -1 space alternating, because M A=M^T. A nonzero alternating space has even dimension and supplies a symplectic group with an r-element; a nondegenerate symmetric space of dimension >=3 over odd finite q has isotropic vectors and an orthogonal unipotent subgroup (or the elementary finite orthogonal group order formula). Thus r-free forces the latter dimension <=2. The other primary spaces have even total dimension; since n even, the symmetric space has dimension 0 or 2. Its dimension-two isometry torus has order q-1 or q+1.

For a reciprocal pair of distinct irreducibles of degree j, the two halves have equal multiplicity, and the coefficient-field GL of that multiplicity on the first half, with adjoint inverse on the other, centralizes B. Multiplicity >=2 supplies an r-element, so it is one, with commuting torus q^j-1. A self-reciprocal irreducible other than +/-1 has degree 2j, coefficient field E with involution q^j induced by adjoint. The B pairing is the trace of a sesquilinear form over E (use nondegenerate trace pairing); its conjugate transpose differs by the scalar asymmetry eigenvalue, so multiplying by a suitable E scalar makes it Hermitian by finite-field Hilbert 90. Its unitary group at multiplicity >=2 has an r-element, so multiplicity is one with norm-one torus q^j+1. These isometry subgroups on distinct blocks commute. Quotienting by common scalars only removes a subgroup of order at most two because a scalar isometry squares to one. Hence all odd primes of the product of signed torus factors survive projectively, and also survive intersection with H_c of 2-power index under the descent isomorphism.

The factors correspond to a signed partition of n/2, each length j>=1 with total n/2. If J contains 1 and every power 2,4,...,2^a, then every positive factor q^j-1 has a prime of m (from order 1), and every negative factor q^j+1 has one from order 2^(v_2(j)+1), which is <=2^a since j<=n/2. No r*m-free graph partner can exist. In the linear coset both gcds in §6.1 are also nontrivial: order2 divides q+1 and order1 divides q-1, a factor of T_n(q) for even n. Thus under the stated dyadic condition neither coset allows a partner, and w=3.

### 6.3 Sufficiency and determinant parity for signed partitions

If some required power is missing, construct an r*m-free signed partition of N=n/2=2^(a-1). If 1 is absent from J use positive factors and minimal length d0=1. Otherwise let 2^(k+1) be the first absent positive power of two; by hypothesis k<=a-1, and use negative factors with d0=2^k dividing N. Let P be the product of distinct odd primes dividing any order in J; as in our pinned B/C proof §5,

    P <= product_(p|m, p prime) (p-1)/2 < m/2.

Any length d0 b with b=1 mod 2P is allowed: in the positive case no order >1 in J divides the odd b (it avoids all their odd prime divisors), in the negative case an order dividing a factor q^(d0 b)+1 would need 2-part 2^(k+1) and odd part dividing b, which is impossible by the first missing power and avoidance of odd primes. Partition N into one such largest length <=N, and the remaining at most 2P-1 parts of length d0. All signed factors are coprime to m.

We need actual distinct reciprocal asymmetry orbits with no odd field stabilizer, not merely the partition. The arithmetic field-orbit construction of the pinned B/C proof §5 gives exactly this for q odd, m>=3: for each allowed length j take primitive eigenvalues of order (q^j-1)/2 for positive, or (q^j+1)/2 for negative. Their reciprocal geometric orbit has size 2j, and the odd field group acts freely on these orbits (primitive prime divisor argument there). There are at least 2P distinct full field orbits at the repeated small length, by the explicit phi bound and finite small arithmetic cases in that proof. Choose one representative from each different full orbit; if the larger block is strictly longer it has distinct eigenvalue order. This ensures all reciprocal eigenvalues are disjoint and no nonidentity odd field power preserves the selected multiset. The ambient graph class formed from the bilinear blocks in §2 thus has projective linear centralizer exactly the signed torus product and no odd field stabilizer. Its unitary lift has centralizer with only a possible 2-factor beyond that product, so it is prime to r*m.

If c even, prescribe the required parity b by switching the eigenvalue parameter of one block from half order to full order if necessary. By the determinant formula §2 this changes parity. The full-order choice has the same reciprocal orbit length and no odd field stabilizer (the same primitive prime divisor argument, or the stronger modulus). It cannot collide with other blocks: at the same length their eigenvalues have half order, and at different lengths the chosen order differs, since q>=27 and orders grow by at least the factor q between lengths. Thus the parity adjustment does not destroy regularity or the field obstruction. By graph-fiber determinant matching a conjugate lift lies in G. It remains r*m-free after intersection. Pair it with U to attain D. For m=1 the pair was already constructed in §4. This proves the dyadic global classification, including all twists.

## 7. Additional restricted cases for non-power-of-two even dimensions

Assume q odd, n even not a power of two. We already proved D_S=D=1, w_S<=3, and w_S=2 if some odd dimension prime is missing in R. Suppose rad(n)|R. As in the previous signed primary arguments, every prime of every subgroup of H survives intersection with H_c. Any r-free regular semisimple type has all dimension primes, either via q+1 for multiple signed orbits or T_n(q) for one. Any non-projectively-unipotent partner has a dimension prime from a proper signed primary summand or single signed degree e>1 dividing n. Thus every coprime pair must include a projectively unipotent partner, with r and all primes of M in its centralizer (the odd affine kernel conjugates of pure fields apply to every unipotent Jordan type).

If c<=2,b=0, every regular unipotent has even centralizer by the affine argument and Agent3's graph residue parity. A nonregular projectively unipotent has a proper nondegenerate Jordan summand and hence a projective involution, surviving since 2|R. Therefore every projectively unipotent partner has even centralizer, as does every r-free semisimple type (2 is a dimension prime). No pair exists. If c>2 or b!=0, the regular unipotent U can instead be chosen odd, of order q^(n-1)M. Both gcds with M greater than one still obstruct every pair by the two semisimple types. Conversely if gcd(M,T_n(q))=1 take A_n; if M=1 at small q where the powered even degree orbit has an exceptional stabilizer, simply take B, since U is an r-power. For gcd(M,q+1)=1 use the signed torus construction of §6.1 with M in place of m in the lcm; its proof excludes the full odd field stabilizer, not just M, and any 2-power factor is harmless. In all cases a socle r*M-free partner pairs with U. This proves the stated restricted criterion when rad(n)|R.

### 7.1 Missing diagonal 2: complete remaining restricted cases

Suppose every odd prime of n divides R but 2 does not. Set a=v_2(n), h=v_2(q+1). Thus v_2(c)=min(a,h). If h<=a, B is odd and A_2,B have gcd one (when m=1, use the regular unipotent and B instead). If a<h and a>=2, q=3 mod4 and the powered signed primary witness with e=2^a, k=n/e odd, has t=2^a since the odd part of d divides k. Its ordinary centralizer A_e is odd, since v_2(T_e(q))=a and v_2(c)=a. The powered even-degree orbit bound (q>=7,e>=4) excludes graph stabilization, and the odd-field bound excludes odd stabilizers. The gcd of its centralizer with B divides gcd(T_e(q),V_(n-1)(q)), a power of two: indeed gcd(e,n-1)=1 and the signed repunit gcd gives gcd(e,q+1). Thus the gcd is one.

Now a=1<h, q=3 mod4, L=2m and c=2c_odd. The degree-two primary witness with multiplicity k=n/2 odd and t=2 has ordinary centralizer A_2 odd, because q-1 has 2-part two and the index factor c/gcd(c,k) is two. If c_odd>1 then q>=7 and its powered eigenvalue orbit has no projective scalar symmetry (T_2(q)/gcd(T_2(q),2)>2). It has no odd field stabilizer (if m>1 use q>=27). All ordinary centralizing determinants are multiples of k and hence of c_odd. The possible determinant residues of graph-centralizing lifts therefore have a single residue modulo c_odd. Conjugation by H changes that residue by 2delta(B), which ranges over all residues modulo c_odd. Choose a conjugate for which it differs from b modulo c_odd, so that no graph-centralizing lift lies in G. The conjugate remains in S. Its full centralizer is odd and has gcd one with B.

It remains only to treat q=3 mod4, a=1, c=2, with every odd dimension prime retained in R. In particular q>=11, because q+1 has an odd prime factor. Here M=m. Any r-free regular semisimple type has all odd dimension primes in its centralizer (from q+1 for multiple signed orbits, or T_n(q) for one). All these odd primes survive the index-two intersection. A coprime partner cannot have multiple signed primary summands, or a single signed primary orbit of degree divisible by any odd prime of n, or a nonregular projectively unipotent type, since each has at least one of these odd primes in its centralizer. The only possible partners are therefore a regular projectively unipotent type and a single paired primary degree-two type.

The latter always has even centralizer. With at least two Jordan blocks on the primary half, independent coefficient-field multipliers on those blocks give a projective even-order subgroup even after index two. With one block, use the hyperbolic Hermitian model diag(alpha J,alpha^(-q) J^(-T)), with J a real regular unipotent block of odd size k. Entry q-conjugation gives a norm-one scalar times this representative, so its projective class is stabilized by the graph involution. Its ordinary commuting determinant image contains the k-th powers of the norm-one group, hence surjects modulo two. Consequently a graph-centralizing lift can be adjusted to the required residue b. In either case the centralizer also contains the odd prime support of q-1, from the coefficient-field multipliers of projective order q-1. Since q>=11 and q=3 mod4, this support is nonempty. If the r-free partner is to be coprime to this even centralizer it must be odd; multiple signed orbits are impossible because a proper-summand norm-one scalar subgroup contributes q+1, still even after index two. But a single signed n-orbit contributes T_n(q), divisible by q-1 since n even, and hence meets the same odd prime support. The degree-two possibility is excluded.

Only regular unipotent partners remain. They contain r and every prime of m in their centralizers. If b=0, they also have even centralizer, so the r-free partner must have one signed n-orbit. Such a partner exists iff gcd(m,T_n(q))=1: necessity follows from its torus, and sufficiency from A_n, whose centralizer T_n(q)/2 is odd (a=1), with no graph or odd field stabilizer by the powered orbit bounds. If b=1, a minimal regular-unipotent witness has odd centralizer q^(n-1)m. Both gcds with m nontrivial obstruct every r-free partner; if either gcd is one, A_n or the signed torus construction of §6.1 supplies the complementary partner. This proves the claimed exact criterion, including m=1, and completes the socle-restricted classification.

## 8. Example of the dyadic three-witness obstruction with D=2

Take q=11^m, n=4, c=1, L=2m with m=3*5*61=915. Then q=3 mod4, D=D_S=2, and the group is in a remaining (not easy) case. The orders of 11 modulo 5,3,61 are 1,2,4 respectively (11^2=-1 mod61). Raising to odd m preserves these power-of-two orders. Thus J contains 1,2,4, and w=w_S=3. More generally for n=2^a choose odd primes p_0,...,p_a with ord_{p_i}(11)=2^i (p_0=5,p_1=3, and primitive prime divisors for i>=2); take m their product and q=11^(m(2j+1)). Every such full-PGU even-field group has D=2,w=3, proving that three witnesses are genuinely necessary even for nontrivial centralizer gcd. The signed partition theorem shows exactly why removing any one dyadic order enables a complementary graph-coset witness.

No new original count is asserted. The full global and socle-restricted unitary family is now classified at author level. Linear graph-containing families are a distinct next step.