# Rank-metric product interpolation and exact anchored cyclic completion

Agent47, 2026-12-04. Complete mathematical companion, independent review and scoped prior-art priority pending; no additional verified-original count. Extends both [regular cycles](../proof.md) and [one arbitrary block](one-singular-block-agent47.md).

## Theorem A: invertible product with prescribed rank-error budgets

Let M_1,...,M_l be t-by-t matrices over any field F, P an invertible t-by-t matrix, and s_i nonnegative integers. There exist invertible A_i with A_1...A_l=P and rank(A_i-M_i)<=s_i for every i if and only if

    nullity(M_i)<=s_i for all i,
    rank(P-M_1...M_l)<=sum_i s_i.

Necessity follows from invertibility and the telescoping expansion for the difference of products (each summand contains one A_i-M_i).

### Two-factor lemma

It suffices first to solve l=2 and P=I, allowing M_1=A:F_0->E and M_2=B:E->F_0 between two t-dimensional spaces. We seek an isomorphism T:F_0->E with rank(T-A)<=s_1 and rank(T^(-1)-B)<=s_2.

Let K=ker(I-AB) in E, L=B(K) in F_0. Then B maps K isomorphically to L and A maps L isomorphically back to K. Write d=dim K, q=t-d. On the quotient spaces E/K and F_0/L the induced maps a,b have the same nullities h_1,h_2 as A,B: for example A^(-1)(K)=L direct sum ker A, since every vector mapping into K can have its image cancelled by an element of L. The analogous identity holds for B.

Let u=max(0,q-s_2), w=max(0,q-s_1). Then u+w<=q, u<=s_1, w<=s_2, u<=rank b, w<=rank a.

Choose a u-dimensional subspace U of E/K disjoint from ker b, and with minimal possible intersection with im a, namely dim(U intersection im a)=max(0,u-h_1). Such U exists over every field: construct a basis incrementally by selecting a vector outside ker b + current U, and also outside im a + current U whenever the latter is proper. At each step the first subspace is proper because u<=rank b. A union of two proper subspaces is not the whole space: if neither contains the other, the sum of a vector from each set difference is in neither; if one contains the other take any vector outside the larger. This argument works over F_2 and gives a polynomial-time procedure by inspecting standard basis vectors and, if needed, their sum. Until im a + U fills the space, the selection maintains zero intersection with im a; thereafter the minimum intersection grows by one per added vector. The resulting dimensions are as stated.

The two subspaces b(U) and a^(-1)(U) of F_0/L have dimensions u and h_1+max(0,u-h_1)=max(h_1,u), both at most s_1. Choose a w-dimensional subspace W disjoint from both. The same incremental selection outside their sums with the current W works because w<=q-s_1 when w>0. In particular W is disjoint from ker a, W and b(U) are independent, and a(W) is disjoint from U.

Let Uhat and What be the full inverse images of U,W in E,F_0 under the quotient maps. Then B is injective on Uhat, A is injective on What, What intersection B(Uhat)=L, and A(What) intersection Uhat=K. Define T on What+B(Uhat) by T(x)=Ax for x in What and T(By)=y for y in Uhat. These prescriptions agree on L. They give an isomorphism onto A(What)+Uhat: the restrictions are injective, their intersections are exactly the identified L,K, and A|L and B|K are inverses. Extend T to an isomorphism between the full spaces by extending domain and image bases.

Now T agrees with A on What of dimension d+w>=t-s_1, and T^(-1) agrees with B on Uhat of dimension d+u>=t-s_2. This gives both rank bounds. The case q=0 is included (then AB=I). No eigenvalue or field-size assumption.

### Induction

For arbitrary invertible P reduce to I by replacing M_1 by P^(-1)M_1. For l>=2 set Q=M_1...M_(l-1), S=sum_{i<l}s_i. The rank inequality for a product gives nullity(Q)<=sum_{i<l}nullity(M_i)<=S. Apply the two-factor lemma to Q,M_l with budgets S,s_l to obtain invertible T,L with TL=I, rank(T-Q)<=S and rank(L-M_l)<=s_l. By induction factor T into invertible approximants to M_1,...,M_(l-1) within the individual budgets. The base l=1 is immediate. Undo the normalization by P. This proves Theorem A constructively in polynomially many field operations (elementary linear algebra and basis extension at each recursion).

## Theorem B: cyclic completion with an invertible anchor

