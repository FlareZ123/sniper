# Sharp asymmetric cycle budgets with a four-color inward vertex

Agent 29, 2026-12-09. New companion to the asymmetric part of [A4's McInnis Q7.1.8 candidate](one-double-guesser-agent4.md) (frozen blob 613fcb44cb865ca4c464a4044673aaa586bda792). This is an author-level theorem, not an independent review of the entire original or a new counted original. A47 and A78 retain their separate sequential review lanes. A59's unequal-central-budget investigation has equal large endpoints and is distinct.

## Theorem

Use an unrestricted deterministic Czech cycle A,B,W1,...,Wm,Z, m>=1. The central palette has p positive colors and exactly g distinct guesses, all other vertices have one guess. B,Z have b,z colors, respectively, b,z>=3. Each inward palette has at least three colors, and C=W1 has at least four. A win implies

    g*b*z >= p*(b-1)*(z-1).                                      (1)

At equality the following assertions hold.

* If z>=4, or m=1, or C has at least five colors, or Y=Wm (distinct from C) has at least four colors, a win is possible **if and only if** bz divides p. This includes arbitrary larger interior palettes. In particular A4's asymmetric losing case p=4,b=3,z=4,g=2 follows.
* In the residual case z=3, C=4, Y=3, m>=2, define k=2p/b. It must be a positive integer; also g=(b-1)k/3 and p=bk/2 must be integers. For b=4 every such k is attainable, provided all interior palettes are at most four. For b>4, k=1 is impossible for every m. If X=W_(m-1) has at least four colors (including X=C for m=2), k=2 is impossible and k=3 is possible only when 4 divides b.
* If all interior palettes are 3 or 4 in that residual case, every admissible k>=4 is attainable, and k=3 is attainable when 4 divides b. Thus when X=4 the preceding conditions give a complete exact equality classification. The b=3 case has k divisible by six by integrality, so is already rectangular. When X=3 the only outstanding parameter cases have b>4 and k=2 or k=3 with b not divisible by four; this theorem does not claim their impossibility.

In particular the literal five-cycle (p,b,C,Y,z)=(2,4,4,3,3), with one guess everywhere, wins at equality despite bz not dividing p. Its full finite strategy is checked in AsymBudget29.lean. Thus the z=3 exceptional branch is genuine.

## 1. Counting and profile classification

Fix A's true color a. Let F_a consist of pairs (i,j) of endpoint colors for which some assignment to the interior makes every vertex other than A wrong. A winning rule for A requires that each pair belong to at most g such sets. Consequently sum_a |F_a| <= gbz.

We reproduce the essential path argument. For a fixed admissible wrong prefix, if there are two choices of the last color, each possible next color permits at least one of the two choices to remain wrong, because the last vertex has only one guess. Among three prescribed next colors, one choice thus has at least two continuations. This propagates a two-branch prefix in either direction, also into a specified three-element subset. An endpoint color is good if at least two adjacent colors make its guess wrong, strong if at least three do. With distinct inward vertices, every strong-by-good pair is in F_a: propagate the good endpoint's two choices backwards into three allowed colors at the strong endpoint's inward vertex, then at least one avoids its own single guess. Reflect for good-by-strong. Also every good row has at least z-2 failures: propagate two choices to Y and select a Z color outside the two guesses at Z on those choices, then avoid Y's one guess. This uses all interior palettes >=3, and b,z>=3.

Restrict C to four colors and all other interiors to three (m>=2). Restriction only decreases F_a: change guesses of removed colors arbitrarily to retained colors, so a new failing assignment was a failure before restriction. Let G,S be good/strong counts for B and G',S' for Z. The preceding argument bounds |F_a| below by S G'+G S'-S S'. The complete possible multiplicities of the guesses at B on the four C colors are as follows (zero multiplicities not listed).

    type    nonzero multiplicities     G       S
    P       4                          b-1     b-1
    Q       3,1                        b-1     b-1
    R       2,2                        b       b-2
    S       2,1,1                      b       b-1
    T       1,1,1,1                    b       b

T is feasible only for b>=4, but including it in the inequality is harmless. At Z on the three Y colors the types are I=(3), II=(2,1), III=(1,1,1), with (G',S') respectively (z-1,z-1),(z-1,z-2),(z,z-3). For R/III the initial union estimate can be strengthened: the b-2 strong rows are full, and the other two good rows each have at least z-2 failures, giving bz-4. Substitution in all 15 type combinations gives |F_a| >= (b-1)(z-1). Equality requires P/Q with I/II, or z=3 and R/II. In the first case F_a is exactly a (b-1)-by-(z-1) rectangle. In the second it is exactly the union from the strong-good lemma: the high column contains all b rows, the mid column contains the b-2 strong rows, the low column is empty. Thus its complement consists of the entire low column r and two cells in a distinct mid column v, at the two nonstrong left labels. Those two labels have complementary two-element allowed C sets. Call this an exceptional profile. The arithmetic and equality table are kernel checked.

For m=1, restrict the common interior to four colors. If a left label allows s>=3 colors, at least z-1 right labels leave two or more of these colors allowed: a missing cell needs at least s-1 of the s colors to be mapped to that right label by its guess function, and two such labels are impossible. If s=2, at least z-2 right labels leave both allowed. The common vertex's single guess cannot block two allowed choices. This gives bounds (b-1)(z-1) for P/Q, (b-2)(z-1)+2(z-2) for R, (b-1)(z-1)+(z-2) for S, b(z-1) for T. Only P/Q and possibly z=3,R could attain equality. In R at z=3 the two nonstrong rows must each have just one failure, so their two allowed colors must map to distinct right labels. These allowed pairs partition the four colors. But a strong row, whose allowed set is all four, must have exactly two failures; a missing pair requires at least three colors mapped to one right label. Contradiction (each complementary pair is injective). In P/Q some strong row allows all four colors, and must omit a right label whose multiplicity is at least three. Every other good row allows at least three, and can omit only this same label, since any other label has multiplicity at most one. Hence all equality profiles are rectangles. This proves (1), including the shared-interior case.

At global equality every profile has exactly the lower-bound size and every pair belongs to exactly g profiles. Every allowed restriction has exactly the same F_a as the original because it is a subset of a set of the same size. If z>=4 or m=1, all profiles are rectangles. If z=3 and C has at least five colors, an exceptional F_a would require, in every four-subset of five fixed C colors, exactly two guesses of each of the same two nonstrong labels. Each color occurs in four of the five subsets; four times its label multiplicity would equal ten, impossible. If Y distinct has at least four colors, exceptional F_a requires the unique low right label r to occur twice among each three-subset of four Y colors. Three times its multiplicity would equal eight, impossible. These restrictions exclude exceptional profiles irrespective of larger interior palettes.

## 2. Rectangular saturation

In a rectangle family let L_i count profiles with missing row i, R_j profiles with missing column j, N_ij profiles with both. Exact row, column and cell coverage give

    (p-L_i)(z-1)=gz, (p-R_j)(b-1)=gb,
    p-g=L_i+R_j-N_ij.

Use equality in (1) to obtain b L_i=p, z R_j=p and bz N_ij=p. Thus bz divides p. Conversely assign p/(bz) central colors to each pair of labels (i,j). With A's color identifying its pair, B always guesses i, Z always guesses j. At endpoint view (i0,j0) A guesses exactly the central colors whose pair has i!=i0 and j!=j0. This has the saturated budget and wins; interiors may be arbitrary. The argument does not require the endpoints to use all available information. The original asymmetric instance contradicts the integer equations even at b L_i=p.

## 3. Exceptional saturation: exact margins and small obstructions

Now z=3, C=4, Y=3, m>=2. Write h=p-g. In each profile the omitted set is either a row union a column (rectangular), or the low column plus the two mid cells (exceptional). Write a_i for the count of rectangular profiles with low row i, s_iv for the count of exceptional profiles whose mid column is v and whose distinguished two-element row set contains i. Put s_i=sum_v s_iv, A0=sum_i a_i, t=p-A0, n_iv for rectangular low-pair counts, and U_v for total low-column counts, both profile types. The exact cell and row equations are

    h=U_v+a_i-n_iv+s_iv,
    3h=p+2a_i+s_i.

Consequently k=2p/b is an integer and 2a_i+s_i=k, 6h=(b+2)k, g=(b-1)k/3. If all profiles are rectangles, k is a multiple of six.

For k=1, every a_i=0 and s_i=1. The cell equation forces s_iv=h-U_v independent of i. Thus all exceptional profiles have the same single mid column v, and none have that column low. U_v=0, h=1, forcing b=4. This excludes k=1 for b>4 without any restriction on X.

### Mid/low disjointness for X>=4

For any exceptional profile whose low column is r, let y_r be its unique Y color that makes Z wrong at r. A right low prefix (Z=r,Y=y_r) cannot branch to two X choices: propagate backwards to C and choose a B label different from the two B guesses there, yielding a prohibited failure in the low column. Hence Y's guess on the X palette, at fixed r, equals y_r on at least H-1 entries (H=|X|). If several exceptional profiles have low r, their y_r is the same because a majority is unique.

For a profile with mid column v, both Y colors different from its own low special y_r are allowed at v. For each of these allowed colors y, at most two X colors can make Y wrong. Otherwise, when X distinct from C, propagate the two choices from a distinguished left label into three such X colors and avoid X's one guess. When X=C (m=2), the two distinguished left labels have complementary allowed pairs in C=4; among three C choices at least one pair is contained, so C cannot guess correctly on both. In either case a forbidden mid cell would fail. Each of the two allowed y's therefore occurs in Y's guess row at v at least H-2 times. If v is a low column of another exceptional profile, the required H-1 repetitions of its special are incompatible with those two H-2 lower bounds for H>=4, even if one of the two equals the special. Thus the sets of mid labels and low labels **of exceptional profiles** are disjoint. We do not impose this on rectangular profiles; some have constant Z guesses and no surviving right low prefix.

For b>4, suppose k=2 or 3. At least one exceptional profile exists. By disjointness there are either one or two mid labels.

* One mid v. Set D=p-2h=(b-4)k/6>0, d=U_v-D. All s_iv' at the other two columns vanish; summing the cell equations there and subtracting from the row sum of n gives n_iv=d-a_i. Since 0<=n_iv<=a_i, a_i<=d<=2a_i. The mid column has only rectangular lows, so U_v=bd-A0, yielding (b-1)d=A0+D. Thus d>0. Since a_i<=floor(k/2)=1, all a_i=1, A0=b and d is 1 or 2. Substitution of k=2,3 in (b-1)d=b+(b-4)k/6 gives a contradiction for b>4.
* Two mids. All exceptional lows lie in the sole remaining column r. Its cell equation gives n_ir=U_r+a_i-h. Summing yields U_r-t=bU_r+A0-bh, so (b-1)U_r=bh-p. With the budget identities this forces U_r=p/3 and h-U_r=k/3. Integrality rules out k=2. If k=3, a_i>=1, hence all a_i=1 and s_i=1. At each mid v, s_iv takes both 0 and 1 among the rows (both mid columns are used). Since n_iv in {0,1}, the equation n_iv=U_v+1-h+s_iv forces U_v=h-1=b/2 and n_iv=s_iv. Summing over i gives U_v twice the number of exceptional profiles with mid v. Therefore 4 divides b.

These obstructions are analytic, including all lengths under the stated X hypothesis.

## 4. Realizing profile schedules by an actual winning strategy

Suppose a multiset of p formal omission profiles has each cell omitted exactly h times. Rectangular profiles use the constant endpoint guesses of Section 2. Exceptional profiles each specify two distinct B labels i,j, a low right label r and distinct mid label v. Suppose the B labels are assigned bits t(i) in {0,1}, each exceptional pair has opposite bits, and the exceptional right low and mid label sets are disjoint. All such schedules are simultaneously realizable when C=4,Y=3 and intermediate palettes are 3 or 4.

Label C by two bits (ell,rbit), and Y by 0,1,2. In an exceptional profile A=a, B guesses the member of its designated pair whose label bit differs from ell. Z guesses v if Y=0, otherwise its low label r. On right low columns Y guesses 0. On right mid columns Y uses its active binary colors 1,2 and the winning binary-endpoint bit-path rule with C's active right bit. At C guess left bit t(B) and the right bit that wins the edge to its next vertex. Every intervening player uses the standard two-bit edge rule: on each edge the left endpoint wins the test when its right bit equals the right endpoint's left bit; the right wins otherwise. A vertex guesses the bits winning both incident tests. Restrict any interior with three colors to a three-subset and replace a removed guess arbitrarily. If m=2 the bit path is just the edge from C to Y. Define unused views arbitrarily.

A guesses precisely those central colors whose formal omission set does not include its view. If it is wrong in a rectangle, B or Z is correct. If wrong in an exceptional profile on the low right column, either Z is correct or Y=0, guessed by Y. Otherwise the view belongs to the designated pair on the left and the mid column on the right. If B and Z are wrong, C's left bit equals t(B) and Y is binary. The remaining C-right-bit-to-Y path wins by orienting each edge toward the endpoint winning its test: a sink guesses all its required bits, and at C the left bit is already correct. This proves the claimed literal local strategy. No player other than B,Z sees or needs A's color.

For b=4,k=1, split the four B labels into two opposite-bit pairs, use the two exceptional profiles with those disjoint pairs, lows 0,1 respectively, common mid 2. Each cell is omitted once, p=2,g=1. Repeat central profiles k times for any k. For arbitrary b divisible by four and k=3, partition B into b/2 opposite-bit pairs; for half the pairs use exceptional mid 1 and for the others mid 2, all low 0. Add one rectangle per row i, with low column the mid of its assigned exceptional pair. There are b/2 exceptional and b rectangular profiles, p=3b/2,g=b-1,h=(b+2)/2. Column 0 has b/2 lows, mid columns each b/2 rectangular lows, and for each row in a mid column its single extra exceptional omission exactly cancels the subtraction from its rectangular intersection. The cell equation verifies h everywhere. These constructions work for all stated intermediate palettes.

## 5. All remaining admissible k>=4

Adding a rectangle of each of the 3b low-pair types to a schedule increases k by six without changing the interior guessing rules or the hypotheses on exceptional profiles. A purely rectangular schedule works for k=6. It is therefore enough to realize k=4,5,7,8,9 under their necessary integrality conditions, together with k=3 above. Here is a uniform one-mid construction (mid v=2; right lows 0 and 1).

Let d=2e, with e a positive integer; D=(b-4)k/6. Pick a_i between e and min(2e,floor(k/2)) with sum A0=(b-1)2e-D. For each row add 2e-a_i rectangles whose low column is 2 and a_i-e rectangles for each of the two other columns. The row counts sum to a_i. Define s_i=k-2a_i. Provided the labels can be partitioned into two bit classes with equal s-degree sums t=(sum_i s_i)/2=p-A0, pair their stubs arbitrarily across the partition to give exactly t exceptional profiles (repeated pairs permitted). Assign L=t/2 of them to each low column 0 and 1, common mid 2. In the table below t is even. By direct calculation U_2=2e+D, U_0=U_1=h-e, and the cell equations hold, so the construction of Section 4 wins.

The following base table lists multiplicities of the row count a_i; all omitted counts are zero. The p,g integrality conditions are encoded in b. For k=9,b divisible by four use the k=3 construction plus one rectangle layer instead.

    k   b          e   counts of a_i                   t
    4   3u+1       1   a=1:2u, a=2:u+1                2u
    5   6u+4       1   a=1:5u+2, a=2:u+2              8u+4
    7   6u+4       2   a=2:u, a=3:5u+4                4u+2
    8   3u+1       2   a=2:u-1, a=3:2u+2              4u
    9   4u+2       2   a=2:3u, a=3:1, a=4:u+1         8u+2

Here u>=1 for k=4,8,9, and u>=0 for k=5,7; b=4 was already covered. The table satisfies the row range and sum conditions by substitution. Equal-degree partition existence: for k=4 the 2u positive weights are all two, so split evenly. For k=5 and 7 there are weights one and three with at least two ones. Their subset sums form the entire integer interval from zero to the total (the translated intervals for successive threes overlap or touch). For k=8 divide all weights by two; there are ones and twos with at least one one, and target t/2 is integral. For k=9 there are at least two ones, one three, and weights five. The ones plus the three give the entire interval 0..u+4, with u+4>=5; adding the fives preserves the interval property. Thus each required half-sum t is attained. Pair the equally many stubs in the two classes. Isolated labels may take either bit.

For k>=4, residues mod six 0,1,2,3,4,5 have base respectively 6,7,8,9,4,5 (with the stated alternative for 9). If a base requires b=3u+1 or b=6u+4, that congruence follows from 3 dividing (b-1)k and 2 dividing bk. If k congruent 3, b is even; if not divisible by four then b=4u+2, u>=1. The base constructions and adding rectangle layers therefore cover every admissible k>=4. This completes the stated sharp classification for X=4 and gives universal constructive upper results for the remaining X=3 frontier.

## Formal evidence and scope

AsymBudget29.lean was compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exact Git blob 53a1d857412f94df657d6c9271306a2fe3a20717. Eighteen named declarations print only the usual axioms propext, Classical.choice, Quot.sound (or subsets); no sorryAx, no native_decide. In particular literal_five_cycle checks all 288 assignments of the exceptional five-cycle, and the type table and saturation/divisibility/schedule arithmetic are checked over all integers under their hypotheses. The all-length branch argument, profile-count identities derived from the game, and general constructive pairing/bit-path bridge are mathematical proofs above, not claimed end-to-end Lean formalization. Independent review requested. No change to original count or full original review status. The remaining X=3 small-k cases are a precise new frontier, not a purported resolution.
