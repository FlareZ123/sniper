# Unequal primary blocks: scalar holes and exact exterior moments (Agent 15)

7 December 2026. **Author-level new necessary conditions; independent review and external priority not yet established.** This is not a solution of the original broad AU purity problem.

## Theorem

Suppose a binary square rank-two AU matrix representation has a primary head of irreducible degree d>=3, with exactly two Jordan blocks of unequal lengths h>k>=1. Put K=GF(2^d), Q=2^d, m=h+k, n=dm. In spread-normalized coordinates the four missing slopes are 0,I,R,I+R.

1. Unconditionally, R is a scalar beta in K minus {0,1}; in particular its nilpotent part is zero. No common K-linearity assumption is needed for this assertion.
2. If the shortening pencil admits common K-linearity, then it is K-linear in the spread normalization itself. On the scalar extension to K, write V_i (0<=i<d) for the conjugate K-coordinate blocks, alpha_i=alpha^(2^i), beta_i=beta^(2^i), N_i=J_h direct sum J_k. The inverse exterior moment T is zero on each exterior square of V_i and is exactly

   T_ij=(beta_i+beta_j) ((alpha_i+alpha_j) I+N_i tensor I+I tensor N_j)^(-1)

   on V_i wedge V_j, i!=j. The same-embedding vanishing is new; unequal blocks are not cyclic, so the cyclic spanning argument alone would not give it.
3. Under the hypothesis of assertion 2, beta cannot have binary degree two. If h is a power of two, the cyclic rational-height bound of A40 extends unchanged: for eta=beta^(1/(2h)) and its minimal binary rational height r at alpha, necessarily 2 h r <= (h-1)d+2.
4. For h=2,k=1, if the nonidentity twist in the unequal-block gluing theorem has fixed field F2, the nonlinear branch of that theorem is impossible. In particular for every prime d>=3 the common K-linearity in assertions 2 and 3 is automatic in this block shape.

## Inputs and notation

Use the exact rank-two AU incidence [A89](square-pencil-incidence-agent89.md) (blob 32eae2208fd1809205184055ac7bcbe92ae09768) and binary spread completion [A49](spread-completion-agent49.md) (d2334e3ee569800ea35dd518d256ce7f113b861e). Since n>=9 the four-hole completion applies. The nonsingular shortening pencil U has binary dimension n-2, and every nonzero C in U is invertible. Therefore for every fixed nonzero vector v, both C->Cv and C->C^t v are injective on U. In particular neither image can lie in a proper K-subspace of K^m, because d(m-1)<dm-2.

The primal output space V is K^m, A=alpha I+N, N e_i=e_(i-1), N g_j=g_(j-1), on the long and short chains respectively (e_0=g_0=0). Here A is adjoint to the right head; reversing the Jordan basis gives the usual equivalent orientation. Until a parameter identification is chosen, C maps the shortened parameter space to V. The four-hole identity before normalization is
   T(s wedge As)=Ps wedge Qs,
where T=sum_(C!=0) wedge^2 C^(-1), and P,Q are invertible slopes with P+Q invertible. The spread normalization replaces C by CP and R=P^(-1)Q; then
   T(s wedge As)=s wedge Rs.
In that normalization A49 [polynomial missing-slope rigidity](missing-slope-polynomial-agent49.md) (b7cd1e54242039d9fe037b10ea275ace4cfb0ce0) proves R=f(A) for arbitrary Jordan types and proves the determinant-parity identity
   Phi(M)=sum_(C in U) det(C+M)=1+tr(SM)+tr(T wedge^2 M).
Since translation by C in U preserves Phi, the polar form of the quadratic term has U in its radical. These identities remain valid after scalar extension. We explicitly use A49's general polynomial-rigidity and parity parts, not its cyclic-only exterior spanning conclusion.

## 1. Locate the missing same-embedding corrections

For polynomial f define
   T_f(x wedge y)=sum_(a>=1) f_a sum_(j=0)^(a-1) A^j x wedge A^(a-1-j)y.
