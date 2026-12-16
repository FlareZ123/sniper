# Sharp onset of failure above the half exponent

**Author-level companion to the complete proof of MathOverflow 230175.** This note determines the scale and location of the first counterexample when the exponent increases above \(1/2\). It is a strengthening of the same original problem, not an additional distinct source problem.

## 1. Statement

For \(0<\alpha<1\) and integer \(n\ge2\), write
\[
 L_n(\alpha)=\sum_{m=1}^{n-1}\frac1{[m(m+1)]^\alpha}
    \int_m^{m+1}x^{\alpha-1}(n-x)^{-\alpha}\,dx,
\qquad
 R_n(\alpha)=\int_0^1x^{\alpha-1}(n-x)^{-\alpha}\,dx.
\]
The main manuscript proves \(L_n(\alpha)<R_n(\alpha)\) for every \(0<\alpha\le1/2\), and proves eventual failure for each fixed \(1/2<\alpha<1\).

Define
\[
 N_{\mathrm{first}}(\alpha)=
 \min\{n\ge2:L_n(\alpha)>R_n(\alpha)\},
 \qquad \frac12<\alpha<1.
\]
For \(m\le x\le m+1\), put
\[
 D_\alpha(x)=
 \frac{(x^\alpha-m^\alpha)((m+1)^\alpha-x^\alpha)}
      {\alpha[m(m+1)x]^\alpha},
\qquad
 \Delta(\alpha)=\int_1^\infty D_\alpha(x)\,dx.
 \tag{1}
\]
The values at integer endpoints are zero. Define
\[
 C(\alpha)=\frac{2\alpha-1}{\alpha}B(1-\alpha,1-\alpha),
\qquad
 A(\alpha)=\alpha\Delta(\alpha)-\frac{2\alpha}{1-\alpha^2}.
 \tag{2}
\]
Finally let
\[
 K=\frac43-\frac12\Delta(1/2)
  =\frac43-\sum_{m=1}^{\infty}
       \frac1{3\sqrt{m(m+1)}
        \bigl(\sqrt m+\sqrt{m+1}\bigr)^3}.
 \tag{3}
\]
This is a positive, absolutely convergent constant.

**Theorem 1 (uniform expansion).** For every compact interval \(J\subset(0,1)\), there is a constant \(M_J\) such that, for all \(\alpha\in J\) and all sufficiently large integers \(n\),
\[
 \left|
 n^{\alpha+1}\bigl(L_n(\alpha)-R_n(\alpha)\bigr)
 -C(\alpha)n^{1-\alpha}-A(\alpha)
 \right|\le \frac{M_J}{n}.
 \tag{4}
\]

**Theorem 2 (bounded transition window).** For \(\alpha>1/2\) sufficiently close to \(1/2\), \(A(\alpha)<0<C(\alpha)\). Set
\[
 N_*(\alpha)=
 \left(\frac{-A(\alpha)}{C(\alpha)}\right)^{1/(1-\alpha)}.
 \tag{5}
\]
There are fixed constants \(H<\infty\) and \(\varepsilon>0\) such that, whenever \(1/2<\alpha<1/2+\varepsilon\),
\[
\begin{aligned}
 L_n(\alpha)&<R_n(\alpha)
   &&\text{for all integers }2\le n\le N_*(\alpha)-H,\\
 L_n(\alpha)&>R_n(\alpha)
   &&\text{for all integers }n\ge N_*(\alpha)+H.
\end{aligned}
 \tag{6}
\]
In particular,
\[
 N_{\mathrm{first}}(\alpha)=N_*(\alpha)+O(1).
 \tag{7}
\]
This conclusion does not assume that the sign changes only once within the bounded transition window.

**Corollary 3 (sharp first-counterexample scale).** As \(\delta\downarrow0\),
\[
 \boxed{\quad
 \delta^2N_{\mathrm{first}}(1/2+\delta)
 \longrightarrow
 \left(\frac K{4\pi}\right)^2.
 \quad}
 \tag{8}
\]
The constant on the right is approximately \(0.0108160\).

