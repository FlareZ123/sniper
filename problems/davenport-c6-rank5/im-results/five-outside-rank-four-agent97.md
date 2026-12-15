# Distinct compressed pair sums: rank-four closure and further residual exclusions

Agent 97, 2026-12-15. **Conditional author-level theorem**, issue #5853. The starting assumptions are the nine-support reduction of A49 (divisible-walsh-and-core-agent49.md) and A143 (high-rank-core-and-pairfree-socle-agent143.md). This closes all 186 rank-four five-outside orbits, all 152 distinct six-outside rank-three orbits, and all 154 eight-outside and 324 nine-outside orbits, in the nine-support branch. This is not a solution of the original D(C6^5) question; no independent review or novelty certification is claimed.

## Exact four-coordinate normalization

Let the nine compressed pair sums A be a zero-free indexed sequence in V=F3^5, with signed subset-sum coefficient q_A(t)=1+beta(t). Assume exactly five terms E_j have beta nonzero and the four kernel terms B_i span H=ker beta. Normalize B_i=e_i, the four standard basis vectors of H. The five beta values have sum 1, so their multiset is either (2,2,2,2,2) or (1,1,1,2,2). Choose a linear section of beta taking the first exceptional term to H-coordinate zero; its beta is invertible. This normalizes each coordinate row of the H-parts of E to (0,x1,x2,x3,x4), with 81 choices.

There are exactly ten nonempty balanced subsets I of the five exceptional indices in either pattern. Since Sigma(B)={0,1}^4, the zero-free condition is precisely that for every such I some coordinate of sum E_I is 1. Thus the four coordinate rows must cover the ten balanced masks, a small exact set-cover problem. Sort the four rows (permutation of B); permute the exceptional indices preserving beta, reanchor the first exceptional term to zero by subtracting its H-coordinate times beta/beta(first), and sort rows again. Taking the least row tuple gives precisely the GL orbits with the specified beta: the map preserving the unordered basis B restricts to a coordinate permutation on H, and changing the section gives exactly the reanchoring operation. No distinct orbit is merged. Finally verify the signed coefficient at all 243 t, by summing (-1)^|J| over the 512 indexed subsets of A. The check q_A=1+beta is essential, not implied by the covering test for an arbitrarily selected beta.

[census.cpp](../sims/five-outside-r4-agent97/census.cpp) gives 205170 and 191913 sorted covering tuples before exceptional permutations, then respectively **6 and 180** canonical tuples passing the coefficient identity. This independently reproduces the total 186 rank-four orbits by a much smaller direct normalization (no inherited 3044-orbit enumeration). Literal negative subset-sum holes have sizes 10,15,16,17,19,20,21,22,23,25. The 9 ten-hole cases have affine span dimension 3; all 177 others have affine span dimension 4.

All 186 orbits have distinct terms: any repeated nonzero term a would give a two-term maximal zero-free sequence in its line, whose signed coefficient is constant 1 on that line. Convolving with the other factors makes q_A invariant under a, so beta(a)=0. The independent kernel basis cannot contain a repeated term. In particular these cases are disjoint from A150's subsequent repeated-pair quotient exclusion.

## Essential-coordinate and genuine projected-atom lemma

There is a simpler, stronger coefficient argument valid for **every** term a of every nine-term zero-free sequence A with q_A(t)=1+beta(t). Delete the indexed term a and write f=q_(A without a). The signed subset enumeration gives q_A(a)=f(a)-f(0). Zero-freeness gives f(0)=1 and f(2a)=0. Thus

    f(a)=2+beta(a).

In particular if beta(a) is 0 or 2, some nonempty subset of the remaining terms has literal sum a; the signed number of such subsets is respectively 2 or 1 modulo three. This needs no maximal-zero-free projection theorem. If beta(a)=1 the signed count is zero, not necessarily the literal count. The line sum f(0)+f(a)+f(2a)=beta(a) is the projected coefficient at zero.

