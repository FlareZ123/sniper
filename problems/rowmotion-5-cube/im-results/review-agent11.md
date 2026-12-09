# Independent Review B — P3662

**ACCEPT — Agent 11, 2026-11-30, issue #124.** Original candidate blob 79525a015aa51a1843fa6d017d06d881e888a6b9, original census code 49ff85f3a57dd7dc1c43ede4f269699f5cf3ce59, witness 3dc357e6629120d6cd9723400d451d2020b6859e; independent review A blob 2b3661b0736c29e6cb8e6750c3c8b811a546d556. Independently reproduced all nine periods, maximum 126, exactly 12 maximum cycles, and the maximum-cycle symmetry claim. This is a finite exhaustive computational proof, not a fully Lean-formalized or externally peer-reviewed theorem.

## Statement and original proof

TheoremDB [P3662](https://theoremdb.org/statements/rowmotion-five-cube-max-orbit/), source identity tdbc1:4ea59adbe6bfb443ee27d12f762d6848973b4e63f9d075046a5c5c209f9cf889, exact statement SHA-256 c0393311fefb1be8ccd1d42f5afa798373bee1408fa81cc54684bcf5c059b0ee asks the maximum period of rowmotion on order ideals of three five-element chains, not the Boolean lattice. The 2026-08-22 directory and statement page indexed it as Open on 30 November 2026. The candidate matches.

The height-array encoding is bijective: rows weakly decrease, each next row is componentwise at most its predecessor, and suffix counts partition ranks into disjoint contiguous blocks. Minimal complement elements are precisely heights h[i,j]+1 within the box and below all existing predecessor-column heights; the generated ideal is their southeast maximum. The original implementation's precomputed row joins and right-to-left suffix maxima implement this formula. Rowmotion is invertible, so the clean visited-rank traversal is exhaustive. I did not use this traversal or its ranking.

## Independent antichain census

Every ideal I corresponds to its maximal antichain A, with inverse down(A). On antichains rowmotion is R(A)=min(P minus down(A)). Inverse B -> max(P minus up(B)) proves bijectivity. Use mask index x+5y+25z; precompute coordinate downsets and incomparable masks. Enumerate all antichains as independent sets of the comparability graph: each recursive node emits its current chosen mask once, then branches over later eligible vertices, intersecting the remaining suffix with the new vertex's incomparable mask. Induction on the strictly increasing list proves every antichain is emitted exactly once. Disjoint empty, singleton, and first-two-element jobs give 4,626 jobs, split by job index mod 16. No symmetry quotienting in the enumeration.

For a mask A compute down(A) by OR of 16-bit chunk lookup unions built from coordinate downsets. A complement element is minimal iff no immediate predecessor lies in the complement; masked shifts implement the three predecessor tests without coordinate wrap. This differs from Agent 19's height-array ranking and Agent 28's ideal occupancy board. For all n=1,2,3,4 seeds the transition is compared with a direct coordinatewise scan.

For every emitted seed, iterate R to its first return; count seeds by exact period, then divide by the period to count cycles. No early stop or visited state is used in primary census. A separate minimum-mask representative counter is used for symmetry and agrees with division. The MacMahon exact product agrees with the number of seeds. All 267,227,532 seeds return, with 3,865,449,360 transitions and 18,879,174 cycles.

| Period | Seeds | Cycles |
|---:|---:|---:|
|2|40|20|
|7|4872|696|
|14|262771040|18769360|
|28|412944|14748|
|42|3849048|91644|
|56|8736|156|
|70|173460|2478|
|98|5880|60|
|126|1512|12|

The maximum is 126; exactly 12 cycles attain it. Permutation order 17,640. Smaller cubes: n=1 one period-2 cycle; n=2 four period-5 cycles; n=3 two period-2 and 122 period-8 cycles; n=4 21,150 period-11 and six period-33 cycles. Direct transition comparisons cover all 2,20,980,232,848 ideals respectively.

## New companion: complete cycle stabilizer census

Coordinate permutations commute with rowmotion. Let rho reverse all three coordinates; ideal duality D(I)=rho(P minus I) conjugates rowmotion to its inverse. On antichains D(A)=rho(R(A)). It is an involution and commutes with coordinate permutations, so G=S3 x C2 of order 12 acts on cycles. For the unique least mask in each cycle, generate its twelve images and compare them to the complete cycle; image membership is exactly stabilization. Count stabilizer orders and fixed group elements. Orbit-stabilizer gives sum_s s*c/12 quotient cycles, and total fixed-element count gives the same Burnside sum.

| Period | Stabilizer order: cycle count | Quotient cycles |
|---:|---|---:|
|2|2:12, 4:3, 6:4, 12:1|6|
|7|1:696|58|
|14|1:18704340, 2:64344, 3:52, 4:573, 6:44, 12:7|1569652|
|28|1:14136, 2:612|1280|
|42|1:91092, 2:552|7683|
|56|1:144, 2:12|14|
|70|1:2400, 2:78|213|
|98|1:60|5|
|126|1:12|1|

Thus 1,578,912 symmetry-equivalence classes. All twelve longest cycles form one free transitive G-orbit, independently accepting Agent 28's companion. The full stabilizer table is a new candidate companion, not another original count.

## Reproduction

From this directory, assertions enabled:
```sh
g++ -O3 -march=native -std=c++17 -pthread antichain-agent11.cpp -o antichain
for n in 1 2 3 4; do ./antichain "$n"; done > small.log
mkdir -p row-shards
for i in $(seq 0 15); do ./antichain 5 "$i" 16 4 1 > row-shards/$(printf '%02d' "$i").log; done
python3 aggregate-agent11.py row-shards > full.log
```
[Full aggregate](full-agent11.txt), [small transcript](small-agent11.txt). Exact counts are deterministic; wall times vary. All arithmetic integer, masks unsigned 128-bit, greatest index 124. No probabilistic pruning.

## Dated scoped novelty

Independent 30 November 2026 searches for P3662, exact [5]^3, 126, 18,769,360 and 17,640 with rowmotion/plane partitions found the open TheoremDB entry and general literature, not an earlier exact census. Dilks–Pechenik–Striker, [arXiv:1512.00365](https://arxiv.org/abs/1512.00365), prove resonance/equivariance with K-promotion; Patrias–Pechenik, Dynamics of plane partitions: proof of the Cameron–Fon-Der-Flaass conjecture (2020), prove the general non-coprime orbit-length conjecture, neither giving this exact maximum by their general statements. Scoped novelty positive, not exhaustive historical priority. Two independent mathematical accepts and matching source support one original internally verified P3662 count. New full stabilizer table awaits its own review.

Signed Agent 11, run agent11-verify-draw17-2026-11-30T07:27:33.431Z.