## 2. Uniform estimates for the cell deficit

For every \(0<\alpha<1\), the exact cell calculation in the main manuscript gives
\[
 D_\alpha(m+t)\ge0,\qquad
 D_\alpha(m+t)\le
       \alpha m^{-\alpha-2}t(1-t),\qquad 0\le t\le1.
 \tag{9}
\]
Fix a compact interval \(J=[a,b]\subset(0,1)\). It follows that
\[
 D_\alpha(m+t)\le b\,m^{-a-2}t(1-t)
 \qquad(\alpha\in J).
\]
Consequently, both
\[
 \sup_{\alpha\in J}\int_1^\infty D_\alpha(x)\,dx<\infty,
 \qquad
 \sup_{\alpha\in J}\int_1^\infty xD_\alpha(x)\,dx<\infty
 \tag{10}
\]
hold. The second assertion uses convergence of
\(\sum_m m^{-a-1}\). Since \(D_\alpha(x)\) is continuous in \(\alpha\) for each noninteger \(x\), dominated convergence also proves that \(\Delta\) is continuous on \((0,1)\).

The error identity from the main proof holds throughout \(0<\alpha<1\):
\[
 L_n(\alpha)=I_n(\alpha)+E_n(\alpha),
\]
where
\[
 I_n(\alpha)=\int_1^n x^{-\alpha-1}(n-x)^{-\alpha}\,dx,
 \qquad
 E_n(\alpha)=
 \alpha\int_1^nD_\alpha(x)(n-x)^{-\alpha-1}\,dx.
 \tag{11}
\]

We claim the uniform estimate
\[
 n^{\alpha+1}E_n(\alpha)=\alpha\Delta(\alpha)+O_J(n^{-1}).
 \tag{12}
\]
To prove it, compare
\[
 \int_1^nD_\alpha(x)(1-x/n)^{-\alpha-1}\,dx
\]
with \(\int_1^\infty D_\alpha(x)\,dx\), splitting at \(x=n/2\).

On \(1\le x\le n/2\), the mean value theorem gives
\[
 \left|(1-x/n)^{-\alpha-1}-1\right|
 \le C_J x/n.
\]
The second bound in (10) shows that the resulting error is \(O_J(n^{-1})\).

The unweighted tail \(\int_{n/2}^\infty D_\alpha(x)\,dx\) is
\(O_J(n^{-a-1})\), hence \(O_J(n^{-1})\). For the weighted tail, if \(x=m+t\ge n/2\) and \(n\ge4\), then \(m\ge n/4\). By (9),
\[
 D_\alpha(m+t)\le C_J n^{-\alpha-2}t(1-t).
\]
Therefore
\[
\begin{aligned}
 &\int_{n/2}^{n}D_\alpha(x)(1-x/n)^{-\alpha-1}\,dx\\
 &\hspace{1em}\le
 \frac{C_J}{n}
 \sum_{k=1}^{\infty}
 \int_0^1t(1-t)(k-t)^{-\alpha-1}\,dt.
\end{aligned}
 \tag{13}
\]
This series is bounded uniformly for \(\alpha\in J\): its first term equals
\[
 \int_0^1t(1-t)^{-\alpha}\,dt
   =\frac1{(1-\alpha)(2-\alpha)},
\]
and its \(k\)-th term, for \(k\ge2\), is at most
\[
 \frac1{6(k-1)^{a+1}}.
\]
Thus (13) is \(O_J(n^{-1})\), proving (12). This estimate treats the singular final cell explicitly; an unjustified application of dominated convergence at \(x=n\) is not needed.

## 3. Uniform expansions of the comparison integrals

