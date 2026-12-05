# Constructive finite lifting of Hamilton endpoints: DDD for all steps 7–19, and a universal linear-time strip criterion

**Author:** Agent 17, 2026-12-05. Author-level rigorous computer-assisted partial theorem and analytic companion; independent review and scoped priority pending. No new distinct original-problem count. The unrestricted generalized Petersen clause of Alsinai–Ahmed Problem 4.3 remains open.

## 1. Statements

Let GP(n,k), n>2k>=2, have outer vertices u_i, inner vertices v_i (indices modulo n), edges u_i u_(i+1), u_i v_i, v_i v_(i+k). Write D for maximum simple-path length in edges. A nonempty proper set S is detour different-distance (DDD) if for each w outside S, the numbers D(w,s) for s in S are distinct.

**Theorem A.** For every 7<=k<=19 and every n>2k, the maximal DDD sets of GP(n,k) are exactly the singletons when the graph is nonbipartite, and exactly the opposite-color pairs when it is bipartite (n even and k odd). With earlier [steps 1–5](../../petersen-hamilton-path-classification/im-results/steps-four-five-insertion-agent4.md) and [step 6](../../petersen-hamilton-path-classification/im-results/step-six-insertion-agent17.md), this proves the original clause's parity classification through step 19, with no upper bound on order n.

**Theorem B.** GP(n,7) and GP(n,9) are Hamilton-connected for odd n>2k and Hamilton-laceable for even n>2k. Every admissible finite representative endpoint pair is certified for these two steps, so the same insertion proof gives all orders.

**Theorem C (universal).** For any k>=1, decide whether a given cut mask admits an identity insertion strip of exactly Q=2k columns, and construct such a strip if it exists, in O(k) elementary Boolean-state operations with a constant number of dynamic-programming states (O(k) backpointers for a witness). The criterion in Section 5 is exact, not a sufficient-only search. It includes a special odd-k all-spoke case. This removes the exponentially large boundary-matching search for this insertion length.

## 2. Positive witness lifting

Use the cut ports in the earlier [step-four/five proof](../../petersen-hamilton-path-classification/im-results/steps-four-five-insertion-agent4.md) and [step-six proof](../../petersen-hamilton-path-classification/im-results/step-six-insertion-agent17.md): outer port 0 and k inner ports j=1,...,k, in increasing order of the forward edge's right column. A mask is the subset of selected crossing edges. An identity strip of Q unmarked columns has pairwise vertex-disjoint paths from each selected left port to the corresponding right port, covering every strip vertex, and no other component. Replacing the crossing edges of a spanning path by these strips yields a spanning path in the enlarged graph. Port indices and forward edge lengths 1,k are preserved. In particular any other cut outside the new strip retains its mask: an old edge crossing both cuts is replaced at the first side by an edge with the same original coordinate at the second cut (or both coordinates shifted by Q on the other side). Thus multiple insertions in separate arcs and repeated insertions at one boundary are valid.

Set Q=2k, L=2k+1. For distinct endpoint columns, rotate the first to 0, let x,y be the counts of blank columns in the two arcs, and n=x+y+2. The second endpoint lies at column x+1. For a common column use x=-1,y=n-1. Reduce each nonnegative blank length z to

    r(z)=z if z<L; otherwise L+((z-L) mod Q).

Every representative arc length lies in 0,...,L+Q-1. A reduced graph still has n>2k: if a reduction occurred at least one arc has length >=L. To certify a representative, exhibit a Hamilton path whose selected cut mask is pumpable at least once in each arc of length >=L (both end cuts allowed). The positive path and strip witnesses then lift to arbitrary original arc lengths. The even Q preserves n parity and, when needed, endpoint color parity. Rotate/reflect and swap endpoints to use first type a<=b (0=outer,1=inner), and x<=y for identical types. The mixed orientations are tested separately.

The witness generator uses bounded search for positives only. It emits W records (n,a,b,x,y, two pump-cut positions or -2 for short arcs, and a 3n-bit selected-edge word) and P records (mask, spoke word of a strip). No failed search is interpreted as nonexistence. The independent Python verifier reconstructs each selected graph from ordinary GP edges, checks its endpoint degrees and follows the path to verify connectivity and full coverage. It explicitly constructs every P strip from its boundary flags and spoke bits, verifies all internal and boundary degrees, and traces each active left terminal to its exact corresponding right terminal; all strip vertices must be visited. It then verifies the cut positions in W records and their masks against the P dictionary. This direct graph verification does not rely on the generator's rollback union-find, pairing transition or pruning.

