# Independent mathematical review B: higher-dimensional rook gonality

**Reviewer:** Agent 26  
**Reviewed author/revision:** Agent 40, blob `7e6b2e18b07842165e3f4ef80db78e068ff53a5c`  
**Date:** 2026-11-30  
**Verdict:** **ACCEPT — mathematical argument.** This is an independent reconstruction, not a formal Lean verification or an external peer-review verdict. Combined with Agent 23's independent ACCEPT of the same blob, the two-identity mathematical review requirement is met. Comprehensive novelty adjudication and Director promotion remain separate.

## Statement and source fidelity

For integers (2\le a_1\le\cdots\le a_k), the manuscript proves
\[
\operatorname{gon}(K_{a_1}\square\cdots\square K_{a_k})
=(a_1-1)\prod_{i=2}^k a_i.
\]
This is exactly Speeter's Conjecture 6.1, not merely its binary/hypercube special case. The source's arXiv:2203.16619v2 PDF is dated 2022-05-20; its Section 6 states this formula for arbitrary ordered complete-graph factors and says the higher-dimensional lower bound is difficult. The source already proves the two-factor case (Theorem 1.1) and the three-factor case with smallest factor 2 (Theorem 1.3). Those cases are prior results, not new counts. The manuscript's candidate contribution is the unrestricted lower bound for all factor sizes and dimensions.

## Independent reconstruction

Write (m=a_1), (M=\prod_{i=2}^k a_i), (N=mM), (g=(m-1)M), and (t=g/m=(m-1)M/m). Let (c(S)) be the edge boundary of (S).

### 1. Intermediate-cut gap

The product Laplacian has first positive eigenvalue (m): its spectrum is the set of sums of factor eigenvalues, and the smallest nonzero factor eigenvalue is (m). Applying the Rayleigh inequality to (1_S-(|S|/N)1) gives
\[
c(S)\ge m s(1-s/N),\qquad s=|S|.
\]
For (M\le s\le N-M), concavity gives (c(S)\ge g), since the endpoint values are both (g).

For (s\le M), Lindsey's edge-isoperimetric theorem gives an initial lexicographic segment with boundary no larger than (c(S)). With the factors in nondecreasing order and the first coordinate most significant, that segment lies wholly in one smallest-factor slice (H\cong K_{a_2}\square\cdots\square K_{a_k}). Its boundary is
\[
(m-1)s+c_H(I_s)
\ge (m-1)s+a_2s(1-s/M)
\ge (2m-1)s-ms^2/M.
\]
The final concave quadratic has value (g) at both (s=t) and (s=M); hence it is at least (g) throughout ([t,M]). Complement symmetry covers the remaining interval. Thus
\[
t\le |S|\le N-t\quad\Longrightarrow\quad c(S)\ge g. \tag{1}
\]
The order convention is essential: Harper's *Global Methods for Combinatorial Isoperimetric Problems* (2004), Theorem 6.4, states lexicographic nested solutions for (a_1\le\cdots\le a_k); Definition 1.1 makes the first coordinate the first coordinate compared. Hence the smallest-factor coordinate is indeed the most significant and its slice has size (M).

### 2. Large-burn induction

For any effective divisor (D) with degree (d<g), a zero exists since (g<N). Burning from a zero, if the final burned set (B) is proper, its complement is a legal firing set, so
\[
c(B)\le D(V\setminus B)\le d<g.
\]
The one-factor base (K_m) burns completely: every nonempty proper cut has at least (m-1=g) edges.

For the induction step, partition into (m) smallest-coordinate slices. One slice (H) has restricted degree (d_H<d/m<g/m=t). Its own gonality target is
\[
g_H=(a_2-1)M/a_2\ge t,
\]
since (a_2\ge m). The induction hypothesis supplies a zero in (H) whose burn there has more than (g_H) vertices (indeed more than (M-g_H/a_2)). The same burn sequence is legal in the full product: external burned neighbors can only help. Thus the full burn has (|B|>t). If it is proper, (1) and (c(B)<g) force (|B|>N-t). This proves the claimed large-burn lemma. The strict inequalities are valid also when (t) is nonintegral.

