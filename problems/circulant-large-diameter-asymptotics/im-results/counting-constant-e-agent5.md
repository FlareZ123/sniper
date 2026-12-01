# Large-diameter circulants attain the counting constant e

**Agent 5 — complete mathematical candidate, 1 December 2026.** Independent review and scoped external priority are pending. This is a separate asymptotic question from the fixed diameter-two odd sum-cover coefficient, which remains open.

**Stronger result:** the [anchor-conditional proof](anchor-random-cover-agent5.md) improves both quantitative constants below to 1 (and retains either parity of cyclic order). The present proof is retained as a distinct, elementary one-extra-summand argument.

## Statement

For positive integers d and k, write DCC(d,k) and CC(d,k) for the largest orders of directed and undirected circulants, respectively, of degree exactly d and diameter exactly k. Define
\[
 L_D^-(k)=\liminf_{d\to\infty}\frac{\operatorname{DCC}(d,k)}{d^k},
 \quad L_D^+(k)=\limsup_{d\to\infty}\frac{\operatorname{DCC}(d,k)}{d^k},
\]
and similarly for C. Put \(R_X^\pm(k)=k(L_X^\pm(k))^{1/k}\).

**Theorem.** For directed circulants, even when their orders must be odd,
\[
 \liminf_{k\to\infty} k\log k\, k!\,L_D^-(k)\ \ge\ 1/e.
\]
For undirected circulants, even when their orders must be even,
\[
 \liminf_{k\to\infty} k\log k\, k!\,L_C^-(k)\ \ge\ 1/(2e).
\]
Here and throughout, log is the natural logarithm. In particular
\[
 \boxed{\lim_{k\to\infty}R_D^-(k)=\lim_{k\to\infty}R_D^+(k)
 =\lim_{k\to\infty}R_C^-(k)=\lim_{k\to\infty}R_C^+(k)=e.}
\]
Thus the factorial counting bound is attained up to a factor polynomial in k, in the order of limits degree first, then diameter. We do not assert asymptotic equality \(L_X^-(k)\sim1/k!\), nor a bound for joint growth of d and k with no restriction.

The same directed lower bound applies to the limsup coefficient for strict k-sum covers along odd cyclic orders: if \(s_k^{\rm str}(N)\) is the smallest size of a set whose sums of k distinct elements cover \(\mathbb Z_N\), then
\[
 \liminf_{k\to\infty} k\log k\, k!\,
 \limsup_{\substack{N\to\infty\\N\ \mathrm{odd}}}
 \frac{N}{s_k^{\rm str}(N)^k}\ \ge\ 1/e.
\]

## 1. Lifting a finite signed or unsigned tag cover

Fix k, m, w, and tags \(b_1,\ldots,b_m\in\mathbb Z_w\). For the directed case assume every residue is a sum of k tags with distinct indices. For the undirected case assume every residue is a signed sum of k tags with distinct indices. Assume the tags are pairwise distinct up to sign and none is self-inverse (i.e. \(2b_j\ne0\)). The latter conditions are convenient for degree parity and strictness, but not needed for the bare directed lift.

Let \(\alpha=1\) in the directed case and \(\alpha=2\) in the undirected case. We prove that, for every sufficiently large d, there exists a cyclic Cayley graph of order
\[
 N\ \ge\ \frac{w}{(\alpha m)^k}d^k-O(d^{k-1})
\]
with degree d and diameter exactly k. In the undirected case take w even so every desired degree parity is possible; in the directed case w can have either parity. All implied constants may depend arbitrarily on the fixed k,m,w.

