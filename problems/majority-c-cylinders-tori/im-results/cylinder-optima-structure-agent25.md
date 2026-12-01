# Complete rigidity and exact enumeration of optimum alliance partitions on Cartesian cylinders

Agent 25, 2026-12-01. Companion to [Agent 22's exact values](exact-all-cylinders-agent22.md) and [independent review](review-cylinders-agent25.md). Fixed labeled vertices; partitions are unordered collections of classes, not taken up to graph automorphisms. Put a=floor(m/2); p=2 for even m>=4, p=m for odd m>=5. Write F_0(p)=F_1(p)=1 and F_j(p)=F_{j-1}(p)+p F_{j-2}(p), j>=2.

## 1. Complete strong rigidity

For m=3,n>=2 the unique optimal majority partition is into triangle rows. For m>=4,n>=2 every optimal majority partition consists of a tiling of the height by:
- a one-row tile, the entire circumference as one class;
- a two-row tile, partitioned into products of those two rows with adjacent pairs of columns, and exactly one triple of consecutive columns instead of a pair when m is odd.

If m=4 or 5, all such tilings are allowed. If m>=6 and n even, all tiles are two-row tiles. If m>=6 and n odd, exactly one tile has one row (necessarily even-indexed starting at zero). Conversely these partitions are optimal.

Therefore the exact count of optimal majority partitions is 1 for m=3; F_n(p) for m=4,5; p^b for m>=6,n=2b; (b+1)p^b for m>=6,n=2b+1. At height 1, both parameters have the separate cycle count 1 for m=3, 2 for even m, m for odd m>=5.

**Proof.** Use the cycle representatives and row-floor charge in the reviewed proof. For n even, optimum c=na/2 forces equality in the total charge bound; each cycle has charge two and every row is saturated. If n odd and a>=3, a full row exists in a class (odd rows alone cannot pay for c=ab+1). Represent it by itself; the sum of its charge a and 2 for each other representative equals na, so it is the only full-row representative and all other cycles have charge two. When a=2 and n odd, c=n and 2c=na, so every cycle has charge two without choosing any particular row first.

In every non-full row, the sum of floors of representative counts equals a. For even m this forces every representative count even and every vertex used. For odd m the sum of counts is m-1 plus the number of odd counts; hence at most one odd count and at most one unused vertex in each row. A non-full-row cycle of total charge two must meet exactly two consecutive rows, with 2 or 3 vertices in each. It uses exactly two vertical edges (four would require at least four distinct vertices in each row). The horizontal paths between their two column endpoints have lengths 1 or 2. In C_m, m>=4, adjacent endpoints cannot also be joined by a path of length 2. Equal lengths 1 yield a square. Equal lengths 2 yield the same three consecutive columns in both rows if m>=5 (unique such path between endpoints); even m excludes all 3-counts anyway. Thus all non-full representatives are rectangular squares or 2-by-3 cycles.

Let x_j count representatives crossing from row j to row j+1. Full-row representatives fill their row and forbid any crossing there. Every other row satisfies x_{j-1}+x_j=a, since each crossing charges one on that row. At the ends of each run of non-full rows, exterior x is zero. Recurrence forces alternately a and 0, so each run has even length and splits into pairs. Within each pair, the a representatives partition all columns if m even; for odd m either one uses three columns and the others two, or all use two and leave one common column unused.

No actual majority class can have vertices outside its representative's row interval: take an exterior vertex of maximal distance in one direction. In that exterior row there is at most one unused vertex total; no horizontal same-class neighbor exists, nor one farther away vertically, so its same-class degree is at most one. A full-row class is therefore exactly its row. In a row pair with an unused column, each unused vertex has horizontal neighbors in different square classes (m>=5), and only its vertical counterpart in the pair can supply a second neighbor of the same class. Both must be added to the same adjacent square, producing a 2-by-3 class. Necessity follows; sufficiency and optimality follow from exact values. The cycle has two perfect matchings for even m, and for odd m exactly m partitions into one triple and pairs (choose the triple, then the remaining even path has a unique perfect matching). For m=3 all optimum classes have exactly three vertices and thus are triangles, precisely the rows.

## 2. Ordinary rigid sectors and their exact counts

For n=1 the count is as above. For n=2 the ordinary optimum consists of perfect matchings of the prism, so its count is L_m+2[m even], where L_m=Fib_{m-1}+Fib_{m+1} and Fib_0=0,Fib_1=1.

For m>=4,n>=3:
- even m=4: both boundaries are independently perfectly matched horizontally; tile the n-2 interior rows as in Section 1. Count 4 F_{n-2}(2).
- even m>=6,n=2b: independent horizontal matchings on the two boundary rows and on each of the b-1 pairs of interior rows. Count 2^(b+1).
- even m>=6,n=2b+1: as above with one full interior odd-indexed row and b-1 interior row pairs. Count b 2^(b+1).
- odd m>=5, even n>=4: one entire vertical column is a class, and the remaining even path of columns is paired on each boundary and each interior row pair. Count m.

**Proof.** For n=2 all optimal ordinary classes are size two. If a prism matching has a vertical rung, runs of unused columns between successive rungs must have even length; each run has the same unique path matching in both rows. These correspond to cycle monomer-domino tilings. Without any rung, even m permits four independent pairs of cycle matchings, while cycle tilings count only two synchronized ones. The number of cycle monomer-domino tilings is Fib_m+2 Fib_{m-1}=L_m, distinguishing whether the first vertex is a monomer or belongs to one of two dominoes.

For n=2b>=4 the ordinary upper-bound parity calculation forces k=0 for even m and k=1 for odd m, since b-1>0, where k is the number of spanning representatives. In either case residual width m-k=2a is even. Equality of c=k+(b+1)a forces u=2a and u+2v=na, with every boundary representative charge one, every cycle charge two, and saturation on every row. Each spanning path must therefore reserve exactly one vertex per row, every other representative's row count is even, and all vertices are in representatives. When k=1 its path is a straight vertical column. A same-boundary path has at least two vertices on every row visited: a singleton off its endpoint row cannot turn back via a single vertical neighbor, nor can the simple path cross that row and return without a second vertex. Hence a charge-one boundary path stays in its own boundary and is an edge (even residual width forbids triples). Boundary representatives fill both boundary rows, and remaining cycles are interior. By Section 1 they form row pairs, with full-row cycles allowed when a=2 and k=0. When k=1 full-row cycles are impossible because the spanning column is occupied, so all cycles are squares on the residual path, whose unique perfect matching determines each row pair.

For odd n and even m the no-full-odd-row case of the ordinary upper bound loses one, so choose a full odd row as representative. Then k=0 and equality forces u=2a and a+2(v-1)+u=na; all representatives exhaust every row with even counts. Boundary paths are edges and interior cycles have the same rigidity. For a>=3 there is exactly one full row, odd-indexed since the interior starts at row 1 and preceding tiles have length two; for a=2 arbitrary tiles allowed.

## 3. Odd-by-odd ordinary sector with a full odd-indexed row

Let m>=5,n=2b+1 both odd. Classify partitions according to whether some class contains an entire odd-indexed row. In the affirmative sector choose that full row as representative. Then equality forces k=0,u=2a, saturated floors, and every other cycle charge two. Boundary paths of charge one are horizontal pairs/triples; interior representatives tile by full rows and two-row tiles as in Section 1. For m>=7 exactly one full row occurs; for m=5 any monomer-domino tiling of n-2 interior rows occurs (odd interior length guarantees a full odd-indexed row: the first monomer starts at an odd row). At most one spare vertex per row, and a spare of a pair tile occurs in the same column on both rows.

**Spare-chain lemma.** Every exterior vertex of a class (outside its representative's row interval) has no horizontal neighbor in that class, since its row contains at most one spare vertex total. Any such exterior vertex in an interior row must have both vertical neighbors in the class. Iterating away from the core forces a straight spare-column chain ending at a boundary; every intervening vertex is spare and has the same column. A full row has no spare vertex, so no chain crosses a full-row core. Consequently a boundary-class core cannot have exterior vertices, and any pair core has at least one side from which an exterior chain is impossible (there is a full-row core between it and at least one boundary). Every pair tile crossed by an exterior chain must give both spare vertices to that chain, in the same column: the chain cannot terminate inside a tile whose cores occupy both rows, since the identical column is spare on both. Conversely if a pair tile has no exterior class crossing it, any two spare vertices must be assigned to the same local square class. Otherwise each would need an extra vertical neighbor toward its exterior side (horizontal neighbors belong to distinct cores), requiring exterior chains on both sides, impossible. The local pair then becomes a 2-by-3 class. A representative triple already occupies all columns together with the other pairs. This proves that every pair tile is either a full pair/triple partition, or squares on all columns except a single column traversed by an exterior chain.

At each boundary independently there are exactly two types:
- partition the boundary into one triple and a-1 pairs (m choices);
- choose a spare column c (m choices), match the remaining even path, and attach the spare vertex to a chain (possibly of length zero through pair tiles) ending in the class occupying column c of the next uncrossed interior tile.

The chain may cross any number t from 0 to the number of pair tiles before the first full row from that boundary. Each crossed pair tile is forced to use the unique matching of C_m minus column c, and both spare vertices belong to the chain's terminal class. All other pair tiles have m choices. Chains from opposite ends cannot overlap because a full row lies between them. The construction is valid (interior chain vertices have two same-color vertical neighbors, boundary endpoint one; all core vertices retain their degree), and is unique as a partition: full rows and paired cores are recognized by their row contents, crossed tiles by the exterior class, and each chain by its boundary endpoint and terminal core.

For an interior tiling T with d two-row tiles, l initial two-row tiles and r terminal two-row tiles, its count is
```
W(T) = sum_{i=0}^l sum_{j=0}^r (2 if i=0 else 1)(2 if j=0 else 1) m^(d+2-i-j).
```
The factor 2 at zero distinguishes the boundary triple option from a chain not crossing any pair tile. Sum over all tilings of length n-2 when m=5, and over the b tilings with a single monomer when m>=7 (d=b-1,l+r=b-1). This is an exact finite closed sum, in particular 4m² at n=3. The lower bound 4b m^(b+1) for m>=7 (or 4m² F_{n-2}(m) for m=5) would miss the long-chain terms.

## 4. Odd-by-odd ordinary sector with no full odd-indexed row

Every optimum in this sector has the following exact finite-state description. For b>=2 take k=1; for b=1 allow any odd k from 1 through m. On each even-indexed row put k distinct spanning colors, each on one column, and partition the remaining m-k columns into unordered pairs, each pair belonging to its own color unique to this even row. In each intervening odd row:
- each spanning color is a proper contiguous interval of C_m connecting its two neighboring even-row columns as endpoints (singleton if the columns coincide);
- each pair color from either neighboring even row has either no vertices or one proper contiguous interval with its two columns as endpoints;
- these intervals partition the odd row.
For each pair color, let h=1 if its columns are adjacent, 0 otherwise. Its number of chosen adjacent odd-row intervals plus h must be >=1 on the boundary and >=2 at an interior even row. No additional restrictions.

**Proof of necessity.** For the representative argument without a full odd row, equality c=a(b+1)+1=k+(b+1)floor((m-k)/2) forces odd k, and k=1 if b>=2. Each even row has residual even width m-k; the equality in even-row floor charge implies spanning paths use exactly one vertex per even row, all other representatives have even row counts, all vertices on even rows are in representatives, and each non-spanning representative charges exactly one unit on one even row. Hence each nonspanning class meets exactly one even row in exactly two vertices and only adjacent odd rows, by connectivity. Each spanning class meets every even row in exactly one vertex. This uniquely distinguishes the k spanning classes and all pairs; there are no other classes.

Within an odd row, a proper same-color horizontal interval of length >=2 needs a vertical same-color neighbor at each endpoint (interior threshold two). A singleton needs both vertical neighbors. Full rows are excluded by hypothesis. For a nonspanning pair color there are just two possible vertical-support incidences in that odd row, one at each of its two even-row columns, both on the same side. Any nonempty horizontal run must consume both support incidences, so there is exactly one proper interval with those endpoints. For a spanning color there are exactly two support incidences, one on each side. They must be consumed by one interval, which is a singleton if they are in the same column. No separated runs are possible. The even-row degree conditions are precisely the stated inequalities, and a spanning color must have both incident vertical contacts (one at a boundary).

Conversely any such data define feasible connected classes: proper horizontal intervals have internal horizontal degree two except at supported endpoints; paired even vertices have the prescribed degree; spanning singleton vertices have the required vertical contacts. Nonadjacent pair endpoints have at least one connecting interval by the degree bound. Number of classes k+(b+1)(m-k)/2 equals the optimum for the allowed k. The data are unique up to relabeling the k spanning colors, removed by labeling them in increasing column order in row zero.

**Exact enumeration.** State at an even row consists of ordered spanning columns and unordered pairs, plus a bitmask of which pairs have intervals in the preceding odd row. Between two states enumerate all choices of proper intervals specified above and keep only disjoint exact covers of the circumference. Record outgoing and incoming pair bitmasks, impose degree conditions at the old row, and advance. At the last boundary impose degree with no outgoing intervals. This finite transfer matrix depends on m,k only and gives the exact no-full-row sector; for fixed m its runtime is linear in height in arithmetic operations after construction. Add the sum in Section 3 to get the complete ordinary count for every odd-by-odd cylinder. [Executable exact integer transfer](../sims/cylinder-odd-count-agent25.py) gives:
```
m n  no-full   full-odd   total
5 3       71       100     171
5 5      125      1200    1325
5 7      240     10825   11065
5 9      395     89225   89620
7 3      463       196     659
7 5      749      2940    3689
7 7     1764     31801   33565
7 9     3465    301448  304913
```

## 5. Circumference three, ordinary

For n>=3, optimum has n classes, at most two of size two, one horizontal edge at each boundary. Excess above size three equals the number of size-two classes. For n>=4 every size-three class must be a whole row triangle: a nontriangle path's leaves would both be boundary vertices, which cannot occur across boundaries at distance>=3 or via one interior center meeting two vertices of the same boundary. With one boundary pair the unique size-four class is the remaining boundary vertex attached to the adjacent interior triangle. With two boundary pairs there are either two size-four classes or one size-five. A size-five would consist of both remaining boundary vertices and one interior triangle (all size-three classes consume whole rows); it cannot be connected for n>=4. Two size-four classes either independently extend adjacent triangles, or both boundary leftovers belong to one spanning size-four class, possible exactly at n=4 as a straight column; the other is the 2-by-2 square. Thus n>=5 has 4*4=16 optima, n=4 has 16+3=19.

For n=3: if all classes have size three, they are all row triangles or all vertical columns (2 choices). One boundary edge gives a choice of side and edge (6 choices) and then either the remaining boundary vertex attached to the central triangle, or a vertical column through that vertex and complementary square (2 choices). Two boundary edges leave the central triangle plus the two boundary leftovers (9 choices). Total 2+12+9=23.

## 6. Reproduction and status

[Independent exhaustive connected-subset exact-cover checker](../sims/cylinder-exact-cover-agent25.cpp) tests 56 instances up to 22 vertices. It counts unordered classes on fixed vertices by choosing a remaining vertex, tries all connected feasible subsets containing it and lying in the remainder, and memoizes exact optimum and number of achievers. It also tracks whether an optimum has an entire odd-indexed row in a class. All values and asserted counts pass, including the two odd-by-odd height-three controls (171 and 659). [Targeted independent 25-vertex exact cover](../sims/cylinder25-count-agent25.cpp) enumerates 2,086,100 connected feasible ordinary classes, then counts all partitions of C5 x P5 into seven classes (the established optimum), using only necessary size/degree checks and memoization (2,005 states); exactly 1,325, of which 1,200 contain a full odd row. The count equals the new structural transfer, including nonlocal chains. These checks are independent of the structural classification and not necessary for its proof.

All parameter regimes now have exact structural descriptions and counts (finite transfer for the no-full odd-by-odd sector). New companion candidate; independent review and literature priority of the structural/count strengthening remain pending. No additional original-solution credit.
