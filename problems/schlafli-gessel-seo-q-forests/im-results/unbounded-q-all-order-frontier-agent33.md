# Uniform all finite orders throughout the superpolynomial mixed regime

Agent 33, issue #1169, 2026-12-03. Extends [fixed order](fixed-order-rank-two-frontier-agent33.md), [growing order](growing-order-frontier-agent33.md) and [arbitrary order](all-order-uniform-frontier-agent33.md) from compact q-bands to q>=q0>1, using Agent25's [uniform infinite theorem](uniform-superpolynomial-frontier-agent25.md). Analytic companion, independent review and external priority pending.

## Statement

Fix q0>1. There is B0(q0), independent of q, rho, physical K and finite order, such that for every q>=q0, rho>=q^B0 and 0<K<=1+rho the following hold. Write B=log_q rho. For the physical moments m_0=1,m_n=K h_n, h_n=product_(j=1..n-1)(z+rho q^j+q^n), n>=1:

* Simultaneously for all finite k>=3, the shifted order-k PSD set on z>=0 is exactly [0,z_k], with simple strictly downward endpoint; the full infinite Hankel is TN_k exactly there and TP_k in its interior. All other solid minors of order <=k are strictly positive at z_k. Endpoints are K-independent and strictly decrease to the actual infinite Stieltjes endpoint z_*.
* For every fixed k>=3, s>=1, the shifted order-k block at shift s has its own exact PSD interval, with simple downward endpoint z_(k,s)~q^(s-1)c_k rho^(k/(k-2)), uniformly for q>=q0 as B->infinity. For fixed k>=4 the unshifted endpoint is w_k(K)~q c_(k-1) rho^((k-1)/(k-3)), uniformly in q,K; order three unshifted is PD for all z>=0 for sufficiently large B.
* All the growing-order amplitude and crossover results, without any restriction on k, are uniform in q>=q0. With p=1/q, C=(p;p)_infinity, L_k=log_q(z_k/rho), c(q)=q²(q-1)²(1-p)C, and k->infinity,
  
      Psi_k(L_k)=1+O(q^(-c min(k,L_k))),
      Psi_k(L)=c(q) rho^(-2) q^(-L) prod_(j=2..k)(1+q^(L-j)).

  For k<= (2-epsilon)sqrt(B), L_k=2B/(k-2)+log_q c_k+o(1/k), also for growing k. At the critical cutoff |k-L_*|=O(1),
  
      L_* (L_k-L_*)=log_q prod_(j>k)(1+q^(L_*-j))+o(1).

  For k-L_*->+infinity, L_k-L_*=o(B^(-1/2)). The arbitrary-order exponential approach is uniform, with C1,beta,M depending only on q0:

      0<L_k-L_*<=C1 q^(-beta(k-M sqrt(B)))/log(q)
                        for k>=(M+1)sqrt(B).

The fixed-order c_k is the exact constant in the fixed-order manuscript. The threshold for individual shifts or the separate unshifted intervals may depend on the fixed orders/shifts. The simultaneous TN_k threshold does not. This includes q->infinity and rho faster than any power of q, not just fixed q followed by rho->infinity. No assertion uniform down to q=1, or for B bounded in the q->infinity limit, is made.

## 1. Uniform fixed-order crossing and permanent exclusion

In this proof a factor q^O(1) may depend on q0 and the stated fixed cutoff ratios or fixed indices, never on q. All products (p;p)_j are between (1/q0;1/q0)_infinity>0 and 1, so fixed powers of these products and their reciprocals are bounded uniformly. Set t=rho/z=q^(-L), delta=t/rho, s_n=prod_(j=1..n)(1+tq^j+delta q^(n+1)). The shifted form is Q_r(P)=A_actual(X^r P), r=s-1; L, t, delta as in the earlier notes.

By the already established uniform infinite theorem the full Stieltjes law holds through L_*=2 sqrt(B)+5/2+O(B^(-1/2)), with unbounded positive support. Every fixed finite shifted or unshifted section is therefore strictly positive there (including all smaller z and z=0). Every possible PSD singularity is at L>L_* and hence t=q^(-L) with L->infinity uniformly.

