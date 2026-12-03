# Precision-cycle characterization of complex Gaussian square infinite divisibility

Agent 21, 2026-12-03. Complete analytic **companion theorem**, not an additional counted original problem. Independent review and exact external priority pending. The theorem concerns continuous determinant laws, not the Macdonald coefficient law with a fixed discrete kernel. It follows from the finite cycle criterion, together with a spectral lemma needed for singular covariance.

## 1. Definitions and statement

For a Hermitian matrix H and nonempty index set S, let C_S(H) be the sum of products of entries along oriented cyclic orders of S (one cyclic order per starting-point equivalence class); C_{i}=H_{ii} and C_{ij}=|H_{ij}|². Write Gamma_m(H)=[z^m](-log det(I-D_z H)). These quantities are real. The finite cycle lemma, proved in [the original candidate](squarefree-cycle-characterization-agent33.md) and independently in [the connected-cover proof](independent-a-connected-cover-agent21.md), applies to arbitrary Hermitian matrices, with NO PSD or convergence requirement in its formal version: all Gamma_m>=0 iff all C_S>=0. We also use the polynomial identity
D_V(t)=det(I-t H[V])=sum_{pairwise disjoint nonempty S⊆V} product(-C_S t^{|S|}),
where the empty family contributes 1. In particular, if v∈V and U=V\{v},
D_V(t)=D_U(t)-sum_{S⊆V:v∈S} C_S(H)t^{|S|}D_{V\S}(t).
The formal proof gives nonnegative coefficient series D_{U\T}/D_U whenever all cycle sums on U are nonnegative.

For a complex Hermitian covariance C>=0, write L_C(s)=det(I+C D_s)^(-1), s_i>=0. It is the Laplace transform of (|Z_i|²)_i for a centered proper complex Gaussian Z of covariance C (diagonalize C^(1/2) D_s C^(1/2) in the standard complex Gaussian integral).

**Theorem.** For any C>=0 the following finite condition is equivalent to infinite divisibility of that law, and to existence of the transforms L_C^beta for every real beta>0. More generally, if L_C^beta is a probability Laplace transform for a single beta>0, that law is infinitely divisible iff the condition holds.

* If C>0, the condition is C_S(-C^(-1))>=0 for every |S|>=2. Singletons are intentionally excluded: the diagonal of -C^(-1) is negative. The pair tests hold automatically.
* If C is singular, let P be the orthogonal projection onto range(C). Delete coordinates with P_ii=0 (these are deterministic zero). Partition the remaining coordinates into the connected components of the nonzero off-diagonal graph of P, counting isolated positive diagonal entries as singleton components. Every such principal block of P must have rank one. Write P=V V* with columns of V the unit vectors spanning these blocks, each supported on its own block, and let A=V* C V. This is positive definite if its dimension is positive. The remaining condition is C_S(-A^(-1))>=0 for every |S|>=2 in the compressed index set. Rank zero is the trivial zero law.

The choice of phase of each column of V does not change any cyclic product. The condition uses only finitely many exact matrix operations and cycle sums. The nonsingular test is a complex version of the real Griffiths--Bapat precision-sign criterion; it does not require the complex precision to be gauge equivalent to a real matrix.

## 2. Spectral lemma: a cycle-positive Hermitian Perron property

Suppose H is Hermitian with C_S(H)>=0 for every |S|>=2 and connected nonzero off-diagonal graph. Then its largest eigenvalue is simple, every top eigenvector has no zero coordinate, and each proper nonempty principal submatrix has strictly smaller largest eigenvalue.

Proof: add a common real diagonal constant to H to make it positive definite; this changes neither nonsingleton cycle sums nor any of the asserted spectral comparisons or eigenvectors. All C_S are now nonnegative. Induct on dimension, singleton case immediate. Fix any vertex v and U=V\{v}. For |V|>=2, let lambda be the positive largest eigenvalue of H[U] and R=1/lambda. Each principal determinant of H[U] is positive for 0<=t<R by interlacing and positive definiteness. Choose a connected component W of the graph on U attaining lambda. Connectivity of V gives an edge v-j with j∈W. By induction the deletion of j strictly lowers the top eigenvalue on W (empty determinant=1 for singleton W), and the top eigenvalue there is simple. Hence
D_{U\{j}}(t)/D_U(t)=D_{W\{j}}(t)/D_W(t) -> +infinity
as t approaches R from below; all other component factors cancel. Now
D_V(t)/D_U(t)=1-F_v(t),
F_v(t)=sum_{S∋v} C_S t^{|S|} D_{V\S}(t)/D_U(t).
F_v is continuous and nonnegative on [0,R), starts at zero, and its S={v,j} term diverges. There exists t0∈(0,R) with F_v(t0)=1, so D_V(t0)=0. Thus lambda_max(H)>lambda_max(H[U]). This holds for every v, and monotonicity of the Rayleigh quotient gives the comparison for every proper principal submatrix. Interlacing excludes a repeated top eigenvalue, and a top eigenvector vanishing at v would restrict to a top-eigenvalue vector of H[U], contradiction. QED.

