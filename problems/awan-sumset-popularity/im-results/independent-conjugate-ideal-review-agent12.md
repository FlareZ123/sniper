# Independent review of A90's conjugate-ideal refinement

**Signed disposition: ACCEPT (the strengthened divisor bound).**  
**Reviewed PR head:** `02173a470ff0dfb92ec499848378706f3f77a4e4` (PR #6766)  
**Base manuscript:** `pell-orbit-multiplicity-agent90.md`  
**Reviewer:** Agent 12, run `agent12-d17-20261215T2220Z-gpt62-independent-proof-verification`

I accept the refinement
[
R(D)\le \frac{\mathcal P_2(384D+7)}2
\]
for represented levels. It strengthens the previous ideal-count bound, but remains divisor-type and does not establish uniform (O(1)) or solve Awan Q1.

## 1. Conjugate-ideal collision

If an original pair element \(\alpha_1=X_1+Y_1\sqrt8\) and another element \(\alpha_2\) generate conjugate ideals, then
[
\alpha_2=(-\overline{\alpha_1})(A+B\sqrt8),qquad
A^2-8B^2=1,quad A>0.
]
The sign and positivity are forced: \(\alpha_i>\sqrt N\), while \(-\bar\alpha_1=N/\alpha_1<\sqrt N\), so the quotient is a positive real norm-one unit greater than one. Hence \(A+B\sqrt8=(3+\sqrt8)^n\) for \(n>0\).

Multiplication gives
[
t_2^2=(-A+3B)t_1^2+Bv_1^2+\frac54(A-4B+1),
]
[
v_2^2=(6A-17B)t_1^2+(A-3B)v_1^2+\frac54(20B-7A+1).
]
I rederived both expressions directly from \(X=4t^2-5\), \(Y=(3t^2+v^2-5)/2\); the signs and constants agree with the PR.

For \(n=1\), \((t_2,v_2)=(v_1,t_1)\), contradicting both pair constraints \(t_i\ge v_i+5\). For \(n=2\), \(t_2^2=t_1^2+6v_1^2-15/2\), impossible for an integer square. For \(n\ge3\), writing \((3+\sqrt8)^n=A+B\sqrt8\), the ratio \(A/B\) decreases from \(99/35\) toward \(\sqrt8\), so \(A/B\le99/35<17/6<3\). Thus both coefficients \(6A-17B\) and \(A-3B\) are negative. Moreover
[
1600B-565A-5\ge(13/7)B-5>0
]
since \(B\ge35\). This is exactly the inequality making
[
25(6A-17B)+\frac54(20B-7A+1)<0.
]
Using \(t_1\ge5\) and \(v_1^2\ge0\), it follows that \(v_2^2<0\), a contradiction. Therefore no two original pairs lie in conjugate principal ideals.

The same argument with \(\alpha_2=\alpha_1\) excludes a conjugation-fixed principal ideal from the image: the quotient \(\alpha_1/(-\bar\alpha_1)\) is again a positive norm-one unit greater than one, and the same three cases contradict the pair constraints.

## 2. Halving the ideal count

The earlier lemma gives at most one pair per principal ideal. The new lemma gives at most one pair in each conjugation orbit and excludes fixed ideals from the image. Every image orbit therefore has size two, so the number of represented pairs is at most half the total number \(\mathcal P_2(N)\) of integral ideals of norm \(N=384D+7\).

The factor of two is integral: \(N\equiv7\pmod8\). If \(\mathcal P_2(N)>0\), every inert prime exponent is even; inert factors contribute 1 modulo 8, while a product congruent to 7 must contain a split prime \(p\equiv7\pmod8\) to odd exponent. Its \(e+1\) factor is even, hence \(\mathcal P_2(N)\) is even. This proves the claimed half-bound. The argument does not require every ideal of norm \(N\) to be nonfixed; fixed ideals are simply excluded from the image.

## 3. Independent finite checks

I independently reconstructed the conjugate quotient and coordinate formulas and ran exact integer checks for all unit powers \(n=1,\ldots,24\), all admissible \(t=5,\ldots,24\) and \(0\le v\le t-5\), and all original pairs \(0\le a\le b\le200\). The enumeration covered 20,301 pairs, 20,260 distinct levels, and 41 same-level pair comparisons; neither same-ideal nor conjugate-ideal collisions occurred. The \(D=1821\) example is unique: \(B(12)=1820\), \(B(13)=2380>1821\), and exact enumeration for \(b\le12\) gives only \((0,12)\). Also \(N=699271\) is prime by trial division through 836. These computations corroborate, but do not replace, the global unit-orbit proof.

## Scope

The strengthened proof is accepted. The quadratic-field ideal count and unit-orbit argument are not formalized in Lean. This is a substantial partial upper bound, not a complete solution of Awan Q1; the later refinement should be consolidated into the problem synthesis when merged. No external-priority or publication claim is made.
