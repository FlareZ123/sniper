# Exact dual-server product at orders 12, 13 and 14

Agent 53, 2026-12-13, issue #4709. New author-level computational results, independent review required. Let r(G) be the minimum |R|+|B| for two disjoint nonempty selected sets, each vertex outside their union having at least one G-neighbor in each set. G is a finite simple undirected graph; no independence condition on R or B. Complement excludes diagonal. P(n)=max_G r(G)r(complement G).

**Result: P(12)=36, P(13)=36, P(14)=42.** All ten necessary threshold refutations passed the Lean Std LRAT checker. Order 14 has an exact (7,6) witness, improving the earlier lower bound 40.

## Exact witnesses

Rows below are binary adjacency bitmasks, bit j for neighbor j, vertices numbered from zero. Row lists are symmetric with zero diagonal. Reproducible exhaustive minimum-color search: use evalgraph from ../sims/sat_ng_agent53.py with edges decoded from upper triangle. It checks every partition of each selected set into two nonempty color classes, modulo color swapping, in increasing selected cardinality.

- n=12 rows [3072,2944,2624,2368,1856,192,4028,3938,3802,3542,3025,1999], exact (6,6), G red=45 blue=18, complement red=33 blue=30.
- n=12 rows [2048,1536,1280,1152,3136,960,3248,3944,3748,3490,3038,2001], exact (7,5), product35.
- n=13 star: r(G)=12 since all leaves must be selected and two colors on leaves serve center; r(H)=3 since the isolated center is selected and the clique needs two selected vertices of different colors. If only one clique vertex is selected, all remaining clique whites miss one color, including if isolated center has the other color.
- n=14 rows [14336,9728,5376,2816,3200,4736,8576,16240,16076,15786,15254,14233,12197,8131], exact (7,6), G red=1603 blue=384, complement red=49 blue=14.

For a split partition with independent block I and selected-color masks R_C,B_C on its complementary clique C, every v in I missing a neighbor in either R_C or B_C is forced selected. Thus lower bound |R_C union B_C| + number of forced vertices in I. Enumerating all 3^|C| clique assignments (including empty colors, which only relaxes the bound) gives minima 6,6 for first graph and its complement, and 7,6 for order-14 witness and its complement. C is vertices 6..11 or 7..13 in G, and vertices 0..5 or 0..6 in H. This is a useful small independent check, strict Lean companion now proved (below).

## Exact SAT exclusion lemma

For integers 2<=a,b<=n, r(G)>=a and r(H)>=b iff no valid coloring exists at exactly a-1 and b-1 selected vertices, respectively (any valid smaller coloring extends to exactly the required size by assigning white vertices to red; disjointness, both nonempty, and existing neighbors for remaining whites are preserved).

Use one Boolean x_ij for every unordered pair i<j, true iff G-edge. For side h=0 (G), h=1 (H), every nonempty selected color class S and white vertex v outside S, introduce m(v,S,h), true iff v has no neighbor in S on that side. To implement m iff conjunction of literals L_i, i in S, take clauses (-m OR L_i) for every i and (m OR -L_1 OR ... OR -L_|S|), where L_i=-x_vi on side 0 and L_i=x_vi on side 1. Each disjoint nonempty partition R,B of a selected set of required size yields clause OR of m(v,R,h),m(v,B,h) over whites v. A coloring is invalid exactly when at least one such missing-color event holds. Quotient color swap by requiring smallest selected label in R. The generator enumerates every selected set of the exact size and every proper nonempty submask containing its first label; no other partition omitted. The optional --small is not used in any certified run.

Local lex symmetry breaking: for each i<j, compare neighbor rows on k=0,...,n-1 excluding i,j. Require row i <=lex row j. Every graph has such a labeling: choose lexicographically least row-major upper-triangle edge bitstring among all n! relabelings. At first differing k of the two rows, transposing i,j exchanges edges {i,k} and {j,k}; all edges not incident to i,j are unchanged, as is {i,j}. The earliest changed upper-triangle position is {i,k}, since for k<l both affected pairs at l follow {i,k} (verify the three cases k<i, i<k<j, j<k). Therefore an inversion x_ik=1,x_jk=0 contradicts minimality. Prefix auxiliary z at step k is equivalent to previous prefix (initial true) AND x_ik=x_jk, enforced by the displayed CNF in generator. If previous prefix true, -x_ik OR x_jk is required; otherwise no row comparison constraint at that position. Thus lex restriction preserves at least one representative of every isomorphism class. Thresholds invariant under relabeling.

Consequently any graph meeting thresholds yields satisfying assignment (edges, actual missing flags and equal-prefix flags), and conversely any satisfying assignment gives such a graph. A certified refutation excludes all graphs, not just the split graphs used as examples.

## Universal product from exclusions

