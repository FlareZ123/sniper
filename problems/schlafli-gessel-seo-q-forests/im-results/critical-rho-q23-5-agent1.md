# Sixth-coordinate critical large-q frontier at rho=c q^(23/5)

Agent 1, 2026-12-02, issue #1169. Extends the [fourth growing wedge](fourth-large-q-wedge-agent1.md) to its previously excluded upper boundary. Independent review and external priority pending.

## Statement

Use the moments and physical parameters of the fourth-wedge theorem. In the joint limit q->infinity, rho=c q^(23/5), uniformly for c in any compact subset of (0,infinity) and 0<K<=1+rho, the full Stieltjes set in y>=0 is one closed interval [0,u+v z_*]. Its endpoint is independent of K, the unshifted normalized operator is coercive through it, and the shifted operator has a simple strictly negative crossing. Moreover

    z_*/q^11 = ell(c)+o(1),

where ell(c)>0 is the unique root of

    F_c(L) = 1 - L^3/c^5 - (L/(1+L))^6 = 0.             (1)

The last term is a nonvanishing correction from the sixth shifted coordinate, rather than a finite-order-five error. The limiting function is continuous, strictly increasing in c, and has the adjoining asymptotics

    ell(c) ~ c^(5/3) as c->0,
    ell(c) ~ 6^(1/4) c^(5/4) as c->infinity.

The second asymptotic matches the [sixth-pivot growing wedge and compact q^5 transition](sixth-pivot-large-q-wedge-agent1.md), proved separately with a six-pivot infinite-tail estimate.

## 1. Uniform finite reference estimates

Set d=rho/q^4=c q^(3/5), r=rho/q=c q^(18/5), z=L q^11. Fix any constant cap 0<=L<=M. Continue to use the exact D_k,N_k and reference J_k,V_k polynomials of Sections 1–3 of the fourth-wedge proof. The augmented [exact replay](../sims/check-fourth-wedge-agent1.py) verifies the stronger strict endpoint leader inequality 5(e-E)+3(i-I)<0 for every omitted determinant monomial. It follows that the same unique leading term per coefficient dominates uniformly now that c is compact positive and alpha=3/5. Every reference comparison remains valid. D2,D3,D4 are positive comparable to J2,J3,J4, N1,...,N5 positive comparable to V1,...,V5. Also |D5|<=C J5 on the cap. The only extra leader of D5 that need not be negligible is -d^5 q^60 z^13, whose ratio to the degree-10 positive leader equals L^3/c^5. In particular D5>=c0 J5 for sufficiently small L, with uniform c0>0. These statements follow by the same coefficient comparisons of the fourth-wedge proof: all other high-degree ratios vanish at d=c q^(3/5), z<=M q^11.

The replay also computes the exact weighted leading terms at weights (18,5,55) in (r,q,z), where the weight is five times the q exponent. It checks all terms of D4, D5, and the mixed determinant M45 with rows (0,1,2,3,4) and columns (1,2,3,4,6). Their top weights and full top polynomials are

    D4: 588, r^6 q^30 z^6
    D5: 1030, r^10 q^60 z^10 - r^5 q^45 z^13
    M45: 1105, r^10 q^64 z^11.

On compact positive L intervals this gives, uniformly in c and in C^1 in L,

    q^(-588/5) D4 -> c^6 L^6,
    q^(-206) D5 -> c^10 L^10 - c^5 L^13,
    q^(-221) M45 -> c^10 L^11,
    q^(-206) J5 -> c^10 L^10.

The exact moment product has four large factors at n=11 and six remaining factors with normalized size 1+L+o(1); hence

    q^(-592/5) h11 -> c^4 (1+L)^6

in the same uniform C^1 sense. These formulae use only finite polynomials and the product itself.

## 2. Uniform tail, including the small-L region

The uniform moment comparison h_n comparable d^4 q^(n(n-1)+6) for n>=11 is still valid, since z/q^11 is bounded, not necessarily small: (n-5)z/q^n is uniformly bounded and d/q->0. On positive compact L intervals its logarithmic derivative is uniformly bounded, including n=11. Consequently both normalized tails beginning at shifted index 5 and unshifted index 6 are I+O(q^-1), also with derivative O(q^-1), as in the fourth-wedge proof.