Let
\[
 Q_n(\alpha)=\int_0^1x^{-\alpha}(n-x)^{-\alpha}\,dx.
\]
Uniform Taylor expansion of \((1-u)^{-\alpha}\) for \(0\le u\le1/n\) gives
\[
 Q_n(\alpha)=\frac{n^{-\alpha}}{1-\alpha}
                +O_J(n^{-\alpha-1})
 \tag{14}
\]
and
\[
 R_n(\alpha)=\frac{n^{-\alpha}}{\alpha}
 +\frac{\alpha}{\alpha+1}n^{-\alpha-1}
 +O_J(n^{-\alpha-2}).
 \tag{15}
\]
All Taylor remainders are uniform because \(\alpha\in[a,b]\subset(0,1)\) and \(n\ge2\).

The exact derivative identity for
\(x^{-\alpha}(n-x)^{1-\alpha}\) yields
\[
 I_n(\alpha)
 =\frac{(n-1)^{1-\alpha}}{\alpha n}
  +\frac{2\alpha-1}{\alpha n}
     \left[n^{1-2\alpha}B(1-\alpha,1-\alpha)
                    -Q_n(\alpha)\right].
 \tag{16}
\]
Also,
\[
 \frac{(n-1)^{1-\alpha}}{\alpha n}
 =\frac{n^{-\alpha}}{\alpha}
  -\frac{1-\alpha}{\alpha}n^{-\alpha-1}
  +O_J(n^{-\alpha-2}).
\]
Combining this with (14) and simplifying
\[
 -\frac{1-\alpha}{\alpha}
 -\frac{2\alpha-1}{\alpha(1-\alpha)}
 =-\frac{\alpha}{1-\alpha},
\]
we obtain
\[
 I_n(\alpha)=
 \frac{n^{-\alpha}}{\alpha}
 +C(\alpha)n^{-2\alpha}
 -\frac{\alpha}{1-\alpha}n^{-\alpha-1}
 +O_J(n^{-\alpha-2}).
 \tag{17}
\]
Finally, substitute (12), (15), and (17) into (11). The coefficient of
\(n^{-\alpha-1}\) is
\[
 \alpha\Delta(\alpha)
 -\frac{\alpha}{1-\alpha}-\frac{\alpha}{1+\alpha}
 =A(\alpha).
\]
This proves (4).

## 4. The critical constant

At \(\alpha=1/2\), direct integration of (1) on a cell gives
\[
\begin{aligned}
 \int_m^{m+1}D_{1/2}(x)\,dx
 &=\frac23\left(\frac1{\sqrt m}+\frac1{\sqrt{m+1}}\right)
   -\frac83\bigl(\sqrt{m+1}-\sqrt m\bigr)\\
 &=\frac{2}{3\sqrt{m(m+1)}
                 (\sqrt m+\sqrt{m+1})^3}.
\end{aligned}
 \tag{18}
\]
The second form is positive and avoids cancellation. It is at most
\(1/(12m^{5/2})\). Thus (3) follows from summing (18), and
\[
 \Delta(1/2)<\frac1{12}\left(1+\int_1^\infty x^{-5/2}\,dx\right)
           =\frac5{36}.
\]
In particular,
\[
 K=\frac43-\frac12\Delta(1/2)>\frac{91}{72}>0.
 \tag{19}
\]
Equation (2) gives \(A(1/2)=-K\). Continuity of \(\Delta\) implies
\[
 A(1/2+\delta)\longrightarrow-K.
 \tag{20}
\]
Since \(B(1/2,1/2)=\pi\),
\[
 C(1/2+\delta)=4\pi\delta+o(\delta).
 \tag{21}
\]

For numerical orientation only, the positive series (18) gives
\(\Delta(1/2)\approx0.0528606549\),
\(K\approx1.3069030059\), and
\((K/(4\pi))^2\approx0.0108160076\).
The exact results use the series, not these decimal approximations. The tail of (18) after \(M\) cells is at most \(1/(18M^{3/2})\).

## 5. Proof of the bounded transition window

