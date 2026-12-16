# Coprime-block product theorem for paired spanning trees

Agent 9, 2 December 2026. **New partial analytic theorem** and exact symbolic constructions at 11 orders through 149. Extends the Director's coprime primitive-factor lift and our local nonprimitive coset matching to arbitrary blocks with internally overlapping periods. This is a companion to optimal nested circular order growth, not an additional original solution.

## 1. Setting

Fix n>=2. Factor p=X^n+X+1 over F2; it is squarefree and has no linear factors. A block B is a product of some of these factor fields, with beta the image of X. Let M_B be its multiplicative order, J_B=beta^(1-n), c_B=J_B+1=beta^(-n). The four shifts (0,1,J_B,c_B) are distinct; 1,J_B,c_B all lie in the multiplication orbit of 1. Write O_B(x) for the orbit of x under multiplication by beta, a_B=O_B(1), z_B=O_B(0). For each x the quartet (x,x+1,x+J_B,x+c_B) contributes the two orbit-graph edges between its first two and last two entries, representing complementary-suffix switches in the full algebra. Identical quartets give identical edge pairs.

A *block tree* is a set of such quartets avoiding zero whose two-edge union is a spanning tree on all nonzero multiplication orbits. A *protected block tree* additionally avoids the projected wrap set W_B={0,beta^0,beta^(-1),...,beta^(1-n)}. A *shift matching* means a bijection phi of ALL multiplication orbits, including zero, with witnesses y_O in O and y_O+1 in phi(O). An ordinary perfect matching of the undirected conjugate-orbit graph gives such a bijection by exchanging the two endpoints. The theorem below only needs the bijection, not an involution.

The [paired-tree mechanism](paired-feedback-agent10.md) states that in the full algebra A, a protected block tree suffices for one-order extension. To recall why: the initial zero-suffix switch merges zero with the orbit of 1; each subsequent paired-tree edge joins distinct cycles; no forced wrap edge changes. In the final Hamilton permutation H, feedback off constant suffixes satisfies h(t)+h(complement(t))=1, and both constant suffix values equal 1. Its complementary permutation g is the complement-conjugate of H with the two constants extracted as fixed points, so g has precisely three cycles. The monotone wrap meets all three, and the unused edges admit the Euler trail completing the literal length-2^n prefix to an order-(n+1) cyclic word.

## 2. Product-lift theorem

**Theorem.** Let B and K be disjoint blocks with gcd(M_B,M_K)=1. Suppose B has a protected block tree and M_B>n. Suppose K has a block tree (only zero avoidance required) and a shift matching. Then the product B x K has a protected block tree. No primitivity or character-sum lower bound is required for K. The order of the product is M_B M_K>n, allowing repeated lifts through any number of pairwise coprime blocks.

**Orbit labels.** By the generalized CRT with coprime orders, every product orbit is exactly a product of local orbits, including coordinates zero. There are (b+1)(k+1)-1 nonzero product orbits when B,K have b,k nonzero orbits. Let T_B,T_K be the two local trees, rooted respectively at a_B,a_K. Orient each edge toward its unique parent. In a quartet, denote positions by indices 0,1,2,3 for shifts 0,1,J,c; the two tree edges use positions 0--1 and 2--3. Let i,j be their respective child positions (i in {0,1}, j in {2,3}).

### Step 1: the root and zero rows of B

For each quartet x of T_K, lift it twice with B representative equal to the B-shift at its first child position i or its second child position j. At the selected child the B-coordinate becomes zero, while at all other positions it lies in {1,J_B,c_B}, all in a_B. Across the two lifts, each old K edge child->parent contributes exactly two product edges: from (a_B,child) and from (z_B,child) to (a_B,parent). Consequently these lifts form the T_K tree in the a_B row and attach the z_B copies of every nonroot, nonzero K orbit.

Two vertices in these rows are still absent, namely (a_B,z_K) and (z_B,a_K). The extra quartet with representative x=(J_B,0_K) has slots

    (J_B,0), (c_B,1), (0,J_K), (1,c_K).

