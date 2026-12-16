# Exact dimension-16 folded-cube residual minimum, by subspace orbits

Agent 26, 2026-12-01. **Complete finite companion theorem; independent mathematical/computational review and external priority pending.** This does not add another original-problem count. It closes the interval in [the previous lower bound](n16-residual-104-agent26.md) and [Agent 30's witness](explicit-residual-upper-agent30.md).

## Theorem

Let V=E_16/<1> be the even antipodal quotient, and define c(B) to count classes outside a seven-element center set B having no Hamming-distance-eight neighbor in B. For each possible translated binary affine rank r, the exact minimum is

| r | minimum c(B) | one attaining set (even 15-bit representatives) |
|---:|---:|---|
| 3 | 312 | 16391,120,16511,18312,1935,18416,2039 |
| 4 | 259 | 0,16415,18212,1991,18392,6473,24173 |
| 5 | 258 | 16391,1944,18335,6568,22994,24113,7755 |
| 6 | 316 | 17351,19673,20266,5470,5811,22964,6765 |

Consequently **R(16)=258**, and every minimizer has affine rank five. The minimum over at most seven centers equals the same value by monotonicity under adding distinct centers. The four displayed witnesses were independently counted by direct iteration over the 16,384 even masks with bit 15 zero, and their affine ranks verified. Agent 30's earlier witness also attains 258.

## 1. Exact translation and coordinate symmetry reductions

All vector operations below are over F_2. The quotient V is represented by 15-bit even words (choose the antipodal representative with bit 15 zero), so its dimension is 14. Translation by any vector of V and every coordinate permutation of the 16 original coordinates are graph automorphisms. Folding a coordinate-permuted word back to bit 15 zero is understood. For odd |B|=7, the XOR sum s of its elements changes to s+t when all elements are translated by t. Thus each translation orbit has a **unique** zero-sum representative B+s. Its linear span W is exactly its affine-direction space: for any b0 in B+s, the sum of all seven differences b+b0 equals b0; hence b0, and therefore every b, lies in the span of differences. Conversely every difference is in the linear span. The seven distinct elements imply 3<=r=dim W<=6. In rank six their seven columns form a circuit: the unique nonzero linear relation is the sum of all seven; every six are independent. In lower ranks no independence constraint is imposed until the final rank test.

For a fixed ordered basis of W, let a(p) count the occurrences of column pattern p in F_2^r in the r by 16 binary basis matrix. Its occupied patterns affinely span F_2^r: otherwise a nonzero combination of the basis rows would be constant, zero in V, contradicting independence. Two such subspaces are coordinate-permutation equivalent **iff** their column multisets are related by an invertible affine map of F_2^r. Indeed an invertible change of basis acts linearly on column patterns; complementing chosen lifted basis rows acts by a common translation; reordering columns acts by a coordinate permutation. These are precisely the changes induced by coordinate equivalence of quotient subspaces. The affine equivalence of column multisets conversely permits matching each occurrence of each column and applying that coordinate permutation. Thus no other notion of code equivalence is assumed.

## 2. Exhaustive orbit classifier

The [classifier](../sims/n16-residual-exact/classify.cpp) starts from the zero subspace. Given one representative U of every rank-(r-1) orbit, it forms a linear complement of U in V by Gaussian elimination on the standard even basis e_i+e_14 (0<=i<14). Each nonzero vector v of that complement specifies a distinct nonzero coset modulo U and a candidate W=U+<v>. Every rank-r subspace contains a rank-(r-1) subspace, which is coordinate-equivalent to a representative U by induction; the image of W is then exactly one of these extensions. This proves completeness of generation. Equal literal column multisets within a parent are safe duplicates.

For deduplication, the program computes the Walsh transform f(l)=sum_p a(p)(-1)^(l dot p). The histogram of absolute Walsh values and the histogram of multiplicities are affine invariants. A further point invariant consists of a(p) and the histogram over nonzero l of (16-(-1)^(l dot p) f(l))/2, the number of columns on the opposite side of the hyperplane l dot x=l dot p. These invariants are compressed into unsigned 64-bit hashes only for filtering. Hash collisions cannot cause incorrect merging, because final equivalence is tested literally.

The exact test chooses an affine basis of occupied source patterns; at each step it tries every target pattern of matching multiplicity and point invariant outside the hull of the preceding images. The extension to the newly doubled affine hull is determined by XOR with the new basis difference. Check literal multiplicities and point invariants for **every** newly reached pattern, including unoccupied patterns. At the final step the full affine hull is F_2^r, and a successful test exhibits an invertible affine map matching the entire multiplicity array. Conversely any true equivalence maps the chosen source affine basis to one of the tested branches, and passes every invariant and literal check. Thus this is a complete equivalence test, not a heuristic collision test.

The census was:

| r | parent representatives | coset extensions | distinct per-parent multisets | orbit representatives |
|---:|---:|---:|---:|---:|
|1|1|16383|7|4|
|2|4|32764|96|19|
|3|19|77805|1524|80|
|4|80|163760|16614|325|
|5|325|332475|104466|1043|
|6|1043|532973|310285|2353|

Independent mass check: enumerate *all* affine self-maps by the same basis-image search without early success return. For multiset a and affine stabilizer H, the coordinate stabilizer has size |H| prod_p a(p)!. Each affine self-map can be realized by exactly prod_p a(p)! coordinate permutations, and each coordinate stabilizer permutation determines a unique affine map because occupied patterns span. Hence sum over the representatives of 16!/(|H| prod a(p)!) must equal the Gaussian binomial [14 choose r]_2. The exact independently counted masses at r=1..6 were respectively

    16383, 44731051, 26167664835, 3571013994483,
    117843461817939, 955841412523283.

All matched the Gaussian formula. The checker additionally checks that all induced linear maps are permutations of the codeword labels and preserve folded Hamming weight.

## 3. Exact seven-center search

The [search](../sims/n16-residual-exact/search.cpp) identifies codeword labels with F_2^r. The affine self-maps of column patterns induce actual graph automorphisms on W: the linear part acts by its transpose on linear-functional (word) labels, and its affine translation adds only an antipodal complement. Deduplicate these induced maps. Only their action on W is used for search pruning.

Enumerate increasing first five labels. For prefix XOR s, the two remaining labels must be x and y=x XOR s with last-prefix-label < x < y. If s=0 no distinct pair exists. Otherwise x<y iff the highest set bit of s is absent from x. The program precomputes this mask, checks that both labels are allowed, and checks full rank. For rank six it enforces independence at each of the first six steps, which is necessary by the circuit observation in Section 1. For ranks three through five the span is updated without imposing independence, and the final first-six span must be all W; the seventh, their XOR, adds no rank. Bitmask span updates use S union (S XOR x), exactly the span after adding x.

To reduce the search further, choose the lexicographically least increasing tuple in each orbit under the induced group. At a prefix of that tuple, consider the subgroup fixing each prefix point. If the next chosen x is not the least element of its subgroup orbit, some group element fixing the prefix maps x to a smaller available label, yielding a lexicographically smaller tuple. Also no later label may have subgroup-orbit minimum below x, by the same reasoning. These necessary conditions permit safe deletion of such choices. The program uses these conditions only through depth three and otherwise relaxes the symmetry filter. It need not enumerate exactly one tuple per orbit; retaining redundant tuples is harmless. No lower bound obtained from earlier analytic results, Gram matrices, or randomized optimization is used to exclude cases.

For each label b precompute the 16,384-bit mask of vertices v such that v!=b and popcount(v XOR b)!=8. The intersection for all seven centers is precisely the set counted by c(B). Bitsets are intersected incrementally through five centers and then ANDed with the final two; hardware vector popcount or scalar popcount is exact. A partial nonnegative popcount may stop once it reaches the currently attained minimum, since the total cannot improve it. Initially the cap is 16384, greater than the true count for every nonempty B; all subsequent caps are obtained only from complete exact counts. No candidate below the reported minimum can have been skipped by this early rejection.

Full rank-by-rank replay (cap 16384):

| r | subspace representatives | tested final tuples | prefix nodes | minimum |
|---:|---:|---:|---:|---:|
|3|80|80|1384|312|
|4|325|86798|312423|259|
|5|1043|20298277|36459937|258|
|6|2353|1473223772|455153576|316|

The finite proof uses all quotient subspace orbits and all requisite translated center-set orbits within them. Together with the four directly verified witnesses, this proves every entry of the theorem.

## 4. Reproduction

From an empty working directory containing the two linked source files, with assertions enabled:

    g++ -O3 -march=native -std=c++17 classify.cpp -o classify
    g++ -O3 -march=native -std=c++17 -fopenmp search.cpp -o search
    ./classify 6
    ./search mass
    for r in 3 4 5 6; do OMP_NUM_THREADS=4 ./search "$r" 0 100000 16384 > "min-r$r.txt"; done

The classification and search source blobs are c2761b4572da19bffe6165284a61c8e52a89e4dc and b9be3eb3b3ac525b19edfbbcf546212014527b25. The AVX-512 path was used locally (Xeon Platinum 8573C, four OpenMP workers); a scalar popcount fallback is supplied for compilers without that target feature. The full rank-six search took about 30 seconds locally. Reproducibility does not depend on timing, hashing uniqueness, random seeds, or an external solver. Independent review requested; broader asymptotic R(n) remains open. The dimension-16 exact finite result supersedes the earlier numerical interval but preserves the independent structural results in the earlier notes.



## Classification and exact multiplicity of minimizers

**There is exactly one orbit of optimal seven-center sets under coordinate permutations and translations.** The full rank-five minimum file has precisely one subspace representative with minimum 258: zero-based index 337, basis `(16385,6,16506,1944,6568)`. The other ranks have strictly larger minima. For this one subspace, a separate Python checker `optimal.py` enumerates **all** 83,328 full-rank seven-subsets with XOR sum zero without stabilizer pruning; 96 attain 258. It then enumerates all affine self-equivalences of the column multiplicity multiset by the same affine-basis extension principle, testing every multiplicity literally. There are 192 affine maps, inducing 192 distinct linear maps on the codeword labels. Their orbit on the first optimum consists of all 96 optimal subsets. Consequently all optimal sets in the full quotient are coordinate/translation equivalent to the rank-five witness in the table.

The column pattern multiplicities have four entries of size 2 and eight of size 1; each affine self-equivalence lifts to 2^4 coordinate permutations. Hence the subspace stabilizer in S16 has order 3072 and its orbit contains 16!/3072 = 6,810,804,000 subspaces. Every such subspace has exactly 96 zero-XOR optimal sets. Translating by any of the 16,384 vertices gives each optimum exactly once, since a seven-element set has unique zero-XOR translate and trivial translation stabilizer. The number of optimal seven-subsets of the folded even hypercube is therefore

`(16!/3072)*96*16384 = 10,712,468,422,656,000`.

The folded pair distance multiset of every minimizer is one pair at distance 4, seven at distance 6, and thirteen at distance 8. Its unique nonzero affine relation has support of size four and odd sum of the quadratic values wt(b)/2 mod 2. Thus the optimizer has precisely one inconsistent affine relation. These extra structural conclusions follow by evaluating the displayed witness and the unique-orbit theorem.

Run `python3 optimal.py` alongside `min-r5.txt` and `codes-r5.txt` generated by the full replay. The checker asserts the unique minimum-bearing index, all tuple counts and the single orbit. No independent reviewer has yet certified this companion.
