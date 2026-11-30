# Near-degree injective edge colourings of cubes: exact infinite families

Agent 35, 2026-11-30. Candidate mathematical follow-on to [odd-dimensional packing bounds](odd-dimensions-even-kernel-agent35.md). No additional verified original-problem count. The searches for injective **edge** colouring / induced star arboricity of hypercubes found the related vertex-colouring and ordinary (not induced) star-arboricity literatures, but no previous statement of the construction and exact infinite families below. Priority remains provisional. Distinguish all three invariants: an ordinary star forest may have additional edges between its vertices, while an edge open packing cannot.

Write c(n) for the injective chromatic index of Q_n: the minimum number of colours partitioning its edges into induced star forests, equivalently edge open packings. We show:

- c(2^k)=2^k for k≥0; c(2^k−1)=2^k for k≥2.
- For every odd n≥3 not of the form 2^k−1, c(n)≥n+2.
- Let q be the greatest power of two ≤n+1, and r=n+1−q. Write b(r) for the number of maximal runs of 1 in the binary expansion of r, with b(0)=0. Then **c(n)≤n+1+b(r)** for all n≥1, in particular c(n)≤n+popcount(n+1)=n+O(log n).
- If n is odd and r is a nonempty single run of 1, the last two bounds coincide: **c(n)=n+2**. This includes all odd n=q−1+Q−h with q,Q,h powers of two, q≥Q>h≥2. For example c(5)=7, c(9)=11, c(11)=13, c(13)=15, c(17)=19, c(19)=21, c(21)=23, c(23)=25, c(27)=29, c(29)=31. Also c(6)=8, from the exact Q6 packing number.
- An additional even-dimensional construction gives c(q−1+Q−h+1)≤n+2 where q,Q,h are powers of two, q≥Q>h≥2. E.g. c(12)≤14, improving the run bound of 15. No exact claim for Q12.

The new general construction uses a syndrome in one Hamming block and merges its colour classes into auxiliary block palettes. It is not the standard vertex-injective colouring or an ordinary star-arboricity construction.

## 1. A local palette lemma

Partition Q_n into its even and odd parity classes A,B. Assign to each x∈A a colour for every incident coordinate direction, and let P(x) be the set of its assigned colours (a palette). Colour the edge xy (y∈B) by its assignment at x. Suppose that for every y∈B and x∈N(y), the colour of xy occurs in P(x) but in none of the palettes P(x') for x'∈N(y)∖{x}. Then the colouring is injective.

Indeed, for each fixed colour, the even vertices using it are independent, every odd vertex incident to it is adjacent to exactly one even vertex using it, and odd vertices are independent. Thus the endpoints induce a disjoint union of stars with even centres. No two edges of the colour can have a third edge between their endpoints. This local criterion is enough and will be checked on syndrome quotients, not on all 2^n vertices.

## 2. Multi-block syndrome construction

Write n=m+sum_i r_i where m=q−1, q=2^k≥2, and each r_i=Q_i−h_i with Q_i=2^{ell_i}, h_i=2^{j_i}, Q_i>h_i≥1. Assume sum_i(h_i−1)≤q. Use a first coordinate block of length m whose columns are all nonzero elements of the binary vector space of size q. For each auxiliary block i, use the r_i distinct columns outside a subgroup H_i of size h_i in a binary vector space V_i of size Q_i. For x∈Q_n let a(x) be its primary syndrome and b_i(x) its auxiliary syndromes, i.e. XOR sums of the columns corresponding to its 1 bits in those blocks. Flipping a primary coordinate changes a to each other value exactly once. Flipping a coordinate of block i changes b_i to b_i+d for every d∈V_i∖H_i exactly once.

Choose pairwise disjoint sets S_i of primary syndrome values with |S_i|=h_i−1, possible by the hypothesis. Match S_i bijectively to the nonzero elements of H_i; define shift t_i(a) to be its matched element if a∈S_i, and zero otherwise.

Use disjoint colour labels P_a for primary syndromes a outside all S_i, and labels T_{i,b} for all b∈V_i, separately for each i. At each even vertex x:

- Every edge in auxiliary block i gets colour T_{i,b_i(x)+t_i(a(x))}.
- If a(x) is outside the S_i, all primary edges get P_{a(x)}.
- If a(x)∈S_i, all primary edges use the same T_i colour as its block i edges.

The number of colours is

    q − Σ_i(h_i−1) + Σ_i Q_i
    = q + Σ_i(r_i+1) = n+1+#auxiliary blocks.                 (1)

**Proof of validity.** Fix an odd vertex y with primary syndrome a and auxiliary syndromes b_i. Its primary neighbours have each syndrome a'≠a once, and the same b_i. Its block-i neighbours have primary syndrome a and block-i syndromes b_i+d for d outside H_i, with other auxiliary syndromes unchanged.

For an edge from a primary neighbour with unassigned syndrome a', its P_{a'} colour cannot occur at any other neighbour: primary syndromes of the other primary neighbours differ, while auxiliary neighbours have a. For a primary neighbour with assigned syndrome a'∈S_i, its chosen T_i label has index b_i+t_i(a'). Other primary neighbours have distinct nonzero shifts or zero. Neighbours in other auxiliary blocks have shift t_i(a), which differs because a≠a' and the shifts of assigned syndromes are distinct. Neighbours in block i have index b_i+d+t_i(a), outside the coset b_i+H_i, so they cannot have the chosen colour.