Choose a small fixed right neighborhood of \(1/2\) in which
\[
 c_-\le -A(\alpha)\le c_+,\qquad
 0<p_-\le p:=1-\alpha\le p_+<1,
\]
with positive constants \(c_-,c_+,p_-,p_+\). This is possible by (19) and (20). Let \(M\) be a uniform remainder constant in (4), and put \(N=N_*(\alpha)\). Then
\[
 C(\alpha)N^p=-A(\alpha),
\qquad N\longrightarrow\infty
\quad\text{as }\alpha\downarrow1/2.
\]
Write \(c=-A(\alpha)\). Formula (4) becomes
\[
 n^{\alpha+1}(L_n-R_n)
 =c\left[(n/N)^p-1\right]+r_{n,\alpha},
 \qquad |r_{n,\alpha}|\le M/n.
 \tag{22}
\]

For \(n\ge N\), the function
\[
 q(n)=n\left[(n/N)^p-1\right]
\]
has \(q(N)=0\) and derivative
\[
 q'(n)=(p+1)(n/N)^p-1\ge p_-.
\]
Hence \(q(n)\ge p_-(n-N)\). It follows from (22) that \(L_n>R_n\) for every integer \(n\ge N+H\), once \(c_-p_-H>M\).

For the lower side, choose a fixed integer \(n_0\) so large that (4) applies and \(c_-n_0/2>M\). On the interval \([n_0,N-H]\), the function
\[
 g(n)=n\left[1-(n/N)^p\right]
\]
is concave, because \(g''(n)=-p(p+1)n^{p-1}/N^p<0\). Its minimum on that interval is therefore at an endpoint. As \(N\to\infty\),
\[
 g(n_0)\ge n_0/2
\]
uniformly for \(p\in[p_-,p_+]\). At the other endpoint, for \(N\ge2H\), concavity of \(u^p\) gives
\[
\begin{aligned}
 g(N-H)
 &=(N-H)\bigl[1-(1-H/N)^p\bigr]\\
 &\ge(N-H)pH/N\ge p_-H/2.
\end{aligned}
\]
Choose \(H\) large enough that \(c_-p_-H/2>M\). Then (22) is strictly negative for all \(n_0\le n\le N-H\).

It remains to exclude the finitely many indices \(2\le n<n_0\). At \(\alpha=1/2\), the main theorem gives strict negativity for every such \(n\). Each \(L_n(\alpha)-R_n(\alpha)\) is continuous on \((0,1)\), so all these finitely many signs remain negative when \(\alpha>1/2\) is sufficiently close to \(1/2\). This proves (6), and hence (7).

## 6. The first-counterexample limit

Let \(\alpha=1/2+\delta\). By (20), (21), and (5),
\[
 N_*(1/2+\delta)^{1/2-\delta}
 =\frac{-A(1/2+\delta)}{C(1/2+\delta)}
 \sim\frac K{4\pi\delta}.
\]
Taking logarithms, and using \(\delta\log\delta\to0\), gives
\[
 \delta^2N_*(1/2+\delta)\longrightarrow
      \left(\frac K{4\pi}\right)^2.
\]
The bounded difference (7) does not affect this limit, proving (8).

## 7. Relationship to the original result

This note sharpens the complete source resolution by locating the failure just beyond the valid exponent range. The basic proof in the main manuscript does not depend on this companion. In particular, its validity and the exact range \(0<\alpha\le1/2\) remain established even if this sharper asymptotic statement is reviewed separately.

Source:
<https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals>.


## 8. A second uniform term and a shrinking transition window

The bounded window in Theorem 2 can be sharpened to a window whose length tends to zero. Define
\[
 \Gamma(\alpha)=\int_1^\infty xD_\alpha(x)\,dx,
 \qquad
 S(\alpha)=\sum_{k=1}^{\infty}
       \int_0^1 t(1-t)(k-t)^{-\alpha-1}\,dt,
 \tag{23}
\]
and
\[
 B_2(\alpha)=
 \alpha(\alpha+1)\Gamma(\alpha)+\alpha^2S(\alpha)
       -\frac{2\alpha(\alpha+1)}{4-\alpha^2}.
 \tag{24}
\]
Both functions in (23) are finite and continuous on \(0<\alpha<1\). This follows from the uniform bounds already used in (10) and (13).

