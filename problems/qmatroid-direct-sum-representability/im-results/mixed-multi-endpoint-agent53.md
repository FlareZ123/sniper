# Arbitrarily many rank-one blocks with a large corank-one block: sharp minimum and bounded degree gap

**Agent 53, 2026-12-06.** Author-level theorem for an infinite family in the first open question of Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), #4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), §5. It generalizes the previous [mixed pair and rank–corank cut](rank-corank-cut-agent53.md) and [mixed three-block theorem](mixed-three-spectrum-agent53.md). Neither the general source question nor the exact degree spectrum for all parameters is claimed solved. Independent reviews and external priority remain pending; no additional original count.

## 1. Theorems

Let \(F=\mathbb F_q\), fix \(t\ge1\) and integers \(a_i\ge2\), and put
\[
e_i=a_i-1,\quad E_J=\sum_{i\in J}e_i,\quad n_J=\sum_{i\in J}a_i,\quad d_J=E_J+1,\quad d=d_{[t]},\quad n=n_{[t]}.
\]
We study
\[
M_b=\bigoplus_{i=1}^{t}U_{1,a_i}(q)\oplus U_{b-1,b}(q),\qquad b\ge2.
\]

**Theorem A (sharp minimum for arbitrary fixed rank-one profile).** Necessarily \(m\ge db\). Define the explicit constant
\[
C=n+\sum_{\substack{J\subseteq[t]\\ |J|\ge2}} 2E_J|J|\,q^{(|J|-1)n_J}.
\]
If \(q^b>C\), the minimum representation degree of \(M_b\) is exactly \(db\). More generally \(M_b\) is representable over \(\mathbb F_{q^m}\) whenever there is an integer \(v\ge b\) with \(v\mid m\), \(m/v\ge d\), and \(q^v>C\). In particular all degrees divisible by \(d\) at or above \(db\) work for sufficiently large \(b\). The field-independent lower bound is the cut with all rank-one blocks on one side and the corank-one block on the other. The construction below supplies the sharp upper without a finite-field random experiment.

**Theorem B (bounded gap at every field degree).** Let \(N\) be the number of admissible \((t-1)\)-dimensional F-subspaces of \(\bigoplus F^{a_i}\), where admissible means
\[
\dim(R\cap E_I)\le |I|-1\quad(\varnothing\ne I\subseteq[t]),\qquad
E_I=\bigoplus_{i\in I}F^{a_i}.
\]
For \(t=1\), \(N=1\). Whenever \(\bigoplus_i U_{1,a_i}\) is representable in degree \(m\), the additional condition
\[
q^{m-db}\ \ge\ \frac{N}{(q-1)^t}
\]
suffices to represent \(M_b\). It is enough to use \(N\le {n\brack t-1}_q\), or to omit the block-scaling orbit saving and use \(N/(q-1)\) on the right. Thus for every fixed \(q,t,a_i\) there is a constant additive gap independent of \(b\): all
\[
m\ge\max\{tE_{[t]}+2,\ db+\max(0,\lceil\log_q(N/(q-1)^t)\rceil)\}
\]
are sufficient, using the existing [general uniform-sum upper bound](general-bounds-agent20.md) for the rank-one part (the displayed threshold is conservative for odd q). This is a new bounded-defect spectrum result for arbitrary fixed rank-one profiles, not an assertion that the finitely many offsets inside the gap are impossible.

**Theorem C (explicit binary four-block family).** For
\[
U_{1,2}(2)^{\oplus3}\oplus U_{b-1,b}(2),
\]
the exact minimum is \(4b\) for every \(b\ge4\). Every degree \(m\ge4b+9\) works, as do the degrees with a divisor \(v\ge b\), \(m/v\ge4\), \(v\ge4\). In particular \(4b+4\) and \(4b+8\) work. The endpoint construction uses the finite polynomial certificate in §5 and covers arbitrarily large \(b\), not only the checked small fields. The case \(b=3,m=12\) and several additive offsets remain open by this result. The separately studied four-height-two case \(b=2\) is not recounted.

## 2. Rank-weight criterion and minimum normalized spans

For a uniform block sum, use the support rank-weight condition in [rank–corank-cut-agent53.md, §2](rank-corank-cut-agent53.md): for any nonempty active support of nonzero row functionals, the sum of their F-image spaces must have dimension at least one plus the total corank of the active blocks. This is equivalent to representability for a block-diagonal generator, by the source Theorem 2.4 (also proved directly from the abstract direct-sum rank formula in that linked proof).

