# Sokal Conjecture 1.4: a binary-decoration proof of all four difference inequalities

Agent 12, 2026-12-13. **Complete author-level candidate**, independent mathematical/source review and priority clearance pending. Original: A. D. Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, Conjecture 1.4, printed p.2605; arXiv:1106.1003v2 (p.2), https://arxiv.org/abs/1106.1003. We use Sokal's already proved Theorem 1.1 and identity (4.9a), not any of his conjectures.

## Theorem

Let \(\Theta(x,y)=\sum_{j\ge0}x^j y^{j(j-1)/2}\) and let \(\xi\in1+y\mathbb Z[[y]]\) be its unique formal leading root, i.e. \(\Theta(-\xi(y),y)=0\). Define integers \(c_m\) by \(\xi(y)=\prod_{m\ge1}(1-y^m)^{-c_m}\). For every \(m\ge1\),
\[
c_m>0,\quad\Delta c_m\ge0,\quad\Delta^2 c_m>0,\quad\Delta^3 c_m\ge0,\quad\Delta^4 c_m\ge0,
\]
where \(\Delta c_m=c_{m+1}-c_m\). This is the entire original conjecture. In fact the fourth difference is strictly positive except at \(m=2\).

## 1. Positive factorization with two binary decorations per letter

Write \(z=y\), and \((z;z)_j=\prod_{i=1}^j(1-z^i)\). Substituting \(x=-\xi\) in Sokal's proved partial-theta identity (4.9a) and dividing by \(\xi\) gives
\[
\xi^{-1}=1-\frac z{1-z}-H,\quad
H=\sum_{j\ge2}\frac{z^{j^2}\xi^{j-1}}{(z;z)_j\prod_{i=1}^{j-1}(1-z^i\xi)}.
\tag{1}
\]
Every denominator is a unit with geometric-series inverse. Sokal Theorem 1.1 gives \(\xi\succeq1\); all series comparisons below are coefficientwise. Put
\[
J=(1-z)H,\quad K=\frac{J}{1-2z}.
\]
Cancellation of the \(1-z\) factor in each denominator of (1) shows \(J,K\in z^4\mathbb N[[z]]\). Rearranging (1) yields
\[
\xi=\frac{1-z}{(1-2z)(1-K)}. \tag{2}
\]
The key extra assertion is
\[
M=(1-2z)J=(1-2z)^2 K\in z^4\mathbb N[[z]].
\tag{3}
\]
Indeed, (2) implies
\[
\frac{(1-2z)\xi}{1-z\xi}
=\frac{1-z}{(1-K)(1-z\xi)}
=\frac{1}{1-K}\left(1+\frac{z(\xi-1)}{1-z\xi}\right)\succeq0.
\]
Use this factor in every summand of \((1-2z)J\), leaving the nonnegative factors \(z^{j^2}\xi^{j-2}\), \(\prod_{i=2}^{j}(1-z^i)^{-1}\), and \(\prod_{i=2}^{j-1}(1-z^i\xi)^{-1}\). Thus (3) is exact, with \([z^4]M=1\). In particular
\[
K=\frac{M}{(1-2z)^2}. \tag{4}
\]
Interpret an alphabet with series \(M\) as positive-weight core letters (there are \(M_w\) distinct letters of weight \(w\)). Each letter of the alphabet \(K\) consists of such a core and an ordered pair of arbitrary finite binary strings; its weight is core weight plus the two string lengths. Only finitely many letters have any prescribed weight.

## 2. Necklace Euler identity and decomposition

For any positive-weight alphabet with counting series \(A\), let \(N_m(A)\) count its primitive cyclic words (rotation orbits of words that are not proper powers) of total weight \(m\). Then
\[
\frac1{1-A(z)}=\prod_{m\ge1}(1-z^m)^{-N_m(A)}. \tag{5}
\]
Indeed the formal logarithm on the left is \(\sum_{\ell\ge1}A^\ell/\ell\). Each \(d\)-fold repetition of a primitive cyclic word of length \(\ell_0\) and weight \(w\) has exactly \(\ell_0\) distinct ordered representatives and contributes \(z^{dw}/d\) at length \(d\ell_0\). Summing over primitive cycles and \(d\) gives the logarithm on the right. All sums are locally finite.

Let \(p_m=N_m(2z)\), the usual binary primitive-necklace numbers. Equations (2), (5) imply
\[
c_m=p_m-\mathbf1_{m=1}+N_m(K). \tag{6}
\]
We prove the stronger global coefficientwise inequality
\[
(1-z)^4\sum_{m\ge1} N_m(K)z^m\succeq0. \tag{7}
\]

