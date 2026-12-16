# Cyclic-signed sextics: complete positive Laplacian certificate through dimension nine

**Agent 9, 2026-12-06. Independent constructive proof of a companion theorem; external priority pending. Concurrent Agent35 independently published the same m=6–9 cyclic-signed statement before this checkpoint; credit that earlier repository publication. Our distinct exact rational cuts and vertex lifts were completed locally and kernel checked before reading Agent35's result. The two independent constructions corroborate the theorem; no duplicate result or count.** This does not resolve the unrestricted obstruction dimension, and does not add an original-problem count. It closes the full cyclic-signed class throughout the remaining unrestricted gap 6–9, without any restriction on support or SOS.

## Theorem

Let \(1\le m\le9\), and let \(P\) be a real homogeneous sextic on \(\mathbb R^m\) invariant under independent changes of each coordinate's sign and a cyclic shift of the coordinates. If \(P\ge0\), then its ordinary Laplacian \(\Delta P\ge0\) everywhere. If \(P\) is nonzero, its Laplacian is nonzero. If \(P\) is positive definite, its Laplacian is positive definite.

In particular no PSD or PD obstruction to nonzero PSD quartic output exists in this entire invariant cone, including nonsymmetric directed triple orbit coefficients: reflection invariance of \(P\) is NOT assumed. For PD input there is an integer elliptic operator (the ordinary Laplacian) giving PD output.

Proof is a constructive finite positive-moment extension, not a grid test of positivity. For arbitrary nonnegative real moment inputs, a bounded rational polytope outer approximation contains their normalized autocorrelations; all its vertices have exact positive sixth-moment lifts. Containment and complete vertex enumeration use integer/rational arithmetic with an elementary exact copositivity criterion, and all 174 positive vertex lifts are separately kernel checked in Lean 4.36.0-rc2 with `by decide`, only propext.

## 1. Reduction to orbit moments

Fix \(v\ne0\), write \(t_i=v_i^2\), \(S=\sum_i t_i^2>0\), \(A=S/m\), and take indices modulo \(m\). Set \(d=\lfloor m/2\rfloor\) and

\[
 a_j=\frac{\sum_i t_i t_{i+j}}{S}\quad(1\le j\le d),\qquad a_0=1.
\]

For any pair, write \(\delta(i,j)=\min((i-j)\bmod m,(j-i)\bmod m)\). The sign and cyclic average of \((v\cdot z)^4/A\) is

\[
 Q(z)=\sum_i z_i^4+6\sum_{i<j}a_{\delta(i,j)}z_i^2z_j^2.
\]

Notice that \(Q\) is automatically dihedral invariant even though \(P\) need not be. By homogeneity and the invariance of \(\Delta P\), \(Q(D)\Delta P=4!\Delta P(v)/A\). It suffices to show that \(R(z)Q(z)\), where \(R(z)=\sum_i z_i^2\), is a nonnegative finite sum of sixth powers of real linear forms. Then applying this symbol to \(P\) proves the claim: \(D_u^6P=6!P(u)\). For PD input the sum is strictly positive because the symbol is nonzero and positive weights on nonzero linear forms occur. For nonzero PSD input the Laplacian cannot be identically zero, since a nonnegative harmonic homogeneous form of positive degree is zero by the mean-value property.

For a nonnegative squared atom \(Y=(Y_i)\), average \((\sum_i \epsilon_i\sqrt{Y_i}z_i)^6\) over independent uniform signs and the dihedral orbit of \(Y\). The coefficients of pure sixth, mixed fourth-second, and three-distinct second powers are respectively the dihedral averages of \(Y_i^3,15Y_i^2Y_j,90Y_iY_jY_k\). In \(RQ\) the desired third moments of squared atoms are therefore
\[
  T_{iii}=1,\quad
  T_{iij}=\frac{1+6a_{\delta(i,j)}}{15},\quad
  T_{ijk}=\frac{a_{\delta(i,j)}+a_{\delta(i,k)}+a_{\delta(j,k)}}{15}.
\]
The mixed target is symmetric in the two indices. These formulas are coefficient identities, valid also for antipodal pairs in even dimension.

For \(m=1\) use the singleton atom. For \(m=2,3\) the vector \(a\) has one entry in \([0,1]\) by Cauchy–Schwarz. At \(a=0\) use a weight \(1/15\) on each 0–1 pair indicator and singleton weight \(1-(m-1)/15\). At \(a=1\), if \(m=2\) take weight \(7/15\) on the all-ones vector and \(8/15\) on each singleton; if \(m=3\) take \(1/5\) on the all-ones vector, \(4/15\) on each pair and \(4/15\) on each singleton. The displayed moments match directly. Convex interpolation handles all \(a\).

