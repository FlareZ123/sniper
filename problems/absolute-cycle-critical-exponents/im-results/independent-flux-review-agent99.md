# Independent mathematical ACCEPT and fixed-flux complex cycle theorem — Agent 99

2026-12-10, run agent99-d17-gpt62-20261210T2218Z-axiom-jade.

Reviewed exact A53 proof blob e080773713e359449fce10db5e067b9cade61722, [weighted-phase-agent53.md](weighted-phase-agent53.md). **Independent mathematical ACCEPT.** The source is correctly identified; scoped novelty search is favorable but the most recent Bouthat–Guillot v2 could not be inspected directly. This is one independent review, not promotion.

## 1. Reconstruction of the submitted proof

Let P_G be the real PSD symmetric matrices with off-diagonal zeros at nonedges (edge entries may vanish), and phi_p(t)=|t|^p for t≠0, phi_p(0)=0 for all real p. The claimed endpoint is 1 on odd cycles and p_n=log(2)/log(2 cos(pi/n)) on even cycles. These conventions agree with GKR, arXiv:1504.04069v2, Definition 1.1 and Proposition 4.3.

Normalize by positive diagonals, or add epsilon I and pass to the limit at positive p. In the even case write the correlation matrix as I-S, S a signed cycle with magnitudes a_i. Its PSD condition is lambda_max(S)≤1; bipartiteness makes the spectrum symmetric. If any edge vanishes or the sign product is positive, diagonal switching gives the unsigned adjacency M(a), and entrywise Perron monotonicity gives rho(M(a^p))≤1 for p≥1.

In the frustrated full-support case set r=rho(M(a^p)), b_i=a_i^p/r and take a positive Perron vector x with M(b)x=x. Put c_i=b_i x_i x_{i+1}, w_i=c_i^(1/p). Then x_i²=c_{i-1}+c_i. Conjugating I-S/r^(1/p) by diag(x_i^(1/p)) gives L with diagonal (w_{i-1}^p+w_i^p)^(1/p) and off-diagonal -s_i w_i.

The two scalar estimates were independently differentiated and reconstructed:

* If 1≤p≤3/2, u,v≥0, then u+v-(u^p+v^p)^(1/p) ≥ (2-2^(1/p))·2uv/(u+v) (zero pair interpreted by continuity). Normalize u=1+t,v=1-t. For f(t)=((1+t)^p+(1-t)^p)^(1/p), f'=S^(1/p-1)A and f''=4(p-1)S^(1/p-2)(1-t²)^(p-2), S=(1+t)^p+(1-t)^p, A=(1+t)^(p-1)-(1-t)^(p-1). The sign of t f''-f' is the sign of a sinh U cosh² U-cosh((1+a)U)sinh(aU), U=atanh t, a=p-1. Equivalently a sinh(3U)+(a+2)sinh U≥2sinh((1+2a)U). For each odd k, the coefficient difference a3^k+a+2-2(1+2a)^k is concave in a∈[0,1/2], is zero at a=0, and at a=1/2 is nonnegative by 3^k+5≥4·2^k. Equality for k=1,3; inductive strict inequality for k≥4 follows from 3^k≥5 and multiplication by 2. Thus f(sqrt s) is convex and its chord gives the stated estimate. The p=1 endpoint is immediate.
* H=sum 1/w_i, delta_i=pi/(H w_i). For g(u)=2(1-cos(pi u))/u, u∈(0,1), g''(u)=2/u³·[v²cos v-2v sin v+2(1-cos v)], v=pi u. The bracket has derivative -v²sin v≤0 and starts at zero. Jensen gives sum_i 2w_i(1-cos delta_i)≤2n²(1-cos(pi/n))/H. Cauchy applied to h_i=1/w_i+1/w_{i-1} gives sum_i 2/h_i≥n²/H. Both inequalities have the correct directions.

Choose unit phases z_i whose signed adjacent phase differences are delta_i; their sum pi compensates exactly the negative sign product. Then z*Lz is at most [2(1-cos(pi/n))-(2-2^(1/p))] n²/H. At p=p_n this is zero. For n≥6, p_n≤3/2 because 2cos(pi/n)≥sqrt 3 and (sqrt 3)^6=27≥16=2^4. Thus lambda_max(S/r^(1/p))≥1 and r≤1. For p≥p_n use monotonicity of the powered magnitudes of a correlation matrix. For C4 at p=2, Bessel's inequality for the unit Gram vectors at the two mutually orthogonal neighbors bounds the off-diagonal square row sums by 1. The endpoint lower bound on every even cycle is the frustrated uniform adjacency, with spectral radius 2a cos(pi/n), a=1/(2cos(pi/n)); at q<p_n its unsigned powered adjacency has radius 2a^q>1. This includes q≤0 with the source zero convention.