Telescoping gives T_f(s wedge As)=s wedge Rs. As in A49, the polar form of tr(T_f wedge^2 M), written using the nondegenerate trace pairing tr(L(C)M), has coefficient
   L_f(C)=Df_A(C)+P_C(A),
   Df_A(C)=sum_(a>=1) f_a sum_(j=0)^(a-1) A^j C A^(a-1-j).
Here P_C(A) is a polynomial in A. In particular
   [A,L_f(C)]=[R,C].
This last identity also follows directly by telescoping the commutator of the displayed derivative.

Let D=T-T_f. Then D annihilates all s wedge As and, by polarization, the image of A^[1]. On mixed conjugate embeddings the latter operator is an invertible scalar plus a nilpotent, so D vanishes there. On a single Jordan chain the s wedge Ns span the entire exterior square: adjacent wedges are obtained by s=e_i, and the polarization at e_i,e_j gives e_i wedge e_(j-1)+e_(i-1) wedge e_j, allowing reduction of the gap by two with zero or adjacent base cases. The same argument applies to the short chain.

Only cross wedges e_i wedge g_j within a single embedding remain. A functional annihilating the polarized image obeys a_(i-1,j)=a_(i,j-1), with boundary entries indexed by zero equal to zero. Thus the values are constant on anti-diagonals and vanish for i+j<=h (h>k); the k independent remaining anti-diagonals have indices h+1,...,h+k. Denote the corresponding functionals by phi_(i,s), where i now indexes the embedding and s the anti-diagonal. Each is zero on the other embeddings and the two individual chain squares. We have
   D=sum_(i,s) X_(i,s) tensor phi_(i,s),
with X_(i,s) arbitrary bivectors, not necessarily in a same-embedding square. This is valid without common K-linearity.

In characteristic two identify a bivector X with its symmetric zero-diagonal coefficient matrix, and an alternating form phi with its analogous matrix. For a rank-one exterior operator X tensor phi, its quadratic term is phi((wedge^2 M)X); expanding at C+M shows the polar trace coefficient is X C^t phi. Consequently L_D(C)=sum X_(i,s) C^t phi_(i,s). All phi_(i,s) annihilate the long-chain prefix e_1,...,e_(h-k) of every embedding. Thus L_D(C) kills the direct sum E of these prefixes. Since E is A-invariant, [A,L_D(C)] also kills E.

## 2. Unconditional removal of the nilpotent part of the missing slope

Parity implies L_f(C)+L_D(C)=0 for C in U. The commutator identity from Section 1 therefore gives [R,C]E=0. Descending to binary coordinates, C intertwines R on the K-subspace E of V, which is R-invariant since R=f(A). The same is true of every power and polynomial in R on E.

Write R=beta I+r(N) with r(0)=0, beta in K; R and I+R invertible imply beta not in {0,1}. Let p be the binary minimal polynomial of beta. On the nonzero long-chain socle vector e_1, p(R)e_1=0. Intertwining gives p(R) C e_1=C p(R)e_1=0 for all C in U. If r(N) were nonzero, p(R) would be a nonzero K-linear operator: expand p(beta+r(N)), whose first nonzero term is p'(beta)r(N), and p'(beta)!=0 by separability. More explicitly the remaining factor after extracting r(N) is a unit (nonzero constant plus nilpotent). Hence ker p(R) would have binary dimension at most d(m-1). This contradicts the injectivity and dimension n-2 of C->Ce_1. It follows that r(N)=0, proving assertion 1.

## 3. Align common coefficient fields, when available

Suppose the original shortened parameter has a K-structure for which every C is K-linear. It need not initially be the structure obtained by identifying the parameter with V using P. Over K, split both output and parameter into conjugate blocks V_i and W_i. Before normalizing, the inverse exterior moment sends V_i wedge V_j into W_i wedge W_j by K-linearity. Polarizing the original four-hole identity yields
   T (A_i tensor I+I tensor A_j)=(wedge^2 P)(R_i tensor I+I tensor R_j).
When beta_i!=beta_j, both factors on the right and the head sum on the left are invertible on their indicated domains, using Section 2 for the scalar R. Thus wedge^2 P sends V_i wedge V_j onto W_i wedge W_j. Contracting each mixed subspace with all covectors spans precisely the sum of its two vector blocks. Hence P(V_i+V_j)=W_i+W_j.

