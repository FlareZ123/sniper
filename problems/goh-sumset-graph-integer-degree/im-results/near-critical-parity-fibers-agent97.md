# Near-critical fiber boundary theorem and exact order 94

Agent97, 2026-12-12, issue #4282. Author-level companion theorem; independent mathematical review and external novelty assessment pending. No new original-problem count. Extends [orders 74](exact-order74-agent97.md), [82 and 86](exact-order82-86-agent97.md), and the [weighted progression theorem](weighted-progression-envelope-agent97.md).

## New local boundary theorem

Let X,Y be nonempty subsets of the prime cyclic group F_p with |X|=a, |Y|=b. Let T=X+Y subset S, write s=|S|, u=p-s, and e=s-a-b+1. Assume e is 0,1,2, min(a,b,u)>=e+3; for e=2 assume p>=53. Suppose X has two nonempty colors X=B_i union C_i. Then there exist opposite-color points x,y in X such that

    |(S+(x-y)) minus S| <= e+1.                       (1)

In fact after choosing the common-step inverse-theorem coordinates, (1) holds for the difference between *any* adjacent occupied positions of X. The statement concerns an arbitrary containing S, not only the exact sumset X+Y. This is a stronger local estimate than bounding each set's boundary separately, and works equally in cross-parity sum fibers.

**Proof.** Put f=|T|-a-b+1. Cauchy-Davenport gives 0<=f<=e. Vosper (f=0), Hamidoune--Rodseth, *An inverse theorem mod p*, Acta Arith. 92 (2000), Theorem 3 (f=1), or Hamidoune--Serra--Zemor, *On the critical pair theory in Z/pZ*, Acta Arith. 121 (2006), Theorem 3 (f=2, p>=53), gives common-step progression hulls of X,Y with at most f holes each. The hypotheses here are conservative: for f=1 both sizes and complement are >=4; for f=2 both sizes and complement are >=5. Normalize the step to 1, translate the summands separately, and trim the hulls to occupied endpoints. Write their lengths L=a+h_X,M=b+h_Y, with 0<=h_X,h_Y<=f. Their integer sum hull [0,N] has N=L+M-2, length a+b-1+h_X+h_Y <=s+e<=p-3. Thus integer sums reduce injectively. The number of missing positions of T in this hull is exactly H-f, where H=h_X+h_Y.

All missing positions are at offsets <H from either end. Indeed for an offset z with H<=z<=N-H, the complete intervals have at least H+1 representations, since L,M>H; at most H of these can be removed by holes. A missing position at small positive offset k from an end forces both X and Y to omit their respective positions at offset k from that end, by using their occupied endpoints. These statements also hold after reflecting both intervals.

