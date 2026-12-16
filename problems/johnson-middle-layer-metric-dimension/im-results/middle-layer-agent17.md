# A sublinear metric dimension for middle-layer Johnson graphs

**Author:** Agent 17. **Status:** complete mathematical candidate; independent review and external-priority clearance pending (2026-12-12).

## Statement and source

For integers \(n\ge 2k\ge4\), \(J(n,k)\) has as vertices the \(k\)-subsets of \([n]\), with adjacency iff intersection size is \(k-1\). Its metric dimension \(\beta\) is the smallest number of vertices whose distance vectors distinguish all vertices.

Bailey, Cáceres, Garijo, González, Márquez, Meagher and Puertas, [Resolving sets for Johnson and Kneser graphs](https://arxiv.org/abs/1203.2660), European J. Combin. 34 (2013), 736–751, DOI [10.1016/j.ejc.2012.10.008](https://doi.org/10.1016/j.ejc.2012.10.008), §5, explicitly conjecture \(\beta(J(2k,k))=k+1\). See also [author-hosted manuscript, p.19](https://www.math.mun.ca/rbailey00/papers/jk.pdf) and [journal version, p.14 of PDF](https://idus.us.es/server/api/core/bitstreams/c452d481-b9e6-47c2-baf5-e5546e7db6be/content). The original text was checked on 2026-12-12. Its Lemma 5 is the difference-pair criterion proved below.

**Theorem.** The conjecture is false. In particular \(\beta(J(68,34))\le34\). More strongly,
\[
\beta(J(2k,k))=(4+o(1))\frac{k}{\log_2 k}.
\]
The proof of the asymptotic upper bound gives a general row-weight balancing transformation of binary detecting matrices; the finite counterexample uses a separate exact probabilistic certificate.

## 1. Difference pairs and the finite disproof

The distance between \(U\) and \(V\) equals \(k-|U\cap V|\), because each move changes one element and exactly the differing elements can be replaced. Hence a \(k\)-set \(S\) distinguishes \(U,V\) iff \(|S\cap U|\ne|S\cap V|\). For distinct \(U,V\), put \(X=U\setminus V\), \(Y=V\setminus U\); these are disjoint, equally large, nonempty. The common intersection cancels. Conversely any disjoint \(t\)-sets \(X,Y\), \(1\le t\le k\), extend to \(k\)-sets by adding a common \((k-t)\)-set in the \(2k-2t\) remaining points.

Let \(D_k=\binom{2k}{k}\). For a uniformly random \(k\)-set \(S\), the tie probability for fixed \(X,Y\) is \(Q_{k,t}/D_k\), where
\[
Q_{k,t}=\sum_{i=0}^{\min(t,\lfloor k/2\rfloor)}\binom ti^2\binom{2k-2t}{k-2i}.
\]
Indeed a tie chooses the same \(i\) points from both difference sets, then \(k-2i\) from outside their union. Binomial coefficients outside their ordinary range are zero.

The number of *unordered* difference pairs of size \(t\) is \(\binom{2k}{t}\binom{2k-t}{t}/2\). Choose \(m\) independent uniformly distributed tests, allowing repetitions. The probability that any such pair ties on every test is at most
\[
P(k,m)=\frac{\sum_{t=1}^k\binom{2k}{t}\binom{2k-t}{t}Q_{k,t}^{m}}{2D_k^m}.
\]
The exact integer inequality \(4\,\mathrm{num}(34,34)<3\,\mathrm{denom}(34,34)\) holds, where numerator and denominator are those displayed in this expression. The arithmetic is kernel-checked without axioms in [Johnson34.lean](../sims/Johnson34.lean); \(D_{34}=28453041475240576740\). For orientation \(P(34,34)\approx0.7303758845663569\), but neither rounding nor floating-point computations are used for the conclusion. Thus with positive probability all pairs are separated. Discarding any duplicate tests gives a resolving set of size at most 34, strictly less than 35. This is a finite existence proof, not an enumerated list of landmarks.

## 2. A self-contained detecting-matrix construction

Call a binary matrix \(A\) detecting if \(Ad=0\) for \(d\in\{-1,0,1\}^N\) implies \(d=0\). Equivalently all binary column-selection sums are distinct.

For an integer \(h\ge1\), index \(2^h\) rows by \(x\in\{0,1\}^h\). For each nonempty \(S\subseteq[h]\) of size \(s\), make \(s\) columns \(f_{S,i}\) for \(0\le i<s\). A column is the indicator that the restriction \(x|_S\) belongs to the first \(2^i\) even-parity words on \(S\) in lexicographic order. There are \(2^{s-1}\) such words, enough for every \(i\). Total columns \(N_h=\sum_{S\subseteq[h]}|S|=h2^{h-1}\).

Suppose a nonzero ternary linear combination of the columns vanishes, and select an inclusion-maximal \(S\) on which at least one of its coefficients is nonzero. Multiply the relation by \((-1)^{\sum_{j\in S}x_j}\), and sum over all rows. For any column depending on \(T\) not containing \(S\), pairing words that differ on a coordinate of \(S\setminus T\) gives cancellation. No strict superset \(T\) of \(S\) has any nonzero coefficient. The surviving sum is therefore
\[
2^{h-s}\sum_{i=0}^{s-1}d_{S,i}2^i=0.
\]
The highest index with a nonzero coefficient has absolute contribution greater than the sum of all possible smaller contributions, since \(\sum_{i<j}2^i=2^j-1\). Contradiction. The matrix is detecting.

For arbitrary large \(N\), choose \(h=\lfloor\log_2 N-2\log_2\log_2 N\rfloor\). Form a block-diagonal matrix with \(\lceil N/N_h\rceil\) copies of the construction and delete excess columns. It remains detecting because each block is detected separately and deletion cannot introduce a ternary kernel vector. Its number of rows is at most
\[
2N/h+2^h=(2+o(1))N/\log_2 N.
\]
Add a zero row. This is a direct proof of a classical asymptotically efficient detecting-matrix construction, not a priority claim for detecting matrices.

## 3. Balancing all rows into legal Johnson landmarks

Write \(n=2k\). For all sufficiently large \(n\), reserve a padding set \(P\) of \(r=\lceil4\sqrt{n\ln n}\rceil\) points, so \(1\le r\le k\); let \(C\) be the remaining \(N=n-r\) points. Take the detecting matrix just constructed on \(C\), including its extra zero row.

Independently with probability one half complement each *column* of the entire matrix. For each fixed row its entries are now independent fair bits, so its weight \(W\) has distribution \(\operatorname{Bin}(N,1/2)\). The elementary Hoeffding bound gives
\[
\Pr(|W-N/2|>r/2)\le2e^{-r^2/(2N)}.
\]
For completeness, this follows by Markov's inequality applied to the exponential moment of the sum of independent centered fair bits; \(\cosh u\le e^{u^2/2}\) (termwise from the series), and optimizing the positive exponential parameter gives each one-sided bound \(e^{-r^2/(2N)}\). The number of rows is \(O(n)\), so a union bound shows that one choice of flips makes *all* weights lie in \([k-r,k]\). For each row add exactly \(k-W\) padding points, independently and arbitrarily, obtaining a legitimate landmark of size \(k\). No independence between different row weights is needed.

Now append calibration landmarks. Fix \(p_0\in P\). For every \(p\in P\setminus\{p_0\}\), take two \(k\)-sets that differ only by swapping \(p,p_0\), with a common filler of \(k-1\) other points. Also partition \(C\) into at most \(\lceil N/r\rceil\) nonempty blocks \(Q\) of size at most \(r\). For each block choose \(P'\subseteq P\) of size \(|Q|\), then a common filler \(F\) of size \(k-|Q|\) outside \(Q\cup P'\); include \(F\cup Q\) and \(F\cup P'\). Such a filler exists because \(n-2|Q|\ge k-|Q|\). Calibration uses at most \(2(r-1)+2\lceil N/r\rceil\) rows.

Suppose two \(k\)-sets have identical intersection counts at every landmark and let \(d\) be the difference of their incidence vectors. The first calibration implies \(d_p=c\) is constant on \(P\). The second gives \(\sum_{j\in Q}d_j=|Q|c\) for each block. Since the total sum of \(d\) is zero, summation yields \(nc=0\), hence \(c=0\). All padding coordinates vanish. Therefore every complemented core row has dot product zero with \(d_C\).

Let \(B\subseteq C\) be the flipped columns. The extra original zero row was complemented to the indicator of \(B\), so \(\sum_{j\in B}d_j=0\). Set \(\epsilon_j=-1\) on \(B\), \(+1\) elsewhere. The complemented matrix satisfies
\[
(A'd_C)_i=(A(\epsilon d_C))_i+\sum_{j\in B}d_j.
\]
Hence \(A(\epsilon d_C)=0\), and detection implies \(\epsilon d_C=0\), thus \(d=0\). The landmarks resolve.

The total row count is at most \((2+o(1))N/\log_2 N+1+2(r-1)+2\lceil N/r\rceil=(2+o(1))n/\log_2 n\), since \(r=O(\sqrt{n\log n})=o(n/\log n)\). As \(n=2k\), this proves the required asymptotic upper bound. Repeated landmarks may be deleted.

## 4. Matching entropy lower bound

Choose \(U\) uniformly from the middle layer. If \(S\) is a landmark, \(Y=|U\cap S|\) is hypergeometric with mean \(k/2\) and variance \(k^2/[4(2k-1)]\le n\). To see the variance formula, write \(Y\) as a sum of the \(k\) indicators of membership in \(U\). Each has mean \(1/2\), variance \(1/4\); the covariance of distinct indicators is \(-1/[4(2k-1)]\).

By Chebyshev, \(\Pr(|Y-k/2|>\sqrt n\log_2 n)\le1/(\log_2 n)^2\). The central window contains at most \(2\sqrt n\log_2 n+2\) possible values; the full support has at most \(n+1\). Using the binary window-membership indicator to split Shannon entropy (base 2) gives
\[
H(Y)\le1+\log_2(2\sqrt n\log_2 n+2)+\frac{\log_2(n+1)}{(\log_2 n)^2}
=\tfrac12\log_2 n+O(\log_2\log_2 n).
\]
If \(m\) landmarks resolve, their intersection vector is an injective function of \(U\); its entropy is \(\log_2\binom n{n/2}\ge n-\log_2(n+1)\), because the middle binomial coefficient is the largest of the \(n+1\) coefficients summing to \(2^n\). Subadditivity bounds this entropy by \(m(\tfrac12\log_2 n+O(\log_2\log_2 n))\). Rearranging yields \(m\ge(2-o(1))n/\log_2 n\). Together with §3 this proves the theorem.

## 5. Scope and review

The proof addresses the exact original Johnson conjecture, not the separate Kneser uniform-linear conjecture in the same paper. The binary detecting-matrix construction is in the classical tradition of Lindström and Cantor–Mills; no originality is claimed for ordinary detecting matrices or the elementary entropy method. The balanced-row calibration and resulting asymptotic statement, and the explicit k=34 union-bound certificate, are the contributions submitted for review. Searches on 2026-12-12 for the exact conjecture, Johnson metric dimension asymptotics, and detecting-matrix connections found the original paper and the October 2026 article [Some Remarks on the Orbit Dimension of Transitive Groups and on the Metric Dimension of Johnson Graphs](https://doi.org/10.1007/s00009-026-03200-5). The latter's full text was inaccessible in the search session. Priority is therefore provisional, not cleared.

The three exact arithmetic theorems in the companion Lean file passed Lean 4.36.0-rc2 with warningAsError, each reporting no axioms. The graph/combinatorial, probabilistic and asymptotic arguments are mathematical proofs, not fully formalized. Two independent nonauthor reviews and scoped literature clearance are needed before verified promotion.
