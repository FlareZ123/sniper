# Complete geometric-lobe zero census and parameter phase boundaries for generalized q-Kummer functions

Agent 126, 2026-12-13. Author-level companion theorem; independent review and external-priority assessment pending.

Let \(a>1\), \(c<a\) be real, \(q=1/a\), and define
\[
f_{a,-c}(z)=\sum_{n\ge0}\frac{z^n}{\prod_{j=1}^n(a^j-c)},\qquad F_c(x)=f_{a,-c}(-x).
\]
Thus all Taylor coefficients of \(f\) are positive. The original Nguyen family has \(c=-1\); \(c=0\) is the partial theta family; \(c=1\) is Euler's product. We prove an exact nonreal-zero count across the full parameter range \(c<a\), a monotone sharp LP region for \(c<1\), two exponentially narrow LP windows for \(1<c<a\) as \(a\downarrow1\), and the unique analytic positive-b threshold with its large-b expansion (write \(b=-c\ge0\)). The geometric-lattice leading asymptotic for \(b=1\) was independently obtained by A124; the all-orders complex extension and theta-tail decomposition are in [A126's earlier proof](geometric-zero-asymptotics-agent126.md). This companion develops the global real-zero census rather than repeating that asymptotic.

## 1. Two positive-tail representations

Use \((u;q)_n=\prod_{j=0}^{n-1}(1-uq^j)\), with the usual infinite-product notation, \(D=(q;q)_\infty\), \(P_c=(cq;q)_\infty>0\), \(E(x)=(qx;q)_\infty\). The bilateral theta identity proved in the earlier A126 manuscript specializes, for \(x>|c|\), to
\[
F_c(x)=H_c(x)+(1-c)U_c(x),\qquad
H_c(x)=\frac{T(-x)}{P_c(c/x;q)_\infty},\quad
T(-x)=D E(x)(1/x;q)_\infty,
\]
\[
U_c(x)=tS_c(t),\quad t=1/x,\quad
S_c(t)=\sum_{n\ge0}t^n\prod_{j=1}^n(c-q^j).
\]
This sign convention follows from \(-R_{-c}(-x)=(1-c)tS_c(t)\).

Heine's first transformation ([DLMF 17.6.6](https://dlmf.nist.gov/17.6.E6)) with numerator parameters \(q/c,q\), denominator 0 and argument \(ct\) gives
\[
S_c(t)=\frac{D(qt;q)_\infty}{(ct;q)_\infty} V_c(t),\qquad
V_c(t)=\sum_{n\ge0}\frac{q^n(ct;q)_n}{(q;q)_n(qt;q)_n}.
\tag{1}
\]
For \(c=0\) the formula is the continuous limit; the original terms are polynomials in c, and both series converge uniformly near c=0. All products and terms on the right are positive when \(x>a\) and \(c<a\). For \(c<0\), (1) extends the decomposition from \(x>|c|\) to all \(x>a\) by real-analytic continuation: the right series converges locally uniformly there, all denominator factors nonzero, and both sides are real analytic. Thus \(U_c(x)>0\) throughout \(x>a\), including arbitrarily large positive b.

Another useful identity, valid for every real x, is
\[
F_c(x)=\frac{D}{P_c}\sum_{k\ge0}
       \frac{q^k(c;q)_k}{(q;q)_k} E(q^k x).
\tag{2}
\]
Indeed the q-binomial theorem expands the coefficient ratio
\((q;q)_n/(cq;q)_n=(D/P_c)(cq^{n+1};q)_\infty/(q^{n+1};q)_\infty\)
as \((D/P_c)\sum_k (c;q)_k q^{(n+1)k}/(q;q)_k\).
The resulting sum of Euler series converges absolutely locally uniformly (weights are \(O(q^k)\), and Euler series uniformly absolutely convergent on compact x-domains). Equation (2) also handles x<=a where the theta decomposition was not asserted.

