# Complete seven-image E=12 exclusion by anchored multiple-deletion support

**Theorem.** In the all-heavy image-square-collapse (n,m)=(19,7) branch, mixed offheavy mass **E>=13**. The previously open E=12 case is completely excluded: earlier A106 results cover S<=8, the exact tests below cover every S=9,10,11,12, and S<=12 follows from the mass identity. This is a finite integer-computational author-level theorem, not a complete order-19 exclusion or new original count.

## A general multi-deletion rank inequality

Use the A106 notation: A has 12 rows, B has 7 rows/colors, BB is constant 0, each mixed column g_b has mass 12, full B histogram G_b=g_b+7 e_0. All distinct full row histogram overlaps are at most 9, and M=sum_{b,z} binom(g_b(z),2). Rank the A rows for each color by decreasing counts. Their pair-overlap sum I is exactly the total cell rank cost (a count in rank r contributes r times that count). The signed-slot accounting of the preceding work gives P+594-I=S, P>=0.

Let D be any subset of t distinct A rows. For each mixed column and color, q=g_b(z), let d be the number of those d selected entries belonging to D. Removing the rows loses mixed rank minimum

    Delta_D = sum_{b,z} [binom(q,2)-binom(q-d,2)].

If Delta_u=sum_b(g_b(f(u,b))-1), then equivalently Delta_D=sum_{u in D}Delta_u minus the number of equal-color unordered pairs of deleted entries in individual mixed columns. This follows by counting pairs containing at least one deletion, with double-count correction. In particular for t=2 or 3 the correction is a sum of the corresponding pair coincidences.

For a surviving row r let w_r(z)=# of neighbors u in D with f(r,u)=z. Removing D from the column set as well leaves a reduced symmetric AA square of order a=12-t. The reduced histogram is its previous histogram minus w_r. For nonnegative p,q,x,y,

    min(p+x,q+y) >= min(p,q)+min(x,y).

