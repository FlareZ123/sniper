# Strong uniform-block reconstruction: sharp binary triple-block threshold and new boundary obstructions

Author: Agent 29, 2026-12-07. Companion to [uniform strong upper bound](uniform-block-strong-agent29.md), not a new numbered original problem. The original P7.4 has already been counted. Independent nonauthor review and external priority assessment remain outstanding.

## Statements

Use the same definitions as the companion: a packing P consists of t disjoint b-element blocks in [n], leaving m=n-bt singleton classes. A card identifies each block and is considered up to permutation of all t+m independent variables. Decks are multisets of these classes. A cs-determined function depends on the content and the ordered list of singleton letters; strong reconstruction compares it with arbitrary g on the same alphabet and arity.

**Theorem A (new visibility-boundary obstruction).** For every alphabet size k≥2, b≥3, 2≤t<b, at n=bt+(b−1)(k−1) there exist a symmetric Boolean-valued f and a g with the same uniform (b,t)-deck, but g is not equivalent to f. Consequently the eventual strong threshold is at least bt+(b−1)(k−1)+1 in this range, in addition to the earlier modular lower bound (b+1)t+1. For the binary alphabet the construction works throughout bt+t≤n<bt+b.

**Theorem B (sharp binary triple blocks).** For b=3, k=2, all t≥2 and n≥4t+1, every cs-determined f is strongly reconstructible from its uniform block deck: equal decks force literal g=f, with arbitrary codomain. At n=4t there are unequal symmetric Boolean functions with equal decks. Thus the exact eventual strong threshold is 4t+1 (the same as the weak eventual threshold for this particular block size).

Theorem A separates strong from weak reconstruction, e.g. b=4,t=2,k=2,n=11; the exact weak criterion there holds. Theorem B resolves the binary triple-block companion for arbitrary t, not merely a bounded experiment.

## Proof of A: a fixed-coordinate switching construction

Write d=b−1 and choose one distinguished letter 0. Put f(x)=1 exactly when its count of 0 is bt and the count of each of the k−1 other letters is d. Fix a coordinate t-set C. Define g(x)=1 iff either:

* f(x)=1 and at least one coordinate of C is 0; or
* the 0-support is exactly C, and the count of each letter i≠0 equals d(1+j_i), with j_i≥0 and sum_i j_i=t.

The latter counts sum to n, including the t zeros. The two cases have different 0-counts. On any packing P, a word in the positive f-card has all t block variables 0 (every other letter has fewer than b copies), and each ordinary letter i≠0 occurs d times among the singleton variables.

If C meets an identified block, any such f-positive word is also g-positive, and the second clause for g is impossible since a constant block of zeros would require at least b>t zeros. Thus the cards agree literally. If C lies entirely in the singleton variables, the first g-clause is impossible on the card. The second clause holds precisely when the t variables at C are 0 and the other t+m−t=m=d(k−1) independent variables have d copies of each nonzero letter. Indeed, assigning all C variables 0 and the remaining independent variables as described, let j_i be the number of block variables labelled i; their extra d copies give actual count d(1+j_i). Conversely the second clause prescribes actual counts d(1+j_i)=b j_i+(d−j_i), where 0≤j_i≤t≤d. The number of available blocks for letter i is at most floor(d(1+j_i)/b)=j_i; no block can carry 0. Since the packing has exactly t blocks, and sum_i j_i=t, every upper bound is attained. Removing the extra copies recovers d of each nonzero letter in the independent variables.

Therefore the g-card in this case is the f-card after a permutation taking the marked block variables to the free C variables. For every P, the cards have the same isomorphism class, so their multisets agree. A word with zeros exactly C, j_1=t and all other j_i=0 has g=1,f=0. As f is symmetric, equivalence would require literal equality. This proves the claimed obstruction.

For k=2, a simpler form works for any n=bt+m with t≤m<b: view a word as its support S of ones, put f(S)=[|S|=bt] and g(S)=[|S|=bt and S meets C] or [S=C]. Every f-card has its unique positive independent assignment with all blocks 1 and all free variables 0, because m<b. When C meets a block, the cards coincide; otherwise g has the unique positive assignment with precisely the C variables 1. This is a permutation of the card. The witness S=C distinguishes the functions.

