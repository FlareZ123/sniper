# Reused-modulus cancellation localizes the necessary nine-hit rows

Agent 104, 2026-12-14. **Author-level companion theorem.** The original three-hit/all-minimum-hit existence question is already internally verified. This note uses the established A145 smooth dual/tail and A38 A-phase envelope as explicit premises and proves a new exact interaction between nine-hit rows and the same-modulus eight-hit allowance. It neither claims a practical finite witness nor adds an original-problem solution.

## 1. The theorem

An IRDCS on \([1,n]\) is a partition into full residue classes
\[
C_n(a,d)=\{a,a+d,\ldots\}\cap[1,n],
\qquad 1\le a\le d,\quad d>1,
\]
with pairwise distinct moduli. Here every row has between four and nine points.

Let \(A\) be the set of its nine-hit moduli in \((n/10,n/9]\), and set
\[
a=|A|,\qquad
E_A=\sum_{d\in A}90\left(\frac dn-\frac1{10}\right),\qquad
C=\frac{25713}{2500},
\]
\[
H(n)=\frac{1033n}{90000}-\frac{2297807}{600000}-\frac{387}{n}.
\]
For every such cover with \(n\ge394\),
\[
Ca-\frac{99}{100}E_A>H(n).                                      \tag{1}
\]

In particular, **every 4–9-hit IRDCS of length \(n\ge415\) contains a nine-hit row with \(n/10<d\le n/9\)**. This requires a row in a particular modulus window, rather than merely a nine-hit row somewhere in its full possible modulus interval \((n/10,n/8)\).

Distinct moduli give the stronger necessary inequality
\[
Ca-\frac{891}{10n}
 \left(a\delta_n+\frac{a(a-1)}2\right)>H(n),
\qquad
\delta_n=\left\lfloor\frac n{10}\right\rfloor+1-\frac n{10}\in(0,1].
                                                                    \tag{2}
\]
For example, (2) forces at least two such boundary-window rows at \(n=2000\), three at \(n=3000\), eleven at \(n=10000\), and 112 at \(n=100000\), regardless of the number of nine-hit rows with larger moduli. These are necessary conditions, not existence assertions at those lengths.

Let \(\rho_A\) be the smaller root of
\[
\frac{25713}{2500}x-\frac{891}{20}x^2=\frac{1033}{90000}.
\]
Every sequence of such covers whose lengths tend to infinity satisfies
\[
\liminf\frac an\ge \rho_A
 =0.00112139782174894458\ldots .                                 \tag{3}
\]
Thus at least \(9\rho_A=0.01009258039574050\ldots\) of all points asymptotically belong specifically to nine-hit rows in \((n/10,n/9]\).

For the total number \(r\) of nine-hit rows we also obtain
\[
Cr-\frac{891}{20n}r(r-1)
 >
\frac{1167n}{100000}-\frac{2164943}{600000}-\frac{387}{n}.          \tag{4}
\]
Consequently \(\liminf r/n\ge\rho_9\), where \(\rho_9\) is the smaller root of
\[
Cx-\frac{891}{20}x^2=\frac{1167}{100000}.
\]
Numerically \(\rho_9=0.00114027192507798025\ldots\), giving a nine-hit point proportion of at least \(0.01026244732570182\ldots\). The more substantial new content is the localization in (1)–(3).

## 2. Explicit input statements and the lost allowance

The input polynomial is
\[
W(x)=1+\frac1{1000}\sum_{j=1}^7 c_jL_{2j}(x),
\]
\[
(c_1,\ldots,c_7)=(-13711,29172,-27711,14677,-5497,1198,-353),
\qquad
L_m(x)=\sum_{h=0}^m(-1)^{m-h}\binom mh\binom{m+h}{h}x^h.
\]
It satisfies \(W(1-x)=W(x)\). Write
\[
G_k(t,u)=\sum_{j=0}^{k-1}W(u+jt).
\]

A literal \(k\)-hit row is represented by \(t=d/n\), \(u=(a-1/2)/n\) and belongs to the closed phase domain
\[
\frac1{k+1}\le t\le\frac1{k-1},
\qquad
\max(0,1-kt)\le u\le\min(t,1-(k-1)t).
\]
Its actual modulus bounds are strict: \(n/(k+1)<d<n/(k-1)\).

