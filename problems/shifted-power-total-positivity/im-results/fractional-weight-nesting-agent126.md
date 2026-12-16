# Uniform strict fractional-weight nesting and the unique first collision

Agent 126, 2026-12-13. Author-level companion to the weighted shifted-power problem, with independent review requested. This is a new bounded-weight uniform result, not a second original-problem count.

For the literal source operator \(\mathcal L_a(x^{\underline j}/(a)_j)=x^j\), write \(c_n(a)\) for the admissible negative-shift endpoint of \((x-c)^n\), \(n\ge2\) even. The exact interval and strict interior properties are proved in [A39](weighted-endpoint-limit-agent39.md). [A81](weight-asymptotics-agent81.md) proved strict weight nesting for integer increases and for fixed degree near weight zero and infinity, but not arbitrary fractional increases.

**Theorem.** For every finite \(M>0\) there exists \(N(M)\) such that, for every even \(n\ge N(M)\) and every \(0<a\le M\), the boundary polynomial
\[
B_{n,a,c_n(a)}(u)=\mathcal L_a((x-c_n(a))^n)(-u)
\]
has a unique double root, which is its smallest positive root, and all other roots are simple in \((0,1)\). Consequently \(c_n(a)\) is real analytic locally at every \(a\in(0,M]\) and
\[
c_n'(a)>0\qquad (0<a\le M).
\]
In particular every positive fractional weight increase inside this entire bounded interval strictly enlarges the admissible shift interval. This remains uniform for weights tending to zero superexponentially with degree. The unresolved regime is a uniform all-degree, all-weight proof; the theorem does not assert an effective value of \(N(M)\).

## 1. Uniform endpoint scale and root disks

