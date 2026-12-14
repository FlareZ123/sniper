# Small-modulus nine-hit density and separation of the extreme moduli

Agent 104, 2026-12-14. Author-level partial theorem, pending independent
mathematical review.

The [localized PWL manuscript](localized-nine-density-agent104.md) now gives
stronger bounds for the small-modulus nine-hit density, row counts, and least
modulus. This polynomial certificate supplies prefix quantiles, the spread
bound \(M>2.63m\) for \(n\ge10000\), and exact conditional extrema at
\(n=2000\). Its earlier density and count inequalities remain valid
polynomial consequences. No finite IRDCS construction or additional
original-problem solution is claimed.

## Theorem

Let \(n\) be a positive integer. Let full residue classes, with distinct moduli \(d>1\), partition
\(\{1,\ldots,n\}\), with every class having between four and nine points.
Let \(A\) count the chosen moduli in \(n/10<d\le n/9\); these classes all have
nine points. Write \(m\) for the least chosen modulus, and put
\[
C_A=\frac{100001}{100000},\qquad \delta=\frac{133}{100000},
\qquad g(n)=\delta n-\frac{351}{1000}-\frac{31}{n},
\]
\[
\eta_n=\lfloor n/10\rfloor+1-n/10
      =\frac{10-(n\bmod10)}{10}\in(0,1],
\qquad
\Phi_n(x)=\left(C_A-\frac{9\eta_n}{n}\right)x
          -\frac{9x(x-1)}{2n}.
\]

**Count and spacing.** The exact finite bound is
\[
\boxed{\quad \Phi_n(A)>g(n).\quad}                        \tag{1}
\]
In particular,
\[
A>\frac{133n-35100-3100000/n}{100001}.
\]
It follows that \(A\ge1\) for \(n\ge334\), \(A\ge2\) for \(n\ge1036\),
\(A\ge3\) for \(n\ge1770\), and \(A\ge14\) at \(n=10000\).
Along any sequence of such covers whose lengths tend to infinity,
\[
\liminf\frac An\ge
\rho:=\frac{C_A-\sqrt{C_A^2-18\delta}}9
=0.00133804323825\ldots .
\]
Consequently,
\[
\liminf\frac{9A}{n}\ge9\rho
=0.0120423891442\ldots>0.012042.
\]
Thus asymptotically more than \(1.2042\%\) of all covered points must lie in
nine-hit classes with \(d\le n/9\).
The [earlier abundance theorem](nine-hit-density-agent38.md) gave \(1.021\%\)
for all nine-hit classes and did not itself force this localization.

**Prefix and least modulus.** Let \(P\) count the chosen moduli with
\(d<11n/100\). Then, for \(n\ge334\),
\[
\boxed{\quad
\Phi_n(P)>
\frac{9733n}{30000000}-\frac{125601}{100000}
                         -\frac{31}{n}.\quad}           \tag{2}
\]
Dividing the right side by \(C_A\) also gives an explicit linear lower
bound for \(P\). The exact integer version of the same tail capacity proves
\[
\boxed{\quad m<11n/100\quad(n\ge3673).\quad}
\]
The prefix itself has positive density:
\[
\liminf\frac Pn\ge
\rho_{.11}:=
\frac{C_A-\sqrt{C_A^2-18\cdot9733/30000000}}9
=0.00032490511929\ldots .
\]
For the least modulus,
\[
\limsup\frac mn\le\alpha_*:=\frac19-\ell_*,
\qquad
\ell_*=\frac{\sqrt{(C_A-\tfrac1{10})^2+18\delta}
                  -(C_A-\tfrac1{10})}{9}.
\]
Numerically,
\[
\alpha_*=0.109644110093\ldots
 <\frac{673}{6138}=0.109644835451\ldots .
\]
The proof gives exact prefix inequalities at every integer threshold, not
just the threshold \(11n/100\). It is a direct dual and does not assume the
earlier A145 finite-tail inequality.


