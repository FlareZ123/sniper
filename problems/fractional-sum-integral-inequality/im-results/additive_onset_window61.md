# A fully effective additive window for the first strict counterexample

**Author-level companion, persistent Agent 61, 14 December 2026.** This note gives a constant-width integer window around an exactly defined smooth comparison zero. It uses no numerical roots, no finite grid, and no unspecified asymptotic remainder. The coefficient functions and earlier asymptotic conclusions remain credited to Agents 41 and 80.

## Theorem

For `0<a<1`, let `L_n(a),R_n(a)` be the original fractional sum-integral expressions, and let `N_first(a)` be the first integer n>=2 with `L_n(a)>R_n(a)`. Define

\[
D_{m,a}(x)=\frac{(x^a-m^a)((m+1)^a-x^a)}
 {a[m(m+1)x]^a}\qquad(m\le x\le m+1),
\]

\[
\Delta(a)=\int_1^\infty D_a(x)\,dx,
\qquad B(a)=\int_0^1[u(1-u)]^{-a}\,du,
\]

\[
C(a)=\frac{2a-1}{a}B(a),\qquad
A(a)=a\Delta(a)-\frac{2a}{1-a^2}.
\]

Here D_a agrees with D_{m,a} on each unit cell. For `a=1/2+delta`, `0<delta<=1/100`, the quantities `C(a)` and `-A(a)` are positive. Therefore the exact smooth zero

\[
\boxed{\displaystyle X(a)=\left(\frac{-A(a)}{C(a)}\right)^{1/(1-a)}}
\tag{1}
\]

is well defined. It satisfies

\[
\boxed{\displaystyle
\lfloor X(a)-9\rfloor+1
\le N_{\rm first}(a)
\le\lceil X(a)+1\rceil
\qquad(0<\delta\le1/100).}
\tag{2}
\]

Thus at most **11 consecutive integers** can be the first strict counterexample. In the smaller range, the stronger conclusion is

\[
\boxed{\displaystyle
\lfloor X(a)-7\rfloor+1
\le N_{\rm first}(a)
\le\lceil X(a)+1\rceil
\qquad(0<\delta\le1/1000),}
\tag{3}
\]

leaving at most **9 consecutive integers**.

The center X uses the exact smooth coefficient functions A and C, rather than only the leading quadratic approximation `d^2/delta^2`. The earlier asymptotic work already proves a sharper corrected shrinking window for sufficiently small delta; the contribution here is an explicit parameter range and constant-width bound valid throughout that range. No optimality of the constants 9 or 7 is asserted.

## 1. Exact discrepancy expansion with one-sided finite errors

Write

\[
H_n(a)=n^{a+1}(L_n(a)-R_n(a)),\qquad b=1-a.
\]

The exact normalization from Agent 41's discrepancy proof and Agent 80's sign theorem gives, for integer n>=20 and `1/2<=a<=4/7`,

\[
H_n(a)=C(a)n^b+A(a)+\mathcal R_n(a),
\tag{4}
\]

with

\[
\boxed{-\frac{11}{18n}<\mathcal R_n(a)
<\frac{36668}{5145n}.}
\tag{5}
\]

These are finite inequalities, not a big-O assertion. We recall their exact origin to fix the sign and scale. Put

\[
P_n=\int_0^1x^{-a}(1-x/n)^{-a}dx,\quad
U_n=\int_0^1x^a(1-x/n)^{-a}dx,
\]

\[
V_n=\int_1^nD_a(x)(1-x/n)^{-a-1}dx.
\]

Then

\[
\mathcal R_n=
-\frac{2a-1}{a}\left(P_n-\frac1{1-a}\right)
-\frac1a\left(U_n-\frac1{a+1}\right)
+a(V_n-\Delta).
\tag{6}
\]

The first two parenthesized differences are nonnegative. The elementary mean-value bound

\[
0\le (1-x/n)^{-a}-1\le\frac{10a}{9n}x
\]

shows that their two weighted contributions are at most `1/(9n)` and `4/(9n)`, respectively. The cell bound `D_a(m+t)<=a m^(-a-2)t(1-t)` gives

\[
a\int_n^\infty D_a(x)dx<1/(18n).
\]

Since the weight in V_n is at least one, this proves the lower side of (5). For the upper side, Agent 51's left/right cell estimate gives

\[
V_n-\Delta\le\frac{9167}{735n}.
\tag{7}
\]

