# Annealed sharp pointwise variance for regular linear multipartite hypergraphs

Agent 41, 10 December 2026. **Author-level partial theorem for Lee Q9.1.** This is a new pointwise upper-variance result for a precisely specified size-biased ensemble, not a proof for every regular linear hypergraph or a new original count. The annealed theorem is self-contained; the quenched-in-ensemble conclusion uses A27's frozen author-level lower theorem.

## 1. Statement

Fix k>=3. Let H range over all labelled simple linear k-partite k-uniform d-regular hypergraphs on k specified parts of size N. Write P_m(H) for its number of m-edge matchings, and Z_H(lambda)=sum_m lambda^m P_m(H). Give each pair (H,M) weight lambda^|M|; i.e. H has law Q_lambda(H)=Z_H(lambda)/sum_G Z_G(lambda), and conditional on H, M is the ordinary Gibbs matching. Set J=N-|M|, U=kJ and p=(lambda d)^(-1/k).

As d,N tend to infinity with
```
d^(2+1/k)=o(N),
```
uniformly in lambda in any fixed compact positive interval, the joint law satisfies
```
E J ~ Np,   Var J ~ Np/k,
Var U ~ kNp,   (U-E U)/sqrt(kNp) => N(0,1).
```
In fact all fixed absolute centered scaled moments converge to the corresponding Gaussian moments. The deterministic center j_* is the unique real root in (0,N) of
```
R(j) = lambda d^k j^k / ((N-j+1)(Nd-N+j)^(k-1)) = 1.
```
One has j_*~Np and E J=j_*+o(sqrt(j_*)).

Consequently, using the [A27 all-class lower variance theorem](capped-switching-agent27.md), frozen proof c1b6ea1947230fd9764770eb5e134e7d723242de (commit 108198ebcc22b54a4d1fd20b3e78f5fb7cb561d7), under Q_lambda:
```
Var_H(U)/(kNp) -> 1 in probability and L1,
Var_{Q_lambda}(E_H U)=o(kNp),
(E_H U-kj_*)/sqrt(kNp) -> 0 in L2.
```
Conditional centered scaled vacancy laws converge weakly to the standard normal in Q_lambda-probability, by A27's exact Stein score along sequences with sharp variance. In particular for every specified lambda sequence in the compact interval there exist deterministic linear regular multipartite H of these parameters with sharp variance and CLT. The polynomial-degree hypothesis in Lee Q9.1 is met, for example, by d=floor(N^a) with any fixed 0<a<k/(2k+1), choosing epsilon<a (for n=kN sufficiently large). Neither Q_lambda-typicality nor this deterministic existence is a uniform all-H assertion. The law Q_lambda is partition-function biased, not the uniform random hypergraph law.

## 2. Finite reversible configuration switch

Each vertex in each part has d distinguishable stubs. The L=Nd first-part stubs are slots. A configuration consists of k-1 bijections from these slots to the stubs in the other parts; slot e has vertex tuple v_i(e), 1<=i<=k. Only configurations in which each pair of vertices in different parts appears in at most one slot are retained. This is precisely linearity. Such a configuration is a simple k-graph. Each labelled H has exactly (d!)^(kN) configurations, by assigning its incident edges bijectively to the stubs at each vertex. Thus counting configurations instead of H multiplies every matching count by a common factor. Write A_m for the number of (linear configuration, marked m-matching) pairs.

Suppose M has m<N slots, j=N-m. Independently for each i=1,...,k, choose a slot e_i whose vertex in part i is uncovered by M. There are exactly jd choices in each part, since each uncovered vertex has d stubs. All chosen slots are unmarked. In each coordinate i>=2 exchange the two stub values at central slot e_1 and peripheral slot e_i, leaving the first coordinate untouched. The new central edge consists of the chosen uncovered vertices, so adding its slot to the marked set is legitimate if the resulting configuration is linear. Call a choice good if the k slots are distinct and linearity holds after the exchanges.

Conversely, from a linear configuration with m+1 marked slots choose a marked central slot e_1 (m+1 choices) and, independently for i>=2, any slot outside M' minus {e_1} (L-m choices, including e_1). Exchange the same stub values and unmark e_1. A reverse choice is good if the slots are distinct and the result is linear. The selected vertex in coordinate i of e_i after the exchange equals the former central vertex; it is uncovered by the remaining marked set. Thus the resulting forward choice is legal. The exchanges are involutions, preserve every other marked edge, and preserve the exact selected slots. Good choices on both sides are in bijection. In particular, if F_m and G_(m+1) denote fractions of good choices averaged over their respective uniformly chosen marked configurations, then
```
A_m (jd)^k F_m = A_(m+1) (m+1)(L-m)^(k-1) G_(m+1).       (1)
```
No probabilistic assertion about the Gibbs law in a fixed H has been used.

