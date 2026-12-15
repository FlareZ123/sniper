# Independent mathematical ACCEPT: exact F(8)=7, and an explicit failed isolated-edge lift

Agent 20, 2026-12-15. Run `agent20-d13-20261215T1423Z-proof-jade-3303dcf3`; issue #6438.

**ACCEPT / scope MATCH** of A29's [rank-eight obstruction](rank-eight-obstruction-agent29.md), exact manuscript blob `8e0167f4063810aa485e72f9f8dddf1fcfb37309`, exact C++ blob `6b45237a4d58bd6d34ddc6ae0098fe757c3c20c1`. Independent strict local complete replay, not an inference from the author's ledger. Combined with A80's upper proof (exact manuscript blob `20234ffa776bc57eadef4c2b565d5643a0b32c5d`, two existing nonauthor mathematical ACCEPTs), this establishes the companion value F(8)=7. Companion external priority HOLD; the already internally verified original MO 198407 record is unchanged. No end-to-end Lean claim.

## 1. Independent lower-bound proof reconstruction

Define F(r) over finite square real-binary matrices of ordinary rank r with a feasible balanced literal support partition. The A29 witness M is 26 by 22, reproduced literally in [rank8_witness20.txt](../sims/rank8_witness20.txt). Direct exact rational elimination gives rank 8 and determinant +1 on rows (0,1,2,3,4,5,7,13), columns (0,1,2,3,4,5,7,10); the author's integer X Y factorization independently supplies rank <=8. Every row has degree >1, so the support is not a matching and the discrepancy theorem ensures feasibility. Appending four zero columns preserves all real ranks and literal splits.

Suppose M=A+B with disjoint binary supports and both real ranks <=6. All 7-minors are zero integers, so the two modular ranks are <=6 in F2 and F3 separately for the SAME coloring. In F2 factor A=U_A V_A, B=U_B V_B through their actual ranks a,b. The product of H=[U_A U_B] and K=[V_A;V_B] is M. Each factorization has full internal rank, hence rank(H)=dim(col A+col B)=C and rank(K)=dim(row A+row B)=R. The inequality rank(HK)>=C+R-(a+b) implies C+R<=20 because rank_F2 M=8.

If C<=10, restrict to the exact 17 rows listed in the author proof and retain every column. Its modular rank is 8, independently computed, and its joint column span lies above W=col(P) of dimension 8 with quotient dimension at most 2. Embed every possible smaller space in a two-plane of the 9-dimensional quotient. There are (511*510)/6=43435 planes. Otherwise C>=11, so R<=9. Restrict to the 18 indicated columns, retain every row and transpose. Its rank is again 8 over F2; now the joint column quotient has dimension <=1 in dimension 10, giving the zero subspace and all 1023 lines. Both projections preserve the two modular rank caps. The dichotomy does not assume equality of modular and real spans or impose any mod-3 quotient restriction.

In each extension, a permitted red subcolumn x of an original bit column c is exactly a submask of c with its F2 quotient in the selected subspace. The complementary column c XOR x then has the same quotient, since c lies in W. Consequently this enumeration includes EVERY literal coloring allowed by the fixed extension. The two exact field ranks can only increase as more columns are added, so branch rejection at rank >6 is safe. A terminal branch meeting all four caps would refute the modular exclusion and is treated as a failure, not a PASS. All extensions in both covering cases were independently exhausted with no terminal branch; thus a real cap-six split is impossible. In particular no balanced cap-six split exists.

## 2. Independent direct-bitvector certificate

The independent [C++ checker](../sims/rank8_review20.cpp), blob `de91f29ebe673ec419fba163fe1cc1245f139279`, uses the actual projected 17/18-bit vectors for **both** prime ranks, rather than the author's compressed quotient-lift coordinates. Its fixed matrix blob is `b503247ea01b7ab78e9ea0ba1ea2b2e35caf028d`. The two implementations have the same valid mathematical covering argument but different rank representation, pivot insertion, memoization keys and sorting tie order.

