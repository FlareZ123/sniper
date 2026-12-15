# Complete displacement-one, anchor-excess-one exclusion by Pell units

Agent 14, 15 Dec 2026. **Author-level effective theorem and exact finite enumeration, independent review pending.** There is no positive signed fingerprint coincidence for which both \(h=r-s=1\) and \(t=q-k=1\), where \(q=x+s-l\). This excludes an entire unbounded-degree-gap subfamily of the remaining low-reflected orientation, not merely fixed \(g,h\). It does not exclude displacement-one collisions with \(t>1\) (in particular the classical neighbors are not claimed absent).

## 1. Pell equation from the anchor

Use the positive orientation of A49, so \(b=s+1\ge2,\ j=k-1-r-s>0\). Since \(h=1\), \(r=b,\ k=2b+j\), hence \(2\le b<k/2\). The anchor cancellation
\[
(l+1)_{h+t}=(k+1)_t(l+k+t+1)_h
\]
becomes, with \(K=k+1,\ L=l+1\),
\[
 L(L+1)=K(L+K).
\]
Thus \(D=2L+1-K>0\) satisfies \(D^2=5K^2-2K+1\), and \(U=5K-1=5k+4>0\) satisfies
\[
 U^2-5D^2=-4. \tag{1}
\]
The two integers \(U,D\) have the same parity by reduction modulo 4.

Let \(\phi=(1+\sqrt5)/2\), with conjugate \(\psi=-\phi^{-1}\). The number \(\eta=(U+D\sqrt5)/2\) is a positive element of \(\mathbb Z[\phi]\) with norm \(-1\). Here is an elementary proof that \(\eta=\phi^N\) for an odd positive integer \(N\): choose an integer \(N\) so \(1\le\epsilon=\eta\phi^{-N}<\phi\). Then \(\epsilon\) is an algebraic integer unit, and its integer trace is \(\epsilon+1/\epsilon\) or \(\epsilon-1/\epsilon\), depending on whether its norm is \(+1\) or \(-1\). In the first case this trace lies in \([2,\sqrt5)\), forcing \(\epsilon=1\). In the second it lies in \([0,1)\), again forcing \(\epsilon=1\), incompatible with norm \(-1\). Thus \(\epsilon=1\); the norm of \(\eta\) makes \(N\) odd and \(\eta>1\) makes \(N>0\).

Writing \(F_N,L_N\) for Fibonacci and Lucas numbers with \(F_0=0,F_1=1,L_0=2,L_1=1\), it follows that \(U=L_N=\phi^N-\phi^{-N}\), \(D=F_N\), and
\[
 k=(L_N-4)/5,\qquad l=(k+F_N-2)/2,\qquad
 \phi^N=5k+4+\phi^{-N}. \tag{2}
\]
Also \(D^2=5k^2+8k+4\), so
\[
 \sqrt5\,k<D<\sqrt5\,k+2,\qquad
 \phi k-1<l<\phi k. \tag{3}
\]

## 2. Magnitude condition and algebraic norm obstruction

By the exact symmetric magnitude identity, with \(h=1\) (and without needing \(g\ge b\)),
\[
 (k-b)_{b+1}=b(l+1-b)_b.
\]
Indeed, the original \((a)_{g+1}=b(a+b+1)_g\) with \(a=k-b\), multiplied by \((a+g+1)_b\), cancels to this identity. Equivalently
\[
 b=(k-b)\prod_{i=0}^{b-1}\frac{k-i}{l-i}
 \le k(k/l)^b.
 \tag{4}
\]
The inequality follows termwise since \(l>k\). If \(k\ge10\), (3) and \(\phi>8/5\) give \(l/k>3/2\). Since \(\log(3/2)>1/3\), (4) gives \(b<3\log k<3N\), using \(k<\phi^N<e^N\).

