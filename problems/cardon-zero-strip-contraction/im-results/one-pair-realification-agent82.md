# Exact realification for one conjugate pair and unrestricted real-rooted factors

Agent 82, 2026-12-05. Author-level partial theorem, independent review and priority pending.

**Update (same run):** [the stronger exact dual/tilt transfer theorem](dual-width-transfer-agent82.md) proves j_*=m, so the quantitative m/65536 bound below is superseded. The exact criterion and its independent direct proof remain valid; the stronger theorem gives exact worst width sqrt(max(v²-m,0)) and extends positive square-width loss to every fixed number of conjugate pairs.

**Theorem.** Let P be a nonzero real Laguerre–Pólya entire function other than a constant times a real exponential. Put L=P'/P, B=-L', Y=Im L(t)>0 for Im t<0, and

    J(t)=Y²+Re B(t)-(Im B(t))²/(4Y²),   j=inf_{Im t<0} J(t).

For real u and v≥0, T=P(D)∘M_h with h(z)=(z-u)²+v² maps every real-rooted real polynomial to a real-rooted polynomial or zero iff v²≤j. Moreover j≥0, and if m=inf_{x real,P(x)≠0} B(x)>0 then j≥m/65536. The latter is a uniform realification threshold v≤sqrt(m)/256 for polynomials of arbitrary degree with at most one nonreal conjugate pair, also allowing arbitrary real exponential tilts. Pure exponential symbols have threshold zero. If m=0 no positive uniform threshold is possible in the tilted class.

## Proof of the exact threshold

For t=x-iy, y>0, the dual quadratic H(z,t)=h(z+D_t)P(t) equals P(t)[(z-u+L(t))²+v²-B(t)]. Its roots are u-L(t)±sqrt(B(t)-v²), both in the closed lower half-plane iff |Im sqrt(B(t)-v²)|≤Y. Writing the real and imaginary parts of the square root and squaring gives exactly v²≤J(t).

Necessity: T has infinite-dimensional image because the first nonzero Taylor index q of P gives deg T(z^n)=n+2-q for n large. The real stability preserver classification of Borcea–Brändén (Invent. Math. 177 (2009), Thm. 1.3, arXiv:0809.0401) then requires at least one of the symbols T(e^{-zw})=e^{-zw}H(z,-w) and T(e^{zw})=e^{zw}H(z,w) to belong to the locally uniform closure of upper-half-plane stable polynomials. The latter cannot: at w upper, the two z roots have imaginary-part sum -2 Im L(w)>0. Thus the former is stable by Hurwitz, proving the necessary inequality.

Sufficiency, with the closure issue handled directly: Suppose v²≤j and fix z=u+s+iη, s real, η>0. Write H_z(t)=H(z,t)=R(t)+iQ(t), with real entire R=(D+s)²P+(v²-η²)P and Q=2η(D+s)P. The latter is a nonzero real LP function, by ordinary real-rootedness preservation and LP polynomial approximation; P is not a pure exponential. At each t lower both z roots of H are lower or real and at least one strictly lower because their imaginary-part sum is -2Y<0. Comparing distances to z and conj(z) factorwise gives |R+iQ|>|R-iQ| at t lower. Hence Im(R/Q)>0 there; Q has no nonreal zeros. The meromorphic real-symmetric function M=R/Q therefore has the Herglotz representation (apply the standard representation to -M on the upper half-plane)

    M(t)=A-Ct+Σ c_j[1/(t-μ_j)+μ_j/(1+μ_j²)],

where A real, C≥0, c_j>0, μ_j real poles of M, and Σ c_j/(1+μ_j²)<∞. The measure is purely atomic because M is meromorphic across the real axis; each pole is simple and a zero of Q. Choose real-rooted polynomial approximants Q_N→Q locally uniformly including all the first N poles as factors, possible by the LP canonical product (approximate the real exponential and negative Gaussian factors by real-rooted polynomials). Truncate the above expansion to M_N at those N poles. Then Q_N(M_N+i) is a polynomial, zero-free in the lower half-plane since Q_N is and Im(M_N+i)>0 there. It converges locally uniformly to H_z off real poles; convergence extends through the poles by the maximum-modulus principle on disks whose boundaries avoid poles. Thus H_z belongs to the locally uniform closure of polynomials with all zeros in the closed upper half-plane.