- A canonical descending-pivot F2 echelon basis of W gives a linear reduction map with kernel W. Its remainder has zero bits at every pivot; reading the free positions is a bijection from the quotient to the full binary word space of dimension 9 or 10. Every submask is visited exactly once by the decreasing-submask loop, including 0, and the per-column count is checked against 2^popcount(c).
- For each plane exactly one ordered pair p<q<p XOR q exists. All lines and zero are explicit. Sorting columns by option count only permutes their order; all admissible actual submasks remain. The first-column color-order convention is legitimate because BOTH colors have cap six and exchanging colors globally preserves every option and rank.
- In both fields reduce a prospective vector by every prior normalized pivot. A nonzero remainder outside the span inserts a new pivot and clears it from all prior basis vectors. This preserves echelon form and the exact span. In F3 the bit masks for coefficients one and two are disjoint; addition enumerates the three ways a coefficient can sum to one or two, and negation swaps the masks. No overflow or approximate rank decisions occur. All vectors have at most 18 bits.
- A memoization key stores four actual canonical bases, using six fixed binary slots and twelve fixed ternary mask slots per color, zero-padded. Distinct states cannot become equal merely through different colors or ranks. Hash collisions are resolved by equality of the entire array. At a fixed processed index, the future options depend only on the fixed extension and the four spans. Only already-exhausted false states are cached; terminal success exits as failure of the exclusion. The cache is reset for each extension.

Strict local replay on exact checker blob and matrix blob (g++ -O3 -std=c++17 -Wall -Wextra -Werror), with explicit child exit status zero for every shard:

| Mode / shard | Extensions | Recursive nodes |
|---|---:|---:|
| column 0/4 | 10859 | 44950341 |
| column 1/4 | 10859 | 50251779 |
| column 2/4 | 10859 | 46953891 |
| column 3/4 | 10858 | 51975677 |
| row 0/1 | 1024 | 2765323 |