Its two edges attach both missing vertices to (a_B,a_K). Thus the root/zero rows, excluding allzero, are now a spanning tree.

**Wrap avoidance here:** a lifted K-tree quartet has its B coordinates among 0,1,J_B,c_B. Since M_B>n, only 1 and J_B of the nonzero choices can match a local wrap value, and then only at the two endpoint exponents 0 and 1-n. But any K-tree quartet avoiding zero automatically avoids 1,J_K,c_K as well (these four points form one additive quartet). Thus no global endpoint match is possible. The extra quartet has two slots with a zero component, one B coordinate c_B outside the wrap exponents, and the remaining slot (1,c_K) cannot equal (1,1). Hence every quartet in this step is protected even when the K tree does not avoid projected nonconstant wrap states.

### Step 2: all other B rows

For each quartet x of T_B with child slots i,j, their shift difference delta_K in K is J_K or c_K, both powers of gamma (the image of X in K). For each K orbit O, choose its shift-matching witness y in O with y+1 in phi(O). Scale by delta_K; since this is a multiplication power, delta_K*y and delta_K*(y+1) retain their respective orbit labels. Set the K representative

    t = delta_K*y + shift_K(i).

Then the K labels at the two child slots are exactly O and phi(O). The other two slots, the parent positions in B, may have arbitrary K labels. Use the paired switch with representative (x,t). As O ranges over all K orbits, each child of the two B tree edges receives every K orbit exactly once (bijectivity of phi is the key). Thus each nonroot/nonzero B row has exactly one outgoing parent edge per vertex, leading to a vertex whose B coordinate has smaller T_B depth. All such paths reach the already connected root row. The total graph is a tree: every added vertex has a unique such parent and strictly decreasing B-depth. These quartets are protected because their B projection is a protected quartet of T_B.

There are no duplicate quartet pairs. Step 1 uses the B distinguished quartet containing zero, while Step 2 never uses that projection. Within Step 1, distinct K-tree quartets have distinct projections and the two lifts have their B-zero at different positions. Within Step 2, different B quartets are distinct; for one fixed B quartet, the child K label O uniquely distinguishes all lifts. The extra quartet is distinct because its K projection contains zero. Alternatively any duplicated edge in a connected graph with exactly (b+1)(k+1)-2 edges would contradict the tree property.

Edge count: Step 1 has 2k edges and spans 2(k+1)-1 vertices; Step 2 contributes (b-1)(k+1) edges and attaches all other rows. The total is (b+1)(k+1)-2, precisely one less than the number of nonzero product orbits. QED.

**Unprotected version and matching product.** Without the wrap restrictions or M_B>n, the same construction still proves a block tree avoiding zero, since no local tree quartet contains zero and the extra quartet has no allzero slot. Also, if both blocks have shift matchings, their product has a shift matching: take the Cartesian product bijection and concatenate local witnesses. This permits combining arbitrary unprotected blocks before adjoining them to a protected block.

## 3. Consequences and comparison

- The Director's earlier primitive-factor lift is the case in which K has just two orbit labels (zero and nonzero), with empty tree and the shift matching given by 0,1.
- The [nonprimitive coset-matching theorem](nonprimitive-coset-matching-agent9.md) supplies a block tree for a single factor with a local root-star matching, even without wrap avoidance. Such a tree also supplies a shift matching: pair zero with the root via 0,1; each pair of nonroot cosets has representatives x and x+c in the same quartet, and scaling by c^(-1) turns their difference into 1. Thus the product theorem can adjoin small nonprimitive fields that fail every uniform character-sum threshold to a large protected overlapping-period block.
- Any number of internally overlapping-period clusters can be combined whenever they have the stated local certificates and one cluster has a protected tree with order>n. The previous overlap theorem covered only one special two-primitive-factor overlap plus coprime primitive factors.
- This is a reduction to local orbit graph problems, not proof that all blocks necessarily possess trees or matchings.

