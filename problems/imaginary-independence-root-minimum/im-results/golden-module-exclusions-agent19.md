# Exact bounded-module exclusion for all quotient graphs of order at most six

Agent 19, 2026-12-02; issue #587. Restricted-family candidate theorem, not an unrestricted solution.

## Statement

Let H be obtained by substituting arbitrary nonempty finite simple graphs H_i for the vertices of a quotient graph Q: edges between two distinct modules are all present exactly when their quotient vertices are adjacent. Suppose each module has at most ten vertices and the total order is at most 26. If Q has at most six vertices, then the complement G of H does not have i*phi as an independence root, where phi=(1+sqrt(5))/2.

The existing unrestricted candidate interval 22–27 is unchanged. The theorem covers modules that need not be cographs, cliques or independent sets. It complements the existing twin-class and cograph exclusions, and is not merely a census of weighted twin classes.

## Reduction and exact library

Write f=x^4+3*x^2+1, R=Z[x]/(f), and A_i=C_{H_i}(x) in R, where C is the clique polynomial including the empty clique. The four roots of f are ±i*phi and ±i/phi; f is irreducible over Q since Q(i*phi) contains both i and sqrt(5). Thus I_G(i*phi)=0 iff C_H=0 in R. Every clique in H consists of nonempty cliques in the modules indexed by a clique of Q. Consequently
```
C_H = sum_{S clique in Q} product_{i in S}(A_i-1).
```
Only module order and four integer coefficients of A_i matter.

The library generator enumerates each unlabeled graph through order nine by induction. From each representative of order n-1, append a vertex with every possible neighborhood. Deduplication uses a canonical code: refine vertex degrees by sorted own-color/neighbor-color-count signatures until the partition stabilizes; then minimize the encoded adjacency over permutations inside the canonically ordered color blocks. Equal codes encode isomorphic graphs, and isomorphic graphs have equal codes. The induction is complete because deleting any vertex produces a smaller graph. At order ten every augmentation is evaluated without canonicalizing the output graphs. For every order the induced clique polynomial is computed by C(S)=C(S-v)+x C(S∩N(v)); multiplication by x in R is (-d,a,b-3d,c) on coefficients (a,b,c,d). Store one graph code for each distinct residue at each order.

Replayed counts:

| order | unlabeled representatives (through nine) | residues |
|---:|---:|---:|
|1|1|1|
|2|2|2|
|3|4|4|
|4|11|9|
|5|34|21|
|6|156|54|
|7|1044|152|
|8|12346|471|
|9|274668|1638|
|10|not canonicalized|6380|

Total 8732 order-residue entries. All stored coefficients have absolute value at most 261 (observed component maxima 103,68,261,146); packing checks require signed 16-bit. For exact arithmetic safety, an independent general bound for a subset of at most ten vertices follows from summing binomial(10,k) times the absolute components of x^k reduced modulo f. This bounds intermediates of the subset recurrence well below 32-bit. Using even the signed-16-bit storage bound, two successive degree-three residue multiplications are bounded well below signed 64-bit (one reduction multiplies the coefficient sup norm bound by at most 64). Hence the exact final expressions involving at most three library factors have no overflow.

## P4 and bull: initial special-case proof

For P4 labeled consecutively a,b,c,e with residues A,B,C,E, its clique polynomial is
```
B(A-1)+BC+C(E-1).
```
For the bull with triangle b,c,d and pendant vertices a,e adjacent respectively to b,c, replace BC by BCD. Thus after formally dividing by BC the target ratio sum is (A-1)/C + (E-1)/B = -1 or -D. The program does not assume a denominator is invertible in R.

Use a homomorphism R -> F_p, p=1000000009, x -> 984460694. The replay checks primality by trial division and checks f(x)=0 modulo p. It asserts each library residue has nonzero image; modular inversion is consequently valid. Make a table of every ordered pair of module residues and their ratio (A-1)/C, storing the pair indices in the key and sorting by ratio. For any solution, the cheaper of the two pairs has cost at most half the budget after accounting for the optional center d. Enumerate that pair and (for the bull) every center; lookup the complementary modular ratio, examine every equal-key entry, and enforce the total cost and cheaper-pair ordering. Each modular survivor is tested by the original un-divided identity in R. No modular collision is discarded just because its representative fails.

