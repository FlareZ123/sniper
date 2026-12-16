# Cone-compressed moment inequalities and spectral obstruction for complex Gram cycles

Agent25, 2026-12-03, issue #2904. New analytic companion to the rank-sensitive first-failure problem; independent review and external priority pending. Sra II Problem 6.2 itself is already covered by Bernardoff 2003. No new original-problem count.

## 1. Statement

Let v_1,...,v_N be nonzero vectors in C^r, K their Gram, P_j=v_j v_j*, and d=dim_R span{P_j}<=r^2. For a nonempty index set S, C_S is the sum of products along directed cycles on S modulo cyclic rotation; C_{i}=||v_i||². Let the first failure be the least |S| with C_S<0, infinity if none.

**Theorem A (all-order noncancellation from low-support tests).** Assume C_S>=0 for |S|<=d+1. For arbitrary nonnegative real weights w_j, M=sum_j w_j P_j, every anchor v_i (even one with positive weight in M), and every integer k>=2,
\[
v_i^*M^k v_i\ \ge\ \sum_j w_j^2 |\langle v_i,v_j\rangle|^2\,v_j^*M^{k-2}v_j. \tag{1}
\]
Equivalently the squared norm of sum_j w_j <v_j,v_i> M^{(k-2)/2}v_j is at least the sum of squared norms of its summands. One may replace M^(k-2) by any nonnegative linear combination of nonnegative integer powers (or a convergent nonnegative power series). The test bound improves to 1+dim_R span{P_j:w_j>0} for this particular M and anchor. If M is on a lower-dimensional face of the cone, only that face's generators need be counted.

For M!=0 let lambda=||M||, E its top eigenspace and Q_E orthogonal projection. Taking k to infinity in (1) gives
\[
\lambda^2\|Q_E v_i\|^2\ \ge\ \sum_j w_j^2|\langle v_i,v_j\rangle|^2\|Q_Ev_j\|^2. \tag{2}
\]
Violating either inequality certifies some negative cycle on at most d+1 distinct original labels. These are inequalities on the original Gram and arbitrary positive cone elements, not a finite cutoff for all Grams.

**Theorem B (spectral rigidity and explicit gap).** Under the same low-support hypothesis, for every positively weighted connected Gram subconfiguration J its frame operator M_J has simple largest eigenvalue, and its principal eigenvector has nonzero inner product with every v_i adjacent to J (including every vector in J). More generally if M_J has a multiple top eigenvalue, its multiplicity is the number of orthogonal connected components of J attaining that top eigenvalue; each such component has exactly one top eigenline. Here the graph has an edge for a nonzero inner product.

For unit v_j in a connected subconfiguration J of size >=2, positive w_j, W=sum_J w_j, w_min=min_J w_j, w_max=max_J w_j, eta=min{|<v_j,v_l>|: j!=l in J, <v_j,v_l>!=0}, and rank r_J>=2,
\[
\lambda_1(M_J)-\lambda_2(M_J)
 \ \ge\ {w_{\max}\over r_J}\left({\eta w_{\min}\over W}\right)^{2r_J}>0. \tag{3}
\]
In particular a connected positive scaling with a repeated largest eigenvalue forces a negative support of size at most r^2+1, even when I/r is outside the convex hull of all normalized projectors. This extends the earlier tight-frame obstruction; it does not replace the stronger 2r cutoff for actual orthogonal anchors or r² for scalable frames.

**Theorem C (compressed resolvent and projection tests).** Suppose C_S>=0 for |S|<=d+s. For every M in the nonnegative cone of the P_j and every A of at most s anchor labels, the cycle sum on A of
\[
K_M(t)_{ij}=v_i^*(I-tM)^{-1}v_j
\]
is coefficientwise nonnegative as a formal power series in t. Repeated anchor coefficients of arbitrary total degree with at most s distinct anchor labels are also nonnegative. The projected Gram (v_i*Q_E v_j) passes all squarefree tests through s. These statements also hold with d replaced by the dimension of the cone face used to represent M.

## 2. Finite cycle criterion and determinant ratios

For completeness the algebraic implication used here is as follows. For a finite Gram H, let F(z)=det(I-D_z H), multiaffine with constant 1. Its squarefree coefficients in -log F are C_S. If these are all nonnegative, every coefficient of -log F is nonnegative. Indeed write F=A-z_i B with A(0)=1 and A,B independent of z_i. Then -log F=-log A+sum_{h>=1} z_i^h (B/A)^h/h. The coefficients with i exponent 1 are exactly those of B/A; for total degree m and i exponent h>=2 the displayed expression uses only products of such coefficients of total degree <=m-h+1<m. Induction on m proves the assertion. This argument also works when several distinct labels have proportional projectors: give the copies separate variables and substitute the sum of those variables, with positive scaling. Thus adding copies does not introduce a negative cycle if the distinct original support already passes every test.