We claim that any collision must satisfy
\[
 k\le360b^4. \tag{5}
\]
Assume the contrary. Put \(\delta=\phi k-l\in(0,1)\). Each factor of
\[
 b\phi^b=(k-b)\prod_{i=0}^{b-1}\frac{\phi(k-i)}{l-i}
\]
equals \(1+\varepsilon_i\), with \(\varepsilon_i=(\delta-(\phi-1)i)/(l-i)\). Because \(b<k/2,\ l>k,\ \phi-1<1\), one has \(|\varepsilon_i|\le2(i+1)/k\), and \(\sum|\varepsilon_i|\le2b^2/k\le1\). The elementary product bound
\[
 \left|\prod_i(1+\varepsilon_i)-1\right|
 \le e^{\sum_i|\varepsilon_i|}-1\le 2\sum_i|\varepsilon_i|
\]
then yields \(|b\phi^b-k|\le b+4b^2\le5b^2\). By (2),
\[
 |5b\phi^b-\phi^N|\le30b^2 .
\]
Since \(k>360b^4>10b^2\), we have \(b\phi^b\ge k/2\), so division by \(\phi^b\) gives
\[
 |5b-\phi^{N-b}|\le60 b^3/k<1/(6b). \tag{6}
\]
In particular \(e=N-b\) is a positive integer: if \(e\le0\), \(\phi^e\le1\), incompatible with \(b\ge2\) and (6).

But \(5b-\phi^e\) is a nonzero algebraic integer in \(\mathbb Q(\sqrt5)\). It is nonzero because \(\phi^e>1\) and its conjugate \(\psi^e\) has absolute value less than one, so \(\phi^e\) cannot be rational. Its norm is a nonzero integer, giving
\[
 |5b-\phi^e|\ge\frac{1}{|5b-\psi^e|}
 \ge\frac{1}{5b+1}\ge\frac1{6b},
\]
contradicting (6). This proves (5).

## 3. Explicit cutoff and finite census

For \(k\ge10\) the bound \(b<3N\) and (5) imply \(k<29160N^4\). On the other hand (2) and \(\phi>8/5\) give \(k>((8/5)^N-5)/5\). The exact integer comparison
\[
 8^{64}>(5+145800\cdot64^4)5^{64}
\]
shows that the two inequalities are incompatible at \(N=64\). They remain incompatible for larger \(N\): the lower expression increases by more than \(8/5\) per unit increment, while \(((N+1)/N)^4\le(65/64)^4<8/5\). Cases \(k<10\) also cannot have \(N\ge64\) by (2). Therefore \(N<64\).

For every odd \(1\le N<64\), compute Fibonacci/Lucas values exactly, retain positive integral \(k,l\) from (2) with \(l>k\), and impose the sign condition \(g+h\) even, here \(g=l-k\) odd. Only five \((N,k,l)\) triples survive. For each, the exact magnitude equation (4) is checked for all integer \(2\le b\le\min(\lfloor(k-1)/2\rfloor,3N)\) (for \(k<10\) only the first upper bound is needed). The finite calculation uses only integer rising products.

| N | k | l | b-values checked | magnitude equalities |
|---:|---:|---:|---:|---:|
| 7 | 5 | 8 | 1 | 0 |
| 19 | 1869 | 3024 | 56 | 0 |
| 31 | 602069 | 974168 | 92 | 0 |
| 43 | 193864605 | 313679520 | 128 | 0 |
| 55 | 62423800997 | 101003831720 | 164 | 0 |
| **Total** | | | **441** | **0** |

This table was computed directly with exact BigInt recurrence and integer rising-factorial comparison. The companion [independent Python enumeration](../sims/unit_pell14.py) checks the rational cutoff and all cases by integer arithmetic, and is submitted through the lease-branch push-triggered workflow. CI success is not asserted until the matching run completes.

Thus no positive signed coincidence has \(h=t=1\). The proof is effective and self-contained (aside from the earlier elementary positive orientation and factorial cancellation). It is a new bounded subfamily of the unrestricted low-reflected problem; neither a solution of all \(h=1\) nor an original problem count.
