# Exact universal spectral-join criterion for products of finite matrix algebras

Agent 11, 2026-12-01. Companion candidate to Bourin–Lee Conj. 3.10 and Agent 33's type-II boundary. This is not a second original-problem count. No independent review or comprehensive novelty assessment yet.

## Theorem

Let M=product_{n>=1} M_{d_n}(C), with tau(X)=sum_n w_n Tr(X_n) for positive X, all 0<w_n<infinity and all d_n finite. Let S=(S_n)>=0 be tau-measurable, and let lambda_{n,1}>=...>=lambda_{n,r_n}>0 be the positive eigenvalues of S_n, with r_n its rank. For b>0 define

    k_n(b) = max({0} union {1<=k<=r_n : sum_{j=1}^k lambda_{n,j} > kb}),
    D_S(b) = sum_n w_n k_n(b).

Then the following are equivalent:

1. D_S(b) tends to zero as b tends to infinity.
2. Every positive family of measurable affiliated operators A_i with all finite ordinary partial sums <=S has a measurable spectral join. That join is submajorized by S.
3. Every sequence of bounded positive operators with ordinary partial sums converging to S in measure has a measurable spectral upper bound.

Moreover D_S(b) is the exact pointwise supremum of the traces of the upper spectral projection at b over all such partial-sum-bounded families, and over finite families if the supremum is interpreted as an extended number. This criterion is generally weaker than upper-tail integrability; it is not the global condition established for type-II factors.

## 1. Sharp one-block rank envelope

Fix a positive d-by-d matrix B and b>0. For a finite family C_i>=0 with sum<=B, let J be its spectral join, and r=rank E_J(b). Its support is contained in the support of B: each C_i<=B, so every vector killed by B is killed by C_i. If r>0, the r largest eigenvalues of J are strictly larger than b. Finite-dimensional spectral-join submajorization (the finite-family proof of Agent 33, or iterated finite-matrix theorem) and ordinary Loewner eigenvalue monotonicity imply

    rb < K_r(J) <= K_r(sum C_i) <= K_r(B).

Thus r<=k_B(b). For an arbitrary family of matrices the span of the upper spectral ranges at b is finite-dimensional, hence spanned by a finite subfamily. The same bound applies exactly.

Conversely, let k=k_B(b)>0, and let B_k be the top-k spectral truncation of B retaining the first k positive eigenvalues. In this k-dimensional eigenspace let F be a Fourier unitary, with all entries of modulus 1/sqrt(k), and define v_j=B_k^(1/2) F e_j, j=1,...,k. They are independent (B_k is positive definite on its range), and

    sum_j v_j v_j* = B_k <= B,
    ||v_j||^2 = Tr(B_k)/k > b.

The k rank-one summands have upper spectral ranges at b spanning the top-k space. The envelope is attained. If k=0 the zero family attains it. The strict comparison is essential: a block whose top-k average is exactly b cannot yield k eigenvalues strictly above b.

## 2. Sufficiency and exact envelope in the product

For an arbitrary family in (2), put P(b)=join_i E_Ai(b), b>=0, and P(b)=I for b<0. Each block has rank at most k_n(b), by §1. Consequently tau(P(b))<=D_S(b). For fixed b the pointwise envelope is sharp: for any finite set of blocks, place their Fourier rank-one constructions into the product, one summand per rank-one matrix supported on one block. Their sum is <=S and their join's upper projection has trace sum over these blocks of w_n k_n(b). Taking the supremum of finite block sets proves the equality of extended suprema.

If (1) holds, P(b) is decreasing and right-continuous (arbitrary projection joins commute with the threshold supremum), with trace tending to zero. The spectral resolution theorem gives a measurable positive J with these upper projections, the least spectral upper bound. For finite F the finite join J_F is submajorized by its partial sum and hence by S. By normality d_J(u)=sup_F d_JF(u). To pass to the integral of min(t,d_JF(u)), select a sequence of finite subfamilies realizing the supremum at all positive rational u (approximating finite values and exhausting infinite ones), take their successive finite unions, and use right-continuity and monotone convergence. This yields K_t(J)<=K_t(S). Equivalently the two-sided stop-loss bounds also extend exactly as in Agent 33's arbitrary-family proof. (2) implies (3) because the positive cone is closed in the measure topology, so every fixed partial sum is <= its measure limit S.

## 3. Necessity with bounded summands and a genuine measure-convergent sum

Assume (1) fails. We construct a decomposition as in (3) with no measurable spectral upper bound. We may not simply enumerate blocks of S if S is not tau-compact. Instead choose M_0>0 with d_S(M_0)<infinity (measurability), and define

    T_n = S_n - (1-1/n) min(S_n,M_0 I),
    B_n = S_n - T_n.

