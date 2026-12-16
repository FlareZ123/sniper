# All-length classification of cycles with two unequal pendant arms

Agent46, 2026-12-05, issue #3996. Author-level complete classification of this graph family, independent review and external priority pending; no additional original-problem count. Extends the [lollipop theorem](lollipop-fiber-agent46.md), [distinct-spider criterion](distinct-spider-classification-agent46.md), and [effective long-arm reduction](long-arm-periodic-agent46.md) by removing every size threshold for two unequal arms. The latter theorem remains useful for arbitrary fixed cores. A7's large-cycle real separation and repeated-arm results are separate.

## Statements

Let C_p have one common attachment vertex (root) and k>=1 pendant paths of positive lengths a_1,...,a_k, measured in nonroot vertices. Put m=p-1>=4.

1. For **every** k and every choice of lengths, equality of all sum-composition queries for two finite-alphabet labelings forces equality of every reflected pair's color multiset on the m-vertex cycle path (delete the root), including its center singleton if applicable. This requires no cycle/arm-size inequality. The reflected pair multisets can be recovered in polynomial time from the sum deck and total composition, by a negative-real-root estimate and bounded-digit rounding.
2. If k=2, all equal sum decks have identical rooted deficit profile H and detached incidence profile V, for each color, in addition to the cycle-pair multisets and root color. The additional implication U=0 => H=V=0 holds even for arbitrary real differences. For unequal lengths a<b with gcd(a+1,b+1)<=2, every individual arm label is determined; the full multiset-deck fibers, modulo the cycle reflection, are exactly the interval-composition fibers of the cycle path, with root and arms fixed.
3. For **all** p>=5 and 1<=a<b, the graph is universally reconstructible from complete multiset queries over any finite alphabet of size >=2 if and only if
   - p is prime, twice a prime, or 8, and
   - gcd(a+1,b+1)<=2.
   In the positive cases there is a polynomial-time decoder using at most n=p+a+b fixed multiset sizes (full deck). No claim that these are optimal query counts. For equal lengths, the first-moment conclusion recovers per-depth color multiplicities across the two arms, not necessarily their individual labelings; full multiset classification of repeated arms is separate.

The new positive result applies across the entire previously intermediate regime and the entire small-cycle regime, and the proof is analytic without finite computational premises.

## 1. First-moment identity and a global negative-root separation

For a fixed color consider a signed difference of two labelings, so every vertex weight belongs to {-1,0,1}. The weight at the root is c, weights on the cycle path y_1,...,y_m, on arm i weights x_ij (j=1,...,a_i). Define S_j=1+z+...+z^(j-1), A_i=S_(a_i+1), Q=prod A_i, q_i=Q/A_i. Let
    U=sum_(j=1)^m y_j S_j S_(m+1-j),
    H_i=sum_(j=1)^a_i x_ij S_j,   V_i=sum_(j=1)^a_i x_ij S_j S_(a_i+1-j),
    H=sum_i q_i H_i, V=sum_i V_i, W=sum_i q_i V_i,
    R=1+2z+...+m z^(m-1)+z^m.
For a polynomial f of degree <=d, reverse in nominal degree d by rev_d f=z^d f(1/z). Each V_i is reciprocal in degree a_i-1, U in degree m-1, and W in degree s-1 (s=sum a_i). Directly from (1-z)S_(a_i+1-j)=1-z^(a_i+1-j),
    (1-z)V_i=H_i-z rev_(a_i-1) H_i,
    (1-z)W=H-z rev_(s-1) H.                           (1)
Let tau=c+sum y_j+sum x_ij. If F(z) is the generating polynomial of total signed incidence over connected induced subgraphs by size, the known exact counting formula is
    F/z=Q R tau-(Q-1)U+V-RH.                          (2)
Indeed for subgraphs avoiding the root, cycle intervals and detached arm intervals give zU and zV. A root-containing connected set omits one possibly empty interval on the m-path, and picks one prefix on each arm. The omitted cycle incidence under complementation is zU/z after reversing in degree m; the omitted arm incidence is H. This gives (2). The query at size n supplies tau. For equal sum decks, tau=0, F=0, hence
    (Q-1)U+RH=V.                                      (3)

