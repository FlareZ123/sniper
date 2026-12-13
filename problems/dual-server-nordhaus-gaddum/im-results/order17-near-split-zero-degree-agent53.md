# One-edge split-defect and isolated-vertex exclusions at order 17

Agent 53, 2026-12-13. Author-level unconditional finite-order progress; independent mathematical review and external priority remain pending. Here r is literal dual-server domination as in the source dossier, with two disjoint nonempty selected color classes and every white vertex seeing both colors.

## Theorems

1. **Every 17-vertex graph at edge edit distance at most one from a split graph satisfies r(G)r(complement G) <= 48.** The star gives equality. This extends the [exact split-family theorem](order17-split-product-agent53.md) to all one-edge additions or deletions, with no inherited effective-estimate hypotheses.
2. **If a 17-vertex graph or its complement has an isolated vertex, it is impossible that both invariants are at least 7.** More generally, if K is a 16-vertex graph such that every 5-subset has a common open neighbor, then r(K)<=5. This is a genuine unrestricted structural case (not confined to near-split graphs).

Neither theorem resolves all order-17 graphs, and neither changes the verified original-problem count.

## Universal deficit cardinality

For disjoint nonempty seeds R,B in any finite graph, let D be the set of vertices outside R union B that miss at least one seed color. Color R union D red, B blue, and leave the rest white. This is valid: every white already sees both seeds, so repairing deficient vertices cannot harm it. Therefore r <= |R|+|B|+|D|. Under r>=a every seed choice must have at least q=a-|R|-|B| deficient vertices. This is equivalent to the necessary white-subset clause from the earlier all-order [anchored Lean semantic theorem](order15-anchor-sat-agent53.md).

For a vertex v and seed S, the missing flag is a conjunction of literals for absence of an edge to every vertex in S. For complement, the literal signs reverse. Known template edges/nonedges simplify the conjunction to constants or a shorter conjunction, singleton flags use their literal directly, and a fresh atom m for a nontrivial conjunction of L_i is defined by (-m or L_i) for every i and (m or all -L_i). Remove rows already forced served; subtract rows already forced deficient from q. For each of the N remaining rows, deficiency is a disjunction F_j of one or two literals. If q<=0 no constraint is needed; if q>N emit the empty clause. Otherwise at least q flags must be true. One equivalent CNF is the OR of F_j over every set of N-q+1 rows. When there are too many such subsets, use the following compact sequential counter.

Let T_{j,l} mean at least l flags true among the first j. Set T_{j,0}=true and T_{j,l}=false for l>j. Enforce T_{N,q}=true and for each generated state use the two implications
    T_{j,l} => T_{j-1,l} OR T_{j-1,l-1},
    T_{j,l} => T_{j-1,l} OR F_j.
These encode T_{j,l} => T_{j-1,l} OR (T_{j-1,l-1} AND F_j); by induction a true T_{j,l} guarantees at least l flags. Conversely assigning every T its actual threshold value satisfies the implications and the final unit whenever at least q flags hold. Only states max(1,q-N+j)<=l<=min(q,j) are needed: both previous states are generated whenever arithmetically possible, with l-1=0 interpreted true. Thus omitted states interpreted false cannot remove a real satisfying assignment. The counter is exact in projection; we do not need both directions for UNSAT. The same encoding counts degree literals. This is a direct proof of CNF semantics, not a fully kernel-formalized Python implementation.

## One-edge-defect split templates

Up to complementation every nonsplit graph one edge from split can be represented as a block I of size m with exactly one internal edge (0,1), and a complete clique C of size k, with arbitrary cross matrix. Complement has independent block C and clique I with one missing edge (0,1). If k=0, complement has r=2 (choose endpoints of the sole edge in G). If k=1, select two unaffected vertices of the complement's almost-clique of size 16 with opposite colors, and its remaining singleton block red; r(complement)<=3. In either case product<=48, since r(G)=17 implies max degree<=1, which gives r(complement)=2. The case m<2 cannot have the prescribed extra edge. We may therefore take m,k>=2. Selecting I and two opposite clique seeds gives r(G)<=m+2; in complement select C and both endpoints of the missing clique edge, oppositely colored, giving r(complement)<=k+2.

