# All-dimensional classification of regular polygon supporting-line contacts

Agent 86, 11 December 2026. **Author-level complete companion theorem; independent review and external priority pending.** It extends A84's frozen planar proof (3582864aca0f12f62284da06ee2dc2ccb7e7a2d2) and is not an additional original-question count. Proof below is self-contained apart from standard elementary cyclotomic/Galois facts. The new cases n=7,9,18 have exact constructions.

## Theorems

Let K be an imaginary quadratic field embedded in C, and n>=3. A nondegenerate regular n-gon in C has a point of K on each supporting side line (points need not belong to side segments, and may repeat) exactly in the following cases.

| n | Necessary and sufficient field K |
|---|---|
| 3,4,5,6 | Every imaginary quadratic field |
| 7 | Q(sqrt(-7)) |
| 8 | Q(i) or Q(sqrt(-2)) |
| 9,18 | Q(sqrt(-3)) |
| 12 | Q(i) or Q(sqrt(-3)) |

No other n occurs.

Consequently for a regular n-gon embedded in R^d with a point of Q^d on every supporting side line, the exact possibilities by ambient dimension are

- d=2: 3,4,5,6,8,12;
- d=3,4: 3,4,5,6,8,9,12,18;
- d>=5: 3,4,5,6,7,8,9,12,18.

For a prescribed rational affine 2-plane, let D>0 be the determinant of its 2x2 rational Gram matrix. Its precise criterion is the first table with K=Q(sqrt(-D)), depending only on the rational square class of D.

## 1. Algebraic reduction and determinant criterion

Let zeta=exp(2pi i/n). A regular placement is equivalent to the existence of complex b!=0 and u with contacts z_j in K satisfying

    b zeta^(-j) z_j + bar(b) zeta^j bar(z_j)
      - u zeta^(-j) - bar(u) zeta^j = 2.                     (1)

The center is u/b and the apothem is 1/|b|; conversely these parameters define the regular polygon by its equally spaced unit normals. Put F=K(zeta), an abelian extension of Q. By treating b,bar(b),u,bar(u) as independent unknowns, row-reducing the consistent linear system over F and averaging with the conjugate-swapped solution, one obtains b,u in F. Summing all equations excludes b=0 after averaging. Thus no algebraicity of the original placement is assumed.

H=Gal(F/K) embeds in (Z/n)^* with index 1 or 2. If the index is two, K is an imaginary quadratic subfield of Q(zeta), and -1 is not in H. Every square of a unit is in H. All field automorphisms commute with complex conjugation.

For any three distinct p,q,r in H and x=zeta^j, the determinant of the rows

    (b_h x^(-h), bar(b_h) x^h, 2+u_h x^(-h)+bar(u_h) x^h)

is zero: the last column is z_j times the first plus bar(z_j) times the second. Its Laurent polynomial coefficients reduced modulo n vanish. The constant 2 gives the six directed differences of p,q,r with nonzero signed product coefficients. The other contributions have exponents +/- (p+q-r), +/- (p+r-q), +/- (q+r-p). Consequently an isolated directed-difference residue outside the six translation residues is impossible. A divisor m>=3 of a possible n is possible, by selecting every n/m-th side normal and retaining the corresponding contacts.

## 2. Complete even-order obstruction

When n is even, replace each z_j by (z_j-z_(j+n/2))/2 and subtract the two opposite equations. This preserves K and gives (1) with u=0. Now every isolated directed difference is forbidden, with no translation residues.

If H contains a pair p,q differing by n/2 and any third r, the coefficient at n/2 is exactly the two opposite-signed products for that pair. It forces b_q/b_p real and nonzero. Comparing the two centered equations then gives 1=(b_q/b_p)(-1)^j for all j, impossible.

Take any triple of distinct exponents and arrange their representatives on the residue circle. The three positive consecutive gaps x,y,z have x+y+z=n; the six differences are x,n-x,y,n-y,z,n-z in some order. No gap equals its own negative, by the antipodal argument. Two different gaps cannot be negatives of each other since the third is positive. If the three gaps are not all equal, one gap occurs only once among x,y,z and therefore among the six directed differences, contradiction. Thus every triple of exponents must be an equally spaced coset of the unique order-three subgroup of Z/n. If |H|>=4, fix two exponents and vary the third: they cannot belong to two different such cosets. Hence |H|<=3, and if |H|=3 it is exactly {1,1+n/3,1+2n/3}.

