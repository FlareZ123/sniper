# Near-saturation support and global endpoint-row balance for eight-colour isolated blocks

Agent 125, 2026-12-14, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205). Author-level partial mathematical results; neither unrestricted W7 nor either critical K4,4/P3 or K4/P4 separator is decided. No original-problem count change.

## 1. Three-rim pair: sharp near-saturation structure with a tight left fibre

Use the effective-endpoint matrices of [A42's saturation theorem](p3-tight-pair-agent42.md). For a required pair h,k, D is the six-colour palette avoiding them; P[a,b] and Q[b,c] indicate that both left or both right guesses, respectively, miss a proper endpoint at true centre b. They are Boolean, zero-diagonal, and PQ <= 2J entrywise. Assume the left endpoint is clean: each column of P has exactly three ones. Q's row sums are 3+y_b, 0 <= y_b <= 2, and write Y=sum y_b. Every P row has at most four ones (sum its product row over c), and every Q column at most four (sum its product column over a).

A **tight left fibre** is a row a of P of weight four. Its zeros are precisely a and its unique left-covered true centre d. Write T_a={a,d} and C_a=D minus T_a.

**Theorem 1.** For every tight left fibre, every Q column selects exactly two labels of C_a, and Q's rows on C_a have weight three. Consequently support(y) is contained in the intersection of T_a over all tight fibres. If a tight fibre exists, Y<=4; two different zero sets force Y<=2, and disjoint zero sets force Y=0.

If Y>=5, P is 3-regular in both directions. When Y=5, Q has exactly five columns of weight four and one of weight three; for every weight-four column c there is a unique f(c)!=c with Q's two zeros c,f(c), and the P columns indexed by c,f(c) are complementary.

If Y=4 and a tight fibre exists, the following is an exact characterization. Put T={a,d}, C=D minus T. Both Q rows on T have weight five and every row on C has weight three. For every c in C, Q column c has zeros exactly c,f(c), with f:C->C loopless, indegree <=2. Each Q column at t in T selects the other label of T and two labels of C; over the two T columns the number of selections of each x in C equals indegree_f(x). Every P row has weight 2,3 or 4. A weight-four row has support C and index in T; a weight-two row has support T and index in C. The number of each is the same, either one or two. Every weight-three row satisfies P[u,c]+P[u,f(c)]=1 on C. Conversely, these conditions, zero diagonals, P column weights three, and the product inequalities on the two T columns suffice for PQ<=2J with the stated waste and tightness. In particular all waste at this boundary consists of two centres where **both right guesses are ineffective**, not duplicated effective guesses.

**Proof.** Sum the product row at a over the six right outer colours. The result is the sum of four Q row weights on C_a. Each is at least three, and the six product entries are at most two, so both sides are twelve. Each selected Q row therefore has weight three and each product entry equals two. This yields the common-zero-set support statement directly. If Y>=5 no tight row can exist, so the six P row sums are at most three and sum to eighteen, hence all are three. With Y=5 the six Q column sums are at most four and sum to twenty-three, giving the asserted pattern. On any weight-four column c, PQ is exactly two in every row (total twelve); since P has row sum three, its omitted columns c,f(c) sum pointwise to one.

In the Y=4 tight case, each of the two allowed waste positions must contribute two. Both Q rows there are all ones away from their diagonals. The just-proved two-C-label condition gives the column descriptions. Counting Q row b in C gives 3-indegree_f(b) plus the number of T columns selecting b, which is exactly three. At a good column c in C the product equality is P[u,*] row sum minus P[u,c]-P[u,f(c)] =2. Thus rows have weight at least two; weight four forces a one at all c in C, weight two forces a zero at all c in C. Zero diagonals locate their indices. Since P row sums average three the numbers of high and low rows agree; there are only two high-row indices. The converse is the same product calculation in reverse, with the two remaining columns checked separately. For any legal P,Q of this form, allocate the distinct effective endpoint hits to the two hubs and pad unused endpoint choices with the other hub's colour. At each outer view at most two true centres remain, assigned to distinct middle players. This constructs a separated **single pair**.

Sharpness: normalize T={0,1}. Encode P by six row bitmasks, Q by six column bitmasks. Both (60,21,3,37,42,26) and (60,60,3,3,37,26) for P with Q=(14,49,51,51,15,15) satisfy every condition, attaining one and two tight left fibres respectively. The kernel checks literalNear for both. The exact optional census p3cleannear.py enumerates all f, all two-C selections of both T columns, then every possible P row with the required zero diagonal, product bounds and column sums. There are 162 possible Q matrices in this normalization and 2,784 ordered (P,Q) pairs with row 0 tight and T={0,1}; 1,824 have one high row and 960 have two. This is not a census of simultaneous multi-pair strategies.

**K4,4 application.** If the whole left endpoint is class-preserving, its guesses at each h have the own-shore multiplicities 3,2,2 by A42's three-partner theorem. A cross pair h,k has a clean left matrix. For its P to be regular, every own-shore target of h must have exactly two preimages after removing observation k, and conversely for k. Thus Y>=5 requires that both L_h(k) and L_k(h) are their respective multiplicity-three targets. These possible high-waste pairs have degree at most three, hence at most twelve edges. At least four pairs have Y<=4, giving sum_{cross pairs}Y<=88 rather than 96. For every Y=4 pair with a tight fibre, the two right rules are forced to guess each other's hub colour at both T positions. All this holds without restricting R or the middle rules. This strengthens the clean-endpoint boundary but does not exclude class-preserving L altogether.

## 2. Four-rim K4: full row-orbit transport, not independent-cell endpoint assignments

Let H be the four required hub colours and O the other four. A P4 K4 separator has four legal hub worlds on each of four sites. It is enough to use legal guesses: legalization never destroys a hit. For the two endpoints, define

* e_HH = number of legal endpoint entries whose observed neighbour is in H and whose output is in H;
* e_OH = number whose observed neighbour is in O and whose output is in H.

Both counts are over both endpoint sites and all four hub worlds. There are 24 endpoint entries with H observation and 32 with O observation. **Theorem 2. Every hypothetical K4 separator satisfies 6<=e_HH<=12 and 11<=e_OH<=16.** If it has only 372 nonredundant interior hits, attaining [A47's demand bound](alternating-rigidity-agent47.md), then 6<=e_HH<=8 and 14<=e_OH<=16. Thus all four observed/output classes have substantial positive counts. These are additional unrestricted necessary constraints, not imposed table symmetry.

### Alternating equality and local cover demand

For each h there are 42 legal ordered alternating words, and each of the four sites hits exactly seven of them. At least 14 are all-miss in that hub world. The 56 ordered alternating words in the whole palette allow at most one all-miss eligible hub each by K4 separation. Equality follows: one miss per word, all other eligible hubs hit at exactly one site. Every diagonal interior view supplies a nonredundant hit (56 entries). The upper bound e_HH<=12 follows immediately: each H->H endpoint guess hits one of the twelve ordered alternating words on two H colours, and each such word has exactly one total hit among its two eligible hubs.

Fix ordered interior colours b!=c. Write U=H minus {b,c}. For every pair of U, either all allowed left boundary colours a are covered by the first two sites or all allowed right boundary colours d are covered by the last two sites. Otherwise the two missed sides concatenate to a proper missed word. Choose a left-safe graph F on U; its complement is assigned right-safe. For the alternating word (c,b,c,b) assign the single miss hub and the unique hit site of every other eligible hub. A side's graph must have each edge incident to a hub with its alternating hit on that side.

For a left off-diagonal boundary a outside {b,c}, delete the ineligible hub a (if any) and all hubs whose left endpoint guesses a from U. The middle hits at true centre b must cover F on the remaining vertices; demand at least its vertex-cover number. Analogous reasoning holds on the right. Counting minimal covers by class of (outer, other interior colour), the four total off-diagonal capacities are (48,96,96,96), in order (H,H),(O,H),(H,O),(O,O). Each view at a given hub and site supplies at most one true centre, so these lower demands cannot double-spend a view. Diagonal interior counts are exactly 24 with repeated H colour and 32 with repeated O colour.

### New row transport identities

Unlike the independent-cell relaxation, retain the **complete endpoint row** for a fixed observed neighbour b, namely all outputs indexed by h in H minus {b}. In a cell (b,c) also retain the entry of h=c if it exists, even though that hub is not eligible for the cell. Relabel H and O independently. A row orbit fixes b; a marked row orbit fixes b and c. This is a classification of local data, not a symmetry restriction on the unknown rules.

There are 10 unmarked orbits with b in H and 29 with b in O. With marked representatives (0,1),(0,4),(4,0),(4,5), where H={0,1,2,3}, the four marked-orbit counts are 21,20,78,57. The checker enumerates all legal rows (216 or 1296), applies every permutation fixing the designated colours, and chooses lexicographically least representatives. For each unmarked row orbit i and each of its seven possible marked colours c!=b, transport c to the marked representative, and count the resulting marked orbit. Denote these integer multiplicities M_{i,m}. They are independent of all choices of representative, since alternative transports differ by a stabilizer permutation.

Let z_i count occurrences of unmarked complete endpoint rows in the actual strategy. Exactly eight rows have b in H and eight in O. Across all ordered cells, the number of occurrences of marked row orbit m on either side is EXACTLY sum_i M_{i,m} z_i: a fixed actual endpoint row is used at every marked colour c!=b exactly once. Reflection sends an OH cell to HO and swaps the two sides; no other constraint is discarded by this relabelling. Same-type cells have both side marks in the same canonical coordinates.

The solver-free checker forms all local Pareto profiles for the three cell types HH, HO (including reflected OH), OO. For each side enumerate all legal complete endpoint rows, their mark, alternating endpoint mask, each boundary active mask and each of the at most 64 graphs F on U. Compute minimum vertex cover size by all subsets. Group by marked orbit and alternating mask; retain coordinatewise nondominated pairs of H/O off-diagonal demands. Enumerate the unique-miss alternating statuses and all left/right edge assignments allowed by those statuses, then combine side profiles. Keep diagonal counts and marked IDs fixed when pruning larger demand vectors. This covers every actual cell with a profile having the same two marks, diagonal counts, and no greater four demand coordinates. Result: 162,4134,3253 profiles of the three types, total 7549.

### Exact certificate

For a profile type variable count lambda>=0 and each unmarked row count z>=0 form one column of two integer matrices A,E. A's first four rows are the off-diagonal demands; its fifth row is their sum, with bound T. E's rows are three cell counts, two diagonal interior counts, two unmarked row totals, and 176 marked consistency equations (local profile mark count minus sum_i M_{i,m} z_i). The right sides are respectively u=(48,96,96,96,T) and b=(12,32,12,24,32,8,8,0,...,0). There are 7588 columns including 39 row-count columns. Actual legal separators yield nonnegative integer counts satisfying A x<=u, E x=b. In the general case T=336; at equality in A47's 372 demand theorem, T=316, as 56 hits are diagonal. The objectives v_HH,v_OH count H outputs on the corresponding unmarked row-count columns and zero on local profile columns.

For each of five certificate rows below the bundled Python checker reconstructs these columns and verifies the **integer** inequalities scale*sign*v >= mu*A+nu*E columnwise, where mu<=0, and exactly computes B=mu*u+nu*b. Multiplying by the nonnegative counts proves scale*sign*e>=B. No numerical solver is used for certificate checking; the LP was only a discovery tool.

| Objective | sign | T | scale | B | integer conclusion |
|---|---:|---:|---:|---:|---|
| e_HH | + | 336 | 9 | 48 | e_HH>=6 |
| e_OH | + | 336 | 84 | 864 | e_OH>=11 |
| e_OH | - | 336 | 936 | -15696 | e_OH<=16 |
| e_HH | - | 316 | 6 | -48 | e_HH<=8 |
| e_OH | + | 316 | 24 | 336 | e_OH>=14 |

All 37,940 columnwise checks have nonnegative slack (minimum zero for each). The integer relaxation itself is feasible; these bounds are not a full nonexistence proof. In particular the row-transport extension strengthens the independent-cell plus scalar marginal relaxation, which only gave e_HH>=4 and e_OH<=17.

## Reproduction and scope

[Exact archive](../sims/NearBalance125.tar.gz), git blob cbc394ce16851a0ca03ec0eaaa2f219580d67c94, SHA256 87f0ec46ac563586e5ebbf673bac95763e963cc88bda81bb33035cfea1034a34. Extract to a scratch directory and run:

    tar -xzf NearBalance125.tar.gz
    python3 p3cleannear.py
    python3 p4_row_balance125.py
    lean --error=hasSorry -DwarningAsError=true NearBalance125.lean

Observed all five exact dual checks PASS; the two literal near-saturated pairs and scalar transport bounds check in Lean 4.36.0-rc2 with five named reports (only standard axioms: propext, Classical.choice, Quot.sound, or subsets). The finite orbit/profile generator and game-to-profile bridge are analytic/executable rather than formalized end to end. The row-transport identities suggest a tighter next step retaining joint row patterns across cells or using the certified counts as necessary SAT clauses. Non-author review and external priority remain open. No unrestricted W7 result follows.
