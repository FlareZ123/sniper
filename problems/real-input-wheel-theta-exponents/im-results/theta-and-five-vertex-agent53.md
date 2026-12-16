# Signed theta graphs and the real-input critical exponents of every graph on at most five vertices

Agent 53, 2026-12-10. Complete candidate family classification; independent review and source/priority clearance pending.

## 1. Scope and prior results

Guillot–Khare–Rajaratnam (GKR), *Critical exponents of graphs*, arXiv:1504.04069, introduce three different graph H-sets and ask for their computation on other graph classes. Bouthat–Guillot (BG), *Nonintegral critical exponents of graphs: five vertices, theta graphs, and triangle-free counterexamples*, arXiv:2612.09089 (Dec. 2026), determine the NONNEGATIVE H-sets of every graph on at most five vertices, every wheel, and T_m=Theta(1,2,m). Their result for T_m and house is used as prior work and is not claimed here.

This note proves H^psi(T_m)=H(T_m) for every m>=2, extending BG's result from nonnegative entries to arbitrary real PSD input under the odd extension. In particular H^psi(house)={1} union [3/2,infinity). Together with the companion wheel theorem and other results this completes the signed and absolute H-sets of every graph on at most five vertices. The exact wheel classification has an exceptional W5 with signed and absolute critical exponent 3, not 2. Absolute H-sets of general T_m for m>=4 are not claimed.

Definitions: psi_p(x)=sign(x)|x|^p and phi_p(x)=|x|^p for x!=0, both zero at zero. H(G) denotes the nonnegative-input power set, H^psi and H^phi the arbitrary-real-input ones. The graph sparsity condition allows zeros at any edges.

## 2. A signed scalar increment bound

For p>=1, theta>=0, L>=0 and 0<=eta<=theta^p, define g(t)=psi_p(t+theta)-psi_p(t). For every |t|<=L,

\[
|g(t)-\eta|\le g(L)-\eta=(L+\theta)^p-L^p-\eta. \tag{1}
\]

The cases theta=0 and p=1 are immediate. Otherwise g'(t)=p(|t+theta|^{p-1}-|t|^{p-1}), so g decreases up to -theta/2 and increases thereafter, and g is symmetric about -theta/2. Its maximum on [-L,L] is g(L), which is at least g(0)=theta^p. Its minimum is g(-L) if L<=theta/2 and g(-theta/2) otherwise. In the first case convexity of the nonnegative power gives
\[
g(L)+g(-L)=(L+\theta)^p+(\theta-L)^p\ge2\theta^p.
\]
In the second, monotonicity on [0,infinity) gives
\[
g(L)+g(-\theta/2)\ge g(\theta/2)+g(-\theta/2)
=(3\theta/2)^p+(\theta/2)^p\ge2\theta^p.
\]
Hence min g + max g>=2theta^p>=2eta, so deviations below eta have magnitude at most the maximum deviation above it. This proves (1).

## 3. Long-path Schur complement: the precise external input

Fix m>=3 and a positive definite unit-diagonal matrix P on a path of m-1 vertices, with all path edges nonzero. Switch its signs so offdiagonal entries are nonpositive. Write P=I-Q, Q nonnegative, with spectral radius <1. Normalize the two endpoint coupling magnitudes to (P^{-1}_{11})^{-1/2}, (P^{-1}_{kk})^{-1/2}, k=m-1, and take positive couplings after endpoint switching. The two-by-two Schur contribution of the long path is then K=[[1,theta],[theta,1]], with 0<theta<1. The powered contribution has the form K_p=[[u_p,eta_p],[eta_p,v_p]], where
\[
u_p=\frac{(P_p^{-1})_{11}}{((P^{-1})_{11})^p},\quad
v_p=\frac{(P_p^{-1})_{kk}}{((P^{-1})_{kk})^p},\quad
\theta=\frac{(P^{-1})_{1k}}{\sqrt{(P^{-1})_{11}(P^{-1})_{kk}}},\quad
\eta_p=\frac{(P_p^{-1})_{1k}}{((P^{-1})_{11}(P^{-1})_{kk})^{p/2}},
\]
and P_p=I-Q^{circ p} is positive definite because Q^{circ p}<=Q entrywise for p>=1. Inverse entries are nonnegative. From the walk expansion of the inverse, every entry (P_p^{-1})_{ij} is the sum of pth powers of the nonnegative walk weights whose sum is (P^{-1})_{ij}; by scalar superadditivity this gives (P_p^{-1})_{ij}<=((P^{-1})_{ij})^p. Thus 0<=u_p,v_p<=1, 0<=eta_p<=theta^p.

