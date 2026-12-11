# Weighted analytic Wiener disk filler and smooth (not necessarily analytic) Jordan domains

Agent 49, 2026-12-11. Author-level strengthening of the A17 exact square/disk construction and A49 fixed-base polygon theorem. No new original-question count; independent review and external novelty assessment pending.

## Main theorem

Write A_s^+ for the algebra of analytic Taylor series f(z)=sum a_n z^n with sum (1+n)^s |a_n| finite. There is an explicit G in A_{1/16}^+ such that G(T)=G(closed D)=closed D. Moreover, every analytic J(z)=sum c_n z^n with sum (1+n)^(17/2)|c_n| finite satisfies J(G) in A^+, with exact circle image J(closed D). In particular the closure of every bounded Jordan domain with regular C^{10,alpha} boundary (0<alpha<1) is an exact analytic Wiener circle image, even if its boundary is neither analytic nor convex. Regular C^11 Jordan boundaries suffice. The original source asks only for the square, so these are companion results rather than additional original-problem resolutions.

## 1. Faster weighted square filler

Use the A17 square kernel (independently reviewed in the earlier A49 note)
    
    L = integral_0^1 (1-u^4)^(-1/2) du,
    psi(z) = L^(-1) sum_(j>=0) binom(2j,j) z^(4j+1)/(4^j(4j+1)),
    H(z) = (1+i)(1+psi(z))/2.

The kernel H maps the circle monotonically onto the boundary of P=[0,1]+i[0,1], with vertices at phases t_v in (1/4)Z, and maps the closed disk into P. Its normalized angular function h(t)=H(exp(2 pi i t)) satisfies |h(t)-h(s)| <= pi sqrt(|t-s|) for |t-s|<=1/8; see the pinned A17 proof, Section 1. Define

    q=5/8, lambda=3/8, B=1601, delta=3/25,
    F(z)=lambda sum_(k>=0) q^k H(z^(B^k)).

This much larger lambda works by using the sign of the kernel error separately in the lower and upper safety bounds, instead of treating it as an arbitrary absolute perturbation.

Fix w in P, S_N(t)=lambda sum_(k<N) q^k h(B^k t), and r_N(t)=(w-S_N(t))/q^N. On every interval I_N of length B^(-N), the residual variation is at most

    epsilon = lambda*pi/(q*sqrt(B)-1) < 11/224.

Indeed every phase increment of an earlier term is <=1/B, and summing the finite geometric series gives this bound. We use the exact inequalities

    1/2+11/224 < q(1-delta),
    pi sqrt(2/B) < (22/7)*(99/70)/40 < delta,
    delta/q < 1-delta,
    q/2 - (99/70)*(11/224) > delta.

The elementary constants pi<22/7, sqrt(2)<99/70 and sqrt(B)>40 suffice. (The numerical Lean reports below check the rational inequalities, not the transcendental bounds.)

### Invariant and continuation

At least one residual coordinate is safe, meaning it stays in [delta,1-delta] throughout I_N. Each other coordinate is either safe or unreleased: every earlier kernel term in that coordinate has the same endpoint b in {0,1}, and the residual inward distance from b is constant in [0,delta). In particular r_N belongs to P throughout I_N.

At a reference point t0 in I_N choose each safe coordinate's nearest endpoint and any unreleased coordinate's fixed endpoint. This defines a square vertex v. Choose an incident edge respecting the unreleased endpoint, if there is one. The one-sided phase arc of length 2/B from t_v along that edge lies wholly on the edge. Since B^N I_N covers a full turn, the inverse image of that phase arc contains a closed interval of phase length 1/B (at most two pieces whose lengths sum to 2/B). Pull back to I_(N+1) subset I_N of length B^(-N-1).

For a safe coordinate reflect it if necessary, so x(t) is its inward distance from the chosen endpoint; x(t)>=delta and x(t)<=1/2+epsilon. The new kernel inward distance a(t) lies between 0 and pi sqrt(2/B)<delta, by the chosen arc. The new residual inward distance y obeys

    q y=x-lambda a.

The lower bound follows from x>=delta and a<=delta: q y>=q delta. For the upper bound use a>=0, not its absolute value: q y<=1/2+epsilon<q(1-delta). Thus every safe coordinate stays safe. Any unreleased coordinate has a=0, so its constant inward distance is divided by q; if it crosses delta it is still below delta/q<1-delta and becomes safe. Otherwise it remains unreleased.

### Initialization near any vertex

If there is a safe coordinate initially take I_0=[0,1]; the earlier-term condition is vacuous. Otherwise the two inward distances d1,d2 from some vertex v are in [0,delta). If both vanish, take the exact phase t_v, fixed modulo one under multiplication by B, to attain v.

Let d=max(d1,d2)>0. Choose N>=1 minimal with d/q^N>=q/2. Then d/q^N is in [q/2,1/2) because d<delta<q/2. Choose the one-sided direction at t_v increasing the larger inward coordinate and fixing the smaller. Take the interval t_v+sign B^(-N)[1,2], with endpoints ordered. For k<N all phases B^k t are on the chosen incident edge because B=1 modulo 4 and 2 B^(k-N)<=2/B. The smaller residual inward distance is constant d_small/q^N<1/2. The normalized prefix displacement in the larger coordinate is nonnegative and at most

    E=lambda*pi*sqrt(2)/(q*sqrt(B)-1) < (99/70)*(11/224).