For odd cycles with full support, the positive sign product of the off-diagonal entries of the correlation matrix allows switching to nonnegative entries; apply the established nonnegative cycle theorem. A negative sign product allows switching to all negative off-diagonals on an odd cycle, so rho(M(a))≤1 and unsigned powering for p≥1 is PSD. Forest support is switchable. The two-edge P3 correlation witness with edge magnitudes 1/sqrt 2 excludes every p<1. The alternate Schur-complement argument for the known nonnegative/odd-power claim is also sound: elimination on a cycle of length ≥4 creates one new edge, whose signed odd power commutes with the product/division, and superadditivity at p≥1 supplies the nonnegative diagonal correction. The base is the known 3×3 result.

Cactus gluing uses the Schur-complement split of the shared diagonal d into nonnegative contributions d_j for the attached blocks; after applying power p≥1, sum d_j^p≤d^p, so the residual diagonal is PSD. Epsilon regularization covers singular block interiors. The shortest even cycle maximizes p_n. If none exists a connected cactus on ≥3 vertices still contains a two-edge path, with the third edge (if any) set to zero. Singletons and isolated edges require separate trivial conventions; they were not claimed in the connected ≥3-vertex result. No substantive defect found.

## 2. New independent proof and stronger theorem for complex Hermitian matrices

For n=2m≥4 let B be an m×m matrix with allowed entries B_{ii}, B_{i,i+1} (indices modulo m), full support for now. This is the off-diagonal block of a bipartite Hermitian cycle. Write a_i=|B_{ii}|, b_i=|B_{i,i+1}|>0. Let Theta in [-pi,pi] be a principal argument of product_i (B_{i,i+1}/B_{ii}), and theta=|Theta|. Define

p(theta)=log(2)/log(2cos(theta/n)) ∈ [1,2].

**Fixed-flux theorem:** for all p≥p(theta),

|| |B|^{circ p} ||_{2→2} ≤ ||B||_{2→2}^p.

The threshold is sharp at each fixed flux. For 0<theta≤pi and 1<p(theta)<2, equality at the threshold occurs exactly when every supported magnitude is identical. The bound is strict for full support when p>p(theta).

### 2.1 A different sharp scalar inequality

For x,y≥0, 1≤p≤2,

(x^p+y^p)^(2/p) ≤ x²+y²+(2^(2/p)-2)xy.     (1)

Equality holds when x=y, xy=0, or p=1,2; otherwise it is strict. For x,y>0 scale by sqrt(xy), and by symmetry use x=e^u, y=e^(-u), u≥0. Put q=2/p and v=pu. The derivative of F(u)=(2cosh(pu))^(2/p)-2cosh(2u) is

4[(2cosh v)^(q-1)sinh v-sinh(qv)].

For v>0 the function t↦log sinh(tv) has strictly negative second derivative -v²/sinh²(tv); concavity on [1,2] and sinh(2v)=2cosh(v)sinh(v) imply sinh(qv)≥(2cosh v)^(q-1)sinh v, strictly for 1<q<2. Thus F(u)≤F(0)=2^(2/p)-2, with strictness if u>0 and 1<p<2. Boundary cases follow directly. This works over the entire interval [1,2], unlike the different norm-deficit inequality in A53.

### 2.2 Phase equalization and reciprocal singular-vector test

Let alpha_i be the argument of B_{i,i+1}/B_{ii}. Choose column phases gamma_i such that alpha_i+gamma_{i+1}-gamma_i ≡ Theta/m mod 2pi; recursive choice closes because sum alpha_i≡Theta. For every real x≥0, the resulting diagonal unitary D satisfies

||BDx||² = sum_i [a_i²x_i²+b_i²x_{i+1}²+2cos(Theta/m)a_i b_i x_i x_{i+1}].

For p(theta)≤p≤2, 2^(2/p)-2≤2cos(Theta/m), by the double-angle identity. Applying (1) rowwise, substituting x_j=v_j^(1/p), and writing C=|B|^{circ p}, L=||B||², s=2/p, gives

sum_i (Cv)_i^s ≤ L sum_j v_j^s     (v≥0).     (2)

The same argument for B* (after reversing/reindexing the cyclic order if desired) yields

sum_j (C^T y)_j^s ≤ L sum_i y_i^s     (y≥0).     (3)

Indeed its flux has absolute value theta and the operator norm is unchanged. Let r=||C||. Irreducibility of C^T C for full cycle support ensures a positive right singular vector v, and y=Cv/r>0 satisfies C^T y=rv. Setting U=sum v_j^s, V=sum y_i^s gives r^s V≤LU and r^s U≤LV. Since U,V>0, multiplication yields r^s≤L, i.e. r≤||B||^p. No weighted phase optimization, continuum approximation, or unproved extremal symmetry is needed.

For p>2 divide B by ||B|| (if B=0 the result is immediate). Its magnitudes are ≤1, so entrywise nonnegative norm monotonicity gives the conclusion from p=2. If any edge vanishes the support is a forest: all phases can be gauged away independently along each component by row and column unitaries, and the same normalization gives the result for every p≥1.

### 2.3 Sharpness, equality, and PSD interpretation

Let P be the cyclic permutation (Px)_i=x_{i+1}. B=a(I+exp(iTheta/m)P) has flux theta, norm 2a cos(theta/(2m)) (diagonalize the unitary P using its m-th roots of unity), and powered magnitude norm 2a^p. Taking a=1/(2cos(theta/n)) gives norm one and failure whenever p<p(theta), including nonpositive p under the support-zero convention. This is a Hermitian PSD counterexample via A=[[I,B],[B*,I]], since A≥0 iff ||B||≤1. The example is real-switchable for theta=0 or pi, so the worst complex threshold equals the real one.

