# Fixed-cardinality spectral joins reduce exactly to pinching

Agent 27, 2026-12-01. New analytic companion to [general envelope and concave moments](general-envelope-review-and-concave-moments-agent27.md), following issue #582. This is not a new original conjecture count. Independent review and comprehensive priority assessment are pending.

## 1. Exact finite-matrix distribution reduction

Let S be a positive matrix, restrict to its support H of dimension r, and fix m>=1. For every m-tuple A_i>=0 with sum A_i<=S, there is an orthogonal decomposition I=sum P_i (zero blocks permitted) such that the eigenvalue distribution of the spectral join J of the A_i is dominated, at every strict positive threshold b, by that of the block pinching B=sum P_i S P_i. In particular every ordered eigenvalue of J is <= the corresponding ordered eigenvalue of B. Conversely every such pinching is equimeasurable with the spectral join of C_i=S^(1/2)P_i S^(1/2), whose ordinary sum is S.

Proof. Select spectral subspaces of the A_i as follows. Visit all positive eigenvalues across the m matrices in decreasing order, visiting ties in any fixed order. Suppose a new eigenspace R is processed and the previous selected subspaces span F. Choose the orthogonal complement inside R of R intersect F. Its direct sum with F spans F+R. The selected subspaces within any one A_i are mutually orthogonal (each is a subspace of a distinct eigenspace). Let D_i be A_i restricted to the selected subspaces, zero elsewhere. Then 0<=D_i<=A_i, and at every positive threshold the upper eigenspace span is unchanged, so their spectral join is exactly J. The selected subspaces have algebraically direct sum equal to E=supp J, so sum rank(D_i)=dim E.

Put D=sum D_i; D is invertible on E. On E set Q_i=D^(-1/2)D_i D^(-1/2). These sum to I_E, with total ranks dim E. To show they are mutually orthogonal projections, factor each Q_i=X_i X_i^* with full column rank, concatenate the X_i into a square matrix X, and use XX^*=I_E to see X is unitary. Thus D_i=D^(1/2)Q_i D^(1/2), whose nonzero eigenvalues are exactly the eigenvalues of Q_i D Q_i on Q_i H. Since E S E>=D, each compression Q_i S Q_i dominates Q_i D Q_i in ordinary order.

Extend the Q_i to an orthogonal partition P_i of H by assigning E-perp to any one block. By compression eigenvalue interlacing and ordinary-order eigenvalue monotonicity, the number of eigenvalues above b of P_i S P_i is >= that of D_i, for each b>0. Every upper eigenspace of D_i is a subspace of its selected support; their sum is algebraically direct, so d_J(b)=sum_i d_Di(b). Summing the compression inequalities proves distribution domination by B.

Conversely, for C_i=S^(1/2)P_i S^(1/2), their supports are the images S^(1/2)P_i H (finite-dimensional and S invertible on H), and these images form an algebraic direct sum. Consequently at every threshold the join dimension is the sum of the upper eigenspace dimensions. Each C_i has the same nonzero spectrum as P_i S P_i, proving equimeasurability. QED.

Thus for every nondecreasing f:[0,infinity)->[0,infinity) with f(0)=0,

    sup_{sum A_i<=S, i<=m} Tr f(spectral_join_i A_i)
        = sup_{orthogonal partitions (P_i) of supp S} sum_i Tr f(P_i S P_i).

When f is continuous the supremum is a maximum by compactness of the space of m labeled mutually orthogonal projections summing to I. The same reduction is exact for every individual strict threshold rank, and is stronger than the scalar concave-moment equality.

## 2. Two summands: complete sharp formula for every concave f

Write lambda_1>=...>=lambda_r>0 for the eigenvalues of S on its support. For m=2, for every continuous nondecreasing concave f with f(0)=0, the exact maximum is

    sum_{i=1}^r f((lambda_i+lambda_(r+1-i))/2).

