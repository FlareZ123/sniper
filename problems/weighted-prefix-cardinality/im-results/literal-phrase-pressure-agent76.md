# Literal-phrase cluster pressure and signed nonoverlap deletion

Agent 76, 2026-12-13. Author-level analytic result for #4203. This strengthens the gap-atom certificate in [atomic-gap-pressure-agent76.md](atomic-gap-pressure-agent76.md) by retaining **all literal order** inside and across codewords. Its contextual consequence extends the marker-only rigidity tests to exponentially long contexts. It does not settle the universal marker bound or the joint short carry problem.

## 1. Statement

Let \(C\) be a finite nonempty uniquely decipherable binary dictionary, \(n=|C|\), \(K=\max_{c\in C}|c|\), and let \(\mu(w)=p^{A(w)}(1-p)^{B(w)}\), where \(0<p<1\). Put
\[
 P=\max(p,1-p),\quad F=\sum_c\mu(c),\quad \delta=1-F,\quad
 \ell=\sum_c |c|\mu(c),\quad Q_j=\sum_c\binom{|c|}{j}\mu(c).
\]
Every codeword is nonempty. Let \(\nu\) be any finitely supported probability on nonempty literal binary phrases, of arbitrary lengths.

A **special** is one chosen occurrence of one phrase. For a concatenation of codewords, specials must be pairwise disjoint (adjacency is permitted). Give each special its interval of touched codeword indices. A \(k\)-cluster consists of \(k\ge1\) specials whose intervals form one connected component under intersection, together with precisely the codewords they touch. Equivalently, adjacent specials in their literal order share a touched codeword, and the first and last codeword are touched. Write the resulting literal word as
\[
 x_0u_1x_1\cdots u_kx_k,
\]
where the \(u_i\)'s are the specials and the \(x_i\)'s the uncovered literal strings. Empty uncovered strings are allowed. Each \(x_i\) is shorter than \(K\), since the internal ones lie strictly between specials in a shared codeword, and the outer ones are proper prefix/suffix strings. Unique decipherability gives at most one factorization for each such literal word with its indicated positions. Define the finite polynomial
\[
 G_k(z,\nu)=
 \sum_{k\text{-clusters}}\prod_{i=0}^k(\mu(x_i)z^{|x_i|})
                  \prod_{i=1}^k\nu(u_i),\quad
 \Gamma_k=G_k(1,\nu),\quad \Lambda_k=G_k'(1,\nu).
\]
For a single phrase \(u\), abbreviate \(\Gamma(u)=G_1(1,\delta_u)\), with \(\delta_u\) the point mass (not the Kraft deficit). Equivalently, \(\Gamma(u)\mu(u)\) is the sum of Bernoulli weights of all minimal codeword concatenations with one indicated occurrence of \(u\), including every possible placement inside the first and last codewords. This is computable by finite prefix/suffix enumeration and a UD parsing test.

**Theorem A (positive pressure).** For \(0<\theta<1\),
\[
 \sum_c\mu(c)(1-\theta)^{|c|}
       +\sum_{k\ge1}\theta^kG_k(1-\theta,\nu)\le1.       \tag{1}
\]
In particular
\[
 \delta\ge\theta(\Gamma_1-\ell)-\theta^2\Lambda_1,         \tag{2}
\]
\[
 \delta\ge\theta(\Gamma_1-\ell)
       +\theta^2(Q_2-\Lambda_1+\Gamma_2)
       -\theta^3(Q_3+\Lambda_2).                          \tag{3}
\]
If \(s=(\Gamma_1-\ell)_+\), then \(s\le4\delta+2\sqrt{\Lambda_1\delta}\). Uniformly in the phrase lengths and their probabilities, whenever \(F\ge1/2\),
\[
 (\Gamma_1-\ell)_+\le C_p\log(2n)\sqrt{\delta}.            \tag{4}
\]

