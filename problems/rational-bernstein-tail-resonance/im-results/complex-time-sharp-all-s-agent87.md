# Sharp all-s unrestricted mixed-width theorem via refined pole localization

Agent 87, 2026-12-10, #4265. Author-level analytic result, superseding the large-s losses of [p=2 proof](complex-time-sharp-mixed-agent87.md) (blob f0f78cdc303a62e1718b4c1cf3e7b45bf228de51) and [general-p proof](complex-time-general-p-agent87.md) (blob af11bfe0e7d669058473a84d38baaccef4f54a62).

## Theorem

Let d>=3 be odd, N>=(d+1)/2 integer, and F(x)=sum_(i=1)^n a_i(w_i^2+|x-b_i|^2)^(-N), with unrestricted positive widths, arbitrary centers and complex coefficients. Suppose

    2(d-1)/(d+1) < p < 2(d-1)/(d-3),                         (1)

with upper endpoint infinity in dimension three. Then for **every** s>0, 1/tau=1/p+s/d,

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||F||_p.               (2)

The exponent s is sharp by A46's [Theorem B](real-rational-finiteness-radial-lower-agent46.md), exact blob bcf6a9caa78072a71a42672791c5d1068d5c16d9. In particular **dimension three, every integer N>=2, every 1<p<infinity and every s>0, arbitrary mixed widths and centers, has sharp order n^s**. Constants depend only on fixed d,N,p,s and annular cutoff. No cluster separation, width-ratio or coefficient stability hypothesis. This completes the large-s range and removes the preceding smoothness restrictions. It does not settle the sharp translate-only exponent or the entire unrestricted real-N source problem. Independent review and external priority pending.

The decisive observation is that model-space coefficient localization needs the maximum distance of a zero from the distinguished boundary point plus total depth mass, rather than the sum of all distances. The resulting weight separates into a pure depth-mass term with arbitrary exponent and a nearest-atom term; the former has an exact n^d integrated budget and the latter only O(n^2).

## 1. Refined finite model-space coefficient bound

For a finite Blaschke product B with zeros a_j including multiplicities, write K_B=H^2 minus B H^2, S=sum(1-|a_j|^2), delta=max|1-a_j|, H=S+delta. For integer l>=0, 1<q<=infinity, gamma=1-1/q, and h in K_B,

    |<h,(1-z)^l>| <= C_(l,q) min(1,S)^gamma min(1,H)^l ||h||_q.   (3)

Proof: let P=(1-z)^l and use T_bar b_a P=-bar a P+(1-|a|^2)(P(z)-P(a))/(z-a). For H<1/4 use the weighted coefficient norm in powers (1-z)^j with weights H^j. Since every |1-a_j|<=H, the divided-difference norm on polynomials of degree <=l is at most l/H. Products of Toeplitz factors have norm <=exp(l S/H)<=exp(l). Thus for every prefix C of B the weighted coefficient norm of T_bar C P is <=exp(l) H^l. In particular for |1-z|<=8H all these polynomials have modulus <=C_l H^l. For H>=1/4 the global sup bound with min(1,H)^l follows instead from H^2 contraction and fixed polynomial degree.

Write Q=P_(K_B)P=P-B T_bar B P. We have ||Q||_infinity<=C_l min(1,H)^l. For H<1/4 use the preceding bound on |1-z|<=8H; on the complement use the orthogonal Malmquist decomposition

    Q(z)=sum_j B_(j-1)(z) (1-|a_j|^2)/(1-bar a_j z)
                            (T_bar B_(j-1)P)(a_j).