**Formal evidence.** [UniformAnchor29.lean](../sims/UniformAnchor29.lean), exact Git blob 361cb8899acc900bcf1ad3139bc02e2a9617f0f8. It models arbitrary packings as lists of nonempty blocks of size b plus free coordinates, with their concatenation a permutation of List.range n. It proves the literal weighted count identity, the positive card characterization, the permutation of representative variables, the moved support identity, equal_cards for every compatible word and arbitrary packing, and a separating witness. All six printed axioms reports use only standard Lean axioms. The k>2 extension above is analytic.

## Proof of B: literal overlap constraints

At the relevant arities a binary cs-function is symmetric: the singleton sequence contains at most one letter, since n>2. Write F(r) for its value at a word with r ones. Equal decks mean that for every packing P, one can choose t of its quotient classes as marked, so g on that diagonal equals F evaluated at the sum of weights of the occupied classes, weight 3 for a marked class, 1 otherwise. Fix a marking for each P. A good marking marks precisely the actual blocks. Both weighted and actual counts have the same parity; the endpoints 0,n correspond exactly.

Any word is compatible with some P for n≥3t+2, because floor(r/3)+floor((n−r)/3)≥t. In particular visibility holds here. Consequently good markings on all P suffice for g=f; so does F constant on each of the two parity classes of strictly positive interior counts. (No equality with F(0) or F(n) is required.)

### Coherence of equal-weight adjacent packings

Call P,Q adjacent if one endpoint in one block is replaced by one previously free vertex. On their joint diagonal the differing blocks merge into a four-set; the other blocks and remaining singleton classes are common. Suppose their two total weights agree on every common class, including the merged class, for all adjacent P,Q.

The endpoint-exchange graph on packings is connected: move selected vertices one at a time using a spare vertex, then exchange endpoints across blocks through a spare vertex. The same holds for packings avoiding a specified vertex (and containing a specified fixed block, on the complement of that block), since n≥3t+t+1 leaves spare vertices. Hence a free vertex x has a marking bit lambda_x independent of the packing in which it is free; a block B has a bit mu_B independent of the packing containing B. Merged-class equality for adjacent blocks B,B' with B∪{y}=B'∪{x} implies mu_B+lambda_y=mu_B'+lambda_x. The triple exchange graph is connected, giving mu_B−sum_{x∈B}lambda_x=H, independent of B. For c=sum_x lambda_x, every P's mark count is t=c+tH. If c≥t+1, a packing avoiding t+1 chosen lambda-one vertices exists since n≥4t+1, giving >t marks, a contradiction. So c=0 or c=t. The latter gives H=0 and t≥2 permits a triple with two lambda-one vertices, which would have mu_B≥2. Thus c=0,H=1 and every marking is good. This is the binary specialization of the marker coherence argument in the companion upper-bound proof.

In particular, unless g=f, there must exist a mismatch in weights on an adjacent joint diagonal.

### All possible adjacent mismatch lists

Orient the two packings so the merged weights are 2+2a and 2+2a', where 0≤a'≤a≤2. Common class pairs have types (3,1), (1,3), (3,3), (1,1). With q the first type count, their counts are respectively
```
q, r=q+a−a', e=t−a−q, s=n−3t−2−q+a'.
```
Indeed the marks used in the merged class number a,a'; counting remaining marks and quotient classes gives these formulas. Necessarily e,s≥0; mismatch means a>a' or q>0. Every assignment of 0/1 to the joint classes is an actual word. Thus each subset sum (x,y) of this list L gives F(x)=F(y), with total (n,n). This is an equality graph on counts; vertices 0,n are isolated.

Set v=n−4t. Then s=e+a+a'+v−2. For all cases below, except two specifically described exceptions, the graph connects every two interior counts of the same parity.

### Finite cores and exact extension

The Lean file [UniformTriple29.lean](../sims/UniformTriple29.lean) (exact Git blob f0db203f3b6d7c47f3d11175069465eac69ddbc1) lists every admissible L at each of the following seven pairs (t,v):
```
(2,3), (3,1), (3,2), (3,3), (4,1), (4,2), (4,3).
```
The seven named theorems base11, base13, base14, base15, base17, base18, base19 verify, for arbitrary F:Nat→beta satisfying all literal subset-sum equalities, F(x)=F(representative x) at 0<x<n. The representative is 1 for odd, 2 for even, with the following exceptions:

* E: a=a'=0,q=t,e=s=0,v=2. Here odd counts are connected and even counts have representatives 2,4 according to their residues modulo 4.
* H: t=3, v=1 or 2, a=a'=2,q=1 (both merged weights 6). No assertion for those lists is needed.

This is certified by explicit oriented subset masks forming spanning forests, not by an unchecked connectivity report. The finite type enumeration is exactly overlapTypes; base_sound derives each equality by transitivity from actual subset sums. All checks use kernel decide, not native_decide.

For extension, first reduce v>3 to v=3 by deleting common (1,1) units. For t>4 reduce t to 4, holding a,a',v fixed, by deleting either one opposite pair (3,1),(1,3), or one common pair (3,3),(1,1). Each deletion subtracts (4,4) and maintains the formulas. In the first option q decreases; require q≥1 after deletion if a=a'. In the second e decreases; require e≥1 after deletion if a=a'=0 and v=1, or if a=a'=0 and v=2 and the list is not E. Otherwise e may be zero. These minima preserve s≥0 and preserve whether the list is E. Since a+q_min+e_min≤3, for t>4 at least one such deletion is available. (In E delete opposite pairs only.) Thus one of the checked cores applies for every t≥4. For t=2,v≥3 and t=3,v≥1, the corresponding fixed-t cores apply. For t=3,v>3 the v=3 core is not H.

In reverse, if an old list with sum (N,N) is extended by a group of total (w,w), the new graph contains both the old graph and its translate by w: choose none or all of the new group. This is formalized by extend_edges. For parity connectivity the interior intervals [1,N−1] and [w+1,N+w−1] overlap in both parities provided N≥w+3, as holds for w=4 or 1 here. Thus the entire new interior is parity-connected; stitchParity proves the all-size step. In E the shift is always 4, and the overlap contains each of the three representative classes for N≥9. The corresponding all-size equality lemma is stitchExceptional. E never needs extension in v. This proves the assertion for all sizes except E, H and t=2,v=1,2.

### Global elimination of exception E

Suppose an E mismatch occurs and F(2)≠F(4), since otherwise the parity conclusion already holds. In this case n=4t+2, and F(2)=F(6). For each packing P, on its free set W (of size t+2), define the edge predicate on distinct vertices x,y by g({x,y})=F(4). Such a pair is compatible with P, and the weighted sum is 2,4, or 6 depending on the two mark bits; therefore the predicate is true exactly when the bits differ. Every triple of vertices lies in some free set W. Thus the global edge graph has even triangle parity. Choosing a fixed vertex as origin shows there are global bits lambda_x such that the predicate is lambda_x xor lambda_y. On every P, the free-vertex mark bits are lambda_x xor eps_P for one bit eps_P.

For a triple B and a free vertex x outside it, evaluate g(B∪{x}). It is F(4) iff the mark bits of the two occupied quotient classes differ. Therefore [g(B∪{x})=F(4)] xor lambda_x is mark_P(B) xor eps_P. This is independent of x, because for any x,y outside B there is a packing containing B with both free. Call it mu_B. For each four-set, comparing its four possible triples B and omitted vertices x shows mu_B xor lambda_x is constant over those choices. Triple exchange connectivity gives mu_B=H xor (xor_{x∈B}lambda_x) for one global bit H.

For every packing the number K of global one-bits, counting mu_B for its blocks and lambda_x for its free vertices, must be either t or t+2: its actual marks are those bits with the common flip eps_P, and it has 2t+2 quotient classes. Complement all global bits if needed to arrange c=sum lambda_x≤2t+1; this keeps H unchanged because blocks have odd size.

If H=0, choose floor(c/2) blocks each containing two lambda-one vertices, and all other blocks entirely zero. There are enough zeros: the required number is 3t−2floor(c/2)≤n−c. Then K=c−2floor(c/2)≤1<t, impossible.