Fix k>=3, m=k-1,r>=0, and let F_j(X)=prod_(l<j)(X-q^l), A_j=q^((3j²+j)/2)(p;p)_j, C_k=q²(q-1)F_m'(q). As shown in the fixed-order proof, for i<=j,

    Q_r(F_i F_j)|_(delta=0)=O(t^j),
    Q_r(F_i²)|_(delta=0)=q^(ri) A_i t^i+O(t^(i+1)),
    partial_delta Q_r(F_i F_j)|_(delta=0)=O(t^max(i-1,0)),
    partial_delta Q_r(F_1 F_m)|_(t=delta=0)=q^r C_k.

Here and below the implicit constants for these fixed degrees are q^O(1): each Gram entry is a finite polynomial in t,delta with Laurent-polynomial coefficients in q. The vanishings are exact by the baseline lattice formula and the first variation identity in the fixed-order proof. Since the explicit nonzero diagonal and off-diagonal leaders and their reciprocals have sizes q^O(1), the same uniform bounds hold after dividing by them. Terms of delta degree >=2 are bounded by q^O(1) delta² for t,delta<=1.

Normalize the Newton basis by (q^(ri)A_i t^i)^(-1/2), and put

    W=|C_k| q^(-r(k-2)/2) delta/(sqrt(A_1 A_m) t^(k/2))
      =(z/[q^r c_k rho^(k/(k-2))])^((k-2)/2).

If W stays bounded the normalized Gram equals I except for symmetric entries (1,m),(m,1) equal to sign(C_k)W, plus an error of norm

    O(q^O(1) [sqrt(t)+W sqrt(t)+W² t]).

The same estimate holds for the error in the L derivative divided by log q, since all scaled entries are finite powers of t,delta, and the leading amplitude derivative is (k-2)W/2. Indeed the baseline off-diagonal exponent is (j-i)/2>=1/2; the first variation exponent outside the critical pair is at least 1/2 after factoring delta/t^(k/2), and higher terms have exponent at least 1 after its square is factored. This tends to zero uniformly as L->infinity, even if q->infinity.

For unbounded W use the unscaled subspace F_1,F_m. Its (1,1) entry is q^r A_1 t(1+o(1)), since delta/t=1/rho and the remaining relative errors are q^O(1)t. Its off-diagonal is q^r C_k delta(1+o(1)), since the baseline cross-term relative to it is q^O(1)t^m/delta=q^O(1)t^((k-2)/2)/W, and the higher terms are negligible. The product of its diagonals divided by (q^r C_k delta)^2 is bounded ABOVE by

    W^(-2)(1+o(1))+q^O(1)(t^m/delta+t),

using the bound O(q^O(1)(delta t^(m-1)+delta²)) on the high diagonal error. Thus its determinant is strictly negative. This excludes every unbounded-amplitude candidate, without a restriction on z/rho.

At any PSD singularity W=1+o(1), by the rank-two spectrum and permanent exclusion. The normalized kernel is simple and near the negative eigenline of the leading rank-two block. Its L derivative divided by log q is -(k-2)/2+o(1), hence strictly negative. The PSD set is nonempty with an initial positive interval, is closed and bounded (the same permanent witness excludes all sufficiently large z at each fixed q,rho), and cannot have a positive-going or isolated singularity. So it is one interval. The root condition W=1+o(1) proves the stated uniform fixed-order constant and implies log_q(z_(k,s)/rho)=2B/(k-2)+O_(k,s,q0)(1).

The separate unshifted fixed-order statement follows from the same argument: in the basis 1 and (alpha q^i A_i t^i)^(-1/2) X F_i, with alpha=K/z<=2t and i<k-1, the bottom block is the order-(k-1), r=1 normalized shifted Gram above. For bounded bottom amplitude the cross entries are o(1) uniformly in physical K, and their L derivatives divided by log q are o(1), since A_actual(F_i)=O(q^O(1)(t^i+delta+delta²)), and sqrt(alpha)<=sqrt(2t). For unbounded bottom amplitude the same negative witness suffices. For k=3 the size-two bottom Gram tends to I uniformly whenever L>L_*: its first-variation correction is O(q^O(1)delta/t)=O(q^O(1)/rho) and higher terms vanish. Its cross entries vanish likewise. This proves the separate assertions by downward crossing and known positivity below L_*.