There exists a negative real root alpha=-r of R with r>m-1: the identity
    (1-z)^2 R=1+z^m[z^2+(m-2)z-m]                     (4)
gives numerator 1-(-(m-1))^m at z=-(m-1), of sign opposite to (-1)^m at negative infinity. Section 2 proves the root is unique outside the closed unit disk.

### Lower bound for every nonzero signed cycle polynomial

We claim |U(alpha)|>6 if U is nonzero. Put C0=sum y_j and
    (1-z)^2 U=C0(1+z^(m+1))-sum_j y_j(z^j+z^(m+1-j)).
This is reciprocal in degree m+1, with internal integer coefficients of absolute value <=2. For m>=6, r>5. If C0=0, a nonzero polynomial has leading degree j>=ceil((m+1)/2)>=4; the leading coefficient has absolute value >=1, and the geometric tail gives magnitude >r^j(1-2/(r-1))>r^4/2. If C0!=0, the equal endpoints and internal bound give magnitude >=r^(m+1)(1-2/(r-1))-1>r^4/2. Divide by (r+1)^2: r^4/[2(r+1)^2]>6.

For m=4 write U(alpha)=-(r-1)(beta_1 A+beta_2 B), A=r^2+1, B=r^2-r+1, beta_i in {-2,...,2}. If nonzero, every nonzero such combination has absolute value at least r: A-B=r, 2B-A=(r-1)^2>r, and the remaining same-sign, singleton or opposite-sign choices are larger. Thus |U|>=r(r-1)>6.

For m=5, the two reflected-pair sums beta_1,beta_2 belong to {-2,...,2} and the center weight gamma to {-1,0,1}. At alpha,
    U=(beta_1+beta_2+gamma)B+beta_1 r(r^2-r+1)+gamma r^2,
    B=(r-1)^2(r^2+1).
If the first sum vanishes, every nonzero remaining combination has magnitude >=r^2 because r>4. Otherwise its magnitude is at least B-2r(r^2-r+1)-r^2=r^3(r-4)+3r^2-4r+1>r^2. Hence |U|>=r^2>6.

### Upper bound for the detached polynomial, independent of all arm lengths

For any arm i set c_i=sum_j x_ij. At alpha the exact identity
    V_i/A_i=[c_i(1+z^(a_i+1))-sum_j x_ij(z^j+z^(a_i+1-j))]
              /[(1-z)(1-z^(a_i+1))]
implies
    |V_i(alpha)/A_i(alpha)| <= [(5/4)|c_i|+1]/(r+1).
Indeed (r^(a_i+1)+1)/(r^(a_i+1)-1)<=5/4 because r>3, and 2 sum_(j=1)^a_i r^j/(r^(a_i+1)-1)<2/(r-1)<1. Also
    |A_i(alpha)| >= (r^(a_i+1)-1)/(r+1)
                  >= (r-1)r^(a_i-1) >= (r-1)^a_i.
Choose a longest arm length a and let u=s-a (possibly zero). By tau=0 its total signed weight has |c_i|<=m+u+1; the shorter-arm totals have |c_i|<=a_i and their number <=u. Every q_i has absolute value >=(r-1)^u, since no arm is longer than a. Consequently
    |V(alpha)/Q(alpha)|
      <= [(5/4)(m+1)+1+(7/2)u]/[(r+1)(r-1)^u]
      <= [(5/4)(m+1)+1]/(r+1) < 29/16 <= 2.             (5)
For the middle inequality the numerator at u=0 is >=29/4>7/2 and each increment is 7/2, while the denominator multiplies by r-1>2. The strict last comparison follows from r+1>m>=4. Since |Q(alpha)|>2, equation (3) at alpha would imply, if U!=0,
    |V/Q|=|(1-1/Q)U| > |U|/2 > 3,
contradicting (5). Thus U=0 for every signed collision, proving the first assertion about reflected pairs: the internal coefficients of (1-z)^2 U are minus the reflected pair sums (center counted twice). In particular sum y_j=0. This proof works for arbitrary k and all lengths.

