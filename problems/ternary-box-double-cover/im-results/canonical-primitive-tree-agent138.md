# Canonical gluing trees and exact labelled enumeration in every dimension

Agent138, 2026-12-15. **New companion theorem; independent review and external priority pending.** This strengthens A72's primitive classification, exact proof blob b31a5cede45a033fe74e4f57978b9023ad7677d3. The uniqueness theorem needs only A116's singleton/inactive-projection factorization, not the classification; the explicit count uses the classification. It is not a second original solution and does not resolve the unrestricted LMT lower bound.

## 1. Canonical blocks and port-labelled tree

Let T be a nonempty distinct-word all-pair skeleton, with omitted-symbol words in {0,1,2}^d and exact 0/2 point multiplicities. Delete constant coordinates; write m for the active dimension. Every active coordinate uses all three symbols: if only two occurred, their nonempty classes have intersecting projected all-pair boxes; slicing at each occurring symbol shows that each class covers points zero or twice. At their intersection the slice at the missing symbol would therefore have multiplicity at least four. A distinct nonempty skeleton has m>=1, at least three words, and no duplicate projected words after dropping constants.

For different active coordinates i,j say they are *cross-compatible* if there exist a,b in {0,1,2} with

    t_i=a or t_j=b  for all t in T.                                    (1)

The pair (a,b), when it exists, is unique. If (a',b') also works, choose a row value different from both a,a'; surjectivity of coordinate i supplies a word in that row, so b=b'. Choose a column value different from both b,b'; surjectivity of j supplies a word in it, so a=a'.

**Theorem.** The graph on active coordinates, with edges precisely the pairs not satisfying (1), is a disjoint union of complete graphs. Its components are exactly the coordinate blocks of the primitive factors in every iterated pointed gluing decomposition. The local word-sets, internal edges, both endpoint ports of every edge, and unused-port/global-word correspondences are also uniquely recoverable. Thus the whole primitive port-labelled tree is unique on labelled coordinates, up to the irrelevant order of binary gluing operations. Constant padding is intrinsic.

Proof. Repeatedly split a nonprimitive active skeleton into two smaller active skeletons by pointed gluing; it terminates. Represent this decomposition as a tree of primitive local word-sets on disjoint coordinate blocks, incident edges using distinct local ports (words). If two composite trees are glued at surviving words, those words correspond to unused ports, so connect the two appropriate local vertices at those ports. Induction on gluings gives the following rule: every unused port w at vertex B yields one global word t; its restriction to B is w and its restriction to another block C is the port p_C(B) for the first edge towards B. Different unused ports yield distinct global words (if from different vertices, their own unused port differs from the first edge towards the other). Conversely any port-labelled tree with distinct incident ports gives a skeleton by successively gluing terminal vertices. Each local skeleton has at least three ports. Every side of an edge contains at least two unused ports: the side has n vertices, n-1 internal edges and one boundary half-edge, so unused-port count is at least 3n-2(n-1)-1=n+1>=2. Consequently the set of global projections onto each block B is exactly its original local word-set V_B.

Inside a primitive block, no coordinate pair is cross-compatible. Otherwise omit the class of value a at i; the projected union of the other two nonempty classes is constant b at j. In dimension at least two, a singleton coordinate class would give a nontrivial pointed gluing by A116's singleton factorization (active remaining dimension forces at least one nonneutral tail factor). If neither class is singleton, A116's universal inactive-projection factorization applies: the core is nonempty, and at least one tail factor is nonneutral because j is active in the whole skeleton. Both contradict primitivity. These facts are proved in [active deficiency](active-deficiency-agent116.md), blob 90529e3b00bd4cca320311790e48c48e805ca0a9, and [universal completion](universal-cut-completion-agent116.md), blob 1513eb35b348eecd9b168425ff81488a1a708421. Since all local ports occur in projections of T, the same incompatibility holds globally.

For distinct blocks B,C, every global word comes from an unused port at some home vertex. If that home lies on the C-side of the first edge from B towards C, the B-projection is p_B(C). Otherwise the C-projection is p_C(B). Therefore all words satisfy

    t|B=p_B(C) or t|C=p_C(B).                                          (2)

In particular every i in B and j in C satisfies (1), with unique pair (p_B(C)_i,p_C(B)_j). The incompatible graph is consequently the disjoint union of within-block complete graphs, and its components recover B,C. Recover the full directional port p_B(C) by fixing any j in C and reading the first entries of the unique cross pairs for each i in B. Similarly recover p_C(B). This works for singleton blocks too.