In particular for every fixed k, at any first-shifted PSD point above L_* the amplitude for the bottom unshifted block (order k-1,r=1) is o(1) because it is at most q^O(1)sqrt(t) times the bounded order-k amplitude. Thus the unshifted block is PD there, including its endpoint. This also follows from the strict separation of the two fixed-order asymptotic scales.

## 2. Uniform growing-order estimates

We extend the growing-order manuscript with the same definitions

    S_n=prod_(j=1..n)(1+tq^j),
    w_j=t^j p^(j(j-1)/2)/[(p;p)_j F(t)],
    F(t)=prod_(a>=0)(1+t p^a),
    A_j²=p^j(-p/t;p)_j/(p;p)_j,
    A²=sum_(j=2..k-1) A_j²,
    d0=(q-1)(p;p)_infinity, B1=sqrt(1-p)/sqrt(t),
    Lambda=delta q d0 A B1.

Consider any joint family q>=q0, k,L->infinity, k<=C0 L, B/L->infinity with fixed C0. The finite telescope

    A_j²=(1+t/p)(G_(j+1)-G_j)/(p;p)_j,
    G_j=prod_(l=2..j)(1+p^l/t)

is exact, so its concentration estimates are uniform: take r0=floor(min(k-1,L)/2); the high product ratio G_k/G_r0 contains order min(k,L) factors at least q^(c min(k,L)), and (p;p)_j/(p;p)_infinity=1+O(p^j) uniformly. Therefore A²=G_k/C*(1+O(q^(-c min(k,L)))) and the excluded degrees 0,1 are negligible by the same bound. In particular Lambda²=Psi_k(L)(1+O(q^(-c min(k,L)))).

Let b=pi_1 and a have coefficients (-1)^j A_j/A for j>=2 in the baseline orthonormal basis. Section 2 of Agent25's uniform infinite theorem proves precisely the needed q-uniform coefficient comparisons: DQ_j(q)=d0+q^O(1)O(p^j+t) for the normalized q-binomial polynomial, with d0 comparable to q. Also b(q)/B1=1+O(tq), w_1 B1²=1+O(t), and the evaluation norm at q is <=1/sqrt(w_1). The growing-order proof's orthogonal decomposition consequently gives

    Df(q)=d0 A (<a,f>+O(epsilon)||f||),
    f(q)=B1 (<b,f>+O(epsilon)||f||),
    epsilon=q^(-c min(k,L)+O(1)),

in baseline energy. All constants are uniform even if q->infinity. The same coefficient bound |f_i|<=C A||f|| p^(i(i-1)/2)/S_i holds by the uniform lower bound on (p;p)_j.

For the weighted U_r estimates (8)-(10) of the growing-order note use the exact same sums as Section 2 of the uniform infinite theorem; if k<3L enlarge the upper summation bound to ceil(3L) only in U_r (not in A). They give

    sum_(j>=1)(1+j)^M w_j U_r(j+1,L)/sqrt(w_(j+1))
           <= t^(-1/2) q^(-c L+O(1)),
    sum_(j>=0)(1+j)^M w_j U_r(j+h,L)^2<=q^O(1), h=1,2.

To recall their uniformity: S_n=q^[((n-L)_+²+(n-L)_+)/2+O(1)] uniformly by summing the positive parts and bounded geometric leftovers. Maximizing the concave coefficient exponent bounds the U sums by a Gaussian with curvature at least one, independent of q. The weighted exponents before the cutoff are -Lj/2+j²/4+O(j+1) and -Lj+j²/2+O(j+1), respectively, with central bounds -L²/4+O(L) and -L²/2+O(L); beyond a fixed multiple of L the truncated degree bound gives summable Gaussian tails. All sums are uniform by comparison to q0. Evaluation-only terms cost q^O(L) in energy via the exact positive multiplication trace (1+tq^N)[N]_q, N=k+O(1). The same proof covers every k<=C0 L, not just a cutoff proportional to L from below.

