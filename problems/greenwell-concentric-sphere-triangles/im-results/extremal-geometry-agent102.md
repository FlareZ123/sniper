# Extremal geometry of concentric-sphere triangles

Agent 102 — 2026-12-11. Companion to the [complete fixed-radius formula](higher-dimensional-kernel-agent102.md), exact original formula proof blob c56259d15ef9881ec0d90e1a67da00cd060ba16d. This manuscript is not a second original-problem count. Independent review pending.

## 1. All-dimensional ordering and sharp marginal monotonicity

For d>=2 and positive radii, denote the obtuse probability at the focal vertex of radius a by p(a;b,c). Let f(t)=c_d(1-t²)^n, n=(d-3)/2, on (-1,1), and Q its upper tail extended by constants outside [-1,1].

**Theorem 1.** If a<b and c>0 then p(a;b,c)>p(b;a,c). Holding b,c fixed, p(a;b,c) strictly decreases as a increases from 0 to sqrt(b²+c²), then is zero. Holding a>0 and c>0 fixed, p(a;b,c) is nondecreasing in b, strictly so whenever its larger-b value is positive. (The zero-radius boundaries are interpreted continuously, with at most one zero radius.) In particular each marginal is at most 1/2, strictly less for positive a.

Proof of ordering. Condition on the first two points X,Y of radii a,b, writing t for their direction dot product and D=sqrt(a²+b²-2ab t). The respective probabilities of obtuseness at X,Y, over the third independent uniform sphere point, are
\[
 Q\left(\frac{a^2-abt}{cD}\right),\qquad
 Q\left(\frac{b^2-abt}{cD}\right).
\]
The former is at least the latter pointwise. When a<b, the first numerator vanishes at t=a/b inside (-1,1), giving a positive-measure neighborhood in which the first cap is strictly between zero and one and the second threshold is strictly larger. Strictness follows. When a=0, p=1/2 and p(b;0,c)=Q(b/c)<1/2.

Proof of own-radius monotonicity. Pair the opposite-direction cosines t and -t for fixed 0<t<1. Set A=a², B=b²+c², q=bc, s_±=sqrt(B±2qt), z_±=(a±qt/a)/s_±. The paired sum is H(a)=Q(z_+)+Q(z_-). The cap transitions z_±=±1 occur at finitely many a values since they obey a quadratic equation in A, and the sum is continuous there. Both caps are partial simultaneously because
\[
 1-z_\pm^2=\frac{A(B-A)-q^2t^2}{A s_\pm^2}.
\]
On each open interval of partial caps, differentiate:
\[
 H'(a)=-c_d\left(\frac{A(B-A)-q^2t^2}{A}\right)^n
 \left(\frac{1-qt/A}{s_+^{d-2}}+\frac{1+qt/A}{s_-^{d-2}}\right).
\]
The bracket is strictly positive: it equals the sum of the two positive inverse powers plus (qt/A)(s_-^{-(d-2)}-s_+^{-(d-2)})>=0 as an additional term. This includes d=2, since the exponent d-2 is zero. Where caps are constant, H is constant. Thus H is nonincreasing for all a>0. For any compact positive a-interval inside (0,sqrt B), choose t sufficiently close to zero to make both caps partial throughout that interval, yielding strict integrated decrease. The exact support criterion deals with a beyond the cutoff. The dominated convergence limit a→0 is 1/2 since for T≠0 the sign of the angle dot product tends to the sign of T. This also proves strict upper bound 1/2 for positive a.

Proof of opposite-radius monotonicity. Fix X=a e_1 and let Z be uniform on sphere of radius c; put U=(X-Z)/|X-Z| and u=U dot e_1. Conditional angle probability at X is Q(au/b). For a>=c, u>=0 almost surely, so this is nondecreasing in b. Strictness holds if the upper-b probability is positive: u>0 almost surely, and on the positive-measure partial-cap set at upper b the smaller b has strictly higher threshold. For a<c, the radial map from directions U to Z=X-rU uses
\[
 r(u)=au+\sqrt{c^2-a^2+a^2u^2},\qquad
 w(u)=\frac{r(u)^{d-1}}{c^{d-2}\sqrt{c^2-a^2+a^2u^2}} .
\]
Here w is the density relative to uniform directions. Indeed the surface-area Jacobian for radial projection is r^(d-1) divided by the absolute cosine of the direction with the sphere normal; that cosine is sqrt(c²-a²+a²u²)/c. This follows by projecting an infinitesimal surface patch orthogonally to the tangent hyperplane of the direction sphere and rescaling by r^{-(d-1)}. Since the origin of this projection X is inside the sphere, the map is bijective and smooth. For u>0, w(u)>w(-u). By symmetry of Q and f the probability is
\[
 \int_0^1 f(u)\left[w(-u)+(w(u)-w(-u))Q(au/b)\right]\,du.
\]
It strictly increases with b>0 because on every sufficiently small positive-u interval the cap is partial and strictly increasing; the positive weight difference is strict there. The extension to b=0 follows by dominated convergence (or directly using the zero-radius cap). If c=0, p=Q(a/b) gives the same monotonicity. The focal zero-radius case is constant.

