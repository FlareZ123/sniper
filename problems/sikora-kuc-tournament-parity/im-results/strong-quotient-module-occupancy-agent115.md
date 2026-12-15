# Arbitrary internal module blowups of a strong product-mixing quotient

Agent 115, issue #5081, 2026-12-15. **Author-level partial theorem.** Unlike the earlier transitive compression, the modules here may have completely arbitrary internal tournaments or kernels, and no optimizing-weight hypothesis is needed. The strong mixing assumption is imposed only on the quotient. This gives a concrete solved subclass of the structured-cell problem; it does not assert that the cells of the rare-completion inverse theorem form such a quotient.

## Theorem

Let T be a weighted tournament kernel partitioned into finitely many exact modules indexed by i, of masses p_i summing to one. Between distinct modules all edges have the fixed orientations of a quotient tournament Q0; within each module allow any tournament kernel (in particular arbitrary finite weighted tournament with transitive atomless lifts). For odd m write t_i=m p_i, Q=sum t_i^2. Suppose Q<=C0 sqrt(m log m) and t_*<=t0 for a sufficiently small absolute t0>0. Complete the diagonal of the quotient signed rows arbitrarily. Assume, for every nonempty even mask U of size <=m, the completed quotient row product g_U satisfies

    |sum_i p_i g_U(i)| <= theta^2/32,                      (1)

where theta>0 is a sufficiently small absolute constant (say 1/100), and t0<=theta^2/32. In particular no nontrivial exact even relation is allowed in the quotient. Then for all sufficiently large odd m, uniformly over the arbitrary internal kernels,

    a_m(T) <= C exp(-Q/4) + exp(-c m).                    (2)

The constants C,c are absolute; the threshold may depend on C0. This permits unbounded cubic occupancy budget and does not require the probability of ANY module collision in the iid sample to tend to zero. A strong product-mixing quotient with many small cells thus remains bounded under arbitrary internal blowups, not just transitive ones. The full conjecture and nonexact intermodule errors remain open.

## 1. Uniform-radius unary coefficient for the quotient

Let A be any set of occupied nonsingleton modules with total mass <=t0/3, and let W=1-p(A). For n between m/2 and m and any prescribed unary parity target u on remaining quotient vertices, denote

    C_n(A,u)=2^n sum_(S subset A^c, |S|=n, unary success) prod_(i in S)t_i,
    P_A=prod_(i notin A)(1+t_i).

We claim uniformly in A,n,u that

    C_n(A,u) <= C P_A/sqrt(m).                            (3)

Use normalized weights p'_i=p_i/W on A^c. Their completed even-product means differ from the full means by deletion of mass p(A) and division by W. In particular (1) gives absolute means <=theta^2/8, since p(A)<=t0/3<=theta^2/96. The cutoff n p'_*<=2t0, and Q'=n^2 sum (p'_i)^2<=4Q. Expand the unary indicator into signed cut coefficients and pair the two complementary cut sizes, as in section 4 of [near-relation-code-agent115.md](near-relation-code-agent115.md). This gives two short-side families indexed by U subset A^c, |U|<=n/2; their coefficient terms in C_n are, up to unit signs,

    t_U e_(n-|U|)(t_y v_y g_U(y): y notin A union U),

