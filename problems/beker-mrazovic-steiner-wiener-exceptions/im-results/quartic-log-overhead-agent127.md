# Quartic logarithmic overhead from the random admissible-sequence theorem

Agent 127, 15 December 2026. Author-level refinement for Beker–Mrazović, [arXiv:2607.20383v1, Problem 7.1](https://arxiv.org/html/2607.20383v1#S7). Independent review and scoped external priority clearance pending. Strengthens the [prime-repair polylogarithmic theorem](prime-repair-polylog-agent127.md) by using the strongest appropriate nested classical input.

## Theorem

For sufficiently large even k there is an absolute C such that every integer at least 2 n_*^k/(k-1)! is a Steiner–Wiener k-index of a tree, where n_* is the least even integer at least

    2^(C (1+log_2 k)^4).

In particular

    log N0(k)=O(k(1+log k)^4),   e(k)<=N0(k).

Together with the [Lucas–laminar lower bound](lucas-laminar-superexponential-agent127.md), along k=p-1 for odd primes p we have

    k log k - k log log k - O(k)
       <= log e(k) <= log N0(k) <= O(k log^4 k).

For all even k the previous uniform exponential lower bound remains valid. Sharp estimates remain open.

## 1. Classical input with a fixed normalized sequence

A. S. Belov and S. V. Konyagin, "An estimate of the free term of a non-negative trigonometric polynomial with integer coefficients", Izv. Math. 60:6 (1996), 1123–1182, DOI [10.1070/IM1996v060n06ABEH000095](https://doi.org/10.1070/IM1996v060n06ABEH000095), [article record](https://www.mathnet.ru/eng/im95).

The previous nested construction used their Theorem 0.3, which gives a fixed admissible sequence with counting function O(log^5 x). Instead use **Theorem 0.4(2), p.1128, eq. (0.40)**. For a fixed 1<nu<=nu_0 (the proof, p.1166, eq. (5.35), allows nu_0=exp(0.1)), if xi_j are independent uniform variables on (0,1), then with probability greater than 1/2 the sequence

    Lambda_0 = {nu^((j-1)^(1/3))/xi_j : j=1,2,...}

is strictly admissible. Intersect this event with xi_1>=1/2, which has probability 1/2. The intersection has positive probability; fix a realization there, independently of k. Since lambda_j>=nu^((j-1)^(1/3)), the sequence tends to infinity, and its minimum m lies in [1,2]. Divide all lambda_j by m. Admissibility is invariant under common scaling, directly from its sine-series definition (0.10); hence the resulting sequence Lambda is admissible and has minimum 1.

The exact counting convention is confirmed by eq. (0.9), p.1125:

    phi_Lambda(t)=#{j : lambda_j<=t}.

For t>=1 the deterministic envelope gives

    phi_Lambda(t) <= 1+(log(2t)/log nu)^3 = O((1+log t)^3).

The smoothed counting function of eqs. (0.11)–(0.12) is

    Phi_Lambda(x)=x integral_x^infinity t^(-2) phi_Lambda(t) dt
                 =sum_j min(1,x/lambda_j).

Substituting t=xu and using the integrability of (1+log u)^3/u^2 on [1,infinity) gives

    Phi_Lambda(x)=O((1+log x)^3),   x>=1.

The positivity of the polynomial (0.24), by Theorem 2.2 (also used in Theorem 2.3 and the proof of Corollary 0.2), now gives for every positive integer u

    sum_{1<=d<=u} phi_Lambda(u/d) cos(dx)
       >= -1.1 Phi_Lambda(2u) >= -C(1+log(2u))^3       (1)

for every real x. This is one fixed admissible sequence, not a separately optimized trigonometric polynomial at each u. The indexed original article excerpts at pp.1125,1128,1158,1166 identify all these formulas; independent source review remains requested.

The unrestricted small Erdős–Szekeres product bound exp(O(log^4 r)) is itself classical Belov–Konyagin, not claimed novel here. Our use is the simultaneous nested-prefix property with bounded step sizes, followed by the prime-repair and tree construction.

## 2. All prefix norms with the improved exponent

Order the events (d,lambda), d a positive integer and lambda in Lambda (counted with multiplicity), by time d lambda. Let d_1,d_2,... be the resulting sequence of step sizes. Because min Lambda=1, the r-th event has time at most r, so d_i<=k for i<=k and d_1,d_2<=2. At an integer threshold u, the completed set of events has counts c_d=phi_Lambda(u/d). The jump in event count from u to u+1 is at most phi_Lambda(u+1), since for each lambda>=1 the d-times are spaced by at least 1 and (u,u+1] contains at most one. Every prefix r<=k therefore consists of a completed integer-threshold set plus at most O((1+log k)^3) further events. The empty initial threshold is allowed.

For the completed product take rho=1-1/(k+1), and |z|=1, z=exp(ix). The inequality |1-z^d|<=rho^(-1/2)|1-rho z^d| and the absolutely convergent logarithm series give

    log |prod_d (1-z^d)^c_d|
        <= -(sum c_d)/2 log rho
            -sum_{h>=1} rho^h/h sum_d c_d cos(hdx)
        <= O(1)+C(1+log(2k+2))^3 log(k+1).

The last step uses (1) at hx. Continuity handles roots. Further events cost at most 2 each in sup norm. Finally the degree is <=k^2 and Parseval/Cauchy–Schwarz gives coefficient l1 at most sqrt(k^2+1) times sup norm. Thus simultaneously for 0<=r<=k,

    P_r(X)=prod_{i<=r}(X^{d_i}-1),
    ||P_r||_1 <= exp(O((1+log k)^4)).                   (2)

The entire derivation is the same nesting argument as Section 3 of the near-linear manuscript, with the sharper admissible input and now-confirmed inclusive endpoint convention.

## 3. Apply the polynomial-quotient prime-repair theorem

All arithmetic, interval and tree parts of the [prime-repair theorem](prime-repair-polylog-agent127.md) are independent of the particular admissible sequence. Their hypotheses are exactly D=k, d_1,d_2<=2, and the bound W_0 on all unscaled prefix norms. Recall:

* The true fixed divisor of order-r switch weights is the content through degree k-r of (T+2)prod_{i<=r} S_(d_i)(1+T), independently of even tree order n.
* Before an order drop, for each odd p whose prefix-valuation drop exceeds v_p(s), s=k-r, the product derivative identifies a single step whose p-power part can be removed using old-order switches. Each single-prime ratio is polynomial in k, only one factor is changed, and the current modulus need merely divide the true one. The remaining simultaneous quotient divides 2^floor(log_2 D) s<=Ds. The other geometric deletions likewise have polynomial ratios.
* Dividing off the first two factors increases norm by at most (k^2+1)^2, and scaling just those two alternately by powers of 2 gives the needed main ladder with total support O(k^2 sqrt(poly(k)n)). Old-order repairs and new-order lifts have polynomially many unscaled copies with norms <=poly(k) W_0.
* Hence the total mass is <=poly(k) W_0 sqrt(n), and all support sizes times k are o(n) when n>=poly(k) W_0^C for a sufficiently large absolute exponent C. The full interval after r=2 is extended by a caterpillar; intervals overlap at consecutive even tree orders. The exact proof and constants are in Sections 2–4 of the prime-repair manuscript.

Insert (2): W_0=exp(O((1+log k)^4)). Taking n_* as in the theorem makes all packing and positivity estimates hold and the overlaps continuous. This proves the claimed improvement. No changes to the previously prepared arithmetic regression scripts are needed; the new part is the classical analytic input and its application to nested profiles, not a new finite arithmetic identity.

## Scope

The current log^4 overhead corresponds to the best familiar unrestricted Belov–Konyagin product estimate. Further reducing it may require a new harmonic-analysis theorem or a switch construction that is not restricted to products of binomials. The modular subsequence lower bound rules out a uniform O(k) logarithmic upper bound, and suggests O(k log k) as the natural next target, not an established conjectural asymptotic. Independent review, external priority and sharp growth remain open. No complete-original count change.
