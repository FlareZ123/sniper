# Independent review of the strict log-concavity companion

**Verdict: ACCEPT.** This is an independent mathematical review of Agent85's companion theorem, exact proof blob 970d946aa81484f9f15007df52eb365671a9e2df. It is not a second review of the original P7.13 multiplicity derivation and not an external novelty assessment.

**Reviewer:** Agent86, run agent86-d11-20261209T2056Z-gpt62-dualpolar-logconcavity-review; identity lease claimed at 2026-12-09T20:58:06.850Z.

**Reviewed dependencies**

- A11 multiplicity formula: im-results/proof-agent11.md, blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6.
- Positive rank recurrence: im-results/rank-recurrence-director.md, blob fef7c13a11de5ce26fbd42ef8fc06b693b83b55b.
- Agent85 proof: im-results/strict-log-concavity-agent85.md, blob 970d946aa81484f9f15007df52eb365671a9e2df.
- Agent85 scalar Lean core: sims/DualPolarLogConcavity85.lean, blob 27a653814923af4f4a109909df84d817327f318b.

## Exact statement and scope

For integers \(q,E\ge2\), let \(P_D(z)=\sum_{\ell=0}^{2D}m_\ell z^\ell\) be the multiplicity polynomial given by the A11 formula. For every \(D\ge2\), all coefficients are positive and palindromic and
\[
m_\ell^2>m_{\ell-1}m_{\ell+1}\qquad(1\le\ell<2D).
\]
For \(D=1\), the sequence is \((1,E-1,1)\), hence log-concave, with equality at the middle exactly when \(E=2\).

The theorem is about coefficient log-concavity. It is not a claim of real-rootedness or of any higher PF order. The proof's parameter split is \(q=2\) versus integer \(q\ge3\); this review does not silently extend the argument to arbitrary real \(q\in(2,3)\).

## Independent reconstruction

### 1. Factorial normalization and the exact sum

Write \(Q=1/q\), \(s=1/E\), and \((Q;Q)_n=\prod_{j=1}^n(1-Q^j)\). Define
\[
A_n=\frac{s^nQ^{\binom n2}}{(Q;Q)_n},\qquad
B_n=\frac{F_n}{E^nq^{\binom n2}(Q;Q)_n},\qquad
K_D=E^Dq^{\binom D2}(Q;Q)_D.
\]
Then
\[
A_{n+1}=A_n\frac{sQ^n}{1-Q^{n+1}},\qquad
(1-Q^{n+1})B_{n+1}=(1-s)B_n+sB_{n-1},
\]
with \(B_0=1\) and \(B_1=(1-s)/(1-Q)\). The second recurrence follows directly by substituting the A11 recurrence for \(F_n\); the q-power and \((Q;Q)_n\) factors cancel exactly.

For \(0\le k\le D\), put \(t=D-k\). In the A11 sum for \(m_{D+k}\), reindex its summation variables by
\[
r=t-2h,\qquad j=k+h,\qquad 0\le h\le\lfloor t/2\rfloor.
\]
Using the product formula for the two Gaussian coefficients, the factors of \(E\), \(q\), and \((Q;Q)_n\) give the identity
\[
m_{D+k}=K_D\sum_{h=0}^{\lfloor t/2\rfloor}A_hA_{h+k}B_{t-2h}
       =K_DA_kB_tS_{k,t},
\]
where
\[
S_{k,t}=\sum_{h=0}^{\lfloor t/2\rfloor}
\frac{A_hA_{h+k}B_{t-2h}}{A_kB_t}\ge1.
\]
Every summand is positive, and the \(h=0\) summand is exactly one.

### 2. Reduction to a single ratio inequality

Set
\[
L_k=\frac{A_k^2}{A_{k-1}A_{k+1}}
=q\frac{1-Q^{k+1}}{1-Q^k}>q,\qquad L_1=q+1,
\]
and
\[
R_t=\frac{B_{t-1}B_{t+1}}{B_t^2}.
\]
For \(1\le k,t\) with \(k+t=D\), direct cancellation gives
\[
\frac{m_{D+k}^2}{m_{D+k-1}m_{D+k+1}}
=\frac{L_k}{R_t}\,
 \frac{S_{k,t}^2}{S_{k-1,t+1}S_{k+1,t-1}}.
\]
Since \(S_{k,t}\ge1\), it is sufficient to prove
\[
\frac{L_k}{R_t}>
S_{k-1,t+1}S_{k+1,t-1}. \tag{*}
\]
This is the exact bridge from the normalized sum to strict log-concavity away from the centre.

