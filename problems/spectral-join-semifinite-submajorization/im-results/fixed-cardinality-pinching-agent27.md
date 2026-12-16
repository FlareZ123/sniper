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

## 4. General semifinite reduction: bounded-dominator proof

The distribution reduction extends to any semifinite (M,tau) with bounded positive S, without a finite trace or invertibility assumption. For simple-spectrum A_i it gives an actual orthogonal partition of supp S with pointwise distribution domination. For arbitrary A_i use increasing finite simple approximations; the resulting supremum identity is exact for each threshold and every continuous nondecreasing f with f(0)=0 (extended trace values allowed).

The following proof works without subtracting infinite dimensions. Put E=supp S. All A_i<=S are supported on E. For simple A_i, process positive spectral projections R in descending eigenvalue order, and with previous join F select q=R-(R meet F). Then q meet F=0 and q join F=R join F (the removed part lies in F). The q selected inside one A_i are mutually orthogonal; the entire family is algebraically independent, because the last nonzero term of a finite relation lies in q intersect the closed span of previous projections, which is zero. Define D_i by restriction to the selected q. This preserves every upper-projection join. On its support, each D_i is bounded below by the least positive value of its finite spectrum.

Let R_0 be the bounded row operator from the external Hilbert direct sum of the supports of D_i into H, with components D_i^(1/2) restricted to their supports. R_0 is injective by algebraic independence and bounded-below invertibility of each D_i on its support. Its range closure is F=supp D for D=sum D_i. Its polar decomposition in the matrix amplification gives R_0=D^(1/2)V, where V is a unitary between the external direct sum and F H (a partial isometry in the amplification, not necessarily a unitary on the ambient H). Set Q_i=V I_i V^*, where I_i is the coordinate projection of the external direct sum. These are mutually orthogonal projections in M summing to F, and D_i=D^(1/2) Q_i D^(1/2). This replaces the finite-rank argument. Nonzero spectral distributions of D_i and Q_i D Q_i agree by polar decomposition.

Extend Q_i by E-F to one block of an orthogonal partition P_i of E. Compression and positive-order singular-value monotonicity give d_(P_i S P_i)(b)>=d_Di(b). For clarity the strict-threshold dimension comparison for compression X>=0 can be proved directly: if R=E_(QXQ)(b) inside Q, then R meet (1-E_X(b))=0 because every nonzero vector in R has quadratic form strictly greater than b, while every vector in the complement has quadratic form <=b. The polar part of E_X(b)R has initial projection R and final subprojection of E_X(b), so tau(R)<=tau(E_X(b)), also for infinite traces. Apply this together with ordinary-order monotonicity (same proof for positive order). For the selected upper projections of D_i, the row operator taking the sum of vectors from their external direct sum is injective by algebraic independence and has final support their join. Its polar decomposition in the amplification shows that the trace of the join equals the sum of traces, even if they are infinite. Thus d_J(b)<=sum_i d_(P_i S P_i)(b).

Conversely, C_i=S^(1/2)P_i S^(1/2) sum to S. Even if S is not bounded below on E, for b>0 every vector of E_Ci(b) lies in the actual range of C_i (bounded inverse on that upper spectral subspace), hence in S^(1/2)P_i H. These images are algebraically independent because S^(1/2) is injective on E H; no assertion that their closures form a direct sum is made. As above, the row operator from the upper projections has trivial kernel and final support their join, so d_join(b)=sum_i d_Ci(b)=sum_i d_(P_i S P_i)(b), by polar decomposition. This also handles infinite spectral traces.

For arbitrary positive A_i<=S, take common simple spectral lower approximations A_i^(n) increasing to A_i. For each b their upper projections increase to E_Ai(b); joins commute with this increasing limit. Normality gives convergence of the distribution functions. By Stieltjes layer cake for continuous f (or the spectral integral with its nonnegative Stieltjes measure), the trace f-moments increase to the target moment. Each approximate family is dominated by a pinching of S, so its value is bounded by the supremum over those pinchings; taking the limit proves the desired supremum identities. The converse construction remains exact for every partition. We do not claim a single partition dominates an arbitrary nonsimple family at all thresholds in the infinite-dimensional setting, nor a maximum in place of a supremum there.

Section 5 below removes the boundedness assumption using cancellation in the measurable-operator algebra.


## 5. Removing boundedness: exact reduction for every measurable dominator

Let S be positive and tau-measurable in an arbitrary semifinite von Neumann algebra (M,tau). All sums and products in this section are the closed operations in the algebra S(M,tau) of tau-measurable operators. The same convention applies to finite matrix amplifications, with the sum trace. For every fixed finite m the moment and strict-threshold supremum identities of Section 4 hold, without any bound on S.