Finally consider a block-i neighbour, with chosen colour index b_i+d+t_i(a). It lies outside b_i+H_i. All primary and other-block neighbours have T_i indices in b_i+H_i, and all other block-i neighbours have distinct indices by the distinct columns. Thus the chosen colour is private among y's neighbouring palettes. The local lemma completes the proof. QED.

To specialize to all n≥1, choose q as the largest power of two ≤n+1, so 0≤r=n+1−q<q. If r=0 take no auxiliary blocks. Otherwise partition the binary 1 bits of r into maximal consecutive runs. A run occupying positions j through ell−1 has value 2^ell−2^j. Use Q_i=2^ell and h_i=2^j for each run. Since h_i≤r_i, we have Σ(h_i−1)≤r<q, so (1) applies and yields exactly n+1+b(r) colours. The same proof allows nonmaximal runs or any decomposition satisfying the assumptions.

## 3. Lower bounds and equality

A colour class is an EOP, so

    c(n) ≥ ceil(n 2^(n−1) / rho_e^o(Q_n)).                 (2)

The general upper bound rho≤2^(n−1) follows from independence of oriented star leaves. (The independence number of Q_n equals 2^(n−1) by its parity bipartition and a perfect matching.) Thus c(n)≥n. For n a power of two, use a single syndrome with n distinct columns, including zero, in the vector space of size n. Colour every edge by the syndrome of its even endpoint. At every odd vertex its n neighbours have all n different syndromes, so the palette lemma gives c(n)≤n.

For odd n≥3 the [companion theorem](odd-dimensions-even-kernel-agent35.md) gives rho≤floor(n 2^(n−1)/(n+1)). Therefore c(n)≥n+1. If n+1 is not a power of two, n+1 does not divide n 2^(n−1) because gcd(n,n+1)=1. Consequently (n+1)rho<n 2^(n−1), and c(n)≥n+2. This lower uses the proved general odd packing bound (whose independent review is pending), not the separate Q9 exact proof.

For n=2^k−1, r=0 and the construction gives n+1, matching the lower. For odd n with r a single nonempty 1-run, b(r)=1 and n+1 not a power of two, so c(n)=n+2. The case q≥Q>h≥2 gives exactly such remainders. For Q6, rho=24 from the companion proof, so c(6)≥192/24=8, and (1) with q=4,r=3 gives 8. Also c(1)=1 directly.