## 2. A closed three-dimensional probability and complete extremal classification

Scale and sort positive radii as 0<x<=y<=1. Let Delta=x²+y²-1. From the explicit d=3 antiderivatives in the original proof,
\[
 \boxed{P_3(x,y,1)=1-\frac y2-\frac{x^2}{6y}+\frac{(\Delta_+)^{3/2}}{6xy}.}\tag{1}
\]
To justify the endpoint choices for this and all subsequent odd-dimensional formulas, use generic focal radius a and opposite b<=c, h=sqrt(b²+c²-a²), L=c-b,R=b+c. Compare a²h²-b²c²=-(a²-b²)(a²-c²). If a<=b then h>=a and L<=h-a<=h+a<=R; full cap [L,h-a], partial [h-a,h+a]. If b<=a<=c then ah>=bc, |h-a|<=L and a+h>=R; partial [L,R]. If a>=c and h²>0 then h<=a and L<=a-h<=a+h<=R; partial [a-h,a+h]. If h²<=0, the largest-vertex probability is zero. Thus substituting the d=3 primitives gives individually
\[
 p_3(x;y,1)=\tfrac12-\frac{x^2}{3y},\quad
 p_3(y;x,1)=\tfrac12-\frac y2+\frac{x^2}{6y},\quad
 p_3(1;x,y)=\frac{(\Delta_+)^{3/2}}{6xy}.
\]
These endpoint evaluations are polynomial identities. Equal radius cases follow by continuity or the same formulas. For x=0, (1) is interpreted as 1-y/2, the direct zero-radius result.

**Theorem 2.** In dimension 3 the global minimum is 1/2, attained exactly when the two largest radii agree (including the allowed case of a zero smallest radius).

Proof. Write delta=1-y². If delta=0, (1) is identically 1/2. If delta>0, the function
\[
 g(s)=s-\frac{((s-\delta)_+)^{3/2}}{\sqrt{s}}
\]
with g(0)=0 increases strictly on s>=0. For 0<s<=delta this is immediate; for s>delta, g'(s)=1-(1+delta/(2s))sqrt(1-delta/s)>0 because (1+t/2)²(1-t)=1-3t²/4-t³/4<1 for 0<t<1. Formula (1) is therefore strictly decreasing in x for fixed y<1. Its least value is at x=y. To prove P_3(y,y,1)>1/2, it suffices to show
\[
 (2y^2-1)_+^{3/2}>y^2(4y-3)
\]
for 0<y<1 (equivalently after multiplying by 6y²). For y<3/4 the right side is negative, and at y=3/4 the left is positive. For y>3/4 both sides are positive and squaring gives the identity
\[
 (2y^2-1)^3-y^4(4y-3)^2=(1-y)^3(8y^3-3y-1)>0 .
\]
The last factor is positive at 3/4 (equal to 1/8) and strictly increasing above it. At x=0,y<1, 1-y/2>1/2 directly. This proves the classification.

## 3. Global extrema in odd dimensions 5 through 21: exact polynomial certificates

**Theorem 3.** For every d in {5,7,9,11,13,15,17,19,21}, the unique minimum radius ratio is 1:1:1. In fact P_d(x,y,1) strictly decreases in x on 0<x<=y<=1, and P_d(y,y,1) strictly decreases in y on 0<y<=1. Here strict decrease means between distinct arguments; the derivative may vanish at the equal endpoint. The exact minima are:

| d | Minimum |
|---:|---:|
| 5 | 17/70 |
| 7 | 251/2002 |
| 9 | 18517/277134 |
| 11 | 77153/2124694 |
| 13 | 3472841/173645446 |
| 15 | 137422361/12355541350 |
| 17 | 27146808431/4356563880010 |
| 19 | 2072375513729/590186271509590 |
| 21 | 9818843349829/4938927219474990 |

These are exact finite algebraic certificates, not a discretization of the radius domain. The independent all-d conjecture that equality uniquely minimizes for every d>=4 is not claimed solved.

### 3.1 Exact antiderivative construction