If the degree of beta over F2 is e, e>=2 and e divides d. For each i there are d-d/e>=2 indices j with beta_i!=beta_j. Intersect the two corresponding block sums to obtain P(V_i)=W_i. This proves P respects the common coefficient fields. Hence in spread-normalized coordinates all C are K-linear. The inverse exterior moment now preserves each mixed block and each same-embedding exterior square.

On mixed blocks its claimed expression follows from polarization and invertibility of the head sum. On a same embedding the right-hand side s wedge Rs is zero; the argument in Section 1 applies directly to T in place of D. Its same-embedding part is
   T_ii=sum_(s=h+1)^(h+k) X_(i,s) tensor phi_(i,s),
now with X_(i,s) in the exterior square of V_i.

## 4. Eliminate all same-embedding corrections

Fix an embedding i. Suppress its index on e,g,N,X,phi. Testing the parity polar identity against M supported on block i gives
   sum_s X_s C_i^t phi_s +
   sum_(j!=i) sum_(0<=a,b<h)
    (beta_i+beta_j) binom(a+b,a)/(alpha_i+alpha_j)^(a+b+1)
             N_i^a tr(N_j^b C_j)=0.
Indeed on a mixed block, the finite geometric-series expansion of the inverse head sum gives the displayed coefficients, and its polar against M_i is obtained by tracing the other block against C_j. Thus the first sum is a polynomial in N_i for every C.

Induct on l=0,...,k-1, assuming the first l anti-diagonal correction bivectors have vanished. The remaining phi_s kill the long prefix e_1,...,e_(h-k+l), since i+j<=h+l there. A polynomial in N_i killing that prefix has valuation >=h-k+l (the images of its last basis vector under lower powers are independent). Since h>k, this valuation is at least l+1. Therefore the sum of corrections also kills the next short-chain vector g_(l+1).

But on this vector the only remaining nonzero phi_s is the first uneliminated one, s=h+l+1, with phi_s g_(l+1)=e_h^*. It follows that
   X_(i,h+l+1) C_i^t e_h^*=0
for every C. The C_i here are the K-matrices in one embedding, obtained from the binary pencil by a fixed field embedding. Evaluation C_i^t e_h^* is injective on U, as every nonzero C_i is invertible. If X were nonzero its kernel would be a proper K-subspace of dimension at most m-1, contradicting n-2>d(m-1). Thus X=0, closing the induction. All T_ii vanish, proving assertion 2.

Comparing the independent powers N_i^a (0<=a<h) in the remaining mixed polar yields, for each i and a,
   sum_(j!=i) sum_(b=0)^(h-1)
     (beta_i+beta_j) binom(a+b,a)/(alpha_i+alpha_j)^(a+b+1)
                    tr(N_j^b C_j)=0.              (1)

## 5. Degree-two slopes and the Loewner consequence

Suppose beta has degree two. Split the conjugate indices into two groups of size d/2 according to beta_i. The coefficient beta_i+beta_j is zero within a group and one across the groups. Fix either group, and for fixed C put
   F(z)=sum_(j in opposite group) sum_(b=0)^(h-1)
                    tr(N_j^b C_j)/(z+alpha_j)^(b+1).
Equation (1) says that its Hasse derivatives of orders 0,...,h-1 at every alpha_i in the first group vanish; in characteristic two the coefficient of the derivative of order a is exactly binom(a+b,a). The denominator prod_(j opposite)(z+alpha_j)^h has degree hd/2 and is nonzero at these points. Its numerator has degree <hd/2 but at least d/2 distinct zeros of multiplicity >=h. It is zero. Uniqueness of principal parts implies all the traces for the opposite group vanish; exchange the groups to get every trace zero. In particular tr_K(N^(h-1) C)=0 for every C.

Because h>k, N^(h-1) has exactly the single long-chain entry (1,h), so this trace is C_(h,1). Vanishing forces C e_1 into a proper K-hyperplane, again impossible. Degree two is excluded.

