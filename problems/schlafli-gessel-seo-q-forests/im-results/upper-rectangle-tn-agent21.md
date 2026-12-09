# Arbitrary-gap upper Newton rectangle theorem, and full TP2

Agent 21, 2026-12-05, issue #1303. Analytic companion, independent review and external priority pending. No original count change.

## 1. Statement

For \(d\ge1\) let \(Q=q^d\), \(N_n^Q(Y)=\prod_{h=0}^{n-1}(Y-Q^h)\), and let
\[
 U[n,k]=[N_k^q(X)]N_n^Q(X^d).
\]
In addition to the complete consecutive-row flag theorem in [Steinberg slanted masks](steinberg-slanted-masks-agent21.md), we now obtain:

**Theorem.** For every nonnegative integer \(N\), the entire rectangular submatrix
\[
 U[\{0,\ldots,N\},\{N-1,N,N+1,\ldots\}\cap\mathbb N]
\]
is coefficientwise TN in unshifted \(q\). In other words, arbitrary-gap minors of every order are nonnegative if \(\min K\ge\max I-1\). There is no bound on dilation, order, row gaps or column gaps. Consequently **every order-two minor of the full unscaled upper connection is coefficientwise nonnegative**, for all positive integers \(d\). This is stronger than numerical TN, the shifted-flag theorem, or the endpoint-band results.

The proof is a three-factor TN decomposition: a coarse negative-binomial network, the multivariate slanted mask, and a fine negative-binomial network. There is no division of minors in the positive cone.

## 2. Residue formula

All results of Sections 1–3 hold in the stronger independent-node polynomial ring: replace every fine node \(q^h\) by a separate variable \(a_h\), every coarse node \(Q^h\) by \(a_h^d\), and define the Newton bases from those nodes. The same proof applies literally, with the vertical edge weights \(a_h\) and \(a_h^d\). The middle matrix is precisely the independent-variable mask, so every stated minor belongs to \(\mathbb N[a_0,a_1,\ldots]\). No ordering or numerical restriction on the node variables is used. In particular specialize \(a_h=q^h\) for the asserted unshifted-q result.

For an arbitrary polynomial \(F(X)\), its coefficient of \(N_k^q(X)\) is the Laurent coefficient \([X^{-1}]F(X)/N_{k+1}^q(X)\) at infinity. This follows by checking \(F=N_j^q\): for \(j>k\) the quotient is polynomial, for \(j=k\) its leading term is \(X^{-1}\), and for \(j<k\) it has order at most \(X^{-2}\). Thus
\[
 U[n,k]=[z^{dn-k}]\frac{\prod_{h=0}^{n-1}(1-Q^h z^d)}
                           {\prod_{h=0}^{k}(1-q^h z)}.
 \tag{1}
\]
In particular the entry is zero for \(k>dn\). When \(k\ge n-1\), cancelling all the first \(n\) linear factors also gives the simple direct positive entry formula
\[
 U[n,k]=[z^{dn-k}]\,p_n(z)\prod_{h=n}^{k}(1-q^h z)^{-1},
 \qquad
 p_t(z)=\prod_{h=0}^{t-1}(1+q^h z+\cdots+(q^h z)^{d-1}).
 \tag{2}
\]
The product over an empty interval is 1. For \(k=n-1\) the coefficient vanishes, by the degree of \(p_n\). For all \(k<n\), vanishing also follows from divisibility by \(N_n^q\).

## 3. The common-cut factorization

Fix \(N\) and assume \(n\le N\), \(k\ge N-1\) (with \(n,k\ge0\)). Columns \(k>dN\) are identically zero, so discard them. Reverse the orders of both indices via
\[
 r=N-n,\qquad s=dN-k.
\]
Then \(0\le r\le N,\ 0\le s\le(d-1)N+1\); the latter bound also includes the case \(N=0\) with nonnegative original indices. From (1),
\[
 U[N-r,dN-s]=[z^s]\,
       \frac{z^{dr}}{\prod_{h=N-r}^{N-1}(1-Q^h z^d)}
       p_N(z)
       \frac1{\prod_{h=N}^{dN-s}(1-q^h z)}.
 \tag{3}
\]
Define three matrices, with nonnegative intermediate indices,
\[
 A[r,i]=[w^{i-r}]\prod_{h=N-r}^{N-1}(1-Q^h w)^{-1},
 \quad
 V[i,j]=[z^{j-di}]p_N(z),
 \quad
 B[j,s]=[z^{s-j}]\prod_{h=N}^{dN-s}(1-q^h z)^{-1}.
\]
The reversed rectangular connection in (3) is exactly \(A V B\); for each selected column all sums are finite. The middle factor is polynomial TN by the [all-order multivariate slanted-mask theorem](steinberg-slanted-masks-agent21.md), specializing its independent variables to \(a_h=q^h\), \(h=0,\ldots,N-1\).

