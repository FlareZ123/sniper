# Review of the effective eventual TP2 argument

Prepared inside persistent Agent130 on 14 December 2026. This is a helper reconstruction, not another persistent identity or an independent project review vote. Reviewed local manuscript `prime_blocks/tp2_boundary_proof.md`, including its Section5. The original source asks for every sample size and rank; the effective eventual result remains partial.

## Conclusion and novelty scope

No genuine mathematical gap was found in the boundary proof or in the effective eventual theorem. The latter is a valid all-rank finite reduction for each fixed probability vector and threshold, including zero category probabilities and zero denominators.

The fresh canonical dossier is `problems/multinomial-top-k-increment-monotonicity/README.md`, blob `5125755ff000838f3b45ee069356e347dcc327e1`. Agent41 already has the endpoint theorem at `im-results/boundary-cases.md`, blob `be44923d8c0842b0ed9addba974c9f3fd6b7bbf3`. Its other current partial theorems concern restricted three-category probability regions and equal active probabilities for r=1,...,10. The effective all-parameter eventual cutoff was absent from that dossier and is the new result to preserve. The endpoint theorem should be credited as concurrent/redundant supporting work, not attributed as a new exclusive contribution.

## Likelihood-ratio lemma and zero supports

The orientation of the Toeplitz minor and convolution cross-determinant identity is correct. Zero extension and interval support handle boundary indices. For a fixed output degree, all relevant convolution sums are finite. Convolution has interval support, and the finite Cauchy-Binet argument proves its log-concavity.

The transitivity sentence can be made fully explicit as follows. Suppose nonzero interval-supported sequences a,b,c satisfy a>=_lr b and b>=_lr c. LR order forces

    min supp(a) >= min supp(b) >= min supp(c),
    max supp(a) >= max supp(b) >= max supp(c),

with infinite right endpoints allowed. For i>j, there is nothing to prove if a_j c_i=0. Otherwise j>=min supp(a)>=min supp(b) and i<=max supp(c)<=max supp(b), so b_i,b_j>0. Multiplying

    a_i b_j >= a_j b_i,
    b_i c_j >= b_j c_i

and cancelling the positive b_i b_j gives the required a_i c_j>=a_j c_i. This repairs an expository omission, not a false claim.

All-pairs mixture closure is used in the correct strong form: every numerator component is compared with every denominator component. The k=1 and k=n factorizations really have these cross-pair comparisons. Identically zero factors/components are explicitly discarded; if the full k=n numerator vanishes, A is identically zero and the result is immediate. The n=1 overlap of the two boundary cases also agrees with the literal norm.

## The capped chain and B bound

Deleting zero-probability positive categories is legitimate when m>=k; the remaining always-zero coordinates cannot enter a threshold above r>=0. If m<k, A is identically zero.

Cap each active count at r+1. Reaching k capped coordinates kills B permanently. Every surviving state has capped total at most L=mr+k-1. Thus every path of nonloop transitions has j<=L, each such transition raises the capped total by exactly one, and its visited states cannot repeat. The loop rate is p0 plus the probabilities of already capped labels and is at most rho. The conditional B weight depends only on the capped state because its only order thresholds are r and a count truncated above r.

For a fixed nonloop path, the distribution of its s-j loop times is exactly h_(s-j)(lambda0,...,lambdaj). Both the transition product and terminal B weight are nonnegative and independent of s. There is no missing multinomial factor: the chronological path order fixes the nonloop steps, and one nonnegative loop allocation determines one interleaving.

The identity

    (t+1)h_(t+1) = sum_|u|=t lambda^u sum_i (u_i+1)lambda_i

holds because each degree-(t+1) monomial is counted with total multiplicity t+1. Its upper bound by rho(t+j+1)h_t is valid even when some or all loop rates vanish. For s>=L, every path therefore satisfies the same upper ratio bound, and summing gives

    B(s+1) <= rho (s+1)/(s-L+1) B(s).