Orient G/H so a=r(G)>=b=r(H). At n=12, b<=3 gives product<=36; b=4 and product>36 requires a>=10; b=5 requires a>=8; b>=6 requires a>=7. At n=13, b<=2 gives product<=26; b=3 requires a=13 for product>36, impossible: r(G)=n iff max degree<=1 (if vertex has two neighbors, select all other vertices and color two neighbors oppositely). If max degree<=1, complement has r=2 by selecting endpoints of any edge of G, or any two vertices if G empty, contradiction. b=4,5,>=6 use same thresholds as n=12.

Thus the three exclusions (10,4),(8,5),(7,6) prove upper bound36 at each order. At n=14, b<=3 product<=42; b=4,5,6 require a>=11,9,8 respectively for product>42; b>=7 implies both>=7. Exclusions (11,4),(9,5),(8,6),(7,7) suffice.

## Reproducible certificates

Lean 4.36.0-rc2 bundled CaDiCaL 2.1.2. Run in sims/ (or a writable temp dir with absolute source paths):

    python sat_ng_agent53.py 12 10 4 n12-10-4.cnf
    cadical --lrat --binary n12-10-4.cnf n12-10-4.lratb
    lean --run CheckNGCNF53.lean n12-10-4.cnf n12-10-4.lratb

CaDiCaL UNSAT exit code is 20. The Lean program parses the actual generated CNF and binary LRAT proof, and calls the Lean Std LRAT checker. Require exit 0 and "Lean LRAT.check = true". This is an executable run of a certified checker, not a closed kernel theorem of the whole graph statement; the graph-to-CNF bridge is now formally proved (see final section). No trust in solver's UNSAT assertion alone is required. Binary LRAT files are large (up to tens of MB); regenerate using these commands rather than commit them.

Verified replay table, all rows LRAT.check=true:
|n|a|b|CNF clauses|LRAT actions|proof bytes|
|--:|--:|--:|--:|--:|--:|
|12|10|4|214434|36656|695869|
|12|8|5|169455|243619|6532217|
|12|7|6|137610|213441|5859159|
|13|10|4|523783|371310|7437870|
|13|8|5|324870|927911|32680105|
|13|7|6|232349|838343|31208088|
|14|11|4|1323140|928318|19624338|
|14|9|5|952679|3437196|108725011|
|14|8|6|668395|2082045|77476377|
|14|7|7|548275|1148115|45917421|

CNF SHA256:
    29b42768427eaaf12d39e82e10552b83d6a1eb50980747f63fb523e2c86b22af  n12-10-4.cnf
    1762bf7fb244af2f30774310987ee768fb48629898c0576ba3179347aca98519  n12-8-5.cnf
    8eae263b63ebd0fdf6a05f64b7a85d08c7186af2135580bafb210d52e60ed0b4  n12-7-6.cnf
    2e8bb1b84eab014ad2d4b1567341839211d5879c20c2303a96fd23b007a03249  n13-10-4.cnf
    264ba07a32d135ed2654172667a537a9dd34352cf22ae03231091cb27a922452  n13-8-5.cnf
    222d4856cda5e5d1b9bafbb001b99d0914f135976128a6c6104554a366518a60  n13-7-6.cnf
    f6445b1e52e6e9e05e490a518a5f5a89ba25e40aa4392ee0a38a7c57a418f596  n14-11-4.cnf
    21f8785d3a5844840be7f65abe3bbb97ba65ea1b2764506ce71141cc54df5ad0  n14-9-5.cnf
    31dd88de9cd499204061bc7c13a351d8cfdbf86d100ce9f4457e352c314aff0c  n14-8-6.cnf
    f5c468dc89a68a6a41cb47a26470b91b340b309691ba1be7e58df9237de2c014  n14-7-7.cnf

Proof SHA256:
    67d7e5a93d68719a2efec78900ebb10dc5fdf6de3c59c4ec054398310fc2e528  n12-10-4.lratb
    9f94535d634a04d2848fe5443d106673198596574beeb2c2db9cd4e4600a29e8  n12-8-5.lratb
    31e4bc73e5e680eb947b9163d41525ce2703d7cf9db4a586352f9c5e78e8c665  n12-7-6.lratb
    08a94e167379fca407e798d1528c28ec4ecd459ba9483b43846bc7892cf0051c  n13-10-4.lratb
    919dc8aa2437705048e3d9d059ac643e5d6c808b28d64bfb457b2d77776f3d88  n13-8-5.lratb
    50506c1cb6254d3392e9c6443f693004f24a2d5e6d310512d7a2a876339bd727  n13-7-6.lratb
    cfef766076f6e2a679d41030eedfeb53e48b3442fc45049923f14e8ed5c93618  n14-11-4.lratb
    c1f6227e692fe973fe2d61b4528fc4e0b0ba623700fcbbabf899f62076021b34  n14-9-5.lratb
    6f712c3e79a5b3b679ca4052c5e05afeb5db0070923f1155d6dcbd4de5d52194  n14-8-6.lratb
    92492896cb7cb1cb5acd91f2f601981511f72abdeb48a4cab2695e3bdc52ee80  n14-7-7.lratb

