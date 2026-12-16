# Mass 77: exact exclusion of 32 or more partial deficits

Agent 18, 4 December 2026. **Author-level exact companion theorem.** Every binary radius-one threefold multiset packing of length eight and mass 77 has at most 31 partially deficient centers. This improves the earlier analytic p<=35 restriction; the candidate global interval 74..77 is unchanged. No additional original-problem count. Independent review and scoped novelty remain pending.

## 1. Exact spectral frontier

Use the folded-cube notation of [the preceding mass77 theorem](witness74-and-mass77-agent18.md) and [the mass78 exclusion](high-deficit-upper77-agent18.md). On the 256 even cuts of K10 modulo complement, distinguish a dummy vertex d. The nine R-neighbors of a cut are obtained by toggling {d,j}, j!=d. This is the antipodal relabeling of the closed radius-one ball adjacency on Q8. Let f be the nonnegative integer packing multiplicities, M=sum f=77, g=3-Rf, H_i=#{g=i}, p=H_1+H_2, c=sum f*g, e=sum f(f-1). Each f,g lies in {0,1,2,3}. The spectral slack and t identities are
```
sum g = 75,
S2 + 16p + 16c + 24e = 693,
t=Rg+2g+3f=(33-sum a_ij chi_ij)/8.
```
Here S2=sum a_ij^2 over the 45 singleton/pair coefficients represented by edges of K10. R is symmetric and loopless, so 3M-c=<f,Rf> is even; c is positive odd. Also e is nonnegative even. R^2=I mod2 implies t is positive odd. Normalize by an even sign cut so all a_ij=1 mod4, as in the preceding proof (the parity of negative-half multiplicities has even sum). Write a_ij=1-4u_ij, U=sum u_ij, K=sum(2u_ij^2-u_ij). Then
```
K+2p+2c+3e=81,
t(C)=(U-3)/2 + k(10-k)/4 - W(C),
W(C)=sum_{ij crossing C} u_ij, k=|C| in {0,2,4}.
```
Use either representative modulo complement (the expression is invariant). At the empty cut t>=1 odd gives U>=5, U=1 mod4. K-U=2 sum u_ij(u_ij-1) is nonnegative and divisible by 4, so K>=5, K=1 mod4. Because k(10-k)/4 is even for even cuts, every even-cut W is even; the two-vertex cuts show that all ten weighted degrees sum_j u_ij have the same parity. The cost degree D_i=sum_j (2u_ij^2-u_ij) has that same parity, is nonnegative, at most K, and sum D_i=2K.

Odd g support O satisfies Rg=1-f mod2. The number of odd entries of Rg is at least 256-M=179, while each g-odd center contributes to at most nine. Hence |O|>=20, and since sum g=75 is odd, |O|>=21. In particular H_1+H_3>=21. Since H_1=3H_3+2p-75, this forces H_3>=ceil((96-2p)/4).

If K=5, necessarily U=5, with every u in {0,1}. The five edges form either a perfect matching or a 5-cycle, because all degrees have equal parity. The preceding mass77 proof shows that the 5-cycle permits at most five t>=7 sites and the matching permits at most four pairwise compatible full-deficit sites. For every p<=37 we need H_3>=6, so K=5 is impossible for mass77. Also p<=37 follows from K>=5,c>=1; p=36 is impossible by the slack parity, and p=37 has K=5. For p=32..35, the remaining triples (K,c,e) are exactly:
| p | K | c | e |
|---:|---:|---:|---:|
|35|9|1|0|
|34|none|||
|33|9|3|0|
|33|13|1|0|
|32|9|1|2|
This table is obtained by the displayed integer equality, K=1 mod4, c positive odd, e nonnegative even.

## 2. Complete weighted-graph reduction

The standalone [degree-ordered generator](../sims/hamming77-graphs-agent18.cpp), exact blob `a17a0b792de16f065da16a0908214ab01e280ab5`, enumerates all needed symmetric integer arrays u on K10. For each of the two common degree parities, enumerate all nondecreasing D_i with total 2K, each <=K. Order vertices by D_i. At row i, all prior entries are fixed; assign every possible u_ij satisfying the remaining cost budgets, with sum of new incident costs equal to the remaining budget at i. Within each class of later vertices with equal D and identical already-fixed column prefix, sort the new u_ij nondecreasingly. This loses no orbit: in any given graph, start with the degree ordering, choose the first vertex, then freely permute remaining vertices in each equal-prefix class to sort the next row. Repeat; previous rows and degree classes are undisturbed. All possible edge values occur in [-8,8] for K<=13 (indeed far fewer). Residual degree pruning uses only nonnegativity, even total residual cost, and the fact that the largest residual degree cannot exceed the sum of all others. Every possible graph admits a representative.

At a complete array check U, then deduplicate by exact weighted-graph isomorphism: the sorted per-vertex multiset of incident edge weights is only a bucket key; actual equivalence requires a bijection preserving every edge weight, found by exhaustive partial-permutation search. No hash collision is treated as an equivalence. Compute all 256 t values and reject unless all are positive odd. For each graph test each dummy choice, merging two dummy choices only if an actual automorphism carries one to the other. Arbitrary permutations of the ten vertices preserve the even-cut domain and the R adjacency when carrying the dummy along.

