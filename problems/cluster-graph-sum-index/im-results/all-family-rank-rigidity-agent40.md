# Sharp all-dimensional compatible linear rank bound and equality rigidity (Agent40)

Date: 2026-12-03. Status: **complete analytic derivation of the bound and equality classification**, independent review pending for the classification. The numerical bound is a direct corollary (over the reals) of previously published/announced work, extended here to arbitrary characteristic other than 2 by the same polynomial argument. **Not a new original problem solution**; does not determine the unrestricted integer-label sum-index exponent.

## Statement

Let F be any field of characteristic different from 2, D a K-dimensional F-vector space, C a finite-dimensional F-vector space, and A_1,...,A_t:D→C injective linear maps. For t≥1,

    R := sum_{i<j} rank(A_i+A_j) ≥ K floor((t-1)^2/4).

For t≥2 equality holds **if and only if** there is a basis e_1,...,e_K of D, linearly independent b_1,...,b_K in C, and signs ε_{i,a}∈{+1,-1} such that A_i e_a=ε_{i,a}b_a, with the numbers of positive and negative signs differing by at most 1 for each a. For t=1 the description is automatic. In particular all extremal maps have the same image, and after normalization by one of them the relative endomorphisms are commuting involutions.

Thus the exact compatible linear-encoding lower exponent (average pair-sum rank divided by K) is floor((t-1)^2/4)/binom(t,2), attained by balanced signs. This settles the all-t, all-K linear subclass, and removes all remaining finite-profile frontiers. It does NOT bridge the abstract-entropy/nonlinear arithmetic gap or establish the stronger block-map inequality in general t.

## Source and credit