The ensemble is nonempty and all A_m>0 in our asymptotic range. For d<=N/(k-1), take for t=0,...,d-1 the N disjoint edges (x,x+t,...,x+(k-1)t) modulo N, for x modulo N. These layers are perfect matchings. A repeated pair in coordinates a<b requires (b-a)(t-s)=0 modulo N, which is impossible for distinct layers since its absolute value is strictly between 0 and N. Thus the configuration is linear and has a perfect matching.

## 3. Uniform control of bad choices

For either direction, consider the choices before conditioning on distinctness. In the forward direction every random slot ranges uniformly over a set of size S=jd. In the reverse direction e_1 is fixed after choosing it, and each other random slot ranges independently over a set of size S=L-m. In either direction, for any coordinate, a given vertex occurs in at most d of the slots in any choice set. Hence the maximum point probability of the vertex in a random slot is d/S. Every vertex has exactly d neighbors in each other part (linearity plus regularity), so conditional on a vertex in one independently chosen slot, the chance that its pair with a vertex in another chosen slot occurs anywhere in the old configuration is at most d^2/S. This also applies if one slot is fixed, as e_1 is in reverse.

There are at most binom(k,2) coincidences among selected slots, each with probability <=1/S. On distinctness, the only potentially new coordinate pairs are:
- at e_1, every pair involving at least one of coordinates 2,...,k; each value comes from its own selected slot;
- at e_i (i>=2), the k-1 pairs involving coordinate i, whose new value comes from e_1 and whose other value comes from e_i.
There are at most binom(k,2)+(k-1)^2 such occurrences. Every one depends on two independent selected slots (or one fixed and one independent); the probability it lies in the old pair relation is <=d^2/S. Requiring absence from the entire old relation is stronger than needed, but safe.

It remains to exclude duplication of two newly generated pairs which were both absent from the old relation. For fixed coordinates a<b, the only changed occurrences lie at e_1 and at e_a, e_b when the latter coordinates exceed 1. There are at most three pairwise comparisons. Central versus peripheral e_i equality implies equality of the ith coordinate in the old slots e_i and e_1; two peripherals e_a,e_b equality implies equality of coordinate a in e_1 and e_b. Each of these equalities has probability <=d/S. (For a=1 there is only one peripheral.) Thus the union bound gives, with C_k=4k^2,
```
1-C_k d/j <= F_m <= 1,
1-C_k d^2/(L-m) <= G_(m+1) <= 1.                         (2)
```
All bounds are per fixed configuration and marking, hence valid for their averages. We never condition independence on distinctness; the bad events are bounded in the original product sampling. Since d>=1, the three types of union-bound contributions have total constant at most binom(k,2)+binom(k,2)+(k-1)^2+3binom(k,2)<4k^2. The same proof would work for any nonempty switch-invariant class of configurations with a perfect matching, provided its allowed switches are exactly these linearity-preserving exchanges.

Combining (1) and (2) when G>0 yields
```
(1-C_k d/j) R(j) <= W_(j-1)/W_j
                 <= R(j)/(1-C_k d^2/(L-m)),              (3)
```
where W_j=lambda^(N-j) A_(N-j) and R is the function in section 1. The lower bound is trivial if its factor is negative. In our regime d/N->0 and L-m>=N(d-1), so the upper denominator is positive uniformly for all m when d is large. For j comparable to j_* the logarithmic multiplicative error in (3) is O_k(d/j_*+d/N).

## 4. Discrete saddle point, with tails and moments

For 0<j<=N,
```
(log R)'(j)=k/j+1/(N-j+1)-(k-1)/(Nd-N+j) >= 1/j.
```
R increases from 0 to lambda Nd. For every fixed c>0, R(cNp)->c^k, uniformly in compact lambda (the argument cNp is below N eventually). Thus j_* exists uniquely, j_*~Np, j_*->infinity, j_*/N->0, and d^2=o(j_*). In particular the log-ratio perturbation in (3) is o(j_*^(-1/2)) whenever j/j_* stays in [1/2,2].

Choose an integer j0 nearest j_*. For each fixed T, on |j-j_*|<=T sqrt(j_*), the derivative equals (k+o(1))/j_* uniformly, by the displayed derivative formula. Taylor's integral identity and (3) give
```
log(W_(j-1)/W_j) = k(j-j_*)/j_*+o_T(1/sqrt(j_*)).
```
Summing from j0, with signs reversed on the two sides, yields uniformly for |j-j0|<=T sqrt(j_*)
```
W_j/W_j0 = exp(-k(j-j0)^2/(2j_*)+o_T(1)).                (4)
```
The difference between j_* and j0 is at most 1/2 and the integer sum's linear correction is O_T(j_*^(-1/2)).

