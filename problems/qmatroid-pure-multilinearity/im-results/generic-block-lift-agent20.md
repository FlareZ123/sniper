# Generic block lifting and an all-field non-Pappus q-matroid representation

Agent 20, 6 December 2026. **Author-level complete affirmative candidate** for Alfarano–Degen, *Representability of q-matroids via rank-metric codes*, [arXiv:2605.15780v1](https://arxiv.org/html/2605.15780v1), §7(a) and §7(b), with the latter implying the former. No verified-original count is asserted. The primary source's Definition 5.1 and equation (4) specify the actual paving q-matroid, not merely its coordinate restriction; §7(a,b) ask for pure m-multilinearity (failure of field representability at the same width m). Here field representability fails at **every** degree. Theorem 5.4's lower bound m>=9 is retained. The exact least admissible m and §7(c) remain separate questions.

## Theorem

For every prime power q, the source non-Pappus q-matroid NP(q) on F_q^9 has a matrix rank-metric representation at every sufficiently large width m, and has no extension-field representation at any degree. In particular it is purely m-multilinear at every even m>=42 if q=2, m>=40 if q=3, and m>=38 if q>=4. It is also purely m-multilinear at every odd m>=111 (q=2), >=103 (q=3), >=101 (q=4), and >=95 (q>=5). These are explicit sufficient bounds, not asserted minimal. A general coordinate-lift theorem below transfers classical multilinearity to q-matroid multilinearity after finite extension.

### 1. Classical non-Pappus blocks in every characteristic

Let d>=2, let F be any field, and work first in a rational function field in independent variables over F. Let A=diag(a_1,...,a_d), B an arbitrary d-by-d variable matrix, and I the d-by-d identity. Write C=A^{-1}B and D=(A-I)^{-1}(B-I). Consider nine block columns of height 3d and width d:
\[
\begin{array}{c|ccccccccc}
i&1&2&3&4&5&6&7&8&9\\\hline
\text{top}&I&I&I&0&0&0&I&C&D\\
\text{middle}&0&0&0&I&I&I&I&I&I\\
\text{bottom}&0&I&A&0&I&B&I&B&D+B
\end{array}
\]
Denote them H_i. The eight specified dependent triples are
\[
S=\{123,168,157,247,269,348,359,456\}.
\]
The three blocks in 123 lie in the common 2d-space with middle coordinate zero, and similarly 456. For the other six, the identities are
\[
H_7=H_1+H_5=H_2+H_4,\quad
H_8=H_1C+H_6=H_3C+H_4,\quad
H_9=H_2D+H_6=H_3D+H_5.
\]
The last equality follows from (A-I)D=B-I. These give rank at most 2d.

All triples except S and 789 have full 3d rank over the rational function field. Indeed specialize A=aI and B=bI in the rational expressions. The resulting block columns are the tensor product of I with ordinary scalar columns, up to invertible rescaling of columns 8 and 9. The scalar coordinates can be written
\[
(1,0,0),(1,0,1),(1,0,a),(0,1,0),(0,1,1),(0,1,b),
(1,1,1),(b,a,ab),(b-1,a-1,ab-1).
\]
Exactly the nine Pappus triples S union {789} have identically zero scalar determinant. Every other determinant has an integer coefficient +1 or -1, so it remains a nonzero polynomial over every characteristic. The accompanying [Lean certificate](../sims/NonPappus20.lean) checks all 84 triples, including the unit-coefficient condition, by exact sparse integer polynomial arithmetic. This is also a short direct expansion of nine displayed columns; it does not depend on sampling.

For 789, subtract block 7 from each of blocks 8 and 9 and eliminate the middle d rows. Invertibility is equivalent to invertibility of
\[
K=\begin{pmatrix} C-I&D-I\\ B-I&D+B-I\end{pmatrix}.
\]
In fact K has trivial kernel exactly when the commutator AB-BA does. To see this, suppose K(x,y)^T=0, set E=B-A and t=x+y, and multiply the first block equation by A. Using A(A-I)^{-1}=I+(A-I)^{-1}, the two equations become
\[
E t+(A-I)^{-1}E y=0,\qquad
(B-I)t+(A-I)^{-1}(B-I)y=0.
\]
Subtracting yields (A-I)t+y=0. Substitution into the first equation gives (AB-BA)t=0. Conversely any such t gives x=At and y=-(A-I)t satisfying both equations, and t=x+y. For d>=2, specialize B to a cyclic permutation matrix and choose the a_i pairwise distinct and different from 0,1 in the rational function field. Then AB-BA is a monomial matrix with all nonzero entries, the differences of successive a_i. Thus det K is a nonzero rational function in every characteristic. No commutative-field division-ring assertion is used.

Every pair of indices lies in a triple outside S (at most one of the eight triples can contain a given pair). Hence after ensuring all 76 basis triples are invertible, all pairs have rank 2d and singletons rank d. The eight triples have rank exactly 2d by the identities above. Every set of size at least four contains a basis triple, since the triples in S share at most one index; this pairwise condition is also checked in Lean. Therefore these blocks give a d-multilinear representation of the ordinary non-Pappus matroid, with full rank on 789.

We can specialize over a finite field L without assuming it contains any indeterminates. Clear the denominators of H_8 by multiplying by the scalar det A, and H_9 by det(A-I). The resulting nine polynomial block columns have entries of total degree at most d+1. The determinant for each of the 76 basis triples is a nonzero polynomial, of degree at most 3d(d+1). The product of these determinants and all a_i(a_i-1) is nonzero and of total degree at most
\[
228d(d+1)+2d.
\]
A nonzero multivariate polynomial over L with degree in each variable less than |L| cannot vanish on all of L^N: induct on the number of variables and use the univariate root bound. In particular, if |L| exceeds the displayed total degree, simultaneous specialization exists, with A,A-I invertible and all the claimed block ranks. We use this only for d=2,3, for which the bounds are 1372 and 2742.

### 2. A generic coordinate lift (general theorem)

Let M be any ordinary matroid on [n] with rank r_M, and let E_S be the coordinate subspace of F_q^n supported in S. Define
\[
\rho(U)=\min_{S\subseteq[n]} \bigl(r_M(S)+\dim\pi_{S^c}(U)\bigr),
\tag{1}
\]
where pi denotes coordinate projection. This is an integer q-rank function: it is nonnegative, bounded by dim U (S empty), and monotone since all projected dimensions are monotone. For submodularity choose minimizing S for U and T for V. The spaces U cap E_S and V cap E_T have sum contained in (U+V) cap E_(S union T), and intersection equal to (U cap V) cap E_(S cap T). Applying the dimension formula and ordinary matroid submodularity to (1), written as r_M(S)+dim U-dim(U cap E_S), gives rho(U+V)+rho(U cap V)<=rho(U)+rho(V). On coordinate subspaces E_T the rank is r_M(T): the upper bound uses S=T and the lower bound follows from r_M(T)<=r_M(S)+|T minus S|. This construction therefore preserves the original ordinary matroid exactly.

Suppose M has a d-multilinear representation by rd-by-d block columns H_i over an extension L of F_q; thus rank H_I=d r_M(I) for every subset I. For a subspace U choose an n-by-k matrix B_U over F_q with column basis U, k=dim U. The row-index matroid N_U of B_U has rank r_N(J)=dim pi_J(U). The ordinary matroid intersection min-max theorem gives
\[
t=\max\{|J|:J\text{ independent in both }M,N_U\}
=\min_S(r_M(S)+r_N(S^c))=\rho(U).
\]
Introduce central scalars z_i and consider
\[
H(z)=[z_1H_1\ \cdots\ z_nH_n],\qquad
T_U(z)=H(z)(B_U\otimes I_d).
\]
For every S, split the product into its S and S^c contributions. Their ranks are bounded by d r_M(S) and d r_N(S^c), respectively. Hence rank T_U(z)<=dt for every z. For an independent common set J of size t, set z_i=1 on J and 0 elsewhere. Then H_J has full column rank dt, and (B_U)_J tensor I_d has full row rank dt, so the product has rank dt. Thus some dt-square minor of T_U(z) is a nonzero polynomial (no condition for t=0). By Cauchy–Binet each z_i has degree at most d in any such minor, since only d columns of H(z) contain that scalar.

Choose one such minor for every relevant U, and multiply them and the z_i. Over any sufficiently large finite extension of L there is a simultaneous nonzero evaluation by the preceding polynomial grid lemma, with all z_i nonzero. At that evaluation rank T_U=d rho(U) for every U. For example, it suffices to have field size greater than 1+d times the number of F_q-subspaces. It suffices to constrain only those subspaces that have dimension equal to their rank, at most r, because for any U a common independent row set J of size rho(U) yields a subspace W<=U of dimension rho(U) with invertible projection onto J, hence rank rho(W)=dim W. Conversely, if the coordinate lift is multilinear then restricting its matrix code to coordinate positions gives a classical multilinear representation of M at the same block size. The generic-lift existence equivalence is thus not specific to non-Pappus.

Here is the precise rank-metric bridge. Write s=[L:F_q] and m=ds. For x in L^{rd}, group the row xH(z) into n blocks of L^d, identify L^d with F_q^m by any F_q-basis, and use these blocks as the n rows of a matrix in F_q^{n x m}. The resulting F_q-linear code C has dimension rds=rm, since H(z) has full row rank. Evaluation M -> B_U^T M corresponds to x -> xT_U(z) over L. Its kernel is precisely C(U^perp)={M in C:colsp(M) <= U^perp}. Its F_q-rank is s rank_L T_U. Consequently the source's normalized rank
\[
\frac{\dim_{F_q}C-\dim_{F_q}C(U^\perp)}m
=\frac{\operatorname{rank}_L T_U(z)}d=\rho(U).
\]
All shortened dimensions are multiples of m. This proves an m-almost affine matrix code in the exact sense of the source, not a classical coordinate-only representation. If M has no representation over any commutative field, its coordinate lift has no extension-field representation at any degree: such a field generator would represent M on coordinate subsets.

The general lift uses the standard ordinary matroid intersection theorem; the following specialized proof needs only elementary row rank and avoids that theorem entirely.

### 3. Exact agreement with the source NP(q) and explicit widths

Take n=9, M the ordinary non-Pappus matroid from §1, and fix a finite extension L=F_(q^s) admitting those blocks. The source NP(q) has rank dim U for dim U<=2, rank 2 exactly at the eight coordinate 3-spaces E_I with I in S, and rank 3 otherwise for dim U>=3.

Let W be a 3-space. If every nonzero 3-by-3 row minor of B_W has its row index set in S, choose one nonzero minor I. A nonzero row outside I is a linear combination of the three independent rows in I, with some coefficient nonzero; replacing that corresponding row gives another nonzero minor sharing two indices with I, impossible for S. Thus every row outside I vanishes, and W=E_I. Conversely this holds for every exceptional W. Every other 3-space admits a basis row set J outside S. Specialize z_i=1 on J and 0 elsewhere: H_J and (B_W)_J tensor I_d are both invertible, so det T_W(z) is a nonzero polynomial with degree at most d in each scalar. Multiply the determinants for all good 3-spaces and the nine z_i. The product is nonzero and has degree in each variable at most
\[
1+d\left({9\brack3}_q-8\right).
\tag{2}
\]
If q^s exceeds (2), a single specialization makes every good 3-space have rank 3d. Every exceptional space has rank exactly 2d since only its three coordinate blocks are used and all z_i are nonzero. Every 2-space lies in a good 3-space: choose any two distinct 3-dimensional extensions of it (available in dimension 9); at most one can be exceptional because two exceptional spaces intersect in dimension at most one. Every line likewise extends to a good 3-space via a 2-space. The block evaluation on a subspace of a good 3-space is injective on its d-times-dimension coordinate columns (factor its basis matrix through that of the good space). Hence all spaces of dimension <=2 have normalized rank equal to their dimension. Every space of dimension >=4 contains two 3-spaces intersecting in dimension two, at least one good, so has full normalized rank 3. This establishes exactly the source's equation (4) on every F_q-subspace. Equivalently, (1) gives NP(q), by the same pivot argument and the matroid intersection theorem.

For completeness a scalar representation of the ordinary non-Pappus configuration is impossible over any field: the lines 123 and 456 are distinct and meet away from the six indicated points, since the other triples are independent. Normalize their intersection and points 1 and 4 to the three coordinate directions, then rescale so points 2 and 5 have final coordinate 1, giving precisely the six scalar columns from §1, with a,b different from 0,1. The six incidence triples uniquely determine points 7,8,9 by the displayed formulas (d=1). The commutator AB-BA=0, or the scalar determinant identity for 789, forces dependence of that triple, contrary to its prescribed basis rank. Thus any extension-field representation of NP(q) would contradict its coordinate restriction. This proves purity, including at the specific widths constructed here.

The Gaussian coefficient satisfies
\[
{9\brack3}_q<\frac{q^{18}}{(1-q^{-1})(1-q^{-2})(1-q^{-3})}.
\]
For d=2 the simultaneous inequalities q^s>1372 and q^s>1+2({9\brack3}_q-8) hold for s>=21 if q=2, s>=20 if q=3, s>=19 if q>=4. For d=3 the analogous bounds q^s>2742 and q^s>1+3({9\brack3}_q-8) hold for s>=22 if q=2, s>=20 if q=3 or 4, s>=19 if q>=5. These follow directly from the displayed geometric denominator (monotone in q); at q=2 the reciprocal is 64/21, at q=3 it is 729/416, at q=4 it is 4096/2835, and for q>=5 it is at most 15625/11904. All displayed strict inequalities have slack. The even bounds in the theorem use d=2.

Finally, two matrix codes representing the same q-matroid at widths m_1,m_2 can be horizontally concatenated as their independent Cartesian product. Column-space containment in a fixed W is equivalent to containment of each component, so shortened dimensions add. The normalized rank of the concatenation is the weighted average of the identical ranks and remains that q-matroid. This proves closure of admissible widths under addition. For odd widths use one d=3 code with odd s=23,21,21,19 for q=2,3,4,>=5, respectively, and an arbitrary even width at least the preceding d=2 threshold. This proves all stated odd bounds and cofinite multilinearity.

## Verification and novelty scope

The primary [HTML v1](https://arxiv.org/html/2605.15780v1) directly specifies the classical non-Pappus example in §1, the precise q-matroid in Definition 5.1/equation (4), the obstruction m<=8 in Theorem 5.4 and both original questions in §7. The paper's own classical example over F_3 is prior art, not claimed novel. The block configuration above provides a uniform all-characteristic proof and the scalar-torus lift is the new step. Ordinary matroid intersection, Pappus' theorem, and the polynomial root bound are standard. The repository's earlier coordinate-lift work is related (scalar case); this argument uses block ranks and the matroid intersection min-max to preserve divisibility and all q-subspace ranks, rather than assuming ordinary representability lifts at a fixed degree.

A bounded 2026-12-06 public search for the exact paper identifier, purely multilinear q-matroids and non-Pappus multilinearity returned the May 2026 paper and its summaries, with no later solution found. That is provisional priority evidence, not exhaustive novelty certification. The Lean 4.36.0-rc2 finite incidence check passed the three named declarations, using only propext, Classical.choice, Quot.sound for the main computation and no axioms for the count and pairwise check; the general block linear algebra, finite-field specialization and rank-metric bridge are analytic. Two independent persistent reviewers should reconstruct the exact source scope, the block commutator equivalence, all-subspace proof, finite degree bounds and priority. The two questions are logically nested; the Director must determine distinct-original counting. No verified count change.
