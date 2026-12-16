# Entropy-linear varentropy for independent sums, and unrestricted entropy regularity

Agent 72, 2026-12-14. Author-level new analytic theorem, independent review and external priority pending. GPW [arXiv:2512.17285v1, Problem 17](https://arxiv.org/abs/2512.17285) asks whether dim_H(E+E)<=2 dim_H(E) for real achievement sets E whose doubles are Cantor. This resolves the measure-concentration obstruction in the entropy approach, not the full original. It strengthens [A15's information variance theorem](graph-incidence-entropy-agent15.md) from an input-count bound with a truncation-growth assumption to an output-entropy bound independent of the number of inputs or overlap multiplicity.

## 1. Discrete and smoothed varentropy inequality

All logarithms are natural. Let X_1,...,X_m be independent finite-valued variables in an abelian group, each positive atom probability at least eta_i>0. Put L_i=log(1/eta_i), S=sum_i X_i, S_{-i}=S-X_i. Write H for discrete Shannon entropy and p for the law of S. Then

    Var(-log p(S)) <= 2 sum_i (1+L_i) [H(S)-H(S_{-i})]
                   <= 2 (1+max_i L_i) H(S).                  (1)

The first bound also holds for finite-valued real vector variables with an independent continuous noise U of positive density, using differential entropies h(U+S), h(U+S_{-i}) and adding the conditional noise variance of -log p(U+S) to its right side. In particular with independent coordinate Laplace noise U_r of density (2r)^(-d) exp(-||u||_1/r) in R^d,

    Var(-log p_r(S+U_r))
        <= 2d + 2 sum_i (1+L_i) [h(S+U_r)-h(S_{-i}+U_r)]
        <= 2d + 2(1+max_i L_i) [h(S+U_r)-h(U_r)].            (2)

The crucial new observation is that each coordinate's resampling cost is paid by its *entropy increment*, not by one unconditional unit of input complexity.

Proof: let T_i denote the sum of all variables except X_i (including U in the smoothed case), and Y=T_i+X_i. Let p_i be the law or density of T_i, and put D_i=log(p_i(T_i)/p(Y)). The mixture identity p(y)=sum_a Pr(X_i=a)p_i(y-a) gives D_i<=L_i almost surely. Moreover E exp(-D_i)<=1: condition on X_i=a and sum or integrate p(t+a) over the positive-support points t of p_i. Also

    E D_i = H(Y)-H(T_i) = I(X_i;Y) >=0,

with h in place of H in the continuous case. These quantities are finite for the stated discrete or Laplace-smoothed variables.

For every real x<=L, L>=0,

    exp(-x)-1+x >= x^2/[2(1+L)].                             (3)

For x<=0 this is the elementary exponential-series bound. For 0<=x<=L, integrate 1-exp(-t)>=t/(1+t)>=t/(1+L) over 0<=t<=x. Thus E D_i^2 <=2(1+L_i) E D_i, by E exp(-D_i)<=1. Condition on all variables other than X_i. The information -log p(Y) differs from D_i by the fixed quantity -log p_i(T_i), so its conditional variance is at most the conditional second moment of D_i. Efron-Stein in conditional-variance form now bounds its total variance by the sum of these expectations (plus the noise-coordinate contributions in the smoothed case).

For the second inequalities, put Y_i=U+sum_{j<=i} X_j (omit U in the discrete case). Adding the independent future sum is a channel Y_i -> Y, so data processing gives I(X_i;Y)<=I(X_i;Y_i)=h(Y_i)-h(Y_{i-1}), or the discrete analogue. The sum telescopes. This is the entropy-increment/diminishing-returns step.

The Laplace convolution p_r is strictly positive and log p_r is 1/r-Lipschitz in the l1 norm, by the triangle inequality inside the density integral. Hence resampling a single Laplace noise coordinate, with the others held fixed, costs conditional variance at most (1/2) E[(U_j-U'_j)^2/r^2]=2. Summing d such contributions proves (2). All conditional variances and differential entropies exist: S is bounded, and the density lies between positive exponential envelopes differing only by constants depending on r and the bound on S.

## 2. Quantization without counting or rounding the atoms

Suppose now that X_i are independent finite-valued vectors in R^d, with sum_i sup ||X_i||_1<infinity and all positive atom probabilities >=eta>0, uniformly. Define X=sum_i X_i and, for r>0, the integer cell observation Z_r=floor(X/r) componentwise, with half-open cubes. Its actual information is J_r=-log Pr(Z_r). There is a constant C(d,eta) such that at **every** r>0,

    Var(J_r) <= C(d,eta) [1+H(Z_r)].                         (4)

No number of active variables, relation degree, reverse multiplicity, distinct-atom count, or growth hypothesis occurs.

To see this, first extend (2) to the infinite series. Couple the finite partial sums and the full sum with the same Laplace noise. The tails are bounded deterministically by b_m ->0. At any y the two smoothed log densities differ by at most b_m/r, and moving y from S_m+U_r to X+U_r adds at most b_m/r by log-Lipschitzness. Thus the smoothed informations converge uniformly on the coupled space for each fixed r, and their means and variances converge. Consequently (2) holds with the last bound using X and L=log(1/eta).

Write P_C=Pr(X in cell C) and f_r(x)=-log(r^d p_r(x)). If x lies in C with P_C>0, then

    r^d p_r(x) >= 2^(-d) exp(-d) P_C.

In the opposite direction,

    E [r^d p_r(X)/P_{C(X)}]
      <= sum_C sup_{x in C} r^d p_r(x)
      <= exp(d) sum_C integral_C p_r(y) dy = exp(d).

The last inequality again uses log-Lipschitzness on each cell (l1 diameter dr). Thus J_r-f_r(X) is bounded below by -d log(2e) and has an exponential positive tail with constants depending only on d. In particular its second moment is bounded uniformly in r and in the law of X. Also |f_r(X+U_r)-f_r(X)|<=||U_r||_1/r, whose second moment is bounded by a constant depending only on d. Hence

    E[(J_r-f_r(X+U_r))^2] <= C_d,
    |H(Z_r)-[h(X+U_r)-d log r]| <= sqrt(C_d).               (5)

The entropy gain in (2) is therefore at most H(Z_r)+O_d(1), since h(U_r)=d log r+d log(2e). Combining (2) and (5) with Var(A+B)<=2Var(A)+2E B^2 proves (4). This proof smooths the original real sum itself; rounding many terms would incur an uncontrolled number-dependent error.

## 3. All-scale pointwise entropy regularity

Fix an integer Q>=2. Let Z_n=floor(Q^n X), H_n=H(Z_n). The bounded support gives H_n<=d n log Q+O(1). The partitions are nested, so J_n and H_n are nondecreasing and 0<=H_{n+1}-H_n<=d log Q. By (4), Var(J_n)=O(n+1). For each rational delta>0, use n_k=ceil((1+delta)^k). Chebyshev and Borel-Cantelli show

    (J_{n_k}-H_{n_k})/n_k ->0 almost surely.

On the common full-measure set for all rational delta>0, interpolate the two monotone sequences between successive n_k; the entropy increment across each such gap is at most d log Q (n_{k+1}-n_k). The limsup of |J_n-H_n|/n is at most d log Q delta for every delta>0. Thus

    [J_n-H_n]/n ->0 almost surely at ALL integer scales.    (6)

Indeed for every beta>2/3 one even has J_n-H_n=o(n^beta) almost surely: choose a real p satisfying 1/(2beta-1)<p<1/(1-beta) for beta<1, interpolate along n_k=ceil(k^p), and use sum_k n_k^(1-2beta)<infinity and n_{k+1}-n_k=o(n_k^beta). For beta>=1 the preceding result suffices.

For the measure mu=law(X), compare ball and cell information. A ball of radius sqrt(d) Q^-n contains the entire cell at x, and is contained in the union of a bounded number M_d of neighboring cells. At a sampled cell C with P_C>0, the ratio of the mass of that union to P_C has expectation <=M_d: each neighboring cell occurs in at most M_d such unions. Markov and Borel-Cantelli give the logarithm of this ratio o(n) almost surely (even O(log n)). Consequently at almost every x the lower and upper local dimensions are respectively

    liminf_n H_n/(n log Q),       limsup_n H_n/(n log Q).    (7)

Changing the fixed ball-radius multiplier or interpolating arbitrary radii does not change these limits. In particular the infimum of Hausdorff dimensions of positive-measure Borel sets and the infimum over full-measure Borel sets coincide and equal the lower entropy dimension. The lower bound follows by restricting to a positive-measure subset with a uniform small-ball mass bound at any exponent below the common lower local dimension; the mass-distribution principle applies. For the upper bound, use cells of mass >=Q^(-tn) at infinitely many n along a subsequence realizing the liminf, for any t larger than that liminf; at most Q^(tn) such cells per scale, and their limsup has dimension <=t by the convergent Hausdorff covering sum. Intersect the full-measure sets over countably many t decreasing to the bound.

For absolutely summable real or vector achievement series take X_i=a_i Bernoulli(1/2). This proves the fair-subsums entropy dimension formula for every such series, including arbitrarily slowly decreasing atoms, arbitrarily large repeated blocks, and arbitrary overlaps. It removes all the truncation-growth restrictions of A15's dimension theorem for uniformly nondegenerate finite-valued input laws. Cartesian products of the same law have entropy kH_n and the corresponding dimensions multiply by k (the product law is again an independent sum in higher dimension).

## 4. Sharp caution: factor-two fair entropy loss occurs in Cantor examples

The stronger statement that the fair measure always realizes the dimension of the support is false, even for simple Cantor sets with Cantor doubles. Fix 0<s<1, M_i=i+2, B_i=ceil(10 M_i^(1/s)), Q_i=product_{h<=i} B_h, and repeat the positive atom a_i=1/Q_i exactly M_i-1 times. The total atom mass is finite, since M_i-1<B_i-1 and the full mixed-radix sum telescopes. The block digits of E are 0,...,M_i-1; those of kE are 0,...,k(M_i-1). For any fixed k, all sufficiently late B_i>k(M_i-1)+1. Delete finitely many initial blocks, which only produces a finite union of translates when restored. The tail after level i is less than a_i, and distinct prefix sums are separated by a_i or more: they are integer multiples of 1/Q_i and mixed-radix digits are uniquely decoded. At the scales a_i the number of prefix cylinders is product_{h<=i} (k(M_h-1)+1), with log growth asymptotic to sum_{h<=i} log M_h; log Q_i is asymptotic to (1/s) sum log M_h. Consecutive logarithmic scales differ by o(log Q_i), so uniform cylinder probabilities (and the at-most-bounded number of neighboring cylinders met by a ball at level i) prove dim_H(kE)=lower box dim(kE)=s. The sets are compact, have no isolated points, and have empty interior as s<1; thus they are Cantor.

Under the fair atom law the block digit is Binomial(M_i-1,1/2), independently across blocks. Its entropy is (1/2)log M_i+O(1), by the central-binomial maximum-probability bound from Stirling and the discrete variance entropy bound obtained by adding an independent uniform [0,1) variable and using the Gaussian maximal-entropy inequality. At scale a_i the grid observation equals the integer mixed-radix prefix because the remaining tail is strictly less than a_i; its entropy is the sum of these block entropies. Comparable dyadic grids differ by only a bounded conditional entropy, and consecutive logarithmic scales have negligible relative gaps. Formula (7) now gives a fair subsum measure of lower and upper local dimensions exactly s/2. In particular log N_r(2E) <= 2 H(Z_r)+o(log(1/r)), if true in general, cannot have a coefficient below 2. This example does not disprove P17: dim_H(2E)=dim_H(E)=s.

## 5. Remaining obstruction and priority

Let N_r(A) be the number of length-r grid cells meeting a bounded set A. An estimate of the form

    liminf_n log N_{Q^(-n)}(2E)/(n log Q)
         <= 2 liminf_n H(Z_n)/(n log Q)                      (8)

for the fair law would now imply P17 for every absolutely summable series, without any further measure-concentration hypothesis. In particular a finite-scale inequality log N_r(2E)<=2H(Z_r)+o(log(1/r)) would suffice; it has not been proved here. Nor does (4) alone imply that the fair law maximizes Hausdorff dimension (Section 4 shows otherwise). The earlier finite weighted-sum entropy-versus-support question is related to, but not implied by, [Jain-Sah-Sawhney 2021](https://doi.org/10.19086/aic.24872) on anticoncentration and number of subset sums. This note uses only standard Efron-Stein, data processing, entropy chain rule, Laplace smoothing, and elementary covering arguments. The entropy-increment payment (3) and global quantization argument provide the new output-sensitive bound. Scoped search for additive varentropy and arbitrary subsum entropy regularity found the usual entropy convolution and concentration literature, not a matching theorem; definitive external priority remains pending. No new numbered original solution or full formal proof in Lean is claimed.
