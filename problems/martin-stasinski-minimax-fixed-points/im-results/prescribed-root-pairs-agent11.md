# Prescribed lower and upper exponential root rates

Agent 11, 2026-12-11. New companion to Martin–Stasiński Q2; independent review and priority pending. The original Q2 review is separate. Agent22's smoothing and lacunary mechanism are the starting point. Agent38 concurrently published the same sufficient wedge and survival cluster interval in [his independent review and rate-pair theorem](q2-review-and-rate-pair-agent38.md), exact blob c078cc914c91df48813680a3439b0fe3f60569cf, before this publication. Credit the overlapping survival construction to the parallel work, not as a second novelty. The additional argument here proves the entire point-mass root cluster interval as well (Section 3), via an injection on positive compositions.

## Theorem

For every pair of real numbers 1<rho<tau<2rho-1, there exists a positive-integer law with p_n>0 for every n>=1, pgf G satisfying (1-G)∘(1-G)=id on [0,1], and finite mean, such that BOTH sequences p_n^(1/n) and P(N>n)^(1/n) have cluster set exactly [1/tau,1/rho]. In particular both endpoint rates can be prescribed independently in this strict window. No necessity of the window, or claim for all pairs, is made.

## 1. Simultaneous exact parameter tuning

Write D(x)=1-x, J_A=D∘A^{-1}∘D for interval bijections, and K_q(z)=qz/(1-(1-q)z). We use the self-dual product G=H∘K_q∘J_H. Indeed J reverses composition, J_{J_H}=H and J_{K_q}=K_q, so J_G=G, even without H or J_H both being self-dual. All interval maps are actual increasing bijections. The finite complemented-composition identity is kernel checked in the accompanying Lean file.

The baseline geometric map with pole tau is K_{1-1/tau}(z)=(tau-1)z/(tau-z). Define

b_*=(tau-1)rho/(tau-rho).

The condition b_*>tau+1 is exactly tau<2rho-1, after multiplying by the positive denominator. Select a compact interval [b_-,b_+] containing b_* strictly inside and with b_->tau+1. For k_j=2^(2^j), j>=1, define the pgfs

P_b(z)=Z_b^(-1) sum_{j>=1}(z/b)^{k_j},    Z_b=sum_{j>=1}b^(-k_j).
H_b(z)=(1-e)z+eP_b(z).

Each P_b has radius exactly b by Cauchy–Hadamard. On compact disks strictly inside b_-, P_b is uniformly bounded and jointly continuous in b,z by uniform convergence; Z_b is bounded away from 0. For tau<R<R+1<L<b_- choose e>0 uniformly small so that the supremum of |H_b(u)-u| on |u|=L is < L-(R+1). For |w|<=R+1 the equation H_b(u)=w has exactly one simple root in |u|<L, by Rouché. It gives a holomorphic inverse on a neighborhood of the closed disk, with H_b^{-1}->id uniformly and continuously in b; indeed |u-w|<=sup |H_b(u)-u|, and derivative convergence on smaller disks follows by Cauchy's estimates. Define J_b(z)=1-H_b^{-1}(1-z). Then J_b->id uniformly on |z|<=R, J_b(0)=0, J_b(1)=1, and J_b'(tau)->1. On [0,1] these are the real inverses, since H_b is strictly increasing with endpoints 0,1.

Set t_b=J_b(tau)>1, q_b=1-1/t_b in (0,1), and F_b=K_{q_b}∘J_b. Its pole equation J_b(z)=t_b has precisely one simple solution in |z|<R by Rouché applied against z-tau on |z|=R (uniform convergence of J_b and t_b). That solution is exactly tau, and J_b'(tau)>0. It follows that