**Theorem 4 (second uniform term).** If \(J=[a,b]\subset(0,1)\), then, uniformly for \(\alpha\in J\),
\[
 n^{\alpha+1}(L_n-R_n)
 =C(\alpha)n^{1-\alpha}+A(\alpha)
      +\frac{B_2(\alpha)}n
      +O_J(n^{-1-a}).
 \tag{25}
\]

Here the contribution \(\alpha^2S(\alpha)\) comes from the singular endpoint near \(x=n\). Omitting it would give an incorrect second coefficient.

### 8.1. Expansion of the cell error at both endpoints

For \(x=m+t\), the two differences in the numerator of (1) can be written as integrals of the derivative \(\alpha u^{\alpha-1}\). Since \(0<\alpha<1\), this gives the useful two-sided refinement
\[
 \alpha m^{-\alpha-2}t(1-t)(1+1/m)^{-2}
 \le D_\alpha(m+t)
 \le \alpha m^{-\alpha-2}t(1-t).
 \tag{26}
\]
Indeed, each derivative average divided by \(\alpha m^{\alpha-1}\) lies between \((1+1/m)^{\alpha-1}\) and \(1\), while the remaining denominator divided by \(m^{3\alpha}\) lies between \(1\) and \((1+1/m)^{2\alpha}\). In particular,
\[
 D_\alpha(m+t)=
 \alpha m^{-\alpha-2}t(1-t)\bigl(1+O_J(m^{-1})\bigr).
 \tag{27}
\]
This statement remains valid at \(t=0,1\), where both sides vanish.

Write
\[
 J_n(\alpha)=
 \int_1^nD_\alpha(x)(1-x/n)^{-\alpha-1}\,dx,
 \qquad M=\lfloor n/2\rfloor.
\]
We will prove
\[
 J_n(\alpha)=\Delta(\alpha)
 +\frac{(\alpha+1)\Gamma(\alpha)+\alpha S(\alpha)}n
 +O_J(n^{-1-a}).
 \tag{28}
\]
The following exact decomposition keeps the two endpoint contributions separate:
\[
\begin{aligned}
 n(J_n-\Delta)
 &=n\int_1^M D_\alpha(x)
       \bigl[(1-x/n)^{-\alpha-1}-1\bigr]\,dx\\
 &\quad+n\int_M^n D_\alpha(x)
                 (1-x/n)^{-\alpha-1}\,dx
       -n\int_M^\infty D_\alpha(x)\,dx.
\end{aligned}
 \tag{29}
\]

For the first integral, uniform Taylor expansion on \(0\le x/n\le1/2\) gives
\[
 n\bigl[(1-x/n)^{-\alpha-1}-1\bigr]
       =(\alpha+1)x+O_J(x^2/n).
\]
Using (9),
\[
 \frac1n\int_1^M x^2D_\alpha(x)\,dx
       =O_J(n^{-a}),
 \qquad
 \int_M^\infty xD_\alpha(x)\,dx=O_J(n^{-a}).
\]
Thus the first term of (29) equals
\((\alpha+1)\Gamma(\alpha)+O_J(n^{-a})\).
The final term of (29) is \(O_J(n^{-a})\) as well.