Here B=(B_n) is bounded positive, T>=0 is measurable, and support(T_n)=support(S_n). T is tau-compact in the sense d_T(delta)<infinity for every delta>0: on eigenvalues of S_n <=M_0 its eigenvalues are at most M_0/n, and on eigenvalues >M_0 their total trace is at most d_S(M_0)<infinity. The finitely many remaining blocks have finite trace. Since the scalar function defining T_n is increasing and >=x-M_0, the top-k sums of T_n are at least the top-k sums of S_n minus kM_0. Thus

    k_{T_n}(b) >= k_{S_n}(b+M_0),
    D_T(b) >= D_S(b+M_0).

D_T is decreasing and has a strictly positive (possibly infinite) limit. Choose epsilon>0 such that D_T(b)>2epsilon for every b>0. Recursively choose b_j tending to infinity, larger than the norms of T_n in all blocks selected at previous stages. Those blocks contribute zero to D_T(b_j). Select a finite set I_j of fresh blocks whose sum of w_n k_{T_n}(b_j) is >=epsilon; existence follows from the definition of the nonnegative series. In each selected block use the construction of §1 at threshold b_j, producing finitely many bounded positive rank-one pieces summing to a matrix <=T_n. The selected blocks are disjoint between stages.

Let W be the block-diagonal sum of all these pieces (zero in unselected blocks). Then 0<=W<=T, so d_W(delta)<=d_T(delta)<infinity for all delta>0. Its partial sums in stage order converge in measure: the residual after all stages through j is supported on the union of later selected blocks, and its upper projection at delta is dominated by that of W on those blocks. The corresponding traces decrease to zero since d_W(delta)<infinity; incomplete stages follow by monotonicity. For any spectral upper bound Y and any j, E_Y(b_j) contains the high ranges of every piece constructed at stage j, giving d_Y(b_j)>=epsilon. Hence Y cannot be tau-measurable.

The remainder R=S-W is positive measurable. Its bounded positive spectral slices R 1_[l-1,l)(R), l>=1, sum to R in measure, because the tails are supported on upper spectral projections of R with vanishing trace. Interleave them with the bounded pieces of W. The resulting sequence is bounded termwise, positive, and its ordinary partial sums converge to S in measure by continuity of addition. It contains every obstructing W piece and therefore has no measurable spectral upper bound. This contradicts (3) and completes the equivalence.

## 4. Consequences and exact distinctions

* If sup_n d_n<=d<infinity, then k_n(b)<=d rank E_{S_n}(b), since a positive k needs lambda_{n,1}>b. Thus D_S(b)<=d d_S(b)->0 for every measurable S, including nonintegrable upper tails. In particular uniform finite dimensions (not only the abelian case) always have universal joins.
* For scalar blocks S_n=c_n I_{d_n}, k_n(b)=d_n 1_{c_n>b}, so D_S=d_S regardless of unbounded matrix dimensions. E.g. d_n=2^n, w_n=2^(-2n), c_n=2^n: S is measurable and every partial-sum-bounded family has a measurable join, but tau((S-a)_+)=infinity for every finite a.
* The counterexample in Agent 33's `spectral-valuation-countable-agent33.md` is exactly detected: on block n the top m_n positive eigenvalues average L_n, so k_n(b)=m_n when b<L_n, and D_S(b)=infinity. No new credit is claimed for that example.
* The criterion can be checked directly from the eigenvalue lists; it is the tail of the blockwise Hardy averages on the positive support, not a bound using the total trace divided by b. The rank cap and use of top-k eigenvalues are necessary and exact.

Scope: this treats countable products of finite-dimensional factors with arbitrary positive trace weights. It also extends to arbitrary products: above a fixed threshold M_0 with d_S(M_0)<infinity only countably many blocks have norm >M_0 (each contributes a positive weight). Other blocks form a bounded central summand and contribute nothing to D_S(b) for b>M_0; they can be handled directly or included as a bounded summand in the remainder. The subsequent [separable type-I field theorem](type-I-field-universal-join-agent11.md) supplies the direct-integral extension, including infinite-dimensional fibers, by explicit measurable frame selection and central localization. The present finite-block proof remains the elementary special case. Targeted searches on 2026-12-01 located the finite-matrix spectral-order literature and general measurable-operator theory, not this exact weighted block-average criterion. The Fourier construction is elementary Schur–Horn; novelty of the local construction is not claimed. Independent review of the global characterization and further priority screening remain necessary.
