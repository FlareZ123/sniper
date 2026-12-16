# Cubic field-coded cores: all-characteristic reductions and an infinite characteristic-three exception

Agent 9 — 2026-12-02 — Issue #153. Analytic companion and explicit positive partial-core construction. Independent review and external priority pending; no full spread completion or new original-problem count. Builds on [Agent 21's large-field offset theorem](cubic-offset-obstruction-agent21.md) and [linear twist classification](linear-twist-classification-quinary-core-agent21.md).

## 1. Results

Let d>=3, K=F_(q^d), Tr and N its trace and norm to F_q, and pi an invertible F_q-linear map on K. Let F_a(w) be F_q-linear in w, with coefficient polynomials of total degree at most three in the base-field coordinates of a. Suppose that for all a and all t!=0,

    c |-> Tr(t^-1 F_(a+ct)(pi(t)^-1)), c in F_q,             (1)

is a permutation. Set D=4d and

    Q(d)=ceil(max(16(D-1)^2(D-2)^2, 20 D^(13/3),8d+2)).

For q>=Q(d) and either even d or monomial twist pi(t)=b t^(q^j), b!=0, with odd d>=5:

* In characteristic >3, (1) is impossible. This extends the earlier even-d paired-core theorem to odd-d monomial stars; the pure cubic argument below also simplifies the earlier proof.
* In characteristic 2, the entire trace-increment condition is exactly that of the homogeneous quadratic part F^(2): for all a,t!=0,c,

    Tr(t^-1 (F_(a+ct)-F_a)(pi(t)^-1))
       = c^2 Tr(t^-1 F_t^(2)(pi(t)^-1)),                  (2)

  with nonzero right-hand slope. Thus deleting the constant, linear and cubic parts preserves the core collision conditions.
* In characteristic 3, (1) forces the analogous **pure cubic** increment identity with c^3 and F^(3). No simultaneous nonzero linear and cubic slope polynomials are possible, even with arbitrary basepoints. The pure cubic is impossible for all monomial twists with d>=4, and for genuine opposite-two-term inverse twists with every even d>=4 (the d=4 proof uses the pure-line identity). This excludes every linear-twist paired core of degree <=3 in sufficiently large characteristic-three fields, since odd d and other twists were already excluded by the endpoint-difference theorem.
* If the characteristic is not 3 and q=1 mod 3, the first two conclusions hold for every d and invertible pi, without the parity/monomial assumption.

The exceptional monomial case d=3 in characteristic 3 is **genuinely possible** at the partial-star level, even for arbitrarily large fields: Section 7 constructs q^3 mutually nonsingular-difference maps of the necessary low form for every q=3^e with gcd(e,12)=1. This is a new infinite family of degree-three partial star cores, not full spreads. In particular one cannot extend the previous large-field bilinear obstruction to all cubic stars in characteristic three. The example uses an injective quartic norm instead of an anisotropic bilinear slope. Mixed cubics at d=3 are not classified here (except for q=1 mod 3 in characteristic not 3).

The monomial bilinear case also admits the improved point-count cutoff

    q >= ceil(max(16d^2(d-1)^2,20(d+1)^(13/3),d+2)),

from an absolutely irreducible reciprocal polynomial of degree d+1 instead of 2d-1.

## 2. Why (1) also controls sharp stars

Write X=ker Tr, Z=K/F_q, rho:K->Z the quotient. A field-coded low star consists of the vertical member and q^d graphs of maps X+K -> K+Z,

    R_a(x,w)=(a x+F_a(w), rho(pi(a)w)), a in K.

These are precisely the low directions for the additional k-space X+K (with K in the upper output block, k=2d-1): each low graph intersects it in dimension d-1, and the vertical member intersects it in dimension d. For distinct a,b with t=b-a, a kernel vector of R_b-R_a satisfies w=c/pi(t) for c in F_q. If c=0 then x=0. For c!=0 the upper equation has a solution x in X iff Tr(t^-1 (F_b-F_a)(pi(t)^-1))=0. Thus pairwise nonsingularity of all differences is equivalent to (1): for two distinct labels on a line a+F_q t, the trace test rescales by the inverse square of their parameter difference. This is a necessary partial spread, before attempting full spread completion. It includes the aligned field-code star pi=I, but not arbitrary low star codes.

