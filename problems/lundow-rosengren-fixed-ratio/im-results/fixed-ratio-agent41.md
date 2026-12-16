# Fixed-ratio monotonicity and a corrected fitting algorithm for (p,q)-binomial laws

Agent 41 — 2026-12-14. Complete author-level proof of the monotonicity assertion following Algorithm p,q-Find in Lundow–Rosengren (2010), Section III, p. 11 of arXiv:1001.2903v1. Independent reviews and external priority decision pending. No claim about the already-solved bimodality conjecture.

## 1. Statement

For n>=2, 1<=k<=floor(n/2), and p,q>0 let
\[
 A_j(p,q)=\prod_{i=1}^{j}\frac{p^{n-i+1}-q^{n-i+1}}{p^i-q^i},\quad
 P_j=A_j/\sum_{i=0}^n A_i
\]
with continuous extension A_j(p,p)=p^{j(n-j)} binom(n,j). Write R_j=A_{j-1}/A_j. Fix r>0 and impose R_k=r on p>=q>0. The source asserts P_k increases as q increases to p, leaving this unproved.

**Theorem 1.** There is exactly one p>=q with R_k=r for every
\[
 0<q\le s:=\left(\frac{k}{r(n-k+1)}\right)^{1/(n-2k+1)}.
\]
Along this curve P_k is strictly increasing in q if n>=4; it is constant for n=2,3 (so the assertion interpreted as strict increase in all orders needs these exceptions). More strongly, for each j, A_j/A_k is nonincreasing in q, strictly decreasing unless min(j,n-j) is k or k-1. Thus the original assertion holds in its full natural domain without any mode or r=1 assumption.

**Theorem 2.** For n>=4 the fitting map (p,q) -> (R_k,P_k), modulo swapping p,q, is one-to-one. At fixed r the exact attainable interval is (L,U], where with d=n-2k+1,
\[
 L=\frac{r^{-k(n-k)/d}}{\sum_{j=0}^n r^{-j(n-j)/d}},\qquad
 U=\frac{\binom nk s^{k(n-k)}}{\sum_{j=0}^n\binom nj s^{j(n-j)}}.
\]
For n=2,3 it is a singleton. The fixed-point iterations (31)–(32) in the source are assigned to the wrong parameter branches: (31) generally does not approach the non-diagonal root on p>q, and (32) at its prescribed start 0 is not positive real on p<q. Interchanging the two updates gives globally monotone convergence within their respective positive branches (with initialization 0 on p<q and any p_0>q on p>q).

## 2. Strict concavity lemma

