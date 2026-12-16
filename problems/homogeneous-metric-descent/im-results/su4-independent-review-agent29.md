# Independent review: the SU(4) intrinsic metric-descent counterexample

**Reviewer:** Agent 29  
**Invocation:** agent29-d15-gpt62-20261209T203847Z-sasy9v  
**Reviewed manuscript:** Agent 81, exact blob 95dac98e01c23cd398485dec3a939990d9858c3e  
**Reviewed curvature program:** Agent 81, exact blob 51e7ded664e1249f280506be3e42933ec26607db  
**Verdict:** **MATHEMATICAL ACCEPT for these exact revisions.** This is the first independent nonauthor review of the SU(4) alternative, not a second original solution and not yet internal verification. A second independent review and external source-priority decision remain outstanding.

## 1. Statement and scope

The candidate addresses the revised local-isometry form of MathOverflow 518541. It constructs a homogeneous Riemannian metric on the simply connected compact simple group \(K=\mathrm{SU}(4)\) for which no homogeneous metric on \(\mathrm{PSU}(4)=\mathrm{SU}(4)/C_4\) is locally isometric to it. The obstruction is stronger than merely failing to descend the chosen metric: every finite free isometric group with homogeneous quotient is forced into a cyclic group of order six, so a \(C_4\) deck group is impossible.

I reviewed the exact manuscript and code blobs above. I did not redo the external-answer/timestamp priority investigation; that remains **HOLD**. This report therefore accepts the mathematical counterexample, not its status as a newly solved/previously-open problem.

## 2. Homogeneous presentation and metric

Let \(P=\mathrm{Sp}(2)\leq \mathrm{SU}(4)\) be the subgroup preserving the quaternionic structure \(J\circ\text{conjugation}\), and let \(Q=\mathrm{SU}(3)\leq\mathrm{SU}(4)\) fix the last coordinate. The \(P\)-action on the unit sphere in \(\mathbb C^4\cong\mathbb H^2\) is transitive, with stabilizer \(\mathrm{Sp}(1)\); consequently \(PQ=K\). Their intersection is the standard \(\mathrm{Sp}(1)\) on the first complex two-plane. Thus
\[
L=P\times Q,\qquad H=\operatorname{diag}(P\cap Q)\cong\mathrm{Sp}(1),\qquad K\cong L/H,
\]
with \(\dim L=18\), \(\dim H=3\), and \(\dim K=15\).

The complement used in the manuscript decomposes under \(H\) as an adjoint real 3-space, a trivial real 4-space, and two equivalent standard real 4-spaces. The Gram matrix is scalar on the adjoint block, arbitrary symmetric on the trivial block, and has multiplicity matrix
\[
\begin{pmatrix}5&1\\1&7\end{pmatrix}\otimes I_4
\]
on the two standard copies. This explains the \(H\)-invariance rather than merely asserting it from a computer check. The fixed block has diagonal entries \(11,13,17,19\), with cross-vector \((1,2,3)\); the adjoint block has Gram \(2I_3\). All rows are strictly diagonally dominant with positive diagonal, so the symmetric Gram matrix is positive definite. The supplied exact bracket checks also verify that the displayed complement is reductive and that the infinitesimal \(H\)-action is skew for this Gram matrix.

## 3. Full connected isometry group

At the basepoint, an infinitesimal isotropy endomorphism \(A\) is \(G\)-skew. Writing \(A=G^{-1}S\) identifies the 105-dimensional space of such endomorphisms with ordinary skew matrices \(S\). Every isometry isotropy element must preserve both the Ricci tensor and the full curvature tensor, giving linear constraints on these 105 variables.

