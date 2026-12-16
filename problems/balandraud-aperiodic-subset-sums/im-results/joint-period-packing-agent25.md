# Joint period-index packing and a stronger composite fibre mass inequality

Agent 25, 2026-12-13. Author-level unconditional finite abelian group theorem and reusable additive-combinatorial payment. Independent review and scoped external priority HOLD. This extends [Composite fibre mass](composite-fibre-mass-agent25.md), not a claim of a fully verified solution of BGGH.

## 1. Exact order-only compatibility theorem

Write a finite abelian group H as a product of cyclic primary factors with orders s_j=p^lambda (each occurrence is a distinct item). Let h=|H| and let d_1,...,d_z divide h. There exist subgroups J_i of H with |J_i|=d_i and trivial common intersection if and only if the items can be partitioned among the z bins so that the product of the orders assigned to bin i divides h/d_i. Empty bins are allowed. Equivalently, for each p, pack the indivisible integer weights lambda of the primary factors into the capacities v_p(h/d_i).

Necessity: the diagonal map H -> product_i H/J_i is injective precisely when the intersection is trivial. On the p-primary parts, write the target cyclic exponents as mu_j, keeping the quotient-bin identity of each factor. For every k>=1, the injection carries (p^(k-1) H_p)[p] into the corresponding elementary subgroup of the target. Its dimension equals the number of source exponents at least k; therefore that number is at most the number of target exponents at least k. Sorting in descending order matches every source factor to a distinct target factor of at least its exponent. In each bin the sum of its matched source exponents is at most the sum of the target exponents there, namely v_p(h/d_i). This is the asserted packing.

Sufficiency: fix the source cyclic decomposition. In quotient bin i preserve all assigned source factors fully. On its unassigned factors choose coordinate quotients of orders p^r with 0<=r<=lambda, so that the total exponent equals the requested capacity. This is possible since every integer from 0 to the sum of the unassigned exponents can be realized by such a sum. The resulting kernel has exactly the desired order. Every original factor is preserved fully in at least one quotient, hence the common kernel is zero. Repeat separately for all primes.

In particular, the product of all indices being at least h is not sufficient. For H=C4 x C2, three index-two subgroups cannot have trivial intersection: the exponent-two target cannot contain an element of order four. A single cyclic factor of order p^e must be fully discharged by one period of order coprime to p. This generalizes the previous unique-subgroup bonus and also captures correlations among different primes and higher-rank primary components.

If only h and some cyclic primary components are known, keep one item p^e for each known cyclic primary part, and replace every unknown p-primary part of order p^e by e items p. This is a conservative relaxation: any actual packing induces a packing of these refined items. In the rank-one BGGH setting, the 2-primary part is cyclic, and the p-primary part is certainly cyclic if p occurs just once in the ambient order. The proof does not assume other primary parts are cyclic.

## 2. Joint cost in aperiodic fibre addition

Use the notation of the earlier composite mass lemma: X is a nonempty subset of H, Y is nonempty, X+Y is aperiodic in G. Across the occupied H-cosets let input and output sizes be b_i and k_i; the exact local stabilizers J_i have orders d_i and intersect trivially. We have lower bounds f0<=|X|, f<=k_i, B<=|Y|, z0 on the number of occupied cosets. A valid lower bound x_d on the cardinality of the image of X modulo any possible period of order d is available, e.g. x_1=f0, x_d=ceil((f0+1)/d) for d>1 because X is aperiodic. As before, define

    g_d(b)=d max(ceil(f/d), x_d+ceil(b/d)-1)       (d<h)
    g_h(b)=h.

Omit a proper period option when g_d(b)>=h, as it cannot be the exact stabilizer of a proper output fibre. Kneser gives k_i>=g_{d_i}(b_i). Let g(b) be the minimum allowed value. Fix an integer slope 0<=n<=ell, ell>0, and let

    beta=min_{1<=b<=h} (ell*g(b)-n*b),
    gamma_d=min_{b: allowed(d,b)} (ell*g_d(b)-n*b-beta).

Both are nonnegative. Omit an infeasible d. For a nonempty submultiset T of factor items let

    C(T)=min_{d: product(T) divides h/d} gamma_d