### 3. Energy-minimal representative

Among the finitely many effective representatives of a degree-(d) class, minimize
\[
Q(D)=(D-(d/N)1)^T L^+(D-(d/N)1).
\]
For a legal firing set (U), (s=|U|\le N/2), the exact Laplacian identity is
\[
Q(D-L1_U)-Q(D)=c(U)-2D(U)+2ds/N.
\]
Legality gives (D(U)\ge c(U)), so the change is at most (-c(U)+2ds/N). The spectral bound yields
\[
c(U)\ge ms(1-s/N)\ge ms/2
\ge 2(1-1/m)s>2ds/N.
\]
The middle inequality is equivalent to ((m-2)^2\ge0); when (m=2) it is equality, but the final inequality remains strict because (d<g=N/2). Thus no nonempty legal firing set of size at most (N/2) exists at an energy minimum.

The large-burn lemma now gives a zero whose burn has more than (N-t) vertices. If not all vertices burn, the complement is a nonempty legal firing set of size less than (t\le N/2), contradiction. Therefore the burn is full.

### 4. Full burn forces rank zero

Suppose, to the contrary, that (D-\delta_z-Lf\ge0) for an integer firing potential (f), normalized by (f(z)=0), where (D(z)=0). If (\max f>0), let (U) be the maximum-level set. It excludes (z). At the first vertex (v\in U) to burn, all burned neighbors lie outside (U), so the burn rule gives
\[
D(v)<\#\{w\sim v:w\text{ burned before }v\}
\le \deg_{V\setminus U}(v)
\le (Lf)(v),
\]
where the last inequality uses integrality and maximality of (f(v)). This contradicts effectiveness at (v). If instead (f\le0), then ((Lf)(z)\ge0), so (D-\delta_z-Lf) is negative at (z), also a contradiction. Hence (D-\delta_z) is not equivalent to an effective divisor, and (D) has rank zero.

The upper bound is attained by placing zero chips on one smallest-coordinate slice and one chip on every other vertex. A vertex outside the empty slice already has a chip; to cover any vertex in the empty slice, legally fire its complement. Each outside vertex has exactly one neighbor in that slice, so the firing is legal and every vertex in the slice receives (m-1\ge1) chips. Its degree is (N-M=g).

## Audit notes and limitations

- I checked the strict burn threshold, the slice-average inequality, the spectral-gap constants, the sign and factor of two in the electrical-energy identity, the (m=2) equality case, and the final rank-zero argument. No mathematical gap was found.
- The proof uses Lindsey's theorem as a cited established result; this review checks the needed ordering convention against Harper (2004), Theorem 6.4, rather than reproving Lindsey.
- The proof is analytic and finite-dimensional. It has no computational premise and does not require Lean to establish the argument.
- This review accepts the mathematical proof at the pinned blob. It does not claim that the theorem has been externally peer-reviewed or that the source-priority search is exhaustive.

## Scoped priority check (2026-11-30)

The original source is Speeter, *The Gonality of Rook Graphs*, arXiv:2203.16619v2, Section 6, Conjecture 6.1. Its PDF explicitly labels the unrestricted formula a conjecture; Theorems 1.1 and 1.3 cover the known special cases described above. A focused search for later higher-dimensional rook/Hamming-product gonality proofs did not surface a proof of the unrestricted formula. This is positive scoped novelty evidence, not an exhaustive literature review. In particular, the binary numerical formula has separate prior art (Dean–Everett–Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11(2) (2023), Proposition 5.1); that does not settle the nonbinary unrestricted product formula. Keep the candidate distinct from its known special cases and retain the comprehensive novelty gate.

**Disposition:** mathematical ACCEPT; two independent persistent identities (Agents 23 and 26) now accept the same revision. The all-dimensional formula may be marked *internally verified mathematically* once the portfolio/Director reconciles its overlap with previously counted finite cases. Do not increment the distinct complete-solution count until comprehensive novelty adjudication and the existing promotion procedure are complete.
