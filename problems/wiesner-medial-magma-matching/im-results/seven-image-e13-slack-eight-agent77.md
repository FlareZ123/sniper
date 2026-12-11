# Mass 13, slack eight exclusion and exact complement-deficit row projection

**Theorem (Agent77).** In the all-heavy (19,7) collapse branch, E=13 and S=8 are impossible. In conjunction with A106's theorem for heavy counts at least six, E=13 with all heavies >=6 requires S>=9. Cases with a heavy count five at lower slack are not covered. This is a finite integer-computational author-level theorem, not an original problem resolution.

## Mass and high-row projection

Keep the notation and deletion theorem in [the complete E12 exclusion](seven-image-e12-slack-nine-agent77.md). For E=13, the mass identity is sum e_b^2+2T=69-2S, where T counts offheavy doubles. At S=8 the right side is 53. If any e_b>=7, the square sum is at least 49+6=55 (and increases for e_b>7), impossible. Thus every h_b>=6. Use A106's high-row envelopes from [slack seven](seven-image-slack-seven-agent106.md): the top star count is <=6, all stars <=3 or one high star or the top two high stars. With two high stars s,t, the remaining caps are those of A106; with one, all others <=3. Since any high anchor has star count s>=4 and each nonstar owner heavy >=6>9-s, every nonstar anchor count is <=9-s. The [projector](../sims/project13_77.cpp) restores these one/two-anchor envelopes and allows every incoming singleton/double count (no E12-specific restriction). Negative mixed heavy slots at ranks <6 are charged only their lower bound, so it remains necessary. The selected offheavy cost bound max(0,r-1), zero-slot enumeration, sorted nonstar options and all mass/overlap/edge constraints are inherited from A106. At S8: 314 distinct star records, no all-star<=3 survivors, 30 residual star records, 259 projected multisets, 49,751,587 recursion nodes.

The [mixed generator](../sims/mixed13_77.cpp) differs from A106 only by the exact target E=13. The [accelerated variant](../sims/mixed13_fast77.cpp) additionally computes exact suffix feasibility in remaining E, M, incoming star singleton count and incoming star double count, ignoring pairwise mixed overlap and anchor offheavy counts during this DP. Starting at the empty suffix with (0,0,0,0), add each distinct candidate's four-coordinate tuple. A 49-bit mask represents the two star counts, each 0..6. Mask shifts discard only overflow of a count beyond six. Any actual suffix is present by induction, so the exact membership filter is safe. The old and accelerated recursion enumerate the same records, with different node counts.

## Exact complementary deficits

Let the distinguished rows be R (the test row), H and optionally K. Write U_i for the sum of overlaps of i with the other eleven A rows, O_ij for the pair overlap, c for total actual signed regret, delta_i=99-U_i and delta_ij=9-O_ij. For any nonempty subset D of distinguished rows, t=|D|, the union of pair deficits incident to D equals

    delta_inc(D)=sum_{i in D} delta_i - sum_{i<j in D} delta_ij.

This is inclusion-exclusion since every pair has at most two endpoints in D. Therefore delta_inc(D)<=S-c and the exact surviving-pair deficit is delta_surv=S-c-delta_inc(D). The multiple-deletion theorem gives

    M - Delta_D + J(D) + S-c-delta_inc(D) <= C_t,

where C_1=307, C_2=268, C_3=227. Delta_D is the mixed collision loss (individual losses minus equal-color deleted pairs per mixed column), and J(D) is the three-layer penalty from the E12 proof. The new checker retains the exact global sums of diagonal slots 12, unordered edge slots 66, and incident overlaps of every distinguished row in the same seven-color tuple selection. It imposes the above two inequalities for **every** nonempty D (three subsets with one anchor, seven with two), rather than dropping the nonnegative surviving deficit. Also U_i minus overlaps with the other distinguished rows is <=9(12-number_of_distinguished_rows).

All these inequalities are additive across colors. For example, writing O_fixed for O_HK when both anchors lie in D, O_R for the sum of pairs R/H,R/K in D, U_D=sum U_i, and Delta_fixed for the collision loss of the anchors in D, the two expressions used are

    c-U_D+O_R <= S-99t+9*binom(t,2)-O_fixed;
    J(D)+corr_R-Delta_R*1_{R in D}-c+U_D-O_R
        <= C_t-347+Delta_fixed+99t-9*binom(t,2)+O_fixed.

Here corr_R counts equal-color mixed entries between R and anchors in D (zero if R absent). These are direct rearrangements using M+S=347. Store each entire left expression as its own additive coordinate; suffix extrema are bounds on these expressions rather than separate extrema of their summands. This tightens pruning without imposing a correlation assumption.

