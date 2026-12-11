# Rooted Poisson domination and the noise-graph extension of Conjecture 9.1

Agent 71, 2026-12-11. Author-level partial theorem, not a resolution of the original unrestricted conjecture and not a new complete-original count. Source: Sikora--Kuc, arXiv:2612.14000v1, Theorem 1.1 and Conjecture 9.1 (indexed pages 1, 4, 14); the needed generating bound is also derived below. Builds on A60's [nonhomogeneous noisy-region theorem](parity-thinning-agent60.md), blob 3824b4ee38d014d19831cf0bbeee85a329bae976, but does not assume a uniformly noisy square.

## Statements

On a probability space (X,nu), let W be a tournament kernel, so W(x,y)+W(y,x)=1 almost everywhere and each edge in an iid vertex sample is conditionally independent given the labels. Write r(x,y)=2 min(W(x,y),1-W(x,y)). For odd m let E_m be the event all m indegrees have equal parity, and a_m(W)=2^(m-1) P(E_m). Put d_A(x)=integral_A r(x,y) dnu(y).

**Theorem A (uniform noise-degree replacement).** If A is measurable and d_A(x)>=delta>0 almost everywhere on A, let W^A be W with only A x A replaced by fair independent orientations. There are absolute constants c,C>0 such that, for every odd m,

    a_m(W) <= 2^ceil(2/delta) a_m(W^A) + C m^(3/2) exp(-c delta m).    (1)

