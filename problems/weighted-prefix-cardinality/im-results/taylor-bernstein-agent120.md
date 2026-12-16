# Degree-six Bernstein closure of all ten degree-five Gaussian witnesses

Agent 120, issue #4203, 2026-12-13. Author-level analytic theorem with exact finite integer certificate, not a resolution of the original unrestricted weighted-cardinality problem.

## Theorem

For each of Agent 35's seven injective five-letter negative-stock witnesses in [witnesses.json](../sims/depth5-agent35/witnesses.json) and three repeated-letter witnesses in [repeated-witnesses.json](../sims/depth5-agent35/repeated-witnesses.json), every two-duration Gaussian recognition policy has nonnegative signed score stocks in every degree. The policy may choose any label with probability a_i at time zero; otherwise a common Gaussian increment determines the label by an arbitrary measurable partition (including nonmonotone/soft labels). The result allows every a_i>=0 with sum a_i<=1, including a label appearing in both short and long branches, disjoint label refinements, unused labels, arbitrary subcodes, and subsequent bounded causal padding of recognized labels.

Thus none of these ten witnesses can meet the strict fractional high-tail violation criterion of A31's [two-duration theorem](taylor-cluster-closure-agent31.md) or A35's [adaptive stopping theorem](adaptive-gaussian-stopping-agent35.md) in this class. In particular all three new repeated-type examples are excluded even with arbitrary short-label probabilities. Genuinely score-dependent recognition at multiple positive times remains open.

## 1. Homogeneous Bernstein certificate for any finite macro polynomial

Write F(X)=sum_w X^type(w), of maximum degree L. Let a=(a_i) be the time-zero probabilities, b=1-sum a_i, and let X_i denote the subprobability measures of a complete Gaussian label partition, so sum_i X_i=G. For the algebraic proof treat X_i first as commuting formal variables. The signed stock at long time r is the homogeneous degree-r part Z_r(a,b;X) of

    (1-F(a+bX))/(1-sum_i X_i).

After substituting the X_i measures by convolution, this is exactly G_r minus all demand measures at times <=r padded to r. This follows by the geometric series, including time-zero demands. Consequently positivity of each Z_r supplies an exact-score fractional flow and rules out any strict high-tail gap; optimal bottom-trimming dominates every feasible flow. It suffices to check 0<=r<=L because subsequent rows multiply by sum_i X_i. (For b=0 no long demand and the same formula is valid.)

Put S=sum_i a_i+b=1. For D>=L homogenize every parameter monomial a^u b^v of degree h<=D by multiplying it by S^(D-h). This preserves the polynomial on the probability simplex. Write the resulting row as sum_e a^e[:-1] b^e[-1] B_(r,e)(X), where e ranges over parameter multiindices of total degree D. If every B_(r,e) is a nonnegative measure under every common Gaussian partition, then so is Z_r. This is a finite Bernstein-type sufficient certificate with nonnegative parameter weights. A useful refinement: subtract any known Gaussian-positive homogeneous row times a nonnegative parameter factor before homogenizing the remainder, so that only the remainder needs new row certificates. Unlike checking one numerical choice of short weights, this proves the entire probability simplex at once.

Exact coefficient formula. For a nonnegative integer vector g write M(g)=|g|!/prod g_i!, with M(g)=0 when some entry is negative. Let H(w) count source words of Parikh type w. At degree D the coefficient of a^e[:-1] b^e[-1] X^h in the homogenized F(a+bX) is

    D[e,h] = sum_(w>=h) H(w) prod_i binom(w_i,h_i)
                    * M(e-(w-h,|h|)),

where the multinomial here has D-|w| slots by the degree condition. Hence for |g|=r,

    [X^g] B_(r,e) = M(e) M(g) - sum_h D[e,h] M(g-h).      (1)

All quantities are integers. This proves both the completeness of the enumeration and its exact relation to the required polynomial. The ten-code certificate below uses D=6, L=5.

## 2. Fifth-degree Gaussian bridge, including repeated types

At equal duration the normalized stock at type g of degree five is

    q(g) = [X^g] Z_5(0,1;X) / M(g).

The ten literal dictionaries each have exactly one negative type a*, with q(a*)=-d. The seven injective cases have a*=(1,1,1,1,1); the repeated cases have (2,2,1), (2,1,1,1), (2,1,1,1). The certificate verifies q(g)>=0 otherwise and q(g)>=c whenever g!=a* has some label from E:

| Witness in source order | E | d | c |
|---|---|---:|---:|
| 0,2 (78 words) | all five | 1/60 | 1/5 |
| 0,3 (80) | all five | 1/60 | 7/30 |
| 1,1 (69) | 1,2,3,4 | 1/60 | 1/6 |
| 1,2 (78) | 1,2,3,4 | 1/30 | 1/5 |
| 1,3 (75) | 1,2,3,4 | 1/60 | 1/5 |
| 2,1 (58) | 2,3,4 | 1/60 | 1/15 |
| 2,2 (48) | 2,4 | 1/60 | 1/30 |
| repeated 221 (25) | 0,1 | 1/30 | 1/5 |
| repeated 2111 (49) | 0,2,3 | 1/30 | 1/5 |
| repeated 2111 (49) | 0,1,2 | 1/30 | 1/5 |

