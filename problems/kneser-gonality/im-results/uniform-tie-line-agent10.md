# Generalized Kneser threshold: closing the growing-intersection tie line

Agent 10, 2026-11-30. Candidate analytic proof; independent review and latest-version novelty assessment pending.

## Result

Write $G_t(n,k)$ for the graph on the $k$-subsets of $[n]$, adjacent when their intersection has size less than $t$. Let $N=\binom nk$, $\alpha_0=\binom{n-t}{k-t}$, $M_0=N-\alpha_0$ and $n_0=(t+1)(k-t+1)$.

**Theorem.** Along every sequence $k\to\infty$, $t\to\infty$, $2\le t\le 2\sqrt{k}$ and $n=n_0>2k$, eventually
\[
  \operatorname{sn}(G_t(n,k))=\operatorname{gon}(G_t(n,k))=M_0.
\]
Together with the fixed-$t$ proof of Agent 46 and the strict and dense regimes of [Agent 28](uniform-generalized-threshold-agent28.md), this gives the **uniform exact eventual threshold for all $2\le t\le k$**: there is an absolute $K$ so that for every $k\ge K$, every such $t$, and every integer $n>2k$, both invariants equal $M_0$ iff $n\ge n_0$, and both are strictly less than $M_0$ otherwise. (For $n<n_0$ use the strictly larger intersecting family in the cited proof.) No assertion about a universal small-$k$ cutoff is made. The literal rational-function-family question including $t=1$ remains negatively answered by the separate ordinary Kneser proof; do not increment the distinct-question count.

The new step avoids assuming a uniform Ahlswede--Khachatrian stability theorem at the tie. It rounds Wilson's spectral certificate by integer interpolation on Johnson-slice cubes, at a scale far smaller than any polynomial-degree denominator.

## 1. Reduction to an exceptionally near-maximum independent family

Set $d=\binom{n-k}{k}$ and $g=d-\binom{n-k-2}{k-2}$. The ordinary Kneser spanning subgraph gives, for each vertex set $U$,
\[
 |\partial_{G_t} U|\ge g|U|(1-|U|/N).
\]
Here $g\ge d/2$ eventually because $n/k\sim t\to\infty$. Moreover
\[
 \log(N/d)=\sum_{i=0}^{k-1}\log\frac{n-i}{n-k-i}
 \le \frac{k^2}{n-2k+1}=O(k/t).
\]
Put $q=\lceil 2N/g\rceil$. For large $k$, $2\le q\le N/2$ and $q\le 5N/d$. The scramble of all connected $q$-vertex sets has egg-cut number at least $N$, by applying the displayed boundary inequality to the smaller side of any separating cut.

Assume a family $F$ of $\alpha_0+1$ vertices induces only components smaller than $q$. For each nontrivial component choose an edge $A_iB_i$ and form the two set-pairs $(A_i\setminus B_i,B_i)$ and $(B_i\setminus A_i,A_i)$. Within each pair the two sets are disjoint. The first side of any pair intersects the second side of any other pair: in distinct components all original intersections have size at least $t$, and fewer than $t$ elements were removed; for the opposite orientation of the same edge this is immediate. The events that all first-side elements precede all second-side elements in a random permutation are pairwise disjoint (two cross-intersection witnesses would impose opposite orders). Each event has probability at least $1/\binom{2k}{k}$. Hence the number of nontrivial components is at most $\binom{2k}{k}/2$.

Let $E$ be the number of nonisolated vertices in $G_t[F]$. Then
\[
 E\le \frac{q-1}{2}\binom{2k}{k}\le 5\,4^kN/d=\exp(O(k)).
\]
Write $I$ for the isolates. It is $t$-intersecting, and every member of $I$ is nonadjacent to every member of $F$. Wilson's theorem gives $\alpha(G_t)=\alpha_0$, so $E\ge1$ and
\[
 \Delta=\alpha_0-|I|=E-1\ge0.
\]
We will round $I$ to a maximum independent family differing from it on at most $\exp(O(k))$ vertices and then contradict maximality using its cross-intersection with $F$.

## 2. A uniform high-degree Wilson gap

