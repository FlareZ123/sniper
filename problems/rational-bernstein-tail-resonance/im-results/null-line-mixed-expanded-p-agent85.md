# Enlarged p-range for sharp fractional mixed-width Bernstein estimates

Agent85, 2026-12-12, issue #4265. Author-level analytic result; independent review and external priority pending. No new verified-original count.

## Theorem

Let d>=2 be even, N=(d-1)/2+j>1 with j a nonnegative integer, and let F=sum_(i=1)^n a_i(w_i²+|x-b_i|²)^(-N), with unrestricted centers, widths w_i>0, and complex coefficients. Put kappa=1 if j>=1 and 0 otherwise, b0=kappa+(d-3)/2. Assume 1<p<infinity and 2Np>d. Choose r in [2,infinity], lambda=1-1/r, and suppose
    1/2-1/r + 2d |1/p-1/2| + (1/p-1/2)_+ < b0.          (A)
For s>0, 1/tau=1/p+s/d, eta=[s/d+(1/p-1/2)_+]^-1, c=min(1,lambda eta), and m_l the numbers of widths in the occupied dyadic octaves [2^l,2^(l+1)), we have
    ||F||_B <= C [n^(d-c) sum_l m_l^c]^(s/d)||F||p.       (1)
In particular the sharp unrestricted n^s power holds when s/d+(1/p-1/2)_+<=lambda. Fixed K occupied octaves yield n^s K^((1-c)s/d) for arbitrary s.

Examples: for j>=1 and d>=4 take r=infinity. Then (A) permits the explicit interval
    (4d+2)/(3d-1) < p < 4d/(d+2).
For j=0 and d>=6 take r=infinity; the interval is
    (4d+2)/(3d-3) < p < 4d/(d+4).
Both satisfy 2Np>d. In each interval the sharp s range is 0<s<=d for p>=2, or 0<s<=d(3/2-1/p) for p<2. At b0=1/2 (d=2 or d=4,j=0) use finite r; the condition is 2d|1/p-1/2|+(1/p-1/2)_+<1/r. All conclusions improve the small neighborhood in the eighth checkpoint. We do not assert these intervals are optimal.

Dependencies: [fractional null-line theorem](null-line-fractional-poisson-mixed-agent85.md), blob 3afb262768aa01741603869e347663e930a539ee, for the exact Weyl rationalization and the model-space and geometric lemmas; [vector-valued near-p=2 extension](null-line-mixed-near-p2-agent85.md), blob 6dc1689cc1c85e561c9b10e2d6f5c95d74e98e7d, commit d6b551b02edb6d8765ae2d4c77d354f90586ede5, for the coordinate-log multiplier bounds and general-p synthesis. They remain author-level. The new steps are an arbitrarily high Cayley boundary weight and fractional time-norm multiplier estimates. Source Nielsen arXiv:2612.06542v1, P5.3.1(b).

## 1. High-order Cayley weight retains the depth factor

At fixed dyadic physical scale t, x and omega=+/-e1, let V_t be the proper rational observation from the first dependency, with affine poles strictly in the left half-plane and uniformly bounded integer multiplicities. Set z=t(1+zeta)/(1-zeta). For any fixed positive integer M define
    G_(t,M)(zeta)=(1-zeta)^M V_t(z,x), M_t=||G_(t,M)||_(L^r(circle)).
Write B for the Blaschke product of Cayley zeros a_i of the poles (counting multiplicities), D=deg B, Q(zeta)=prod_i(1-bar a_i zeta). Clearing denominators, G_(t,M) has numerator degree <=D+M. Remove its Taylor polynomial P of degree <=M and set h=(G_(t,M)-P)/zeta^(M+1). The numerator of h is a polynomial of degree <=D-1, so h lies in the finite model space K_B. This remains true if some a_i=0, since the model-space polynomial-degree description counts those zeros in D. By Cauchy's formula each coefficient of P has modulus <=||G_(t,M)||r (normalized circle measure), hence ||h||r<=(M+2)M_t, also at r=infinity.

For integer k>=M+1, the Cayley change of variables in Cauchy's derivative integral gives exactly
    t^k V_t^(k)(t,x)/k! = 2^-k [zeta^k] (1-zeta)^(k-1-M) G_(t,M)(zeta).