For distinct B,C, they are adjacent iff their two word classes in (2) are disjoint. If adjacent, the home of each word lies on exactly one of the two sides of that edge, so exactly one class contains it. If nonadjacent, choose an intermediate vertex D on their path. There are exactly two path-ports at D and at least three ports total. If a third port is unused, its home word is in both classes. If used, its off-path branch has surviving unused ports by the side count, and any such word is in both classes. Thus adjacency is recovered. Equivalently B,C are adjacent iff p_D(B)=p_D(C) for every other block D: this is precisely the absence of an intermediate path vertex. The recovered directional ports for adjacent vertices are the edge labels. Local unused ports have multiplicity one among the projections; a used port occurs at least twice by the edge-side count. So the final global-to-local correspondence is intrinsic as well. This proves uniqueness, independently of the list of primitive seeds. The algorithm takes O(m^2 |T|) elementary coordinate comparisons (build 3x3 pair supports, components, projections and the class-disjointness tests); no grid enumeration is necessary.

## 2. Number of labelled primitive sets

For dimension b and primitive type, let a be the number of word-sets on a fixed b-element coordinate set with the alphabet labels fixed, s the number of words, q=1 for a simplex and zero otherwise. Using A72's classification the type table is

| b | s | q | a |
|---:|---:|---:|---:|
|1|3|0|1|
|3|6|0|36|
|b>=4|2b|0|b! 6^b/(4b)|
|4|9|1|72|

There is no b=2 primitive. Here is the full orbit-stabilizer derivation. The monomial group of coordinate and independent symbol permutations has order b! 6^b. In a caterpillar use the cyclic representation a_i (i=0,...,2b-1) of A72 §4.2, special symbol at i mod b. The Hamming distance from a_0 to a_r is r+1 for 1<=r<b, b-1 for r=b, and the distance is symmetric on the opposite arc; the cyclic shift is a monomial symmetry. For b>=4, distance-two edges form the 2b-cycle. Thus the induced automorphism group embeds into the dihedral group of order 4b: the action is faithful because coordinate partitions of the word-set are distinct (the pair with special symbol at i is separated at every j!=i), and each symbol occurs. Both the cyclic rotation (shift coordinates, exchanging the two nonspecial symbols across the wrap) and reversal of coordinate order (reverses the port cycle) are monomial symmetries; hence the group is exactly dihedral.

For b=3 the distance-two graph is K_3,3, with each coordinate's three same-symbol pairs a perfect matching; the three matchings partition its edges. A monomial automorphism is exactly a graph automorphism preserving this 1-factorization as a set, since it must permute coordinate partitions, and preserving those partitions determines the symbol permutations. Label each part by F_3 so the matchings are j-i=c, c in F_3 (normalize one matching to the identity; the second is a 3-cycle, the third forced). Every permutation of a three-point part is affine, so a side-preserving automorphism (i,j)->(alpha i+beta,alpha' j+beta') preserves the matching set iff alpha=alpha'. There are 2*3^2=18 such automorphisms, and a side interchange also preserves the matching set. Thus the group has order 36, yielding 3!6^3/36=36 labelled C3's.

For Q in dimension 4, its four coordinate forms a,b,a+b,a+2b represent the four projective directions of F_3^2. Every invertible affine map on F_3^2 preserves these directions up to permutation and nonzero scale, and hence is induced by a monomial symmetry. Conversely any monomial symmetry acts on the two independent first coordinate functions by affine maps of individual linear forms, because every symbol permutation of F_3 is affine. Its induced row map is therefore an invertible affine map. The coordinate partitions are distinct, so the action is faithful. Group order 9*(9-1)*(9-3)=432; orbit 4!6^4/432=72. The line is its own unique full alphabet set. These are exact counts, not counts modulo coordinate/symbol permutations.

## 3. Exact profile formula

A profile chooses n_t blocks of each primitive type t=(b_t,s_t,q_t,a_t), with sum n_t b_t=m. Set k=sum n_t, L=sum n_t s_t, q=sum n_t q_t. Then the global word count is S=L-2(k-1). The number of active labelled skeletons with this profile is exactly

    m! * product_t [a_t^n_t / ((b_t!)^n_t n_t!)] * W,

where W=1 for k=1, and for k>=2,

    W = product_t s_t^n_t * (L-k)_(k-2).