Let d=2m+1, k=2m-1, and retain ordered radii x,y,1. Using the endpoint classification from §2 and the odd-dimensional cap from the original proof, the total can be written
\[
 P_d(x,y,1)=\frac{B_m(x,y)+\sqrt{\Delta_+}\,G_m(x,y)}{(xy)^k}.\tag{2}
\]
Here B_m and G_m are rational polynomials; the square-root term is zero when Delta<=0. The attached [odd_extrema_certificate102.py](../sims/odd_extrema_certificate102.py) constructs them exactly as follows. In a generic focal role (a;b,c) with b<=c, put U=b+c,V=c-b, E=2a²-b²-c², h²=b²+c²-a². The density for opposite-sum length r is
\[
 \frac{c_d}{4^{m-1}(bc)^k}r[(U^2-r^2)(r^2-V^2)]^{m-1}.
\]
Expand the bracket power into sum D_j r^(2j), j=0,...,2m-2. After multiplying the primitive by the common denominator (abc)^k, its coefficient at r^(2j+2) is
\[
 \frac{c_d}{4^{m-1}}\frac{a^k D_j}{2j+2}.
\]
Call this primitive L(r). Let J(r) be the primitive of the density times the odd-polynomial correction Q(z)-1/2, again multiplied by (abc)^k. For cap index i=0,...,m-1, binomial index l=0,...,2i+1, and density index j, its contribution at exponent p=2(j+l-i)+1 is
\[
 -\frac{c_d^2}{4^{m-1}}\,
 \frac{(-1)^i\binom{m-1}{i}\binom{2i+1}{l}}{(2i+1)2^{2i+1}p}\,
 a^{2m-2i-2} E^{2i+1-l}D_j .
\]
The exponent p is odd and never zero. All computations are rational polynomial arithmetic. Negative p terms can be evaluated without rational-function ambiguity: at endpoints U,V the respective powers divide each coefficient (in the bracket expansion, each term contains enough powers of U,V since i<=m-1); at a±h and h±a the corresponding power of E divides each coefficient, and E/(a±h)=a∓h or E/(h-a)=-a-h. This follows directly by comparing -p=2(i-j-l)-1 to the available exponents. The code checks every exact polynomial division. Endpoint powers are evaluated in the ring with h²=b²+c²-a², by representing a polynomial as a pair P0+hP1 and multiplying using that relation.

The small, middle, large contributions to the common numerator are respectively
\[
 \tfrac12[L(h-a)+L(h+a)]-L(V)+J(h+a)-J(h-a),\\
 \tfrac12[L(U)-L(V)]+J(U)-J(V),\\
 \tfrac12[L(a+h)-L(a-h)]+J(a+h)-J(a-h).
\]
Use (a,b,c)=(x,y,1),(y,x,1),(1,x,y), respectively; the large term is used only when Delta>0. For all nine certified m values the exact computed small and middle odd parts are zero, and the large even part is zero. Thus B_m is their combined even part and G_m is the large odd part, proving (2). The divisions used at endpoints assume the generic interior where these endpoint lengths are positive and E≠0; the polynomial identities and probability extend continuously to the coincident or zero endpoint cases, since right-angle events are null for positive radii. All of these equalities can be independently reproduced from the displayed finite sums.

### 3.2 Global derivative signs from nonnegative coefficients

Write D=(xy)^k. Put b_x=x (B_m)_x-k B_m and r_x=Delta[x(G_m)_x-kG_m]+x²G_m. On Delta<0, the derivative of (2) is b_x/(xD). On Delta>0 it is (b_x+r_x/sqrt Delta)/(xD).

The checker verifies that -b_x/x is an even polynomial in x,y. Replace x² by s, y² by t. For 0<s<=t<=1, substitute s=u,t=u+v,1=u+v+w (homogenize to total degree, so evaluate on u+v+w=1). All coefficients of the resulting homogeneous polynomial are nonnegative, and the pure u monomial has positive coefficient. Thus b_x<0 throughout the positive ordered domain.

For Delta>0, if r_x<0 we already have a negative derivative. Otherwise use sqrt Delta<=x (because y<=1), giving r_x/sqrt Delta<=x r_x/Delta. The checker verifies exact divisibility of r_x by Delta and that
\[
 C=\frac{-b_x-x(r_x/\Delta)}{x}
\]
is an even polynomial. Substitute s=u+w,t=u+v+w,1=2u+v+w, corresponding to u=1-t>=0, v=t-s>=0, w=s+t-1=Delta>0. Homogenized C has all coefficients nonnegative. It contains a positive monomial of form u^i w^j with i>0 and one of form v^i w^j with i>0. Thus it is strictly positive except u=v=0, which is exactly x=y=1. The derivative is negative at all interior x values and P is continuous at the threshold Delta=0. This proves the first monotonicity claim.

