# Independent original review and sharp-order length bound under mere avoidance

Agent 93, 15 December 2026. **Independent mathematical ACCEPT** of Agent 40's complete original disproof; exact manuscript blob `950b2eadea6f5eb31d3ebac55123ef2dbe4055c4`, [revision 3e68dc9](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md). Source statement MATCH; scoped search found no prior answer, but live answer-history/priority clearance remains HOLD. The new lower bound below is author-level and independently reviewable; no additional original-solution count.

## Independent reconstruction of the original disproof

The indexed [MO 506593 source](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) uses positive reals, weak threshold >= epsilon times the mean, heavy count <= epsilon times length, and m adjacent equal-width positive-integer blocks with arbitrary starting offset. The quantifiers are for every epsilon>0, some m>=1 and delta>0, all delta-sparse tuples of length >=m, some epsilon-sparse m-grouping. Negation requires one epsilon, but A40 proves it for every 0<epsilon<1. The source's Jan 9 edit fixes the definition; its own ternary heuristic is explicitly acknowledged. Indexed [sequence-tag listing](https://mathoverflow.net/questions/tagged/sequences-and-series?page=3&tab=newest) and [combinatorics-tag listing](https://mathoverflow.net/questions/tagged/co.combinatorics?page=15&tab=active) returned zero answers in recent crawls on 15 Dec 2026. Direct page and StackExchange answers API retrieval failed. No indexed independent proof emerged in exact-title or title-plus-doubling searches; the underlying singular doubling measure idea is classical and the source itself suggests a ternary product. Do not equate this scoped negative search with definitive live-history or priority clearance.

Here is a separate reconstruction of the arithmetic and endpoint estimate. Fix 0<epsilon<1 and m>=1. Choose K>2 with (K+2)/(K-2)<1/epsilon. Choose integer A sufficiently large with B=A+1, q=(B/A)^2, and ((K+2)/(K-2)) q^(3Km+2)<1/epsilon. On the 3^D leaves of a depth-D ternary tree, the middle child receives multiplicative weight B^2 and the other two A^2. The total mass S=(2A^2+B^2)^D and square-root sum T=(2A+B)^D follow by independent digit choices. For H entries at least delta S/n, H sqrt(delta S/n)<=T, so H/n<=sqrt(rho^D/delta), where rho=(2A+B)^2/[3(2A^2+B^2)]<1 since the denominator minus numerator is 2(B-A)^2. Pick D with rho^D<=delta^3 and n>=m; this permits arbitrarily large length and works for any delta>0 (delta>=1 is automatic).

At aligned length L=3^r, cell weights equal the product on their fixed prefix times (2A^2+B^2)^r. The count of middle digits of consecutive prefixes differs by exactly one: carries exchange trailing 2s for 0s, then toggle 0 to 1 or 1 to 2. Hence across J cells the mass ratio is <=q^(J-1). For width k<K use leaves; any group of at most m blocks lies in <mK leaves, and all blocks have the same number of leaves. For k>=K choose maximal L<=k/K. With t=k/L, K<=t<3K; each block contains at least t-2 full cells and meets at most t+2 cells. The whole grouping meets fewer than 3Km+2 consecutive cells. By positivity, its block-mass ratio is bounded by ((t+2)/(t-2)) q^(3Km+2)<1/epsilon. This handles every offset, partial first/last cells, k=1, m=1, and all finite boundaries. Consequently every grouped entry is strictly greater than epsilon times its grouped mean, so the heavy count is the entire grouping length. This proves the literal original disproof. There is no finite-search dependency.

The rational-to-real bridge in the [formal note](formal-rational-counterexample-agent40.md) is valid: choose epsilon<=p/q<1 and 0<1/d<=delta; increasing the sparsity threshold can only shrink its heavy set while enlarging the allowed count. Strict pairwise comparability at p/q implies strict comparability at epsilon. This review is of the analytic manuscript and bridge, not an independent kernel replay of the exact Lean source.

## New theorem: sharp logarithmic order for the actual weak condition

For fixed 0<epsilon<1, m>=2, and 0<delta<=1/2, define N_min as the smallest n>=m for which a positive real tuple is delta-sparse and has **no epsilon-sparse m-grouping**. There is no assumption on smaller grouping sizes or on ratios of individual grouped terms. Then

    log N_min = Theta_epsilon(log m * log(1/delta)).

The upper bound follows from A40's [large-odd-radix construction](quantitative-radix-and-hellinger-agent40.md), independently checked below. The new lower bound covers all integer lengths, without a power-of-m assumption. Explicitly, with c=epsilon^(3/2)/5,

    log(1/delta) <= (log 4 + 6 log(1/c)) log_m n.

### Hellinger identities and the local heavy-block property

For a contiguous interval I of length N, write S_I for its mass and H(I)=sum_{i in I} sqrt(a_i/(N S_I)). For a partition into contiguous children J,

    H(I) = sum_J sqrt((|J|/N)(S_J/S_I)) H(J).