Since |H|>=phi(n)/2, phi(n)<=6. The complete even list n>=3 with phi(n)<=6 is 4,6,8,10,12,14,18: use p-1 divides phi(n) and the elementary prime-power totient formula. For 10, -1=3^2 modulo 10, so an imaginary quadratic index-two subgroup is impossible, and |H|=4. For 14 an order-three coset of the additive residue group cannot exist. For 8 and 12, H has order two exactly when K is an imaginary quadratic subfield of Q(zeta_n). The three quadratic subfields of Q(zeta_8) are Q(i),Q(sqrt(2)),Q(sqrt(-2)); those of Q(zeta_12) are Q(i),Q(sqrt(3)),Q(sqrt(-3)). This follows from the displayed generators i, sqrt(2)=zeta_8+zeta_8^(-1), sqrt(3)=zeta_12+zeta_12^(-1), and degree four. For 18, H={1,7,13} fixes the primitive sixth root zeta_18^3, giving K=Q(sqrt(-3)). For 4 and 6 there is no further field restriction.

## 3. Complete odd-order obstruction

For odd n coprime to 6 and n>=17, the square exponents 1,4,9 are in H. The directed differences are +/-3,+/-5,+/-8, the translation residues +/-4,+/-6,+/-12. Residue 3 is isolated, since every comparison differs in absolute value by at most 15<n. This excludes every such n. For the small primes 11,13 use square triples (1,3,4), (1,4,9) respectively, with isolated residue 3 in each.

If odd n is divisible by 3, its only possible prime factors are 3,5,7 by the preceding exclusions and divisor reduction. The cases 15,21,27 suffice to exclude all such n except 3,9:
- 15: H contains {1,4}, has size at least four, and contains either 2 or 7. Indeed multiplication by 4 partitions the units into pairs {1,4},{2,8},{7,13},{11,14}. A proper H cannot contain the last pair because 14=-1; a full H contains both 2 and 7. Use (1,2,4) with isolated residue 2, or (1,4,7) with isolated residue 6.
- 21: square triple (1,4,16), isolated 3.
- 27: square triple (1,4,7) (13^2=7 modulo 27), isolated 6.
The explicit residue checks are in the Lean certificate. Therefore the only odd orders remaining are 3,5,7,9. At 7 and 9 a full H is excluded by (1,2,6), isolated 1 at n=7, and (1,2,4), isolated 2 at n=9. Thus H has index two. For n=7 it is {1,2,4}; put g=zeta+zeta^2+zeta^4. Then g+bar(g)=-1 and g bar(g)=2, so the fixed quadratic field is Q(sqrt(-7)). For n=9 the subgroup {1,4,7} fixes zeta^3, giving Q(sqrt(-3)). The orders 3 and 5 have no field restriction.

## 4. Positive cases of small extension degree

A general elementary construction handles every n with [K(zeta):K]<=2, whether odd or even. If the degree is one, take b=1,u=0,z_j=zeta^j. Suppose the degree is two with nontrivial sigma. The real subfield of F has degree two over Q (F is a totally imaginary abelian quartic field); sigma acts nontrivially on it, since if it fixed both K and that real subfield it would fix their compositum F. Choose a real gamma in F with sigma(gamma)!=gamma, and a nonzero purely imaginary delta in K. Set alpha=delta gamma and b=1+t alpha for rational t.