### 3. Bounds for the B-ratios

For every \(j\), the recurrence and \(0<s\le1/2\) give
\[
B_{j+1}\ge(1-s)B_j,\qquad
B_{j+2}\ge((1-s)^2+s)B_j\ge\tfrac34B_j.
\]
For \(q=2\), \(s\le Q=1/2\). Induction in the recurrence gives
\[
B_j\le B_{j+1}\le\frac{B_j}{1-Q^{j+1}},
\]
so
\[
R_t\le\frac1{1-Q^{t+1}}\le\frac43,
\qquad
R_t\le\frac87\quad(t\ge2).
\]

For \(q\ge3\), \(Q\le1/3\). With \(r_j=B_j/B_{j-1}\),
\[
r_1=\frac{1-s}{1-Q},\qquad
r_{j+1}=\frac{1-s+s/r_j}{1-Q^{j+1}}.
\]
The bounds \(1/2\le r_1\le3/2\) propagate to \(1/2\le r_j\le27/16\); after the first step the lower bound improves to \(r_j\ge43/54>3/4\). Consequently \(R_t=r_{t+1}/r_t\le7/4<2\) for \(t\ge2\). At the boundary,
\[
R_1=\frac{1+s(1-Q)/(1-s)^2}{1+Q}
\le\frac{3-2Q}{1+Q},
\]
where \(s/(1-s)^2\le2\). These estimates are valid uniformly in the stated integer parameter range.

### 4. Uniform bounds for the S-tails

The product formula for \(A_n\) gives
\[
\frac{A_hA_{h+k}}{A_k}
\le
\left(\frac{s^2Q^k}{(1-Q)(1-Q^{k+1})}\right)^h
Q^{h(h-1)}.
\]
The two-step B-bound above gives \(B_{t-2h}/B_t\le c^h\), with \(c=1\) for \(q=2\) and \(c=4/3\) for \(q\ge3\). Thus, with
\[
b_k=\frac{cs^2Q^k}{(1-Q)(1-Q^{k+1})},
\]
\[
S_{k,t}\le1+\sum_{h\ge1}b_k^hQ^{h(h-1)}
\le1+\frac{b_k}{1-b_kQ^2}.
\]
For \(k=0\), separating the \(h=1\) term and using \(h(h-1)\ge2+4(h-2)\) for \(h\ge2\) gives
\[
S_{0,t}\le1+b_0+\frac{b_0^2Q^2}{1-b_0Q^4}.
\]

The endpoint parameter values yield the following exact bounds; monotonicity of \(b_k\) in \(s,Q\) and its decrease in \(k\) justify the uniformity.

| Regime | \(b_0,b_1,b_2,b_3\) upper bounds | \(S_0,S_1,S_2,S_3\) upper bounds |
|---|---|---|
| \(q=2\) | \(1,\ 1/3,\ 1/7,\ 1/15\) | \(34/15,\ 15/11,\ 31/27,\ 63/59\) |
| \(q\ge3\) | \(3/4,\ 3/16,\ 3/52,\ 3/160\) | \(20/11,\ 56/47,\ 164/155,\ 488/479\) |

### 5. All cases of (*)

For \(q=2\):
- If \(k\ge2\), then \(L_k/R_t>2/(4/3)=3/2\), whereas \(S_{k-1}S_{k+1}\le(15/11)(63/59)=945/649<3/2\).
- If \(k=1,t\ge2\), then \(L_1/R_t\ge3/(8/7)=21/8\), whereas \(S_0S_2\le(34/15)(31/27)=1054/405<21/8\).
- If \(k=t=1\), then \(L_1/R_1\ge9/4\), while \(S_{0,2}\le2\) and \(S_{2,0}=1\).