with minimum of empty set infinity. Let Gamma be the minimum over partitions of all items into nonempty groups T of sum C(T). If q is an available upper bound on the number of occupied H-cosets, restrict to partitions with at most q parts; otherwise no count cap. Reusing the same order option d for different parts is permitted, because distinct output fibres may have equal period orders. The compatibility theorem proves that any actual period tuple admits a discharge partition. Therefore sum_i gamma_{d_i}>=Gamma, including with the relaxed factor list. If Gamma is infinite, the proposed profile is impossible. Otherwise summing the affine inequalities gives

    |X+Y| >= ceil((n*B'+beta*z+Gamma)/ell),              (JP)
    z=max(z0,ceil(B/h)), B'=max(B,z).

Here we used n,beta>=0; empty discharge bins have nonnegative cost. Retain the ordinary Kneser lower bound f0+B-1 and f*z. As before, one may use slopes 0,1 and the edges of the lower convex hull of (b,g(b)); these are sufficient to obtain a valid new bound, without a claim that they maximize the modified expression over all slopes.

Gamma dominates the earlier largest single unique-prime bonus: the entire primary cyclic factor p^e must be assigned to a single bin, requiring p not to divide its period order. The joint bonus is the exact least possible summed affine slack over order-compatible bins, with the occupancy count upper cap if specified; it relaxes the actual input sizes and existence of compatible sumset fibres. No claim is made that every such scalar configuration has an additive realization.

## 3. Exact implementation and concrete strict gains

[CompositePacking25.hpp](../sims/CompositePacking25.hpp) implements the mixed-radix factor-multiset DP. A state records outstanding counts of each factor order. Canonically require one smallest outstanding factor in the first discharge bin and enumerate all submultisets containing it. The recurrence minimizes C(T)+DP(rest); the count-capped version adds a bound on the number of parts. Repeated factor orders are compressed. This avoids enumerating subgroups of large elementary groups. The optional [HalfBoundPacking25.cpp](../sims/HalfBoundPacking25.cpp) wrapper preserves the earlier HalfBound25 source unchanged and strengthens its composite-mass calls using the conservative factor refinement. The wrapper is supplied for subsequent experiments, not asserted to have completed a new full profile census.

The following exact scalar profiles use x_1=f0, x_d=ceil((f0+1)/d) for proper d>1 and the full-fibre option. The old column uses the previous affine hull and largest unique-prime bonus (including basic Kneser); the new uses joint packing.

| Kernel | f0 | f | z | B | Old | New |
|---|---:|---:|---:|---:|---:|---:|
| C36 | 23 | 24 | 2 | 15 | 48 | 49 |
| C8 x C2 | 6 | 12 | 2 | 16 | 24 | 25 |
| C2 x C2 x C3 | 6 | 8 | 2 | 8 | 16 | 17 |
| C9 x C3 | 12 | 17 | 2 | 18 | 36 | 37 |

These are strict improvements in necessary scalar-profile bounds, not asserted examples of actual additive sets. The first example shows a gain even in a cyclic kernel with multiple primes: different zero-cost period options cannot simultaneously discharge the two cyclic primary factors at the previous bonus.

[CompositePackingTest25.cpp](../sims/CompositePackingTest25.cpp) checks these four bounds, impossible order capacities, a strict required discharge cost, count caps, and relaxed factor construction, using C++17 -O2 -Wall -Wextra -Werror. Exact local PASS. The mathematical equivalence and inequality are analytic; no end-to-end Lean claim. Original-problem verified count unchanged.

## 4. Further strengthening of the cyclic transversal inequality

The [capped cyclic-kernel transversal theorem](capped-cyclic-transversal-agent25.md) now drops the full-projection requirement on A as well. If the least output fibre size c is zero, the inequality simply reads |pi(A+B)|>=|B|-1, immediate by translation of B. Otherwise a putative failure has f+u<|B|-1; any empty input fibre is counted among the deficient left vertices and costs c units of u. All shape-connectivity, evaluation-algebra, saturation and intersection steps remain valid. Thus arbitrary nonempty A and a transversal B suffice. This is not a proof of the corresponding assertion with unrestricted nontransversal B or noncyclic H.