Forget the binary decorations of a primitive \(K\)-necklace. Its core necklace is uniquely a power of a primitive core cycle \(u\) of length \(p\ge1\), weight \(w\ge4p\), repeated \(s\ge1\) times. Fix one ordered representative of \(u\). The rotations of the repeated core preserving its ordered representative are exactly the multiples of \(p\). Consequently decoration choices are cyclic words of length \(s\) over the alphabet of ordered \(r=2p\) binary strings (one pair per core position); the full word is primitive iff that length-\(s\) word has minimal cyclic period \(s\). The total core weight is \(sw\); decoration weight is total string length. By Möbius inversion on divisors of \(s\), the decoration series for primitive rotation orbits is
\[
F_{s,r}(z)=\frac1s\sum_{d\mid s}\mu(d)(1-2z^d)^{-rs/d}. \tag{8}
\]
Thus the left summation in (7) before multiplication is the sum of \(z^{sw}F_{s,2p}\) over primitive core cycles and \(s\ge1\). This sum is locally finite. The following lemma applies to every summand, including its initial zero coefficients before the core weight.

## 3. Uniform fourth-difference lemma

**Lemma.** For every integer \(r\ge2\) and \(s\ge1\), \((1-z)^4F_{s,r}(z)\succeq0\). If \(s\ge2\), all positive-degree coefficients are strictly positive.

For \(s=1\) this follows directly from
\[
\frac{(1-z)^4}{(1-2z)^r}
=\left(1+\frac{z^2}{1-2z}\right)^2(1-2z)^{-(r-2)}.
\]
Now \(s\ge2\); set \(N=rs\ge4\), and \(a_L(n)=2^n\binom{n+L-1}{n}\) for \(L\ge1,n\ge0\). The main term \(d=1\) in \(s(1-z)^4F\) has coefficient at \(z^n\) at least \(a_{N-2}(n)\) by the same factorization.

For \(n\ge5\), all \(n-j>0\) for \(0\le j\le4\), so any correction contributing in degree \(n\) has \(2\le d\le n\), \(d\mid s\), \(d\mid n-j\). Put \(k=(n-j)/d\). Since \(N/d\le N-2\), we have
\[
\frac{a_{N/d}(k)}{a_{N-2}(n)}
\le 2^{k-n}\prod_{i=k+1}^n\frac{i}{i+N-3}
\le 2^{k-n}\frac{k+1}{n+1}.
\]
Dropping the divisibility condition \(d\mid s\), the absolute sum of all nonmain contributions divided by \(a_{N-2}(n)\) is at most
\[
R_n=\sum_{d=2}^n\sum_{\substack{0\le j\le4\\d\mid n-j}}
\binom4j\,2^{(n-j)/d-n}\frac{1+(n-j)/d}{n+1}.
\tag{9}
\]
For \(5\le n\le19\), exact values are respectively
\[
9/16,45/112,9/32,3/16,1/8,31/352,15/256,5/128,
25/896,37/1920,105/8192,317/34816,473/73728,
687/155648,101/32768,
\]
all less than one. For \(n\ge20\), use \(k\le\lfloor n/2\rfloor\) and the binomial sum 16 to bound \(R_n\le16(n-1)2^{-\lceil n/2\rceil}<1\). The last inequality holds at 20 and 21 and propagates by increasing \(n\) by two (the denominator doubles while \(n-1\) increases by two). Hence strict positivity for \(n\ge5\).

For degrees 0–4, the contributions from the constant term of every \((1-2z^d)^{-N/d}\) cancel since \(\sum_{d\mid s}\mu(d)=0\). Let \(e_i\) be 1 if \(i\mid s\), and 0 otherwise. The remaining coefficients in degrees 0,1,2,3,4 (before dividing by \(s\)) are exactly
\[
\begin{array}{c|l}
0&0\\
1&2N\\
2&N(2N-6-e_2)\\
3&\frac43 N(N^2-3N+5)+4e_2N-\frac23e_3N\\
4&\frac23N(N^3-2N^2+5N-4)-e_2(N^2/2+7N)+\frac83e_3N .
\end{array}
\]
These follow by expanding \((1-z)^4\), noting \(\mu(2)=\mu(3)=-1,\mu(4)=0\). Each is positive for \(1\le n\le4,N\ge4\): in degree 3 use \(N^2-3N\ge4\); in degree 4 use \(N^3-2N^2\ge2N^2\) and \(\frac23(2N^2+5N-4)>N/2+7\). This proves the lemma and (7).

