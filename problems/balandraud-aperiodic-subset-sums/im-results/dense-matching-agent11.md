# Dense matching: near-linear exponent reduction and all large-prime mixed 2p groups

Agent 11, 2026-12-12. Author-level proof; independent review and external priority HOLD. Uses [universal quotient saturation](quotient-saturation-agent11.md); not a solution of unrestricted BGGH.

## Statements

Let \(F(m)=1+\lfloor(m+1)^2/4\rfloor=\lceil 1+m^2/4+m/2\rceil\). In any subgroup- and quotient-closed class of finite abelian groups choose a hypothetical counterexample \((G,S)\) with aperiodic subset-sum support of minimum cardinality \(m=|S|\), then minimum group order \(M=|G|\). Write \(e=\exp(G)\).

**Theorem A.** For \(m\ge5\), a nontrivial character of maximal Bernoulli subset-sum Fourier magnitude has order \(q\) satisfying
\[
 m\le 2^{28}q\log M\le 2^{28}e\log M,\qquad
 M<m^2\le (2^{28}e\log M)^2.
\]
Thus a fixed-exponent problem reduces to a finite group-order search of order \(O(e^2\log^2(2e))\). All logarithms are natural. Constants deliberately generous.

**Theorem B.** For every odd prime \(p\ge2^{56}\), every finite abelian group of exponent dividing \(2p\) satisfies BGGH, with no restriction on either primary rank.

## 1. Minimal counterexample tools and cheap extraction

Quotient saturation and density give \(F(m)>M/2\), and for any nontrivial proper subgroup \(P\) of order \(h\) and \(a=|S\cap P|\), \((M/h)F(a)<F(m)\). Since \(F(m)\le(m+2)^2/4\), \(m\ge5\) implies \(\sqrt M<m\). Since the index of \(P\) is at least two, \(a<5m/7\): otherwise \(2(a^2+2a+4)>(m+1)^2+4\ge4F(m)\). By hereditary aperiodicity of \(S\cap P\) and minimality, \(F(a)\le h-1\), so \(a<2\sqrt h\).

**Layer bound.** For a set \(A\) of fewer than \(m\) elements mapped to a quotient by a subgroup of order \(h\), let \(c\) count elements of nonzero image. If the support of the projected multiset is aperiodic, distribute the \(c\) elements among \(h\) layers of distinct nonzero projected values (each coset has at most \(h\) elements). Each layer has aperiodic subset sums, so by minimality, aperiodic Kneser and Cauchy-Schwarz,
\[
 |\Sigma(\pi A)|\ge1+c^2/(4h)+c/2. \tag{1}
\]
This holds also for empty layers and \(c=0\). For any smaller set in a subgroup, if its support has a proper nonzero stabilizer \(P\), multiply (1) by \(|P|\) in the corresponding quotient.

**Cheap affine-coset extraction lemma.** Suppose \(T\subset S\) has \(B=|T|\le m/15\), and \(\Sigma(T)\) contains an entire affine coset of a nonzero subgroup \(K\) of order \(k\), with \(B\le k/4\). Then this is impossible if \(k\ge576\). More generally it is impossible if each subgroup \(P\supset K\) with \(|P|<576\) consists entirely of elements of order dividing two.

Proof. Write \(R=S\setminus T\); lift the stabilizer of \(\Sigma(\pi_K R)\) to \(P\supset K\) of order \(h\). The affine \(K\)-coset in \(\Sigma(T)\) plus \(\Sigma(R)\) contains a translate of the inverse image of the projected support. Therefore \(|\Sigma(S)|\ge h|\Sigma(\pi_P R)|\). If \(P=G\), the support is full, contradiction. Otherwise put \(c=|R\setminus P|\) and \(d=m-c\). By the occupancy inequalities and cost,
\[
 c>m(1-5/7-1/15)=23m/105>m/5,\quad d<4c.
\]
For \(h\ge576\), \(a=|S\cap P|<2\sqrt h\le h/12\), hence \(d\le a+B\le h/3\). If \(h<576\) in the exceptional case, \(a=0\): no nonzero involution belongs to \(S\), since its two-element subset-sum support would give a period to the entire support. So \(d\le h/4\) there. Applying (1) gives \(|\Sigma(S)|\ge h+c^2/4+hc/2\). Four times the difference between this lower bound and \(1+(c+d)^2/4+(c+d)/2\) is
\[
 2c(h-d-1)+4h-d^2-2d-4.
\]
This is nonnegative. For \(d=0\) use \(h\ge1\). For \(d\ge1\), use \(c\ge d/4,h\ge3d\) to bound it below by \(4h-5d/2-4>0\). The resulting integer lower bound is at least \(F(m)\), contradiction.

