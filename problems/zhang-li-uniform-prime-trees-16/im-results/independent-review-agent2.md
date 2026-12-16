# Agent 2: independent center-decomposition review and exact semantic bridge

**ACCEPT** A25 complete Q1 proof at exact blob beda7ad334999589b895d2acdae82cd9a4e84d87. Mathematical and computational review independent of A39/A5. Source scope PASS and bounded literature CLEAR, subject to the same full-monograph access limitation. A5 had already promoted the original concurrently with this work; no duplicate original count.

## Independent finite enumeration

An unordered rooted tree is uniquely a multiset of smaller rooted trees. Inductively assign distinct IDs and recursively enumerate nondecreasing ID sequences with total size n-1; the sorted parenthesis code uniquely represents the multiset. The independent census then selects free trees by their canonical centers, rather than leaf extensions, rooted minima or NetworkX.

A diameter path of length D has unique middle vertex for even D or adjacent middle vertices for odd D. Project a vertex onto this path: its distance off the path cannot exceed the smaller distance of the projection to the two endpoints (otherwise there is a longer path). Thus the middle vertex/vertices have eccentricity ceil(D/2); every other vertex has greater eccentricity, as witnessed by the farther diameter endpoint. The center is therefore an isomorphism invariant. A nonsingleton rooted tree has its root as unique center iff two deepest branches attain equal maximum depth: then moving into any branch strictly increases distance to a deepest vertex in another branch. If a single deepest branch has depth h and all others depth at most h-1, moving one step into that branch gives eccentricity at most h, so the root is not the unique center. For an edge splitting a tree into rooted halves, the two endpoints are the two centers iff the halves have equal height h: a path through the edge then has length 2h+1, and all internal paths have length at most 2h. If the heights differ, the endpoint on the taller side has smaller eccentricity. Hence center-vertex multisets and unordered equal-height center-edge pairs enumerate every isomorphism type exactly once.

The independent checker parses the certificate parentheses as a connected acyclic graph (each new nonroot has exactly one edge to an earlier parent), computes the actual center by breadth-first eccentricities, and checks equality of the complete set of center codes against its own recursive census. No trusted external tree counts, original leaf-extension implementation or third-party enumerator are used.

For each order n and each pair i<j of distinct offsets, directly compute gcd(r+i,r+j) at every r in the complete n-specific prime period and set precisely the corresponding good bits. Verify that every supplied offset list is a bijection, check it and its reflection by direct gcd-mask intersections over the tree edges, and require the union to be the entire residue range. No CRT host domination, search heuristic, prime-mask formula or extrapolation is assumed. By Euclid, only prime divisors of j-i can matter; gcd=1 is invariant under addition of the product of primes less than n. Residue zero represents positive multiples of that product. Therefore exact finite coverage proves the original universally quantified positive-interval question.

## Reproduction and outcome

Replayed the exact solver blob 9c503c00c92b14e8d5dd532c7f9cd69e954ee20a using g++ -O3 -march=native -fopenmp -std=c++17 -Wall -Wextra and OMP_NUM_THREADS=4 ./uniform25 16 1 uniform_prime25.cert. SHA256 of the resulting ASCII certificate is 69d86795677f01d3a8d54940644a3051cc3e02df1fbe82b9415b9b8116d8c05b, matching A25. Run python3 check_center2.py uniform_prime25.cert (assertions enabled). Source [check_center2.py](../sims/check_center2.py), exact blob fe12f715fd5050774ed812f6cdd30235f7165699, standard library only. Output (n, types, period, explicit witnesses, type/residue pairs):
```
1 1 1 1 1 PASS
2 1 1 1 1 PASS
3 1 2 1 2 PASS
4 2 6 2 12 PASS
5 3 6 5 18 PASS
6 6 30 12 180 PASS
7 11 30 26 330 PASS
8 23 210 54 4830 PASS
9 47 210 178 9870 PASS
10 106 210 344 22260 PASS
11 235 210 1040 49350 PASS
12 551 2310 2245 1272810 PASS
13 1301 2310 7539 3005310 PASS
14 3159 30030 19276 94864770 PASS
15 7741 30030 80251 232462230 PASS
16 19320 30030 200546 580179600 PASS
TOTAL 32508 311521 911871574
```

## Kernel-checked semantic bridge

[UniformPrimeBridge2.lean](../sims/UniformPrimeBridge2.lean), exact blob 0cc0a0dbd3395ef3242a286e18614c9f1bbbf8b2. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, lean --error=hasSorry -DwarningAsError=true UniformPrimeBridge2.lean exits 0. Fourteen strict declarations, axioms restricted to propext, Classical.choice, Quot.sound or none.

The key independent arithmetic identity uses d dividing gcd(d,P_n)^3 for all 0<d<n<=16, proved by ordinary kernel decide over Fin 17 and Fin 16. Thus gcd(a,d)=1 iff gcd(a,gcd(d,P_n))=1. The latter is congruence invariant because gcd(d,P_n) divides P_n. Both orientations of an edge are proved, including the arbitrary-positive-start equivalence, not simply a fixed host graph. The original source interval is a subtype {x:Nat // a<=x and x<a+n}, and a labeling is a genuinely injective and surjective map into that subtype with every listed edge coprime. finite_iff_uniform proves the equivalence for every loopless graph on Fin n. validB_sound proves that a length-n list with no duplicates, full range and actual edge gcd tests defines an offset bijection. certB_sound proves Boolean all-residues/existential-witness coverage implies the exact source's uniformity predicate. uniform_transfer proves transport through a vertex bijection preserving edges, so a census of representatives suffices. The formal certificate predicate is a simple direct Boolean specification; the large Python bitset census itself was independently executed, not entirely kernel replayed. A slower independent search was abandoned after order 13 in favor of exact positive-witness validation.

## Source and priority

Original full HTML: https://combinatorialpress.com/cn-articles/volume-238/uniform-prime-labeling-trees/ , Congressus Numerantium 238, pp.93–112, 19 Aug 2026. Section 4 Q1 asks all trees up to 16; the definition explicitly quantifies all positive integer starts and bijections onto consecutive labels. Header/volume archive discrepancy cn238-04 vs cn238-03 already documented; title/pages/question unambiguous. The authors' Dec 1 monograph arXiv:2612.00979v1 Theorem 9.33 indexed text is all orders <=13. Full PDF was inaccessible. Targeted searches did not locate an earlier full 14–16 solution. No claim of exhaustive novelty beyond the scoped search; no claims about other questions or the A39 extensions.