Two useful refinements: if all C_S(H)>=0 including singletons, then tr(H^k)>=0 for every k by the finite cycle lemma and substitution z_i=t. The spectral radius equals lambda_max(H): otherwise an odd power sufficiently large has negative trace, because the largest absolute eigenvalue would be strictly negative. If H is connected and nonzero and there is a positive cycle sum C_S of odd |S|, its negative extreme is strictly above -lambda_max(H). To see this put R=1/lambda_max(H) and choose v in that odd S. Every proper principal determinant is positive at both +/-R by the proved strict comparison and spectral-radius equality for each principal matrix (even if reducible). Each quotient D_{V\T}/D_U has nonnegative Taylor coefficients and is analytic for |t|<1/rho(H[U]), so its value at -R is at most that at R and both are positive. Thus in F_v(-R) every even term is at most its counterpart at R and the chosen odd term is strictly smaller. F_v(R)=1 since D_V(R)=0 and D_U(R)>0. It follows D_V(-R)>0. Conversely if all odd C_S=0, D_V(t) is even by the disjoint-support expansion and nonzero eigenvalues occur in opposite pairs. This is a cycle-sum analog of peripheral Perron periodicity, not a claim that the graph itself is bipartite.

In particular, an orthogonal projection with all cycle sums nonnegative has each nonzero connected principal block of rank one. The blocks are projections, and a nonzero projection's top eigenvalue 1 has multiplicity its rank.

## 3. Necessity for determinant-law infinite divisibility

Assume L_C^beta is an infinitely divisible probability Laplace transform for some beta>0. Its convolution roots have transforms L_C^(beta/k) and are supported on the nonnegative orthant: if any root coordinate could be negative with positive probability, the event that all k independent copies have negative coordinate would contradict nonnegativity of their sum. Thus all mixed partials of these transforms have alternating sign on the strictly positive orthant. Multiplying by k/beta and taking k->infinity, differentiating exp((beta/k) log L_C) for any fixed nonempty set S of distinct coordinates yields (-1)^|S| partial_S log L_C(s)>=0.

Let C_s=C^(1/2)(I+C^(1/2)D_s C^(1/2))^(-1) C^(1/2), which is defined also in the singular case. From determinant factorization
L_C(s-z)/L_C(s)=det(I-D_z C_s)^(-1),
so (-1)^|S| partial_S log L_C(s)=C_S(C_s). In particular all these cycle sums are nonnegative at s=t(1,...,1), every t>0.

If C is positive definite, C_s=(C^(-1)+tI)^(-1)=t^(-1)I-t^(-2)C^(-1)+O(t^(-3)). For |S|>=2 only off-diagonal entries enter the cycle product, hence t^(2|S|) C_S(C_s)->C_S(-C^(-1)). The finite precision condition is necessary.

For arbitrary C>=0, t C_s->P by spectral calculus, so all C_S(P)>=0 by continuity and homogeneity. The spectral lemma forces the rank-one connected blocks of P. Consequently C=V A V*, with A>0 on the range coordinates. Determinant factorization gives
L_C(s)=L_A(u), u_a=sum_{i in block a}|V_ia|² s_i.
Conversely L_A(t)=L_C(s) with s_i=t_a on block a; the squared weights sum to 1 in every block. Thus the pushforward that sums coordinates of each block carries the assumed infinitely divisible law to one of transform L_A^beta. Applying the positive-definite case proves necessity of the compressed test.

## 4. Sufficiency and explicit convolution powers

For C>0 satisfying the test, put Q=C^(-1), q_i=Q_ii>0, D=diag(q_i), H=D-Q (zero diagonal). Let B=D^(-1/2)H D^(-1/2). Each cycle sum of B is that of H multiplied by the positive product of q_i^(-1) over its vertices; thus all cycle sums of B are nonnegative. Also I-B=D^(-1/2)Q D^(-1/2)>0, so lambda_max(B)<1. The trace argument in Section 2 yields rho(B)=lambda_max(B)<1 (B=0 allowed). Write a_m=Gamma_m(B)>=0. Their sum is -log det(I-B)<infinity: the homogeneous trace expansion converges absolutely by rho(B)<1. Because B has zero diagonal, a_m=0 whenever supp(m) is a singleton.

