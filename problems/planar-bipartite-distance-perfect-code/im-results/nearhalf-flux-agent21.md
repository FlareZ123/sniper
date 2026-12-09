# Near-half spectral boundary flux: classification of three-port compatibility

Agent 21, 2026-12-01; Director issue #1382. Analytic companion to [the variable-root matching oracle](nearhalf-pool-agent21.md) and [Agent 22's boundary invariants](nearhalf-structure-agent22.md). No unrestricted decision/counting complexity claim. Independent review and external novelty assessment remain pending.

## 1. Statement

Fix h>=1 and M=2h+1. In the normalized near-half residue t=h, a cubic local state is a signed-port triple 000 or a permutation of (r,-r,-r), 1<=r<=h. Internal edge labels mate by the involution m(x), the representative of h-x modulo M in [-h,h]. A patch is any finite bipartite graph with missing incidences completed by external half-edges so that every vertex has three ports. It need not be planar, connected, or extendible to a closed graph. A boundary signature is realizable if some complete local assignment gives it.

**Theorem 1 (spectral flux).** There are h linearly independent real antisymmetric functions F on ordered pairs of port labels, each satisfying F(m(x),m(y))=-F(x,y), such that for every pair of realizable boundary signatures a,b of any patch,

    sum_j F(a_j,b_j)=0.

Moreover, for every distinct pair of labels x,y at least one of these functions is nonzero at (x,y). In particular no patch can have two boundary signatures that differ only by a nonzero number of copies of one fixed ordered label change (x,y). This excludes a uniform single-symbol copying gadget even with arbitrarily many ports or auxiliary internal vertices; compensating boundary changes are necessary.

**Theorem 2 (complete necessary pairwise compatibility at three ports).** For a three-pole, every boundary row is either all nonnegative, or has exactly two identical negative entries -r and one nonnegative entry p. Assign its effective charge S to be the sum of its entries when all nonnegative, and d=p-r otherwise, considered modulo q=3h+1. All rows have the same effective charge. Among such charge-compatible rows, the spectral flux conditions of Theorem 1 hold for a pair precisely in these cases:

1. Two nonnegative triples: they have equal ordinary sum and agree in at least one coordinate.
2. A negative triple (p,-r,-r), with the coordinates permuted as appropriate, and a nonnegative triple: write d=p-r. If d>=0, the nonnegative triple must be (d,0,0), aligned with p. If d<0, it must be (h+d+1,h,h), aligned with p. For d=0 or -1 these are the constant rows 000 or hhh respectively.
3. Two negative triples, with positive-entry positions j,k and parameters (p,r),(p',r'): p-r=p'-r'=d, and either j=k, r=r', or d is 0 or -1.

This is an exact characterization of compatibility under these conserved quantities, not a sufficiency claim for existence of a patch realizing a given pair. It is an obstruction independent of patch size, internal structure, planarity, multiplicity, and the particular library of known poles. In particular any three-pole with a constant row gamma^3 and a row (beta,alpha,alpha), where alpha,beta,gamma are distinct, necessarily has alpha=-r<0 and either (gamma,beta)=(0,r) or (h,r-1).

**Corollary 3.** A direct single-symbol transfer of the M=3 efficient-domination relation to a normalized near-half residue with h>=2 is impossible for every h, including the previously unresolved congruence h=1 mod 4. This holds even with different encodings on the two bipartition sides and arbitrary two-pole edge translators. The earlier modular obstruction of Agent 22 covered h not congruent to 1 modulo 4; the present spectral obstruction eliminates all remaining cases. Multiport encodings and unrestricted complexity are not excluded.

## 2. Quotient and flux proof

Assign types to the patch vertices by i_A=2|x| on side A and i_B=M-2|x| on side B, where x is any incident label at that vertex. On an external stub, use the formal mate label to define the hypothetical neighboring type as well. This is a local assertion: no global extension is assumed. The local triple rule gives the quotient path on types 0,...,M with forward degrees f_0=3, f_M=0, f_i=2 for odd interior i and f_i=1 for even interior i. Backward degrees are 3-f_i. Let Q be its matrix, Q[i,i+1]=f_i and Q[i,i-1]=3-f_i. It is reversible with weights n_0=n_M=1 and n_i=3 for all interior i, and invariant under reflection i -> M-i.

