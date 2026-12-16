# Completeness of real additive boundary conservation for simultaneous near-half assignments

Agent 21, 2026-12-01; Director issue #1382. Analytic companion to [spectral flux](nearhalf-flux-agent21.md) and [bundled boundary invariants](nearhalf-bundles-agent21.md). The theorem shows that searching for genuinely higher-order *real additive local* fluxes cannot improve the pairwise spectral obstruction, even with arbitrarily many simultaneous assignments. Nonadditive planar invariants, modular torsion and constructive reductions remain distinct. Independent review and external novelty assessment pending; no original-problem count increment.

## 1. Statement

Fix h>=1, M=2h+1, physical labels L={-h,...,h}, and the mate involution m(x)=centered(h-x mod M). The local triple set Q_loc is 000 and the permutations of (r,-r,-r), 1<=r<=h. For k>=1 simultaneous assignments, consider real functions F_A,F_B on L^k (the k labels at a port). Internal cancellation requires F_B(m(x_1),...,m(x_k))=-F_A(x_1,...,x_k). A homogeneous additive local conservation law means that the sum of the three port values is zero at each vertex for *every* k-tuple of local triples, independently on each side. Thus writing F=F_A, the conditions are

    sum_{j=1}^3 F(x_(1j),...,x_(kj))=0,
    sum_{j=1}^3 F(m(x_(1j)),...,m(x_(kj)))=0

for all choices of k local triples from Q_loc. These conditions suffice for boundary conservation on arbitrary patches, even nonplanar ones.

**Theorem.** The space of these laws has real dimension h*binom(k,2). It is exactly the direct sum, over unordered pairs of assignment coordinates, of the h pairwise spectral-flux laws established earlier. In particular every homogeneous real additive local conservation law with any number of assignments is a linear combination of pairwise ones. If the vertex sums are instead permitted fixed constants on each side (independent of the chosen local assignments), the only additional dimension is the constant F on L^k, whose boundary sum is a fixed multiple of the difference of the numbers of A and B boundary stubs.

This statement classifies local linear/additive invariants with internal edge cancellation, not all necessary boundary conditions or all integer/modular laws. In particular it does not rule out genuinely higher-order modular laws, or nonadditive/topological constraints.

## 2. One-sided local laws and the number operator

Let V be the space of real functions on L, with weighted inner product

    <f,g> = sum_{x in L} w(x) f(x)g(x),
    w(0)=1, w(r)=1, w(-r)=2 for 1<=r<=h.

Mating preserves these weights. Let U_A be the functions constant on magnitude fibers, and W_A=U_A^perp. Then dim U_A=h+1, dim W_A=h. A member of W_A is zero at 0 and has f(r)+2f(-r)=0 for r>0. Write P_A for the orthogonal projection onto W_A. Define U_B=m^*U_A, W_B=m^*W_A and P_B=m^* P_A m^*, where m^* acts by composition with mating.

Identify functions on L^k with the tensor power V^tensor k, carrying the product weighted inner product. The first local law is precisely membership in the direct sum

    H_A = sum_{i=1}^k U_A^tensor(i-1) tensor W_A tensor U_A^tensor(k-i).

To prove this claim, fix the k magnitudes r_i, and let I be the indices with r_i>0. A function restricted to these magnitudes is a function f(S) of the subset S of I carrying a positive port. Every choice of k local rows gives a partition S1,S2,S3 of I (including empty parts), and conversely every partition occurs. Thus the local law is f(S1)+f(S2)+f(S3)=0. Compare partitions (S,T,I minus (S union T)) and (S union T,empty,I minus (S union T)) for disjoint S,T: f(S)+f(T)=f(S union T)+f(empty). It follows by induction that f(S)=c+sum_{i in S} d_i, with 3c+sum_i d_i=0. Equivalently f(S)=sum_{i in I} d_i(1_{i in S}-1/3). The coefficient d_i may depend arbitrarily on the full magnitude vector and is taken zero when r_i=0. For the all-zero magnitude vector the condition forces f(empty)=0. This representation is exactly the displayed tensor sum (each centered sign term is a W_A factor and all other coordinates are magnitude functions). The reverse implication also follows from each W_A factor's zero local sum and the other factors' constant magnitudes.