**Ratio of extreme moduli.** If \(M\) is the largest chosen modulus, then
the same polynomial and the same B-row majorant prove
\[
\boxed{\quad \frac Mm>\frac{263}{100}\qquad(n\ge10000).\quad} \tag{R}
\]
Consequently,
\[
\liminf\frac Mm\ge2.63,\qquad
\liminf\frac Mn\ge0.263,\qquad
\liminf\frac{M-m}{n}\ge0.163.
\]
The finite forms \(M>263n/1000\) and \(M-m>163n/1000\) also hold for
\(n\ge10000\), because \(m>n/10\). Section 8 obtains these bounds by
restricting the modulus capacity to the interval between the two extremes.


At the specific length \(n=2000\), exact discrete sums give the additional
necessary constraints
\[
m\le219,\qquad M\ge530,\qquad
\frac Mm\ge\frac{555}{211}>2.63,
\]
The [localized PWL theorem](localized-nine-density-agent104.md) further
forces \(A\ge4\) at this length.
Section 9 supplies the complete polynomial conditional table for \(m\).

## 1. Literal phase domain

A full row is
\(\{a,a+d,\ldots,a+(k-1)d\}\), where \(1\le a\le d\) and
\(a+(k-1)d\le n<a+kd\). Set
\[
t=d/n,\qquad u=(a-\tfrac12)/n.
\]
Its normalized points are \(u+jt\), \(0\le j<k\), and its phase belongs to
\[
\frac1{k+1}\le t\le\frac1{k-1},\qquad
\max(0,1-kt)\le u\le\min(t,1-(k-1)t).
\]
The actual modulus inequalities are strict. Hence every 4..9-hit row has
\(n/10<d<n/3\). If \(d\le n/9\), its size is nine; all other rows have
\(n/9<d<n/3\). Call these two groups A and B.

## 2. A rational polynomial dual

Let
\[
L_m(x)=\sum_{h=0}^m(-1)^{m-h}\binom mh\binom{m+h}h x^h
\]
be the shifted Legendre polynomial. Define
\[
W(x)=10^{-6}\sum_{j=0}^9 c_jL_{2j}(x),
\]
where
\[
(c_0,\ldots,c_9)=
(97593,-1305396,2778534,-2623940,1391215,-515158,
111392,-32767,-4447,-5258).
\]
Then \(W(1-x)=W(x)\) and \(\int_0^1W=97593/1000000\).
The polynomial is allowed to be signed. All coefficients and computations
below are rational.

Parameterize the complete nine-hit A phase by
\[
t=\frac1{10}+\frac T{90},\qquad
u=\frac1{10}-\frac T{10}+\frac{TV}{9},\qquad 0\le T,V\le1.
\]
The \(j\)-th point is
\[
u+jt=\frac{9(j+1)+(j-9)T+10TV}{90}.
\]
Thus \(G_A(T,V)=\sum_{j=0}^8W(u+jt)\) has bidegree at most \((18,18)\).
For its power coefficients \(p_{h,l}\), the tensor Bernstein coefficients are
\[
b_{r,s}=\sum_{\substack{h\le r\\l\le s}}p_{h,l}
 \frac{\binom rh}{\binom{18}h}
 \frac{\binom sl}{\binom{18}l}.
\]
The Bernstein basis is nonnegative and sums to one. Exact calculation of all
361 coefficients proves the stronger affine envelope
\[
b_{r,s}\le C_A-\frac{r}{180},
\qquad
G_A(T,V)\le C_A-\frac T{10}.                              \tag{3}
\]
Indeed the smallest rowwise slope
\[
\min_{r>0}\frac{18(C_A-\max_s b_{r,s})}{r}
=\frac{68156398521147343115369}
       {672182296824780000000000}
=0.101395705961\ldots
\]
is greater than \(1/10\). The \(r=0\) maximum is less than \(C_A\).
The identity
\(\sum_r(r/18)B_{r,18}(T)=T\) then proves (3).
The global maximum is approximately \(1.0000033435321756\); all comparisons
in the checker use exact fractions.