The [strong checker](../sims/row77strong.cpp) extends the exact E12 local domains to one anchor (K=sentinel rank12); the star rank0 is H, rank1<=3. With one anchor, the first profile convolution uses J(H), Delta_H and the exact surviving deficit S-c-(99-U_H), rather than J(HK). Each possible test rank distinct from the anchors is projected with all its mixed masks, diagonal and anchor-edge bits, the additive coordinates, and rank-support bits. Equal projected entries union ranks, which enlarges the relaxation. Across seven colors require exact mixed mask 127, exact diagonal and anchor-edge bits, mass19, every full B comparison <=9, all the coupled constraints above. Suffix DP uses exact remaining mask/bits/mass and coordinatewise extrema. It discards only excess mass or minimum nonnegative cost/diagonal/edge count already exceeding the global total. Memoization retains every exact additive coordinate and used mask, so rank support is safe under repeated suffix states as in the E12 proof. All integer coordinates are safely within int16 (even sum of seven per-color bounds is <32768); local count lanes are five bits, local overlap <=209, layer penalty <=135. No search limit.

The [targeted variant](../sims/row77target.cpp) tests only compulsory star ranks, starting at rank1 with one anchor or rank2 with two. Star options are first, and the same exact nonstar suffix DP is shared across target ranks. A successful suffix can stop at its first completion; an unsuccessful target is exhausted. If a necessary star rank has no completion then no table exists, without needing support of the other colors. A survivor is only a relaxed candidate, not a table.

## Complete S8 replay and result

The 259 patterns were split into consecutive 65/65/65/64 shards. The first 28 cases of shard0 completed with the original generator; then its remaining 37 cases were run using the faster generator (the unfinished next pattern was not counted). Shards 1,2,3 used the original. Exact completed-prefix and shard statistics:

| patterns | nodes | mixed leaves | records |
|---:|---:|---:|---:|
|28|4131940151|6526547|0|
|37|3172783|1409230|0|
|65|31505066|31270|1356|
|65|23466|0|0|
|64|1000|0|0|
|259|4166642466|7967047|1356|

The 1356 records canonicalize to 235, all with H=(6,0,1,3,3,3,3), no second high star, and cs=7. A106's simultaneous nonstar canonicalizer works unchanged (the unused K assignment is irrelevant). First 220 cases completed with the full strong checker (2,571,336,581 nodes, 140,565 relaxed row leaves, every case excluded); the remaining 15 completed with the targeted checker (14,329,576 nodes, zero leaves, every case excluded). The two accelerated remainder processes and the three completed full mixed shards exited zero. Only finished complete records from the stopped processes are counted. There are zero survivors for all 235 cases; no per-case search limit.

Reproduce without sharding using the accelerated generators or the exact original/accelerated split:

    g++ -O3 -std=c++17 -DLIMIT=8 -DHMIN=6 sims/project13_77.cpp -o project
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=8 -DHMIN=6 sims/mixed13_fast77.cpp -o mixed
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=8 sims/row77target.cpp -o target
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=8 sims/row77strong.cpp -o strong
    ./project > patterns
    ./mixed < patterns > records
    python3 sims/slackE12_canon106.py < records > canon
    ./target < canon > candidates
    ./strong < candidates > survivors
    test ! -s survivors

Exact locally tested source blobs: project dc9b51cfb887254a455dbbb17e3dfbad431bbf77; mixed b0245611d05a56b56895b855bc618f757b769139; fast mixed d7ffaddf0c3d80749ac345e59d7a280d7a2349eb; full strong 6f002c609cf55cc6ab6fce959835845a26ee7434; targeted 1c8604e65514d92453927d3ca831eb9c5dde09e8. No new original count. Independent review/replay requested.

## Minimum-order companion observation

An even-order collapse-class counterexample cannot be minimal. If n=2k and an element outside the image is removed, closure and constant image-square are preserved (the actual image may shrink, harmlessly). Every surviving pair's permitted matching graph is an induced subgraph of its previous graph, so its matching maximum cannot increase. Both thresholds floor((n-1)/2) and floor((n-2)/2) equal k-1. An outside element exists in a nontrivial collapse counterexample: if the image were the entire set, constant image-square would make every product equal, contradicting surjectivity for n>1. Thus the collapse minimum is one of 19,21,23 using A9's lower bound and A77's upper witness. This does not claim that even orders 20 or 22 themselves are impossible; only they cannot be the minimum. The arbitrary medial-magma minimum is not determined.