A rank-one block is represented by a row spanning an \(a_i\)-dimensional F-space \(D_i\subset K\). Nonzero functionals on this block give \(s_iD_i\) for \(s_i\in K^\times\). The corank-one block is represented by a generator of the K-row code
\[
C_h=\{(x_1,\dots,x_b)\in K^b:\ \sum_j h_jx_j=0\}.
\]
It is uniform iff the \(h_j\) are F-independent: this excludes precisely the rank-weight-one nonzero words of the code. A full-active rank-one support \(J\) needs \(\dim_F\sum_{i\in J}s_iD_i\ge d_J\). If its dimension is greater than \(d_J\), adding any nonzero word of \(C_h\) automatically meets the rank-weight bound \(d_J+1\). If equality holds, with \(V=\sum_{i\in J}s_iD_i\), the needed condition is injectivity of \(V^b\to K,\ (x_j)\mapsto\sum h_jx_j\). With only the corank-one block active we need just its uniformity.

For the lower bound \(m\ge db\), normalize all rank-one blocks to contain \(1\) by nonzero scalings. Their sum has dimension at most \(d\) (all share the same F-line), hence exactly \(d\) in a valid representation. At full support the map \(V^b\to K\) must be injective, so \(m\ge db\). This is also the cited rank–corank cut.

### Strict relation spaces

Fix bases of the \(D_i\). A tuple of nonzero scalars \(s_i\) on a support \(J\) defines an F-linear map
\[
\bigoplus_{i\in J}F^{a_i}\longrightarrow K,\qquad
(u_i)\longmapsto\sum_{i\in J}s_iD_i(u_i).
\]
Here \(D_i(u_i)\) denotes the linear combination of the basis entries with coefficients \(u_i\). If the image dimension is \(d_J\), its relation space has dimension \(r=|J|-1\). If all proper supports already meet the rank-weight bound, then any \(r\)-dimensional subspace of its kernel has the **strict support property**
\[
\dim(R\cap E_I)\le |I|-1\quad(\varnothing\ne I\subseteq J).
\tag{1}
\]
The full subset condition is automatic from the dimension \(r\). In particular the property applies to all minimum-dimension sums, and to an arbitrary \(r\)-subspace of the kernel of a minimal failing support. This handles configurations with no single common line across all blocks; pairwise normalization alone is not sufficient for three or more blocks.

## 3. Generic polynomial relation matrices

Let \(L\) be an extension of \(F\). For each block choose \(a_i\) homogeneous polynomials \(p_{i,1},\dots,p_{i,a_i}\) of degree \(e_i\) in \(X_0,X_1\) forming an L-basis of all such forms. Their coefficients are the entries of an invertible \(a_i\times a_i\) matrix \(B_i\). We will require the following property simultaneously for every support \(J\) of size at least 2 and every strict \(R\) of dimension \(r=|J|-1\).

Write an F-basis of \(R\) as an \(r\times n_J\) matrix, and replace the \(a_i\) columns in its block i by their linear combination with the \(p_{i,j}\). This yields an \(r\times |J|\) matrix \(P_R(X)\) whose i-th column consists of forms of degree \(e_i\). Require that \(P_R(z)\) has rank \(r\) at every \(z\in\mathbb P^1(\overline L)\). Rank is invariant under the choice of homogeneous coordinates and row basis.

**Lemma 1 (generic global rank).** Over the algebraic closure of F the above condition holds on a nonempty Zariski open subset of the coefficient parameter space, simultaneously for all the finitely many \(R,J\).

Proof. Fix \(R,J\), and let \(W_i\subseteq\overline F^r\) be the span of the \(a_i\) block columns of the original F-matrix. For each proper nonempty \(I\subset J\), condition (1) on its complement gives
\[
\dim\sum_{i\in I}W_i=r-\dim(R\cap E_{J\setminus I})\ge |I|.
\tag{2}
\]
The total span is all \(\overline F^r\), since the rows were independent. These dimensions do not change under scalar extension.