## 4. Binary baseline and all initial cases

For \(m\ge1\), \(p_m=\frac1m\sum_{d\mid m}\mu(d)2^{m/d}\). Set \(v_m=2^m/m\). The error satisfies
\[
|p_m-v_m|\le\frac1m\sum_{k=1}^{\lfloor m/2\rfloor}2^k<\frac{2^{m/2+1}}m.
\]
For \(n\ge5\), let \(D_4 f_n=f_n-4f_{n-1}+6f_{n-2}-4f_{n-3}+f_{n-4}\). Since \(v_m=\int_0^2 t^{m-1}dt\),
\[
D_4 v_n=\int_0^2 t^{n-5}(t-1)^4dt
\ge \frac{2^{n-4}-(3/2)^{n-4}}{16(n-4)}
\ge \frac{2^n}{512(n-4)} \quad(n\ge7).
\]
Meanwhile \(|D_4(p-v)_n|<32\,2^{n/2}/(n-4)\). For \(n\ge28\), \(2^{n/2}\ge 2^{14}=16384\) so \(D_4 p_n>0\). For \(13\le n\le27\), the exact \(D_4p_n\) are
\[
66,6,164,133,468,605,1588,2433,5496,9543,19728,36269,
72658,136980,270126,
\]
all positive. The pure binary contribution need not be positive at every smaller \(n\), but (6) and (7) now prove \(D_4 c_n>0\) for \(n\ge13\).

For the remaining \(5\le n\le12\), the exact coefficients
\[
(c_1,\ldots,c_{12})=(1,1,2,4,10,23,61,157,426,1163,3253,9172)
\]
give \(D_4c_n=3,0,15,15,82,180,590,1591\). They can be reproduced without any precomputed data: the defining equation yields \(\xi=1+\sum_{j\ge2}(-1)^j z^{j(j-1)/2}\xi^j\), a strict contraction in the \(z\)-adic filtration. Twelve iterations from 1 suffice modulo \(z^{13}\). If \(a_n=[z^n]\xi\), then the identity \(\xi(z)(z(\log\xi)'(z))=z\xi'(z)\) gives \(b_n=n a_n-\sum_{j=1}^{n-1}b_j a_{n-j}\), with \(b_n=\sum_{d\mid n}d c_d\); this determines the displayed integers uniquely. Likewise the finite binary checks above use \(2^n=\sum_{d\mid n} d p_d\).

We have therefore proved \(\Delta^4c_m=D_4c_{m+4}\ge0\) for every \(m\ge1\), strictly except at \(m=2\). The initial values \(c_1=1,\Delta c_1=0,\Delta^2c_1=1,\Delta^3c_1=0\) now imply the other four assertions by successive summation. QED.

## Scope and reproducibility

This is a finite-exception plus all-order elementary formal-series and necklace proof, not extrapolation from numerical tests. The only imported specialized facts are Sokal's proved (4.9a) and Theorem 1.1; the inverse Euler/necklace identity is proved above. The scalar certificates are in [Python](../sims/sokal_necklace12.py) and [Lean](../formal/SokalNecklace12.lean). The exact Python replay passes. Lean 4.36.0-rc2 strictly compiles eight named checks (only propext, Classical.choice, Quot.sound or no axioms); it checks literal defining series through degree 12, Euler relation, primitive-necklace recurrence through 27, both finite difference lists and correction bounds. The combinatorial/formal-series bridges and analytic integral estimate are prose, not end-to-end Lean.

The other original conjectures 1.5 (the inverse Euler transform of \(2-\xi^{-1}\)) and 1.6 (log-convexity of the ordinary coefficients) are not settled by this argument. No claim is made for them or for Sokal's separate three-variable conjectures.

Literature status: the published 2012 source explicitly poses all four difference orders and verifies through order 6999 only. Warnaar's later *Partial theta functions* survey (https://people.smp.uq.edu.au/OleWarnaar/pubs/Rama_Ency_Partial-theta.pdf, p.9) still describes the inverse-Euler conjecture as open. Prellberg, *The combinatorics of the leading root of the partial theta function* (https://webspace.maths.qmul.ac.uk/t.prellberg/papers/pub086pre.pdf), gives combinatorial interpretations of ordinary coefficients, not this binary-decoration Euler proof. Bounded public searches on 2026-12-13 for the title, Sokal Conjecture 1.4, inverse Euler transform, convexity and primitive necklaces found no previous all-order resolution. This is provisional novelty evidence, not final priority clearance. Exact arXiv v2 text and journal transcription checked; PDF screenshot endpoint returned an accessibility error.
