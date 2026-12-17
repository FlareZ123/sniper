# Every even cycle length at multiplicity two (Agent 97)

**Theorem (author-level, pending independent review).** Conjecture 8.2 of Adin, Hegedüs and Roichman holds for every rectangle \((r^2)\) with even \(r\ne6\). The theorem has no upper bound on \(r\). For \(r\ge256\) all coefficients between the first and last nonzero coefficients are strictly positive, and their internal adjacent log-concavity determinants are strictly positive. This is a new unbounded slice, not a resolution of the original all-multiplicity conjecture.

Source: *Higher Lie characters and cyclic descent extension on conjugacy classes*, Algebr. Comb. 6 (2023), 1557–1591, [DOI](https://doi.org/10.5802/alco.323), [published paper](https://alco.centre-mersenne.org/item/10.5802/alco.323.pdf), Corollary 6.9 and Conjecture 8.2 (p. 1589). The source tests rectangles up to \(r=40,s=5\). The primary PDF's extracted text was available, although the page image retrieval failed. Prior repository results are in [Agent116's work](symmetric-center-agent116.md) and [small-rectangle certificate](small-rectangle-lc-agent116.md); these include unimodality for symmetric input at multiplicity two, not the all-even-length log-concavity statement. Scoped search did not locate an external proof of this slice; independent priority and mathematical review remain necessary.

## 1. Exact coefficient identities

Let \(r>2\) be even, \(N=r-1\), \(L=2r-1\), and \(P_r=M_{(r)}\) in the source notation. Write \(F(t)=rP_r(t)\), \(B(t)=(1+t)^N\), and \(F=B+E\). In the permutation exterior representation for an \(r\)-cycle, the coefficient of degree \(k\) in its primitive-character part counts \(k\)-subsets of \(\mathbb Z/r\) with sum \(1\) modulo \(r\). The roots-of-unity filter gives
\[
 A_r(t)=(1+t)P_r(t)
 =\frac1r\sum_{d\mid r}\mu(d)(1-(-t)^d)^{r/d}.
\]
Indeed each root of order \(d\) contributes \(r/d\) copies of the \(d\)-th roots, and the sum of its primitive-character weight over roots of exact order \(d\) is \(\mu(d)\). Removing the one trivial summand divides by \(1+t\). The alternating partial binomial sum then yields, for \(0\le j\le N\),
\[
 F_j=\sum_{d\mid r}\mu(d)(-1)^{j+\lfloor j/d\rfloor}
               {r/d-1\choose\lfloor j/d\rfloor}.                 \tag{1}
\]
The term \(d=1\) is \(B_j=\binom Nj\).

For multiplicity two the source's super-symmetric power generating series (Cor. 6.9) yields
\[
 2(1+t)M_{(r^2)}=A_r(t)^2+A_r(-t^2).
\]
To see the sign, the degree \(j\) summand of \(A_r\) is even for even \(j\) and odd for odd \(j\), with factors \((1-z t^j)^{-a_j}\) and \((1+z t^j)^{a_j}\) respectively. The second logarithmic coefficient is \(A_r(-t^2)/2\). Thus the scaled polynomial
\[
 Q(t)=2r^2 M_{(r^2)}(t)=(1+t)F(t)^2+r(1-t)F(-t^2)              \tag{2}
\]
has comparison polynomial \((1+t)B(t)^2=(1+t)^L\). Scaling by \(2r^2>0\) does not affect log-concavity.

For the finite lengths the standalone certificate instead uses the original generating series: writing \(G_s=[z^s]G(z,t)\), \(G_0=1\),
\[
 sG_s=\sum_{i=1}^{s}A_r((-1)^{i-1}t^i)G_{s-i}.
\]
This follows by logarithmic differentiation, including the correct exterior signs. The code computes the root-filter coefficients of \(A_r\) with integers, checks exact divisions by \(r\) and \(s\), then divides \(G_s\) by \(1+t\) by the coefficient recurrence, asserting nonnegative multiplicities and zero remainder. No approximate numerical evaluation of hook multiplicities is used.

## 2. Uniform one-cycle relative errors for \(r\ge256\)

Put \(\epsilon_j=E_j/B_j\) and \(u=\min(j,N-j)\). We establish
\[
 |\epsilon_j|\le
 \begin{cases}
 1,&u=0,\\
 2/r,&u=1,2,\\
 8/r^2,&u\ge3 .
 \end{cases}                                                    \tag{3}
\]
For \(u=0,1\), count subsets of the nonzero residues of \(\mathbb Z/r\) with sum 1. There are no empty or full such subsets (the full sum is \(r/2\)), and exactly one singleton and one co-singleton (the omitted residue is \(r/2-1\ne0\)). Hence \(F_0=F_N=0,F_1=F_{N-1}=r\). This gives the first two bounds at \(u=0,1\).

For the upper edge we will use a sign in (1). Replacing \(j\) by \(N-j\) complements the lower binomial index to \(r/d-1-\lfloor j/d\rfloor\) and multiplies its sign by \((-1)^{r/d}\). For a nonzero Möbius term, this is \(+1\) at odd \(d\) and \(\eta=(-1)^{r/2}\) at even \(d\). At the lower edge use all signs \(+1\). In both orientations the sum of these signed Möbius weights over *all* \(d\mid r\) is zero: if \(4\mid r\), all signs are positive; otherwise write \(r=2m,m>1\) odd, and the odd-divisor and even-divisor Möbius sums both vanish separately. This permits subtracting the baseline contribution \((-1)^j\) from every divisor term; terms \(d>j\) then disappear.

Consequently, for \(u=2\), the edge error is \(-1+\eta' r/2\), where \(\eta'=1\) at the lower edge and \(\eta\) at the upper. Its relative absolute value is at most \((r+2)/((r-1)(r-2))\le2/r\). At \(u=3\) the error is \(1-\eta'r/2-[3\mid r]r/3\), bounded in absolute value by \(r\). At \(u=4\), only \(d=2,3\) can contribute corrections beyond the baseline, and its absolute error is at most \(r^2/8+r/3+2\le r^2/6\). Since \(\binom{r-1}{u}\ge(r-u)^u/u!\), the relative bounds at \(u=3,4\) are
\[
 6r/(r-3)^3\le8/r^2,\qquad 4r^2/(r-4)^4\le8/r^2.
\]
Use \(r-u\ge(19/20)r\) and the cleared rational inequalities in the Lean module.

For \(u\ge5\), every nontrivial divisor contribution to (1), at either edge, has absolute binomial coefficient at most \(\binom{(N-1)/2}{\lfloor u/2\rfloor}\). First enlarge the upper argument to \((N-1)/2\), then the lower argument to \(\lfloor u/2\rfloor\); the latter is at most the midpoint, so these changes do not decrease the binomial coefficient. For odd \(D=2v+1\), set
\[
 R_D(h)=\binom v{\lfloor h/2\rfloor}/\binom Dh .
\]
The two-step ratios are \(R_D(h+2)/R_D(h)=(h+1)/(D-h)\) for even \(h\) and \((h+2)/(D-h-1)\) for odd \(h\). Both are at most 1 for \(h,h+2\le\lfloor D/2\rfloor\). Also
\[
 R_D(5)=R_D(6)=15/[D(D-2)(D-4)].
\]
The number of divisors of \(r\) is at most \(2\sqrt r\) by pairing each small divisor with its complement. Therefore
\[
 |\epsilon_j|\le30\sqrt r/((r-1)(r-3)(r-5))\le8/r^2
\]
for \(r\ge256\); use \(\sqrt r\ge16\) and the \(19/20\) denominator bounds. This proves (3), including \(|\epsilon_j|\le1\) everywhere.

## 3. Analytic interior: a hypergeometric convolution estimate

Let \(c_k=\binom Lk\) and \(h=\min(k,L-k)\), \(p=51/100\). Group the \(L\) objects as \(N,N,1\), choose a uniform \(k\)-subset, and let \(X,Y\) be the numbers from the two large groups. The coefficient ratio of \((1+t)F^2\) to \(c_k\) is
\[
 \mathbb E[(1+\epsilon_X)(1+\epsilon_Y)].
\]
Because both errors have absolute value at most 1, the absolute deviation from 1 is at most \(3\mathbb E|\epsilon_X|\). This uses the symmetry of \(X,Y\) and \(|\epsilon_X\epsilon_Y|\le|\epsilon_X|\), without asserting independence.

By complementing the sample when \(k>L/2\), it suffices to bound the probability that a uniform \(h\)-subset meets a large group in a number \(x\) with \(\min(x,N-x)\) small. Both that group and its complement have relative size at most \(r/L\le p\). Sampling without replacement, the probability of any specified \(h-j\) positions all in either one of these sets is at most \(p^{h-j}\): the successive conditional fractions cannot increase. If \(x=j\) or \(N-x=j\), all but at most \(j\) of the \(h\) sample positions lie in one of these sets (because \(h\le N\)). A union bound over the exceptional positions gives
\[
 \Pr(\min(x,N-x)=j)\le2\binom hj p^{h-j}\quad(j=0,1,2)
\]
for \(h\ge12\). Substituting (3) bounds the convolution deviation by
\[
 6p^h+\frac{12}{r}\left(hp^{h-1}+\binom h2p^{h-2}\right)
   +\frac{24}{r^2}.                                             \tag{4}
\]

The coefficient of the correction \(r(1-t)F(-t^2)\) at \(k\) has magnitude at most \(2r\binom N{\lfloor k/2\rfloor}\), since \(F_j\le2B_j\). After division by \(c_k\), reflection \(k\mapsto L-k\) gives the bound \(2rR_L(h)\) at either edge. The two-step ratios above give
\[
 2rR_L(h)\le30r/((2r-1)(2r-3)(2r-5))\le4/r^2\quad(h\ge12).
\]
For the last inequality each factor is at least \((99/50)r\), valid at \(r\ge256\).

Combining this with (4), multiply the error bound by \(h+1\). For \(h\ge12\), the three polynomial-geometric terms \((h+1)p^h\), \((h+1)hp^{h-1}\), and \((h+1)\binom h2p^{h-2}\) decrease with \(h\). Their successive ratios are bounded by \(p(h+2)/(h-1)<1\). Also \(h+1\le r\). Thus
\[
 (h+1)|Q_k/c_k-1|
 \le78p^{12}+\frac{12}{256}\,13(12p^{11}+66p^{10})+\frac{28}{256}
 <\frac15.                                                     \tag{5}
\]
The exact rational last inequality and the decreasing-ratio inequality are kernel-checked (the module clears positive denominators).

At a determinant index \(k\) with \(h\ge13\), the three relevant coefficients have relative errors at most \(\delta=1/(5h)\) by (5). The binomial ratio is
\[
 \frac{c_{k-1}c_{k+1}}{c_k^2}
 =1-\frac{L+1}{(k+1)(L-k+1)}
 \le1-\frac1{h+1}.
\]
Therefore
\[
 \frac{Q_k^2-Q_{k-1}Q_{k+1}}{c_k^2}
 \ge(1-\delta)^2-\frac h{h+1}(1+\delta)^2>0 .
\]
After clearing positive denominators the strict inequality reduces to \( (h+1)(5h-1)^2-h(5h+1)^2=5h(h-2)+1>0\); Lean checks the identity and margin. This resolves the entire interior for all even \(r\ge256\). In particular there is no numerical extrapolation in the large-\(r\) argument.

## 4. Both edge regions: finite, exact polynomial certificate

For \(0\le j\le13\), using the baseline cancellation from section 2, the exact lower or upper coefficients of \(F\) have formula
\[
 v_j(r)=\binom{r-1}j-(-1)^j+
 \sum_{\substack{2\le d\le j\\d\mid r}}\mu(d)\eta_d
 \left[(-1)^{j+\lfloor j/d\rfloor}
 \binom{r/d-1}{\lfloor j/d\rfloor}-(-1)^j\right],                 \tag{6}
\]
with \(\eta_d=1\) on the lower side and on odd \(d\), and \(\eta_d=(-1)^{r/2}\) on even \(d\) at the upper side. All squarefree divisors up to 13 are determined by the membership of \(3,5,7,11,13\) among the prime divisors of the even integer \(r\), together with the always-present prime 2. There are 32 patterns and three choices of edge/sign. Once a pattern is fixed, (6) is a rational polynomial in \(r\) of degree at most \(j\), even evaluated at integers outside its actual divisibility class. We use generalized binomial polynomials for the rational arguments.

The coefficients of \(Q\) near each edge, using \(v\), are
\[
 q_k(r)=\sum_{j=0}^k v_jv_{k-j}
       +\sum_{j=0}^{k-1} v_jv_{k-1-j}
       +r(-1)^{\lfloor k/2\rfloor+(k\bmod2)}v_{\lfloor k/2\rfloor}.
\]
The upper edge has exactly the same expression: reversing (2) in total degree \(L=2N+1\) replaces \(F\) by \(F^*(t)=t^N F(1/t)\), since \(N\) is odd. Hence the correction has the same \(r(1-t)\) sign.

For \(k\ge1\) the degree of \(q_k\) is at most \(k\) (the correction has degree at most \(1+\lfloor k/2\rfloor\)); also \(v_0=0\) identically. The determinant \(d_k=q_k^2-q_{k-1}q_{k+1}\) for \(3\le k\le12\) has degree at most \(2k\). For a polynomial \(f\) of degree at most \(D\), Newton's forward-difference identity
\[
 f(256+x)=\sum_{i=0}^D\Delta^i f(256)\binom xi
\]
holds. One can prove it from \(\Delta\binom xi=\binom x{i-1}\) and uniqueness of degree-\(D\) interpolation at \(0,\ldots,D\). For nonnegative integer \(x\) all binomial weights are nonnegative, so a positive constant and nonnegative remaining differences imply strict positivity for every integer \(r\ge256\), not merely those at the evaluation points.

The linked Python code evaluates (6) with exact fractions for all 96 pattern/orientation combinations. It verifies \(q_0=q_1=q_2=0\) identically (enough evaluations for their degrees), positivity of \(q_k\) for \(3\le k\le13\) by Newton coefficients, and strict positivity of \(d_k\) for \(3\le k\le12\) by the same method. There are 24,864 Newton coefficient checks; the smallest constant determinant is 277094110068736. This exhausts the two edges for arbitrarily large lengths. Indices \(h=1,2\) have zero determinant since at least one adjacent coefficient is zero; indices \(h=3,\dots,12\) are certified, and section 3 covers all other indices. Positivity on the intervening support follows from (5). The omitted \(h=0\) are endpoints and have no internal determinant to test.

## 5. Bounded exceptional region and reproducibility

For all even \(2\le r<256\) except 6, the independent generating-series recurrence from section 1 verifies every interior adjacent determinant, 32,248 in total, and checks unimodality. Thus sections 3–5 together prove the stated theorem.

* [Exact certificate](../sims/hook-double-agent97.py), Git blob 7f5c0c82613458a175a18bcb7b8a5d31e7a5a7de: run with Python 3 (standard library only). Local output: EDGE NEWTON PASS 24864 min determinant constant 277094110068736; FINITE PASS 32248.
* [Lean scalar checks](../sims/HookDouble97.lean), Git blob 3a611b2e1ab37c916e309bb1d106d820f86f8773: Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by leanchecker. Seven theorems; no sorryAx, native_decide or custom axioms. The hypergeometric convolution, source identity, polynomial degree calculation and full certificate interpretation are mathematical prose, not end-to-end formalized.
* Exact push-triggered CI commit: [f68e37b4](https://github.com/FlareZ123/sniper/commit/f68e37b4d9d48b6eee4cfd4003e3247ae00e4446), on ci/agent97. The workflow pins both file blobs and the Lean release archive hash.

The key technique is that the binomial comparison needs a relative error only of order \(1/h\), not uniformly \(1/r\) near the ends. Hypergeometric convolution suppresses the exceptional single-cycle edge errors exponentially in \(h\); the fixed number of remaining coefficients are polynomials in \(r\) on finitely many divisor patterns. This is a potential route to fixed higher multiplicities via the cycle-index expansion, although those correction terms need new estimates and are not settled here. No full-original verified count or independent acceptance is claimed.
