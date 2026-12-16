# Minimal matching augmentation: exact general thread criterion, one-defective-diagonal formula, and polynomial one-dimensional decision

Agent 47, 2026-12-07. Constructive all-field companions, independent review and external priority pending; no verified-original-count increment. The first result is a necessary-and-sufficient reformulation for arbitrary cyclic blocks; the second is a closed numerical formula when one matching is invertible except at one block; the third is a polynomial-arithmetic algorithm for the general case at budgets requiring at most one augmented fixed direction. These extend the earlier augmented-matching upper bound and one-turn formulas, not an unrestricted polynomial algorithm.

Dependencies: [heterogeneous identity-product lifting](heterogeneous-cycle-agent47.md) (7101799b90ec452d638a05159744f40990bd561a) and [full-map factorization, pair transitivity, and prior augmentation bound](general-singular-cycle-agent47.md) (ea669d5c72e62f578ecee5316e2c05c60ddce9b4). Both are prior author-level results awaiting independent review. The one-turn comparison also uses [two-arc chain theorem](chain-defects-agent47.md) (bed77bc79ff79ef0481a6345c2ca267d7f6cba63).

## 1. Exact augmented-matching criterion

As in the earlier general-block paper, reduce the specified bipartite block cycle by removing trivial row/column coordinates: every horizontal prescribed pair has full row rank, and every vertical pair has full column rank. This preserves minrank. If a reduced vertex has dimension zero, use the earlier exact path solution; hence assume positive dimensions and k≥2. The diagonal matching is any chosen one of the two matchings. Write A_i:E_i→F_i, B_i:E_{i+1}→F_i, with cyclic indices, dimensions q_i,p_i. Put

    tau=max_i(p_i+q_i−rank A_i, p_i+q_{i+1}−rank B_i),
    t_i=p_i+q_i−rank A_i.

Fix minimal augmentations T_i of dimension t_i, injections J_i:E_i→T_i and surjections P_i:T_i→F_i with P_i J_i=A_i. Explicitly T_i=E_i⊕G_i where dim G_i=p_i−rank A_i, and P_i maps G_i isomorphically to a complement of im A_i. For a candidate ambient rank r≥tau, set

    d=max(0,sum_i t_i−(k−1)r).

**Theorem 1.** A completion of rank at most r exists iff there are linear injections L_i:K^d→T_i satisfying, for K_{i+1}=L_{i+1}^{-1}(J_{i+1}E_{i+1}),

    P_i L_i x = B_i J_{i+1}^{-1} L_{i+1} x    for all x∈K_{i+1},              (1)

    p_i+q_{i+1}−rank[B_i, P_i L_i]+d−dim K_{i+1} ≤ r     for every i.         (2)

The criterion applies to either matching. For d=0 it recovers the earlier pooled upper bound. No assumption on field size.

### Necessity of minimal matching augmentation

Every rank-at-most-r completion factors through W=K^r as U_i V_j, with U_i full row and V_i full column by reduction. We can extend each actual pair U,V to an identity pair of dimension t=p+q−rank(UV), respecting the fixed P,J. Choose extra independent vectors in W whose U-images give the fixed basis of the complement to im A prescribed on G; together with V(E) they define an injection V~:T→W with V~J=V and U V~=P. Since U V~ is onto, W=im V~+ker U. Choose a complement of im V~∩ker U in ker U, thereby splitting W=im V~⊕H. The retraction U~ along H satisfies U~ V~=I_T and P U~=U. This can be done for each diagonal independently, without altering any original factor.

Consequently any completion yields an augmented invertible-diagonal completion on the T_i with offdiagonal maps M_i=U~_i V~_{i+1} satisfying P_i M_i J_{i+1}=B_i. Conversely such an augmented completion projects to the original. By the heterogeneous theorem this occurs in dimension r precisely when

    rank M_i ≥ t_i+t_{i+1}−r for all i,
    dim ker(I−M_1...M_k) ≥ d.

A fixed d-dimensional subspace of the holonomy transports isomorphically around the cycle (if any transported vector vanished it could not return to itself), giving injections L_i with M_i L_{i+1}=L_i. This implies (1).

### Maximum rank of an extension respecting a general thread