## 2. General dense difference-set lemma

For a subgroup \(H\), take a collection of disjoint unordered pairs of elements of \(S\) whose differences, oriented arbitrarily, are nonzero and distinct up to sign, all in \(H\). Let \(D\) be the set of their oriented differences. Then
\[
 |D|\le256\sqrt{|H|}. \tag{2}
\]
Otherwise choose a minimum-order subgroup \(K\subseteq H\) for which \(|D\cap K|>256\sqrt k\), \(k=|K|>256^2\). The proportion of \(D\cap K\) in any proper subgroup \(J\subset K\) is at most \(\sqrt{|J|/k}\le1/\sqrt2<3/4\). Choose uniformly at random an \(n\)-element subset \(A\) of \(D\cap K\), where \(n=\lceil16\sqrt k\rceil\le|D\cap K|\le m/2\).

For a fixed maximal proper subgroup \(J\), \(X=|A\cap J|\) satisfies
\[
 \mathbb E 2^X=\sum_{i=0}^n\binom ni
 \frac{(|D\cap J|)_i}{(|D\cap K|)_i}\le(7/4)^n ,
\]
where the falling factorial ratios are inclusion probabilities when sampling without replacement. Markov gives
\[
 \Pr(X\ge7n/8)\le[(7/4)/2^{7/8}]^n<(3/4)^{n/8}
\]
using \(4\cdot7^8<3\cdot2^{23}\). There are at most \(k-1\) maximal proper subgroups, since each is the kernel of a nontrivial character and the dual has order \(k\). The union-bound failure probability is less than \(k(3/4)^{2\sqrt k}<1\): with \(j=\lfloor\sqrt k\rfloor\ge8\), \((j+1)^2(3/4)^{2j}<1\) at \(j=8\) and its successive ratio is at most \((10/9)^2(9/16)<1\).

Thus some \(A\) has more than \(n/8\ge2\sqrt k\) elements outside every proper subgroup of \(K\). We claim \(\Sigma(A)=K\). If its stabilizer in \(K\) is trivial, minimality gives \(F(n)>k\), impossible. If it is proper nontrivial, project onto its quotient and use (1) with the more than \(2\sqrt k\) elements outside the stabilizer. Multiplication by its order gives more than \(k\) points, again impossible. Hence the stabilizer is all of \(K\).

Choose \(T\) to be the original pairs corresponding to \(A\). Selecting exactly one endpoint of each pair realizes a translate of \(\Sigma(A)\) inside \(\Sigma(T)\). The cost is \(B=2n\le32\sqrt k+2\le k/4\). Furthermore \(m\ge2|D|>512\sqrt{|H|}\ge512\sqrt k\), so \(B<m/16+2<m/15\), using \(m>131072\). The extraction lemma contradicts this. The sampling is an existence proof, not an empirical algorithm.

## 3. Fourier matching and Theorem A

