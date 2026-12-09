# Dense-block fractional-charge exclusion through order 29

**Status:** exact author-level candidate theorem, independent review and external priority pending. Every graph of order at most 29 whose independence polynomial is divisible by 1+3x²+x⁴ has maximum exterior degree at least five relative to **every** maximum clique of its complement. Arbitrary core attachments are permitted. This strengthens the [order-27 fractional charge theorem](golden-fractional-degree-agent67.md); it does not change the unrestricted candidate interval 22–27 or the original solved count.

## Proof

Use H for the complement, K for an arbitrary maximum clique of size r, E=H−K for its exterior, and m=n−r. Work in Z[x]/(1+3x²+x⁴), with B(j,d) the integer four-coordinate residue of x^j(1+x)^d. Assume Δ(E)≤4. For each nonempty exterior clique T let p_T be the number of common core neighbors, hence p_T≤r−|T|. Give each vertex of T the charge L B(|T|,p_T)/|T|, where L=lcm(1,...,min(4,m−1)+1). Then L times the clique polynomial is L B(0,r) plus the sum of all charges. A root requires this vector to vanish.

The earlier local atom support checker applied at n=29 gives 23 strictly positive integer lower bounds, for r=4,...,28 except 11 and 13. Sizes r≤3 are impossible by degree, and r=29 gives (1+x)^29, not divisible by the quartic. It remains to exclude r=11,13, with L=60.

### Grouped charges

Every K5 in E is a connected component since all five vertices have degree four already. If there are t such components, each has charge 60 sum_{T nonempty subset of K5} B(|T|,p_T). Other vertices cannot have a complete K4 neighborhood. In the remaining graph each induced K5 minus an edge has three saturated centers of internal degree four and two nonadjacent endpoints of internal degree three. Such blocks are pairwise vertex-disjoint. Indeed, a shared center forces equal closed neighborhoods and hence the same block. An endpoint cannot be a center of another block: its four neighbors would comprise its three original centers and one external vertex, the latter adjacent to none of those saturated centers and therefore of internal degree one, impossible in a K5 minus an edge. Finally shared endpoints of blocks with disjoint centers would have at least six neighbors. An ordinary vertex outside these blocks cannot have a four-vertex neighborhood containing five or six edges, since this would put it in a block or complete component.

Every exterior clique crossing a K5-minus-edge block has size two: only an endpoint has any external neighbors, at most one; that external neighbor cannot meet the saturated centers, and the endpoints are nonadjacent. Charge the block 60 times its internal clique sum plus the half-charges on these at most two crossing edges. If an endpoint has d core neighbors its optional half-charge has directional lower bound min(0,min_{0≤q≤min(d,r−2)} 30 w·B(2,q)). The opposite half is retained at the other vertex or block. No assumption of independence of the actual cross neighborhoods is needed for this lower bound.

For fixed r,t,c (c counts the K5-minus-edge blocks when used), the directional lower bound is the core contribution plus t times the minimum K5 charge, c times the minimum block charge and (m−5t−5c) times the minimum ordinary-vertex charge. For rows with edgeLimit=6, only K5 components are grouped and c=0, so no restriction on K5-minus-edge blocks is imposed. For rows with edgeLimit=5 all such blocks are grouped. An ordinary vertex has at most min(4,m−5t−1) neighbors, since the K5 components are isolated.

To obtain each grouped minimum, enumerate nonnegative membership-atom counts over all 32 masks of the five block vertices with total r. The common-neighbor count p_T is the sum of atoms containing T. Impose p_T≤r−|T| for each nonempty internal clique T. For a local ordinary vertex, enumerate each unlabeled neighborhood graph on k≤4 vertices and the 2^k atoms among its own core neighbors with total at most r−1, requiring p_S≤r−1−|S|. These relaxed profile sets contain every actual group contribution.

Exact branch-and-bound assigns atoms in descending cardinality, then descending mask order. An unassigned mass u bounds each intersection in [p,p+u], truncated by the clique cap, or [p,p] if no remaining atom contains its mask. The sum of independent minima on these intervals is a valid lower bound, including optional endpoint charges as functions of their singleton counts. Prune only by this bound or infeasibility. At a complete assignment all intervals are singletons and the score is exact. Group symmetry chooses a lexicographically maximal atom-count vector under S5 for K5 or S2×S3 for the missing-edge block. At the end of each cardinality layer, reject a lexicographically smaller prefix and retain only permutations tying on the prefix. Also, if a permutation fixes every earlier mask before mask b and sends b to a later mask a, lex maximality implies count(a)≤count(b). These restrictions retain at least one representative of every orbit and preserve all group residues used in the certificate.

Nine positive directional certificates cover r=11,t=0,1,2,3 and r=13,t=0,2,3, or t=1,c=1,2. The only remaining case is r=13,t=1,c=0.

### Exact residual sum (r=13,t=1,c=0)

Here eleven ordinary vertices remain. Take w=(1000000,483276,−399110,−197331). Exact local and K5 minima are −171306300 and −830363760 respectively; the core plus eleven local minima plus the component minimum equals −12015780. Therefore every actual individual local charge or component charge must be within 12015780 of its own minimum, since all excesses are nonnegative and their sum must equal 12015780.

Enumerating the same atom profiles with this inclusive cutoff yields 84 distinct local residues and six distinct K5 residues. Let v0 be a minimizing local residue. Every deviation v−v0 has nonnegative w-score. Starting with {0}, take eleven Minkowski additions of the local deviation set, discarding vectors of w-score greater than 12015780. The successive state counts are 84,171,255,339,423,507,591,675,759,843,927. For every retained component residue z, the required target −60 B(0,13)−z−11 v0 is absent. Thus even the relaxed residue sum cannot vanish. This closes all r at n=29.

For n<29, pad the original graph with isolated vertices (universal vertices of H). A chosen maximum clique grows by all the new universal vertices, so its exterior is unchanged, and the independence polynomial is multiplied by a power of (1+x), preserving quartic divisibility. This proves the claimed all-orders-through-29 restriction.

## Exact replay

From the problem directory, with C++17 and assertions enabled:

    g++ -O3 -std=c++17 sims/golden_fractional_agent67.cpp -o /tmp/golden_fractional
    /tmp/golden_fractional < sims/golden_fractional29_agent67.txt
    g++ -O3 -std=c++17 sims/golden_dense_blocks_agent67.cpp -o /tmp/golden_dense
    /tmp/golden_dense < sims/golden_dense29_agent67.txt

The first checker prints 23 positive bounds, minimum 5434212. The second prints nine bounds (minimum 794640), the eleven state counts above and "residual exclusion passed". The complete local replay took about six seconds. Direction files were found using floating-point separation but all certificate arithmetic and decisions are integer-only. No solver is required. This is a restricted theorem, not an unrestricted solution. Subsequent research should exploit the dense-block grouping or increase the exterior degree cap rather than repeat the same local tests.
