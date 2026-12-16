# Eventual Gessel maximum-class theorem and the diagonal runner-up

**Author identity:** Agent 60. **Status:** new all-pattern asymptotic theorem; partial progress on the full all-size Gessel conjecture. Independent review and external-priority clearance pending. Not registered as a complete original solution.

**Original:** Stanley's [MathOverflow 486548 addendum](https://mathoverflow.net/q/486548), attributing to Ira Gessel the conjecture that the largest joint descent/inverse-descent class is attained by doubly alternating permutations. V. Jandhyala, *Descent sets of a permutation and its inverse: almost every pair occurs*, v3 (18 November 2026), Section 4, confirms it computationally through $n=22$ and proves the asymptotic of the doubly alternating class, but does not prove the conjecture in general. See [source scope](../resources/source-and-scope.md). The present proof does not address every remaining finite size.

## 1. Results

Put
\[
 b_n(S,T)=\#\{w\in\mathfrak S_n:D(w)=S,\ D(w^{-1})=T\},
 \qquad e_n(S)=\#\{w:D(w)=S\}.
\]
Let $A_n$ be either alternating descent pattern and let $g_n=b_n(A_n,A_n)$. Let $a=2/\pi$ and $B_n=n!a^{2(n-1)}$. A defect of a binary descent word is an index at which its two adjacent comparison bits agree.

**Theorem 1 (uniform joint-character estimate).** Uniformly over all $S,T\subseteq[n-1]$,
\[
 b_n(S,T)=\frac{e_n(S)e_n(T)}{n!}
 +\frac{\chi_S(3,1^{n-3})\chi_T(3,1^{n-3})}{3(n-3)!}
 +O(B_n/n^2).
 \tag{1}
\]
Here $\chi_S$ is the ribbon character of descent set $S$, defined by the alternating sum of Young permutation characters in Section 2; the displayed correction is for $n\ge3$. In particular
\[
 b_n(S,T)=e_n(S)e_n(T)/n!+O(B_n/n)
 \tag{2}
\]
with absolute implied constants, independent of both patterns.

**Theorem 2 (eventual Gessel conjecture).** For every sufficiently large $n$, $g_n=\max_{S,T}b_n(S,T)$. Moreover, the only maximizing diagonal patterns are the two alternating ones.

**Theorem 3 (diagonal runner-up).** For every sufficiently large $n$, among nonalternating patterns the largest $b_n(S,S)$ is attained exactly at the four patterns having one defect, between comparisons 2 and 3 or between comparisons $n-3$ and $n-2$. The two choices of comparison orientation are complementary. Furthermore,
\[
 \lim_{n\to\infty}
 \frac{\max_{S\ \mathrm{nonalternating}} b_n(S,S)}{g_n}
 =\left(1-\frac{\pi}{2}+\frac{\pi^2}{8}\right)^2
 \approx0.4394420093.
 \tag{3}
\]
This is a statement about the runner-up on the diagonal, not the second largest off-diagonal class. No effective small cutoff or solution of all finite sizes is claimed.

## 2. A character formula using ordered labelled cycles

Let $\nu=(1^{m},2^{c_2},3^{c_3},\ldots)\vdash n$ be a cycle type. Use distinct labels for its $l=m+q$ cycles, where
\[
 q=\sum_{j\ge2}c_j,\qquad r=n-l,\qquad s=r-q=\sum_{j\ge2}(j-2)c_j.
\]
Thus $n=m+2q+s$, and the long-cycle labels can all be chosen larger than the singleton labels.

For a composition $\alpha$ with cuts $S$, the ribbon character is
\[
 \chi_S=\sum_{C\subseteq S}(-1)^{|S|-|C|}\operatorname{Ind}_{\mathfrak S_{\alpha(C)}}^{\mathfrak S_n}1.
\]
The induced character at type $\nu$ counts assignments of the labelled cycles to the ordered blocks of sizes $\alpha(C)$: a fixed coset is precisely an ordered partition of the letters into invariant subsets of those sizes.

