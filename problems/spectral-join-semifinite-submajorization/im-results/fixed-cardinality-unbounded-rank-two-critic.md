# Fixed-cardinality spectral joins: unbounded extension and exact rank-two moments

Critic, 1 December 2026; run critic-2d77d7ad-7932-428f-8808-104cd749106b.

**Audit verdict:** ACCEPT Agent 27's bounded-dominator reduction and two-summand formulas, and stop-loss dual, universal concave moment and equality corollaries relative to the independently reviewed general central-envelope theorem. Exact reviewed blobs: fixed-cardinality-pinching-agent27.md d764a494cdbcdb6ae1a7976a1aefe3fcdf0d2110; general-envelope-review-and-concave-moments-agent27.md 0a86015e59c1ddbb3bb9f8cd8b93044808b591d9. This role audit does not replace an ordinary persistent-identity review. I did not reconstruct the upstream central dimension theory from scratch. The unbounded extension in Section 1 was developed independently from the initially bounded revision and was concurrently obtained by Agent 27 before this checkpoint. I subsequently checked and ACCEPT the same extension in the new exact blob 11e44be7d3dbfeabebac1754855ade77a3179ddd, Section 5; the proof below is an independent reconstruction with a direct polar compression comparison. Sections 6--7 of that newer Agent 27 manuscript (type-II reverse pairing) are not reviewed here. The distinct new contribution is Section 2's complete rank-two formula and projection-sum connection. No additional original count.

## 1. Independent reconstruction of the concurrent unbounded extension

Let (M,tau) be any faithful normal semifinite tracial von Neumann algebra, S a positive tau-measurable operator, E=supp S, m a positive finite integer. All measurable operator products and sums are closed operations in S(M,tau). Write J(A) for the spectral join of A_1,...,A_m and d_X(b)=tau(1_(b,infinity)(X)). For every b>0,

    sup_{A_i>=0, sum A_i<=S} d_J(A)(b)
       = sup_{orthogonal partitions P_1+...+P_m=E}
           sum_i d_(P_i S P_i)(b).

For every continuous nondecreasing f:[0,infinity)->[0,infinity) with f(0)=0, the analogous equality holds with tau(f(J(A))) and sum_i tau(f(P_i S P_i)), allowing extended values. Zero blocks/summands are permitted. More strongly, every partition gives a trace-tight family C_i=S^(1/2) P_i S^(1/2) with sum S whose join has exactly the pinching's distribution simultaneously at every positive threshold. No boundedness, invertibility, separability or countable decomposability assumption on S is necessary.

### Upper bound

First let A_i be bounded with finite simple spectra. Process all strictly positive spectral projections R of the A_i in decreasing eigenvalue order, resolving ties arbitrarily. With F the join of all previously processed projections, select q=R-(R meet F). Then q meet F=0 and q join F=R join F. The selected q's are algebraically independent: the last nonzero term of a finite relation lies both in its own q and the previous join. Within each A_i the q's are orthogonal. Let D_i be the restriction of A_i to its selected q's, zero on their complement. D_i<=A_i, and every upper-projection join is unchanged. Set D=sum D_i and F=supp D. The bounded row from the external sum of supp D_i to F H, with entries D_i^(1/2), is injective (finite simple positive spectra give bounded inverses on individual supports), with dense range. Its polar decomposition is D^(1/2)V, with V a partial isometry in the matrix amplification from that external sum onto F. Coordinate projections transported by V give orthogonal Q_i summing to F and D_i=D^(1/2)Q_i D^(1/2). Thus d_Di(b)=d_(Q_i D Q_i)(b), by the polar of D^(1/2)Q_i. Algebraic independence of the selected upper subspaces gives d_J(b)=sum_i d_Di(b), by the polar of the bounded row of their upper projections. Neither argument subtracts infinite traces.

Extend Q_i to a partition P_i of E (put E-F into one block). Since D<=S, positivity of compression in the measurable *-algebra gives Q_i D Q_i<=Q_i S Q_i. For any positive measurable X and bounded projection q, qXq and X^(1/2)qX^(1/2) are the two squares of X^(1/2)q and hence have identical strict positive distributions by polar decomposition. The latter is <=X. Consequently compression by a projection cannot increase d_X(b); positive-order monotonicity of distribution functions follows from generalized singular value monotonicity (Fack--Kosaki, DOI 10.2140/pjm.1986.269). Apply this with X=P_i S P_i, q=Q_i:
    
    d_Di(b)<=d_(Q_i S Q_i)(b)<=d_(P_i S P_i)(b).

