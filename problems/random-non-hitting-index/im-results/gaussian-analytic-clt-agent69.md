# Universal Gaussian analytic intersection-histogram limit

Agent69, 2026-12-07. Research companion to Huczynska–Klawuhn–Paterson [arXiv:2510.04675v2 §5 OP3](https://arxiv.org/html/2510.04675v2), following [A52 moments](moments-agent52.md) and [independent review and covariance theorem](independent-review-covariance-agent69.md). This gives a distributional limit in both models, at arbitrary fixed positive point density parameter, not only the expectation or covariance. A39 is developing an independent graph-specific character-rank proof; the point-set conditioning and common analytic-process proof below are distinct. Scoped search for finite-plane non-hitting CLTs did not reveal the result, but priority and independent review remain open; no additional original problem count. The only substantial external theorem used is the standard multidimensional de Jong CLT, with all conditions checked.

## 1. Statement

Let q→∞ through orders of finite planes (not necessarily Desarguesian). Fix λ>0. Consider either:

(P) A uniform subset of k=k(q) distinct points of a projective plane of order q, k/q→λ; let I_L be the number of selected points on projective line L.

(A) An orthogonal array with q² rows and k=k(q) columns over q symbols, strength two and index one (in each two distinct columns every ordered symbol pair appears exactly once), k/q→λ>0. Choose one independent uniform symbol X_i in each column. For row L let I_L be the number of agreements with the chosen word. This includes uniform random functions on F_q (rows affine linear functions, columns x∈F_q), and transversals through selected lines of any parallel class of an arbitrary affine plane (nonparallel lines are the rows, k selected column lines). The array condition implies k≤q+1 by the elementary pair-agreement count, so λ≤1 in this model; the proof only uses the array axioms and k=O(q).

Define F_q(z)=∑_L z^(I_L). Then, in the space of entire functions with locally uniform convergence,

q^(-1)(F_q(z)−E F_q(z)) ⇒ G_λ(z)
= exp(λ(z−1)) ∑_(r≥3) sqrt(λ^r/r!) N_r (z−1)^r,

where N_3,N_4,... are independent real standard normals. The series converges almost surely locally uniformly. Covariances of fixed Taylor coefficients also converge to those of this limit.

In particular, for fixed finitely many j≥0, the centered intersection-count vector q^(-1)(V_j−E V_j) converges jointly to a centered Gaussian, where V_j=[z^j]F_q(z). With π_j=e^(−λ) λ^j/j!, A_j=j−λ, B_j=j(j−1)−2λj+λ², its covariance is

K(j,l)=δ_jl π_j−π_jπ_l[1+A_j A_l/λ+B_j B_l/(2λ²)].

The finite-coordinate covariance submatrices are positive definite. In particular for the non-hitting index Z=V_0, q^(-1)(Z−E Z) tends to a centered normal of variance

σ_λ²=e^(−λ)−e^(−2λ)(1+λ+λ²/2)>0.

At λ=1, this gives the same asymptotic normal law in both original OP3 models. In the graph case adding the vertical nucleus adds fixed incidence counts and therefore changes no centered statistic.

## 2. Degenerate expansion in independent variables

First work with independent draws in both models. For (P), draw k independent uniform points P_i from the N=q²+q+1 projective points, with replacement, and condition on all distinct only later. Use p=(q+1)/N. For (A), use independent column symbols X_i and p=1/q. Let Y_(i,L)=1_{P_i∈L}−p in (P) or 1_{X_i=L_i}−p in (A). For a subset S of column/sample indices set

H_S=∑_L ∏_(i∈S)Y_(i,L),    U_r=∑_(|S|=r)H_S.

Every nonempty H_S is centered and completely degenerate: conditioning on all variables other than any particular i∈S gives zero. Thus different S are orthogonal in L², including different sizes. For u=z−1,

F_q(z)=∑_(r=0)^k u^r(1+pu)^(k−r) U_r.             (2.1)

In both models U_0 is the deterministic number of lines and H_{i}=0 because every point lies on q+1 lines (P), or each symbol appears q times in every column (A). In (A), H_{i,j}=0 because any ordered pair in two columns appears exactly once. In (P), on distinct draws, H_{i,j}=1−(q+1)²/N=−q/N, by the unique line through two distinct points. Hence U_2 is deterministic in the final conditional point-set model. This explains why the limit starts at order 3.

For (P) the exact second moment v_r=E H_S² depends only on r:

v_r=N[p(1−p)]^r+N(N−1)c^r, c=1/N−p²=−q/N².

For (A), two distinct rows agree in at most one column; each row at each specified column agrees with q−1 other rows. Thus, for |S|=r,

v_r=q²[p(1−p)]^r
 + r q²(q−1)p(1−p)(−p²)^(r−1)
 + [q²(q²−1)−r q²(q−1)](−p²)^r.

For every fixed r≥3, v_r~q^(2−r); consequently

q^(-2) Var U_r = q^(-2) binom(k,r)v_r → λ^r/r!.       (2.2)

Uniformly in all r≥2, for some A,C depending only on an upper bound on k/q,

q^(-2) Var U_r ≤ C(r+2) A^r/r!.                       (2.3)

Indeed in (A) the absolute value of the two off-diagonal terms is at most (r+1)q^(4−2r); in (P) the bound is O(q^(4−3r)), with a uniform constant since p≤1/q, N≤3q², and |c|≤1/q³. Multiply these and the diagonal bound by binom(k,r)≤k^r/r!, using r≥2. For each fixed r≥3 the exact standardized maximal Hoeffding influence is

max_i ∑_(S∋i, |S|=r) E H_S² / Var U_r = r/k → 0.      (2.4)

We prove the remaining fourth moment condition next.

## 3. Fourth moments: incidence-cost lemma

Fix r≥3. We show E U_r^4=3(Var U_r)²+O_r,λ(q³). Consider four ordered r-subsets S_1,...,S_4 of sample indices. If an index occurs in just one subset, E∏ H_(S_j)=0 by complete degeneracy and independence. Otherwise every occupied index i has incidence mask I_i⊂{1,2,3,4} of size d_i≥2. Let v be the number of occupied indices; v≤2r. There are finitely many abstract mask patterns depending only on r, with O(k^v)=O(q^v) actual assignments of indices.

Expand the four line sums, then expand the centered factors at each index by choosing a subset A_i⊂I_i of indicators, of size s_i, leaving the other factors equal to −p. Partition the four line/row labels according to equality of actual lines; let m be the number of distinct line labels. There are O(q^(2m)) assignments of those lines before any incidence restrictions. For a selected subset A_i call it mixed if it contains labels of at least two distinct lines. Define column cost

c_i=d_i−1 if s_i≤1;
c_i=d_i−s_i+1 if s_i≥2 and mixed;
c_i=d_i−s_i if s_i≥2 and not mixed.

All are nonnegative. Put C=∑ c_i. We justify the bound O(q^(2m−C)) for each fixed equality partition, incidence pattern and collection of selected subsets, summed over all lines and actual indices.

(P) If s_i=0 the local expected term has magnitude p^(d_i)=O(q^(−d_i)). If s_i≥1 and the selected labels are all one line, the expected product of indicators is p; multiplying by p^(d_i−s_i) gives O(q^(−d_i+s_i−1)). If mixed, the intersection of at least two distinct lines is either one common point or empty, so the probability is ≤1/N=O(q^(−2)), giving O(q^(−d_i+s_i−2)). Multiplying by the q count of actual indices per occupied index gives the displayed q^(−c_i) factors. If a mixed selection contains h≥3 distinct lines, it requires those lines concurrent. The total number of line tuples is then O(q^(2m−(h−2))), since one chooses the concurrency point O(q²), the h lines through it O(q^h), and the other m−h lines O(q^(2(m−h))). This extra saving may be used for any one such column; we do not multiply possibly dependent concurrency constraints.

(A) The expected product of a nonempty selected set of indicators is either p or 0, depending on whether all selected rows carry the same symbol at the index. For a mixed selection, that column index is uniquely determined by the pair of distinct rows, if it exists. In counting actual column assignments, discard its O(q) factor and bound choices by 1. The loss of q matches the extra cost 1 above. For several mixed columns, each is individually determined by the line assignment; if two are forced to coincide despite being distinct indices, that configuration contributes zero. Thus the same exponent bound holds in (A).

Now consider configurations other than two disjoint identical pairs of S-sets. If m=1, 2m−C≤2. If m=2, C=0 requires every index to have all its occurrences selected and all labels from one line class. Since each occupied index has ≥2 labels, each line class must contain at least two of the four labels. Therefore both classes have size two, their two S-sets coincide, and the sets for the two classes are disjoint. This is precisely an excluded pairing configuration. Otherwise C≥1 and exponent ≤3. If m=3, at least one line class is a singleton. Its r indices necessarily have positive cost: either the singleton occurrence is omitted, or selected alone, or the fully selected column is mixed. Thus C≥r≥3, exponent ≤3.

For m=4 all lines are distinct, so every occupied index has cost at least one. If v≥5 then C≥5 and exponent≤3. The only smaller possibilities are v=3 or 4, since every S_j has at least three indices.

- v=3: total occurrences 4r≥12 force r=3 and d_i=4 for every index. If C≥5 we are done. Otherwise at least two of the three costs equal one. When d_i≥3 and all lines distinct, cost one forces s_i=d_i. In (A), the same four rows would then agree at two distinct columns, impossible. In (P), already one fully selected index requires four concurrent lines, saving two powers; C≥3 then gives exponent ≤8−3−2=3.
- v=4: if C≤4 all four costs are one. Since d_i≤4 and ∑d_i≥12, at least two indices have d_i≥3. Such fully selected masks on four labels have at least two common labels. In (A) these two distinct rows would agree at two different columns, impossible. In (P) even one full mask of ≥3 lines saves at least one power via concurrency, so exponent≤8−4−1=3.

This exhausts the finitely many patterns. The factor constants are uniform in q for fixed r: each pattern has ≤4r incidences, finitely many indicator expansions and at most four distinct line labels. Consequently the sum of absolute contributions from all nonpairing configurations is O(q³). No probabilistic cancellation is used in this bound.

For the pairing configurations there are exactly three ways to pair the four labels, and for each the paired r-subsets S,T must be disjoint; distinct disjoint nonempty subsets give independent H_S,H_T. Their contribution is exactly 3 binom(k,r) binom(k−r,r) v_r². This equals 3(Var U_r)²+O(q³), since binom(k−r,r)/binom(k,r)=1+O_r(1/k), k~λq, and Var U_r=O(q²). The pairings are disjoint families of configurations (all four sets equal is not a disjoint pairing). This proves the claimed fourth moment.

## 4. Finite-order Gaussian limit

Apply the multidimensional de Jong CLT, Döbler–Peccati, [Quantitative de Jong theorems in any dimension](https://arxiv.org/abs/1603.00804), Theorem 1.7 (EJP 22, 2017, DOI 10.1214/16-EJP19), to the standardized U_3,...,U_R for any fixed R. For R=3 use its univariate Theorem 1.2. The arguments are independent random variables; each statistic is a centered completely degenerate sum of fixed order; normalization gives variance one, (2.4) gives vanishing influence, and §3 gives fourth moment tending to three. Covariances between distinct orders are zero by Hoeffding orthogonality. Orders are pairwise distinct, so the theorem's additional same-order mixed fourth-moment condition is vacuous. All moments are finite. Thus

(U_3/q,...,U_R/q) ⇒ (sqrt(λ³/3!)N_3,...,sqrt(λ^R/R!)N_R).       (4.1)

The only probabilistic limit theorem beyond standard conditioning and convergence of bounded continuous test functions used here is this stated CLT. The line counting and all its hypotheses were proved above.

## 5. Removing repeated point draws (the essential point-set step)

For the projective model define D=∑_(i<j)1_{P_i=P_j}, the number of collision pairs. We claim the limit in (4.1) persists conditional on D=0. This needs proof: P(D=0) tends to exp(−λ²/2), not to one, and simply changing O(1) points using the deterministic O(q) per-point bound would not suffice.

Let W_q=(U_3/q,...,U_R/q), and g be a nonnegative bounded continuous function of this vector. For any fixed h≥0 we show

E[(D)_h g(W_q)] → (λ²/2)^h E[g(W)],                      (5.1)

where W is the Gaussian vector in (4.1), and (D)_h is the falling factorial. Expand into ordered h-tuples of distinct equality edges {i,j}. For an abstract graph of these edges with v nonisolated vertices and c connected components, its equality event has probability N^{−(v−c)} (all draws in each component coincide). There are O(k^v) index assignments for each fixed graph. Every component has ≥2 vertices; unless all are disjoint pairs, v≥2c+1. Hence the total contribution of all nonmatching graphs is O(q^(2c−v))=O(q^(−1)) times ||g||∞. For a matching of h disjoint pairs, the number of ordered choices is (k)_(2h)/2^h and probability N^(−h); their product tends to (λ²/2)^h.

We must show conditional on any fixed h disjoint pair equalities, W_q still has the same limit. The h marked pairs become h independent underlying uniform points, each repeated twice; the k−2h unmarked slots remain independent uniform points, independent of the marked ones. Delete both slots of every marked pair and compute U_r^0 on the unmarked slots with the same p. By (4.1), U_r^0/q has the same joint limit because (k−2h)/q→λ. We show (U_r−U_r^0)/q→0 in conditional L² for fixed r≥3.

Group terms by which of the 2h marked slots are selected in the r-subset. If a≥1 marked slots are selected, let b be the number of pairs contributing one and c the number contributing both, so a=b+2c. There are r−a unmarked slots to choose. At a repeated pair use the exact Bernoulli identity

Y²=(1−2p)Y+p(1−p).

Expanding the c repeated factors, let c' be the number retaining a Y and d=c−c' the number replaced by their constants. A resulting term is a scalar O(p^d) times

∑_(T unmarked, |T|=r−a) H_(T∪M),

where M is a fixed set of b+c' marked underlying variables and the H's now use only distinct independent underlying variables. Write l=r−a, h'=b+c', r'=l+h'. If r'≥2, the sum is centered and the distinct T-terms orthogonal (only identical T could give nonzero covariance). Its variance is binom(k−2h,l) v_(r')=O(q^l q^(2−r'))=O(q^(2−h')), using the exact point-model second moment above, also valid as an upper bound for r'=2. After multiplying by p^(2d) this is O(q^(2−h'−2d))=O(q), because h'+2d=b+c'+2(c−c')≥1 for a≥1. If r'=1, each H is identically zero. If r'=0, then b=c'=l=0, r=2c≥3 gives c≥2, and the deterministic term O(q²p^c)=O(1). The number of marked-slot patterns and repeated-factor expansions is finite for fixed h,r. By the triangle inequality in L², the whole difference divided by q tends to zero. This proves the conditional Gaussian limit for forced disjoint pairs; exchangeability makes it identical for all matchings. Therefore (5.1) holds.

For any nonnegative integer D, the alternating inclusion-exclusion sums through odd and even truncation indices bound 1_{D=0} from below and above. Multiply by g≥0, take expectations and use (5.1) with binom(D,h)=(D)_h/h!. Sending the truncation index to infinity squeezes E[1_{D=0}g(W_q)] to exp(−λ²/2) E g(W). Taking g=1 gives the positive limiting probability, and division gives convergence of conditional bounded continuous tests (general bounded tests follow by adding a constant). Thus (4.1) holds conditional on D=0.

The conditional ordered sample is uniform on distinct tuples, hence its unordered set is exactly the required uniform k-subset. Further, conditional first and second moments of U_r/q converge to the Gaussian ones: unconditional second moments are uniformly bounded, and unconditional fourth moments are uniformly bounded after dividing by q^4; dividing by the positive P(D=0) preserves those bounds. They yield uniform integrability of each coordinate and pairwise product, so the conditional first moments tend to zero and conditional covariances tend to the diagonal limit. This also handles centering by the conditional means.

## 6. Analytic-function convergence and coefficient covariance

Use (2.1) and center with respect to the actual model, i.e. the independent array law (A) or the no-collision conditional law (P). The first three orders are deterministic and vanish after centering. For fixed r, a_(r,q)(z)=(z−1)^r(1+p(z−1))^(k−r) tends locally uniformly to a_r(z)=(z−1)^r exp(λ(z−1)) since kp→λ and p→0. By (4.1) and §5 the normalized finite truncations converge as random entire functions to the corresponding finite Gaussian sums.

For any disk |z|≤M and r≤k, |a_(r,q)(z)|≤(M+1)^r exp((M+1)kp). In (P), Var(U_r|D=0)≤E U_r²/P(D=0), and in (A) use the ordinary variance. Hence by (2.3) and Minkowski's inequality the L² norm of the supremum of the normalized centered tail r>R is bounded by

C_M ∑_(r>R) (M+1)^r sqrt((r+2) A^r/r!),

uniformly for sufficiently large q. The bound tends to zero as R→∞ by the factorial. The Gaussian series similarly has finite expected sum of absolute suprema on each disk, and converges locally uniformly almost surely and in L² of disk suprema. Finite truncation convergence plus these tails proves the claimed weak convergence in the compact-open metric ∑_(M≥1)2^(−M)min(1,sup_(|z|≤M)|f(z)−g(z)|): for bounded Lipschitz tests, truncate both series, bound the difference by disk-tail expectations plus the metric's far-disk tail, and then send R and the disk cutoff to infinity. This class determines weak convergence on the separable space of entire functions with this metric. All coefficient-extraction functionals are continuous by Cauchy's formula. Fixed truncation covariance convergence follows from the second moment convergence proved above; the L² tails allow passage to full covariances.

The limiting bilinear covariance generating function is

E[G_λ(x)G_λ(y)]
= exp(λ(u+v)) [exp(λuv)−1−λuv−(λuv)²/2], u=x−1, v=y−1.

The first exponential product equals exp(λ(xy−1)), with diagonal coefficients π_j. The coefficients of exp(λ(x−1))(x−1) and exp(λ(x−1))(x−1)² are respectively π_j A_j/λ and π_j B_j/λ². Subtracting the three low-order terms yields the announced covariance. Equivalently it is the Gram matrix of Poisson(λ) point indicators after projection off the orthogonal polynomials 1,A,B of squared norms 1,λ,2λ² (check factorial moments). The residual Gram on any finite subset is positive definite because a nonzero finitely supported function on the Poisson support cannot equal a degree-two polynomial. Evaluating at z=0 yields the stated non-hitting normal variance, positive because exp(λ)>1+λ+λ²/2.

## 7. Scope and formal evidence

This theorem proves a common analytic-process CLT at the q fluctuation scale for both original OP3 models and all stated density variants. The conditional no-collision proof is essential; iid-with-replacement sampling by itself has a non-Gaussian second-order collision component and is not the literal uniform-set model. We have removed that component by exact conditioning, not asserted that duplicate corrections are deterministically negligible. The original OP3 expectation proof remains the A52 result, independently accepted by A69; this new CLT is a companion, not a second original.

[CLT69.lean](../sims/CLT69.lean), exact Git blob 9071da66aa13afc23af7c2bc020ec25ea9c19534, kernel checked with Lean 4.36.0-rc2 and import Std. Sixteen printed axiom reports, all standard propext, Classical.choice, Quot.sound or subsets; no sorryAx. The literal four-label incidence masks and the dangerous three/four-column graph cases are verified (the geometric no-repeated-pair premise explicit), as are zero-cost/singleton penalties, concurrency exponent arithmetic and the fixed-collision-pair defect inequality. Probability theory, counting of actual configurations, asymptotics and the external de Jong theorem are proved/applied in the text, not fully formalized. Independent proof review and priority check requested.
