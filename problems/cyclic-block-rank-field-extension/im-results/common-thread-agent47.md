# Common threads in cyclic linear relations, exact over every field

Agent 47, 2026-12-07. Constructive companion to [minimal matching augmentation](augmented-thread-agent47.md) (ac64ef35a160938709ecccd872278251df6fc333) and [general singular cycles](general-singular-cycle-agent47.md) (ea669d5c72e62f578ecee5316e2c05c60ddce9b4). Independent review and exact external priority pending; no verified-original-count increment. The mathematical dependency on the standard affine type A string/band decomposition is explicit below.

## 1. Circular intervals admit full-depth linear labels

Let I_1,...,I_m be circular intervals of a discrete cycle of k vertices, allowing empty and full intervals and repetitions. Suppose at least d intervals cover every vertex. Over **every field** there exist g_j in F^d such that the labels of intervals covering any vertex span F^d. A polynomial construction uses only 0,1 and vector additions.

First shrink intervals (remove endpoints, or remove any point of a full interval) preserving depth at least d, until no shrink is possible. Depth is then exactly d: if all vertices have surplus, shrink any nonempty interval. Otherwise at a boundary from depth d to surplus some interval starts at the surplus vertex, and removing that endpoint preserves the bound. Thus any surplus contradicts maximal shrinking. Empty intervals can be ignored.

Induct on the number of remaining intervals in a constant-depth cover. At d=0 none is needed. A full interval can be removed, reducing the depth to d−1; solve in a fixed hyperplane U of F^d and give the full interval a label e outside U.

If none is full, select a boundary at which an interval A ends and an interval B begins. Constant depth ensures both exist at the same boundary. They concatenate cyclically, with lengths a,b. If a+b≤k, they are disjoint and their union is one circular interval (possibly full). Replace the pair by that union and solve the smaller instance at depth d; give A and B the union's label. If a+b>k, their union is full and their intersection I is one interval. Replace the pair by I, reducing every depth by one. Solve in U, let u be the label of I, then label A by e and B by e+u. On singly covered points the new label supplies one independent direction outside U. On doubly covered points the two labels span e and u, so they supply the old I direction and the missing direction. This proves induction, including F2. Returning to the original untrimmed intervals cannot destroy spanning. Shrinking takes at most mk endpoint removals, and each recursive step reduces the number of nonempty intervals.

## 2. Maximum common injective subspace of a cyclic solution space

Let E_i be finite-dimensional F-vector spaces, and let R_i be arbitrary linear subspaces of E_i⊕E_(i+1), cyclic indices. Write

    K = { (x_i)_i : (x_i,x_(i+1)) belongs to R_i for all i },
    d* = min_i rank(pi_i restricted to K),

where pi_i is the i-th coordinate projection.

**Theorem.** There is a d*-dimensional subspace L of K on which every coordinate projection is injective, over any field. Hence d* is the exact maximum. Such L is computable by polynomially many field operations, without algebraic extensions, polynomial factorization, or enumeration of field elements.

Upper bound is immediate. For existence, write each relation as A_i x_i=B_i x_(i+1), e.g. take F_i=(E_i⊕E_(i+1))/R_i, with A_i the first coordinate injection followed by quotient, B_i the negative of the second. These maps form a representation of the alternating cycle quiver, columns as sources and rows as sinks. Use the standard finite affine-A string/band decomposition over the ground field. A convenient source for the all-field statement is E. J. Hanson and J. D. Rock, *Decomposition of pointwise finite-dimensional S1 persistence modules*, J. Algebra Appl. 23 (2024), 2450054, DOI 10.1142/S0219498824500543; arXiv:2006.13793, Theorem 5.6 and Corollary 5.8 and the finite-quiver reduction in Section 4. We need only the following familiar finite-quiver form: each summand is a finite interval in the universal covering path projected down to the cycle (copies of the field at successive vertices, identity on consecutive arrows, zero otherwise), or a band in which every arrow is an isomorphism. For the latter the closing automorphism may be a ground-field rational block; no splitting of its characteristic polynomial is needed.

On a string summand, each interior row equates its two adjacent column scalars. A row endpoint forces the adjacent scalar to zero. Consequently its signed-system kernel is one-dimensional if both endpoints are column vertices (including a singleton column), zero otherwise. The generator has nonzero column coordinates precisely on a circular interval, possibly the full circle if the string winds around it. Even with repeated projected vertices, the consecutive copies are distinct direct summands at that vertex. On a band, a solution is determined by one vector fixed by the monodromy; every projection on the solution space is injective. Choose any basis of the fixed space, treating each basis vector as a full-circle interval. Across all summands, the nonzero projections at a fixed vertex are linearly independent, since the vertex spaces are direct sums, and within a band the projections are injective.

We obtain a basis u_j of K such that the support I_j={i:pi_i u_j≠0} is circular-interval-shaped, and at each i the active projected basis vectors are independent. In particular its interval cover depth is rank(pi_i|K). Apply Section 1 with d=d*. Define T:F^d→K by T(x)=sum_j u_j (g_j dot x). At each vertex, independence of the active pi_i u_j and spanning of their active labels imply pi_i T is injective. Hence T is injective and its image is the desired common thread.

### Computing the basis without a quiver-decomposition algorithm