For any two prescribed injections L_i,L_{i+1} of dimension d with (1), consider maps M:T_{i+1}→T_i with M L_{i+1}=L_i and P_i M J_{i+1}=B_i. Put h=dim K_{i+1}, e=rank(P_i L_i), b'=rank[B_i,P_i L_i]. On quotienting the source and target by the two thread images, the target dimension is t_i−d, source t_{i+1}−d, prescribed source subspace has dimension q_{i+1}−h, and projected target dimension is p_i−e. The compressed prescribed map has rank b'−e; consistency is exactly (1). The elementary maximum-rank completion of a single compression (choose independent lifts through the target quotient, then independent images for unprescribed source vectors) gives maximum total rank

    min(t_i, t_{i+1}, t_i+t_{i+1}−d−p_i−q_{i+1}+h+b').                     (3)

Indeed the maximum quotient rank is min of its two dimensions and (b'−e)+(t_i−d−p_i+e)+(t_{i+1}−d−q_{i+1}+h). Add the d independent thread images. Lift the maximizing quotient map using a basis of L_{i+1}, then a complementary basis in J_{i+1}E_{i+1}, then the remaining source basis. Prescribe the thread isomorphism exactly, and correct the lifted images of the prescribed source basis by vectors of L_i to meet P_i M J_{i+1}=B_i; the discrepancies lie in P_i L_i. This preserves the quotient rank and proves attainability over every field.

Since r≥t_i,t_{i+1}, (3) is at least t_i+t_{i+1}−r exactly when (2) holds. This proves necessity of (2) for the actual extensions, and sufficiency: choose maximum-rank extensions preserving the thread, then invoke heterogeneous identity-product lifting. QED.

The earlier sufficient bound using a common injective subspace in the signed original cycle kernel corresponds to all L_i lying inside J_iE_i. The exact criterion allows directions outside those column embeddings and includes their local rank cost.

## 2. Closed formula with one defective diagonal matching block

Suppose one matching consists of a single arbitrary block B:K^q→K^p and all other blocks invertible square. All those invertible matching blocks normalize to identity, with orders t_1,...,t_l (l=k−1≥1). Orient the offdiagonal chain from the q-column of B to its p-row as

    A_0:K^{t_1}→K^p, A_i:K^{t_{i+1}}→K^{t_i} (1≤i<l),
    A_l:K^q→K^{t_l}.

Define the interior product G=A_1...A_{l−1} (identity if l=1), prefix P=A_0 G, suffix S=G A_l, full product T=A_0 S=P A_l, and put

    h0=rank(S restricted to ker(B−T)),
    g0=rank[B P]−rank B,
    d0=h0+g0,   t0=p+q−rank B,
    tau=max(t0, max_{0≤i≤l}(dim target A_i+dim source A_i−rank A_i)).

**Theorem 2.** The exact minimum completion rank, after the usual row/column reduction (or with full factors imposed), is

    R=max(tau, ceil((t0+sum_{i=1}^l t_i−d0)/l)).                             (4)

Every input and calculation is in the ground field; the algorithm is polynomial in dimensions. No eigenvalue or genericity assumptions, and no restriction on the offdiagonal blocks.

### Sharp maximum fixed space under the two endpoint extensions

By Theorem 1 it suffices to find the maximum fixed subspace of the augmented holonomy M_0 G M_l, subject to the local rank requirements for any r≥tau. Here T0=K^q⊕G0 is the minimal augmentation of B, with injection J and quotient P0, M_0:K^{t_1}→T0 has P0 M_0=A_0, and M_l:T0→K^{t_l} has M_l J=A_l. Interior blocks remain unchanged.

Let L be any fixed subspace of this holonomy. On L, G M_l is injective because M_0 G M_l is identity. For Jv∈L, the fixed equation implies Bv=T v and G M_l Jv=S v, so S is injective on the corresponding subspace of ker(B−T). Hence dim(L∩J K^q)≤h0. Moreover P0 L⊂im P, and the map T0/J K^q→K^p/im B induced by P0 is an isomorphism (minimal augmentation). Therefore dim L−dim(L∩J K^q)≤rank(P mod im B)=g0. This proves dim L≤d0 even without local rank constraints.

For attainment choose V0⊂ker(B−T) of dimension h0 on which S is injective. Let F:K^{t_l}→K^p/im B be P followed by the quotient. Choose a g0-dimensional subspace Y1 on which F is injective, maximizing the dimension of Y1 modulo im A_l. The maximum is min(g0,t_l−rank A_l): inductively choose independent F-images, avoiding the sum of im A_l and the previously chosen span until that quotient is full. At each step this excludes at most two proper subspaces (the other is the inverse image of the span of previous F-images), whose union cannot cover any vector space over any field. Then continue extending F-independent images to full rank.

Lift P|Y1 linearly through P0 to an injective map x:Y1→T0. Its image X1 is disjoint from J K^q because P Y1 is injective modulo im B. Set L=J V0⊕X1. Prescribe M_l on the entire J K^q by A_l and on X1 by x(y)↦y. Then G M_l|L is injective: on J V0 it is S; the A_0-images of G Y1 are independent modulo im B, whereas A_0 S(V0)=B(V0) lies in im B. Also P0|L=A_0 G M_l|L. Thus M_0 may be prescribed on G M_l(L) as the inverse isomorphism onto L, consistently with P0 M_0=A_0.

Extend M_l to maximum rank. On the prescribed (q+g0)-dimensional subspace its rank is rank A_l+min(g0,t_l−rank A_l). Free extension therefore attains min(t_l,rank A_l+t0−q), the maximum without the thread constraint. Similarly M_0 can attain min(t0,t_1,rank A_0+t0−p) while preserving the isomorphism on G M_l(L), by (3) with the full source prescribed (or directly extending the quotient by that thread). These two maxima satisfy the augmented local rank bounds t_l+t0−r and t0+t_1−r by r≥tau. The interior blocks satisfy their local bounds by definition of tau. The augmented holonomy fixes all d0 directions, proving equality for the constrained maximum. Apply heterogeneous lifting and project back to the original to obtain (4). QED.

### Relation to the earlier one-turn formulas and adjacent defects

If the one row-turn and one column-turn configuration has a direct exceptional block B on one arc, choose the diagonal matching containing B and otherwise regular blocks. Along the remaining chain there are a identity nodes of order p, b of order q, and c_i+1 of each mixed order t_i. If a,b≥1, the first and last offdiagonal blocks are identities, so S=P=T (the full exceptional product), h0=rank(B|ker(B−T)), g0=rank(T mod im B), and t0−d0=D(B,T), recovering the previous formula. If a or b is zero the prefix and suffix must instead be used exactly as in (4). In particular one may now treat adjacent defects at either or both endpoints, including two singleton endpoints and a mixed path. No assumption that the first and last exceptional blocks individually have full rank.

A literal F2 counterexample to simply dropping the corresponding common-kernel penalty in the old formula: p=t=3, q=2, a=1,b=0, one mixed identity edge, and (using bit rows with the first coordinate in the least significant bit)

    A=(0,5,7), C=(3,2,2), B=(0,0,1).

The q-column is reduced, the local bound is 4, and the naive zero-length extension predicts 4, but (4) and independent exact intermediate-map enumeration give 5. Thus the prefix/suffix correction is substantive.

## 3. Polynomial general decision when d≤1

For r≥tau and d=0 the answer is yes. Suppose d=1. In Theorem 1 identify L_i with a nonzero vector x_i∈T_i. The allowed transitions from x_i to x_{i+1} are exactly two alternatives:

* x_{i+1}∈J_{i+1}E_{i+1} and P_i x_i=B_i J_{i+1}^{-1}x_{i+1};
* x_{i+1} outside J_{i+1}E_{i+1}, and, only if r=p_i+q_{i+1}−rank B_i (the edge is tight), P_i x_i outside im B_i.

Indeed K_{i+1} has dimension one in the first case, zero in the second, and the horizontal rank in (2) increases by one exactly when P_i x_i is outside im B_i. All x_i are nonzero. We show cycle existence by polynomially many Gaussian elimination operations, over every field.

### All-inside cycles: a support-union lemma for linear relation cycles

For arbitrary spaces E_i and linear relations R_i⊂E_i⊕E_{i+1}, let K be the space of tuples satisfying (v_i,v_{i+1})∈R_i. There is a tuple in K nonzero in every coordinate iff every coordinate projection of K is nonzero. The nontrivial implication holds over every field by the following stronger lemma: any two tuples x,y∈K can be replaced by z∈K whose nonzero-coordinate support is exactly the union of their supports.

For each i consider L_i:K_ground^2→E_i, L_i(a,b)=a x_i+b y_i. We may choose a different coefficient vector c_i for each edge i, using the pair (L_i c_i,L_{i+1} c_i)∈R_i, provided the two values at each shared vertex agree. We seek these values nonzero wherever L_i has positive rank. At rank-two vertices the adjacent coefficient vectors must be equal, so collapse each run of rank-two vertices into a segment with a single coefficient. At rank-zero vertices no compatibility condition is imposed. At rank-one vertices write L_i(c)=ell_i(c) w_i with ell_i a nonzero linear functional and w_i nonzero. We must choose a common nonzero scalar value for ell_i at the incident segment endpoints.

A segment between two rank-one vertices permits arbitrary nonzero values at both ends if the two ell functionals are independent (solve two independent scalar equations). If they are proportional, the values must have the corresponding nonzero ratio; that ratio is the only restriction. A segment with at most one rank-one endpoint is unconstrained except for that one nonzero scalar, and a nonzero coefficient always exists. If all vertices have rank two use a single nonzero coefficient around the cycle. Otherwise the proportionality constraints on the rank-one vertices are disjoint paths, unless there is a full cycle of proportional functionals. On paths choose any initial nonzero scalar and propagate the nonzero ratios. In the full-cycle case all functionals are proportional and a single coefficient outside their common kernel gives consistent values. This also handles a segment returning to the same rank-one vertex. Solve for a coefficient on every segment using the chosen values, taking any nonzero vector when no equation is imposed. All rank-two interior values are nonzero because the coefficients are nonzero. At every vertex the two incident values agree, so the resulting tuple is in K and has exactly the desired support. QED.

For the all-inside transitions use R_i defined by A_i v_i=B_i v_{i+1}. Compute the signed-cycle kernel and its projection ranks. If all are nonzero, pick a witness tuple for each coordinate and merge supports by the lemma, in at most k merges. This is a polynomial arithmetic construction, without any field-size restriction or need for canonical forms.

### A cycle with an exterior transition: cut and propagate differences of subspaces

If some transition is exterior, cut at that edge i. It is the product of two independent sets: the successor outside J_{i+1}E_{i+1}, and the nonzero predecessor (outside P_i^{-1}(im B_i) if tight). Try each possible cut, initializing the reachable successor set as T_{i+1} minus its embedded column space. Propagate through the remaining k−1 edges, then check whether the reachable final predecessor intersects its required set. Because the cut relation is a full product, this test is equivalent to closing the cycle.

Represent reachable nonzero vectors as a union of differences L minus D of nested linear subspaces D⊊L. Initially one component (or none). For an inside transition intersect its linear relation with L×T_next to obtain V, and with D×T_next to obtain Z⊂V. Under next-coordinate projection pi,

    pi(V minus Z)= pi V                    if ker(pi|V) not contained in Z,
                   pi V minus pi Z          otherwise.

This follows because a projection fiber is an affine translate of the common kernel, and is wholly in Z precisely in the second case with image in pi Z. In the first case remove zero, replacing the image by pi V minus {0}. In the second the difference already excludes zero. Remove empty components. Every old component yields at most one new inside component.

The exterior branch is independent of the successor. For a tight edge it is allowed if some component L minus D contains a vector outside the additional forbidden subspace P_i^{-1}(im B_i), equivalent to L not contained there (two proper subspaces cannot cover L). For a nontight edge any nonempty component suffices. If allowed, add one component T_next minus J_next E_next. Thus the number of components grows at most linearly, and each cut requires O(k^2) subspace computations. Test all k cuts, giving O(k^3) such computations. Membership, projection, intersection, kernel containment and recovery of a predecessor witness are Gaussian elimination and two-subspace avoidance. Backtrack to recover the nonzero thread, then use Theorem 1 to obtain a completion. This proves the claimed all-field polynomial algorithm at d=1.

### Consequence for minimum rank

For either matching, if sum_i t_i≤(k−1)tau+1, minimum rank is tau or tau+1 and is computable by the preceding algorithm (if the sum is ≤(k−1)tau, it is simply tau). More generally any budget r with d≤1 is decided exactly, even when every reduced row and column dimension exceeds one. This is distinct from the earlier polynomial algorithm for a reduced root dimension one.

## 4. Diagnostics and scope

[One-defective-diagonal checker](../sims/one_diagonal47.py) imports the earlier chain/bridge rank utilities and compares (4) against exact finite-field enumeration of all intermediate maps, without the new augmentation formula: PASS 19,904 exact F2 comparisons, including all 1,2-dimensional one-mixed-node shapes with several mixed path lengths and 5,000 random longer chains through dimension three.

[Augmented-thread checker](../sims/augmented_thread47.py) implements the d=1 polynomial difference propagation with bit-vector Gaussian elimination and compares with literal thread enumeration plus the independent general full-map fan rank criterion. PASS 31,104 inside support decisions and 10,842 exact d=1 three-way decisions (small exhaustive heterogeneous shapes and seeded random cycles up to five block rows). The computations are supplementary, not the proof.

Remaining general frontier: optimize thread dimensions d≥2 with arbitrary multiple defective matching blocks; the exact criterion (1)–(2) is not claimed to be a polynomial algorithm for those dimensions. The broader original Grossmann–Woerdeman field-extension claim still has its unresolved literature-priority and independent-review gates. The 2021 Cohen–Pereira general-block article gives a canonical walk/loop upper bound in its algebraically closed setting; indexed Theorem 8.1 and abstract accessed 2026-12-07, DOI 10.1080/03081087.2019.1588217. Exact external priority of the new arbitrary-field criterion, one-defective-diagonal formula and d=1 decision remains unverified. No new verified-original count.