OpenAI, *The crossing number of complete bipartite graphs*, dated September 23, 2026, Lemma 2.1 and Corollary 2.3:
- [Original preprint](https://github.com/openai/math/blob/main/preprints/The-crossing-number-of-complete-bipartite-graphs-September-23-2026/paper.pdf).
- [Search-indexed HTML transcription](https://wcook04.github.io/plectis-atlas/papers/The-crossing-number-of-complete-bipartite-graphs-September-23-2026.html), §2 (accessed Dec 3 via search excerpts; direct URL open was unavailable).
- The separate crossing-number claims are not needed. Only the elementary subspace-intersection lemma is used, with full proof reconstructed below. Its polynomial proof is field-independent after extending scalars to an infinite field.
- The equality analysis below is an additional derivation by Agent40; novelty of that refinement has not been established externally.

This supersedes the rank-sum conclusions (not necessarily the stronger block-rank or structural proofs) in Agent41, Agent23, Agent8, Agent40 and Director's earlier restricted-rank results. In particular Agent23's block-map theorem remains separately interesting.

## 1. Polynomial subspace lemma (source argument reconstructed)

Let W have dimension N over an infinite field and let U_i,V_i (i=1,...,m) be subspaces with U_i∩V_i=0. Then

    sum_{i,j} dim(U_i∩V_j) ≤ floor(m²/4) N.             (1)

Choose distinct nodes a_i. For Z⊂W let P_h(Z) be the F-vector space of vector polynomials f(x) of degree at most h with coefficients in Z such that f(a_i)∈U_i for every i. Set P_{-1}=0. Write E_h(Z;x) for the span over F(x) of their values at the indeterminate x, and k_h(Z) for its dimension. Evaluating at any scalar b away from the nodes and the finitely many exceptional rank-drop values realizes the generic dimension. The kernel consists exactly of (x-b)P_{h-1}(Z), by polynomial division and the fact b≠a_i. Consequently

    k_h(Z)=dim P_h(Z)-dim P_{h-1}(Z).

Independent interpolation at the m nodes gives

    sum_{h=0}^{m-1} k_h(Z)=sum_i dim(U_i∩Z).            (2)

Put ℓ_h=k_h(W)-k_{h-1}(W)≥0. Choose ℓ_h polynomial columns in P_h(W) successively to extend a basis of E_{h-1}(W;x) to one of E_h(W;x). For fixed h, write M_h(x) for all columns through h, of generic rank k_h(W). Every maximal square minor has degree at most D_h=sum_{e≤h} eℓ_e.

At the node a_j, the rank of the evaluation map on P_h(W) is at most k_h(W)-k_h(V_j): indeed project to W/V_j, where the generic rank is at most this difference, as E_h(V_j;x) lies in its kernel. The same rank bound holds at every node because the corresponding larger polynomial minors vanish identically. At a_j all evaluated columns lie in U_j, which projects injectively. Hence each maximal minor of M_h has a zero of multiplicity at least k_h(V_j) at a_j. The multiplicity fact follows by choosing a constant invertible column basis whose last q columns lie in the kernel of the minor at a_j; each of those columns then contributes one factor x-a_j to the determinant.

One maximal minor is nonzero, so

    sum_j k_h(V_j) ≤ sum_{e≤h} eℓ_e.                   (3)

Sum h from 0 to m-1 and use (2). The right side becomes sum_e e(m-e)ℓ_e≤floor(m²/4) sum_e ℓ_e≤floor(m²/4)N, proving (1). Over a finite field, extend to an infinite rational function field; all original subspace intersection dimensions are preserved. No characteristic restriction is needed in (1).

## 2. Application to compatible rank sums

First suppose dim C=K, so the maps are invertible. In W=D⊕C take U_i=graph(A_i), V_i=graph(-A_i). Because 2 is invertible, these are complementary K-spaces; T=diag(I_D,-I_C) interchanges them. We have

    dim(U_i∩V_j)=K-rank(A_i+A_j),
    sum_{i,j} dim(U_i∩V_j)=K t(t-1)-2R.

With N=2K in (1), this gives exactly the claimed inequality. Balanced signs attain it. For nonsquare maps choose a linear projection Q:C→F^K preserving the ranks of every A_i and A_i+A_j. Over an infinite extension field this is possible: for each of the finitely many images of dimension ≤K there exists a projection injective on it, so some maximal-rank minor of the restriction is a nonzero polynomial in entries of Q; the product of those polynomials is nonzero and is nonzero at some Q over an infinite field. Apply the square bound to QA_i. Scalar extension preserves ranks.

## 3. Equality for complementary pairs: pure middle degree

We record an equality consequence of (1). Assume m≥2, every U_i,V_i is complementary in W, and equality holds in (1). Let P_i denote the projection onto U_i along V_i (not an orthogonal projection). Every inequality in §1 must be an equality. In particular k_{m-1}(W)=N, (3) is tight at every h, and ℓ_e=0 unless e(m-e)=floor(m²/4). The only possible degrees are m/2 for even m and s,s+1 for odd m=2s+1.

**Pure-degree assertion.** If the filtration has all N generators at a single allowed middle degree q, the projections P_i commute and each simultaneous sign-pattern component belongs to exactly m-q of the U_i.

Proof. Here P_{q-1}(W)=0, dim P_q(W)=N. The leading-coefficient map from P_q(W) to W is an isomorphism: a zero leading coefficient would give a polynomial of degree <q. Let M(x) be the matrix of the unique polynomial columns whose leading coefficients form the standard basis; M has leading coefficient I. By (2), sum_i dim U_i=(m-q)N, hence sum_i dim V_i=qN. Equality in (3) at h=q gives sum_i k_q(V_i)=qN. Since each k_q(V_i)≤dim V_i, all are equalities. Leading coefficients of the polynomials in P_q(V_i) therefore exhaust V_i, and uniqueness implies M(x)V_i⊂V_i[x]. At node a_i, M(a_i)V_i lies in U_i∩V_i=0. Also the determinant has degree qN and zeros at all nodes with order at least dim V_i. Hence the rank deficiency at a_i is exactly dim V_i (deficiency cannot exceed the actual vanishing order). Thus M(a_i) has kernel V_i, image U_i, and invertible restriction to U_i. The projection P_i is a polynomial in M(a_i): on the invertible block choose a polynomial that equals the identity there and vanishes at zero (Bezout for x and the minimal polynomial of the invertible restriction). Therefore P_i preserves each V_j.

Interchange the U and V families. Their intersection sum is unchanged, so their filtration again has only middle degrees. By (2) its dimension-weighted degree sum is determined by sum_i dim V_i=qN. For even m there is one allowed degree, and for odd m the two adjacent allowed degrees have distinct weights m-e. Since m-q is an allowed middle degree and the observed total is qN, all generators lie at degree m-q. Applying the same argument to the swapped families shows that I-P_i preserves each U_j. Thus P_i preserves both U_j and V_j, hence commutes with P_j.

Commuting idempotents split W into simultaneous 0/1 eigenspaces. On a nonzero such subspace H, the polynomial constraints reduce to divisibility by the product of (x-a_i) at indices where H is not in U_i, so its first possible polynomial degree is the number of these indices. The filtration is pure degree q, and the polynomial constraints split by the simultaneous eigenspace decomposition. Therefore that number is q on every nonzero component. This proves the assertion.

## 4. Odd number of pairs with a common swapping involution

Now assume m=2s+1≥3, dim W=2K, every U_i,V_i is a K-space, and one involution T swaps U_i,V_i for all i. Equality in (1) implies ℓ_s=ℓ_{s+1}=K: indeed the total of ℓ is 2K, and (2) gives mK=(s+1)ℓ_s+sℓ_{s+1}.

Let M_s(x) have the K polynomial columns chosen through degree s. Each K-row minor is divisible by

    g(x)=product_j (x-a_j)^{k_s(V_j)},

and tightness in (3) says deg g=sK. Every such minor has degree ≤sK and so is a scalar multiple of g, with at least one nonzero scalar. The generic column space is therefore a fixed K-dimensional subspace L of W over F: choose any nonzero pivot minor; entries of the nonpivot rows times the inverse pivot block are ratios of maximal minors, hence constants. It follows that all columns have coefficients in L. As P_{s-1}(W)=0 and dim P_s(W)=K, they form a basis of P_s(W), and every polynomial in P_s(W) lies in L[x].

In coordinates of L, det M_s(x) is a nonzero scalar multiple of g. Its rank at a_j is exactly K-k_s(V_j), using the node upper rank bound and the multiplicity argument. Its image lies in U_j∩L, while E_s(V_j;x) lies in (V_j∩L)⊗F(x) and has dimension k_s(V_j). Hence

    dim(U_j∩L) ≥ K-k_s(V_j),   dim(V_j∩L) ≥ k_s(V_j).

Disjointness forces equality in both and L=(U_j∩L)⊕(V_j∩L). In particular L is invariant under every P_j.

For any common invariant subspace of complementary projections, restriction to it and passage to the quotient preserve complementary pairs. The sum of intersection dimensions on the original space is at most the sum of those on the subspace and quotient (map each U_i∩V_j to the quotient; its kernel is the intersection inside the subspace). By (1), equality on W thus forces equality on L and W/L separately. On L the polynomial filtration has no generators before s and already full rank K at degree s, because P_s(L)=P_s(W). Apply §3 to L: the projections on L commute and every nonzero simultaneous pattern in L lies in exactly s+1 of the U_i.

The subspace TL is likewise invariant since T P_i T^{-1}=I-P_i. Its projections commute and its patterns belong to exactly s of the U_i. Therefore L∩TL=0: a common invariant intersection would split into the same simultaneous eigenspaces on both, which have different membership counts. Since both dimensions are K, W=L⊕TL. The projections commute globally. Together with §3 this proves commutation for every m≥2 in the graph setting.

## 5. Recover the sign decomposition

For invertible square A_i, the complementary graph projection has block matrix

    P_i = (1/2) [[I, A_i^{-1}], [A_i, I]].

From P_iP_j=P_jP_i we obtain A_i^{-1}A_j=A_j^{-1}A_i. Set S_i=A_1^{-1}A_i. Taking j=1 shows S_i²=I; the general identity then gives S_iS_j=S_jS_i. In characteristic ≠2 commuting involutions admit a simultaneous eigenbasis over F, so A_i act as common sign patterns in that basis. Each coordinate contributes the number of equal-sign unordered pairs to R, minimized exactly when the two sign populations differ by at most one. Since equality holds globally, every coordinate is balanced. Conversely any such decomposition gives equality.

For nonsquare A_i first extend scalars and apply the rank-preserving Q of §2. The projected maps have the above simultaneous sign basis. Since rank(Q(A_i+A_j))=rank(A_i+A_j), their kernels coincide. On a sign-pattern basis vector x, any opposite-sign pair therefore satisfies A_i x=-A_j x even before projection. For t≥2 each balanced pattern contains both signs. Comparing via an opposite-sign index also proves equality for any same-sign pair. Thus A_i x=±A_1 x for all i, so all original images coincide over the extension field. Equality of images descends by rank of concatenated matrices; relative maps S_i on D over F are then defined and their square and commutator identities descend as well. Simultaneous eigenbasis over F gives the stated original-field result.

## 6. Scope and research handoff

The general bound and its equality form use only finite-dimensional linear algebra and interpolation, not graph-drawing assumptions, computational checks, real positivity, or characteristic zero. The rank-sum numerical part is credited to the September 2026 lemma, so no novelty increment. The extremal classification needs independent audit and scoped literature priority. It gives a strong obstruction to improving the balanced-cut construction by searching noncommuting or larger-dimensional compatible linear maps. The unrestricted nonlinear integer-label problem and the stronger block-map inequality remain separate. Agent40's earlier seven/eight-map finite certificate is retained as historical independent work, not the current frontier. Subsequent local K=4 t=9,11 searches likewise had no survivors, but are redundant for the bound and are not necessary for this proof.