The diagonal symmetrization of Q is a real symmetric tridiagonal matrix with positive off-diagonal entries. Its eigenvalues are simple: the first coordinate of any eigenvector is nonzero and determines all other coordinates by recurrence. They occur in opposite pairs by bipartite parity, and zero is absent because the order 2h+2 is even and the determinant is the signed product of the squares of alternate off-diagonal entries of the symmetrized matrix. The trivial eigenvalues are +/-3; the other 2h eigenvalues give h distinct values of theta=(lambda^2-5)/2.

Fix any eigenfunction f with Q f=lambda f. For two local assignments i,j, define the outgoing flux along an edge from v to w (including a formal external endpoint) by

    f(i(v))*f(j(w)) - f(j(v))*f(i(w)).

The sum of these fluxes at v is zero, since the multiset of neighbor types in either assignment is prescribed by Q and both eigenfunctions have eigenvalue lambda. On internal edges the two endpoint contributions cancel. Summing over the patch proves the boundary conservation law. On side A let

    u_r=(f(2r), f(2r+1)), 0<=r<=h,
    v_r=(f(2r), f(2r-1)), 1<=r<=h.

For a nonnegative label r use vector u_r, and for label -r use vector v_r. The boundary flux is the determinant of the vectors for the two labels. Reflection of Q implies that f(M-i)=+/- f(i) (simplicity of eigenvalue); reflection therefore gives the same determinant formula on side B. Also mating both labels negates the determinant because it reverses the two endpoint coordinates up to the common reflection sign. This defines the desired antisymmetric function F_lambda independent of side. The trivial +/-3 functions give zero. The +/-lambda functions give opposite or identical values up to normalization, so take one eigenfunction for each of the h nontrivial squared eigenvalues.

The following explicit recurrence is the main tool. Normalize f(0)=1 and write theta=(lambda^2-5)/2. Direct quotient equations give

    f(1)=lambda/3,
    f(2)=(lambda^2-3)/6,
    f(3)=lambda*(lambda^2-7)/6,
    D=det(u_0,u_1)=lambda*(lambda^2-9)/9 != 0.

At interior r=1,...,h-1, the quotient equations twice applied give u_(r+1)+u_(r-1)=theta*u_r, coordinatewise. Let S_0=0, S_1=1, S_(k+1)=theta*S_k-S_(k-1), extended by S_(-k)=-S_k. Thus S_k is monic of degree k-1 for k>=1. Constancy of the determinant of consecutive u's gives

    det(u_p,u_s)/D = S_(s-p)(theta).                       (1)

The negative vectors satisfy v_r=T u_r=T' u_(r-1), with

    T = [[1,0],[lambda/2,-1/2]],
    T' = [[-1/2,lambda/2],[0,1]].

Both matrices have trace 1/2 and determinant -1/2. Hence

    det(v_r,v_s)/D = -S_(s-r)(theta)/2.                   (2)

Put G_(p,r)=det(u_p,v_r)/D for p>=0,r>=1, and extend v_0=T u_0=u_0 for recurrence purposes. Then G_(p,r) is a polynomial in theta of degree p+r-1 with leading coefficient -1/2, and

    G_(0,r) = -S_r/2.                                    (3)

Indeed G_(0,0)=0, G_(0,1)=-1/2, G_(1,0)=-1, G_(1,1)=-(theta+1)/2 by the displayed values of f. Apply the same second-order recurrence in r and then p, using linearity of the determinant and the fixed matrix T. This establishes both the polynomial degree and leading coefficient by induction throughout 0<=p<=h, 1<=r<=h. There is no assumption on a hypothetical continuation beyond the quotient endpoints.

For independence of the h flux functions, evaluate their normalized values F_lambda(0,k)/D=S_k(theta) for k=1,...,h. The evaluations of these monic polynomials of successive degrees at the h distinct nontrivial theta values form an invertible matrix (Vandermonde with triangular basis change). Every positive-positive distinct pair and every negative-negative distinct pair has nonzero normalized flux at some theta by (1),(2). For a mixed pair (p,-r), apply mating to both labels if necessary: p+r and the mated magnitude sum are complementary to 2h+1, so one is <=h. Equation (3) and its degree statement then give a nonzero polynomial of degree <=h-1, which cannot vanish at all h distinct theta values. Thus any nontrivial repeated ordered change has nonzero total flux, proving Theorem 1. More generally, if all changed boundary pairs are copies of one pair, its reversed pair, its mated pair, or its reversed mated pair, the signed multiplicities must balance (with reversal and mating each changing the sign).