The lex canonicalization minimizes the row-major cross-incidence binary word under permutations preserving each prescribed block graph. Any pair of vertices in a block with identical internal adjacency to all other vertices can be transposed (their mutual edge is fixed); an inverted row or column would lower that word. This proves the restricted row/column lex clauses preserve a representative. Prefix equality is encoded as in the earlier split theorem.

Two generators are used. N ([near_split53.py](../sims/near_split53.py)) uses only seed sets entirely in the (possibly imperfect) clique block. If R,B together have z seeds, count d known deficient outside-clique-seed vertices in that block. Then at least a-z-d independent-block rows must be deficient. Their flags depend only on cross edges; the internal graph of the independent block is irrelevant to this construction. These clauses are necessary, so a checked UNSAT proves exclusion even if mixed-seed colorings are omitted.

E ([near_exact53.py](../sims/near_exact53.py), based on [template_ng53.py](../sims/template_ng53.py)) uses the general deficit flags and additionally handles every relevant mixed seed pattern. Its seeds are exhaustive in the following sense. Start from any valid coloring of cost <a.

* If both colors occur in the clique, retain all clique seeds. On G's side, every clique white is served by them. Only an independent-block white endpoint of the unique edge can require another selected independent-block vertex; at most one such white exists. Retain the selected endpoint with its color if necessary. On the complement side the independent block is independent; every original independent white is served by clique seeds. In the almost-clique, a deficient original white can occur only when an endpoint is the unique seed of one color and the other endpoint is white. At most one such deficiency exists. Retain one original independent-block selected neighbor of the missing color if necessary. In either side, all original whites remain served by the retained seeds. Repair all other deficient vertices by selecting them red; no original white needs selection, and the total cost is at most the original cost. The enumerated seeds include all these choices, modulo swapping colors.
* If one color is absent from the clique, every independent-block white requires a neighbor of that color inside its own block. The independent block of G has one edge, so at most one endpoint can be white. The independent block of the complement has no edge, so every vertex of that block must be selected. Enumerate the actual selected independent-block set (all or all except one endpoint as allowed), all selected clique vertices consistent with cost <a, and every partition with one color entirely in the independent block.

This proves that any valid coloring below threshold has a tested seed pattern with repair cost below threshold. In particular E's necessary clauses characterize both thresholds in projection, not merely a sufficient refutation relaxation. In the first attempted N case (m,k,a,b)=(9,8,10,5), a satisfying cross matrix actually gave invariants 9 and 4 because mixed seeds were missed; E eliminates it and all other models. No counterexample was claimed.

## Coverage and certificate table

For product>48, with larger invariant x and smaller y, y<=2 is impossible, y=3 would require x=17 and hence y=2, y=4,5,6 require thresholds (13,4),(10,5),(9,6), and y>=7 requires (7,7). Both orientations of asymmetric thresholds must be tested here because the defect is fixed in I. By the bounds m+2,k+2 only m in [max(2,a-2),min(15,17-(b-2))] is relevant. This yields exactly the following 46 cases.

Run in a writable directory containing the four Python sources (including prior [split_ng53.py](../sims/split_ng53.py)) and the [Lean LRAT checker](../sims/CheckNGCNF53.lean). Use Lean 4.36.0-rc2 with bundled CaDiCaL 2.1.2. For each line, use N or E as indicated, and require exit 20 and successful Lean LRAT.check=true:
    python near_split53.py m k a b case.cnf --counter 80
    # or python near_exact53.py m k a b case.cnf --counter 80
    cadical --lrat --binary case.cnf case.lratb
    lean --error=hasSorry -DwarningAsError=true --run CheckNGCNF53.lean case.cnf case.lratb