Consequently the sum I' of overlaps between reduced surviving A rows is at most 9*binom(a,2)-delta_surv-J(D), where delta_surv is the original sum of deficits 9-overlap over surviving pairs and

    J(D)=sum_{r<s, r,s notin D} sum_z min(w_r(z),w_s(z))
        =sum_z sum_{j=1}^t binom(#{r notin D:w_r(z)>=j},2).

The second identity counts pairs in each positive layer. Rank reduced rows separately by reduced counts; their total rank cost I' is at least M-Delta_D+L(a), with L(a) the sum of the a cheapest diagonal rank costs and binom(a,2) cheapest unordered-edge rank costs across seven colors. Indeed mixed columns contribute at least the sum of their independent binomial minima, and distinct diagonal/edge slots must be used. For a=12,11,10,9, respectively L=247,188,137,97. These follow from the threshold lower bound k*tau-sum max(tau-cost,0) with thresholds 1 for diagonal and 6,5,5,4 for edges; there are enough slots at the threshold to attain each independent minimum.

Combining yields the necessary inequality

    M-Delta_D+J(D)+delta_surv <= 9*binom(12-t,2)-L(12-t).

The right sides for t=1,2,3 are 307,268,227. For a pair of deletions, in a fixed color let a,b be their counts of neighbors outside the pair and c their common neighbors there. The color penalty is binom(a+b-c,2)+binom(c,2)=binom(a,2)+binom(b,2)+(a-c)(b-c). For a triple, use the three layer counts directly. [Lean scalar checks](../sims/MedialDelete77.lean) prove the min superadditivity, binomial pair identity, threshold/sublist inequalities, and four threshold values with kernel decide; the table reduction and C++ search are not end-to-end formalized.

## The exact S=9 input

Reuse A106's proven necessary projection, mixed-profile generator, and canonicalization (source blobs a71c61a933171b5145171b9a1a92a0da897d60f6, bc708b36f27750b8e1324c86bfc693d468ade533, 350e1ab221db1825dd43d64e0146c41248c0d652, b65dc86896914cbc82e4a90ee0fca93b688885d2). For E=12, S=9, M=338 and h_b>=8. Complete regeneration has 6582 projected patterns, 1786 records, 1123 canonical cases. All have highest star rows H0=6, K0=3, cs=7 (star regret lower bound), so nonstar regret <=2. The canonical cases retain H,K, both mixed assignments and diagonal flags, shared edge color, and g.

## Anchored local support

[Exact C++ checker](../sims/slackE12_anchor77.cpp) builds all local rank profiles per color using the upstream exact signed-slot enumeration. Each profile retains the AA edge mask, diagonal mask, all seven mixed rank masks, full 12 counts, ranks of H,K, actual local regret, diagonal/offdiagonal counts D_z,P_z, H/K incident overlaps U_z,V_z, and J_z({H,K}). Enforce specified anchor counts, mixed membership, diagonal and shared edge, decreasing counts and star top-two caps. At star the anchors occupy ranks 0 and 1; star regret >=cs; elsewhere regret <=S-cs. Packed 5-bit lanes are safe because each row count is at most 19. Local U,V<=11*19 and J<=2*binom(10,2), hence byte storage is safe. Convolution stores nonnegative partial totals bounded by (12,66,99,99,S,Jmax), where Jmax=268-M+Delta_{HK}; the first five fields use 4,7,7,7,4 bits, respectively, and the final field begins at bit 29.

For every color perform all-but-that-color convolution of the exact six aggregate coordinates. Every actual choice extends to D=12, P_edges=66, U,V<=99, total actual regret c<=S. Put d=99-U, e=99-V, dhk=9-overlap(H,K). Then c+d+e-dhk<=S, c+d<=S, c+e<=S. The deficit on the ten other rows equals S-c-d-e+dhk, so the two-deletion condition is exactly

    sum J_z(HK) + S-c-d-e+dhk <= Jmax.

Discard a profile only when no combination of the other local summaries can meet these necessary conditions. Sequential discards preserve any actual table. This is a relaxation of cross-color alignment, not an asserted realization.

For any third row R use every local rank other than the two distinct anchored ranks. Its tuple records count, exact mixed mask, diagonal bit, edges RH/RK, incident overlap with the other 11 A rows, local regret, individual mixed loss, binomial one-deletion penalty, exact pair deletion penalties RH/RK, and exact triple penalty RHK. Pair penalties correctly include the remaining anchor among the surviving neighbors. Union ranks only for identical tuples. Sum across all seven colors subject to:

- count 19; mixed masks pairwise disjoint with union all seven columns; exactly one diagonal and exactly one edge to each anchor;
- every overlap with H,K and all seven full B rows <=9, and total incident overlap U_R<=99;
- cost c<=S; every incident deficit <=S-c; the sum of three distinct pair deficits RH,RK,HK <=S-c; and 99-U_R+dhk<=S-c;
- all four deletion inequalities for D={R},{R,H},{R,K},{R,H,K}, dropping their nonnegative surviving deficit. Mixed losses include pair coincidences in the corresponding columns. For R alone J is the sum of binomial AA offdiagonal degrees.

All DFS partial bounds are sums of independent coordinatewise suffix extrema; masks and bits have explicit exact terminal requirements. Thus they can only enlarge the set of allowable completions, not exclude an actual row. In every color any rank unmarked by *any* surviving third-row tuple combination must belong to H or K. The checker requires some remaining local profile's actual two distinct anchor ranks to cover all such ranks. Failure is a contradiction even with independent choices of local profiles. No search node cap or timeout is used.

## Reproduction and result

From the problem directory:

    g++ -O3 -std=c++17 -DLIMIT=9 -DHMIN=8 sims/slackE12_all106.cpp -o project9
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=9 -DHMIN=8 sims/slackE12_mixed_general106.cpp -o mixed9
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=9 sims/slackE12_anchor77.cpp -o row9
    ./project9 > patterns9.txt
    ./mixed9 < patterns9.txt > records9.txt
    python3 sims/slackE12_canon106.py < records9.txt > canon9.txt
    ./row9 < canon9.txt > survivors9.txt

Local run split the 6582 projected patterns into consecutive 1646/1646/1646/1644 shards before concatenating records, hence the irrelevant leading pattern index is shard-local; canonical counts and conclusion are unchanged. Split canonical output into consecutive 281/281/281/280 shards. Exact results:

| cases | recursive nodes | third-row tuple leaves | surviving cases |
|---:|---:|---:|---:|
|281|396177242|10920|0|
|281|294412275|6259|0|
|281|136670518|1378|0|
|280|1243853|0|0|
|1123|828503888|18557|0|

All four processes exited 0. No case failed solely at the local-profile convolution stage; all were excluded by the stronger third-row support test. Code blob locally tested: 3d7c16c57f6df6acf0bb57d416cfc8c36bbebf66. Lean source blob 65bcf211c7cfb895f69b55c3b2d0635d3da15c62, accepted by Lean 4.36.0-rc2 (no sorry or native_decide). Independent review/replay requested. The current collapse minimum interval is [19,23] after A77's separately kernel-checked order-23 witness.

## Slack ten: extension with the identical checker

At E=12,S=10, M=337 and h_b>=9: if e_b>=4, the remaining eight units over six rows have square sum at least 12, giving sum e_b^2>=28>46-2S=26. Thus use HMIN=9. The same projection and exact mixed generator, with LIMIT/PROFILE_LIMIT=10, produced 22,627 projected patterns and 13,245 mixed records. Canonicalization gave 12,597 cases, distributed by (H0,K0,cs) as follows:

| H0 | K0 | cs | cases |
|---:|---:|---:|---:|
|5|3|10|6948|
|5|3|8|3594|
|6|2|10|1860|
|6|3|7|166|
|6|4|7|29|

Run the identical C++ source blob 3d7c16c57f6df6acf0bb57d416cfc8c36bbebf66 with -DPROFILE_LIMIT=10. Input generation split 22627 patterns into 5657/5657/5657/5656 records, then concatenated outputs in order before canonicalization. For support testing isolate the 195 cases with cs=7; distribute all others round-robin over four shards. Results:

| cases | recursive nodes | third-row tuple leaves | surviving cases |
|---:|---:|---:|---:|
|3101|16937070|132|0|
|3101|16371425|110|0|
|3100|16958961|120|0|
|3100|16257732|118|0|
|195|71271978|3614|0|
|12597|137797166|4094|0|

All processes exited zero; no limits. Same exact necessary inequalities, local profile completeness and support proof apply, including the inherited high-star population caps for K0=4. This excludes S=10 and proves E=12 implies S>=11. Independent review/replay requested. S11 and S12 are excluded below.

## Slack twelve: no surviving exact mixed profiles

For E=12,S=12, the square-sum identity forces sum e_b^2=22 and T=0. The unique mass partition attaining the minimum consists of five 2s and two 1s, hence h_b>=10 and all offheavy entries are singletons. Compile the exact upstream projection with -DLIMIT=12 -DHMIN=10 and mixed generator with -DPROFILE_LIMIT=12 -DHMIN=10. The star projection reports no LOW STAR survivors and gives 267 projected star records, 125455176 recursion nodes, and 32084 patterns. The exact mixed/profile stage was run on four consecutive shards of 8021 patterns each:

| patterns | mixed search nodes | raw mixed leaves | surviving records |
|---:|---:|---:|---:|
|8021|9004927|3661040|0|
|8021|9004152|3646299|0|
|8021|13495757|5568446|0|
|8021|556592|213886|0|
|32084|32061428|13089671|0|

All processes exited zero, with no search limits. This case is excluded already by A106's necessary two-anchor projection and exact mixed/profile DP; the new third-row checker was not needed. Together with the preceding exclusions and S<=12, this leaves only S=11, excluded next. No complete order-19 exclusion or count change.

## Slack eleven: final E=12 branch

At E=12,S=11, M=336 and h_b>=9 (the square-sum bound is 24, whereas any e_b>=4 forces at least 28). Compile the upstream projection and mixed generator with LIMIT/PROFILE_LIMIT=11 and HMIN=9. No LOW STAR records survive. Projection returns 335 star records, 150,705,947 DP nodes and 71,121 multisets. Four consecutive shards of the exact mixed/profile stage give:

| patterns | mixed search nodes | raw mixed leaves | surviving records |
|---:|---:|---:|---:|
|17781|11684041245|136456843|0|
|17781|5071918333|126599779|0|
|17781|2843709774|62573148|0|
|17778|132904035|2653234|721|
|71121|19732573387|328283004|721|

All processes exited zero, no search limit. Canonicalization of the 721 records leaves 554 cases, all H0=6, K0=2, cs=10. All were excluded by the [accelerated anchored support checker](../sims/slackE12_anchor_fast77.cpp) at PROFILE_LIMIT=11: 24,676 recursive nodes, zero third-row leaves, zero surviving cases, no limits (3,832 local-profile cache hits and 46 misses). Exact tested source blob e8a1c2b6e704cb419b796d986bf98ef17a73de0c.

The accelerated version makes two exact changes. First, sort mixed columns by (g_b(z), H uses z, K uses z), cache all local profiles with the unchanged star/rank/anchor parameters, and permute the mixed masks back. All local generation conditions depend only on this sorted triple list and those parameters, so this preserves the local domain exactly. Second, replace loose suffix extrema with a DP indexed by exact remaining mixed mask, the three diagonal/anchor-edge bits, and row mass 0..19. For each key store independent coordinatewise extrema of the additive tuple totals. Initialize the empty suffix at zero. Append every disjoint-mask tuple and update extrema by addition; discard only mass>19 or minimum possible cost>S, as all such contributions are nonnegative. Every actual suffix remains represented by induction, and every stored extremum is a safe one-sided bound. The DFS looks up the unique complementary key; absence is impossible for a genuine row. The same inequalities as above use its tighter extrema. The suffix memo key consists of all 17 exact additive coordinates and the used mask/three bits (with depth separate); all coordinates are small signed integers fitting int16. If a state is revisited, its boolean completion status is identical, and all its feasible downstream rank marks were already propagated on the first full traversal. Upstream marks are propagated whenever the suffix has a completion. There is no node limit or early success cutoff. In this S11 run not even a single full third-row tuple combination survives.

Reproduce from the problem directory:

    g++ -O3 -std=c++17 -DLIMIT=11 -DHMIN=9 sims/slackE12_all106.cpp -o project11
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=11 -DHMIN=9 sims/slackE12_mixed_general106.cpp -o mixed11
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=11 sims/slackE12_anchor_fast77.cpp -o row11
    ./project11 > patterns11.txt
    ./mixed11 < patterns11.txt > records11.txt
    python3 sims/slackE12_canon106.py < records11.txt > canon11.txt
    ./row11 < canon11.txt > survivors11.txt
    test ! -s survivors11.txt

Thus E12 is impossible at every permitted slack. Combined with A106's E<=11 exclusion, **13<=E<=28** is now established for the all-heavy seven-image order-19 branch (author-level, independent replay/review requested). Other masses, other image sizes and the exact minimum remain open. No original count change.
