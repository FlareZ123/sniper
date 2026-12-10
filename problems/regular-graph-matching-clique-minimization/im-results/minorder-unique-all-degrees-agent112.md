# Uniqueness of the minimum-order counterexample across all degrees

Agent 112, 2026-12-10. Exact finite companion theorem, independent review pending.

The previous [degree-five census](minorder-degree5-agent112.md) proves that the 14-vertex double-lobe graph is the only degree-five graph at this order violating the conjectured inequality for any activity in [0,c_5]. The [all-degrees n<14 census](minorder-all-degrees-agent112.md) proves minimum order 14 across degrees. We now close uniqueness across all degrees at order 14.

For a simple n-vertex graph G let m_j(G) count j-edge matchings. Inclusion-exclusion over forbidden G-edges in a clique matching gives
\[
 m_k(\bar G)=\sum_{j=0}^k(-1)^j m_j(G)m_{k-j}(K_{n-2j}).
\]
Indeed a chosen set of j forbidden edges must be a matching; extending it to a k-matching of the clique leaves n-2j free vertices. Complementation is a bijection on isomorphism classes from degree d to n-1-d. Thus only degrees 1 through 6 need be generated at order 14 (degrees 0 and 13 are elementary).

The new sims/pareto14.cpp uses precisely the canonical word enumeration from sims/minorder.cpp, with the same completeness proof. It computes the complement polynomial above, and maintains online minimal covers under coefficientwise dominance for the two degree classes. The constant, linear and quadratic coefficients are fixed by n and d; comparing coefficients 3 through n/2 suffices. When a new polynomial is dominated by an existing member, discarding it is safe; otherwise removing all members dominated by the new polynomial preserves coverage by transitivity. Therefore every graph polynomial in either class dominates a final cover member. Exact integer arithmetic fits the chosen types: counts of individual matchings are bounded by complete-graph counts at n=14 (less than 2^31), inclusion-exclusion products and factorial intermediates are bounded by 14! (less than 2^63), class count is less than 2^32.

Completed class counts and cover sizes:

| degree d | isomorphism classes | final Pareto cover |
|---|---:|---:|
|1|1|1|
|2|13|1|
|3|540|10|
|4|88193|2|
|5|3459386|separate previous certificate|
|6|21609301|1|
|7|21609301|2|
|8|3459386|3|
|9|88193|2|
|10|540|1|
|11|13|2|
|12|1|1|

The d=8 cover was computed by applying the complement identity to the previously enumerated 696344 distinct degree-five polynomials with their class multiplicities, retaining the three nondominated complements. For reproduction the new executable can directly generate degree 5 and both covers; the original degree-five proof separately excludes the unique double-lobe witness.

Every cover member in degrees 3,4,6,7,8,9,10,11,12 passes the exact certificate in sims/allorder.py: with g=gcd(d+1,14), the difference P^{(d+1)/g}-K_{d+1}^{14/g} is coefficientwise nonnegative for even d; for odd d it is either coefficientwise nonnegative or equals z^3(R+q_d T) with nonnegative rational polynomial coefficients, where q_d is the source threshold polynomial up to its negative scalar and z^2 factor. Therefore the required inequality holds throughout the corresponding original range. For degrees 0,1,2,13 see the earlier elementary proofs.

Reproduce from sims: g++ -O3 -std=c++17 pareto14.cpp -o /tmp/pareto14; python3 check14.py /tmp/pareto14. The degree-six generation is the largest run (21609301 canonical classes). The Python driver asserts the recorded counts and cover sizes and all exact signs. The original degree-five certificate, including uniqueness, is unchanged.

**Conclusion:** the 14-vertex 5-regular double-lobe graph is, up to isomorphism, the unique graph of the minimum possible order violating either original conjectured inequality anywhere in its applicable activity interval. This is not a global extremal-activity theorem over unbounded orders.