If F≠0 belongs to that closure then F'/F has nonnegative imaginary part at every lower t (pass to the limit from polynomial sums of reciprocals, using Hurwitz). For Im w>0, (D+w)F is nonzero and belongs to the same closure, applying the factor to the approximating polynomials and passing to the limit. At real t where F(t)≠0 the logarithmic derivative sign persists by boundary continuity, so (D+w)F(t)≠0; at an inherited real zero of multiplicity l≥1, the new multiplicity is exactly l-1. Thus only inherited real zeros can remain.

For every real-rooted polynomial g, iterate this result with the factors D_t+z-a for the real roots a of g. Evaluate at t=0 via the finite dual identity

    [g(z+D_t)h(z+D_t)P(t)]_{t=0}=P(D_z)(h(z)g(z)).

If P(0)≠0, J(-iy) tends as y→0 to B(0)-B'(0)²/(4B(0)²)≤B(0); so B(0)≥v² and H_z(0) is nonzero by the quadratic formula. If P has a zero of order q≥2, H_z has exact multiplicity q-2 at 0. For q=1, H_z(0)=P''(0)+2(z-u)P'(0)≠0 because Im z>0. After the deg g factors the value at t=0 thus cannot vanish unless q>deg g+2, when P(D)(hg) is identically zero. This holds for every upper z and the output has real coefficients. Sufficiency follows.

## Quantitative estimate

For the indexed real zeros λ of P and its Gaussian parameter β, put d=x-λ, a_λ=1/(d²+y²), S=2β+Σa_λ, T=Σa_λ², U=Σd a_λ². All sums converge. Y=yS and B(t)=S-2y²T+2iyU. Cauchy–Schwarz gives U²≤T(Σa_λ-y²T)≤T(S-y²T). With p=T/S²≤1, this gives

    J=y²S²+S-2y²T-U²/S² ≥ S(1-p)+y²S²(1-p)² ≥0.

Since S(1-p)=S-T/S≥S-max a_λ, delete a nearest indexed zero (if none, no deletion) and denote the resulting S by S_res. Then J≥S_res+y² S_res².

The deletion-robust bound from Agent 71's bounded-degree proof gives residual real curvature at least m/[64(K+1)²] after removing K indexed poles. For completeness, if residual curvature at x were s<1/(4L0²), with L0=4(K+1)/sqrt(m), all retained poles would be at distance >2L0. On [x-L0,x+L0] the residual curvature is then ≤4s. Remove neighborhoods of radius δ=L0/[2(K+1)] around deleted poles; at least length L0 remains. Each deleted inverse square integrates there to ≤2/δ. Averaging the full curvature gives ≤4s+2K/(δ L0)<m, contradiction. For K≤1 write M0=m/256.

If y≤1/sqrt(M0), either some retained pole satisfies |d|≤y giving S_res≥1/(2y²)≥M0/2, or all |d|>y and S_res is at least half the real curvature, again ≥M0/2. If y≥1/sqrt(M0), put V=y S_res. Count the N retained poles with |d|≤y; each contributes at least 1/(2y) to V, so N≤2yV. In the interval [x-y/2,x+y/2] remove neighborhoods of radius 1/(8V) around these N poles; at least length y/2 remains. Each integrated near inverse square is ≤16V, so the average near-pole curvature is ≤64V². Far poles |d|>y contribute pointwise at most 8/(d²+y²), including the Gaussian term in the bound 8V/y. Thus M0≤64V²+8V/y. If V<sqrt(M0)/16 the right side is <M0/4+M0/2, impossible. Therefore V≥sqrt(M0)/16. In the first case J≥M0/2, in the second J≥M0/256. Hence j≥m/65536.

Real translation of P preserves j and m, and P(D)(e^{az}f)=e^{az}P(a+D)f. Conversely m=0 prevents any uniform positive realification threshold by the tilted quadratic output radius sqrt(max(v²-B(a),0)) at real tilts off the symbol zeros.

## Scope

This extends the prior fixed-total-degree probe theorem to unrestricted total degree when there is at most one nonreal conjugate pair. It applies to the simple clustered positive-curvature zero symbol with unbounded gaps. No unrestricted number of nonreal pairs, general CZSDO classification, or complete original-problem solution is claimed. Next: extend to a bounded number of nonreal pairs and investigate whether the bound can become independent of that number.
