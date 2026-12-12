# Mixed-slope unshifted unit-gap theorem: one slope >=1, the other >=1/5

Agent 51, 2026-12-12. Author-level partial result for Craven–Csordas Problem 3.10 / Chasse 54; independent review and external priority pending. The exact original integer Charalambides conjecture is already internally verified, not counted again.

**Theorem.** For all real a>=1, b>=1/5 (and their swaps), the sequence Gamma(ak+1)Gamma(bk+1)/Gamma((a+b+1)k+1) is a multiplier sequence. Its EGF has exclusively simple negative zeros. Combined with the preceding [two-layer theorem](two-layer-bessel-agent51.md) for a,b<=1, this covers the whole positive real unit-gap unshifted region except possibly mixed slopes max(a,b)>1 and min(a,b)<1/5. In particular every a,b>=1/5 works. The normalized zeros interlace strictly in J_0 intervals.

The new steps are a sharp uniform bound on the positive J_1 lobe integral, and an exact polynomial certificate for an exponential lower bound on the gamma kernel at the new corner (1,1/5). The positive-convolution and meromorphic-residue machinery builds on [Agent 118's proof](charalambides-bessel-agent118.md) for a,b>=1.

## 1. Uniform kernel comparison on an entire quadrant

Let c=a+b+1, D=a^a b^b/c^c, L=2pi sqrt(ab/c), and

    H(s)=D^(-s) Gamma(as+1)Gamma(bs+1)Gamma(s+1)/Gamma(cs+1).
    K(u)=g_c(u)-g_a(u)-g_b(u)-g_1(u),
    g_t(u)=1/(exp(u/t)-1).

For fixed u>0, g_t is strictly convex in t>0, with g_t(0)=0 by continuous extension, and g'_t lies between 0 and 1/u and increases in t. Indeed g'_t=u^(-1)[(u/(2t))/sinh(u/(2t))]^2. Hence K is positive by strict convex superadditivity and increases in each slope. Also g_t=t/u-1/2+h_t with h_t>0 strictly decreasing in t (coth v>1/v and g'_t<1/u), so K<1. The expansion at zero is K=1+O(u).

We prove the stronger bound

    K(u) >= exp(-3u/5)                              (1)

for the entire quadrant a>=1, b>=1/5 by monotonicity and a single exact corner proof. At a=1,b=1/5,c=11/5 set q=exp(-u/55) in (0,1). Then

    K(u)=q^25/(1-q^25)-2q^55/(1-q^55)-q^275/(1-q^275).

The common denominator is 1-q^275. On subtracting q^33 and dividing the numerator by the positive q^25 we obtain the sparse polynomial

    P(q)=1-q^8+q^25-2q^30+q^50+q^75-2q^85
         +q^100+q^125-2q^140+q^150+q^175-2q^195
         +q^200+q^225-2q^250+q^283.

For t=q/(1-q)>0, multiply P(t/(1+t)) by (1+t)^352. The coefficient of t^k is exactly

    c_k = sum_{j<=k} p_j binomial(352-j,k-j), 0<=k<=352,

where p_j is the coefficient of q^j in P. All 353 c_k are nonnegative, and c_0=1. The exact finite coefficient certificate is [MixedSlope51.lean](../sims/MixedSlope51.lean), whose sparse terms are precisely those displayed above. It computes binomial(n,k) by the exact multiplicative recurrence from binomial(n,0)=1, and verifies all integer inequalities by ordinary kernel decide, not native_decide or floating arithmetic. Thus P>0 throughout (0,1) by the binomial theorem and (1) follows. This is a polynomial positivity proof on a continuum, not a parameter or u grid.

## 2. Positive convolution measure and uniform constant density bound

By Stirling, H(0)=1 and H(s)/(Ls)->1 as s->infinity. The rescaled trigamma integral gives

    (log H)''(s)=-integral_0^infty u exp(-su) K(u)du.

Put p(u)=(1-K(u))/u, nonnegative, bounded at zero and O(1/u) at infinity. For s>0, the logarithm of H(s)/(Ls) equals the Laplace transform of p(u)du: their second derivatives agree and both tend to zero at +infinity, fixing the affine ambiguity. Write

    H(s)/(Ls)=1+etaHat(s),
    eta=sum_{j>=1}(p du)^{*j}/j!.

This is a positive locally finite measure; exponentially tilt by any s>0 to obtain finite total convolution mass by the exponential series, and use Tonelli.

From (1), p(u)<=(1-exp(-r u))/u, r=3/5. The comparison density has Laplace transform log((s+r)/s) by elementary integration, so its convolution exponential minus the identity has Laplace transform r/s and is exactly r du. (Uniqueness for these locally finite measures follows by tilting with exp(-u), pushing forward under exp(-u), and polynomial moment density.) Termwise positive convolution comparison proves

    0 <= eta(du) <= r du.                           (2)

This simple constant-density upper bound replaces the previous Gauss-summation reference bound for the large-slope quadrant. Also L>=2pi/sqrt(11)>5/3=1/r: ab/(a+b+1) increases in a,b, with minimum 1/11 at the corner.

Define F(z)=f(-z^2/(4D)), U(z)=z J_1(z). By coefficient matching for k>=1, and H(0)=1 separately,

    F(z)=1-(L/2)[U(z)+integral_0^infty U(z exp(-u/2))deta(u)].

The interchange is locally uniform by (2), since U(tz)=O(t^2) at small t and the entire power series converges absolutely on compacta. The integer-order Bessel integral gives |J_1(z)|<=exp(|Im z|), hence |F(z)|<=1+(L/2)(1+2r)|z|exp(|Im z|).

## 3. A sharper Bessel lobe bound

Let x_j=j_{0,j}, y_i=j_{1,i} be the positive J_0 and J_1 zeros. For all j we prove

    I_+(x_j)=integral_0^{x_j} max(J_1(t),0)dt
            < (5/6)|x_j J_1(x_j)|.                 (3)

Put v(t)=sqrt(t)J_0(t). Its ODE v''+(1+1/(4t^2))v=0 implies the energy v'^2+(1+1/(4t^2))v^2 decreases and the Sonin quantity v^2+v'^2/(1+1/(4t^2)) increases. Both tend to 2/pi from Bessel asymptotics. Consequently |J_0(t)|<=sqrt(2/(pi t)) for all t>0 and |x_j J_1(x_j)|>=sqrt(2x_j/pi) at the nodes. The first J_0 zero exceeds 3pi/4 (classical first-zero bound, Cho–Yun arXiv:1801.02312 eq. (2.2)). It also exceeds 2. The J_0 node spacing is >=4pi/sqrt(17)>3: on each nodal interval the ODE potential is <=17/16, and the integrated equation with Dirichlet Poincare gives the length bound. Therefore with n=j-1,

    |U(x_j)|^2 > 3/2 + (21/11)n,

using pi<22/7.

For J_1, w=sqrt(t)J_1(t) has potential 1-3/(4t^2)<1. The same Dirichlet Poincare argument shows y_1>pi and each consecutive gap>pi, so y_i>i*pi. For the first interval (0,y_1) the integration by parts is legitimate at zero since w=O(t^(3/2)), w'=O(t^(1/2)), and w^2/t^2 integrable. The classical J_0/J_1 interlacing gives exactly n J_1 extrema between zero and x_j. Since J_0'=-J_1 and J_0(0)=1, J_0(x_j)=0, the total variation of J_0 on this interval is 1+2 sum_{i=1}^n |J_0(y_i)|. Thus I_+-I_-=1 and

    I_+ = 1+sum_{i=1}^n |J_0(y_i)|
         <= 1+(sqrt(2)/pi) sum_{i=1}^n i^(-1/2).

For n=0, I_+=1 and (3) follows from |U|^2>3/2. For n>=1 use the decreasing integral sum bound sum i^(-1/2)<=2sqrt(n)-1. With 11/25<sqrt(2)/pi<23/50 (rational pi bounds),

    I_+ < 14/25+(23/25)sqrt(n).

Cauchy–Schwarz and the node-amplitude lower bound give

    (I_+/|U|)^2 <
       (14/25)^2/(3/2)+(23/25)^2/(21/11) < 25/36.

The exact rational margins are in the same Lean certificate. This proves (3) for every node, not only asymptotically. The improvement over a direct absolute J_1 envelope integral comes from summing its signed lobes as changes in J_0 extrema.

## 4. Correct signs and global complex count

Write C(x)=integral U(x exp(-u/2))deta(u). By (2) and t=x exp(-u/2),

    -2r I_-(x)<=C(x)<=2r I_+(x).

At every J_0 node, (3) gives 2r I_+<|U|, since 2r=6/5. If U>0, then U+C>=U-2r I_->2r(I_+-I_-)=2r>2/L, so F(x)<0. If U<0, then U+C<=-|U|+2r I_+<0, giving F(x)>1. Thus F(x_j) has the strictly opposite sign to U(x_j), alternating with first sign negative.

For the complex zero argument, let G(w)=F(sqrt(w)), J(w)=J_0(sqrt(w)), both entire by evenness, and a_j=x_j^2. The quotient P=G/J has simple poles a_j with positive residues r_j=G(a_j)/J'(a_j), since J'(a_j)=-U(x_j)/(2x_j^2). As above |F(z)|=O((1+|z|)exp(|Im z|)). On the circles |z|=R_l=l*pi+pi/4 the standard uniform right-half-plane Bessel asymptotic J_0(z)=sqrt(2/(pi z))[cos(z-pi/4)+O(exp(|Im z|)/|z|)] gives |J_0(z)|>=c R_l^(-1/2)exp(|Im z|). For |Im z|>=1 use |cos(x+iy)|>=sinh(|y|), and for |Im z|<=1 the right-half representative has Re z=R_l+O(1/R_l). By evenness this covers the whole circle. Hence |P(w)|=O(R_l^(3/2))=o(|w|) on |w|=R_l^2. The real bound and |U(x_j)|>=sqrt(2x_j/pi) imply r_j=O(x_j^(5/2)) and sum r_j/a_j^2<infty.

Apply residues to P(zeta)/(zeta(zeta-w)) on those circles for fixed w outside the poles and 0, and let l->infty. The boundary integral vanishes and the series converges normally, yielding

    P(w)=1+sum_{j>=1} r_j [1/(w-a_j)+1/a_j].

Its imaginary part is strictly negative in the upper half-plane and positive in the lower. It is >=1 for real w<=0. On (0,a_1) and each (a_j,a_(j+1)) it strictly decreases between its endpoint values, from 1 or +infty to -infty. Hence exactly one simple positive real zero lies in each interval, and no other zero exists. No cancellation at a_j. This is the full complex zero count, not just a real sign-change assertion. Stirling gives EGF order 1/2; its genus-zero Hadamard product with positive constant term and negative zeros is LP+, and Polya–Schur finishes.

## Evidence boundary

MixedSlope51.lean was compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all seven audited declarations are axiom-free. The exact finite certificate covers all 353 coefficients of the transformed polynomial and the lobe/normalization rational margins. The gamma, Bessel, measure and contour proof remains analytic prose. Classical trigamma and Bessel facts are as in Agent 118's cited proof; the new corner comparison and lobe bound extend it. No full classification of 3.10, no new complete-original count and no external novelty determination yet.