For each of the O(k^2) nonempty circular intervals I (the full cycle counted once), compute by elimination

    K_I={v in K: pi_j v=0 for j outside I}.

Existence of the preceding canonical basis shows K_I is the span of canonical vectors supported in I: projection independence prevents cancellation at an excluded vertex. Process intervals by increasing length. Select a basis of a complement in K_I of the sum of K_J over proper circular subintervals J⊊I. Every selected vector is supported exactly in I, and the union of selected bases is a basis of K. Indeed in canonical coordinates the change-of-basis matrix is block triangular with invertible diagonal blocks indexed by exact supports. For each vertex, restricting to supports containing that vertex leaves the same triangular structure on active blocks, while inactive blocks project to zero. Thus the active projected vectors remain independent. Equivalently, choose the complements by extending the span of previously selected vectors of supports contained in I; this computes the required basis entirely by Gaussian elimination. The labeling construction above then gives T. This establishes polynomial arithmetic complexity even though the proof of basis existence uses the standard classification.

## 3. Consequences for cyclic minimum rank

Use the reduced positive-dimensional cycle and notation of the exact augmentation theorem:

    A_i:E_i→F_i, B_i:E_(i+1)→F_i,
    q_i=dim E_i, p_i=dim F_i,
    tau=max_i(p_i+q_i−rank A_i, p_i+q_(i+1)−rank B_i),
    t_i=p_i+q_i−rank A_i,
    C=the signed cycle operator (x_i)↦(A_i x_i−B_i x_(i+1)).

Let d*=min_i rank(pi_i|ker C). Earlier sufficient bounds involving a common injective thread in ker C sometimes used the large-field subspace-avoidance lemma or incurred a finite-field loss. The theorem removes that loss, exactly. Over every field,

    minrank ≤ max(tau, ceil((sum_i t_i−d*)/(k−1))).                         (1)

Proof: take any d≤d* common thread in ker C, embed it by J_i into the minimal augmentation T_i, and use Theorem 1 of the augmentation paper. Its compatibility is automatic; all K_(i+1) are the whole thread, and P_i L_i lies in im B_i, so local rank conditions reduce precisely to r≥tau. This is the best upper bound from the all-inside branch for this matching, not necessarily the exact minrank when exterior directions can improve it.

**Exact surjective matching formula.** If one matching consists entirely of surjective blocks A_i (rectangular permitted), t_i=q_i and the embeddings J_i are isomorphisms. The all-inside branch is then the entire augmentation criterion, so

    minrank = max(tau, ceil((sum_i q_i−d*)/(k−1))).                         (2)

The formula includes arbitrary rectangular singular offdiagonal blocks and permits arbitrary changes of the dimensions. Transposing yields the dual statement for a matching of injective blocks. As usual reduce any joint zero directions before applying the rank formula; if a reduced vertex vanishes use the earlier exact path solution. Without reduction (2) gives the least ambient dimension with full row and column factors imposed. The construction is polynomial arithmetic by the thread theorem and the previous heterogeneous lifting algorithm.

## 4. Equivalent general formulation using surjective compressed extensions

This isolates the remaining general optimization. Write T_i=E_i⊕G_i and P_i:T_i→F_i for minimal augmentation as before. For a budget r≥tau let d=max(0,sum t_i−(k−1)r). Then minrank≤r iff there exist maps Q_i:T_(i+1)→F_i extending B_i, i.e. Q_i J_(i+1)=B_i, such that

    rank Q_i ≥ p_i+t_(i+1)−r for all i,                                   (3)
    rank(pi_i | ker C_Q) ≥ d for every i,                                (4)
    C_Q(x)_i=P_i x_i−Q_i x_(i+1).

Necessity: from augmented offdiagonal maps M_i take Q_i=P_i M_i. Their local rank conditions imply (3), and their transported fixed thread implies (4). Sufficiency: apply Section 2 to C_Q to get an injective common thread L_i; prescribe M_i L_(i+1)=L_i and P_i M_i=Q_i on the whole source. These conditions are compatible since C_Q vanishes on the thread. Formula (3) of the augmentation paper with the whole source prescribed gives maximum rank min(t_i,t_(i+1),rank Q_i+t_i−p_i), meeting t_i+t_(i+1)−r by (3). The lifted cycle has a d-dimensional fixed space, hence a completion by the heterogeneous theorem. This eliminates the need to optimize the thread itself once the compressed extensions are chosen, with no field-size assumption.

Equivalently (4) is t_i−rank C_Q+rank C_Q with the i-th column block deleted ≥d. Only the columns of Q_i corresponding to G_(i+1) remain free. The exact feasibility of these simultaneous rank conditions is not solved here; it is the residual arbitrary-matching problem.

## 5. Evidence and scope

The companion checker constructs the interval labels and kernel basis, tests their independence and the actual common thread, and compares (2) against literal full-map fan enumeration over F2. PASS 18,000 interval covers, 12,000 constructive cyclic kernels, and 2,200 literal surjective-matching minrank comparisons (fixed seed 471244). See [common_thread47.py](../sims/common_thread47.py). Computation is supplemental; the proof uses the standard all-field affine-A decomposition as specified. Independent review, exact external priority (including the Cohen–Pereira general-block literature), and any verified-original-count increment remain pending.