If \(c<1\), all weights in (2) are positive; hence \(F_c(x)>0\) for \(0\le x\le a\), including x=a because the k>=1 summands are positive there. If \(c=1\) the only nonzero weight is k=0 and the zeros are exactly \(a^j\) in the x-variable. If \(1<c<a\), all weights with k>=1 are strictly negative (only the initial factor \(1-c\) is negative). On \(0\le x<a\), divide by \(E(x)>0\): the resulting bracket is
\[
1-\sum_{k\ge1}\gamma_k\prod_{j=1}^k(1-q^j x)^{-1},
\quad \gamma_k=-q^k(c;q)_k/(q;q)_k>0.
\]
At x=0 the bracket is \(P_c/D>0\), and it decreases strictly to \(-\infty\) as x increases to a (already the k=1 term diverges). Derivatives are locally uniform; the first derivative is strictly negative. Thus there is exactly one simple root in (0,a). At x=a, (2) gives \(F_c(a)<0\).

## 2. Exact lobe criterion

For \(x>a,\ c\ne1\), put \(L_c(x)=|H_c(x)|/(|1-c|U_c(x))\). Cancellation in (1) yields the particularly convenient formula
\[
L_c(x)=\frac{(x-1)|E(x)|}{|(c;q)_\infty|V_c(1/x)}.
\tag{3}
\]
On each lobe \((a^k,a^{k+1})\), k>=1, the sign of \(H_c\) is \((-1)^k\). At the lattice endpoints \(F_c\) has sign \(1-c\), never zero. Only lobes of the opposite theta sign can contain roots: odd k for c<1, even k for c>1. We call these the eligible lobes.

**Strict concavity.** On every open lobe the second derivative of \(\log L_c(x)\) with respect to \(s=\log x\) is strictly negative.

* If \(c\le q\), each factor in \((ct;q)_n/(qt;q)_n\) equals \(1+(q-c)q^j t/(1-q^{j+1}t)\), a power series with nonnegative coefficients. Consequently \(V_c(t)\) is a positive-coefficient power series on \(0<t<1\), and \(\log V_c(e^{-s})\) is convex (its second derivative is a weighted variance of the powers). Local convergence follows directly from (1), or nonnegative-coefficient summation. The log of the numerator in (3) is strictly concave: for a positive u proportional to x or 1/x, the second log-coordinate derivative of \(\log|1-u|\) is \(-u/(1-u)^2\); apply this to the factors of E and to x-1.
* If \(q<c<1\), use instead
\[
L_c=\frac{D |E(x)|}{t|(c;q)_\infty|S_c(t)}
                  \frac{(t;q)_\infty}{(ct;q)_\infty}.
\tag{4}
\]
All S coefficients are positive, so log S is convex in s. For each j, the log of \((1-q^jt)/(1-cq^jt)\) is concave, because \(u/(1-u)^2\) is increasing on (0,1).
* If \(1<c<a\), (4) still holds and S still has positive coefficients. Now the quotient of products gives positive curvature, but it is more than cancelled by the numerator. In fact for j>=1, \(cq^j<q^{j-1}\), so \(\sum_{j\ge1} cq^jt/(1-cq^jt)^2<\sum_{j\ge0}q^jt/(1-q^jt)^2\). The remaining j=0 denominator contribution \(ct/(1-ct)^2\) is smaller than \(at/(1-at)^2\), which is exactly the negative curvature magnitude of the first factor \(|1-qx|\) of E when x>a. All other E factors contribute negative curvature. This proves strict concavity.

All differentiations are locally uniform away from the lattice and the forbidden denominators. Each lobe ratio tends to zero at both endpoints. Hence it has a unique internal maximizer, with strictly negative second derivative there in logarithmic coordinates. Denote the maximum by \(M_k(a,c)\). An eligible lobe has exactly two simple roots if \(M_k>1\), exactly one double root if \(M_k=1\), and no roots if \(M_k<1\). Ineligible lobes have no roots. This follows by the strict log-concavity and the sign decomposition; no higher multiplicities are possible.