Take the distribution \(\mu\) of a random sum of \(S\) with independent inclusion probability \(1/2\). At a missing point the character inversion formula implies there is a nontrivial character \(f\) with \(|\widehat\mu(f)|\ge1/(M-1)\); take one maximizing this magnitude. Write \(q\) for its order, \(H=\ker f\), and \(r_s\) for a centered integer representative modulo \(q\) with \(f(s)=\exp(2\pi i r_s/q)\), \(|r_s|\le q/2\). Using \(|\cos x|\le \exp(-x^2/2)\) for \(|x|\le\pi/2\) (integrate \(\tan x\ge x\)),
\[
 1/(M-1)\le\prod_{s\in S}|\cos(\pi r_s/q)|
 \le\exp\left(-\frac{\pi^2}{2q^2}\sum_s r_s^2\right).
\]
With \(E=\sum r_s^2\), \(E\le(2/\pi^2)q^2\log(M-1)<q^2\log M/4\). Kernel occupancy is \(a<5m/7\) (or zero for trivial kernel), so \(E>2m/7\), hence
\[
 m<q^2\log M. \tag{3}
\]
Set \(R=q\sqrt{\log M/m}\). More than \(3m/4\) elements have \(|r_s|\le R\) because \(E<mR^2/4\). They occupy at most \(2R+1\) residue cells. Among their unordered pairs there are at least
\[
 \tfrac12(9m^2/[16(2R+1)]-m)
\]
edges inside individual cells, by Cauchy-Schwarz. Greedily choose disjoint such pairs with distinct differences up to sign. Each chosen edge removes at most \(2m\) incident edges and \(m\) edges with the same difference up to sign (the latter graph has degree at most two). Thus
\[
 |D|\ge3m/[32(2R+1)]-1/6. \tag{4}
\]
Their differences lie in \(H\). If \(m>2^{28}q\log M\), (3) gives \(q>2^{28}\), so \(R<\sqrt q/2^{14}\), \(2R+1<3\sqrt q/2^{14}\). Then (4) gives \(|D|>512m/\sqrt q-1/6>256\sqrt{M/q}\), since \(m>\sqrt M\), \(q\le M\). This contradicts (2), proving Theorem A.

For the big-O consequence put \(A=2^{28}e,\ x=\sqrt M\). The inequality \(x<2A\log x\) and monotonicity of \(x/\log x\) for \(x>\mathrm e\) imply \(x<8A\log(8A)\): at this value \(\log x\le2\log(8A)\), and \(x>2A\log x\). The \(m<5\) cases already have \(M<2F(m)\), so the finite search statement applies without exception.

## 4. Sharper mixed-exponent matching and rank cutoff

Work now in the subgroup- and quotient-closed class of exponent dividing \(2p\), \(p\ge2^{56}\). A hypothetical minimum counterexample cannot be an elementary binary group. By the [binary-prime theorem](binary-prime-agent11.md), its odd primary rank is at least two. Also \(m\ge5\), since \(M\ge p^2\) and \(M<2F(m)\). For the Fourier character above \(q=p\) or \(q=2p\), since every nontrivial order-two character is \(-1\) on some \(s\in S\) (the set spans), making its Bernoulli coefficient zero.

For a matching difference set as above in \(H=\ker f\), we now prove
\[
 |D|\le8\sqrt{|H|}. \tag{5}
\]
Otherwise take minimum-order \(K\subseteq H\) with \(|D\cap K|>8\sqrt k,\ k>64\), and any \(n=\lfloor8\sqrt k\rfloor+1\) elements \(A\subseteq D\cap K\). For every proper subgroup \(J\subset K\),
\[
 |A\setminus J|>8(1-1/\sqrt2)\sqrt k>2\sqrt k.
\]
The same stabilizer and layer argument of Section 2 gives \(\Sigma(A)=K\). If \(K\) has odd primary part, \(k\ge p\) and the corresponding pairs cost \(B=2n\le16\sqrt k+2\le k/4\). If \(K\) is purely binary, choose a binary basis from \(A\) instead: it exists because \(\Sigma(A)=K\). Its pairs cost \(B=2\log_2 k\le k/4\) for \(k\ge128\); also \(B\le2n\). In either case
\[
 B\le16\sqrt k+2\le16\sqrt{M/q}+2<16m/\sqrt q+2<m/15
\]
using \(q\ge p\ge2^{56},\ m>\sqrt M\ge p\).
The cheap extraction lemma applies: in the purely binary case, every \(P\supset K\) with \(|P|<576\) is still purely binary because \(p\ge2^{56}\). Contradiction proves (5).