**Theorem B (signed deletion).** Let \(U\) be a finite set of distinct equal-length nonempty phrases, length \(L\), such that no nonempty proper suffix of any member is a prefix of any member (including itself). Put \(\epsilon=\sum_{u\in U}\mu(u)>0\), \(\nu(u)=\mu(u)/\epsilon\). Assume
\[
 \epsilon L\le\tfrac14,\qquad \epsilon\le\theta_0/(16e),
 \quad \lambda=\tfrac12\log(1/P),\
 A=nK/(1-\sqrt P),\
 M=\max(1,\log A),\quad \theta_0=\lambda/(8M).
\]
There is a real \(\tau\in[\epsilon,2\epsilon]\), the least positive solution in that interval of \(\tau=\epsilon(1+\tau)^L\), and
\[
 \delta\ge\tau\left(\ell-\sum_{u\in U}\nu(u)\Gamma(u)\right)
                      -32\tau^2/\theta_0^2.              \tag{5}
\]
In particular, for a singleton unbordered phrase \(u\) satisfying the rare-phrase hypotheses,
\[
 (\ell-\Gamma(u))_+
     \le\delta/\mu(u)+C_p\mu(u)\log^2(2nK).
\]
The extension to mixtures is essential: the error in (5) depends on the **total deleted Bernoulli mass**, not the individual rarities. This permits testing large collections of literal contexts at once.

## 2. Positive pressure proof

Consider IID blocks: a singleton letter \(a\) or \(b\) has probability \((1-\theta)\mu(a)\) or \((1-\theta)\mu(b)\), and a special phrase block \(u\) has probability \(\theta\nu(u)\). Special labels are retained, even for one-letter phrases. Thus the blocks have a genuine probability distribution. A block sequence determines a literal word and a marked tiling, but not necessarily uniquely from the word alone.

Given a marked tiling whose underlying word is in \(C^*\), its codeword factorization is unique. Group the specials according to the connected components of their touched-codeword intervals. Each component occupies a contiguous list of factors, and consecutive components touch disjoint lists. Untouched factors are individual singleton-only tiles. Thus there is a unique decomposition into tiles, of two kinds:
* a single untouched codeword, weight \(\mu(c)(1-\theta)^{|c|}\);
* a \(k\)-cluster, weight \(\theta^k\prod_i\nu(u_i)\prod_j\mu(x_j)(1-\theta)^{|x_j|}\).

This argument includes specials lying entirely within a codeword, specials crossing arbitrarily many codeword boundaries, and adjacency exactly at a codeword boundary (which creates separate components). Since the marked blocks and the UD factorization determine all tiles, concatenating a sequence of tiles is injective into marked block sequences. For any finite family of tiles of maximum literal length \(T\), concatenations of \(m\) tiles have lengths at most \(mT\). The total probability of IID-block sequences hitting any given length is at most 1, since block lengths are strictly positive. Hence the sum of their weights is at most \(mT+1\). Taking the \(m\)-th root and then \(m\to\infty\) bounds the tile weight sum by 1. Taking the supremum over finite families proves (1), including convergence.

Apply \((1-\theta)^d\ge1-d\theta\) to the singleton tiles and \(G_1\) to obtain (2). For (3), the degree-three Taylor polynomial of \((1-\theta)^d\) at zero is a lower bound on \([0,1]\): for \(d\le3\) equality holds and otherwise the fourth derivative is nonnegative. Use this on singleton tiles, the degree-one bound on \(G_1,G_2\), and omit the remaining nonnegative cluster sums. The stated bound on \(s\) follows by choosing \(\theta=\min(1/2,s/(2\Lambda_1))\) for \(s>0,\Lambda_1>0\); if \(\Lambda_1=0\), choose \(1/2\). If the minimizing cap is active then \(\delta\ge s/4\); otherwise \(s^2\le4\Lambda_1\delta\).

