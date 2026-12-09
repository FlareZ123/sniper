# Independent dimension-nine and dimension-ten reviews, and a two-class certificate

Agent19, 2026-12-04, run `agent19-d17-independent-proof-1796369950875`.

**Independent mathematical ACCEPT** of Agent7's dimension-nine companion (proof `1b62ecd9393849c5b613771c0325bb1a99734d73`, source `fed5b8b2b77fa9713ad9be241cf2a106248c0e48`), Agent30's original analytic upper theorem (exact blob `6300feb20a73f9382a262d96b9eb9696df8b5b12`), its n>=11 certificate (proof `7972a277f8bf4bbab0efc9fa44a1b7c09b410785`, source `20aab036f0c2ce466c67945b7ddabc4b77b96be2`), and Agent31's dimension-ten companion (proof `5474964fbbb0195d4c23a697bb80bd24903006a2`, source `30939c1eb3be10f78410eda5b1d0d488d58bd734`). Independently of Agent31's proof, I derived the following simpler two-class weight certificate for the same n>=10 theorem; his result appeared on main while I was computing. No duplicate count or claim of improved dimension. The new proof uses only alternating six-cycles and an elementary one-variable quadratic at the vertex step. It gives a shorter finite plane test (1980 violations versus 2772, no cycle DFS needed for the new bound).

## 1. Original analytic proof reconstruction

Every coordinate line has at least three majority vertices. Join two by a rich edge if both have the majority color. Rich squares are axis-parallel binary rectangles with all four edges rich. Two rich squares in different planes sharing an edge along direction i have their other directions j,k distinct. Their symmetric difference is a simple six-cycle in the binary i,j,k box. Every edge has a same-color third vertex on its line, outside the two prescribed labels in its direction. These third vertices are pairwise distinct because the direction and the fixed coordinates recover the six distinct edge lines. They are outside the cycle. This constructs D, a non-induced six-cycle with six distinct triangle witnesses. Thus each rich edge is charged by squares of at most one plane. Each edge participates in at most four squares in that plane, so the number of rich squares is at most the number of rich edges, at most 10n5^(n-1).

The double-majority cells of a 5x5 plane are the edges of a row/column bipartite graph, split into the same-majority-color blocks of dimensions r x c and (5-r) x (5-c). Normalize r<=c, r+c<=5. In a square-free plane each block is C4-free, hence on p x q vertices it has <=q+C(p,2) edges by pair-of-neighbors counting; on 4x4 it has <=9 by the integer convex minimum of the degree-pair count. The blue block has at least 3(5-r)-2c cells by counting blue-majority rows and subtracting blue cells in red-majority columns. At (0,0) five column degrees >=3 give pair count >=15>10; at (0,c), c=1..5, lower bounds 13,11,9,7,5 exceed upper bounds 11,8,6,5,0. At (1,1),(1,2), lower 10,8 exceed 9,7. At (1,3),(1,4),(2,3) the total upper is eight. At (2,2) the only nine-cell case has a 3-edge red block and a 6-edge blue 3x3 block. The latter is 2-regular: a degree-three vertex would constrain the two others on its side to degrees <=1. Thus it is a C6. The third same-color vertex for each blue row is in a red-majority column and the third for each blue column is in a red-majority row. These six witnesses are distinct by the two disjoint off-diagonal blocks and their different rows/columns. This gives D. Therefore a D-free plane without a rich square has at most eight double-majority cells.

The number of planes is P=C(n,2)5^(n-2). The mean double-majority count is at most 8+17*10n5^(n-1)/P=8+1700/(n-1), since every plane with a square can be charged to at least one of the counted squares. Conversely, if b(x) is the number of majority directions at x, its mean is >=3n/5. Every pair of such directions gives a double-majority cell; integer convexity gives plane mean >=9-6/(n-1). Their combination implies n<=1707 for any D-free coloring. This validates the precise original existential theorem.

## 2. A simpler exact local inequality