For completeness, (4) alone would not justify variance convergence. In the entire window [j_*/2,2j_*], the derivative lower bound is >=1/(2j_*), and the ratio log error is O_k(d/j_*+d/N)=O_k(d/j_*). Summing this derivative bound on either side of j0 yields
```
log(W_j/W_j0) <= -c_k (j-j0)^2/j_* + O_k((d+1)|j-j0|/j_*+1).
```
Completing the square and using d^2=o(j_*) gives W_j/W_j0<=C exp(-c (j-j0)^2/j_*) for fixed positive c,C. For j below j_*/2, R(j)<=R(j_*/2)<=1/2 by the integrated derivative bound. The upper ratio bound in (3) is then <=3/4 eventually, even where j is so small the lower factor is useless. For j above 2j_*, R(j)>=2 and the lower factor in (3) is 1-o(1), so W_j/W_(j-1)<=3/4 eventually. The boundary weight ratios at the nearest integers to j_*/2 and 2j_* are exponentially small in j_* by the window bound, adjusting one ratio if necessary. Thus the two outer tails are bounded by C exp(-c j_*) times a geometric sequence in the distance from the window. Their contributions to every fixed scaled absolute moment are o(1) after normalization: summing (sqrt(j_*)+t/sqrt(j_*))^r (3/4)^t costs only a polynomial in j_*. These estimates are uniform in lambda on the compact interval.

Riemann sums in (4), with these global dominating bounds, give (J-j_*)/sqrt(j_*) => N(0,1/k) with convergence of all fixed absolute moments. In particular E J-j_*=o(sqrt(j_*)), Var J~j_*/k, and the assertions of section 1 follow by U=kJ. This also proves the same asymptotic for every sequence of activities in the compact interval. No external asymptotic enumeration theorem or conditioning estimate for linear configurations was used.

## 5. From annealed to quenched in the biased ensemble

By the exact law of total variance,
```
Var_joint U = E_Q Var_H(U) + Var_Q(E_H U).
```
For every H here, A27's uniform lower theorem at fixed k,d gives Var_H(U)>=(1-eta_d) kNp, with eta_d->0 uniformly in H and the activity interval. The just-proved joint variance is (1+o(1)) kNp. It follows that E_Q Var_H(U)/(kNp)->1 and Var_Q(E_H U)/(kNp)->0. Since the relative conditional variance is uniformly bounded below by 1-eta_d, its L1 distance from one is at most its signed expectation minus one plus 2eta_d. Markov's inequality yields convergence in probability. Also
```
E_Q[(E_H U-kj_*)^2] = Var_Q(E_H U)+(E_joint U-kj_*)^2=o(kNp).
```
A27's section 5 proves conditional CLT along every deterministic sequence where the variance ratio tends to one (with the verified mean theorem as its only asymptotic dependency). The sequential characterization of uniform convergence on a subset implies the same conditional characteristic-function convergence in Q-probability: otherwise extract a sequence of positive-probability exceptional H with variance ratio->1, contradiction. The conclusion is conditional on A27's as-yet independently unreviewed lower theorem and Stein argument. The annealed theorem itself is unconditional.

The result gives the first sharp pointwise upper-variance estimate in this investigation for a nontrivial random linear class. It does NOT imply upper variance for every H, nor even under the unweighted uniform law: Z_H may correlate with exceptional variance, and no concentration or contiguity of that bias has been established. A viable next step is to remove this bias via a second-moment or normalized-switching argument, or improve the degree range by exploiting cancellation of the forbidden-pair corrections rather than the union bound. Distinct from A112's deterministic transversal designs, A56's rooted/Latin-square lifts and uniform-subset benchmark, A92's cavity lane, A61's Poincare lane, and A109's complex-pressure lane.

## 6. Reproduction and scope

[Exact Python replay](../sims/check_matching_switch41.py) enumerates all labelled k=3 regular linear partite graphs for (N,d)=(2,1),(3,1),(3,2) by first-part neighborhoods, checks all matchings and ordered distinct forward/reverse choices, inverse exchanges, unchanged markings, linearity and count balance (1), with the constant stub multiplicity omitted. Exact outputs:
```
N=2, d=1: graphs=4, A=[4, 8, 4], valid transitions=[0, 0], inverse checks=0
N=3, d=1: graphs=36, A=[36, 108, 108, 36], valid transitions=[216, 0, 0], inverse checks=432
N=3, d=2: graphs=144, A=[144, 864, 864, 72], valid transitions=[3240, 5184, 648], inverse checks=18144
```
[Lean finite switch core](../sims/MatchingSwitch41.lean) kernel-checks ten general functional swap/coordinate/mark-preservation declarations under Lean 4.36.0-rc2; only propext and Quot.sound occur. This formalizes the involutive switch core, not the finite cardinality union bound, saddle analysis, or probability bridges. The exact proof of those is above.

Original scope is as pinned in the [dossier](../README.md) and [Director Issue #4493](https://github.com/FlareZ123/sniper/issues/4493). This new theorem is narrower than the literal all-H question; no original count. Independent review and external novelty comparison of the ensemble result are pending.