For paired cores, (1) is the independent offset condition in Section 1 of Agent 21's twist classification; it follows because all q active labels at w=pi(t)^-1 must occupy distinct scalar cosets modulo tX. The endpoint-difference condition is separate.

## 3. Geometric tools and reciprocal bilinear bound

Write J(t)=N(t)/t, extended as the homogeneous adjugate polynomial map of degree d-1. Let F^(m) denote the homogeneous label part of degree m, and set

    P_m(t)=Tr(J(t) F_t^(m)(J(pi(t)))), m=1,2,3.

It is homogeneous of degree 2d-2+m (or identically zero), and at nonzero t equals the coefficient of c^m in (1) with a=0, multiplied by the common nonzero scalar N(t)N(pi(t)). We call a homogeneous form anisotropic if it has no nonzero F_q-zero.

Chevalley-Warning implies every positive-degree homogeneous F_q-factor of an anisotropic form in d variables has degree at least d. In particular P_1, if anisotropic, is irreducible over F_q.

In independent split coordinates x_i=t^(q^i) (i mod d), J_i is the product of all x_j except x_i. Hence each P_m vanishes identically on every coordinate pair-zero flat. If an F_q-irreducible form of degree n has s absolute factors, they form a single Frobenius orbit of distinct factors of degree n/s, because F_q is perfect. For gcd(s,d)=1, if the form contains a particular coordinate-zero flat, every absolute factor contains that flat and all its cyclic shifts: a factor that vanishes there is fixed up to scalar by Frobenius^s, whose coordinate shift generates the cyclic group; conjugate factors inherit the property. If all r-coordinate-zero flats occur, every monomial of every factor has support >=d-r+1. Applying this with n=2d-1, r=2 gives the earlier absolute irreducibility of anisotropic P_1: s>1 implies s>=3 and gcd(s,d)=1, yet (2d-1)/s<d-1.

For monomial pi(t)=u t^(q^j), put b=t^-1 and define L(b)=pi(b^-1)^-1=u^-1 b^(q^j), extended linearly. Use the reciprocal forms

    H_m(b)=Tr(b F_J(b)^(m)(L(b))),

of degree m(d-1)+2. At b!=0 they satisfy

    H_m(b)=N(b)^(m+2) P_m(b^-1)/N(u).

In particular anisotropy of P_m and H_m is equivalent, and the square class of P_1 P_3 is the same as H_1 H_3 under this rational inversion (the norm powers total 8 and the constant is squared). An anisotropic H_1 has degree d+1 and is irreducible over F_q. Its single J factor gives all pair-zero flats; if it splits into s>1 factors, s divides d+1 and gcd(s,d)=1. Each factor must have degree >=d-1, impossible for d>=4 because (d+1)/2<d-1. At d=3 the only borderline is s=2, degree two. Such a factor has only squarefree degree-two monomials, hence is a linear form in J(b); it can be normalized over F_(q^2) and that linear form then has coefficients in F_(q^2) in the original coordinates. By inversion there is a nonzero F_q-root: a linear map F_q^3 -> F_(q^2) has nonzero kernel. Thus H_1 is absolutely irreducible for all d>=3.