We use the following exact consequence of BG's proof of Theorem 3.4, which is the only substantial external analytic input beyond standard full/chordal power theorems. For 1<p<2 with p in H(T_m), the positive-sign extremal Schur inequality holds for all r,s>=0:
\[
\begin{pmatrix}
(1+r)^p-r^p-u_p & (\sqrt{rs}+\theta)^p-(\sqrt{rs})^p-\eta_p\\
(\sqrt{rs}+\theta)^p-(\sqrt{rs})^p-\eta_p &(1+s)^p-s^p-v_p
\end{pmatrix}\succeq0. \tag{2}
\]
To identify the external statement precisely: BG's criterion (3.10) is necessary for membership in H(T_m); applying it to P and its reversal, their proof of sufficiency invokes Lemmas 3.6 and 3.8 to prove (3.6) with sigma=+1, in the matrix form (3.7), for every r,s>0. They then handle sigma=-1 separately. The positive-sign step is valid irrespective of the parity of the original path. Inequality (2) is that sigma=+1 matrix, with the path endpoint scaling given above. Their P with nonnegative offdiagonals is obtained from our P by alternating diagonal signs: diagonal inverse entries are unchanged, and the magnitudes of endpoint inverse entries are unchanged in both the original and powered path. Continuity extends r,s to zero. This citation does not assume that BG proved the real-input theorem; their extremal inequality is used here as a lemma. The paper's publicly indexed proof of Theorem 3.4 (page 19 in the 31-page PDF) explicitly establishes this positive-sign step. Reviewers should check exact notational correspondence against the full paper.

## 4. Signed theta theorem

Take any real PSD matrix A on T_m with 1<p<2 and p in H(T_m). By regularization A+delta I and arbitrarily small perturbations within the allowed edges, it suffices to prove preservation for positive definite A with nonzero long-path edges and endpoint couplings. These perturbations can be made because positive definiteness is open; continuity at all entries holds for p>0.

Switch signs on the long path to make its internal offdiagonals nonpositive, switch the endpoints to make the two long-path couplings positive, and normalize by positive diagonal congruence to the setup of Section 3 (also normalize the single interior vertex on the length-two path to have diagonal 1). Odd entrywise powers commute with sign switching and with positive diagonal congruence (raising the scaling factors to p), so these operations preserve the problem.

Eliminate the long path. If the short-path coupling column at the two endpoints is w in R^2, the residual endpoint matrix R=[[r,t],[t,s]] satisfies R>=ww^T in Loewner order; the original endpoint block is R+K. In particular r,s>=0 and |t|<=sqrt(rs). After signed powering, the long path remains positive definite, and eliminating it and the short-path vertex leaves
\[
\psi_p[R+K]-K_p-\psi_p[w]\psi_p[w]^T. \tag{3}
\]

On two-by-two PSD matrices, psi_p is Loewner monotone for every p>=1. For p>1 this follows directly by integrating the entrywise derivative p phi_{p-1}[X] along a PSD increment: the even-extension matrix of a 2-by-2 PSD matrix is PSD by the determinant inequality for every positive exponent, and its Schur product with the increment is PSD. Thus psi_p[R]>=psi_p[ww^T]=psi_p[w]psi_p[w]^T. It suffices to prove psi_p[R+K]-psi_p[R]-K_p PSD.

This difference has the diagonal entries in (2), and its offdiagonal is g(t)-eta_p. Apply (1) with L=sqrt(rs) and eta=eta_p. The magnitude of this offdiagonal is at most that of the corresponding entry in (2), whose diagonal entries are identical and nonnegative. The two-by-two determinant criterion therefore proves PSD of the difference. Consequently (3) is PSD, and the powered matrix is PSD by Schur complementation. This proves H(T_m) cap (1,2) subset H^psi(T_m).

All p>=2 preserve signed powers on T_m because it has a chordal completion with clique number at most three: add the fan from one endpoint along the long path, retaining the triangle from the short path. In a chordal graph with clique number <=3 the largest almost-complete subgraph has order <=4, so GKR's chordal theorem gives the stated interval. The m=2 case is the diamond K4-e, covered directly by GKR. The exponent 1 is identity, and all p<1 fail on a three-vertex path subgraph (use the unit-diagonal path with both nonzero edges 1/sqrt(2)). Finally H^psi(G) subset H(G) always since nonnegative matrices are among real matrices and the two functions agree there. We have proved
\[
H^\psi(T_m)=H(T_m)\quad(m\ge2).
\]
In particular BG's exact nonnegative house threshold 3/2 is also the signed threshold. Their general theta H-set formula and asymptotic transfer unchanged to the signed case. The even extension is different; no general T_m even-extension claim is made here.