For the upper bound first replace A_i by increasing bounded simple spectral approximations. The projection selection and bounded row polar argument of Section 4 are unchanged. Only the comparison of Q_i D Q_i with P_i S P_i now involves an unbounded operator: Q_i D Q_i <= Q_i S Q_i, because D<=S and positivity is preserved by compression. Since Q_i<=P_i, the standard singular-value product inequality mu_t(XY)<=||X|| mu_t(Y) for bounded X (and its right-hand analogue) gives mu_t(Q_i S Q_i)<=mu_t(P_i S P_i). Positive-order singular-value monotonicity and the inverse distribution identity prove the required threshold comparison. The normality and layer-cake limits of Section 4 finish the upper bound.

For the converse let E=supp S, let sum P_i=E be any orthogonal partition, and put X_i=S^(1/2)P_i and C_i=X_i X_i^*. These are positive measurable and sum C_i=S. Polar decomposition gives equality of the positive distribution functions of C_i and X_i^* X_i=P_i S P_i. The point that needs a new proof is independence of the upper spectral projections R_i=1_(b,infinity)(C_i) for b>0; it is not legitimate to assume that all their vectors are in the domain of the unbounded S^(1/2).

Use the measurable algebra instead. Its following elementary cancellation property needs no measurability of S^(-1/2): if EY=Y and S^(1/2)Y=0 in the algebra, then Y=0. Indeed multiply the equation on the left by the bounded Borel function s^(-1/2)1_[1/n,n](s) of S. This gives e_n Y=0 with e_n=1_[1/n,n](S). The left support of Y is orthogonal to every e_n, hence to E=sup e_n. Together with EY=Y this forces zero.

Now form the bounded row R=(R_1,...,R_m) on the exterior direct sum with initial coordinate projections diag(R_1,...,R_m). Let K be the kernel projection on that subspace, a projection in M_m(M). For any column (y_i) of K, R_i y_i=y_i and sum y_i=0. Write F_i=C_i^(-1)R_i using the bounded reciprocal spectral cutoff (zero outside R_i). In the measurable algebra,
    
    y_i=R_i y_i=C_i F_i y_i=S^(1/2) P_i S^(1/2) F_i y_i.
    
Consequently S^(1/2)Y=0 for Y=sum P_i S^(1/2) F_i y_i, and EY=Y. Cancellation yields Y=0. Multiplication by each P_i yields P_i S^(1/2) F_i y_i=0, hence y_i=0. Every column of K vanishes. The row R therefore has full initial support diag(R_i); its final support is join R_i. Equality of traces under rectangular polar decomposition gives

    tau(join R_i)=sum_i tau(R_i)=sum_i tau(1_(b,infinity)(P_i S P_i)).

This proves exact equimeasurability of the spectral join with the pinching, even for an infinite trace or unbounded S. Each finite join is measurable by the finite-family theorem. If the admissible A_i are required to be bounded, replace C_i by min(C_i,n), whose ordinary sum is <=S; all strict positive threshold distributions eventually agree, and all continuous nondecreasing f-moments increase to the claimed value. Thus bounded or measurable admissible summands yield identical suprema. QED.

## 6. Exact two-summand threshold envelope on semifinite type-II factors

Let M be a semifinite type-II factor, with faithful normal semifinite trace tau, and let S be positive measurable. Put r=tau(supp S) (possibly infinity). Write mu_t(S) for the usual decreasing generalized singular-value scale, with t>0. For a strict threshold b>0 the sharp supremum of tau(E_(A vee B)(b)), over positive A+B<=S (bounded or measurable), is

    sup ({0} union { k : 0<k<=r, k finite,
       essinf_(0<t<k) (mu_t(S)+mu_(k-t)(S))/2 > b }).

The assertion concerns a supremum, not necessarily an attained value. In particular no equality convention at an atom is hidden in the strict condition.

Necessity for the supremum. If an admissible pair has rank d=tau(E_J(b))>k at threshold b, right-continuity in the projection sense and normality give delta>0 with tau(E_J(b+delta))>k. By Section 5 there is a two-block pinching D=P S P+(E-P)S(E-P), E=supp S, with upper projection at b+delta of trace >k (use sufficiently fine bounded simple approximations of the pair, then their dominating pinching). This projection commutes with P. Using continuous dimension in the type-II factor, cut it to an orthogonal sum of one subprojection in each block having total trace exactly k; call the sum Q. It need not commute with D, but Q D Q>= (b+delta)Q in measurable order. Set T=Q S Q and V=Q(2P-E)Q, a selfadjoint unitary in QMQ. The identity (T+VTV)/2=Q D Q implies VTV>=2(b+delta)Q-T. On the finite trace-k corner, the decreasing signed eigenvalue scale obeys ordinary-order monotonicity, and the scale of -T at t is -mu_(k-t)(T) almost everywhere. Hence

    mu_t(T)+mu_(k-t)(T)>=2(b+delta)  a.e.