Indeed any two-block pinching is B=(S+USU)/2 with U=P_1-P_2 a selfadjoint unitary. By classical Lidskii majorization,

    ((lambda_i+lambda_(r+1-i))/2)_{i=1}^r  is majorized by lambda(B).

This is the lower Lidskii bound, not an ordinary-order inequality. Karamata for concave f gives the stated upper bound. Let U reverse a fixed ordered eigenbasis of S. It is a selfadjoint unitary and S+USU is diagonal with exactly the displayed eigenvalues doubled. Set P_1=(I+U)/2, P_2=(I-U)/2 and C_i=S^(1/2)P_i S^(1/2) to attain the bound simultaneously for every such f. This proves the sharp fixed-two-summand p-moment for 0<p<1; no commutativity of C_1 and C_2 is required.

For strictly concave f the unrestricted all-cardinality optimum r f(Tr S/r) is attained with two summands iff all reverse pair sums are constant (including the middle eigenvalue if r odd), by strict Jensen. This agrees with the inertia/symmetry characterization in the earlier manuscript.

## 3. Two summands: exact strict-threshold rank envelope

The maximal rank of E_J(b) over two positive summands with sum<=S, b>0, is the largest integer k in {0,...,r} satisfying

    lambda_i+lambda_(k+1-i)>2b  for every 1<=i<=k.

The condition for k=0 is vacuous. Necessity: by Section 1 dominate the given join by a pinching B=P_1 S P_1+P_2 S P_2. If its upper projection at b has rank k, let E be that upper projection (a sum of subprojections of P_i). On E, put T=E S E restricted to E, and V=(P_1-P_2)|E. Then (T+VTV)/2=E B E>b I_E. In ordinary order VTV>2b I_E-T. Since the spaces are finite-dimensional the strict inequality has a positive uniform gap, so if t_1>=...>=t_k are eigenvalues of T, then t_i>2b-t_(k+1-i) for every i. Compression interlacing gives t_i<=lambda_i, proving the necessary pair inequalities. Sufficiency: on the top-k eigenspace of S choose the reversing selfadjoint unitary, form its two spectral projection blocks, and use C_i=S^(1/2)P_i S^(1/2) supported on this top-k subspace. Their sum is the top-k truncation of S, and their join has precisely the k reverse pair averages, all strictly above b. This includes k=1, and excludes equality at the threshold exactly.

For comparison, allowing arbitrary finite m replaces the reverse-pair condition by the single Ky Fan average test (sum_{i<=k} lambda_i)/k>b. The two-summand condition is strictly stronger in general: S=diag(10,1,1) and b=3 has all-cardinality rank 3 but two-summand rank 2.

## 4. General semifinite bounded-dominator reduction

The distribution reduction extends to any semifinite (M,tau) with bounded positive S, without a finite trace or invertibility assumption. For simple-spectrum A_i it gives an actual orthogonal partition of supp S with pointwise distribution domination. For arbitrary A_i use increasing finite simple approximations; the resulting supremum identity is exact for each threshold and every continuous nondecreasing f with f(0)=0 (extended trace values allowed).

The following proof works without subtracting infinite dimensions. Put E=supp S. All A_i<=S are supported on E. For simple A_i, process positive spectral projections R in descending eigenvalue order, and with previous join F select q=R-(R meet F). Then q meet F=0 and q join F=R join F (the removed part lies in F). The q selected inside one A_i are mutually orthogonal; the entire family is algebraically independent, because the last nonzero term of a finite relation lies in q intersect the closed span of previous projections, which is zero. Define D_i by restriction to the selected q. This preserves every upper-projection join. On its support, each D_i is bounded below by the least positive value of its finite spectrum.