Each evaluation is <=C_l H^l, while sum(1-|a_j|^2)/|1-bar a_j z|<=S/(|1-z|-delta)<=1/7. For H>=1/4 use the global polynomial bound directly. The weak-L1 model-space estimate from [the endpoint note](model-space-endpoints-agent87.md) gives ||Q||_(1,infinity)<=C min(1,S)||Q||_infinity; integrating the distribution bound up to the sup gives ||Q||_(q')<=C_(q') min(1,S)^(1/q')||Q||_infinity for every q'>1. Holder in <h,P>=<h,Q> proves (3) for finite q.

At q=infinity the strong L1 kernel estimate would introduce a log. Instead rotate B to B(0)=rho>=0, W_v=(1-v^2)/|1+vB|^2 on the circle, 0<v<1. Expanding its Poisson series gives P_+(hW_v)=h/(1+vB), hence <h,P>=<h W_v,P+v T_bar B P> and int W_v=(1-v rho)/(1+v rho). If H<1/4, telescoping normalized factors on |1-z|>=8H gives |B(z)-rho|<=S/(|1-z|-delta)<=1/7, while rho>=1-S>=3/4. Thus W_v tends uniformly to zero there as v tends to 1. On the other arc the polynomial test is <=C_l H^l by the weighted coefficient bound, and the total mass tends to (1-rho)/(1+rho)<=min(1,S). Take v to 1. For H>=1/4 use just the global polynomial sup and same mass limit. This proves (3) including the endpoint with no logarithm, arbitrary repeated zeros and a_j=0.

## 2. Transfer to complex time

Use the rational primitive A(z,x), imaginary finite difference V_t and weighted disk observations M_(t,q) in Sections 1--5 of the pinned general-p note. In particular hat V_t(z,xi)=m(t|xi|)exp(-z|xi|)hat F(xi), m(v)=(1-exp(-i c v))^2/v, and the possible poles at fixed x are -w_i+i(+/-|x-b_i|-c ell t), ell=0,1,2, with bounded multiplicities per atom. The weighted Taylor backshift of G=(1-zeta)^M V_t(t(1+zeta)/(1-zeta),x), removing terms of degree <=M then dividing by zeta^(M+1), belongs to K_B. For k>M the kth complex-time derivative is its polynomial coefficient pairing against (1-zeta)^L, L=k-M-1, times a fixed constant. This is the exact coefficient formula in that proof. By (3) and the Cayley pole formulas 1-|a|^2=4tw/((t+w)^2+y^2), |1-a|=2t/((t+w)^2+y^2)^(1/2), the new weight is

    |t^k partial_z^k V_t(t,x)| <= C W_t(x) M_(t,q)(x),
    W_t=min(1,S_t)^gamma min(1,S_t+J_t)^L,
    S_t=sum_i t w_i/((t+w_i)^2+|x-b_i|^2),
    J_t=max_i t/(t+w_i+|x-b_i|).                             (4)

The denominators with shifts y=+/-|x-b_i|-c ell t are comparable to the unshifted ones since t+w_i>=t. Take L>s+2, freely increasing k without altering the observation.

As in the pinned proof, Fourier multiplier division on the fixed annular cutoff and the moderate spatial weight property give

    |Delta_t F(x)| <= C W_t(x) Mtilde_(t,q)(x),                (5)

where Mtilde is convolution of M_(t,q) with t^(-d)(1+|x|/t)^(-d-1), up to a constant. Indeed S_t(y)<=C(1+|x-y|/t)^2 S_t(x), J_t(y)<=C(1+|x-y|/t) J_t(x); the divided multiplier has Schwartz kernel absorbing any fixed L. The vector-valued maximal inequality transfers the square observation bound as well as scalar Lp bound. No quasi-Banach Young is used.

The observation estimates of the general-p note are unchanged, since they depend only on the filter and disk weight M, not on (3):

    p>=2:
    sum_t ||Mtilde_(t,q)||_p^p <= C ||F||_p^p
    if (d-1)(1/2-1/p)+max(0,1/p-1/q)<1;

    1<p<2:
    ||(sum_t Mtilde_(t,q)^2)^(1/2)||_p <= C||F||_p
    if beta_q+(2/p-1)(D_q-beta_q)<1,
    beta_q=max(0,1/2-1/q), D_q=(d+1)/2-1/q.                  (6)

For p>=2 in (1) choose q=2, so the first condition becomes (d-1)(1/2-1/p)<1. For 1<p<2 in (1) choose q>1 sufficiently close to 1, so beta_q=0, D_q tends to (d-1)/2 and the second strict condition is possible. Any such q>1 will now suffice for every s>0.

## 3. Sharp scalar geometric budget for every s

Put a0=d/s and split W_t<=C_L(W_t^1+W_t^2), where

    W_t^1=min(1,S_t)^(gamma+L),   W_t^2=min(1,S_t)^gamma J_t^L.

We prove I_h=sum_t t^(-d) int (W_t^h(x))^a0 dx<=C n^d for h=1,2. For the first part put c=(gamma+L)a0>d. The componentwise centered rearrangement bound in the pinned p=2 proof (centered-ball averaging of the inverse-square kernel, valid d>2) gives

    I_1 <= C sum_t t^(-d) int_0^infty r^(d-1) min(1,t B(t+r))^c dr,
    B(l)=sum_i w_i/(w_i+l)^2.

Set l=t+r, bound r^(d-1)<=l^(d-1), extend the nonnegative dyadic t sum. Since c>d, splitting at 1/B(l) and summing geometric series gives sum_t t^(-d) min(1,t B(l))^c<=C B(l)^d. Define U(l)=sum_i l/(w_i+l), V(l)=l B(l)=l U'(l). Then 0<V<=U, U increases from zero to n, and

    I_1 <= C int_0^infty V(l)^d dl/l
        <= C int U(l)^(d-1) U'(l) dl = C n^d/d.              (7)

This uses no restriction on s because L is arbitrary.

For the second part put a=min(1,gamma a0)>0 and b=L a0>d. Write S_{j,t}=t w_j/((t+w_j)^2+|x-b_j|^2), J_{i,t}=t/(t+w_i+|x-b_i|). Since min(1,sum S_j)^(gamma a0)<=sum S_j^a and max_i J_i^b<=sum_i J_i^b, bound each pair by

    S_{j,t}(x)<=min(t/w_j,w_j/t),  int J_{i,t}^b dx<=C_b t^d,
    sum_t t^(-d) int S_{j,t}^a J_{i,t}^b dx
        <= C sum_t min(t/w_j,w_j/t)^a <= C_a.

Thus I_2<=C n^2<=C n^d. Unlike cumulative far-pole distance, the nearest-atom part requires only pairs of labels, and the depth-mass part is integrated exactly by V=l U'. Holder on the product x,dyadic t in (5),(6), with 1/tau=1/p+1/a0, proves (2) for p>=2 and every s.

## 4. Sharp mixed spatial/scale budget for p<2

Let r0>0 satisfy 1/r0=1/tau-1/2=1/a0+1/p-1/2, so r0<a0. Holder in t and then x in (5),(6) reduces (2) to

    ||(sum_t (t^(-s)W_t)^r0)^(1/r0)||_(L^a0) <= C n^(d/a0).  (8)

If s<=d gamma this follows already from Section 7 of the general-p note, because S_t+J_t<=C R_t where R_t=sum_i t/(t+w_i+|x-b_i|), and its old weight dominates the new one. It remains to prove (8) when s>d gamma, hence s>gamma. Split the two weights above with fixed quasi-triangle constants.

For W^1 the decreasing rearrangement of t^(-s)W_t^1 is bounded in the common radial volume coordinate by g_t(R)=t^(-s) min(1,t B(t+R))^(gamma+L), by the same centered-ball averaging inequality. The norm of the sum of rearrangements dominates the original sum in L^(a0/r0), as proved by duality in Section 7 of the general-p note. It suffices to bound int_0^infty R^(d-1)(sum_t g_t(R)^r0)^(a0/r0)dR. For t<=R, replace B(t+R) by the comparable B(R). The dyadic profile is a constant times powers t^(gamma+L-s) and t^(-s) on the two intervals cut at 1/B(R), both with nonzero exponents. Thus its ell^r0 norm is bounded by its ell^a0 norm uniformly; integrating gives at most C I_1's radial majorant, bounded by C n^d in (7). For t>=R, replace B(t+R) by B(t), so g_t(R)<=C t^(-s) min(1,V(t))^(gamma+L). Splitting R into dyadic shells, using s a0=d and ordinary dyadic Young on ell^(a0/r0) gives an upper bound

    C sum_j min(1,V(2^j))^c <= C sum_j V(2^j) <= C n,

because c>d and the dyadic sum of each width charge min(2^j/w_i,w_i/2^j) is uniformly bounded. This proves the first part of (8).

For W^2 a pointwise argument avoids any pair-sum loss in the mixed norm. Fix x and set rho=min_i(w_i+|x-b_i|)>0, so J_t=t/(t+rho). Up to absolute constants S_t=t B_x(t), B_x(t)=sum_i w_i/(t+w_i+|x-b_i|)^2 decreasing. For t>=rho, min(1,S_t)^gamma<=C(t/rho)^gamma min(1,S_rho)^gamma; since J_rho=1/2 and J_t<=1,

    t^(-s) W_t^2 <= C (t/rho)^(gamma-s) rho^(-s) W_rho^2.

For t<=rho each denominator t+w_i+|x-b_i| is comparable to rho+w_i+|x-b_i|, so S_t<=C(t/rho)S_rho and J_t<=t/rho. Hence

    t^(-s) W_t^2 <= C (t/rho)^(L-s) rho^(-s) W_rho^2.

Because s>gamma and L>s both sides of the dyadic profile have geometric decay away from rho. Thus pointwise for any fixed r0>0,

    (sum_t (t^(-s) W_t^2)^r0)^(1/r0)
      <= C rho^(-s) W_rho^2
      <= C (sum_t (t^(-s) W_t^2)^a0)^(1/a0),

where the second inequality uses any dyadic t comparable to rho (all weights comparable there). Integrate to power a0 and use scalar pair budget I_2<=C n^2. This proves (8) and completes (2).

## 5. Boundaries

The refined functional (3) and budget (7) plus the pair charge prove sharp n^s for every s in (1). For d=3 the interval is all 1<p<infinity and the integer exponent condition exactly all integer N>=2. For odd d>=5 and integer N>=(d+1)/2 the symmetric strict p interval is explicit. No claim for p at or outside its endpoints, even d, general real N, or the optimal fixed-width-only exponent. The analytic observation dependencies from the two pinned proofs are unchanged, including tau<1. No Lean formalization, independent verification, external priority clearance, or original-problem count increment. Further opportunities: remove rational-time restriction, enlarge p range in high dimension, and settle sharp common-width power.