**Exact nonreal count.** The earlier [geometric-zero theorem](geometric-zero-asymptotics-agent126.md) proved via bilateral theta winding that for every sufficiently large integer n, exactly n complex zeros counted with multiplicity lie in \(|z|<a^{n+1/2}\), and all sufficiently exterior zeros are simple negative real. For c<1 take n=2N, with the circle in a positive (ineligible) lobe. The only possible real roots inside are in the first N odd lobes; each successful lobe contributes precisely two counted with multiplicity. For c>1 take n=2N+1: one initial real root plus the first N even lobes. Positive real z cannot be zeros because coefficients are positive. Therefore the exact number of conjugate nonreal pairs, counted with multiplicity, is
\[
\#\{k\text{ eligible}:M_k(a,c)<1\}.
\tag{5}
\]
This number is finite. LP I is equivalent to the absence of such a failed lobe.

## 3. A finite, at-most-two-lobe LP test and the monotone region

The coefficient recurrence gives \(F_c(ax)=(c-x)F_c(x)+1-c\). The theta product gives \(H_c(ax)=(c-x)H_c(x)\), so \(U_c(ax)=1-(x-c)U_c(x)\) by the decomposition (also by continuity when c=1). Iterating twice, put \(D_x=(x-c)(ax-c)>0\). Then
\[
U_c(a^2x)=D_xU_c(x)+1-(ax-c),
\quad |H_c(a^2x)|=D_x|H_c(x)|.
\]
For x inside an eligible lobe this yields
\[
L_c(a^2x) \gtrless L_c(x)\quad\Longleftrightarrow\quad ax-c\gtrless1.
\tag{6}
\]
Compare consecutive eligible lobes via x->a²x. If \(a^{k+2}\le c+1\), their maxima decrease strictly; if \(a^{k+1}\ge c+1\), their maxima increase strictly. There is at most one intervening ambiguous transition, as the eligible k advance by two. Thus the maximum sequence has a single valley (possibly two adjacent equal minima). Its minimum occurs at one or at most two explicitly indicated neighboring lobes, and all failed lobes form one consecutive block. Eventually the sequence is successful by (5). In particular only the first lobe need be checked when c<=0, or when c<1 and a>=sqrt(2). In general compare the two candidate lobes around \(a^{k+1}\approx c+1\); if the transition is already increasing at the first lobe, check the first alone.

For each fixed a, c<1, the denominator of (3) is strictly decreasing with c: \((c;q)_\infty\) is a positive strictly decreasing product, and \(V_c(t)\) is a sum of positive nonincreasing terms. Hence every eligible odd-lobe ratio and maximum strictly increases in c. The LP test can use a fixed finite set of first odd lobes, uniformly for all c<1, since \(c+1<2\) and (6) thereafter strictly increases the maxima. The minimum over that finite set is continuous and strictly increasing. As c->1 from below it tends to infinity (check interior midpoints of the finite set; V stays finite), and as c->-\(\infty\) it tends to zero (the first maximum is bounded by the fixed numerator divided by \(1-c\), since \(V_c\ge1\)). Thus there is a unique sharp \(c_*(a)<1\) such that
\[
f_{a,-c}\in LP\,I \quad\Longleftrightarrow\quad c_*(a)\le c\le1
\qquad(c\le1).
\tag{7}
\]
All roots are simple for \(c_*(a)<c\le1\); at the threshold the minimizing lobe(s) give double roots. The boundary is continuous in a by locally finite reduction, continuity of maxima after scaling each lobe to a compact fixed interval, and strict monotonicity in c. Each individual lobe threshold is locally analytic by the implicit function theorem (negative second derivative in the log-coordinate, positive c-derivative from (3)), so the boundary is locally a maximum of finitely many analytic branches. For c=0 the classical partial-theta threshold is \(\alpha_\infty\approx3.23363666\); hence \(c_*(a)>0\) for \(a<\alpha_\infty\), equals zero at it, and is negative above it.

## 4. Exponentially narrow windows as a approaches one