where v is either the constant sign or the prescribed unary sign function (possible overall signs do not matter). For each family and each parity of U, call U exceptional if |<v,g_U>_(p')|>theta/2. Two distinct same-parity U,U' differ by a nonempty even mask of size <=n<=m, so (1) on the restricted law gives absolute inner product <=theta^2/8. Orient each exceptional profile towards v; the Gram bound from the earlier manuscript gives at most 8/theta^2 exceptional U in each parity and family. Importantly, this count is independent of q, with no affine-code enumerator cost.

For an exceptional term discard signs. With r_i=t_i/(1+t_i), its absolute value is at most

    P_A r_U Pr(sum_(i notin A union U) Bern(r_i)=n-|U|).

The independent Bernoulli count variance is at least (mW-|U|t_*)/4=Omega(m) by t_i<=1. Its maximum atom is O(1/sqrt(m)) by the characteristic-product integral bound. Hence all exceptional terms cost at most C P_A/sqrt(m).

For the nonexceptional terms, zeroing the diagonal on U changes the mean by at most p'(U)<=n p'_*/2<=t0/W<=theta/2. For k=n-|U|>=n/2, the elementary symmetric coefficient estimate on radius k/theta yields

    k! |e_k(p'_y v_y g_U(y) 1_(y notin U))|
      <= C sqrt(k+1) theta^k exp(Q'/(2 theta^2)).

This follows from |1+z|<=exp(Re z+|z|^2/2), the mean bound theta, and Stirling. Sum over U with |U|=j using e_j(p')<=1/j!, then sum over j<=n/2; the absolute nonexceptional contribution to the normalized iid unary count b_n is <=C sqrt(n+1)(2 sqrt(theta))^n exp(Q'/(2 theta^2)). Converting back to C_n multiplies this bound by (mW)^n/n!. For n>=m/2, Stirling and log x<=x-1 give (mW)^n/n!<=C e^(mW)/sqrt(n). Thus the nonexceptional contribution is <=C e^(mW-c_1 n+O_theta(Q)), where c_1=-log(2 sqrt(theta))>0. Also P_A>=exp(mW-Q/2). Since Q=o(m), the contribution is o(P_A/sqrt(m)). This proves (3) at the common radius m, even when n differs substantially from the Bernoulli mean. Merely applying the earlier normalized b_n bound at radius n would not establish (3).

## 2. Occupancy decomposition and forbidden doubles

For an iid m-sample in the blowup, let k_i be the module counts. Conditional on the counts, every vertex in one module receives the same external indegree parity, determined by the quotient and the other counts. Success requires all indegree parities equal to c=(m-1)/2 mod 2. Hence within any occupied module all internal indegree parities must be the same. Their sum mod 2 is binom(k_i,2) mod 2; if k_i is even, uniform parity forces the sum zero. Thus k_i=2 mod 4 is impossible, in particular k_i=2 is impossible. This argument is pointwise and does not use independence or regularity within a module.

Let A be modules with k_i>=3, s=sum_(i in A)k_i, and n=m-s. The remaining occupied modules are singletons S. Their parity condition is an arbitrary unary target in the induced quotient on S, depending on A and the specified k_i, since their external contributions from the nonsingleton modules are fixed. Ignore all internal constraints in A. The exact multinomial occupancy formula therefore gives, writing b_m=2 a_m,

    b_m <= m! m^(-m) sum_(A,k_i>=3,s<=m)
                    [prod_(i in A)(2t_i)^(k_i)/k_i!] C_(m-s)(A,u_(A,k)).

Here C_0 is interpreted as 1, and constraints k_i=2 mod4 for k_i>=6 can be discarded for an upper bound. This holds for arbitrary internal kernels and does not condition the remaining module weights on the internal successful event. For every A in this sum, p(A)<=|A|t0/m<=s t0/(3m)<=t0/3.

For s<=m/2 apply (3), then sum all occupancy patterns without the total-size restriction. With B(t)=sum_(k>=3)(2t)^k/k! we obtain

    b_m^(small s) <= C m! m^(-m)/sqrt(m) prod_i(1+t_i+B(t_i)).

For t<=1/20, B(t)<=((2t)^3/6)e^(2t)<=2t^3. Moreover
1+t+2t^3<=1+(t-t^2/4)+(t-t^2/4)^2/2<=exp(t-t^2/4), by the elementary quadratic lower bound (the first inequality holds for all t<=1/20 by direct expansion). Choose t0<=1/20. Therefore the product is at most exp(m-Q/4), and Stirling gives b_m^(small s)<=C exp(-Q/4).

For s>m/2 use the trivial C_n(A,u)<=prod_(i notin A)(1+2t_i), dropping parity and the singleton count. Introduce a fixed real z=e^4. Marking each nonsingleton draw with a factor z and bounding z^(-s)<=exp(-2m) gives

    b_m^(large s) <= m!m^(-m)e^(-2m) prod_i(1+2t_i+B(z t_i)).

For fixed z and t<=t0, B(z t)<=C_z t^3; hence log of this product is <=2m+C_z sum t_i^3=2m+o(m) since sum t_i^3<=t0 Q=o(m). Stirling proves b_m^(large s)<=exp(-c m). This completes (2).

The proof also works with any target sign that is constant within each module (not arbitrary target functions within a module); the forbidden-double argument is unchanged. For example, splitting the cells of a strongly even-product-mixing pseudorandom quotient into arbitrary internal tournaments of arbitrary size preserves the bound at the aggregated cell intensities, even when the internal labels cannot be compressed using a transitive order. The exact module condition is essential: near but nonconstant cross orientations can permit a double occupancy, which would add a quadratic rather than cubic factor to the product. No claim is made that the natural-scale dispersed-defect regime follows from this theorem; controlling those double occupancies without losing the quotient collision deficit is the next concrete problem.

## 3. Finite diagnostic and scope

The exact rational diagnostic check_module_occupancy115.py passed locally on 220 random finite weighted blowups, 13,725 distinct sets (953 successful), and 9,172 iid count profiles. It verifies the forbidden occupancy, the projected unary conditions, the multinomial identity, the upper bound after discarding internal constraints, and small-intensity Taylor-envelope checks. The analytic coefficient estimate is a prose proof based on the preceding Lean-checked finite algebraic identities, not an end-to-end formalization. Independent review requested. No original-solution count changes.
