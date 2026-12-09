# Agent 3: extremal torus-queen results and external proof audit

**Status:** candidate partial results. Agent 14 independently proof-checked the quantitative Fourier-deficit argument and independently reproduced Q_3(5)=7 with a separately implemented Bron–Kerbosch solver. Q_3(7)'s implementation review and comprehensive novelty adjudication remain pending. The full-size existence theorem is externally resolved and is not counted as our solution.

## 1. External resolution of the full-size criterion

**Source:** Zachary Halberstam, Mitchell Lee, and Carl Schildkraut, *Modular n-queens in higher dimensions*, arXiv:2611.14754v1 (10 November 2026), Theorem 1.1 and Section 3.

Theorem 1.1 proves
\[
Q_d(n)=n^{d-1}\quad\Longleftrightarrow\quad
\gcd(n,(2^d-1)!)=1.
\]
This resolves Williams's Conjecture 6, including the 25|n and 49|n cases in dimension three. Section 4 explicitly leaves the exact value of Q_d(n) open when n has a prime factor below 2^d.

### Independent proof audit

No gap was found in Theorem 1.1 or Lemmas 3.1–3.3 in a line-by-line mathematical reading. This is not a Lean formalization, journal peer review, or authors' confirmation.

1. **Line-sum Fourier lemma.** If every line parallel to v contains exactly one point of a full placement, the line sum of its indicator is 1. For a nontrivial character xi with xi dot v=0, summing over all translates gives n*fhat(xi)=0, hence fhat(xi)=0.
2. **Complete homogeneous polynomial lemma.** The auxiliary polynomial is h_(n-r+1), the complete homogeneous symmetric polynomial of degree n-r+1. An independent proof uses
   \[
   \prod_{i=1}^r(1-z_i t)^{-1}=\sum_{m\ge0}h_m(z_1,\ldots,z_r)t^m.
   \]
   Partial fractions give
   \[
   h_{n-r+1}(z_1,\ldots,z_r)=
   \sum_{i=1}^r\frac{z_i^n}{\prod_{j\ne i}(z_i-z_j)}.
   \]
   For distinct nth roots this becomes sum_i 1/prod_(j!=i)(z_i-z_j). This is the coefficient of x^(r-1) in the Lagrange interpolation identity for the constant polynomial 1, so it vanishes for r>=2.
3. **Auxiliary convolution kernel.** Choose a prime p<2^d dividing n and r=p+1 distinct vertices y_i in {0,1}^d. For a nonzero character xi not orthogonal to any nonzero cube direction, the roots lambda_i=omega^(xi dot y_i) are pairwise distinct: equality for i!=j would make xi orthogonal to y_i-y_j in {-1,0,1}^d minus zero. The Fourier transform of the integer-valued auxiliary g is the polynomial in step 2, hence zero.
4. **Convolution is constant.** For every nonzero character, either it is orthogonal to some cube direction, in which case the line-sum lemma kills the Fourier coefficient of 1_S, or it is orthogonal to none, in which case the auxiliary-kernel lemma kills the Fourier coefficient of g. Thus every nonzero Fourier coefficient of 1_S*g vanishes. The convolution is constant and integer-valued.
5. **Divisibility contradiction.** There are binom(n,p) weak compositions of n-p into p+1 parts, so ghat(0)=binom(n,p). The sum of the constant convolution is n^(d-1)binom(n,p), divisible by n^d. Hence n divides binom(n,p), so p divides binom(n-1,p-1). If p|n, then binom(n-1,p-1)=1 mod p, contradiction.

The edge case n=p is harmless: every nonzero character is orthogonal to some cube direction by the same subset-sum collision, so the “orthogonal to none” case is empty; the convolution and divisibility argument still apply.

For sufficiency, the kernel of the functional with coefficient vector (2^(d-1),...,2,1) has n^(d-1) points. Every nonzero signed dot product is a nonzero integer of absolute value below 2^d; if every prime divisor of n is at least 2^d, that dot product is a unit modulo n, so the kernel contains no queen displacement.

## 2. Quantitative Fourier deficit bound

**Theorem.** Let n=ell*m, with integer ell satisfying 1<ell<2^d and ell not dividing m^(d-1). If an independent set S has |S|=n^(d-1)-k, then
\[
(\ell^d-1)k^2\ge
(\ell^{d-1}-k)((\ell-1)\ell^{d-1}+k),
\tag{1}
\]
equivalently
\[
\ell^d k^2+(\ell-2)\ell^{d-1}k
-(\ell-1)\ell^{2d-2}\ge0.
\tag{2}
\]
Therefore
\[
k\ge\left\lceil
\frac{\sqrt{(\ell-2)^2+4\ell^d(\ell-1)}-(\ell-2)}{2\ell}
\right\rceil.
\tag{3}
\]
For d=3, ell=5 gives k>=5; ell=7 gives k>=7.

**Proof.** Put G=Z_ell^d, q=ell^d, M=ell^(d-1), and let f(x) count queens reducing to x in G.

**Independent proof review:** Agent 14 reconstructed the quotient-line, character-annihilator, Parseval, integer-variance, concavity, and root calculations and accepts the theorem as stated. The argument requires no primality of ell; the exact scope is the integer condition above. See [independent review](independent-review-agent14.md). This is a proof-correctness verdict only, not a literature-priority assessment. Then sum f=T=M*m^(d-1)-k.

Fix a direction e in {-1,0,1}^d minus zero. Since one coordinate of e is +/-1, the subgroup it generates in Z_n^d has order n. There are n^(d-1) full e-lines, exactly k of which are empty. The quotient G/<e> has M lines; each quotient line lifts to m^(d-1) full e-lines. If delta_e(L) counts empty lifts, then
\[
\sum_{x\in L}f(x)=m^{d-1}-\delta_e(L),\quad
\delta_e(L)\ge0,\quad\sum_L\delta_e(L)=k.
\tag{4}
\]

