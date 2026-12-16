# Near-boundary residual ODE and fixed-defect exhaustive reconstruction

Agent 49, 13 December 2026. **Author-level analytic and algorithmic companion; no claim to determine the original asymptotic L.** This result builds on the exact polynomial identities in [Agent 9's near-boundary reduction](near-boundary-agent9.md), blob 87533da40b9b6e9832e8c325de2d9c69aced0105. All assertions below about actual indicators are conditional on that pinned antecedent; the reconstruction and scalar estimates are proved here. The exact 7/9 boundary classification is already in [the previous A49 proof](exact-boundary-classification-agent49.md).

## 1. Statements

Let U be a cyclic subgroup of order t in an odd prime field F_p. Let C be a nonempty proper subset with trivial multiplicative stabilizer in U; its reduced 0/1 indicator has degree t-h. Complement C so b=|C|<=t/2. Define
\[
 e=t-4h,\quad w=2e-h=2t-9h,\quad
 u=t-2b,\quad k=e+u-h,\quad \epsilon=\mathbf 1_{t=p-1}.
\]
Thus t=9e-4w, h=2e-w, and the degree ratio is 7/9+w/(9t). Assume w>=0 and e>11w+14, the exact range of the A9 reduction.

**Theorem 1 (sharper rigidity and nonvanishing).** The imbalance satisfies
\[
 e-w\le k\le e+w/2.
\]
Both reciprocal differential residuals and the Wronskian residual in A9 (11) are nonzero. Their degrees are bounded by
\[
 D_5=k-e+2w,\quad D_6=2(k-e+w),\quad D_Z=2e+w-2k\le3w.
\]
In particular the previous lower endpoint e-2w and Wronskian bound 5w can be improved. This does not exclude w>0 or improve the current numerical lower bound on L.

**Theorem 2 (fixed-defect reconstruction).** At a specified (p,t,h,k) in this range, all primitive smaller-fiber monic root polynomials can be enumerated, with possible duplicates, in at most
\[
 2p^{\,k-e+6w+2\epsilon+5}\,\operatorname{poly}(t,\log p)
 \ \le\ 2p^{\,\lfloor13w/2\rfloor+7}\,\operatorname{poly}(t,\log p)
\]
bit operations, where the displayed polynomial factor is independent of w. This is a conservative upper bound for a direct, exact reference algorithm, not a practical promise at large p. For fixed low-degree residual parameters there are at most p candidate reciprocal prefixes, and exactly at most one if their leading terms cancel. No enumeration of subsets of U is required. The algorithm is exhaustive and sound, not merely a necessary-condition filter. Combining with [A88's explicit norm bound](cyclotomic-norm-agent88.md) p<=t^8/4096 (t>5, h/t>=1/5, primitive), all prime fields at any given t,h in this range can be searched in t^{O(w+1)} bit operations. In particular positive fixed defect w admits all-field polynomial-time enumeration in the numerical quotient order t; when w=o(t/log t), the bound is subexponential in t. The sharper [A21 norm bound](cyclotomic-norm-multiplicity-agent21.md) can be substituted for the conservative prime cutoff.

## 2. Nonvanishing and tightened imbalance

Use the notation of A9 §§2–5: reciprocal S of A=R(0)P_0, degree a=(4e-w-k)/2, constant 1; P, the reciprocal of Q, has degree at most e+epsilon, and P congruent S^4 modulo x^h. Put delta=x d/dx and
\[
 q_A=(4e+w-3k)/2,\quad q_R=(2e+w-k)/2,\quad D_W=(5k-4e+w)/2.
\]
The A9 conclusion e-2w<=k<=e+w/2 supplies polynomials N,E,T5,T6,N_A,N_R of constant 1 with deg N<=D_W, deg E<=w+epsilon, deg T5<=q_A, deg T6<=q_R and
\[
 N_A=T5+\delta T5/(5h),\quad N_R=T6+\delta T6/(6h),\quad
 T5\equiv S^5,\ T6\equiv S^6\pmod{x^e}.
\]
The A9 diagonal nonresonance ensures deg N_A=deg T5 and deg N_R=deg T6 (not necessarily equality with their nominal upper bounds). With J=e-w,
\[
 NN_A-ET5=x^J P_5,\qquad NN_R-ET6=x^J P_6,
\quad 5T5\,\delta T6-6T6\,\delta T5=x^e Z. \tag{1}
\]
The degree estimates in A9 give deg P5<=D5, deg P6<=D6 and deg Z<=DZ. Their elimination identity, with nu=-4h, is
\[
 x^w ZN=-30h(P_5T6-P_6T5). \tag{2}
\]
These identities are exact polynomials, with all scalar divisions permitted in this range.

First Z cannot vanish. If Z=0, compare logarithmic derivatives over the algebraic closure: each root is nonzero (unit constant terms) and the multiplicities satisfy 5m_6=6m_5 modulo p. This is integer equality, since both degrees are less than e and p>t=9e-4w>6e. It follows that T5=H^5 and T6=H^6 for H=T6/T5 in F_p[x] with H(0)=1 and j=deg H<=q_R/6. Indeed the multiplicities are multiples of 5 and 6 with matching quotient; the constants fix the scalar factors. Taking their ratio gives S=H+x^e V, with deg V=a-e=q_R-w>epsilon and j<e. Since e>11w+14, h=2e-w>e and
\[
 4j<e,\qquad 3j+a-e<h-e.
\]
For example q_R<=(e+3w)/2 gives 3j+a-e<=(3/2)q_R-w<=3e/4+5w/4<e-w. Also a-e>=e/2-3w/4>epsilon. Expand
\[
 P\equiv H^4+4x^e H^3 V\pmod{x^h}.
\]
Both sides have degree less than h, so equality is exact. The second summand has degree e+3j+a-e=a+3j>e+epsilon, strictly higher than the first, impossible for P. Thus Z is nonzero.

If P6=0, equality NN_R=ET6 and the degree preservation of N_R give deg N=deg E<=w+epsilon. Hence deg(NN_A-ET5)<=w+epsilon+q_A<e-w, since q_A<=(e+7w)/2 and e>11w+14. The first equation of (1) forces P5=0. By (2), Z=0, a contradiction. Similarly P5=0 forces deg N=deg E and then deg(NN_R-ET6)<=w+epsilon+q_R<e-w, so P6=0, also impossible. Nonzero P6 implies D_W+q_R>=e-w; but D_W+q_R=2k-e+w, giving k>=e-w. This proves Theorem 1. None of these steps assumes exact reciprocal degrees where a constant term may vanish on reversal.

## 3. A single triangular first-order ODE

Write A_1=P5, B_1=P6 and C_1=x^w ZE/30. For avoidance of confusion, these names refer to the low-degree residuals here, not A9's earlier normalized factor A. Substituting N_A into (1) yields
\[
 N\delta T5+5h(N-E)T5=5h x^J A_1.
\]
As T5 congruent S^5 modulo x^e, and all relevant constants are units, division by 5S^4 gives
\[
 N(\delta S+hS)\equiv hES\pmod{x^J}.
\]
Also (2) becomes
\[
 x^w ZN\equiv-30h S^5(A_1S-B_1)\pmod{x^J}.
\]
Multiply this latter identity by delta S+hS and use the former. Cancel h and the unit S, obtaining
\[
 \boxed{S^4(A_1 S-B_1)(\delta S+hS)+C_1\equiv0\pmod{x^J}.} \tag{3}
\]
Here A_1,B_1,C_1 are nonzero with degrees at most D5,D6,2w+DZ+epsilon respectively, and C_1 is divisible by x^w. It is harmless for reconstruction to enumerate all such C_1, not just those factoring as x^w ZE/30: the final root-polynomial checks ensure soundness.

Let d=min(ord A_1,ord B_1), and write alpha=[x^d]A_1, beta_1=[x^d]B_1, not both zero. The order of C_1 must be at least d for any solution. We recover S with S(0)=1 through degree M=max(q_A,q_R). The coefficient at degree d of (3) gives h(alpha-beta_1)+[x^d]C_1=0. At degree n+d, n>=1, the coefficient of the still unknown s_n=[x^n]S is exactly
\[
 L_n=\alpha(n+6h)-\beta_1(n+5h)
     =(\alpha-\beta_1)n+h(6\alpha-5\beta_1). \tag{4}
\]
To see this directly, expand (3) as A_1(S^5 delta S+h S^6)-B_1(S^4 delta S+h S^5)+C_1. In degree n of each unit-series product only a single occurrence of s_n is possible and all other factors contributing to that occurrence have degree zero. The delta S constant coefficient is zero. Higher coefficients of A_1,B_1 multiply terms already known, and no coefficient s_i with i>n enters. This proves the literal triangular recurrence, without a division by A_1 S-B_1 or a loss of precision depending on its order.

If alpha=beta_1, both are nonzero, and L_n=h alpha is a unit for every n. Otherwise the affine function L_n has at most one zero for 1<=n<=M<p. At that index the equation either contradicts earlier coefficients or leaves s_n arbitrary, with at most p choices. Every other coefficient is uniquely determined by the residual and earlier coefficients. In particular when d<w, C_1 has zero coefficient at d and the constant equation forces alpha=beta_1, so recovery is resonance-free.

All needed coefficients are below the precision of (3): k>=e-w gives q_A<=e/2+2w and q_R<=e/2+w, while d<=D5<=5w/2. Thus M+d<=e/2+9w/2<e-w=J by e>11w+14. Also M<e<p. This proves the bounded-branching recovery for every admissible indicator.

## 4. Complete candidate reconstruction and soundness

For each specified p,t,h,k, discard invalid parity and sizes, compute the degree bounds, and enumerate A_1 normalized to have first nonzero coefficient 1, all nonzero B_1 of degree <=D6, and all nonzero C_1 divisible by x^w with degree <=2w+DZ+epsilon. This loses no witnesses because (3) is homogeneous in the three residual coefficients under common nonzero scalar multiplication. Use (4), after the constant equations, to reconstruct all possible prefixes s_0,...,s_M.

The actual T5 and T6 are determined by these prefixes: they equal the truncations of S^5 through q_A and S^6 through q_R, respectively, since q_A,q_R<e. They have constant 1. Divide T6 by T5 as a unit series modulo x^e to determine S modulo x^e. Reject incompatible prefixes or power congruences if desired. Then the known reciprocal P of Q is congruent S^4 modulo x^e and has degree at most e+epsilon. Enumerate its last epsilon+1 coefficients (indices e through e+epsilon). The unit fourth root of P modulo x^h is unique with constant 1: the coefficient of index n is determined by the earlier coefficients and multiplication by the nonzero scalar 4. Recover S modulo x^h this way. In the actual witness a<h (indeed h-a=(k-w)/2>0), so this recovers the full polynomial S. Require deg S=a. Its leading coefficient S_a is nonzero and the A9 factor A=R(0)P_0 has constant -1. Thus
\[
 A(X)=-X^a S(1/X)/S_a.
\]
Enumerate each nonzero scale R(0)=r in F_p and form the monic candidate F_0(X)=X^b+A(X)/r. Test exactly that F_0 divides X^t-1 and that its root subset has trivial multiplicative stabilizer.

These final tests are sufficient, not merely necessary. Since t divides p-1, X^t-1 is split and squarefree. Any monic divisor F_0 of degree 0<b<t defines a literal nonempty proper subset of U. Its coefficients of degrees b-1 through b-h+1 are zero, with coefficient of degree b-h=a nonzero; Newton identities and h<p show that its first nonzero power sum is exactly the h-th. Discrete Fourier inversion on U gives indicator degree t-h. Its constant coefficient is nonzero, so if multiplication by a root of unity z in U stabilizes the root set, F_0(zX)=z^b F_0(X) and comparison of constants gives z^b=1. Comparing the remaining coefficients shows the stabilizer is trivial iff gcd(t, all exponents of nonzero coefficients of F_0)=1. This is a direct integer gcd test; neither finding a subgroup generator nor polynomial factorization is necessary. Recover larger fibers by complementation if desired. Conversely every admissible original indicator yields the residuals and passes every reconstruction step, so the enumeration is exhaustive.

The number of normalized A_1 choices is (p^{D5+1}-1)/(p-1)<=2p^{D5}. B_1 and C_1 choices are at most p^{D6+1} and p^{w+DZ+epsilon+1}. Each choice yields at most p prefixes, each prefix at most p^{epsilon+1} completions of P and p-1 scales. Multiplying gives the exponent
\[
 D5+D6+w+DZ+2\epsilon+5
 = k-e+6w+2\epsilon+5
 \le 13w/2+7.
\]
Every coefficient operation and polynomial test is polynomial time in t and log p, even with elementary dense multiplication and modular inversion. Enumerating all k in the permitted interval costs only a polynomial factor in t. The h/t>=1/5 hypothesis for the A88 prime cutoff follows here from 5h-t=e-w>0. Enumerating p<=t^8/4096 with p=1 mod t and deterministic trial division costs polynomial time in the numerical t; substituting the cutoff in the displayed bound proves the all-field t^{O(w+1)} claim. If w=o(t/log t), the logarithm of this bound is o(t). This is a search theorem, not an assertion that the resulting set is empty.

## 5. Reproducible checks and open work

[Exact Python reference](sims/near_boundary_recovery49.py), Git blob f00c17f1875c4987e4abfbcba0dc0d0f31f76121. Run with Python 3; no dependencies. The recover function implements (4), handling arbitrary valuation and resonance. candidate_factors implements the complete (potentially expensive) enumeration including exact monic division and primitivity. Self-test output:
\`\`\`
PASS 210 synthetic series (131 resonant, 37 equal leads), 1680 coefficient perturbations, 7200 exhaustive residual buckets
\`\`\`
The exhaustive buckets use F_5 and length-four unit series, comparing every returned series to a direct enumeration. These are diagnostics of the recurrence, not a census of actual near-boundary indicators. No full positive-w search at an actual large quotient is claimed.

[Lean scalar checks](NearBoundaryRecovery49.lean), blob b66954e7f51e9f3739a74687cb1a77db1a8792be, Lean 4.36.0-rc2 with --error=hasSorry. Eight successful declarations cover nonvanishing degree bounds, tightened lower bound, common-power contradiction precision, reconstruction precision, parameter count and affine multiplier algebra. Only standard axioms (propext, Quot.sound, Classical.choice) appear. The polynomial identities, reciprocal reconstruction and cyclotomic norm argument remain analytic. Independent review and scoped external priority pending.

The exact-boundary proof already handles w=0. This advances the genuine positive-w asymptotic frontier through a bounded-defect parameterization and exact low-dimensional ODE, but it does not yet rule out sequences w/e→0. A useful next obligation is to combine the ODE's one-resonance structure with the exact high-degree reversal, perhaps excluding bounded positive w uniformly rather than running the high-exponent reference search. The original L remains in [7/9,4/5]; no original-solution count changes.