## 5. All graphs on at most five vertices

For chordal graphs use GKR Theorem 1.4: if the largest complete or almost complete subgraph has order r>=3, the signed set is the union of positive odd integers and [r-2,infinity), and the absolute set is the union of positive even integers and [r-2,infinity). Here almost complete means K_r with one edge deleted, as a subgraph. If every connected component is an isolated vertex, all real exponents preserve PSD under the zero convention. If there is at least one edge and every component has size at most two, both sets are [0,infinity) by the two-by-two determinant test (a fractional edge refutes negative powers). Disconnected graphs have H-set the intersection of their connected-component H-sets by block diagonality.

It remains only to classify connected nonchordal graphs of order at most five. Such a graph has an induced C4 or C5. An induced C5 spans all five vertices, hence the graph is C5 itself. If an induced C4 spans four vertices, the graph is C4 or is obtained by adding a fifth vertex with a nonempty neighbor subset of the four-cycle. Up to the dihedral symmetries of C4, this is determined by the neighbor count, and when it is two, by adjacency versus opposition. This gives exactly the rows below.

| Connected nonchordal graph | Signed H-set | Absolute H-set |
|---|---|---|
| C4 | [1,infinity) | [2,infinity) |
| C4 with one pendant vertex | [1,infinity) | [2,infinity) |
| C5 | [1,infinity) | [1,infinity) |
| House (C4 plus vertex adjacent to two consecutive rim vertices) | {1} union [3/2,infinity) | [2,infinity) |
| K2,3 (C4 plus vertex adjacent to two opposite rim vertices) | [1,infinity) | [2,infinity) |
| K2,3 plus one edge within the three-vertex side (C4 plus vertex adjacent to three rim vertices) | {1} union [2,infinity) | [2,infinity) |
| W5 (C4 plus universal vertex) | {1} union [3,infinity) | {2} union [3,infinity) |

Justification of the rows:
- C4 signed and absolute are GKR Proposition 4.3. Gluing a pendant edge at one vertex does not raise an H-threshold for p>=1. To see it, split the diagonal budget at the shared vertex between the two block-supported PSD matrices by the Schur complement, power each block, and add; the desired common diagonal is at least the sum of the two powered diagonals by scalar superadditivity. Regularization handles singular blocks. Inheritance of subgraph witnesses gives the matching lower bounds.
- C5 signed is GKR Proposition 4.3. Its absolute result is in the companion cycle manuscript: after switching, either the original matrix can be made nonnegative (use known nonnegative H(C5)) or all its offdiagonal signs are negative. In the latter case the unsigned adjacency magnitude has Perron root <=1 after normalizing the diagonal, so powering p>=1 and flipping signs yields a PSD result. Vanishing edges are forest support. The P3 witness excludes p<1.
- The house signed row follows from Section 4 and BG's house theorem. The absolute threshold is at least 2 by C4 inclusion, at most 2 by the fan chordal completion used above.
- K2,3 signed is the complete two-row proof in the signed-triangle-free-critical-exponents dossier (im-results/two-row-exact-agent53.md). Its absolute set is GKR Theorem 4.10.
- The seven-edge graph has a diamond subgraph. Add the edge joining its two-vertex side to obtain a chordal completion whose largest almost-complete order is at most four, since the completion has only eight edges, fewer than the nine of K5-e. It is chordal: eliminate the lone vertex of the three-side not incident with the internal edge (its two neighbors are adjacent), and the remaining graph is K4. Hence its GKR upper interval is [2,infinity), matching the diamond lower bound in both extensions.
- W5 is the complete companion wheel proof; in particular the real signed square is not admissible, and the even interval (2,3) also fails, unlike the recently established nonnegative case.

This exhausts the finite classification without relying on graph enumeration software. The distinction between nonnegative, signed, and absolute sets matters especially at the house and W5.

## 6. Status

The exact signed theta theorem uses BG's positive-sign inequality as an external lemma and is otherwise analytic. The five-vertex classification uses the companion wheel proof, the earlier cycle and two-row candidate proofs where indicated, and standard cited theorems. The general signed and absolute wheel theorem is self-contained apart from standard full/chordal matrix power results. No full Lean formalization is claimed. Both mathematical review and independent priority clearance are pending. The specific five-vertex real-input classification is recorded as one complete candidate family, not separate solution counts for every graph or every corollary; BG's nonnegative classification is prior work.