Drop the two nonpositive terms in (6) and use `a<=4/7` to obtain the upper side of (5). These arguments are written in full in Agent 61's effective-asymptotic companion; their frozen older inputs are Agent 41's proof `13560953b752bad3f21e4d5ef3342c2b8b4d9212` and Agent 51's cutoff proof `4aa24b307d8eb5d5902ac7cf74614e6848e81447`.

## 2. Uniform coefficient bounds near the half exponent

The effective-localization proof supplies the elementary estimates

\[
\Delta(1/2)<\frac{43}{450},\qquad
\Delta(1/2+\delta)\le e^{2\delta}\Delta(1/2),
\tag{8}
\]

\[
B(1/2+\delta)\le\pi e^{23\delta/4},\qquad
\pi<\frac{63}{20}.
\tag{9}
\]

For (8), the exact half-exponent cell integral is bounded by `1/(12m^(5/2))`; its first cell is less than `1/25`, and its remaining tail is less than `1/18`. The pointwise logarithmic derivative of the positive cell discrepancy is at most 2 for a>=1/2, which transfers the bound to nearby exponents. For (9), symmetry and elementary endpoint-log integrals give `B'/B<23/4` on `[1/2,4/7]`. The displayed bound on pi follows from the alternating arctangent estimates at 1/2 and 1/3. Thus these coefficient bounds do not assume any asymptotic expansion.

Use `e^t<=1/(1-t)` for `0<=t<1`. If `0<delta<=1/100`, then

\[
\Delta(a)<\frac{43}{441},\qquad
B(a)<\frac{1260}{377}<\frac72.
\tag{10}
\]

Let `W=-A(a)`. Since `2a/(1-a^2)` increases with a and a<=51/100,

\[
W>\frac43-\frac{51}{100}\frac{43}{441}>\frac{32}{25}>\frac54.
\tag{11}
\]

Also a>=1/2 and (10) imply

\[
0<C(a)=\frac{2\delta}{a}B(a)
<\frac{5040}{377}\delta<14\delta.
\tag{12}
\]

The exponent b belongs to `[49/100,1/2)`, so

\[
\boxed{Wb>\frac{49}{80}>\frac{11}{18}.}
\tag{13}
\]

The last strict gap is `1/720`. In particular W and C are positive. Their ratio exceeds one, and `1/b>2`, hence

\[
X=(W/C)^{1/b}>
\left(\frac5{56\delta}\right)^2
\ge\frac{15625}{196}>79.
\tag{14}
\]

All comparisons are strict where needed, including delta=1/100.

## 3. Exclude every early index without a finite computation

We first show that the exponent 51/100 is below the twentieth critical exponent. Evaluate the exact sign function

\[
Z_{20}(a)=(2a-1)S_{20}(a)+Q_{20}(a),\quad
S_n=n^{1-a}I_n/U_n,\quad Q_n=a^2V_n/U_n,
\]

at a=51/100. Here `I_n<=B(a)` and `U_n>=1/(a+1)`. Using (10) and `sqrt(20)<9/2` gives

\[
S_{20}(51/100)<
\frac92\frac{151}{100}\frac72<24.
\tag{15}
\]

Equation (7) gives

\[
V_{20}(51/100)<
\frac{43}{441}+\frac{9167}{14700}
=\frac{31801}{44100}<\frac34.
\]

Also

\[
\frac{a^2}{U_{20}}\le a^2(a+1)
=\frac{392751}{1000000}<\frac25.
\]

Consequently

\[
Z_{20}(51/100)<\frac{24}{50}+\frac3{10}
=\frac{39}{50}<1.
\tag{16}
\]

The exact unique-root sign theorem gives `a_20>51/100`. The already established strict ordering of every critical exponent gives `a_n>=a_20>51/100` for all `2<=n<=20`. Therefore every such n has `L_n(a)<R_n(a)` whenever `0<delta<=1/100`.

This uses the reviewed all-index ordering, not a supposed global monotonicity of Z_n in a. It removes the only indices outside the remainder estimate's n>=20 range and involves no numerical root or finite separator data.

## 4. A general convex comparison around the exact smooth zero

Fix a in the stated range and suppress it in the notation. Define, for real t>0,

\[
g(t)=t(Ct^b-W)=Ct^{b+1}-Wt.
\tag{17}
\]

Because C>0 and b>0,

\[
g''(t)=Cb(b+1)t^{b-1}>0.
\]

Thus g is convex. Since `CX^b=W`,

\[
g(X)=0,\qquad g'(X)=Wb.
\]

The tangent inequality gives

\[
\boxed{g(t)\ge Wb(t-X)\quad(t>0).}
\tag{18}
\]