The stated cutoff s>=2L/delta implies s>=L and makes the multiplier at most1-delta/2. An exact equivalent sufficient inequality for this last step is s+1>=L(2/delta-1); the published bound is stronger and therefore safe. If rho=0 or B(s)=0, the division-free statement remains valid.

## Tie-loss charging for A

Once the event x_[k]>r holds, it remains true after an increment. A selected label can leave the set {j:x_j>=x_[k]} only when the incremented label lies at the old kth threshold and the increment raises that threshold. Every removed label was tied with the incremented label before the step. Thus the loss is bounded by the stated sum of the removed labels' probabilities. Incrementing the silent category gives no loss.

After weighting by the probability of the increment and averaging, each unordered pair appears twice, giving exactly

    A(s+1) >= A(s)-2 sum_(i<j) p_i p_j Pr(X_i=X_j).

This estimate does not accidentally assume that A's conditional weight is monotone. That stronger statement is false because breaking the final boundary tie can reduce the eligible mass.

## Fourier bound

For a=p_i,b=p_j, c=1-a-b>=0, the exact identity is

    |c+a exp(it)+b exp(-it)|^2
      =1-2(a+b)c(1-cos t)-4ab sin^2 t.

Hence |phi(t)|^s<=exp(-2sab sin^2 t). Symmetry reduces the Fourier integral to (2/pi) integral_0^(pi/2), and sin t>=2t/pi followed by the Gaussian integral gives precisely sqrt(pi/(8sab)). The weaker bound1/sqrt(sab) is valid. The a+b=1 parity case is included because the estimate retains both peaks of sin^2; no aperiodicity was assumed.

Multiplying by2p_i p_j and summing gives the loss bound(m-1)/sqrt(s), since

    2 sum_(i<j) sqrt(p_i p_j)
      <=sum_(i<j)(p_i+p_j)=(m-1)sum_i p_i<=m-1.

All active probabilities are positive by construction, so no division by zero occurs in the pair bound.

## Lower bound on A and the combined cutoff

For any chosen k active labels, s epsilon>=2(r+1) implies mu_i=s p_i>=2r, so Chebyshev gives

    Pr(X_i<=r)<=mu_i/(mu_i-r)^2<=4/(s epsilon).

At s>=8k/epsilon, the union bound gives probability at least1/2 that all chosen labels exceed r. On that event at least k eligible labels carry mass at least k epsilon. Thus A(s)>=k epsilon/2.

The square cutoff makes (m-1)/sqrt(s)<=k epsilon delta/4<=(delta/2)A(s), yielding

    A(s+1)>=(1-delta/2)A(s).

Combining this with the B bound proves the stated determinant inequality. The cases m=1, r=0, p0=0, rho=0, and B=0 cause no exception. The rational-denominator replacement uses only epsilon>=1/Q and delta>=1/Q and has the displayed Q^4 term with the correct exponent and constant.

## Limits of the near-boundary extension

The positive-weight contraction argument has a useful extension to k=m-1 in the active process: a decrease can occur only when exactly two smallest counts are tied at z>=r+1 and all other m-2 counts are strictly larger. The current eligible mass is1, and its conditional expected loss is2 pi_i pi_j. Thus the contraction1-2 max_(i<j)pi_i pi_j and the first-loss time mr+2m-2 are valid for every m at this rank.

However, the three-category proof's early monotonicity of the negative weight does not extend directly. At k=m-1>=3, a negative-weight gain can occur by breaking a tie at the third-smallest count below r, while the top m-3 counts are arbitrarily large. Hence these gain states have no finite total-size bound. This is a real obstruction to copying the existing early/late argument, not a counterexample to TP2.

Likewise the direct order-ideal expansion cannot assert universal cross-label LR comparison. Agent41's exact n=3,k=2,r=1 component obstruction at probabilities(1/2,1/4,1/4), blob `6872fa97ba5f9e3141b511ddc614d8fb4f00cf95`, already has a negative component determinant even though the full-mixture inequality is known positive there. Grouping by labels or matching only the same partition does not resolve the missing cross-pairs. No all-time general-rank extension is claimed here.