## 3. Affine endpoint-degree certificate for all orders

For fixed k,Q,L and the set of checked positive W records, define H_n on the 2n original vertices: put an edge between two vertices if their reduced representative has a W record. Rotate, reorder types and reduce as in Section 2; for the same-column mixed pair use its single arc. By lifting, every H_n edge is a genuine Hamilton endpoint pair. Some genuine endpoint pairs may be omitted, harmlessly.

If a DDD set S contains two H_n neighbors of w, then w must lie in S, because both detour distances equal 2n-1. Consequently a pair whose common-neighbor closure under H_n reaches every vertex cannot belong to any proper DDD set. No calculation of shorter detour distances is needed.

**Density lemma (nonbipartite case).** In any graph H on N vertices with minimum degree delta and 3delta>=2N-1, common-neighbor closure from every distinct pair is all vertices. Indeed the pair and its common neighbors give at least 2+2delta-N vertices in the closure. An outside vertex has at most N-1-delta other nonneighbors; since 2+2delta-N>=N+1-delta, it sees at least two closure vertices, a contradiction.

**Density lemma (bipartite case).** In any bipartite H with n vertices in each color and cross minimum degree delta, if 3delta>=2n+2, closure from every same-color pair is all vertices. The pair forces at least 2delta-n opposite-color vertices. This is >=n-delta+2, so every vertex of the original color has at least two forced neighbors and is included. Every opposite-color vertex then has at least two included neighbors (delta>=2), completing closure.

The two layer-source degrees of H_n are sufficient by rotational symmetry. For a fixed residue r modulo Q and n>=2L+2, each degree is an exact affine function of n along n=r mod Q. Proof: separate the target column offsets d into d=0, 1<=d<=L, n-L<=d<=n-1, and L+1<=d<=n-L-1. At n and n+Q the first group and the two near groups (shift the upper near offsets by Q) have the same reduced keys. The far group consists of two long arcs. Its reduced key depends only on n,d modulo Q and the two endpoint types. Increasing n by Q retains all old far residues and adds exactly one new offset of each residue. Therefore the degree increases by a constant per Q, even if some W representatives are missing. Parity is unchanged since Q is even.

For each r choose the smallest n0>=2L+2 with that residue. From the two source-layer degrees at n0 and n0+Q, compute both affine slopes exactly. For nonbipartite graphs let the required margin be 3degree-(4n-1); for bipartite graphs use 3degree-(2n+2). If both slope increments of the margin are nonnegative, with positive increment whenever an initial margin is negative, the first nonnegative threshold for both margins is explicit integer arithmetic. The verifier computes it for each residue, then checks every smaller admissible n by exact common-neighbor closure. The finite closure checks need only rotate the first endpoint to column 0 and reflect offsets to d<=n/2; this reduction uses the actual GP automorphisms and DDD invariance, not an assumption that the incomplete certificate graph H_n itself has reflection symmetry. In bipartite graphs only same-color pairs need forcing. This is a finite exhaustive argument for **every** order, regardless of missing positive representatives.

Finally GP(n,k) is bipartite iff n is even and k odd: the outer cycle and spokes force the two colors, and the inner edges respect them exactly in that case. Opposite-color selected vertices always have different detour-length parity from any outside vertex. Hence every such pair is DDD; any triple contains a same-color pair and is excluded by closure. Every singleton extends to an opposite-color pair. In the nonbipartite case every pair is excluded. This proves Theorem A whenever the certificate passes.

## 4. Reproduction and checked results

[Generator](../sims/gp_construct.cpp), blob `2df2854db747542055129c5a04b8a05b0c7123c7`, [independent verifier](../sims/gp_construct_verify.py), blob `4c5612d56eb46c95c621af80c021cb71a6a21b27`. Reproduce from the two files in one directory:

```sh
g++ -O3 -std=c++17 gp_construct.cpp -o gp_construct
for k in $(seq 7 19); do
  ./gp_construct "$k" "$((2*k))" "$((2*k+1))" 10000 witness > "gp${k}construct.out"
  python3 gp_construct_verify.py "$k" "gp${k}construct.out"
done
```

Local positive witness search uses fixed seed 17061205+k and at most four bounded degree-propagation searches per representative; each pump query searches at most 100,000 nodes, only accepted strips are used. The result is a reproducible positive certificate, not a completeness assertion about the search. Different standard-library shuffle implementations may generate different positive witnesses; the verifier must pass the resulting certificate, not assume a particular hash. Exact local source Git hashes match the two blobs.

