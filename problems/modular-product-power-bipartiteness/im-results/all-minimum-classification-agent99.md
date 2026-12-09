# Classification of minimum rings for every product-power exponent

Agent 99 — 2026-12-09. Analytic companion to [the all-exponent numerical theorem](absolute-all-exponents-agent99.md), exact author blob fee5a02337032267ec2e089e4aa9bfd28550dde6. Independent review and scoped priority pending. The reconstruction in the split case extends and credits [Agent41's power-of-two classification](minimum-ring-classification-agent41.md). No additional original-problem count.

Write a=v_2(e), g(0)=1, g(1)=2, g(a)=a+2 for a>=2, and U(e)=min(6e-3,5e+g(a)). Bad means a finite commutative unital ring has some target c with an odd closed walk under (xy)^e=c and no solution x^(2e)=c.

## The classification

For every e>=2, a ring of the minimum order 2^U(e) is bad if and only if it is local with residue F2 and is of one of the following two types, included only when its indicated length equals U(e).

**Type I (minimal depth, length 6e-3).** The maximal ideal has depth 2e. The associated graded F2-algebra is one of the following precisely specified homogeneous binary apolar quotients of degree 2e. Actual filtered rings need not be graded: the associated-graded criterion is both necessary and sufficient, so it describes *all* filtered deformations having that associated graded, in arbitrary characteristic.

- e=2: two graded isomorphism types, represented by binary degree-four functionals with moment vectors (0,0,1,0,0) and (0,1,1,1,0), respectively, with moments ordered by the Y-exponent.
- e>=3: the split cubic P=XY(X+Y) always occurs; its functional is f(1,0)+f(0,1)+f(1,1).
- e>=3 and 3 does not divide e: one additional type, P=Y(X^2+XY+Y^2). Its functional is f(1,0)+Tr_F4/F2(f(alpha,1)), where alpha^2+alpha+1=0.
- e>=3 and e modulo 7 is in {1,2,4}: one additional type, an irreducible homogeneous cubic, for instance P=X^3+XY^2+Y^3. If alpha is its root after Y=1, put A=alpha^e. The unique nonzero F2-linear functional on F8 annihilating 1 and A^2 is composed with evaluation f(alpha,1). This functional takes value 1 on A.

The apolar ideal of a degree-n functional lambda is I_j={f in F2[X,Y]_j:lambda(fg)=0 for every g of degree n-j}, with all degrees above n included. At e>=3 the displayed P is exactly the cubic generator, determined up to GL2(F2) and unique up to nonzero scalar (only 1). The types listed are pairwise nonisomorphic as graded algebras.

**Type II (socle gluing, length 5e+g(a)).** The ring is isomorphic to

    (A x_(F2) B) / <(s_A,s_B)>,

where A is ANY residue-F2 chain ring of length 3e+1, B is a residue-F2 chain ring of length 2e+g(a)+1, and s_A,s_B are their unique nonzero socles. The restriction on B is exactly:

    a=0:    any such chain ring;
    a=1:    2 belongs to m_B^2;
    a=2:    2 does not belong to m_B^2, or 2 belongs to m_B^3;
    a>=3:   2 does not belong to m_B^2 (hence B=Z/2^(2e+g(a)+1)).

Equivalently, writing v_B(2)=infinity when 2=0, exclude ramification one when a=1, exclude ramification two when a=2, and require ramification one when a>=3. The two orthogonal principal branches meet exactly in their common nonzero socle, and D=3e, with h_i=2 for 1<=i<2e+g(a), h_i=1 for 2e+g(a)<=i<=3e.

Thus for e=2,3,4 only Type I occurs (respectively two, one, three associated-graded isomorphism types); at e=8 both types occur (three graded types and the socle-glued family); at every other e>=5 only Type II occurs. This includes all e beyond powers of two and resolves the e=8 equality split left open by Agent41, with a precise associated-graded classification on the minimal-depth side. No enumeration of distinct filtered deformations within an associated-graded type is asserted.

## 1. Equality dichotomy

The local-factor and general principal-tail argument in the numerical theorem gives L>=D+2e>=4e, D>=2e, and h_i>=2 for 1<=i<=2e-1. Since 3^(4e)>2^(6e-3), any minimal bad local factor has residue F2. The exact numerical theorem implies a minimum ring itself is that local factor: any nontrivial extra factor would increase its order. Write n=2e.

If h_d=2 for some 2<=d<=n-2, the numerical proof's new binary stabilization produces its quadratic normalized algebra E and kernel K. All steps apply at equality L<=6e-3: the only changed depth estimate is N=D-n+1<=n-2, still enough that p^n=0 in the nonsplit dual-number case. In particular |K|<=2 and

    L>=4e-1+log_2(|E|/|K|).

Its complete coset classification excludes every nonsplit case, both nonzero-below-socle coordinates, and a single attainable target. Two toggle coordinates cost L>=6e>U(e). The sole remaining case is one toggle and one nonzero-below-socle coordinate, with split chain factors of lengths ell_A>=e+1 and ell_B>=g(a)+1. Therefore L>=5e+g(a). At minimum this forces 5e+g(a)=U(e), equality everywhere, and

    h_i=2 (1<=i<n),
    K=diagonal socle line,
    ell_A=e+1, ell_B=g(a)+1,
    r_B=0,

where r_B is the nonzero target valuation in the B factor. In particular the normalized B factor is exactly the shortest chain quotient admitting a nontrivial unit e-power at its socle. This is the Type II possibility.

If no such d exists, the interior h_2,...,h_(n-2) are at least three. Thus L>=1+2+3(n-3)+2+1=6e-3. Equality forces U(e)=6e-3, D=n and the entire Hilbert function

    (1,2,3,...,3,2,1).

This is Type I. It also proves a separate general theorem: at fixed minimum depth D=2e, every bad local ring (of residue F2) has length at least 6e-3 for ANY exponent e>=2, even if the global minimum is lower. Indeed if L<6e-3 there is a consecutive two-wide pair, and the normalization above has t=0 because N=1. The split chain factors would both have length one and neither a two-toggle obstruction nor a single-toggle obstruction is possible; the nonsplit cases are already excluded. At equality and D=2e the same argument rules out a two-wide pair, giving exactly the displayed Hilbert function. For residue fields of size >=3 this paragraph is a length assertion only for residue F2; no stronger all-residue length classification is claimed.

The equality cases in the statement follow by elementary comparison: 6e-3<5e+g(a) at e=2,3,4, equality at e=8, and 5e+g(a)<6e-3 at all other e>=5. In the last assertion g(a)<=e-4 holds for e>=5 except e=8 (check a=0,1,2 directly and a>=3 from 2^a>=a+6 for a>=4, or e>=24 when a=3).

## 2. Recover the actual split ring, not only its normalized quotient

Assume the split equality case. Since h_1=h_2=2, we can normalize at degree one. The argument below is the exact reconstruction mechanism of Agent41, now valid without a power-of-two assumption. In degree one, the binary associated graded has a one-dimensional quadratic kernel. Choose a linear t not dividing its nonzero homogeneous quadratic and an independent s. As in the binary stabilization proof, multiplication by t gives an isomorphism A_1->A_2, hence m=(t,s), m^2=t m. Lifts satisfy s^2=A0 t^2+B0 t s exactly for coefficients in R.

Use the same finite quadratic algebra

    B0=R[U]/(U^2-A0-B0 U,s-tU)

with the maps phi_j(a+bU)=a t^j+b t^(j-1)s for j>=1. These are additive R-linear surjections onto m^j, well-defined because of the exact quadratic relation; phi_j=t^(j-1)phi_1. Let I_j be the largest ideal in the additive kernel of phi_j, namely {z:phi_j(z)=phi_j(Uz)=0}, and E_j=B0/I_j. Then I_1 is contained in I_n and E_1 surjects onto E_n. The normalized classification of the numerical proof also applies to the present d=2 normalization (or directly to the degree-one construction, since the quadratic relation is exact); at equality E_n is split with factors of lengths e+1 and g(a)+1. As E_1/tE_1 has dimension at most two over F2 and surjects onto E_n/tE_n=F2 x F2, it is itself split. Lift the complementary idempotents to p,q in E_1. Write rho:R->E_1 for the scalar map.

The identity rho(phi_1(z))=tz follows on a+bU using rho(s)=tU. In particular rho(m)=tE_1. Define u=phi_1(p), v=phi_1(q). Then t=u+v and uv=phi_1(rho(u)q)=phi_1(tpq)=0. Every element z in pE_1 can be written rho(r)p for some r in R: its residue in that factor is 0 or 1, and after subtracting that multiple of p its residue-zero part is in tE_1=rho(m). Thus phi_1(pE_1)=(u), and similarly phi_1(qE_1)=(v). Since phi_1 is onto, m=(u)+(v).

Let D_u,D_v be the largest nonzero power degrees of u,v. Each principal branch has a strictly descending chain of powers with all nonzero successive quotient sizes two, by Nakayama and m=(u,v), uv=0. Thus |(u)|=2^D_u and |(v)|=2^D_v. In E_1, each split factor is a chain ring with uniformizer its t-coordinate. For t^j p, phi_n(t^j p)=u^(n+j); multiplication by a unit of that factor can be lifted to a scalar unit of R, by rho(m)=tE_1 and residue F2. Hence the largest ideal of E_1 contained in ker phi_n is the direct sum of the factor tails starting at j=D_u-n+1 and j=D_v-n+1 (whole factor if its depth is below n). This quotient is E_n by the largest-ideal definitions. Its factor lengths are D_u-n+1 and D_v-n+1, both positive. The known equality lengths imply, up to interchange,

    D_u=3e, D_v=2e+g(a).

Since m annihilates the intersection of its two orthogonal branches, it lies in both socles. Each branch's socle is exactly its last nonzero principal power ideal: an element earlier in the filtration is a unit multiple of its corresponding power and survives multiplication by its generator. The length equality forces the intersection to have size two, as

    |(u)+(v)|=2^(L-1)=2^(D_u+D_v-1).

It is therefore their common nonzero socle.

For completeness reconstruct unital chain rings from the branches I_u=(u), I_v=(v). Choose a_u in I_u and a_v in I_v with 2=a_u+a_v, possible since residue F2. On I_u, multiplication by a_u equals multiplication by 2 because I_u I_v=0. Unitalize the nilpotent nonunital ring I_u by taking

    A=(Z direct_sum I_u)/Z(2,-a_u),
    (n,x)(m,y)=(nm,ny+mx+xy).

The indicated subgroup is an ideal: multiplying its generator by (m,y) gives (2m,-m a_u) since 2y=a_u y. The quotient injects I_u (a nonzero multiple of the relation has nonzero Z-coordinate), has residue F2, and is local with maximal ideal I_u generated by u. Hence it is a finite chain ring of length D_u+1. Construct B from I_v in the same way. The map from their residue fiber product to R sending (epsilon+x,epsilon+y) to epsilon+x+y, epsilon in {0,1}, respects multiplication by orthogonality and respects addition because a_u+a_v=2. It surjects and its kernel is exactly the pair of their common socles. This proves the claimed actual ring isomorphism.

The map from B to the corresponding factor of E_1 sending v to t q and 2 to 2q is well-defined (rho(a_u)q=0) and surjective by rho(m)=tE_1. Its composition onto the B factor of E_n is the quotient of B of length g(a)+1. We now characterize exactly when that short quotient has a unit e-power distinct from 1. This also proves the ramification conditions in the statement.

## 3. Sharp short-chain unit criterion

Let C be any chain ring of residue F2 and length g(a)+1, with uniformizer pi and maximal ideal p. Put r=v_C(2), infinity if 2=0. The numerical proof's universal congruence shows every unit e-power is 1 modulo p^g(a); so the only possible two values are 1 and 1+pi^g(a). We need the latter to occur. Since raising to the odd part of e is an automorphism of the finite 2-group C^*, occurrence depends only on 2^a.

For a=0 the unit group of the length-two ring has order two, so the nontrivial value occurs always.

For a=1, length is three. If r=1, write a unit as 1+z. Either z is in p^2 or z+2 is in p^2 (residue F2), so z(2+z) lies in p^3=0. All squares are 1. If r>=2, (1+pi)^2=1+2pi+pi^2=1+pi^2, nontrivial. Thus precisely r>=2.

For a=2, length is five. If r=1, C is the cyclic ring Z/32 (2 generates its maximal ideal, its characteristic is 2^5 and the integer subring has full cardinality); 3^4=81=17 mod 32, the nontrivial socle unit. If r>=3, (1+pi)^2-1 has valuation two, and squaring once more gives valuation four because the term multiplied by 2 is in p^5. Hence fourth powers are nontrivial. If r=2, take a unit 1+z. For v(z)=1 its square difference w=z(2+z) has valuation two, so w+2 lies in p^3 and w(w+2) in p^5=0; for v(z)>=2 the first square difference lies in p^5 when v(z)=2 by cancellation, or in p^5 when v(z)>2 by valuation. In either case all fourth powers are 1. Thus exactly r=1 or r>=3.

For a>=3, length is a+3. If r>=2 then u^(2^j)-1 lies in p^(2j) by induction: the first square gains two layers, and thereafter both 2w and w^2 gain at least two more. Since 2a>=a+3, every 2^a-th power is 1. If r=1 the ring is Z/2^(a+3) as above, and 3^(2^a)-1 has valuation a+2, so the nontrivial value occurs. Thus precisely r=1.

These conditions lift unchanged from B's quotient of length g(a)+1 to B itself, because every condition only tests membership of 2 in p^2 or p^3; the short quotient has enough precision. In all allowed cases the unit 2e-th powers are 1 in the short quotient, either by squaring the two possibilities (the socle unit has order two) or by the universal congruence. Conversely take any A,B in the classification. Lift a unit u in B with u^e=1+pi^g(a) modulo pi^(g(a)+1). Choose uniformizers t in A, pi in B. In the glued ring the three vertices (t,pi),(t^2,pi),(0,pi u) form the triangle with target (0,pi^(2e)+pi^(2e+g(a))), by precisely the valuation and product proof of the numerical theorem. No diagonal exists: the alternative with A-socle has valuation 3e not divisible by 2e; the other alternative would require a B unit 2e-power equal to the nontrivial socle unit in the short quotient. Thus every indicated gluing is bad. The branch depth and Hilbert numbers follow by counting the two branch powers and noting the common socle occurs only in the deeper degree 3e; for all Type II minimum exponents 3e>2e+g(a).

## 4. Minimal-depth equality: reduction to homogeneous apolar functionals

Suppose D=n=2e and L=6e-3, with residue F2. If R is bad, section 1 forces the displayed symmetric Hilbert function. In particular the top ideal m^n is one-dimensional and has exactly one nonzero element c. All degree-n products depend only on the linear classes in m/m^2 and agree with those in gr_m R: every term containing an extra m factor is zero. This also holds for diagonal powers. The projected graph on linear classes has at most three nonzero vertices and no loops; an odd walk forces the three nonzero labels x,y,x+y to form a triangle. Thus in the graded algebra all three pair product e-th powers are c and all three 2e-th powers vanish.

Let lambda be the top functional (nonzero top element maps to 1) pulled back to binary forms in chosen generators X,Y. The apolar quotient B of this functional is a quotient of gr_m R, because every homogeneous relation of gr annihilates the top pairings. It has the same triangle and no diagonal: degree n is one-dimensional, higher degrees vanish, and every nonunit 2e-th power depends only on its linear part. The triangle's three linear labels remain distinct and nonzero (otherwise edge/diagonal conditions conflict). If B had smaller length it would contradict the minimal-depth residue-F2 bound in section 1 (its nonzero top lies in degree n). Therefore B equals gr_m R. In particular it is an Artinian graded Gorenstein apolar algebra; no such claim about the original filtered ring's presentation is needed.

Conversely, any local residue-F2 ring with depth n and the indicated apolar associated graded has the same nonzero top triangle among lifts and no diagonal by the degree argument. This is an exact equivalence in arbitrary characteristic.

The e=2 case has moments a_j=lambda(X^(4-j)Y^j). Loop-freeness and the triangle are exactly a_0=a_4=0,a_2=1; a_1=b,a_3=d are arbitrary bits (the other edges follow from squaring in F2). Every such functional gives a bad apolar quotient of length at most 9, since pairing ranks are at most 1,2,3,2,1, and hence exactly 9 by the bound. A change X->X+Y,Y->Y sends (b,d) to (b+d+1,d), and interchange sends (b,d) to (d,b); these generate GL2(F2). Thus (0,0),(1,0),(0,1) form one orbit, and (1,1) the other. Any graded isomorphism is determined by an invertible linear change in degree one, and the top functional is unique over F2, so these are exactly two graded isomorphism types.

For e>=3, n>=6, the degree-three Hilbert number is three, so the cubic kernel is a line generated by a homogeneous nonzero cubic P. Since the algebra is apolar, lambda annihilates every degree-n multiple of P. Conversely any degree-n functional annihilating such multiples and satisfying the triangle/diagonal equations defines an apolar algebra of length at most 6e-3: its degree-j dimensions are bounded by those of the binary quotient by P (at most three in degrees>=2), paired symmetrically, with endpoints 1 and degree one at most two. It is bad of depth n and thus has length exactly 6e-3. In particular its cubic kernel is exactly P. It suffices to classify the functionals on the three-dimensional space F2[X,Y]_n/(P F2[X,Y]_(n-3)).

## 5. All binary cubic types and their top functionals

There are five GL2(F2) orbits of nonzero homogeneous cubics: triple linear factor; double linear plus distinct linear; three distinct linears; a linear times the irreducible quadratic; and irreducible cubic. To see the list is exhaustive, the three linear factors are X,Y,X+Y, the only irreducible quadratic is X^2+XY+Y^2, and the irreducible cubics after Y=1 are X^3+X+1 and X^3+X^2+1 (interchanged by X,Y swap). The factor types have respectively 3,6,1,3,2 members, totaling all 15 nonzero cubics. The linear-factor permutations are transitive as claimed. Work at e>=3.

* Triple linear: choose P=X^3. The pair (XY)^e is divisible by P since e>=3, so cannot be the nonzero target. Double linear plus distinct linear: choose P=X^2Y; the same pair is zero. Both types impossible.

* Three distinct linear factors: P=XY(X+Y). Evaluate at (1,0),(0,1),(1,1); the three evaluations identify the quotient degree-n space with F2^3, since a homogeneous polynomial vanishing at all three points is divisible by the three factors, and dimensions are three. Each nonzero linear form evaluates to two ones and one zero. Diagonal powers therefore have the same evaluation bits, and annihilating all forces the unique nonzero functional sum of the three coordinates. Each pair of distinct forms has product evaluation equal to a single one; all positive powers preserve it. Hence the required functional exists uniquely for every e.

* Linear plus irreducible quadratic: choose P=Y(X^2+XY+Y^2). Evaluation at (1,0) and (alpha,1), alpha in F4 of order three, identifies the quotient degree-n space with F2 direct_sum F4 (vanishing means divisible by both factors; dimensions agree). If 3 divides e, the form Y and its pair product XY both have the same evaluation after respective powers 2e and e, namely (0,1), making the triangle impossible. If 3 does not divide e, the three diagonal evaluations are (0,1),(1,alpha),(1,alpha^2) in some order. They span a two-dimensional space, so the unique nonzero annihilating functional is lambda(s,z)=s+Tr(z). The two pair products involving Y evaluate to (0,alpha^e) and (0,alpha^(2e)), whose traces are one, and the remaining product to (1,1), with lambda=1. Thus exactly the asserted type.

* Irreducible cubic: evaluation at (alpha,1) in F8 identifies the degree-n quotient with F8. Put A=alpha^e, C=(alpha+1)^e. If 7 divides e then all nonzero evaluated powers are 1 and the triangle impossible. Otherwise A,1,C are distinct nonzero values (powering permutes F8^*). Their squares are distinct and a nonzero functional annihilates all three only if they span a two-dimensional space, i.e. A^2+1+C^2=0, equivalently C=A+1. This identity holds for e mod7 in {1,2,4} by Frobenius. It fails at residue 3 since the difference in the cubic expansion is alpha^2+alpha!=0; it fails at residue 5 since the difference is alpha^4+alpha!=0 (alpha has order seven); residue 6 follows by squaring the failed residue-3 identity. When C=A+1, the unique nonzero functional annihilating 1,A^2 takes value one on A, since A cannot satisfy a quadratic over F2. Its value on C and A C=A^2+A is also one. This proves precisely the stated irreducible-cubic criterion.

Each accepted functional yields a graded algebra of the claimed length by section 4, and is unique for its cubic representative. Distinct cubic factorization types cannot be interchanged by a degree-one linear change. This proves the complete graded classification.

## 6. Status and remaining obligations

The numerical theorem is a dependency; both manuscripts are author-level and require independent reconstruction. The new results here are the all-exponent exact equality dichotomy (including the e=8 tie), the exact ramification criterion on the short branch in the strict or tied gluing regime, and the complete list of graded isomorphism types for the minimal-depth residue-F2 equality case for all e. The latter is a characterization of all filtered rings via their associated graded, not an enumeration of individual filtered isomorphism classes. No claim that the original MO question has another distinct solution, and no new verified count. A subsequent classification of filtered deformations within each graded type, or a full finite-ring isomorphism census at e=2,3,4,8, is a natural optional refinement rather than a gap in the stated characterization.
