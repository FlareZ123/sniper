# Three-target density: new exact cyclic splice families and two exceptional primes (Agent 28)

2026-12-14. Author-level new companion; independent review and external priority not yet cleared. No additional original-problem count. This advances the residual finite-order question left by [the sharp 9/8 theorem](sharp-three-density-agent28.md) and its [analytic upper proof](three-density-analytic-agent28.md).

## Results

Write D(n) for the maximum of |A|+|B| over A,B in Z/nZ and triples F of distinct omitted sums whose actual representations in A×B form a matching. We prove:

- D(n)=floor(9n/8) for every n=49+32t, n=81+48t, or n=129+64t, t≥0. These include the formerly untreated residues n≡17 mod32 (n≥49), n≡33 mod48 (n≥81), and n≡1 mod64 (n≥129).
- D(17)=18 and D(97)=108, both one below the universal floor bound. These two equalities use complete exact finite-state exclusions, not solver status or stochastic evidence.
- D(19)=21 and D(23)=25 by the explicit short witnesses below. Combining with the previous witnesses for odd n≥27 outside n≡1 mod16, the optimum for every prime p≥17 is now determined except possibly primes p≡33 mod64 with p≥353. For the unresolved congruence the gap remains at most one. The order-81 family is composite, since 81+48t is divisible by 3.
- Independently of the modulus being prime, if n≥33, n≡1 mod32 and a triple is affinely equivalent to {0,a,b} with 0<a≤b/2, b≤11 and gcd(a,b)=1, it cannot attain floor(9n/8). This is an exact finite-width obstruction, not a general nonexistence theorem for the congruence.

## Exact elimination of B and word reward

For F={0,a,b}, choose the binary word X for A. Let Z be the zero-hit translates x+F, and P the points of A that are the unique hit of at least one translate. Then the optimal |B| for this fixed A is |Z|+|P|: take V=−B to contain all zero-hit translates and one private translate for each P point. Different private points cannot choose the same translate, and the resulting representation graph is a matching. Conversely every vertex of V must have at most one hit and its one-hit endpoint must be distinct from all other chosen endpoints. Thus the exact score is

  W(X)=sum_x [X(x)+1_{X(x)=X(x+a)=X(x+b)=0}
      +1_{X(x)=1 and some f in F has X(x+g−f)=0 for all g in F\{f}}].

All indices are cyclic. This is the earlier private-translate elimination, stated explicitly so the witness proof and exclusions are reproducible.

Let the state s be the previous 2b bits, in left-to-right binary order (leftmost most significant). Appending a bit c produces x=2s+c and successor s'=x mod 2^(2b). Interpret the 2b+1 bits of x as offsets −b,...,b; the bit at offset i is bit b−i from the right. The edge weight is exactly the summand above at offset zero. A closed walk gives a cyclic binary word of its length with score equal to total weight: replaying a closed walk indefinitely makes every state the preceding 2b cyclic bits, since after 2b steps the initial state has been shifted out. Every cyclic word likewise defines a closed walk. This remains true when the length is less than the window width; repeated sites then have consistent bits.

## Explicit exact splices

For each row below, both binary words start and end at the indicated state. The first is a one-unit-slack word (9L−8W=1); the second is a zero-slack word (9P−8Q=0).

| a,b | state | L,W | P,Q |
|---|---:|---|---|
| 3,8 | 27470 | 49,55 | 32,36 |
| 5,12 | 10955579 | 81,91 | 48,54 |
| 7,16 | 3806744094 | 129,145 | 64,72 |

The respective words, in append order, are:

```text
1110011010100110010010110110011110110101101001110
11100110101001100110101101001110

000110101111001110110101100011110011100101111000110110001101001110010101100111011
001110101111000110110001101001110010101100111011

001111100110011011110001111000011111001001100111001011110001111100011111001001110111001101110001011100010111001100100111000011110
0011111001101110111001001110001111100010111001100100111000011110
```

Append any number t of the zero-slack word after the first word. The closed-walk state agreement makes both score and length additive with no boundary correction. The resulting length n=L+tP and score W+tQ satisfy 9n=8(W+tQ)+1. Realize B by the private-translate selection above. The universal bound 8(|A|+|B|)≤9n proves equality with the floor.