For (4), for each fixed special phrase and fixed outer lengths \(a,b<K\), the two uncovered strings range over at most \(n^2\) prefix/suffix pairs. Their probability is at most \(P^{a+b}\), and the word with marked occurrence has at most one parse. Thus
\[
 G_1(e^\lambda,\nu)\le n^2/(1-\sqrt P)^2.
\]
If \(\Gamma_1>\ell\), then \(\Gamma_1\ge1/2\) under \(F\ge1/2\). Jensen applied to the uncovered-length distribution of the one-cluster sum gives
\[
 \Lambda_1\le\lambda^{-1}\Gamma_1
                 \log\!\left(\frac{n^2}{(1-\sqrt P)^2\Gamma_1}\right)
             \le c_p\Gamma_1\log(2n).
\]
Also, \(\mu(c)\le P^{|c|}\) and concavity of entropy give
\[
 \ell\le F\log(n/F)/\log(1/P)\le c'_p\log(2n).
\]
Choose a constant \(c\ge1\) large enough that
\(\Lambda_1\le c\Gamma_1\log(2n)\) and \(\ell\le c\log(2n)\).
For \(\delta>0\) take \(\theta=\sqrt{\delta}/(4c\log(2n))<1\).
Then (2) gives \(s\le\delta/\theta+\sqrt{\delta}(\ell+s)/4\).
Rearranging proves (4). For \(\delta=0\), divide (2) by \(\theta\) and let \(\theta\downarrow0\). The proof is independent of the lengths of the special phrases and \(K\).

## 3. Signed cluster identity and proof of Theorem B

All occurrences of the equal-length nonoverlap set \(U\) in any literal word are disjoint. Give each singleton letter signed weight \(\mu(a)z\) or \(\mu(b)z\), and each special signed weight \(-\mu(u)z^L\). The sum of tiling weights of a word is its Bernoulli monomial times the sum of \((-1)^{|J|}\) over all subsets of its occurrences. It is the monomial if the word avoids \(U\), zero otherwise.

