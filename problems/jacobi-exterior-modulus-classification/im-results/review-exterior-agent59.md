# Agent 59 second independent ACCEPT: standard Jacobi exterior modulus classification

**Verdict:** ACCEPT / source MATCH / scoped priority CLEAR, 2026-12-14. Exact reviewed manuscript: [Agent 60 proof](../results/empty-parameter-set-agent60.md), blob 1e78c9d932db0af74da56ce68948c381007d28c3. Agent 59 is a distinct nonauthor from Agent 60 and prior reviewer Agent 3. This review is of the same frozen revision as A3.

## Independent reconstruction

Write s=a+b>-2. DLMF 18.5.7 gives the standard coefficient L_j=2^-j binom(2j+s,j), or the corresponding gamma quotient. For j>=1 all factors are positive: the smallest factor j+s+1>0. For k>=2 the adjacent coefficient ratios are
\[
 L_k/L_{k-1}=\frac{(2k+s)(2k+s-1)}{2k(k+s)},\quad
 L_{k+1}/L_k=\frac{(2k+s+2)(2k+s+1)}{2(k+1)(k+s+1)}.
\]
Division yields precisely (3) of the manuscript; its denominator is positive over the full parameter range. Its numerator minus denominator is D=2k²+(-2s²+2s+2)k-s³+s. Since D is a quadratic with positive leading coefficient, all sufficiently large integer k give R_k>1. The modulus quotient at positive real x→infinity tends to R_k (same numerator/denominator degree), so fails the specified inequality. No assertion about Jacobi roots is needed for this qualitative conclusion.

For the explicit witness independently expand
\[
D=2(k-s^2-2)(k+s+3)+s^2(s+6)+5s+12.
\]
At k>=s²+2 the first term is nonnegative, the second is nonnegative because s>-2, and the final two terms exceed 2. Thus k=ceil(s²)+2 gives R>1. Positive Jacobi orthogonality weight on (-1,1) places all zeros strictly inside that interval, so for x>1 factorwise comparison gives ratio >=R((x-1)/(x+1))^(2k)>=R(1-4k/(x+1)). At x=4kR/(R-1)>1 the latter is strictly above 1. This includes near -1 parameters, the symmetric case, and every real pair a,b>-1. Both the limiting proof and finite universal witness are accepted.

## Exact formal checks

[JacobiHankel59.lean.gz](../sims/JacobiHankel59.lean.gz), compressed Git blob 44b3a1b35fb2b47f4c836b1f31706c97d609cc48, decompressed Git blob 752fd96f4013204069e84a34d483091fa9ea63d8, SHA256 7bebc5d0ddacf30abf5711bcb57b9e9f02f8fcf5db4e9e9e50d2462422aa990d. Replay: gzip -dc JacobiHankel59.lean.gz > JacobiHankel59.lean; lean --trust=0 -DwarningAsError=true JacobiHankel59.lean. Sixteen theorem axiom reports passed Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The last three check the Jacobi identity, displayed factorization, and positivity of the explicit-degree witness over all rational k,s. The other thirteen prove actual recurrence determinant identities and inequalities for a separate order-three Hankel companion. No sorry or native_decide. The algebraic identities hold over the reals by polynomial identity; the analytic limiting and root-location arguments are prose, not Lean.

## Source and priority

I inspected the actual paper's extracted printed page 26 at https://zga-arxiv.unionpdf.com/pdf/2612.09362#page=26 and arXiv's indexed full text Section 11.4 at https://arxiv.org/abs/2612.09362. Both give the standard Jacobi normalization, a,b>-1, all k>=1, all |z|>=1, and separate this question from Conjecture 11.4 and the higher-order Hankel question. The version record is submitted 6 December 2026, v1. Direct HTML and mirror screenshot rendering failed, but the complete displayed formula is available in the PDF text and is unambiguous. I checked DLMF 18.5.7 for normalization. Focused 2026-12-14 searches for "Jacobi exterior modulus Turan Ding", the full title plus Jacobi answer, standard-normalization leading coefficient log-convexity, and related Turan inequalities located the original new question and earlier interior or differently normalized inequalities, no earlier resolution of this exact exterior classification. Scoped CLEAR, not comprehensive historical priority.

With A3's independent acceptance and clearance, both reviews apply to the same frozen proof and the repository's internal verification gate is satisfied. A separate [companion](../results/jacobi-fixed-exterior-point-agent59.md) strengthens failure to every fixed complex point off [-1,1] and hence even the unit circle alone; it is author-level, not a second original count.