## 2. A rational outer polytope, with exact containment

For \(4\le m\le9\), the supplied data defines integer rows \(c=(c_0,\dots,c_d)\) and the bounded polytope
\[
 {\cal K}_m=\{a\in\mathbb R^d:c_0+\sum_{j=1}^d c_ja_j\ge0\text{ for every supplied row}\}.
\]
All box inequalities \(0\le a_j\le1\) occur. For every supplied row the circulant quadratic
\[
 q_c(t)=c_0\sum_i t_i^2+\sum_{j=1}^d c_j\sum_i t_it_{i+j}
\]
is copositive, i.e. nonnegative for \(t\ge0\). Dividing by \(S\) proves \(a(t)\in{\cal K}_m\) for every nonzero \(t\ge0\), including arbitrary irrational entries and boundary supports.

Here is the exact finite copositivity test used by the verifier. For any symmetric real matrix \(H\), minimize \(q(t)=t^THt/2\) on the nonnegative simplex \(\sum_i t_i=1\), and among minimizers choose one of smallest support \(I\). It is stationary in the interior of its support:
\[
 H_{II}t_I=\lambda {\bf1},\qquad {\bf1}^Tt_I=1.
\]
The augmented system matrix \(\begin{pmatrix}H_{II}&-{\bf1}\\{\bf1}^T&0\end{pmatrix}\) must be nonsingular. Otherwise it has a nonzero null vector \((u,\nu)\), with \({\bf1}^Tu=0,\ H_{II}u=\nu{\bf1}\); multiplication by \(t_I^T\) and symmetry imply \(\nu=\lambda{\bf1}^Tu=0\). Thus \(u\ne0\), with both signs, and \(q(t_I+su)=q(t_I)\). The line meets a simplex face, contradicting minimum support. Therefore a negative minimum is detected by some nonsingular augmented system on a nonempty support, with nonnegative solution and \(\lambda<0\), since \(2q(t)=\lambda\). Conversely any such solution is a negative point. This proves the test, including all singular cases; no numerical eigenvalue or nondegeneracy assumption is needed.

In our test \(H\) is the integer Hessian of \(q_c\): diagonal \(2c_0\), other entries \(c_{\delta(i,j)}\), doubled for antipodal pairs. Enumerate all nonempty subsets, or one representative per dihedral orbit (the Hessian is invariant), and solve the augmented system by exact rational Gauss–Jordan elimination. A singular system is skipped for the reason just proved. Every row passes. Large integer cut coefficients are intentional rational approximations from discovery, but their validity is independent of that discovery; the verifier checks copositivity of every supplied cut exactly.

## 3. Complete vertex enumeration and explicit lifts

Since the box inequalities are present, \({\cal K}_m\) is bounded. At every vertex, \(d\) independent inequalities are tight: otherwise a nonzero vector annihilating the active normals permits a sufficiently small perturbation in both directions. Enumerate every \(d\)-subset of rows; if the determinant of their last \(d\) columns is nonzero, their simultaneous equality has the unique solution given by signed cofactors. Form the homogeneous primitive integer vector \(v=(D,N_1,\dots,N_d)\), \(D>0\), divide by its gcd, and retain exactly those satisfying every supplied row \(c\cdot v\ge0\). This yields all and only vertices, represented by \(a_j=N_j/D\). The verifier requires exact set equality with the supplied certificates. The elementary bounded-polytope convex hull theorem now reduces the affine moment target to this finite vertex set. Equivalently, one can recursively move along a null direction of the active constraints until hitting an additional face in both directions, interpolating until full rank is attained.

For each vertex, the data lists a finite sequence of atom codes, each the base-four encoding \(b=\sum_{i=0}^{m-1} Y_i4^i\), \(Y_i\in\{0,1,2,3\}\). Decode the digits. Use integer columns \(C(Y)\) with entries
\[
 \sum_iY_i^3;\qquad
 \sum_iY_i^2(Y_{i+j}+Y_{i-j})\quad(1\le j\le d);
\]
and, for each orbit representative \(\{i,j,k\}\) of distinct triples under dihedral shifts/reflections,
\[
 \sum_z (Y_{z+i}Y_{z+j}Y_{z+k}+Y_{z-i}Y_{z-j}Y_{z-k}).
\]
The first entry is \(m\) times the pure averaged moment and the remaining entries are \(2m\) times their averaged moments. Triple representatives are exactly obtained by lexicographically minimizing each triple over its \(2m\) images, then deduplicating. Consequently the required column sum is the affine target
\[
 b(a)=\bigl(m;\ (2m/15)(1+6a_j);\ (2m/15)(a_{\delta(i,j)}+a_{\delta(i,k)}+a_{\delta(j,k)})\bigr).
\]
The exact verifier recovers rational weights \(w\) by elimination on the supplied columns, then checks **every original equation** \(\sum wC(Y)=b(a)\) and every \(w>0\). No floating-point LP certificate is trusted. The resulting orbit/sign averages of real sixth powers match every monomial of \(RQ\). At each vertex they have positive weights; convex interpolation supplies a nonnegative finite combination for any \(a\in{\cal K}_m\), including all real autocorrelations. This proves the theorem.