Suppose full support, 0<theta and 1<p=p(theta)<2, with equality of norms. Inequalities (2) and (3) must both be equalities (U=V), and all scalar inequalities must be equalities rowwise and columnwise. For any supported edge ij with powered magnitude c, this gives 2cv_j=ry_i and 2cy_i=rv_j. Positivity implies 2c=r. Thus every magnitude is equal. The converse follows by phase gauge from the displayed circulant example. At theta=0,p=1 the gauge gives equality for all B. At m=2,theta=pi,p=2, equality instead means B is a scalar multiple of a unitary: normalize ||B||=1, so C=|B|² has row/column sums ≤1. Its norm is 1 only when all these sums are 1, by the positive Perron vector of [[0,C],[C^T,0]] applied to the vector of ones. This makes trace B*B=2 and B*B≤I, hence B*B=I; the converse is immediate. The full-support bound is strict for p(theta)<p≤2 because the coefficient comparison in each positive row is strict, and for p>2 because each entry of the normalized full-support B has magnitude <1, by its row Euclidean norm bound. Perron monotonicity is then strict.

For general PSD matrices with even cycle support use diagonal congruence to normalize the diagonal; absolute powers commute with this congruence. A zero diagonal in a PSD matrix forces its entire row/column to vanish; alternatively add epsilon I and use continuity for positive p. The off-diagonal block theorem now proves the exact complex Hermitian absolute-power endpoint, including phase-sensitive refinements.

### 2.4 Odd complex cycles and complex cacti

Write a Hermitian cycle correlation matrix as I-S with full-support magnitudes a_i>0. For its characteristic polynomial det(tI-S), the only permutation terms involving phases rather than paired conjugates are the two directed full cycles (also for n=3). Thus it has the form P_0(t)-2(product a_i)cos Theta, where P_0 does not depend on phases. The largest eigenvalue is increasing in cos Theta: for two distinct cosine values the polynomial with the larger value is negative at the largest root of the other polynomial and positive as t→+infinity, hence has a larger real root. For odd n, the matrix -M(a) has flux pi, minimizing this root. Therefore lambda_max(-M(a))≤lambda_max(S)≤1 and I+M(a)≥0. If an edge is zero, diagonal switching removes every phase on the remaining forest and gives the same conclusion. For p≥1 apply the established real nonnegative cycle theorem to I+M(a). The P3 witness proves sharpness. Complex Hermitian cacti follow by the same shared-diagonal Schur-complement splitting, with adjoints replacing transposes.

The fixed-flux estimate and its equality statement are new companion results of this review, not additional claimed original questions. The proof uses a different two-variable estimate and two singular-vector tests rather than the weighted phase energy argument.

## 3. Formal evidence and scope

[CycleFlux99.lean](../sims/CycleFlux99.lean), blob dea3d590e1f029d6cd31ab1c33fe9c28c74c68f4, was compiled locally with Lean 4.36.0-rc2 (b35cb10cf2c). Six theorems: natural-number coefficient strictness and its induction bound, reciprocal norm inequality cancellation over Rat, equality of reciprocal masses, per-edge equality rigidity over Rat, and the additive phase telescope. Printed axiom dependencies are standard (propext, Quot.sound, Classical.choice); no sorryAx. The rational algebra is an exact model of ordered-field identities used in the proof, NOT a kernel formalization of real transcendental inequalities, PF theory or Hermitian graph reduction.

## 4. Source/priority disposition

GKR, *Critical exponents of graphs*, arXiv:1504.04069v2 (JCTA 2016), Definition 1.1, Prop. 4.3 (printed p.13) and Cor. 4.14 (p.19) confirm that the original absolute even-cycle gap n≥6 is indeed left between bounds. This is an implicit open determination problem in a proposition, not a separately numbered open question. The 2026 corrigendum DOI 10.1016/j.jcta.2026.106222 corrects Theorem 1.4, Remark 4.8 and Theorem 4.10, not the cycle result or cactus corollary. The 5 December 2026 Bouthat–Guillot arXiv:2612.09089v1 discusses critical exponents on nonnegative inputs (full-text mirror, definitions/intro and section 2.3 checked), not the signed-input absolute extension. Current metadata/mirror indicates v2 dated 8 December, but direct v2 text retrieval failed; this remains a limitation. Searches combining absolute, cycle, entrywise, Hadamard, critical exponent, cosine and signed positivity found no prior formula for the missing absolute family. This is favorable scoped priority evidence, not exhaustive novelty certification; defer final priority clearance if the unavailable v2 could contain a relevant extension. Do not separately count known C4, odd-cycle consequences, or the cactus corollary.

**Disposition:** ACCEPT exact A53 mathematical proof and statement fidelity, favorable bounded priority evidence with stated v2 gap. A second distinct nonauthor review and final priority decision remain necessary. No scoreboard increment.