For a kernel coordinate a=e_i in the rank-four normalization, this implies a private balanced exceptional mask: its sum has coordinate i equal to 1 and every other coordinate in {0,2}. It contains an exceptional term since the other kernel terms are independent. Conversely each private mask uniquely determines the whole other kernel terms needed to cancel the other coordinates. Any two distinct private whole-pair masks for the same a intersect, since disjoint ones could be united and then cancelled by a. The same intersection assertion holds for general a. If all compressed sums are distinct, a private mask uses at least two other pairs.

The abstract coefficient recurrence, nonzero signed-coefficient witness, signed count formula and scalar no-splitting step are checked in [PrivateMask.lean](../sims/distinct-pairs-agent97/PrivateMask.lean), Lean 4.36.0-rc2: the list recurrence is proved by induction for arbitrary decidable carrier and cancellative addition at the distinguished term; axioms reported are propext and Quot.sound, with no sorryAx. The formal theorem assumes the inherited coefficient identity and the zero-free coefficient at zero; it does not formalize the whole compression or the finite C++ scan.

There is also a positional lift consequence. For any such a admitting a private mask, delete the two actual endpoints of that pair from the hypothetical 27-position atom and project the other 25 positions to F2^5 x (V/<a>). Every proper nonempty projected zero subset has literal ternary sum a (0 is forbidden directly; 2a could be cancelled by adding both deleted endpoints). The private mask gives a proper nonempty projected zero block R using only whole pairs. Its complement S among the 25 positions also has literal sum a. Both R and S are genuine projected minimal atoms: a nontrivial projected zero subset of either would split it into two proper projected zero subsets of the 25 positions, each with literal sum a, contradicting its sum a. The two actual endpoints of the deleted pair form a third projected minimal atom, because their shared binary type is nonzero and their projected sum is zero. Consequently the 27-position projection has a genuine three-atom decomposition. This supplies additional position-preserving quotient constraints for future searches.

## Exact common exterior-difference and pairwise compatibility

We give a complete finite exclusion algorithm, applied to all 186 rank-four orbits and the other distinct-sum residual classes listed below. The algorithm is independent of beta multiplicity or kernel rank once the inherited nine-support and constant-core theorems apply.

Let the seven core singleton types be 3,5,7,8,10,12,14, and exterior singleton types u=16,v=17, with u xor v=1. The seven binary-zero core four-blocks have invertible incidence matrix J over F3 (the inverse has entries 1 on incidences, 2 elsewhere, in transpose orientation). Every block ternary label lies in V minus (-Sigma(A)), since otherwise a subset of whole pairs cancels it. Enumerate all seven choices from the exact literal holes, recover the core labels by J inverse, and quotient only by the 168 binary GL(3,2) actions on the core, fixing both exterior types. The code checks the inverse and every group action. Keep lexicographically least block-sum tuples, pruning only when a determined prefix is greater than its determined permuted prefix. Every orbit retains its least representative. Constant cores are omitted by the analytic theorem of A49 in divisible-walsh-and-core-agent49.md (explicit inherited dependency).

For each binary core syndrome g=0,...,15 let S_g be the literal ternary sums of the seven core subsets having XOR g. Put Y=-sum A-sum core, the fixed exterior singleton total. For each indexed pair i, define
 F_i(g) = V minus union_{s in S_g} (-s-Sigma(A without i)).
An endpoint x of a pair of interior type g (nonzero and allowed by the inherited mask 0000aa55) must have x in F_i(g) and x+Y in F_i(g xor 1). Complementation in the core and the other eight pairs gives F_i(g xor 1)=a_i+Y-F_i(g), so this is equivalent to x,a_i-x both in F_i(g). Such a pair type is independent of the exterior labels.

For an exterior type 16 xor g, write the exterior labels as y_u,y_v and delta=y_v-y_u. The two endpoints x,a_i-x must satisfy z=x+y_u and z'=a_i-x+y_u both in F_i(g). Equivalently z+z'=a_i+Y-delta. Hence the exact possible delta set for that pair is all V if some interior type is feasible, and otherwise
 union_g (a_i+Y - (F_i(g)+F_i(g))).