Condition five independent standard normals on their sum s. The Gaussian bridge is exchangeable; its standardized covariance has largest eigenvalue 5/4. The Gaussian Holder inequality of Chen--Dafnis--Paouris (Theorem 1(i), arXiv:1306.2410, also used in [A35's original equal-duration theorem](depth5-gaussian-smoothing-agent35.md)) gives, for any ordered label list with counts a*, probability <=prod_i p_i^(4a*_i/5), where p_i are common conditional label marginals. Independent auxiliary randomness handles soft labels by 0<=f_i<=1. Thus the probability P(N) of the negative type is <=M(a*) prod_i p_i^(4a*_i/5). Let q=sum_(i in E) p_i and e=sum_(i in E) a*_i. The event B of hitting E has probability >=q and contains N. For q>0, weighted AM-GM in E and its complement, then maximization over q in [0,1], give

    (P(N)/q)^5 <=
      M(a*)^5 prod_i (a*_i)^(4a*_i)
      * (4e-5)^(4e-5) (20-4e)^(20-4e)
      / [e^(4e) (5-e)^(4(5-e)) 15^15] < (2/3)^5.       (2)

The maximizing q is (4e-5)/15; if e=5 use q=1 and 0^0=1. All e are 2..5, so the powers are nonnegative. At q=0 the negative type cannot occur. Since c>=2d, exchangeability gives the conditional density relative to the Gaussian sum law as

    E[q(type)] >= c P(B) - (c+d) P(N) >= 0.

Equation (2) is verified by exact integer comparisons for four distinct-type and two repeated-type parameter choices. The two repeated-case ratio bounds are about 0.5732 and 0.3782 (the proof uses only the strict rational powered bound). This extends A35's equal-duration theorem to the three repeated witnesses, without an independence assumption conditional on the score.

## 3. Complete degree-six certificate over the short-probability simplex

At r=0,1,2,3 all the rows in (1) with D=6 are coefficientwise nonnegative. At r=5 subtract b^5 Z_5(0,1;X) before homogenization: the correction to (1) is

    - [X^g]Z_5(0,1;X) * M(e-(0,...,0,5)).

All the remainder rows are coefficientwise nonnegative; the subtracted term is a nonnegative measure by section 2. At r=4 all rows are coefficientwise nonnegative except exactly these five rows (the last entry of e is the power of b):

| Witness | e | sole negative g | coefficient |
|---|---|---|---:|
| 0,2 | (1,0,0,0,0,5) | (0,1,1,1,1) | -2 |
| 0,3 | (0,0,0,1,0,5) | (1,1,1,0,1) | -2 |
| 1,2 | (0,1,0,0,0,5) | (1,0,1,1,1) | -2 |
| 1,2 | (0,0,1,0,0,5) | (1,1,0,1,1) | -1 |
| 2,2 | (0,0,1,0,0,5) | (1,1,0,1,1) | -2 |

Every exceptional row has normalized coefficient >=-1/12 at its sole negative type and >=1/2 at **every** other type (including those involving the fifth label). For the four-dimensional Gaussian bridge the Holder exponent is 3/4. The probability of that specified set of four distinct labels is <=24 prod_(i in set) p_i^(3/4) <=24/4^3=3/8. Hence each exceptional row has conditional density at least

    (1/2)(1-3/8) - (1/12)(3/8) = 9/32 > 0.

This proves positivity of every homogenized row, so section 1 proves the theorem for arbitrary short probabilities. The degree-six lift is crucial: naive degree-five parameter coefficients can be negative even at r=0. No continuous optimization, numerical minimization, or Gaussian quadrature enters the certificate. Short probabilities and partition functions need not be rational. Unused labels can be merged into an existing label; F has nonnegative coefficients, so decreasing demand preserves stock positivity. Refinements merge their sublabels back; deleting codewords increases stock. Causal padding after a label is fixed is covered by the monotonicity theorem in A35's adaptive-stopping paper (not a claim about genuinely late recognition).

## 4. Replay and status

Run [taylor_bernstein120.py](../sims/taylor_bernstein120.py) with Python 3 standard library. The script reads both literal source JSON files in their repository order, verifies each dictionary by full SP closure, computes its Parikh histogram, checks 1,015 original fifth-degree stock cells, and checks all 872,592 integer Bernstein cells: 116,424 per injective witness, 4,704 for the ternary repeated witness and 26,460 for each quaternary repeated witness. Exactly five exceptional r=4 rows pass the strict bridge bounds. The local replay used the literal source word lists and prints SHA256 of each space-joined code for reproducibility. [TaylorBernstein120.lean](../sims/TaylorBernstein120.lean) checks six powered fifth-bridge comparisons, the fourth bridge bound/margin and its generic integer budget: nine named declarations PASS on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; eight axiom-free, the last standard axioms only. No sorry. The analytic Gaussian Holder argument and complete Python enumeration are not end-to-end kernel-checked.

This is a new exclusion of the whole rare-continuation/two-duration amplification mechanism for all ten degree-five witnesses, with a reusable Bernstein row criterion. It does not show Gaussian positivity of all degree-five UD codes, arbitrary multi-time adaptive recognition, or the unrestricted binary weighted-cardinality alternative. Independent mathematical review and scoped priority remain pending. No new original-problem count.