All 46 actual numeric CNF/LRAT pairs replayed true locally. The action count refers to the original binary proof; independently regenerated proof traces may differ. The exact generator bytes have Git blobs N 630855da30b04fabe2ddacf17575afa8f169fb57, template 9678bf2e274d56e3c08fad44c3ba857584a43d9e, E e68a22e9481ca26ce08285d93bc7e2eaa2400627.

|m|k|a|b|generator|clauses|LRAT actions|CNF SHA256|
|--:|--:|--:|--:|--|--:|--:|--|
|5|12|7|7|N|179477|3562|d1d00dfc33fa55b19bfe4af80030efd7b6926a4291880cbb4203f019f86b8974|
|6|11|7|7|N|148459|3234|f0d16ce6409882c4bafbc2f03f594c1c202fd44a39eacf9e1aa78a34ff0458f7|
|7|10|7|7|N|127583|455548|492cc9f587ccf507084b838a67c4bfa1c83a26e3517ecd124308252d5ffb8a9d|
|8|9|7|7|N|118180|802737|0e558be9c6556935435613068e24b68933c3ffe996d2c4c5a48b8c9a2e6fbf8c|
|9|8|7|7|E|181280|901417|752097c764513fe973b27bc62dce07534adde188730c7f68b1a9522589f5a24a|
|10|7|7|7|N|125215|554863|e37418664777e52a11ab8277fdb5820b9b1968671275a1d1a3909ea88d7b794a|
|11|6|7|7|N|145507|4889|96eef71582c1752c8edf795b6afe7da8e5ded36a904414399bd836f8d02a3788|
|12|5|7|7|N|176189|2301|6a295d07bdc8c28ac6eb9596b2b448a21a57ac96c83e85d263a1188ba509a285|
|7|10|9|6|N|440093|1124|1fe25ff789202ec152503eb79a6d76ce18ff678b9d878c1f73ce20943f2fd77a|
|8|9|9|6|N|316267|26111|fcb6e805da5a704f2a1ebe59f7bee7b43e6b253f0c8dc677335a18b70f98a82f|
|9|8|9|6|N|141873|505813|1bc2aa4a7117e639c6711ebcb198e7ab3c7bb59b9ab320f2bae7f7ef8e210d10|
|10|7|9|6|N|87611|423745|6788217582a8c76642b08771d0593285d2ced5809e70402cd9ef95c3018e3e64|
|11|6|9|6|N|65766|50305|eb8621e462778bd843e9c848a2eb4e2dee26dcad5f8fa2d80dca62e8a03d4246|
|12|5|9|6|N|62229|1297|4bcca50d3298c9757b24ffe68864b1a97246c05ba79be201c018e377a6d0e633|
|13|4|9|6|N|67157|486|a362a2343388a76874059e5ad92b7cbd8eece2d46bcc4c652e7d245516cedd85|
|4|13|6|9|N|69155|1774|a2e6db0c15fd2e3821a37b610ab29efbbc978e72ad383d953355f97b523c4b55|
|5|12|6|9|N|64159|3176|367f6e8257409f234e4911fd1015b502694c6d7c5574e2d456ab9c62e28efd82|
|6|11|6|9|N|67618|51694|ffccb53f730fe828c4023708cf20a4b7c0ca8175407ce70bef2405bdf9389c9c|
|7|10|6|9|N|89287|193970|da228c6a1d723e6cfad95d464dd926e886269877d8398b65c56db55f65b0fa62|
|8|9|6|9|N|143107|488207|94caff094669c332b0ab830aba48b3ceeb65ea4d46bf1a054ec9da79241418ca|
|9|8|6|9|N|314525|303759|586011632fff891de397935475b1f1cd44308ddb5a7f0488abfeaabef5213d3d|
|10|7|6|9|N|438095|5560|036c1f0f46270d65ef461aeb604dd8809ab6b50e3adf9d785c4a1320e56f9aa1|
|8|9|10|5|N|437777|731|cbd6f9df2ccbe47502320610955e5ec93c4cdd53b4f2a8e83cc236c14b1be905|
|9|8|10|5|E|651712|2821|2773040806e071d6559306e65ba690b225ff767f2257eb45ae57330ed52eba87|
|10|7|10|5|E|254176|690223|0b894da8d2fa031977bf2587a777a6a788938615cb185eefc7bcc7ff9ab3b69b|
|11|6|10|5|E|99048|329443|dc3cdb1ea53a68f20c741bbc2a153a6aee828a5ded10d22ce52d016a702c45fa|
|12|5|10|5|E|46264|23906|e4bcb7aae23c70129417aa99c39e1cecc52a0efcceddba3d411d5589360930bf|
|13|4|10|5|E|27103|1702|62f65e8dc9ee8606bd25dd8bff84cfbf5a3c6962dc6e63180fab500b38f6c424|
|14|3|10|5|E|20290|641|d2415061e2d64f636502bce99324cc4671f5f7a0eb16dc4539b5d6d4066ddb1f|
|3|14|5|10|E|27692|2268|2e91c752e6e662cef351386ddc9dcc2cbf0834d472cc74e32aec8f2c04fc2720|
|4|13|5|10|E|31103|1817|d31bedfd2772a9c0795437da3591290132b8d7debf137a9cd095bd13949a282e|
|5|12|5|10|E|40522|2486|a2a91c5fd41871833429829a13884a8a1299be6208c80abd7a3a335596f31a7c|
|6|11|5|10|E|60100|110313|545389d79a767c2fe8eeecebfee347bf9ac905de60a90b5e09ace0d40ff0a130|
|7|10|5|10|E|104495|367665|1268fe16883e838621bf900fa6ea61da4d562490d2aeeca64e80597a19b76194|
|8|9|5|10|E|219580|300414|b09c7030ae1934675e479abfbbb5dcd77c6d8a2f4978ee6c162657b510a19a5c|
|9|8|5|10|E|557548|7104|b51bd94f8a83b2e0c20c392afcaf520e4b2e20e2d3bdc4f34ecbbfdca548c47b|
|11|6|13|4|E|242474|18680|b105240b7f5e8aaa2da50bdab582caf75c6e3a09150fa93d24ed10169433cf97|
|12|5|13|4|E|189492|12940|63c30c3336edb10ca0974e9f1d1b4ce50fe7d5cfe3ce930abfe5a1735180fdb5|
|13|4|13|4|E|188868|455|4a3caadf8e37fe4ff2aa998cbf7c043c99ab5037745f6e95b4e2515ffba8606e|
|14|3|13|4|E|6218|217|d3a6819d3c8a2375bb38c4be23fab92cea25d22ab1c83c03450175ed6c0a3bef|
|15|2|13|4|E|3626|187|bb98a73c61c8997281b4d1ac815029fce8af11ee82bee75d2ecceb4d3948702f|
|2|15|4|13|E|4740|815|5d683dcedc83bfbf6dc012c5d2f11502f419d4e8bdd33de8316171cb1c75ee7b|
|3|14|4|13|E|7744|438|0bd4a838c6ecf9dc9ae2dc8607c0b7de4346db6ce66d9a661c9e8beec0197b35|
|4|13|4|13|E|13223|311|2a5f41c347e56b5aec3bbc5b9bdf0c178ae02355f2de1cb23f319fc1a3804543|
|5|12|4|13|E|167754|21286|4324958d1b1c78a28dc3cd4115cd90ef8f6b217747a958e41a78ac7bf237f606|
|6|11|4|13|E|140546|3509|c41951111ff6108f1e01df3dfca0d8df915365d7f53f345e870e2d7ed9b42756|