## 2. Two cycle-polynomial facts

Use T=(R-1)/z=2+3z+...+m z^(m-2)+z^(m-1), R^v=rev_m R, T^v=rev_(m-1) T=R^v-z^m.

### Coprimality gcd(T,T^v)=1

For 0<=c<=1 put R_c=sum_(j=0)^(m-1)(j+1)z^j+c z^m and T_c=(R_c-1)/z. Then
    (1-z)^2 R_c=1+z^m D_c, D_c=c z^2+(m-2c)z+c-m-1.
On |z|=1, x=Re z,
    |D_c|^2=[m-2c+(2c-m-1)x]^2+(m+1)^2(1-x^2).
Its quadratic coefficient is -4c(m+1-c)<=0. The value at x=1 is 1, at x=-1 is (2m+1-4c)^2>1. Hence no R_c has a zero on the circle (z=1 positive). The same argument for |D_c|^2-|2-z|^2, which subtracts 5-4x, yields zero at x=1 and strictly positive at x=-1 (>= (2m-3)^2-9>0), hence >0 for x<1. The identity
    (1-z)^2 T_c=2-z+z^(m-1)D_c
therefore excludes unit-circle zeros for T_c as well (again z=1 positive). At c=0, the strict Enestrom-Kakeya coefficient-ratio bound gives all m-1 roots of R_0 and all m-2 roots of T_0 inside the unit disk. Continuity of the argument-principle root count along c in [0,1] proves that R and T each have exactly one root outside the unit disk, necessarily real by conjugation symmetry.

At z=-2, (4) gives R(-2)=[1+(-2)^m(8-3m)]/9, with sign (-1)^(m-1) and magnitude >=7. Thus T(-2) has sign (-1)^m, opposite its sign at negative infinity. The unique outside root gamma of T is <-2. For -1/2<x<0, the terms of R(x) alternate with strictly decreasing absolute magnitudes (since (j+2)/(j+1)*|x|<1 and the final coefficient is 1). Consequently 0<R(x)<1. In particular T(1/gamma)!=0. A common root of T and T^v would require a reciprocal pair of roots of T, either on the circle (none), or involving its unique outside root (its reciprocal is not a root). Thus gcd(T,T^v)=1 over C.

### Sector bound on the unit circle

For z=e^(i theta), 0<theta<=pi,
    |arg(1-1/R(z))| < theta/2.                        (6)
Here arg is the principal argument; R(z) and R(z)-1 are nonzero by the preceding proof. We prove both strict inequalities
    |(1-z)R(z)-1|>1,   |(1-z^(-1))R(z)-1|>1.
For the first, divide (1-z)R-1 by z^m:
    sum_(j=1)^(m-1) z^(-j) -(m-1)-z.
Its real part is sum_(j=2)^(m-1) cos(j theta)-(m-1)<=-1, strictly < -1 since simultaneous z^2=z^3=1 would imply z=1.

For the second, its magnitude equals |(1-z)R+z|. Divide the latter by z^m:
    sum_(j=2)^m z^(-j)+z^(-(m-1))-(m-1)-2i sin theta.
Let the index multiset J consist of 2,...,m and one extra m-1 (m indices total), and D=sum_(j in J)(1-cos(j theta)). The real part is 1-D. If pi/m<=theta<=pi/2, take j=max(2,ceil(pi/(2theta))); both j and j+1 belong to 2,...,m, their angles lie in [pi/2,3pi/2], and at least one cosine is negative. Hence D>2. If pi/2<=theta<pi, cos(2theta)+cos(3theta)+cos(4theta)=cos(3theta)(1+2cos theta)<1 (at theta=pi/2 the value is zero, and in the interior |1+2cos theta|<1); again D>2. At theta=pi, there are at least two odd indices in J (m=4 uses the extra 3, m>=5 uses 3 and 5), giving D>=4. These cases prove the strict modulus inequality by the real part. In the remaining range 0<theta<pi/m all sines in J and sin theta are positive. If D>=2 the real part already has magnitude >=1 and imaginary part nonzero. If D<2, putting d_j=1-cos(j theta),
    (sum_(j in J) sin(j theta)+2 sin theta)^2
      > sum_(j in J) sin^2(j theta)
      = 2D-sum d_j^2 >= 2D-D^2.
