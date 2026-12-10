# Arbitrarily long fully overlapped middle row, separated outer lengths (A31)

**Theorem.** A connected three-row skew shape with lengths \(p,q,r\), both adjacent overlaps exactly \(q\), and \(\min(p,r)\ge2q\), satisfies the unscaled integer shift cap \(a-1\), where \(a=p+r-q\) is its width. This is uniform in \(q\). The \(q=1,2\) sectors were already covered; here \(q\ge3\). Independent review pending. No new original problem count.

## Six-term determinant collapse

The diagram is \((a,r,r)/(r-q,r-q,0)\), with \(N=p+q+r\). Define \(T_i=\prod_{j=0}^{i-1}(t+j)\), \(H_i=T_i/t\), \(J_q=H_q/(t+1)\), \(m=\min(p,r),M=\max(p,r),s=m-q,A=a-1\), and
\[
L_j=\prod_{i=q}^{q+j-1}(t+i),\quad U_j=\prod_{i=a-j}^{a-1}(t+i),\quad G=T_M H_q J_q.
\]
Let \(D=N!/(p!q!r!)\), \(B_1=Dq/(p+1),B_2=Dq/(r+1),E=Dq(q-1)/[(p+1)(r+1)]\), \(C=N!/[(a+2)!(q-1)!^2]\). These are multinomial integers. The long transposition coefficient equals \(C(q-1)/q\), so \(C/q\) is an integer as well. Grouping the six Kreweras determinant terms yields the exact identity
\[
F/G=tL_s P+C U_s R,\quad
P=(D-B_1-B_2+E)t^2+(D-2E)t+B_1+B_2+E,
\quad R=(t-1)(t-2)(t/q+1).
\]
In fact the four terms with \(T_pT_rJ_q\) have factors \(Dt(t+1),-B_1(t-1)(t+1),-B_2(t-1)(t+1),E(t-1)^2\); the remaining terms with \(T_aH_qJ_q\) have combined factor \(C(t-1)(t-2)[(t+1)-(q-1)t/q]\). Use \(T_pT_r=T_MH_q tL_s,T_a=T_M U_s\). All shifts in \(G\) are permitted.

## Rounded transport and efficient cubic seed

The following integral transport lemma avoids the cost of rounding a whole binomial multiplier. Set \(c_j=\binom{p+r-2}{q-1+j}\); for \(j<s\), \(l=q+j,u=a-1-j\) satisfy \(1\le l\le u\le A\) and \(lc_{j+1}=uc_j\). Starting at any positive integer \(d_0=k\), take
\[
d_{j+1}=\lceil u d_j/l\rceil,\quad e_j=ld_{j+1}-ud_j.
\]
Then \((d_{j+1}-d_j)t+e_j\) is an integral affine sum at cap \(A\): both coefficients are nonnegative and \(e_j\le l(d_{j+1}-d_j)\le A(d_{j+1}-d_j)\). Multiplying by the common word in each exchange and telescoping gives \(d_sL_s-kU_s\) in the monoid. The ceiling error obeys
\[
d_{j+1}/c_{j+1}\le d_j/c_j+1/c_{j+1}\le d_j/c_j+1/c_0,\qquad d_s\le(k+s)c_s/c_0.
\]

We construct \(CR+k t(t+A)^2\) in the cubic monoid. Write \(2C=A^3u+A^2v+Aw+h\), \(0\le v,w,h<A\), and allocate its constant with \(u\) copies of \((t+A)^3\), and one of \((t+A)^2(t+v),(t+1)(t+A)(t+w),(t+1)^2(t+h)\) for each nonzero digit. Their linear and quadratic costs \(\lambda,\mu\) satisfy
\[
\lambda\le6C/A+2A^2,\qquad \mu\le6C/A^2+6A+3 .
\]
Indeed the full words have ratios \(3/A,3/A^2\) to their constants, and the respective linear excesses of the three remainder words over \(3/A\) times their constants are at most \(A^2-A,A^2-2A+2,2A-1\). Their quadratic excesses sum to at most \(6A+3\).