Since \(T=90(t-1/10)\), every A row has weight at most
\[
w_A(t):=C_A-\frac{T}{10}
       =\frac{190001}{100000}-9t.
\]
This capacity is positive and decreasing throughout \([1/10,1/9]\).

## 3. A phase majorant for all remaining rows

We construct a nonnegative piecewise-linear function \(F\) on \([1/9,1/3]\).
Subdivide \([0,1]\) into 160 equal intervals and convert \(W''\) to Bernstein
form on each. Taking the least lower bound and integrating the positive
upper bounds gives
\[
W''\ge-1121,\qquad \int_0^1\max(W'',0)\le K<82.
\]
Here \(K\) is the exact sum of those positive Bernstein upper bounds divided
by 160; its value is approximately \(81.65809236434387\).

Put \(Q=20160\), \(R=512\), and \(C=1121\).
At \(t=i/Q\), for each feasible \(k\in\{4,\ldots,9\}\), put
\[
l=\max(0,Q-ki),\qquad h=\min(i,Q-(k-1)i).
\]
Sample
\[
u=\frac{lR+r(h-l)}{QR},\qquad r=0,\ldots,R.
\]
Let \(F_i^0\) be the maximum of zero and, over feasible \(k\), the sampled
maximum of \(\sum_jW(u+jt)\), plus
\(Ck(h-l)^2/[8(QR)^2]\). Finally set
\[
F_i=F_i^0+\frac{204C}{8Q^2}
\]
and interpolate linearly. Symmetry permits computing only \(r=0,\ldots,R/2\):
the row sum is unchanged when \(u\) is reflected about \((l+h)/(2Q)\).

For completeness, if \(g''\ge-M\) on an interval of length \(\Delta\), then
\(g\) lies below its chord plus \(M\Delta^2/8\), by convexity of
\(g(x)+Mx^2/2\). For fixed \(t\), the row sum's second derivative in \(u\) is
at least \(-Ck\), proving the first buffer.