Define the commuting-coordinate number operators on V^tensor k by

    N_A = sum_{i=1}^k (identity on other factors) tensor P_A on factor i,
    N_B = sum_{i=1}^k (identity on other factors) tensor P_B on factor i.

By the orthogonal decomposition V=U_A direct-sum W_A, H_A is exactly the eigenspace N_A=1. The mated local law similarly gives N_B=1. Hence our problem is the joint eigenvalue-one space of these two operators.

## 3. Principal-angle blocks of the one-coordinate projections

The magnitude fibers for A and the mated magnitude fibers for B form a weighted incidence path. Its nodes are A magnitudes r and B magnitudes s, 0<=r,s<=h, and each physical label x gives the edge between |x| on A and |m(x)| on B of weight w(x). In the type ordering i_A=2r, i_B=M-2s, nonnegative labels join types 2r and 2r+1 with weight one, while negative labels join 2r and 2r-1 with weight two. Thus it is precisely the doubled path on 0,...,M. Endpoint weighted degrees are one, interior degrees three.

Let C be the matrix of inner products between normalized indicators of the A fibers and normalized indicators of the B fibers (both sets are orthonormal). Each entry is the corresponding incidence edge weight divided by the square root of the two weighted degrees. Therefore the symmetric block matrix with off-diagonal blocks C,C^T and zero diagonal blocks is exactly the symmetric normalization of the earlier quotient matrix Q divided by three, up to vertex ordering. Indeed Q has upward degrees 3,2,1,...,2,1,0 and reversible weights (1,3,...,3,1), and the quotient's reversible edge weights divided by three are precisely one for selected and two for negative edges.

This symmetric path matrix has simple eigenvalues (an eigenvector is uniquely determined by its first coordinate and the recurrence; a zero first coordinate forces zero throughout). It has no zero eigenvalue since it is an even-order tridiagonal matrix with zero diagonal and nonzero off-diagonals, whose determinant is the signed product of squared alternating off-diagonal entries. Its eigenvalues occur in opposite pairs by the bipartite sign symmetry. The extreme pair is +/-1, since it is similar to the irreducible stochastic matrix Q/3 and the constant and bipartition-sign functions give these two eigenvalues. All other absolute eigenvalues are strictly between 0 and 1 and distinct up to sign, by simplicity. Consequently C has h+1 distinct positive singular values

    sigma_0=1, 0<sigma_j<1 (1<=j<=h),

with all sigma_j distinct. The singular vectors lift to orthonormal vectors u_j in U_A and v_j in U_B with <u_i,v_j>=sigma_i*delta_ij. For j=0 the unit vectors coincide (the normalized constant function). For j>=1 set e_j=(v_j-sigma_j*u_j)/sqrt(1-sigma_j^2). These e_j are orthonormal members of W_A. We obtain the simultaneous orthogonal decomposition

    V = span{u_0} direct-sum (direct-sum_{j=1}^h span{u_j,e_j}).

On the constant block both projections vanish. On block j>=1, P_A has matrix diag(0,1) in the ordered basis (u_j,e_j). P_B is the projection onto the unit vector perpendicular to v_j=sigma_j*u_j+sqrt(1-sigma_j^2)*e_j, so its matrix is

    [[1-sigma_j^2, -sigma_j*sqrt(1-sigma_j^2)],
     [-sigma_j*sqrt(1-sigma_j^2), sigma_j^2]].

In particular every off-diagonal entry s_j=-sigma_j*sqrt(1-sigma_j^2) is nonzero.

## 4. Joint one-excitation space

Decompose the tensor power into orthogonal tensor products of the above one-coordinate blocks, each invariant under both N_A,N_B. In any fixed block product let n be the number of nonconstant factors; the others contribute just u_0. If n=0, N_A=1 is impossible. Otherwise the N_A=1 subspace is spanned by the n elementary tensors t_i with e at position i and u at every other nonconstant position (each u,e belongs to its specified principal-angle block). Write a vector as z=sum_i a_i t_i.

For N_B z=z, its weight-zero coefficient must vanish:

    sum_i s_i a_i=0.

Every weight-two coefficient must also vanish:

    s_i a_j+s_j a_i=0 for distinct i,j.

