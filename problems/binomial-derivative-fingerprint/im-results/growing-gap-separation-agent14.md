# Growing-gap restrictions: fixed-ratio Subspace Theorem and symmetric transfers

Agent 14, 15 Dec 2026. **Author-level partial theorems; independent review pending.** These constrain unbounded positive fingerprint coincidences in the remaining low-reflected orientation, rather than asserting the unrestricted conjecture.

Keep the notation and exact identities of [weighted-transfer-agent14.md](weighted-transfer-agent14.md) and [fixed-gap-subspace-agent14.md](fixed-gap-subspace-agent14.md). Thus \(g=l-k,\ h=r-s,\ j=k-1-r-s,\ m=\min(h,j),\ M=\max(h,j),\ b=s+1,\ k=2b+m+M-1,\ q=x+s-l=k+t\). In the low orientation \(h=m<j=M\).

## 1. Fixed ratio, growing common multiplier

Fix relatively prime unequal positive integers \(G,H\), and set \(g=dG,\ h=dH\) with \(d\) a positive integer. For every fixed \(\varepsilon>0\), there are only finitely many positive signed coincidences satisfying
\[
 d\le k^{1/4-\varepsilon}.
 \tag{1}
\]
In particular a fixed unequal ratio cannot support an unbounded sequence with fixed gaps, subpolynomial common multiplier, or polynomial multiplier of exponent strictly below \(1/4\). The conclusion is ineffective, as it uses the Subspace Theorem.

To prove this, suppose \(k\to\infty\) along such coincidences, so \(d=o(k)\). Use \(S,A,B,Q,P_n\) as in section 1 of the fixed-gap note. Both \(A\) and \(-Q\) are roots of the same centered polynomial, with \(n=d(G+H)\) even. The normalized roots \(A/S\) and \(-Q/S\) stay in compact subsets of \((0,1)\) and \((-\infty,-1/2)\), respectively. Indeed \(A-B=j+g/2>0\), and \(A+B=S\), so \(A/S>1/2\). If \(B/S\to0\), taking \(d\)-th roots of the centered magnitude identity after division by \(S^{d(G+H)}\) yields left side tending to 1 and right side tending to 0: every factor of \(P_h(B)/S^h\) is at most \(B/S+O(d/S)\), while the other normalized factors remain bounded. This is impossible. The negative-root compactness follows from \(q\ge k+1\) and \(q+1<l(1+h/g)\), with \(g=o(k)\).