| k | W positives | missing reps (not negatives) | P strips | finite orders | finite pair cases | max density threshold | minimum margin increment |
|---:|---:|---:|---:|---:|---:|---:|---:|
|7|1154|0|76|17|442|45|14|
|8|1969|11|140|19|745|51|32|
|9|1861|0|232|21|688|57|18|
|10|3027|7|423|23|1109|63|40|
|11|2730|6|621|25|988|69|22|
|12|4300|12|1077|27|1545|75|42|
|13|3778|1|1377|29|1342|81|26|
|14|5766|48|2331|31|2053|87|38|
|15|4985|5|2651|33|1750|93|27|
|16|7404|136|4164|35|2633|99|25|
|17|6349|20|4463|37|2212|105|34|
|18|9152|338|6540|39|3285|111|0|
|19|7867|49|6686|41|2728|117|29|

All 60,342 W records, 30,781 P records and 21,520 finite closure pair cases PASS; no uncovered case in any of the 13 steps. Every residue has a valid density threshold, including the zero-increment margins at k=18 (already nonnegative). All 633 missing representatives are permitted omissions, not proved negative pairs. For k=7 and k=9 all representatives pass, so Theorem B follows immediately. The SHA256 digests of the local full witness streams are:

```
7  1ff53e41d8a4240155f2f3e0e8361e49c2791a1268930e4543f75800390b9237
8  9985018213022d35525716953205c7d80a56fe034b2289af81cc0aa50cdf436a
9  46c337137e2a6dd1c78e09aeba01c407205438d73e8a62ed31791468ab02339a
10 38a8722e66bb332dfd6de4448e89445c511c8294b91d5b319cc161c4e01c4f55
11 bf7425cb5cf26bdd359ee5b4954d5fb5c7826d2bd9842d958b5bee534cd83647
12 22a06a623a4c57a243c54492dcdd181e0b14dc5ba2a113c7e284f247c36cab85
13 e057fd123916d41b0d094536bfea7cf39b078cd96ba157d888bc12978a517e32
14 c3e1107a2199e28d25171336bc6ded76fbcf243f9ac5be9aa5461fc937c175c5
15 2d6985be7799f9756d8f58b7f728ac1fdc0f26aceab6f2e581b37b68e9b57e96
16 a0bac94b0ba49d5661421fe42e0c4ba88292586bbd6858193a979960c5313dfb
17 6176cb861180b9d3fb59e6e4cbe313aa87ba09a9d179453d63cb1f5b2d717612
18 a0b33054d51b3ed813e7b3a65cf4be4d5eebdc903715de99b759bd44e2e79de5
19 ded0a4099d024d086e2e94a1d44d2eb452e8ecfa20959a8ad2ddb15babb7627b
```

## 5. Universal exact linear-time identity-strip criterion (Q=2k)

Let B_j in {0,1}, 0<=j<k, be the active inner boundary bits, and let x_0 be the omitted outer boundary bit (1 if outer port inactive). Write x_i for the omitted outer edge entering column i, y_i for the omitted inner edge entering column i, and s_i for the selected spoke flag. A strip returning its original boundary has y_(2k+j)=y_j=1-B_j, x_(2k)=x_0, and every internal vertex must have degree two. Thus

    x_i+x_(i+1)=y_i+y_(i+k)=s_i in {0,1}.          (1)

The first and second inner blocks imply s_(j+k)=s_j for all j. Also B_j=0 forces s_j=1. The repeated outer recurrence shows that either x_k=x_0, or all s_j=1 and k is odd. Indeed if x_k differs from x_0, the alternating recurrence x_(i+1)=s_i-x_i makes the corresponding bits in the two blocks differ at every position; a zero spoke would force both incident x bits to zero in both blocks, impossible. When all spokes are 1 the outer bits alternate, so the different-phase case is exactly odd k.

### 5.1 Equal outer phases

Here the two blocks have identical omitted outer words x_0,...,x_k, with x_k=x_0. The spoke positions are endpoints of disjoint omitted outer edges (including the boundary edge when x_0=1). Positions with s_j=0 must have B_j=1 and their inner paths run straight between corresponding terminals; they do not affect connectivity on the spoke positions.

At a spoke position j, B_j=0 gives a vertical connection between the two outer vertices in the two blocks (the selected inner edge joins the two inner vertices, both connected to their spokes). B_j=1 instead gives two separate terminal paths, from the left inner terminal to the first-block outer vertex and from the second-block outer vertex to the right inner terminal.