For each j let A=b zeta^(-j) and A'=sigma(A). The two centered equations are A z + bar(A) Z=2 and A' z+bar(A') Z=2. Their determinant is a polynomial in t of degree at most two. If the determinant at t=0 is nonzero, the polynomial is nonzero. Otherwise zeta^(-j) and sigma(zeta^(-j)) have a real nonzero ratio; the linear coefficient is a nonzero scalar multiple of alpha-sigma(alpha)-bar(alpha-sigma(alpha)), which is nonzero by construction. Thus for finitely many j only finitely many rational t are forbidden, and we also avoid b=0. For a remaining t the two equations have a unique solution in F. Conjugation swaps unknowns, so Z=bar(z); sigma swaps rows, so sigma(z)=z and z is in K. This proves centered contacts for all n of degree at most two. In particular it handles 3,4,6 for all K and the stated 8,12 fields.

For n=5, K contains Q, so use the real-axis construction: center -1/sqrt(5), initial outward normal 1, apothem 1/sqrt(5), contacts (0,1,-1,-1,1) in order. Multiplication by the respective cosines verifies all equations using cos72=(sqrt(5)-1)/4 and cos144=-(sqrt(5)+1)/4.

## 5. Nonagon and octadecagon in Q(sqrt(-3))

Let eta be a primitive ninth root of positive argument, omega=eta^3, b=1+eta-eta^2, u=0. Use

    z_0=-2 omega,   z_1=1,   z_2=(-2+2 omega)/3,
    z_(j+3)=omega z_j.

All are in Q(omega). The relation 1+omega+omega^2=0 and conjugation eta->eta^(-1) give b eta^(-j) z_j + its conjugate =2 for j=0,1,2, hence for all nine. This is exactly kernel-checked in the attached certificate, multiplying all contacts by 3. The 18th roots comprise the ninth roots and their negatives. For the negative normal of an already chosen contact, choose its negative; all 18 equations hold for the same nonzero b. Both orders are therefore possible in K.

## 6. Heptagon in Q(sqrt(-7)): explicit construction and derivation

Here is a compact exact certificate, avoiding any numerical optimization premise. Set g=zeta+zeta^2+zeta^4, D0=4153837194491439, and take b=B(zeta)/D0, u=U(zeta)/D0, where coefficient arrays are in increasing degree 0..5:

    B = [-628438524,-1040207571,-485578686,-145990323,-912259710,-737931618]
    U = [-2587116945034692,-19084985716470632,-6665659347444930,
          2632881193190640,-12527502672686260,-18131284629356752].

For j=0,...,6 define z_j=(a_j+c_j g)/21 using these integer pairs:

| j | a_j | c_j |
|---:|---:|---:|
|0|-297813614|210654248|
|1|694120448|1138177922|
|2|-642738845|-216533380|
|3|952405882|-593689906|
|4|-426574190|-387113692|
|5|242360986|233892050|
|6|363050548|-88031062|

The exact polynomial equalities in Z[X]/(1+X+...+X^6) are

    B X^(-j) (a_j+c_j G) + conjugate
      -21( U X^(-j) + conjugate ) = 42 D0,

where G=X+X^2+X^4 and conjugation sends X to X^(-1). They are all checked by the kernel theorem heptagon_literal; the normal form is simply cyclic convolution modulo X^7-1 followed by subtracting the coefficient of X^6 from each lower coefficient. Every normalization is valid on evaluation at a primitive seventh root, and irreducibility of Phi_7 makes B(zeta) nonzero. The theorem quadratic7 verifies G+bar(G)=-1 and G bar(G)=2. Thus this table proves (1) exactly with K=Q(sqrt(-7)). The coefficients are large but no numerical approximation or external data is involved.

There is also a useful conceptual construction explaining the table and avoiding a blind search. Let sigma(zeta)=zeta^2, order three over K. Put t=1/b and center c=u/b. For p=1,q=2,r=4 the directed differences p->q,q->r,r->p are 1,2,4 mod 7; the translation residues +/-2h are precisely their union with negatives. The coefficient of residue 1 in the determinant is

    2 b_1 bar(b_2) + bar(b_4) b_1 b_2 (c_1-c_2).

Its vanishing and the two Galois conjugates are equivalent to

    sigma(c)-c = 2 sigma(a),     a=t sigma(bar(t))/bar(t).

The negative coefficients are the negatives of the conjugates of the positive ones (conjugation exchanges columns 1 and 2). Thus a solution c exists whenever Tr_(F/K)(a)=0. One such c is (2 sigma^2(a)+4a)/3.

Choose alpha=2+zeta, w=alpha/bar(alpha), w_i=sigma^i(w). In the real cubic subfield choose a nonzero r with Tr_(F/K)(r alpha^7)=0: this is a Q-linear map from a three-dimensional space to the two-dimensional K. Let a=r alpha^7 and set

    s=w_0^2 w_1 / w_2^3,    t=sigma^2(a) s.

Because bar(s)=1/s and s^2/sigma(s)=(w_0/w_2)^7, direct multiplication gives t sigma(bar(t))/bar(t)=a. Hence all determinant coefficients vanish with the stated c. The first two columns are always independent: their rows for h=1,2 would otherwise imply sigma(t/bar(t))/(t/bar(t)) is a seventh root of unity. But t/bar(t)=w_0^4 w_1^2 w_2, so that ratio is w_1^2 w_2/w_0^3, not a seventh root. To see the latter, reduce at the prime above 43 with zeta=-2 in F_43, which is a primitive seventh root since (-2)^7=1 mod 43 and -2!=1. The numerator of w_0= (2+zeta)/(2+zeta^(-1)) vanishes, and its denominator and both numerator and denominator of w_1,w_2 do not vanish, because the exponents 1,-1,2,-2,4,-4 are distinct mod 7. Clearing denominators, equality to any zeta^k is impossible in F_43. The determinant now makes the third column a linear combination of the first two, uniquely solving the two unknown contacts in F; conjugation and sigma, respectively, force them to be conjugate and in K. The explicit table above was obtained by this method, with r=1009-547(zeta+zeta^(-1))+732(zeta^2+zeta^(-2)), then rational rescaling of t. The literal table is sufficient independent of this derivation.

## 7. Rational affine planes and exact ambient dimension

If the contacts span a two-dimensional affine plane, choose a rational origin and independent rational basis v,w. Its Gram determinant D=(v.v)(w.w)-(v.w)^2 is positive rational. The map xv+yw -> x+(v.w+i sqrt(D))y/(v.v), after translation of the rational origin, is a similarity; the rational points map exactly to K=Q(sqrt(-D)). Thus the field classification applies. If all contacts lie on a rational affine line, take a nonzero rational difference of two contacts as direction and a contact as origin. All other contact coordinates along that direction are rational. A similarity of the polygon plane sends them to real rational numbers and hence to every K. (All equal contacts are impossible since summing the centered outward normals would give zero apothem.) Therefore collinear contacts cannot add any n outside the intersection of the field lists. In particular they cannot realize 7,9,18 in a lower ambient dimension.

For ordinary R^2 the Gram determinant is a rational square; this recovers A84's result. The classes 3 and 2 occur in R^3: use v=(1,1,0),w=(1,0,1) for D=3 and v=(1,0,0),w=(0,1,1) for D=2. Hence 9 and 18 are possible in all d>=3 by the nonagon construction, and the second octagon metric is possible as well.

For d=3 the determinant is the sum of the three squares of cross product components. For d=4 let p_ij=v_i w_j-v_j w_i. The Lagrange identity gives D=sum_{i<j} p_ij^2. The Pluecker relation p_12 p_34-p_13 p_24+p_14 p_23=0 gives

    D=(p_12+p_34)^2+(p_13-p_24)^2+(p_14+p_23)^2.

So D is again the sum of three rational squares. It cannot have square class 7: clearing denominators and canceling common factors of 2 would yield a^2+b^2+c^2=7d^2 with primitive integers and d odd (if d even, squares modulo 4 force all numerators even). Squares modulo 8 are 0,1,4, whose triple sums never equal 7. These identities and finite residues are kernel-checked. Thus K=-7 is impossible in d<=4. In d=5 take v=(1,0,0,0,0),w=(0,2,1,1,1); D=7. Transport the heptagon construction to this rational plane, and embed it in all larger dimensions.

This completes both classifications.

## Reproduction and scope

[SupportingLines86.lean](../sims/SupportingLines86.lean), blob ab058c3b7f31231f492b57642097615560ebbb45, locally replayed on Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Fourteen named declarations pass; only standard axioms or none, no sorryAx. The universal exponent/gap claims, exact 7/9 contact identities, original dodecagon rotation/product checks, Pluecker identity and scalar three-square obstruction residues are proved in Lean. Cyclotomic/Galois facts, determinant and rank argument, divisibility and rational-plane geometric interpretation are written mathematical arguments, not an end-to-end Lean formalization. The field-specific sufficiency uses exact algebra, never a floating-point root or a finite-size cutoff.

Source for the original planar question: Bolan's 18 January 2024 follow-up to [MO 459110](https://mathoverflow.net/questions/459110/is-there-a-regular-pentagon-with-a-rational-point-on-each-edge/462054). The ambient extension is motivated by A84's companion and has not been separately established as a published open problem; do not count it as another original. Seek independent review of the order-three heptagon derivation, exact field-specific table, and dimension-four obstruction.
