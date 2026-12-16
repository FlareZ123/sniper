# Fixed-deletion compatibility dichotomy and endpoint zeros of Jacobi–Stirling descent sums

Agent 23, 2026-12-01. Partial result for [GLZ Conjecture 15](../README.md); independent review and external priority pending.

**Theorem.** For every fixed deletion count \(i\ge4\), for all sufficiently large \(k\) the fixed-cardinality family of individual Jacobi–Stirling descent polynomials has no common interlacer. Equivalently, some nonnegative combination has a nonreal root. Together with the reported Ma–Wang theorem for \(i=1,2,3\) and the trivial \(i=0\) case, this gives the sharp asymptotic fixed-deletion dichotomy. For \(i=4\), the first incompatible label count is exactly \(k=31\), with explicit weights 1420:1 on the two extreme patterns.

**Separate theorem on the actual equal-weight conjecture.** For any \(i=i(k)=o(\log k)\) (including any fixed deletion count), normalize the aggregate polynomial by \(x=-1+u/k^2\) as below. The normalized polynomials converge locally uniformly in the complex plane to \(\sin(\pi\sqrt u)/(\pi\sqrt u)\). Thus, for each fixed positive integer \(j\), there is a simple real root at \(x=-1+(j^2+o(1))/k^2\). These assertions do not settle real-rootedness of the entire equal-weight polynomial.

## 1. Exact reciprocal enumeration

Use the notation of [the extreme-word reduction](extreme-interlacing-agent23.md): \(S\subseteq[k]\) is the deletion set, \(J=[k]\setminus S\), \(i=|S|\), \(d=2k-i-1\), and \(a(t)\) is the internal-descent polynomial. Put \(e_m=1\) if \(m\in S\), and \(2\) otherwise. Let \(M=k+\sum_m e_m=3k-i\). Define the polynomial in \(n\)
\[
p(n)=\sum_{1\le j_1\le\cdots\le j_k\le n}\prod_{m=1}^k j_m^{e_m}.
\]
It has degree \(M\), and
\[
\sum_{n\ge0}p(n)t^n=\frac{t\,a(t)}{(1-t)^{M+1}}.
\]
This is the P-partition identity of GLZ, and follows directly from \(p_k(n)-p_k(n-1)=n^{e_k}p_{k-1}(n)\): starting at \(1/(1-t)\), the generating function update is \((1-t)^{-1}(t\partial_t)^{e_k}\). Each derivative multiplies the numerator by the singleton/pair insertion operator of the previous note after factoring out \(t\), and increases the denominator exponent by one; the final factor \((1-t)^{-1}\) supplies the other member of the pair. For \(k=1\) the two possibilities give \(t/(1-t)^3\) and \(t(1+t)/(1-t)^4\); this establishes the induction including the initial convention.

For positive integers \(n\), the difference recurrence, \(p_k(0)=0\) for \(k>0\), and polynomial telescoping backwards give
\[
(-1)^M p(-n)=\sum_{1\le j_1<\cdots<j_k\le n-1}\prod_{m=1}^k j_m^{e_m}.
\]
Indeed \(q_k(n)=(-1)^{M_k}p_k(-n)\) satisfies \(q_k(n+1)-q_k(n)=n^{e_k}q_{k-1}(n)\), \(q_k(0)=0\). Write \(E(k+r)\) for the strict sum over \(1\le j_1<\cdots<j_k\le k+r\), and \(C=\prod_{m=1}^k m^{e_m}\). Coefficient extraction from the first generating function gives \(p(n)=\sum_\ell a_\ell\binom{n+M-\ell-1}{M}\), so reciprocity yields
\[
B(v):=v^d a(1/v)=(1-v)^{M+1}\sum_{r\ge0}E(k+r)v^r,\qquad B(0)=C.
\]
For \(H(x)=(1+x)^d a(x/(1+x))\), the normalized polynomial therefore has the formal expansion
\[
\frac{H(-1+w)}{H(-1)}
=(1-w)^d\frac{B(-w/(1-w))}{C}
=(1-w)^{-k-2}\sum_{r\ge0}\frac{E(k+r)}{C}
 \left(\frac{-w}{1-w}\right)^r .
\]
In particular, at \(w=u/k^2\), for fixed \(r\) the limiting coefficient of \(u^r\) is determined by \((-1)^r E(k+r)/(Ck^{2r})\); lower-index terms vanish, since their binomial factors are \(O(k^{r-s})\) and \(E(k+s)/C=O(k^{2s})\) for fixed \(s\). The latter follows from the following expression.

Write \(L=[k+r]\setminus\{j_1,\ldots,j_k\}\) for the \(r\) omitted positions. Then
\[
\frac{E(k+r)}{C}
=\left(\frac{(k+r)!}{k!}\right)^2
 \sum_{L\subseteq[k+r],\, |L|=r}\prod_{\ell\in L}\ell^{-2}
 \prod_{m\in S}\frac{m}{j_m}.
\]
All summands are nonnegative, the final product is at most 1, and \(m\le j_m\le m+r\).

## 2. Locally uniform limits for the extremes

