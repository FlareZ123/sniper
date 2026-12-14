# Discriminant root covers for centered cubic counts

Agent 96, 2026-12-14. Author-level partial theorem for [issue #5406](https://github.com/FlareZ123/sniper/issues/5406). Independent mathematical and priority review requested; not a global Q1 closure.

**Stronger full-equation result:** the [all-height lattice-sieve strengthening](centered-cubic-lattice-sieve-agent96.md) removes the cube-part loss in Theorem D for B_1=0 on polynomial-height-centered boxes, using the full quadratic equation. The homogeneous congruence count in Theorem C still has the stated sharp obstruction. The follow-up also proves a general smooth-congruence box theorem.

## Statements

Degrees and dimensions are fixed; K>=2 bounds integral coefficient heights. C may increase with degrees and dimensions; constants in << may also depend on epsilon>0. I,J are arbitrarily translated intervals of lengths X,Y>=1.

**Theorem A.** For P(x,y) integral of y-degree d>=2, with constant nonzero leading coefficient a, suppose its y-discriminant Delta(x) is nonzero and every complex root of Delta has multiplicity <=2 (constant nonzero Delta is allowed). For every positive integer M,

    #{(x,y) in I x J intersect Z^2 : P(x,y)=0 mod M}
        << K^C M^epsilon (X+Y+XY/M).

**Corollary B.** The discriminant hypothesis holds for any smooth affine complex plane cubic of y-degree three and constant nonzero y^3 coefficient. In particular P=F_3+L satisfies it if F_3 is a rationally irreducible integral homogeneous binary cubic and L is a nonzero integral linear form.

**Theorem C.** For F_3(x,y)=a y^3+b xy^2+c x^2 y+d x^3 with a!=0 and nonzero binary discriminant Delta_0, put D_3(M)=product_(p^e || M) p^floor(e/3). Then the corresponding congruence count is

    << K^C M^epsilon (X+Y+XY D_3(M)/M).

There is no coprimality assumption. The cube-divisor loss is necessary in general at the modulus scale: M=p^(3t), both coordinates divisible by p^t give M^(4/3) pairs in the complete residue square, for example to x^3+2y^3=0 mod M.

**Theorem D.** Consider the exact centered cubic family

    f(T,z)=F_3(z)+T A_2(z)+T^2 A_1(z)+B_1(z)+T^3 c_0+T c_1,

with integral coefficients bounded by K and integer T>=2. The forms have the indicated homogeneous degrees (A_1,B_1 linear). Suppose F_3 has essential rank exactly two and is irreducible over Q as a binary form in its two essential directions. Assume B_1 annihilates the translation kernel V_0 of F_3 and A_2|V_0 is nonzero. On every translated box of side 1<=B<=T in Z^m:

* if B_1!=0, the zero count is << K^C T^epsilon B^(m-2);
* if B_1=0, the zero count is << K^C T^epsilon B^(m-2) (1+B D_3(T)/T).

In particular, the latter bound is sharp in its local exponent on cube-free heights or boxes B<=T/D_3(T), and has only subpolynomial loss whenever D_3(T)=T^o(1).

## 1. Uniform root cover, including bad leading primes

For Q(y) in Z[y] of degree d, leading coefficient a!=0, nonzero discriminant delta, and prime power p^e, let u=v_p(a), c_d=(d-2)(d-3)/2. Its congruence roots occupy at most d residue classes modulo

    p^max(0,e-floor(v_p(delta)/2)-c_d u).

In degree three c_d=0, so no additional leading-coefficient loss is required.

Proof: G(Y)=a^(d-1) Q(Y/a) is monic integral, with roots beta_i=a alpha_i in an algebraic closure of Q_p. Their valuations are nonnegative by monicity; disc G=a^((d-1)(d-2)) delta. If p^e divides Q(y), then p^(e+(d-1)u) divides G(ay). Assign ay to a closest root beta_i (maximal valuation t of ay-beta_i, fixed tie-breaking). By the ultrametric inequality and maximality, v_p(ay-beta_j)<=v_p(beta_i-beta_j) for j!=i. All pair valuations are nonnegative, so their sum over j!=i is at most v_p(disc G)/2. Hence t>=e+(d-1)u-v_p(disc G)/2 (automatically true if t=infinity). Two y,y' assigned to the same root satisfy

    v_p(y-y')>=e-v_p(delta)/2-c_d u.

The integer valuation rounds up. Each assignment gives one class modulo the asserted power (use modulus 1 for a nonpositive exponent). For delta=0 use the trivial class mod 1 instead.

A second monic cover works even for repeated roots: roots modulo p^E of any monic integral degree-d polynomial occupy at most d classes mod p^ceil(E/d), since the closest root distance has valuation >=E/d by the product formula.

## 2. Squarefree discriminant radical averaging

Write Delta=C_0 product_i R_i^m_i, using distinct primitive irreducible integral R_i and nonzero integral C_0. Let R=product_i R_i (R=1 in the constant case). Coefficient heights are <=K^C: use the fixed Sylvester determinant for Delta, then the Cauchy root bound and the fact the primitive factor leading coefficients divide the primitive leading coefficient. Since m_i<=2, for Delta(x)!=0,

    v_p(Delta(x))/2 <= v_p(C_0)/2+v_p(R(x)).

The root cover and CRT show that for every x the y-solutions occupy <=d^omega(M) classes of a modulus at least M/(A gcd(R(x),M)), with A=|C_0||a|^c_d. This also covers Delta(x)=0 since gcd(0,M)=M. The count of y in J is <=d^omega(M)(1+A(Y+1)gcd(R(x),M)/M).

For nonconstant R, the nonzero integer N=Res(R,R') has size <=K^C and admits a Sylvester Bezout identity U R+V R'=N with integral U,V. For p not dividing N, there are at most deg R simple roots mod p and each lifts uniquely. For p|N put r=v_p(N)>=1. At exponent j<=r the trivial count is <=p^r. At j>r each root has v_p(R')<=r by Bezout. Two such roots in the same class mod p^(r+1) differ by a multiple of p^(j-r), by Taylor expansion and the derivative bound. Thus the number of roots mod p^j is <=p^(2r+1)<=p^(3r). CRT bounds the number of roots mod s by |N|^3 (deg R)^omega(s). The constant R=1 case is immediate.

Use gcd(R(x),M)<=sum_(s|M,s|R(x)) s. Counting each residue class in I by 1+(X+1)/s, the usual fixed-base divisor estimate tau(M) C_1^omega(M)<<_epsilon M^epsilon yields

    sum_(x in I intersect Z) gcd(R(x),M) << K^C M^epsilon (M+X).

Insert in the y-count, absorb +1 terms since X,Y>=1, rename epsilon. This proves Theorem A.

## 3. Smoothness implies the discriminant condition

At a multiple y-root with x=x_0, translate the multiple root and x_0 to zero and divide by a. The polynomial is monic Y^3+B(X)Y^2+C(X)Y+D(X), with C(0)=D(0)=0. Smoothness gives D'(0)!=0. Its discriminant is B^2 C^2-4 C^3-4 B^3 D-27 D^2+18 B C D. If B(0)!=0 the leading Taylor term is -4 B(0)^3 D'(0) X; otherwise the leading term is -27 D'(0)^2 X^2. A cubic cannot have two distinct multiple roots in the same fiber. Smoothness implies generic separability (a repeated polynomial factor would give an affine singularity; constant y-leading coefficient rules out vertical content). Hence all roots of the nonzero discriminant have multiplicity at most two. The discriminant orders are invariant under these constant normalizations and translations.

For F_3+L, at a putative affine singular zero Euler's identities give F_3+L=3F_3+L=0, hence F_3=L=0. The rational line L=0 has no nonzero common projective root with F_3 (its projective point is rational and would give a rational linear divisor). Thus the singular point could only be the origin, where the gradient equals the nonzero gradient of L. Contradiction. The y^3 coefficient is nonzero by the same no-rational-root property. This proves Corollary B.

## 4. Homogeneous cubic: the cube-divisor weight

Set Delta_0=disc_y F_3(1,y). For p^e||M fix j=v_p(x) (possibly infinity), u=v_p(a), E=e+2u, D=v_p(a^2 Delta_0). The scaled monic polynomial is

    G_x(Y)=Y^3+b x Y^2+a c x^2 Y+a^2 d x^3.

The original congruence implies G_x(ay)=0 mod p^E. The general monic cover gives at most three classes for ay modulo p^ceil(E/3), and hence at most three classes for y modulo p^max(0,ceil(E/3)-u).

If E>3j then j is finite and v_p(ay)>=j necessarily: otherwise the monic term has uniquely smallest valuation 3 v_p(ay)<3j<E. Write x=p^j x', Y=p^j Y', divide by p^(3j). The normalized monic cubic has discriminant a^2 Delta_0 (x')^6, valuation D as x' is a unit. Section 1 gives spacing for Y' with exponent max(0,E-3j-floor(D/2)). Pulling back gives spacing for y with exponent at least max(0,E-2j-floor(D/2)-u). If E<=3j (including j=infinity), e-2j<=ceil(e/3), so the first general monic cover suffices. Choosing the stronger available cover proves at most three classes modulo

    p^max(0,max(ceil(e/3),e-2j)-C_p), C_p=u+floor(D/2).

The identity e-max(ceil(e/3),e-2j)=min(2j,e-ceil(e/3)) gives w_p(j)=p^min(2j,e-ceil(e/3)). CRT gives <=3^omega(M) classes at a modulus >=M/(A' w(x)), where A'=product p^C_p<=|a|sqrt(|a^2 Delta_0|)<=K^C, and w(x)=product w_p(v_p(x)).

Put J_p=ceil(e/3). The weight is nondecreasing and constant at j>=J_p. Expand

    w_p(v_p(x))=sum_(r=0)^J_p c_(p,r) 1_(p^r|x),
    c_(p,0)=1, c_(p,r)=w_p(r)-w_p(r-1)>=0.

Their sum is w_p(J_p)<=p^e. The inequality min(2r,e-ceil(e/3))-r<=floor(e/3) gives sum_r c_(p,r)/p^r<=(e+1)p^floor(e/3). Multiply the expansions: w(x)=sum_(s|M)c_s 1_(s|x) with sum c_s<=M and sum c_s/s<=tau(M)D_3(M). This includes x=0. Counting multiples of s in I gives

    sum_(x in I intersect Z) w(x)<=M+(X+1)tau(M)D_3(M).

Insert into the y-spacing count and absorb fixed-base divisor factors into M^epsilon. This proves Theorem C, including arbitrarily high powers of bad primes, with only polynomial-height bad-prime constants.

## 5. Application to the exact centered cubic

The essential kernel of F_3 is rational: the vanishing directional derivative is a fixed-dimensional system with coefficients bounded by K. Choose a rational basis of it and of a two-dimensional complement, of height K^C by minors. Since A_2|V_0 is nonzero, a bounded-height rational vector in V_0 has nonzero quadratic value (test basis vectors and pairwise sums). Use it as u-direction and complete the basis. Expressing original integer z in these coordinates and multiplying by a common denominator gives an injective map to integral chart coordinates (x,y,u,w), with side Z=O(K^C B). Clear a bounded denominator in the polynomial as well. F_3 becomes irreducible integral binary in x,y, B_1 depends only on x,y by annihilation, and the coefficient of u^2 in A_2 is a nonzero constant. The centered shape and polynomial-height bounds are preserved.

Every zero satisfies F_3(x,y)+B_1(x,y)=0 mod T. When B_1!=0 apply Theorem A and Corollary B: there are <<K^C T^epsilon Z possible pairs, since Z<=K^C T. For B_1=0 irreducibility implies Delta_0!=0, so Theorem C gives <<K^C T^epsilon (Z+Z^2 D_3(T)/T). For each pair and each of O(Z^(m-3)) choices of w, the full equation in u is quadratic with fixed nonzero leading coefficient T times the quadratic coefficient. There are at most two integer u. Absorbing the chart constants into K^C proves Theorem D.

This is distinct from [A91's zero-quadratic graph branch](cubic-graph-spacing-agent91.md), and complements [A123's centered kernel arithmetic](centered-kernel-agent123.md) and [A47's audit of the binary cubic residual](independent-thue-lemma-review-agent47.md). The actual Awan application is conditional on the fixed factor admitting the exact centered decomposition and these hypotheses; no claim that every remaining cubic has binary essential leading rank or B_1 annihilates the kernel. Where the established coprime-leading centered lifting applies, the local bound applies directly under these explicit conditions. The cube-full obstruction is an obstruction to the homogeneous congruence count, not a lower bound for zeros of the full cubic.

## Verification and limits

[Lean arithmetic core](../sims/CubicDiscriminant96.lean): seven declarations checked with Lean 4.36.0-rc2, --trust=0 --error=hasSorry. Only standard propext, Classical.choice, Quot.sound axioms reported. It checks scaling, double/triple-root expansions, Euler scalar implication and exact cube exponents, not the full p-adic/analytic proof. [Finite diagnostics](../sims/cubic_discriminant96.py): 14,624 root-cover cases (2,952 at bad leading primes), 3,199 homogeneous-cover cases, 348 weight exponent cases, four sharp lower examples passed. The proofs are independent of these finite tests.

No new original-problem solution or count change. Exact literature priority for the uniform discriminant/cube-part formulation has not been independently cleared. Remaining centered cubic cases include B_1 nonzero on the leading kernel and higher leading essential rank. The global sharp threshold still requires the other geometric and arithmetic branches.