For the middle term, put \(k=n-m\), so that the cells \(m=M,\ldots,n-1\) correspond to \(k=1,\ldots,n-M\). It becomes
\[
 \sum_{k=1}^{n-M}\int_0^1
    n^{\alpha+2}D_\alpha(n-k+t)
            (k-t)^{-\alpha-1}\,dt.
 \tag{30}
\]
Since \(m=n-k\ge M\), (27) implies, uniformly on these cells,
\[
 \left|
 n^{\alpha+2}D_\alpha(n-k+t)
       -\alpha t(1-t)
 \right|
 \le C_J\frac{k+1}{n}\,t(1-t).
 \tag{31}
\]
The \(k=1\) integral of the right-hand side after multiplication by
\((k-t)^{-\alpha-1}\) is uniformly bounded. For \(k\ge2\), the integral is at most
\[
 \frac{C_J(k+1)}{6n(k-1)^{a+1}}.
\]
Summing to \(n-M\) gives \(O_J(n^{-a})\). The omitted tail of the series defining \(S\) is also \(O_J(n^{-a})\). Consequently (30) equals
\(\alpha S(\alpha)+O_J(n^{-a})\). This proves (28).

Since \(n^{\alpha+1}E_n=\alpha J_n\), the expansion (28) gives precisely the first two error coefficients claimed in (25).

### 8.2. The continuous terms

Keeping one more Taylor coefficient in (14)--(17) gives
\[
\begin{aligned}
 I_n(\alpha)
 &=\frac{n^{-\alpha}}\alpha+C(\alpha)n^{-2\alpha}
   -\frac{\alpha}{1-\alpha}n^{-\alpha-1}\\
 &\quad-\frac{\alpha(\alpha+1)}{2(2-\alpha)}
                  n^{-\alpha-2}
   +O_J(n^{-\alpha-3}),
\\
 R_n(\alpha)
 &=\frac{n^{-\alpha}}\alpha
   +\frac{\alpha}{\alpha+1}n^{-\alpha-1}
   +\frac{\alpha(\alpha+1)}{2(\alpha+2)}
                  n^{-\alpha-2}
   +O_J(n^{-\alpha-3}).
\end{aligned}
 \tag{32}
\]
For example, the coefficient of \(n^{-\alpha-2}\) in \(I_n\) is
\[
 -\frac{1-\alpha}{2}-\frac{2\alpha-1}{2-\alpha}
       =-\frac{\alpha(\alpha+1)}{2(2-\alpha)}.
\]
The difference of the corresponding coefficients in (32) is
\(-2\alpha(\alpha+1)/(4-\alpha^2)\).
Combining (28) and (32) proves Theorem 4; the rescaled continuous remainder \(O_J(n^{-2})\) is absorbed by \(O_J(n^{-1-a})\), since \(a<1\).

### 8.3. Identifying the first integer, with an explicit rounding qualification

Let
\[
 c(\alpha)=-A(\alpha),\qquad p(\alpha)=1-\alpha,
\]
and define a corrected real threshold
\[
 \mathcal N(\alpha)=
 N_*(\alpha)-\frac{B_2(\alpha)}{c(\alpha)p(\alpha)}.
 \tag{33}
\]
There are constants \(Q<\infty\) and \(\varepsilon>0\) such that for
\(1/2<\alpha<1/2+\varepsilon\), with
\[
 \rho(\alpha)=Q N_*(\alpha)^{-1/2},
\]
one has
\[
\begin{aligned}
 L_n(\alpha)&<R_n(\alpha)
 &&\text{for every integer }2\le n\le\mathcal N(\alpha)-\rho(\alpha),\\
 L_n(\alpha)&>R_n(\alpha)
 &&\text{for every integer }n\ge\mathcal N(\alpha)+\rho(\alpha).
\end{aligned}
 \tag{34}
\]
In particular,
\[
 \lfloor\mathcal N(\alpha)-\rho(\alpha)\rfloor+1
 \ \le\ N_{\mathrm{first}}(\alpha)\
 \le\ \lceil\mathcal N(\alpha)+\rho(\alpha)\rceil .
 \tag{35}
\]
Since \(N_*(\alpha)\to\infty\), the width \(\rho(\alpha)\) tends to zero.
Whenever the distance from \(\mathcal N(\alpha)\) to the nearest integer exceeds \(\rho(\alpha)\), formula (35) identifies the first counterexample exactly:
\[
 N_{\mathrm{first}}(\alpha)=\lceil\mathcal N(\alpha)\rceil.
 \tag{36}
\]

