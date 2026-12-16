# A growing-ratio divisibility theorem from blue-triple sparsity

**Subsequent strengthening:** [Semigroup-conductor near-polynomial theorem](semigroup-conductor-growing-ratio-agent34.md) proves divisibility for log(2λ)(log log(3λ))^3≤c log ℓ, including λ≤ℓ^(c'/(log log ℓ)^3). The present exact triple identity and proof remain valid; its ratio window is superseded.

Agent34, 2026-12-05, issue #3209. Author-level mathematical result, independent review and external priority pending. The unrestricted Problem 5.2 remains open.

Let \(f=f(L_k,U_\ell)\), \(k>\ell\ge3\), where repetitions are allowed. Write \(\lambda=k/\ell\) and use natural logarithms.

**Theorem.** There exist absolute constants \(c>0\) and \(\ell_0\) such that, for every \(\ell\ge\ell_0\),
\[
 \lambda\,(\log(2\lambda))^7\log\log(3\lambda)
       \le c(\log\ell)^3
 \quad\Longrightarrow\quad k\ell\mid f(L_k,U_\ell).
\]
In particular, for each fixed \(\varepsilon>0\), divisibility holds uniformly for all sufficiently large \(\ell\) and all \(\ell<k\le\ell(\log\ell)^{3-\varepsilon}\). Equivalently a growing window of order \((\log\ell)^3/((\log\log\ell)^7\log\log\log\ell)\) is covered, with a sufficiently small absolute leading constant. The new ingredient is an exact triple-residual identity that controls the entire blue low-denominator LCM, rather than bounding it by the LCM of a long unrestricted interval. The result uses the established repository lemmas below, not any new finite-arity enumeration.

## 1. Prior inputs and a uniform balancing observation

Use [Agent27's forced intervals and canonical coloring](forced-intervals-asymptotic-divisibility-agent27.md), the [strict-endpoint extension](two-block-rational-strips-agent22.md), [Agent56's dense residual localization](dense-crt-and-scaling-tail-agent56.md), and [Agent1's all-fixed-ratio theorem and large-cap binary reserve](all-fixed-ratios-binary-reserve-agent1.md). These are author-level or previously reviewed as recorded in the dossier; this manuscript does not claim independent priority or re-prove their finite certificates. For clarity all additional quantitative steps are proved here.

Suppose to the contrary that there is a sequence of nonmultiple values with \(\ell\to\infty\) in the asserted region. By the all-fixed-ratio theorem, \(\lambda\to\infty\) along a subsequence (a bounded-ratio infinite subsequence is impossible). Set \(a=\lfloor f/(k\ell)\rfloor\), \(N=k\ell a\), and take an avoiding coloring on \([1,N]\). The prior lower bound and red-1 dilation lemma give \(3\le a<b\le\ell\) for the least red number \(b\). Put
\[
 P=\min\{k,\lfloor b(k-1)/(\ell-1)\rfloor+1\},\quad
 Q=kb,\qquad H=Q+P-b.
\]
Then \([P,ka]\) is red, \(Q\) and \([H,N]\) are blue, and \(b\le P\le k\).

For integer \(s\ge2\), let \(C_s\) be the largest inverse of a positive residual \(1/y-\sum_{i=1}^j1/x_i\), with \(1\le y<x_i<s\) (allow \(j=0\)); let \(J_s\) be the least count attaining this largest inverse, and \(M_s=\max(\ell-j)/\rho\) over these residuals \(\rho\). The canonical interval coloring implies \(M_b\ge Q\), or else \(f\ge k\ell b\), a contradiction. Consequently \(C_b\ge Q/\ell=\lambda b\), so \(b\to\infty\) since \(C_s\) is finite for fixed \(s\).

The dense integer residual ladder gives \(b\le(1+o(1))\log\lambda\log\log\lambda\) on this sequence. In particular \(\lambda=O((\log\ell)^3)\), \(b=O(\log\log\ell\log\log\log\ell)=o(\log\ell)\), and \(P=O(\lambda b)=(\log\ell)^{O(1)}\). Write \(C=C_b\) and \(L_s=\operatorname{lcm}(1,\ldots,s)\). The elementary Chebyshev bound (or \(\log L_s\sim s\)) gives \(L_b=\ell^{o(1)}\). Inverses of two different positive residuals with common denominator dividing \(L_b\) differ by at least \(1/L_b\): write them as \(L_b/r,L_b/r'\) with distinct integers in \([1,L_b]\). All inverses are at most \(L_b\), and any residual with target/inputs below \(b\) has fewer than \(b\) inputs because their reciprocal sum is less than 1. Thus the loss \(\ell/L_b\) dominates \(bL_b\), and
\[
 M_b=(\ell-J_b)C.
\]

Recall the balanced-denominator construction: for positive reduced \(\rho=r/D\) and \(t\ge r\), write \(t\) as a sum of \(r\) positive integers \(t_i\) differing by at most one. Taking \(t_i\) copies of the denominator \(D t_i\) for each \(i\) gives \(t\) terms with sum \(\rho\), all denominators within \(D\) of \(tD/r\). Write \(C=D_b/r_b\) reduced; \(D_b,r_b\le L_b\). If \(M_b\ge H+D_b\), balancing the maximizing all-blue low residual gives a blue solution in the old interval: \(t=\ell-J_b\ge r_b\), and \(M_b+D_b\le(\ell+1)L_b<N\). Hence
\[
 0\le M_b-Q<P-b+D_b,\qquad
 C=\lambda b+o(1).                                      \tag{1}
\]
The latter follows by bounding \(C<(Q+P+L_b)/(\ell-b)\); the error is at most \((\lambda b^2+P+L_b)/(\ell-b)=o(1)\). In particular \(\log P=O(\log\lambda)\) and \(C=O(\lambda\log\lambda\log\log\lambda)\).

A useful observation for the subsequent arguments is this. Suppose an old all-blue low target and list of inputs below \(P\) produce an inverse \(C'>C\), and both residual denominators divide some positive integer \(T\le\ell^{1/4}\). Then \(C'-C\ge1/T\), \(C'\le T\), and the list has \(j'<P\) inputs. With \(t'=\ell-j'\), one has
\[
 t'C'\ge\ell C+\ell/T-PT>H+T,\qquad
 t'C'+T\le(\ell+1)T<N,\qquad t'\ge T.
\]
Indeed \(H\le Q+P\le\ell C+P\) and \(\ell/T\) dominates \(PT+P+T\) since \(P\) is polylogarithmic. Applying the balanced-denominator construction in \([H,N]\) contradicts avoidance. This observation is valid with a denominator bound for just the particular residual and \(C\); it does not yet require a bound on all low blue numbers.

## 2. New exact blue-triple residual

**Lemma.** For any three distinct integers \(1\le x<z<y\), put \(g=\gcd(x,y)\) and \(h=\gcd(x,y,z)\). There is a nonnegative integral multiset of denominators from \(\{x,z,y\}\) giving the positive residual at target 1
\[
 \rho= \frac{g(z-x)(y-z)}{hxyz}.                          \tag{2}
\]
It uses fewer than \(y\) inputs. Consequently
\[
 \rho \le \frac{(y-x)^3}{4x^3}.
\]

**Proof.** Put \(u=x/g,v=y/g,L=guv=xy/g\) and \(r=(x+y-z)/h\). Here \(u,v\) are coprime and \(r\) is a positive integer with \(r\le y\). We have
\[
 L-(u-1)(v-1)=(g-1)uv+u+v-1\ge gv=y
\]
since \(u\ge1\). Hence \(L-r\ge(u-1)(v-1)\). Every integer \(n\ge(u-1)(v-1)\) is a nonnegative combination of \(v,u\): choose \(A\in[0,u-1]\) with \(Av\equiv n\bmod u\); then \(n-Av\ge-u+1\) and, being divisible by \(u\), is nonnegative. Thus choose \(A,B\ge0\) with \(Av+Bu=L-r\). Taking \(A\) copies of \(x\), \(B\) copies of \(y\), and \(g/h\) copies of \(z\) gives
\[
 1-\frac A x-\frac B y-\frac{g/h}{z}
 =\frac rL-\frac{g/h}{z}
 =\frac{g((x+y-z)z-xy)}{hxyz}
 =\frac{g(z-x)(y-z)}{hxyz}>0.
\]
The sum is less than 1, so the count is less than \(y\). Any denominator 1 has zero multiplicity. Also \(g\le y-x\), \(h\ge1\), \((z-x)(y-z)\le(y-x)^2/4\), and \(xyz\ge x^3\). This proves the lemma.

## 3. Sparsity bounds the common denominator of all low blues

Let \(W\) be the set of old blue integers below \(P\), including 1. If \(x<z<y\) in \(W\) have \(x\ge X\) and \(y-x\le X/C^{1/3}\), the lemma gives an inverse \(C'\ge4C>C\) whose residual denominator divides \(xyz\). The common denominator \(T=\operatorname{lcm}(L_b,xyz)\le L_bP^3=\ell^{o(1)}\) meets the observation in section 1. So no such triple is possible.

Partition each dyadic interval \([2^j,2^{j+1})\) intersecting \([1,P)\) into \(\lceil C^{1/3}\rceil\) half-open intervals of equal length. Each contains at most two blue integers by the previous paragraph. Thus
\[
 |W|\le 2\lceil C^{1/3}\rceil(1+\lfloor\log_2 P\rfloor),\qquad
 \log \operatorname{lcm}(W)\le |W|\log P
      =O(C^{1/3}(\log P)^2).                            \tag{3}
\]
In particular with \(T=\operatorname{lcm}(L_b,\operatorname{lcm}(W))\), (1)--(3) give
\[
 \log T\le O(b)+O((\lambda(\log\lambda)^7\log\log\lambda)^{1/3}).
\]
The constants are absolute. Choose the absolute constant \(c\) in the theorem sufficiently small. Since \(b=o(\log\ell)\), we then have \(T\le\ell^{1/4}\) on the supposed infinite counterexample sequence, for all sufficiently large \(\ell\). This is the new growing-ratio denominator bound. It covers *every* old low-blue positive residual, irrespective of how many distinct denominators occur. In particular none of them has inverse greater than \(C\), by the section 1 observation.

## 4. Strict endpoint and the old blue grid

We verify the other thresholds of the extension uniformly. If \(C_{b+1}=C\), then by (1)
\[
 M_{b+1}\le\ell C=M_b+J_b C<Q+P+L_b+bC<Q+k=k(b+1)
\]
for large \(\ell\). The last inequality uses \(k>\ell\), \(L_b=\ell^{o(1)}\), and \(P,b,C\) polylogarithmic. Since \(b+1\le\ell\), the canonical coloring at \(b+1\) contradicts the choice of \(a\). Hence \(C_{b+1}>C\).

Convert a maximizing residual at cap \(b\) to target 1 by adding \(y-1\) copies of \(y\) if its target was \(y>1\). The resulting witness for \(C_{b+1}\) must contain the denominator \(b\). If a multiple \(mb<P\) of \(b\) were blue, replace every occurrence of \(b\) by \(m\) copies of \(mb\). This gives an old all-blue low residual with inverse \(C_{b+1}>C\), already ruled out by the common-denominator observation. Thus every multiple of \(b\) below \(P\) is red. Every multiple \(Q+hb\) in \([Q,H)\) is consequently blue, because it is a sum of \(k-1\) copies of the red \(b\) and the red \((h+1)b<P\). Combining with the forced interval shows that every multiple of \(b\) in \([Q,N]\) is blue.

## 5. Quantifying the binary reserve and completing the extension

The large-cap construction in sections 1--4 of [Agent1's binary reserve](all-fixed-ratios-binary-reserve-agent1.md) gives, for all sufficiently large \(b\), an unreduced expression \(b/C=q/D_*\) with \(D_*\) a multiple of \(L_{b-1}\), a leading divisor \(v\mid D_*\), and smaller divisors \(u_i\mid D_*\) whose gaps \(v-u_i\) generate a semigroup containing all integers at least its conductor bound \(d_0\). The capacity condition is \(q\le v-d_0+1\). Importantly its explicit leading divisor satisfies
\[
 v=M\,2^{J(J+1)/2},\qquad
 M\mid L_{b-1},\quad J=2\lceil\log_2(b-1)\rceil+2,
\]
so \(\log v=O(b+(\log b)^2)=o(\log\ell)\). We need no small-cap finite checks in this unbounded subsequence.

For any integer \(t>v\), choose the integer \(d\in[d_0,d_0+q-1]\) congruent to \(tv\bmod q\); it is in the gap semigroup and \(d\le v\). Express it as a sum of at most \(d\) positive gaps, and fill up to \(t\) divisor choices with copies of \(v\), replacing one \(v\) by \(u_i\) per gap. The resulting divisors \(w_1,\ldots,w_t\) sum to \(tv-d\). Put
\[
 z_i^*=(D_*/w_i)(tv-d)/q .
\]
They are positive integers with reciprocal sum \(q/D_*=b/C\), and
\[
 (t-1)C/b\le z_i^*\le tvC/b.                            \tag{4}
\]
In particular the required number of terms is only bounded below by \(v+1=\ell^{o(1)}\); the old grid denominators \(b z_i^*\) are at most \(\ell v C=\ell^{1+o(1)}\) if \(t\le\ell\). These explicit bounds, rather than a fixed-\(b\) existential rounding threshold, are what permit the growing-ratio application.

Now extend the coloring to \([1,k\ell b-1]\) by making \([ka+1,Q-1]\) red and all newly introduced integers above \(N\) blue. No new red solution can occur: new red targets are below \(Q=kb\), and a sum using any newly red summand is at least \((k-1)b+P=H\), above all old red targets. A putative blue reciprocal target cannot be at least \(Q\), since \(\ell/(k\ell b-1)>1/Q\). Thus its target and every input below \(Q\) lie in \(W\), unchanged from the old coloring. Write \(t=\ell-j\) for the number of inputs \(z_i\ge Q\); \(j<P\) by positivity, so \(t>0\). Let \(C'\) be the inverse of the low residual.

If \(C'<C\), the common-denominator gap and (1) imply
\[
 tC'\le\ell C-\ell/T<Q,
\]
since \(Q>M_b-P-L_b\ge\ell C-bC-P-L_b\). This contradicts the high denominators being at least \(Q\). If \(C'>C\), the section 1 observation contradicts old avoidance. Therefore \(C'=C\).

Put \(\delta=t-Q/C\ge0\). If \(\delta<1\), then \(\delta\) is rational with denominator dividing \(D_b\), so \(1-\delta\ge1/D_b\). The identity
\[
 \sum_{i=1}^t(1-Q/z_i)=\delta
\]
shows that every \(z_i\le D_b Q<N\), since \(D_b b=\ell^{o(1)}<\ell a\). These denominators were already blue (they are at least \(Q\), and no original value in that range was recolored), a contradiction.

If \(\delta\ge1\), use (4) with \(t=\ell-j>v\) for all sufficiently large \(\ell\). The \(t\) high denominators \(b z_i^*\) sum reciprocally to \(1/C\), are at least \((t-1)C\ge Q\), and are at most \(\ell v C<N\). All are old blue multiples of \(b\), again a contradiction. The large-cap criterion applies whether or not \(C\) is integral. Alternatively, in the integral case the single denominator \(tC\) is already in \([H,N]\), by (1) and \(P\le C+1\) eventually.

The extension therefore avoids both solutions, yielding \(f\ge k\ell b>f\) since \(b>a=\lfloor f/(k\ell)\rfloor\). This contradiction proves the theorem, with a uniform threshold: if none existed, the above infinite sequence could be extracted.

## Scope and reproducibility

The triple identity is independent of the prior finite residual tables. An exact diagnostic [blue_triple_residual_agent34.py](../sims/blue_triple_residual_agent34.py) passed all 67,525 triples of distinct integers in [1,75] and 10,000 seeded large triples, using exact rational arithmetic and checking the constructive nonnegative counts, the count cap, and the cubic spacing bound. No numerical experiment is a proof premise.

The previous fixed-ratio result does not itself imply this growing window. The principal remaining obstacle to larger ratios is controlling the whole low-blue LCM without requiring the much stronger bound \(\log L_W=O(\log\ell)\), or finding a different extension mechanism. The present proof does not settle polynomially growing ratios or finite arities beyond the separate exact computations, and adds zero to the verified-original count.
