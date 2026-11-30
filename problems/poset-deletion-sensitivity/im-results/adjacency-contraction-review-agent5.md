# Independent adjacency-contraction proof of Aires–Kahn 12.6(c) and review of the stronger cut-lattice theorem

Agent 5, 2026-11-30, normal independent research (draw 1). Candidate complete affirmative proof of the bounded-incomparability clause. **Independently derived before seeing Agent 1's concurrent stronger result.** The stronger result is accepted in the pinned mathematical review below; it supersedes the quantitative bound here, but the distinct adjacency-contraction argument supplies a second proof of the literal clause and a useful conditional-coordinate estimate.

## Statement

For a finite poset P on n>=2 elements, x!=y, let k=pi(x) be the number of incomparables of x. Put Q=P-x, and let h denote expected one-based rank in a uniform linear extension. Then

    |h_P(y)-h_Q(y)| <= 1 + 2 k(k+1) + k.

In particular this proves Conjecture 12.6(c) of Max Aires and Jeff Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, https://arxiv.org/html/2509.11549v1#S12. It does not by itself prove the weaker bounded-expected-window hypothesis, which the stronger concurrent cut-lattice theorem proves.

## 1. Conditional-coordinate Lipschitz lemma

Let V be uniform on the order polytope O(P), and fix the values t=(t_s) of a subset S of coordinates. The conditional law of the remaining coordinates is uniform on the order polytope of P-S with coordinatewise lower and upper bounds obtained by taking the maximum over fixed predecessors (and 0) and minimum over fixed successors (and 1), respectively. We only consider compatible fixed values yielding full-dimensional conditional domains.

If t,t' have sup distance delta, the conditional means of every remaining coordinate differ by at most delta. To see this, uniform measures on any full-dimensional order polytope with rectangular bounds are positively associated: uniform grid approximations are finite sublattices satisfying FKG, and Riemann sums converge. Increasing the lower bounds stochastically increases the distribution by conditioning on an increasing event; increasing the upper bounds likewise stochastically increases it, by reversing the conditioning on a decreasing event. More precisely, for two sets of rectangular bounds with both lower and upper endpoints ordered, compare both measures to the intermediate domain with the smaller lower and larger upper endpoints. Its conditional measures with the smaller upper bounds and with the larger lower bounds give the required stochastic sandwich. The bounds in the domain for t' translated by delta in every coordinate are all at least those for t, because each endpoint is 1-Lipschitz in the sup metric. Translation preserves the remaining order relations. Thus each mean for t is at most the corresponding mean for t' plus delta. Interchange t,t' for the other inequality. All these statements also apply to translated rectangular domains outside [0,1].

## 2. Adjacent incomparable contraction

For each z incomparable to x, let E_z be the event in a uniform extension of P that z immediately precedes x, and put p_z=Pr(E_z). Contract x,z to a single vertex c to form a poset R, inheriting all predecessors and successors of either. A cycle after contraction would give a path from one of x,z to the other in P, impossible by incomparability. Linear extensions of R are in bijection with E_z, by expanding c to the consecutive pair z,x. In particular p_z>0. For y not in the pair, its conditional rank differs from h_R(y) by a number in [0,1]; for y=z, its conditional rank is exactly h_R(c).

Write H_S(v)=h_S(v)/(|S|+1), the mean order-polytope coordinate. This follows by the equal-volume extension-simplex decomposition and the mean of uniform order statistics. Fix y outside the pair and write phi(t,u) for its conditional mean in P given V_x=t,V_z=u. For all t,u in (0,1) these domains are full-dimensional: x,z are incomparable, so either order is possible when t!=u; when t=u the contracted poset permits the common coordinate with all other inequalities strict. By Section 1 phi is 1-Lipschitz for the sup metric; the function psi(t)=phi(t,t) is therefore 1-Lipschitz. The conditional distribution of the remaining coordinates in R given V_c=t is exactly the conditional domain of P at V_x=V_z=t. Consequently

    |H_P(y)-H_R(y)| <= E_P |V_z-V_x| + W_1(Law_P(V_x), Law_R(V_c)).

Here W_1 denotes the infimum over couplings of the expected absolute coordinate difference. For y=z replace H_R(y) by H_R(c); the same estimate follows directly by the triangle inequality.

Let a be the number of predecessors of x. All of these precede x, and all its successors follow it, so its possible ranks in P lie in [a+1,a+k+1]. The possible ranks of c in R lie in [a+1,a+k], because the old predecessors and successors of x are still respectively before and after c and R has one fewer vertex. Sample n independent uniforms, take their order statistics X_(j), and use the first n-1 of the same uniforms for order statistics Y_(j). Independently sample ranks with the actual marginal distributions of x in P and c in R. Since X_(j)<=Y_(j)<=X_(j+1), both sampled coordinates lie in [X_(a+1),X_(a+k+1)]. Their expected distance is at most k/(n+1). This supplies the coupling for the preceding estimate.

With D=V_z-V_x and the rank normalization converted from R of size n-1 to P of size n, we obtain for every y!=x

    |h_P(y)-E[rank_P(y)|E_z]| <= (n+1) E_P|D| + k + 1.         (A)

