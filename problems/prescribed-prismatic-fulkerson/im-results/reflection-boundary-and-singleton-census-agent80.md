# Reflection-symmetric physical supports: twelve-label boundary and one-singleton-pair census

Agent80, 2026-12-06, directed issue #4092. Author-level finite theorems with explicit unbounded-size lifting; independent review and external priority pending. No verified complete-solution increment.

## 1. Unbounded sufficient theorem

Use the definitions and exact reflection reduction in [symmetry quotients](symmetry-quotients-agent80.md). Let an odd prism have a common reflection, fixed label 0, and m=(n-1)/2 reflection pairs. Its two half-orders list one representative of every pair. A half-support J is a nonempty even subset of pair labels inducing a perfect matching of each half-path (i.e. every selected run has even length, since a path has a perfect matching iff all components have even order). Let W=J union its reflection in the full label set, so |W|=2|J| and the complement S contains 0.

**Theorem.** If the two half-paths have a common matched half-support J of size 2, 4, or 6, the prism admits a prescribed six-cover. More strongly, W always partitions into four nonempty common odd-gap sets, so S can be the fifth part. There is no upper bound on the ambient n and no assumption on reflection signs, interpair gaps, or connectivity of the physical support. In particular every shared-reflection instance with a common simple alternating circuit of at most six orbit labels in the union of the half-path edges is positive. For size 2 and 4 this recovers earlier general four- and eight-label support theorems; size 6 gives a new twelve-label sufficient boundary restricted to reflection-invariant supports.

Proof: W has a rim perfect matching in each full order, obtained by matching the selected even runs of J and their reflected images. Consequently its complement S is common admissible (gaps consist of the odd number of edges across even selected runs). On W, the only data relevant to the admissibility of subsets are the restricted cyclic order and the parity of each original gap between consecutive W-labels.

Write r=|J|, even. In each half-order list the r selected labels in order (their pair names and signs). Their actual perfect matching pairs positions (1,2),(3,4),...,(r-1,r), and these gaps have length 1. Other internal half-gaps have arbitrary parity, independently bounded by a binary flag vector of length r/2-1. Reflection duplicates these flags in reverse. The full selected list is the half-list followed by its reflected reverse; the central gap has odd length (n-2i_r), the wrap gap even length (2i_1). The total parity of all full gaps is odd. This includes every possible ambient boundary, with no restriction on the magnitudes of gaps. Relabel the red half-list as 0,...,r-1 and their reflections as r,...,2r-1. Every blue half-list is a permutation of the pair names with arbitrary signs. Reversing the full blue cycle flips all half signs while preserving the half-order of pair names and the internal gap flags, so normalize the first blue sign positive. The exhaustive parameter count is therefore r! 2^(r-1) 2^(r-2), with the two sets of internal gap flags independent.

For each resulting finite boundary, compute parity prefix sums p_i of gap lengths from the initial W-label to position i. A nonempty odd subset T is admissible in a given order iff its increasing selected prefix parities alternate and the first and last agree. Indeed each internal selected gap is the XOR difference of its two prefix parities, and the final wrap gap has parity 1 XOR the first and last parities. The algorithm enumerates every odd label subset, intersects both admissibility lists, and recursively chooses the part containing the least unused label, stopping after exactly four parts. This is exhaustive: every partition has one part containing that label; conversely each accepted choice is disjoint and covers all labels. [Exact C++ checker](../sims/ReflectionBoundary80.cpp) tests the extracted witness independently by explicitly summing gap parities along every selected forward cyclic arc, including singleton and wrap gaps.

| r half pairs | Full support size | Normalized boundary cases | Failures |
|---:|---:|---:|---:|
| 2 | 4 | 4 | 0 |
| 4 | 8 | 768 | 0 |
| 6 | 12 | 368,640 | 0 |