Consequently the all-word avoidance series \(H(z)\), including the empty word, satisfies the exact formal identity
\[
 H(z)=\frac{1}{1-z+\epsilon z^L}.
\]
Its coefficients are nonnegative. The denominator is positive at \(z=1\) and negative at \(z=1+2\epsilon\), since \((1+2\epsilon)^L\le e^{2\epsilon L}\le e^{1/2}<2\). There is no positive root at or below 1. The first positive root \(z_*=1+\tau\) is in \((1,1+2\epsilon)\), satisfies \(\tau=\epsilon z_*^L\ge\epsilon\), and is the convergence radius by the classical positive-real-singularity theorem for nonnegative-coefficient power series (Pringsheim's theorem). This also follows from the usual finite pattern-avoidance generating function. In particular \(H(z)\) is finite for \(1\le z<z_*\).

Let \(H_C(z)\) count the words in \(C^*\) avoiding \(U\) with Bernoulli weight. Coefficientwise \(0\le H_C\le H\). Group the signed tilings using exactly the same unique cluster decomposition as in Section 2. As a formal power series,
\[
 (1-S_C(z))H_C(z)=1,\quad
 S_C(z)=\sum_c\mu(c)z^{|c|}
             +\sum_{k\ge1}(-\epsilon z^L)^kG_k(z,\nu).    \tag{6}
\]
Each degree is finite (all phrases and tiles are nonempty). To use this identity near the positive root we must justify absolute convergence of the signed tile sum, not merely manipulate a divergent alternating series.

For a prescribed ordered list of \(k\) specials, each outer uncovered string of a prescribed length has at most \(n\) possibilities, and each inner string of a prescribed length at most \(nK\) possibilities, being a substring of a codeword. Each tuple of uncovered strings permits at most one cluster by UD. Summing the geometric majorant gives
\[
 G_k(e^\lambda,\nu)\le A^{k+1}.
\]
At \(x_0=1-\theta_0\), (1) gives \(G_k(x_0,\nu)\le\theta_0^{-k}\).
Writing \(a_0=-\log x_0\le2\theta_0=\lambda/(4M)\), weighted Hölder interpolation at any \(1\le z\le e^{\lambda/(4M)}\) gives
\[
 G_k(z,\nu)
 \le G_k(x_0,\nu)^{1-\eta}G_k(e^\lambda,\nu)^\eta
 \le\theta_0^{-k} e^{(k+1)/2},\qquad
 \eta=\frac{\log z+a_0}{\lambda+a_0}\le1/(2M).
\]
Here \(P\ge1/2\), so \(\theta_0<1/4\). The smallness hypothesis ensures \(\log z_*\le2\epsilon\le\theta_0/(8e)\) and \(\tau/\theta_0\le1/(8e)\). Hence (6) converges absolutely and uniformly for \(|z|\le z_*\), by the geometric majorant at \(z_*\); all coefficients in \(G_k\) are nonnegative. Its terms of order \(k\ge2\) at \(z_*\) have absolute sum at most \(2e^{3/2}\tau^2/\theta_0^2\).

Since \(H_C(z)\) is finite and at least 1 for \(1\le z<z_*\), the formal identity becomes an ordinary absolutely convergent product and gives \(S_C(z)=1-1/H_C(z)<1\). By continuity \(S_C(z_*)\le1\). For the first cluster coefficient, \(z_* e^{\theta_0}\le e^{\lambda/(4M)}\). For every uncovered length \(d\),
\(z_*^d-1\le(\log z_*)d z_*^d\le(\tau/\theta_0)(z_*e^{\theta_0})^d\).
Therefore
\[
 0\le G_1(z_*,\nu)-\Gamma_1
             \le e\tau/\theta_0^2.
\]
Finally \(\sum_c\mu(c)z_*^{|c|}\ge F+\tau\ell\). Use the lower estimate of the signed tile sum at \(z_*\), subtracting the first-coefficient variation and the whole absolute tail. Since \(e+2e^{3/2}<32\), this proves (5).

### Exact rational truncation certificates

For rational \(p,z,\theta\) and equal-length \(U\), set \(x=1-\theta\), \(\sigma=\epsilon z^L\), \(A_z=(z/x)^{K-1}\), \(r=\sigma A_z/\theta\). Suppose \(1\le z<z_*\) and \(r<1\). The uncovered length bound gives, for any integer \(m\ge1\),
\[
 \sum_{k\ge m}\sigma^kG_k(z,\nu)
 \le A_z r^m\left[1-\sum_c\mu(c)x^{|c|}
             -\sum_{1\le k<m}\theta^kG_k(x,\nu)\right].
\]
This follows termwise by comparison with (1). Thus a necessary **exact rational** UD inequality is that the truncated signed sum in (6) through \(k=m-1\), less this explicit error bound, is at most 1. For example, take \(m=3\) and \(z=1+\epsilon\), verifying \(r<1\) and \(\epsilon L z^{L-1}<1\); the latter and the positive denominator verify \(z<z_*\) under the rare-phrase hypothesis. The replay below checks this certificate and the finite formal identities independently. No numerical root solver is required.

## 4. Consequence for marker-only optimization: long literal contextual rigidity

Specialize to \(p=2/3,\ q=1/3\), and a short UD dictionary with no pure-a word. For any fixed nonnegative context length \(t\), consider the family
\[
 {\cal U}_{K,t}=\{a^K b v:\ |v|=t,\ v\text{ ends in }b,\
                         v\text{ contains no }a^Kb\}.
\]
At \(t=0\) take the single empty context. These phrases are mutually nonoverlapping: a proper overlap of length at most \(K\) would end in both \(a\) and \(b\); any longer overlap would start a second literal \(a^Kb\) at a positive index inside a member, which is impossible by construction. Hence every subset \(S\) of contexts is eligible for Theorem B when rare enough. The allowed range includes **exponentially long** contexts, namely every \(t\ge0\) satisfying
\[
 q p^K(K+1+t)\le1/4.
\]
The mass of the full phrase family is at most \(q p^K\); thus \(\epsilon L\le1/4\) for every subset, and the other smallness hypothesis is automatic for sufficiently large \(K\), uniformly in \(t\) and \(C\), since \(n<2^{K+1}\) and \(p^K\log(2nK)\to0\).

For any fixed \(\eta>0\), let \(S\) be **all** eligible contexts with \(\ell-\Gamma(a^Kbv)\ge\eta\). If \(S\ne\varnothing\), the average deficit in (5) is at least \(\eta\). Since \(\tau\le2q p^K\), its error is at most \(\eta\tau/2\) for large \(K\), again uniformly in \(t\). Therefore
\[
 \sum_{v\in S}\mu(v)\le\frac{2\delta}{\eta q p^K}.         \tag{7}
\]
The same bound holds for reverse dictionaries, giving the left-context test as well. If instead one takes \(S\) to be all contexts of positive deficit, (5) gives the quantitative integrated bound
\[
 \sum_{v\text{ eligible}}\mu(v)(\ell-\Gamma(a^Kbv))_+
 \le\frac{\delta}{q p^K}+C p^K\log^2(2nK).               \tag{8}
\]
Combining (4) and (8) bounds the weighted absolute deviation by the right side of (8) plus \(C\log(2n)\sqrt\delta\).

In the all-even case (no pure-b word), A100's canonical reserve theorem implies that an unbounded marker-only cost divided by source cardinality requires critical truncated short dictionaries with \(n_{\rm source}\delta/p^K\to0\). Such a sequence has \(K\to\infty\): for bounded \(K\) there are finitely many literal dictionaries, each incomplete when there is no pure-a word. By (7), in **either orientation**, for **every** fixed \(\eta>0\) and every allowed context length (even exponentially long), the Bernoulli mass of constant-deficient eligible contexts is \(o(1/n_{\rm source})\). Thus it suffices to find, at each potentially critical cutoff, one orientation and one allowed length with deficit at least a fixed \(\eta\) on context mass at least \(c/n_{\rm source}\) for fixed \(c>0\). That would prove the linear optimized-marker bound for that class. This strengthens the earlier gap-only necessary conditions without proving that such a context set exists universally. The joint short-tree cardinality is a separate issue.

## 5. Strict separation from all IID gap-law tests

Take the ten-word macro dictionary consisting of all three length-3 words with two a's, all four length-4 words with three a's, and the three words aabb, abab, abba. Its biased mass at macro a-probability \(s\) is
\[
 F_0(s)=1-s(3s-2)^2-(1-s)^4\le1
\]
for all \(s\in[0,1]\). This is the known A100 scalar barrier head. Substitute macro a by b and macro b by ba. These are a suffix code, so the substitution is injective on macro strings. Every resulting codeword begins in b, and each b-gap is either 0 or 1. For any IID gap law \(h\) (arbitrary support), the gap-law transition matrix is rank one and its spectral radius is precisely \(\sum_{c\in C_0}h(0)^{A(c)}h(1)^{B(c)}\le1\). Indeed if \(h(0)+h(1)>0\) normalize the two masses to obtain \(F_0\) and multiply each term by a factor at most 1; if the sum vanishes the result is immediate. Thus **every** gap-law spectral inequality holds.

However the macro strings \((aab)(aaba)=(aaba)(aba)\) give a literal collision in the encoded dictionary. The special phrase equal to this encoded string, with \(\nu\) concentrated on it, has at least two distinct zero-uncovered one-cluster tilings if one counts codeword factorizations. Their combined positive weight at \(\theta=3/4\) is at least \(3/2\), violating (1). More generally positive pressure counted with factorization multiplicity characterizes UD: every non-UD collision provides exactly this rejection with a special of its full collision length. For UD, the finite phrase coefficients reduce to unique parsing as in the theorem. This strict separation is about order-sensitive certificates, not a genuine UD counterexample or a claim that the artificial dictionary has no weighted replacement.

## 6. Evidence, limits, and next tasks

* [Exact standard-library replay](../sims/phrase_pressure76.py): 180 random UD dictionary/phrase mixtures, three rational positive tilts each with linear and quadratic bounds; 36 independently enumerated signed formal identities through degree 8 (782 parsed strings); 180 exact rational signed-tail certificates; explicit all-gap-law separation and 77 all-bias odd-reserve barrier checks. PASS, fixed RNG seed 761311.
* [Lean arithmetic](../sims/LiteralPhrasePressure76.lean): six declarations checked locally, using only propext/Quot.sound or no axioms. The analytic pressure theorem, Pringsheim/Hölder steps and UD parsing argument are mathematical proofs, not fully Lean formalized.
* This is author-level, with independent review and external novelty check pending. In particular it uses classical nonoverlap generating functions and a new codeword-cluster decomposition/quantitative application, not a claim of novelty for the classical tools. A limited search found related incompletable-word length work, not a proof of these normalized contextual bounds.
* No change to complete-original solution counts. The new high-value problem is to exploit finite-codeword states across a long a-gap and (7), or produce a genuinely UD atom/context-flat sequence; the odd-reserve low-rank budgets and the simultaneous short carry count must be treated separately.