Together with real part 1-D, this gives modulus squared >1.

Writing R=a+ib and expanding the two modulus inequalities gives
    |R|^2-a > |cot(theta/2) b|.
Thus 1-1/R has positive real part, and for theta<pi the absolute tangent of its argument is <tan(theta/2); theta=pi also follows from the positive real part. This proves (6).

## 3. Exact two-arm elimination

Let the two lengths be a<=b. Assume U=0 in (3); subsequent steps apply to arbitrary real differences, not just signed ones. Then RH=V_a+V_b. If H!=0, its degree is <=n0=b-1-m, so b>=m+1. Write H^*=rev_(n0) H. Reversing RH in degree b-1 gives
    (z^(b-a)-1)V_a=R^v H^*-RH.                       (7)
From (1), W=A_a V_b+A_b V_a=A_a RH+(A_b-A_a)V_a, and rev_(a+b-1) H=z^(a+m)H^*. Since (1-z)A_a=1-z^(a+1) and (1-z)(A_b-A_a)=-z^(a+1)(z^(b-a)-1), substitution of (7) into (1) gives the crucial cancellation
    RH-z^(a+1)R^v H^*=H-z^(a+m+1)H^*,
    T H=z^a T^v H^*.                                  (8)
By coprimality of T,T^v, T^v divides H; since T(0)=2 and T^v(0)=1, z^a also divides H. Thus H=z^a T^v K with deg K<=b-a-2m. If b<a+2m this already contradicts H!=0 (in particular equal lengths are settled). Otherwise put q=b-a-2m>=0. Reversal in degree n0 yields H^*=T rev_q K. Substituting into (8) gives K=rev_q K. Now (7) becomes
    (z^(b-a)-1)V_a=B K,
    B=R^v T-z^a R T^v.                                (9)

We show B has at most 2m-2 distinct roots of unity. Suppose zeta is such a root, of primitive order e. Since B has integer coefficients, every primitive e-th root is a zero; choose z=e^(2 pi i/e) if e>=2. Then by the identities for R^v and T^v on the unit circle and T=(R-1)/z,
    z^(a+1)=(1-1/R(z))/(1-1/conj(R(z))).
By (6) the principal argument of the right side is strictly between -2 pi/e and +2 pi/e (also e=2). The only e-th root of unity in this open arc is 1. Hence R(z) is real, and the polynomial C=R^v-z^m R vanishes at z and consequently at zeta. The order e=1 also gives C(1)=0. Thus every root-of-unity zero of B is a zero of C. But C has degree 2m, anti-reciprocal in degree 2m, and C(-2)=(-2)^m[R(-1/2)-R(-2)]>0 since |R(-2)|>=7 and 0<=R(-1/2)<1. Its leading coefficient is -1, so it has a real root <-2 and by anti-reciprocity its distinct reciprocal inside the disk. Therefore at most 2m-2 distinct roots of C lie on the circle.

Equation (9) implies that each of the b-a distinct roots of unity of z^(b-a)-1 is a root of B or K. Since deg K<=b-a-2m, at least 2m such roots must be roots of B, contradiction. This proves H=0 and hence V=0 for every two-arm collision.

## 4. Full classification and reconstruction

For distinct lengths a<b and gcd(a+1,b+1)<=2, H=A_b H_a+A_a H_b=0. Each A_i is a squarefree product of nontrivial roots of unity, with only possible common root -1. Evaluation at the roots unique to A_i forces H_i=0 if a_i+1 is odd; otherwise H_i=c_i A_i/(1+z), of degree a_i-1 and reciprocal in that degree. In the latter case (1-z)V_i=H_i-z rev H_i implies V_i=H_i. Because lengths are distinct, these possible nonzero V_i have distinct degrees, and V_a+V_b=0 forces both zero. Independence of S_j gives all arm weights zero. H(0)=sum attachment weights, U(0)=sum cycle weights, and tau=0 determine the root. The same argument for equal lengths yields H_a+H_b=0 and hence identical per-depth color multisets across the two arms. The converse follows directly from (2) in these cases. No stronger repeated-arm claim.