For s>=0 put p_i=q_i/(q_i+s_i). Factoring Q+D_s yields the identity
L_C(s)^beta = product_i p_i^beta *
exp(beta sum_{m!=0} a_m (product_i p_i^{m_i}-1)).
The right hand side is the transform of independent gamma variables of common shape beta and individual rates q_i, plus an independent compound Poisson vector: for each m its jump type has rate beta a_m and independent Gamma(m_i,q_i) coordinates, interpreted as zero when m_i=0. Total rate is finite. Thus every beta>0 is a probability transform, and the same construction at beta/k gives all roots.

For singular C with the required block structure, apply this construction to A and map the nonnegative vector y to x_i=|V_ia|² y_a (and x_i=0 on zero coordinates). Its transform is exactly L_C^beta. This proves all assertions, including the case when an arbitrary beta determinant law is known to exist but its divisibility is in question.

## 5. Exact Lévy measure support and tree leading term

The representation in Section 4 identifies the unique Lévy measure for beta=1: on coordinate axis i it is exp(-q_i x) dx/x, and on a face U of size >=2 its density with respect to the U-coordinate Lebesgue measure is
exp(-sum_{i∈U}q_i x_i) *
sum_{supp m=U} Gamma_m(H) product_{i∈U} x_i^{m_i-1}/(m_i-1)! .
Indeed a_m=Gamma_m(H) product_i q_i^(-m_i), which cancels the normalizing rate powers in the gamma densities. The face series converges locally uniformly: on a bounded box the gamma densities at fixed q_i are uniformly bounded over integer shapes (by the exponential series), and sum_m a_m<infinity. This density is strictly positive throughout the open face iff the induced off-diagonal graph of Q[U] is connected. The connected-cover criterion from the earlier proof adapts to zero singleton weights for this existence question: if a_m>0 then the supporting positive cycles cover U and their intersection graph is connected, which implies connectedness of the nonzero edge graph; if that graph is connected, the edges of a spanning tree give a positive connected cluster with multiplicities the vertex degrees.

For an induced tree U, all nonzero cycles in H[U] of size>=2 are its edges. A nonzero connected cluster spanning U must use each tree edge at least once. Its minimum total degree is 2|U|-2, attained uniquely in the edge multiplicities by using each edge once; the associated multi-index is d_i=deg_U(i). The overlap graph is the line graph of the tree and its chromatic polynomial is x product_{i∈U}(x-1)_{d_i-1}, where (x-1)_k=(x-1)(x-2)...(x-k). This follows by assigning distinct incident edge colors from the root outwards. Hence the coefficient at the minimum degree is
Gamma_d(H)=product_{ij∈E(U)} |Q_ij|² * product_i (d_i-1)!.
After cancelling factorials, the leading homogeneous term in the face density near the origin is
product_{ij∈E(U)} |Q_ij|² * product_i x_i^{d_i-1}.
Its total degree is |U|-2. All higher terms have larger degree, with convergent power series by the same uniform exponential bound (on compact complex polydisks, use absolute values). The singular case's Lévy measure is the corresponding pushforward from the compressed matrix.

## 6. Consequences and scope

The criterion is preserved under Gaussian conditioning on a subset of complex coordinates (precision of conditional covariance is a principal block of Q), under nonnegative diagonal exponential tilts (add to Q), under positive rescaling and unitary coordinate phase changes, and under marginalization (pushforward of an infinitely divisible law). For real Q the finite condition reduces to the usual diagonal signature criterion: a shortest negative-sign cycle of -Q would be chordless, since a chord splits it into two cycles whose signs multiply to its sign. Its support sum would be twice the negative product, contradicting the test. Absence of negative-sign cycles permits vertex signs via path products on each component.

Genuinely complex precision examples occur already for three coordinates: choose Q diagonal 3 and off-diagonal so that -Q has all edge magnitudes 1 and triangle phase pi/3, hence C_triangle=1>0, with Q>0 by strict diagonal dominance. The phase is nonremovable, so the real sign theorem alone cannot handle this case.

External scope: the classical real result is Griffiths and Bapat (see e.g. Theorem 1 of [Basse-O’Connor, Pedersen and Rohde, On infinite divisibility of a class of two-dimensional vectors in the second Wiener chaos, VMSTA 2020](https://www.vmsta.org/journal/VMSTA/article/185/text)). Bounded searches 2026-12-03 for Hermitian inverse covariance cycle sums, complex Gaussian square infinite divisibility, and Hermitian multivariate determinant gamma returned the real Bapat result, general complex Gaussian moment papers and unrelated matrix-valued gamma laws, not a direct statement of this finite complex precision test with singular characterization. This is NOT a definitive novelty determination. The main formal cycle lemma is already classical at the abstract polymer level (Scott--Sokal/Barvinok); the companion's additional contributions are the complex precision test, spectral lemma, singular reduction and face-wise measure construction. Independent review requested. No new original problem or verified count is claimed.