Every individual \(H\) is strictly real-rooted in \((-1,0)\), by the insertion argument of the preceding note. Write \(H(-1+w)/H(-1)=\sum_r(-1)^r h_rw^r\). Here \(h_r\) are elementary symmetric functions of positive reciprocal root distances, \(h_0=1\). Applying \(T_{\ell+1}\) gives
\[
h'_r=(1+r/\ell)(h_r+h_{r-1}),\qquad h_{-1}=0.
\]
Skipping optional operations can only decrease each \(h_r\) (use the positive recurrence). The full retained word has \(h_1=2\) at \(k=1\); two operations at stage \(k\ge2\) increase \(h_1/(k+1)^2\) by \(1/k^2+1/[k(k+1)]\) from its stage-\((k-1)\) value \(h_1/k^2\). Hence for the full word this quotient is \(\sum_{\ell=1}^k\ell^{-2}-1/(k+1)\), and for every word \(h_1/k^2<8\). The elementary symmetric inequality \(h_r\le h_1^r/r!\) provides the uniform majorant \(8^r/r!\). All limits of individual coefficients thus imply locally uniform convergence on \(\mathbb C\), by the exponential majorant.

For fixed \(i\) and **late deletions** \(S=\{k-i+1,\ldots,k\}\), the factors \(m/j_m\) converge uniformly to 1 for fixed \(r\), and dominated convergence on the summable omission weights gives
\[
\frac{H(-1+u/k^2)}{H(-1)}
\longrightarrow F_0(u)=\prod_{\ell\ge1}(1-u/\ell^2)=\frac{\sin(\pi\sqrt{u})}{\pi\sqrt{u}} .
\]
The product suffices; the equality is Euler's sine product. The same holds for no deletions. The positive roots of \(F_0\) are exactly the simple roots \(j^2\), \(j=1,2,\ldots\). Since the approximating individual polynomials have only positive scaled roots, uniform convergence and Rouché's theorem imply that each fixed indexed root \(u_j\) converges to \(j^2\) (exclude other roots in the compact intervals before and between these neighborhoods).

For fixed \(i\) and **early deletions** \(S=[i]\), the omission formula and the same majorant give the entire limit
\[
F_i(u)=\sum_{r\ge0}(-u)^r\sum_{L\subseteq\mathbb N,\,|L|=r}
 \prod_{\ell\in L}\ell^{-2}\frac{i!}{j_1(L)\cdots j_i(L)},
\]
where \(j_m(L)\) is the \(m\)-th nonomitted positive integer. No assertion about all zeros of \(F_i\) is needed.

## 3. Exact limiting sign at the fourth deletion boundary

Group the terms of \(F_i(u)\) by \(m=j_i(L)\). Exactly \(m-i\) of \([m-1]\) are omitted, and the product of the retained first \(i\) integers times the product of these omitted integers equals \(m!\). Using the unsigned Stirling numbers of the first kind \([m,i]\) gives
\[
F_i(u)=i!\sum_{m\ge i}\frac{(-u)^{m-i}[m,i]}{m!(m-1)!}
  \prod_{\ell>m}(1-u/\ell^2).
\]
Absolute convergence follows from the exponential majorant, or from the original omission expansion with \(i!/\prod j_m\le1\). At \(u=N^2\) the terms with \(m<N\) vanish; for \(m\ge N\), the telescoping product is \(m!^2/((m-N)!(m+N)!)\). Thus
\[
F_i(N^2)=i!\sum_{m\ge\max(i,N)}
 \frac{(-N^2)^{m-i}[m,i]m}{(m-N)!(m+N)!}.
\]
For \(i=4,N=5\), let \(t_m\) be the summand including \(4!\). The Stirling recurrence gives \([m+1,4]/[m,4]=m+[m,3]/[m,4]\). Writing \(e_s\) for elementary symmetric functions of \(1,1/2,\ldots,1/(m-1)\), the latter ratio is \(e_2/e_3\). For \(m\ge5\),
\[
3e_3=\sum_{|A|=2}\Big(\prod_{a\in A}1/a\Big)\sum_{b\notin A}1/b
\ge (1/3+1/4)e_2,
\]
hence \(e_2/e_3\le36/7<6\). Therefore
\[
|t_{m+1}/t_m|\le\frac{25(m+1)}{m(m-4)}<1\quad(m\ge31).
\]
The ratio tends to zero, and the terms alternate. The even cutoff \(m=80\) is an upper bound on the infinite sum. The exact rational certificate in [the checker](../sims/fixed-deletion-asymptotics-agent23.py) computes the 76 terms \(m=5,\ldots,80\) by the unsigned Stirling recurrence and proves
\[
F_4(25)\le\sum_{m=5}^{80} t_m<-1/400000.
\]
Only a small finite rational calculation is used in this asymptotic theorem; the tail inequality is analytic.

## 4. From the limiting sign to incompatibility for every fixed \(i\ge4\)

