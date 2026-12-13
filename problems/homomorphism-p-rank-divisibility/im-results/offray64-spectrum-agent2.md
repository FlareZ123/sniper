# Exact order-64 spectrum and sharp third off-ray minimum (A2)

For the relatively free group F_{e,d} on d generators in the variety of groups of class <=2 and exponent dividing 2^e, put S_M(e,d)={v_2 |Hom(F_{e,d},H)| : H a finite 2-group, |H|<=M}. The new exact computational theorem (with a complete finite coverage argument) is, for every d>=2,

* S_64(2,d) = {0,d,2d,3d,4d,5d,6d} union {3d+1,3d+2,4d+1}.
* For e>=3, S_64(e,d) is that same set union {2d+1,2d+2,2d+3}.

Consequently, for d>=4, the minimum target order attaining 3d+3 for e=2 is **128**; for d>=5 and e>=3, the minimum attaining 2d+4 is also **128**. The previously established analytic order-32 theorem is [here](second-off-ray-target-agent2.md). This extends it rather than repeating the small-order proof.

## Exhaustiveness and exact arithmetic

The self-contained [C++17 enumerator](../sims/OffRayGroups64A2.cpp) begins with the trivial group. Every nontrivial finite 2-group H has a central subgroup K of order two (class equation, then an involution in the center). For the quotient Q=H/K, a normalized section gives multiplication on Q x F2 of the form (a,i)(b,j)=(ab,i+j+c(a,b)), where c vanishes on identity rows and columns. Associativity is precisely c(a,b)+c(ab,t)+c(b,t)+c(a,bt)=0. Thus the exhaustive linear system over F2 in (|Q|-1)^2 variables covers every central extension. Changing the section adds a coboundary delta s(a,b)=s(a)+s(b)+s(ab). The code uses echelon equations with the largest nonzero coordinate as pivot. Free coordinates determine cocycles uniquely by ascending pivot substitution. Projecting each elementary delta s into those free coordinates and eliminating again yields a complement with the nonpivot free-coordinate unit vectors as representatives. Iterating every combination by Gray code covers all extension classes; no probabilistic screening is used.

Different central extensions can yield isomorphic groups. The fingerprint (element orders, centralizer sizes, numbers of square and fourth roots) is only a necessary isomorphism invariant. The actual deduplication is exact: enumerate images of a generating list, and propagate the injective partial map along every right multiplication edge for mapped generators, starting at identity. Inconsistency or failure of injectivity rejects the branch. A full branch maps every element (positive generator words suffice in a finite group) and respects multiplication by all positive words, hence is an isomorphism. Conversely every isomorphism supplies one such branch. The resulting exact numbers at orders 1,2,4,8,16,32,64 are 1,1,2,5,14,51,267. Numbers of extension classes examined at successive levels are 1,2,10,86,1278,38202. These are outputs of the algorithm, not classification assumptions.

To count homomorphisms for all d at once let X=2^d. Enumerate subgroups by closing each known subgroup U together with a single additional element; one representative of each coset Ux suffices because the generated group is unchanged by replacing x by ux. All subgroups arise by successive generator adjunction. In increasing order, the generating-tuple polynomial is

g_U(X)=X^(log_2 |U|)-sum_{V<U}g_V(X).

This exact identity partitions all ordered tuples by their generated subgroup. For every H, add g_U over all subgroups U of exponent dividing 2^e and class <=2. The latter is checked by commuting every pairwise generator commutator with every generator: when they are central, the generated group modulo its center is abelian, and conversely. No Frattini formulas or normal-V4 assumptions are needed in this independent computation. Coefficients are signed exact integers; at these orders 64-bit arithmetic is more than sufficient (even the bound on coefficient magnitude from the recursion is bounded by the number of subgroup chains, or directly by the Frattini product formula). The enumerator also checks that summing over all subgroups gives the monomial X^(log_2 |H|).

## From finite polynomials to every generator rank

For a nonzero polynomial P(X)=a_k X^k+..., if d>v_2(a_k) then v_2(P(2^d))=kd+v_2(a_k). For the full set of polynomials through order 64, the observed pairs (k,v_2(a_k)) are precisely (k,0) for k=0,...,6, (3,1),(3,2),(4,1) at e=2; at e=3,...,6 add (2,1),(2,2),(2,3). The largest leading coefficient valuation is 3. Therefore these pairs give the result for every d>=4, not just finitely tested ranks. Evaluate the exact polynomials separately at X=4 and X=8 to check d=2,3, giving the same stated set. Exponents e>=6 agree with e=6 since |H|<=64.

The [Python checker](../sims/check_offray64_a2.py) asserts the exact pair sets and exceptional ranks. The raw deterministic output (341 rows, one per group) SHA-256 is b6aeb5cc54b356e0c41cd8422f78be9ebbfe8fa8aaad5651a68d1fbd82b37f61, generated locally by:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror OffRayGroups64A2.cpp -o offray64
./offray64 64 > groups64.txt
python3 check_offray64_a2.py groups64.txt
```
The raw census took about three seconds on the local CPU. The only possible finite coverage failure would be a bug in the displayed exact enumeration, not an unexamined group type or rank. This is a computer-assisted proof, not a fully Lean-formalized enumeration.

## Sharp minima

For e=2 and d>=4, 3d+3 is not any member of S_64(2,d). The [A65 Gaussian construction](free-class2-exact-spectrum-agent65.md#4-gaussian-construction-fills-the-exponent-four-tail), with a=j+2=5, gives H=Z[i]/(i-1)^5 semidirect C4 of order 128. Its tuple count is X^4+(X-1)2^5 X^4/16+(X^2-X)2^5 X^2/4. The last term has valuation 3d+3; the other two have valuation >=4d>3d+3. This proves sharpness. For e>=3, d>=5, 2d+4 is absent from S_64(e,d). The dihedral target of order 128 with cyclic index-two subgroup of order 64 has tuple count X^min(6,e)+(X-1)16X^2. The latter summand has valuation 2d+4 and the first has valuation >=3d>2d+4, proving sharpness.

## Status and next question

Author-level exact computational theorem. Independent review of the finite coverage code and external priority not yet complete; no new original Wang conjecture count. The ongoing higher minimum-order question is whether, for every 1<=j<d at e=2, the Gaussian upper bound 2^(j+4) is sharp, and the analogous dihedral bound 2^(j+3) for e>=3. The next finite obstruction is order 128; a structural bound on the lowest nonzero tuple-polynomial coefficient would be more valuable than unlimited enumeration.