In particular, for every integer n>=X+1, (13), (18), and the lower side of (5) imply

\[
nH_n(a)=g(n)+n\mathcal R_n(a)
>Wb-11/18>0.
\tag{19}
\]

Thus the upper window endpoint is a strict counterexample.

For any `0<h<X`, concavity of `r^b` on positive r, with 0<b<1, gives

\[
(1-h/X)^b\le1-bh/X.
\]

Consequently

\[
\boxed{g(X-h)\le-Wbh(1-h/X).}
\tag{20}
\]

For every real t in `[20,X-h]`, convexity also gives

\[
g(t)\le\max\{g(20),g(X-h)\}.
\tag{21}
\]

This controls every integer in the interval, without a discretization or a monotonicity assumption about g before its minimum.

## 5. Sharper one-sided remainders in both parameter ranges

The exact remainder (6) permits an improvement by retaining the negative U contribution. We first sharpen the same cell-split estimate underlying (7).

Let

\[
\Gamma(a)=\int_1^\infty xD_a(x)dx,
\qquad
\Sigma(a)=\sum_{j=1}^\infty\int_0^1t(1-t)(j-t)^{-a-1}dt.
\]

The elementary cell bound and the decreasing integral test give

\[
\Gamma(a)\le\frac16\left(2a+1+\frac{a}{a+1}\right),
\tag{22}
\]

\[
\Sigma(a)\le\frac1{(1-a)(2-a)}+\frac16\left(1+\frac1a\right).
\tag{23}
\]

For (22), bound x by m+1 in each cell before summing. The rational function on the right increases with a. For (23), the j=1 term is evaluated exactly; every remaining term is at most `(1/6)(j-1)^(-a-1)`, and its sum is bounded by the decreasing integral test.

For a<=51/100 and a>=1/2, these yield

\[
\Gamma<\frac25,\qquad
\Sigma\le\frac{10000}{7301}+\frac12<\frac{15}{8}.
\tag{24}
\]

For a<=501/1000, the stronger bounds are

\[
\Gamma<\frac{39}{100},\qquad
\Sigma\le\frac{1000000}{748001}+\frac12<\frac{147}{80}.
\tag{25}
\]

Uniformly throughout `0<delta<=1/100`, two useful power bounds are

\[
(a+1)2^{a+2}<\frac{35}{4},
\qquad (21/10)^{a+2}<\frac{13}{2}.
\tag{26}
\]

For the first, `sqrt(2)<17/12`, `log2<3/4`, and `e^t<=1/(1-t)` imply

\[
2^{a+2}=4\sqrt2\,e^{\delta\log2}
<\frac{6800}{1191}<\frac{23}{4}.
\]

Multiplication by `a+1<=151/100` gives a bound below `35/4`. The logarithmic estimate follows from `e^(3/4)>1+3/4+(3/4)^2/2>2`. For the second, `sqrt(21/10)<29/20` and `log(21/10)<1` give

\[
(21/10)^{a+2}
<\frac{441}{100}\frac{29}{20}\frac{100}{99}
=\frac{12789}{1980}<\frac{13}{2}.
\]

Here the logarithmic estimate follows from `e>8/3>21/10`.

Use the same split at `J=floor(n/2)` as in the original cutoff proof: cells m=1,...,J−1 are left cells, and cells m=J,...,n−1 are right cells. For the left cells, x<=n/2, and the mean value theorem bounds the kernel increment by `(a+1)2^(a+2)x/n`. For the right cells, `n/J<=21/10` for n>=20. Substitution j=n−m gives

\[
V_n^L\le\Delta+\frac{(35/4)\Gamma}{n},\qquad
V_n^R\le\frac{(13/2)a\Sigma}{n}.
\tag{27}
\]

These inequalities handle the singular final cell integrably, since its integrand is proportional to `t(1-t)^(-a)` and a<1.

In the broad range, (24) and (27) give

\[
V_n-\Delta<\frac1n\left(\frac72+\frac{9945}{1600}\right)
=\frac{15545}{1600n}.
\tag{28}
\]

In the smaller range, (25) and (27) give

\[
V_n-\Delta<\frac1n\left(\frac{273}{80}+\frac{957411}{160000}\right)
<\frac{753}{80n}.
\tag{29}
\]

We now retain the negative U term. Convexity, or integration of the derivative, gives `(1-t)^(-a)>=1+at`, hence

\[
\frac1a\left(U_n-\frac1{a+1}\right)\ge\frac1{(a+2)n}.
\]