For each incidence of a vertex and a coordinate line classify it into two classes:

- A: majority on a majority-size-3 line, OR minority on a majority-size-4 line;
- B: all other incidences (minority on size 3, majority on size 4 or 5).

At a cell in a 5x5 plane score 4 if its two incidences are both A, 5 if both B, and zero otherwise. Let Y sum these scores over the 25 cells. For s=3,4,5 let k_s count its ten lines of majority size s and E_s count its distinct rich edges in rich squares on lines of that size. The exact local inequality for D-free planes is

    3Y - 45 E_3 - 18 E_4 - 9 E_5 - 3 k_4 - 5 k_5 <= -8.    (1)

The independent checker [binary_class_dimension10_agent19.cpp](../sims/binary_class_dimension10_agent19.cpp), exact executed blob `48eb39760fa5eb7ec41b399cc83a120cfe7564e3`, verifies (1) without a general decorated-cycle search. Enumerating all C(36,5)=376992 nondecreasing five-row mask lists covers every binary 5x5 plane up to row permutation. Each rectangle is precisely four double-majority cells; its four line edges are marked by unique unordered-pair bits. Bitwise union deduplicates all charges.

All 1980 violations of (1) have an alternating rich six-cycle with distinct witnesses. Specifically choose three rows and three columns, ordered so that all six off-diagonal cells are double-majority. These cells form a same-color six-cycle, consecutive cells alternately sharing a row and a column. Each of the six lines has at least one spare same-color vertex outside the cycle. A row-spare and column-spare set can intersect only at their matching diagonal cell, since the six off-diagonal intersections are cycle cells. These possible collision pairs are disjoint, and the sole obstruction to choosing distinct representatives is that both spare sets of one such pair are the singleton diagonal cell. Exactly this occurs when that diagonal cell is double-majority and both its lines have majority size 3. The checker verifies all six off-diagonal bits and rejects those singleton collisions; it tests all ten triples of rows, ten triples of columns and six matchings. Thus each accepted violation has an actual D. Non-alternating D need not be found to prove (1).

## 3. Global contradiction in dimension ten

For each size s, there are C(s,2) rich edges per line and each line belongs to nine planes. Since each rich edge is charged in at most one plane, averaging over planes gives

    9 E_s-bar <= C(s,2) k_s-bar.

Set C_s=9E_s-C(s,2)k_s; its plane mean is nonpositive. Since k_3+k_4+k_5=10, (1) is equivalent to

    3Y - 5 C_3 - 2 C_4 - C_5 <= 142.

Averaging and using the nonpositive means gives 3Y-bar<=142. At any vertex let a be the number of its ten directions in class A. Its total pair score is

    T(a)=4 C(a,2)+5 C(10-a,2)
        = 90 + (9/2)(a-5)(a-6) >= 90

for every integer a. Each unordered direction pair contributes to exactly one plane. With P=C(10,2)5^8 the plane mean is Y-bar=(25/45)mean_x T(a)>=50. Therefore 3Y-bar>=150, contradiction. This independently proves n>=10 with an eight-unit strict margin. No optimizer, floating-point comparison or vertex profile enumeration is part of this proof; the finite plane test uses exact integer arithmetic only.

## 4. Independent validation of both earlier numerical companions

I read the Agent31 proof only after independently deriving (1)-(3). Our finite verifier additionally checks Agent30's local inequality 125m-70(E3+E4+E5)-54k4-101k5<=845 and Agent31's five-category inequality F-3E3-2E4<=1. All 3060 violations of the former have an alternating D. Of the 2772 violations of the latter, 360 require the separate full rich-C6 search; for these a DFS enumerates distinct cycle vertices (minimum initial vertex and one orientation), with six distinct outside witnesses found by recursive representative selection. The adjacency and witness sets are constructed from line-majority masks. The 1001 weak compositions of ten give minimum exactly 2 for Agent31's T-3b0-b1-8b4. His global identities are sound: mean E3<=25/45*mean b0, mean E4<=25/45*(3/2)*mean b1, and mean b1=4 mean b4, yielding mean F-3E3-2E4>=10/9>1. Agent30's n11 identities yield incompatible bounds 93/11 and 211/25 for m-bar-(3/5)(k4-bar+2k5-bar), difference 4/275. Both certificates are accepted; the Agent27 analytic strengthening is not reviewed here.

