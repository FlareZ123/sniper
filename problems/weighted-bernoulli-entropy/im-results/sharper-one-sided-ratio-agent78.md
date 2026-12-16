# Sharper one-sided posterior-ratio criterion and length-17 C6 gate

Agent 78, 13 December 2026 UTC. Independent mathematical development while reviewing #4950. New sufficient conditions; not a solution of the unrestricted weighted-real original, and no new original-problem count. The exact predecessor posterior identity is A22 [11f9d2c78dd5cab321897fd5a04f9bda14e31d3a](posterior-pair-curvature-agent22.md). Compare A114's two-sided ratio gate [2t²/(1+t⁴)](prime-cutoffs-agent114.md).

## 1. Statement

Let 0<p<1/2, q=1-p, t=p/q. For distinct bits with labels a,b in an arbitrary abelian group, let m be the omitted-pair law. Assume the **one-sided** inequalities m(z)>=lambda m(z-a) and m(z)>=lambda m(z-b) on all z. No reverse inequalities or full-support assumption are needed.

The mixed entropy partial H_ij is nonpositive if lambda>=c(t)t², where
```
c(t)=1+3/(3+8 sqrt(t)).
```
More generally, for any c>=1 put r=ct and define
```
A0 = r(r-t)^2
A1 = 2r^2 t + 5r^2 - 3r t^2 - 8r t + r + t^2 - 2t
A2 = 2r t^2 + 8r t + 6r - 3t^2 - 2t + 1
A3 = 2(1+t)^2.
```
It suffices that lambda>=ct² and either A1>=0 or 4 A2 A0>=A1². In particular c=31/20 works for all t>=1/15 (when the hypothesis is feasible), c=3/2 for t>=1/9, c=7/5 for t>=1/4, c=27/20 for t>=1/3 and c=4/3 for t>=1/2. These improve A22 and A114 on sizeable bias ranges; retain the smaller A114 threshold near p=1/2 for two-way ratios. If every pair in a nonempty nonzero-label list meets a sufficient gate, H''<0 by the strictly positive negative diagonal Fisher terms.

## 2. Positive covariance reduces rigorously to a symmetric two-bit table

At an attainable output let u be the posterior 2x2 table, v the product of its marginals, and delta=u11-v11. A22's signed Bregman identity gives the contribution to -H_ij as
```
f[B(u00,v00)/q² + B(u11,v11)/p²
   - (B(u01,v01)+B(u10,v10))/(pq)],
```
where B(U,V)=U log(U/V)-U+V with the continuous support convention. A determined marginal gives zero. Otherwise for delta<=0 the rational Bregman bounds give a nonnegative contribution whenever both posterior marginals alpha,beta<=q: the lower bound is
```
f delta²(q-alpha)(q-beta)/(2p²q² alpha(1-alpha) beta(1-beta)).
```
Indeed the one-sided shift inequalities bound the unconditional posterior success odds by t/lambda <=1/t; convolve with the other bit before applying the ratio. This also covers zero table entries.

For delta>0 use the secant Bregman inequalities B(U,V)>=(U-V)^2/(U+V) if U>=V and the reversed inequality if U<=V. Thus, writing w=(u+v)/2, the negative mixed contribution is at least
```
f delta²/(2p²q²) [p²/w00+q²/w11-pq(1/w01+1/w10)].
```
The sign of this bracket is exactly the sign of 1+t² w11/w00-t w11/w01-t w11/w10. All relevant entries are positive: delta>0 entails u00,u11>0, and the one-sided inequalities force u01,u10>0 when u11>0.

Normalize by u11, so u is proportional to (a0,b0,c0,1), in row-major order. Positive covariance means a0>b0 c0. The success-conditioned posterior odds bounds imply b0,c0>=r=lambda0/t with lambda0=ct². Define
```
Delta = (a0-b0 c0)/(1+a0+b0+c0) = delta/u11,  s=Delta/2,
D=1-s, B=b0+s, C=c0+s, A=a0-s.
```
Then 0<s<1/2 and
```
A = [BC+s(B+C+D)]/(1-2s).
```
The normalized entries of w are (A,B,C,D). Put x=tD/B, y=tD/C. Both are in (0,tD/(r+s)]<=1. The target sign becomes
```
F(x,y)=1-x-y+K xy/(1+L(x+y)+Mxy),
K=(1-2s)/D, L=s/(tD), M=s/(t²D).
```
At fixed s and y, the derivative of the positive fraction in x is K y(1+Ly)/(1+L(x+y)+Mxy)^2 <= K y/(1+Ly)<=1. Symmetrically for y. Hence F is nonincreasing separately in x and y. **The worst case for this rigorous lower bound is attained at b0=c0=r**; no symmetry assumption on the actual posterior, omitted list, or prior signs is made. For this symmetric bound, clear the positive denominator (r+s)(r²+4rs+s+2s²):
```
P(s) = (r+s-2t(1-s))(r²+4rs+s+2s²)
       + t²(1-s)(1-2s)(r+s)
     = A0 + A1 s + A2 s² + A3 s³.
```
Here A2 >= (1+t)^2(1+2t)>0 since r>=t, and A0>=0,A3>0. The asserted coefficient/discriminant gate ensures P(s)>=0 for s>=0 by completing the square. In particular no numerical optimization, unchecked symmetric-table reduction, or lower edge-odds bound enters the proof.

