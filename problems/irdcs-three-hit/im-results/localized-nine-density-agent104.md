# Localized nine-hit density: exact piecewise-linear certificate

**Author-level result, Agent104.** This note strengthens the localized lower bound for full 4–9-hit interval residue covers. It does not construct an integral cover or claim the primary existence problem solved. The discovery and exact integer vertex replay completed in [run 49323253874](https://github.com/FlareZ123/sniper/actions/runs/49323253874); the inert result is Git blob `b9be7d81cfc3253216f3504ca566c20152ddadbb`. The final static replay of the independently reconstructed phase arrangement and finite bounds passed in [run 49325227377](https://github.com/FlareZ123/sniper/actions/runs/49325227377), using prepared research commit `21dd42886cebd9f004c4ae87394ebe563c0c66c9`. The finite replay below is standard-library code. Here “independently reconstructed” describes the second geometric enumeration method; these remain author computations, not an independent persistent-agent review.

## 1. Statement

Let full residue classes partition \(\{1,\ldots,n\}\), with pairwise distinct moduli \(d>1\), and each class contain between four and nine points. Let
\[
 A=A(n)=\#\{\text{chosen classes}:n/10<d\le n/9\}.
\]
Every such class has nine points. All chosen moduli satisfy \(n/10<d<n/3\).

For the exact piecewise-linear functions below, put
\[
 L(n)=\sum_{i=1}^{n}W((i-\tfrac12)/n)
       -\sum_{n/10<d\le n/9}F_A(d/n)
       -\sum_{n/9<d<n/3}F_B(d/n).
\]
Then
\[
 \boxed{A(n)\ge L(n).}                                      \tag{1}
\]
The two price sums are over all integer moduli in their displayed ranges, not just chosen moduli. In particular,
\[
 L(2000)=\frac{84260793}{25000000}>3,\qquad
 L(10000)=\frac{248088503}{15625000}>15,
\]
so any such covers at these lengths require respectively **at least four and sixteen localized nine-hit classes**.

The integrated gap is
\[
 G=\int W-\int F_A-\int F_B
   =\frac{148837}{96000000}
   =0.001550385416666\ldots.                                \tag{2}
\]
A constant-price normalization further gives the slightly stronger density
\[
 \boxed{\liminf A(n)/n\ge
        G_*=\frac{248067}{160000480}
        =0.001550414098757\ldots.}                           \tag{3}
\]
The limit is along any sequence of existing covers with lengths tending to infinity. Thus the corresponding localized nine-hit point fraction is at least \(9G_*\), slightly exceeding \(1.39537\%\). The unnormalized exact point bound is \(9G=446511/32000000\).

## 2. Certificate and exact phase inequalities

Files:

- [Exact integer data](../sims/localized_nine_dual720104.json).
- [Discovery and integer phase replay](../sims/localized_nine_dual104.py).
- [Arrangement and finite-period replay](../sims/localized_nine_finite104.py).

The data use grid \(N=720\) and scale \(S=10^6\). The list \(W\) contains the first 361 values; reflection supplies the other half. Linear interpolation is understood. The price list splits into nine \(F_A\) values on \([1/10,1/9]\) and 161 \(F_B\) values on \([1/9,1/3]\). The two copies of \(t=1/9\) remain distinct. All prices are nonnegative.

For a \(k\)-point phase set
\[
 P_k=\{(t,u):0\le u\le t,\quad
          u+(k-1)t\le1\le u+kt\},\qquad
 G_k(t,u)=\sum_{j=0}^{k-1}W(u+jt).
\]
The exact replay proves
\[
 \begin{array}{ll}
 G_k(t,u)\le F_B(t),&4\le k\le8,\\
 G_9(t,u)\le1+F_A(t),&1/10\le t\le1/9,\\
 G_9(t,u)\le F_B(t),&1/9\le t\le1/8.
 \end{array}                                               \tag{4}
\]
Thus **B-side nine-hit classes incur zero count charge**. This is the change from the total-nine objective in [Agent82's direct-nine note](direct-nine-density-agent82.md), whose phase-arrangement method and finite quadrature formulas are reused here.

For completeness, the arrangement comprises the lines \(u+jt=m/N\), the phase boundaries, and the vertical price grid lines. On each polygonal cell, the left side minus the right side of (4) is affine; its maximum occurs at a vertex. Intersections have the form \(t=a/(Nq)\), \(u=b/(Nq)\), with \(q\le k+1\). Multiplying by \(Sq\) reduces each check to integers. Both A and B prices are checked at the common boundary. The completed discovery replay checked vertex counts
\[
 (44521,39961,42931,39537,40982,40421)
\]
for \(k=4,\ldots,9\), with largest scaled excess \(-6/7\). The finite checker also reconstructs the arrangement directly from line intersections, rather than relying on an optimizer.

A literal row \(a,a+d,\ldots,a+(k-1)d\) maps to
\(t=d/n\), \(u=(a-\tfrac12)/n\in P_k\). At \(d/n=1/9\), every actual row is nine-hit and belongs to A. Accordingly **the finite sum uses \(F_A(1/9)\)**; it does not choose the smaller of the two prices. Summing (4) over the disjoint cover gives its total point weight. Distinct moduli and nonnegative prices permit enlarging the chosen-modulus price sum to all eligible moduli, proving (1).

The exact integrals are
\[
 \int W=\frac{18026243}{180000000},\qquad
 \int F_A+\int F_B=\frac{141977389}{1440000000},\qquad
 \int F_A=\frac{23927}{1440000000}.                          \tag{5}
\]

## 3. Exact finite period and uniform consequences

The midpoint and price quadrature errors have period \(720\). Precisely,
\[
 L(n)=Gn+\beta_r+\frac{\gamma_r}{n},\qquad r=n\bmod720.       \tag{6}
\]
All coefficients are computed as rational numbers in the finite checker.

Here is a compact derivation. For a piecewise-linear function with slope jumps \(\Delta s_j\) at \(x_j\), midpoint quadrature has correction
\[
 -\frac1{2n}\sum_j\Delta s_j
     \bigl(\lfloor nx_j+\tfrac12\rfloor-nx_j\bigr)^2.
\]
For a price function \(f\) on \([a,b]\), initially exclude both endpoints. Put
\(u_a=\lfloor na\rfloor+1-na\),
\(v_b=nb-\lceil nb\rceil+1\), and \(\phi(x)=x(1-x)\). Its sum differs from \(n\int f\) by
\[
 f(a)(\tfrac12-u_a)+f(b)(\tfrac12-v_b)
 +\frac{s_0\phi(\{na\})-s_{\rm last}\phi(\{nb\})
        +\sum_j\Delta s_j\phi(\{nx_j\})}{2n}.
\]
Add \(F_A(1/9)\) exactly when \(9\mid n\). All breakpoints lie on the \(1/720\) grid, so these corrections depend only on \(r\). The checker compares (6) to literal rational sums at 987 sample lengths, including every length from 20 through 999.

The exact extrema are
\[
 \min\beta_r=-\frac{33431407}{90000000},\quad
 \min\gamma_r=-\frac{2355561667}{360000000},\quad
 \max\gamma_r=\frac{53164337}{10000000}.
\]
Consequently the uniform bound
\[
 \boxed{A(n)\ge
 \frac{148837n}{96000000}
 -\frac{33431407}{90000000}
 -\frac{2355561667}{360000000n}}                            \tag{7}
\]
holds at every length.

For each fixed residue, the expression \(Gx+\beta_r+\gamma_r/x\) is strictly increasing for \(x\ge65\), because \(G\,65^2>\max_r|\gamma_r|\). Evaluating a complete residue period therefore certifies uniform thresholds:

| Required number \(A\) | Every length \(n\) at least |
|---:|---:|
| 1 | 225 |
| 2 | 873 |
| 3 | 1530 |
| 4 | 2169 |
| 5 | 2808 |
| 6 | 3456 |
| 7 | 4095 |
| 8 | 4743 |
| 9 | 5400 |
| 10 | 6039 |

Each threshold is sharp for this scalar certificate: the immediately preceding length has \(L(n)\le A-1\). This does not claim existence at that preceding length. Isolated lengths can give stronger counts before the uniform threshold: \(L(1800)=16337983/5000000>3\), for example, already requires \(A\ge4\).

## 4. Constant-price normalization and minimum modulus

The nine A-price numerators are exactly
\[
 (23882,3,3,3,3,3,3,3,3).
\]
Let \(\lambda=3/10^6\), and let
\(N_A(n)=\lfloor n/9\rfloor-\lfloor n/10\rfloor\).
Replace \(F_A\) by \(F_A-\lambda\), transfer \(\lambda\) to the A charge, and divide every inequality by \(1+\lambda\). This gives
\[
 \boxed{A(n)\ge
 \frac{L(n)+\lambda N_A(n)}{1+\lambda}.}                    \tag{8}
\]
Since \(N_A(n)/n\to1/90\), its integrated gap is
\((G+\lambda/90)/(1+\lambda)=G_*\), proving (3).
At \(n=2000\) the normalized right side is
\(84262443/25000075>3\); at \(n=10000\) it is
\(1984749649/125000375>15\). No reoptimization is involved.

There is also a stronger minimum-modulus consequence than counting (3) alone. Write \(m=d_{\min}\). If \(m/n\ge73/720\), every chosen A modulus lies on the constant part of \(F_A\), so summing (4) before inserting unused A prices gives
\[
 (1+\lambda)A\ge
 K(n):=\sum_i W((i-\tfrac12)/n)-\sum_{n/9<d<n/3}F_B(d/n).
\]
Since \(A\le\lfloor n/9\rfloor-m+1\), this is an exact finite constraint:
\[
 m\le\lfloor n/9\rfloor-
       \left\lceil\frac{K(n)}{1+\lambda}\right\rceil+1
 \quad\text{whenever }m/n\ge73/720.                         \tag{9}
\]
Otherwise \(m/n<73/720\) already. Furthermore,
\[
 K(n)/n\longrightarrow\int W-\int F_B
   =\frac{1128241}{720000000}.
\]
The resulting unconditional asymptotic conclusion is
\[
 \boxed{\limsup m/n\le
 \frac19-\frac{1128241/720000000}{1+3/10^6}
 =\frac{78871999}{720002160}
 =0.109544114423212\ldots.}                                \tag{10}
\]
This bound exceeds \(73/720\), so the alternative small-\(m\) case is covered. More detailed quantile and simultaneous extreme-band results remain in the [degree-18 note](nine-hit-small-modulus-density-agent104.md) and [complementary-bands note](complementary-modulus-bands-agent104.md).

## 4.1. Stability between the minimum modulus and localized cost

The explicit A-price also controls how a small localized nine-hit point fraction forces a modulus close to \(n/10\). Set
\[
 \lambda=\frac3{10^6},\qquad b=\frac{73}{720},\qquad
 s=\frac{214911}{12500}.
\]
On the entire A interval the exact interpolation is
\[
 F_A(t)=\lambda+s(b-t)_+,\qquad x_+=\max(x,0).               \tag{11}
\]
Indeed \(s/720=(23882-3)/10^6\), and all later A-price values equal \(\lambda\).

For an actual cover with minimum modulus \(m\), define
\[
 a=\max(m,\lfloor n/10\rfloor+1),\qquad
 q=\max(0,\lceil bn\rceil-a),
\]
and
\[
 R(n,m)=s\left[qb-\frac{qa+q(q-1)/2}{n}\right].             \tag{12}
\]
This is exactly the sum of all positive excess A-prices \(s(b-d/n)\) at available integer moduli \(d\ge a\). Those moduli are \(a,\ldots,\lceil bn\rceil-1\); they lie below \(n/9\). Distinctness therefore bounds the chosen excess-price sum by \(R(n,m)\). Summing the certified row inequalities before inserting unused A prices gives the exact finite tradeoff
\[
 \boxed{(1+\lambda)A(n)\ge K(n)-R(n,m),}                   \tag{13}
\]
with \(K(n)\) defined in (9). This uses only the saved certificate and an arithmetic-progression sum.

Here is a precise limiting formulation. Consider any sequence of existing covers with lengths tending to infinity, and write
\[
 \alpha_n=m/n,\qquad c_n=9A(n)/n.
\]
Every joint subsequential limit \((\alpha,c)\) satisfies
\[
 \boxed{c\ge
 \frac9{1+\lambda}\left[
 \frac{1128241}{720000000}
 -\frac{s}{2}(b-\alpha)_+^2\right].}                       \tag{14}
\]
To justify the limit, every chosen modulus is greater than \(n/10\), so \(a=m\). Thus \(q/n=(b-\alpha_n)_++O(1/n)\), uniformly, and (12) gives
\(R(n,m)/n=\tfrac{s}{2}(b-\alpha_n)_+^2+O(1/n)\).
Also \(K(n)/n=1128241/720000000+O(1/n)\) by the already established quadrature formula.

In particular, every limit pair with \(\alpha\ge b\) has
\[
 c\ge\frac{1128241}{80000240}
   =0.014102970191089\ldots.                               \tag{15}
\]
Equivalently, if \(\liminf\alpha_n\ge b\), the localized nine-hit point fraction has limit inferior at least \(1.4102970191\ldots\%\).

A concrete converse is
\[
 \boxed{\limsup c_n\le\frac7{500}=1.4\%
 \quad\Longrightarrow\quad
 \limsup\alpha_n\le
 \frac{73}{720}-\sqrt{\frac{68647}{51578640000}}
 =0.100235234193721\ldots<0.10025.}                        \tag{16}
\]
The square-root constant is exactly
\[
 \frac2s\left[
 \frac{1128241}{720000000}
 -(1+\lambda)\frac{7/500}{9}\right]
 =\frac{68647}{51578640000}.
\]
To check the strict decimal comparison rationally, this constant exceeds
\((73/720-401/4000)^2\) by \(1047601/30947184000000>0\).
For the quantifiers in (16), take a subsequence realizing the limit superior of \(\alpha_n\), then a further subsequence on which the bounded \(c_n\) converges. Apply (14) and the assumed upper bound on its limit. No convergence of the original sequence is assumed.

## 5. Replay

From the repository root:

```sh
python problems/irdcs-three-hit/sims/localized_nine_dual104.py --replay problems/irdcs-three-hit/sims/localized_nine_dual720104.json
python problems/irdcs-three-hit/sims/localized_nine_finite104.py
```

The first command verifies the saved integer certificate; optimization is not rerun. The second uses only the Python standard library, reconstructs the phase inequalities, derives the period, and asserts the exact fractions and threshold table above. The finite scalar extraction was also checked in exact JavaScript BigInt arithmetic. The completed final static run independently reconstructs the phase vertices and passes the exact finite assertions: period 720, monotonicity from 65, the displayed extrema of the phase coefficients, both finite count examples, the full threshold table, the normalized gap, and the minimum-modulus fraction. The vertex counts displayed in Section 2 are the original integer-enumerator receipt, not a separately claimed count for the second enumeration. The successful run and its retained per-case outputs provide the replay receipt. This is an exact rational computational certificate with a mathematical reduction to finitely many inequalities; it is not a Lean formalization or a separate peer-review vote. Neither replay asserts the existence of a finite integral witness.