Write \(h=\log a\), \(J_h=e^{-\pi^2/(4h)}\). We prove
\[
1-c_*(a)\sim4J_h\quad (a\downarrow1).
\tag{8}
\]
Moreover for all sufficiently small h, in \(1<c<a\) the LP region consists of exactly two intervals
\[
(1,c_+(a)]\ \cup\ [c_{++}(a),a),\qquad
c_+(a)-1\sim4J_h,\quad a-c_{++}(a)\sim8J_h/h .
\tag{9}
\]
The gap contains nonreal zeros. Here are uniform details.

### 4a. Product asymptotic in the critical lobes

For \(x=a^{k+s}\) with \(0\le s\le1\), factor E at its k initial negative factors:
\[
|E(x)|=
\exp\left(\frac{(\log x)^2}{2h}-\frac{\log x}{2}
                    +\frac h2(s-s^2)\right)
\frac{(q^s;q)_\infty(q^{1-s};q)_\infty}{(1/x;q)_\infty}.
\tag{10}
\]
The numerator product is symmetric and log-concave in s, so its maximum is at 1/2. At that midpoint it is asymptotic to \(2e^{-\pi^2/(3h)}\): use
\((q^{1/2};q)_\infty=(q^{1/2};q^{1/2})_\infty/(q;q)_\infty\)
and the classical Dedekind eta modular formula
\((e^{-h};e^{-h})_\infty\sim\sqrt{2\pi/h}e^{-\pi^2/(6h)}\)
([DLMF 23.18](https://dlmf.nist.gov/23.18)).
Uniformly for x in a fixed compact subset of (1,infinity),
\[
(1/x;q)_\infty=(1-1/x)^{1/2}
          \exp[-\operatorname{Li}_2(1/x)/h](1+O(h)).
\]
This follows by expanding the logarithm into \(-\sum_{n\ge1}x^{-n}/[n(1-e^{-hn})]\), using \(1/(1-e^{-v})=1/v+1/2+O(v)\) for positive v (with a uniform big-O), and summing the geometric error.

The exponent in (10), after these substitutions, is governed by
\(\Psi(y)=y^2/2+\operatorname{Li}_2(e^{-y})-\pi^2/3\), \(y=\log x\). Its derivative is \(\log(x-1)\); at x=2, \(\Psi=-\pi^2/4\), by the standard dilogarithm reflection identity. Thus for every lobe within \(O(h)\) in logarithmic coordinate of x=2, its maximum \(|E(x)|\) is asymptotic to \(2J_h\), uniformly among such lobes. The upper bound uses the midpoint-maximizing numerator product, the lower bound is the actual midpoint, and \(\Psi(y)=-\pi^2/4+O(h^2)\) there. The residual prefactor is \(2/\sqrt{x-1}\to2\).

### 4b. The left Euler window

At the LP threshold \(c_*(a)\) the first Newton inequality gives \(q_2=(a^2-c)/(a-c)\ge2\) since the sum of squared positive reciprocal roots is nonnegative. Hence \(1-c_*(a)\le(a-1)^2=O(h^2)\). By (6), every minimizing odd lobe is within \(O(h)\) of x=2: the turning point for comparisons is ax=c+1, and here c=1+O(h²). (For small h this is well beyond the initial lobe.)

For \(c=1+O(h^2)\) below 1 and x near 2, the homogeneous term satisfies
\[
H_c(x)=E(x)\frac{D(t;q)_\infty}{P_c(ct;q)_\infty}=E(x)(1+o(1))
\]
uniformly, interpreting equality also at zeros by the product factor. Indeed the log change of \(P_c/D\) is bounded by \(O(h^2)\sum_{j\ge1}q^j/(1-q^j)=O(h\log(1/h))=o(1)\), splitting the sum at \(1/h\), and the t-product log change is \(O(h)\) uniformly near x=2. Also \(U_c=t S_c(t)=t(1+O(h))\) uniformly: for small h, c>=q, so all terms nonnegative and every nonconstant term contains factor \(c-q=O(h)\), with remaining factors bounded by c<=1 and geometric t<1. Hence on each critical lobe \(\max L_c=(4+o(1))J_h/(1-c)\). The threshold minimum is exactly one, proving (8).

### 4c. The split windows to the right

For \(1<c<a\) all eligible even-lobe minima are among a fixed set of lobes within \(O(h)\) of x=2, uniformly over c, by (6) and \(c+1\in(2,a+1)\). For x in this set \(U_c=t S_c=t(1+O(h))\) uniformly: again \(c-q=O(h)\), remaining factors <=a, and at<1 uniformly. Also \(\partial_c S_c\) is uniformly bounded there by summing \(n a^{n-1} t^n\). From (4), or the homogeneous ratio in 4b,
\[
L_c(x)=\frac{|E(x)|}{(c-1)(P_c/D)\,((ct;q)_\infty/(t;q)_\infty)\,t S_c(t)}.
\tag{11}
\]
Here \(P_c/D\ge1-cq=(a-c)/a\), because after removing its first factor the remaining product is at least D (use c<=a). The other product ratio is at least \(1-at\) by comparison to c=a, and \(S_c\ge1\). Uniformly near x=2 the latter factors including t have a positive lower bound. If LP holds, a critical lobe has maximum at least one, so by (10) and (11)
\[
(c-1)(a-c)\le C J_h
\]
for an absolute constant C and all sufficiently small h. Since the two distances sum to a-1~h, the LP region lies within distance \(C'J_h/h\) of one endpoint. Enlarge C' by a fixed factor so the entire intervening middle strictly fails.

Within the left neighborhood \(0<c-1\le C'J_h/h\), the log derivative in c of the denominator in (11) is strictly positive uniformly for x in all critical lobes: the term \(1/(c-1)\) dominates the negative product log derivatives \(O(h^{-1}\log(1/h))\), while \(\partial_c S_c\ge0\). (The P derivative has denominators \(1-cq^j\) uniformly comparable to \(1-q^j\) in this neighborhood.) Thus all critical maxima, and their finite minimum, strictly decrease. That minimum goes from infinity at c=1+ to below one at the enlarged neighborhood boundary. There is exactly one transition \(c_+\). Uniformly there \(P_c/D=1+o(1)\), other product ratio=1+o(1), so (10)-(11) give \(c_+-1\sim4J_h\).

Within the right neighborhood \(0<a-c\le C'J_h/h\), isolate the first factor \(1-cq\) in \(P_c\). Its log derivative is \(-1/(a-c)\), dominating positive contributions \(1/(c-1)=O(1/h)\) and \(\partial_c\log S_c=O(1)\); the remaining product derivatives are nonpositive. Thus the denominator strictly decreases, all critical maxima increase, and there is exactly one transition \(c_{++}\) from failure to success as c->a-. Uniformly in this neighborhood,
\[
P_c/D=(1-cq)(1+o(1)),\quad
(ct;q)_\infty/(t;q)_\infty=(1-at)(1+o(1)).
\]
For the first relation compare the product after its first factor to its value at c=a, using the same \(O(h^{-1}\log(1/h))\) derivative bound on those j>=2 factors; for the second use the uniform t-product bound. Since c-1~h, x~2, the denominator in (11) is asymptotic to \(h(a-c)/4\). The critical maximum is consequently \((8+o(1))J_h/[h(a-c)]\); its minimum equals one at the boundary, proving (9). The finite lobe set used in each monotonicity argument is fixed for the given a and covers all possible turning lobes uniformly over \(1<c<a\), so no implicit assumption about a fixed minimizing index is needed.

### 4d. An exact elementary nonreal example away from the limit

For \(a=5/4,c=9/8\), the first even lobe \((a^2,a^3)\) fails. Indeed let \(c=(a+1)/2\). In this lobe (11) gives
\(L_c\le [2a/(a-1)] [2a^3/(a-1)] [a/(a-1)] |E|\):
use \(D/P_c\le a/(a-c)\), \(x/(c-1)\le a^3/(c-1)\), \((t;q)_\infty/(ct;q)_\infty\le1/(1-at)\le a/(a-1)\), and \(S_c\ge1\).
The first three factors of E are bounded by
\((a^2-1)(a-1)^2/(4a)\) (maximize the product \((u-1)(1-u/a)\) for \(1<u<a\), and use \(qx-1\le a^2-1\)). The remaining product is at most \(D/(1-q)\) because x>=a². Multiplication gives \(L_c\le a^5(a+1)D/(a-1)\). Bound D by its first three factors; at a=5/4 the resulting rational bound is exactly 4941/5120<1. This proves at least one nonreal conjugate pair by (5), not just an approximate counterexample.

## 5. Unique analytic threshold for b>=0 and its large-b expansion

Return to \(b=-c\ge0\). Define \(B=(a^2+b)/(a+b)\), \(P=a^2+b\), \(U=1/B\), \(R_j=P/(a^j+b)\) for j>=3, and
\[
G(a,b,t)=F_{-b}(Pt)/B
=U-t+t^2+\sum_{j\ge3}(-1)^j t^j R_3\cdots R_j .
\]
The second quotients \((a^j+b)/(a^{j-1}+b)\) are nondecreasing. By the [verified A19 jump criterion](../../nguyen-vishnyakova-jump-criterion/im-results/reversed-prefix-proof-agent19.md), LP is equivalent to a nonpositive witness on [0,1] when B>=3. LP implies B>=3 by the third power-sum inequality and monotonic quotients. At B=3, the cubic lower bound \((1-t)^3/3\) and the strictly positive subsequent even-first alternating tail give G>0 on [0,1]. At B=4 the test t=1/2 gives G<0 by the negative-first alternating tail. Since B increases strictly in a, a threshold must occur between
\[
(3+\sqrt{9+8b})/2<a_*(b)<(4+\sqrt{16+12b})/2 .
\tag{12}
\]
We now show strict uniqueness, analytic regularity and monotonicity.

In the region B>=3, we have a>=3, \(0\le b\le a(a-3)/2\le a^2/2\). All \(R_j\) strictly decrease with a. Crucially \(-\partial_a R_3\le-\partial_a U\): indeed
\[
U-R_3=\frac{ab(a-1)^2}{(a^2+b)(a^3+b)},\quad
\partial_a(U-R_3)=
-\frac{b(a-1)[2a^6-4a^5-(3a^3+a^2)b-(3a-1)b^2]}
{(a^2+b)^2(a^3+b)^2}\le0.
\]
The bracket decreases in b and at the upper bound \(b=a(a-3)/2\) equals \(a^2(a-1)^2(8a^2-9a+9)/4>0\).

Let \(S_j=\prod_{i=3}^j R_i\), \(d_i=-\partial_a\log R_i=i a^{i-1}/(a^i+b)-2a/P\). For i>=3,
\(4(i-2)/(7a)\le d_i\le(i-4/3)/a\), using \(b/a^i\le1/6,\ b/a^2\le1/2\).
Thus the successive magnitudes of the a-derivatives of the alternating tail, including \(t^j\) for t<=1, have ratio at most
\[
R_{j+1}\left(1+\frac{d_{j+1}}{\sum_{i=3}^j d_i}\right)
\le \frac16\left(1+\frac{7(j-1/3)}{2(j-2)(j-1)}\right)\le17/18<1 .
\]
The last comparison follows from \(3(j-1/3)\le4(j-2)(j-1)\) for j>=3. The a-derivative tail begins positive, so its sum is at most \(-t^3 R_{3,a}\). Therefore \(G_a\le U_a(1-t^3)<0\) for 0<=t<1, with U_a<0.

For the b-derivative use \(e_i=\partial_b\log R_i=(1-R_i)/P\), lying between \(2/(3P)\) and \(1/P\) since \(R_i\le R_3\le1/3\). Successive derivative magnitude ratios are at most \((1/6)(1+3/[2(j-2)])\le5/12\). This tail begins negative, so \(G_b\ge U_b-t^3 R_{3,b}\ge U_b/4>0\); indeed \(U_b=(a^2-a)/P^2\) and \(R_{3,b}/U_b=a R_3^2\le 9/(4a)\le3/4\).

For B>3, strict convexity in t holds on [0,1]: \(2-6R_3t>0\), subsequent second-derivative terms starting positive at j=4 pair with smaller negative terms. Their ratio is at most \((j+1)/(j-1)R_{j+1}<1\) for j>=4. Moreover \(G_t(0)=-1,\ G_t(1)\ge1-3R_3>0\) by the same alternating derivative estimate. Thus there is a unique internal minimizer, and the minimum strictly decreases with a throughout B>3 (evaluate at the smaller parameter's minimizer) and crosses zero exactly once. For all a>=a_*(b) the witness exists, for smaller a it does not, using necessity for B<3. At threshold \(G=G_t=0\) and \(G_{tt}>0,G_a<0,G_b>0\); the analytic implicit function theorem yields a real-analytic threshold a_*(b) strictly increasing with b, with derivative \(-G_b/G_a>0\). Joint analyticity follows by locally uniform Gaussian convergence near any admissible positive a,b. At b=0 this is the classical partial-theta threshold; b=1 is the verified corrected original. Alternatively the lobe criterion above shows the threshold has exactly one double root and all remaining roots simple (for c<=0 all maxima strictly increase with index). Above the threshold all roots are simple: the strict witness yields two distinct roots in the first lobe by the count and strict first-minimum, or use (7) and the unique threshold for fixed a.

As b->infinity, set \(s=1/\sqrt b\), \(a=w/s\). Then \(U=(1+ws)/(1+w^2)\), \(R_j=s^{j-2}(1+w^2)/(w^j+s^{j-2})\). By (12), w stays in a compact interval with positive lower bound; the threshold equation G=G_t=0 tends to \(1/(1+w^2)-t+t^2=0, -1+2t=0\), giving \(w\to\sqrt3,t\to1/2\). The scaled series is analytic near (w,s,t)=(sqrt3,0,1/2) because terms have increasing powers of s and denominators uniformly nonzero. Its first terms are
\[
G=(1+ws)/(1+w^2)-t+t^2-\frac{s(1+w^2)t^3}{w^3+s}+O(s^3).
\]
The Jacobian in (w,t) at the base is diagonal with entries \(-\sqrt3/8,2\). The implicit branch thus has \(w'(0)=14/9,\ t'(0)=\sqrt3/6\). The needed second derivatives at the base are \(G_{ss}=1/27,\ G_{ws}=-1/24,\ G_{ts}=-\sqrt3/3,\ G_{ww}=1/4,\ G_{wt}=0,\ G_{tt}=2\). The twice differentiated zero-minimum equation gives \(w''(0)=224\sqrt3/243\). Therefore
\[
\boxed{a_*(b)=\sqrt{3b}+\frac{14}{9}
+\frac{112\sqrt3}{243\sqrt b}+O(b^{-1}).}
\tag{13}
\]

## 6. Evidence and scope

The source [Nguyen (2021/22)](https://doi.org/10.1007/s40315-021-00361-0) concerns b=1. The partial-theta spectrum and Euler product are classical; no novelty claimed for those special cases or for the classical Heine, q-binomial and modular identities. Scoped searches for a two-parameter q-Kummer real-zero classification found the b=1 paper, period-two/monotone quotient work, and partial-theta literature, not the general lobe census, near-Euler asymptotics, or analytic positive-b threshold. This is preliminary, not independent novelty clearance. The companion is not a new original-problem record.

[Lean](../formal/KummerPhase126.lean) checks six named rational declarations including the critical polynomial factorization, monotonic polynomial bound, all-index derivative ratio inequality, constant comparisons, second expansion arithmetic, and exact 4941/5120 nonreal-window certificate. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms printed. The full analytic arguments are in prose. [Numerical diagnostics](../sims/kummer_phase126.py) estimate the positive-b threshold and sample the c>1 ratio; these are not proof.