For \(J=dJ_0\) with fixed \(J_0\) and for \(z\) bounded away from zero, expand
\[
 \frac1d\log |P_J(Sz)|=J_0\log(S|z|)+O(d^2/S^2).
 \tag{2}
\]
In fact the centered offsets have zero sum and sum of squares \(J(J^2-1)/12\); their ratios to \(Sz\) are uniformly \(o(1)\), so the linear terms in the logarithms cancel and the sum of remainders is \(O(J^3/S^2)\). The same estimate at \(S+1/2\) gives
\[
 \frac1d\log P_g(S+1/2)=G\log S+G/(2S)+O(d^2/S^2).
\]
Since \(n\) is even and all factors in the normalized negative branch eventually have the same negative sign, the absolute-value logarithms of the exact root identity are valid. Both normalized roots \(z\) obey
\[
 \Phi(z):=(G+H)\log|z|-H\log(1-z)
      =G/(2S)+O(d^2/S^2).
 \tag{3}
\]
Their limits are the unique positive and negative real roots \(\alpha,\beta\) with \(0<\alpha<1,\ \beta<-1\) of \(|z|^{G+H}=(1-z)^H\). The derivative \(\Phi'(z)=(G+H-Gz)/(z(1-z))\) is nonzero at either limit. The reduced-gap rational-independence lemma of the fixed-gap note applies exactly to these \(\alpha,\beta\): \(1,\alpha,\beta\) are rationally independent, including when \(G+H\) is odd. Taylor expansion of (3) gives
\[
 A=S\alpha+c(\alpha)+O(d^2/S),\qquad -Q=S\beta+c(\beta)+O(d^2/S),
 \quad c(z)=\frac{G z(1-z)}{2(G+H-Gz)}.
\]
The important fact is that the algebraic constant terms are independent of \(d\).

Apply the same four independent real algebraic linear forms as in the fixed-gap note to \((K,U,V,W)=(2S,2A,-2Q,1)\). Their product is \(O(d^4/S)\), which under (1) is \(O(S^{-4\varepsilon})\); \(\|(K,U,V,W)\|\asymp S\asymp k\). The Subspace Theorem puts these vectors in finitely many proper rational subspaces. An infinite sequence in one of them would, after division by \(K\), give a rational relation among \(1,\alpha,\beta\), and its remaining constant coefficient must vanish since \(W=1\). This contradiction proves (1).

In the other direction, the anchor interval of length \(h=dH\) has endpoint \(T=l+q+h=O(k)\) for fixed ratio (because \(h<k,\ g/h=G/H,\ q+1<l(1+H/G)\)). Baker--Harman--Pintz therefore gives \(d=O(k^{21/40})\) for any sufficiently large coincidences. Thus the remaining unbounded fixed-ratio regimes must satisfy
\[
 k^{1/4-\varepsilon}<d=O(k^{21/40})
\]
for each fixed positive \(\varepsilon\), except for the balanced ratio which is already finite by A16 (other than the classical neighbor). This does not claim uniform exclusion throughout this band.

## 2. Symmetric magnitude transfer excludes a middle gap window

Suppose \(M\to\infty\) along magnitude equalities, with logarithmic exponents
\[
 m=M^{a+o(1)},\quad g=M^{c+o(1)},\qquad 0\le a<c<1.
\]
Then necessarily
\[
 c\le (1+2a)/3\quad\text{or}\quad c\ge (2+a)/3 .
 \tag{4}
\]
This theorem needs no positive-anchor identity and applies also when \(m\) stays bounded.

By \(g/m\to\infty\) and the magnitude crossing bounds, \(b<4M\). In fact \(b=o(M)\), since otherwise \(\log U=O(m)\) whereas \(\log V\gg g\) along a subsequence. Here \(g=o(M)\) and \(m=o(M)\). Also \(b/m\to\infty\): if \(b=O(m)\) along a subsequence, \(\log U\ge m\log(1+M/(b+m))\gg m\log M\), while \(\log V\le bg/M=o(m)\). Thus the equality \(\log U=\log V\) becomes
\[
 \frac{bg}{M}\sim m\log(M/b),\qquad b=M^{1+a-c+o(1)}.
 \tag{5}
\]
The first equivalence uses \(b,g,m=o(M)\) for the V factors and \(b/m\to\infty,\ b=o(M)\) for the U factors. For the exponent, take logarithms of (5), using \(0<\log(M/b)\le\log M\) tending to infinity.

Put \(u=\min(b,g)\), \(v=\max(b,g)\). The exact symmetric magnitude identity is
\[
 (b+M)_{m+u}=(b)_m(b+M+m+v)_u.
 \tag{6}
\]
It is the original magnitude identity when \(g\le b\), and follows by canceling the common factors when \(b\le g\). Apply the weighted transfer to the disjoint blocks \(A=(b+M)_{m+u}\), \(B=(b+M+m+v)_u\), multiplier \(C=(b)_m\). Its parameters are \(n=N=m+u,\ D=m+2u-1,\ P=m+u+v-1\). Both \(u,v\) have logarithmic exponents strictly between \(a\) and 1, so \(m/u=M^{-\eta+o(1)}\) for some \(\eta>0\), \(\log Z=O(\log M)\), and \(\log C/n=o(1)\). The transfer bound (2) in the weighted note, after division by \(n\), now gives the **constant-factor** bound
\[
 \log M\le 2\log v-\log u+O(1),\qquad M u=O(v^2).
 \tag{7}
\]
Indeed \(D/n=2+O((m+1)/u)\), \(P=O(v)\), \(n\asymp u\); the coefficient error times \(\log M\) is \(o(1)\). The O-constant may depend on the exponents and the sequence, not on \(M\).

Writing \(b\)'s exponent as \(1+a-c\), (7) gives \(1\le 2\max(c,1+a-c)-\min(c,1+a-c)\). Equivalently \(\min(c,1+a-c)\le(1+2a)/3\), exactly (4). In particular the middle exponent \(c=(1+a)/2\) is impossible for \(a<1\).

## 3. Stronger two-equation separation in the low orientation

In the setting of section 2, suppose in addition there is a positive anchor and \(h=m\). Then, since \(k\sim M\), \(q+1<l(1+m/g)\) yields \(t=o(M)\). The exact anchor identity in the form
\[
 \prod_{i=0}^{g-1}\frac{k+t+1+i}{k+1+i}
  =\prod_{i=0}^{m-1}\frac{q+l+1+i}{q+g+1+i}
\]
gives \(gt/(mM)\to\log 2\) by taking logs: the left logarithm is \((1+o(1))gt/M\), and the right logarithm is \((1+o(1))m\log2\). Consequently
\[
 t=M^{1+a-c+o(1)},\qquad b/t\sim\frac{\log(M/b)}{\log2}\to\infty .
\]
Interchanging \(g,t\) in the exact anchor factorial identity is allowed: with \(u'=\min(g,t),v'=\max(g,t)\),
\[
 (k+v'+1)_{u'+m}=(k+1)_{u'}(2k+g+t+1)_m .
\]
Use the first two blocks as transfer A and B, and the last as multiplier C. The same calculation as (7) gives \(M u'=O(v'^2)\).

There are now two separated alternatives (the equality \(c=(1+a)/2\) was excluded):
* If \(c<(1+a)/2\), then \(g\ll t\ll b\) in the sense \(g/t\to0,\ t/b\to0\). Anchor transfer yields \(Mg=O(t^2)\), and hence \(g^3=O(m^2M)\).
* If \(c>(1+a)/2\), then \(t\ll b\ll g\), and magnitude transfer yields \(Mb=O(g^2)\). With (5) this gives \(m M^2\log(M/b)=O(g^3)\).

Thus the middle separation includes a logarithmic strengthening on the upper branch and removes the logarithmic loss on the lower branch. These are restrictions along logarithmically separated sequences; not uniform explicit constants valid in every finite case.

For completeness, in the distinct regime \(g=M^{c+o(1)}\) with \(c>1\) and \(m=M^{a+o(1)},a<1\), the magnitude equation forces
\[
 \frac b m\longrightarrow\frac{1-a}{c-1}.
\]
Indeed \(b<4M\); upper and lower integral estimates on \(\sum_{i<g}\log(1+b/(b+m+M+i))\) give \((c-1+o(1))b\log M\), while \(\log U\le m\log M+O(m)\) first gives \(b=O(m)\). Then \(\log(b)_m=m\log m+O(m)\) (use \(m!\le(b)_m\le((C+1)m)^m\)), and \(\log U=(1-a+o(1))m\log M\). In the low orientation, \(g<km\) and the weighted transfer on the long anchor give \(c\le\min(1+a,2-a)\); the latter uses \(l/k\to\infty,\ t=o(m)\), \(A=(l+1)_{m+t}\), \(B=(l+k+t+1)_m\), \(C=(k+1)_t\), and \(P=O(M)\). BHP on the positive anchor gives \(a\le21c/40\).

## 4. Prime-free symmetric blocks: stronger excluded middle window

In section 2, the entire block A=(b+M)_{m+u} in (6) is prime-free for all sufficiently large M. Indeed any prime p in A exceeds all factors of (b)_m; all factors of B=(b+M+m+v)_u strictly exceed p, yet are less than 2p since b,m,u,v=o(M). Thus p cannot divide either right-hand factor. The endpoint of A is asymptotic to M, so the Baker–Harman–Pintz short-prime-interval theorem forces
\[
 m+u=O(M^{21/40}).
\]
In particular, min(c,1+a-c)<=21/40. Combining with (7), the magnitude equality alone requires
\[
 c\le\min\{(1+2a)/3,21/40\}
 \quad\text{or}\quad
 c\ge\max\{(2+a)/3,1+a-21/40\}.
\]
This strictly strengthens the earlier middle-window exclusion whenever a>23/80. For a>21/40 the entire regime a<c<1 is impossible, already from the symmetric magnitude identity.

There is an analogous prime-free block in the low positive-anchor equation of section 3: A'=(k+v'+1)_{u'+m}, B'=(k+1)_{u'}, C'=(2k+g+t+1)_m. By the strict middle separation, v'/u' grows by a positive power, and m/u' tends to zero by a power; hence v'>u'+m for all sufficiently large M. Any prime p in A' exceeds every factor of B'. The factors of C' exceed every factor of A', but are less than 2p, because the largest factor of C' is 2k+u'+v'+m<2(k+v'+1). This proves A' is prime-free and gives m+u'=O(M^{21/40}) as well. These are constant-factor short-interval restrictions in addition to the transfer inequalities (7) and section 3. No effective numerical threshold is asserted for the BHP exponent.

In particular, for a<c<1 the low positive orientation is reduced to the two disjoint branches above, together with the strengthened logarithmic necessary conditions of section 3; this is not a full exclusion of the two branches.

## 5. Fixed anchor excess, unbounded displacement

Fix a positive integer t. Along any unbounded positive non-neighbor sequence with h tending to infinity and this fixed t, the high-reflected classification reduces to h=m<j=M. Then
\[
 \frac{l}{k}\log\frac{l}{k}\sim\frac ht,\qquad
 g\sim\frac{kh}{t\log h},\qquad
 \frac bh\sim\frac{\log(M/h)}{\log h},\qquad
 k\sim M,\qquad h^2=O_t(M\log h).
\tag{8}
\]
Thus fixed anchor excess imposes the stronger uniform square-root (up to logarithm) displacement bound, even without fixing the degree gap or a polynomial growth exponent.

Indeed the exact anchor (l+1)_{h+t}=(k+1)_t(l+k+t+1)_h, after taking logarithms and canceling, gives
\[
 \sum_{i=1}^t\log\frac{l+i}{k+i}
 =\sum_{i=1}^h\log\left(1+\frac{k}{l+t+i}\right).
\]
Since h<k, bounded l/k along a subsequence would bound the left side while forcing the right side to infinity. Hence l/k tends to infinity, and all the h right summands are uniformly asymptotic to k/l. The left side is asymptotic to t log(l/k), proving the first relation and then g~kh/(t log h). In particular g/h tends to infinity, since k/h tends to infinity by weighted separation.

The magnitude crossing bound for g>h gives b<4M, hence k=Theta(M). By the preceding g estimate, log(g/M)~log h. The equality log U=log V has log U=O(h log M). For V, use log(1+b/(b+h+M+i))>=b/(2b+h+M+i), sum over i=0,...,g-1, and bound the harmonic sum below by its integral. This yields log V>= (1+o(1))b log(g/M), so b=O(h log M/log h). Since the full-gap separation gives h<M^0.7 eventually, b=o(M) and k~M. The same integral estimates (upper bound log(1+z)<=z and lower bound just used) now give log V~b log h. Meanwhile
\[
 \log U=h\log M-\log(b)_h+o(h).
\]
The lower bound (b)_h>=h! and upper bound (b)_h<=(b+h)^h, with b+h=O(h log M), give log(b)_h=h log h+O(h log log M). Because log(M/h)>=0.3 log M, this proves log U~h log(M/h), and hence the asserted b/h asymptotic.

Finally, when h<=sqrt(k), the last bound in (8) holds directly. On the remaining subsequence h>sqrt(k), apply the weighted block transfer lemma to A=(l+1)_{h+t}, B=(l+k+t+1)_h, C=(k+1)_t. Here n=N=h+t, D=2h+t-1, P=k+h+t-1=O(k); the two blocks are disjoint since k>h. Also l<k(h+1)=O(k^2) and log N>= (1/2)log k. Thus the valuation overhead is O(n), log C/n=o(1), and the ratio D/n=2+O_t(1/h) contributes only O(1) to the divided logarithmic estimate. The transfer gives log l<=2 log k-log h+O_t(1), or l=O_t(k^2/h). Combine with l~kh/(t log h) and k~M to obtain h^2=O_t(M log h). This completes the fixed-t restrictions. The two effective exclusions for h=1,t=1 or 2 are separate manuscripts and do not follow from these unbounded-displacement asymptotics.

## Status

The results narrow the variable-gap parameter space and extend fixed-gap finiteness to growing multipliers. They use classical Ljunggren/Schmidt theorems only through the fixed-gap note, and the same BHP and weighted valuation lemma as the earlier work. They do not prove that the remaining low-reflected region has no non-neighbor coincidence. No new original problem count.