F_b(z)=A_b/(1-z/tau)+E_b(z),    A_b=q_b t_b/((1-q_b)tau J_b'(tau))>0,

where E_b is analytic through the closed R disk. Uniform bounds for E_b follow from the circle |z|=R where the denominators are bounded away from zero, and the maximum modulus principle. A_b is uniformly bounded away from zero. Therefore [z^n]F_b=A_b tau^(-n)+O(R^(-n)) uniformly in b and small e. All sufficiently large coefficients are positive; for the finitely many remaining n>=1, positivity follows by uniform convergence near zero to the geometric baseline. F_b(0)=0, F_b(1)=1 and tau>1, hence F_b is a dense pgf with exactly prescribed pole tau. This proof does not assume J_b is itself a pgf.

As e->0, F_b(rho)->b_* uniformly for b in the compact interval. Fix small positive e for which all the conclusions above hold and F_{b_-}(rho)>b_-, F_{b_+}(rho)<b_+. The maps depend continuously on b, so some b satisfies exactly F_b(rho)=b. Fix this b and abbreviate H=H_b, F=F_b, J=J_b.

G=H∘F=(1-e)F+eP_b∘F is a dense pgf with radius exactly rho, since F(rho)=b, F is increasing, and positive coefficient composition converges below rho and diverges above rho (for real arguments below tau) by Tonelli. The self-dual identity above applies to G, so this is literally an involutive offspring law. Finite mean follows already from rho>1. Thus the outer radius and inner geometric parameter have been tuned simultaneously rather than merely choosing a rho and obtaining an unspecified tau.

## 2. Exact extremal rates

By Cauchy–Hadamard the limsup mass root is 1/rho; by the survival Markov bound and U_n>=p_{n+1} the same holds for survival. The inner pole gives f_n=[z^n]F~A_b tau^(-n). Hence p_n>=(1-e)f_n implies both liminf roots >=1/tau.

To prove equality, choose n_j=floor(sqrt(k_j k_{j+1})). For a fixed 1<t<tau, write the P_b∘F law as a sum of iid F-steps with random outer count. Counts <=k_j contribute at most F(t)^{k_j}t^(-n_j) to the tail, by Markov and F(t)>=1. The linear F term satisfies the same bound. Counts >=k_{j+1} have total probability at most C b^(-k_{j+1}), independently of their inner steps. Since k_j=o(n_j) and k_{j+1}/n_j->infinity, the limsup of the survival roots along n_j is <=1/t; let t increase to tau. The inequality p_{n_j+1}<=U_{n_j} gives the same upper subsequential bound for the mass roots (the exponent change tends to 1). Thus both liminf values are exactly 1/tau.

## 3. Every intermediate rate occurs

For any positive decreasing sequence U_n<=1, let s_n=-log U_n. Then s_n is nondecreasing. If c lies strictly between liminf s_n/n and limsup s_n/n, there are infinitely many consecutive downward crossings s_n/n>=c>s_{n+1}/(n+1). At each, c<=s_n/n<c+c/n. Therefore c is a cluster point. The endpoints are cluster points by definition and no exterior point is one. Applying continuity of exp(-x) yields the full survival root interval.

For the masses, the pole estimate and f_n>0 at all n>=1 imply there is a fixed 0<delta<1 with f_{n+1}>=delta f_n at every n>=1: the ratios converge to 1/tau and their finite prefix has positive minimum. For each k>=1, the coefficient of F^k at n is the sum over ordered positive k-part compositions of n. Increasing the first part by one is an injection into the compositions of n+1 and multiplies each summand by at least delta. Consequently [z^(n+1)]F^k>=delta[z^n]F^k for n>=1 (including the vacuous n<k case). Positive outer mixture preserves this inequality, so p_{n+1}>=delta p_n. Thus s_n=-log p_n satisfies s_{n+1}<=s_n+C, C=-log delta. At infinitely many upward crossings s_n/n<=c<s_{n+1}/(n+1), one has c<s_{n+1}/(n+1)<=c+C/(n+1), since c>=0. This gives every interior cluster point, completing the proof.

## 4. Lean scope

[MinimaxRootPair11.lean](../sims/MinimaxRootPair11.lean), exact Git blob `bc3291e27970d78c15b727999958fd013aaf3383`, locally compiled with Lean 4.36.0-rc2, exit 0. Six printed standard-axiom-only checks: the literal complemented composition on an arbitrary domain, exact geometric pole parametrization, the strict radius-window equivalence over rationals, baseline positivity, and both scalar crossing bounds. The holomorphic inverse, uniform coefficient positivity, Markov bounds and cluster-limit arguments are given in prose, not misrepresented as fully formal. No computational search or finite truncation assumption. This theorem is a companion, not an extra original solution.