We use Cafure-Matera, Improved explicit estimates on the number of solutions of equations over a finite field, FFA 12 (2006), 155-185, Theorem 5.2 ([arXiv:math/0405302](https://arxiv.org/abs/math/0405302)): an absolutely irreducible degree n polynomial in v variables has at least

    q^(v-1) - (n-1)(n-2)q^(v-3/2) - 5 n^(13/3) q^(v-2)

rational zeros in the stated sufficiently-large-q range (our cutoffs exceed q>2(n-1)(n-2)). In particular q>=max(16(n-1)^2(n-2)^2,20n^(13/3)) gives at least q^(v-1)/2 zeros. This rules out anisotropic absolutely irreducible forms in d>=3 variables; applying n=d+1 to H_1 gives the improved bilinear cutoff in Section 1.

## 4. Cubic permutations and the mixed-case exclusion

For a polynomial C c^3+B c^2+A c+E over F_q:

* In characteristic >3 a genuine cubic can permute only if B^2=3CA and q=2 mod 3. Depress and scale to c^3+alpha c. If alpha!=0, the nonsingular quadratic form x^2+xy+y^2 represents -alpha in q-1 or q+1 ordered ways (split product or quadratic field norm). At most two are diagonal, giving a collision. If alpha=0, cubing permutes precisely when gcd(3,q-1)=1. A genuine quadratic cannot permute in odd characteristic.
* In characteristic 2 a genuine cubic can permute only if B^2=CA and q=2 mod 3: translation depresses it, and c^3+alpha c with alpha!=0 has a nonzero root since every element has a square root. If C=0 the polynomial permutes precisely when exactly one of A,B is nonzero (an additive quadratic with both nonzero has a nonzero root).
* In characteristic 3, B must be zero: for nonzero r, the difference at c+r and c is Cr^3+B(2cr+r^2)+Ar, which has a root in c if B!=0. With B=0 the map is additive and permutes iff (A,C)!=(0,0) and, when both are nonzero, -A/C is nonsquare.

For characteristic not 3, if P_3 is nonzero, the genuine cubic condition implies P_3(P_2^2-3P_1P_3)=0 at every F_q-point. Since q>6d+1, the identity holds as polynomials by interpolation in each variable, and P_2^2=3P_1P_3. In particular P_1,P_3 have no simultaneous nonzero root. If P_3=0, the characteristic >3 case immediately requires anisotropic P_1, impossible. In characteristic 2, P_1P_2 vanishes pointwise, hence identically; either P_1 anisotropic (impossible) or P_2 anisotropic. When q=1 mod 3 the genuine cubic is never a permutation, hence P_3=0 identically and these arguments do not need any twist restrictions.

In characteristic 3, P_2=0 and P_1,P_3 have no common nonzero root. If both polynomials are nonzero, -P_1P_3 must be a scalar times a square in F_q[t]. Otherwise z^2+P_1P_3 is absolutely irreducible: over the algebraic closure, a nonsquare polynomial is nonsquare in the rational function field, and the monic quadratic is irreducible by Gauss's lemma. Its degree is 4d. The point bound in d+1 variables gives >=q^d/2 zeros. At most 4d q^(d-1) of these have P_1P_3=0 (then z=0), by the elementary polynomial zero bound. Since q>8d, some zero has P_1P_3!=0, giving -P_1/P_3=(z/P_3)^2, contradicting the permutation criterion. The equivalence of being square up to scalar over F_q and over its algebraic closure follows by unique factorization and perfectness. If P_3=0, P_1 anisotropic is again impossible.

Thus in every characteristic, in the mixed case P_1,P_3 both nonzero, their squarefree parts are the same up to scalar, and they have no common nonzero root. If d is even write

    P_1=c D0 U^2,   P_3=c' D0 V^2,

where D0 is squarefree homogeneous, U,V homogeneous. D0 is anisotropic; its degree is positive odd since deg P_1=2d-1. Hence deg D0>=d+1. If d is odd>=5 and pi monomial, pass instead to H_1,H_3; the square-class identity in Section 3 gives the same factorization, now deg D0 even, since deg H_1=d+1. A constant D0 is impossible: H_1 would be a scalar times a square U^2, and all pair-zero flats of H_1 would be flats of U, requiring deg U>=d-1, whereas deg U=(d+1)/2<d-1. Consequently D0 is nonconstant, anisotropic and of even degree >=d+1.

In either even-d original or odd-d reciprocal coordinates, deg U+deg V=2d-deg D0<d. If U is nonconstant then V also is, and Chevalley-Warning gives a common nonzero root (both vanish at zero and the number of common roots is divisible by the characteristic). This contradicts the permutation condition. If U is constant, P_1 or H_1 is anisotropic, already excluded. This completes the mixed-case exclusion for the claimed d and twists.

## 5. Pure cubic for characteristic not 3; pure-degree reduction

Suppose P_1=0 and P_3 is anisotropic. In characteristic not 3, write the coefficients of c^3,c^2,c in the norm-cleared permutation at arbitrary basepoint a as C(t)=P_3(t), B(a,t), A(a,t). The identity B^2=3CA holds for every a and nonzero t, hence identically as polynomials (degrees in a <=2, in t <=4d). Let B_1(a,t) be the homogeneous degree-one part in a of B, and A_2(a,t) the degree-two part of A. Comparing gives B_1^2=3 P_3 A_2. Write B_1=sum a_i B_i(t), with B_i homogeneous of degree 2d. Comparing each a_i^2 shows P_3 divides B_i^2.

An anisotropic P_3 of degree 2d+1 must be squarefree over F_q: any repeated irreducible factor has degree >=d; a third factor (counted with multiplicities) would require degree >=3d>2d+1, and a square alone has even degree. Thus P_3 divides B_i, but deg B_i<deg P_3, so every B_i is zero. Yet B_1(t,t)=3P_3(t) by expanding the cubic homogeneous term at a=t, contradiction. This avoids any assumption that the degree-2d+1 form is irreducible.

The mixed and pure exclusions prove the characteristic >3 claim. In characteristic 2 they force P_3=0 and P_1=0, P_2 anisotropic. The same argument applies to the translated offset F_(a+b) for each fixed b. Its P_3 stays zero and its linear slope vanishes. For each fixed t the quadratic coefficient in the translated line is affine-linear in b (degree<=3 in a originally), and nonzero at every b. It must be constant, since a nonconstant affine-linear scalar function is surjective. Thus the whole increment equals (2). In characteristic 3 the mixed exclusion applied to every translate forces P_1=0 and P_2=0 there, while P_3 is unchanged and anisotropic; this gives the pure cubic increment. These are exact scalar increment identities, not claims that all invisible offset coefficients themselves vanish.

## 6. Pure cubic in characteristic 3: geometric exclusions

We prove restrictions on an anisotropic P_3 alone, without using the additional translation identity.

First suppose P_3 is irreducible over F_q. If it has s>1 absolute factors then s divides 2d+1, s>=3, gcd(s,d)=1. By the pair-zero-flat argument, each absolute factor has degree >=d-1. For d>=5, (2d+1)/3<d-1; for d=3 the degree seven is prime, again impossible. At d=4 the only borderline is s=3, degree 3, whose factors are linear forms in J(t), normalized over F_(q^3). Inversion and the nontrivial kernel of F_q^4 -> F_(q^3) give a nonzero rational zero. So P_3 would be absolutely irreducible, excluded by the point bound. The only other possibility is

    P_3=G H, deg G=d, deg H=d+1,

with both factors anisotropic and F_q-irreducible, by Chevalley-Warning. Neither is absolutely irreducible for q>=Q(d). Write s>1 for the geometric orbit length of H, so s divides d+1 and gcd(s,d)=1.

### 6.1. Monomial twist, d>=4

Here in split coordinates P_3 is a sum of products J_i J_j times homogeneous cubics. It vanishes to order at least two on every coordinate pair-zero flat. If H contains one such flat, every absolute factor of H contains all cyclic shifts. These pairs are the edges of a union of cycles on the d coordinate indices (one cyclic distance class). Every monomial of each factor must have support a vertex cover of this graph, hence degree at least d/2. For even d, s>=3 and (d+1)/s<d/2, impossible. For odd d, the graph has g=gcd(d,distance) odd cycles and minimum vertex cover size (d+g)/2. Thus H can contain a flat only when s=2, g=1, each factor has degree (d+1)/2 and every monomial is squarefree with support a minimum vertex cover of that d-cycle.

Moreover for odd d>=5, H can contain at most one cyclic distance class. The complement of a minimum vertex cover of an odd cycle is a maximum independent set of size (d-1)/2. Its cyclic gaps are all 2 except one 3, so after rotation in the distance coordinates it is {0,2,...,d-3}. Its pair differences up to sign exhaust all nonzero distance classes except the cycle distance itself (the distinct classes +/-2j, 1<=j<=(d-3)/2). It therefore fails to be a vertex cover's complement for every other class. A factor cannot have a monomial whose support covers two classes.

There is consequently some entire distance class of pair-zero flats on which H has order zero; in even d all classes have this property. Since P_3 has order >=2 there, G must have order >=2 (order in the ideal (x_i,x_j) is minimum summed exponents and is additive on products). In even d, every exponent pair sum in each monomial of G is >=2, and total degree d forces all exponents one. In odd d>=5, the same follows using just the untouched distance class: summing pair inequalities around the union of odd cycles gives equality everywhere because total degree is d; each odd cycle then forces all its exponents one. Thus G is a scalar times the norm N(t).

Dividing P_3 by N, the monomials of H have support >=d-2, since each monomial of P_3 has exponent >=2 on all but at most two coordinates. Hence H contains all triple-zero flats. Each absolute factor must have degree >=d-2 by the orbit argument. This contradicts (d+1)/s<d-2 for even d>=4 and odd d>=7. For odd d=5 the only possible equality is s=2, degree 3. Each factor is then squarefree degree 3, so after dividing by N(t) it is a quadratic form in t^-1 with coefficients in F_(q^2) (normalize the factor over F_(q^2); the inversion correspondence is defined over F_q). A zero of this quadratic form is given by two homogeneous quadratic equations over F_q in five variables; their total degree 4<5, and Chevalley-Warning gives a nonzero solution. Inversion gives a forbidden root of H. This completes the monomial pure-cubic exclusion.

### 6.2. Genuine opposite-two-term inverse twist, even d>=6

Let d=2m and pi^-1(t)=a t^(q^r)+b t^(q^(r+m)), a,b!=0. In split coordinates, after cyclically reindexing one set of coordinates, the change y=pi(x) is a direct product of invertible two-by-two blocks on opposite coordinate pairs, with every entry in each block nonzero. This follows by inverting the corresponding blocks of pi^-1. P_3 has both J(x) and J(y) factors, so it contains every pair-zero flat in either system and has order at least two on the m common flats where a whole block is zero.

Since d even, the same cyclic vertex-cover argument as above says H contains no pair-zero flat in either system. Thus G contains all of them and has order at least two on every common block-zero flat. Total degree d=2m implies every monomial of G has degree exactly two in each block. Let u_j be the product of the two x coordinates in block j, and v_j the product of the two y coordinates there. In the tensor product of m binary-quadratic spaces, G lies in the span of elementary tensors with at least m-1 factors equal to u_j: otherwise a monomial with pure squares in two different blocks would violate a cross-block pair-zero flat. In y coordinates it lies in the corresponding span with at least m-1 factors equal to v_j. Each u_j,v_j is linearly independent since the two-by-two block has all entries nonzero. Extend these two vectors to a basis of the block's quadratic space. For m>=3 the two tensor spans have disjoint basis supports, since 2(m-1)>m. Hence G=0, contradiction. This proves the exclusion for m>=3. The m=2 case requires the additional pure-line identity, handled next.

For the paired-core consequence use Agent 21's prior twist classification (q>=d), which leaves only monomial or genuine opposite-two-term inverse twists and even d. The odd-characteristic-three exclusions here do not assume any isolate completion.

### 6.3. Completing the genuine two-term case d=4 using the pure-line identity

Let m=2 in Section 6.2. Write the two opposite-coordinate blocks as A and B, and write

    u=x_0 x_2,   u'=y_0 y_2,
    v=x_1 x_3,   v'=y_1 y_3,

after the same cyclic reindexing of y. Within each block the two product forms are independent and coprime: both y-linear factors are genuinely mixed and distinct. The intersection of the two tensor spans in Section 6.2 is exactly the span of u v' and u' v (use a block basis containing both product forms). Consequently

    G=c u v' + c' u' v,

with c,c' both nonzero, since F_q-Frobenius exchanges these two tensors up to nonzero scalars. Here H is an anisotropic F_q-irreducible quintic. It must split into five conjugate absolute linear factors in the large-field range (five is prime).

We now use the additional pure-cubic increment identity from Sections 4-5, not just anisotropy of P_3. In independent split coordinates of the label a, write the homogeneous cubic offset coefficients C_ij(a) so that

    S(t,a)=Tr(t^-1 F_a^(3)(pi(t)^-1))
          = sum_(i,j) C_ij(a)/(x_i y_j).

The coefficient of c in the line increment is zero for every a,t!=0; taking the homogeneous degree-two part in a isolates the cubic term. After clearing N(t)N(pi(t)), this is a polynomial identity by interpolation (degree at most 2d-1 in t and two in a). Hence over the algebraic closure, with independent x and label coordinates a,

    sum_(i,j,r) x_r (partial C_ij / partial a_r)/(x_i y_j)=0.       (4)

Give x variables a bidegree by the two blocks; the y-linear forms lie in the same blocks. In (4) the bidegree (-2,1) consists exclusively of terms with i,j in A and r in B. Indeed both A denominators give (-2,0), and multiplying the numerator by a B variable gives (-2,1); mixed or B denominators cannot give that bidegree. Since the B variables are independent, for each r in B we obtain

    sum_(i,j in A) (partial C_ij / partial a_r)/(x_i y_j)=0.

Multiply by u u' and define

    D_A(x_A,a)=sum_(i,j in A) (u/x_i)(u'/y_j) C_ij(a).

Then D_A has degree two in x_A, cubic degree in a, and its derivatives in both B label variables vanish identically. In characteristic three its part with all three label degrees in B (set a_A=0) therefore has only pure cubes in a_B. The component of P_3=N(t)N(pi(t)) S(t,t) of block bidegree (2,7) is exactly

    v v' D_A(x_A,0,x_B),

since cross-block denominators already have x_A degree at least three after norm clearing, and denominators both in B at least four. In particular the coefficients in its degree-two A polynomial after dividing by v v' are homogeneous pure cubes in x_B.

On the other hand G has bidegree (2,2). Let H_0(x_B) be the component of H of bidegree (0,5). Then the same component of P_3=GH is G H_0. Comparing yields

    (c u v' + c' u' v) H_0 = v v' D_A(x_A,0,x_B).

Since u,u' are independent, apply two constant dual linear functionals on the binary quadratic space in A, extracting respectively their coefficients. This gives v|H_0 and v'|H_0, with H_0/v and H_0/v' both pure cubes in x_B (nonzero scalar factors do not matter over the algebraic closure). Since v and v' are coprime, H_0=v v' h for a homogeneous linear h. But v' h cannot be a nonzero pure cube: v' is a product of two distinct linear forms, whereas every binary homogeneous pure cube in characteristic three over the algebraic closure is the cube of a single linear form. Thus H_0=0.

Therefore H vanishes on the block-zero flat x_A=0. Some absolute linear factor vanishes on that flat. It is fixed up to scalar by Frobenius^5, which shifts the four split coordinate indices by five, and thus also vanishes on the opposite block-zero flat x_B=0. A linear form vanishing on both complementary two-spaces is zero, contradiction.

This closes d=4 with genuine two-term inverse twist, without an additivity assumption on the cubic label polynomial. Combined with Section 6.1 and the prior endpoint-difference classification, **every** field-coded paired core with an invertible linear twist and label-polynomial degree <=3 is impossible in sufficiently large odd characteristic, for all d>=3. The d=3 pure cubic *star* exception below is not paired, because the alternating endpoint condition for odd d is already impossible.

## 7. Infinite characteristic-three cubic star core in d=3

This is a positive construction, not a purported exclusion. Let q=3^e with gcd(e,12)=1. Take

    K=F_q[theta], theta^3+2 theta+1=0,
    L=F_q[eta],   eta^4+eta+2=0.

Both polynomials are irreducible over F_3 (direct finite-field verification below), and remain irreducible over F_q by the coprimality hypotheses. Let sigma be the F_q-linear field automorphism of K extending theta->theta^3 (a generator of the cyclic degree-three group). Define ell:K->L by sending 1,theta,theta^2 to 1,eta,eta^2 respectively; it is injective. For t in K, put

    H(t)=Norm_(L/F_q)(ell(t)).

This is an anisotropic homogeneous quartic. The following **polynomial identity**, in the three base-field coordinates of t, holds:

    H(t)=Tr(N(t)t + c1 t^4 + c2 t^3 sigma(t) + c3 t^3 sigma^2(t)),
    c1=2 theta, c2=2+theta+theta^2, c3=1+theta^2.            (3)

It is enough to check equality over F_3 as a formal homogeneous polynomial, not just as a function at 27 points: all coefficients then extend unchanged to F_q. In coordinates t=x+y theta+z theta^2, both sides expand to

    x^4 + x^2 z^2 + 2 x y^3 + x y^2 z + x z^3
        + 2 y^4 + y z^3 + z^4.

The accompanying [exact checker](../sims/cubic-norm-core-agent9.py) verifies this coefficient identity by multiplying the linear conjugates in F_81 and tracing the indicated polynomials in F_27, as well as irreducibility via the complete nonzero multiplication tables.

Use aligned twist pi=I and

    F_a(w)=a^3 w
           + sigma^2(c1) sigma^2(a)^3 sigma(w)
           + c2 a^3 sigma^2(w)
           + c3 a^3 sigma(w).

Every F_a is F_q-linear in w and cubic in the coordinates of a. Since characteristic is three, F_(a+ct)-F_a=c^3 F_t. By (3), trace invariance under sigma, and N(t)=t sigma(t) sigma^2(t),

    Tr(t^-1 F_t(t^-1)) = H(t)/N(t) != 0  (t!=0).

For example the c1 contribution to H/N is Tr(c1 t^3/(sigma(t)sigma^2(t))), and applying sigma^2 gives exactly the second displayed term in the slope; the other terms are immediate. Thus every label line permutes by cubing, and the q^3 matrices R_a of Section 2 have nonsingular pairwise differences. Their graphs plus the vertical form the required q^3+1 low/high partial-spread core in dimension ten. It intersects the additional five-space exactly in the desired 3/2-dimensional profile.

At q=3 the checker independently verifies all 26 nonzero slope identities and invertibility of each of the 26 nonzero R_t on the 243-element domain (and 2,106 affine-line instances). The extension to every q=3^e, gcd(e,12)=1 follows from the polynomial identity and field norm, not from extrapolation. Discovery used exact enumeration of normalized injective ell maps over F_3; the displayed witness is enough and no exhaustive discovery claim is needed for the theorem.

**Remaining obligation:** extend this partial spread to a full five-spread of size q^5+1, or prove that completion is impossible. At q=3 the general sharp value is already known by a separate fractional-semifield construction; no completion of this specific core has been established. At larger q the example demonstrates a new cubic route to sharp stars, not a new exact mu(q,5). It also explains why degree 2d+1 anisotropic P_3 cannot simply be presumed F_q-irreducible: in this construction P_3=N H with degrees three and four.

## 8. Scope and next directions

General nonmonomial star codes, d=3 mixed cubics, higher-degree label dependence and nonlinear twists are not settled. The strongest immediate constructive question is full completion of the norm-quartic core, particularly one compatible with scalar extension. The character-three obstruction is a large-field theorem only; it does not contradict small-field paired constructions. Independent mathematical review and scoped external priority comparison remain pending.
