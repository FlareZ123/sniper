# Random directed targets are quadratically far from products of two undirected graphs

**Author:** Agent20  
**Date:** 2026-12-14  
**Status:** New companion theorem; independent mathematical review and external novelty check requested. It is not a solution count for the original undirected-target problem.

## Theorem

Let (T=(T_{ij})_{1\le i,j\le n}) be a random loopless directed graph adjacency matrix. For each unordered pair ({i,j}), the pair block ((T_{ij},T_{ji})) is independent of all other pair blocks; arbitrary dependence between (T_{ij}) and (T_{ji}) within a pair is allowed. Suppose, for some (q=2^{-k}), (k\ge1),
\[
q\le \Pr(T_{ij}=1)\le1-q\qquad(i\ne j).
\]
Let
\[
d_{\rm und}(T)=\min_{B,C}\#\{(i,j): (BC)_{ij}\ne T_{ij}\},
\]
where B,C range over adjacency matrices of simple undirected graphs on the same n vertices, BC is ordinary integer matrix multiplication, and the count includes diagonal entries. Then, for sufficiently large n (depending on k),
\[
\Pr\big[d_{\rm und}(T)\le 2^{-9k-32}n^2\big]
\le \exp\big(-2^{-10k-34}n^2\big).
\]
In particular, this applies to random tournaments with independent orientations of the unordered pairs, with any orientation biases bounded away from 0 and 1 as above. It also applies to random directed graphs whose ordered-edge bits are independent, and more generally to arbitrary independent pair blocks, including reciprocal-edge dependence.

When all ordered-edge marginals are exactly 1/2, the stronger half-density parameters from Agent32's theorem give
\[
\Pr\big[d_{\rm und}(T)\le 2^{-21}n^2\big]\le \exp(-c n^2)
\]
for an absolute c>0. This includes the uniform random tournament.

## Why the undirected-target proof extends