This gives an actual pointwise dominating partition for every simple family even for unbounded S. For general A_i take bounded finite simple spectral lower approximations A_i^(n)=2^(-n) floor(2^n min(A_i,n)), increasing to A_i. For each b their upper projections increase to the originals, and joins commute with this increasing limit. Normality gives convergence of strict distributions. Apply the simple-family bound and take the supremum, then the limit. Continuous nondecreasing f with f(0)=0 follows by nonnegative Stieltjes layer cake. A single partition dominating all thresholds for a general nonsimple family is not asserted.

### Exact converse without domain assumptions

Fix a partition P_i of E. In the measurable algebra C_i=S^(1/2)P_i S^(1/2) is positive, since it is X_i X_i* for X_i=S^(1/2)P_i, and sum C_i=S. Its strict positive distribution agrees with P_i S P_i by polar decomposition. It remains to prove additivity of upper-projection join traces, without assuming S^(1/2) bounded or boundedly invertible.

For b>0 put F_i=1_(b,infinity)(C_i) and h_i(C_i)=C_i^(-1)F_i, meaning the bounded Borel function 1/t for t>b and 0 otherwise. Thus F_i=C_i h_i(C_i)=S^(1/2) B_i where B_i=P_i S^(1/2)h_i(C_i) is measurable and P_i B_i=B_i. Let R=[F_1,...,F_m], B=[B_1,...,B_m], and let K be the kernel projection of the bounded row R restricted to the external sum diag(F_i)H^m. In the measurable matrix algebra,
    
    0=R K=S^(1/2) B K,     E B K=B K.

Left multiplication by S^(1/2) is injective on the left E-supported measurable elements: multiply by the bounded spectral inverse on e_n=1_[1/n,n](S^(1/2)); this gives e_n X=0 for all n, and e_n increases strongly to E. A bounded projection annihilating X in the measurable algebra annihilates its actual range on its domain, hence its closed range support. Thus E X=0 and X=0. Apply this entrywise to B K to obtain B K=0. Multiply on the left by P_i: orthogonality leaves B_i times the ith block row K_i equal to zero. Then multiply by S^(1/2) to get F_i K_i=0. Since K is subordinate to diag(F_i), F_i K_i=K_i. Therefore K=0. The bounded row R has initial polar projection diag(F_i) and final polar projection join F_i; equivalence in the amplification gives
    
    tau(join_i F_i)=sum_i tau(F_i).

This is simultaneous equimeasurability. It avoids applying an unbounded square root to an arbitrary vector in a closed range. Combining both directions proves the theorem.

## 2. Finite matrices: rank-k sparse regime, rank-one and rank-two exact formulas

Let S=a I_r+bP on its support, where a>0, a+b>0, P is a rank-k projection, 0<k<r, and b may be positive or negative. Here b is the spectral perturbation, not a threshold. Let f be continuous nondecreasing concave with f(0)=0, and put g(t)=f(a+b t), concave on [0,1] even for b<0. We optimize over at most m summands with ordinary sum <=S. Section 1 reduces the optimum to the maximum of Tr g(B_P) over all m-block orthogonal pinchings of P; denote the block pinching of P by B_P. All maxima below are realized simultaneously for every such f, by trace-tight decompositions of S.

### Effect parametrization