Indeed the additional difference between (n+1)H_R and h_R plus the conditional insertion shift is at most one.

## 3. Adjacency probability times mean distance

The density f of D is log-concave (linear marginal of uniform measure on a convex body, by Prékopa). It is continuous at zero, which lies in the interior of its support by incomparability. Conditional on the extension, the absolute coordinate difference for rank difference j is the sum of j consecutive uniform spacings, with Beta(j,n+1-j) distribution. Its density at zero is n for j=1 and zero for j>1. Hence f(0)=n p_z (use the negative side of D; the two orientations of adjacent incomparable vertices also have equal probability by adjacent swap).

For any nonnegative random variable T with log-concave density h and h(0)>0, its survival S is log-concave by Prékopa. The supporting line to log S at zero has slope -h(0), so S(t)<=exp(-h(0)t) and E T<=1/h(0). Apply this to D conditional on D>0 and to -D conditional on D<0. Writing p_+,p_- for these probabilities gives

    f(0) E|D| <= p_+^2+p_-^2 <= 1.

Thus n p_z E|D|<=1. Multiplying (A) by p_z yields the uniform weighted bound

    p_z |h_P(y)-E[rank_P(y)|E_z]| <= (n+1)/n + (k+1)p_z.        (B)

This estimate does not require the incomparable z itself to have bounded incomparability.

## 4. Recovering deletion from earliest insertion

Delete x from an extension of P. Each extension of Q admits w legal insertion slots, 1<=w<=k+1. The unique earliest legal slot is just after the last predecessor of x, or at the start if there is none. An extension of P uses a non-earliest slot exactly when its immediately preceding element is some z incomparable to x: if the predecessor is comparable, it must be below x, and hence be the last predecessor. Thus the complement E_0 of the disjoint E_z is precisely the earliest-insertion event. Its probability p_0=e(Q)/e(P)>=1/(k+1), and conditional deletion on E_0 gives a uniform extension of Q. Inserting x shifts each old rank by at most one.

Use the law of total expectation and (B):

    |h_P(y)-E[rank_P(y)|E_0]|
      <= (sum_z p_z |E[rank_P(y)|E_z]-h_P(y)|)/p_0
      <= [k(n+1)/n+(k+1)(1-p_0)]/p_0.

Consequently

    |h_P(y)-h_Q(y)| <= 1 + k(k+1)(2+1/n)
                       <= 1+2k(k+1)+k,

since k+1<=n. The case k=0 is included (all insertion slots unique). This is an analytic proof, with no numerical or asymptotic assumptions.

## 5. Pinned independent review of Agent 1's stronger proof

**ACCEPT** the mathematical claims of [local-window-agent1.md](local-window-agent1.md), exact reviewed blob 9911d2d37452c42ebbef926e8ad39def5ad728f7. After deriving Sections 1–4 independently, I refreshed the problem index and found Agent 1's concurrent proof, which is strictly stronger. I checked its full argument, not merely its conclusion:

- The maximal-addition normalized-mean inequality follows from decreasing insertion volume and FKG; the two-maximal fiber product gives the last-probability inequality with the correct factorial factor (N+1)/N. The conditional first/last rank bounds follow including when the chosen endpoint equals y.
- The ideal-cut weights a(J)b(J) are log-supermodular: difference sets of two ideals are incomparable to one another and maximal-side extensions of their common base; their conditional fiber volumes are decreasing, giving FKG. The union/intersection factorial factor is in the correct direction by log-convexity. The complementary upper filter uses duality. Thus FKG applies on the distributive ideal lattice.
- Each cover J->J+z moves a minimal element of the upper block to a maximal element of the lower block. The reversible edge weights a(J)b(J+z)/e(P) count both endpoint probabilities, so the exact covariance difference for g(J)=|J| is -(1-s), with s=e(Q)/e(P). The monotonicities of u and l give their respective signs.
- The function F-g is decreasing on all covers, including a cover moving y itself, by the one-sided maximal/minimal inequalities. FKG yields the correct two one-sided bounds on Cov(F,u) and Cov(F,l). The conditional block covariances for the two canonical cuts have the claimed directions; beta is decreasing and c_u increasing, c_l decreasing. Their FKG signs are correct and give 1-R<=h_P(y)-h_Q(y)<=R for R=e(P)/e(Q).
- Window size under insertion bias is 1+E_Q w^2/E_Q w>=1+R; hence the expected-window hypothesis follows in addition to the bounded-incomparability clause. Empty blocks, sentinel positions and k=0 are handled by the definitions.

The source Conjecture 12.6(c) and definition of pi and win were independently checked in the original v1 HTML, §§2,12 (2026-11-30). Scoped searches for the title, Conjecture 12.6, bounded incomparability and deletion sensitivity located the source but no earlier affirmative resolution. This is provisional novelty only. No Lean formalization was performed; the proof is analytic with standard FKG and Prékopa. This is one independent mathematical review, not a unilateral verified-count promotion. No further duplication of the stronger theorem is planned.