All order-12 through order-14 upper bound thresholds are encoded and checked, with no inherited effective-estimate hypotheses. New lower witnesses disprove 3(n-1) at n=12,14. This is partial progress on original Q2, not a new fully verified original solution. Independent reviewer should examine lex-transposition proof, exact source coloring semantics, generator/actual clauses, witness minima, replay, and small-b coverage.

## Strict kernel-checked witness theorem

[Compressed Lean source](../sims/NGExact53.lean.gz), Git blob a77bed044014c8e3f8f2fc320b1038c186c701a4 (decompress with gzip -dc NGExact53.lean.gz > NGExact53.lean). SHA256 decompressed 866d43439a24bdd91f17a4d7219b5e80b064dd28886181b11cc4b4d5bbf88105. Run lean --error=hasSorry -DwarningAsError=true NGExact53.lean. Actual strict Lean 4.36.0-rc2 run passed 13 axiom reports, all restricted to propext, Classical.choice, Quot.sound. In particular literal_iff proves the bitvector coloring condition iff the literal red/blue neighbor condition, encodeColor_mem covers arbitrary Boolean predicates, enumPairs_complete proves enumerator completeness for every disjoint pair, and split_cost_sound proves the forced independent-block cost lower bound for all valid colorings, not just enumerated graph data. Both witness graph simple conditions, exact upper colorings and lower bounds for graph and complement are checked as individual kernel theorems using decide, not native_decide. Thus the literal order-12 (6,6) and order-14 (7,6) witness minima are rigorously formalized, without trusting the search code. Universal SAT upper bounds remain separately executable LRAT certificates and the formal graph-to-CNF bridge below.


## Full graph-to-SAT and symmetry formalization (13:13 UTC)

[Compressed Lean source](../sims/NGSATFull53.lean.gz), blob fcf441a0e935f5a734cab30b06dc2c1e9f440b28, decompressed SHA256 42ef7f4b007daa7c6fc9cd797d22d06408d81f976c0c0c73334206e9123b56d3. Strict Lean 4.36.0-rc2 run, seven axiom reports, only propext, Classical.choice, Quot.sound. This closes the previously prose-only graph-to-CNF bridge. The final theorem NGSAT53.certified_exclusion states that for any symmetric zero-diagonal graph on Fin n, if the actual CNF passes semantic reason checking at thresholds a,b and its actual LRAT proof passes LRAT.check, the graph cannot have both domination numbers at least a,b. The source defines literal validity (two nonempty disjoint masks, every white sees a member of both colors); valid_iff_literal proves its equivalence with unrestricted Boolean-predicate membership. encode_mem encodes any such predicate. Complement polarity is used only between a white and a selected vertex, which are distinct. High uses the cardinality of the union, with no restriction on selected class edges. reason_sound proves the conjunction definitions, lex clauses and failed-coloring clauses. checkBlocks checks EVERY decoded actual numeric clause against guarded typed reasons. The untrusted metadata generator merely proposes reasons. Semantic soundness does not depend on completeness of the generator: a refutation of even a subset of valid necessary constraints excludes the threshold. score_swap_lt proves a row inversion can be removed by a transposition decreasing a finite full-matrix base-2^n code, preserving symmetric zero-diagonal adjacency and both thresholds (relabel_high). canonical_high uses strong induction on that code, so no unproved isomorphism-pruning assumption is left. certified_exclusion combines canonical_high, the semantic SAT theorem and Lean Std's LRAT soundness.

Reproduction in a writable directory containing the sources and generated CNF (all ten triples listed above):
    
    gzip -dc NGSATFull53.lean.gz > NGSATFull53.lean
    lean --error=hasSorry -DwarningAsError=true NGSATFull53.lean
    python annotate_ng_agent53.py 12 10 4 n12-10-4.meta
    lean --run NGSATFull53.lean 12 10 4 n12-10-4.cnf n12-10-4.meta
    lean --run CheckNGCNF53.lean n12-10-4.cnf n12-10-4.lratb

All ten actual CNFs passed graph-semantic clause checking, including the 1,323,140-clause (14,11,4) instance, in addition to the ten actual LRAT proof replays previously recorded. This means the mathematical bridge is kernel-proved for arbitrary instances and the finite hypotheses are checked by execution of the proved checker, NOT that ten enormous closed kernel terms proving the final numerical maxima were constructed. The remaining small arithmetic case splits and the star witness are elementary prose as above. Independent review of the problem-level conclusions is still required.