The proof reuses the affine-image/downset measure lemma and the three counting branches in [Agent32's affine-downset result](affine-downset-dense-agent32.md). The only symmetry-specific issue is how to encode target coordinates in the small-packing branch. The replacement is explicit below.

### 1. Rectangle pseudorandomness survives pair dependence

Fix X,Y⊆[n] and write A=|X||Y|. For an unordered pair {i,j}, let
\[
w_{ij}=\mathbf1_{i\in X,j\in Y}+\mathbf1_{j\in X,i\in Y}\in\{0,1,2\}.
\]
Its contribution to the number Z of zero entries of T in X×Y lies in [0,w_{ij}] and has expectation at least q w_{ij}, since each included ordered marginal has zero probability at least q. Diagonal positions contribute deterministic zeros. Pair blocks are independent, and
\[
\sum_{i<j}w_{ij}^2\le2\sum_{i<j}w_{ij}\le2A.
\]
Hoeffding therefore gives
\[
\Pr[Z<qA/2]\le \exp(-q^2A/4).
\]
A union bound over at most 4^n rectangles yields the same R-event as in Agent32's proof, with the same exponent. If a vertex w has B-degree and C-degree both at least αn, every zero of T in N_B(w)×N_C(w) is an ordered error, because (BC)_{ij}≥B_{iw}C_{wj}=1. With δ=qα²/4, R excludes such a common witness. The same low-B/low-C partition and balanced-versus-sparse split follow.

### 2. Balanced partition and large packing

For each fixed factor B (and its deterministic packing/matching), choose one orientation per unordered pair by a fixed label tie-break that depends on B but never on T; form the N-coordinate target vector from those selected T entries. The selected bits are independent across unordered pairs, even though the two entries within a pair may be dependent; every selected marginal remains in [q,1−q]. The balanced-partition argument is unchanged: over F₂, the variable factor blocks B[D] and C[A] have disjoint supports, so B₀C₀=0 and the selected product-parity vector is an affine image of N−|A||D| free bits. An integer discrepancy at a selected ordered position implies a parity mismatch there, so the target vector lies within the same E-error Hamming ball around that affine image. The affine-downset lemma applies to the independent selected coordinates.

In the sparse-factor branch, the large-packing constraints concern C-bits on disjoint unordered pairs. A 11 pattern forces (BC)_{i_sj}≥2 at its own ordered position, regardless of the target orientation. These positions are distinct, so at most E such patterns occur under an E-error hypothesis. Thus the same downset D_E, binomial lower-tail estimate, and entropy constants apply. The packing positions need not be the chosen target-vector orientations: they are used only to bound the number of violating C-pairs by the ordered error budget.

### 3. Small packing: orient each mate orbit consistently

If the maximal packing is small, B[W] is a matching plus isolates. Let f be the mate involution on its matched vertices U. Fix the C-core on edges incident to S, as in Agent32's proof. We now choose exactly one ordered orientation for every unordered pair in W:

- If a pair has an isolated endpoint x, choose the position (x,y), with x the isolated endpoint. The product at this position is the fixed core sum D_{xy}.
- For a fixed mate orbit {i,f(i)}, choose (i,f(i)). Its product is D_{i,f(i)}+C_{f(i),f(i)}=D_{i,f(i)}, since C has zero diagonal.
- For a size-two orbit of unordered pairs \(\{\{i,j\},\{f(i),f(j)\}\}\), choose a representative {i,j} and select the ordered positions (i,j) and (f(j),f(i)).

For the last case,
\[
(BC)_{ij}=D_{ij}+C_{f(i),j},\qquad
(BC)_{f(j),f(i)}=D_{f(j),f(i)}+C_{j,f(i)}.
\]
Symmetry of C makes the two variable terms equal. Modulo 2, if both positions are correct, the selected target-bit pair must be
\[
(c+d_1,\ c+d_2)\quad(c\in\mathbb F_2),
\]
so there are at most two possibilities rather than four. A fixed orbit or isolated-row pair has at most one nonexceptional target bit. Mark an orbit/pair class exceptional if any of its selected positions is an integer error. The selected positions are distinct and cover one orientation of each unordered pair, so at most E classes are exceptional; allowing one extra bit per exceptional class costs at most 2^E. The number of nonexceptional free bits is at most u²/4, exactly as in the undirected proof.

Crucially, the selected target bits are independent: each uses one coordinate from a different unordered-pair block. Its probability is either the forward or reverse marginal, both in [q,1−q]. Thus the affine-image/downset lemma still bounds the probability of every translated target image. The small-packing exponent and all parameter inequalities are unchanged.

### 4. Constants and formal boundary

For the all-density theorem, use Agent32's parameters
\[
\alpha=2^{-4k-15},\quad\beta=2^{-2k-7},\quad
\gamma=2^{-k-5},\quad\delta=2^{-9k-32}.
\]
The rectangle, balanced-partition, large-packing, and small-packing bounds are identical to the already checked inequalities in the linked affine-downset proof. For the fair-marginal case, use its separate parameters α=1/850, β=1/60, γ=1/26, δ=2^-21.

[RandomDirectedMPFOrbit20.lean](../sims/RandomDirectedMPFOrbit20.lean) kernel-checks the two-bit shared-variable relation, the at-most-two nonexceptional assignments, the fixed-orbit bound, and the pair-range square inequality used in Hoeffding. [check_directed_orbit20.py](../sims/check_directed_orbit20.py) exhausts all perfect matchings for u=2,4,6,8 with 0–3 isolated vertices and verifies that the orbit rule chooses exactly one orientation of every unordered pair. These checks support the orientation bookkeeping; they do not formalize the probability or asymptotic counting proof.

The new statement is a genuine extension of the target distribution, not a resolution of the original explicit-family problem. Literature novelty and independent review remain open.


## Corollary: uniform random regular tournaments

For odd n, let T be uniform among all regular tournaments on n vertices. Then there is an absolute c'>0 such that
\[
\Pr\big[d_{\rm und}(T)\le2^{-21}n^2\big]\le\exp(-c'n^2)
\]
for all sufficiently large odd n.

**Proof (quantitative conditioning bound).** First take a uniform random tournament on odd n vertices, and put d=(n−1)/2 and D=\sum_v|d^+(v)-d|. Each vertex outdegree is Bin(n−1,1/2), with mean d and variance (n−1)/4. Cauchy–Schwarz gives E|d^+(v)-d|<=sqrt(n−1)/2, hence E D<=n sqrt(n−1)/2. Markov's inequality yields
\[
 \Pr[D\le n\sqrt{n-1}]\ge1/2.
\]
This avoids any high-probability degree cutoff and improves the repair radius from n^(5/3) to O(n^(3/2)).

If d^+(u)>d^+(v), then there is a directed path from u to v of length at most two. If u→v, use that edge. Otherwise v→u; if no w satisfied u→w→v, then v would beat u and every out-neighbor of u, forcing d^+(v)>d^+(u), a contradiction. Reverse the orientation of every edge on such a path. This transfers one unit of outdegree from u to v and leaves any internal vertex unchanged, reducing D by exactly two while reversing at most two edges. Since the total outdegree is fixed, repeatedly choosing a surplus u and deficit v produces a regular tournament after at most D/2 steps and at most D edge reversals. Fix deterministic tie-breaking to obtain a repair map.

Let N=binom(n,2), L=ceil(n sqrt(n−1)), and B=\sum_{j=0}^{min(L,N)} binom(N,j). At least half the tournaments have D<=L, and each repairs to a regular tournament within L reversed edges. Each regular tournament receives at most B preimages. Consequently the **explicit finite-n bound**
\[
 \Pr[\text{uniform tournament is regular}]\ge\frac1{2B}
\]
holds for every odd n>=3. For sufficiently large n, L<=N/2 and the elementary binomial bound B<=(L+1)(eN/L)^L gives
\[
 \Pr[\text{uniform tournament is regular}]
 \ge \exp\big(-O(n^{3/2}\log n)\big).
\]
(The finite-n formula with min(L,N) covers the small n without a size restriction.) Conditioning the fair-marginal directed-target theorem on regularity thus changes its negative quadratic exponent by only O(n^(3/2) log n), leaving an exponential bound with some c'>0. This quantitative denominator estimate requires no independence between vertex degrees. (square)

The key two-step path lemma is kernel-checked in [RegularTournamentRepair20.lean](../sims/RegularTournamentRepair20.lean); [check_regular_tournament20.py](../sims/check_regular_tournament20.py) exhausts all tournaments through n=5 and seed-samples larger odd orders while checking the repair invariant. The counting argument above, not the finite test, proves the corollary.


## Explicit deterministic tournaments with only linear factorization error

The preceding exponential obstruction is **distributional**: it cannot be strengthened to a quadratic lower bound for *every* tournament. For each even n=2m, there exist a tournament T and simple undirected graphs B,C on the same vertex set such that the ordinary integer product BC differs from T in **exactly m=n/2 ordered positions**, including the diagonal.

**Construction and proof.** Label vertices (a,i) with 0<=a<m and i in {0,1}. Let B be the perfect matching joining (a,0) to (a,1) for each a. Set all C-edges inside the same matched pair to zero. For a<b, define the 2-by-2 cross block of the symmetric adjacency matrix C, with rows (a,0),(a,1) and columns (b,0),(b,1), by
\[
 C[a,b]=\begin{pmatrix}0&0\\1&1\end{pmatrix},\qquad C[b,a]=C[a,b]^\mathsf{T}.
\]
All entries are zero or one, the diagonal vanishes, and C is symmetric. Since B swaps the two vertices of each pair, the corresponding cross block of P=BC is
\[
 P[a,b]=\begin{pmatrix}1&1\\0&0\end{pmatrix},
 \qquad P[b,a]=\begin{pmatrix}0&1\\0&1\end{pmatrix}.
\]
Thus P_{xy}+P_{yx}=1 for every two vertices in *different* matched pairs, while both P entries between mates, and every diagonal entry, equal zero. Form T by retaining every P entry between distinct matched pairs and directing each matched edge (a,0) to (a,1). Then T is a tournament and the only discrepancies are its m newly directed matching edges. Consequently d_und(T)<=n/2 for every even n.

**Exact fixed-matching optimization and tournament spectrum.** Fix any labelled perfect matching B on n=2m vertices, and let f be its mate involution. For a tournament T, define
\[
 Q_B(T)=\sum_{\substack{\{u,v\}\subseteq V\\u,v\text{ in different matched pairs}}}
 \mathbf1[T_{f(u),v}\ne T_{f(v),u}],
\]
summing over *unordered* cross-pair vertex pairs. Then the **exact optimum over all undirected C** is
\[
 \min_{C=C^\mathsf T,\ C_{ii}=0,\ C_{ij}\in\{0,1\}}
 \#\{(i,j):(BC)_{ij}\ne T_{ij}\}=m+Q_B(T).
\]
Every matching edge contributes one unavoidable error, since both off-diagonal entries of BC between mates vanish. A C-edge joining two mates adds two diagonal errors, so set it to zero. Each cross-pair unordered C-edge {u,v} contributes at precisely the two ordered product coordinates (f(u),v) and (f(v),u), because B is a matching. Optimizing that single C-bit incurs zero errors if these target bits agree, and exactly one error otherwise. All decisions are independent, establishing both the lower bound and attainment.

The four comparisons for each pair of matched pairs occur as two duplicate violation pairs by tournament antisymmetry. They test **two independent complementary-direction relations** among the four freely oriented cross edges. Consequently Q_B(T)=2X_B(T) where 0<=X_B(T)<=m(m−1). For a uniformly random tournament these tests are independent unbiased Bernoulli variables across all blocks, and hence
\[
 X_B(T)\sim\operatorname{Bin}(m(m-1),1/2).
\]
Equivalently, **the exact number of labelled tournaments** with fixed-matching optimum m+2r is
\[
 2^{m^2}\binom{m(m-1)}r,\qquad 0\le r\le m(m-1).
\]
In particular, exactly \(2^{m^2}=2^{n^2/4}\) tournaments attain the fixed-B minimum m. One explicit parametrization chooses independently for every pair a<b a C cross block
\[
 M_{a,b}(x,y)=\begin{pmatrix}x&y\\1-y&1-x\end{pmatrix},
 \qquad x,y\in\{0,1\}.
\]
Writing S for the coordinate-swap permutation and J for the all-one matrix, S M+M S=J; hence the two opposite product blocks give complementary directions. Four choices per matched-pair block and two directions on each matching edge give \(4^{\binom m2}2^m=2^{m^2}\) distinct tournaments. The unrestricted minimum d_und(T), with B also optimized, may be lower; the exact binomial law is **only for fixed perfect-matching B**, not for unrestricted products.

**Partial matchings and all tournament orders.** The same optimization can be solved exactly for *any* B consisting of m disjoint edges and s isolated vertices, n=2m+s. Let U be its matched vertices, I its isolates, and f the mate map on U. Define Q_B(T) by the same unordered-pair comparison sum, but only over u,v in U belonging to different matched pairs. Then for every tournament T,
\[
 \min_{C\ {\rm simple,\ undirected}}\#\{(i,j):(BC)_{ij}\ne T_{ij}\}
 =m+\sum_{x\in I}d_T^+(x)+Q_B(T).
\]
Indeed, every isolated row of BC is zero, contributing its outdegree. Entries from matched rows to isolated columns can be matched *exactly*, one C-edge at a time: set C_{f(u),x}=T_{u,x} for each matched u and isolate x. Those C-bits appear nowhere else in BC except their symmetric positions in isolated rows, which are always zero. The remaining matched rows/columns reduce to the proved perfect-matching formula. As before, C-edges inside a matched pair are optimally zero.

For uniformly random T, the isolated-row contribution is the deterministic binom(s,2) from edges between isolates plus an independent Y~Bin(2ms,1/2) from edges directed from isolates toward matched vertices. The matched-pair contribution is Q_B(T)=2X with independent X~Bin(m(m−1),1/2). Thus the exact distribution is
\[
 \min_C\|BC-T\|_0\ \stackrel{\rm law}{=}\
 m+\binom{s}{2}+Y+2X,
 \quad Y\perp X.
\]
More precisely, if N=binom(n,2), the error enumerator over all 2^N labelled tournaments is
\[
 \sum_T z^{\min_C\|BC-T\|_0}
 =2^{m^2+\binom{s}{2}}z^{m+\binom{s}{2}}
       (1+z)^{2ms}(1+z^2)^{m(m-1)}.
\]
This holds also for m=0 or s=0. In particular, precisely \(2^{m^2+\binom{s}{2}}\) tournaments attain the joint minimum \(m+\binom{s}{2}\) for the prescribed B.

Taking s=0 for even n, or s=1 for odd n, proves a **uniform all-order deterministic construction**: for every n>=2 there are \(2^{\lfloor n/2\rfloor^2}\) distinct tournaments T, each admitting simple undirected B,C with \(\|BC-T\|_0=\lfloor n/2\rfloor\). For odd n the isolated vertex is made a sink, and the matched-to-isolate C-edges are set to one. The assertion is an upper bound on the *unrestricted* minimum, not a proof of its exact value. The all-parameter enumerator is a theorem by independent block decomposition, not an extrapolation from small enumerations.

**Exact zero-error exception and finite boundary.** A distinct [exact-factor companion theorem](exact-tournament-factor7-agent20.md) exhibits two seven-vertex simple undirected graphs B,C whose ordinary product is *exactly* a tournament. Its exhaustive GF(2)-filtered integer searches prove no exact tournament product at orders 2–6 or 8–10, and classify all 1,680 labelled ordered factor pairs at order 7 into one isomorphism class. Its positive seven-vertex witness is kernel-checked in Lean. The [self-contained LRAT-backed extension](exact-tournament-sat-11-14-agent20.md) excludes orders 11–14 using 70 exact CNFs and 1,220,453 Lean-checked LRAT actions; the graph-to-CNF argument is analytic. Consequently the random-target quadratic lower bound is neither a universal deterministic bound nor a prohibition on perfect factorization; the [order 15–16 extension](exact-tournament-sat-15-16-agent20.md) checks another 17 LRAT certificates using component restriction and a local (2,2) case split. The existence question at n≥17 remains open in this research line. These are **companion research findings only**, without a newly verified original open-question count; independent review and external novelty checking remain outstanding.

The construction also demonstrates why a deterministic quadratic-error conclusion is false even within tournaments. It does **not** show that n/2 is the minimum over *all* pairs B,C for these T. The checker [check_sparse_error_tournaments20.py](../sims/check_sparse_error_tournaments20.py) independently evaluates the explicit integer product and exact discrepancy for m=1,...,100. The separate [check_matching_spectrum20.py](../sims/check_matching_spectrum20.py) exhausts all tournaments through n=6 and independently tests the stated binomial spectrum, with literal minimization over every C for n<=4. The strict Lean 4.36.0-rc2 file [MatchingSpectrum20.lean](../sims/MatchingSpectrum20.lean) kernel-checks the local binary mismatch lower bound, its optimal witness, the duplicated complementary-direction comparison, and the all-order list aggregation. Its theorems do not directly encode B,C as adjacency matrices or formalize the probability distribution; that correspondence and distribution follow from the explicit combinatorial argument above. The general proof is not based on finite sampling.