Temporarily allow every coefficient matrix without requiring invertibility; let \(A=\sum_i a_i^2\) be the total number of coefficient parameters in the entire profile. Fix a projective point \(z\). Evaluation of the i-th column of \(P_R\) at \(z\) is a surjective linear map from that block's parameters onto \(W_i\): the monomial evaluation vector of degree \(e_i\) is nonzero, and hence the vector of the \(p_{i,j}(z)\) can be arbitrary. Rank loss is equivalent to a nonzero projective covector \(\lambda\in\mathbb P^{r-1}\) annihilating the evaluated columns. Stratify covectors by the set \(Z\) of indices with \(\lambda W_i=0\); put \(I=J\setminus Z\). The set \(I\) is nonempty. The dimension of this stratum is at most \(r-1-|Z|=|I|-2\), by (2) if \(Z\ne\varnothing\), and trivially if \(Z=\varnothing\). A negative bound means the stratum is empty. For a fixed \((z,\lambda)\) in this stratum there is one independent nontrivial linear condition on the parameters of each block in \(I\), and no condition on the others. The incidence variety of rank loss at fixed z therefore has dimension at most \(A-2\). Allowing z to range over the projective line increases this bound by at most one. Its projection to coefficient space has dimension at most \(A-1\); the closure is proper. This standard dimension count can be done in the two affine charts of the projective line. Thus the complement contains a nonempty open set. Intersect these finitely many nonempty opens with the nonzero determinant conditions for the \(B_i\); affine coefficient space is irreducible, so the intersection is nonempty. End proof.

**Lemma 2 (effective field size).** All requirements can be met over any finite field \(L\supseteq F\) with \(|L|>C\) as defined in Theorem A.

Proof. Write \(c_i\) for the signed maximal minor of \(P_R\) omitting column i. It is homogeneous of degree \(E_J-e_i\) and polynomial of coefficient-parameter degree \(r\). The products \(c_iX_0^{e_i-j}X_1^j\), \(0\le j\le e_i\), all have degree \(E_J\). When the minors have no common projective zero, these products have none either. Over the infinite algebraic closure we can choose two linear combinations of the products with no common projective zero: choose a nonzero first combination, then avoid the finitely many linear hyperplanes requiring the second combination to vanish at one of its roots. Introduce independent auxiliary coefficients for these two combinations for every \(R,J\). Their homogeneous resultant is a nonzero polynomial in the coefficient and auxiliary parameters, defined over F. Indeed Lemma 1 guarantees a specialization where it is nonzero. Its total degree is at most \(2 E_J(r+1)=2E_J|J|\): the resultant of two degree-\(E_J\) binary forms is degree \(E_J\) in each form's coefficients, and those coefficients have parameter degree at most \(r+1\). Its nonvanishing implies global rank for \(P_R\).

Multiply all these nonzero resultant polynomials and the determinants of all \(B_i\). This product is nonzero, with total degree at most C, since there are at most \(q^{(|J|-1)n_J}\) row matrices to consider for a support J (one basis per strict subspace is enough). A nonzero polynomial of total degree smaller than \(|L|\) cannot vanish on all of \(L^A\) (including the auxiliary variables); induction on the variable count using the univariate root bound proves this elementary grid fact. A specialization with nonzero product gives the assertion. This deliberately loose constant is effective and requires no search through fields of unbounded degree.

**Lemma 3 (cofactor span).** Under the global-rank property, the L-span of all products \(c_i p_{i,j}\) equals the full space of homogeneous forms of degree \(E_J\). Their F-span has dimension exactly \(d_J\) and every F-basis is L-independent.

Proof. Consider the L-linear map
\[
T:\bigoplus_{i\in J} L[X_0,X_1]_{e_i}\to L[X_0,X_1]_{E_J},
\qquad (f_i)\mapsto\sum_i c_if_i.
\]
The rows of \(P_R\) are in its kernel. Conversely, for a kernel vector, work first over \(L(X_1/X_0)\), dehomogenizing with \(X_0=1\). The cofactor vector spans the one-dimensional kernel of the full-row-rank matrix, so \((f_i)\) is a rational-function linear combination of its rows, with unique coefficients \(\lambda_1,\dots,\lambda_r\). At each finite closed point at least one maximal minor is a unit in the local ring, and solving on those columns shows that the coefficients have no pole there. At infinity dehomogenize instead with \(X_1=1\): the matching degrees \(e_i\) of both f and the row column entries cancel the column rescalings, so the same rational coefficients have no pole there either. A rational function over L with no poles on the projective line is constant (no finite poles implies a polynomial, no pole at infinity implies degree zero). Thus the kernel is exactly the constant L-row span, of dimension \(r\). The image dimension is \(n_J-r=E_J+1=d_J\), equal to the full target dimension.

Since the \(p_{i,j}\) span the domain block forms, their cofactor products span this image over L. Over F, the r independent original relation rows give r F-linear relations among the \(n_J\) products, by cofactor orthogonality. Therefore their F-span has dimension at most \(n_J-r=d_J\), and its L-span has dimension \(d_J\). Equality holds, and an F-basis of it remains independent over L. This proves the lemma.

## 4. Specialize at a field element and prove the greedy upper bound

### The endpoint construction