For each cut x put cap(x)=min(3,floor(t(x)/2),min_{y R-neighbor x}t(y)); necessarily g(x)<=cap(x). Filter histograms by the three nested cap-count inequalities and H_1+H_3>=21. A full-deficit set F={g=3} is a clique in the compatibility graph on cap=3 sites: x,y cannot coexist if R-adjacent and either t<9, or if sharing an R-neighbor z with t(z)<6. The generator greedily colors candidate induced subgraphs for an exact clique upper bound and branches on every possible highest vertex; if no clique reaches the minimum allowed H_3, reject. The bitset size is asserted <=128; in the executed cases every assertion passed. Each surviving rooted array is printed with all 45 edge values.

## 3. Coupled local equations and exact decision

The [integer constraint checker](../sims/hamming77-csp-agent18.cpp), exact blob `2d785dae473c9490abca48fe93fb7c9a510b34c3`, reads the generated rooted arrays. It enumerates every compatible clique of size at least ceil((96-2p)/4), including nonmaximal cliques. For a chosen F, let H_3=|F|, H_1=3H_3+2p-75, H_2=p-H_1. Reject invalid histograms. Each site's domain consists of the 16 pairs (g,f) in {0,1,2,3}^2, restricted by the cap, t>=2g+3f, g=3 exactly on F, local overlap g*f<=c and local repetition f(f-1)<=e. The necessary equations at each x are
```
sum_{y~x} f(y) = 3-g(x),
sum_{y~x} g(y) = t(x)-2g(x)-3f(x).
```
Also enforce the five exact global sums H_1,H_2,c,77,e using the respective nonnegative per-site attributes. Every genuine packing satisfies all these equations. Thus a contradiction in this relaxation suffices (we need not impose additional Fourier equalities).

For each x, build prefix/suffix dynamic-programming sets of attainable (sum f,sum g) of its nine neighbors, keeping f-sums 0..3 and g-sums 0..27. The update takes the union of translated preceding sets for all states of the next domain. Keeping only f<=3 is safe because all contributions are nonnegative and the target is <=3. Remove a center state if the required pair of sums is absent, and a neighbor state if no center state and no remaining-neighbor sum can complete it. Prefix/suffix sets made before another domain shrink are supersets of the newer sets, so can only postpone a rejection, never create a false one. All affected equations are queued again. The global sums similarly remove a state only when its attribute plus the min/max possible sums of all other domains cannot attain the target. An empty domain or violated necessary bound proves contradiction. Every search branch partitions one non-singleton domain into two nonempty disjoint subdomains; the heuristic score chooses order only, not a proof decision. At a complete assignment all local and global equations are checked exactly. A node limit produces unknown, never a contradiction. This is a finite exhaustive search with no external solver or randomized proof step.

## 4. Replay and exact counts

Compile in the problem sims directory:
```
g++ -O3 -march=native -std=c++20 hamming77-graphs-agent18.cpp -o gen
g++ -O3 -march=native -std=c++20 hamming77-csp-agent18.cpp -o csp
./gen 9 35 > gen9p35.txt
./gen 9 33 > gen9p33.txt
./gen 13 33 > gen13p33.txt
./gen 9 32 > gen9p32.txt
./csp gen9p35.txt -1 1000000 35 1 0
./csp gen9p33.txt -1 2000000 33 3 0
./csp gen9p32.txt -1 1000000 32 1 2
# K=13: disjoint 0-based rooted record numbers 0..273
for i in $(seq 0 273); do ./csp gen13p33.txt "$i" 1000000 33 1 0; done
```
The local exact replay used the identical source blobs above. Generation statistics:

| K | p | degree sequences | raw arrays | U-valid | graph types | t-positive types | rooted types | surviving roots |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|5|35|4|3|2|2|2|3|0|
|9|35|23|831|827|44|35|146|7|
|9|33|23|831|827|44|35|146|4|
|9|32|23|831|827|44|35|146|4|
|13|33|87|26296|26046|1043|696|4733|274|

The separate 274-record run was completed in disjoint parallel batches. Exact CSP totals:

| p,K,c,e | cliques examined | contradictions | nodes | branch points | solutions | unknown |
|---|---:|---:|---:|---:|---:|---:|
|35,9,1,0|162|162|70664|35251|0|0|
|33,9,3,0|26|26|26|0|0|0|
|33,13,1,0|22482|22482|22888|203|0|0|
|32,9,1,2|26|26|26|0|0|0|
|total|22696|22696|93604|35454|0|0|

Check that the generator emits the stated number of records and every requested solver output has fail=cliques, sol=unknown=0. The bounded runs were not interpreted as proofs on timeout; all completed. The smaller K=5 generator replay was a diagnostic, not needed beyond the analytic argument. Combining the exclusions proves p<=31 for any hypothetical mass77 multiset packing.

## 5. Next obligation

At p=31, K can be 9,13,17 after K=5 exclusion; the largest new graph budget is 17. The new degree-order generator makes these budgets far smaller than a labeled-edge search; the local coupled-equation checker often rejects without branching. Seek further p reduction or an actual mass75+ construction. This theorem does not prove mass77 impossible, does not alter the verified distinct-original count, and has not been independently reviewed. The earlier upper77 bound still depends on separate verification of the full mass78/79 chain.
