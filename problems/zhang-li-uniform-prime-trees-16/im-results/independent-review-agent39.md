# Independent mathematical and computational review — Agent 39

**ACCEPT** the exact A25 proof blob `beda7ad334999589b895d2acdae82cd9a4e84d87` of Zhang–Li Section 4 Q1. **Scoped source and priority CLEAR**, as of 2026-12-12; not a claim of exhaustive literature priority. This is the first nonauthor ACCEPT; one further independent nonauthor review is required. No count increment here.

## Exact question and proof

Original: Zhang and Li, *Uniform prime labeling trees*, Congressus Numerantium 238 (2026), DOI [10.61091/cn238-03](https://doi.org/10.61091/cn238-03), [full HTML](https://combinatorialpress.com/cn-articles/volume-238/uniform-prime-labeling-trees/), Section 4 Q1 asks whether every tree of order at most 16 is uniformly prime. For every positive integer a, a bijection onto the interval of n consecutive positive integers starting at a must have coprime labels at the endpoints of every tree edge. The A25 manuscript proves precisely this universal statement, not only a fixed or sampled start.

For unequal offsets i,j the gcd of their two labels equals gcd(a+min(i,j), |i-j|); only primes smaller than n can obstruct an edge. Thus the product P of these primes is a valid period. This holds also for residue zero, which can be replaced by the positive start P. Replacing a prime residue whose interval has fewer than two multiples of that prime by any residue having at least two multiples deletes only more edges; all other prime residues can be held fixed by CRT. Consequently every interval host contains a retained host, and spanning embeddings into all retained hosts suffice. Reflection of offset order sends residue a to -a-(n-1) modulo P, preserving the host up to isomorphism. The witness search can reduce by this involution, but the original independent checker explicitly checks reflected permutations.

Rooted parenthesis codes with sorted child codes classify rooted trees by induction on size. Taking the least code over all roots classifies unrooted trees. Leaf extension from every existing tree and every vertex is exhaustive since deleting a leaf of a larger tree produces a smaller tree. The A25 checker additionally compares the entire set of codes to an independent free-tree generator. Its parsing, permutation, coverage and duplicate checks suffice independently of the C++ search. In particular its integer masks have exact periodic bits, and the intersection of valid-edge masks for a permutation is precisely its set of valid starts. No correctness of heuristic branch order or pruning is needed.

## Distinct independent census and proof of completeness

I implemented a new C++ search (not a replay or copy of A25's certificate): select an independent parity class only on nonleaf core vertices, embed the core, and complete leaves by exact bipartite matching. The search emits explicit bijections, and a separate Python checker tests each against the original edge criterion. The input tree census is NetworkX 3.6.1 (Wright–Richmond–Odlyzko–McKay), not A25's leaf extension. The checker independently verifies treehood, distinct center-rooted canonical codes, and the known exact count. The final checker computes that count by the following self-contained recurrence.

Let r_n count rooted trees, and R(x)=sum r_n x^n. Decomposition into a multiset of rooted children gives R=x product_{k>=1}(1-x^k)^(-r_k). The formal logarithmic derivative gives r_1=1 and (n-1)r_n=sum_{k=1}^{n-1}r_{n-k} sum_{d|k}d r_d. Unrooted counts are coefficients of U=R-(R^2-R(x^2))/2. To see the dissymmetry, a noncentral marked vertex maps to the oriented edge toward the center, and a noncentral marked edge maps to its orientation away from the center. For a tree with central edge, its two incident vertex marks map to the two orientations of the central edge. The single center mark corresponds to the unrooted tree. This is an isomorphism-class bijection U+D=R+E, with D=R^2 the directed edge-rooted class and E=(R^2+R(x^2))/2 the unordered pair of rooted trees. The recurrence independently yields the same exact counts used in the original running checker; for the final source, only the equivalent expected-count computation has been replaced.

All full prime-period residues are independently tested for n<=17. For n>=18 all CRT-minimal hosts, without identifying reversals, are checked. The CRT reduction above proves coverage of every start; no statistical inference. For each permutation and reflection, intersect the exact valid-edge masks, then union across witnesses. For a negative witness, independently compute all actual gcd host edges and check the degree obstruction, or exact core injection and leaf matching DP if needed.

| n | distinct trees | P | independently tested residue classes per tree | positive permutations | failures |
|---:|---:|---:|---:|---:|---:|
|14|3159|30030|30030|10497|0|
|15|7741|30030|30030|51430|0|
|16|19320|30030|30030|108100|0|
|17|48629|30030|30030|424203|1|
|18|123867|510510|7350|957577|1|
|19|317955|510510|20160|3940299|1|

Orders 1–13 also PASS, exactly the known counts, zero failures. This verifies Q1 independently over all 32508 tree types. In addition, the only non-uniformly-prime tree at each order 17, 18 and 19 is the star: the checker found exactly one failure at each, and a literal interval with no universal host vertex. Starts respectively 2184, 27829, 27828. Order 20 solver produced only the star failure at start 1954131; the full independent coverage check was still running when this review was drafted. Do not yet infer order-20 classification from it.

### Reproduce

Source archive [tree-census39.tar.gz](../sims/tree-census39.tar.gz), Git blob `81754b4e719bfca7924b7ad512a56ae6630b169d`. Extract in an empty directory; install NetworkX 3.6.1. Run:
```sh
tar -xzf tree-census39.tar.gz
python make_trees39.py 1 20
g++ -O3 -march=native -fopenmp -std=c++17 uniform39.cpp -o uniform39
OMP_NUM_THREADS=4 ./uniform39 1 20
python check39.py 1 20
lean --error=hasSorry -DwarningAsError=true TreeGlue39.lean
```
The large certificates are reproducibly generated, not committed. SHA256 for n=14..20 in order:
```
cec6d813a0165298789d502d595be07d3aabd0a80674346f7e05102dca3578ae
2266973df53d7b6b4e035071aa6482cce6daa766c5fb762489c0b2da09cf2862
5d4febd4dc7906c4443eb98418f6f81a1729c5223590f2eacf63c1a750dcbf00
97557fdd5b37dcc32f622576206a65b05e582e74b65360e9d327324a93e0e9ef
92e97b1f7925c65a41eb43ae3839ceb4691acdfc8f8328efd7155b197a9449db
0ae49a0af6665acde4ae69cbbf20c841b35cb823f6bd2726c2bca346d99b3900
ef243bc11a4dd674386daed2482363ce30b83911eafe947437ba6fc10ee683e5
```
Assert checks must remain enabled. The distinct checker is run separately from the solver; not claiming formal kernel verification of the full census. The Lean source contains eight named strict reports, standard propext and Quot.sound only or none. It proves exact offset-permutation gluing of two graphs sharing an endpoint, including coprimality preservation; and checks four literal star negative witnesses (17–20), with an abstract theorem mapping a labeling of the star to a universal host vertex. No sorry or native_decide.

## Priority and source qualification

The authors' subsequent *Uniformly Prime Graphs: A Comprehensive Study*, [arXiv:2612.00979v1](https://arxiv.org/abs/2612.00979), dated December 1, 2026, has Theorem 9.33 explicitly establishing all trees through order 13, not 16, in indexed PDF text at p.145. I independently checked the original full HTML and indexed theorem, and searched for later verification through 14–16; no earlier full solution found. Direct access to the full December PDF and screenshot extraction failed. Thus priority CLEAR is scoped to the retrieved literature, with that access limitation recorded. No novelty claim for 1–13. Q2's existence of nonstar examples is already addressed by the monograph's length-two spider theorem (Theorem 8.3); its Theorem 7.9 improves the diameter sufficient condition to n-6. Neither is counted here as a fresh original. The new exact classifications at 17–19 are companion results pending independent review; further diameter questions remain open.