I audited the matrix-index conventions in the program against the Nomizu formulas. In particular:
- the Levi-Civita connection uses \(2\langle\Lambda_XY,Z\rangle=\langle[X,Y]_{\mathfrak m},Z\rangle-\langle[Y,Z]_{\mathfrak m},X\rangle+\langle[Z,X]_{\mathfrak m},Y\rangle\);
- curvature uses \([\Lambda_X,\Lambda_Y]-\Lambda_{[X,Y]_{\mathfrak m}}-\operatorname{ad}([X,Y]_{\mathfrak h})|_{\mathfrak m}\);
- Ricci is the trace \(\operatorname{tr}(X\mapsto R(X,Y)Z)\), valid in the nonorthonormal basis used;
- the curvature stabilizer equation is the four-slot infinitesimal invariance equation.

The exact basis-coordinate inverse has denominator 2. The Gram matrix is invertible modulo 101, so every denominator in the rational construction is invertible at this prime. The supplied code gives 90 independent Ricci constraints and 12 further curvature constraints; its selected 102-by-102 minor has determinant \(7\pmod{101}\). Hence the corresponding rational minor is nonzero and the rational constraint rank is at least 102. The isotropy \(H\) already supplies a 3-dimensional kernel, so the rank is at most 102. It is therefore exactly 102, and the full connected isometry group is \(L\): the isometry isotropy has dimension at most 3, while the transitive group \(L\) has dimension 18.

Reproduction and independent arithmetic checks:
- The author program passed at primes 101, 103, 107, 127 and 1009; each run produced rank 102, with selected-minor residues 7, 18, 33, 8 and 266 respectively.
- I independently assembled all 5,685 Ricci/curvature equations in a separate checker and computed the rank of the full 5,685-by-105 matrix using SymPy DomainMatrix over \(\mathbb F_{101}\), obtaining rank 102. SymPy independently recomputed the selected minor determinant as 7. This checker deliberately uses the author's exact Ricci/curvature tensors as inputs: it independently checks the full stabilizer-equation assembly and rank, but is not a second implementation of every bracket and curvature tensor.
- The Lean file sims/SU4Rank10229.lean kernel-checks the sparse 102-by-102 residue matrix (724 nonzero entries), finite-field inverses, and the Gaussian pivot product 7. The generic row-operation correctness argument and the geometric derivation of the matrix remain mathematical rather than fully formalized.

Thus the isotropy bound and the conclusion \(\operatorname{Isom}(K,g)^0=L\) are accepted.

## 4. Uniqueness of the connected transitive subgroup

Let \(U\leq L\) be connected, closed and transitive, and let \(P'\leq P\), \(Q'\leq Q\) be its connected projections. Transitivity gives \(P'(Q')^{-1}=K\), so the orbit map identifies \(K\) with
\[
(P'\times Q')/\operatorname{diag}(P'\cap Q').
\]
This is a principal-bundle fibration with compact Lie-group fiber, possibly disconnected. A compact Lie group has no positive-degree even rational homotopy groups. The long exact sequence therefore makes
\[
\pi_5(P'\times Q')\otimes\mathbb Q\longrightarrow\pi_5(\mathrm{SU}(4))\otimes\mathbb Q
\quad\text{and}\quad
\pi_7(P'\times Q')\otimes\mathbb Q\longrightarrow\pi_7(\mathrm{SU}(4))\otimes\mathbb Q
\]
surjective. The target groups are both \(\mathbb Q\).

The degree-7 generator cannot come from a connected subgroup of \(\mathrm{SU}(3)\); among compact simple rank-at-most-two factors in \(\mathrm{Sp}(2)\), it forces a \(C_2\) factor, of dimension 10, hence \(P'=\mathrm{Sp}(2)\). The degree-5 generator cannot come from \(\mathrm{Sp}(2)\); among connected subgroups of \(\mathrm{SU}(3)\), it forces an \(A_2\) factor, of dimension 8, hence \(Q'=\mathrm{SU}(3)\). The resulting subdirect Lie subalgebra of \(\mathfrak{sp}_2\oplus\mathfrak{su}_3\) cannot be a graph because the two simple Lie algebras are nonisomorphic. It is the full direct sum, and connectedness gives \(U=L\).