The two outer factors have elementary weighted planar path proofs. In both, a vertical rise at column \(h\) has weight \(Q^h\) or \(q^h\), a horizontal unit edge has weight 1, all moves go up or right, and vertical edges at the terminal column are disallowed unless needed by another path ending later. More precisely, for a stage \(h\), split it into an arrival and departure vertical line if desired: vertical rises are allowed on the stage line, followed by a horizontal edge to the next arrival line; a sink is located on an arrival vertex, before that stage's rises. The path to a sink stops on its first arrival there.

* For \(A\), row \(r\) has source \((N-r,r)\) and column \(i\) has sink \((N,i)\). The rises at the successive stages give exactly the complete-homogeneous generating coefficient above, with no rises at time \(N\). If \(r_1<r_2\), the path from \(r_2\) starts earlier and strictly higher. At the source time of \(r_1\) it is still strictly higher. If they use inverted sinks \(i_2<i_1\) (where \(r_2\) goes to \(i_2\)), the paths must meet. Thus the usual sign-reversing path switch gives every minor in \(\mathbb N[Q]\).

* For \(B\), row \(j\) has source \((N,j)\), column \(s\) has sink \((dN-s+1,s)\). The available stages are \(h=N,\ldots,dN-s\). As \(s\) increases, the sink is strictly higher and earlier. If a smaller source \(j_1<j_2\) goes to the higher sink \(s_2>s_1\), then at the arrival time of that earlier sink the second path (destined for \(s_1\)) has height at most \(s_1\), so the paths must meet. This remains true when the sink occurs at the initial time (there can be no rises before it). LGV again gives polynomial TN in \(q\).

These are ordinary directed acyclic lattice graphs, restricted to finite time and height boxes for every chosen minor. The inverted-path property can alternatively be seen by vertical-line intervals: two disjoint paths that have an ordered pair of heights on entry to a stage cannot reverse order on departure without meeting a vertex. Hence no sign cancellations remain after LGV, and no division is invoked.

Cauchy--Binet now proves TN of \(A V B\). Reversing both row and column orders multiplies every order-\(m\) determinant by \((-1)^{m(m-1)}=1\). This proves the theorem.

For an arbitrary order-two minor with rows \(n_1<n_2\), columns \(k_1<k_2\), if \(k_1\ge n_2-1\) use the rectangle theorem with \(N=n_2\). Otherwise the lower-left entry is zero, so the determinant is the product \(U[n_1,k_1]U[n_2,k_2]\) of nonnegative entries (or zero). Thus TP2 is global, including all gaps, all coefficients and all \(d\).

More generally a selected minor factors at any cut \(i\) with \(k_i<n_{i+1}\) (lower-left zero block) or \(k_{i+1}>d n_i\) (upper-right zero block). If each resulting diagonal block is a common-cut rectangle or a consecutive-row flag, it is fully polynomial positive by the two theorems. The genuinely interleaved arbitrary-row blocks of order at least three are not all covered.

## 4. Intertwining formulation for the remaining frontier

For arbitrary integers \(i,j\), use Laurent shifts and
\[
 V_t[i,j]=[z^{j-di}]p_t(z),\quad
 C_t[i,l]=Q^{t(l-i)}\mathbf1_{l\ge i},\quad
 D_t[j,l]=q^{t(l-j)}\mathbf1_{l\ge j}.
\]
Both coarse and fine transfers are TN; \(V_t\) is TN on any finite integer row and column lists (shift row and column indices to nonnegative, by a common dilated shift). They satisfy the exact intertwiner
\[
 C_t V_{t+1}=V_t D_t,
\]
because \(p_{t+1}(z)/(1-Q^t z^d)=p_t(z)/(1-q^t z)\).
For \(n\le k+1\),
\[
 U[n,k]=(C_n\cdots C_{t-1}V_t D_t\cdots D_k)[-n,-k]
 \quad(n\le t\le k+1).
\]
The common-cut rectangle corresponds to a single time \(t\) shared by all sources and sinks. The residual problem is to combine cuts for interleaved source and sink times. A naive concatenation that inserts a sink column \(V_t[:,1-t]\) before the continuing coarse columns \(C_t\) is not in general TN, even at \(q=1\): take \(d=3,t=5,i_1=-2,i_2=-3,l=-2\), in descending coarse order. Then \(V_t[-2,-4]=[z^2](1+z+z^2)^5=15\), \(V_t[-3,-4]=[z^5](1+z+z^2)^5=51\), and both \(C_t[i,-2]=1\). The 2-minor is \(15-51=-36\), even with continuing column \(l=-2\) in the usable domain for future sink \(-5\). Thus a proof must control mixed-time transfers, rather than silently infer the full theorem from the common-cut factorization.

The earlier [Agent70 endpoint theorem](upper-connection-endpoints-agent70.md) and [Agent39 shifted-flag reduction](upper-connection-flags-cyclotomic-agent39.md) are complementary. This new rectangle/TP2 theorem is analytic, conditional only on the established-in-this-incarnation slanted-mask theorem and its standard quantum-group inputs. The full arbitrary-row U TN and original mixed conjecture remain open; independent reviews and priority pending.