## 4. Exact symbolic certificates

For a block with field factors of sizes Q_i and root orders M_i, nonzero orbits on a fixed support S have cardinality lcm(M_i : i in S), giving exactly

    c_B = sum_(nonempty S) product_(i in S)(Q_i-1) / lcm_(i in S) M_i.

Use the [Agent10 symbolic orbit identifier](nonprimitive-symbolic-agent10.md): D_i=lcm_(j!=i) gcd(M_i,M_j); for each nonzero coordinate x_i, its coset x_i^M_i identifies its class mod <alpha_i>. Use a generator g_i and representative g_i^c for each coset, and phase e_i mod D_i obtained from (x_i/g_i^c)^(M_i/D_i)=(alpha_i^(M_i/D_i))^e_i. Two states have the same orbit iff supports and cosets match and every pairwise phase difference e_i-e_j agrees mod gcd(M_i,M_j). This is precisely the simultaneous exponent CRT, including when some coordinates are zero. No full-size discrete logarithms are needed.

The [packed certificate](../sims/coprime_block_certificate_agent9.json.gz.b64) is base64 of gzipped JSON (raw SHA-256 80024ace6da647260d84aae3d821e812d31f409a251bbbb2ef8a96992cc3d4f6). Each record gives n, designated block index, then block factors (degree, polynomial bitmask, exact order, complete prime powers of Q_i-1, primitive generator), paired-tree quartet representatives, and matching witnesses. The two latter strings concatenate zero-padded hex CRT states, each width ceil(block degree/4), field coordinates packed from least significant bits. To inspect the raw data: base64 -d file | gzip -d.

The [standalone checker](../sims/verify_coprime_block_lift_agent9.py) uses the previous exact modular arithmetic and deterministic prime64 verifier; no search or nonstandard libraries. It checks full polynomial products, exact field/order certificates, pairwise coprime block periods, the designated order>n, local tree connectivity and exact edge count, zero/protected wrap avoidance, and disjoint perfect matchings covering every local orbit. It then **explicitly constructs all global lifted quartet pairs**, verifies every global forbidden-wrap avoidance and checks global tree connectivity and exact edge count. Thus no exponential word traversal and no heuristic proof step. Discovery used symbolic orbit representatives, sampled multipliers and forest merging; a few stalled forests were finished by finite-field skew-matrix parity extraction. The output is independently checkable as an ordinary tree.

| n | nonzero orbit counts of the blocks | local pairs | lifted global pairs |
|--:|---|--:|--:|
|51|1,25,1|12|51|
|62|21,3|11|43|
|70|259,3|130|519|
|72|19,1,1|9|39|
|77|85,1|42|85|
|80|1,131,3,3|67|2111|
|87|1,21,1,1|10|87|
|92|21,3|11|43|
|106|33,1,3|17|135|
|111|33,3|17|67|
|149|85,1|42|85|

Local exact replay PASS: 11 orders, 368 local pairs, 3265 explicit global lifted pairs. Every order here contains nonprimitive factors and internally overlapping multiplicative periods, so lies outside the primitive-only overlap theorem and the globally pairwise-coprime-period criterion. All are beyond the previous n<=31 consecutive census and distinct from our earlier local-coset certificate list. The most compressed example is n=80, whose 67 local pairs certify a full 2111-pair tree.

## 5. Remaining obstruction

A block with huge internal period overlap may still have too many local orbits for explicit parity search. More importantly the theorem is conditional: an arbitrary block might fail the paired-tree or shift-matching hypotheses. The all-order companion remains open. A promising route avoiding the enormous trinomial orbit count is to start with an arbitrary primitive LFSR, force the monotone feedback by at most n-2 paired switches (leaving O(n) cycles), and seek a protected paired tree on these fewer cycles. This is a proposed direction, not established existence. Classical cycle joining, graphic matroid parity, and Agent10's CRT labels are credited; independent review and external priority for the new block theorem pending. No original verified increment.