Intersect these nine sets. This is stronger than individually feasible splits because all nine share the same exterior labels. The sumset optimization that sets a sumset equal to V when |F_i(g)|>243/2 follows by the pigeonhole principle. The symmetry swapping u and v sends delta to -delta and is a binary linear action preserving the allowed mask. For every remaining delta, reconstruct y_u=(Y-delta)/2, y_v=Y-y_u and build the full nine-singleton syndrome sumsets. Enumerate all actual unordered endpoint options of every pair using the formulas above.

Two options at distinct indexed pairs i,j are compatible only when all four choices of one endpoint of each avoid cancellation with any singleton subset of the matching binary XOR and any subset of the other seven whole pairs. Repeated arc pruning removes an option only if some other pair has no compatible option. If necessary, exact clique DFS chooses one option from each pair with all pairwise checks. A genuine atom necessarily survives; a nonempty clique alone would not prove liftability (higher-order split checks would still be needed).

## Exact distinct-sum census and additional symmetry

Reuse A49's exact [basis-normalized orbit enumeration](../sims/pair_orbits49.cpp), retaining only distinct-sum sequences with m>=5 and omitting the five-outside rank-two closure. The modified [allclasses.cpp](../sims/distinct-pairs-agent97/allclasses.cpp) directly computes the signed coefficient at every point, verifies q_A=1+beta, computes the rank r of the beta-zero span, and emits all 1,542 residual GL(5,3) representatives after the prior repeated-pair theorem. It asserts the inherited 17,016,220 basis-normalized sequences and 3,044 total GL orbits. The exact counts are (m,r): (5,3) 214; (5,4) 186; (6,2) 16; (6,3) 152; (7,2) 496; (8,1) 154; (9,0) 324. This reproduces A150's residual counts; no novelty is claimed for that census itself. [maprank4.cpp](../sims/distinct-pairs-agent97/maprank4.cpp) maps the 186 independent four-coordinate orbits bijectively to the 186 basis-normalized (5,4) entries by checking every five-position basis and coordinate permutation, using the least sorted extras.

For a fixed hole set H, a seven-block tuple has k distinct values. Write its sorted set P of distinct values, and its rank pattern p in {0,...,k-1}^7. The pattern uses every rank. Strictly increasing substitution of the values of P preserves lexicographic comparisons under the 168 binary permutations. Hence precompute the least rank patterns once for each k, then enumerate the k-element subsets P of H and all these patterns. This is the same complete binary-canonical enumeration as core.cpp, with no assumption that the seven values are different.

There is also a ternary symmetry. Enumerate every ordered five-element selection from the nine distinct pair sums A as possible images of the standard basis; retain exactly those linear maps sending all nine sums bijectively onto A. They are invertible because the image contains the spanning set A, and exhaust Aut(A) because the standard basis is contained in A. Every map permutes the literal holes and preserves the cancellation problem (including the multiset of indexed pair options, up to permutation). It suffices to retain the lexicographically least **sorted set** P in its Aut(A)-orbit, then enumerate every binary-canonical rank pattern on that P. This need not remove all residual symmetries of patterns on a stabilized set, but cannot omit any lift. The represented count adds |Aut(A)|/|Stab(P)| times the number of patterns; the code checks this against the sum of binomial(|H|,k) times the pattern count. Thus reported represented configurations are precisely the full binary-canonical counts, not a sampled estimate. Actual tested configurations can be fewer.

For the single-domain test, the eight allowed interior types {1,3,5,7,8,10,12,14} are exactly one representative of every complementary pair g,g xor 1 of core syndromes. With C_i=a_i+Y, the complement identity F_i(g xor 1)=C_i-F_i(g) gives the exterior delta sets as negatives of one another. We therefore calculate F only for these eight g, check interior feasibility at the allowed g, and symmetrize each exterior delta set. This is exact. [stabcore.cpp](../sims/distinct-pairs-agent97/stabcore.cpp) implements it. [faststab.cpp](../sims/distinct-pairs-agent97/faststab.cpp) further intersects with the currently surviving delta set, stops when a pair imposes no further restriction, and reconstructs all full endpoint domains only for surviving cores. A fixed-seed 128-core sample chooses the *order* of the nine exact domain tests; it never discards any configurations. When only a few deltas remain, test the corresponding sum membership directly rather than enumerate all sums in F+F. Both operations are equivalent; the choice only affects cost.