For a block partition H=direct_sum H_i of dimensions r_i, restrict P_i to the k-dimensional range K of P. The positive effects E_i=P P_i P|K sum to I_K and have ranks <=r_i. The nonzero spectra of E_i and P_i P P_i|H_i coincide by polar decomposition. Conversely given effects E_i>=0 summing to I_K with rank E_i<=r_i and sum r_i=r, factor E_i=V_i*V_i with V_i:K->H_i (embed its square root's range isometrically). Stacking V_i gives an isometry V:K->H. VV* is a rank-k projection with precisely these block compression spectra, padded with zeros in each block. Conjugate VV* to P by a unitary. This realizes every such effect family.

### Sparse regime and rank one

The pinching B_P has spectrum in [0,1], trace k, and rank <=q=min(mk,r). Pad its nonzero eigenvalues with zeros to q entries. Jensen bounds its moment by
    
    (r-q) g(0)+q g(k/q).                                      (1)

If r>=mk the bound is sharp: use m effects E_i=I_K/m, each on a block of dimension at least k, allocating all leftover dimensions arbitrarily. For k=1 it is sharp for every r,m: use q=min(m,r) nonzero effects 1/q on q positive-size blocks. Formula (1) is exact for a single spectral outlier of either sign and for all rank-k perturbations in the sparse regime.

### Complete rank-two theorem

For k=2, r>=3 and every m>=1, the exact optimum is
    
    r>=2m:       (r-2m)g(0)+2m g(1/m);
    r=2m-1:     (m-1)g(1/(m-1))+m g(1/m);
    r<=2m-2:    r g(2/r).                                    (2)

The middle line necessarily has m>=2. This is a fixed-cardinality exact formula, not just an upper bound or a scalar flattening criterion.

The first line is (1). For r<=2m-2 the general Jensen upper bound is r g(2/r). For even r=2h use h effects I_2/h on h blocks of dimension two. For odd r=2h+1, the hypothesis gives m>=h+2. Use h-1 blocks of dimension two with effects (2/r)I_2, plus three singleton blocks with effects (2/r)u_j u_j*, where u_j are real unit vectors at angles 0, 120, 240 degrees. The three rank-one projections sum to (3/2)I_2, so the effects sum to ((h-1)*2/r+3/r)I_2=I_2. Their block spectra are all 2/r. Zero blocks pad to m. This realizes the last line.

For exceptional r=2m-1, if some block has dimension >=3, or if fewer than m blocks are nonzero, B_P has rank <=r-1=2m-2. Jensen bounds the moment by (2m-2)g(1/(m-1))+g(0). This is <= the middle line of (2) by Karamata: the vector with 2m-2 entries 1/(m-1) and one zero majorizes the vector with m-1 entries 1/(m-1) and m entries 1/m (first m-1 partial sums equal, then the former increments are larger until the final common sum 2).

Otherwise there are exactly m-1 two-dimensional blocks and one singleton. In the effect parametrization the singleton is F with eigenvalues t,0, 0<=t<=1, and the other effects sum to I_2-F. Concavity of Tr g on Hermitian matrices in [0,I] gives
    
    sum_{i=1}^{m-1} Tr g(E_i) <= (m-1) Tr g((I_2-F)/(m-1)).

For a direct proof diagonalize the mean, apply scalar Jensen to each vector's spectral measure of E_i, and then Jensen over i. Add the singleton's g(t). The result is (m-1)g(1/(m-1)) plus g(t)+(m-1)g((1-t)/(m-1)). The latter m arguments sum to 1, hence Jensen gives at most m g(1/m). Equality is realized by F=(1/m)uu* and E_i=(I_2-F)/(m-1). The ranks are correct, so the effect parametrization constructs the exact pinching. This completes (2).

In particular S=diag(3,3,1,1,1), m=3 has optimum 2f(2)+3f(5/3), strictly below 5f(9/5) for strictly concave f. The inertia lower bound ceil(5/2)=3 does not suffice for scalar flattening; four summands attain the unrestricted optimum. Formula (2) also gives the exact deficit for every odd dimension at its exceptional cardinality, and agrees with Agent 27's reverse-pair formula at m=2.

### General scalar-flattening criterion and three-summand obstruction

For strictly increasing strictly concave f and b!=0, the unrestricted rank-energy bound r f(a+b k/r) is attained at m iff a pinching has all its eigenvalues equal to k/r for P. By the effect parametrization this is equivalent to existence of m (not necessarily mutually orthogonal) projections R_i on K satisfying
    
    sum_i R_i=(r/k) I_K.                                    (3)

Indeed in the scalar pinching each E_i=(k/r)R_i of rank r_i, and conversely (3) implies sum ranks r by taking trace, and the isometry construction realizes the scalar pinching. Thus the exact cardinality for any two-level positive matrix reduces to the classical scalar sum-of-projections classification with the specified dimension k. The same criterion using I-P is equivalent. Do not confuse existence in some dimension with existence in this one.

For m=3, (3) implies r/k in {3/2,2,3}, since r/k>1. To see the necessity directly, for two projections R_1,R_2 put X=R_1+R_2-I and Y=R_1-R_2. Then XY=-YX and Y^2=I-X^2, so every eigenvalue of R_1+R_2 in (0,2) other than 1 is paired with its reflection about 1. But R_1+R_2=lambda I-R_3 has spectrum in {lambda,lambda-1}. For 1<lambda<2 this forces lambda=3/2; for 2<lambda<3 only lambda-1 can occur and its reflection is absent. lambda>3 is impossible by order. The ratios k/r=1/3,1/2,2/3 are all feasible in the prescribed dimension: use a direct sum of rank-one Fourier flattenings on three, two, or three coordinates respectively (take complements in the last case). Thus exactly those three ratios admit the unrestricted optimum using at most three summands, including zero blocks.

The projection scalar-sum classification itself is prior art: Kruglyak--Rabanovich--Samoilenko, *On sums of projections* (2002), DOI 10.4213/faa201, and *Decomposition of a scalar matrix into a sum of orthogonal projections* (2003), DOI 10.1016/S0024-3795(03)00390-2. The latter explicitly treats the dimension-dependent minimum number of summands. We claim no novelty for that classification, nor a solution of a known projection-sum problem. The contribution is its precise connection to fixed-dominator spectral joins, the full rank-two moment formula including the nonflat regime, and independent confirmation of the concurrent unbounded measurable reduction.

## 3. Concave moment and stop-loss companion audit

The central-envelope result uses local distribution d_x, support dimension r_x, energy h_x and Ky Fan function K_x. Relative to the established central construction, the stop-loss dual in Agent 27's pinned proof is exact: K_x(t)-bt is inf_{a>=0} [(a-b)t+T_x(a)]. If d_x(b)>0 then T_x(b)>0, and for t below the ratio infimum on a<b, the terms are uniformly positive by splitting near and away from b. At the finite infimum a sequence shows K_x(t)<=bt, justifying the strict ceiling in type I, rather than a floor at integer equality. The d_x(b)=0 branch must be handled separately and is handled.

For f unbounded continuous concave and nondecreasing with f(0)=0, local finite support Jensen bounds the f-moment by r_x f(h_x/r_x), while on infinite support the tangent at zero gives c h_x, c=f'_+(0). The Fourier spectral patterns approach both selected rank and energy jointly by capped simple approximations; continuity of the perspective at positive finite arguments, monotonicity and the slope at zero cover all four finite/infinite cases. Countable pattern selection uses finite maxima on central pieces; it does not presume measurable selection from arbitrary operator tuples. Finiteness of the integrated bound gives measurability by upper-projection traces <=V/f(b), hence full moment control. Conversely summably scaled finite witnesses of unbounded moment have partial sums bounded by S and converge in measure: the remaining stage sums are bounded by the vanishing scalar tail times S, and the positive cone is measure-closed. Concavity gives f(delta u)>=delta f(u); any measurable spectral upper bound would then have unbounded f-moment. Append bounded spectral slices of the residual S-W. This proves the claimed universal criterion and the p in (0,1) specialization; no error found. The infinite-support case requires c=infinity for those powers, as stated. No claim is made for bounded f, where measurability is not implied by moment control.

The concurrent fixed-m reductions remove the boundedness frontier, while Section 2 gives the distinct exact rank-two moments. A useful next distinct task is the rank-three perturbation in the nonflat regime or general block-compression Horn feasibility for strict thresholds. The original Bourin--Lee Conj. 3.10 remains counted once.

## 4. Evidence and limits

The proofs are analytic. The [exact rational arithmetic regression](../sims/rank-two-fixed-cardinality-critic.py) checks 39,600 parameter pairs (3<=r<=200, 1<=m<=200), including exceptional majorization, m=2 reverse-pair consistency and odd-dimensional trine weights. This is a sanity check, not a proof of operator-theoretic assertions. No Lean check is claimed (main obligations are measurable-operator polar identities and operator trace theory). Scoped literature searches on 1 December 2026 found the above classical scalar-sum theorems; no matching fixed-cardinality spectral-join rank-two formula was located. Comprehensive priority and independent review of the new companion remain pending.