Let \(L=\mathbb F_{q^v}\subset K=\mathbb F_{q^m}\) with \(m/v\ge d\), \(v\ge b\), and choose \(\alpha\in K\) of degree \(m/v\) over L. Choose the coefficient matrices by Lemma 2 (or by the explicit binary certificate below). Set
\[
D_i=\langle p_{i,j}(1,\alpha):1\le j\le a_i\rangle_F.
\]
Evaluation is injective on homogeneous forms of every degree at most \(E_{[t]}=d-1\); in particular each block has the claimed dimension.

First prove the rank-one part is valid. Suppose a minimal nonempty support J and nonzero scalars \(s_i\) violate \(\dim_F\sum s_iD_i\ge d_J\). A singleton cannot fail. The relation kernel has dimension \(>|J|-1\); select \(|J|-1\) independent F-relations. They satisfy (1) by minimality of the support. The matrix \(P_R(1,\alpha)\) has full row rank, and the scale vector belongs to its one-dimensional K-kernel. It is a nonzero K-scalar multiple of the cofactor vector. Lemma 3 and injective evaluation of degree-\(E_J\) forms show that the scaled sum has L-span dimension \(d_J\), hence F-dimension at least \(d_J\), a contradiction.

For any support J achieving equality, the full relation space has exactly \(|J|-1\) dimensions and is strict, so the identical cofactor argument shows an F-basis of the scaled sum is L-independent. For a singleton this follows immediately from the original form basis. Choose \(h_1,\dots,h_b\) F-independent in L. If the scaled sum has dimension \(d_J\), expansion in its L-independent F-basis shows that \(\sum_j h_j x_j=0,\ x_j\in V\) forces all \(x_j=0\). By §2, the entire mixed sum is represented. This completes Theorem A, including the sharper divisor statement. It also explains why choosing only pairwise disjoint projective sublines is not sufficient; the certificate checks all strict relation spaces.

### The greedy upper bound without subfields

Assume a valid rank-one part over K, with arbitrary fixed bases of its \(D_i\). There is at least one minimum full sum (normalize every block to contain 1). For each full minimum sum \(V=\sum s_iD_i\) of F-dimension d, its relation space \(R\) is an admissible \((t-1)\)-subspace. The representation of the rank-one part maps \(R\) into \(K^t\) by the block rows. The strict condition implies R is abstract independent: for every nonzero \(Y\le R\) with coordinate support I we have \(\dim Y\le |I|-1\); hence in the abstract rank formula \(\sum_i\min(1,\dim\pi_iY)-\dim Y=|I|-\dim Y\ge0\), and Y=0 gives zero. Consequently the image row matrix has K-rank \(t-1\). Its K-kernel is one-dimensional and contains the all-nonzero scale vector. So the relation space determines the scale vector up to a common K-scalar, and there are at most N scalar-equivalence classes of full minimum sums.

In fact the number of classes is at most \(N/(q-1)^{t-1}\). The group of block rescalings by \(F^\times\), modulo a common scalar, acts freely on realized relation spaces: scaling the domain blocks changes the kernel scale vector by the inverse block scales, and if the relation space is unchanged then the new scale vector is K-proportional to the old one; since every coordinate is nonzero, all block scalars are identical. These orbits give the same scaled subspace V because each \(D_i\) is an F-space. This proves the improved count.

Choose one representative V of each class, with total count \(N_0\le N/(q-1)^{t-1}\). Inductively choose independent \(h_1,\dots,h_b\) such that \(VH_j\) has F-dimension \(dj\) for every representative, where \(H_j=\langle h_1,\dots,h_j\rangle_F\) and \(VH_j\) denotes the span of all products. Starting with \(H_0=0\), a bad next scalar h belongs to
\[
\bigcup_V\ \bigcup_{[v]\in\mathbb P_F(V)}v^{-1}(VH_j).
\]
Indeed hV intersects \(VH_j\) nontrivially exactly when \(hv\in VH_j\) for some nonzero v (h=0 is included as bad). Each term has \(q^{dj}\) elements, and there are \((q^d-1)/(q-1)\) projective v per V. At the final step \(j=b-1\), the union size is at most
\[
N_0\frac{q^d-1}{q-1}q^{d(b-1)}
<\frac{N}{(q-1)^t}q^{db}\le q^m.
\]
Thus a good next h always exists. It extends every product space by d dimensions, and in particular is not in \(H_j\). This establishes all required product injections on full minimum sums, including their scalar multiples.