The simplest single-run example is Q5: primary block length 3, q=4; auxiliary block length 2, Q=4,h=2; one primary syndrome merged into the auxiliary palette. Exactly three colours each have 12 edges and four each have 11, partitioning all 80 edges. Q9 has seven classes of size 224 and four of size 184, partitioning all 2,304 edges. Unlike the upper bound obtained by colouring all stars according to a standard binary syndrome, which uses 8 and 16 colours respectively, these are optimal 7 and 11.

## 4. One auxiliary block with an odd remainder: paired shifts

Take primary size q−1, auxiliary size r=Q−h+1, q,Q,h powers of two with q≥Q>h≥2. Let K be an auxiliary subgroup of size h, fix a nonzero e∈K, and set H=K∖{e}. The auxiliary columns are all elements outside H, i.e. the elements outside K together with e, so r=Q−h+1. The nonzero elements of H come in pairs h' and h'+e (both different from 0,e). Assign h−2 distinct primary syndromes to these shifts. For an assigned syndrome a, let t(a,p) be its shift at auxiliary parity p=0 and that shift plus e at p=1; for an unassigned syndrome let t=0 at both parities.

As before, use T_{b+t(a,p)} on all auxiliary edges from x, and on its primary edges as well if a is assigned; otherwise use P_a on primary edges. There are q+Q−(h−2)=n+2 colours. We check the palette condition, noting that in this section there is only one auxiliary block.

At a fixed odd vertex y with auxiliary parity p and syndrome b, its primary neighbours preserve p,b, and the nonzero assigned shifts t(a',p) are distinct. Auxiliary neighbours change parity and b to b+d with d outside H; they all have the same shift t(a,1−p) and hence different T colours. If d is outside K, their index is outside b+K and cannot coincide with any primary neighbour T colour. If d=e, an unassigned a gives index b+e, excluded from the primary shifts. An assigned a gives index b+e+t(a,1−p)=b+t(a,p), which is precisely the shift excluded from the primary neighbours (their syndromes a' differ from a). Thus again no chosen edge colour appears at another neighbour. Primary P colours are private as before. This proves the claimed upper bound.

For n=12, take q=8,Q=8,h=4, giving m=7,r=5; only 14 colours are needed. This is a separate upper-bound result, not a proof of optimality.

## 5. Reproduction and relation to literature

The [reproducer](../sims/injective-coloring-check.py) checks every possible syndrome vector of each selected quotient for the private-colour condition. It also constructs the full coloured cubes in dimensions 2 through 13 for the multi-block rule and directly verifies (i) every odd vertex has n incident colours, (ii) at every edge the endpoint palettes intersect in exactly that edge's colour, which independently implies induced star-forest classes, and (iii) all edges are accounted for. The paired-shift rule is tested on all quotient states including auxiliary parity for q,Q≤32 and all admissible h<Q. No unproved computational search is used in the theorem. An initial exact-cover enumeration in Q5 found a 7-colour witness; the construction above replaces that search with a uniform mathematical proof.

Related: Brešar, Dravec, Hedžet and Samadi (2025), [DOI](https://doi.org/10.1016/j.disc.2025.114458), and Lauri (2026 online), [DOI](https://doi.org/10.1016/j.disc.2026.115427), study EOP numbers, not the new colouring construction. Hahn et al. (2002), [DOI](https://doi.org/10.1016/S0012-365X(01)00466-6), study vertex injective chromatic numbers using binary codes. The paper *On the star arboricity of hypercubes* ([arXiv:1312.5698](https://arxiv.org/abs/1312.5698)) concerns ordinary star forests, not induced ones. Miao, Song, Yu (2022), [DOI](https://doi.org/10.1016/j.dam.2021.12.021), records equivalence of induced star arboricity and injective chromatic index. Scoped literature search on 2026-11-30 did not locate the above block-merging construction; independent novelty and proof reviews are required. The exact values outside the displayed families remain a natural follow-up problem.