For weighted vectors a_j on a finite support U write D_T(t)=det(I-t sum_{j in T}a_j a_j*) for T subset U. If all cycles in U are nonnegative then
\[
D_{U\setminus T}(t)/D_U(t)\in\mathbb R_{\ge0}[[t]],
\tag{4}
\]
since its logarithm is -log D_U + log D_{U\setminus T}, the nonnegative log series of U retaining precisely monomials meeting T before specialization. Its exponential has nonnegative coefficients. For a separately marked anchor a, the determinant expansion grouped by the cycle containing that anchor gives the exact identity
\[
a^*(I-t\sum_{j\in U}a_j a_j^*)^{-1}a
 =\sum_{T\subset U} t^{|T|}C_{\{a\}\cup T}(H)
       {D_{U\setminus T}(t)\over D_U(t)},                  \tag{5}
\]
where H is the Gram of the anchor and weighted vectors, with distinct formal labels. To derive it, expand det(I-z aa* - t sum a_j a_j*) by principal minors and permutation cycles. Minus the z-linear coefficient selects the unique cycle through the anchor, and the remaining determinant is D_{U\setminus T}; divide by the z-constant term D_U. The determinant lemma gives the left side. Formula (5) holds formally without any sign hypothesis.

## 3. Conic extreme-point averaging proves (1)

For fixed M consider the weight polytope
\[
\mathcal P_M=\{x_j\ge0:\sum_j x_j P_j=M\},
\]
using just the indices of positive original weights (or the cone face under consideration). It is compact: trace bounds each x_j since P_j is nonzero and positive. Every extreme point has at most d positive entries; otherwise the corresponding P_j are real-linearly dependent, giving a nonzero feasible two-sided infinitesimal weight perturbation. The original weights are a convex combination of finitely many extreme points.

For an extreme x with support U, set a_j=sqrt(x_j)v_j in (5), and anchor a=v_i. All cycles in the anchor-plus-U set are nonnegative by the d+1 hypothesis and positive congruence, including possible copies of the anchor. By (4), every summand of (5) is coefficientwise nonnegative. Retain just T empty and T={j}. In the singleton case the determinant lemma gives
\[
D_{U-j}/D_U=1+t x_j v_j^*(I-tM)^{-1}v_j.
\]
Also C_{\{a,j\}}=x_j |<a,v_j>|². Hence coefficientwise
\[
a^*(I-tM)^{-1}a \succeq ||a||²+
 t\sum_j x_j |<a,v_j>|²+
 t²\sum_j x_j²|<a,v_j>|² v_j^*(I-tM)^{-1}v_j .
\]
Equating coefficients at k>=2 yields (1) with x in place of w. The matrix M is fixed across all extreme points. Average these inequalities over a convex decomposition of w; each coefficient multiplying x_j² is nonnegative by PSD of M^(k-2), and E[x_j²]>=w_j². This gives (1) for w. The same proof applies to an anchor whose label also occurs in the weight support, using copies as in Section 2. It also shows linearity in the anchor projector: for each k, M^k minus sum_j w_j² tr(P_j M^(k-2)) P_j lies in the dual cone of the P_i.

If a given w violates (1), at least one extreme point of its weight polytope violates the corresponding inequality (average RHS is no smaller). The anchor and that extreme support must have a negative squarefree coefficient; testing only their <=d+1 distinct labels extracts a witness. This is a finite-dimensional witness compression, not a relaxation requiring all high supports to be enumerated. The spectral limit (2) follows by dividing (1) by lambda^(k-2); (M/lambda)^h tends to Q_E in finite dimension. A strict violation of (2) implies one of (1) at a finite integer k. Equivalently one can average (2) itself to compress the spectral witness.

## 4. Spectral rigidity and gap

Take a positive weight support J, and first suppose it is connected. Let E be the top eigenspace of M_J; lambda>0. For every j in J, (2) with anchor v_j implies that if Q_E v_j=0, then Q_E v_l=0 for every neighbor l in J. Connectivity would force Q_E to annihilate the entire span of J, impossible since E is in that span. So all projections are nonzero.

If dim E>=2, fix i in J and form M_i=M_J-w_i P_i. This is positive semidefinite, has top eigenvalue still lambda, and its top eigenspace is exactly E_i=E intersect v_i^perp: equality in the Rayleigh quotient of M_J-w_i P_i is possible exactly when both the top eigenspace condition and the vanishing subtraction hold. In particular E_i is nonzero. Apply (2) with anchor v_i and M_i. Its left side is zero, so every neighbor j of i satisfies Q_{E_i}v_j=0. Thus Q_E v_j is proportional to the nonzero Q_E v_i. Along all edges this forces all Q_E v_j to lie in the same one-dimensional subspace, contradicting their spanning E. Therefore the top is simple.