The removed P gives no contribution, as its product has degree <=k-1. Thus the remaining coefficient is, up to sign, 2^-k times the pairing of h with (1-zeta)^(k-1-M). The pinned weighted model-space lemma for every r in [2,infinity] gives
    |t^k V_t^(k)(t,x)| <= C_(k,M,r) min(1,S)^lambda min(1,R)^(k-1-M) M_t,     (2)
where S=sum(1-|a_i|²), R=sum|1-a_i|. In particular increasing M does not weaken the crucial power lambda of the depth factor. It merely increases the needed derivative order k.

The Cayley boundary measure is proportional to du/(1+u²) at z=itu, and |1-zeta|=2/(1+u²)^1/2. On I_m=[m,m+1], for finite r the interval weights after taking 2/r powers are O_M((1+|m|)^(-2M-4/r)). Since r>=2, this implies
    M_t <= C_M (sum_m (1+|m|)^(-2M)||V_t(itu,x)||_(L^r(I_m))²)^1/2.    (3)
At infinity the same estimate follows from the supremum. We may choose M as large as needed after the multiplier estimates. This removes the prior restriction on growth in m, without sacrificing the geometric depth budget.

## 2. Fractional time estimates on an arbitrary endpoint p0

Use the exact multiplier (3) of the second dependency: with L=|xi|, H=L+omega.xi, rho=H/L, v=tH,
    m_t=rho^kappa v^(-b0)(1-e^(-ic0 v))^ell,
ell>b0. Dyadically localize v by chi_j(v)=chi(2^-j v), a smooth finite-overlap partition. Let S_(t,j,u) have multiplier chi_j(v)m_t e^(-iuv), and A_j=2^(j(ell-b0)) for j<0, 2^(-j b0) for j>=0. For every fixed 1<p0<infinity the coordinate-log derivatives from the pinned proof and Marcinkiewicz theorem give
    ||(S_(t,j,u)f)_t||_(Lp0_x ell²) <= C A_j (1+2^j)^d (1+|u|)^d||f||p0.