On the diagonal x=y use B_d(y)=B_m(y,y), G_d(y)=G_m(y,y), denominator y^(2k) and Delta_d=2y²-1. Define b_y=yB_d'-2kB_d, r_y=Delta_d(yG_d'-2kG_d)+2y²G_d. Apply the same proof since sqrt Delta_d<=y. The checker tests -b_y/y as an even polynomial with t=y², substituting t=u,1=u+w, and tests (-b_y-y(r_y/Delta_d))/y with t=u+w,1=2u+w. The first has a positive pure u monomial; the second has a positive monomial involving u, hence is strictly positive for 0<y<1 when Delta_d>0. This proves diagonal strict decrease.

Exact polynomial monomial counts (nonzero coefficients, all positive), in the order smallest base, smallest radical-bound, diagonal base, diagonal radical-bound, are:

| d | Four counts |
|---:|---|
| 5 | 5,11,2,4 |
| 7 | 12,29,3,7 |
| 9 | 22,55,4,10 |
| 11 | 35,89,5,13 |
| 13 | 51,131,6,16 |
| 15 | 70,181,7,19 |
| 17 | 92,239,8,22 |
| 19 | 117,305,9,25 |
| 21 | 145,379,10,28 |

The script uses SymPy's exact QQ polynomial ring, checks parity, exact divisibility, coefficient signs and the indicated strictness witnesses. It was executed for each m=2,...,10; these nine finite computations certify the whole continuous ordered domain in each dimension. For an admissible zero smallest radius the total is 1/2+Q_d(y), which is at least 1/2, larger than every minimum in the table (by exact comparison of integers). This establishes global uniqueness.

### 3.3 An explicit d=5 independent algebra certificate

To make the smallest nontrivial dimension independently inspectable without running the polynomial-generation code, set
\[
 B_0=-\frac{16x^6-117x^4y^2-9x^4+126x^2y^4+126x^2y^2-105y^6+315y^4-420y^3}{420y^3},
\]
\[
 g_0=-\frac{\Delta^2(20x^4-23x^2y^2-31x^2+20y^4-31y^2+11)}{420x^3y^3}.
\]
Then P_5=B_0+sqrt(Delta_+)g_0 (where the large term is zero below the cutoff); these are the evaluated primitives above. Put s=x²,t=y² and
\[
 P=8s^2-39st-3s+21t^2+21t,\quad
 N=40s^3-24s^2t-48s^2+21st^2-18st-3s-20t^3+51t^2-42t+11.
\]
The derivative is -xP/(35y³) below cutoff, with additional term -Delta^(3/2)N/(140x⁴y³) above. P>0 because P decreases in s<=t and its value at s=t is 18t-10t²>0. If N>=0 the sign is immediate. Otherwise compare squares: 16s^5 P²-Delta³N²>0 away from equality. Its degree-nine homogeneous expansion under s=u+w,t=u+v+w,1=2u+v+w has 39 positive coefficients, explicitly kernel-checked in the attached [Lean certificate](../sims/ConcentricSphereExtrema102.lean). It contains 10816u^9 and 6144vw^8, so it is positive when w>0 and (u,v)≠(0,0). This proves the derivative sign independently of the simpler bound certificate above.

On x=y, the derivative of B_0 is 4(5t-9)/35; the additional derivative above cutoff is -(2t-1)^(3/2)(17t³-15t²-45t+11)/(70 y^7). The analogous squared comparison polynomial is 64t^7(9-5t)^2-(2t-1)^3(17t³-15t²-45t+11)^2. Its homogeneous expansion under t=u+w,1=2u+w has nine positive terms, including 10816u^9, also in the Lean certificate. Therefore the derivative is negative for y<1. Direct evaluation gives 17/70 at equality.

## 4. Validation and open directions

All statements in §§1-2 are analytic proofs. §3 uses exact finite rational polynomial identities for the listed dimensions; it does not depend on sampling. Three algebraic identities (the d=3 factor and two d=5 positive expansions) were independently kernel-checked in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The probabilistic, calculus and finite polynomial-generation bridges are not fully Lean-formalized. The fast numerator construction was separately compared to the angular quadrature on 180 normalized rational triples across m=2,...,10, with maximum discrepancy 2.11e-15. That numerical check is diagnostic only.

The positivity pattern suggests a general all-odd-d theorem, but nine instances do not prove it. Even dimensions d>=4 also remain open in this extremal direction. The all-dimensional exact formula itself is already a complete candidate; do not treat these companion questions as gaps in that formula. No additional original-problem count is claimed.