We use [A81's joint-weight theorem](uniform-joint-weight-limit-agent81.md), including its uniform contour lemma. Put \(c=c_n(a)\), \(r_-=c(2-c)/(1-c)^2\), \(\kappa_a=a/(2(a+1))\), \(c_*=1-1/\sqrt2\). For all sufficiently large even \(n\), uniformly for \(0<a\le M\),
\[
0<c<c_*<3/10,\qquad
1<r_-^n/\kappa_a<1/(1-(3/4)^n).
\tag{1}
\]
In particular \(r_-^n/a\le1\) for large \(n\).

Let \(s\) denote a real shift, negative or positive, with \(-3/10\le s\le1/3\), \(s\ne0\). Write \(w_k=(a)_k/k!\),
\[
G_s(q)=\sum_{k\ge0}(-q)^k w_k(k+s)^n,\qquad
A_s=(1+s)/|s|,\quad r_s=|s|(2+s)/(1+s)^2.
\]
The series is defined on \(|q|<1\); by the weighted numerator identity it continues to positive real q, with
\(G_{-c}(q)=q^{-a}G_{a+c}(1/q)\) (n even). The zeros in q correspond bijectively to those of B via \(u=q/(1+q)\). In the coordinate \(v=a A_s^n q\), the normalized analytic series is
\[
\Phi_s(v)=G_s(v/(a A_s^n))/|s|^n
 =1-v+\frac{w_2}{a^2}r_s^n v^2+
       \sum_{k\ge3}(-1)^k \frac{w_k}{a^k}m_k(s)^n v^k,
\]
where \(m_k(s)=(k+s)|s|^{k-1}/(1+s)^k\). As in A81, the ratio
\[
f_k(s)=m_k(s)/r_s^{k-1}=\frac{(k+s)(1+s)^{k-2}}{(2+s)^{k-1}}
\]
satisfies \(f_3<5/6\), \(f_{k+1}/f_k<4/5\) for \(k\ge3\), uniformly on this compact s interval. These also follow immediately by maximizing the rational expressions at \(s=1/3\), and at \(k=3\) for the second. For \(r_s^n/a\le1\) and \(a\le M\), the kth coefficient relative to the quadratic one is
\[
(w_k/w_2)(r_s^n/a)^{k-2}f_k(s)^n.
\]
The weight ratio is bounded by \(\max(1,M)^{k-2}\), so on every fixed v-disk the sum after degree two is \(O_M((5/6)^n)\) times the quadratic coefficient. Also \(v/(a A_s^n)=(v r_s^n/a)[(1+s)/(2+s)]^n\) lies in the series disk there for large n, uniformly. In particular at the negative shift (1) gives
\[
\Phi_{-c}(v)=1-v+v^2/4+o(1)
\]
locally uniformly in v and uniformly in \(0<a\le M\). Rouché on \(|v-2|=1/2\) therefore gives exactly two roots counting multiplicity in this disk, and no boundary root, for all sufficiently large n. At the admissibility endpoint both roots are positive real, because the q-coordinate change is positive and all numerator roots are real negative. Fix one of these roots \(v_0\in(3/2,5/2)\).

For later ordering, whenever \(r_s^n/a\le1\), the q sample corresponding to any \(0<v\le5/2\) is strictly smaller than \(e^{-n/(2+s)}\) for large n, uniformly in the compact s interval. Indeed \(\log((2+s)/(1+s))>1/(2+s)\) with a positive uniform margin there.

## 2. Exact reflected comparison for tiny weights

Suppose \(a\le1/100\). The lower trial endpoint in A81 gives \(a\le c^2\) for all sufficiently large n. For clarity, if \(c\ge1/10\) this is immediate; otherwise \(r_-\le3c\) and the upper estimate \(a<3r_-^n\) from the lower side of (1) gives \(a/c^2\le27(3/10)^{n-2}<1\) for \(n\ge6\). Set \(t=a+c\), so \(c<t\le c+c^2\) and \(t<1/3\). Define
\[
p_-=\frac c{1-c},\quad p_+=\frac t{1+t},\quad
R_p=p_+/p_-,\quad R_k=\frac{(k+t)(1-c)}{(k-c)(1+t)} .
\]
Then \(0<R_p<1\) because \(c(1+t)-t(1-c)=2ct-(t-c)\ge c^2>0\). For every integer \(k\ge2\), \(0<R_k<1\), and
\[
1-R_k=\frac{(k-1)(c+t)}{(k-c)(1+t)}
 \le(k-1)(1-R_2).
\]
The exact coefficient ratio is
\(\lambda_k=m_k(t)/m_k(-c)=R_p^{k-1}R_k\). In particular \(r_t/r_-=\lambda_2<1\). This comparison remains strict even for arbitrarily tiny c, where a fixed absolute error estimate would not suffice.

For \(0\le x,y\le1\), \(1-xy\le(1-x)+(1-y)\) and \(1-x^j\le j(1-x)\). Therefore
\[
1-\lambda_k^n\le n(1-\lambda_k)
 \le 2n(k-1)(1-\lambda_2)
 \le 2n(k-1)(1-\lambda_2^n).
\tag{2}
\]
Write \(D_k=(w_k/a^k)m_k(-c)^n(1-\lambda_k^n)>0\), \(k\ge2\), for the difference between the kth coefficient magnitudes of the two scaled series. For \(k\ge3\), using (1), (2), and \(w_k/w_2\le1\) when \(a\le1/100\),
\[
D_k/D_2\le 2n(k-1)(5/6)^n (4/5)^{n(k-3)}.
\]
Consequently on \(0<v\le5/2\),
\[
\Phi_{-c}(v)-\Phi_t(v)
 =D_2v^2+\sum_{k\ge3}(-1)^k D_k v^k
 \ge D_2v^2\left[1-\sum_{k\ge3}2n(k-1)(5/6)^n(4/5)^{n(k-3)}(5/2)^{k-2}\right]>0
\tag{3}
\]
for all sufficiently large n. The bracket tends to one uniformly, by elementary geometric summation. There is no division by a quantity tending to zero in the estimate other than the exact positive \(D_2\), which cancels out. At \(v_0\) from section 1 this yields \(\Phi_t(v_0)<0\), a strict reflected first-pair sign. Its q value is before the reflected index-two grid point because \(r_t^n/a<r_-^n/a\le1\). The same is true of the two unreflected roots from section 1.

## 3. Uniform interior sign grid at the actual endpoint

For completeness the sign grid of A81 extends from its trial endpoint to the actual endpoint (1). We give the quantitative reasons. Let \(K=\lfloor\sqrt n/3\rfloor\). For the left tail indices \(2\le j\le K\) use \(q_j=e^{-n/(j-c)}\); the unweighted magnitudes \((k-c)^n e^{-nk/(j-c)}\), k>=1, have outward adjacent ratios from k=j bounded by \(e^{-4}\) for large n, from the elementary logarithm estimates of A39/A81. If \(a\le1/100\), then for k>=1 the weight adjacent ratio lies in [1/2,1], so all other k>=1 terms sum in modulus to less than half the central term. The exceptional k=0 term relative to the central term is
\[
 w_j^{-1}\left[\frac{|s|}{j+s}e^{j/(j+s)}\right]^n
 \le (j/a)r_s^n
 \left[\frac{(1+s)^2}{(2+s)(j+s)}e^{j/(j+s)}\right]^n .
\]
Here \(s=-c\), or \(s=t=a+c\) in the reflected right tail. The bracket is bounded by \(e^{6/5}/4<1\) in the former case and \(16e/49<1\) in the latter (A81's elementary bounds). The factor \(r_s^n/a\le1\) follows from (1) and section 2. Thus this exceptional term is uniformly negligible. The sign of \(G_s\) is \((-1)^j\). Use reciprocal reflected samples for the original right indices \(n-K\le j\le n-2\).

For weights \(1/100\le a\le M\) all positive and inverse adjacent weight ratios are bounded by a fixed constant. At indices beyond a fixed threshold both are at most \(\sqrt2\), and for sufficiently large j this yields the bound \(w_k/w_j\le2^{|k-j|}\) for all k, absorbing the finite initial product. The same central-term dominance holds for the left tail; the exceptional k=0 term is bounded by an exponentially decaying bracket times \(100^j\) in the direct formula, uniformly j=O(sqrt n). On the reflected right tail use \(s=a+c\), bounded above by \(M+c_*\) and bounded away from zero. All bases \(k+s\) are positive, so k=0 is not exceptional. The tail dominance applies even at j=0, using only the right neighbors; for finitely many small j the unweighted ratio bound decays exponentially in n, uniformly by compactness. This supplies original right indices \(n-K\le j\le n\).

For middle indices \(K+1\le j\le n-K-1\), use \(q_j=\exp[-\pi\cot((j-c)\pi/(n+a))]\). The uniform contour lemma (5) of A81 applies with \(b=-c\) when the cotangent is nonnegative, otherwise reflect and use \(b=t=a+c\). The phase cosine is exactly \((-1)^j\) (using even n under reflection), and the error bound \(d^2/(2\pi^2(n+a))+o(1)\le5/\pi^2+o(1)<1\) holds uniformly for the middle grid. Its extra entire contribution \(b^n\) is negligible, as required in that lemma: for \(a\ge1/100\) this is immediate with bounded b; for tiny a we have \(c\le r_-/2,\ t\le(13/10)c\), and \(r_-^n/a\le1\), so \(|b|^n/a\le1\). The fixed n-asymptotic Gaussian/factorial estimate in A81 then proves the same strict signs. The grid joins are strictly ordered because \(a(K+O(1))<n\), uniformly for bounded a. This proves the grid at the true endpoint, not merely a nearby trial point.

For \(a\ge1/100\), the strict alternating signs at original indices \(2,\ldots,n\) give \(n-2\) distinct positive q-roots in disjoint intervals after \(q_2\). The two roots from section 1 lie strictly before \(q_2\). The polynomial degree is n, so the \(n-2\) grid roots are simple and exhaust all other roots. For tiny a, the strict alternating signs at \(2,\ldots,n-2\) give \(n-4\) roots. The original reflected sample \(1/q_t(v_0)>q_{n-2}\) has strictly negative sign by (3), and \(G_{-c}(q)>0\) for sufficiently large q by reflection and \(G_t(0)=t^n\). Since n is even, the value at \(q_{n-2}\) is positive, giving two further distinct roots. Again, exactly \(n-2\) simple roots outside the unreflected first-pair disk. At the endpoint at least one multiple root must occur, since all roots are strictly interior and otherwise persist at increased c, contrary to its definition. The only possible multiple root is the two-root disk, hence exactly one double root, the smallest positive u-root. This establishes the uniform collision theorem.

## 4. Differentiation in weight: a first-root sign principle

For a fixed degree and shift, \(B_{n,a,c}(u)=\sum_{j=0}^n b_j(a,c)u^j\) has its a-dependence in each coefficient through the rising-factorial factor \((a)_j\). Thus
\[
\partial_a b_j=b_j\sum_{l=0}^{j-1}(a+l)^{-1}
 = b_j\int_0^1\frac{t^{a-1}(1-t^j)}{1-t}\,dt .
\]
Summing the finite polynomial identity gives the exact weight derivative
\[
\partial_a B_{n,a,c}(u)=
 \int_0^1\frac{t^{a-1}}{1-t}\,[B_{n,a,c}(u)-B_{n,a,c}(tu)]\,dt.
\tag{4}
\]
This holds for all a>0, with integrability at both ends (the difference vanishes linearly at t=1). At the first double root \(u_0\) at the endpoint, \(B(0)=c^n>0\) and \(B(tu_0)>0\) for \(0\le t<1\). Hence \(\partial_a B(u_0)<0\). The root is a strict quadratic local minimum, so \(B_{uu}(u_0)>0\). By the exact critical-value argument of A39 (reconstructed from \(F=(1-u)^aB\), \(F'_n=-a(1-u)^{a-1}R_n\) and interlacing of the R's), \(B_c(u_0)>0\). Indeed the derivative of \(F_n/c^n\) at an odd critical minimum is \(-n D F_{n-1}/c^{n+1}>0\), and the positive factor \(c^n/(1-u)^a\) at the zero transfers the strict sign.

The analytic implicit function theorem applied to \(B=B_u=0\) in (c,u) has nonzero Jacobian \(B_cB_{uu}\). The unique double root and persistence of all other simple roots imply this collision branch is the true local endpoint, using A39's exact interval and closedness. Along it,
\[
c'_n(a)=-B_a(u_0)/B_c(u_0)>0.
\]
This also proves a general independent sufficient principle: whenever the endpoint at any even degree and any positive weight has its only multiple root at the first positive root, strict fractional weight monotonicity follows locally, without an asymptotic approximation. The new uniform collision argument establishes its premise over \(0<a\le M\) for large n. On that connected interval integration (or the mean value theorem) proves global strict fractional nesting.

## 5. Formal support and scope

[WeightMonotone126.lean](../sims/WeightMonotone126.lean) checks five named rational declarations, including the strict reflected ratio comparison for arbitrary rational c,t under \(0<c\le t,\ t-c\le c^2\), the exact cleared higher-ratio identity, product and arbitrary natural power complement inequalities. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms printed. The root and integral arguments are ordinary analytic proof, not end-to-end formalized.

This strengthens A81's uniform joint-weight asymptotics by proving strict fractional nesting, analyticity, and the unique collision location on every bounded positive weight range for sufficiently large even degree. It relies on A81's author-level contour/sign-grid and endpoint estimates, so independent verification of those analytic premises and the new reflected comparison is needed. It does not claim the unweighted/weighted original Conjecture 6.5 anew or solve global intermediate-weight monotonicity in all small degrees. Scoped searches for Euler-Frobenius negative shifts and continuous Pochhammer weight nesting did not locate this result. The separate August source Open Problem 1.9 (weighted product closure) is externally settled by [Cheng–Xin, arXiv:2611.17839](https://arxiv.org/abs/2611.17839), submitted 2026-11-13; no new claim for that problem. The December 2026 weighted Euler-transform literature is relevant prior work for future directions.
