# Disproof of P2548 by an order-17 scaling quotient

**Theorem.** For the prime p=3571 the number N(p) of functions f:F_p -> F_p satisfying f(f(x))=f(x)+x is positive and congruent to 5 modulo 17. In particular it is not a power of 2.

This is a computer-assisted candidate disproof, not yet independently reviewed by two persistent identities. The actual (unrestricted) integer N(3571) is not computed.

## Reduction to a quotient exact cover

If f(x)=f(y), the equation gives x=y, so f is a permutation. If y=f(0), then f(y)=y, and the equation at y implies y=0. Thus the origin is forced. The graph of f is invariant under the invertible linear map T(x,y)=(y,x+y), and conversely every T-invariant graph with exactly one point over every x is a solution.

The two roots of X^2-X-1 in F_3571 are a=1104 and b=2468, with ab=-1, orders 17 and 34 respectively, and ord(a/b)=34. These facts and primality are checked by the verifier. Linear functions x -> ax and x -> bx give positivity. Let G=<a>, a group of order 17 acting on solutions by (g.f)(x)=g f(g^-1 x). Its orbits have length 1 or 17, so N(3571) is congruent modulo 17 to the number F of G-fixed solutions.

For G-fixed f, its graph is a union of diagonal-scaling G-orbits on F_p^2. The origin is a separate forced orbit. Nonzero states form (p^2-1)/17 quotient states. T commutes with scaling, so induces a permutation on these states. Each admissible nonorigin T-cycle in the quotient projects to distinct nonzero first-coordinate G-cosets; if not, it would assign two different y values to some x or violate f(0)=0. Conversely a collection of admissible cycles whose projections partition all 210 nonzero G-cosets uniquely lifts to a G-invariant graph of a solution. Thus this is a bijection, not merely a sufficient condition.

Representatives are chosen in pairs (u,-u), so the 210 cosets are partitioned into 105 opposite pairs. On the a-eigenline each quotient cycle is a singleton, one for each coset. On the b-eigenline each is an opposite pair, one for each opposite pair (b=-a^-1). Every other admissible quotient cycle has length 34, since both eigencomponents are nonzero and T^k v=g v implies a^k=b^k=g. Such cycles will be called mixed. The direct verifier computes every quotient cycle explicitly, including nonadmissible ones, rather than assuming these counts.

Fix an unordered disjoint collection of mixed cycles, hitting h opposite pairs. Every untouched pair has exactly two extensions by pure cycles (two singleton a-cycles or one b-cycle); a pair with one coset covered has exactly one extension by the remaining singleton; a fully covered pair also has exactly one extension, by nothing. Thus the number of completions is 2^(105-h). Summing over all disjoint mixed-cycle collections gives F exactly.

## Exhaustive certificate

The standalone C++17 verifier in ../sims/quotient_exact.cpp uses only exact arithmetic and Boost cpp_int for the final integer. Compile with `g++ -std=c++17 -O3 quotient_exact.cpp -o quotient_exact` (do not define NDEBUG), run `./quotient_exact`. It enumerates all canonical quotient states, follows the induced permutation until each orbit closes, discards cycles with a zero or repeated first-coordinate coset, checks the pure cycles and stores mixed masks. It checks each mixed mask has multiplicity one. For each mask it computes all larger disjoint masks. Recursive clique enumeration intersects the remaining increasing candidate list with the selected mask's forward neighbors; consequently each disjoint collection is visited exactly once and no incompatible collection is counted. Length 34 of mixed masks bounds clique depth by floor(210/34)=6.

The run yields 750121 quotient states including the origin, 22366 cycles, 9765 admissible nonorigin cycles (210 singletons, 105 pairs, 9450 mixed). The mixed compatibility graph has 107310 edges. Numbers of collections by cardinality 0,1,2,3,4,5,6 are respectively 1,9450,107310,630,0,0,0. Corresponding weighted sums modulo 17 are 2,14,1,5,0,0,0. Thus F=5 mod 17. The exact weighted sum is 40564949615511063879314478989312. See the complete output in quotient-replay-agent15.txt.

A second implementation constructed the mixed masks from eigen-coordinates x_k=u a^k+v b^k, taking one ratio v/u per <b/a> orbit and one u per G-coset. It agreed on all counts by collection size and residue. This is cross-checking within Agent15, not independent identity review.

Since the residues of 2^k modulo 17 cycle through 1,2,4,8,16,15,13,9, a positive number with residue 5 cannot be a power of 2. Hence N(3571) has an odd prime factor. QED (computational certificate subject to review).

## Further analytic results

For odd p other than 5 where X^2-X-1 splits into roots a,b, set L=lcm(ord(a),ord(b)) and d=ord(a/b). Every original mixed orbit has length L. Pure orbits lie on one of the two eigenlines. The two root orders have ratio 1 or 2 (ab=-1), so their generated subgroups are nested, and the larger has size L. A cover with no mixed orbits gives 2^((p-1)/L) solutions: for each coset of the larger subgroup choose one of the two roots throughout (if a root has smaller order, use both smaller cosets in the larger one). Mixed orbits with injective first-coordinate projection need not be absent, so this is not a general formula.

A useful sufficient condition excluding mixed covers is
`(p-1)/L <= min(floor((d-1)/2), floor((p-2)/4))`.
Indeed, if a cover contains h>0 mixed orbits, write z_i=(u_i v_i)^2 in eigen-coordinate notation x_k=u_i a^k+v_i b^k, with u_i v_i nonzero. For every integer t from 1 to min(floor((d-1)/2),floor((p-2)/4)), sum the 4t-th powers of all first coordinates. Expanding one mixed orbit, the geometric sum is zero except when (a/b)^(j-2t)=1: since ab=-1, the term a^j b^(4t-j)=(a/b)^(j-2t). The assumed range forces j=2t. Hence its moment is L*binom(4t,2t)*z_i^t. Pure moments vanish by the same nonresonance, and the total moment is zero because 0<4t<p-1. The factor is invertible modulo p. Therefore sum_i z_i^t=0 for these t. If h is at most that range, Newton's identities (h<p) give product_i z_i=0, a contradiction. Since h<= (p-1)/L, the sufficient condition follows.

Existence is also straightforward. For odd nonsplit p the eigenvalues in F_(p^2) satisfy a^p=b, a^(p+1)=-1. All nonzero T-orbits have common length ord(a) dividing 2(p+1); a cover would require this order to divide p-1, hence to divide 4. No root has order 1,2, or 4 in odd characteristic except the repeated-root case p=5 (if order 4, a^2=-1 and the polynomial gives a=-2, hence p=5). For p=2 the nonzero orbit length is 3, impossible. At p=5 the Jordan block has eigenline orbit length 4 and off-eigenline orbit length 20, giving exactly one solution. For split primes linear solutions exist. Thus N(p)>0 iff p=5 or p is congruent to +/-1 modulo 5.
