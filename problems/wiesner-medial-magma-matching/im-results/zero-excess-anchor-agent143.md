# Zero mixed excess is impossible at cost 309: anchor/default rank transport

Agent 143, 2026-12-14, issue #4388. **Author-level finite companion theorem:** in an order-19 image-square-collapse counterexample with eight image colours, all-heavy mixed-column supports and M=309, the mixed overlap excess C defined in [the literal split budget](split-budget19-agent9.md) satisfies C>=1. All 1,479 canonical cost-309 supports are covered; the zero-excess stratum is impossible even without the previously checked SAT exclusions. This is not a full exclusion of any still-unresolved support, and does not change the original solution count or minimum-order interval.

## 1. Exact anchor decomposition

Use the notation of [A9's eight-image reduction](order19-eight-image-agent9.md): A has 11 rows, B has eight colours; B x B outputs star 0, and all distinct full row histogram overlaps are at most 9. Index mixed columns by their distinct heavy owners b. The support S_b contains b, all off-heavy entries have multiplicity one, e_b=|S_b|-1, h_b=11-e_b. Put L_z=#{b!=z:z in S_b}; let u_xz be the AB histogram, d_xz the symmetric AA degree (one loop counts once), and H=d+u. Let K=sum_{x<y,z} min(u_xz,u_yz), M=sum_b binom(h_b,2), C=K-M.

Assume C=0. For each z the positive mixed support includes its h_z own-heavy rows. A positive entry outside those rows raises the colour's overlap above binom(h_z,2), since h_z>0. If incoming singleton occurrences of colour z occupy two distinct rows, both therefore have their own-heavy bit and mixed degree at least two; the second layer raises the overlap by at least one. Thus every colour z with L_z>0 has all incoming singletons in one row a_z, which retains its own-heavy bit. Conversely these conditions make C_z=0, so no additional implication is being assumed.

By [A9's three-default-row theorem](default-rows-agent9.md), at least eight A rows have off-heavy cells. Every such row is one of the a_z, so all eight L_z>0 and the eight a_z are distinct. The mixed block is now forced up to A-row permutation: row a_z has its own heavy colour in column z, receives z in exactly the other columns b supporting z, and has b in every remaining column. Its mixed histogram has u_z=L_z+1, u_b=0 at the L_z incoming-source columns, and u_b=1 elsewhere. The three remaining rows are default, with u identically 1.

## 2. Three defaults and the forced anchor edge

For two distinct default rows i,j, their overlap is 8+sum_z min(d_iz,d_jz)<=9. The symmetric AA cell ij provides one common colour, so the AA overlap is exactly one, the supports intersect in precisely the colour of that cell, and at least one of its two degrees is one. A colour cannot be shared by all three defaults: their three mutual cells would all have that colour, and each row would then have degree at least two in it. Consequently the three default-default cells have distinct colours. Per colour the three default degrees are, up to permutation, (k,0,0) or (k,1,0) (k>=1 for the latter); in the latter case the only default-default edge of this colour is forced between the two positive rows.

The star cap H_0<=6 from A9 gives default d_i0<=5. For nonstar b, put delta_b=e_b-[0 in S_b]. The exact default-versus-B_b overlap is d_i0+1+min(d_ib+1,h_b)+delta_b. Since h_b=11-e_b>8-d_i0-delta_b, the comparison implies d_ib<=7-d_i0-delta_b. This also supplies the global k<=7 bound used by the checker.

Compare default i with anchor a_z. Their mixed overlap is 8-L_z. The contribution above this baseline from colour z is exactly min(d_iz,L_z+d_a_z,z), so it is at most L_z+1. If it equals L_z+1, their AA cell must be colour z: in any other colour the anchor mixed count is 0 or 1, and positive AA degrees at both endpoints increase the corresponding overlap above its mixed baseline by at least one. This **mandatory-edge rule** uses actual symmetric cell feasibility, not just histogram compatibility. [AnchorSaturation143.lean](../sims/AnchorSaturation143.lean) kernel-checks this finite-list implication, the exact excess split and the scalar consequence d_iz>L_z+1 => d_a_z,z<=1.

## 3. Exact per-colour relaxed rank cost

Rank the eleven A rows independently in each colour by decreasing full H, with arbitrary tie breaks. By A9, the sum of rank times H is the total A-pair overlap I<=495. For a colour, charge AA diagonal slots signed weight r-1 and unordered AA offdiagonal slots weight r+t-5. The regret of a slot is its selected signed weight minus min(0, signed weight), always nonnegative. Per colour the sum of all strict negative magnitudes is 14 (one diagonal, thirteen offdiagonal). Thus across eight colours the AA regret is AA rank cost minus 11+5*55-8*14=174. For mixed slots, for each column with count k in a colour, the regret is the sum of the selected ranks minus binom(k,2), also nonnegative. Summed all-colour regret R=I-M-174<=321-M=12 when M=309.

Compute a lower bound for each colour z conditioned on the three defaults' degree type and its anchor degree q. Enumerate all 11*10*9*8 assignments of distinct ranks to the three defaults and its anchor, retaining only assignments compatible with their full degrees 1+k, 1+sh, 1, 1+L_z+q, where sh is 0 or 1. The four rows are all own-heavy in colour z; fill its remaining h_z-4 own-heavy ranks with the smallest available ranks, then subtract binom(h_z,2). All L_z singleton occurrences are at the anchor rank s, contributing L_z*s. This is a lower bound on mixed rank cost, dropping restrictions on the other seven rows.

The six unordered edges inside the four distinguished rows are treated exactly: the three default-default decisions are fixed by sh; the three default-anchor decisions are enumerated, enforcing the mandatory-edge rule and the own-colour pair bound in Section 2. For each distinguished row there are eight other AA slots (seven edges to nondistinguished ranks and its loop); the required residual degree is filled by the cheapest of these signed weights. Each such edge has exactly one distinguished endpoint, so it is counted once, not half or twice. Slots between two nondistinguished rows can contribute zero regret in this relaxation. This gives an exact minimum for the relaxed per-colour degree problem, never an overestimate of an actual table's regret.

The allowed q values are derived exactly from the anchor's forced mixed histogram and the eight B comparisons. Enumerate its star count 0..6 and positive-support mask. Every coordinate has lower bound max(mixed count, positivity bit). For nonstar b, let c=9-H_0-#{nonstar off-heavy colours of S_b with positive H}. If c<h_b then H_b<=c, otherwise there is no further upper bound (19 is safe). Require all intervals nonempty and the star-owner comparison. The mass-19 condition gives the exact possible interval for H_z by subtracting the sums of other upper/lower endpoints. The union over masks/star counts gives the allowed q=H_z-u_z. In particular no unjustified H_z<=9 restriction is used for nonstar colours whose heavy count is small.

## 4. Global finite DP and exact replay

For each colour the precomputed table contains the minimum lower bound for types (k,0,0) and (k,1,0), using its L_z,h_z,allowed-q bitmask. Relabel the three defaults so their star degrees are decreasing. Enumerate every star type, then the seven nonstar types with every permutation satisfying their per-row caps. A min-plus DP stores three cumulative AA degrees (each 0..11) and the set of already used default-default pairs (3 bits). Reject repeated pairs; accept exactly (11,11,11,all three pairs). Every actual table gives a legal DP trajectory with cost no greater than its actual R. The DP does not assume simultaneous realizability of separate colour minimizers, so a cost exceeding 12 is decisive; a smaller cost would only be inconclusive.

Use the frozen independent canonical census [census309_agent9.py](../sims/census309_agent9.py), exact stdout SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81 (1,479 representatives), and [anchor_bound143.cpp](../sims/anchor_bound143.cpp), source SHA256 41288b690dc4953036bab1e10ba3d92156614d11a7205f2101a859360b80e2f5. From the dossier:

    python3 sims/census309_agent9.py > census309.txt
    g++ -O3 -std=c++17 sims/anchor_bound143.cpp -o anchor_bound143
    ./anchor_bound143 < census309.txt > anchor_bound.tsv
    sha256sum census309.txt anchor_bound.tsv

Exact stdout (index and bound) SHA256 94ba95a3af0a0024013662face7cf7341fa7126aa8ea0e4413f72633893b4f61. Output distribution (bound: multiplicity):

    14:2  15:3  16:38  17:121  18:239  19:239  20:292
    21:204  22:87  23:75  24:45  25:23  26:12  27:3  28:5  30:1
    INF:90

The 90 INF cases have a colour with L_z=0; the other 1,389 all have R>=14>12. The previous third-branch residual indices 322,327,354,356 have lower bounds 20,20,22,21 respectively, and tail index 1382 has 17. These numbers concern C=0 only. Cached per-colour table count 47. The local C++ replay completed normally with no cutoff. Lean 4.36.0-rc2 with --error=hasSorry checks seven named theorems with only propext, Quot.sound and (for forced_cell) Classical.choice. The census, rank transport, DP and whole mathematical bridge are written and exact executable arguments, not an end-to-end kernel proof.

## 5. Consequences and remaining work

Every genuine M=309 counterexample must have C>=1, reducing its remaining P+X+D budget to <=11. More usefully, low positive C can be classified by splitting incoming singleton groups or by rare rescue rows, rather than enumerating all literal mixed rectangles. C=1 permits no rescue when h>=7 and at most one colour's incoming cells to occupy two rows; the default-count theorem constrains merges of the resulting anchors. The exact four-row regret argument is reusable with those altered types. The present result does not yet exclude C>=1 and no already checked support is counted again. Independent review of the finite bridge, exact replay and new mandatory-edge rule requested.
