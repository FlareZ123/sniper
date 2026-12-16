# Arbitrary fixed width: full linear-a positivity at sufficiently large rank

**Agent 4, 2026-12-04; complementary research for #1247. Author proof candidate; independent review and external priority pending.** This removes the first-hole/macroscopic restriction of the [earlier theorem](ramanujan-affine-macroscopic-holes-agent4.md). The full independent-variable affine HTP problem remains open.

## 1. Statement and reduction

For each integer \(v\ge0\), there exists a rank threshold \(r_0(v)\) such that **every** pair of increasing nonnegative lists \(I,J\) of length \(r\ge r_0(v)\) with
\[
(I_{r-1}-I_0-r+1)+(J_{r-1}-J_0-r+1)\le v
\]
has \([a]\det(F_{i+j})_{i\in I,j\in J}\) coefficientwise nonnegative jointly in independent \(x,z\), for the original ordinary-Pascal natural affine moments \(g_j=a(j+1)\) for \(j\ge1,\ g_0=0\). The threshold is uniform in shifts and all gap configurations; no effective numerical threshold is asserted. Width at most four is already known at every rank by the [earlier exact closure](ramanujan-affine-width4-closure-agent4.md). This extends the sufficiently-large-rank assertion to arbitrary fixed width, not growing width or nonlinear powers of \(a\).

For consecutive rows and width \(w\ge1\), use the [arbitrary-width projection](ramanujan-affine-general-holes-agent4.md) with one-sided holes \(1\le a_1<\cdots<a_w\le r+w-2\). Put \(t=r-i\), \(1\le i<r\), and
\[
V_n[d,j]=\binom n{a_j-d},\qquad T_d=1-(V_iV_r^{-1})_{dd}\quad(0\le d<w).
\]
The bridge cofactor bound gives \(|T_d|\le C_w=1+(2w)^{w-1}\). For \(0\le H<w,\ 0\le j\le H,\ B>0\), write
\[
S^B_{H,j}=\sum_{d=0}^{H-j}\binom{H-d}{j}\frac{(B)_d}{(r)_d}T_d,
\]
with rising factorial \((n)_d\). We prove two uniform eventual sign theorems at each fixed \(w\):

* **Full groups:** \(S^i_{w-1,j}>0\) for every \(1\le t\le r-1\) and \(0\le j<w\), all holes, once \(r\) is sufficiently large.
* **High partial coefficients:** \(S^{r-H}_{H,j}>0\) for every \(1\le t\le H<w-1,\ j\ge\max(0,t-3)\), all holes, once \(r\) is sufficiently large.

The first includes all time scales. The second does not claim positivity of low partial coefficients: the [exact width-29 obstruction](ramanujan-affine-weighted-tail-obstruction-agent4.md) remains valid. Sections 2–6 prove these signs and section 7 applies the existing coefficient budget.

## 2. Exact factorial-Schur hook expansion

Write \(n^{\underline k}=n(n-1)\cdots(n-k+1)\), \(R=r+w-1\), and \(b_m=a_m-m+1\) for \(1\le m\le w\). Thus \(1\le b_1\le\cdots\le b_w\le r-1\). Divide each column of \(V_r,V_i\) by \(\binom R{a_m}\); their respective row polynomials are
\[
f_d(a)=\frac{a^{\underline d}(R-a)^{\underline{w-1-d}}}{R^{\underline{w-1}}},
\qquad
g_d(a)=\frac{a^{\underline d}(R-a)^{\underline{w+t-1-d}}}{R^{\underline{w+t-1}}}.
\]
This polynomial identity at the integer nodes includes zero binomials. In the falling basis \(e_k(a)=a^{\underline k}\), their coefficient matrices are
\[
F_{d,k}=\frac{(-1)^{k-d}\binom{w-1-d}{k-d}}{R^{\underline k}},
\quad
G_{d,k}=\frac{(-1)^{k-d}\binom{w+t-1-d}{k-d}}{R^{\underline k}},
\quad
(F^{-1})_{\ell d}=R^{\underline\ell}\binom{w-1-\ell}{d-\ell}.
\tag{2.1}
\]
Coefficients outside their triangular ranges vanish. Indeed the Newton difference formula for \((R-d-y)^{\underline L}\) gives coefficients \((-1)^m\binom Lm(R-d-m)^{\underline{L-m}}\) of \(y^{\underline m}\), and the inverse is binomial inversion.