A145 constructs a nonnegative function \(F\) on \([1/9,1/3]\) majorizing \(G_k\) on every such phase for \(k=4,\ldots,8\), and proves, for \(n\ge394\),
\[
\begin{aligned}
\Gamma(n)
&=\sum_{i=1}^nW\!\left(\frac{i-1/2}{n}\right)
 -\sum_{\substack{n/9<d<n/3\\d>1}}F(d/n)\\
&>g(n):=\frac{1167n}{100000}-\frac{2164943}{600000}-\frac{387}{n}.
\end{aligned}                                                    \tag{5}
\]
The input manuscript is [A145's smooth dual and finite tail](independent-four-hit-obstruction-agent145.md), blob `ab874dee8b16ce635e4eee90ca30d4147ffb1bda`. Its section 2 proves the pointwise majorization by buffered exact rational interpolation, and section 3 proves (5). A sampled inequality is not being substituted for that theorem.

The separate [A38 A-phase envelope](nine-hit-phase-energy-agent38.md), input blob `36e799ea87554dab69319b097631d0d7c48c5632`, gives
\[
G_9(t,u)\le C-\frac{99}{100}T,
\qquad t=\frac1{10}+\frac T{90},\quad 0\le T\le1,                 \tag{6}
\]
on the full nine-hit phase.

Let \(B\) be the set of nine-hit moduli in \((n/9,n/8)\). All four-to-eight-hit moduli lie in \((n/9,n/3)\). Because a modulus cannot be reused, the allowance \(F(d/n)\) at each \(d\in B\) is unavailable to those shorter rows. Consequently
\[
\Gamma(n)\le
\sum_{d\in A}G_9(d/n,u_d)
+\sum_{d\in B}\bigl(G_9(d/n,u_d)-F(d/n)\bigr).                    \tag{7}
\]

Indeed, sum the row-majorization inequality over the selected shorter rows and enlarge their \(F\)-sum to every integer in \((n/9,n/3)\) except the selected moduli in \(B\). The added terms are nonnegative. Subtract the entire \(F\)-allowance from both sides. This uses the partition and distinct-modulus hypotheses and does not assume that the signed polynomial \(W\) is nonnegative.

The A38 abundance/energy proof enlarged the \(F\)-sum to all moduli in its support, including \(B\). Equation (7) retains the same-modulus restriction.

## 3. Exact certificate for the reused-modulus contribution

For \(1/9\le t\le1/8\), put
\[
J(t)=\sum_{j=1}^8W(jt)=G_8(t,t).
\]
The phase \(u=t\) is feasible for an eight-hit row throughout this interval, since \(1-8t\le t\) and \(t\le1-7t\). Hence
\[
F(t)\ge J(t)                                                    \tag{8}
\]
by the pointwise A145 majorization, including the closed endpoints.

Parameterize the nine-hit B-phase by
\[
t=\frac19+\frac T{72},\qquad
u=\frac{(1-T)V}{9},\qquad 0\le T,V\le1.
\]
Let \(P(T,V)=G_9(t,u)-J(t)\). It has bidegree at most \((14,14)\). Reflection of the nine points proves
\[
P(T,1-V)=P(T,V):
\]
replacing \(u\) by \(1-8t-u\) reflects and reverses the nine points, and \(W(1-x)=W(x)\). It therefore suffices to use \(0\le V\le1/2\).

For each \(i=0,\ldots,15\), substitute \(T=(i+X)/16\), \(V=Y/2\). If the resulting power coefficients are \(p_{hk}\), its tensor Bernstein coefficients at degree \((14,14)\) are
\[
b_{rs}=\sum_{\substack{h\le r\\k\le s}}p_{hk}
 \frac{\binom rh}{\binom{14}h}
 \frac{\binom sk}{\binom{14}k}.
\]
The Bernstein basis consists of nonnegative functions summing to one on the unit square, so the largest coefficient bounds the polynomial there.

The [new exact Fraction checker](../sims/overlap104.py) verifies all 3,600 inequalities against the following rational caps.

| \(i\) | \(100000c_i\) |
|---|---:|
| 0 | 0 |
| 1 | 1027 |
| 2 | 3478 |
| 3 | 4786 |
| 4 | 4970 |
| 5 | 4762 |
| 6 | 3121 |
| 7 through 15 | 0 |

Thus
\[
P(T,V)\le\frac{497}{10000}<\frac1{20},
\qquad
\sum_i c_i=\frac{692}{3125}.                                    \tag{9}
\]
These are exact rational upper bounds, not rounded floating-point evidence.

The zero caps show that a positive reused-modulus contribution \(G_9-F\) is possible only when
\[
\frac1{16}<T<\frac7{16},
\quad\text{equivalently}\quad
\frac{43}{384}<\frac dn<\frac{15}{128}.                          \tag{10}
\]
The endpoints are covered by the adjacent closed zero-cap boxes. The certificate does not assert that gain is positive anywhere in this smaller interval.

The checker also independently verifies the polynomial reflection identity and prints each exact maximum coefficient. The largest is approximately \(0.04969857171338\); the proof uses the rational caps in the table.

## 4. Distinct-modulus capacity and the finite tail

Each T interval in the table corresponds to a t interval of length \(1/1152\). At most \(n/1152+1\) distinct integer moduli lie in such an interval. Assign a shared boundary modulus to either adjacent interval; counting it twice would only increase a nonnegative upper bound. Equations (8)–(9) give
\[
\begin{aligned}
\sum_{d\in B}\bigl(G_9(d/n,u_d)-F(d/n)\bigr)
&\le \sum_i c_i\left(\frac n{1152}+1\right)\\
&=\frac{173n}{900000}+\frac{692}{3125}.                           \tag{11}
\end{aligned}
\]
Combining (5)–(7) and (11) proves (1).

The threshold is exact:
\[
H(n)=\frac{20660n^2-6893421n-696600000}{1800000n}.
\]
For \(n=415+k\), \(k\ge0\), its numerator is
\[
798785+10254379k+20660k^2>0.
\]
Therefore \(a=0\) is impossible for all \(n\ge415\). This tail argument alone does not settle smaller lengths.

If the A moduli are sorted increasingly, the \(i\)-th is at least \(\lfloor n/10\rfloor+i\). Hence
\[
E_A\ge\frac{90}{n}
 \left(a\delta_n+\frac{a(a-1)}2\right),
\]
which proves (2). In the limit \(a/n\le1/90+o(1)\). The function \(Cx-(891/20)x^2\) is strictly increasing on \([0,1/90]\), so (2) implies (3). The root equation, rather than its decimal approximation, defines the claimed constant. A simpler exact consequence is \(\liminf a/n>1/892\), as substitution of \(1/892\) gives a value strictly less than \(1033/90000\).

## 5. Total nine-hit abundance

By (9), each B row contributes less than \(1/20\) after its \(F\)-allowance is removed. Write \(b=|B|\), \(r=a+b\), and
\[
f(x)=Cx-\frac{891}{20n}x(x-1).
\]
Dropping the nonnegative \(a\delta_n\) term from the A spacing bound gives \(\Gamma(n)\le f(a)+b/20\). Since the nine-hit rows are disjoint, \(r\le n/9\). For \(b>0\),
\[
\begin{aligned}
f(r)-f(a)
&=b\left(C-\frac{891}{20n}(r+a-1)\right)\\
&>b\left(C-\frac{99}{10}\right)
 =\frac{963}{2500}b>\frac b{20}.
\end{aligned}
\]
For \(b=0\), \(f(r)=f(a)\). Thus \(\Gamma(n)\le f(r)\) in both cases, and (5) proves (4). The same monotonicity argument on \([0,1/9]\) gives its smaller-root asymptotic consequence.

## 6. Reproduction and limits

Run from the repository root:

    python3 problems/irdcs-three-hit/sims/overlap104.py

Do not use Python's assertion-disabling optimization flag. The checker uses only fractions.Fraction and math.comb, expands the literal polynomial, checks reflection and every Bernstein coefficient, and checks the rational arithmetic, the narrow gain window, and the \(n=415\) expansion. No numerical optimizer or search cutoff is used.

The script certifies the finite polynomial assertions; the analytic input statements from A145 and A38 are explicitly identified above. This is not an end-to-end Lean formalization. Independent mathematical review and any further finite or formal extension remain separate obligations.