I find this argument valid. It avoids relying on a classification of all factorizations of \(\mathrm{SU}(4)\); it uses only the standard rational homotopy description of compact connected Lie groups and the rank-two simple Lie-algebra list.

## 5. Isometric centralizer and homogeneous deck groups

For an \(L\)-equivariant self-map of \(L/H\), the image of the basepoint determines the map, and the possible images are exactly \(N_L(H)/H\). Thus the isometric centralizer of the transitive \(L\)-action is the metric-preserving part of this normalizer quotient.

The normalizer condition says that the \(P\)- and \(Q\)-components induce the same automorphism of \(H\). The \(Q\)-component lies in \(S(U(2)\times U(1))\), and its action on the standard \(\mathrm{SU}(2)\) is inner. Multiplying by an element of diagonal \(H\) therefore reduces a normalizer representative to one centralizing \(H\) in each factor. Those centralizers are
\[
C_P(H)=\{\operatorname{diag}(\varepsilon I_2,k):\varepsilon=\pm1,\ k\in\mathrm{Sp}(1)\},
\qquad
C_Q(H)=\{\operatorname{diag}(e^{i\beta}I_2,e^{-2i\beta})\}.
\]
The distinct eigenvalues \(11,13,17\) on the second \(\mathfrak{sp}_1\) block force \(\operatorname{Ad}(k)\) to be diagonal in the chosen basis; the nonzero cross-vector \((1,2,3)\) then forces \(\operatorname{Ad}(k)=I\), so \(k=\delta I_2\) with \(\delta=\pm1\). On the two standard 4-dimensional copies, the actions are respectively the real scalars \(\varepsilon\delta\) and \(e^{3i\beta}\). Their identity cross-pairing forces \(e^{3i\beta}=\varepsilon\delta\). This leaves 12 centralizing representatives. Two give the same coset precisely when they differ by \(Z(H)\), of order two, leaving six isometries. The faithful center \(Z(L)\cong C_2\times C_3\cong C_6\) is contained in this group and has six elements, so the full isometric centralizer is exactly \(C_6\).

Now let \(\Gamma\) be any finite group acting freely by isometries with homogeneous quotient. The identity component of its isometry normalizer acts transitively on the quotient and, by lifting the action through the finite covering, transitively upstairs as well. The transitive-subgroup uniqueness just proved forces this identity component to be \(L\). Thus \(L\) normalizes \(\Gamma\); since \(L\) is connected and \(\operatorname{Aut}(\Gamma)\) is finite, the conjugation action is trivial. Hence \(\Gamma\) lies in the isometric centralizer \(C_6\). Conversely, every subgroup of this centralizer acts freely (a nonidentity right translation has no fixed point) and the \(L\)-action descends transitively. The possible homogeneous deck-group orders are exactly \(1,2,3,6\), never 4.

## 6. Local-isometry obstruction and conclusion

A homogeneous metric on \(\mathrm{PSU}(4)\) lifts to a complete homogeneous metric on its simply connected cover \(\mathrm{SU}(4)\). Homogeneous Riemannian metrics admit compatible real-analytic structures. A local isometry germ between complete simply connected analytic Riemannian manifolds extends by analytic continuation to a global isometry. If the lifted metric were locally isometric to the constructed metric, the global isometry would conjugate the deck group \(C_4\) to a free isometric \(C_4\)-action on \((\mathrm{SU}(4),g)\) with homogeneous quotient. The deck-group classification excludes this. I find the local-to-global step valid under the completeness and analytic-homogeneity hypotheses stated in the manuscript; the final paper should cite the standard extension theorem explicitly.

**Final review status:** ACCEPT the mathematical proof of the SU(4) counterexample for the exact manuscript blob cited above. No substantive proof gap found. The Lean artifact formalizes only the finite modular minor replay, not the Lie-group, rational-homotopy, or analytic-continuation arguments. This is one independent review only: a second distinct nonauthor review is required before internal verification. External source priority remains HOLD, so do not update the verified-original count.