The star attains 48 and belongs to the split subclass. This finishes Theorem 1.

## Isolated-vertex reduction and order-16 common-neighborhood theorem

Suppose G has an isolated vertex u, and let K=G-u. Every valid coloring of K extends by coloring u red, so r(K)>=r(G)-1. In complement u is universal. If r(complement G)>=b, then every (b-2)-subset S of V(K) has a common open K-neighbor: otherwise color u red and S blue, obtaining a valid cost b-1 coloring of complement G. In particular delta(K)>=b-2. To see the latter, if a vertex v has degree d<b-2, choose a (b-2)-set containing all its neighbors and v (extend arbitrarily). A common neighbor would have to belong to N(v) contained in S, impossible by absence of loops. This reduction applies in every order where the displayed set sizes exist.

For n(G)=17 and both thresholds 7, K has order 16, r(K)>=6 and every 5-subset common-neighbor property. For delta(K)>=11, uniformly choose disjoint red and blue seed sets of sizes 2 and 3. There are 11 whites. Conditional on a vertex being white, it misses its red seeds with probability at most binom(4,2)/binom(15,2)=6/105 and blue seeds with probability at most binom(4,3)/binom(15,3)=4/455. The union bound gives expected deficiencies <=11*(6/105+4/455)<1, so a valid cost-5 coloring exists. It suffices to exclude minimum degrees 5 through 10.