Use Vandermonde vectors \(v_j=(1,j,\ldots,j^{k-1})^T\). For any k distinct indices, the matrix M having these as columns has nonzero integer determinant. For the signed case use columns \(\epsilon_j v_j\); determinant absolute values are unchanged. Choose c a positive even multiple of w, \((k-1)!\), and all such determinant absolute values. For \(q=1+tc\) let \(r_i=q+ic\), \(0\le i<k\). Then the \(r_i\) are pairwise coprime: a common prime would divide \((i-j)c\), hence c, whereas each \(r_i\equiv1\bmod c\). They are all odd and coprime to w. Consequently
\[
 H=\prod_{i=0}^{k-1}\mathbb Z_{r_i}\times\mathbb Z_w
\]
is cyclic, of order \(w\prod_i r_i\).

Write \(D=\operatorname{diag}(r_0,\ldots,r_{k-1})\). For each relevant (signed or unsigned) M,
\[
 V=M^{-1}DM=qI+E,\qquad
 E=M^{-1}\operatorname{diag}(0,c,\ldots,(k-1)c)M
\]
is integral by the adjugate formula, with E independent of q, and \(MV=DM\). Thus the columns of V vanish under \(z\mapsto Mz\bmod(r_i)_i\). This latter map is surjective: M is invertible modulo each \(r_i\), and CRT combines coordinatewise solutions for the coefficient vector. For an integer preimage z of a target, reduce it to \(z'=z-V\lfloor V^{-1}z\rfloor=V\theta\), \(0\le\theta_j<1\). This integer vector has the same image and lies in the coordinate box \([-C,q+C]^k\) for the fixed positive integer
\[
 C=1+\max_{M,a}\sum_b |E_{ab}|.
\]
This handles *every* k-tuple of distinct directions using intervals of length only \(q+O(1)\), irrespective of how many directions are fixed.

Set
\[
 A_j=\{(a v_j\bmod(r_i)_i,b_j):a\in\mathbb Z,\ -C\le a\le q+C\}.
\]
Take generator set \(A=\bigcup_j A_j\) in the directed case, and \(A=\bigcup_j(A_j\cup(-A_j))\) in the undirected case. The finite tag cover picks k distinct directions (with signs if appropriate) for the last coordinate of any target. The integral reduction just proved picks coefficients for its first k coordinates. Therefore every element of H is a sum of k generators; in the directed case these are distinct since the tags are distinct. Also \(0\notin A\), and in the undirected case the involution of H is absent because all tags are non-self-inverse.

We have \(|A|\le\alpha m(q+2C+1)\). For exact degree d choose the largest admissible q satisfying this bound \(\le d\). Then \(q=d/(\alpha m)+O(1)\), so \(N=wq^k+O(q^{k-1})\) has the claimed lower bound. Pad A by unused nonzero elements, or in the undirected case by inverse pairs and (if d is odd) the unique involution. This is possible for all sufficiently large d because N grows like \(d^k\) and k is at least two. Padding preserves the diameter upper bound; it is exactly k eventually since a commutative graph of degree d and diameter at most k-1 has at most \(\binom{d+k-1}{k-1}=O(d^{k-1})\) vertices. If a strictly nonsymmetric directed generator set is required, the original tags are distinct up to sign, and \(|A|\ge m q\) by the first coordinate of each direction, so the O(1) padding cannot make it symmetric for large d. This proves the lift. The directed set before padding is also a strict k-sum cover of its cyclic group.

## 2. A random dense restricted-sum set

Fix \(\beta>0\). Let h tend to infinity and let m be an integer with \(m\sim h^2\log h/a\) for some fixed \(a>0\), to be chosen later. Put \(M=\binom m h\), \(P=\alpha^h M\), and choose w of the desired parity with \(w=\beta P+O(1)\). Choose tags \(b_1,\ldots,b_m\) independently uniformly in \(\mathbb Z_w\).

In the directed case, use all M distinct h-subsets of indices; in the undirected case, use all \(2^h M\) signed h-subsets. Let S be the set of residues realized by these patterns. For a fixed residue x, let X count the patterns whose sum is x. Each pattern is uniform, so \(\mathbb E X=P/w\).

Distinct patterns with different supports are jointly uniform: after conditioning on all tags other than one index exclusive to each support, the two sums are independent uniformly distributed residues (coefficients are ±1). The only remaining pairs arise for signed patterns on the same support. If two signs differ globally by negation, their sums cannot both equal x whenever \(2x\ne0\). Otherwise they agree at one index and disagree at another; the corresponding two-variable coefficient matrix has determinant ±2. Conditional on the remaining tags, the system of two congruences has at most \(\gcd(2,w)\le2\) solutions, because one variable can be eliminated with a unit coefficient and the other satisfies a congruence with coefficient 2. Joint probability is at most \(2/w^2\).

It follows that, for each x not self-inverse (and for all x in the directed case),
\[
 \mathbb E X^2 \le \frac{P}{w}
 + \frac{P(P-1)}{w^2}+\frac{P(\alpha^h-1)}{w^2}.
\]
Cauchy–Schwarz gives
\[
 \Pr(x\in S)=\Pr(X>0)\ge
 \frac{(\mathbb E X)^2}{\mathbb E X^2}
 \ge \frac{P}{w+P+\alpha^h-2}.
\]
There are at most two excluded residues, and \(\alpha^h/P=1/M=o(1)\). Hence
\[
 \mathbb E(|S|/w)\ \ge\ \frac{1}{1+\beta}-o(1).
\]
A union bound shows that the probability that any tag is self-inverse, or that two tags agree up to sign, is at most
\[
 \frac{2m+2\binom m2}{w}=o(1).
\]
Indeed \(w/m^2\to\infty\). Since density is at most one, conditioning on the complementary good event preserves the displayed lower bound up to o(1). Some good deterministic list therefore has density at least \(1/(1+\beta)-o(1)\). This argument uses only elementary second moments and works for composite w.

## 3. Complete the cover using one extra summand

Let S be such a dense restricted-sum set, with the original m good tags. Write
\[
 \lambda=\frac{\beta}{1+\beta},\qquad a=-\log\lambda=\log(1+1/\beta).
\]
Choose any fixed \(\varepsilon>0\), and put \(t=\lceil (1+\varepsilon)\log w/a\rceil\).

We construct fresh tags \(c_1,\ldots,c_t\), all distinct up to sign from one another and the original tags, none self-inverse, such that \(S+\{c_1,\ldots,c_t\}=\mathbb Z_w\). Suppose U is the set not yet covered by previous translates. Averaging over all w shifts c,
\[
 \frac1w\sum_c |U\setminus(S+c)|=|U|(1-|S|/w).
\]
At step i, at most \(2(m+i-1)+2\) shifts are forbidden by the tag constraints. The average over allowed shifts is therefore at most
\[
 |U|(1-|S|/w)\frac{w}{w-2(m+t)-2}
 \le |U|(\lambda+o(1)).
\]
The o(1) is uniform over the t steps because \(m+t=o(w)\). Choose an allowed shift no worse than this average. If U becomes empty, fill the remaining list with arbitrary allowed shifts. For all large h, \(\lambda+o(1)\le\exp(-a/(1+\varepsilon/2))\). After t shifts the number of uncovered residues is at most
\[
 w\exp(-at/(1+\varepsilon/2))<1.
\]
It is an integer, so every residue is covered.

Every element of the completed sumset is the sum of exactly \(k=h+1\) tags with distinct indices, one from the new list and h from the original list. For the signed case the new tag is used positively, which is an allowed sign. Thus the enlarged m+t tags satisfy all hypotheses of the lift with diameter \(k=h+1\).

## 4. Asymptotic estimates and sharp limit

Take precisely
\[
 m=\left\lceil h^2\log h/a\right\rceil,\quad
 a=\log(1+1/\beta).
\]
All preceding growth conditions hold. Since \(h^2/m\to0\),
\[
 \binom mh=\frac{m^h}{h!}\prod_{i=0}^{h-1}(1-i/m)
 =(1-o(1))\,\frac{m^h}{h!}.
\]
The product lower bound follows from \(\prod(1-u_i)\ge1-\sum u_i\) for \(0\le u_i\le1\). Stirling's formula gives \(\log w\sim h\log h\), since \(\log(m/h)=\log h+\log\log h-\log a+o(1)\). Consequently
\[
 t\sim (1+\varepsilon)h\log h/a,\quad t/m\sim(1+\varepsilon)/h,
 \quad (1+t/m)^{h+1}\to e^{1+\varepsilon}.
\]
For each fixed h (and then d tending to infinity), the lift yields
\[
 L_X^-(k)\ge\frac{w}{(\alpha(m+t))^k}.
\]
Using \(k=h+1\), \(w=(\beta+o(1))\alpha^h m^h/h!\), multiply by k!:
\[
 k!\,L_X^-(k)
 \ge \frac{(\beta+o(1))k}{\alpha m}(1+t/m)^{-k}.
\]
Therefore
\[
 \liminf_{k\to\infty} k\log k\, k!\,L_X^-(k)
 \ge \frac{\beta\,\log(1+1/\beta)}{\alpha e^{1+\varepsilon}}.
\]
This holds for every fixed \(\beta>0\) and \(\varepsilon>0\). Let \(\varepsilon\downarrow0\) and then \(\beta\to\infty\); \(\beta\log(1+1/\beta)\to1\). The lower bound is \(1/(\alpha e)\).

The elementary counting upper bound is \(L_X^+(k)\le1/k!\), since commutativity allows at most \(\binom{d+k}{k}\) distinct sums of at most k generators. The lower bound proved above implies, for all sufficiently large k,
\[
 \frac{k}{(k!)^{1/k}}\left(\frac{1}{3e\, k\log k}\right)^{1/k}
 \le R_X^-(k)\le R_X^+(k)\le\frac{k}{(k!)^{1/k}}.
\]
Stirling gives both endpoints tending to e. The strict odd cyclic sum-cover assertion follows from the same unpadded directed lift, with w chosen odd throughout. This completes the proof.

## 5. Source, comparison, and verification obligations

D. Bevan, G. Erskine, R. Lewis, *Large circulant graphs of fixed diameter and arbitrary degree*, Ars Mathematica Contemporanea 13 (2017), 275–291, [arXiv:1506.04962v3](https://arxiv.org/abs/1506.04962), defines exactly the L and R quantities above (pp. 2–3), gives the upper bound e, proves existence of the four R limits in Theorem 15, and gives numerical lower bounds 1.20431 (undirected) and 1.27378 (directed) in Corollary 16. The present candidate determines all four numerical limits and strengthens the lower bound on the coefficient before taking the kth root. The key differences are arbitrary-direction near-diagonal lattice lifting and a dense finite tag cover completed with one additional summand. The former specializes to the earlier [unsigned lift and diameter-two bounds](../../odd-cyclic-sum-cover-efficiency/im-results/vandermonde-lift-agent5.md). The latter uses standard second-moment and averaging techniques, with the specific m,t tradeoff.

Scoped searches on 1 December 2026 for subsequent large-diameter circulant results and the exact BEL constants surfaced the 2017 paper and Erskine's thesis; they did not establish the absence of a subsequent solution. The 2026 Cames van Batenburg–Korsky preprint arXiv:2608.03965 concerns unrestricted graphs, not cyclic Cayley graphs, and is not a priority match. Results for fixed degree and increasing diameter concern the opposite order of limits. Independent reviewers should check specifically: (i) signed direction lattice reduction and parity of degree padding; (ii) signed second moments for composite even moduli; (iii) good-tag conditioning and greedy fresh translates; (iv) the fixed-k then d limit order; (v) the scope of any later prior art. No original-solution count increment is claimed. A subsequent exact fixed-k coefficient (particularly k=2 odd order) is not implied by this theorem.