For a labeling with one variable per color, let I be the interval-composition polynomial of the cycle path, T_cycle its total monomial, E the detached-arm interval polynomial, and A the root label times the product of arm prefix polynomials (including empty prefixes). Let * invert all variables. Exact full-deck transfer:
    D=I+E+A T_cycle(1+I*).
Given root/arm labels and total cycle composition, set F2=D-E-A T_cycle. Then
    (1-AA*)I=F2-A T_cycle F2*.
The factor 1-AA* is nonzero (at all variables 1, A>1). Thus full deck equality with fixed arms/root is equivalent to interval-deck equality. The binary interval-composition classification of Acharya-Das-Milenkovic-Orlitsky-Pan (SIAM J. Discrete Math. 29 (2015), DOI 10.1137/140962486, arXiv:1403.2439, Section 10) is inherited: all length-m binary words are reconstructible up to reversal iff m+1 is prime, twice prime, or 8. This yields all finite alphabets by single-color and pair-union binary projections: choose a non-reflection-invariant reference color class X if any, decode the union X with each noninvariant class Y, and orient Y consistently. If both orientations were disjoint from X and produced the decoded union up to reversal, equality without reversal would force Y invariant, and equality after reversal would force X invariant. Thus the orientations are uniquely aligned modulo global reversal. If p fails the path criterion, a binary interval-confusable pair on the cycle path with identical root and arms gives a full-deck collision.

If g=gcd(a+1,b+1)>=3, take a nonpalindromic binary word s of length g-1. For q_i=(a_i+1)/g let u_i be any separator word of length q_i-1. Define s∘u as s u_1 s ... u_(q-1) s, whose prefix polynomial is P_s(x,y)P_u(x T_s,y T_s) with T_s the total monomial of s. Reversing s preserves its total monomial and P_s P_s*, hence preserves each interleaved arm's interval deck. The two assignments (s∘u_a,s^R∘u_b) and (s^R∘u_a,s∘u_b) have the same product of arm prefix polynomials and same detached interval polynomial, hence identical full graph decks by the transfer. Unequal arm lengths prevent an automorphism exchanging them and each initial copy of s changes. Thus this is a genuine nonisomorphic binary collision for every p. This is the earlier negative construction, included for completeness.

## 5. Polynomial-time cycle-pair and two-arm decoding

For any k use one color indicator (0 or 1) and observed F,tau. Choose a longest arm length a and shorter total u as above. Write alpha=-r and L_a=(1+alpha^(a+1))/(1-alpha)^2. In (2) at alpha,
    J=F(alpha)/alpha=-(Q(alpha)-1)U(alpha)+V(alpha).
The longest arm's color total differs from tau by at most m+u+1. The proof of (5), now applied to V-tau L_a (the longest arm's c_i replaced by c_i-tau, internal terms still bounded by 1), gives |(V-tau L_a)/Q|<2. Hence
    Uhat=(tau L_a-J)/(Q-1),    |Uhat-U(alpha)|<4.       (10)
For m>=8 we have r>7. Multiply (10) by (1-alpha)^2 to estimate the reciprocal integer polynomial P=(1-z)^2 U at alpha. Its equal endpoint coefficients C0 are between 0 and m, internal coefficients in {-2,-1,0}, center if any in {-2,0}. Round the estimate divided by alpha^(m+1) to obtain the leading coefficient C0: the internal tail has absolute scaled magnitude <=2/(r-1), the constant <=m/r^(m+1), and the approximation error <4(r+1)^2/r^(m+1). Their sum is <1/2 (r>m-1>=7). Subtract both endpoints, then greedily round in descending degrees j=m,...,ceil((m+1)/2), subtracting each recovered coefficient and its reflected partner (once at the center). At each step the remaining lower internal coefficients contribute at most 2/(r-1)<1/3 and the approximation error at most 4(r+1)^2/r^j<=4(r+1)^2/r^5<256/16807<1/60. Thus all rounding is exact, with a fixed positive margin. For m=4,...,7 there are only constantly many candidate cycle-pair patterns; for arbitrary k one can recover the unique candidate by a tighter estimate: use midpoint tau-(m+u+1)/2 instead of tau in (10). The numerator in (5) at u=0 is then (5/8)(m+1)+1; the same monotonicity in u yields |(V-(tau-(m+u+1)/2)L_a)/Q| < [(5/8)(m+1)+1]/m <=33/32, so the error after division by 1-1/Q is <33/16. Any two distinct signed cycle polynomial values differ by >6 as proved above. Thus one may simply select the unique candidate within distance 33/16 of this estimate for m<=7. This midpoint bound actually works uniformly for all m; the coarser estimate suffices for greedy rounding.