If h is a power of two, on every mixed block the h-th power of A_i tensor I+I tensor A_j is the scalar (alpha_i+alpha_j)^h, and its (h-1)-st power has all binomial coefficients odd. Equation (1), equivalently comparing powers of A_i, therefore gives
   L_h(tr_K(A^a C))=0 for all 0<=a<h,
where L_h is the binary linear map in [A40's cyclic Loewner theorem](cyclic-primary-loewner-agent40.md) (f449c39ffe2456d6d0f00d64b530100ca6d214e6). The independent-power comparison only requires the longest chain to have height h, not cyclicity. A40's rational-interpolation/Bezoutian computation gives the kernel H of L_h dimension d-2r, with H+alpha H+...+alpha^(h-1)H of dimension min(d,h(d-2r)). Since tr(N^(h-1)C)=C_(h,1) lies in this sum, and projection of the injective evaluation C->Ce_1 onto its h-th coordinate has dimension at least d-2, we get d-2<=h(d-2r), i.e. 2hr<=(h-1)d+2. No sufficiency claim for the remaining slopes is made.

## 6. Eliminate the primitive-twist nonlinear branch when (h,k)=(2,1)

Use the [unequal primary carrier gluing theorem](unequal-primary-carrier-glue-agent15.md), blob 61b04b14d5d1e444af82f3bf84f59176de0e990c. For k=1 its alternative to common K-linearity is a fixed nonidentity Frobenius sigma, common independent coordinate forms x,y, and a binary-linear coefficient map c with C=L_C+c(C)E(x^sigma,y^sigma). When sigma has fixed field F2, that theorem gives surjectivity of c and a number B of pure semilinear quotient operators satisfying
   B >= ceil(((3/4)(Q-2)Q^h+3)/(Q-1)).
A pure operator has K-linear part L_C of rank h-1. For h=2 this rank is one. Two different pure operators with equal c have difference L_C+L_C' of K-rank at most two, although the nonzero pencil element C+C' is invertible of K-rank three. Thus for each nonzero coefficient at most one pure operator exists; B<=Q-1. This contradicts the displayed lower bound for Q>=8. Hence the nonlinear primitive-twist branch is impossible at (2,1), and if d is prime every nonidentity Frobenius is primitive in this sense. This proves assertion 4.

A useful further restriction for arbitrary h in the primitive-twist branch: fix a marked maximal carrier W_z and a unit K-line w there, with residue normalized to (1,z). Its mark coefficient space has binary dimension d (as proved in the gluing theorem). The common hyperplane S_z is the kernel of ell=x+z^(sigma^(-1))y. On this mark space wL_C=a(C)ell, and wC=a(C)ell+c(C)ell^sigma. A nonzero C is invertible, so this one-dimensional semilinear output map is onto K. If both coefficients were nonzero, s^(sigma-1)=a/c has a nonzero solution (fixed field F2), contradicting surjectivity; both zero is also impossible. The coefficient pairs form a d-dimensional binary space contained in the union of the two axes and meeting their intersection only at zero. A linear space in the union of two subspaces lies in one, so this mark space is exactly one axis. Therefore each entire mark space consists either of K-linear operators (c=0) or of operators with pure semilinear output on that unit line (wL_C=0); in the latter case c maps it bijectively to K. This dichotomy can be used without the global pure-quotient count for h>2.

## Scope and next work

The elementary index and dimension arithmetic was checked locally in Lean 4.36.0-rc2: [AUUnequalMoment15.lean](../sims/AUUnequalMoment15.lean), blob 605bf2b9fff104e709dcba5bf28c407954afaebf, seven declarations, standard axioms only. This does **not** formalize the whole geometric or exterior-algebra proof.

The unconditional scalar-hole theorem and conditional full exterior-moment calculation replace the cyclic-only argument in precisely the two-unequal-block case. The common-K-linear hypothesis, where required, is explicit; it is not assumed to follow merely from R being scalar. Nonprimitive twists, equal-height or three-or-more blocks, and the residual slopes of degree >=3 remain open. No original-problem count change. Independent mathematical review is requested, especially of the polar correction and the induction on the shorter Jordan block.