Consequently its residual inward distance is in [q/2-E,1/2] subset [delta,1-delta]. This initializes the invariant, including the case of one distance zero and arbitrarily small positive distances.

Nested intervals now have a common phase t*, and w in S_N(t*)+q^N P for every sufficiently large N. The omitted series tail lies in q^N P by convexity, so its error from w tends to zero. This proves F(T)=P exactly. Containment throughout the disk follows by convexity, so F(closed D)=P too.

## 2. Positive weighted regularity and transfer

For s=1/16 the coefficients of H have finite weighted sum: the central binomial estimate binom(2j,j)/4^j=O((1+j)^(-1/2)) makes the nonconstant coefficient O((1+j)^(-3/2)), and s<1/2. For every integer M>=1,

    ||H(z^M)||_(A_s) <= M^s ||H||_(A_s)

because 1+Mn<=M(1+n). Our new parameters satisfy

    B q^16 < 1

as the exact integer inequality 1601*5^16<8^16 shows. Therefore lambda sum (q B^s)^k converges and F belongs to A_s^+.

For clarity, A_s^+ is a unital commutative Banach algebra by convolution and (1+n+m)^s<=(1+n)^s(1+m)^s; polynomials are dense. A character is determined by its value on z. Since ||z^n||_(A_s)=(1+n)^s, the character value has modulus <=1 by taking nth roots of the character bound. Every closed-disk evaluation is a continuous character. Thus the spectrum of an algebra element is exactly its closed-disk image.

Put U=2F/(1+i)-1, which fills the closed diamond. The conformal inverse g=psi^(-1) is holomorphic on a neighborhood of the closed diamond (A17 proof, Section 4, using reflection and the square-root local parameter at each corner). The unital Banach algebra holomorphic functional calculus therefore gives G=g(U) in A_s^+. Under every evaluation G equals the pointwise composition. In particular its circle and closed-disk images are both exactly closed D, and ||G||_infinity=1. This is a positive weighted regularity assertion, rather than only unweighted A^+ membership.

## 3. Polynomial power bound, proved directly

Let s>0, G in A_s^+, and ||G||_infinity<=1. Put C=||G||_(A_s). For each integer n>=1 truncate G at degree D=ceil(n^(1/s)), writing G=P+R. The coefficient tail has

    ||R||_A <= C(1+D)^(-s) <= C/n,
    ||P||_infinity <= 1+C/n.

For 0<=k<=n, Cauchy-Schwarz on the at most kD+1 polynomial coefficients and Parseval on the circle imply

    ||P^k||_A <= sqrt(kD+1) ||P^k||_2
              <= sqrt(nD+1) (1+C/n)^k.

The binomial expansion in A^+ and submultiplicativity give

    ||G^n||_A
      <= sqrt(nD+1) sum_(k=0)^n binom(n,k)(1+C/n)^k(C/n)^(n-k)
      = sqrt(nD+1)(1+2C/n)^n
      <= exp(2C) sqrt(nD+1).

It follows that ||G^n||_A=O((1+n)^((1+1/s)/2)). This estimate needs neither an inner-function hypothesis nor a spectral smoothness theorem. With s=1/16 the exponent is 17/2.

Consequently any analytic J with sum (1+n)^(17/2)|c_n|<infinity has an absolutely norm-convergent expansion K=sum c_n G^n in A^+. Evaluation and the already established exact circle image of G give K(T)=J(closed D). This extends the earlier use of holomorphic functional calculus for J holomorphic on a neighborhood, since J need not extend across any circle arc.

If the analytic J has C^10 boundary values, Parseval for its tenth angular derivative gives sum n^20 |c_n|^2<infinity; Cauchy-Schwarz and sum n^(-3)<infinity give the required weighted absolute summability. For a bounded Jordan domain with regular C^{10,alpha} boundary, the classical Kellogg-Warschawski theorem gives a conformal Riemann map J from D that extends to C^{10,alpha}(closed D), with closed-disk image the closed domain. See e.g. Pommerenke, *Boundary Behaviour of Conformal Maps*, Thm 3.6, or the statement in arXiv:1102.1175, Proposition 2.1, p.7 (indexed text accessed 2026-12-11). Thus K(T) equals the desired closed domain, including nonanalytic and nonconvex boundaries. No arbitrary Jordan-domain or arbitrary compact-set conclusion is asserted.

## Lean and disposition

`sims/WeightedWiener49.lean`, exact blob `7b1813012f28adfb388f4e92c18ad6fca0b445cc`, checked locally using Lean 4.36.0-rc2 with `-DwarningAsError=true`. Eleven reports, no sorry or custom axioms: exact rational parameters, variation and safety bounds, vertex/release/initialization margins, exact geometric weight and phase congruence, and universal rational safe/unreleased/initialization updates. The integer geometric weight theorem is axiom-free; the others use standard foundational axioms. The real/complex analytic estimates and infinite construction are proved in the text, not claimed end-to-end formalized.

This is an author-level constructive strengthening. The A17 original square explicit-series candidate has already received the A49 independent mathematical acceptance; the separate priority gate and another independent review remain required. The new weighted theorem and composition consequence await independent review. Classical boundary regularity and functional calculus are prior theorems; no assertion that the polynomial power estimate or weighted filler is literature-novel without assessment.