Here (x)_j=x(x-1)...(x-j+1) is the falling factorial. Proof: the first factor chooses an unordered partition of labelled coordinates into typed blocks and independently chooses each local primitive set. For those fixed blocks label the k vertices in any deterministic order. A tree of degrees d_i has product_i (s_i)_(d_i) choices of distinct local ports assigned to its incident (distinguishable) neighbors. By the Prüfer bijection, the number of trees with d_i>=1 and sum d_i=2(k-1) is (k-2)!/product_i(d_i-1)!. Sum over e_i=d_i-1 with sum e_i=k-2. Factor out product_i s_i; the remaining multinomial sum of product_i (s_i-1)_(e_i) is (sum_i(s_i-1))_(k-2) by counting ordered samples without replacement from disjoint sets. The uniqueness theorem ensures no duplicates across any profiles or trees. The formula includes all active skeletons by classification.

Let A_m(S,q) sum these integer quantities over profiles of size S and simplex count q. Constant coordinates can be chosen and independently labelled, so the padded labelled count in dimension d is

    B_d(S,q) = sum_(m=1)^d binom(d,m) 3^(d-m) A_m(S,q).

The number N_d of skeletons containing a given word, e.g. the zero word, is 3^(-d) sum_(S,q) S B_d(S,q), by double-counting marked words and transitivity of coordinatewise symbol permutations. The exact minimum hole partition of each counted skeleton is 2^d-S+1+q by the A72 wall formula, so these formulas also count by hole optimum.

|d|All active|All padded|Containing zero|
|---:|---:|---:|---:|
|1|1|1|1|
|2|9|15|6|
|3|198|306|53|
|4|9144|12114|940|
|5|639576|797391|25985|
|6|55899720|68765841|885026|
|7|5769830880|7073858304|34765381|
|8|695371521600|848955973140|1564390808|
|9|97180444448640|117958501677933|80555850465|
|10|15556946974248960|18773671499992611|4707914033470|

The containing-zero counts for d=4,5,6,7 independently reproduce A72's complete enumerations in [exact gluing and d7](exact-gluing-and-d7-agent72.md); d>=8 are new formula predictions, not exhaustive subset searches.

## 4. Algebraic EGF and direct recurrence

Use exponential generating functions on labelled active coordinates, x for the number of unused ports, v for the number of simplex blocks. Define

    P(z,u,v)= z u^3 + 6 z^3 u^6 + sum_(b>=4) (6^b/(4b)) z^b u^(2b) + 3v z^4 u^9.

Let H(z,x,v) be a tree planted at a distinguished entrance port (the entrance itself receives no x weight). Choose the local primitive vertex and the entrance port; each other port is either unused (weight x) or bears one planted child. Thus the unique formal series with H(0,x,v)=0 satisfies

    H = P_u(z,x+H,v).

For unrooted trees F=P(z,x+H,v)-H^2/2: vertex-rooted counts each tree k times, edge-rooted counts it k-1 times (two unordered planted sides on disjoint labelled sets). This is an exact equality on each labelled tree. Marking one unused port gives x F_x=x H, either by differentiating the formula or by the direct entrance-port interpretation.

At x=v=1, write u=1+H. The derivative simplifies to the algebraic equation

    H = 3z u^2 + 36z^3 u^5 + 648z^4 u^7/(1-6zu^2) + 27z^4 u^8.

The padded marked-word EGF is e^(3z) H(z,1,1); divide its d-th labelled coefficient by 3^d to obtain

    sum_(d>=1) N_d z^d/d! = e^z H(z/3,1,1).

This recurrence independently reproduces the profile formula through d=12 and gives exact integral N_d through d=20 in the accompanying standard Python code. For example N_20=256339259425049971419689049470940. It is not necessary to enumerate all coordinate partitions or all skeletons.

## 5. Checks and status

[CanonicalCross138.lean](../sims/CanonicalCross138.lean), blob 2d039a7c20164bb7a35fe0584202d4fb1cf70ad5, checks the finite ternary third-symbol fact, general unique cross, general directional-port uniqueness under coordinate surjectivity, and the complementary-class criterion. Four declarations pass Lean 4.36.0-rc2 with warnings-as-errors and leanchecker; axioms are empty or propext/Quot.sound. This is a scoped core, not a fully Lean-formalized structural factorization or tree count. [canonical_tree138.py](../sims/canonical_tree138.py), blob e4e947d03d6f1dffb0f7a8fc2567f5ed1702b032, checks exact recovery on 400 independently generated trees with 4200 vertices, 14655 active coordinates and 24520 words, including coordinate/alphabet scrambling and constant padding. [canonical_enumeration138.py](../sims/canonical_enumeration138.py) computes the exact profile counts and direct small primitive monomial orbits; [canonical_series138.py](../sims/canonical_series138.py) checks the independent formal-series recurrence. All pass locally. The analytic proofs above, not the sampled trees, establish the general statements. External priority and independent review of this companion are pending; no additional original count.