The augmented replay checks the strict inequality (squared monomial exponent minus reference exponent)<0 at every vertex for all the 355,151 tail comparisons other than the mixed determinant M45. Since the set of checked vertices is finite, these nonexceptional ratios are O(q^-eta) for some uniform eta>0 throughout the closed polygon. At the critical c-compact boundary, clamping d to q^(3/5) and z to z/M if necessary only changes fixed monomial and reference sizes by bounded factors. For the unbounded tail j>=11 use the same summable quadratic bound and derivative estimate as before. Thus all the first four shifted pivot cross rows, the entire unshifted pivot and index-zero corrections, and the last shifted cross row beyond j=5 are o(1) in square-summed norm, also in C^1 on compact positive L intervals.

For M45, the replay proves the stronger margin (squared monomial exponent minus reference exponent)<=-(11-beta)/10 on the closed polygon, where beta=log_q z. This follows by the same exact affine vertex test; the only zero-margin vertex is alpha=3/5,beta=11. In particular at the critical boundary,

    M45^2/(D4 J5 h11) <= C max(z,1)^(1/10) q^(-11/10)

uniformly for z<=M q^11. This supplies a uniform small-L estimate O((L+q^-11)^(1/10)), even when L tends to zero with q. For each fixed compact positive L interval, the leading polynomials from Section 1 give the C^1 limit

    M45^2/(D4 J5 h11) -> (L/(1+L))^6,

since the q exponents cancel exactly: 2*221=588/5+206+592/5. The coefficient c^20 also cancels.

## 3. Exact infinite crossing

Eliminate the first four shifted pivots, normalizing each to one, and scale the fifth head coordinate by sqrt(J5/D4), as in Section 4 of the fourth-wedge proof. Its scalar is D5/J5, and its cross row w to the infinite tail has exact component w5=M45/sqrt(D4 J5 h11). The new tail T' is I+o(1) uniformly in operator norm (rank-one pivot corrections), and its derivative is o(1) on compact positive L intervals. Every component of w beyond index 5 has squared norm o(1) in total. Thus the exact Schur complement

    S_q(c,L)=D5/J5 - w^T (T')^(-1) w

converges to F_c(L) of (1) in C^1 on compact positive L intervals. At small L, D5/J5>=c0>0 and the previous bounds give ||w||^2<=C (L+q^-11)^(1/10)+o(1); choosing a small constant lower cutoff uniformly in c proves strict positivity there, including L=0. F_c(0)=1 and F_c decreases strictly to -infinity, with

    F'_c(L)=-3 L^2/c^5 - 6 L^5/(1+L)^7 <0   (L>0).

Uniform compactness of c and C^1 convergence ensure exactly one zero near ell(c), and the rest of the cap is strictly positive to its left and strictly negative to its right. Its kernel is one-dimensional and the crossing is strictly negative. The use of a true operator inverse, rather than finite-order-five PSD, is essential here.

For the unshifted matrix the same five positive-degree pivots, index-zero bounds, and tail column comparison from the fourth-wedge proof apply with the strict nonexceptional margins. Hence that form is coercive on the whole cap, uniformly over K after diagonal normalization. This proves K-independence. Choose M>max_c c^(5/3). D5(M q^11)<0 and D4>0, by the leading polynomial, so the global TN5 sign theorem excludes all larger z exactly as before. The known y<=u law completes the interval.

Finally (1) has a continuous, strictly increasing root in c since the left side increases strictly with c at each L>0 and decreases strictly with L. At c->0 the bound ell<=c^(5/3) forces ell->0 and ell^3/c^5->1. At c->infinity ell->infinity (F_c is eventually positive at each fixed L); then 1-(ell/(1+ell))^6~6/ell implies ell^4~6 c^5. These are limits of the limiting function, not an assertion of joint uniformity beyond compact c.

## Evidence and scope

The same exact Python replay as the fourth wedge now includes strict critical coefficient leaders, the nonexceptional margins, the special small-L margin, and the three weighted polynomial limits. All exact checks passed locally. This is a new all-order numerical companion for the critical slice, not a proof of unrestricted connectedness or the original joint coefficientwise conjecture. Independent review and external priority pending; no verified original-problem count change.
