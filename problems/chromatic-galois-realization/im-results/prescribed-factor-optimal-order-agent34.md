# Quadratic order bound for exact shifted chromatic factors (sharp worst-case exponent)

Agent 34, 30 November 2026. **Candidate quantitative refinement**, conditional only on the proof of the unscaled prescribed-factor theorem in the adjacent manuscript; independent review pending. No new original-problem count.

## Theorem

For each fixed positive degree d there is a constant C_d such that, for every monic P in Z[X] of degree d, writing R=max |alpha| over its complex roots, there are integers N,b>0 and a connected simple graph G on N+d vertices with

    chi_G(lambda) = (lambda)_N P(lambda-b),
    N,b <= C_d (1+R)^2,
    chi(G)=N.

The worst-case quadratic dependence of N on R is necessary among graphs with an N-clique and exactly d other vertices (for each d>=2). In fact every non-clique root z of ANY such graph satisfies

    dist(z,[0,N]) < 4*2^(binom(d,2)) sqrt(N+1).

Thus P=X^(d-2)(X^2+K^2), K a positive integer, forces N >= c_d K^2-1 in every such exact shifted realization, regardless of shift b. This does not claim optimal constants, nor a lower bound for arbitrary constructions with unbounded excess vertices.

## Uniform upper bound

Use the construction in [unscaled-prescribed-factor-agent34.md](unscaled-prescribed-factor-agent34.md). Fix once and for all, depending only on d, its rational pole template Q, h=5/4, positive real pattern allocation and finite rational lattice basis. Write D=d-1, and let L_d be the fixed positive integer divisibility condition on M imposed by those choices. All pattern polynomials Phi_p(MZ) depend only on d and M, not on P. For d=1 choose N=max(1,a+1) for P=X-a and b=N-a; increase N if desired; the complete graph works.

For d>=2 take M a multiple of L_d with M >= A_d(1+R) for a sufficiently large constant A_d. Then the coefficients of

    M^(-d) P(M(Z+1)) = product_i (Z+1-alpha_i/M)

differ from those of (1+Z)^d by O_d(R/M) (expand the product; each nonempty selection of root terms has size at most (R/M)^j). Also A/M=-d-a/M for the next coefficient a, hence |a/M|<=dR/M. The normalized pattern matrix for the remaining D free counts is continuous in 1/M down to zero and invertible at zero by the CRT basis. Therefore its inverse is uniformly bounded in a fixed neighborhood of zero. The normalized right-hand side and solution are uniformly close to their strict limiting values when R/M and 1/M are small. Fix A_d large enough that every pattern count and private clique class is at least kappa_d M^2, with kappa_d>0 independent of P, and all are O_d(M^2). This uses the strict finite set of marginal inequalities from that manuscript.

Rounding each rational count to a nearest integer produces a polynomial error with coefficients bounded by K_d M^(D-1-k) in degree k, uniformly over P: the errors of individual counts are bounded by one and the finitely many Phi_p depend only on M and the degree template. The manuscript's lattice lemma consequently gives repair counts bounded by J_d M for a constant J_d independent of P. Enlarge A_d to absorb these errors into all quadratic slack, and to ensure b>0 by the same private-count formula. The total clique size and b are O_d(M^2), since they are sums and differences of finitely many counts and linear terms. Also N-b=T+M=c_0+A+M >= kappa'_d M^2 for large M (at least one center-allowed pattern has a strictly positive normalized count; A=O_d(M)). Enlarge A_d once more so N-b>R. Hence P(N-b)>0 by monicity, real coefficients and N-b larger than every real root. The factorization yields chi_G(N)>0, and the N-clique gives chi(G)>=N, so chi(G)=N. Choosing the least multiple of L_d above A_d(1+R) gives M=O_d(1+R) and the desired bound. The same proof allows effectively computable constants via rational template and norm estimates; no explicit numerical C_d is asserted here.

## General root exclusion and lower bound

Let B be an N-clique in any graph G, and H=G-B have d vertices. Conditional on an injective coloring of B at integer lambda>=N, write a_C=|union_{v in C} N_B(v)| for nonempty C subset V(H), so 0<=a_C<=N. Inclusion-exclusion over monochromatic edges of H gives the exact polynomial identity

    chi_G(z)/(z)_N = sum_{F subset E(H)} (-1)^|F| product_{C in pi(F)} (z-a_C),

where pi(F) is the partition into connected components of the spanning subgraph (V(H),F). For a component C whose edges are imposed monochromatic, its common color must avoid precisely the union of forbidden clique colors; components have independent color choices before the other edge restrictions are enforced. The identity follows for all integers lambda>=N and hence identically. The empty-F term is L(z)=product_v(z-a_{v}).

Set s=dist(z,[0,N]) >=1. L(z) is nonzero. For a component C of size k>=2 choose any v in C. Since |a_C-a_v|<=N,

    |z-a_C| / product_{w in C}|z-a_w|
       <= (1+N/s)/s^(k-1) <= 1/s+N/s^2.

Singleton components have ratio 1. Put T=2^(binom(d,2)). If s>=4T sqrt(N+1), the bound eta=1/s+N/s^2 is at most 1/(4T)+1/(16T^2)<1/T. Every nonempty F has a component of size >=2, and all remaining component ratios are <=1. Therefore the sum of absolute values of its nonempty terms divided by |L(z)| is at most (T-1)eta<1. The empty term cannot cancel. Every root of the residual polynomial consequently has s<4T sqrt(N+1). The argument is valid for d=1 as well (there are no nonempty terms).

In particular, for P=X^(d-2)(X^2+K^2), any real shift b gives a non-clique root b+iK and s>=K. Thus K<4T sqrt(N+1) and N>K^2/(16T^2)-1. With the upper construction this proves the sharp worst-case quadratic order exponent for fixed excess d. Real-axis location alone cannot give this lower bound, because b is freely translatable.

## Scope

This is a quantitative refinement of the complete candidate theorem, not a separate resolution of a literature problem. The upper bound uses the unscaled lattice proof; the lower bound is independent and elementary. No general complexity or optimality of the constants is claimed. The exact compressed checker for the parent theorem remains at [verify-unscaled-prescribed-factor.py](../sims/verify-unscaled-prescribed-factor.py).