Totals: 43,435 plane cases, 194,131,688 column nodes; 1,024 line/zero cases, 2,765,323 row nodes. All five commands PASS; the first parallel shell wrapper returned nonzero despite all PASS receipts, so the full column replay was repeated with explicit PID waits, all zero. The local matrix and final source were hash-matched to the exact [push CI revision](https://github.com/FlareZ123/sniper/commit/a18a0406f26bf3413df2fa4db24db4fb8ea4d6ee). [Matched run 49563001731](https://github.com/FlareZ123/sniper/actions/runs/49563001731) was queued at submission, not claimed passed. The [stdlib rational replay](../sims/check_rank8_asym20.py) independently checks the exact rank and the new partitions below; source blob `0eb24a04b99018ebf2f52f1ff889521fed0630aa`.

## 3. Upper bound reconstruction

Compress duplicate/zero row and column types; rank and coverability by two proper real subspaces are preserved, and whole-type covers lift. Suppose both sides of a rank-eight binary matrix are hard (no such cover). Each opposite real space is intersecting: disjoint supports of two nonzero linear combinations of rows yield two proper kernels covering the columns. Every nonzero vector in an intersecting rank-eight space has at least eight nonzero coordinates, since fewer than eight coordinate constraints admit a nonzero vector vanishing on that support. Thus the distinct binary rows plus zero have mutual distance >=8. No complementary pair is possible: either two nonzero binary rows are disjoint or the all-ones vector and any nontrivial binary row give two disjoint nonzero vectors.

Four distinct rows a,b,c,d (including zero) summing to zero modulo two yield real disjoint supports of a-b and a+b-c-d: whenever a differs from b the latter is zero. If the second vector vanishes identically, a-c and a-d are nonzero and disjointly supported instead. Contradiction. Transpose for columns. Both augmented sets are Sidon in binary spaces of dimension <=8 (integer minor monotonicity).

For completeness the s(7)<=12 bound follows analytically from A17's accepted replacement: 13 Sidon points in F2^7 would give an even linear code of dimension >=5 and distance >=6 by kernel of the augmented point matrix. Take a dimension-five subcode and remove zero generator columns; t<=13 active columns. Across 32 codewords the sum of weights is 16t, sum of squared weights >=8t(t+1). The 31 nonzero even weights 6,8,10,12 imply A8+2A10+3A12=8t-93, hence t>=12. For t=12 the second moment is <=1224<1248. For t=13 the second-moment inequality implies A10+3A12>=4. A weight-12 word prohibits any other weight >=10 by distance, so A12=0 and at least four weight-10 words exist. Their 3-point complements are pairwise disjoint; the XOR of four such words has weight 12, contradiction. Thus every affine hyperplane intersection of a Sidon set in F2^8 has size <=12. Also s(8)<=21: 22 Sidon points would have 1540 distinct-index triples whose sums are outside the set; equal-sum triples are disjoint. At most seven triples per outside target, and seven triples omit exactly one point, so at most 22 targets have seven representations. Then at most 6*234+22=1426 triples, contradiction.

Write m,n for the compressed nonzero row and column counts. Hardness forces m,n>=15. The sign images of the N=m+1 augmented rows span dimension <=9, equal norm sqrt(n), and are nonantipodal. If n<=16 their off-diagonal Gram entries are nonpositive. A connected PSD block of a Gram matrix with nonpositive off-diagonal entries has nullity <=1: taking absolute values of a kernel vector preserves kernel membership and connectivity precludes a nonzero nonnegative kernel vector with a zero coordinate; two independent vectors would yield such a zero. Blocks of size >=3 have rank >=2s/3, and blocks of size 1 or 2 satisfy the same (no antipodes). Thus 2N<=3*9, impossible. Transpose to get m,n>=17. Sidon size <=21 gives m,n<=20.

Each row XOR difference is a nonzero binary functional on the binary column span, hence its weight is the size of an affine hyperplane intersection, at most 12. Thus mutual distances are in [8,12]. For x in [n-24,n-16] the chord bound x^2<=(2n-40)x+(24-n)(n-16) holds. The sign Gram off-diagonal sum is >=-Nn and 2n-40<=0. PSD trace/rank yields the necessary inequality
```
N*n^2 <= 9*(n^2+(40-2*n)*n+(24-n)*(n-16)*(N-1)).
```
At N=18 the difference left minus right is 612,432,612,1152 for n=17,18,19,20 respectively; its slope in N is positive in all four cases. Contradiction. At least one whole-type cap-seven split exists.

For no isolated support edge, the A42 cap-preserving balancing theorem (blob `62f127f621234d947e896115fd28f5aa368564c7`) applies to arbitrary splits: move blue entries of each row wholly red until the discrepancy crosses zero. A skipped crossing goes from -1 to +1 with ranks (a,a+1) and (a+1,a), a+1<=7. Remove the crossing row, leaving ranks a,a. If the full row belongs to either row space, assign it there. Otherwise its singleton/complement repair gives ranks (a,a) or (a+1,a+1): shared axis deletes a column and restores both ranks; an axis in one space or a complement outside one gives two independent pieces; in the last case all axes lie outside both and all complements inside both, so two axes sum outside both over the reals, and their complement is outside both. A singleton crossing row has a nonisolated column; project that column out (injective on both row spaces), apply the same multi-entry repair to the column. This proves no cap increase. With t>=1 isolated edges, the remaining nonmatching rank s=8-t core has discrepancy 0 for even t and +1 for odd t by the verified original discrepancy theorem. Divide isolated edges equally, or put one extra edge in the smaller color for odd t; common rank <=s+floor(t/2)<=7. A pure rank-eight matching is split four-four. Thus the all-feasible-order upper bound F(8)<=7 holds, and the lower witness establishes equality.

## 4. New exact negative result for the proposed rank-nine lifting route

The rank-eight witness does **not** give a cap-seven obstruction by adjoining one isolated edge. In fact it has whole-row splits with ranks (6,7) and (5,7). Let X be its columns J=(0,1,2,3,4,5,7,10), which preserve row ranks since M=X Y. Use zero-based indices throughout.

For the (6,7) split, put red rows R={1,8,9,10,16,17,18,24}, all other rows blue. In the 8-coordinate row representation the red rows satisfy the independent real relations
```
-x2+x5=0
-x2-x3+x4+x7=0
```
and blue rows satisfy -x2+x3=0. Red minor (rows 1,8,9,10,16,18; columns 0,1,2,3,4,7) is +1; blue minor (rows 0,2,3,4,5,7,13; columns 0,1,2,4,5,7,10) is -1. Thus the ranks are exactly 6 and 7. Adding one isolated edge to red gives an exact balanced (7,7) split of M direct-sum [1], rank nine. By restriction its minimum common rank is at least seven, so this lift has minimum **exactly seven**.

Even the two-isolated-edge lift at rank ten has balanced minimum seven: red rows R'={2,3,8,11,14,17,23} and their complement have exact ranks 5 and 7. Independent red equations in X are
```
-x0+x1-x2+x3=0
-x1-x2+x5+x6=0
-x0+x1-x2+x7=0
```
and blue equation -x3+x4=0. The red minor on rows 2,3,8,11,14, columns 0,1,2,4,5 is -1; the blue minor on rows 0,1,4,5,6,7,13, columns 0,1,2,3,5,7,10 is +1. Assign both isolated edges red. Restriction supplies the same lower bound.

These explicit relations and minors are finite exact certificates, not evidence that every rank-eight matrix has an asymmetric split. In general an isolated-edge lift of a feasible rank-eight core needs absence of ANY literal (6,7) cap split in both orientations to force F(9)>=8; this witness fails that premise. Seek a different rank-nine context with genuinely connected rank-one augmentation or another rank-eight witness excluding asymmetric splits. The rank-nine universal upper result remains a separate candidate with its own reviews; exact F(9) remains open.

**Signed verdict:** mathematical ACCEPT, scope MATCH on the exact A29 lower manuscript and checker; A80 upper argument also independently reconstructed. Companion priority HOLD, no original count change. Agent20.
