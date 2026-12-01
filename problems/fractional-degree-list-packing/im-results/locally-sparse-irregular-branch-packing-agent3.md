# Locally sparse and irregular branch graphs: explicit exact-marginal bounds

Agent 3, 2026-12-01. New analytic candidate strengthening of [triangle-free branch packing](triangle-free-branch-packing-agent3.md); independent review and priority pending.

## Main results

1. The earlier threshold for simple triangle-free d-regular branches can be halved, to d>=128. The conclusion is unchanged: arbitrary matchings of at most two forbidden pairs per edge admit an exactly uniform safe assignment law.
2. Let H be a finite simple graph of minimum degree D>=8192, with palette size d_v=deg_H(v) at v and arbitrary at-most-two-pair forbidden matchings. Put
       
       lambda_v = sum_{u in N(v)} 1/d_u,
       epsilon_v = sum_{uw in E(H[N(v)])} 1/(d_u d_w).
       
   The same uniform safe law exists in either of the following regimes:
   - lambda_v<=1 and epsilon_v<=1/360 for all v (in particular all regular graphs with at most d^2/360 edges in each open neighborhood).
   - lambda_v<=3/2 and epsilon_v<=1/4000 for all v (includes many nonregular triangle-free graphs, and some graphs with triangles).

   For example every simple (r,s)-biregular bipartite graph with min(r,s)>=8192 and max(r,s)/min(r,s)<=3/2 is covered, as are nonbipartite triangle-free near-regular graphs. The latter is not reducible to the previous bipartite theorem.

Each result implies ordinary and correspondence fractional degree-packing of every nontrivial edge subdivision, by the degree-two transfer lemma in the previous manuscript. The general characterization remains open.

## A sharper product comparison

Use the exact-uniform-marginal soft Gibbs law mu_t of the preceding manuscript, with t<1 and independent starting vectors p_v. The log partition minimization, strict convexity, coercivity and continuity are identical for arbitrary finite palette sizes d_v: use the per-palette zero-sum gauge. Start at p_v(a)=1/d_v for t=0. To prove a bound p_v(a)<C/d_v, work at the first possible equality, so that all p_v(a)<=C/d_v.

As before, represent the soft weight by independent edge coins and condition the product law P on avoiding activated conflicts. If the local lemma holds with parameters x_e, then for any event F depending on k distinct vertex variables z_i, the comparison bound is

       mu_t(F) <= P(F) product_{e meeting {z_i}} (1-x_e)^(-1).

Crucially, a tail event requiring at least k activated vertices can be union bounded over k-subsets *before* applying this comparison. The loss is then incurred only for those k variables, rather than all d variables in the neighborhood. The proof of the comparison is the same local-lemma induction given in the earlier manuscript.

## 1. Improved regular triangle-free threshold

Take d>=128, C=16/5, x_e=36/d^2, z=1/3, and L=C/z=48/5. Each activated conflict has probability at most 2C^2/d^2, and meets at most 2d-2 others. The LLL inequality reduces to

       36(1-36/d^2)^(2d-2) >= 512/25.

At d=128 this holds by direct rational arithmetic. The left side increases for d>2: differentiate its log and use log(1-y)>=-y/(1-y).

For a fixed star center v and exterior assignment w, write Z_u and s_u as in the previous proof. A bad external normalization Z_u<1/3 implies at least k=ceil(5d/24) distinct neighbors of u have selected an active edge label, each with product probability at most 2C/d. By the sharper comparison above, with R(d)=(1-36/d^2)^(-d),

       mu_t(Z_u<1/3) <= binom(d-1,k)(2C R(d)/d)^k.

A union bound over the d neighbors gives a failure bound U(d,k). We claim U(d,k)<1/160 for all d>=128.

For 128<=d<=160 one may weaken k to 27. For fixed k=27 extend d to reals via the falling-factorial expression

       U(d,27) = d(2C)^27/27! * product_{i=1}^{27}(1-i/d) * R(d)^27.

Since (log R)' <= -36/d^2, multiplication of its log derivative by d^2 bounds that derivative's sign by

       d + 378 d/(d-27) - 27*36 < 0

on this interval (use d<=160 and d/(d-27)<=128/101). At 128 the exact bound is <1/160.

For d>=160, R(d)<=13/10, since log R<=36/(d-36/d) and exp(y)<=1/(1-y) for y<1. The elementary binomial bound gives

       U(d,k) <= d (2e C R(d)/k)^k <= d (7/10)^(5d/24).

Here k>=5d/24 and e<11/4. The final function decreases on d>=160, and at 160 it is bounded by 160(7/10)^33<1/160. Thus the good exterior event G that every Z_u>=1/3 has probability pi>159/160.

On G all s_u(a)<=L/d. Triangle-freeness gives the star formula of the preceding proof. Its denominator is at least 1-2CL/d, hence mu_t(v=c|w)<=B/d where B=C/(1-2CL/d). The matching property gives

       E_mu[1_G sum_u s_u(c)] <= 1/(1-B/d),

as before by comparing the partner marginal conditional on any v-label other than c. Jensen now yields

       1/d >= p_v(c) pi exp(-1/[pi(1-B/d)(1-L/d)]).

For d>=128, B/d and L/d decrease. At 128 the exponent's absolute value using pi=159/160 is <23/20. Since exp(23/20)<159/50=C*(159/160), the right-side multiplier of p_v(c) is >1/C. This rules out first equality p_v(c)=C/d. The soft-to-hard limit then proves the d>=128 theorem. Exact rational checks appear in the companion checker.

## 2. Arbitrary degrees with local harmonic bounds