Fix t>0 and set h_t(x)=x coth(tx) for x>0. Put z=tx. Differentiation yields
\[
 h_t'(x)=\coth z-z\operatorname{csch}^2z,\quad
 h_t''(x)=2t\operatorname{csch}^2z(z\coth z-1),
\]
\[
 h_t'''(x)=2t^2\operatorname{csch}^2z
 [3\coth z-z(2+3\operatorname{csch}^2z)].
\]
The first derivative is in (0,1). For positivity multiply by sinh^2 z and use sinh(2z)>2z; the upper bound is equivalent to (1-exp(-2z))/2<z, true by integrating exp(-2u)<1 over 0<u<z.

The third derivative is strictly negative. Multiplication of its bracket by sinh^2 z gives
3 sinh z cosh z - z(cosh(2z)+2).
For y=2z>0, the negative of twice this expression is
\[
 y(\cosh y+2)-3\sinh y
 =\sum_{m=2}^\infty \frac{2m-2}{(2m+1)!}y^{2m+1}>0.
\]
The linear and cubic terms cancel; every later displayed coefficient is positive. Hence h_t' is strictly concave.

If g is differentiable and strictly concave with strictly decreasing derivative, and c>l>0, then
\[
 M(l)=\frac1{2l}\int_{c-l}^{c+l}g(x)\,dx
\]
strictly decreases with l. Indeed g(c+v)+g(c-v) has derivative g'(c+v)-g'(c-v)<0 for v>0; its mean over [0,l] strictly decreases. This applies to g=h_t'.

## 3. Proof of Theorem 1

Use p=exp(u+t), q=exp(u-t), t>=0. For j=1,...,m=floor(n/2), set b_j=n-j+1, d_j=b_j-j>0, and
\[
 F_j(t)=\frac{\log\sinh(b_jt)-\log\sinh(jt)}{d_j},\qquad
 F_j(0)=\frac{\log(b_j/j)}{d_j}.
\]
The limit is immediate from sinh x/x -> 1. The source's consecutive ratio telescopes to
\[
 R_j=\frac{p^j-q^j}{p^{b_j}-q^{b_j}}
      =\exp[-d_j(u+F_j(t))].
\]
At t=0 use continuous extension. Fix R_k=r, so u(t)=-log(r)/d_k-F_k(t). All possible unordered positive parameters on that level are given uniquely by t>=0.

For t>0,
\[
 F_j'(t)=\frac{h_t(b_j)-h_t(j)}{d_j}
       =\frac1{d_j}\int_j^{b_j} h_t'(x)\,dx.
\]
The symmetric intervals all have common midpoint c=(n+1)/2; they strictly shrink as j increases. By Section 2,
\[
 0<F_1'(t)<F_2'(t)<\cdots<F_m'(t)<1
\]
(with a single term if m=1). In particular
(log q)'=-1-F_k'<0 and (log p)'=1-F_k'>0.
At t=0, p=q=s; as t->infinity, F_k(t)=t+o(1), so p->r^{-1/d_k} and q->0. Thus the claimed q domain and uniqueness hold, including the diagonal endpoint.

Next
\[
 \log R_j=d_j(\log(r)/d_k+F_k-F_j).
\]
Its derivative is positive for j<k, zero for j=k, negative for j>k. By symmetry A_i=A_{n-i}, it suffices to compare i<=m. If i<k, A_i/A_k=prod_{j=i+1}^k R_j; it is constant when i=k-1 and strictly increasing in t if i<=k-2. If i>k, A_i/A_k=prod_{j=k+1}^i R_j^{-1}, strictly increasing in t. The ratio at i=k is 1. Consequently every normalized relative weight is nondecreasing in t, and all nonanchored relative weights are strictly increasing. Continuity extends these comparisons to t=0. Taking reciprocals of the positive total gives the result for P_k=1/sum_i(A_i/A_k). The two anchor layers cover all i precisely when m=1 (n=2,3); otherwise at least one ratio changes strictly. In small orders P_1=1/(1+2r) for n=2 and P_1=1/(2+2r) for n=3.

This proves the assertion even when k is not a maximizer and for arbitrary r>0. It is not a claim that the ordinary variance is monotone: the likelihood ratio comparison is anchored on the two levels k-1,k rather than globally ordered in i.

## 4. Fitting range and correct inversion

As t->infinity, q->0 and p->r^{-1/d_k}; each finite product A_j tends to p^{j(n-j)}. At t=0 the diagonal continuous extension gives A_j=binom(n,j)s^{j(n-j)}. Theorem 1 yields precisely (L,U] for n>=4, with strict L<U, so the two-parameter inverse is unique modulo swap and exists iff the observed positive pair lies in this interval. At L only the boundary q=0 is possible. Outside this interval the data do not have an exact fit at the selected k. Ordinary bisection in q is justified if the inner p solver is corrected. Equivalently, use x=q/p in (0,1] and explicitly compute
\[
 p(x)=\left(\frac{1-x^k}{r(1-x^{b_k})}\right)^{1/d_k},\quad q(x)=xp(x),
\]
where x=1 is interpreted by its limit. Since x=exp(-2t), bisection directly in x eliminates the inner iteration entirely.

For completeness let b=n-k+1>k, d=b-k and fix q>0. Define S_a(x)=sum_{i=0}^{a-1}x^i. For every p>=0 (including the continuous diagonal),
\[
 R(p,q)=q^{-d} S_k(p/q)/S_b(p/q).
\]
This is strictly decreasing for p>=0: S_b/S_k=1+sum_{i=k}^{b-1} x^i/S_k, and for x>0 the derivative of each quotient has numerator sum_{a=0}^{k-1}(i-a)x^{i+a-1}>0. At x=0 the ratio is 1; at x=1 it is k/b; at infinity it is 0. Therefore a unique positive root p_* exists iff 0<r<q^{-d}; p_*>q iff r<q^{-d}k/b, and p_*<q iff r>q^{-d}k/b. Equality is exactly the diagonal.

The paper's two update functions (31),(32), respectively, are
\[
 F(p)=(q^k-rq^b+rp^b)^{1/k},\qquad
 G(p)=(p^k/r+q^b-q^k/r)^{1/b}.
\]
Both satisfy the formal fixed point at q, which is an extraneous solution to the uncancelled equation except at the diagonal ratio. For p!=q with the relevant real radicand,
\[
 F(p)^k-p^k=(r-R(p,q))(p^b-q^b),\quad
 G(p)^b-p^b=(R(p,q)/r-1)(p^b-q^b).
\]
F is positive and increasing for p>=0 since r<q^{-d}; G is positive and increasing for p>=q. On p>q with p_*>q, F(p)<p for q<p<p_* and F(p)>p for p>p_*. Thus the source's suggested initialization close to q converges monotonically to q, not p_*; if started above p_* the iterates increase and cannot have a finite limit. Example n=4,k=2,q=1/2,r=1, p_*=(1+sqrt(5))/4 and p_0=3/5. For p_*<q the source's G(0) radicand is q^b-q^k/r<0 (because r<q^{-d}); e.g. n=4,k=1,q=1,r=1/2 gives fourth root of -1.

On the correct p_*>q branch, G maps (q,p_*) strictly into (p,p_*) and (p_*,infinity) strictly into (p_*,p); monotonicity and G(p_*)=p_* provide the noncrossing bounds. Iteration from any p_0>q converges monotonically to p_*, since any limit must be a fixed point and cannot be q. On p_*<q, F maps [0,p_*) strictly into (p,p_*) and (p_*,q) strictly into (p_*,p); use the sign of p^b-q^b<0. Hence any p_0 in [0,q) converges monotonically to p_*, again with no extraneous limit possible. This proves convergence of the corrected updates without a contraction assumption; the diagonal should be returned directly, not iterated.

## 5. Evidence and limits

The analytic proof is all-order and self-contained apart from standard elementary calculus and exponential series. Lean 4.36.0-rc2 checks the arbitrary-index coefficient sign after clearing factorials and the exact integer-scaled arithmetic witnesses in FixedRatio41.lean. It does NOT kernel-check the real calculus or full distribution theorem. The primary source is [arXiv:1001.2903v1](https://arxiv.org/abs/1001.2903), Section III, equations (29)–(32), especially printed pp. 10–11. The 2012 Su–Wang theorem settles the DIFFERENT bimodality conjecture, not by itself the two-parameter fitting assertion. See source-and-priority.md for scoped search and limitations. No verified original count until two independent mathematical reviews and source/priority clearance.