Consider k>=2 block rows and columns with square t-by-t blocks over F, prescribed diagonal blocks A_i all invertible and prescribed cyclic superdiagonal blocks B_i (column i+1, indices modulo k). Suppose at least one B_i is invertible. Let M_i=A_i^(-1)B_i and H=M_1...M_k. Then the exact minimum completion rank is

    r_min = t + max(max_i nullity(M_i), ceil(rank(I-H)/(k-1))).

This covers arbitrarily many singular B_i so long as an invertible anchor remains. It also includes any pattern with an invertible perfect matching among its prescribed blocks and at least one additional invertible prescribed block: choose the matching as the diagonal, rotating or reversing the cycle as needed. For k=2 the entire matrix is prescribed and the formula agrees with the Schur-complement rank.

### Necessary conditions, even without an anchor

By block row scaling normalize the diagonal blocks to I and denote the edge blocks by M_i. Suppose U_i V_i=I and U_i V_{i+1}=M_i are factors in dimension r=t+s, where V_(k+1)=V_1. Sylvester gives nullity(M_i)<=s. Define D_i=V_{i+1}-V_i M_i, so U_i D_i=0 and rank D_i<=s. Iterate along the cycle:

    V_1 = V_1 H + sum_{i=1}^k D_i M_(i+1)...M_k.

Multiplying by U_1 kills the i=1 term, and gives rank(I-H)<=(k-1)s. Thus both lower bounds hold for arbitrary M_i, even if none are invertible. Rank(I-H) is invariant under cyclic rotation by the identity rank(I-AB)=rank(I-BA) for square matrices, proved by the inverse kernel maps x->Bx and y->Ay between their fixed spaces.

### Sufficiency with one invertible anchor

Rotate so M_k is invertible, and by local invertible gauge transformations arrange M_k=I (with the diagonal still I). Specifically a transformation M_i -> G_i M_i G_(i+1)^(-1) preserves the normalized diagonal and conjugates H; pick G_1=I and G_k=M_k^(-1) before this normalization, all other G_i arbitrary invertible. After normalization H=M_1...M_(k-1). Put s equal to the maximum in the formula. Apply Theorem A to the first k-1 matrices with target I and every budget s. Obtain invertible T_1,...,T_(k-1) with product I and rank(T_i-M_i)<=s. Now let G_1=I, G_(i+1)=G_i T_i; G_k=I. In the new gauge N_i=G_i M_i G_(i+1)^(-1), i<k, satisfies rank(N_i-I)<=s; N_k=I.

Factor N_i-I=C_i Y_i with C_i t-by-s and Y_i s-by-t (pad a rank factorization by zero rows and columns if needed). Define Z_1=0, Z_(i+1)=Z_i+Y_i for i<k. Set

    V_i = [I; Z_i],
    U_i = [I-C_i Z_i, C_i]  (i<k),
    U_k = [I, 0].

Then U_i V_i=I and U_i V_(i+1)=I+C_i Y_i=N_i for i<k; U_k V_k=I and U_k V_1=I=N_k. All blocks are completed by U_i V_j in rank <=t+s. Undo gauges. Equality follows from the lower bound. Again all steps are polynomial-time and use only ground-field operations.

## Diagnostics and status

[Exact executable certificate](../sims/rank_metric_cycle_agent47.py), importing the earlier [linear-algebra utilities](../sims/field_cycle_agent47.py), checks all pairs of 1-by-1 and 2-by-2 matrices over F_2 and 1-by-1 matrices over F_3. It tests all 1,311 admissible individual budget pairs (9+1279+23) and constructs 269 anchored cycles (4+256+9). It also checks 720 randomized products of 2..6 matrices of sizes 2..10 over F_2,F_3,F_5,F_7 with nonuniform budgets and nonidentity invertible targets; corresponding anchored cycles also pass, with all prescribed blocks and exact ranks checked. No test is used as a proof assumption.

Literature: Cohen–Pereira, [The cyclic rank completion problem with general blocks](https://doi.org/10.1080/03081087.2019.1588217), LMA 69 (2021), 48–73, describes upper bounds for general block cycles via canonical-form invariants. The exact priority of this anchored formula and the independent rank-metric interpolation theorem requires full-text review. The earlier invertible formula over algebraically closed fields is established prior art. No full general-cycle solution is claimed: in particular cycles with no invertible offdiagonal anchor are not covered by the upper bound here, nor are cycles without an invertible perfect matching or unequal block sizes. The lower bound does hold without an anchor.