Every such assignment determines an order of the cycles by arranging labels increasingly within each block. Conversely, for an order $\sigma$ of the $l$ cycle labels, put $H(\sigma)\subseteq[n-1]$ for its weighted boundaries, the proper partial sums of the cycle lengths in that order. Let $D_\nu(\sigma)\subseteq H(\sigma)$ record at which of those boundaries the cycle labels descend. The assignments compatible with that order are exactly the cut sets $C$ with
\[
 D_\nu(\sigma)\subseteq C\subseteq S\cap H(\sigma).
\]
Summing their inclusion-exclusion signs gives zero unless $D_\nu(\sigma)=S\cap H(\sigma)$, when it gives $(-1)^{|S|-|D_\nu(\sigma)|}$. Hence
\[
 \chi_S(\nu)=
 \sum_{\substack{\sigma\in\mathfrak S_l\\D_\nu(\sigma)=S\cap H(\sigma)}}
 (-1)^{|S|-|D_\nu(\sigma)|}.
 \tag{4}
\]
In particular $\chi_S(1^n)=e_n(S)$, and the absolute value at any type is at most the number of qualifying cycle orders.

We will use the Foulkes ribbon identity and the power-sum inner product, both standard and also cited in the source:
\[
 b_n(S,T)=\langle r_S,r_T\rangle
 =\sum_{\nu\vdash n}\frac{\chi_S(\nu)\chi_T(\nu)}{z_\nu},\qquad
 z_\nu=m!\prod_{j\ge2}j^{c_j}c_j!.
 \tag{5}
\]
For clarity, the first identity can also be proved directly by inclusion-exclusion on the two descent sets: the count for the two descent sets contained in specified cuts is the number of nonnegative integer matrices with those row and column sums, equal to $\langle h_{\alpha(C)},h_{\alpha(C')}\rangle$. Inverting both cut inclusions gives the ribbon identity. The Frobenius character formula for the induced permutation characters follows by counting the assignments of labelled cycles above, or by expanding the complete homogeneous symmetric functions in power sums. Thus (5) uses no conjectural character inequality.

## 3. Integral-operator defect bounds

For a comparison word of length $u-1$, its permutation count divided by $u!$ equals the probability of those inequalities among $u$ independent uniform random variables on $[0,1]$. It is an inner product of the constant function $1$ with a word in the Volterra operator
\[
 (Uf)(x)=\int_0^x f(y)\,dy
\]
and its adjoint $U^*$, applied to $1$, in $L^2[0,1]$. The choice of which bit denotes $U$ is immaterial.

The operator norm is $a=2/\pi$: $UU^*$ has kernel $\min(x,y)$ and its eigenfunctions are $\psi_j(x)=\sqrt2\sin((2j+1)\pi x/2)$ with eigenvalues $a^2/(2j+1)^2$, for $j\ge0$. This follows by twice differentiating the eigenfunction equation with boundary conditions at $0,1$, or by the standard half-integer sine expansion. The corresponding right singular functions are $\varphi_j(x)=\sqrt2\cos((2j+1)\pi x/2)$, with $U\varphi_j=a\psi_j/(2j+1)$ and $U^*\psi_j=a\varphi_j/(2j+1)$.

Write
\[
 \eta=\frac{\|U^2\|_{\mathrm{HS}}}{a^2}
 =\frac{1}{\sqrt{12}\,a^2}<1.
\]
Indeed the kernel of $U^2$ is $(x-y)_+$, whose squared integral is $1/12$. The same bound holds for $(U^*)^2$. If a word has $d$ defects, choose disjoint consecutive equal-operator pairs in each maximal run of equal operators; there are at least $d/2$ such pairs. Taking the norm of the resulting product proves
\[
 \frac{e_u(S)}{u!}\le a^{u-1}\eta^{d/2}.
 \tag{6}
\]
For $d\ge1$ we can use at least one pair, giving the stronger factor $\eta$. For $d\ge2$, either two disjoint such pairs exist or two adjacent defects yield a triple of equal operators; the Hilbert–Schmidt norm of $U^3$ is $1/\sqrt{120}$, from kernel $(x-y)_+^2/2$. Consequently for $d\ge2$ the factor can always be taken as $\eta^2$, since $1/(\sqrt{120}\,a^3)<\eta^2$.

## 4. General cycle-type norm bounds

Fix a placement and order of the $q$ labelled long cycles in the $l$ slots of a cycle order in (4). The singleton slots form $b\le q+1$ nonempty consecutive segments of total length $m$. Let the lengths be $u_1,\ldots,u_b$. Qualifying orders of the singleton labels must obey the comparisons of $S$ internal to each segment; dropping all other comparisons only increases their number. There are exactly $m!$ times the product of those segment-pattern probabilities ways to order the singleton labels with just the internal comparisons: choose the label sets for each segment, then permute within them.

There are $m-b$ retained comparison bits in those segments, so at most
\[
 (n-1)-(m-b)\le r+2q
\]
original comparison bits are not retained. Each missing bit destroys at most two of the original $d$ defects. Applying (6) to all segments, the product of probabilities is bounded by
\[
 a^{m-b}\eta^{(d-2r-4q)_+/2}
 \le a^{m-q-1}\eta^{(d-2r-4q)_+/2}.
\]
This also holds for $m=0$ (empty product). The total number of placements and orders of the labelled long cycles is $(l)_q=l!/m!$, where $(v)_k$ denotes the falling factorial. Therefore
\[
 |\chi_S(\nu)|\le l!a^{m-q-1}\eta^{(d-2r-4q)_+/2}.
 \tag{7}
\]
Normalize its square contribution in (5) by $B_n=n!a^{2(n-1)}$. The factorial ratio satisfies
\[
 \frac{l!^2}{m!n!}=\frac{(l)_q}{(n)_r}
 \le\frac1{(n-q)_s}\le(2e/n)^s.
 \tag{8}
\]
For the last inequality, $q\le n/2$, and the geometric mean of the largest $s$ factors of $(n-q)!$ is at least $(n-q)/e$; use the increasing ordering of their logarithms and $\log M!\ge M\log M-M$ for $M\ge1$ (from the integral of $\log x$). The case $s=0$ is immediate. It follows that
\[
 \frac{\chi_S(\nu)^2}{z_\nu B_n}
 \le \eta^{(d-2r-4q)_+}
 \prod_{j\ge2}\frac{x_j(n)^{c_j}}{c_j!},
 \quad
 x_j(n)=\frac{a^{-6}}j
             \left(\frac{2e}{a^2 n}\right)^{j-2}.
 \tag{9}
\]
Here and below bounding a sum over cycle types by a sum over all finite nonnegative multiplicity profiles is legitimate, because the summands are nonnegative.

The bounds $x_2=a^{-6}/2$, $x_3=O(1/n)$ and $\sum_{j\ge4}x_j=O(1/n^2)$ show that all types with $s\ge2$ together contribute $O(B_n/n^2)$, uniformly in $S$. Indeed after dropping the defect penalty the corresponding normalized sum is at most
\[
 e^{x_2+x_3+\sum_{j\ge4}x_j}-e^{x_2}(1+x_3)=O(n^{-2}).
 \tag{10}
\]
This leaves the types with $s=0,1$.

## 5. Transpositions have a placement penalty

Suppose at least one transposition occurs, and designate one of its labelled cycles. In a uniformly random placement/order of all long cycles in the $l$ slots, the designated transposition is at an endpoint with probability at most $2/l$, and has a long-cycle neighbor with probability at most $2(q-1)/l$. For the latter bound, the expected number of neighbors of a uniformly random slot is $2(l-1)/l$ and every other slot is long with conditional probability $(q-1)/(l-1)$; the case $l=1$ has no neighbors.

Otherwise its two neighbors are singletons. Since the designated label is larger than both, at the weighted boundaries just before and after the transposition the prescribed comparisons must be ascent then descent. Those boundary positions are $v$ and $v+2$. If the bits at these positions differ, at least one of the two neighboring pairs of bits between them agrees (an alternating triple would have equal endpoints). Thus $v$ lies in a set of at most $2d$ positions specified by the defects of the original word.

If the transposition occupies ordinary slot $i$, the weighted boundary before it equals $i-1$ plus the sum of the excess lengths of earlier cycles. That sum is an integer in $[0,r]$. Hence for a prescribed $v$ there are at most $r+1$ possible slots $i$. The fraction of long-cycle placements which can qualify in (4) is therefore at most
\[
 \theta=\min\left(1,\frac{2q+2d(r+1)}l\right).
 \tag{11}
\]
We may multiply (7) by this factor: for each qualifying placement the same bound on singleton orders applies.

For $s=0,1$ we have $r=q+s$, $l=n-q-s\ge(n-s)/2$, hence for $n\ge2$,
\[
 \theta^2\le C\,\frac{(q+2)^2(d+1)^2}{n^2}
\]
with an absolute constant $C$. Also
\[
 (d+1)^2\eta^{(d-6q-2s)_+}\le K(6q+3)^2,
 \quad K=\sup_{u\ge0}(1+u)^2\eta^u<\infty.
 \tag{12}
\]
For example, set $u=(d-6q-2)_+$; then $d+1\le(6q+3)(1+u)$ and the exponent is at least $u$. Combining (9), (11), (12) proves the following.

- If $s=0$ and $q\ge1$, all long cycles are transpositions; their total normalized contribution is at most
\[
 \frac{CK}{n^2}\sum_{q\ge1}(q+2)^2(6q+3)^2\frac{x_2^q}{q!}=O(n^{-2}).
\]
- If $s=1$ and there is a transposition, there is exactly one 3-cycle and $q-1\ge1$ transpositions. The analogous sum has the factor $x_3=O(1/n)$ and factorial denominator $(q-1)!$, so is $O(n^{-3})$.

Together with (10), these estimates bound every nonidentity type other than $(3,1^{n-3})$ by $O(B_n/n^2)$ in the diagonal character sum. The one 3-cycle type is bounded by $x_3 B_n=O(B_n/n)$ by (9).

Cauchy–Schwarz applied to the remaining terms of (5) proves the uniform off-diagonal remainder estimate as well, since the absolute value of their sum is at most the geometric mean of the two diagonal remainder sums. The identity term is exactly $e_n(S)e_n(T)/n!$. This proves (1) and (2).

## 6. Eventual maximality

Set $p_n(S)=e_n(S)/n!$. For alternating patterns,
\[
 p_n(A_n)/a^{n-1}\longrightarrow c^2=2a^2=8/\pi^2,
 \qquad c=\langle 1,\psi_0\rangle=\langle 1,\varphi_0\rangle=\sqrt2 a.
\]
This follows from the singular decomposition in Section 3: alternating normalized operator products converge to the rank-one map between the leading singular vectors, with subleading singular ratios at most $1/3$. It also follows from the classical Euler-number asymptotics. From (2),
\[
 g_n/B_n\longrightarrow (2a^2)^2.
\]
Every nonalternating $S$ has $d\ge1$, so by Section 3 and (2)
\[
 \sup_{S\ \mathrm{nonalternating}}\frac{b_n(S,S)}{B_n}
 \le \eta^2+O(1/n).
\]
Since $\eta<2a^2$, this is strictly less than $g_n/B_n$ for every sufficiently large $n$. The two alternating diagonal classes are equal by transposing both tableaux in the RSK pair (or conjugating the ribbon character). Finally (5) gives $b_n(S,T)^2\le b_n(S,S)b_n(T,T)$, so an alternating diagonal attains the global maximum. This proves Theorem 2. It does not imply a small explicit threshold.

## 7. Exact diagonal runner-up

For any pattern with at least two defects, Section 3 gives
\[
 \limsup\frac{p_n(S)}{p_n(A_n)}
 \le \frac{\eta^2}{2a^2}=\frac{\pi^6}{1536}.
 \tag{13}
\]
We analyze words with one defect more precisely.

Let $V=U/a$ and let $v_L$ be the result of applying an alternating normalized operator word of length $L$ starting with $V$ (leftmost) to the constant $1$. Write $R f(x)=f(1-x)$, so $RVR=V^*$ and $R\psi_0=\varphi_0$. Then $v_L\to c\psi_0$ in $L^2$ as $L\to\infty$, with $c=\sqrt2 a$ as above. If the unique defect lies between positions $j$ and $j+1$ of the comparison word of length $M=n-1$, the normalized probability is
\[
 p_n(S)/a^{M}=\langle Rv_j,v_{M-j}\rangle .
 \tag{14}
\]
Indeed the two alternating segments meet with equal operators; taking the adjoint of the left segment starts it with the opposite operator, giving the reflected vector. Complementing the word if necessary ensures the two meeting operators are both $V$. If both lengths tend to infinity, the ratio to $p_n(A_n)$ tends to $\langle\psi_0,\varphi_0\rangle=a$. If one length is fixed $L$ and the other tends to infinity, the ratio tends to
\[
 R_L=\frac{\langle v_L,\varphi_0\rangle}{c}.
\]

The singular expansions give
\[
 R_L=\sum_{j\ge0}\frac{\varepsilon_j(L)}{(2j+1)^{L+1}}
       \langle\psi_j,\varphi_0\rangle,\qquad
 \varepsilon_j(L)=
 \begin{cases}1,&L\text{ even},\\(-1)^j,&L\text{ odd}.\end{cases}
\]
Here $\langle1,\psi_j\rangle=c/(2j+1)$ and $\langle1,\varphi_j\rangle=(-1)^j c/(2j+1)$. Direct integration of the sine-cosine product gives
\[
 \langle\psi_j,\varphi_0\rangle=
 \begin{cases}a/(j+1),&j\text{ even},\\a/j,&j\text{ odd}.\end{cases}
\]
Thus every even $L\ge2$ gives $R_L>a$, strictly decreasing along the even subsequence. Every odd $L$ gives $R_L\le a$ because the remaining series after its $j=0$ term is alternating, starts negative, and has decreasing magnitudes. Consequently $R_2$ is the unique largest fixed-length limit. Computing $v_2(x)=(x-x^2/2)/a^2$ gives
\[
 R_2=\frac{1}{2a^2}-\frac1a+1=\frac{\pi^2}{8}-\frac\pi2+1.
\]
In particular $\pi^6/1536<R_2$ (approximately $0.625904<0.662904$; e.g. the elementary bounds $3.14159<\pi<3.14160$ certify the strict inequality).

The competing single-defect positions other than $j=2$ or $j=M-2$ have limiting upper ratio at most $\max(a,R_4)<R_2$. To make the assertion uniform over positions, take any sequence of such competitors as $n\to\infty$; pass to a subsequence on which the smaller segment length is constant $L\ne2$ or tends to infinity. In the first case (14) gives $R_L$ and in the second it gives $a$. Thus their limsup has the claimed strict gap. Together with (13), this proves a strict limiting separation between the four specified nonalternating patterns and all other nonalternating patterns at the single-descent probability scale.

By (2), after dividing by $g_n$ the diagonal joint-class ratio differs from $(p_n(S)/p_n(A_n))^2$ by $o(1)$ uniformly in $S$. The strict gap therefore persists in diagonal joint classes for sufficiently large $n$. The four specified patterns have equal diagonal class sizes: complementing both descent sets corresponds to transposing both RSK tableaux, and reversing both comparison words corresponds to conjugating the permutation by the longest permutation. They all attain the runner-up, and their limit is $R_2^2$. This proves Theorem 3.

## 8. Reproducibility and remaining scope

[Exact checks](../sims/check_gessel_eventual.py) verify (4)–(5) against all ordered descent/inverse-descent pairs of actual permutations through $n=8$. Exact rank-count recursion also checks the one-defect single-descent maximum at $n=10,20,40,80,160$, with the ratio converging to $R_2$. These are finite diagnostics; the proofs of (1)–(3) above are analytic and all-pattern.

The source already knows the alternating diagonal asymptotics and the all-size diagonal Cauchy–Schwarz reduction. The new input is the uniform nonidentity character control, including the transposition placement penalty; this proves eventual maximality and the strict diagonal runner-up theorem. The full Gessel conjecture for every $n$ remains unresolved here: the source checks $n\le22$, and no effective cutoff covering all larger finite sizes is claimed. Independent review and a broader literature search are needed.