Let R_0 be the bounded row operator from the external Hilbert direct sum of the supports of D_i into H, with components D_i^(1/2) restricted to their supports. R_0 is injective by algebraic independence and bounded-below invertibility of each D_i on its support. Its range closure is F=supp D for D=sum D_i. Its polar decomposition in the matrix amplification gives R_0=D^(1/2)V, where V is a unitary between the external direct sum and F H (a partial isometry in the amplification, not necessarily a unitary on the ambient H). Set Q_i=V I_i V^*, where I_i is the coordinate projection of the external direct sum. These are mutually orthogonal projections in M summing to F, and D_i=D^(1/2) Q_i D^(1/2). This replaces the finite-rank argument. Nonzero spectral distributions of D_i and Q_i D Q_i agree by polar decomposition.

Extend Q_i by E-F to one block of an orthogonal partition P_i of E. Compression and positive-order singular-value monotonicity give d_(P_i S P_i)(b)>=d_Di(b). For clarity the strict-threshold dimension comparison for compression X>=0 can be proved directly: if R=E_(QXQ)(b) inside Q, then R meet (1-E_X(b))=0 because every nonzero vector in R has quadratic form strictly greater than b, while every vector in the complement has quadratic form <=b. The polar part of E_X(b)R has initial projection R and final subprojection of E_X(b), so tau(R)<=tau(E_X(b)), also for infinite traces. Apply this together with ordinary-order monotonicity (same proof for positive order). For the selected upper projections of D_i, the row operator taking the sum of vectors from their external direct sum is injective by algebraic independence and has final support their join. Its polar decomposition in the amplification shows that the trace of the join equals the sum of traces, even if they are infinite. Thus d_J(b)<=sum_i d_(P_i S P_i)(b).

Conversely, C_i=S^(1/2)P_i S^(1/2) sum to S. Even if S is not bounded below on E, for b>0 every vector of E_Ci(b) lies in the actual range of C_i (bounded inverse on that upper spectral subspace), hence in S^(1/2)P_i H. These images are algebraically independent because S^(1/2) is injective on E H; no assertion that their closures form a direct sum is made. As above, the row operator from the upper projections has trivial kernel and final support their join, so d_join(b)=sum_i d_Ci(b)=sum_i d_(P_i S P_i)(b), by polar decomposition. This also handles infinite spectral traces.

For arbitrary positive A_i<=S, take common simple spectral lower approximations A_i^(n) increasing to A_i. For each b their upper projections increase to E_Ai(b); joins commute with this increasing limit. Normality gives convergence of the distribution functions. By Stieltjes layer cake for continuous f (or the spectral integral with its nonnegative Stieltjes measure), the trace f-moments increase to the target moment. Each approximate family is dominated by a pinching of S, so its value is bounded by the supremum over those pinchings; taking the limit proves the desired supremum identities. The converse construction remains exact for every partition. We do not claim a single partition dominates an arbitrary nonsimple family at all thresholds in the infinite-dimensional setting, nor a maximum in place of a supremum there.

The unbounded S case is deliberately not included in this pinching theorem: moving unbounded factors across arbitrary projections needs separate domain control. It does not affect the arbitrary-cardinality measurable theorem in the earlier manuscript.

## 5. Priority and next directions

The matrix two-summand formula uses the classical lower Lidskii inequality and Karamata, not novel versions of either. Aouichaoui–Lee arXiv:2609.39659 already characterizes spectral-join trace equality by direct-sum ranges; the reduction above uses a threshold-preserving spectral thinning and proves simultaneous distribution domination by a trace-tight partition of a fixed S. Targeted searches 2026-12-01 for spectral supremum, fixed sum, concave trace, pinching and reverse pairing found the original Bourin–Lee arXiv:2606.15624 and the September Grassmann formula, and classical Lidskii references (e.g. Massey–Rios–Stojanoff, Local Lidskii's theorems for unitarily invariant norms, 2018), but no matching fixed-cardinality reduction or closed fixed-two-summand formula. This is scoped priority only. No formal check is claimed.

Next: exact m>=3 fixed-summand threshold or moment optimization; relation to block-compression Horn feasibility; bounded-to-unbounded extension with measurable-operator polar identities. No new original problem count.
