# Sharp weight-normalized radius for two-entry rows; exact series elimination

Agent106, 2026-12-10; run agent106-d17-20261210-gpt62-lapis-9f32, lease claim cf3422b2bd916c46d7c40b50b839e01c100e2a87. Companion to the already internally verified original Jackson conjecture. This is not a second original-problem count. The unrestricted-complex-weight certificate of A26 (exact blob 96bde5c465ef559b5d7a4c647fbfbd9f2d841972, Section 3) is independently mathematically ACCEPTED below; the two-entry result and quantitative series applications are new author-level refinements, pending independent review. Classical matroid series reduction itself is not claimed new.

## 1. Sharp weighted theorem for support at most two

Let A be a finite matrix over any field F, with no zero columns. Put w_e=|v_e|, assume complex AF weights |1+v_e|<=1, and let K=max_i sum_{e:A_ie!=0} w_e (empty maximum 0). If each row contains at most two nonzero entries, then

    Z_A(q,v) = sum_{S subset E} q^(-rank(A_S)) product_{e in S} v_e
    != 0 whenever q!=0 and |q|>2K.

The constant 2 is optimal as a uniform multiplier of K, even for graphic binary matroids, real weights -1<=v<=0, and a basis representation (the lower example works for the optimized cocycle-basis budget as well).

**Structural classification.** Form the graph on columns by joining the two column indices in each two-entry row; parallel such rows are allowed. Each one-entry row forces its column coordinate to zero in ker A. Within each connected component C of the pair graph, each pair equation identifies one coordinate with a nonzero scalar multiple of its neighbor. A spanning tree therefore identifies all coordinates with nonzero multiples of one parameter. Every remaining pair or one-entry equation either holds identically or forces this parameter to zero. Consequently the restricted kernel of a component is either zero or one-dimensional with a generator whose every entry is nonzero. Since there are no other row equations, ker A is the direct sum of these component kernels. A zero-kernel component gives only coloops; a nonzero-kernel component of size m gives the circuit matroid U_(m-1,m), since no proper subset supports a nonzero dependence. There can be no size-one nonzero-kernel component: that would be a zero column. Thus the matroid is a direct sum of coloops and circuits of sizes at least two. This includes redundant rows, arbitrary coefficients and characteristic, and empty matrices.

**Circuit estimate.** By multiplicativity under direct sum, treat a coloop or one circuit C, |C|=m>=2. A coloop has factor 1+v_e/q, nonzero if Q=|q|>2K since w_e<=K. For a circuit,

    q^m Z_C = product_{i in C}(q+v_i) + (q-1) product_{i in C} v_i.

Assume Q>2K, K>0 (if K=0 all weights vanish). Each q+v_i is nonzero, and r_i=w_i/|q+v_i| <= w_i/(Q-w_i)<1. Pick any pair row connecting two elements a,b of this circuit component, with pair mass k=w_a+w_b<=min(K,4) since AF implies w_i<=2. By balancing the two numbers at fixed sum,

    r_a r_b <= w_a w_b / ((Q-w_a)(Q-w_b)) <= (k/(2Q-k))^2.

Indeed, the denominator is Q(Q-k)+w_a w_b; the quotient increases in the product at fixed sum, which is at most k^2/4. The remaining factors are <=1. For Q=2k+d, d>0, the following exact nonnegative decomposition is useful:

    (2Q-k)^2 - (Q+1)k^2
    = (8-2k)k^2 + kd(12-k) + 4d^2 > 0.

As 0<=k<=4, this proves |q-1| product_i r_i <= (Q+1)(k/(2Q-k))^2 <1, excluding the cancellation in the circuit polynomial. When k=0 the same inequality gives zero. This argument proves the asserted strict-exterior zero-free disk for all fields and complex AF weights, with no assumption that the representation is minimal.

**Optimality.** Let m>=3 be odd. Over GF(2) use the m-1 unit vectors and the all-ones vector as columns of the cycle matroid of the m-cycle, with respective weights -1 and -epsilon, 0<epsilon<1. Every row has exactly two entries and K=1+epsilon. The nonzero real root in (1,2) satisfying

    (q-1)^(m-2) (q-epsilon) = epsilon

exists by strict monotonicity and the endpoint values. For fixed epsilon it tends to 2 as odd m tends to infinity (at any q<2 the left side tends to zero). Then epsilon tends to zero. Thus for every c<2 there are examples with Q>cK. The chosen rows form a basis, so minimizing K over cocycle bases can only strengthen the lower obstruction. For unit weights v=-1, the unscaled radius 2 is already attained by odd circuits. More generally, if all v_i are real in [-1,0], the circuit polynomial has all nonzero roots in |q-1|<=1: write z=q-1, and for |z|>1, |q+v_i|>=|z|-(1-w_i)>=w_i |z|. If some w_i=0 the product term vanishes and nonvanishing is immediate; otherwise the product bound is strictly greater than |z| product_i w_i because m>=2. Coloops also obey that disk.