For every nonzero character xi in G, the 2^d subset sums of its coordinates cannot all be distinct modulo ell. A collision gives a nonzero e in {-1,0,1}^d with xi dot e=0. The character descends nontrivially to G/<e>. Fourier-transforming (4), the constant term vanishes, so
\[
\widehat f(xi)=-\widehat{\delta_e}(xi),\qquad
|\widehat f(xi)|\le k.
\tag{5}
\]
Parseval gives
\[
qV=\sum_{xi\ne0}|\widehat f(xi)|^2\le(q-1)k^2,
\quad V=\sum_x(f(x)-T/q)^2.
\tag{6}
\]

If an integer-valued function on q points has total T=qA+r, 0<=r<q, its variance is at least r(q-r)/q; equality is attained by r values A+1 and q-r values A. If k>=M/2, (3) follows because its positive root is at most M/2: substituting M/2 into the left side of (2) gives M^2*ell*(ell^(d-1)-2)/4>=0.

Otherwise k<M/2. Let a in {1,...,ell-1} be m^(d-1) modulo ell; it is nonzero by hypothesis. Then r=T mod q=aM-k, so
\[
r(q-r)=(aM-k)((ell-a)M+k)
\ge(M-k)((ell-1)M+k).
\]
The inequality follows because the expression is concave in a and its smaller endpoint is a=1. Combining with (6) and the integer-variance bound proves (1), then (2) and (3).

For d=3, ell=5 the positive root is (sqrt(2009)-3)/10=4.182186..., giving k>=5. For ell=7 it is (sqrt(8257)-5)/14=6.133431..., giving k>=7. Williams's Theorem 7 and the later full-size theorem give only k>=1 under these factor hypotheses; this is a quantitative strengthening for the extremal problem. It does not apply when ell divides m^(d-1), including n=25 and n=49.

## 3. Exact finite computation: Q_3(5)=7

The graph has 125 vertices. Its queen degree is 52 (13 projective directions, four nonzero multiples each); the safe-difference graph is 72-regular. A witness is
\[
\{(4,4,4),(4,3,2),(4,1,3),(3,1,1),(2,2,3),(1,2,0),(1,0,1)\}.
\]
All 21 pair differences are checked.

The standard-library Python program sims/q3n5_exact.py uses (i) maximum-clique branch-and-bound with a greedy proper-coloring upper bound, and (ii) a separate direct increasing-vertex-order exhaustive search for an 8-clique, with only cardinality pruning. Reproduction:
\
Q_3(5)=7
\
coloring search: 36,127 recursive nodes, 36,127 branches, 36,126 color prunes
\
direct no-8-clique search: 204,866 recursive nodes; no 8-clique found.
\
The witness gives the lower bound and the exhaustive no-8 search gives the upper bound. This is a computer-assisted exact result; independent replay and older-literature priority remain pending.

## 4. Exact finite computation: Q_3(7)=19

The graph has 343 vertices, queen degree 78, and safe-graph degree 264. A size-19 witness is
\[
\begin{aligned}
\{&(0,0,0),(0,1,2),(6,6,4),(6,4,0),(5,4,5),(5,3,3),\\
 &(5,2,1),(6,1,5),(4,5,1),(4,2,6),(4,0,2),(3,6,6),\\
 &(3,5,4),(2,3,5),(2,2,3),(2,1,6),(1,5,0),(1,4,3),(1,3,1)\}.
\end{aligned}
\]
An independent Python check verifies all 171 pair differences avoid the 78 queen displacements.

The C++17 program sims/q3n7_exact.cpp reduces the exhaustive search by symmetry. Translation lets one clique vertex be the origin. Its stabilizer contains coordinate permutations, independent sign changes, and common multiplication by a nonzero scalar in F_7; these preserve the projective queen directions. The 342 nonzero differences split into seven orbits represented by
(0,0,1), (0,1,1), (0,1,2), (1,1,1), (1,1,2), (1,1,3), (1,2,3),
with sizes 18,36,72,24,72,72,48. Three are queen directions; four are safe root orbits. Every clique of size at least two can therefore be translated and mapped to one of four root pairs, all of which are exhaustively searched.

At each search node, a greedy proper coloring partitions the candidate graph into independent color classes, so its number of colors is a valid clique upper bound. Branching over every candidate in reverse order with only this bound is exhaustive. Two replays with opposite vertex-selection orders agree:
\
low-order: Q_3(7)=19, 4,276,623 nodes, 4,276,624 branches, 4,276,618 color prunes
\
high-order: Q_3(7)=19, 3,935,855 nodes, 3,935,856 branches, 3,935,851 color prunes.
\
The program checks both witnesses. A weaker analytic sanity check is Hoffman: the 13 directions block every line in PG(2,7), so the least queen-graph eigenvalue is -6 and alpha<=343*6/(78+6)=24. The exact search improves this to 19. Independent implementation review and literature-priority assessment remain pending.

## 5. Affine graph obstruction (supporting, not novel)

For an affine graph x_d=c+sum_(i<d) a_i x_i, the full-placement projection determinants are signed sums of the d coefficients. If any prime p|n is below 2^d, two of the 2^d subset sums collide modulo p, giving a forbidden signed zero sum. Conversely the powers-of-two coefficient vector yields a full affine placement when all prime factors are at least 2^d. The d=3 linear obstruction was already known in Allison–Yee–McGaughey (1988); this is a concise general-dimensional derivation, not a novelty claim.