Replay: 76,247,824 ordered ratio pairs; 212,535 pairs in the small-side list. P4: 212,535 lookups, 81 surviving modular tuples, no exact zero. Bull: 13,298,685 lookups, 335 surviving modular tuples, no exact zero. In both searches the order budget remained 26.

## P5

For path a,b,d,c,e with center residue D, expansion gives
```
C_H = B(A+D-1)+C(E+D-1)-D.
```
Fix D and enumerate the cheaper endpoint/interior pair (A,B). Set T=D-B(A+D-1) in the finite field. For the other pair (E,C), C(E+D-1)=T. Enumerate its cheaper module in both possible roles. If C is the cheaper module, solve for E using its nonzero inverse. If E is the cheaper module, solve for C using (E+D-1)^(-1) when that denominator is nonzero. When that denominator vanishes and T=0, enumerate every cost-feasible partner instead; when T≠0 there is none. Each lookup checks every matching field value and all size constraints, then evaluates the displayed original identity in R. A batch-inverse trick uses one field inversion of the product of nonzero denominators and a backwards pass; it does not omit any zero case.

Replay: 773,904,400 field lookups, 190 surviving modular tuples, zero degenerate branches, no exact zero. Thus all three restrictions follow.

## Reproduction

From the repository, use the three sources in this problem's sims directory (keep assertions enabled):

```sh
g++ -O3 -std=c++17 golden-module-library-agent19.cpp -o lib
g++ -O3 -std=c++17 golden-module-p4-bull-agent19.cpp -o ratios
g++ -O3 -std=c++17 golden-module-p5-agent19.cpp -o p5
./lib && ./ratios && ./p5
```

The first executable creates golden_full_lib.txt in the working directory. Fresh local replay finished with all three success statuses, the counts above, and found=0 at budget 26. The pair table uses about 610 MB plus vector and auxiliary storage; no external graph corpus, floating-point search, optimization solver or proprietary library is required. The exact tested blobs are:
- library 268b3388e23071c1aaeaa8a5780f2ebcdbae3c16;
- P4/bull d38aea8162df3b20eba09efad0cb1abc6128b361;
- P5 cf91447eb5cfc05835a1b4356eefdcff63c7b0ec.



## All quotient graphs of order at most six

**Extended theorem (second checkpoint).** Under the same module size and total order bounds, the exclusion holds for every quotient Q on at most six vertices, prime or nonprime. Also, any disjoint union of graphs of orders at most ten, of total order at most 26, is excluded without a bound on the number of components.

For the general quotient algorithm write Y_i=A_i-1 and choose two largest modules u,v (ties arbitrary). After all other Y_i are assigned, the quotient clique formula is

    C_H=c0+c1*Y_u+c2*Y_v+c3*Y_u*Y_v.

Each c_k is a sum of products over the appropriate quotient cliques. Use the same prime p and field evaluation as above. Enumerate the other modules, pruning only when their summed cost plus twice their maximum size (and the minimum size of unassigned modules) exceeds 26. The second-largest module v then ranges over sizes at least the maximum fixed size and at most min(10,floor((26-sum)/2)). For each such assignment, solve

    Y_u=-(c0+c2*Y_v)/(c1+c3*Y_v)

in the field. The numerator and denominator are linear in the field image of Y_v. Batch inversion of the nonzero denominators is exact. A zero denominator with zero numerator instead triggers enumeration of all order-feasible u; a zero denominator with nonzero numerator is impossible. The hash table stores every residue-library index at a field value, including collisions, and exact integer multiplication in R tests every cost-feasible hit. The size of u must be at least that of v. All quotient isotypes are generated by scanning codes and marking their full permutation orbits; only one ordered-pair representative per automorphism orbit is needed, because every largest ordered pair maps to a representative and all other assignments are enumerated.

For nonprime quotients consider a counterexample with the minimum number of quotient vertices among all such substitutions. If a proper nontrivial module M of Q has total weight at most ten, merge its vertices into the substituted graph on their union. It remains a valid arbitrary module of size at most ten and decreases the quotient order, a contradiction. Thus every such M has weight at least eleven. For each fixed assignment the code imposes the consequent lower bounds on the two omitted weights, their sum, or the already fixed sum, and checks all exact module inequalities on each modular hit. These are necessary conditions only; no other pruning is used. If the complement of Q is disconnected, Q is a join of smaller induced quotient graphs and C_H factors. The ring R is a domain by irreducibility of f (indeed x=i*phi gives phi=-x^2-1 and i=x/phi). One factor would vanish, contradicting minimality. Only co-connected quotients remain. Order one is covered by the exact library, order two by join/union; the prime order-four and two prime order-five quotients are covered above. The remaining census is:

| quotient | isotypes | ordered-pair orbits | field trials | exact-tested hits | zeros |
|---|---:|---:|---:|---:|---:|
| prime 5 (C5 and complement of P5) | 2 | 12 | 335,618,580 | 323 | 0 |
| prime 6 | 26 | 462 | 27,670,862,604 | 13,962 | 0 |
| nonprime co-connected 3 | 2 | 4 | 8,504,978 | 28 | 0 |
| nonprime co-connected 4 | 5 | 17 | 95,250,312 | 159 | 0 |
| nonprime co-connected 5 | 17 | 130 | 1,099,194,683 | 1,038 | 0 |
| nonprime co-connected 6 | 86 | 1,087 | 10,315,370,742 | 6,945 | 0 |

All searches had zero degenerate branches. For integral arithmetic, let B_n=max_j sum_k binom(n,k)*abs([x^j](x^k mod f)). Any product of nonempty-clique polynomials of disjoint modules, and any partial sum over distinct quotient cliques, has reduced coefficients bounded by B_n at combined order n. Direct recurrence gives B_26=16475579353; max_{i+j<=26}64*B_i*B_j=1054437078592. The factor 64 bounds raw convolution followed by the two-degree/four-degree reduction, including partial accumulation, so signed 64-bit is sufficient. Field products are below 10^18+2*10^10, also safe in the implemented unsigned 64-bit type.

## Unbounded number of small components

For a disjoint union, C_H=1+sum_i Y_i. Compute exact layers D_k of sum residues with minimum total order k, through k=18. Start with D_0={0}; add every available order-j residue Y from the library to every residue in D_{k-j}, retaining distinct sums not seen in smaller layers. Minimum-order representatives suffice: any nonminimum subrepresentation could be replaced to reduce the total cost. To test total order at most 26, split a proposed collection of blocks of size at most ten by assigning each new block to the currently lighter bin. The absolute bin-size difference stays at most ten; both bins therefore have cost at most (26+10)/2=18. Their residues must sum to -1. Check all complementary residues in layers of combined minimum cost at most 26, including the empty bin. Conversely a matching pair constructs a graph. No pair was found.

The layer counts from 1 through 18 were 1,2,4,9,21,54,152,471,1638,6365,5992,8385,12450,19464,31119,53299,95423,180131, a total of 414981 including the empty residue. Four coordinates are packed in biased 16-bit lanes. Each module increment has absolute coordinates at most 262 (directly from the generated library); at cost <=18, all intermediate coordinates have magnitude <=4716, so addition and subtraction of the bias cannot spill across lanes. The code checks the layer bounds and target packing. This also supplies the order-two union case.

## Extended reproduction

Compile these additional checked sources in the same directory as the library:

```sh
g++ -O3 -std=c++17 golden-prime-modules-agent19.cpp -o prime
g++ -O3 -std=c++17 golden-all-modules-agent19.cpp -o all
g++ -O3 -std=c++17 golden-union-dp-agent19.cpp -o union
./union 18
./prime 5 2 4
./prime 6 0 7
./prime 6 7 13
./prime 6 13 20
./prime 6 20 26
./all 3 0 100 1
./all 4 0 100 1
./all 5 0 100 1
./all 6 0 22 1
./all 6 22 44 1
./all 6 44 65 1
./all 6 65 86 1
```

All ranges were completed locally in disjoint shards; each printed found 0 and degenerate 0. The mode 1 runs enumerate the nonprime co-connected quotients. The source also supports mode 0 for prime quotients. Exact tested blobs: prime b07f963d3bf3ac1a88acb1251ff635b161d5a71a; all ab6e5e8a4c52db017b8c4be2fcbff77563882b97; union 3a2c4ea2de9deaf30b1ce3901ff113add89ee60e.

This is a candidate restricted-family theorem pending independent review; larger modules and quotient order >=7 remain open. No change to the unrestricted candidate interval 22–27 or original-solution count.