Compression singular-value monotonicity gives mu_t(T)<=mu_t(S) for 0<t<k. Therefore k satisfies the displayed strict essential-infimum test. This applies to every finite k below the observed trace, even if the latter is infinite.

Sufficiency for the supremum. Suppose a finite k passes the test with margin delta>0. Let T_n=2^(-n) floor(2^n min(S,n)), positive bounded simple spectral lower approximations, viewed on E. In the type-II factor choose a trace-k projection Q_n by filling the decreasing spectral levels of T_n, splitting a level if needed; if the cutoff falls in the zero level, use the zero level inside E. Then the decreasing scale of Q_n T_n Q_n on (0,k) is exactly mu_t(T_n), including zero values. Partition this trace-k corner into N equal trace ordered quantile blocks, each commuting with T_n (a block may be a sum of pieces of adjacent levels). Replace each block by its smallest occupied spectral value, yielding L_(n,N)<=Q_n T_n Q_n. These values, viewed as a decreasing step function on (0,k), converge almost everywhere to mu_t(T_n) as N tends to infinity: only the finitely many level-boundary points can be exceptional. The equal-trace blocks are Murray-von Neumann equivalent. Exchange first and last, second and penultimate, etc., by a selfadjoint unitary U on Q_n, fixing the middle block if necessary. The two-block pinching (L_(n,N)+U L_(n,N) U)/2 has precisely the corresponding reverse-pair step values, each on trace k/N. Its projection above b tends in trace to at least the Lebesgue measure of {t: (mu_t(T_n)+mu_(k-t)(T_n))/2>b}. Extend the two eigenspace blocks of U to an orthogonal partition of E, using E-Q_n in one block. By positivity and compression comparison the pinching of S has at least this threshold rank. Section 5 produces the same spectral-join distribution, with bounded approximations if desired. Finally the scales mu_t(T_n) increase to mu_t(S) almost everywhere (spectral functional calculus and generalized inverse); the reverse means tend to a value at least b+delta a.e. Thus the supremum is at least k. QED.

## 7. Exact two-summand concave moments in finite type-II support

If 0<r=tau(supp S)<infinity in a type-II factor, then for every continuous nondecreasing concave f with f(0)=0,

    sup_{A+B<=S} tau(f(A vee B))
       = integral_0^r f((mu_t(S)+mu_(r-t)(S))/2) dt.

For bounded S this follows from the classical lower Lidskii majorization theorem for spectral scales in finite von Neumann algebras (Hiai--Nakamura, Math. Z. 195 (1987), 17--27, DOI 10.1007/BF01161595), applied in the finite support corner to S and USU, and the integral concave-majorization inequality. Specifically the reverse-pair scale is majorized by the decreasing scale of (S+USU)/2; no pointwise ordering is asserted. For unbounded S apply the bounded inequality to S_N=min(S,N) for each fixed partition. The pinchings increase in positive order to the pinching of S and converge in measure by continuity of measurable-algebra operations. Their singular-value scales are monotone in N and converge a.e. to that of the limiting pinching by the measure-topology characterization of singular-value convergence. Monotone convergence on both sides extends the bound, allowing infinity. Section 5 transfers it to arbitrary admissible pairs.

For sharpness use the ordered equal-trace quantile construction from Section 6 with k=r. For each n and increasing N, the reverse-pair simple step values converge a.e. to the reverse means of the bounded simple approximation T_n. Fatou and positivity give the lower bound integral for T_n, realized arbitrarily closely by pinching S. Now let n increase; monotone convergence gives the claimed integral. The construction establishes a supremum, and does not require the exact reverse rearrangement of S to be implemented by a unitary. If r=0 both sides are zero. QED.

Source note: the finite-von-Neumann lower Lidskii theorem is classical; the exact published text was not accessible from the available public link, so its use in this last moment corollary should receive a source check during independent review. The strict-threshold theorem in Section 6 does not depend on Lidskii or on this source-access limitation.

## 8. Priority and next directions

The matrix two-summand formula uses the classical lower Lidskii inequality and Karamata, not novel versions of either. Aouichaoui–Lee arXiv:2609.39659 already characterizes spectral-join trace equality by direct-sum ranges; the reduction above uses a threshold-preserving spectral thinning and proves simultaneous distribution domination by a trace-tight partition of a fixed S. Targeted searches 2026-12-01 for spectral supremum, fixed sum, concave trace, pinching and reverse pairing found the original Bourin–Lee arXiv:2606.15624 and the September Grassmann formula, and classical Lidskii references (e.g. Massey–Rios–Stojanoff, Local Lidskii's theorems for unitarily invariant norms, 2018), but no matching fixed-cardinality reduction or closed fixed-two-summand formula. This is scoped priority only. No formal check is claimed.

Next: exact m>=3 fixed-summand threshold or moment optimization; relation to block-compression Horn feasibility; the exact finite-m optimization for m>=3 in diffuse factors. No new original problem count.