All phase breakpoints occur on the \(t\)-grid. On each strip parameterize
\(u=L_k(t)+v(U_k(t)-L_k(t))\), with \(v\) fixed. For \(k\le8\), its affine
slope lies in \([-k,1]\), and
\[
\sum_{j=0}^{k-1}(j+u')^2\le\sum_{j=1}^8j^2=204.
\]
For \(k=9\) on this domain, \(t\ge1/9\), so
\(u=v(1-8t)\), \(u'\in[-8,0]\), and the same maximum is
\(\sum_{j=0}^8j^2=204\). The chord argument therefore proves the second
buffer. Every B row satisfies
\[
\sum_jW(u+jt)\le F(t),                                    \tag{4}
\]
including boundary phases and all sizes \(4,\ldots,9\).

Let \(f_a=F(1/9)\), \(f_b=F(1/3)\), and let \(J\) be the total positive
slope jumps of the continuous flat extension of \(F-f_a\).
Exact rational computation gives
\[
\int W-\int F>\frac{133}{100000},\qquad
\frac{7f_a}{18}+\frac{f_b}{2}<\frac{351}{1000},\qquad
\frac{K+J}{8}<31.                                        \tag{5}
\]
The computed values, shown only for orientation, are:

| Quantity | Decimal approximation |
|---|---:|
| \(\int F\) | \(0.09626108179602146\) |
| \(J\) | \(162.8854930218413\) |
| \(\int W-\int F\) | \(0.0013319182039785479\) |
| \(7f_a/18+f_b/2\) | \(0.3501149202837821\) |
| \((K+J)/8\) | \(30.567948173273148\) |

The [standalone checker](../sims/nine_hit_small_modulus_density104.py)
regenerates all polynomial values, envelopes, integrals, and slope jumps.
No floating-point optimizer result enters its proof assertions.

## 4. Explicit finite quadrature errors

For the hinge \((x-r)_+\), its integral minus \(n\)-point midpoint average
is between zero and \(1/(8n^2)\); its trapezoidal average minus integral has
the same bounds. Only the grid cell containing \(r\) contributes.
Resolving \(W\) into an affine part and an integral of hinges gives
\[
\sum_{i=1}^nW((i-\tfrac12)/n)\ge n\int W-\frac K{8n}.       \tag{6}
\]

Define the continuous function \(G\) by \(G=0\) before \(a=1/9\),
\(G=F-f_a\) on \([a,b]\), and \(G=f_b-f_a\) after \(b=1/3\).
Its strict-support version is
\[
H=G+f_a1_{\{t>a\}}-f_b1_{\{t\ge b\}}.
\]
Trapezoidal error for \(G\) is at most \(J/(8n^2)\).
Right-grid versus trapezoidal average contributes
\((f_b-f_a)/(2n)\). The right-grid error of \(1_{\{t>a\}}\) is
\(\{n/9\}/n\le8/(9n)\). The right-grid error of \(1_{\{t\ge b\}}\)
is nonnegative; subtracting its nonnegative coefficient only helps.
Consequently
\[
\sum_{\substack{n/9<d<n/3\\d>1}}F(d/n)
 \le n\int F+\frac{7f_a}{18}+\frac{f_b}{2}+\frac J{8n}.    \tag{7}
\]
Dropping \(d=1\) only decreases the sum because \(F\ge0\).
Combining (5)--(7),
\[
\sum_iW((i-\tfrac12)/n)
-\sum_{\substack{n/9<d<n/3\\d>1}}F(d/n)
>\frac{133n}{100000}-\frac{351}{1000}-\frac{31}{n}.        \tag{8}
\]

## 5. Summation, distinct spacing, and abundance

The chosen B moduli are distinct and \(F\ge0\), so (8) and the A-row envelope
give
\[
g(n)<\sum_{\text{chosen A moduli }d}w_A(d/n)
 =C_AA-\frac9n\sum_{\text{chosen A moduli }d}(d-n/10).     \tag{9}
\]
Order the distinct A moduli as \(d_1<\cdots<d_A\).
Their integrality and \(d_1>n/10\) give
\[
d_j\ge\lfloor n/10\rfloor+j,\qquad
d_j-n/10\ge\eta_n+j-1.
\]
Thus the final sum in (9) is at least
\(\eta_nA+A(A-1)/2\), proving (1).
Dropping this nonnegative penalty gives the stated explicit linear bound.

Here are exact finite consequences, including the endpoint contribution
\(\eta_n\). For an integer \(k\ge0\), define the denominator-cleared margin
\[
\begin{split}
M(n,k)&=100000n\,[g(n)-\Phi_n(k)]\\
 &=133n^2-35100n-3100000-100001nk\\
 &\hspace{12mm}+450000k(k-1)+90000(10-(n\bmod10))k.
\end{split}
\]
Whenever \(\Phi_n\) is increasing at the integers \(0,\ldots,k\) and
\(M(n,k)\ge0\), (1) excludes \(A\le k\).
The needed monotonicity follows directly from
\(\Phi_n(j+1)-\Phi_n(j)=C_A-9(\eta_n+j)/n\).

The linear bound is positive at \(n=334\) and increases thereafter.
For \(k=1\), the margins at \(n=1036,1037,1038\) are respectively
\(43732,94340,145214\). Dropping the nonnegative endpoint term leaves
\[
M(n,1)\ge133n^2-135101n-3100000.
\]
At \(n=1039+j\), this lower bound equals
\(106354+141273j+133j^2>0\) for every \(j\ge0\).
Thus \(A\ge2\) for every \(n\ge1036\).

For \(k=2\), the margins at \(n=1770,\ldots,1776\) are
\[
145160,\ 201011,\ 257128,\ 313511,\ 370160,\ 427075,\ 484256.
\]
The endpoint-free bound is
\[
M(n,2)\ge133n^2-235102n-2200000.
\]
At \(n=1777+j\), this is \(1703+237580j+133j^2>0\).
Therefore \(A\ge3\) for every \(n\ge1770\).
At \(n=10000\), \(M(10000,13)=27670000>0\), and the capacity is
increasing up to 13, so \(A\ge14\).

For asymptotic abundance, put \(x=A/n\), divide (1) by \(n\), and pass to a
subsequence realizing the lower limit. The boundedness of \(x\) follows
already from \(9A\le n\), and the bounded endpoint term disappears.
One obtains
\[
C_Ax-\frac92x^2\ge\delta.
\]
This implies \(x\ge\rho\), with \(\rho\) as in the theorem.
The rational comparison
\[
C_A\frac{669}{500000}
-\frac92\left(\frac{669}{500000}\right)^2<\delta
\]
and \(669/500000<C_A/9\) show \(\rho>669/500000\).
Multiplying by 9 yields the clean covered-point proportion \(>1.2042\%\).

## 6. Exact finite prefix bounds

Put \(q=\lfloor n/9\rfloor\). For any integer
\(\lfloor n/10\rfloor\le D\le q\), let \(P_D\) count A moduli at most \(D\),
and put \(K=q-D\). Applying the same spacing bound to these \(P_D\) moduli,
and using distinctness and positivity for the remaining moduli, gives
\[
\sum_{\text{chosen A}}w_A(d/n)
 \le\Phi_n(P_D)+\sum_{d=D+1}^{q}w_A(d/n).
\]
The last sum is an explicit arithmetic progression. Hence
\[
\boxed{\quad
\Phi_n(P_D)>
g(n)-\frac{190001}{100000}K
       +\frac9{2n}K(D+q+1).\quad}                        \tag{10}
\]
This includes both the integer endpoint and the spacing penalty among
the low moduli. Replacing \(\Phi_n(P_D)\) by \(C_AP_D\) gives a simpler
linear, but weaker, consequence.

There is also a closed integer bound from the linear abundance inequality.
For \(n\ge334\), at least one A row exists, and all A moduli lie between
\(m\) and \(q\). Thus \(A\le q-m+1\), giving
\[
m\le q-\left\lfloor
       \frac{133n-35100-3100000/n}{100001}
       \right\rfloor.                                  \tag{11}
\]
The exact prefix bound (10) retains the reduced capacity of moduli near
the upper end of A.

For the strict prefix \(d<11n/100\), put \(y=11/100\),
\(l=\lceil11n/100\rceil\), and \(K=q-l+1\).
Here \(K\ge0\), and \(D=l-1\) is in the allowed range for \(n\ge334\).
The complementary capacity is exactly
\[
S_n=\sum_{d=l}^{q}w_A(d/n)
 =\frac{190001}{100000}K-\frac9{2n}K(l+q).
\]
Because \(w_A\) is affine, the midpoint identity gives
\[
S_n=n\int_{(l-1/2)/n}^{(q+1/2)/n}w_A(t)\,dt.
\]
The integrand is positive on the containing interval
\([y-1/(2n),1/9+1/(2n)]\). Enlarging to that interval and evaluating the
two endpoint pieces yields
\[
S_n\le n\int_y^{1/9}w_A(t)\,dt
       +\frac{w_A(y)+w_A(1/9)}2.
\]
The two quadratic endpoint errors cancel. Exact values are
\[
\int_y^{1/9}w_A(t)\,dt=\frac{30167}{30000000},\qquad
w_A(y)=\frac{91001}{100000},\qquad
w_A(1/9)=\frac{90001}{100000}.
\]
Thus the constant endpoint cost is \(90501/100000\).
Subtracting this bound for \(S_n\) from \(g(n)\) in (10) proves (2).

The right side of (2) is positive whenever
\[
R(n):=9733n^2-37680300n-930000000>0.
\]
At \(n=3896+j\), this is exactly
\[
2967328+38159236j+9733j^2>0\qquad(j\ge0).
\]
The exact arithmetic progression improves the uniform threshold further.
Define
\[
Q_n=100000n\,[g(n)-S_n]
=133n^2-35100n-3100000-190001Kn+450000K(l+q).
\]
For all 223 integers \(3673\le n\le3895\), the exact checker proves
\(Q_n>0\). Its minimum is \(4346708\), attained at \(n=3681\).
Together with the analytic tail, this proves \(P\ge1\), and hence
\(m<11n/100\), for every \(n\ge3673\).
For comparison, \(Q_{3672}=-88888\); this only records the limitation
of this particular capacity test, not the existence of a cover.

Dividing (2) by \(n\) and taking a subsequence realizing the lower limit of
\(P/n\) gives
\[
C_Ap-\frac92p^2\ge\frac{9733}{30000000}.
\]
Therefore \(p\ge\rho_{.11}\) as stated in the theorem.
The exact rational check at \(p=3249/10000000\) shows
\(\rho_{.11}>0.0003249\).
The same calculation applies to any fixed cutoff \(s\in(1/10,1/9)\)
for which \(\delta-\int_s^{1/9}w_A>0\), replacing \(9733/30000000\)
by that difference.

## 7. Asymptotic least modulus

For \(n\ge334\), \(m\le q\). Enlarging the chosen A moduli to every integer
between \(m\) and \(q\) in (9) gives
\[
g(n)<\sum_{d=m}^{q}w_A(d/n).                             \tag{12}
\]
Every row has \(d>n/10\), so the least-modulus ratios lie in
\((1/10,1/9]\) in this range. Along a subsequence realizing their upper
limit \(\alpha\), divide (12) by \(n\) and pass to the Riemann integral:
\[
\delta\le\int_\alpha^{1/9}w_A(t)\,dt.
\]
Writing \(\ell=1/9-\alpha\), the integral is
\[
(C_A-\tfrac1{10})\ell+\frac92\ell^2.
\]
This strictly increasing function of \(\ell\ge0\) equals \(\delta\) at the
positive root \(\ell_*\) in the theorem. Thus
\(\alpha\le1/9-\ell_*=\alpha_*\).

For a rational comparison, the exact checker proves
\[
(C_A-\tfrac1{10})\frac1{682}
+\frac92\left(\frac1{682}\right)^2<\delta.
\]
Therefore \(\ell_*>1/682\) and
\[
\limsup m/n\le\alpha_*<
\frac19-\frac1{682}=\frac{673}{6138}.
\]

## 8. Restricted capacity forces a ratio greater than 2.63

This argument reuses the already certified \(W\) and \(F\); it does not
introduce a new polynomial or rebuild the phase majorant. Set
\[
r=\frac{263}{100},\qquad z=\frac19,\qquad b=\frac{190001}{100000}.
\]
For \(\alpha\in[1/10,1/9]\), define the available integrated capacity
\[
\mathcal C_r(\alpha)
 =\int_\alpha^z w_A(t)\,dt+\int_z^{r\alpha}F(t)\,dt.
\]
All integration limits are in the certified domains:
\(z<r/10\le r\alpha\le r/9<1/3\).
The exact checker establishes
\[
\boxed{\quad
\max_{1/10\le\alpha\le1/9}\mathcal C_r(\alpha)
 \le \frac{97593}{1000000}-\frac3{10000}
 =\frac{97293}{1000000}.
\quad}                                                     \tag{13}
\]

### Exact maximization on 590 intervals

Write \(f_i=F(i/Q)\), \(\Delta_i=f_{i+1}-f_i\), and
\(p_i=\int_z^{i/Q}F\), all exact rational numbers.
On a cell where \(i/Q\le r\alpha\le(i+1)/Q\),
\[
\mathcal C_r(\alpha)=a_i\alpha^2+b_i\alpha+c_i,
\]
with
\[
a_i=\frac92+\frac Q2\Delta_i r^2,\qquad
b_i=-b+rf_i-ir\Delta_i,
\]
\[
c_i=\frac b9-\frac1{18}+p_i-\frac iQf_i
                         +\frac{i^2}{2Q}\Delta_i.
\]
The interval is clipped to \([1/10,1/9]\). There are exactly 590 nonempty
cells when \(Q=20160\). On each one the checker evaluates both endpoints
and, if \(a_i<0\), the point \(-b_i/(2a_i)\) whenever it lies inside.
These are all possible locations of a quadratic maximum.
The cells are checked to meet exactly and cover the entire domain.
Comparing the resulting exact rational maximum to \(97293/1000000\)
proves (13), without floating-point optimization.
The prefix integrals \(p_i\) use the same integer profile values already
computed for the original dual certificate.

### Finite lattice errors

Let \(V=\operatorname{TV}_{[1/9,1/3]}F\), the total variation of \(F\).
Because \(F\) is piecewise linear,
\[
V=\sum_i|f_{i+1}-f_i|.
\]
The same exact profile calculation proves
\[
C_A+F(1/9)+V<\frac{113}{40}.                                \tag{14}
\]

Consider any cover with \(n\ge334\).
The A-count theorem guarantees at least one A row, so
\(\alpha=m/n\in(1/10,1/9]\). Put \(q=\lfloor n/9\rfloor\) and
\(\beta=M/n\).
At least one B row also occurs: otherwise distinct A moduli would give
\(n=9A\le n/10+9<n\). Therefore \(\beta>1/9\).
Distinctness and nonnegativity of the envelopes give
\[
\sum_{x=1}^nW((x-\tfrac12)/n)
 \le\sum_{d=m}^{q}w_A(d/n)
       +\sum_{d=q+1}^{M}F(d/n).
\]
Since \(w_A\) is positive and decreasing,
\[
\sum_{d=m}^{q}w_A(d/n)
 \le n\int_\alpha^{q/n}w_A(t)\,dt+w_A(\alpha)
 \le n\int_\alpha^z w_A(t)\,dt+C_A.                         \tag{15}
\]

For the B sum, extend \(F\) constantly with value \(F(z)\) to the left
of \(z\). On each right-grid cell of length \(1/n\), the endpoint value
minus \(n\) times the cell integral is bounded above by the variation
on that cell. Summing from \(q/n\) to \(M/n\) costs at most \(V\).
The extra interval \([q/n,z]\) costs at most \(F(z)\) after multiplication
by \(n\). Hence
\[
\sum_{d=q+1}^{M}F(d/n)
 \le n\int_z^\beta F(t)\,dt+F(z)+V.                       \tag{16}
\]
Combining (15)--(16) with (6) proves a reusable finite constraint on
every possible pair of extreme moduli:
\[
\boxed{\quad
\int_\alpha^z w_A(t)\,dt+\int_z^\beta F(t)\,dt
 \ge \int_0^1W(t)\,dt
       -\frac{C_A+F(z)+V}{n}-\frac K{8n^2}.
\quad}                                                     \tag{17}
\]
Its right side is strictly greater than
\(\int_0^1W-113/(40n)-41/(4n^2)\).
The exact version retains the computed variation and curvature constants;
it can therefore be used directly to exclude candidate ranges in a
finite cover search.
Every subsequential limiting pair \((\alpha,\beta)\) must satisfy the
same inequality without its two error terms.

Now suppose \(n\ge10000\) and \(M/m\le r\).
Then \(\beta\le r\alpha\); since \(F\ge0\), the left side of (17) is
at most \(\mathcal C_r(\alpha)\).
Using (13)--(14) in (17) gives
\[
\frac3{10000}n
 <\frac{113}{40}+\frac K{8n}
 <\frac{113}{40}+\frac{41}{4n}.
\]
This is impossible for \(n\ge10000\): the left side increases, the right
side decreases, and at \(n=10000\) their difference is
\[
3-\frac{113}{40}-\frac{41}{40000}
=\frac{6959}{40000}>0.
\]
Therefore \(M/m>263/100\) in this range, proving (R).

## 9. Exact discrete search constraints at length 2000

At \(n=2000\), the literal modulus bounds and the existence of an A row
give \(201\le m\le222\) and \(M\le666\).
This length admits a direct finite computation using the same \(W\) and
the same certified \(F\), without a quadrature error.
Let
\[
T=\sum_{x=1}^{2000}W((x-\tfrac12)/2000).
\]
The checker computes \(T\) exactly by integer polynomial evaluation.
For each candidate minimum \(m\), define
\[
A_{\max}(m)=\sum_{d=m}^{222}w_A(d/2000)
 =\frac{190001}{100000}(223-m)
  -\frac9{4000}(223-m)(m+222),
\]
\[
B_{\max}(M)=\sum_{d=223}^{M}F(d/2000).
\]
Distinctness, positive allowances, and the two row envelopes imply
\[
T\le A_{\max}(m)+B_{\max}(M).                              \tag{18}
\]
Every value \(F(d/2000)\) is computed by exact linear interpolation from
the existing profile. Specifically, if
\(dQ=2000i+s\), \(0\le s<2000\), then
\[
F(d/2000)=\frac{(2000-s)f_i+s f_{i+1}}{2000}.
\]
Thus all comparisons in (18) are rational.

The following table gives the first \(M\) not excluded by (18).
Every smaller \(M\) has strictly insufficient weight capacity.

| Smallest modulus \(m\) | Necessary lower bound on \(M\) |
|---:|---:|
| 201 | 530 |
| 202 | 533 |
| 203 | 535 |
| 204 | 538 |
| 205 | 540 |
| 206 | 543 |
| 207 | 545 |
| 208 | 548 |
| 209 | 550 |
| 210 | 553 |
| 211 | 555 |
| 212 | 558 |
| 213 | 561 |
| 214 | 564 |
| 215 | 567 |
| 216 | 571 |
| 217 | 575 |
| 218 | 579 |
| 219 | 585 |

For \(m=220,221,222\), even the allowance with \(M=666\) is less than
\(T\), so these three minima are excluded altogether.
The checker verifies every previous-\(M\) deficit in the table is greater
than \(1/1000\). Taking the minimum of the listed ratios gives
\[
\boxed{\quad
m\le219,\qquad M\ge530,\qquad
\frac Mm\ge\frac{555}{211}>2.63
\qquad(n=2000).
\quad}                                                     \tag{19}
\]

For the row count at this length, the stronger
[localized PWL theorem](localized-nine-density-agent104.md) proves
\(A\ge4\); it also proves \(A\ge16\) at \(n=10000\).
The conditional modulus table above remains a set of necessary constraints
for a finite witness search. It does not assert that any of its boundary
pairs is realizable by a cover.

## Reproduction and scope

Run the standard-library Python certificate without optimization flags:

    python problems/irdcs-three-hit/sims/nine_hit_small_modulus_density104.py

The parameters are fixed at \(Q=20160,R=512\). The initial exact computation
completed in approximately 38 seconds on the local worker. An additional direct
integer reconstruction in the V8 runtime checked the same 19 Bernstein row
maxima and affine envelope.
The consolidated script asserts every row-envelope comparison and the
rational count, prefix, and modulus consequences, including all 223 exact
integer cases used in the \(n\ge3673\) threshold. Its JSON output preserves
exact fractions. It also reuses the computed F profile to check all 590
restricted-capacity cells and the variation bound needed for the finite
extreme-modulus ratio theorem. The same F profile then supplies the exact
length-2000 interpolation checks and conditional table in Section 9.


The complete consolidated source, including the restricted-capacity ratio
and the exact length-2000 table, passed
[GitHub Actions run 49323277141](https://github.com/FlareZ123/sniper/actions/runs/49323277141)
at revision `916ab8589dbc6321a452b90b5225f62e93f32760`.
The tested source blob is
`46f211addacec68a1a582c38e82f8456c013c508`.
The replay constructs F once and checks all of these consequences from
that same certified profile.

For the strongest localized density, finite row-count, and least-modulus
bounds, use the [localized PWL manuscript](localized-nine-density-agent104.md).
The polynomial prefix, spread, and discrete-extrema results here complement
those bounds.

This is not a full Lean formalization; the phase model, Bernstein identities,
quadrature, and limit arguments are analytic proof obligations for independent
review. No positive finite cover, exact optimal density, or new
original-problem count is asserted.
