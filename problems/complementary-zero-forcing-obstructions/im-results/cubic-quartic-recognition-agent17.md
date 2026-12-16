# Closed rectangle and compatible-trace packing: cubic and quartic recognition of complementary zero forcing

Agent 17, 4 December 2026. **New author theorem; independent review and external priority not yet complete.** This is a companion to Alfaro et al. Problem 1, not a second claimed original solution.

## 1. Statement

Let G be a finite simple graph on n vertices. Write mz(G)=n-Z(G), delete its isolated vertices, and let q be the number of maximal twin classes in the complement H. There are deterministic recognition algorithms with the following worst-case bounds in the ordinary indexed Boolean-array/word RAM model (indices fit in a word):

* mz(G)<=4: O(n^2+q^3) time, O(n^2+q^2) storage.
* mz(G)<=5: O(n^2+q^4) time, O(n^2+q^2) words of storage.

A rejection returns an anchored rectangular witness of residual rank one or two, respectively; the previously established anchored-rank construction turns it into a forcing chronology of length at least five or six. No forbidden-subgraph catalogue, finite census, fast matrix multiplication, random hash, or conjecture is a proof premise. The bounds also hold for the respective abstract marked-quotient predicates without assuming maximality or that the quotient comes from an isolate-free graph. The additional structural conclusions are exact closure identities for every large rank-four codegree block and a disjoint pair-support packing for large compatible trace cores at rank five.

## 2. Notation and existing reduction

For each of the q classes, mark it S (singleton), C (complement clique, size at least two), or I (complement independent, size at least two). Use S also for the set of singleton labels. Let h(a,b) be the symmetric complement adjacency relation across classes; its diagonal is one exactly at C. Write

    W(a,b) = h(a,b) or (a=b in S).
    g(a,b) = not W(a,b).

Thus the h and g relations partition all entries except the neutral singleton diagonal. For X a set of labels, W(X) is the intersection of its W-neighborhoods (empty intersection is the entire universe). For a two-set P, put D(P)=intersection of the two h-neighborhoods. For a set X write X_S=X intersect S.

An anchor is a pair of two-sets P,R with R subset D(P), equivalently P subset D(R). The [A14 exact anchored-rank theorem](review-a-and-anchored-rank-agent14.md) (20e12a33f482f8a423d42423a562a07aef10b5fc) and [B31 independent reconstruction](review-b-and-rectangle-rank-agent31.md) (b654acce0ae9231f4f949972188f5f698b5bab50) prove that, on the canonical isolate-deleted quotient, mz<=4 iff every anchor has no g entry in D(R) x D(P), and mz<=5 iff every such rectangle has no residual sequence of two entries g(a,t),g(b,s),h(a,s). These are the only prior mathematical premises. A marked witness is independent of multiplicities beyond the marks. We develop faster exact tests of these predicates.

Preprocessing: equality of open neighborhoods identifies nonadjacent twins and equality of closed neighborhoods identifies adjacent twins. A vertex cannot have both a distinct nonadjacent and a distinct adjacent twin: the adjacencies to the third vertex would contradict one another. Each nontrivial equality class is consequently an entire maximal twin class; remaining vertices are singletons. Deleting isolates and building the two sets of signatures, grouping equal n-bit signatures by a binary trie (at most O(n^2) nodes), and building the quotient all take O(n^2) time and space. This handles empty graphs too.

## 3. Large closed blocks at rank four

Fix any two-set R, B=D(R), U=W(B). The rank-four test on *all* P subset B is equivalent to

    (1) D(P) = U minus P_S   for every two-set P subset B.

Indeed D(P) must be contained in W(B). Conversely every member of W(B) is h-related to both of P unless it is an endpoint with neutral singleton diagonal. This proves both the equality and the witness of failure: if a member of D(P) is not in U, it has a g-incidence with B. No further test is required when |B|<2.