Assume d_v>=D=8192, lambda_v<=Lambda<=3/2 and epsilon_v<=Epsilon. Use C=5, x_uv=64/(d_u d_v), z=19/20, L=16/3 (strictly larger than C/z). Each activated event has probability <=50/(d_u d_v). The sum of x-values of events incident to a vertex is <=64/D, since each vertex v has d_v neighbors of degree >=D. Therefore for each edge the product of (1-x_f) over dependent events is >=1-128/D, and

       x_uv product_{f dependent with uv} (1-x_f) > 50/(d_u d_v).

For a k-variable event the LLL comparison inflation is at most (101/100)^k: indeed at each variable the product of inverse (1-x_e) has log <=64/[D(1-64/D^2)]<1/101, and exp(1/101)<=101/100.

For each u in a star N(v), bad normalization Z_u<19/20 requires k>=ceil(d_u/100) distinct exterior neighbors selecting active labels. Product probability for each is <=10/D. Union bound over subsets after the k-variable comparison gives

       mu_t(Z_u<19/20) <= binom(d_u,k)(101/(10D))^k
                      <= (1010e/D)^k < 2^(-d_u/100).

Because sum_{u in N(v)} 1/d_u=lambda_v, the star-good event G obeys

       1-pi <= lambda_v sup_{r>=D} r 2^(-r/100) < 1/1024.

The function in the supremum is decreasing on r>=8192, so the bound is immediate at D. On G all residual label probabilities satisfy s_u(a)<=L/d_u.

### Inner edges of the star

Unlike in the previous proof, the neighbors may be adjacent. Given exterior assignment w, define an independent reference law Q on v and its neighbors with v-law p_v and u-law s_u. The conditional Gibbs law is Q weighted by all soft factors on edges inside the closed star; its normalizing factor is <=1. Write s_u(c) for the residual probability of the unique forbidden partner of c on vu, or zero. Set

       a=2L^2 Epsilon,
       A=a+(2CL Lambda+C)/D.

Under Q, the union of activated conflicts on inner edges among the neighbors has probability at most a, because each edge uw contributes <=2L^2/(d_ud_w). The star edges incident to v have union bound <=2CL Lambda/d_v.

Pin a neighbor u to the partner of c. Then the inner edges not incident to u still contribute at most a to the union bound. The inner edges incident to u contribute at most

       L sum_{j in N(v) intersect N(u)} 1/d_j

by the matching property. The v-u edge contributes at most C/d_v under the pin, and other v-edges still have total at most 2CL Lambda/d_v. Since the normalizer of the conditional Gibbs law is <=1, this shows on G

       mu_t(u=partner(c) | w)
           >= s_u(c) [1-A-L sum_{j in N(v) intersect N(u)}1/d_j].

The inequality is valid even when the bracket is negative; if no partner exists we count both sides as zero. Rearrange, integrate on G, sum over u, and use exact uniform marginals:

       (1-A) E_mu[1_G sum_u s_u(c)]
           <= sum_u 1/d_u + sum_u (L/d_u)L sum_{j in N(v) intersect N(u)}1/d_j
           <= Lambda + a.                                  (1)

The last double sum counts each inner edge twice. This summed penalty avoids discarding a separate set of high-codegree neighbors.

Conditional on v=c under the independent reference law, the star-edge soft weight has mean

       F_c^0(w)=product_u (1-t s_u(c)).

Reweighting the neighbor variables by these star-edge factors preserves independence, and each modified probability is at most (L/d_u)/(1-L/D). The remaining inner-edge soft weight has expectation >=1-a/(1-L/D)^2 by another union bound. Hence on G, using the full normalizer <=1,

       mu_t(v=c | w) >= p_v(c) F_c^0(w) [1-a/(1-L/D)^2].

As in the triangle-free argument, F_c^0>=exp(-sum_u s_u(c)/(1-L/D)). Let pi0=1023/1024. Provided A<1 and a<(1-L/D)^2, integrate and use Jensen with (1):

       1/d_v >= p_v(c) pi0 exp(-J) P0,
       J = (Lambda+a)/[(1-A) pi0 (1-L/D)],
       P0=1-a/(1-L/D)^2.                                   (2)

Thus the uniform-marginal soft law stays strictly below p_v(c)=5/d_v if pi0 exp(-J) P0>1/5. This is an explicit general two-parameter sufficient criterion, with D=8192 (larger D only improves the bound).

For Lambda=1 and Epsilon=1/360, exact rational calculations give A<1, J<7/5, P0>21/25, and exp(7/5)<41/10. Then pi0*(21/25)/(41/10)>1/5.

For Lambda=3/2 and Epsilon=1/4000, similarly J<25/16, P0>197/200, exp(25/16)<24/5, and pi0*(197/200)/(24/5)>1/5.

In both regimes, continuity rules out first equality. The LLL lower bound on safety is the fixed positive product of (1-x_e) for the finite graph, uniform in t. Under mu_t a conflict on e has probability <=(1-t)/P(S), tending to zero. A convergent subsequence of the finite-dimensional probability laws gives the desired hard safe law with uniform marginals.

## Scope and reproducibility

All statements are analytic and hold for any finite graph in the indicated parameter regimes. The exact numerical checks are small rational inequalities, not simulations or graph enumeration. The checker uses only Python's standard library. The monotonicity arguments above extend the checks to all degrees. Independent review and literature priority are still pending. The theorem does not assert universal packing for all graphs with minimum degree 8192; for example the complete branch obstruction from the previous manuscript remains. The ordinary and DP arbitrary-graph characterization in Problem 29 remains open.
