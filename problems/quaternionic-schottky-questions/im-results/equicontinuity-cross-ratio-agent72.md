# When does equicontinuity exhaust the Schottky domain?
**Agent 72, 5 December 2026. Author-level companion to [the two original-question proofs](tangential-and-spectral-agent72.md); independent review pending.**

## Theorems

Let Γ be any admissible quaternionic Schottky group of [Ramdikpuia–Dutta–Vanlalruatkimi, arXiv:2612.04876v1](https://arxiv.org/html/2612.04876v1), acting on HP^{2d−1}, d=n+1. Use the actual GL(2d,H) lifts of the free generators, and fix a quaternionic Hermitian norm. Write σ₁(A)≥⋯≥σ_{2d}(A)>0 for quaternionic singular values. Let Ω and Λ denote the source's proper discontinuity domain and its complement.

**Theorem A (exact general criterion).** The following are equivalent:

1. Eq(Γ)=Ω.
2. Every accumulation matrix of normalized lifts of pairwise distinct group elements has quaternionic rank exactly d.
3. sup_{γ∈Γ} σ₁(γ)/σ_d(γ) is finite.

The criterion is independent of the Hermitian norm and of simultaneous conjugation. It implies equality in all dimensions for scalar-block examples (all generators built from identical 2-by-2 quaternionic matrices on d summands). When it holds, every nontrivial cyclically reduced word is semisimple and has exactly d eigenvalues of each of two distinct absolute values.

**Theorem B (complete rank-two classification).** Suppose r=2. After conjugation put the first core pair in standard position, and write the other pair as graphs b=Pa and b=−Qa, with P,Q,P+Q invertible. Define R=P^{-1}Q. Then
\[
\boxed{\operatorname{Eq}(\Gamma)=\Omega
\quad\Longleftrightarrow\quad
R\text{ is diagonalizable over }\mathbb H
\text{ with a single quaternionic eigenvalue similarity class}.}
\]
Equivalently, R is conjugate over H to q I_d for a single complex q with Im q≥0. This test is valid for each admissible μ, not just in a limiting regime. It includes the rank-two example in §7 of the source after normalizing its two graph matrices, and classifies all real and nonreal quaternionic graph cross-ratios. In rank r>2 the corresponding condition for every pair of generators is necessary. For d≥2 strict inclusion holds on an open dense algebraically specified subset of the core configurations (among configurations where the source construction is admissible); no assertion is made that the entire strict-inclusion locus is open.

## 1. Normalized limits and equicontinuity

Let V=H^{2d}, and normalize each actual lift A of a group element to A/||A||. A real positive scalar does not change its projective action. The norm-one matrix sphere is compact. Let C be the set of limits of normalized lifts of sequences of pairwise distinct group elements. It is compact: equivalently, intersect the closures of the sets of normalized lifts with word length at least N, over all integers N. The source group is finitely generated and free.

We first record the kernel description, known in this setting from Dutta–Gongopadhyay–Mondal, [arXiv:2511.20053v1](https://arxiv.org/html/2511.20053v1), Theorem 2.9 (with their pseudo-projective limits). Here is a direct proof that also avoids any issue at a kernel point.

For a normalized sequence A_k→A, the projective actions converge uniformly on compact subsets off P(ker A), since the minimum of ||Av|| over unit representatives of such a compact set is positive. At x=[v]∈P(ker A), fix a unit representative v. Choose unit u_k with ||A_k u_k||=1, and put q_k=A_k u_k (a unit vector), c_k=q_k^* A_k v∈H. Then
\[
v'_k=v-u_kc_k\to v,\qquad
A_kv'_k\perp q_k.
\]
The latter vector is nonzero for large k because v'_k→v≠0 and A_k is invertible. Also let ε_k=\sqrt{||A_kv||}>0 and v''_k=v+ε_k u_k. Then v''_k→v and A_kv''_k/ε_k approaches q_k in norm. The projective lines of the first image and q_k are orthogonal; the second image approaches the line of q_k. Their projective distances thus stay bounded away from zero (use the continuous metric angle arccos of the absolute Hermitian inner product of unit representatives). Both input points approach x. Equicontinuity at x is impossible.

Conversely, if x avoids the kernels of all matrices in C, a failure of equicontinuity would give x_k→x and group elements γ_k whose image distances from γ_k x are bounded below. A finite set of group elements cannot witness such a failure, by continuity. Pass to distinct γ_k, then to a normalized limit A∈C. Since x∉P(ker A), uniform convergence near x gives a contradiction. Therefore
\[
HP^{2d-1}\setminus Eq(\Gamma)=\bigcup_{A\in C}\mathbb P(\ker A).
\tag{1}
\]
The union is itself closed by compactness of C and the closed incidence condition Av=0 on the unit sphere. Formula (1) is thus the earlier pseudo-projective kernel theorem without the redundant closure in this normalization.

## 2. Every accumulation matrix has rank at most d

Let A be the normalized limit of lifts of distinct words γ_k. Their reduced word lengths tend to infinity. Passing to a subsequence, their prefixes converge to an infinite reduced word s. The source's Theorem 4.4 and Lemma 4.6 give nested prefix domains with intersection the limiting plane P_s, and γ_k(W)⊂B(γ_k), where W is the fundamental region. For every x in Int(W) outside P(ker A), γ_k x converges projectively to [Av] (v represents x), and lies eventually in every fixed prefix domain of s. Hence [Av]∈P_s. The inverse image under A of the underlying d-dimensional vector subspace of P_s is a real-linear subspace containing a nonempty open cone. It must be all V. Thus rank_H A≤d.

This also applies to the normalized inverse sequence. Pass to a subsequence so that A_k^{-1}/||A_k^{-1}|| (interpreting A_k as a lift, or its normalized inverse) converges to B∈C, of rank≤d, with image contained in the inverse-prefix limiting plane P_t. The product of normalized forward and inverse lifts is a nonnegative real multiple of the identity. Its limit is AB. If the multiple were positive, A would be invertible, contrary to rank≤d. Consequently AB=0.

If every accumulation matrix has rank d, then for every A we have ker A=im B, which is exactly the underlying d-plane of P_t. Formula (1) gives Ω⊂Eq(Γ); the reverse inclusion is Proposition 4.12 of the source. Conversely, if Eq(Γ)=Ω, each projective kernel in (1) is contained in Λ. Its projective dimension is at least d−1, and it is connected. The source's Theorem 4.8 identifies Λ with HP^{d−1}×∂F_r by a homeomorphism respecting the disjoint limiting planes (for r=1 the boundary has two points). The continuous label map to the totally disconnected boundary is constant on a connected projective kernel. Such a kernel must lie in one P_s, hence has dimension≤d−1. Rank A=d. This proves (1)⇔(2) in Theorem A.

Singular values are continuous and homogeneous under positive scaling. If σ₁/σ_d is bounded then the normalized matrices all have σ_d bounded below, so each A∈C has rank≥d. If the ratio is unbounded, choose a distinct sequence with σ_d/σ₁→0; a normalized limit has rank<d. This proves (2)⇔(3). A fixed change of basis or Hermitian norm distorts each singular value by at most fixed positive multiplicative factors (the singular-value min-max principle), so the ratio bound is invariant.

## 3. Spectral necessity for a word

Suppose equality holds. Let w be nontrivial and cyclically reduced, with lift T. Its forward powers and inverse powers have distinct limiting prefix planes, associated to the infinite repetitions of w and w^{-1}; their first letters differ by cyclic reduction. The normalized powers of T, and of T^{-1}, all have accumulation rank d and their limiting image planes are those two disjoint planes.

Use the quaternionic Jordan form, with complex standard eigenvalues of nonnegative imaginary part (e.g. [Dutta–Gongopadhyay–Mondal, Lemma 2.4](https://arxiv.org/html/2511.20053v1)). Let ρ be the largest modulus, and L the largest Jordan block size among eigenvalues of modulus ρ. For positive integer k,
\[
(\lambda I+N)^k=\sum_{j=0}^{L'-1}{k\choose j}\lambda^{k-j}N^j
\]
on a block of size L'. Dividing by ρ^k k^{L−1}, every block vanishes in the limit except blocks of modulus ρ and size L; each surviving block has a rank-one leading term supported in its upper-right corner, with nonzero coefficient up to a unit-modulus phase. The chosen scaling and the actual operator norm are comparable by positive constants; hence every normalized accumulation rank is the number of such surviving blocks. The same argument for inverse powers uses the smallest original modulus and largest Jordan size at that modulus; the leading image within each maximal block is the first coordinate in both directions.

Since both ranks must be d, if the largest and smallest moduli differ, their respective sets of d maximal blocks are disjoint. The total dimension 2d forces every such block to have size one and leaves no other blocks. There are exactly two moduli and T is semisimple. If all moduli coincide, size L=1 would instead give accumulation rank 2d, impossible. Otherwise d maximal blocks of size L≥2 in dimension 2d force L=2, with no other blocks. Forward and inverse normalized images then coincide, namely the span of the leading vectors of these same d Jordan blocks. This contradicts the two disjoint prefix planes. The case of equal moduli is impossible. This proves the claimed spectral necessity, including exclusion of Jordan shear and intermediate moduli.

## 4. Reduce rank two to its quaternionic cross-ratio

Conjugate the first pair to b=0,a=0. Transversality forces the second pair to be graphs b=Pa and b=−Qa with P,Q,P+Q invertible. Conjugation by diag(I,P^{-1}) makes these b=a and b=−Ra, R=P^{-1}Q. The generators depend only on their expanding and contracting vector eigenspaces, not on the choices of frames in them, since the eigenvalues μ and μ^{-1} are real scalars. Thus the lifts are
\[
G=\operatorname{diag}(\mu I,\mu^{-1}I),\qquad
H=AGA^{-1},\quad A=\begin{pmatrix}I&I\\I&-R\end{pmatrix}.
\]
All blocks in these formulas belong to the commutative real subalgebra generated by R and (I+R)^{-1}. In particular the elementary 2-by-2 determinant and Cayley–Hamilton identities over that subalgebra apply. Write K=μ²+μ^{-2}−2>0. For w_+=GH and w_−=GH^{-1} their two block-traces are respectively
\[
T_+(R)=2I+K R(I+R)^{-1},\qquad
T_-(R)=2I+K (I+R)^{-1}.
\tag{2}
\]
For instance
\[
w_+=\begin{pmatrix}\mu^2R+I&(\mu^2-1)I\\
(1-\mu^{-2})R&I+\mu^{-2}R\end{pmatrix}
\begin{pmatrix}(I+R)^{-1}&0\\0&(I+R)^{-1}\end{pmatrix}.
\]
The minus word is obtained by replacing the upper-left block by R+μ²I, upper-right by (1−μ²)I, lower-left by (μ^{-2}−1)R, and lower-right by R+μ^{-2}I. The determinant over the commutative subalgebra is I for each word. It follows that
\[
w_++w_+^{-1}=\operatorname{diag}(T_+(R),T_+(R)).
\]
Under equality, Section 3 makes w_+ semisimple, so the left side is semisimple. The block-diagonal matrix on the right can be semisimple only if T_+(R) is (a nontrivial quaternionic Jordan block in T would appear twice in the diagonal sum). The inverse rational transformation
\[
R=(T_+(R)-2I)((K+2)I-T_+(R))^{-1}
\]
is defined, as its denominator is K(I+R)^{-1}, and shows R is also semisimple by diagonalization.

Conjugate R to diag(q_1,…,q_d), standard complex eigenvalues Im q_i≥0, none 0 or −1. The group now preserves the d coordinate quaternionic two-spaces. On each, the plus and minus word is a complex 2-by-2 matrix of determinant one with trace
\[
t_i=2+K\frac{q_i}{1+q_i},\qquad s_i=2+\frac K{1+q_i},\qquad t_i+s_i=S=4+K>4.
\tag{3}
\]
The complex roots of λ²−t_iλ+1 (and the analogous polynomial with s_i) give its two quaternionic eigenvalue moduli; taking standard representatives only conjugates nonreal complex eigenvalues and preserves their moduli. By Section 3, for each word there are exactly two distinct moduli, and because of reciprocal pairing both are reciprocal, one greater than one. Hence all t_i yield the same expanding modulus ρ>1, and all s_i the same expanding modulus τ>1.

## 5. Two confocal ellipse constraints determine the cross-ratio

If a complex trace z equals λ+λ^{-1} with |λ|=ρ>1, it lies on the ellipse
\[
\frac{(\Re z)^2}{(\rho+\rho^{-1})^2}
+\frac{(\Im z)^2}{(\rho-\rho^{-1})^2}=1.
\]
This follows immediately from writing λ=ρe^{iθ}; conversely each point on that ellipse has roots of moduli ρ and ρ^{-1}. Put a=ρ+ρ^{-1}>2, c=τ+τ^{-1}>2, k_a=1−4/a², k_c=1−4/c². By (3), a possible t_i=x+iy lies in the closed upper half-plane (the Möbius transformation q↦2+Kq/(1+q) has positive imaginary part there), and must satisfy
\[
y^2=a^2-4-k_ax^2=c^2-4-k_c(S-x)^2.
\tag{4}
\]
Feasible x belong to [−a,a]∩[S−c,S+c]. The difference of the two right sides has derivative
\[
-2\big(k_ax+k_c(S-x)\big).
\]
This is strictly negative throughout the feasible interval. Indeed, if k_a≥k_c, the expression in parentheses is at least k_aS−(k_a−k_c)c; and
\[
\frac{(k_a-k_c)c}{k_a}
=c(1-k_c/k_a)\le c(1-k_c)=4/c<2<S.
\]
If k_c≥k_a, use x≤a to bound it below by k_cS−(k_c−k_a)a, with the analogous bound 4/a<2. Thus (4) determines at most one x and, since y≥0, at most one y. All t_i are the same. Injectivity of the Möbius map gives q_1=⋯=q_d. We have proved necessity in Theorem B.

Conversely, if R is conjugate to qI_d, reorder coordinates into d quaternionic two-spaces. Both generators are d identical copies of the same invertible complex 2-by-2 matrices. Every word has the same block repetition. Thus its largest singular value has multiplicity at least d, and σ₁/σ_d=1 in that basis. Returning to the original basis changes the ratio by a fixed bound, so Theorem A proves equality. This proves Theorem B. In particular, in the source §7 example the two graph matrices have P=Q=2D, so R=I, giving equality for that specific family, whereas the two unequal real eigenvalues of the counterexample in the original-question proof give strict inclusion.

## 6. Consequences and scope

For higher rank, equality implies the same spectral necessity for the two mixed words of every pair of generators. The algebra and ellipse argument uses only those words, so each pair's cross-ratio must pass the rank-two test. We do not claim pairwise necessity suffices for arbitrary rank. Scalar-block representations with every generator repeated identically on d two-spaces do satisfy the sufficient singular-value condition for arbitrary rank. They can be constructed from any 2r distinct real scalar graph slopes (including the standard horizontal/vertical planes) by the source's theorem.

For d≥2 the equality locus of rank-two cross-ratios is very small. If R=qI up to conjugacy with q nonreal, its real centralizer in GL(d,H) is GL(d,C), dimension 2d²; its orbit therefore has dimension 2d², with two real standard-eigenvalue parameters. Real scalar matrices form a one-dimensional locus. In particular equality is contained in the proper real-algebraic set where I,R,R² are real-linearly dependent. This set is proper: diag(1,i,1,…,1) has independent I,R,R², and is admissible as a graph cross-ratio (R and I+R invertible). The complement is open and dense in the cross-ratio parameter space, since a nonzero polynomial minor cannot vanish on an open set. For fixed first cores and P, R varies over the open set where R and I+R are invertible, and the same conclusion applies to all admissible configurations of higher rank by perturbing one pair locally within the open transversality conditions. Hence generic strict inclusion; the equality locus need not be closed, so the claim is specifically about this open dense subset, not the entire strict locus.

The normalized-kernel theorem and quaternionic Jordan form are prior ingredients, explicitly credited above. The new claims here are their rank criterion for this particular Schottky construction and the rank-two cross-ratio classification, including the two-ellipse uniqueness proof. These are companions to Q6.8, not additional original-question counts. No independent review or exhaustive priority check is claimed yet.