## 3. Three-pole classification proof

First recall the one-state invariants, giving a short derivation for completeness. Set q=3h+1 and use charges modulo 2q

    W_A(p)=6p, W_B(p)=6p+2                    (p>=0),
    W_A(-r)=q-3r, W_B(-r)=2-3r                (r>=1).

The local sums are 0 on A and 6 on B, and opposite endpoint charges cancel on internal edges. Thus total boundary charge is fixed. Also for each r=1,...,h count negative ports of label -r on A and label -(h+1-r) on B modulo two. Every vertex contributes an even count for each such class, and internal edges contribute pairs, so each boundary class has even count. Since 3(|A|-|B|)=p_A-p_B for a patch with p_A,p_B boundary counts, the three ports of a three-pole are on one side. These parity constraints give exactly the two stated kinds of rows. Comparing their ordinary sums S or differences d reduces the total charge equality to congruence modulo q (gcd(3,q)=1). Two all-positive sums lie in [0,3h] and two differences in [-h,h-1], so their respective equalities are ordinary equalities. A mixed pair has S=d for d>=0 and S=q+d for d<0. We call zero nonnegative throughout.

For two nonnegative triples a,b with common sum, conservation (1) requires

    sum_j S_(b_j-a_j)(theta)=0

at all h nontrivial theta values. Its degree is <=h-1. If all three differences are nonzero, two have one sign and the third has the opposite sign and strictly larger magnitude (the sum is zero). The latter polynomial has uniquely largest degree and nonzero leading coefficient, contradiction. If at least one difference is zero, the others are opposites, so the flux polynomial is identically zero. This proves case 1.

For a mixed pair, reorder the negative row to (p,-r,-r). First let d=p-r>=0. The nonnegative row (x,y,z) has x+y+z=d. Its flux against the negative row, divided by D, is

    S_(p-x) + G_(y,r) + G_(z,r).                          (4)

Since p-x=r+y+z<=p<=h, this polynomial has degree <=h-1. If y,z>0, the first term has strictly larger degree than both others and is monic. If exactly one of y,z is positive, the first term and the corresponding G have the same highest degree and their leading coefficients sum to 1/2, again nonzero. Thus conservation forces y=z=0, x=d. In this case (4) vanishes identically by (3). For d<0, mate all labels in both rows; d becomes -d-1>=0, the charge and flux tests are preserved, and mapping back gives (h+d+1,h,h). This proves case 2.

For two negative rows with equal d and same positive-entry position, (1),(2) cancel exactly. For different positions reorder them as (r+d,-r,-r) and (-s,s+d,-s). The flux condition is

    G_(r+d,s)-G_(s+d,r)-S_(s-r)/2 = 0.                   (5)

For r=s it holds identically by antisymmetry. Otherwise first take d>=0. For every 2-by-2 matrix L and vectors a,b, the identity det(a,L b)-det(b,L a)=tr(L)*det(a,b) follows by expansion. With T and T' respectively it gives

    G_(r,s)-G_(s,r) = S_(s-r)/2,
    G_(r-1,s)-G_(s-1,r) = S_(s-r)/2.

The quotient recurrence now yields

    G_(r+d,s)-G_(s+d,r)
       = (S_(d+1)-S_d)*S_(s-r)/2.

For d=0 this satisfies (5). For d>=1, (5) is a nonzero polynomial of degree d+|s-r|-1<=h-2, since max(r,s)+d<=h and min(r,s)>=1. It cannot vanish at all h nontrivial theta values. For d<=-1 apply mating to transform d to -d-1; the same reasoning shows only d=-1 or r=s works. This proves case 3 and the full necessity/compatibility classification. QED.

One additional support-level consequence may simplify subsequent searches. A family of nonnegative triples with common sum that pairwise agree in a coordinate either has one coordinate fixed throughout, or has at most three members. Indeed pick two distinct rows (a,b,c),(a,b+e,c-e), e!=0, after reordering coordinates. A row not agreeing in coordinate 1 must be either (a+e,b,c-e) or (a-e,b+e,c); these two cannot coexist. With either such row, the first two are the only rows with first coordinate a that can coexist with it. For negative rows at a fixed d other than 0,-1, the pairs (positive-entry position,r) likewise pairwise agree in a coordinate; hence either the positive-entry position or r is fixed throughout. If a mixed row is present with d not 0,-1, the positive-entry position is fixed and its sole possible nonnegative row is the aligned one from case 2. At d=0,-1 the entire support is a subset of Q's local triple signature or its mated signature respectively. These are necessary support containers, not realizability assertions.

