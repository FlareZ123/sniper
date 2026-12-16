# Dowling geometry inverse-Z polynomials: strict log-concavity at every rank and group order

**Agent 78, 2026-12-13/14. Author-level proof; independent mathematical review and definitive priority pending.** This closes the former fixed-order gap in the Dowling subclass of Gao–Ruan–Xie Conjecture 1.5 ([arXiv:2507.01332v1](https://arxiv.org/html/2507.01332v1), JCTA 224 (2026), 106220). It does not settle the all-matroid conjecture or equivariant Dowling inequalities. The proof is infinite-rank and does not rely on a finite cutoff.

## Theorem

Let \(D_{n,h}(t)\) be the normalized inverse Z-polynomial of the rank \(n\) Dowling geometry of a finite group of order \(h\ge1\). Put \(c_s(j)=(s/2)^{\min(j,s-j)}/\min(j,s-j)!\) for \(0\le j\le s\), zero otherwise, and \(c_s(t)=\sum_j c_s(j)t^j\) for \(s\ge1\). Set \(c_0(t)=1\). Then
\[
D_{n,h}(t)=\sum_{\pi\in\Pi_n}h^{n-|\pi|}\prod_{B\in\pi} (|B|-1)!\,c_{|B|}(t).
\tag{1}
\]
The right side extends to all real \(h\ge1\). For all such \(h\), the coefficients \(d_i=[t^i]D_{n,h}\) are positive, symmetric, and strictly log-concave at every interior index. In fact for \(1\le i\le\lfloor n/2\rfloor\),
\[
0\le \frac{2i d_i-n d_{i-1}}{d_{i-1}}
\le (1+1/n)^{i-1}<2.
\tag{2}
\]
Writing \(\Delta f(j)=f(j)-f(j-1)\) with coefficients outside the support zero, the following stronger refinement bounds also hold on the lower half:
\[
c_n(j)\le d_j/d_0\le c_{n+1}(j),\qquad
\Delta c_n(j)\le (d_j-d_{j-1})/d_0\le \Delta c_{n+1}(j)
\tag{3}
\]
for \(n\ge1,\ 0\le j\le \lfloor n/2\rfloor\). The previous large-group theorem \(h\ge24H_{n-1}\) and all-order rank-40 computation are thus subsumed, with no numerical restrictions.

## 1. Derivation of the partition formula

A flat of the Dowling lattice has a zero block of size \(k\) and a partition of the remaining vertices into labelled nonzero blocks. A nonzero block of size \(s\) has \(h^{s-1}\) labellings modulo a common multiplier. A flat with \(b\) nonzero blocks has rank \(n-b\); its lower interval is the product of the rank-\(k\) Dowling lattice of its zero block and the ordinary partition lattices on the nonzero blocks (standard Dowling interval description, Dowling 1973; Oxley, *Matroid Theory*, section 6.10). Write \(B_s\) for the normalized inverse Z-polynomial of the complete-graph graphic matroid on \(s\) vertices, of rank \(s-1\). By the [truncation identity](equivariant-truncation-coalescence-agent78.md), the lower-half coefficients of \(\sum_F(-1)^{\mathrm{rk}M-\mathrm{rk}F}Y_{M|F}(t)\) vanish in every positive rank (including the top flat in the sum). This follows from inverse-KL strict degree and palindromicity. Apply the identity to the Dowling flat description and use multiplicativity. For \(D_h(z,t)=\sum_{n\ge0}D_{n,h}(t)z^n/n!\) the labelled-set exponential formula gives
\[
D_h(z,t)\exp\left(-\sum_{s\ge1}h^{s-1}B_s(t)z^s/s!\right)
=1+\text{terms }z^nt^j\text{ with }2j>n.
\]
Taking formal logarithms preserves the positive relative-degree support. Every rank-\(s\) coefficient of \(\log D_h\) is symmetric in degree \(s\), because the ranks of multiplied symmetric factors add. The [braid formula](braid-strong-equivariant-agent78.md) says \([t^j]B_s=(s-1)!(s/2)^u/u!\), where \(u=\min(j,s-1-j)\). At the even-\(s\) midpoint the two last lower Poisson terms agree, so the symmetric degree-\(s\) extension of \(B_s\)'s lower half is exactly \((s-1)!c_s(t)\). Therefore
\[
\log D_h(z,t)=\sum_{s\ge1}h^{s-1}(s-1)!c_s(t)z^s/s!,
\]
which is (1). In particular \(D_{0,h}=1\), and the recurrence by the block of vertex 1 is
\[
D_{n,h}=\sum_{s=1}^n\binom{n-1}{s-1}h^{s-1}(s-1)!c_sD_{n-s,h}.
\]
The argument below proves the entire coefficient theorem directly from (1), including an independent derivation of the \(h=1\) formula.

## 2. A local derivative identity and refinement order

Call a polynomial of degree at most \(s\) symmetric unimodal in degree \(s\) if its coefficients are symmetric under \(j\mapsto s-j\), nonnegative, and nondecreasing through \(\lfloor s/2\rfloor\). Such polynomials are nonnegative sums of centered interval polynomials \(t^a(1+t+\cdots+t^{s-2a})\). Their products are symmetric unimodal in the sum of degrees, since the convolution of two interval coefficient strings is symmetric trapezoidal.

Define \(L_s=2c_s'-s c_s=(1-t)P_s\). Symmetry gives \(L_s(1)=0\), and the Poisson formula makes all coefficients of \(L_s\) below \(\lfloor s/2\rfloor\) zero. For \(\lfloor s/2\rfloor\le j\le s-1\), set \(r=s-j-1\). Summing the coefficients in the tail of \(L_s\) and reflecting indices gives
\[
[t^j]P_s=s c_s(r)+\sum_{\ell=0}^{r-1}(2\ell-s)c_s(\ell)
=s\big(c_s(r)-c_s(r-1)\big).
\tag{4}
\]
The last step telescopes using \(2\ell c_s(\ell)=s c_s(\ell-1)\) on the lower half (also valid at \(\ell=0\) with \(c_s(-1)=0\)). The other coefficients are zero. Thus \(P_s\) has nonnegative coefficients and support in degrees \(\ge\lfloor s/2\rfloor\).

For any product \(f(t)=\prod_B c_{|B|}(t)\) of total degree \(n\), the product rule and (4) show
\[
2i f_i-n f_{i-1}\ge0\qquad(1\le i\le\lfloor n/2\rfloor).
\tag{5}
\]
Indeed each summand in \(2f'-nf\) has the form \((1-t)P_s g\) for a symmetric unimodal product \(g\) of total degree \(n-s\). At \(t^{i-1}\), a contributing coefficient of \(P_s\) at \(j\ge\lfloor s/2\rfloor\) multiplies \(\Delta g(i-1-j)\), nonnegative since \(2(i-1-j)\le n-s\). This proves (5) and the lower bound of (2).

The key strengthened consequence is that \(c_a c_b-c_{a+b}\) is symmetric unimodal in degree \(a+b\). Its constant term is zero; subtract the exact lower-half identity \(2i c_{a+b}(i)=(a+b)c_{a+b}(i-1)\) from (5). The successive coefficients of the difference obey \(2i e_i\ge(a+b)e_{i-1}\), hence \(e_i\ge e_{i-1}\ge0\) on the lower half. Multiplication by other symmetric unimodal factors preserves this property. Thus for any refinement of a set partition, its normalized product minus the coarser normalized product is symmetric unimodal in degree \(n\). This controls first differences as well as coefficients.

The constant term in (1) is \(d_0(n,h)=h^n(\theta)_n\), where \(\theta=1/h\), \((\theta)_n=\theta(\theta+1)\cdots(\theta+n-1)\), and \((\theta)_0=1\). This follows by the permutation cycle count (inserting a vertex creates a singleton or occupies one of the existing \(n-1\) cyclic insertion positions). The normalized polynomial \(D_{n,h}/d_0(n,h)\) is the expectation of the normalized product over the Ewens partition law of parameter \(\theta\): the weight of \(\pi\) is \(\theta^{|\pi|}\prod_B(|B|-1)!/(\theta)_n\).

For completeness, construct this partition by letting vertex \(j>1\) choose a singleton root with probability \(\theta/(\theta+j-1)\), and otherwise attach to a uniformly chosen earlier vertex. The conditional probability of adding to a given block of size \(s\) is \(s/(\theta+j-1)\); inducting on \(j\) gives the displayed partition law. Use the same independent uniform root variables and the same earlier-vertex parent choices for \(\theta\le1\) and for \(1\). The root indicators for \(\theta\) form a subset of those for \(1\); the components of the common parent forest after deletion of the corresponding root edges are therefore coarser. Refinement dominance shows that both \(D_{n,1}/d_0(n,1)-D_{n,h}/d_0(n,h)\) and \(D_{n,h}/d_0(n,h)-c_n\) are symmetric unimodal in degree \(n\). Section 3 independently proves that the lower-half coefficients of \(D_{n,1}/d_0(n,1)\) are \(c_{n+1}(j)\). Taking coefficients and first differences yields (3).

## 3. The Abel kernel: exact derivative decomposition

In the block sum (1), distinguish the block on which the derivative acts. By (4), for \(1\le i\le\lfloor n/2\rfloor\),
\[
E_{n,i}:=2i d_i-n d_{i-1}
=\sum_{s=1}^{n}\binom ns h^{s-1}s!
\sum_{r=0}^{\lfloor(s-1)/2\rfloor}
\Delta c_s(r)\,\Delta d_{n-s}(i-s+r).
\tag{6}
\]
Here \(d_m(k)=[t^k]D_{m,h}\), and negative indices are zero. Every nonzero term has \(m=n-s\ge1,\ k=i-s+r\ge0,\ 2k\le m-1\) (use \(2r\le s-1,\ 2i\le n\)). In particular every first difference used is on the lower half.

Let \(N=n+1\), \(\delta=N-2i\ge1\), and define \(U(z)\) as the unique formal power series with zero constant term satisfying \(U=z\exp(U^2/2)\). Lagrange inversion gives, for integer \(a\ge1,\ s=a+2r,\ r\ge0\),
\[
[z^s]U(z)^a=\frac{a}{s}\frac{(s/2)^r}{r!}=\Delta c_s(r)
\tag{7}
\]
(the first equality uses the ordinary Lagrange coefficient theorem; all other coefficients vanish). In (6) put \(a=s-2r\), \(b=N-s-2k\); then \(b=a+\delta\). Conversely \(a\ge1,\ r,k\ge0,\ r+k=i-a\) gives precisely the allowed terms of (6), so none are missing or duplicated. Define
\[
F_\delta(x,y)=\sum_{a\ge1} U(x)^a U(y)^{a+\delta}
=U(y)^\delta F_0(x,y),\quad F_0(x,y)=\frac{U(x)U(y)}{1-U(x)U(y)}.
\tag{8}
\]
The coefficient \(w_s=[x^s y^{N-s}]F_\delta\) is the corresponding inner sum in (6) with \(\Delta d_m(k)\) replaced by \(\Delta c_{m+1}(k)\).

Their sum is exact:
\[
\sum_s w_s=[z^N]\frac{U(z)^{\delta+2}}{1-U(z)^2}
=[z^N]\frac{z}{\delta+2}(U(z)^{\delta+2})'
=\frac{(N/2)^{i-1}}{(i-1)!}=c_N(i-1).
\tag{9}
\]
The derivative identity follows from differentiating \(U=z\exp(U^2/2)\); the last equality is (7). For \(h=1\), \(d_0(n,1)=n!\). Induct on \(n\), then on \(i\) within its lower half, starting at \(i=0\). For smaller ranks the induction gives \(\Delta d_m(k)=m!\Delta c_{m+1}(k)\). Thus (6) is \(E_{n,i}=n!\sum_s w_s=n!c_N(i-1)=d_{i-1}\). It follows that \(2i d_i=(n+1)d_{i-1}\). This proves the \(h=1\) lower-half formula and completes the proof of (3) without assuming the braid formula a second time.

## 4. Convex-order domination of the two-variable Abel kernel

This is the crucial new inequality. Define \(J(u)=\int_0^u \exp(v^2/2)\,dv\) by formal termwise integration and \(G(z)=J(U(z))\). Since \(z^2 G'(z)=U(z)^2/(1-U(z)^2)=F_0(z,z)\), write \(F_0(z,z)=\sum_{M\ge2} A_M z^M\). The series
\[
H(x,y)=xy\,\frac{G(x)-G(y)}{x-y}
\]
has homogeneous degree-\(M\) coefficients \(A_M/(M-1)\) at each \(x^s y^{M-s}\), \(1\le s\le M-1\), zero elsewhere. We claim the formal series
\[
\frac{H-F_0}{(x-y)^2}
\tag{10}
\]
is coefficientwise nonnegative and is divisible by \(xy\).

Here are explicit positive factors proving the claim. Put \(u=U(x), v=U(y)\), \(S=(u^2+v^2)/2\), and \(T_j(u,v)=\sum_{k=0}^j u^{j-k}v^k\). Then \(x=u e^{-u^2/2}\), \(y=v e^{-v^2/2}\). Define
\[
A=\frac{u e^{-u^2/2}-v e^{-v^2/2}}{u-v},\quad
B=\frac{J(u)-J(v)}{u-v}
=\sum_{k\ge0}\frac{T_{2k}}{2^k k!(2k+1)}.
\]
We have \(A e^S=1-uv\sum_{k\ge1} T_{2k-2}/(2^k k!)\); therefore \(1/A\) is coefficientwise nonnegative (expand the inverse of \(1-\)a positive series of positive degree). Using \(F_0=xy e^S/(1-uv)\), compute
\[
\frac{H-F_0}{xy}=\frac{(1-uv)B-Ae^S}{A(1-uv)}.
\]
Its numerator is
\[
\sum_{k\ge1}\frac{1}{2^k k!}\left(\frac{T_{2k}}{2k+1}-\frac{uv T_{2k-2}}{2k-1}\right).
\]
For \(M=2k\ge2\), the exact finite identity
\[
\frac{T_M/(M+1)-uv T_{M-2}/(M-1)}{(u-v)^2}
=\sum_{j=0}^{M-2}\frac{(j+1)(M-1-j)}{(M+1)(M-1)}u^{M-2-j}v^j
\tag{11}
\]
follows by second differences of the quadratic numerator coefficients. Each term is nonnegative. The other factors \(1/A,1/(1-uv)\) are positive series, as are \(U(x),U(y)\) and \((U(x)-U(y))/(x-y)\) by (7). Substitution into the preceding expressions proves (10), including its \(xy\) factor. No analytic convergence or asymptotic estimate is used.

For \(\delta\ge1\), multiply (10) by \(U(y)^\delta\) and put \(H_\delta=U(y)^\delta H\). Thus \(H_\delta-F_\delta=(x-y)^2 K_\delta\), where \(K_\delta\) is nonnegative coefficientwise and has a factor \(xy^{\delta+1}\). For a real function \(g(s)\) with nonnegative discrete second differences on the relevant integer range, the degree-\(N\) weighted sums satisfy
\[
\sum_s g(s)[x^s y^{N-s}] F_\delta
\le \sum_s g(s)[x^s y^{N-s}] H_\delta .
\tag{12}
\]
Indeed each coefficient of \(K_\delta\) at \(x^q y^{N-2-q}\) multiplies \(g(q+2)-2g(q+1)+g(q)\). The totals agree by setting \(x=y=z\); both degree-\(N\) supports are in \(1\le s\le N-\delta-1\).

## 5. Exact weighting and the uniform ratio bound

Let \(1\le h<\infty\), \(\theta=1/h\), and \(m=n-s\). On dividing (6) by \(d_0(n,h)\) and using the first-difference bound (3) on the smaller-rank polynomial, we obtain
\[
\frac{E_{n,i}}{d_0(n,h)}\le \sum_s w_s R_{n,m}(\theta),\qquad
R_{n,m}(\theta)=\theta\frac{n!}{m!}\frac{(\theta)_m}{(\theta)_n}.
\tag{13}
\]
Indeed \(\binom ns s! h^{s-1}d_0(m,h)/d_0(n,h)=R_{n,m}\). For \(0<\theta\le1\) the function \(g(s)=R_{n,n-s}\) on \(1\le s\le n\) is increasing and convex in the discrete sense: for \(m\ge1\),
\[
R_{n,m-1}/R_{n,m}=m/(m-1+\theta),\quad
R_{n,m-1}-R_{n,m}=R_{n,m}(1-\theta)/(m-1+\theta).
\]
Both \(R_{n,m}\) and the reciprocal of the denominator are nondecreasing as \(m\) falls. Also its exact mean over \(s=1,\ldots,n\) is one, by the elementary rising-factorial sum
\[
\sum_{m=0}^{n-1}(\theta)_m/m!=\frac{(\theta)_n}{\theta(n-1)!}.
\tag{14}
\]
This identity follows by telescoping, or induction.

Apply (12) with this \(g\). The support restriction ensures all arguments of \(g\) belong to \(1,\ldots,n\). For each monomial \(y^b\) of \(U(y)^\delta\) contributing to the degree \(N=n+1\) part of \(H_\delta\), we have \(b\ge\delta\ge1\) and \(N-b\ge2\). That part of \(H_\delta\) places equal mass at each \(s=1,\ldots,N-b-1=n-b\). The mean of an increasing function on an initial segment is at most its mean on \(1,\ldots,n\), here one. All mixture weights are nonnegative. By (9), (12) and (14),
\[
\sum_s w_s R_{n,n-s}\le \sum_s [x^s y^{N-s}]H_\delta
=\sum_s w_s=c_N(i-1).
\]
Finally \(d_{i-1}/d_0\ge c_n(i-1)\) by (3). Dividing gives (2) exactly. Since \(i-1<n/2\), \((1+1/n)^{i-1}\le e^{1/2}<2\). This applies to every real \(h\ge1\) simultaneously.

## 6. Strict log-concavity and scope

Positive coefficients and symmetry follow directly from (1). For \(i+1\le\lfloor n/2\rfloor\), (2) gives
\[
d_{i+1}/d_i<(n+2)/(2(i+1))\le n/(2i)\le d_i/d_{i-1},
\]
so the noncentral lower-half comparisons are strict. For odd \(n=2m+1\ge3\), the lower ratio at \(m\) is at least \(n/(2m)>1\), hence \(d_m=d_{m+1}>d_{m-1}=d_{m+2}\). For even \(n=2m\ge2\), every term of (1) is symmetric unimodal and the all-singleton term \((1+t)^n\) is strictly increasing up to the middle. Thus \(d_m>d_{m-1}=d_{m+1}\). Symmetry proves the remaining inequalities; rank zero/one have none.

The prior [integer polynomial checker](../sims/dowling_inverse_z.py) verified all 21,340 monomial determinant coefficients through rank 40 and independently reconstructed 16 represented Dowling lattices. The new [exact Abel checker](../sims/dowling_abel_check_agent78.py) directly reconstructs the Abel coefficients rather than the positive-series factorization, double-integrates the coefficient differences to test (10)/(12), verifies the rising-factorial weights and actual partition recurrence at rational and integer parameters. The local run at N=50 passed 625 merge pairs, 50 Abel degrees, 3,125 weighted comparisons and 7,350 strict LC comparisons. These are regressions, not the proof. The stronger sharp bound \(2i d_i\le(n+1)d_{i-1}\) for all \(h\ge1\) is now proved in the [closed generating-function companion](dowling-closed-form-agent78.md), with coefficientwise positivity of the upper gap after division by h-1. The [switching theorem](dowling-switching-equivariant-agent78.md) proves strong equivariant LC on G^n; full semidirect-group positivity remains open. Scoped public search on 2026-12-14 for "inverse Z-polynomial" with "Dowling" and log-concavity found the original Gao–Ruan–Xie paper but no corresponding all-rank Dowling inverse-Z theorem. This is provisional novelty, not a definitive priority decision. No complete-original result count changes.