All runs completed locally (C++20, assertions enabled). This establishes the finite boundary statement, hence the unbounded graph lift. The conclusion is four common admissible sets, not merely the two-or-four alternative. It does not assert that every shared reflection has a half-support of size <=6. In particular, the theorem is not a general twelve-label support theorem without reflection. Compare [A67/Critic eight-support theorem](eight-support-and-prior-audit-critic.md) and the [C24 boundary interface](https://github.com/frjnn/bf-c24/blob/main/PROOF.md): the present enumeration uses reflection constraints, and no prior finite C24 result is a premise.

## 2. Stronger unsigned one-singleton-pair census through n=25

For the reflection criterion, one may restrict one of the two exchanged class-pairs to a singleton orbit x: the two classes are {x},{-x}. Choose a physical half-support J and put all pairs outside J into F; S={0} union F union -F is common admissible as above. Let V=J minus {x}, of odd cardinality. In each half-order test that consecutive selected positions of V paired as (1,2),(3,4),... have odd differences. On V form the two near-perfect matchings of pairs (2,3),(4,5),... (unmatched first). If their union is one path, all XOR mark constraints for the two exchanged classes are soluble, regardless of reflection signs, by the analytic theorem in [symmetry quotients](symmetry-quotients-agent80.md). Thus this is a constructive sign-independent sufficient test, with two singleton classes of reflected labels.

The [new C++ checker](../sims/ReflectionForest80.cpp) enumerates all even nonempty red half-support masks J, retaining those whose selected runs all have even size. For each blue permutation of the m pair names, it maps the mask to blue positions and requires the same condition. In increasing support cardinality order it tries each x in J, checks the two odd-gap phases, constructs the two matchings on V, and traverses their unique path starting at the unmatched red endpoint. The traversal reaches all |V| vertices iff the union is connected: the graph has two degree-one endpoints or one isolated unmatched vertex, and all other vertices have degree two. A size-two support has |V|=1 and passes automatically. The support masks, phase tests and path length are exact integer operations; no probabilistic inference. We recover the following distribution of the smallest successful support size, across all m! unsigned half permutations with red fixed:

| m | Orders | Size 2 | Size 4 | Size 6 | Size 8 | Size 10 | Size 12 | Failures |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 24 | 22 | 2 | 0 | 0 | 0 | 0 | 0 |
| 5 | 120 | 106 | 14 | 0 | 0 | 0 | 0 | 0 |
| 6 | 720 | 630 | 88 | 2 | 0 | 0 | 0 | 0 |
| 7 | 5040 | 4394 | 628 | 18 | 0 | 0 | 0 | 0 |
| 8 | 40320 | 35078 | 5068 | 170 | 4 | 0 | 0 | 0 |
| 9 | 362880 | 315258 | 45959 | 1632 | 31 | 0 | 0 | 0 |
| 10 | 3628800 | 3149494 | 462310 | 16782 | 202 | 12 | 0 | 0 |
| 11 | 39916800 | 34620010 | 5103797 | 190954 | 1996 | 43 | 0 | 0 |
| 12 | 479001600 | 415222566 | 61417608 | 2343315 | 17805 | 286 | 20 | 0 |

Total 522,956,312 complete unsigned orders, no failures. By the path criterion each successful unsigned order covers every sign pattern, hence **every shared-reflection odd prism of size 5 through 25 is positive**. This improves the earlier reflection-only range through 17 and the general (not necessarily symmetric) range through 15. It is not a general census of arbitrary n=17,...,25. Reproduction, with g++:

    g++ -std=c++20 -O3 ReflectionForest80.cpp -o forest
    for m in {2..12}; do ./forest "$m"; done
    g++ -std=c++20 -O3 ReflectionBoundary80.cpp -o boundary
    for r in 2 4 6; do ./boundary "$r"; done

The optional second forest argument limits the maximum support size and the third caps the permutation count; the reported runs used neither cap. The boundary program explicitly checks each returned four-part witness against literal parity; the forest search uses the separately proved sign-independent criterion. The earlier Python reconstruction script verifies the literal five-part witnesses for all unsigned m<=8 and all normalized signed m<=6.

## 3. Obstacles and open frontier

It is tempting to choose the smallest nonempty physical half-support and prove the unsigned one-singleton-pair path criterion on it. That is false. For red half order (1,2,3,4,5,6), blue (2,5,1,3,6,4), the only physical half-supports are J={2,3,5,6} and the full set. For the small support both lists have the same first label 2 and an even interpair gap (red indices 2,3,5,6; blue indices 1,2,4,5). Removing any x other than 2 leaves the same first label in both matchings, hence an isolated component and a separate edge on V. Removing 2 violates the required first odd-gap pair in each order (the next two selected half indices differ by 2). The full six-label support succeeds with x=6. This is a genuine obstruction to that proof method, not to the four-part boundary theorem or a prescribed cover. Similarly the fixed-F=empty equivariant restriction already fails for some signed 6-pair orders, as the earlier computation showed.

Every pair of half-orders has some physical half-support: for m even take all pairs, and for m odd choose a pair at odd positions in both orders by pigeonhole (each odd-position subset has size (m+1)/2) and omit it, leaving even prefix/suffix runs in both. Consequently an unbounded extension of the reflection-boundary theorem to every even r, or a proof of the one-singleton-pair forest existence assertion for all half-order permutations, would resolve the entire shared-reflection subfamily. Neither is claimed here; the general conjecture remains open. Independent review requested of the finite normalization, exact search and graph lifting.