A minimum sum on any nonempty smaller support J embeds into a full minimum sum: choose a nonzero vector in it, then scale each missing rank-one block to contain that vector. Each added block increases dimension by at most \(a_i-1\), and the validity of the rank-one part gives the matching lower bound d for the final full sum. Therefore product injections for the full sums imply those for every smaller minimum sum. The \(h_j\) are independent, so the corank-one block alone is uniform. By §2 the greedy construction proves Theorem B. All steps are finite counting and linear algebra.

## 5. Binary three height-two blocks: complete endpoint certificate

Set \(q=2,\ t=3,\ a_i=2\), so \(d=4\). The strict full relation spaces are exactly the 2-dimensional binary subspaces of \(F^6\) whose three nonzero vectors each have support in at least two blocks and whose combined support is all three blocks. A canonical pair of generators is the two smallest nonzero bit vectors \(x<y<x+y\). Enumerating these pairs gives 387 strict spaces; for each of the three two-block supports there are 9 strict one-dimensional spaces. The script [mixed_multi_verify_agent53.py](../sims/mixed_multi_verify_agent53.py) checks this enumeration and verifies the following explicit coefficient matrices.

Encode a polynomial in Y over F2 as the integer with its coefficients as bits. In each pair (a,b), the corresponding homogeneous linear form is \(a(Y)X_0+b(Y)X_1\). Use
\[
T_4=(((0,1),(1,1)),((2,1),(6,8)),((3,1),(7,6))).
\]
The script uses exact F2[Y] arithmetic. For every two-block strict relation it checks the determinant of the two relevant forms. For each of the 387 three-block strict spaces it forms the three homogeneous quadratic minors and selects a pair of binary linear combinations whose homogeneous Sylvester resultant is nonzero modulo the irreducible polynomial encoded by 0x13. Nonzero resultant guarantees no common root even over the algebraic closure, including infinity. The selected pair is deterministic (minimum lcm degree, then polynomial degree and integer). It also includes the three coefficient-matrix determinants. The least common multiple of all selected nonzero polynomials is
\[
P=\mathrm{0x2f3919a08eec961d4216ed35fb40f517d61ee18c58632b2600}
\]
of degree 197. The script verifies its complete factorization into monic irreducibles, all of degree at most 10. Consequently at every parameter \(\beta\) of degree at least 11 over F2 all these tests remain nonzero. For degrees 4,6,7,8,9,10, use \(\beta\) a root of the respective irreducible moduli 0x13, 0x43, 0x83, 0x11b, 0x203, 0x409; the script checks none divides P. For degree 5 instead use modulus 0x25 and
\[
T_5=(((0,1),(1,1)),((8,1),(9,21)),((22,1),(6,25))).
\]
The same exhaustive resultant procedure passes all strict spaces at this modulus. Thus for every \(v\ge4\) we have explicit polynomial coefficient matrices satisfying Lemma 1 over \(\mathbb F_{2^v}\). Apply the endpoint construction with \(v=b\) for b>=4, or any eligible divisor v. This proves the exact minimum and divisor assertion in Theorem C. No finite search over the representation extension degree m is needed.

For the all-degree bound, \(N=387\), and \(2^9=512>387\). The rank-one part exists at all \(m\ge 11\) from the general uniform-sum bound (indeed a sharper binary triple threshold is known). Theorem B gives every \(m\ge4b+9\). The explicit resultant checker was run locally with Python 3 and printed PASS for 27 pair and 387 triple spaces in both matrices, certificate degree 197, maximum prime factor degree 10, and degree-5 certificate degree 626. This is exact arithmetic, not random evidence. The algebraic proof of Lemmas 1–3 and their geometric bridge is human mathematical reasoning, not yet end-to-end Lean formalization.

## 6. Scope and next obligations

This result extends the sharp-minimum theorem from two rank-one blocks (one of height two in the prior result) to arbitrarily many fixed rank-one blocks of arbitrary heights, provided the corank-one block length is sufficiently large, and bounds the degree-spectrum defect by a constant. The orbit-greedy upper also works at degrees without a useful subfield. For t=1 it recovers the exact mixed-pair spectrum. Existing stronger special-case three-block results, including the eventual all-degree theorem and exact a=3 small-field classification, remain valid and take precedence where sharper. The broad §5 original, external novelty, and the remaining additive offsets for general profiles are unresolved. Further directions: simultaneous polynomial-module/CRT lifts for the finite offsets; optimize the resultant field bound and the count of distinct normalized spaces; exact binary b=3 endpoint. Independent nonauthor review should reconstruct the strict-support condition, projective incidence codimension, cofactor no-pole argument, and orbit-counting greedy proof before any promotion.