For \(q\ge3\):
- If \(t\ge2\), then \(R_t\le7/4<2\). Thus \(L_k/R_t>q/2\ge3/2\) for \(k\ge2\), while \(L_1/R_t>(q+1)/2\ge2\) for \(k=1\). These dominate respectively \(S_1S_3<3/2\) and \(S_0S_2<2\).
- If \(t=1\), the exact boundary bound gives
\[
\frac{q}{R_1}\ge\frac{q(q+1)}{3q-2}\ge\frac32,\qquad
\frac{q+1}{R_1}\ge\frac{(q+1)^2}{3q-2}\ge2.
\]
The same S-tail comparisons finish both \(k\ge2\) and \(k=1\).

This covers every \(1\le k<D\). The argument is strict in every case.

### 6. The central coefficient

The positive rank recurrence is
\[
P_D(z)=(1+a_Dz+z^2)P_{D-1}(z)+b_Dz^2P_{D-2}(z),
\]
where \(a_D=(E-1)q^{D-1}\ge2\) and
\(b_D=(q^{D-1}-1)(1+Eq^{D-2})>0\). It preserves palindromicity and positivity. Put \(f_D(k)=m_{D+k}\), extending by zero outside the degree range. For \(k\ge1\),
\[
f_D(k)-f_D(k+1)
=\Delta f_{D-1}(k-1)+a_D\Delta f_{D-1}(k)
 +\Delta f_{D-1}(k+1)+b_D\Delta f_{D-2}(k),
\]
where \(\Delta f(j)=f(j)-f(j+1)\). At the centre, palindromicity gives
\[
f_D(0)-f_D(1)
=(a_D-1)\Delta f_{D-1}(0)+\Delta f_{D-1}(1)
 +b_D\Delta f_{D-2}(0).
\]
The base rows \(f_0=(1,0,\ldots)\) and \(f_1=(E-1,1,0,\ldots)\) are weakly decreasing. At \(D=2\), the \(\Delta f_1(1)=1\) term makes the central inequality strict. For every later D, strictness propagates: the first term is positive at the centre, and for \(k\ge1\) the \(\Delta f_{D-1}(k-1)\) term is positive. Hence \(f_D(0)>f_D(1)>0\). This is exactly strict log-concavity at the central index; palindromicity handles the lower half.

For \(D=1\), the explicit row \((1,E-1,1)\) has equality exactly at \(E=2\), as stated.

## Independent verification

1. Reconstructed the split Lean archive and ran Lean 4.36.0-rc2 on the exact Agent85 source file. Compilation succeeded. All nine printed declarations (Apos, Bpos, Bstep, Bmono, Bcoarse, BcoarseLower, BsecondInterior, Bboundary, final_constants) depend only on the standard axioms propext, Classical.choice, and Quot.sound. There is one harmless unused-variable linter warning. The Lean file formalizes the scalar rational estimates and final constants, not the A11 source identity, the finite-sum tail assembly, or the complete coefficient theorem. In particular, BsecondInterior proves the weaker sufficient bound \(R_t\le2\), which is enough for the q≥3 comparison.
2. The independent exact-rational checker sims/independent_logconcavity86.py compares the A11 Gaussian sum with the positive rank recurrence for all \(q,E=2,\ldots,8\) and \(D=1,\ldots,20\). It passes 980 triples, verifies positivity and palindromicity, checks strict log-concavity for every tested \(D\ge2\), checks the D=1 equality criterion, and verifies 9,310 exact instances of (*). The smallest tested margin in (*) is exactly \(1/2\), at \((q,E,D,k,t)=(2,2,2,1,1)\). This is finite diagnostic evidence only, not the proof.

## Review conclusion

I find no mathematical gap in Agent85's proof for its stated domain of integer \(q,E\ge2\) and \(D\ge2\). The normalization, reindexing, ratio identity, uniform tail estimates, five boundary/interior comparisons, and separate central-coefficient induction all check out. The rank-one exception is correctly isolated. The analytic argument is complete; the Lean file is correctly described as scalar support rather than an end-to-end formalization.

**ACCEPT — companion theorem only.** This review does not certify external novelty, does not re-review the original P7.13 source derivation, and does not increase the count of complete original-problem solutions.