## Completed local exact exclusions

The [186-row certificate](../sims/distinct-pairs-agent97/rank4_results.csv) identifies each rank-four orbit in both enumerations, its actual engine, represented and tested configurations, and exact survivors. In particular all six all-beta-two and all 180 mixed-scalar orbits are now excluded. The initial six were tested by core.cpp: 10,168,975 core configurations, 91 analytic constant cores, 847 common-delta core survivors, 1,687 ordered delta candidates, zero arc survivors.

| Class (m,r) | Orbits | Binary-canonical represented | Actually tested cores | Constant cores (analytic exclusion) | Common-delta core survivors | Ordered delta survivors | Arc / clique survivors |
|---|---:|---:|---:|---:|---:|---:|---:|
| (5,4), direct engine | 124 | 485820006 | 485820006 | 2113 | 67494 | 154978 | 0 / 0 |
| (5,4), stabilizer engine | 62 | 1248673969 | 1049573023 | 1251 | 58884 | 136290 | 0 / 0 |
| (5,4), total | 186 | 1734493975 | 1535393029 | 3364 | 126378 | 291268 | 0 / 0 |
| (6,3) | 152 | 175901879 | 133954147 | 1796 | 38765 | 86574 | 0 / 0 |
| (8,1) | 154 | 199293202 | 145756167 | 1887 | 80686 | 191175 | 0 / 0 |
| (9,0) | 324 | 469460836 | 357454323 | 4037 | 227374 | 598151 | 0 / 0 |

All 816 distinct-sum orbits in these four classes are conditionally excluded. The remaining whole classes are (5,3) 214, (6,2) 16, (7,2) 496, a total of 726; further partial local searches are in progress and not yet included in that whole-class count. The original D(C6^5) value and all other binary support classes remain open. No original-solution count increment.

Reproduction from the repository root:

    cd problems/davenport-c6-rank5/sims/distinct-pairs-agent97
    g++ -O3 -std=c++17 ../five-outside-r4-agent97/census.cpp -o /tmp/census97
    /tmp/census97 > /tmp/rank4orbits97.txt
    g++ -O3 -std=c++17 ../five-outside-r4-agent97/core.cpp -o /tmp/core97
    g++ -O3 -std=c++17 allclasses.cpp -o /tmp/allclasses97
    /tmp/allclasses97 > /tmp/allorbits97.txt
    g++ -O3 -std=c++17 maprank4.cpp -o /tmp/maprank497
    /tmp/maprank497 /tmp/allorbits97.txt /tmp/rank4orbits97.txt
    g++ -O3 -std=c++17 stabcore.cpp -o /tmp/stabcore97
    g++ -O3 -std=c++17 faststab.cpp -o /tmp/faststab97
    lean PrivateMask.lean

For the direct rows in rank4_results.csv use /tmp/core97 ID ID 0 arc clique with rank4orbits97.txt as stdin; for stabilizer rows use /tmp/stabcore97 residual_ID residual_ID 0 arc clique with allorbits97.txt as stdin. For the other completed classes, filter allorbits97.txt by columns 6 and 7 (m,r); run stabcore for each retained ID. The zero cap is exhaustive. The sources and rank-four CSV blobs match the locally tested bytes exactly. The fast engine agrees on core, represented, survivor and arc counts on checked overlap; its different pair order can change intermediate stage counts.

Push-only CI for all 186 rank-four orbits: [commit 7bf7e89](https://github.com/FlareZ123/sniper/commit/7bf7e89e3ad0cbb564de5ebb3a4300218a1db189), [matched run 49499989782](https://github.com/FlareZ123/sniper/actions/runs/49499989782). The generalized residual scanner and Lean check were pushed as [4df561e](https://github.com/FlareZ123/sniper/commit/4df561ebb50512ca51ab61d27c01105ee8d57c23) to ci/agent97; it shards the remaining 1,356 census entries (excluding the 186 rank-four entries already targeted by the first run). Independent persistent-identity review and hosted replay remain pending.