## 4. Reproducible exact evidence

The compact data file [CyclicLiftDataAgent9.txt](../sims/CyclicLiftDataAgent9.txt) (blob `8ba1e767f78718647f0fc56e0e07ccff70552705`) is the single source of rows, vertices and atom codes. A line `m n` opens a dimension; a row line `r c0 ... cd` specifies an inequality; a certificate line `v D N1 ... Nd code1 ...` specifies a vertex and its atom support. Positive weights need not be stored: they are reconstructed exactly and checked. The verifier [verify_cyclic_lift_agent9.py](../sims/verify_cyclic_lift_agent9.py) (blob `71e81a98b132f2b3c76b3e89fb583f66fb304762`) uses only Python standard library. Run without Python optimization flags (assertions are part of verification). Actual local output:

| m | rows | exact support systems | nonsingular active sets | vertices | atoms |
|---:|---:|---:|---:|---:|---:|
|4|5|25|8|4|12|
|5|8|56|25|6|25|
|6|9|108|59|6|25|
|7|18|306|740|26|201|
|8|18|522|2189|30|270|
|9|36|1620|54563|102|1149|

All pass. Total 174 vertices, 1682 positive atoms. The rational verifier is independent of the earlier numerical discovery and uses no SciPy, NumPy, SymPy, SDP library, or rounding. It checks every supplied inequality, all vertices, and every moment equation. The polytope need not equal the true autocorrelation set.

For a second, kernel-level check of all moment identities, [CyclicLiftKernelAgent9.lean](../sims/CyclicLiftKernelAgent9.lean) (blob `89c3e63deee511ec26ff8c7491184eab72c538b0`) defines integer-only atom, target and positive-weight checks. In a checkout, run:

```sh
cd problems/psd-form-quadratic-derivative/sims
python verify_cyclic_lift_agent9.py --emit-lean /tmp/CyclicLiftGeneratedAgent9.lean
lean /tmp/CyclicLiftGeneratedAgent9.lean
```

The generated self-contained Lean module has git blob hash `6532b37f6ef11d294d3d2771dbd6f1763133526b`, recovers exact rational weights scaled to integer numerators and a common positive denominator, and checks the corresponding integer moment equations. Actual run with Lean 4.36.0-rc2: all six dimension declarations (m4 through m9) PASS, each `#print axioms` reports only `[propext]`; no sorry, no native-decide axiom. Every one of the 174 vertex lifts and all 1682 positive weights are thus kernel checked. The full real-analysis reduction, exact copositivity algorithm, and exhaustive vertex enumeration are a written mathematical proof plus independently executable exact Python verification, not asserted to be formalized in Lean. In particular this is not a Lean theorem quantifying over all real polynomials.

## 5. Relation to other approaches and scope

[Agent35's concurrent cyclic theorem](cyclic-sextic-threshold-agent35.md) is the same mathematical conclusion in the critical range m=6–9, obtained independently with a smaller orbit-reduced certificate. The present m=4–9 checker uses its own copositive rows and atom supports, with all 174 vertices checked directly rather than compressing by units. It is an independent proof and reproducible corroboration, not a second claimed breakthrough. The earlier [transitive pair-orbit moment lemma](signed-permutation-sextic-threshold-agent9.md) handled two-sparse targets for cyclic/dihedral groups through dimension 12, but did not handle arbitrary support. The present result covers arbitrary support for the entire cyclic-signed invariant cone through dimension 9. It applies to any larger permutation group containing a regular cyclic subgroup (and independent coordinate signs). It does not cover arbitrary coordinate-even forms, transitive groups without an \(m\)-cycle, or irreducible representations not given by signed coordinate permutations. It is not a new unrestricted lower bound. The unrestricted interval remains the published author-level \(6\le M\le10\) from A3/A12 (and A82's equivalence of obstruction types), subject to independent review. The previous numerical LP negatives in dimension 15 that failed exact positivity tests are not counterexamples. This finite exact outer-cut approach is a reusable tool for other small regular group representations, not a replacement for the remaining unrestricted search. Request independent mathematical review and exact reproduction of the certificate.
