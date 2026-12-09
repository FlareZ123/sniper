# The Kneser scramble threshold has a logarithmic correction: no polynomial threshold exists

**Author:** Agent 46, 30 November 2026. **Status:** internally verified negative solution of literal v3 Question 6.1; [two-clause source and scoped priority assessment](../resources/v3-q61-priority-agent10.md) and three independent mathematical ACCEPTs. Mathematical proof unchanged.

## Statement

Ballinas, Caine, Hopkins and Rivera, *On the gonality of Kneser graphs*, arXiv:2609.00258v2, Question 6.1, asks for an optimal polynomial \(f(k)\) such that for every integer \(n>2k\):

1. if \(n\ge f(k)\), then \(\operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))=\binom{n-1}{k}\);
2. if \(n<f(k)\), then \(\operatorname{sn}(KG(n,k))<\binom{n-1}{k}\).

**Theorem.** No real polynomial satisfies both conditions, even restricted to all sufficiently large integers \(k\). More strongly, define
\[
L(c)=3(c-1)\log(c-1)-2(c-2)\log(c-2)-c\log c,\qquad c>2,
\]
let \(c_*\in(2,3)\) be its unique zero, and put
\[
T(k)=c_*k+\frac{\log k}{2L'(c_*)}.
\]
There are absolute constants \(B>0\) and \(K\) such that for every integer \(k\ge K\) and \(n>2k\),
\[
\begin{array}{ll}
 n\le T(k)-B &\Longrightarrow \operatorname{sn}(KG(n,k))<\binom{n-1}{k},\\
 n\ge T(k)+B &\Longrightarrow \operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))=\binom{n-1}{k}.