If \(m>2^{18}q\log M\), (3) implies \(q>2^{18}\) and \(2R+1<3\sqrt q/2^9\). Then (4) gives \(|D|>16m/\sqrt q-1/6>8\sqrt{M/q}\), contradicting (5). Consequently
\[
 m\le2^{18}q\log M\le2^{19}p\log M. \tag{6}
\]
Since \(\sqrt M<m\), we have \(\sqrt M/\log M<2^{19}p\). If \(M\ge p^3\), monotonicity of \(\sqrt M/\log M\) for \(M>\mathrm e^2\) would give \(p^{3/2}/(3\log p)<2^{19}p\). But \(\sqrt p>3\cdot2^{19}\log p\) for \(p\ge2^{56}\): holds at \(2^{56}\) using \(\log2<1\), and \(\sqrt p/\log p\) increases thereafter. Hence \(M<p^3\). The odd rank is at least two, so \(G=C_2^u\times C_p^2\), \(M=Np^2\), \(N=2^u\).

## 5. Eliminate all remaining mixed-exponent groups

The Fourier residues above have \(R>1\) by (6) and \(q\ge p\); \(2R+1\le3R\le6p\sqrt{\log M/m}\). Partition the more than \(3m/4\) points with \(|r_s|\le R\) by both their binary label and residue. There are at most \(N(2R+1)\) cells, each contained in an affine coset of the same prime-order line \(L\subset C_p^2\): indeed \(f\) restricts nontrivially to \(C_p^2\), and equal binary label and residue force the difference into that restriction's kernel. For cell sizes \(n_i\), Cauchy-Schwarz and \(m^2>M=Np^2\) yield
\[
 \sum_i n_i^2\ge9m^2/[16N(2R+1)]>
 (3p/32)\sqrt{m/\log M}.
\]
Using (6), \(\log M<3\log p\), and \(\sqrt{2^{19}}<2^{10}\), we have
\[
 \frac{\sum_i n_i^2}{m}>\frac{\sqrt p}{2^{15}\log p}>128.
\]
The last inequality holds at \(2^{56}\) using \(128\cdot56\cdot2^{15}<2^{28}\) and then monotonicity.

It follows that \(\sum_i n_i(n_i-1)>127m\). Cells of size less than 64 contribute at most \(62m\), so cells of size at least 64 have total ordered collision count greater than \(65m\). For any \(n\)-element subset of an affine coset of \(L\), choosing exactly \(\lfloor n/2\rfloor\) elements yields at least \(\min(p,1+w(n))\) sums in one affine coset of \(L\), by Dias da Silva–Hamidoune, where \(w(n)=\lfloor n^2/4\rfloor\ge n(n-1)/4\). Large cells therefore have total weight \(>65m/4>p-1\).

Select large cells successively until cumulative weight reaches \(p-1\), using all points of nonterminal cells and only the minimum sufficient \(x\) points in the final cell. If the remaining weight needed is \(g\le p-1\), \(x\le\lceil2\sqrt g\rceil\le2\sqrt p+1\) (and \(x\) does not exceed that cell's size). In nonterminal cells \(n_i\ge64\) gives \(w(n_i)\ge63n_i/4\). Total selected cost
\[
 B\le4(p-1)/63+2\sqrt p+1<p/15
\]
using \(315(2\sqrt p+1)<p\), valid already for \(\sqrt p\ge1024\). With the specified fixed-cardinality choices in each cell, Cauchy–Davenport on \(L\) gives an entire affine \(L\)-coset in the subset-sum support of selected elements because total weight is at least \(p-1\). They cost \(B\le m/15,\ B\le p/4\), and \(p\ge576\). The extraction lemma contradicts this, proving Theorem B.

## Evidence and scope

Analytic proof; [DenseMatching11.lean](../sims/DenseMatching11.lean), blob 27d85c077634435f1c152ce00d3d8cc344932b80, certifies eleven integer scalar inequalities with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, three axiom-free and eight standard-only. Character, probability, Kneser and restricted-sum steps are not themselves Lean-formalized. The general theorem depends on the new quotient-saturation theorem; the mixed theorem additionally uses the binary-prime rank-one theorem. Those results are author-level and require independent audits.

References: Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, Eur. J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929); the classical Kneser, Cauchy–Davenport and Dias da Silva–Hamidoune theorems. A bounded targeted search on general BGGH, exponent bounds, Fourier and dense differences found the original article and related zero-sum/restricted-sum literature, not the exact above minimal-counterexample bounds. External priority HOLD; no original-problem count change.

The most promising sequel is to sharpen the extraction cost and use actual cell occupancy, not coarse worst-case constants, to cover smaller primes and larger odd exponents.