The proof is the finite-sign bound followed by Khintchine, uniform in finite t sets. The u derivative costs an additional C 2^j (since v~2^j); it retains the low-j vanishing. Hence for u,u' in the fixed enlargement I'_m=[m-1,m+2] of I_m, the difference satisfies
    ||((S_(t,j,u)-S_(t,j,u'))f)_t||_(Lp0_x ell²)
      <= C A_j (1+2^j)^d (1+|m|)^d min(1,2^j|u-u'|)||f||p0.       (4)
Use the original bound twice or integrate the derivative between the two times. This is valid for p0 arbitrarily close to 1 or arbitrarily large, with constants allowed to depend on p0.

Let a=min(p0,2). Choose beta0 with max(0,1/a-1/r)<beta0<1. The usual one-dimensional fractional Sobolev embedding W^(beta0,a)(I'_m) into L^r(I_m) (C(I_m) at r=infinity under strict inequality) controls the time norm by the Gagliardo norm, the sum of an L^a norm and the a-th root of
    int_(I'_m x I'_m) |g(u)-g(u')|^a / |u-u'|^(1+a beta0) du du'.
Its constants are translation independent. Since a<=p0 and a<=2, Minkowski moves the u or (u,u') L^a norm outside Lp0_x ell²_t (apply it to the a-th powers). Using (4) and the original signed estimate, and
    int_0^3 min(1,2^j h)^a h^(-1-a beta0) dh <= C (1+2^j)^(a beta0),
we get the improved endpoint estimate
    ||(S_(t,j,u)f)_(t,u in I_m)||_(Lp0_x ell²_t(L^r_u))
       <= C A_j (1+2^j)^(d+beta0)(1+|m|)^d ||f||p0.            (5)
For r=infinity use C(I_m) initially. This replaces the earlier full derivative loss 1 by the fractional time smoothness beta0. At p=2 the direct Plancherel + H^beta2 embedding bound from the second dependency gives, for any beta2>max(0,1/2-1/r) with beta2<1,
    ||(S_(t,j,u)f)_(t,u in I_m)||_(L2_x ell²(L^r))
       <= C A_j (1+2^j)^beta2 ||f||2.                         (6)
Both bounds are for a fixed Banach-valued target ell²_t(L^r(I_m)), or ell²_t(C(I_m)) at infinity, so Bochner complex interpolation applies with no change of the t/u ordering.

## 3. Optimizing p0 and summing the time intervals

For p!=2 choose p0 strictly beyond p on the same side of 2, put theta=|1/p-1/2|/|1/p0-1/2|, and interpolate (5),(6):
    ||(S_(t,j,u)f)_(t,u in I_m)||_(Lp_x ell²(L^r))
       <= C A_j (1+2^j)^[(1-theta) beta2+theta(d+beta0)]
                    (1+|m|)^(d theta)||f||p.                 (7)
As beta2 and beta0 decrease to their respective lower thresholds, the exponent in square brackets approaches
    1/2-1/r + theta d + (1/p-1/2)_+.
Indeed for p>=2 one has a=2, while for p<2 one has a=p0 and theta(1/p0-1/2)=1/p-1/2. Let p0 approach infinity for p>2, or 1 for p<2: theta decreases to 2|1/p-1/2|. The strict condition (A) therefore allows fixed finite p0, beta0 and beta2 such that the exponent in (7) is strictly below b0. For p=2 use (6) directly. The j sum converges on both sides by ell>b0 and that strict bound. As in the pinned proof the exact multiplier integrals converge for actual finite sums F; the uniform bounds for finite t sets extend by Fatou to all dyadic scales. Thus the interval observation costs at most C(1+|m|)^(d theta)||F||p.

Now choose a fixed integer M>d theta+max(1/p,1/2), with theta=0 at p=2. Using (3), Minkowski in L^(p/2) if p>=2 or p/2-subadditivity if p<2 shows
    ||(sum_t M_t²)^1/2||p <= C ||F||p.                         (8)
Specifically the required interval sums are sum (1+|m|)^(-2M+2d theta) or sum (1+|m|)^(-pM+p d theta), respectively, which converge by choice of M. No condition on d theta apart from the strict high-frequency summability in (A) remains.

## 4. Transfer to Bernstein inequality

Apply the exact two-direction annular inversion from the pinned proofs to (2), where k may be arbitrarily large. Put W_t=min(1,S)^lambda min(1,R)^(k-1-M). For q in (1,min(2,p)), q'=q/(q-1), use the same normalized radial kernel smearing Wtilde=(k_t*W_t^q')^(1/q'), Mtilde=(k_t*M_t^q)^(1/q). Then |Delta_t F|<=C sum_omega Wtilde Mtilde, Wtilde<=1, and vector-valued maximal inequality transfers (8) to Mtilde. The geometric lemma from Section 3 of the second dependency is unchanged: choose k so (k-1-M)e>d, and
    sum_t t^-d int Wtilde_t^e <= C n^(d-c_e)sum_l m_l^c_e, c_e=min(1,lambda e).
It uses lambda q'>=1, near anisotropic pole mass O((w/t)log(2t/w)), far rearrangement with softened inverse-square average, and geometric integration over width octaves. Only the power of R changed, and k is chosen after M.

At p>=2 use Holder on space and scale with e=d/s. At p<2 use Holder against the square observation in t with e=eta=tau/(1-tau/2), then spatial Holder. With R0=(1-tau/2)/(1-tau/p)>1, s eta R0=d; the elementary dyadic inequality (sum t^-B v_t)^R0 <= C sum t^(-B R0) v_t for 0<=v_t<=1 (proved in the second dependency) yields exactly e=eta in the geometric budget. This proves (1) including tau<1, with no invalid Ltau convolution Young. The unrestricted co-centered width lower supplies sharpness in the stated region. The remaining general-real-N and high-s unrestricted problems are not solved. In particular this is a sufficient enlarged interval, not a sharp characterization of the p range.

Independent review requested for the high-order Cayley coefficient reduction, fractional-time Bochner mixed-norm inequalities, and the p0 limit (which selects a fixed finite p0 and never requires a uniform endpoint norm). This proof uses standard Sobolev embeddings, Marcinkiewicz, Khintchine, interpolation and vector maximal inequalities; no complete Lean formalization is claimed.