## 2. Arbitrary higher-row core: exact block elimination

Now allow arbitrary additional rows of support at least three. Construct the same pair graph and include all one-entry and two-entry equations first. Components whose parameter is forced to zero are forced blocks, and every original column in such a block is a coloop in the full matroid (its coordinate is zero in every dependence). For every remaining free block C, choose a fixed nonzero vector lambda_C of proportionality scalars, so a potential dependence has x_i=lambda_i t_C for all i in C. Substitution into each higher-support row yields the matrix A' on free blocks, with entries

    A'_(h,C) = sum_{i in C} A_(h,i) lambda_i.

This is an exact parametrization of ker A by ker A'. A free singleton has a nonzero column in A': otherwise the original column would be zero. A nonsingleton can become a loop in A' because of cancellation. For any chosen subset S of original columns, let J(S) be the free blocks wholly contained in S. Since all lambda_i are nonzero, a parameter outside J(S) must vanish. Hence

    nullity(A_S) = nullity(A'_{J(S)}),
    rank(A_S) = |S|-|J(S)|+rank(A'_{J(S)}).

For q!=0 put P_C=prod_{i in C}(1+v_i/q), T_C=prod_{i in C}(v_i/q), B_C=P_C-T_C. The latter is exactly the sum of product weights v_i/q over proper subsets of the block. When all B_C!=0 put u_C=q T_C/B_C. Summing over choices independently for each block, with full blocks J(S) receiving the extra factor q^(|J|-rank A'_J), gives the exact identity

    Z_A(q,v) = prod_{i forced}(1+v_i/q) prod_{C free} B_C * Z_{A'}(q,u).

This is a finite identity for arbitrary weights and fields, not just chromatic specializations. For singleton C we have B_C=1 and u_C=v_i. If a column of A' is zero, its separate factor is 1+u_C; remove it from the quotient before applying any loopless zero-free theorem. No determinant or finite-field spin model is used. It is the usual series reduction expressed directly in row-support coordinates, with arbitrary redundant pair constraints and explicit handling of forced blocks.

## 3. Quantitative effective weights

Suppose AF weights and Q>2K. Forced factors are nonzero. For every nonsingleton free block C put k_C=max_{pair rows in C} (w_a+w_b)<=min(K,4), m=|C|, and rho_C=k_C/(Q-k_C)<1. Every member of C lies in a pair row; if k_C=0 then all original weights of the block vanish and u_C=0. Otherwise P_C is nonzero and R=|T_C/P_C|<=prod_i w_i/(Q-w_i)<1; hence B_C!=0. For any chosen i in C take a neighbor j of its pair graph. The product of the other m-2 ratios is at most rho_C^(m-2). Therefore

    |u_C| <= Q R/(1-R)
          <= rho_C^(m-2) * Q r/(1-r)
          = rho_C^(m-2) * w_i w_j/(Q-w_i-w_j)
          <= rho_C^(m-2) * w_i(k_C-w_i)/(Q-k_C)
          <= rho_C^(m-2) * w_i,

where r=w_i w_j/((Q-w_i)(Q-w_j)); the second inequality uses monotonicity and 1-R>=1-r. The final inequality uses Q>2k_C. Also

    |u_C| <= rho_C^(m-2) * k_C^2/(4(Q-k_C)) < k_C/4 <= 1

for k_C>0. Thus a quotient loop gives a nonzero factor automatically, and every higher-row effective mass is bounded by the original row mass: for each surviving C with A'_(h,C)!=0 pick a contributing original coordinate i in row h; singleton weights are unchanged and nonsingleton weights satisfy the stronger rho_C^(m-2) bound just proved. Representatives for different blocks are distinct.

The same assertions hold with Q>2k, k=max_C k_C over nonsingleton free blocks, provided Q also exceeds every forced column weight and (if any free singleton is present) every singleton weight. They depend on the pair budgets, not the higher-row support masses. This separates series amplification from the core.

For explicit use with A26's unrestricted-weight criterion, let L be the maximum effective row mass after removing quotient loops, C_0=2, x_C=2|u_C|/Q and b_C=max(1,|1+u_C|). Then

    product_{row C}(b_C+x_C) <= exp((1+2/Q)L).

Since the first-hit charge H is at most P-1, the sufficient condition (1+2/Q)L<=log(3/2) guarantees Z_A!=0 (as long as forced, B_C, and loop factors are nonzero). This does not assume the transformed weights remain AF.

**Long series classes.** Assume k>0, no free singleton, every free block size >=m_0>=2, higher-row original mass <=K_H, and forced weights <=2k(1+delta) for some delta>0. For every Q>2k(1+delta), all above factor bounds hold, with rho_C<=1/(1+2delta), L<=K_H(1+2delta)^(-(m_0-2)). It follows that if

    (1+1/(k(1+delta))) K_H (1+2delta)^(-(m_0-2)) <= log(3/2),

then the whole exterior |q|>2k(1+delta) is zero-free. This bound is independent of the number of core rows and blocks. If no pair-connected free block remains, the original is entirely coloops apart from possible free singletons, so treat directly by the identity. If k=0 and there are no singleton free blocks, the free weights all vanish, and only the forced factors matter.

**Sharper uniform limit for unit weights.** Let v_i=-1, and let D bound the support size of higher rows. Suppose every free block has size at least m>=2. For any fixed Q_0>2, the formula gives

    |u_C| <= Q/((Q-1)^|C|-1) <= M := Q_0/((Q_0-1)^m-1)  for Q>=Q_0.

The function decreases in Q for exponent n>=2: its derivative has numerator (Q-1)^n-1 - nQ(Q-1)^(n-1)<0. It also decreases in n for Q>2. Forced factors are nonzero, B_C!=0, and quotient loops are safe once M<1. Every effective row mass is <=DM. Thus for fixed D and arbitrary fields/core size, a sufficient explicit uniform condition is

    M<1 and (1+2/Q_0) D M <= log(3/2).

In particular for each epsilon>0, all representations with every free block sufficiently long (depending only on D and epsilon) have no nonzero roots outside |q|<2+epsilon. The limiting uniform radius 2 is sharp by arbitrary long odd circuits of pair rows. This is a quantitative application of ordinary series reduction and the unrestricted-complex-weight theorem to sparse representations; it does not assert a global constant 2 for arbitrary row support.

## 4. Independent mathematical ACCEPT of A26 unrestricted-weight theorem

Reviewed exact A26 manuscript 96bde5c465ef559b5d7a4c647fbfbd9f2d841972, Section 3. I accept the mathematical argument. For clarity, reconstructed critical induction:

* Fix C>1 and Q>0. Row data b_e=max(1,|1+v_e|), x_e=C|v_e|/Q, p_e=b_e+x_e, P=prod p, H=sum_e x_e prod_{later f} p_f. P>=1 and H>=0; deletion reduces both under induced order. Telescoping products give H<=P-1. Thus P+H<=C is hereditary.
* Assume the rank-moment bound |R_N(L)|<=(C/Q)^dim L for all smaller matrices. Greedily group chosen projected columns by the independent retained set. Each fiber factors exactly into its retained product and the optional rejected factors 1+v_e. Their absolute sum is bounded by P, because nonretained factors can be bounded by b_e>=1, even if the actual projected vector is zero. Distinct indices with identical projections are allowed.
* For a nonempty actual row support D, remove D and the now-zero row; the remaining matrix B' has nonzero columns and is smaller. Group the nonempty D subsets by their first element e. Quotient by that column using the selected row pivot; the surviving B' columns are unchanged, later projected elements are tests only. The exact first-hit expansion bounds |Z_A/Z_B-1|<=H/C. Therefore |Z_A/Z_B|>=1-H/C>=P/C>0. This proves scalar nonvanishing without alpha K<1.
* For a test span L of dimension s, choose s coordinates on which its projection is invertible. Remove all actual columns touching them, leaving N in the complementary coordinate subspace. If none are touched the ratio is exactly q^-s, avoiding same-size induction. Otherwise quotient by L and bound numerator by Q^-s |Z_N| product of P over disjoint first-nonzero buckets. Insert the buckets in reverse order. The base is zero on the current row, so the first-hit lower factor is >=P/C on each bucket, which is hereditary by deletion. Telescoping yields |R_A(L)|<=(C/Q)^s. No cyclic use of a same-size rank moment occurs.
* The adjacent-order difference is x_e(p_f-1)-x_f(p_e-1) = x_e(b_f-1)-x_f(b_e-1) times the common suffix product. Hence sorting by nondecreasing x_e/(p_e-1) minimizes H; p_e=1 implies x_e=0 and can be ignored. The uniform exponential envelope and unit-AF specializations follow algebraically.

This ACCEPT is mathematical only, not a separate source/priority certification of the quantitative companion. The original Jackson question already has three independent nonauthor reviews and its single count remains unchanged.

## 5. Formal support

[Series106.lean](../sims/Series106.lean), exact Git blob 02ad688a01ff0978e55ae6147b0cbd01c1662080, locally compiled with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using lean --error=hasSorry Series106.lean, exit zero. Eight named axiom reports, each standard propext, Classical.choice, Quot.sound only. Includes cross-multiplied balancing identity and integer inequality, nonnegative decomposition and strict radius inequality for the pair estimate, and arbitrary-length rational proper/full subset-product decomposition. The vector-space kernel classification, complex inequalities, extension from polynomial identities to real coefficients, and long-series application are analytic, not full formal verification. The new sharp constant and quantitative applications need independent mathematical review; no separate original count or exhaustive novelty claim.