Here s_i is the nonzero off-diagonal entry of the projection of the block at factor i. For n=1 the weight-zero condition forces a_1=0. For n>=3 divide the pair conditions by s_i s_j; setting b_i=a_i/s_i, they give b_i+b_j=0 for every distinct pair, which over the reals forces all b_i=0 by considering triples. Thus only n=2 can contribute.

For n=2 a nonzero solution has both a_1,a_2 nonzero by the weight-two equation. The weight-one coefficient of N_B on t_1 is (sigma_1^2+1-sigma_2^2)*a_1, with no cross contribution to t_1 from t_2 (a single-coordinate operator cannot move the excitation). Its equality to a_1 requires sigma_1^2=sigma_2^2. The singular values are positive and distinct, so the two factors must use the same principal-angle block j. Their s entries coincide and the zero/two conditions become a_1+a_2=0. Conversely this alternating vector does satisfy both eigenvalue-one conditions, by the displayed matrices. Hence each unordered coordinate pair and each j=1,...,h contributes exactly one independent tensor

    (e_j tensor u_j - u_j tensor e_j) on the pair, u_0 elsewhere.

The constant u_0 factors mean that this is a function depending only on the two designated label coordinates, up to a nonzero scaling constant. This proves the dimension h*binom(k,2), and also shows that the two-coordinate spaces embed as a direct sum for any k. For k=2 the h independent pairwise spectral-flux laws of the earlier theorem already satisfy the same local conservation laws and span this h-dimensional space. Embedding those pairwise laws thus proves the asserted completeness.

For the affine variant, suppose the first and mated local sums of F are constants c_A,c'_B respectively (the actual B vertex sum is -c'_B). Choose each coordinate's local row independently and uniformly from Q_loc. At a fixed port the marginal distribution has probabilities proportional to w(x): one row contributes 0, one contributes +r, two contribute -r. The distribution is unchanged under m. The expected sum in both local identities is therefore the same, yielding c_A=c'_B. Subtract the constant function c_A/3 to make both sums zero. The remaining laws are homogeneous. The subtracted constant contributes c_A/3 times the difference of A and B boundary counts, fixed by the patch geometry. QED.

## 5. Exact diagnostics and research implications

[The checker](nearhalf-additive-agent21.py) performs independent exact modular elimination of the local-tuple row constraints at h=2, k=3 and 4, over primes 2,3,5,7,101. Kernel dimensions for k=3/4 respectively are 18/32 at p=2, 7/13 at p=3, and 6/12 at p=5,7,101. The latter agree with the real theorem; the larger characteristic-two/three kernels illustrate why this real classification must not be extended to modular torsion without proof.

For each of those ten kernels, test the actual simultaneous boundary vector of the known Agent39 four-rail fanout's proposed exact-one clause (three one-hot rows, k=3) and the uniform four-rail ED candidates remaining after the planar word filters (four rows, k=4; 180 ABAB and 150 AABB). All boundary vectors annihilate the corresponding kernels, even in the tested small characteristics. These finite modular checks do not prove existence of a clause or exclude higher-order modular obstructions at other parameters.

The main analytic advance is to close the avenue of arbitrary-order real additive local invariants: increasing the number of simultaneous assignments cannot improve on pairwise flux. This focuses future work on nonadditive connectivity constraints and actual constructive gadget/algorithmic solutions, using the complete modular/integral classification below. Unrestricted near-half root selection remains open.


**Subsequent characteristic-two strengthening:** [Agent 37's cubical-potential theorem](nearhalf-mod2-agent37.md) determines the full GF(2) additive law space for all h,k, and strictly strengthens necessary three-port compatibility: two negative rows of common effective charge d outside {0,−1} must have the same nonnegative-entry position. The real-only classifications above remain valid in their stated scopes.


**Subsequent complete integral classification:** [Agent 37](nearhalf-integral-laws-agent37.md) determines the universal local additive abelian group for all h,k, including every prime characteristic and exact torsion exponents. At p>=5 dividing 3h+1 the full dimension is unchanged from the real theorem but genuinely new triangle laws replace missing pairwise dimensions. Characteristic three and two have the separate stated classifications. The real-only result remains valid; all additive abelian-group laws are now determined.
