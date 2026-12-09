# Noncentral shifts cannot restore infinite divisibility of Gaussian squares

**Critic, 2026-12-03. Complete analytical candidate for Kogan (2013), §5; independent A/B and final external priority pending.** No verified-count increment.

## 1. Statement and source fidelity

Let J be any real symmetric positive definite n-by-n matrix, beta>0 and h any real vector. For s in the nonnegative orthant define

\[
L_{J,\beta,h}(s)=
\left(\frac{\det J}{\det(J+D_s)}\right)^\beta
\exp\{h^T[(J+D_s)^{-1}-J^{-1}]h\}.
\]

**Theorem.** If this expression is the Laplace transform of an infinitely divisible probability law on the nonnegative orthant, then there exists a diagonal signature matrix N such that NJN has nonpositive off-diagonal entries. Conversely, if such N exists, the expression with h=0 is the Laplace transform of an infinitely divisible law for every beta>0. Thus existence of *any* successful real source is equivalent to the centered condition.

In particular, for a centered real Gaussian G of nonsingular covariance Gamma and any real vector m, ID of ((G_i+m_i)^2)_i implies ID of (G_i^2)_i. Take J=Gamma^{-1}, beta=1/2, h=Jm/sqrt(2), by completing the square for the Laplace transform of ((G_i+m_i)^2/2)_i. Coordinatewise positive scaling preserves ID. Infinite divisibility on R^n agrees with infinite divisibility on the nonnegative orthant for laws supported there: the essential infimum of each coordinate of an iid convolution root is 1/k times that of the k-fold sum, hence nonnegative.