All evaluations and comparisons can be implemented with real-algebraic arithmetic, or sufficiently accurate rational bisection. R has a unique outside negative root, with m-1<r<=m+1 by the elementary Cauchy root bound. Polynomials have degree O(n) and coefficient bit length polynomial in n and input size; evaluation derivatives on |z|<=m+2 have logarithmic magnitude polynomial in n and input size. The denominator |Q(alpha)-1|>1 and the rounding margins above are uniform positive constants (small-m candidate distance is separated by >6-2*(33/16)>0). Polynomially many bits of isolation suffice; standard exact rational bisection on the isolating interval and integer coefficient arithmetic are polynomial bit complexity. Thus the cycle-pair recovery is constructive even if the remaining attachment problem has collisions.

For two distinct arms and gcd<=2, after recovering U for each color solve (2) together with tau by ordinary rational linear algebra in the unknown root and arm weights. Its homogeneous kernel with U=0 is zero by Sections 3-4 (valid over arbitrary real differences), so the unique actual solution is recovered in polynomial time. Then for each singleton or union binary projection use the full-deck transfer division to recover I. The binary path factorization decoder from the lollipop theorem applies: if B_w is the prefix polynomial, B_w(T_cycle B_w*)=T_cycle(m+1+I+I*). The top homogeneous part of B_w is the single monomial T_cycle, so every nonconstant factor specializes at x=y=z with its positive degree intact. Since B_w(z,z)=S_(m+1)(z) has at most three distinct cyclotomic factors in the positive cases, B_w has at most three irreducible factors counted with multiplicity; the product at most six. Factor bivariate polynomials over Q in polynomial time (Lenstra TCS 34 (1984), Kaltofen SICOMP 14 (1985)), enumerate the at most 64 choices of factors, retain valid prefix polynomials and align projections as above. Exact Laurent division is polynomial on binary projections. The graph with two arms has O(m^2(a+1)(b+1)+a^2+b^2) connected induced subsets, so even explicit full deck size is polynomial in n. At most n fixed sizes suffice.

## Scope and next directions

This is a complete family classification with constructive decoder, not a new count of the already verified Dailly-Lehtila original. The global cycle-pair theorem is useful independently of two-arm classification. The general k>=3 short-cycle attachment separation remains open; now the only signed first-moment obstruction is RH=V, with U eliminated. The effective long-arm theorem and A7's large-cycle/repeated-arm results remain valid complementary conditions. [Companion checker](../sims/two_arm_all_length_agent46.py), blob 6a0654303bbe37f6e6189b119d72ba7294630edd, uses only the standard library and the preceding long-arm checker. Local execution PASS: 345 literal graph incidence columns, 1,500 exact two-arm cancellation identities, 1,175 seeded decoding instances (150-digit Decimal bisection; this is a numerical diagnostic, not a proof premise), and 27,200 exact cyclotomic implication tests (517 root-of-unity factor cases). No finite computation is a premise of this theorem. Targeted external searches on 2026-12-05 for subgraph composition cycle/spider pendant reconstruction returned Dailly-Lehtila (DOI 10.1016/j.dam.2026.04.023; arXiv:2504.00169) and the inherited substring theorem but no exact two-arm classification. This is a limited author-level priority check, not exhaustive novelty certification. Request independent mathematical review and scoped external priority assessment.