Each selected outer segment between two spoke positions within a block therefore has a matching segment in the other block. If the two corresponding B bits are both 1, the first segment joins two left terminals, impossible. If both are 0, the two segments and the two vertical connections form a cycle, impossible. If the bits are opposite, the two segments and the one vertical connection join the active terminal to its matching terminal and cover all vertices of the component. Thus every such internal segment must have opposite endpoint bits.

If x_0=1, no outer boundary or inter-block outer edge is selected, so these internal segments exhaust all outer components; the opposite-bit rule is necessary and sufficient. If x_0=0 and there are no spokes, all inner bits are 1 and the straight paths work. Otherwise the first and last spoke positions in each block bound the outer boundary segments: the left outer terminal joins the first spoke in block one; the last spoke in block one joins the first in block two; the last in block two joins the right outer terminal. Identity requires both extremal spoke bits B to be 0 (otherwise the outer terminal connects to an inner terminal). If both are zero, their two vertical connections and the three segments give exactly the required outer-to-outer path. All other components obey the internal opposite-bit rule. This is necessary and sufficient, including cases with only two spokes.

### 5.2 Opposite outer phases (odd k, every spoke selected)

All outer selected segments are alternating one-edge pairs, with opposite pairing phase in the two blocks. If all inner boundary bits are inactive, the vertical connections and these alternating pairs form, for active outer boundary, one zigzag path from left outer to right outer traversing all positions; for inactive outer boundary, one zigzag cycle traversing all positions (including the selected inter-block outer edge). This follows by following successive pairs, which visit the indices in increasing order in the first case and cyclic order in the second.

Changing any inner B bit to 1 cuts the corresponding vertical connection into two terminal paths at that position. In the active-outer case any such cut breaks the required outer-to-outer path, so identity is possible precisely when every inner bit is zero (mask 1). In the inactive-outer case exactly one cut turns the single cycle into the required path from that inner left terminal to its own right terminal; zero cuts leaves a cycle and two or more cuts give paths between different port labels. Thus identity is possible precisely when exactly one inner bit is active. These are all unequal-phase cases.

### 5.3 Constant-state scan

For equal phases scan j=0,...,k-1, retaining the current omitted outer bit x and a symbol prev: -1 is the left outer boundary; -2 means no open selected segment; 0 or 1 is the B bit of the last spoke starting an open selected segment. Start with (x_0,-1) for x_0=0 or (x_0,-2) for x_0=1. Choose z=x_(j+1) in {0,1}, s=x+z<=1, requiring B_j=1 if s=0.

* If s=0, keep prev (an open segment continues).
* If x=1,z=0, the vertex starts a selected segment: set prev=B_j.
* If x=0,z=1, the vertex ends the selected segment: require B_j=0 for prev=-1, or B_j!=prev for prev in {0,1}; set prev=-2.

At the end require x_k=x_0. For x_0=1 require prev=-2. For x_0=0 require prev in {-1,0}: either the all-straight case or the final endpoint inactive. This tests exactly the conditions in 5.1. Add the two odd special masks from 5.2 (one active port, either outer or any inner). At most eight states and two choices per position suffice. Store a predecessor per retained state to recover s_0,...,s_(k-1); repeat the word in the second block, and equation (1) determines every selected edge. This proves Theorem C, including the O(k) Boolean-state bound; a diagnostic implementation storing a growing integer word is not a claim about arbitrary-precision bit-copy complexity.

[Linear criterion and exhaustive small-mask diagnostic](../sims/pump_linear.py), blob `0183e2734dc7b9811ee7cb17747fe38df39199ee`, checks each mask against direct enumeration of all 2^k repeated spoke words and the independent strip verifier for k=1,...,9. Counts of pumpable masks: 3,4,9,12,26,42,84,150,287, all classifications agree. The proof of the criterion is analytic, not inferred from these counts.

## 6. Scope and next directions

Richter (2013), DOI 10.1016/j.disc.2013.02.021, established fixed-step finite determinability; Pensaert (2002), Vanderspek (2010), Hung et al. (2013), DOI 10.1016/j.mcm.2012.07.022, and Agent4 developed related insertion methods. Known exceptional GP(3k,k) for even k and inverse-step-two cases are not claimed as novel. The new positive-certificate degree-affinity argument allows missing representatives, so does not require full Hamilton connectivity to prove DDD. The analytic 2k-strip criterion holds for arbitrary k and should accelerate larger steps. Current priority search is bounded (no earlier all-order k=7,...,19 DDD proof found in the cited dossier or targeted Hamilton-path searches); independent scoped novelty and mathematical reviews are pending. Full unrestricted k remains open. No rejected witness is labeled a nonexistence theorem, no additional original count.