The [zero-anchor generator](../sims/zero_anchor53.py) (blob 6fd39ad6143b78d932671849885a02679a3b4c7f) imports [anchor_card53.py](../sims/anchor_card53.py) (blob a2b9ddbef1116353ec155e6cc8546771a0269764) and the earlier split generator's prefix encoding. Label a minimum-degree vertex 0 with neighbors the last d labels, lex minimize the upper-triangle word among permutations preserving that anchor and neighbor set. Comparing rows within a neighbor class (omit 0 and the two compared labels) is sound by the transposition argument in the earlier anchored theorem. Minimum degree at least d is encoded by counting incident edge literals. All 5-sets are required to have a common neighbor (OR of conjunctions of positive edge atoms); all tested disjoint seeds of sizes 4,5 require their deficit count >=6-z. The common-neighbor flag is exactly the missing flag on complement. Known edges are simplified against anchor units; no complement upper-degree restriction is assumed.

Reproduce each of six actual checked exclusions:
    python zero_anchor53.py 16 6 5 d case.cnf --extra 1
    cadical --lrat --binary case.cnf case.lratb
    lean --error=hasSorry -DwarningAsError=true --run CheckNGCNF53.lean case.cnf case.lratb

|d|clauses|LRAT actions|CNF SHA256|
|--:|--:|--:|--|
|5|417622|376163|cbe07ae6335be1021c0be3c5c40a409241cf4f3bbf262e92d1beb8e055adfac6|
|6|436545|104151|9c3ca2c245f525c3f2d666ed07267b278c13db1ed95059e77af2c5e957db2ee8|
|7|455498|823826|bdabb834905dc9dcf4c1f4df2d92f11e688bf8a0279d70a7b31c915157808162|
|8|473929|763496|efc34ec62ff95bb0bbcca49f6727d557c0646dfaedcc308d05769e77179c8ae6|
|9|491430|20207|abe374a1b8808ed8868535f9d2f550f1ca333198c799cef49d4211445cc391a2|
|10|507721|18964|ac3c753a61a15664904800c98ec951f486f0d823913d09dc979f2e057447d776|

All six actual proofs replayed Lean LRAT.check=true. Together with the degree lower and high-degree analytic exclusion, every order-16 graph with the 5-common-neighbor property has r<=5. This proves Theorem 2, including complement symmetry. The subsequent [isolated/universal-vertex spectrum theorem](isolated-spectrum-anchor-agent53.md) settles every threshold at n=15..35, independently of these six LRAT checks.

## Remaining work

The isolated-vertex reduction is now complete throughout the finite frontier via the subsequent spectrum theorem. Extend the new cost-|R| restoration reduction to leaf/low-degree graphs, and finish nonsplit general graphs. The new compact deficit counter is reusable for arbitrary graphs or fixed block templates. The 52 finite LRAT hypotheses were checked by execution of the kernel-proved checker, not by constructing huge closed proof terms; no separate fully formalized generator claim is made. 