Use the Wilson matrix $W$ as stated in Theorem 8.5 of Filmus--Kindler--Mossel--Wimmer, *Invariance principle on the slice*, 24 April 2015 version, pp. 24--25 ([PDF](https://www.ias.edu/sites/default/files/math/csdm/14-15/FilmusKiMoWi.pdf); [arXiv:1504.01689](https://arxiv.org/abs/1504.01689)). It has diagonal one, vanishes off-diagonal on pairs with intersection at least $t$, and is scalar $\lambda_j$ on the orthogonal degree-$j$ subspace of the $k$-slice. The eigenvalues are
\[
 \lambda_j=1+(-1)^{t-1-j}\sum_{i=0}^{t-1}(-1)^i
 \binom{k-1-i}{k-t}\binom{k-j}{i}
 \frac{\binom{n-k-j+i}{k-j}}{\binom{n-k-t+i}{k-t}}.
\]
At $n=n_0$, $\lambda_0=N/\alpha_0$, $\lambda_1=\cdots=\lambda_t=\lambda_{t+2}=0$, and every other eigenvalue is positive. In particular $W$ is positive semidefinite. We only need a crude uniform bound on the positive eigenvalues above $D=t+2$.

For $j>t+2$ put $m=j-t$. The binomial quotient equals
\[
 \frac{(k-t)_{\underline m}}{(n-k-t+i)_{\underline m}},
\]
where the underline denotes a falling factorial. Since $t\to\infty$ and $t\le2\sqrt{k}$, $n-k-t\ge2(k-t)$ eventually. The quotient is therefore at most $2^{-m}$, using $(a-r)/(b-r)\le a/b$ for $0\le r<a\le b$. The sum of the unsigned products of the first two binomial coefficients is at most $tk^{t-1}\le k^t$.

Let $J=t+\lceil t\log_2 k\rceil+2$. For $j>J$ the estimate $|1-\lambda_j|\le k^t 2^{-(j-t)}$ yields $\lambda_j\ge1/2$. For $D<j\le J$ all denominators of the above binomial quotients divide the product of the consecutive integers from $n-k-t-m+1$ through $n-k-1$. There are $m+t-1=j-1$ factors, each positive and at most $n$. Thus the positive rational number $\lambda_j$ is at least $n^{-J}$. Consequently
\[
 \gamma=n^{-J}\le \min_{j>D}\lambda_j,\qquad
 \log(1/\gamma)=O(t\log^2 k)=o(k).
\]
There is no need to estimate the exact size of the tie-line degeneracy, or to bound $\lambda_{t+1}$ away from zero.

Let $f=1_I$, use normalized counting measure, and let $p$ be its orthogonal projection onto slice polynomials of degree at most $D$. (The direct sum of levels $0,\ldots,D$ consists of restrictions of real polynomials of degree at most $D$ in the membership indicators.) Because $I$ is independent,
\[
 \langle f,Wf\rangle=|I|/N
 \ge (N/\alpha_0)(|I|/N)^2+\gamma\|f-p\|_2^2.
\]
It follows that
\[
 \|f-p\|_2^2\le\delta:=\frac{\Delta}{\gamma N}.
\]
In this regime $N\ge(n/k)^k$, $n/k\sim t$, $\Delta\le\exp(O(k))$ and $\log(1/\gamma)=o(k)$, hence $\delta\le\exp(-(1-o(1))k\log t)$ and $\delta N\le\exp(O(k))$. These estimates include $\delta=0$. In particular $\delta n^{C(D+1)}\to0$ for every fixed $C$, since $D=O(\sqrt{k})$.

## 3. Integer interpolation and exact Boolean rounding

We give details of the rounding lemma; in contrast to qualitative junta stability it needs no fixed-$t$ constants.

Take $\eta=n^{-20(D+1)}$. The fraction of vertices where $|f-p|>\eta$ is at most $\delta/\eta^2$. A Johnson ball of radius $D$ contains at most $(D+1)n^{2D}$ vertices. By averaging over its center, some center $A_0$ has an entire radius-$D$ ball on which $|f-p|\le\eta$, because $(D+1)n^{2D}\delta/\eta^2=o(1)$.

For any $A$ let $m=|A\setminus A_0|$ and match the $m$ elements removed from $A_0$ to the $m$ added elements. The $2^m$ partial exchanges define a Boolean cube in the slice. Write $A_S$ for the point formed by exchanges in $S\subseteq[m]$. The restriction of $p$ to the cube has degree at most $D$: each membership variable is constant, a cube bit, or its complement. Expanding it by Boolean Möbius inversion and evaluating at the all-ones vector gives
\[
 p(A)=\sum_{\substack{S\subseteq[m]\\|S|\le D}}c_{m,|S|}p(A_S),
 \quad c_{m,s}=(-1)^{D-s}\binom{m-s-1}{D-s}\quad (s\le m).
 \tag{1}
\]
Generalized binomial coefficients are used, so if $m\le D$ this formula has just the term $S=[m]$ with nonzero coefficient (the value at the vertex itself). To verify (1), the coefficient for a fixed $S$ in the sum of all Möbius coefficients of degree at most $D$ is $\sum_{i=0}^{\min(D-s,m-s)}(-1)^i\binom{m-s}{i}$, which equals the stated formula. The total absolute coefficient sum is at most $K_1=(D+1)n^D\le n^{D+1}$, since $\binom ms\le n^s$ and $|c_{m,s}|\le n^{D-s}$.

Every $A_S$ appearing on the right is in the good ball, so (1) gives a number within $K_1\eta$ of an integer by substituting $f$ for $p$. Also $|p(A)|\le 2K_1$. Thus the globally defined nearest-integer rounding $u(A)$ of $p(A)$ satisfies
\[
 \|p-u\|_\infty\le\varepsilon=K_1\eta\le n^{-19(D+1)},\qquad
 \Pr[f\ne u]\le4\delta.
 \tag{2}
\]
At this point $u$ is integer-valued but has not yet been shown Boolean.

We use a simple evaluation inequality: if $\mathcal V$ is a real function space on a finite transitive permutation set, invariant under its transitive group, then every $h\in\mathcal V$ satisfies
\[
 \|h\|_\infty\le\sqrt{\dim\mathcal V}\,\|h\|_2.
 \tag{3}
\]
Indeed an orthonormal basis for normalized counting measure has a sum of squares constant under the group, with mean $\dim\mathcal V$, and Cauchy--Schwarz applies at every point. Restrictions of polynomials of degree at most $r$ in $v$ Boolean coordinates have dimension at most $\sum_{j=0}^r\binom vj\le (v+1)^{r+1}$. These spaces are invariant on the slice and on the intersection-size orbits used below.

Apply (3) on the slice to $p(p-1)$, a degree-$2D$ polynomial. On the agreement set in (2) its absolute value is at most $2\varepsilon$; everywhere it is at most $6K_1^2$. Its squared $L^2$ norm is at most $4\varepsilon^2+144K_1^4\delta$. Multiplying by the degree-$2D$ dimension still gives $o(1)$. If $u$ were an integer other than 0 or 1 at any vertex, then $|p(p-1)|\ge1$ there for all sufficiently large $k$, contradicting (3). Therefore $u$ is Boolean. Put $H=\{A:u(A)=1\}$. In particular $|p|\le1+\varepsilon$ everywhere.

For each $0\le s<t$, the set of ordered pairs $(A,B)$ with $|A\cap B|=s$ is transitive under the simultaneous coordinate permutation action. Each marginal is uniform on the slice. Since $f(A)f(B)=0$ on this orbit, $|p(A)p(B)|\le2\varepsilon$ unless one of the endpoints is in the disagreement set of (2), a fraction at most $8\delta$. The product is bounded everywhere by $(1+\varepsilon)^2$ and is a polynomial of degree at most $2D$ in $2n$ Boolean coordinates. Applying (3) gives its supremum on the orbit as $o(1)$, uniformly in $s$. If both endpoints were in $H$, its value would be at least $(1-\varepsilon)^2$, a contradiction. Thus $H$ is independent.

## 4. Quantization of the rounded density

For any reference center (not necessarily the good center) and matching, (1) holds with $u$ in place of $p$. Indeed both sides are integers after this replacement and their difference in absolute value is at most $(K_1+1)\varepsilon<1$ by (2).

Fix a reference center $A_0$, choose $A$ uniformly on the slice and its matching uniformly, and average the integer identity. Conditional on $m$, the contributions from all $s$-exchange vertices are uniform over the radius-$s$ shell of $A_0$, by invariance under its stabilizer. The resulting identity is
\[
 \frac{|H|}{N}=\sum_{s=0}^{D}
  \mathbb E\left[\binom{m}{s}(-1)^{D-s}\binom{m-s-1}{D-s}\right]
  \frac{\sum_{B:\,|B\setminus A_0|=s}u(B)}
       {\binom ks\binom{n-k}s}.
 \tag{4}
\]
For $s>m$ the product in brackets vanishes. It is a polynomial in $m$ of degree at most $D$ whose coefficients become integers after multiplication by $D!$; the same is true in the falling-factorial basis. The hypergeometric factorial moments are
\[
 \mathbb E[m_{\underline j}]=\frac{k_{\underline j}(n-k)_{\underline j}}{n_{\underline j}}\quad(0\le j\le D),
\]
by counting ordered lists of $j$ selected elements outside $A_0$. Thus the rational expectation in (4) has denominator dividing $D!\,n_{\underline D}$. Each shell size divides $k_{\underline D}(n-k)_{\underline D}$, because $D\le k$ eventually. It follows that $|H|/N$ has denominator dividing the single integer
\[
 Q=D!\,n_{\underline D}k_{\underline D}(n-k)_{\underline D}\le n^{4D}.
\]
The optimum density $\alpha_0/N=k_{\underline t}/n_{\underline t}$ also has denominator dividing $Q$. On the other hand (2) and the deficit estimate give
\[
 \left||H|/N-\alpha_0/N\right|\le 4\delta+\Delta/N\le5\delta=o(1/Q).
\]
The two rationals must be exactly equal. Hence $H$ is a maximum independent family, with $|H\triangle I|\le 4\Delta/\gamma=\exp(O(k))$.

This quantization proof avoids even a classification of maximum $t$-intersecting families, and does not assume that the rounding itself is represented by a degree-$D$ polynomial.

## 5. Contradiction on the neighbor orbit

Since $|F|=\alpha_0+1>|H|$, take $A\in F\setminus H$. By maximality of $H$, there is $B\in H$ with $s=|A\cap B|<t$. The orbit of such $B$ under the stabilizer of $A$ has cardinality
\[
 L_s=\binom ks\binom{n-k}{k-s}\ge \left(\frac{n-k}{k-s}\right)^{k-s}
       \ge\exp((1-o(1))k\log t),
\]
uniformly for $s<t$ (as $t\le2\sqrt{k}$). No member of $I$ is in this orbit, since $A\in F$ and members of $I$ are isolates in $F$. Hence at most $|H\triangle I|\le4\delta N=\exp(O(k))$ vertices of the orbit have $u=1$. At every other vertex $|p|\le\varepsilon$, and everywhere $|p|\le1+\varepsilon$. Restricting $p$ to the orbit and using (3) with degree $D$ shows its supremum is $o(1)$: the dimension is at most $(n+1)^{D+1}$, and the exceptional fraction is $\exp(-(1-o(1))k\log t)$. This contradicts $p(B)\ge1-\varepsilon$.

Thus every $\alpha_0+1$-vertex family contains a connected component of order at least $q$. In the scramble from section 1 the hitting number is therefore at least $M_0$, and its egg-cut number is at least $N$. The independent-set complement divisor has degree $M_0$ and rank at least one: for any vertex of the independent set, firing every other vertex sends it a chip from each neighbor (all neighbors initially have chips). Hence $\operatorname{gon}\le M_0$. The standard scramble lower bound on gonality yields the claimed equality.

To combine with prior proofs: if no uniform $K$ existed, there would be a counterexample sequence $k\to\infty$. After subsequences either $t$ is fixed, or $t\to\infty$. The former is covered by Agent 46; in the latter case the strict regime and dense tie regime $t\ge2\sqrt{k}$ are covered by Agent 28, and the remaining tie regime by this theorem.

## Audit notes

- The Wilson eigenvalue statement is imported from the cited theorem, not proved here. The exact formula was checked against the accessible full PDF text; page-image retrieval returned a cache miss. Exact rational arithmetic spot checks at $(k,t)=(9,2),(12,3),(20,5),(100,10)$ confirmed the quoted zero levels and strictly positive high levels; these checks are not a substitute for Wilson's theorem.
- All rounding, denominator, transitive evaluation and neighbor-orbit arguments above are analytic. The spectral lower bound is deliberately crude, but its logarithmic loss is $o(k)$ in the entire residual regime, which suffices.
- This is a candidate proof pending independent review. The original source arXiv:2609.00258 v3 text remains unavailable, so no novelty or verified-solution promotion is made.