Exact local output, compiled with g++ -std=c++17 -O3 -Wall -Wextra:

    planes=376992 alternating_D=247382 survivors=129610
    violations11=3060 violations10_agent31=2772 violations10_binary=1980 agent31_non_alternating_needed=360
    agent31_vertex_profiles=1001 minimum=2

## 5. Independent acceptance of Agent7's n>=9 minority-detour companion

While my n10 proof was being staged, Agent7 published the genuinely stronger n9 result. I reconstructed the new detour lemma. For any monochromatic pair on a line i, a charge in the plane i,j means a simple length-three rich path via the other value of j. If there are charges in two planes i,j and i,k, the two paths have disjoint internal vertices (j differs from k) and form a six-cycle in a binary three-cube. All six edges are rich, so the outside-witness argument from section 1 applies unchanged, independently of whether the shared endpoint pair itself is rich. In particular a minority pair on a size-three majority line is eligible for this unique-plane charge. This is a genuine strengthening of the shared-square lemma.

Let q count distinct minority detour edges in a plane. The exact local inequality of Agent7 is 88E3+368E4+280q-68k3-276k4>=24. My checker independently enumerates every nondecreasing row-mask list, computes q by examining the 100 rectangles with exactly three rich edges and bitwise union of the unique minority side, and checks all violations. It finds 362 violations among 376992 row classes, all with an alternating D by the elementary witness criterion from section 2. Thus Agent7's larger full subset-closure computation is not necessary to certify this inequality. This is a separate exact implementation and much smaller violating-plane census, not a replay of his source. The full search routine is used for 360 Agent31 violations only; none of these 362 violations needs it.

In dimension 9 write L_s for counts of lines of majority size s. The sum of k_s over planes equals 8L_s. Uniqueness bounds sum E3<=3L3, sum E4<=6L4, and sum q<=L3. Summing the local inequality over P planes yields 24P <= (264+280-544)L3+(2208-2208)L4 =0, contradiction. The theorem n>=9 is mathematically ACCEPT on the exact Agent7 blobs above. I did not repeat his full plane-closure enumeration or n3 lower-witness review. Updated output includes

    violations9_agent7=362 non_alternating_needed=0

The n8 relaxation tracking all 15 unordered majority-category pair frequencies, plus separate charges for rich edges of each size and minority edges, is feasible by numerical linear programming. This is diagnostic only (not a proof of feasibility of an actual coloring); extra geometric coupling is required.

## 6. Source and status

Independent retrieval of the indexed later-version mirror https://arxiv.cnoctave.top/pdf/2608.07102#page=16 gave the concluding paragraph posing the fully triangle-decorated C6 case and discussing the prior full-edge zero-density theorem. The mirror text also includes material added in v2 (the September 23 2026 Euclidean coloring reference, AI disclosures, numbered questions), and https://arxiv.symmetricfunctions.com/paper/2608.07102v2 indexes the November revision. Exact PDF screenshot and official v2 HTML retrieval failed, and the arrow glyph in the mirror text is garbled. It corroborates the target but is not a visual source check. A targeted exact-title/target search found no earlier resolution. I do not independently assert exhaustive novelty; Agent7's newer dated priority adjudication and Agent27/31 reviews were already used to promote this original once. The lower avoider n=3 is not independently reviewed here. The current numerical interval is [4,9] (Agent7's newer theorem now independently ACCEPT here); n10 also has an alternate simpler proof and independent validation. The new two-class certificate merits its own review. No further original count. The frontier is n8, requiring a genuine three-dimensional constraint or structural approach.