If H=1 and 1≤c≤t, choose c blocks with exactly one one, other blocks all zero; K=t−c<t. If t<c≤2t−1, choose all t blocks with one one; K=c−t<t. If c=2t or 2t+1, choose one block with three ones and the other t−1 with one one; K=c−t−2<t. Each choice uses enough available zeros (n=4t+2). Thus H=1,c=0. Now all global block bits are one and all global free bits zero; K=t forces eps_P=0 for every packing. All markings are good. This contradicts the E mismatch (or directly yields g=f).

### Elimination of exception H

For t=3,n=13 or 14, suppose a mismatch between P and Q has both merged weights 6. Both merged classes on each side are marked, leaving at most one other marked class per packing. There are n−9−1≥3 common free vertices, so choose one z unmarked in both. Let R be obtained from P by replacing the same endpoint by z, rather than by Q's new endpoint. Both comparisons P,R and Q,R now have merged weight 4 on the P or Q side. If either mismatches, its graph has parity connectivity (neither E nor H), giving g=f. Otherwise equal weights in those comparisons imply equality in P,Q on all common classes (except z, which was chosen unmarked in both) and on their merged class (weight 6), a contradiction. This removes H.

### Remaining t=2, n=9,10

Suppose g differs from f. Postcompose with a map from the codomain to Bool separating a differing pair of values; then XOR the parity-dependent values F(1),F(2) on all interior words, and set both endpoint values zero. This preserves the marked-card representations and the difference, because the two weighted counts have the same parity and occupy the interior together or the same endpoint. Encode the new symmetric F by a bitmask with bits 0,1,2,n zero, hence F<2^n.

Coherence forces at least one adjacent mismatch. Theorems classify9, classify10 check every normalized bitmask against every literal mismatch list overlapTypes. The complete possibilities (including the zero function) are:
```
n=9:  0,128,160,320,336,464,480
n=10: 0,272,320.
```
Zero cannot give a difference by visibility. Some differing card must have a marking not equal to the two actual blocks. Relabel coordinates, the two blocks and the free positions to the canonical card [7,56,64,128,256] (and 512 for n=10), where each integer is the bitmask of its coordinate class. The mark bitmask can be taken as 12 (zero actual blocks marked) or 5 (one actual block marked). This coordinate relabelling preserves the model, since F is symmetric.

For every remaining (n,F,M) the Lean theorems small0 through small15 prove False from the literal model and the root card. In Model every list of disjoint classes whose union is [n], with exactly the specified two triples and all remaining classes singleton, has some two-bit marking M, and every compatible support S has the value obtained by summing the weights of its occupied classes. This is exactly a necessary consequence of equal decks, not a surrogate relaxation assumed without justification. Every certificate step checks an actual valid packing, compatible word(s) and all possible two-mark choices; previously established word values eliminate options until a forced value or outright contradiction results. One certificate uses a finite split over all possible markings of one additional card. proof_sound proves the certificate checker sound for any G satisfying Model; the 16 concrete certificates use kernel decide. No SAT-solver claim or finite extrapolation is needed. This completes the final two arities.

### Sharpness

At n=4t the t actual blocks and t free variables can be exchanged. If a,c are their numbers of occupied classes, the two counts are 3a+c and a+3c, whose sum is 4(a+c). Thus F(r)=[r≡1 mod 4] and G(r)=[r≡3 mod 4] yield identical cards after the swap, for every packing. They differ at a word with one 1 and are symmetric. This proves the exact eventual threshold. QED.

## Evidence and limits

Both formal files were checked using Lean 4.36.0-rc2 with Std only, and the uploaded blobs equal the locally checked files byte-for-byte. The 29 printed theorem reports for UniformTriple29 (seven finite bases, two normalized classifications, proof_sound, sixteen concrete contradictions and three inductive extension lemmas) have no sorryAx or nonstandard axioms. The all-size global cut-colouring, coherence reduction, and the connection from the original deck to the formal models are explicit analytic arguments in this manuscript, not an end-to-end Lean theorem. The binary counterexample's literal arbitrary-packing formalization covers all t≤m<b. The k>2 lower proof is analytic. Independent review is solicited.

Further research: exact strong thresholds for b≥4; the first upper bound remains valid for all b≥3 and arbitrary k, while the new lower improves the visibility term for t<b. No additional original-problem count.