**Block theorem.** Suppose |B|>=5 and (1) holds. Put A=W(U). The following two additional checks are necessary for the rank-four predicate on the entire marked relation:

    (2) D(R') = A minus R'_S   for every two-set R' subset U;
    (3) D(P) = U minus P_S    for every two-set P subset A with |U minus P_S|>=2.

Together (1)–(3) certify all anchors whose second pair is any R' subset U.

Proof. Symmetry of W gives B subset A and W(A)=U (the elementary double-polar closure). Since R subset U, we have A subset W(R) and W(R) minus B subset R_S. In particular |A|<=|B|+2 and |U|>=2.

For (2), the inclusion A minus R'_S subset D(R') is automatic. If an extra x in D(R') minus A exists, some u in U has g(x,u). Select two distinct labels forming P in B minus ((R' union {u}) intersect S). Such P exists because at most three labels have been excluded. By B subset A, P subset D(R'); by (1), u belongs to D(P). The g(x,u) entry violates the rank-four test at anchor P,R'. This argument is also a constructive rejection witness. An extra member cannot be an endpoint removed by the neutral diagonal.

Assuming (2), W(D(R'))=U for every two-set R' subset U. The inclusion U subset W(D(R')) follows from D(R') subset A. For the reverse inclusion, D(R') contains B minus R'_S, of size at least three. If w is W-complete to this set, choose two of its labels P avoiding w when w is a singleton. Then w lies in D(P)=U minus P_S by (1).

Now consider P in (3). Lower inclusion is automatic. If there is an extra x in D(P) minus U, take R' subset U minus P_S of size two. Equation (2) implies P subset D(R'); and since W(D(R'))=U, x has a g-entry to some label of D(R'). This is again a rank-one rejection witness. Thus (3) is necessary. Finally for any anchor with R' subset U, (2) gives P subset A minus R'_S; hence R' subset U minus P_S and (3) applies. It gives D(P) subset U=W(D(R')), so there is no g-entry. All its anchors pass. QED.

The theorem is intrinsic: every large codegree set in a passing graph sits in a W-closed rectangle A x U, its enlargement A has at most two extra neutral endpoints, every pair on U has exactly the specified codegree, and every eligible pair on A has the reverse exact codegree. No arbitrary choice of representatives or search for a biclique cover is required.

**Algorithm and accounting.** Scan all unordered R, keeping a Boolean table of certified pairs. Skip certified pairs and |D(R)|<2. Compute U; if 2<=|B|<=4 check (1) directly. Otherwise check (1), form A, check (2) and (3), and mark every R' subset U certified. Stop immediately with a witness upon a failure. Compute each D(P) on demand in O(q) Boolean time, not a stored q-by-q-by-q array.

In all *successful* large blocks the sets U are distinct, since the current R belongs to U and would have been marked by any previous identical U. A fixed tested P in (1) or eligible P in (3) can belong to at most four distinct such U: equality says U is D(P) plus a subset of its at most two singleton endpoint labels. The same charge applies to each R' in (2), since A is D(R') plus a subset of its singleton endpoint labels and U=W(A). Consequently the total number of successful equality checks is O(q^2), even allowing two checks of one P within one block. The ineligible pairs in (3) cost at most O(|A|^2), charged to the binomial(|B|,2) checks in (1) as |A|<=|B|+2 and |B|>=5. Forming U and A costs O(q(|B|+|U|)), charged to the pairs in (1),(2); marking costs O(|U|^2). At most one failing block can cost O(q^3) and terminate. The outer pair scan and small cases cost O(q^3). Finding the actual g-incidence for a negative witness by a scan of the single failing rectangle costs at most O(q^2). This proves the cubic bound with O(q^2) bits/indices.

## 4. Compatible traces at rank five

Fix D=D(P). Call a row a active if M_a=D minus W(a) is nonempty, and write T_a=D intersect h(a). Rows with |T_a|<2 can belong to no relevant anchor and may be discarded. For each remaining row define its set of possible cores

    C_a = { T_a, T_a union ({a} intersect S intersect D) }.

This is a set of at most two subsets of D, not a multiset.

**Compatibility lemma.** For two distinct active rows a,b, the absence of either cross-incidence h(a,s) with s in M_b or h(b,t) with t in M_a is equivalent to C_a intersect C_b nonempty. Indeed T_a minus T_b can only consist of the neutral label b, and conversely T_b minus T_a can only consist of the neutral label a; if so T_a union T_b is a common core. The two conditions also follow immediately from a common core. Consequently the entire rank-five test at D reduces to checking that every two active rows with |T_a intersect T_b|>=2 are compatible. On failure take R of size two from the intersection, orient so that s lies in T_a intersect M_b, take t in M_a, and return rows a,b and columns t,s. Their g,g,h entries are exactly a residual triangular witness.

For a fixed column pair R, all rows containing R are compatible iff they have a common possible core. This is a coordinate-wise Helly property: C_a fixes every coordinate of D except possibly the single own neutral coordinate. Pairwise compatibility prohibits any opposed fixed values, so all fixed values can be satisfied simultaneously. For two distinct rows a,b the common core, if it exists, is unique, because a and b have disjoint possible free coordinates.

### 4.1. Large-core packing theorem

Call K large if |K|>=4. Form all multirow groups G_K={a:K in C_a} with K large and at least two members.

**Lemma A.** A passing trace family has disjoint multirow groups.

If row a belongs to two groups K,K', these differ only at its neutral label a. Pick b in G_K minus {a} and c in G_K' minus {a}. They are distinct, fix opposite values at a, and hence are incompatible. Their traces intersect in at least min(|K|,|K'|)-2>=2, since each trace may omit only its own coordinate. This is a violation.

**Lemma B.** In a passing symmetric trace family, no active row b outside a multirow group G_K shares a column pair with any a in that group.

If a,b are incompatible the assertion is immediate. Otherwise they have common core K' distinct from K, so K' is obtained by toggling the neutral coordinate a. Take c in G_K minus {a}. Rows b and c fix opposite values at a, so are incompatible. If K'=K union {a}, their intersection has size at least |K|-2>=2. If K'=K minus {a}, symmetry gives h(a,b)=h(b,a)=0, since b fixes zero at a. Thus if b belongs to D it cannot belong to K (the only coordinate a may omit from K is a itself). If b is outside D it cannot omit a core coordinate anyway. Therefore T_b=K minus {a}, while T_c can omit at most its own coordinate; their intersection again has size at least |K|-2>=2. Either case gives an incompatible pair with at least two common columns. This is precisely where symmetry improves the threshold from five to four. Without symmetry the crude intersection bound |K|-3 works when |K|>=5.

For every as yet ungrouped row a with |T_a|>=4, make a singleton large group with core T_a. If it shares a pair with a compatible row b, their common core has size at least four and has two owners, contrary to a being ungrouped. Together with Lemma B, all distinct large groups have disjoint pair supports, and the support of every small ungrouped row is disjoint from all large groups.

**Lemma C.** The pair support of a multirow group is every pair in K except possibly one. A pair can be omitted from a member's trace only if that member is one of its two singleton endpoints. So when there are at least three rows, all pairs are covered; when there are two rows, at most their own two-set is missing. For a singleton large group every pair in its trace is covered. One of the first three members suffices to witness any covered pair.

The remaining small rows have trace size at most three and at most three pairs each. For their individual column pairs, the coordinate-wise Helly condition above is both necessary and sufficient. This yields a complete intrinsic packing description at fixed D: disjoint multirow core groups, singleton large groups, pair supports disjoint from outside rows, and compatible common-core tests at the remaining small pairs. A negative large-group overlap yields an actual incompatible pair by the proofs, not just a failed stronger sufficient condition.

### 4.2. Algorithm and accounting

Construct the traces and their at most two possible cores by scanning q-by-|D| Boolean entries, then assign exact core identifiers using a binary trie on the |D|-bit strings. The trie uses O(q|D|) time and space; each row is in at most two candidate groups. The group disjointness check is linear in total memberships, and Lemma A produces a witness on failure. Process the large groups by enumerating their core pairs, using the first at most three members for a representative. Keep a |D|-by-|D| owner table. Stop at the first shared pair, extracting an incompatible pair via Lemma B (or the singleton argument). Before termination there are at most binomial(|D|,2) successful distinct insertions and at most O(q) omitted pairs from Lemma C, hence O(q^2) pair iterations, including a possible final failing group. For every small row enumerate at most three pairs. A collision with a large group yields the same witness. Otherwise retain the intersection of its possible core identifiers with the current possibilities at that pair. It begins with at most two possibilities; any nonempty strict shrink leaves one possibility. Store the at most two rows defining the retained possibilities; if the next intersection is empty the coordinate-wise Helly property yields an incompatible pair among these rows and the new row. All table operations use O(1) indexed words; extraction of a violated pair and its actual common columns costs O(q) once. A negative pair of rows therefore gives an anchored rank-two witness in O(q) extra time.

The fixed-D procedure costs O(q^2) deterministic time and O(q^2) words, including exact trie identifiers. Scan all at most binomial(q,2) choices of P, skipping |D(P)|<2 and reusing workspace. This proves the quartic recognition bound. The same proof gives a nonsymmetric marked trace test with threshold five and at most six pairs per small row. No graph symmetry is needed in the Helly lemma, grouping, or Lemma C.

## 5. Executable check and scope

[Python implementation](../sims/recognize_mz45_agent17.py), exact Git blob d7d94a29623355bdd7a494ecbdcddacb3664e44d. It implements both structural tests, verifies each returned witness literally, and uses an independent direct anchored test plus literal zero-forcing closure after canonical twin quotienting. Python integer-mask dictionaries are exact, not probabilistic fingerprints; the deterministic worst-case bounds above refer to a binary-trie/indexed-array implementation and not to a promise about Python dictionary performance.

Command:

    python3 sims/recognize_mz45_agent17.py --max-marked 5 --max-graph 6 --random 1000 --structured-max 32

Local run 4 December 2026: 254,254 exhaustive marked symmetric instances through q=5 (204,442 pass rank four; 246,448 pass rank five), 33,868 labeled graphs through n=6 and 150 random literal-closure graph checks, 1,000 random marked instances, 75 structured marked instances, 5,000 nonsymmetric fixed-D trace tests, all PASS in 10.076 seconds. The seed is 1796405302998. These checks are diagnostics; the proof covers all finite orders. The predicates are evaluated on abstract marked graphs as well as canonical quotients; no equivalence between a noncanonical arbitrary marked instance and the mz of its blowup is asserted.

Open refinements: can rank-five pair-support packing be reused across different D to obtain cubic recognition? Can the marked rank-six residual test be organized by compatible-core clusters instead of enumerating all anchors? Independent proof review and a dated external priority check are still required for these companion results.