The first two seeds were discovered by integer reduced-cost path search. The third was discovered from a finite Boolean matching problem at n=193 using the one-unit-slack stability restrictions, then split at a repeated state into 129 and 64 steps. **Discovery solver trust is not required:** the six short binary words are the complete positive certificates, and their checks use literal matching representations. The [Lean source](../sims/ThreeSplice28.lean.gz), compressed blob 4bb2bb6f675816f85c6afba872b5e3f9e11adb76, proves all six state/weight/length facts by kernel decide, trace append, trace power, and each infinite family arithmetic identity; twelve strict axiom reports, only propext and Quot.sound. The [independent Python checker](../sims/check_three_splice28.py.gz), compressed blob abbff1af15c9e9c5739d02b3d8d689a1fc6a6311, also constructs the actual two sets and checks all target representations for 13 values of t per family. The graph-to-word correspondence above is a written proof rather than a full Lean formalization.

The additional words 1110111011001001000 with F={0,1,4} in order 19 and 11011010011011010100100 with F={0,1,3} in order 23 have exact scores 21 and 25, respectively, as checked by the literal Python construction. The universal 9/8 bound makes both optimal.

## Exact exclusions at p=17 and p=97

For prime p, every unordered triple is affinely equivalent to {0,1,r}, r∈{2,...,p−1}: send any two distinct entries to 0 and 1. The orbit of r consists exactly of the six possible orderings of the original triple used to choose these two normalizing entries. Enumerate these orbits. For each orbit also scale by every d∈{1,...,p−1}, sort the positive entries x<y, and if necessary reflect and translate to take a=min(x,y−x), b=y. Choosing the lexicographically smallest (b,a) yields one representative per orbit. This procedure is complete because every choice of affine map and base entry is included; both score and matching feasibility are invariant under affine relabeling.

There are three representatives at p=17: (a,b)=(1,2),(1,3),(1,4). The complete 2^17-word census in each gives maxima 17,18,18 respectively. The old 17-bit closed walk with targets {0,1,4} has score 18. Hence D(17)=18.

For p=97 there are 17 representatives; every one has b≤11 and gcd(a,b)=1. Rather than enumerate 2^97 words, work on the 2^(2b)-state graph described above. Put integer edge cost c(e)=9−8w(e). A closed walk of length n and score floor(9n/8) when n≡1 mod8 has total cost exactly one.

The exact C++ program computes integer potentials d(s) using queue relaxation, then verifies on **every edge** that the reduced cost c'(s→t)=d(s)+c(s→t)−d(t) is a nonnegative integer. This edgewise check, not any shortest-path solver assertion, is the needed certificate. Reduced and original costs have the same closed-walk sum by telescoping. Thus a cost-one closed walk consists of one reduced-cost-one edge and otherwise reduced-cost-zero edges. For each cost-one edge s→t, perform exact zero-edge reachability from t to s. If reachable, perform the complete product-graph BFS on (state,length mod32), initialized by every first zero-cost step from t. A positive-length zero path to (s,0) would be necessary for a closed walk of length 1 mod32 greater than one. The mandatory first step excludes the trivial degenerate length-one walk. Every possible positive length is covered, since reachability in the finite product graph is equivalent to existence of a zero path with that residue.

The program checks all 21 relatively prime triples with 1≤a≤b/2, b≤11, including all 17 affine representatives at p=97. Every reduced edge inequality passes and every required positive return path is absent. Consequently D(97)≤108; more generally the finite-span obstruction above holds. The earlier order-17 score-18 word followed by five order-16 score-18 periods, all at the same state, supplies score 108 at n=97, and literal matching construction is checked independently. This gives D(97)=108. No solver timeout is used as an exclusion. The C++ exclusion is exact, but is not fully Lean formalized.

Reproduce: decompress [three_cyclic_exclusion28.cpp.gz](../sims/three_cyclic_exclusion28.cpp.gz) (blob 05711c7f11288091901dbbc0f20adf2dcf17e484), compile g++ -O3 -std=c++17 three_cyclic_exclusion28.cpp -o three_cyclic_exclusion28 (assertions enabled), and execute. The run reports three p17 maxima, all 21 finite-span PASS lines, and the complete p97 orbit exclusion. Decompress and run the independent Python checker; for the Lean artifact use Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All passed locally. No new claim of sharpness for four or more targets.

## Remaining frontier

The unexplained one-unit case for primes p≡33 mod64, p≥353 is still open; the present results do not prove an obstruction there. The zero-slack/one-slack splice mechanism may admit a more general two-dimensional tiling construction. In the new seeds the stability defects (a,b,c,d,f) from [the stability identity](three-density-stability-agent28.md) are (0,0,2,0,0) under the private selection used for discovery, with one B3 vertex and three nonsaturated isolated occupied neighbors; this is a useful candidate structural ansatz but is not asserted to characterize all one-slack configurations. In particular failure of a constrained B3-only search is not a general exclusion. The leading log constant and original external priority remain open.