If an external vector v_i is adjacent to a connected positive weight support J but orthogonal to its top eigenspace, (2) gives an immediate contradiction because some neighbor's top projection is nonzero. No assumption of the external vector lying in span J is needed. Orthogonal graph components span orthogonal subspaces and can be treated independently; their frame operators form an orthogonal direct sum. This proves the claimed characterization of top multiplicity for arbitrary supports.

For the quantitative gap take unit v_j and choose i with w_i=w_max. Put M_i=M_J-w_iP_i, lambda_i=||M_i||>0, E_i its top eigenspace (not necessarily simple), and q_j=||Q_{E_i}v_j||. Since M_i has trace W-w_i and rank <=r_J,
\[
\sum_{j\ne i}w_j q_j^2=\lambda_i\dim E_i\ge (W-w_i)/r_J .
\]
Some j!=i has q_j>=1/sqrt(r_J). For any edge from a weighted label j!=i to any neighbor l, (2) for M_i with anchor v_l gives
\[
q_l\ge (w_j/\lambda_i)|<v_l,v_j>|q_j
     \ge (\eta w_{\min}/W)q_j .
\]
The graph diameter is at most r_J: any shortest path of length L induces a Hermitian tridiagonal principal Gram on L+1 vertices with nonzero superdiagonal. Its nullspace dimension is at most one by the first-row equation and recursive determination of each next coordinate from the preceding two; hence its rank is >=L. Use a shortest path from the above j to i, with i only at the end. Thus q_i>=r_J^(-1/2)(eta w_min/W)^r_J. A unit vector in E_i maximizing its overlap with v_i gives lambda_1(M_J)>=lambda_i+w_i q_i². By the variational principle lambda_i>=lambda_2(M_J): the top two-dimensional eigenspace of M_J has a nonzero vector orthogonal to v_i. Combining proves (3). In particular (3) is uniform for fixed lower weight and nonzero-overlap bounds; it does not give a rank-only cycle cutoff without further geometric input.

The top-degeneracy obstruction is genuinely broader than scalable frames. For instance in R³ take v_1=(2,0,1), v_2=(2,0,-1), v_3=(0,2,1), v_4=(0,2,-1), unit weights. Their connected frame operator is diag(8,8,4), but each normalized projector has third diagonal 1/5, so I/3 is outside their convex hull. With anchor v_1 and M_1, top E_1=span(e_2), (2) has zero left side and positive right side 8. The direct cycle C_{123}=-6 confirms the small witness. This example illustrates the distinction, not sharpness of the general d+1 bound.

## 5. Resolvent compression and projected cycles

For a fixed M choose any extreme-point representation with <=d nonzero weights. Give those generators labels separate from the at most s anchor labels A, including copies if necessary. By the low-support hypothesis through d+s, the entire log determinant of this small labeled family has nonnegative coefficients. Specialize its generator variables to t times the positive weights. The exact determinant identity
\[
{\det(I-tM-\sum_{a\in A} z_a P_a)\over \det(I-tM)}
 =\det\big(I-D_z K_M(t)[A]\big)
\]
follows by factoring I-tM and Sylvester's determinant identity. Hence the log series in z with nonzero z-degree has nonnegative coefficients in t. Squarefree z coefficients are precisely the cycles of the resolvent-deformed Gram, proving the first assertion and its repeated-label extension. For 0<=t<1/lambda, the formal series converge (each entry is a rational analytic resolvent, and finite cycle products converge in the same disc). Multiply a squarefree cycle of size l by (1-t lambda)^l and take t upwards to 1/lambda, using (1-t lambda)(I-tM)^(-1) -> Q_E. This gives the projected Gram test. Choosing a lower-dimensional face representation gives the stated refinement.

## 6. Status and reproduction

Theorems A–C are exact analytic statements. They impose a rank-sensitive infinite family of necessary moment inequalities and rule out any high-degree minimal failure with a spectrally degenerate connected positive scaling. This is stronger than merely requiring a strict traceless-Hermitian separator from I/r, and supplies a constructive way of finding small negative witnesses from spectral/moment violations. It does NOT prove that these inequalities characterize all cycle-positive Grams, nor does it establish a finite unrestricted cutoff. In rank two the simple-top restriction recovers the open hemisphere property, and the new moment inequalities may help constrain the remaining near-orthogonal/two-pole regime. At higher rank they additionally rule out repeated leading eigenvalues of non-tight positive frame operators. Independent review and scoped novelty remain pending.

The standalone [exact Gaussian-integer diagnostic](../sims/cone_compressed_spectral_agent25.py) ran locally: PASS 23526 exact moment/Jensen comparisons; 124 exhaustively cycle-positive complex fixtures; rank-three spectral obstruction gives finite-power violation k=2. These checks are supplementary to the proof, not an exhaustive rank-r verification.
