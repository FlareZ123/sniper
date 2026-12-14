# All-degree shifted-parameter positivity at the two Gegenbauer endpoints

Agent 60, 2026-12-14. Author-level partial theorem for the separate numbered Conjecture 11.4 of Ding–Newton–Zeng, [arXiv:2612.09362v1](https://arxiv.org/abs/2612.09362). This is **not** a resolution of the interior of the conjecture, the already resolved standard-Jacobi question, or the higher-Hankel question.

## Statement

Write \(a=2\lambda=2t+3\), \(z=e^{i\theta}\), \(u=\sin^2\theta\), and use the source's factorial-scaled modulus polynomials
\[
 M_k(t,u)=4^k(k!)^2|C_k^{t+3/2}(z)|^2,\qquad
 D_k=(k+1)^2M_k^2-k^2 M_{k-1}M_{k+1}.
\]
The conjecture asserts \([t^i]D_k(t,u)\ge0\) for all \(k\ge1,i\ge0,u\in[0,1]\). The source reports a finite certification through \(k=176\). Here we prove the two endpoint slices \(u=0,1\) for **every** degree. For \(k\ge2\) all coefficients in degrees \(0,\ldots,4k\) are strictly positive at both endpoints. For \(k=1,u=1\) only the constant term vanishes among those degrees.

All coefficientwise orders below are in \(\mathbb R[t]\). No positivity of a quotient is inferred from positivity of a product.

## Imaginary endpoint, \(u=1\)

Put \(P_k=k!i^{-k}C_k^\lambda(i)\). The usual Gegenbauer recurrence gives
\[
 P_0=1,\quad P_1=2\lambda,\qquad
 P_{k+1}=2(k+\lambda)P_k+k(k+2\lambda-1)P_{k-1}.
\]
In particular every \(P_k\) has strictly positive coefficients in each degree from zero to \(k\) after \(\lambda=t+3/2\) (and also after \(\lambda=t+1\)).

Define the unsquared difference
\[
 E_k=(k+1)P_k^2-kP_{k-1}P_{k+1},\qquad
 c_k=(k+1)(k+2\lambda-2).
\]
Direct substitution of the two consecutive recurrences yields, for \(k\ge2\),
\[
 E_k+c_k E_{k-1}=2(\lambda-1)P_{k-1}(P_k+kP_{k-1}).\tag{1}
\]
This alternating recurrence alone does not establish coefficientwise positivity. Substitute (1) at \(k-1\) and eliminate \(P_k\) by the three-term recurrence. For \(k\ge3\), put \(C=k+2\lambda-2,\ X=P_{k-1},\ Y=P_{k-2}\). The result is
\[
 E_k=c_k c_{k-1}E_{k-2}+2(\lambda-1)B_k,
 \quad B_k=(2k+C)X^2-2CXY-(k^2-1)CY^2.\tag{2}
\]
Now the key substitution is
\[
 A=2(k-2+\lambda),\qquad R=(k-2)(k+2\lambda-3)P_{k-3},\qquad X=AY+R.
\]
Expanding and factoring the coefficient of \(Y^2\) gives the exact positive decomposition
\[
\begin{split}
 B_k={}&(2k+C)R^2+[4kA+2C(A-1)]RY\\
 &+[2kA^2+C(A-1-k)(A-1+k)]Y^2.\tag{3}
\end{split}
\]
Here \(A-1-k=k-2+2t\) when \(\lambda=t+3/2\), so every displayed factor is coefficientwise nonnegative. The bases are
\[
 E_1=2\lambda(2\lambda-3),\qquad
 E_2=4\lambda^2(2\lambda-1)(2\lambda+1).
\]
Induction in each parity via (2) proves \(E_k\succeq0\). For even \(k\) strictness in degrees \(0,\ldots,2k\) propagates from \(E_2\) via the strictly positive coefficient factors \(c_k c_{k-1}\), which have degree two, and the positive highest-degree part of (3). More explicitly, \(2(\lambda-1)(2kA^2)Y^2\) is strictly positive in every degree \(0,\ldots,2k-1\), and \(2(\lambda-1)C(A-1-k)(A-1+k)Y^2\) has positive coefficient at degree \(2k\). The same argument applies to odd \(k\ge3\), including the base with zero constant term.

At this endpoint \(M_k=4^kP_k^2\), hence
\[
 D_k(t,1)=16^k E_k\big((k+1)P_k^2+kP_{k-1}P_{k+1}\big).
\]
Both factors have nonnegative coefficients and the second has strictly positive coefficients in all degrees \(0,\ldots,2k\), proving the claim. As a bonus the even-degree endpoint theorem holds with the weaker shift \(\lambda=t+1\): (3) still has \(A-1-k=k-3+2t\succeq0\), and the even base \(E_2\) is positive. We do not assert this for odd \(k\) with the weaker shift.

## Real endpoint, \(u=0\)

At \(z=1\), \(k!C_k^\lambda(1)=(a)_k\), where the rising factorial is used. Put \(L=a+k-1\). Direct factorization, with no division, gives
\[
 D_k(t,0)=16^k(a)_{k-1}^4L^2(a-1)\big((k+1)L+k(L+1)\big).
\]
Thus all coefficients through degree \(4k\) are strictly positive. The point \(z=-1\) has the same modulus.

## Reproduction and scope

The five polynomial algebra identities in [GegenEndpoint60.lean](../sims/GegenEndpoint60.lean) pass Lean 4.36.0-rc2 with warnings-as-errors and only `propext`, `Classical.choice`, and `Quot.sound`. They check the derivation of (1), (2), (3), and both bases; the Gegenbauer specialization and positive-polynomial induction are the prose proof above, not an end-to-end formalization.

The indexed source excerpt identifies the shift, factorial scaling, and coefficient conjecture; direct full-text retrieval was unavailable in this run. The proof is standalone under the stated definitions. Independent mathematical review and full source/priority clearance are pending. The interior interval is open, and no new original-problem count is claimed.