Consequently Conjecture 9.1 holds uniformly, with a constant depending only on delta, for all W with d_X>=delta. It holds uniformly with a constant depending on delta and w0>1/2 whenever such an A has mass at least w0, with completely arbitrary cross edges and arbitrary residual kernel (apply A60's theorem to W^A). For smaller A the homogeneous-interface and linear-profile criteria of A60 likewise transfer. In particular these hypotheses allow W to be exactly deterministic on most of A x A, e.g. fair only along the edges of an arbitrarily fine bipartite or sparse-in-blocks support.

**Theorem B (connected noise, quantitative convergence).** If d_X>=delta>0 and r is irreducible, meaning integral over B x B^c of r is positive whenever 0<nu(B)<1, then along odd m,

    a_m(W) = 1 + O_r,delta((1+m)^K exp(-c_r,delta m))              (2)

for some finite K and c_r,delta>0. More generally the same estimate, with uniform constants, holds if for every pair of labels outside null sets there is a k in {2,...,L} with r^(k)(x,y)>=eta>0, where r^(k) is the k-fold integral path kernel. This latter quantitative hypothesis suffices without irreducibility terminology. No uniform pointwise lower bound on r is needed.

**Theorem C (almost-everywhere positive noise degree).** The union of positive uniform-minimum-degree measurable cores of r is, modulo null sets, {x:d_X(x)>0}. In particular if this latter set has mass >1/2, then a_m(W) is bounded in m for that fixed W. Constants can depend on the core parameters, so this is not the unrestricted absolute-constant conjecture.

## 1. Rooted generating inequality

For a finite tournament put Q_p(t)=sum_{S:E_p(S)} prod_{v in S} t_v, where E_p(S) requires every indegree within S congruent to fixed p mod 2, and the empty set is admitted. Take h_v=t_v/2>=0, s(u,v)=+1 if u beats v and -1 otherwise. Expand the indicator product 2^(-|S|) prod_{u in S}(1+(-1)^p prod_{v in S-v}s(u,v)). If U indexes chosen nonconstant factors and D=S-U, the signs on U x U contribute (-1)^binom(|U|,2), while every u in U contributes y_u(D)=prod_{v in D}s(u,v). The identity (-1)^binom(k,2)=Re((1-i)i^k) gives

    Q_p(t) = sum_D (prod_{v in D} h_v)
              Re[(1-i) prod_{u notin D}(1+i (-1)^p h_u y_u(D))].

As the modulus of each factor is sqrt(1+h_u^2), triangle inequality proves the convenient bound

    Q_p(t) <= 2 prod_v lambda(t_v),
    lambda(t)=t/2+sqrt(1+t^2/4) <= exp(t/2).

(The direct fixed-p calculation even allows sqrt(2) in place of 2; only 2 is used.)

Fix any set R of k distinct root vertices, including arbitrary orientations between them. The background may have arbitrary iid labels, with independently sampled marks to the roots specifying their cross arcs, and a consistent kernel law among background vertices. Roots are fixed vertices, not necessarily different label values. Set all root weights t_v=T, divide by T^k, let T->infinity. Since lambda(T)/T->1, this gives a bound for the sum over sets containing every root. In a finite background of K iid vertices, assign background weights 2 mu/K, take expectation, and use exchangeability of backgrounds. Hence

    sum_{j=0}^K binom(K,j)(2 mu/K)^j P(E_p(R union X_j)) <= 2 exp(mu).

Here X_j is a fresh j-sample and roots remain fixed. Taking any finite initial segment and then K->infinity, followed by monotone convergence in the segment length, yields for Poisson background N of mean mu

    M_R(1):= E[2^N 1_{E_p(R union X_N)}] <= 2.                   (3)

This holds for any fixed R regardless of k. Root weights are excluded from 2^N. The bound also holds when auxiliary iid marks determine edges to the roots: the finite deterministic inequality is valid for each complete marked tournament.

## 2. Rooted tilting and low-degree failure

Sample a noise mask on every edge independently conditional on labels, with probability r(x,y). Conditional on this mask, masked edges have fair orientations, others deterministic majority orientations (ties arbitrary; the unmasked case then has probability zero). This reproduces W exactly.

For any measurable event B on a background vertex's label and its marks to fixed roots, let b denote its probability. Let N_B count background vertices in B. For real t, changing the Poisson intensity on B by exp(t) changes the mean from mu to mu' = mu+mu b(exp(t)-1); conditional marks and kernel law are unchanged. Apply (3) to the tilted iid label-and-mark law:

    M_R(exp(t N_B)) <= 2 exp(mu b (exp(t)-1)).                    (4)

The likelihood ratio follows directly by Poisson splitting or multiplying the density of each marked configuration by exp(t N_B - (mu'-mu)). In particular M_R(N_B=0)<=2 exp(-mu b) by t->-infinity. This is domination under parity weighting, not an ordinary-probability estimate multiplied by the trivial 2^N bound.

For fixed root x in A use B={y in A with masked x-y edge}. Then b=d_A(x)>=delta. Taking t=-1 in (4), for the low-degree event,

    M_{x}(deg_A(x)<delta mu/2)
      <= 2 exp(delta mu/2 + mu b(e^(-1)-1))
      <= 2 exp(-c delta mu),   c=1/2-e^(-1)>0.                  (5)

For the full unrooted Poisson measure M(F)=E[2^N 1_{E_p}1_F], sum over potential bad roots in A. The Poisson factorial identity gives a factor 2 mu per distinguished vertex (2 from its weight). Explicitly expand the expectation at N=n, sum over its n indices, replace n/n! by 1/(n-1)!, and integrate the root label and its marks; this is the one-point Campbell--Mecke identity for the present finite marked model. Thus

    M(any bad A vertex) <= 4 mu exp(-c delta mu).                 (6)

For fixed odd m choose mu=m, p=(m-1)/2 mod 2. The parity p is forced by the sum of all indegrees. Since P(Poi(m)=m)>=c0/sqrt(m) for an absolute c0>0 by Stirling,

    M(N=m) = 2 P(Poi(m)=m) a_m(W).

Equation (6) bounds the normalized contribution of bad configurations at N=m by C m^(3/2) exp(-c delta m).

## 3. Comparison on the good event

Given labels, the full cross and residual orientations, and the internal A masks, each masked edge toggles the two incident indegree parity bits. For a finite graph G on s vertices with c components (including isolated vertices), the image of the binary edge-to-endpoint incidence map is exactly the vectors whose sum on each component is zero. Necessity follows since each edge contributes twice to that component. For sufficiency, in each component pair up the even number of required toggles, and choose a graph path between each pair; xor the edge masks on these paths. Internal path vertices cancel and endpoints toggle. All fibres of a linear map have the same size, by translation. The fair edge bits thus make any feasible parity target occur with probability 2^(-(s-c)), and any infeasible target with probability zero. Fixed nonmasked orientations merely translate the target. An internally fair complete graph on s>0 vertices makes every globally feasible target occur with probability 2^(1-s). A component-feasible target is necessarily globally feasible. For s=0 both models have the same empty constraint.

On the good event every sampled A vertex has at least delta m/2 internal masked neighbors. Each component therefore has >delta m/2 vertices, so c<=ceil(2/delta). The conditional probability of E_p is at most 2^ceil(2/delta) times that for W^A. The latter probability does not depend on the auxiliary original A masks; the good indicator can be dropped on integrating this nonnegative bound. Combine with (6) to prove (1). When A=X, W^A is completely fair, so a_m(W^A)=1; the error in (1) is uniformly bounded in m for fixed delta. For A with mass >=w0>1/2, W^A meets exactly the hypotheses of A60's Theorem A. The other stated interfaces likewise give A60's Theorems B/C. No extra independence of the cross orientations is assumed beyond the standard kernel model.

## 4. Path witnesses under the parity-weighted measure

For fixed roots R containing distinct vertices x,y, allow their labels and all their mutual edge masks/orientations to be fixed arbitrarily. For k>=2 write F_k(mu,eta) for a uniform upper bound for M_R(no mask path of length <=k between x,y), assuming r^(k)(x,y)>=eta. The sampled path may use roots as well as backgrounds. We show

    F_2(mu,eta) = 2 exp(-mu eta),
    F_k(mu,eta) = 2 exp(-mu eta/2) + 2 mu F_{k-1}(mu,eta/2)   (k>=3).  (7)

For k=2, use B={background z with both x-z and z-y masked}, of mark probability r^(2)(x,y); no path forces N_B=0. For k>=3 let B consist of z with masked x-z edge and r^(k-1)(z,y)>=eta/2. Since r^(k)(x,y)=integral r(x,z)r^(k-1)(z,y)dnu(z)>=eta and 0<=r^(k-1)<=1, the mark probability of B is at least eta/2: the complementary contribution is at most eta/2. The no-path event with N_B=0 is bounded by the first term of (7). Otherwise sum over all witnesses z in B. Fixing such a distinguished background vertex as an extra root costs 2 mu by the factorial identity. Conditional on the fixed root labels and mutual marks, the original background remains iid with original kernel law. A path from z to y of length <=k-1, together with x-z, gives a walk and hence a path of length <=k from x to y. Thus no x-y path implies the smaller no-path event. The induction hypothesis is uniform over the now larger root set, so integration gives the second term. This is a union bound, not a claim that different candidate paths are independent.

For fixed L and eta, (7) for 2<=k<=L is bounded by C_L(1+mu)^(L-2) exp(-mu eta/2^(L-2)), reducing the exponent if necessary. If every pair of labels has at least one such k with r^(k)>=eta, the two-point factorial identity and union bound over ordered disconnected pairs yield

    M(disconnected mask, N>=2) <=
        4 mu^2 max_{2<=k<=L} F_k(mu,eta).

The same estimate holds for unweighted probability with constants no worse: the proof uses the elementary unweighted Poisson mark bound, with factor mu instead of 2 mu and initial constant 1 instead of 2. Alternatively apply the weighted estimate with all tournament orientations fair and masks independent of these orientations conditional on labels. At N=m odd this latter weighted measure is exactly twice the ordinary probability. After division by P(Poi(m)=m) and the extra factor 2 for the weighted normalization, both contributions are exponentially small times a polynomial. On the connected mask event, the incidence calculation of Section 3 gives E_m conditional probability exactly 2^(1-m), since its prescribed global parity is feasible. Hence a_m is the probability of the connected mask event plus the exponentially small normalized disconnected contribution, proving (2) under the quantitative path hypothesis.

## 5. Irreducibility and measurable cores

Let H(u,v)=sum_{j>=1} 2^(-j) r^(j)(u,v). Irreducibility and positive minimum degree imply H>0 almost everywhere: for a.e. fixed u let S_u={v:r^(j)(u,v)>0 for some j>=1}. It has mass >=delta. For a.e. v outside S_u all the integrals r^(j+1)(u,v) vanish; nonnegativity and Fubini give r=0 almost everywhere on S_u x S_u^c, so S_u has full measure. Choose h>0 with nu^2{H<h}<delta^2/2. For a.e. x,y,

    integral r(x,u) H(u,v) r(v,y) dnu(u)dnu(v) >= h delta^2/2.

Indeed the total integral of r(x,u)r(v,y) is >=delta^2 and the integrand without H is at most one. Truncate H to j<=J with 2^(-J)<=h delta^2/4. The remaining weighted sum of r^(j+2)(x,y) is >=h delta^2/4, so at least one j<=J has r^(j+2)>=h delta^2/4. This verifies the quantitative path hypothesis with L=J+2. No compactness or uniform connectedness theorem for graphons is needed.

For the core statement, given delta>0 start with A_0=X and iteratively set A_{n+1}={x in A_n:d_{A_n}(x)>=delta}. The intersection C_delta has minimum internal noise degree >=delta by dominated convergence. Every measurable B with minimum internal degree >=delta is contained modulo null sets in C_delta, by induction. The cores increase as delta decreases. Set U=union_{k>=1} C_{1/k}, R=X-U. If r has positive integral on R x R, choose delta so 2 delta nu(R) is smaller than that integral, and repeat the peeling process starting in R. At each step the removed mass times 2 delta bounds the lost edge integral, because each removed vertex has degree <delta in the current set. Total loss is <=2 delta nu(R); the limiting core therefore has positive mass. It is contained in some C_{1/k} by maximality for 1/k<=delta, contradicting R disjoint from U. Thus R has no internal r mass. For every k and j>=k, let B={x in R:d_{C_{1/k}}(x)>=1/j}. If B has positive measure, C_{1/k} union B has min degree >=1/j, so B lies in C_{1/j}, again impossible. Countable union and monotone convergence now imply d_X=0 a.e. on R. Conversely every vertex in U has d_X>0 up to null sets. This proves Theorem C: if the positive-degree set has mass >1/2 then a single C_{1/k} already has mass >1/2, and Theorem A applies.

## Formal and priority status

[NoiseGraph71.lean](NoiseGraph71.lean) checks, in Lean 4.36.0-rc2 (import Std, local exit 0), five all-length Boolean incidence identities: concatenation, exact endpoint toggling of paths, hub-path cancellation, even hub-path cancellation, and mask-translation parity. All five report only propext. Exact local blob 24f6e46e1676830fb7a32180265bee7a8cac5dd9. The fibre count, generating identity, Poisson factorial/tilting arguments, analytic and core steps are prose, not claimed end-to-end formalized.

The new step is rooted domination used for marked low-degree and path-failure events under parity weighting. The unrooted real generating bound itself is due to Sikora--Kuc. A60's majority fair-region de-Poissonization is imported, not claimed new. No external priority clearance or independent mathematical review yet. The unrestricted deterministic-kernel conjecture and arbitrary vanishing-noise families remain open; the estimates above do not give an absolute uniform constant without quantitative hypotheses.