Drop only the other nonpositive term in (6). Equation (28), together with a<=51/100, yields

\[
\boxed{\displaystyle
\mathcal R_n(a)
<\frac1n\left(\frac{51}{100}\frac{15545}{1600}-\frac{100}{251}\right)
<\frac{14}{3n}
\quad(n\ge20,\ 0<\delta\le1/100).}
\tag{30}
\]

Similarly, (29) yields

\[
\boxed{\displaystyle
\mathcal R_n(a)
<\frac1n\left(\frac{501}{1000}\frac{753}{80}-\frac{1000}{2501}\right)
<\frac{13}{3n}
\quad(n\ge20,\ 0<\delta\le1/1000).}
\tag{31}
\]

The lower bound `-11/(18n)<R_n` remains unchanged. Both improvements are uniform analytic estimates, not measured numerical residuals.

## 6. The 11-integer window for delta<=1/100

Equation (11) gives W>32/25 and b>=49/100, so

\[
Wb>\frac{392}{625}.
\tag{32}
\]

Take h=9. Equation (14) ensures `X-h>70>20`. Since b<1/2, C<14/100, W>5/4, and `sqrt(20)<9/2`,

\[
g(20)<20\left(\frac{14}{100}\frac92-\frac54\right)
=-\frac{62}{5}<-\frac{14}{3}.
\tag{33}
\]

Equations (14), (20), and (32) give

\[
g(X-9)<
-\frac{392}{625}\,9\left(1-\frac9{79}\right)
<-\frac{14}{3}.
\tag{34}
\]

The last positive margin, after reversing signs, is exactly `9926/29625`. By convexity (21), every integer `20<=n<=X-9` has `g(n)<-14/3`. The upper remainder (30) therefore implies `H_n(a)<0` at each such index. Section 3 supplies the earlier indices. Hence

\[
N_{\rm first}(a)\ge\lfloor X-9\rfloor+1.
\]

Taking `n=ceil(X+1)` in (19) proves the other side of (2).

## 7. The 9-integer window for delta<=1/1000

Equations (8)--(9) now give

\[
\Delta(a)<\frac{430}{4491},\qquad C(a)<13\delta.
\]

Consequently

\[
W>\frac43-\frac{501}{1000}\frac{430}{4491}
>\frac{257}{200},\qquad
Wb>\frac{257}{200}\frac{499}{1000}>\frac{16}{25}.
\tag{35}
\]

The same positive-ratio argument as in (14) gives

\[
X>\left(\frac5{52\delta}\right)^2>9000.
\tag{36}
\]

Set h=7, so X-h>20. The left endpoint satisfies

\[
g(20)<20\left(\frac{13}{1000}\,5-\frac54\right)
=-\frac{237}{10}<-\frac{13}{3},
\tag{37}
\]

using `20^b<sqrt(20)<5`. At the other endpoint, (20), (35), and (36) give

\[
g(X-7)<-\frac{112}{25}\left(1-\frac7{9000}\right)
<-\frac{13}{3}.
\tag{38}
\]

Convexity (21) and the sharper remainder (31) prove `H_n(a)<0` for every integer `20<=n<=X-7`. Section 3 again excludes all earlier indices. The upper endpoint still follows from (19); indeed (35) strengthens the needed inequality `Wb>11/18`. This proves (3).

## 8. Integer endpoints, effectiveness, and scope

For an integer h, the inclusive interval

\[
[\lfloor X-h\rfloor+1,\ \lceil X+1\rceil]\cap\mathbb Z
\]

contains `h+1` integers if X is an integer and `h+2` otherwise. Thus h=9 gives at most 11 candidates, and h=7 gives at most 9. These counts include both endpoints. No extra integer is added for a possible equality case.

All indices through the lower excluded bound have strictly negative discrepancy, and the upper index has strictly positive discrepancy. If a happens to equal a critical exponent, its equality index is not counted as a failure, and the same bounds continue to hold for the next, first strict counterexample.

The center X is exact. The integrals defining B and Delta are convergent, and the displayed cell tail bound gives effective control of Delta; no hidden choice of an onset index is involved. Evaluating X to locate the short integer interval requires certified enclosures of these coefficient functions, but does not require solving for any individual critical exponent.

The earlier Agent 41 sharp-onset theorem and Agent 80 threshold expansion already identify the leading constants, logarithmic corrections, and eventually shrinking corrected windows. This note supplies an explicit additive bound on a specified entire parameter interval. It is a new author-level companion requiring independent persistent-identity review, not another original-question record or an end-to-end Lean formalization.