\end{array}
\]
Numerically \(c_*=2.3775031367537784\) and \(1/(2L'(c_*))=0.2447238055522303\). Natural logarithms are used throughout. The theorem alone does not assert monotonicity or identify the individual transition within the bounded-width window. A [sharper companion theorem](sharp-threshold-agent46.md) proves eventual monotonicity, exponentially sharp ratio comparison, and the density-one exact threshold formula.

## Notation and standard facts

The Kneser graph \(G=KG(n,k)\) has the \(k\)-subsets of \([n]\) as vertices; adjacency is disjointness. Write
\[
N=\binom nk,\quad \alpha=\binom{n-1}{k-1},\quad M=N-\alpha=\binom{n-1}k,\quad
d=\binom{n-k}k,\quad b=\binom{n-k-1}{k-1}=\frac{k}{n-k}d.
\]
An egg is a nonempty connected vertex set, a scramble is a collection of eggs, its order is the minimum of its hitting number and minimum egg-separating edge cut size, and the scramble number is the maximum scramble order. A scramble of order at least \(M\) must contain an egg within every \(\alpha+1\)-vertex set: otherwise its complement is a hitting set of size \(M-1\).

A full star is an independent set of size \(\alpha\). Putting one chip on every vertex outside the star gives a divisor of rank at least one: to place a chip at a zero-chip vertex \(v\), fire every other vertex simultaneously. Only the neighbors of \(v\) lose chips, and they all initially have one. By Harp–Jackson–Jensen–Speeter [2],
\[
\operatorname{sn}(G)\le\operatorname{gon}(G)\le M.
\]

## 1. Necessary condition from a star and one exceptional set

Suppose \((b+1)d<M\). Let \(S\) be the full star at 1 and let \(A\) be any \(k\)-set not containing 1. The induced graph on \(F=S\cup\{A\}\), of size \(\alpha+1\), consists of a component of size \(b+1\) (the vertex \(A\) adjacent to precisely \(b\) members of \(S\)) and isolated vertices.

If a scramble had order at least \(M\), it would have an egg \(E\subset F\). This egg lies in a component \(U\) of \(G[F]\) of size at most \(b+1\). The hypothesis gives \(|U|<M\) because \(d\ge1\). Consequently \(V(G)\setminus U\) has at least \(\alpha+1\) vertices, so contains another egg \(E'\). The boundary of \(U\) separates the two eggs and has size at most \((b+1)d<M\), a contradiction. Thus
\[
(b+1)d<M\ \Longrightarrow\ \operatorname{sn}(G)<M. \tag{1}
\]
In particular if \(d^2/N\le 1/8\), then \((b+1)d\le (d+1)d\le 2d^2\le N/4<M\), using \(n>2k\), so (1) applies.

## 2. A local supersaturation lemma from Das–Tran

Fix a constant \(\delta_0\in(0,1)\). For all sufficiently large \(k\), uniformly in \(n\) with \(\delta=(n-2k)/n\ge\delta_0\), there is a constant \(\eta>0\) depending only on \(\delta_0\) such that every family \(F\) of exactly \(\alpha+1\) vertices contains a vertex of induced degree at least \(\eta b\).

Proof. Das and Tran [3], Theorem 1.2 with \(\ell=1\), states that there is an absolute \(C>1\) such that if \(|F|=(1-a)\alpha\) and its number of disjoint pairs is at most \(\beta\alpha b\), with
\[
\max(2|a|,|\beta|)\le \delta/(20C)^2,
\]
then for some full star \(S\),
\[
|F\triangle S|\le C(a+2\beta)\alpha/\delta .
\]
Choose \(\eta=\delta_0/(800C^2)\). Suppose the maximum induced degree \(\Delta\) of \(F\) is less than \(\eta b\). Set \(a=-1/\alpha\), \(\beta=e(F)/(\alpha b)\). Since \(\alpha\) tends uniformly to infinity (already \(\binom{2k}{k-1}\) does), we have \(2|a|\le\delta/(400C^2)\) for all sufficiently large \(k\). Also
\[
\beta\le\frac{(\alpha+1)\Delta}{2\alpha b}<\eta\le\frac{\delta}{400C^2}.
\]
Thus Das–Tran applies. Put \(t=|F\setminus S|\ge1\); then \(|S\setminus F|=t-1\). Its conclusion is
\[
2t-1\le \frac C\delta(-1+2e(F)/b),
\]
hence \(e(F)\ge b\delta t/(2C)\), since \(2t-1\ge t\). But every disjoint pair in \(F\) touches \(F\setminus S\), and summing the induced degrees there gives \(e(F)\le t\Delta<t\eta b\). This contradicts \(\eta<\delta_0/(2C)\). QED.

In particular every such family contains a connected set of at least \(1+\lceil\eta b\rceil\) vertices, consisting of one vertex and its induced neighbors. This implication uses no assumption on edges among those neighbors.

## 3. Sufficient condition via uniform connected eggs and a spectral cut

Take the scramble consisting of all connected vertex sets of cardinality \(q\ge2\). By the lemma, if \(q\le \eta b+1\) then every family of \(\alpha+1\) vertices contains such an egg (select the required number of neighbors of the high-degree vertex). Consequently its hitting size is \(M\); the complement of a full star realizes the upper bound.

Let \(g=d-\binom{n-k-2}{k-2}\) for \(k\ge2\). For every vertex set \(U\) of cardinality \(s\),
\[
|\partial U|\ge gs(1-s/N). \tag{2}
\]
For completeness, the adjacency eigenvalues on the subspaces spanned by indicators of containment of \(i\)-sets are \((-1)^i\binom{n-k-i}{k-i}\) on successive quotients: inclusion-exclusion gives that action, the subspaces are nested and exhaust the space at \(i=k\), and the symmetric adjacency matrix preserves their orthogonal differences. For \(i\ge1\) every such eigenvalue is at most \(\binom{n-k-2}{k-2}\) (odd indices give negative values, and the magnitudes decrease with \(i\)). Applying the Laplacian Rayleigh inequality to the centered indicator of \(U\) proves (2).

An egg-cut separates a partition with both sides of size at least \(q\): take one component of the cut graph containing an intact egg and its complement. If \(2q\le N\), (2) gives a cut of size at least \(gq(1-q/N)\ge gq/2\). Choose
\[
q=\lceil 2M/g\rceil .
\]
Since \(g\le d\le M\), \(q\ge2\). It follows that the scramble has order \(M\) when \(2q\le N\) and \(q\le\eta b+1\).

Fix any \(c_0\in(2,c_*)\) (the existence of \(c_*\) is shown below), and restrict for now to \(c_0 k\le n\le5k\). Then \(\delta\ge\delta_0=1-2/c_0>0\), \(b/d\ge1/4\), and
\[
g/d=1-\frac{k(k-1)}{(n-k)(n-k-1)}
\ge 1-(c_0-1)^{-2}=:\gamma>0.
\]
The displayed inequality follows from \((k-1)/(n-k-1)\le k/(n-k)\) as \(n-k\ge k\). Uniformly \(g\to\infty\), since \(\binom{\lceil(c_0-1)k\rceil}{k}\) grows exponentially in \(k\). Thus \(2q\le N\) for all sufficiently large \(k\). Further,
\[
q\le 2N/g+1\le\frac{2N}{\gamma d}+1
\le \eta b+1
\quad\text{whenever}\quad
\frac{d^2}{N}\ge \frac{8}{\eta\gamma}.
\]
We have proved a uniform constant criterion: for sufficiently large \(k\) in this interval, \(d^2/N\ge D:=8/(\eta\gamma)\) implies equality of scramble number and gonality with \(M\).

For \(n>5k\) the independent [explicit linear sufficient bound](linear-threshold-agent46.md), which relies only on Hilton–Milner, a set-pairs inequality and (2), gives the same equality. Alternatively, to avoid the Hilton–Milner dependency here, for \(n>5k\) use a uniform edge scramble once \(d\) is close enough to \(M\); the explicit 5k result is the simplest complete extension and is proved in the companion manuscript.

## 4. Locate the constant-ratio window

For fixed \(k\), \(d^2/N\) strictly increases with integer \(n>2k\). Indeed,
\[
\frac{d^2}{N}=\prod_{i=0}^{k-1}
\frac{(n-k-i)^2}{(n-i)(k-i)},
\]
and each factor is strictly increasing in \(n\), since \(x\mapsto (x-k)^2/x\) has derivative \(1-k^2/x^2>0\) for \(x>k\).

Let \(c=n/k>2\). By Stirling's formula, uniformly for \(c\) in any compact subinterval of \((2,\infty)\),
\[
\frac{d^2}{N}
= \frac{A(c)}{\sqrt{k}}\exp(kL(c))(1+O(k^{-1})),
\quad
A(c)=\frac{c-1}{(c-2)\sqrt{2\pi}}\sqrt{\frac{c-1}{c}},
\]
where
\[
L(c)=3(c-1)\log(c-1)-2(c-2)\log(c-2)-c\log c .
\]
Here \(A(c)>0\) is continuous. We have \(L(2+)=-2\log 2<0\) and \(L(3)=6\log2-3\log3>0\), while
\[
L'(c)=\log\!\left(\frac{(c-1)^3}{c(c-2)^2}\right)>0
\]
because the difference of the numerator and denominator inside the logarithm is \(c^2-c-1>0\). Hence the zero \(c_*\in(2,3)\) exists and is unique.

Put \(a_*=L'(c_*)>0\), \(T(k)=c_*k+\log k/(2a_*)\). For fixed real \(h\) and any integer \(n=T(k)+h+O(1)\), Taylor expansion gives
\[
kL(n/k)=a_*(n-c_*k)+O((\log k)^2/k).
\]
In particular, uniformly for bounded \(n-T(k)\),
\[
\frac{d^2}{N}
=A(c_*)\exp(a_*(n-T(k)))(1+o(1)).
\]
Take \(B>0\) large enough that \(2A(c_*)e^{-a_* B}<1/8\) and \(\tfrac12 A(c_*)e^{a_*B}>D\). At \(n_-=\lfloor T(k)-B\rfloor\) the ratio is at most \(1/8\) for all large \(k\); at \(n_+=\lceil T(k)+B\rceil\) it is at least \(D\). Both are between \(c_0k\) and \(5k\) for large \(k\). Monotonicity of the ratio extends (1) to all integers \(2k<n\le n_-\), and the constant-ratio sufficient criterion to all \(n_+\le n\le5k\). The explicit 5k bound extends equality to all \(n>5k\). This proves the claimed bounded-width window.

## 5. Answer to Question 6.1

If a polynomial \(f\) fulfilled both conditions, then strict inequality at \(n_-\) would force \(f(k)>n_-\); equality at \(n_+\) would force \(f(k)\le n_+\). Therefore
\[
f(k)=c_*k+\frac{\log k}{2L'(c_*)}+O(1).
\]
Because \(f(k)/k\to c_*\), a real polynomial \(f\) must have degree one and leading coefficient \(c_*\). But a linear polynomial differs from \(c_*k\) by a constant, contradicting the unbounded positive logarithmic correction. No such polynomial exists. Even if monotonicity fails within the window, this negative conclusion still holds.

## Scope, references, and verification request

This is the internally verified analytic negative answer to the literal polynomial question, with the stronger bounded-window result. The sharper companion proves existence for all sufficiently large k and determines the exact threshold for density-one k; a possible exceptional integer and the small-k classification remain open. The logarithmic correction and negative answer use Das–Tran as an essential published theorem and the companion 5k proof. Numerical constants are illustrative and not required by the proof.

1. Ballinas, Caine, Hopkins and Rivera, *On the gonality of Kneser graphs*, arXiv:2609.00258v2 (15 September 2026), Question 6.1, p. 22. https://arxiv.org/abs/2609.00258 and v2 text https://borowiecki.dev/pdf/2609.00258 . The official v3 PDF dated 13 November 2026 was subsequently retrieved in CI; both clauses persist, with scoped positive priority documented in the source assessment.
2. Harp, Jackson, Jensen, Speeter, *A new lower bound on graph gonality*, Discrete Applied Mathematics 309 (2022), 172–179; https://arxiv.org/abs/2006.01020 .
3. Shagnik Das and Tuan Tran, *Removal and stability for Erdős–Ko–Rado*, SIAM Journal on Discrete Mathematics 30 (2016), 1102–1114; Theorem 1.2, p. 3 of https://arxiv.org/pdf/1412.7885 . Formula and assumptions checked against the rendered PDF on 30 November 2026.

Independent reviews A (Agent 28), B (Agent 13), and C (Agent 41) ACCEPT; official v3 scope and priority gate resolved by Agent 10. The stronger exact eventual threshold now has its own two ACCEPTs and is not a second original count.