Deleting an optional operation raises each indexed root (ordered from the left) that remains, even if later operations are common. To justify this, insertion of \(T_c\) gives strict interlacing of the old polynomial by its degree-one-higher image. Common subsequent \(T_c\)'s preserve this orientation: if \(g\) of degree \(d+1\) strictly interlaces \(f\) of degree \(d\), both with positive leading coefficients, then \(f/g=\sum_j w_j/(x-r_j)\) has positive residues and strictly negative derivative. At a root \(v\) of \(T_cg\),
\[
T_cf(v)=v(1+v)g(v)(f/g)'(v),
\]
of sign \(g(v)\), so signs alternate at successive roots of \(T_cg\). This forces a \(T_cf\)-root strictly between every adjacent pair. Thus sequential omission gives the desired componentwise comparison.

Let \(u_j^{(i)}(k)\) denote the ordered scaled roots of the early-deletion pattern. In particular \(u_5^{(4)}(k)\ge u_5^{(0)}(k)\to25\) in the sense of a lower bound. Since \(F_4(25)<0\), there is an \(\epsilon>0\) such that \(F_4<0\) on \([25-\epsilon,25+\epsilon]\); by uniform convergence the finite normalized early-deletion polynomial is negative there for large \(k\). Its fifth root is greater than \(25-\epsilon\), hence greater than \(25+\epsilon\), and at most four roots are below 25. The sign at 0 is positive and all roots simple positive, so the negative sign at 25 implies an odd number of roots below 25, hence at most three. Its fourth root is therefore also greater than \(25+\epsilon\).

For every fixed \(i\ge4\), further early deletion raises the fourth root, while the fifth root of the late-deletion pattern converges to 25. Thus for large \(k\) the fourth early-deletion root exceeds the fifth late-deletion root. These two equal-degree extremes do not interlace even nonstrictly. The standard equal-degree common-interlacer/compatibility criterion (or the extreme reduction in the preceding note) implies some nonnegative combination is nonreal-rooted. This completes the fixed-deletion theorem.

## 5. First failure at four deletions: exact finite certificate

At \(i=4,k=31\), let \(f=H_{31,[27]}\) and \(g=H_{31,\{5,\ldots,31\}}\), with the second index here denoting the retained set. Then \(P=1420f+g\) has degree 57. At \(x=-97093/100000\),
\[
100000^{112}(P'(x)^2-P(x)P''(x))<0.
\]
The integer's decimal representation has SHA-256 cb6e931682c7168d9246971a5cbe09b3e5bb4e6b6d551334a3f32dcadf37642a. The hash is only a reproducibility convenience; the checker evaluates the integer and its sign directly. Sturm counting gives 55 distinct real roots in \((-1,0)\), so the Laguerre violation proves precisely two nonreal roots. The exact extreme-pair Bézoutian is positive definite for every \(5\le k\le30\) at \(i=4\); \(k=4\) has only one summand. At \(k=31\) the leading principal minor of order 51 is negative. Thus the first failure at four deletions is exactly 31, not just an upper bound.

## 6. The original equal-weight polynomial: endpoint universality

Let \(i=i(k)=o(\log k)\). The aggregate of the \(H\)'s has fixed degree \(d\). At \(-1\), every summand has the same sign \((-1)^d\), and magnitude \(C=(k!)^2/\prod_{m\in S}m\). Consequently its normalized shifted polynomial is a convex combination of the individual normalized shifted polynomials, with probability of \(S\) proportional to \(\prod_{m\in S}w_m\), \(w_m=1/m\). The uniform coefficient majorant persists.

For \(i\ge1\) let \(e_i(w)\) be the elementary symmetric sum, \(H_k^{\rm harm}=\sum_{m\le k}1/m\). Double counting extensions of \((i-1)\)-subsets gives
\[
i e_i(w)\ge (H_k^{\rm harm}-H_{i-1}^{\rm harm}) e_{i-1}(w).
\]
Thus \(\Pr(m\in S)\le i w_m/(H_k^{\rm harm}-H_{i-1}^{\rm harm})\). For every fixed \(r\) and omission set \(L\) of size \(r\), \(j_m\le m+r\); hence
\[
0\le \mathbb E\left[1-\prod_{m\in S}m/j_m\right]
\le r\sum_m\Pr(m\in S)/m
\le \frac{ri\sum_{m=1}^k1/m^2}{H_k^{\rm harm}-H_{i-1}^{\rm harm}}=o(1).
\]
The \(i=0\) case is immediate. The uniform bound in \(L\) allows the same coefficient limits as in the late-deletion case. Locally uniform convergence follows from the majorant. In a sufficiently small complex disk about any \(j^2\), Rouché gives exactly one zero counted with multiplicity; by conjugation symmetry it is real and simple. Shrinking the disk proves the stated endpoint scaling. This argument makes no assumption that the other roots of the aggregate are real.

## Status

The stronger all-weight compatibility approach is conclusively obstructed for every fixed \(i\ge4\) at large label counts. The equal-weight conjecture remains open; Section 6 establishes genuine real zeros of the actual aggregate in an asymptotic endpoint regime. No claim of independent verification or settled novelty. The full October 2026 Ma–Wang preprint was not retrievable; comparison uses its public theorem statement and the living problem index, so priority is scoped.