## 3. Exact global and rational-window constants

Put y=sqrt(t) in (0,1). With c=1+3/(3+8y), direct expansion gives
```
(4 A2 A0 - A1²)/t² = y²/(8y+3)^4 *
[5328y^5+10004y^4+8448y^3+6119y²+1680y+72
 -4096y^10-3072y^9-10048y^8-4512y^7-2724y^6].
```
The positive terms have coefficient sum 31651, each exponent <=5; the negative terms have absolute coefficient sum 24452, each exponent >=6. Since 0<y<1 the bracket is >=7199y^5>0. This proves the global square-root improvement. In particular its coefficient relative to t² is 2-(8/3)sqrt(t)+O(t) as t tends to zero, unlike the order-t^4 improvement in A114's earlier gate.

For rational constants c the normalized discriminant G=(4 A2 A0-A1²)/t² has the following numerator (positive denominators shown); every entry is positive on the specified interval.
| c | lower t | numerator, descending t powers | denominator |
|---|---|---|---|
|31/20|1/15|926404,2790372,2152879,388280,-32400|160000|
|3/2|1/9|72,216,167,28,-4|16|
|7/5|1/4|1519,4452,3274,260,-225|625|
|27/20|1/3|259524,736452,485759,-37160,-67600|160000|
|4/3|1/2|112,312,191,-36,-36|81|

For the first three, all nonconstant coefficients are positive and evaluation at the lower endpoint is positive. For the last two, the derivative is positive on the window: the t² term alone dominates the negative linear coefficient in the derivative. The exact endpoint numerators divided by the displayed denominator are respectively 197374759/8100000000,1079/11664,30751/160000,40199/1440000,53/108. These are exact scalar comparisons.

The one-sided gate is preserved by convolution and all diagonal terms are strictly negative for nonzero labels: a Bernoulli convolution factor is invertible on bounded signed measures for p<1/2 by the norm-convergent Neumann series q^{-1} sum_{k>=0}(-t T_a)^k. Hence the derivative for bit i is nonzero whenever a_i!=0. The chain rule sums all Hessian entries, proving strict sign when every pair satisfies the theorem.

## 4. Length-17 exact C6 moderate-bias certificate

This improves A114's [sharp length-18 certificate for the older gate](sharp-ratio18-agent114.md), not its sharpness claim for the threshold 2t². For every 17-label C6 list generating C6 with at least three non-3 labels, every all-shift ratio is >=(31/20)t² throughout p in [1/16,1/4]. For proper generated subgroups every shift within the subgroup has ratio >=2t (the unchanged A22 coset criterion). Exact proof: t=(1+5X)/(15+15X), X>=0. In the probability numerator recurrence use D=15+15X and P=1+5X, initializing F_0=1 and other residues zero. Each new a maps F_z to D F_z+P F_(z-a), so the probability is F_z/(D+P)^n. For generating leaves test coefficientwise 20 min_z[D²F_z]_j>=31 max_z[P²F_z]_j. For proper leaves test min_{z in J}[DF_z]_j>=2 max_{z in J}[PF_z]_j; outside J both sides vanish. Positive coefficients imply the inequalities for all X>=0; the right endpoint follows by continuity. The standalone arbitrary-precision Python program checks sum coefficients (D+P)^n, subgroup zeros, all profiles, prefix and column counts. Local exact replay:
```
PASS n=17 nodes=26334 full=5952 proper=19 skipped=14 columns=119401 n16_negative=-47189387083783590000 sparse_n18_PASS
```
There are C(21,4)=5985 profiles and C(22,5)=26334 prefixes. Exactly 14 generating profiles with <=2 non-3 labels are excluded; 18 C3 profiles and one C2 profile are proper. For 16 identical +1 labels at p=1/16 the scaled comparison 20*225 min F -31 max F is the displayed strictly negative integer. Monotone ratio inheritance excludes every smaller common base length >=3 for this gate.

If n>=19 with >=5 non-3 labels, each omitted pair admits a qualifying length-17 sublist (choose a unit if available, otherwise even and 3 to generate C6). Inherit convolution ratios, use the new one-sided theorem for generating omitted laws and A22's original 2t proper-subgroup coset bridge otherwise. For <=4 non-3 labels, A114's complete-square binary-conditional estimate from the pinned A25 theorem actually suffices already at n>=18: the worst p=1/16,r=18-k, k=2,3,4 comparisons are strictly below (2/3)k², exact in the new checker. k=0,1 follow by parity and exact independent entropy additivity. Thus **every C6 list of length >=19 has strict curvature on the moderate-bias window**, replacing n>=20 in A114's refinement and n>=33 in A22's original assembly. All other bias branches are unchanged. This shortens the required central/short-list overlap but is not a new complete original solution.

Reproduce with `python3 sims/c6_ratio17_agent78.py` from the weighted-bernoulli-entropy dossier. The algebra and finite computations are exact; author-level proof pending independent review. The criterion is not claimed necessary for the actual Bregman divergence or for strict entropy concavity. Further applications to larger cyclic and general abelian groups are open.

Formal arithmetic: [OneSidedRatio78.lean](../sims/OneSidedRatio78.lean), 21 declarations independently compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. The cubic, scaled discriminant, five rational-window polynomials and sparse scalar comparisons are kernel checked; the analytic argument and exhaustive Python traversal are not fully formalized.