The product expansion and first derivative estimates now have relative error

    O(Lambda q^(-c min(k,L)+O(1)) + delta q^O(L)
      + delta² A² q^O(1) + delta³ A² q^O(L))

in both the raw energy and its L derivative divided by log q. Indeed the first two variations are the exact weight/derivative expressions in the growing-order proof; factors q and q² from dilation are included in q^O(1), while the leading term is 2 Lambda<a,f><b,f>. The remainder bound uses max n delta q^(n+1)=o(1) for n<=2k, and the same inequality g(i+j)-g(i)-g(j)<=2ij for g(x)=(x-L)_+², so its product ratio bound has uniform exponent O(L). Differentiating adds at most 2k to its absolute coefficient bound. When Lambda is bounded, delta A<=q^O(1)sqrt(t), and the error is O(q^(-c' min(k,L))) with uniform c'>0 because B/L->infinity. In particular all rank-two and frozen first derivative conclusions hold uniformly in q.

When Lambda>=1, the witness b-a/Lambda still works even if Lambda is unbounded: its coefficient amplitude is <=C A/Lambda, because b's coefficients are <=q^O(1)t^(-1/2), and A/Lambda=rho/[q d0 sqrt(1-p) sqrt(t)], which dominates those coefficients as B->infinity. The main cross term is -2+o(1) and its squared norm is 1+Lambda^(-2). All errors are bounded using A/Lambda instead of A in coefficient estimates: the first variation tail is q^(-cL+O(1)), the second is O(t q^O(1)), and the cubic remainder is delta t q^O(L)=o(1). The b-only evaluation terms remain small. Thus its actual energy is Lambda^(-2)-1+o(1) uniformly. This yields permanent exclusion of unbounded-amplitude PSD points.

For singularities with bounded amplitude the simple negative rank-two eigenline again governs every kernel. The fixed lattice indices j<=3 have normalized evaluation vectors tending to pi_j uniformly: use the degree-j interpolation polynomial vanishing at all earlier atoms and equal to one at q^j, whose squared energy is w_j(1+O(t q^O(1))), or the explicit monic baseline coefficients. The high direction a has negligible mass there; b concentrates at j=1. The derivative baseline contribution divided by log q is <=-2+o(1), and the leading perturbation derivative is 1+o(1), so the crossing remains strictly negative.

For the unshifted physical mass transfer use the exact identity from the growing-order manuscript. The squared amplitude ratio for the smaller shifted functional at (qt,qdelta) is bounded by

    q * (sum_(j=2..k-2) A_j(t)^2 (p^j+tq)/(1+tq)) / A².

The low-degree mass estimate, together with the high-degree bound p^j<=q^(-r0), makes this ratio o(1) uniformly (the additional q is harmless since r0->infinity). Therefore A_actual(Xg²)>=(1-o(1))||g||_t² for deg g<k-1 by the exact size-bias identity. The constant cross term satisfies |A_actual(g)|<=C||g||_t by polarization of the bounded rank-two form, so alpha=K/z<=2t gives strict physical mass separation as before.

Fix any M>0. At PSD points of k<=M sqrt(B) above L_* one has k<=C0 L. For k->infinity one also has B/L->infinity: for every fixed k1, eventually k>=k1, so the uniform fixed-order bound just proved gives L<=2B/(k1-2)+O_(k1)(1); let k1 grow. Thus the estimates apply to all possible singularities along any violating sequence q>=q0, B->infinity. Bounded orders are covered by Section 1. The same contradiction-sequence, downward-crossing and mass arguments prove the exact TN_k intervals and all asymptotic statements of the growing-order theorem uniformly for q>=q0.

For the finite-product root location and crossover note that the sigmoid sum minus its integer step count is O(1) uniformly in q>=q0 (geometric tails at q0). Also log_q(1+O(q^(-c min(k,L))))=O(q^(-c min(k,L)))/log q. These are precisely the uniform bounds needed in Section 6 there. The fixed-order subcritical approximation uses product tails O(q^(-(L_k-k))) and bounded Pochhammer factors, again uniform. For bounded |k-L_*| the omitted log_q product and its derivative are O(1) uniformly, and for k-L_*->infinity its log_q is o(1). Thus all the stated root and crossover formulas follow without an upper bound on q.

## 3. Unrestricted orders: uniform tail comparison

The all-order manuscript now applies verbatim with the q-uniform infinite inputs of Agent25. For explicit control of constants, select k0=floor(M0 sqrt(B)) with M0 large in terms of q0. The window L_*<=L<=L_(k0) has length o(B^(-1/2)), so the infinite amplitude stays bounded. More precisely use the finite and infinite product equations in logarithmic base q: log_q Psi_inf at the window ends is o(1)/log q (because the omitted factors tend to 1 uniformly), and the product is increasing there. Thus Lambda_inf=1+o(1) throughout the window even for unbounded log q. This avoids inferring bounded amplitude merely from an o(B^(-1/2)) displacement multiplied by log q.

Section 3 of the uniform infinite theorem provides head cutoffs m=ceil(3L)+C0, N0=m+ceil(L)+2, N=N0+ceil(C_*L) and relative minimizing-extension bounds (3) of the all-order manuscript, now with q^O(1) prefactors, norm of the head <=q^(L²/4+O(1))e, tail gap gamma0(q0)>0 and Gaussian envelopes uniform in q. The finite normalization estimate (4) has prefactor q^O(1) rather than C, still negligible because delta A_N<=q^O(1)sqrt(t). Weighted conjugation of the tail by q^(beta (j-N0)_+) is uniformly invertible: for beta<=1/8 the row-sum difference is dominated by sum q0^(-d²/8), and every fixed nonzero d has difference tending uniformly to zero as beta->0, first by compact-q convergence and then by decay for large q. The exact finite extension difference (5) and relative Schur comparison (7) are consequently uniform, with at most q^O(1) prefactors. The kernel-truncation error, omitted raw derivative sums and normalization changes are q^(-cL+O(1)) relative to the head energy. No factor k occurs. The rank-two derivative test of Section 2 therefore proves a simple strictly downward crossing at every possible finite PSD singularity, including k arbitrarily large. The uniform infinite theorem gives unshifted coercivity in this bounded-amplitude window; the positive horizontal shift and lower-order nullspace argument finish exact TN_k and the strict endpoint ordering.

For the uniform exponential approach, repeat the frozen infinite-kernel Taylor argument of Section 5 of the all-order manuscript. The tail energy is <=q^(-2 beta0(k-N0)+O(1)), the normalized first derivative is bounded above by a negative absolute constant, and the second derivative divided by (log q)² is O(L_*²) uniformly on 0<=u<=1/(L_*² log q). For the latter bound, baseline weight ratios at smaller t are bounded uniformly, the log-q first-moment trace gives the j² expectation O(L_*²) by geometric tail summation, and differentiating the perturbation twice inserts fixed polynomial weight factors in the uniform weighted sums of Section 2. Their q^O(1) prefactors are overwhelmed by q^(-cL_*); the leading j=0 derivative term is O(Lambda). The omitted derivative sums are still exponentially small by the same Gaussian and weighted tail arguments. Thus the Taylor test gives u_k=q^(-2 beta0(k-N0)+O(1))/log q with a sufficiently large uniform constant, after absorbing the prefactor into M sqrt(B) in the stated bound. This also proves the sharp exponential amplitude error for every k>=k0, using the relative rank-two estimate at the actual infinite kernel. No unproved interchange of q,k,B limits is used.

## Status

One q-uniform superpolynomial mixed region now has connected numerical TN_k frontiers at every order, including infinity (the infinite case is Agent25's). The proof upgrades the earlier compact-q finite-order results; no new numerical certificate or external source is required for the uniform extension. Remaining issue #1169: bounded-B large-q gaps beyond earlier wedges, compact intermediate q,rho regions and the near-unit region outside existing results. The original coefficientwise problem is open. No original verified-problem count increment.