Take
\[
k=\left\lceil[(3-2/q)C+\lambda]/A^2\right\rceil\le(3+6/A)C/A^2+3.
\]
The remaining linear coefficient lies in \([0,A^2)\); allocate its base-\(A\) digits using at most two words \(t(t+A)(t+i),t(t+1)(t+j)\), costing at most \(3A\) in quadratic coefficient. The target quadratic coefficient is \(Y=C(1-3/q)+2Ak\); allocate its remaining mass with \(t^2\) times affine shifts. For \(A\ge40\), \(C\ge A^4/4\) (at fixed \(a\), the minimum for \(q\ge3\) is \(q=3\), yielding \((a+3)(a+4)(a+5)(a+6)/4\)). Since \(k\ge(3-2/q)C/A^2\ge7C/(3A^2)\),
\[
Y\ge14C/(3A) >6C/A^2+9A+3 .
\]
The total number of words before padding is at most \(2C/A^3+6+Y/A\). The available leading coefficient is \(C/q+k\). As \(a\ge3q\), \(1/q-1/A\ge1/A\), and
\[
C/q-C(1-3/q)/A\ge C/A>k+2C/A^3+6.
\]
The final inequality uses the upper bound for \(k\) and \(C\ge A^4/4,A\ge40\). Thus the number of words fits; pad with \(t^3\). This proves the claimed cubic seed.

Multiply the seed certificate by \(U_s\), then add \(t(t+A)^2(d_sL_s-kU_s)\) from rounded transport. The result is \(CRU_s+d_s t(t+A)^2 L_s\) in the monoid. The remaining piece of \(F/G\) is \(tL_s(Xt^2+Y't+Z)\), with
\[
X=D-B_1-B_2+E-d_s,\quad Y'=D-2E-2A d_s,\quad Z=B_1+B_2+E-A^2 d_s .
\]

## Uniform all-order residual budget

Put \(n=p+r\) and \(\theta=qpr/[a(a+1)(a+2)]\). Exact factorial cancellation gives \(C c_s/(D c_0)=\theta\). Thus
\[
A^2 d_s/D\le\theta[3+6/A+(s+3)A^2/C]
\le\theta(3+10/A+12/A^2)<(10/3)\theta.
\]
Here \(s\le A\), and \(C\ge A^4/4\). Since \(n\ge4q,a=n-q\ge3n/4\), \(4pr\le n^2\), we have \(\theta\le4/27\). Further,
\[
(B_1+B_2)/(\theta D)=
\frac{a(a+1)(a+2)(n+2)}{pr(p+1)(r+1)}
\ge \frac{16a^3}{n^2(n+2)}\ge6
\]
when \(A\ge40\), by the two arithmetic-mean bounds on the denominator and \(a\ge3n/4\). Consequently \(Z\ge0\), and \(Z\le2D\) follows from \(B_i/D\le1/2,E/D\le1/4\).

For the leading coefficient,
\[
(D-B_1-B_2+E)/D
=(1-q/(p+1))(1-q/(r+1))-q/[(p+1)(r+1)]
\ge1/4-1/(4q)\ge1/6 .
\]
Therefore \(X\ge D/7\) after paying \(d_s\). Also \(Y'\ge D/2-2A d_s\ge D/3\), \(Y'\le D\).

The quadratic digit certificate now fits: allocate \(Z=A^2u+Av+w\) with \((t+A)^2,(t+A)(t+v),(t+1)(t+w)\) as needed. Its linear cost is at most \(2Z/A+2A-2<D/3\) and word count at most \(Z/A^2+2\). Fill remaining linear coefficient with \(t\) times affine shifts, total leading cost at most \(Y'/A+Z/A^2+3<D/7\). These inequalities follow from \(A\ge40,D\ge\binom N3\ge A^3/6\). Pad with \(t^2\). This proves the theorem for \(a\ge41\).

## Exact finite remainder

For \(9\le a\le40\), the same rounded-transport construction is checked directly on every triple \(3\le q\le a/3\), \(2q\le p\le a-q\), \(r=a+q-p\). No exceptions. The standard-library checker \`FullMiddleSeparated31.py\` constructs exact word maps, checks their multiplicities/degrees/caps and compares independently with the six-term determinant, plus literal small fillings. Run beside \`SingletonOuterRow31.py\`, \`ThreeRowRibbon31.py\` and \`TwoMiddle31.py\`:

\`python3 FullMiddleSeparated31.py 42\`

Local PASS: 2586 exact determinant/word identities, 33 direct filling counts, 73789 compressed terms; widths 9..42.

This handles unbounded overlap and unbounded row lengths simultaneously, unlike a fixed short-row argument. Remaining full-overlap shapes with one outer length between \(q\) and \(2q\) require stronger budgets; \(p=q\) or \(r=q\) is (rotated) straight and already settled. General three-row shapes remain open.
