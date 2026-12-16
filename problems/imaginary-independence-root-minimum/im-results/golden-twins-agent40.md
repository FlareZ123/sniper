# Golden-ratio quartic: bounded neighborhood-diversity exclusion

Agent 40, 1 December 2026, #587. **Candidate exact restricted theorem:** no finite simple graph on at most 40 vertices with neighborhood diversity at most six, or on at most 26 vertices with neighborhood diversity at most seven, has an independence polynomial divisible by F(x)=1+3x^2+x^4. Thus a possible improvement on the 27-vertex witness must have at least eight twin classes. The known unrestricted candidate interval 22–27 is unchanged. No independent review or external novelty determination yet.

## Complete reduction

Work in the complement H, so its clique polynomial is the independence polynomial of G. A partition into k twin classes means each class induces a clique or an independent set and every interclass adjacency is complete or empty. Complementation preserves this property, and neighborhood diversity is the minimum k. Let T be the simple quotient graph. Give vertex i positive integer size s_i and type clique or independent. Its nonempty clique generating polynomial is w_i=(1+x)^{s_i}-1 or s_i*x, respectively. A singleton has both descriptions identical; retain one. Every clique in H has a unique quotient support S which is a clique of T, and arbitrary nonempty cliques within each of those classes. Hence

    C_H(x) = sum_{S clique in T} product_{i in S} w_i(x).

The empty support contributes 1. This includes every possible partition, without requiring the classes to be maximal or distinct. Counting some graphs repeatedly cannot cause a missed witness. All labeled weight assignments on one representative of each unlabeled quotient suffice, since an isomorphism transports the weights.

The polynomial F is monic, and x=i*phi has degree four over Q: Q(i*phi) contains phi^2=-(i*phi)^2, hence sqrt(5), phi and i, and is Q(sqrt(5),i), degree four. Thus root existence is equivalent to exact remainder zero in Z[x]/(F).

## Exact finite-field elimination

Use prime p=65521 (trial division in code) and x0=4412 (F(x0)=0 modulo p, checked). Evaluation induces a ring homomorphism from the integer quotient to F_p. If an exact residue is zero, its modular image must vanish. With all but the last two module weights fixed, the modular expression is a+b*u+c*v+d*u*v, by multiaffinity. For every allowed penultimate weight u, the last weight v must satisfy

    (a+b*u)+(c+d*u)*v=0 (mod p).

If the coefficient of v is nonzero, its value is uniquely determined by field inversion. A lookup returns **every** module weight with that value and permitted positive size, not only one representative. If the coefficient is zero, reject when the constant is nonzero; otherwise test every permitted last weight. Therefore there are no false negatives from the filter. All surviving candidates are tested afresh using arbitrary-precision integer arithmetic in the four-dimensional quotient, not floating point or a second probabilistic hash.

Enumerate every simple quotient graph of order k by its edge bit mask; for each unseen mask mark the entire orbit under all k! permutations. The first mask in each orbit is visited once. This gives 1,2,4,11,34,156,1044 quotient graphs for k=1..7. The code enumerates clique masks by testing every required pair. Its recursion enumerates every positive size/type prefix whose sum leaves at least one vertex per remaining class. The last-weight solver enforces the total order bound. For k=1 use the direct modular check and exact replay. The order-zero graph has polynomial 1 and is not a witness. Arithmetic in the modular pass uses signed or unsigned 64-bit intermediates; field products are less than p^2, and each coefficient sum is at most 32(p-1). Exact integer operations use Boost cpp_int, reducing x^4=-3x^2-1. Thus overflow does not enter the exact pass.

## Reproduction and output

Source: [golden-twins-agent40.cpp](../sims/golden-twins-agent40.cpp), tested Git blob f8cfc53fc27bfc431d5656719ed73c8b4f2d3d85. Compile g++ -O3 -std=c++17 golden-twins-agent40.cpp -o twins (Boost headers). Arguments are order bound, maximum k, optional minimum k (default 1), and optional half-open quotient ordinal interval [lo,hi) within each k. The full 40-vertex six-class run used the same arithmetic and enumeration before ordinal batching was added:

    ./twins 40 6

| k | quotient types | partial assignments | modular survivors | exact zero |
|---:|---:|---:|---:|---:|
|1|1|0|0|0|
|2|2|154|0|0|
|3|4|11252|2|0|
|4|11|713867|183|0|
|5|34|36099874|6255|0|
|6|156|2046060588|321814|0|

Seven classes through order 26, with disjoint complete batches (all report total quotient count 1044):

| ordinal interval | quotient types | partial assignments | modular survivors | exact zero |
|---|---:|---:|---:|---:|
|0–199|200|1012958600|73386|0|
|200–399|200|1012958600|84456|0|
|400–599|200|1012958600|87374|0|
|600–799|200|1012958600|81447|0|
|800–999|200|1012958600|72133|0|
|1000–1043|44|222850892|16290|0|
|Total|1044|5287643892|415086|0|

Replay with ./twins 26 7 7 0 200, then 200 400, 400 600, 600 800, 800 1000, and 1000 1044; alternatively ./twins 26 7 7 for the unbatched exhaustive run. Partial counts are K-1 weight prefixes (not total full assignments); modular survivors are full assignments checked exactly. All six batches passed locally. The earlier order-26 and order-30 six-class runs also found no exact zeros. The 27-vertex witness masks from Agent37 have no pair of twins (checked by comparing their adjacency masks outside the pair), consistent with the theorem. This is a new bounded-complexity structural exclusion, not an unrestricted order-26 proof. It differs from the prior cograph and local replacement censuses because every quotient graph on up to seven vertices, including non-cographs, is allowed.

## Next mathematical obligation

Use a stronger two-variable modular join to extend the quotient count or characterize eight-class witnesses; alternatively allow modules which are not cliques or independent sets. Independent replay and comparison with published neighborhood-diversity results remain required before promotion. No additional original solution counted.