Let \(J_{k,\ell}\) be the coefficients of degree-\(<w\) interpolation of \(e_k\) at the nodes \(a_m\), in the \(e_\ell\) basis. For \(k<w\) they are \(\delta_{k\ell}\); for \(k=w+q\ge w\) and \(h=w-\ell\), Cramer's rule gives
\[
J_{w+q,\ell}=(-1)^{w-1-\ell}\mathcal H_{h,q},\qquad
\mathcal H_{h,q}
=\frac{\det[e_k(a_m)]_{k\in\{0,\ldots,w-1\}\setminus\{\ell\}\,\cup\,\{w+q\}}}{\prod_{m<n}(a_n-a_m)}.
\tag{2.2}
\]
Rows in the numerator are increasing. This is the factorial Schur polynomial for the hook \((q+1,1^{h-1})\) with factorial parameters \(0,1,\ldots\). We use the classical factorial alternant/tableau identity (Macdonald, *Schur Functions: Theme and Variations*, fourth variation; Molev–Sagan, *A Littlewood-Richardson rule for factorial Schur functions*, [paper](https://users.math.msu.edu/users/bsagan/Papers/Old/lrr-pub.pdf)). In this specialization its exact tableau formula is
\[
\mathcal H_{h,q}
=\sum_{1\le c_1<\cdots<c_h\le w}
\ \sum_{c_1\le e_1\le\cdots\le e_q\le w}
\prod_{u=1}^h(b_{c_u}+u-1)\prod_{v=1}^q(b_{e_v}-v).
\tag{2.3}
\]
The factors are the usual tableau weights \(a_{T(u,v)}-(T(u,v)+v-u-1)\). Every product is nonnegative: the column factors are positive, and the integer horizontal factors start nonnegative and decrease by at most one per successive entry, so any negative factor is preceded by zero.

The diagonal \((GJF^{-1})_{dd}\) is \((V_iV_r^{-1})_{dd}\). The terms \(k<w\) give exactly 1 on each diagonal by triangularity. Subtract the remaining terms using (2.1)–(2.2), and sum with the full smoothing weights. For \(H=w-1\), \(L=j+1\), this gives the exact identity
\[
S^B_{w-1,j}=\sum_{\ell=0}^{w-1-j}\sum_{q=0}^{t-1}
  \frac{(-1)^q C_{\ell,q}(r,B)\mathcal H_{w-\ell,q}}
       {(R-\ell)^{\underline{w+q-\ell}}},
\tag{2.4}
\]
where, writing \(h=w-\ell,\ m=h-1-j\),
\[
C_{\ell,q}(r,B)=
\binom{h-1}{j}\sum_{e=0}^{m}(-1)^e\binom me
\binom{h+t-1-e}{t-1-q}\frac{(B)_{\ell+e}}{(r)_{\ell+e}}.
\tag{2.5}
\]
The prefactor follows from \(\binom{h-1-e}{j}\binom{h-1}e=\binom{h-1}j\binom me\). The denominator in (2.4) is also \((r)_h(r-1)^{\underline q}\).

We record an exact nonnegative form of (2.5) when \(B=i=r-t\):
\[
C_{\ell,q}(r,i)=\binom{h-1}j\frac{(i)_\ell}{(r)_\ell}
\sum_{v=0}^{m}\binom mv\binom{t+j}{h+q-v}\frac{(t)_v}{(r+\ell)_v}.
\tag{2.6}
\]
To see this, choose a uniform \(h+q\)-subset of a set of size \(h+t-1\), with \(m\) specified positions. Independently let \(U\) be beta with parameters \(i+\ell,t\). The alternating sum in (2.5), after factoring \((i)_\ell/(r)_\ell\), is \(\binom{h+t-1}{h+q}\mathbb E[(1-U)^{Z}]\), where \(Z\) counts selected specified positions. Expanding by \(Z=v\) and using \(\mathbb E(1-U)^v=(t)_v/(r+\ell)_v\) yields (2.6).

### Relative hook estimates

The following elementary device retains small-node factors even when ordinary scaled elementary symmetric functions vanish. For a scale \(\delta>0\) with \(\delta\le1\), set \(p_m=\delta b_m\). For any nonempty subset \(I=(i_1<\cdots<i_L)\) define
\[
\omega_I^\delta=\prod_{u=1}^{L}\delta(b_{i_u}+u-1),\qquad
W_L^\delta=\sum_{|I|=L}\omega_I^\delta>0.
\]
Suppose the scaled nodes \(p_m\le M\) with fixed \(M\ge1\). For \(h\ge L\), the nonnegative hook sum obeys
\[
0\le \delta^{h+q}\mathcal H_{h,q}
\le K_w(M+w)^{h-L}M^q\binom{q+w-1}{w-1}W_L^\delta .
\tag{2.7}
\]
Indeed choose \(L\) entries from the column; moving their row numbers down from their positions in the larger column increases each normalized factor by at most a factor \(w\), since \(b_m\ge1\). The unchosen vertical factors are at most \(M+w\). In each nonzero horizontal product every normalized factor is between 0 and \(M\); there are at most \(\binom{q+w-1}{w-1}\) horizontal choices. The finite number of columns and choices is absorbed by \(K_w\). This also shows \(W_{L'}^\delta=O_{w,M}(W_L^\delta)\) for \(L'\ge L\). If along a sequence \(\delta\to0\) fewer than \(L\) scaled nodes have positive limits, then \(W_{L'}^\delta=o(W_L^\delta)\) for \(L'>L\): in each larger column remove \(L'-L\) entries whose scaled nodes tend to zero; the retained row-number changes cost at most \(w^w\).

For fixed \(q\), mark the top column entry and any \(j=L-1\) of the other \(h-1\) entries, giving marked set \(I\) and unmarked set \(U'\). The scaled tableau weight in (2.3) equals
\[
\omega_I^\delta\left[\prod_{m\in U'}p_m\prod_{v=1}^q p_{e_v}+O_{w,q,M}(\delta)\right].
\tag{2.8}
\]
Here the error is **relative to \(\omega_I^\delta\)**, uniformly even at bounded or coalescent unscaled holes. To prove it, the marked row-position ratios are bounded by \(w\). A ratio differs from 1 only when an unmarked entry precedes that marked entry. For such an entry \(m<i_u\), \(b_m\le b_{i_u}\), so multiplication by its factor \(p_m\) absorbs the ratio error \((\text{row-position change})/(b_{i_u}+u-1)\) at cost \(O_w(\delta)\). Replace all unmarked and horizontal shifted factors by \(p\) first, with absolute error \(O_{w,q,M}(\delta)\); then telescope the marked ratios, using this absorption for every ratio that differs from 1. This proves (2.8).

## 3. Bounded prefix times, including bounded holes

Suppose \(w,t\) fixed, \(B=r-\beta\) with bounded nonnegative integer \(\beta\), and \(r\to\infty\). The limiting coefficient in (2.5) is
\[
C^0_{\ell,q}=\binom{h-1}j\binom{t+j}{h+q},
\tag{3.1}
\]
by the finite difference identity \(\sum_e(-1)^e\binom me\binom{n-e}k=\binom{n-m}{k-m}\). The error is \(O_{w,t,\beta}(1/r)\). The denominator in (2.4) is \(r^{h+q}(1+O_{w,t}(1/r))\).

Use \(\delta=1/r\) in (2.8). Marking the top entry and \(j\) additional entries accounts exactly for \(\binom{h-1}j\) in (3.1). For a fixed marked set \(I\) of size \(L\), the unmarked column entries can be any subset of the indices greater than its top entry and not in \(I\); the horizontal entries are weakly increasing among all indices at least its top. Consequently the sum of products at a fixed total number \(n\) of unmarked/horizontal entries, including the sign \((-1)^q\) for the horizontal length \(q\), is \((-1)^n h_n(p_I)\), where \(h_n\) is the ordinary complete homogeneous polynomial. This follows by cancellation of the two generating products \(\prod_{m\notin I,\,m>\min I}(1+p_m u)\) and \(\prod_{m\ge\min I}(1+p_m u)^{-1}\). Thus
\[
S^B_{w-1,j}
=\sum_{|I|=L}\omega_I^{1/r}\left[\Phi_I^{(t)}(p)+O_{w,t,\beta}(1/r)\right],
\quad
\Phi_I^{(t)}(p)=
[u^{t-1}]\frac{(1+u)^{t+j}}{\prod_{m\in I}(1+p_m u)}.
\tag{3.2}
\]
The coefficient substitution \(u=y/(1-y)\), or formal residue change, gives
\[
\Phi_I^{(t)}(p)=[y^{t-1}]\frac{1}{1-y}
\prod_{m\in I}\frac1{1-(1-p_m)y}\ge1
\quad(0\le p_m\le1).
\tag{3.3}
\]
The error estimate follows from finitely many (2.7)–(2.8). In particular all full smoothed signs at bounded \(t\), uniformly in holes, are eventually strictly positive and bounded above and below by positive constants times \(W_L^{1/r}\). This is stronger than absolute convergence of the earlier fixed-time formula.

For a partial group let \(c=w-1-H\) and \(L=c+j+1\). With the convention of zero for negative or too-small top argument, expand the function \(f(m)=\binom{m-c}{j}\) on \(0\le m<w\) in the binomial basis:
\[
f(m)=\sum_{\ell=c+j}^{w-1}\gamma_\ell\binom m\ell,\qquad \gamma_{c+j}=1.
\]
This gives the exact identity \(S^B_{H,j}=\sum_{\ell=c+j}^{w-1}\gamma_\ell S^B_{w-1,\ell}\). Here \(t\le H<w-1\) and \(B=r-H\) are bounded offsets. Along any sequence of ranks choose a subsequence on which \(p_m=b_m/r\) converge. If fewer than \(L\) limits are positive, (2.7) and (3.2) show that the \(\ell=c+j\) term is at least \((1-o(1))W_L^{1/r}\), and every higher term is \(o(W_L^{1/r})\). Thus the sign is positive.

If at least \(L\) limits are positive, the ordinary limit of (3.2) and the binomial-basis identity give
\[
\lim S^B_{H,j}=[y^{t-1}]\frac1{1-y}\mathbb E[g(X(y))],
\quad g(m)=\binom{m-c}{j+1}
\]
with the same truncated-binomial convention and \(X(y)\) the sum of independent Bernoulli variables of probabilities \(p_m/[1-(1-p_m)y]\) (now \(p_m\) are limiting values). To verify the identity, \(\Delta g(m)=f(m)\), hence the binomial expansion of \(g\) has coefficients \(\gamma_{\ell}\) at \(\binom m{\ell+1}\), and \(\mathbb E\binom X{\ell+1}\) is the elementary symmetric polynomial of those probabilities. All forward differences of \(g\) through order \(j+2\) are nonnegative (successive truncated binomials, an indicator step, and its nonnegative first difference). Multilinear expansion of the expectation about the baseline probabilities \(p_m\) has nonnegative coefficients through degree \(t-1\le j+2\), because the increments have nonnegative series with zero constant. Its constant term is strictly positive by the existence of \(L\) positive probabilities. This proves positivity of the limit if \(j\ge t-3\). A violating sequence would have a subsequence in one of these two cases, a contradiction. This proves the claimed **uniform high partial signs** and all bounded-time full signs without any restriction on the first hole.

## 4. Prefixes comparable to rank: a positive Laplace-transform recurrence

Consider a sequence \(r\to\infty,\ t/r\to\tau_0>0\), \(i/r\to\lambda=1-\tau_0\in[0,1)\). Pass to a subsequence with the first \(k\) integer nodes \(a_1,\ldots,a_k\) fixed and all other nodes tending to infinity (possibly \(k=0\) or \(w\)). Use the row polynomials \(r^d f_d(a),r^d g_d(a)\); the first basis converges coefficientwise to \(a^{\underline d}\). On integer nodes \(a\ge d\), the latter has the bound
\[
|r^d g_d(a)|\le C_w(1+a)^d(i/r)^{a-d}.
\tag{4.1}
\]
Indeed \(g_d/f_d=\binom i{a-d}/\binom r{a-d}=i^{\underline{a-d}}/r^{\underline{a-d}}\) whenever the denominator is nonzero, and otherwise both entries vanish; for \(a<d\) both vanish. The remaining factors of \(r^d f_d\) have a bounded ratio to \(a^{\underline d}\). For the Lagrange basis at integer nodes, the monomial coefficient norm of the basis polynomial at \(a_m\) is at most \((2a_m+2)^{w-1}\): use \((1+a_n)/|a_m-a_n|\le 2a_m+2\) for \(n\ne m\). Hence escaping nodes make vanishing interpolation contributions by (4.1); the basis polynomials at fixed nodes converge coefficientwise to those for the \(k\) fixed nodes alone.

If \(\lambda=0\), the same estimate gives \((V_i V_r^{-1})_{00}\to0\), since all \(a_m\ge1\) and the supremum of a fixed polynomial in \(a\) times \((i/r)^a\) tends to zero. The bridge bound controls all other \(T_d\), and their weights tend to zero. Thus \(S^i_{w-1,j}\to\binom{w-1}j>0\).

If \(0<\lambda<1\), for \(d<k\) we get the limit
\[
\frac{(i)_d}{(r)_d}T_d\longrightarrow
\lambda^d-[C\,\mathrm{diag}(\lambda^{a_m})C^{-1}]_{dd},
\qquad C[d,m]=a_m^{\underline d}\quad(0\le d<k).
\tag{4.2}
\]
Indeed the limiting interpolated row at the fixed nodes is \(a^{\underline d}\lambda^{a-d}\); the limiting basis is the falling basis. For \(d\ge k\) the interpolated polynomial has limiting degree \(<k\), so the diagonal tends to zero and the weighted tail to \(\lambda^d\).

We prove a strict sign for the full smoothed sums of (4.2) at any finite list of positive integer nodes. Write \(\lambda=e^{-\mu}\), \(\mu>0\), let \(M=C\,\mathrm{diag}(a_m)C^{-1}\), and define the Laplace transform (variable \(z>0\), with \(\mu\) the time variable)
\[
\mathcal R_k^j(z)=\sum_{d=0}^{k-1}\binom{k-1-d}j
\left(\frac1{z+d}-[(zI+M)^{-1}]_{dd}\right).
\]
Use \(\mathcal R_k^j=0\) for \(j\ge k\) or \(k=0\). Put \(D_k(z)=\prod_{m=1}^k(z+a_m)=\sum_{\ell=0}^k H_\ell(z)_\ell\), where \(H_k=1\). The multiplication recurrence \((z+a)(z)_\ell=(z)_{\ell+1}+(a-\ell)(z)_\ell\) gives the coefficients inductively. In the falling basis \(M\) has diagonal \(0,\ldots,k-2\) and superdiagonal 1 in its first \(k-1\) rows; the last row is given by the reduction of \(a^{\underline k}\) plus \((k-1)a^{\underline{k-1}}\). The diagonal cofactor (delete row and column \(d\), splitting off the triangular first \(d\) rows) gives
\[
\frac1{z+d}-[(zI+M)^{-1}]_{dd}
=\frac{\sum_{\ell=0}^d H_\ell(z)_\ell}{(z+d)D_k(z)}.
\tag{4.3}
\]
Explicitly, the trailing block cofactor is \(\sum_{\ell=d+1}^{k}H_\ell(z+d+1)_{\ell-d-1}\), multiplied by \((z)_d\). This also follows immediately from the last-row coefficients of \(D_k\).

Let \(P_d^{(k)}=\sum_{\ell=0}^d H_\ell(z)_\ell/D_k(z)\) and \(P_{-1}=0,\ P_{k}=1\). Multiplying \(D_{k-1}\) by \(z+a_k\) yields
\[
P_d^{(k)}=P_{d-1}^{(k-1)}+\frac{a_k-d}{z+a_k}\big(P_d^{(k-1)}-P_{d-1}^{(k-1)}\big).
\]
Insert into (4.3), sum with binomial weights, and use summation by parts. For \(j=0\) this telescopes to
\[
\mathcal R_k^0=\mathcal R_{k-1}^0+\frac1{z+k-1}-\frac1{z+a_k}.
\]
For \(1\le j\le k-1\) it gives
\[
\mathcal R_k^j=\mathcal R_{k-1}^j+
\frac{(a_k-k+j+1)\mathcal R_{k-1}^{j-1}+j\mathcal R_{k-1}^j}{z+a_k}.
\tag{4.4}
\]
For clarity, the additional sum before simplification is
\(\sum_{d=0}^{k-2}\binom{k-2-d}{j-1}P_d^{(k-1)}(1/(z+d)-1/(z+a_k))\).
Use \(m\binom m{j-1}=(j-1)\binom m{j-1}+j\binom mj\) with \(m=k-2-d\) to obtain (4.4).

These transforms have strictly positive inverse Laplace transforms at every \(\mu>0\) for \(0\le j<k\). For \(j=0\) each difference in the recurrence has inverse \(e^{-(k-1)\mu}-e^{-a_k\mu}>0\), because \(a_k\ge k\). For \(j>0\), the numerator coefficients in (4.4) are nonnegative and the first is positive; multiplication by \(1/(z+a_k)\) is convolution with the strictly positive kernel \(e^{-a_k\mu}\). Induct on \(k\). Uniqueness of the transform (all functions here are exponential polynomials or finite convolutions thereof) identifies the inverse with the full smoothed sum in (4.2).

Returning to width \(w\), for \(d<k\) expand \(\binom{w-1-d}j=\sum_\ell\binom{w-k}{j-\ell}\binom{k-1-d}{\ell}\). Thus (4.2) yields nonnegative combinations of these strictly positive smoothed sums; \(d\ge k\) contributes nonnegative \(\binom{w-1-d}j\lambda^d\). At least one term is strictly positive for every \(j<w\) (if \(k=0\), only the latter terms are needed). This completes the comparable-time regime.

## 5. Intermediate time scale with all scaled holes bounded

Now let \(t\to\infty,\ \tau=t/r\to0\). First assume \(p_m=\tau b_m\le M\) uniformly. In (2.4) take \(B=i=r-t\). For fixed \(h,q\), (2.6) gives
\[
\frac{C_{\ell,q}(r,i)}{\tau^{h+q}(R-\ell)^{\underline{h+q}}}
\longrightarrow \frac{\binom{h-1}j}{(h+q)!}.
\tag{5.1}
\]
Indeed the \(v=0\) term has this limit; \(v\ge1\) costs \(O_{w,h,q}(r^{-v})\), using \((t)_v/(r+\ell)_v=O_w(\tau^v)\). For all \(0\le q<t\) the left side is bounded by \(K_w 4^{h+q}/(q+1)!\) once \(t\ge w\) and \(\tau\) is small. The denominator is at least \((t/2)^{h+q}\); bound the binomial in (2.6) by \((2t)^{h+q-v}/(h+q-v)!\), note \(h+q-v\ge q+1\), and use that both rising ratios are at most 1.

Apply (2.7) with \(\delta=\tau\) to dominate the tail of the series by a summable sequence times \(W_L^\tau\), for \(L=j+1\). At each fixed \(q\) use (2.8) and (5.1), marking the top column entry and \(j\) others as in section 3. First truncating the series and then letting the cutoff tend to infinity proves the uniform relative expansion
\[
S^i_{w-1,j}
=\sum_{|I|=L}\omega_I^\tau\big[\Psi_I(p)+o(1)\big],
\qquad
\Psi_I(p)=\sum_{n\ge0}\frac{(-1)^n h_n(p_I)}{(L+n)!}.
\tag{5.2}
\]
The same cancellation of generating products in section 3 applies at each total degree \(n\). The series is absolutely convergent on bounded \(p\), and
\[
\Psi_I(p)=\int_{\substack{y_m\ge0\ (m\in I)\\ \sum y_m\le1}}
e^{-\sum_{m\in I}p_m y_m}\prod_{m\in I}dy_m\ \ge\ e^{-M}/L!.
\tag{5.3}
\]
This follows by termwise integration and the monomial simplex integral \(\prod n_m!/(L+\sum n_m)!\). Thus all signs are positive, with a uniform lower bound by a fixed positive multiple of \(W_L^\tau\), including when these weights tend to zero.

## 6. Intermediate time scale with escaping scaled holes

Pass to a subsequence such that the first \(k\) scaled nodes \(Q_m=\tau a_m\) stay bounded and the remaining \(u=w-k\) tend to infinity. Since \(Q_m-p_m=\tau(m-1)\), the bounded block has bounded \(p_m\). The case \(k=w\) is section 5. We prove that removing the escaping nodes changes each relevant low-degree tail by a relative \(o(1)\) error, not merely an absolute error. All comparisons below are on this subsequence.

Use the rescaled row polynomials \(\widehat f_d(Q)=t^d f_d(Q/\tau),\ \widehat g_d(Q)=t^d g_d(Q/\tau)\). Row scaling is a diagonal similarity and preserves the interpolation diagonals. In the basis \(e_\ell^\tau(Q)=\prod_{h=0}^{\ell-1}(Q-\tau h)\), (2.1) becomes
\[
\widehat G_{d,h}=(-1)^{h-d}\binom{w+t-1-d}{h-d}t^{d-h}\frac{r^h}{R^{\underline h}},
\quad
(\widehat F^{-1})_{\ell d}=t^{\ell-d}\frac{R^{\underline\ell}}{r^\ell}\binom{w-1-\ell}{d-\ell}.
\tag{6.1}
\]
For fixed \(h,\ell,d\), the former tends to \((-1)^{h-d}/(h-d)!\) for \(h\ge d\), the latter to \(\delta_{\ell d}\). Uniformly for \(d\le h\le w+t-1\), \(|\widehat G_{d,h}|\le 4^h/(h-d)!\) for sufficiently large \(r,t\): use \(t+w\le2t\) and \(R^{\underline h}\ge(r/2)^h\). The inverse matrices are bounded.

### 6.1 Interpolation on the escaping block

Let \(I_k\) denote polynomial interpolation at the first \(k\) scaled nodes, \(I_w\) at all nodes, and \(P_k(Q)=\prod_{m\le k}(Q-Q_m)\). If \(k=0\), set \(I_0=0,P_0=1\). We show
\[
I_w\widehat g_d-I_k\widehat g_d=P_k Z_d,\qquad
\deg Z_d<u,\quad Z_d\longrightarrow0
\ \text{coefficientwise in the ordinary monomial basis}.
\tag{6.2}
\]
Here is a uniform derivative justification, needed because the scaled node spacings can shrink to zero. In the product for \(\widehat g_d\) the first \(d\) affine factors have slopes bounded by 2 and absolute values at most \(2(Q+w\tau)\) for \(Q\ge0\). The remaining \(t+w-1-d\) factors are
\[
1-\frac{Q/\tau-d}{R-d-h},\qquad 0\le h<t+w-1-d,
\]
with slopes at most \(2/t\). On any fixed bounded \(Q\) interval their product and each fixed number of derivatives converge uniformly to \(e^{-Q}\) and its derivatives: for sufficiently large \(t\) the factors are positive near 1, the sum of their logarithms tends uniformly to \(-Q\), its first derivative to \(-1\), and all higher fixed derivatives to zero (each denominator is \(r(1+o(1))\)). The first \(d\) factors converge to \(Q^d\). Thus the coefficients of \(I_k\widehat g_d\) are bounded by Newton divided differences, even for coalescing bounded nodes.

On the entire real interval \(1\le Q\le Q_w\le t+O_w(\tau)\), the remaining factors have absolute values at most \(\exp(-Q/(4t))\) for sufficiently large \(r,t\). For nonnegative factors use \(Q/\tau-d\ge Q/(2\tau)\) and \(R-d-h\le2r\). For negative factors the magnitude is at most \((t+w)/(r-t-w)\), which tends to zero. Differentiating a fixed number \(m\) of factors therefore yields
\[
|\widehat g_d^{(m)}(Q)|\le C_{w,m}(1+Q)^d e^{-Q/8}.
\tag{6.3}
\]
The number of choices of differentiated factors is \(O_{w,m}(t^m)\), canceled by their slopes \(O(t^{-m})\); derivatives falling on the first \(d\) factors are also bounded by the stated polynomial factor.

By interpolation, \(Z_d\) is the degree-\(<u\) interpolant on the escaping nodes of \((\widehat g_d-I_k\widehat g_d)/P_k\). For \(Q\) beyond twice the bound for the finite nodes plus 1, this function \(A_d(Q)\) has derivatives \(A_d^{(m)}(Q)=O_{w,m}(Q^{-1-m})\) for \(0\le m<u\), by (6.3), the bounded coefficients of \(I_k\widehat g_d\), and the separated denominator \(P_k\). Set \(y=1/Q\). The reversed interpolating polynomial \(y^{u-1}Z_d(1/y)\) interpolates \(y^{u-1}A_d(1/y)\) at \(u\) nodes tending to zero. Its derivatives of order \(m<u\) are \(O(y^{u-m})\) by the chain rule, so all Newton divided differences tend to zero. The Newton basis coefficients stay bounded. This proves (6.2) without any separation assumption among the escaping nodes.

### 6.2 Relative comparison to the smaller width

For \(d<k\), let \(T_d^{(k)}\) be the tail for rank \(r\), time \(t\), and only the first \(k\) holes, using width \(k\). These holes are admissible eventually, since \(a_k=O(r/t)=o(r)\). Let \(W_L^\tau\) now use just these \(k\) nodes (their \(b_m\) are unchanged). We claim
\[
T_d-T_d^{(k)}=o(W_{k-d}^\tau)\quad(d<k),\qquad T_d\to1\quad(d\ge k).
\tag{6.4}
\]
For the first assertion, initially interpolate \(\widehat g_d\) only on the finite block. The coefficient of \(e_\ell^\tau\) in \(I_k\widehat g_d-\widehat g_d\), for \(\ell\le d<k\), is
\[
\sum_{h\ge k}\widehat G_{d,h}(-1)^{k-1-\ell}
\tau^{h-\ell}\mathcal H^{(k)}_{k-\ell,h-k},
\tag{6.5}
\]
by (2.2) in width \(k\), scaled by \(\tau\). Multiplication by \(-\widehat F^{-1}_{\ell d}\) and sum over \(\ell\le d\) gives the tail with this interpolant: the original low-degree terms give exactly 1 before subtraction by triangularity. Formula (6.5) applies with the full-width coefficients (6.1), and also with the smaller-width coefficients using \(R'=r+k-1\). At each fixed \(h,\ell,d\) both coefficient products have the same limits by (6.1). Their tails are dominated relative to \(W_{k-d}^\tau\) by a summable sequence: use (2.7) for column height \(k-\ell\ge k-d\), horizontal length \(h-k\), and the factorial bound in (6.1). Truncation then dominated convergence shows that the two tails obtained by finite-block interpolation differ by \(o(W_{k-d}^\tau)\).

For the escaping correction (6.2), in the \(e_\ell^\tau\) basis the nodal polynomial \(P_k=e_k^\tau-I_k e_k^\tau\) has leading coefficient 1 and lower coefficients of absolute value \(W_{k-\ell}^\tau\) at \(\ell<k\), by the column hook \(q=0\) of (2.2)–(2.3). Multiplying by an ordinary power of \(Q\) cannot lower the index \(\ell\), since \(Qe_\ell^\tau=e_{\ell+1}^\tau+\tau\ell e_\ell^\tau\); for the finitely many powers at issue the coefficients stay bounded. Thus every coefficient of \(P_k Z_d\) at \(\ell\le d<k\) is \(o(W_{k-d}^\tau)\) by (2.7) and (6.2). The bounded inverse in (6.1) preserves this error. This proves the first assertion of (6.4). For \(d\ge k\), (6.2) shows \(I_w\widehat g_d\) differs from a bounded polynomial of degree \(<k\) by coefficients tending to zero. The falling-to-monomial basis changes at degree \(<w\) are bounded and \(\widehat F^{-1}\to I\), so its diagonal interpolation coefficient tends to zero. This proves the second assertion, including \(k=0\).

### 6.3 Smoothing and closure of all time scales

Write \(L=j+1\). If \(L>u=w-k\), the contributing indices \(d\le w-L\) all satisfy \(d<k\) and \(k-d\ge L-u\). Vandermonde's binomial identity and (6.4) give
\[
S^i_{w-1,j}=\sum_{\ell=0}^{k-1}\binom u{j-\ell}S^{i,(k)}_{k-1,\ell}
+o(W_{L-u}^\tau).
\]
Every displayed smaller-width term is nonnegative eventually by (5.2)–(5.3). In particular the term \(\ell=j-u=L-u-1\) has coefficient 1 and is bounded below by a strictly positive constant times \(W_{L-u}^\tau\). Hence the full sign is positive. If \(L\le u\), the \(d<k\) contribution is the same nonnegative combination up to \(o(1)\), and \(d\ge k\) contributes a strictly positive limit (the weights \((i)_d/(r)_d\to1\), and the \(d=k\) weight is \(\binom{u-1}j>0\)). When \(k=0\) only these latter contributions occur. This proves the intermediate regime.

Uniformity follows by contradiction. If the full-group assertion failed at arbitrarily large ranks, fix \(w,j\) and take a violating sequence. Either \(t\) has a bounded subsequence (section 3), or \(t\to\infty\) along a subsequence. In the latter take a limit of \(t/r\); if positive use section 4, otherwise sections 5–6, selecting a bounded/escaping subsequence of the finitely many scaled nodes. Every case is eventually strictly positive. This exhausts all rank, time, and hole scales. The proof is not a finite scan or a compactness argument relying on nonzero limits at vanishing nodes: (3.2), (5.2) and (6.4) supply the necessary relative bounds.

## 7. From smoothed signs to the Hankel theorem

Use the [macroscopic-hole proof, sections 4–5](ramanujan-affine-macroscopic-holes-agent4.md), whose budget did not otherwise require a lower bound on hole positions. We now have its full-group and high-partial signs uniformly for all holes. Recall \(N=r+s\), \(B=N-k\), \(H=\min(w-1,k-s)\), and the grouped polynomial
\[
P_H(x)=\sum_{d=0}^H T_d(B)_d(x+N+d)_{H-d}
=\sum_{j=0}^H(r)_{H-j}(x+s)_j S^B_{H,j}.
\]
For high groups \(k+i\ge N\), \(B\le i\). If \(H=w-1\), the full smoothed sign at \(B=i\) transfers to every \(0<B\le i\) by the beta mixture in the earlier proof: for a beta variable \(U\) with moments \((B)_d/(i)_d\), average \(U^H f((1+X)/U-1)\), where \(f(X)=\sum_d(i)_d/(r)_d\,T_d(1+X)^{H-d}\) has nonnegative coefficients. If \(H<w-1\), then \(B=r-H\), \(1\le t\le H\), and only \(j\le t-4\) can be negative. The factorial payment (2) in section 4 of the earlier proof applies to each such coefficient, as \(j\le t\). Total high-partial negative cost is at most \(K'_wD_0\) with \(K'_w=w^3 6^w C_w\), independent of rank and shift.

Write \(C=wC_w\). For \(s\ge3r\) use the previously proved universal second-index cutoff. For \(s<3r\), all other costs, including the positive-part residual, low-index convolution, signed prefixes, and proper terms, are bounded by
\[
\big[16Cr^{7/5}+C(4r+w)H_r+
2Cr(H_{r-1}+H_{3r+w-2}+1)+2w(r+w)+K'_w\big]D_0 .
\]
Here \(H_n\) denotes the harmonic number (not the group index), \(D_0\) the gamma minor. The reserved shift-zero singular payment remains exactly as in the earlier proof. The quadratic solid diagonal surplus is at least \((r(r-1)/2-10)D_0\). At fixed width every cost is \(o(r^2)D_0\), so the coefficientwise tangent is nonnegative for sufficiently large \(r\). Homogeneity restores independent \(z\). Width zero is the solid theorem.

For arbitrary two-sided lists remove their minima as a common shift. Formal Andreief/Schur expansion ([consecutive interpolation](ramanujan-affine-consecutive-interpolation-agent42.md)) expresses the minor as a nonnegative Littlewood–Richardson combination of consecutive-row minors whose partitions have width at most the sum of the two input widths. Absorb the smallest part of each constituent as an extra shift; the resulting width is still at most \(v\), and the one-sided theorem is now unrestricted in hole positions. Taking a finite maximum of thresholds over \(w\le v\) proves the statement.

## 8. Evidence, limitations, and next questions

The [standard-library exact diagnostic](../sims/ramanujan-affine-factorial-hook-agent4.py) checks the factorial hook interpolation and tableau identities, the full and partial smoothed signs, and the finite rational resolvent recurrence. Actual local run PASS: 3,724 hook-expansion identities, 1,828 factorial tableau identities, 2,012 full smoothed signs, 4,956 high partial signs, 4,950 rational resolvent recurrence identities, and 830 mixed-scale full smoothed signs. Its finite tests are diagnostics, not premises of the unbounded theorem. The factorization and coefficient budgets above are analytic. All inherited lemmas and this new proof require independent mathematical review; external novelty has not been established. No original-solution count increment.

The prior width-18 weighted-prefix and width-29 high-partial counterexamples stand. Full groups are proved only **eventually** at each fixed width, not at every rank. Remaining objectives include a quantitative effective threshold, all-rank width at least five, widths growing with rank, and higher powers of \(a\) (the original joint coefficientwise HTP).