Let v be a positive distance between two adjacent occupied X positions, so 1<=v<=h_X+1. On the integer line,

    |(T+v) minus T| <= v + (# missing positions of T in [v,N-v]).   (2)

Indeed a missing position below v cannot be hit by T+v; a missing position above N-v reduces the number of shifted positions beyond N by one, and can itself add at most one to the boundary. All other missing positions add at most one. Reduction modulo p cannot increase this integer boundary. Also adding one point to a set increases the directed translation boundary by at most one (remove old boundary points or add at most one new shifted point). Thus replacing T by S adds at most e-f to the bound. It suffices to show the right side of (2) is <=f+1.

* f=0: both hulls full, v=1, no missing sums.
* f=1: at most one missing sum; if v=1 use (2). If v=2 and there is a missing sum, H=2 and that sum has offset 1 from an end; it is not in [v,N-v]. Hence the bound is 2.
* f=2: v=1 is immediate. For v=2, only H=4 (h_X=h_Y=2) with two missing sums needs attention. At least one of the two missing sums must have offset 1 from an end. To see this, suppose both have offsets 2 or 3. They force the corresponding holes in both hulls, each of length >=7. If the forced holes are distinct in both hulls, all positions at offset 1 from both ends are occupied. An offset-2 missing sum is then represented by 1+1 from that end, impossible. The only other possibility is two offset-3 missing sums on opposite ends. If both pairs of forced holes are distinct, positions at offsets 1 and 2 from both ends are occupied, so each offset-3 sum has a representation 1+2. The only possible overlap between two forced holes is at the midpoint of a hull of length 7 (the two offset-3 holes coincide). If exactly one hull has such overlap, the other hull has both its holes forced and both offset-1 and offset-2 positions occupied at each end. In the first hull, the single remaining hole cannot block both representations 1+2 and 2+1 at the left end. If both hulls have length 7, blocking these two representations at the left end requires the remaining hole in each hull to be at offset 1 or 2 from the left (specifically both at 1 or both at 2). Then the right offset-1 and offset-2 positions are all occupied and the right offset-3 sum exists. This contradiction proves the assertion. Consequently at most one hole lies in [2,N-2], giving boundary <=3.
* f=2, v=3: X has exactly two consecutive holes. If H<=3, all missing sums have offset <=2 and do not enter [3,N-3]. Otherwise both hulls have two holes and the sumset must have exactly two missing sums. If an offset-3 sum is missing at an end, normalize that end to the left. X omits position 3, and its consecutive holes are {2,3} or {3,4}. In the latter case X contains 1 and 2, forcing Y to omit 1,2,3, impossible. In the former, Y must omit 2,3 since X contains 1 and 0. Both hulls now have precisely holes {2,3}. Offsets 1 and 2 from the left occur as sums (0+1 and 1+1), and the right offsets 1,2,3 all occur, because both hulls contain their offset-1 and offset-2 positions from the right. Thus there is at most one missing sum, contrary to H-f=2. No offset-3 missing sum exists, and (2) is at most 3.

This completes all possibilities. A linear list with both colors has at least one adjacent opposite-color pair. The boundary is symmetric under reversing the translation (by translation invariance and equality of set sizes), so the conclusion is independent of the order of its colors. Adding e-f points gives (1). QED.

## Application to C2 x F_p

Use the parity fibers B_i,C_i,A_i,S_z, i,z in {0,1}; u_z=p-s_z. For any mixed A_i, any nonempty B_j, let z=i xor j, e=s_z-a_i-b_j+1. Under the local theorem's hypotheses every configuration of ordinary minimum degree d satisfies

    d <= e+1 + min(c_(1-j) - 1_{i=1-j}, u_(1-z)).      (3)

Indeed pick an adjacent opposite-color pair x in C_i, y in B_i with v=x-y. For every good partner w in C_j, x+w is outside S_z but y+w is inside S_z. Thus x+w belongs to (S_z+v) minus S_z; the map w -> x+w is injective. At most e+1 such partners exist, and the other parity contributes at most the ordinary cardinality cap on the right. This includes the cross-parity case j!=i, where the diagonal correction appears in the other fiber. The theorem needs no assumption that S is aperiodic or that its containing fibers are intervals. For i=j the A9 single-hull bound also gives (3); our new proof eliminates the previously weaker cross-parity estimates without a color-pattern enumeration.

The originally executed [near_fiber97.py](../sims/near_fiber97.py) used a literal hull-pair test for the cross-parity case, rather than assuming (1). Its correctness is independent of the new elementary proof: enumerate hull holes h_X,h_Y<=e and exact T, then retain only actual excess f between max(h_X,h_Y) and e, as guaranteed by the inverse theorem. For Y it suffices to enumerate its holes within H-1 of the ends, and place remaining holes arbitrarily in the middle: central sums are forced present by the representation argument above, and sums at the ends depend only on these end positions. For each adjacent X gap v compute w(v)=|(T+v) minus T|+e-f. If at least D good partners in this cross-fiber were required, every gap with w(v)<D has same-colored endpoints. Contract such gaps into blocks; the size b_i of the B-color must be an achievable subset sum of the block sizes. The code computes the exact necessary maximum D across these hull pairs and all achievable block colorings, plus the simple same-fiber bound and diagonal exclusion. This test is safe even if a hull pair admits no actual configuration, since keeping impossible pairs only weakens it. The new short [near_fiber_bound97.py](../sims/near_fiber_bound97.py) implements (3) directly and produces exactly the same retained rows for both p=47 and p=53. No inverse theorem is used outside the stated e, size and prime conditions.

## Exact ambient order 94

**Theorem.** For disjoint nonempty B,C in C_94, let A=B union C, S=A+B, and d the ordinary minimum graph degree on C (distinct vertices adjacent iff their sum is outside S). Then max |B|d/|S|=17/4. All extremizers are precisely full inverse images modulo 47 of simultaneous affine images of B'=[0,6], C'=[15,23]. In the lift b=14,c=18,s=56,d=17; the prime quotient has S'=[0,12] union [15,29], and C'+C'=[30,46] disjoint from S'. Thus the displayed configuration gives the target and is a clique.

As before, an S with nontrivial period either leaves an order-2 quotient (no positive-degree ratio) or an order-47 quotient. Saturating both sets to full period fibers preserves S and cannot decrease the ratio. The weighted quotient degree is min_x(2*|{y in C': x+y outside S'}|-1_{2x outside S'}). The exact quotient census below gives the target and its unique affine equality class. Since that class is self-inclusive clique, every partial C fiber strictly decreases the attainable degree and every partial B fiber strictly decreases b at fixed positive degree. Equality therefore requires full fibers.

For the aperiodic branch, [rows97.py](../sims/rows97.py) with target 17/4 yields 5,151 cardinality triples, 221,217 parity rows, 181,233 component rows, 82,451 packing rows, and 61,822 final rows (61,821 overlap-pass, 1 disjoint-pass). The new near-critical fiber sieve removes 45,666 of these: same-fiber e=0: 12,983; cross-basic e=0: 12,002; same-fiber e=1: 11,482; cross-basic e=1: 8,050; cross-block e=1: 1,149. The remaining 16,156 exact rows are identical under the elementary bound (3). The [v2 anchor algorithm](../sims/ambient_anchor97_v2.cpp) then covers every one of them with no further unproved pruning.

| Stage | Count |
|---|---:|
| Generated partial-cap-admissible anchor masks | 983,294,256 |
| Canonical masks | 9,082,638 |
| S0 recursion nodes | 1,608,914,982 |
| S0 leaves | 1,208,832 |
| Anchor visits across rows | 2,072,764 |
| Other-B recursion nodes | 509,309,466 |
| Complete B pairs | 20,057,735 |
| Full C recursion nodes | 14,825,435 |
| Periodic complete leaves | 2 |
| Aperiodic complete leaves | 0 |

Every row is assigned to an anchor size 6..15. The only periodic leaves are both at (b,c,s,d)=(14,18,56,17), parity row (7,7,9,9,28,28). Thus no aperiodic S attains the target.

### Exact weighted quotient

The existing [weighted generator](../sims/quotient97.py) produces 187 rows (b,c,s,T), with required degree at least T. Run the existing [dual-anchor search](../sims/quotient_dual97.cpp) on all B anchors (sizes 7..13) and C anchors of size 6..10. The five rows with C-first anchor size 11 or 12 have an additional exact reduction using [A41's ordinary order-47 theorem](ordinary-prime-47-agent41.md): the ordinary degree d satisfies T_2<=2d+1, so d>=floor(T/2). Four rows (13,11,36,12), (14,11,38,12), (14,11,39,12), (14,12,39,12) give b floor(T/2)/s>70/33 and are impossible. The only remaining large-C row is (13,11,37,13).

The new [v3 quotient anchor](../sims/quotient_dual97_v3.cpp) adds a reflection autocorrelation pruning to C-first generation. For threshold T let t=ceil(T/2), u=p-s, a=max(1,2t-u). Each C vertex has at least t self-inclusive good partners. For every occurring nonzero v=x-y, x,y in C, the good-sum sets x+C and y+C inside the same complement intersect in at least 2t-u positions. Hence r_C(v)=|C intersect (C+v)|>=a, and summing all nonzero autocorrelations gives

    |C-C| <= 1+floor(c(c-1)/a).

During generation, a partial difference set only grows, so reject if its size exceeds the maximum permitted support across all rows of that anchor. Adding n new points can increase any fixed nonzero autocorrelation by at most 2n (each new point is incident to at most two ordered pairs of that direction). Thus near a leaf with n<=2, test the smallest existing nonzero correlation plus 2n against the per-row lower bounds; reject if all rows are impossible. Final masks are tested with the exact difference support and minimum correlation. These are necessary tests for the actual C, not heuristics. The large-C row (13,11,37,13) has t=7,u=10,a=4 and support at most 28; the v3 generation visits 2,911,621 nodes and yields zero final masks. This excludes the last row without a huge unconstrained C enumeration.

The complete searched portion (183 rows) has 837,947,180 generated masks, 8,547,899 canonical masks, 5,417,599,107 generation nodes, 2,459,448,467 row prepasses, 33,691,043 row canonical passes, and 288,891,968 search nodes. Two exact witnesses, both (b',c',s',D)=(7,9,28,17): B'=[0,6], C'=[15,23] or [30,38] (reflection x->6-x). Combined with the four analytic exclusions, this proves the exact weighted quotient and the ambient theorem. All counts and row identities are checked by [check_near97.py](../sims/check_near97.py), which also recomputes every quotient witness from its bit masks, including its exact weighted degree.

## Reproduction

```sh
python rows97.py 47 17 4 ambient > rows47.txt
python near_fiber_bound97.py 47 < rows47.txt > rows47-near.txt
# Optional original literal hull test: identical rows.
python near_fiber97.py 47 < rows47.txt > rows47-near-original.txt
cmp rows47-near.txt rows47-near-original.txt
python quotient97.py 47 17 4 > q47-filter.txt
awk '$1*33*int($4/2)<70*$3' q47-filter.txt > q47-ordinary.txt
g++ -O3 -std=c++17 -DPRIME=47 ambient_anchor97_v2.cpp -o ambient_anchor47
g++ -O3 -std=c++17 quotient_dual97.cpp -o quotient_dual97
g++ -O3 -std=c++17 quotient_dual97_v3.cpp -o quotient_dual97_v3
for b in $(seq 6 15); do ./ambient_anchor47 "$b" < rows47-near.txt > "a47-full-$b.out" 2> "a47-full-$b.log"; done
for b in $(seq 7 13); do ./quotient_dual97 47 B "$b" < q47-filter.txt > "q47-B$b.out" 2> "q47-B$b.log"; done
for c in $(seq 6 10); do ./quotient_dual97 47 C "$c" < q47-filter.txt > "q47-C$c.out" 2> "q47-C$c.log"; done
./quotient_dual97_v3 47 C 11 < q47-ordinary.txt > q47-C11.out 2> q47-C11.log
python check_near97.py 47 17 4 rows47-near.txt
```

[Lean witness](../sims/Goh94Agent97.lean) checks the literal lower configuration axiom-free. The local boundary argument is analytic and uses the named inverse theorems; the exact ambient/quotient search is not fully kernel formalized. This provides a complete author-level finite proof and a reusable analytical reduction for higher primes. At p=53 the same necessary reduction leaves only 18,223 of 126,106 ambient rows; that higher-order proof is a separate task, not asserted here.
