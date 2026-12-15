# No characteristic-two four-direction field host for any nontrivial crown

Agent 30, 2026-12-15. Author-level structural obstruction for the affine host class; not an unrestricted negative family for Problem 8.1. This closes an entire characteristic in the exact four-direction criterion and improves its clique-rigidity cutoff in that characteristic.

**Theorem.** Let F be any finite field of characteristic two and let lambda in F minus {0,1}. On F^2 join two distinct points if their difference has one of the four slopes infinity, 0, 1, lambda. This graph is not D_m-induced-saturated for any m>=2, where D_m is two m-cliques joined by a perfect matching. Its complement therefore is not crown C_m-induced-saturated either.

## 1. Sharp clique rigidity in characteristic two

Every noncollinear clique in this four-direction graph has at most four vertices.

If no selected line contains three clique vertices, each of the four direction classes induces a matching on the clique. Each vertex sees at most four others, and a five-vertex clique is impossible: each direction would supply at most two edges, whereas K5 has ten. Hence the clique has size at most four.

Otherwise let L contain at least three clique vertices and choose a clique point outside L. It has at most three neighbors on L, one in each other direction, so L contains exactly three clique points. By an invertible affine change of coordinates, normalize L to the horizontal line y=0 and the selected directions to infinity, 0, 1, lambda' (lambda' is a suitable projective relabeling). Write the three points on L by their x-coordinates S. A point (a,b), b nonzero, adjacent to all three has
```
S = a + b {0,1,1/lambda'}.
```
Fix one such outside point. All other such points correspond to the affine stabilizer of the three-element set T={0,1,1/lambda'}. This group embeds in S3, because an affine map fixing two distinct points is the identity. It has no transposition: an affine map of order two in characteristic two is a nonidentity translation, which has no fixed point. Thus its order is one or three.

In the first case there is at most one outside point, giving at most four in the clique. In the second case a nontrivial stabilizer map x -> c x+d has c a primitive cube root of unity, so c lies in F4. Its three-cycle on T gives 1/lambda' in F4: starting at 0, d is either 1 or 1/lambda', and the next image is respectively c+1 or (c+1)/lambda'. In either case all three elements of T lie in F4. Every stabilizer map then has coefficients in F4. If the fixed outside point is (a0,b0), every clique point lies in the affine F4 plane (a0+b0 F4) times (b0 F4). On that plane the four selected directions omit one of its five directions. A clique meets each of the four lines of the omitted direction at most once, so again has at most four vertices.

Consequently any clique of size at least five is collinear. Also a K_m minus one edge for m>=6 cannot be turned into K_m by adding that edge: the two cliques obtained by removing either endpoint have size m-1>=5 and share at least two vertices, hence are on the same line, which already contains both endpoints. For m>=6 every toggle witness for D_m must therefore have its two cliques on selected lines and its toggled pair across those cliques. For a deletion this conclusion needs only m>=5.

## 2. Capacity and winning cycle types

Use the [exact affine criterion](four-direction-crown-criterion-agent30.md), whose line-pair arguments now apply for m>=6 by Section 1. For two distinct nonparallel selected lines, after excluding their intersection the cross graph is a union of even cycles of length 2h_i, for one of three opposite-pair types:
```
h_0 = ord(lambda), h_1 = ord(1+lambda), h_2 = ord(lambda/(1+lambda)).
K_i = (q-1)/h_i * floor(2h_i/3), q=|F|.
```
For parallel selected lines, the cross graph is a disjoint union of q/4 copies of K4,4 minus a perfect matching: the additive span of 1,lambda has four elements, and the three shifts omit one difference. Each such block has induced matching number two. A size-three induced matching would require each selected row to have only one neighbor among three selected columns, impossible as each row misses only one column. Two rows and the two columns at their missing partners realize size two. Thus parallel capacity is q/2.

All h_i are odd and at least three, and floor(2h/3)/h >=4/7 for odd h>=3 (check h=3,5; for h>=7 use (2h-2)/(3h)>=4/7). For q>=16,
```
K=max_i K_i >= 4(q-1)/7 > q/2.
```
In particular D_m already occurs for every 2<=m<=K, by selecting a subset of a cross induced matching of size K. A potential saturated host with m>=6 must have m=K+1, and its toggle witnesses must use nonparallel line pairs of capacity K. A single edge toggle increases induced matching number by at most one. For a cycle of length 2h, deletion increases the capacity by one exactly when h=1 mod 3. Addition can increase it by one only between distinct cycles of that same good residue: a maximum induced matching plus one isolated selected vertex requires 2h=2 mod 3, whereas two such extra vertices cannot fit in a single maximum cycle. These facts are proved in the exact affine criterion.

Call i good when K_i=K and h_i=1 mod 3. At least one good index is necessary for deletion. For a nonedge of slope s, the two nonparallel opposite-pair tests for type i are
```
U0=(s, (s-1)/(s-lambda))
U1=(1-s, s/(s-lambda))
U2=((lambda-s)/lambda, s/(s-1)).
```
A new cross matching of size K+1 requires some good index for which at least one of its two values is outside the cyclic subgroup H_i generated by the defining ratio for h_i. If all good tests are inside their respective subgroups, the pair is flexible.

## 3. All characteristic-two fields of order at least 16 fail

If there is no good index, deletion is impossible. If there are at least two good indices, they have equal order: for h=1 mod 3 the fraction floor(2h/3)/h=2/3-2/(3h) is strictly increasing with h. Their subgroups are therefore the same unique subgroup H of F*. Any two of the three ratios lambda, 1+lambda, lambda/(1+lambda) belonging to H imply the third belongs to H. Choose the nonselected slope s=1+lambda. The three pairs of tests become
```
U0=(1+lambda, lambda)
U1=(lambda, 1+lambda)
U2=(1/lambda, (1+lambda)/lambda).
```
All values belong to H, so every good index fails. No other line-pair type can create the target.

If exactly one good index exists, relabel the four directions projectively to make it type 0. For instance s -> 1-s relabels type 1, and s -> (lambda-s)/lambda relabels type 2 with new parameter (lambda-1)/lambda. Denote the new parameter by a and its good subgroup by H=<a>, of odd order h. The unique square root t of a belongs to H (take t=a^((h+1)/2)). It differs from 0,1,a and is a nonselected finite slope. Its two tests for the sole good type are
```
t, (t-1)/(t-a) = -1/t = 1/t,
```
both in H. Again addition fails. This proves non-saturation for q>=16 and all m>=6; the remaining m<=5 already occur because K>=9.

This also excludes every common-order product host from the earlier exact product criterion if it has a characteristic-two factor: that factor fails its necessary local addition-coverage test. This last assertion is limited to the common-order criterion with strict nonparallel dominance, not the general heterogeneous product regime.

## 4. Small fields

For q=4 the graph is complete four-partite with four vertices per part (its complement consists of the four lines of the omitted direction). D2=C4 already occurs. For m>=3, adding an edge within a part produces a true-twin pair, whereas D_m has no true twins. Any new induced copy would have to contain both endpoints, impossible.

For q=8 all multiplicative orders h_i equal seven, so each nonparallel line-pair capacity is four (a single C14), and the parallel capacity is also four. D_m occurs for m<=4. A deletion witness for m>=6 would need two collinear cliques and cannot increase capacity beyond five. The only remaining target is D5.

The six choices of lambda in F8 minus {0,1} are projectively equivalent: the transformations lambda -> 1+lambda and lambda -> 1/lambda generate the six cross-ratio values, with no stabilizer (an order-three stabilizer would require a primitive cube root in F8, and order-two stabilizers in characteristic two have no eligible fixed point). Normalize lambda=2 in F8 represented by three-bit polynomials modulo z^3+z+1.

No addition can create D5 with the changed edge across its two collinear cliques. For a nonparallel pair there is only one C14 and adding an edge in a single cycle cannot increase induced matching capacity. For a parallel pair, an edge added within a K4,4-minus-matching block cannot yield a size-three induced matching (each selected row still has at least two neighbors among three columns); an edge between the two blocks cannot gain either, since a block cannot support a maximum size-two induced matching plus an isolated row or column (each row or column has only one nonneighbor).

We must also handle an addition *inside* a near-five-clique; the m>=6 rigidity argument does not apply here. Choose the nonedge endpoints u=(0,0), v=(1,6). Encode (x,y) by 8x+y. The common neighbors are
```
4,6,7,8,9,10,16,30,35,45,54,56.
```
There are exactly eight triples among them that are cliques:
```
(4,6,7), (4,16,45), (6,30,54), (7,35,56),
(8,9,10), (8,16,56), (9,45,54), (10,30,35).
```
For each triple, form A by adjoining u=0,v=14. The other five-clique B in a potential D5 must be collinear by Section 1. For each of the 32 selected lines L, compute the set of singleton labels a in A for which some b in L outside A has N(b) intersect A={a}. A matching of all five across A,B is possible on L exactly if all five labels occur: choosing one b per label gives distinct vertices on L, with the exact cross matching. For each of the eight triples the maximum number of distinct singleton labels over all 32 lines is four. Thus no internal-clique addition witness exists. The small exact checker [crown_char2_exception_agent30.py](../sims/crown_char2_exception_agent30.py) reproduces these lists and maxima directly by finite-field arithmetic, and separately checks all possible cross-clique additions for this fixed nonedge. The exact Python replay passed locally: all 1792 actual five-cliques were independently enumerated, the eight near-cliques and their singleton-label maxima were checked, and 14800 disjoint cross-clique candidates were excluded (blob `215d4ce149d5c6f5f06d237153b2e4e7030c4dbf`). [Lean certificate](../sims/CrownChar2Small30.lean), blob `e0baead4136fa9d0d23915152606f8f4e772a2ea`, strictly compiled locally under Lean 4.36.0-rc2: the exact common-neighbor list, triple list, and all eight maxima passed kernel `decide`, with three `propext`-only axiom reports. Hence D5 fails as well.

The theorem is now complete for every field of characteristic two and m>=2. The result is a structural elimination of a host class, and does not imply absence of finite saturated hosts of other forms. No original-problem count change.