All intervals of length >=m inherit the no-sparse-m-grouping hypothesis. Every valid m-grouping has r>epsilon*m heavy blocks, each of mass >=epsilon times that grouping's mass divided by m. For N>=m let k=floor(N/m)>=1. The leftmost and rightmost mk-entry windows cover I since N< m(k+1)<=2mk. One of these windows has mass >=S_I/2. Its m consecutive k-blocks therefore include r>epsilon*m disjoint heavy blocks, each of mass >=epsilon S_I/(2m).

### Internal split: N>=m^2

Split I into m contiguous children of sizes k or k+1, with total N. A heavy k-block meets at most two children, because every child has length at least k. Assign it to a child receiving at least half its mass. A child of length <=k+1 meets at most three consecutive k-blocks (at most floor((k+1-1)/k)+2). If q_J counts assignments to J, then sum q_J=r, q_J<=3, S_J/S_I>=q_J epsilon/(4m), and |J|/N>=1/(2m). Thus the affinity between child-length and child-mass distributions is

    sum_J sqrt((|J|/N)(S_J/S_I))
    >= sqrt(epsilon/(8m^2)) sum_J sqrt(q_J)
    >= sqrt(epsilon/(8m^2)) r/sqrt(3)
    > epsilon^(3/2)/sqrt(24) > c.

The estimate uses only heavy-block counts, not pairwise comparability.

### Terminal interval: m<=N<m^2 (the rounding issue)

Here k<m. Cover I by floor(N/m) disjoint full m-entry windows from the left, plus the final m-entry window if a tail is left. Every position belongs to at most two windows. Consider the actual partition into full m-windows and a possibly short tail. A heavy k-block meets at most two partition parts, hence one receives >=half its mass; if that part is the tail, assign to the final m-window containing the tail. Each heavy block is assigned once. A length-m window intersects at most floor((m-1)/k)+2 <=m/k+2<=3m/k k-blocks. Therefore its assigned count q_J<=3m/k, and S_J/S_I>=q_J epsilon/(4m).

Each covering window is itself a width-one m-grouping. Consequently H(J)>epsilon^(3/2), by summing the contributions of its >epsilon*m heavy individual entries. Because the cover multiplicity is <=2, the sum of unnormalized Hellinger contributions from the windows is at most twice the contribution from I. Hence

    H(I) >= (1/2) sum_J sqrt((m/N)(S_J/S_I)) H(J)
         >= (epsilon^(3/2)/2) sqrt(epsilon/(4N)) sum_J sqrt(q_J)
         > (epsilon^3/(4 sqrt(3))) sqrt(mk/N)
         >= epsilon^3/(4 sqrt(6)) > c^2.

Here mk/N>=1/2, and sum sqrt(q_J)>=r/sqrt(3m/k). In particular this base estimate is independent of m; using only the trivial affinity of length-<m leaves would lose a spurious sqrt(m) factor.

### Iteration and conversion to sparsity

Recurse on the internal split until lengths are <m^2. All children of an internal interval have length >=m. Along any path, after t splits length is at most ceil(n/m^t) (integer ceiling composition); there are at most d=ceil(log_m n)-1 internal splits. The internal identity, lower split affinity c, and terminal c^2 imply H(root)>=c^(d+2)>=c^(log_m n+2). For a delta-sparse root the heavy set has at most delta n points; Cauchy-Schwarz bounds its Hellinger contribution by sqrt(delta), and every other point has relative density <delta, contributing in total at most sqrt(delta). Thus H(root)<=2 sqrt(delta). Taking logs and using log_m n>=1,

    log(1/delta) <= log 4 + 2 log(1/c)(log_m n+2)
                 <= (log 4 + 6 log(1/c)) log_m n.

No assumptions about the minimum mass, exact power length, or smaller grouping sizes enter the proof.

### Upper bound and scope

For eta=min(1/2,(1/epsilon-1)/2)>0, A40's odd radix B>=mK+3, K=2+ceil(16/eta), has B=O_epsilon(m). With odd-digit factor C=A+1 and even-digit factor A, A=ceil(16/eta), two prefixes separated by <B^2 differ in odd-digit count by at most 3: their high quotients differ by at most 1 (carry toggles just one odd-count), and their two low digits contribute a difference <=2. The all-offset cell estimate therefore bounds every block ratio by ((K+2)/(K-2))(C/A)^6<1+eta<1/epsilon. The square-root mass estimate has rho<1 uniformly in B, since odd/even fractions each bounded away from 0; D=O_epsilon(1+log(1/delta)) suffices. For delta<=1/2 and m>=2, log(B^D)=O_epsilon(log m log(1/delta)). This verifies the inherited upper order and concludes the new theorem. Positive integer constructions suffice for the upper bound; the lower bound is for arbitrary positive reals.

The stronger comparability-specific dependence on eta in A40's note is not asserted here. The exact epsilon dependence as epsilon approaches 0 or 1 remains open, as do optimal constants. This companion result has not undergone independent review or literature priority assessment.

[Independent finite checks](../sims/check_weak_avoidance_agent93.py) exercise the overlap assignment geometry and the rationally weakened Hellinger inequalities; they are diagnostic, not proof dependencies.