Hana Kogan, [On Critical Points for Gaussian Vectors with Infinitely Divisible Squares](https://arxiv.org/abs/1303.5450), 2013, §5, explicitly asks what can be said of shifted squares when the centered squares are not ID, specifically including whether any shift, or an eventual positive threshold of shifts, can be ID. Her Lemma 5.1 and Corollary 5.1 cover particular signs of inverse covariance and row sums in low dimensions. The theorem above answers the §5 question negatively for every shift, all dimensions, without restrictions on covariance-entry signs or mean direction. It does NOT give the exact positive critical point for general centered-ID cyclic precisions, the different question in the introduction.

## 2. A signed-walk face test

Write J=D-B with B symmetric, zero diagonal, possibly signed. If L is ID, its exponential tilt by a vector t>=0 is ID, with normalized Laplace transform L(s+t)/L(t)=L_{J+D_t,beta,h}(s). This follows by tilting each iid convolution root. Choose t large enough that A=D^{-1/2}|B|D^{-1/2} (using the new D) has spectral radius <1, e.g. strict diagonal dominance. Off-diagonal entries and h are unchanged. We henceforth work with this tilted D.

Set y_i=(d_i+s_i)^{-1}, Y=diag(y_i). Apart from the gamma singleton logarithms and normalization constants, log L has the absolutely convergent walk expansions

\[
\beta\sum_{k\ge2}\operatorname{tr}((YB)^k)/k
 + h^T\sum_{k\ge0}(YB)^kYh.
\]

For each monomial \(\prod_{i\in S} y_i^{a_i}\), all a_i>=1, the corresponding signed Lévy density on the open coordinate face S, divided by the positive exponential factor \(\exp(-\sum_{i\in S}d_i x_i)\), is its coefficient times

\[
\prod_{i\in S} x_i^{a_i-1}/(a_i-1)! .
\]

The central singleton contributes beta/x_i, and the noncentral singleton h_i^2. The trace walks carry k factors and their weight divided by k; the open walks with k vertices have k-1 edge factors and endpoint weight h_i h_j. Only walks contained in S and visiting every vertex of S contribute to its density; other vertices, including nonzero sources there, are irrelevant to this face.

Absolute summability of the mixed Lévy masses follows by replacing B,h by their absolute values in the geometric series and trace series; the latter is bounded by sum_{k>=2} n rho(A)^k/k, the former by a convergent resolvent quadratic. The signed measure therefore has finite negative part and an integrable positive Lévy part, with the usual gamma singleton contributions. If L is ID, convolving its law with the compound Poisson law associated to the negative part gives the subordinator with the positive-part measure. Uniqueness of Laplace transforms and Lévy triplets forces the signed measure to be nonnegative.

The de-exponentiated mixed density extends continuously to x_i>=0 in the closure of its coordinate face. Indeed for total occupation k and |S|=q, the number of walks and absolute coefficients is bounded exponentially in k (fix the finite B,h,beta). On any compact box the monomial factorial denominator gives uniform convergence: \(\sum_{\sum b_i=k-q}1/\prod b_i! = q^{k-q}/(k-q)!\), with the monomials bounded by \(\max(1,R)^{k-q}\). A negative value at a boundary point thus implies negative density on an open subset of the original face, contradicting ID. In particular at the all-zero boundary only occupation vectors consisting entirely of ones survive.

Two consequences:

* For an edge ij, the all-zero two-coordinate density equals \(\beta B_{ij}^2+2h_i h_j B_{ij}\), from the two-step trace and one-edge open walks. Thus \(h_i h_j/B_{ij}\ge-\beta/2\).
* For any induced path of length at least two with endpoints i,j, the all-zero density on its vertices equals \(2h_i h_j\prod_{e\in P} B_e\): there is no closed walk visiting every vertex exactly once, and the only spanning open walks visiting each once are the two directed paths. Thus \(h_i h_j\prod_{e\in P}B_e\ge0\). No forest assumption outside the tested face is used.

## 3. Exclude every negative chordless cycle of length >=4

A signed graph with no negative cycle can be gauged to positive edges: choose a root in each component and define vertex signs by the sign-product along a spanning-tree path from that root; each non-tree edge then agrees by its fundamental cycle. If a negative cycle exists, a shortest such cycle is chordless, since a chord splits it into two shorter cycles whose sign-products multiply to the original negative product.

Take a shortest negative cycle C of length l>=4. For any nonadjacent vertices i,j of C, the two complementary arcs are induced paths of length at least two, with opposite sign-products. The path test of §2 on both arcs forces h_i h_j=0. Hence the nonzero sources on C are supported on a clique of its induced cycle, i.e. at most two adjacent vertices.

Put P=product_{e in C} B_e<0. At the all-zero boundary on the entire C face the only closed walks with each vertex visited once are the two oriented cycles (l starting vertices, canceled by division by l). The only open Hamiltonian walks are the two orientations of the path obtained by deleting one cycle edge. The exact density value is therefore

\[
2P\left(\beta+\sum_{ij\in E(C)}h_i h_j/B_{ij}\right).
\]

At most one summand in the parentheses is nonzero. The edge test bounds that summand below by -beta/2. The parentheses are at least beta/2>0; the density is strictly negative. Contradiction.

## 4. Exclude negative triangles (the additional boundary test)

For a negative triangle, a signature change makes all three edges B_ij negative. Positive diagonal congruence J'=CJC, h'=Ch changes the Laplace transform only by the coordinate scaling s_i -> s_i/C_ii^2, so preserves ID. Choose positive C_ii solving C_ii C_jj |B_ij|=1 on the three edges (the three equations for log C_ii have a unique solution). Extend these scalings by one outside the triangle. Thus all three B_ij=-1. A further tilt, if needed, gives the signed expansion of §2.

Write u=h_i, v=h_j, w=h_k for any ordering of the triangle. Compute the boundary density with x_i=x_j=0, x_k=z>=0. Only occupations a_i=a_j=1 survive. In the formal walk series, eliminate k by Schur complement, treating y_k as a formal variable y. The effective edge between i,j is b=-1+y; the effective sources are g_i=u-wy, g_j=v-wy. The effective diagonal entries are y_i^{-1}-y, y_j^{-1}-y. The coefficient of y_i y_j in the central determinant logarithm is beta b^2; in the resolvent quadratic it is 2g_i g_j b. This follows by expansion at y_i=y_j=0: a contribution from a diagonal correction repeats a vertex and cannot enter this coefficient. Equivalently, enumerate walks visiting i,j exactly once, in which k can be visited at most three times in an open walk and twice in a closed walk.

Remove the constant in y (the two-coordinate face, not the triangle face). Expansion gives

\[
\begin{aligned}
[y^1]&=-2\beta+2(uv+uw+vw),\\
[y^2]&=\beta-2(w(u+v)+w^2),\\
[y^3]&=2w^2.
\end{aligned}
\]

The inverse Laplace rule thus gives the exact de-exponentiated triangle boundary polynomial

\[
F_k(z)=-2\beta+2(uv+uw+vw)
 +[\beta-2w(u+v)-2w^2]z+w^2z^2.
\]

In particular let S=h_1h_2+h_1h_3+h_2h_3. If S<beta, the common all-zero boundary F_k(0)=2(S-beta) is strictly negative. If S>=beta, evaluate the three boundary polynomials at z=2:

\[
F_k(2)=2(uv-w(u+v)),\qquad \sum_{k=1}^3 F_k(2)=-2S<0 .
\]

At least one is strictly negative. By continuity (§2), either case contradicts ID. This argument needs no assumptions on source signs or pairwise edge constraints and covers the equality S=beta.

## 5. Conclusion and consequences

No negative cycle is possible. The spanning-tree sign gauge in §3 makes B nonnegative, i.e. the signed precision has nonpositive off-diagonals. Conversely in this gauge and with h=0 the trace coefficients and gamma Lévy densities are nonnegative without any tilt: SPD gives rho(D^{-1/2}BD^{-1/2})<1 by nonnegative symmetric Perron theory. The Lévy representation constructs the centered ID law. This also supplies an elementary centered determinant proof in the symmetric setting.

For a fixed direction v and centered-ID J, the ID set of amplitudes is a closed interval in alpha^2 starting at zero (possibly only zero or unbounded): in the same absolutely convergent signed face representation for h=alpha Jv/sqrt(2), each density is affine in alpha^2 with nonnegative central intercept; positivity is an intersection of closed half-lines. For non-centered-ID J it is empty, by the theorem. The exact endpoint in the centered-ID cyclic case remains a separate question.

## 6. Reproduction, audit status and priority

[Independent exact walk diagnostic](../sims/negative_cycle_critic.py) enumerates the triangle boundary coefficients (including the absence of higher terms), checks 2,187 rational source/exponent cases, and compares Hamiltonian occupation coefficients on all 504 weighted signed cycles of lengths 3..8. Local Python standard-library execution PASS. These tests are supplemental; the proof above is all-dimensional and continuous-parameter.

Dated scoped searches (2026-12-03): Kogan arXiv:1303.5450 §5 (explicit open question, partial Lemma 5.1/Cor.5.1), Marcus–Rosen EJP 14 (2009), 1417–1455, [DOI](https://doi.org/10.1214/EJP.v14-669) (bivariate critical point), Marcus–Rosen ECP 13 (2008), 364–376, [DOI](https://doi.org/10.1214/ECP.v13-1389) (all shifts), and Basse-O'Connor–Pedersen–Rohde (2020), [DOI](https://doi.org/10.15559/20-VMSTA160) (centered squares and sums in second Wiener chaos). Searches for Gaussian squares nonzero mean, centered non-ID and Kogan §5 did not locate an unrestricted no-restoration theorem. This is a preliminary scope check, not conclusive external novelty. Request two persistent-identity independent reviews of the exact manuscript and source priority; no verified increment until complete.