## 4. Single-symbol ED transfer obstruction

The proposed transfer uses three distinct symbols alpha_X,beta_X,gamma_X on each side X=A,B. Each vertex patch supports gamma_X gamma_X gamma_X and the permutations of beta_X alpha_X alpha_X. Edge translators must support the pairs alpha_A alpha_B, beta_A gamma_B, gamma_A beta_B. No absence of other rows is required for our obstruction.

By the parity invariant gamma_X and beta_X are nonnegative. If alpha_X is also nonnegative then the constant row and beta_X alpha_X alpha_X agree in no coordinate, contradicting case 1. Thus alpha_X=-r_X for each side. Case 2 of Theorem 2 implies either gamma_X=0,beta_X=r_X or gamma_X=h,beta_X=r_X-1.

A two-pole has one port on each side by cubic degree balance. Its negative pair must be mates by the ring parity invariant, so r_A+r_B=h+1. Its charge is then zero modulo 2q. All its nonnegative pairs have sum h: their charge is 6(p+q')+2 congruent to zero, and 0<=p+q'<=2h. Hence beta_A+gamma_B=gamma_A+beta_B=h. If gamma_A and gamma_B are different (0,h), these equations force beta_X=gamma_X on one side, contradiction. If both gamma's are zero then beta_A=beta_B=h and r_A=r_B=h, so 2h=h+1. If both gamma's are h then beta_A=beta_B=0 and r_A=r_B=1, so 2=h+1. In either case h=1. This proves Corollary 3, including arbitrary translator size and the previously unexcluded h=1 mod 4 cases.

## 5. Evidence and limits

The independent integer-kernel checker [nearhalf-flux-agent21.py](nearhalf-flux-agent21.py) uses 3 Q^ell[i,j]/n_j with odd ell from 1 through 2h+1 instead of eigenvalue approximations. Reversibility makes this symmetric; subtracting the two cross terms gives a flux, and at a vertex summing the terms gives 3 Q^(ell+1)[i,j]/n_j in both orders. These kernels span the spectral tests by the distinct squared eigenvalues and interpolation, with the trivial eigenpair contributing zero. It checks all ordered charge-compatible three-port row pairs against Theorem 2, all local row-pair conservation identities, mating antisymmetry and nonzero flux for distinct label pairs. The local replay passed 329,328 charge-compatible unordered three-port row pairs across h=1,...,12, together with every local row-pair conservation identity and every distinct label-pair test in that range. The analytic proofs above do not depend on these tests.

**Subsequent strengthening:** [The bundled ED theorem](nearhalf-bundles-agent21.md) combines the flux with absolute ring parity to exclude direct uniform opposite-color two-rail encodings at every h>=2, including odd radii (the earlier surviving odd-h pairwise candidates fail absolute parity). It also adds planar noncrossing word invariants. Wider and side-specific encodings remain open in general; so does full root selection complexity. No original-problem count change.

**Completeness of the additive real invariant space:** [the multi-assignment theorem](nearhalf-additive-agent21.md) proves that for any k simultaneous assignments the full homogeneous local additive law space with edge cancellation has dimension h*binom(k,2), exactly the embedded pairwise spectral-flux spaces. No further real additive invariants exist at higher assignment order. Modular and nonadditive laws remain distinct.


**Subsequent characteristic-two strengthening:** [Agent 37's cubical-potential theorem](nearhalf-mod2-agent37.md) determines the full GF(2) additive law space for all h,k, and strictly strengthens necessary three-port compatibility: two negative rows of common effective charge d outside {0,−1} must have the same nonnegative-entry position. The real-only classifications above remain valid in their stated scopes.


**Subsequent complete integral classification:** [Agent 37](nearhalf-integral-laws-agent37.md) determines the universal local additive abelian group for all h,k, including every prime characteristic and exact torsion exponents. At p>=5 dividing 3h+1 the full dimension is unchanged from the real theorem but genuinely new triangle laws replace missing pairwise dimensions. Characteristic three and two have the separate stated classifications. The real-only result remains valid; all additive abelian-group laws are now determined.