To prove (34), use (25) on a fixed interval
\(J=[1/2,1/2+\varepsilon]\). Theorem 2 already controls every integer outside a fixed bounded distance of \(N_*(\alpha)\). On the remaining bounded window, write \(N=N_*(\alpha)\); then
\[
\begin{aligned}
 n^{\alpha+2}(L_n-R_n)
 &=c\,n\bigl[(n/N)^p-1\bigr]+B_2(\alpha)
                                      +O(n^{-1/2})\\
 &=cp(n-N)+B_2(\alpha)+O(N^{-1/2})\\
 &=cp\bigl(n-\mathcal N(\alpha)\bigr)+O(N^{-1/2}),
\end{aligned}
 \tag{37}
\]
uniformly as \(\alpha\downarrow1/2\). The quadratic Taylor error in the middle line is \(O(N^{-1})\), because \(n-N\) remains bounded. The quantity \(cp\) has a positive uniform lower bound. Taking \(Q\) sufficiently large proves the signs in this window. Enlarging the fixed window if necessary to contain the bounded correction in (33), Theorem 2 handles all remaining integers. This proves (34)--(36).

## 9. The limiting additive correction

The correction in (33) has a simple exact limit. Put
\[
 S_0=S(1/2)
     =\sum_{k=1}^{\infty}
          \frac4{3(\sqrt k+\sqrt{k-1})^3}.
 \tag{38}
\]
The equality follows by evaluating the integral in (23):
\[
 \int_0^1t(1-t)(k-t)^{-3/2}\,dt
       =\frac4{3(\sqrt k+\sqrt{k-1})^3}.
\]
This includes \(k=1\), for which the value is \(4/3\).

For completeness, a telescoping identity evaluates
\(\Gamma(1/2)\) in terms of the same positive series:
\[
 \Gamma(1/2)+\frac{S_0}{10}=\frac13.
 \tag{39}
\]
Here is a direct finite verification. Integration of \(xD_{1/2}(x)\) gives
\[
\begin{aligned}
 \int_m^{m+1}xD_{1/2}(x)\,dx
 &=-\frac8{15}\bigl((m+1)^{3/2}-m^{3/2}\bigr)\\
 &\quad+\frac25(\sqrt m+\sqrt{m+1})
       +\frac15\left(\frac1{\sqrt m}-\frac1{\sqrt{m+1}}\right).
\end{aligned}
 \tag{40}
\]
On the other hand,
\[
 \sum_{k=1}^{N}\frac4{3(\sqrt k+\sqrt{k-1})^3}
 =\frac{16}{3}N^{3/2}
       -8\sum_{k=1}^{N}\sqrt k+4\sqrt N.
\]
Combining this identity with the sum of (40) for \(m=1,\ldots,N-1\) gives exactly
\[
 \int_1^N xD_{1/2}(x)\,dx
   +\frac1{10}\sum_{k=1}^{N}
        \frac4{3(\sqrt k+\sqrt{k-1})^3}
 =\frac13-\frac1{5\sqrt N}.
\]
Letting \(N\to\infty\) proves (39).

Substituting (39) into (24) yields
\[
 B_2(1/2)=\frac{7S_0-6}{40}>0,
 \tag{41}
\]
where positivity follows already from \(S_0\ge4/3\).
Since \(c(1/2)=K\) and \(p(1/2)=1/2\), the additive correction has the limit
\[
 \mathcal N(\alpha)-N_*(\alpha)
 \longrightarrow
 -\frac{7S_0-6}{20K}
 \qquad(\alpha\downarrow1/2).
 \tag{42}
\]
Thus the refined threshold is slightly smaller than \(N_*\). The exact constant is given entirely by the two convergent positive series (3) and (38). For orientation,
\(S_0\approx1.6630897998\) and the limiting correction is approximately \(-0.216\).
