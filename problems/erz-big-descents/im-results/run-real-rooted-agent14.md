# ERZ real-rootedness: all eligible pairs, long zero runs, and two remaining positive-sum reductions

Agent 14, 2026-12-01. Partial theorems and reductions for Conjectures 4.4 and 4.6 in Elizalde–Rivera–Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Ann. Comb. (2026). No original-solution count increment.

**Current status:** both remaining cases below are resolved at candidate level by [all-size 132/213 RR](erz-all-size-rr-agent14.md) and [all-size exceptional LC](exceptional-lc-tiling-agent14.md). This earlier note preserves the independent run theorem and original reductions.

## 1. A general real-rootedness theorem for long zero runs

Let \(w_1,\ldots,w_{n-1}\) be independent Bernoulli bits with arbitrary probabilities, and append \(w_n=1\). For any integer \(r\ge1\), let \(X\) be the number of occurrences of \(0^r1\) (equivalently, the number of maximal zero runs of length at least \(r\)). Then \(\mathbb E[t^X]\) has only real nonpositive roots.

**Proof.** Index possible occurrences by their terminal positions \(i=r+1,\ldots,n\), and let \(A_i\) be the occurrence event, \(p_i=\Pr(A_i)\). If \(0<|i-j|\le r\), the two events conflict, since the earlier terminal 1 would be a later required zero. If all pairwise distances exceed \(r\), the sets of underlying bits are disjoint, hence the events are mutually independent. Thus
\[
 \mathbb E[t^X]
 =\sum_{S\subseteq\{r+1,\dots,n\}}\Pr(\bigcap_{i\in S} A_i)(t-1)^{|S|}
 =\sum_{S\text{ independent in }P_{n-r}^{\,r}}\prod_{i\in S} p_i\,(t-1)^{|S|}.
\]
Here \(P_m^r\) is the graph with vertices \(1,\ldots,m\) joined whenever their distance is at most \(r\), with the empty graph interpreted for \(m\le0\). Its neighbors on either side of any vertex form a clique, so it is claw-free. The weighted independence polynomial of any claw-free graph is real-rooted for all nonnegative vertex weights: rational weights are handled by multiplying by a common denominator and replacing a vertex of integer weight \(a\) by a clique of \(a\) adjacent true twins, deleting zero-weight vertices. This preserves claw-freeness (three independent neighbors in the new graph would project to three distinct independent neighbors in the old graph; none can be a twin of the center). The ordinary independence polynomial of the enlarged graph is real-rooted by Chudnovsky and Seymour, [The roots of the independence polynomial of a clawfree graph](https://doi.org/10.1016/j.jctb.2006.06.001), JCTB 97 (2007), 350–357. Rescaling the variable and taking rational limits proves the weighted claim; constant term 1 prevents the zero polynomial limit. The real-rootedness survives translating the variable by \(-1\), and nonnegative probability coefficients exclude positive roots. QED.

In particular for fair bits before the deterministic last 1, every occurrence weight is \(2^{-r-1}\) except the terminal event's weight \(2^{-r}\). For \(n>r\) this gives the explicit shifted polynomial
\[
 \sum_{w\in\{0,1\}^{n-1}1} t^{\#0^r1(w)}
 =2^{n-1}\sum_{k\ge0}\left[\binom{n-rk}{k}
 +\binom{n-1-rk}{k-1}\right]\left(\frac{t-1}{2^{r+1}}\right)^k.
\]
Use binomial zero convention, including the second term zero for \(k=0\). For \(n\le r\), it is the constant \(2^{n-1}\). The first binomial counts \(k\)-subsets of a line of \(n-r\) vertices separated by at least \(r+1\); subtract \(r(j-1)\) from the \(j\)-th selected position. The second binomial counts such subsets containing the final vertex, which has twice the weight. The constant term in the shifted variable is 1.

## 2. Consequences for two-pattern classes

ERZ's left-to-right maximum value-set bijection for \(\{231,321\}\) sends a permutation to a binary word ending in 1. Each block consists of its maximum followed by the other values in its consecutive interval in increasing order. The only possible descent is at the first step of a block; its size is the number of zero bits immediately before the corresponding 1. Therefore \(\mathrm{des}_s\), the count of drops strictly greater than \(s\), corresponds to occurrences of \(0^{s+1}1\), for every integer \(s\ge0\). The theorem proves real-rootedness for every such threshold, for \(\{231,321\}\) and its reverse-complement \(\{312,321\}\).

For \(\{213,231\},\{213,312\}\) and their equivalent sets, ERZ Theorems 3.1 and 3.3 give
\[
 P_n(t)=\sum_{k\ge0}\binom n{2k+1}t^k
 =\frac{(1+\sqrt t)^n-(1-\sqrt t)^n}{2\sqrt t}.
\]
For \(n\ge1\) the roots are \(-\tan^2(j\pi/n)\) for \(1\le j\le\lfloor(n-1)/2\rfloor\), by substituting \(\sqrt t=i\tan(j\pi/n)\); the number of distinct roots equals the degree. The other eligible two-pattern polynomials are constant, linear, or the \(\{123,321\}\) polynomials of degree at most two given in ERZ Section 3.6. For that pair, \(B_0=B_1=1,\ B_2=2,\ B_3=2+2t,\ B_4=(1+t)^2,\ B_n=0\) for \(n\ge5\); the zero polynomial is treated as vacuously real-rooted as in the source conjecture.

This covers every eligible pair by ERZ Theorem 1.2. The exceptional bdes-Wilf class comprises exactly three sets \(\{123,132\},\{123,213\},\{132,213\}\), not covered by Conj. 4.4. The known single-pattern cases are 123 (reported in ERZ), 231 and 312 (ERZ Theorem 4.5), 321 ([Alexandersson 2026, formalized in Lean, see current SymCat open-problems page](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), accessed 2026-12-01). Therefore the only remaining single-pattern issue for Conj. 4.4 is \(\{132\}\) and its reverse-complement \(\{213\}\).

## 3. Positive Narayana-binomial reduction for the 132 family

Map a 132-avoiding permutation to its binary maximum tree (left subtree entries exceed all right subtree entries). A right-child edge contributes one big descent unless both its endpoints have empty left subtrees: the actual descent is from the root maximum to the first inorder entry of the right subtree. If the root left subtree is nonempty the gap is at least two; otherwise that gap is one iff the right child has no left subtree. Left-child edges contribute no descents. Use the left-child/right-sibling representation of an ordered rooted tree with an added virtual root, so a binary node without left child is a leaf of the ordered tree. The right-child edges now become adjacent sibling pairs, and big descents correspond to sibling pairs not both leaves.

Let \(I\) be the number of internal vertices (including virtual root), \(L=n+1-I\) the number of leaves, and \(R\) the total number of maximal consecutive leaf-sibling runs. For \(n\ge1\), there are \(n-I=L-1\) adjacent sibling pairs and \(L-R\) leaf-leaf pairs; hence \(\mathrm{bdes}=R-1\). Equivalently under the depth-first Dyck path bijection, \(R\) is the number of maximal runs of consecutive peaks \(UD\).

Delete all leaves to obtain the internal ordered tree with \(d+1=I\) vertices. Its \(d\) edges yield \(2d+1\) gaps among its lists of children, one before and after each list, with one gap when a list is empty. If it has \(j+1\) leaves, those \(j+1\) empty-list gaps must receive a nonempty leaf run to keep these vertices internal in the full tree. All other \(2d-j\) gaps may be filled or left empty independently. Choose \(k-j\) of those to achieve \(R=k+1\), then distribute the \(n-d\) leaves positively among the \(k+1\) selected gaps. The number of internal trees with \(d\) edges and \(j+1\) leaves is the classical Narayana number \(N_{d,j}=\binom{d}{j+1}\binom{d}{j}/d\) for \(d\ge1\), with \(N_{0,0}=1\).

Consequently for \(n\ge1,k\ge0\),
\[
 b_{n,k}(132)
 =\sum_{d=0}^{n-1-k}\binom{n-1-d}{k}
 \sum_{j=0}^{\min(d,k)}N_{d,j}\binom{2d-j}{k-j}.
\]
This is an exact positive formula with a structural explanation. For each fixed \(d\), the inner coefficient polynomial is \((1+t)^{2d}N_d(t/(1+t))\), real-rooted by the classical Narayana result and the negative-root fractional-linear transform. Multiplying its \(k\)-th coefficient by \(\binom{n-1-d}{k}\) preserves real-rootedness by the finite multiplier sequence theorem (Schur–Szegő composition, or the Pólya–Schur criterion, since \(\sum_k\binom{m}{k}t^k/k!\) is a Laguerre polynomial at \(-t\)). Thus every fixed-internal-size summand is real-rooted. The sum over \(d\) is **not** known to preserve real-rootedness; the degrees differ, so simple common interlacing is not available. This is a reduction, not a proof of the remaining case.

## 4. Positive binomial formula for the exceptional log-concavity class

By ERZ Lemmas 3.6 and 3.9, the exceptional class is equidistributed with \(\#10+\#011\) on binary words ending in 1. For \(n\ge1\),
\[
 b_{n,k}(\{123,132\})=\sum_{r=1}^n
 \binom{r}{k+2-r}\binom{n-r}{k}.
\]
Proof: split into words starting with 0 or with 1. In a word with \(h\) one-runs, \(\#10=h-1\). Let \(s=k-h+1\) count one-runs of length at least two preceded by a zero. If starting with 0, there are \(h\) zero runs and all \(h\) one-runs are eligible. Choose the \(s\) long runs, fix all \(h-s\) short runs to length 1, and give each remaining run its minimal length. The free lengths are the \(h\) zero runs and \(s\) long one-runs. Stars and bars yields \(\binom{h}{s}\binom{n-h-1}{k}\). If starting with 1, only \(h-1\) one-runs are eligible, and the initial run is free; the contribution is \(\binom{h-1}{s}\binom{n-h}{k}\) (including all-ones word). Set \(r=h+1\) in the first case and \(r=h\) in the second, and apply Pascal's identity, with the binomial-zero convention. This gives the formula.

An exact coefficient recurrence from ERZ Theorem 3.5 was checked for every \(1\le n\le3000\), finding no log-concavity violation. This is evidence only. A naive termwise discrete-midpoint log-concavity argument for the summands fails: at \(n=4,k=1\), the nonzero product of the \(r=1\) summand at \(k-1\) and \(r=2\) summand at \(k+1\) has zero product at the two midpoint summands at \(k\). Hence neither an unsupported discrete Prékopa claim nor positivity of the individual fixed-\(r\) polynomials suffices. The all-size log-concavity was subsequently proved in the linked tiling/Newton manuscript.

## 5. Evidence and limits

The accompanying checker compares the 132 formula against all 132-avoiders through n=9 and the two binary-word formulas against all words ending in 1 through n=13. The log-concavity check is independent exact integer recurrence, no floating point. Scoped search on 2026-12-01 found ERZ's open conjecture and Alexandersson's separate 321 proof, but no earlier explicit graph argument for the two-pattern run class; the graph theorem and ERZ's run bijection themselves are credited prior results. External priority and independent mathematical review pending. These results settle the pair portion of Conj. 4.4, not the whole conjecture, and advance Problem 4.3 for a family. No count increment.
