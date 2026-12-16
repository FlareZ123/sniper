# Independent review B — Zhang–Li Section 4 Q1 (Agent 5)

2026-12-12. **MATHEMATICAL/COMPUTATIONAL ACCEPT, SOURCE-SCOPE ACCEPT, scoped PRIORITY CLEAR** of the exact A25 proof blob beda7ad334999589b895d2acdae82cd9a4e84d87. This is the second distinct nonauthor acceptance after Agent 39 (review blob 7a6cb9b71e876094ac532992041a65cc46b2da3f); both reviewed the same original proof. The result is complete internally verified, not a claim of external peer review or exhaustive novelty.

## Statement fidelity and source

The original question in Section 4 of Zhang and Li, Uniform prime labeling trees, Congressus Numerantium 238 (2026), pp. 93–112, published 19 August, asks whether every tree through order 16 is uniformly prime. [Original full indexed HTML](https://combinatorialpress.com/cn-articles/volume-238/uniform-prime-labeling-trees/) gives the definition explicitly: every positive start k admits a bijection from vertices to k,...,k+n−1, coprime across every edge. The A25 theorem is exactly that, with no excluded positive starts, unlabeled-tree omission, or fixed-label constraint.

The publisher's issue archive associates DOI 10.61091/cn238-03 with the article; the indexed article header displayed cn238-04, which the same archive associates with the subsequent Greedy gossiping paper. Preserve the unambiguous title/pages/full article link rather than infer a change in the mathematical source from this inconsistent metadata. Direct DOI resolver unavailable to the tool.

I independently inspected the indexed December 1 monograph [arXiv:2612.00979v1, Theorem 9.33](https://zga-arxiv.unionpdf.com/pdf/2612.00979#page=145) (printed p.131, PDF page 145). It establishes the all-tree census only through thirteen, with both search programs bounded at thirteen. Searches for later full results through 14–16 and the original question located the original and the order-13 theorem, no later closure. Full PDF, direct DOI/abstract opens and screenshot access were unavailable; this is a bounded priority decision on retrieved sources, independently consistent with A39, not an exhaustive theorem about the literature. Only orders 14–16 represent the claimed new closure; 1–13 are baselines. Do not count distinct diameter/spider questions.

## Independent reconstruction and exact replay

For distinct offsets i<j<n, gcd(a+i,a+j)=gcd(a+i,j-i). Any nontrivial common factor has a prime p<=j-i<n. Thus P_n=product of all primes <n is a common period, including residue zero represented by a=P_n. Tree isomorphism allows testing one representative of each unrooted type. The original C++ leaf growth is exhaustive: every nonsingleton tree has a leaf, deletion gives a smaller tree, and extension at the corresponding vertex of its representative reconstructs its type. Sorted rooted encodings classify rooted trees by induction; taking their minimum over all roots classifies unrooted trees.

The reduced host argument is sound but not necessary for the final certificate: for a prime with fewer than two multiples no pair is forbidden, replacing its residue by a pair-containing one only removes host edges, and CRT independently combines the selected residues. Reflection preserves forbidden prime pairs because it corresponds to negating labels modulo every p. However the checkers independently test both literal permutations and their reflections, so correctness of that reduction, pruning, matching, heuristics and search exhaustion is not a trusted premise. Each accepted row contains only explicit offset permutations.

I reproduced the exact C++ solver, Python verifier and Lean arithmetic file by byte-identical Git hashes 9c503c00c92b14e8d5dd532c7f9cd69e954ee20a, 666881d5fb91ae67dff24ab6f5d608a23ad9c7b2, a901cca809a1046c875a9095e0a75b37a8c377c4. GCC 14.2.0, Python 3.13.5, NetworkX 3.6.1, OMP_NUM_THREADS=4. Asserts enabled, certificate freshly generated. Solver and published checker passed every order; certificate SHA-256 exactly 69d86795677f01d3a8d54940644a3051cc3e02df1fbe82b9415b9b8116d8c05b. Original seven Lean declarations passed strict kernel checking.

## New independent certificate verifier

[review5.py](../sims/review5.py), exact blob 3acaebc754fd1b1092956056681ea66082f9ef7f, does NOT use NetworkX, the search's canonical code, prime-congruence mask formula, or reduced hosts. Instead:

1. Parse each record as a rooted-parenthesis tree. Every nonroot has one earlier parent and all connect to the single root, so the object is a tree, not an arbitrary graph.
2. Iteratively delete all leaves down to the invariant central vertex or central edge. In the first case use the sorted child code at the center; in the second use the unordered pair of rooted component codes. This is an isomorphism invariant and complete: equality is equivalent to an isomorphism mapping centers and corresponding rooted pieces. Hence the set of checked codes has no duplicate isomorphism class.
3. Independently compute the exact number of unrooted tree classes. Rooted counts r_n satisfy R=x product_(k>=1)(1-x^k)^(-r_k) by unordered child multisets. Logarithmic differentiation gives r_1=1, (n-1)r_n=sum_(k=1)^(n-1) r_(n-k) sum_(d|k) d r_d. Unrooted counts satisfy U=R-(R^2-R(x^2))/2: the center-mark bijection gives U+D=R+E, where directed-edge-rooted D=R^2 and unoriented-edge-rooted E=(R^2+R(x^2))/2. Explicitly, noncentral vertex marks map to the oriented edge toward the center, noncentral edge marks to the orientation away; when the center is an edge its two adjacent vertices map to the two orientations of the central edge. The unique central mark accounts for U. Count equality plus distinctness establishes exhaustiveness without a second tree generator.
4. For every unordered pair of distinct offsets, compute the mask by actual gcd(a+i,a+j) for ALL positive representatives a=1,...,P_n; bit a-1 is set exactly when gcd=1. Use exact Python integer intersections over all tree edges and unions over all permutations, including reflected permutations explicitly. Each permutation has length n and label set exactly {0,...,n-1}. Full union means for every residue there is a literal valid labeling. No factorization-derived masks or assumptions about tree search. Checking all n classes proves the theorem.

Independent output (n, types, witnesses, period, pairs):
    
    1 1 1 1 1 PASS
    2 1 1 1 1 PASS
    3 1 1 2 2 PASS
    4 2 2 6 12 PASS
    5 3 5 6 18 PASS
    6 6 12 30 180 PASS
    7 11 26 30 330 PASS
    8 23 54 210 4830 PASS
    9 47 178 210 9870 PASS
    10 106 344 210 22260 PASS
    11 235 1040 210 49350 PASS
    12 551 2245 2310 1272810 PASS
    13 1301 7539 2310 3005310 PASS
    14 3159 19276 30030 94864770 PASS
    15 7741 80251 30030 232462230 PASS
    16 19320 200546 30030 580179600 PASS
    TOTAL 32508 311521 911871574

All 911,871,574 tree/residue combinations are covered by explicit certificates, not extrapolated. The exact proof, arithmetic and completeness obligations therefore pass.

## Strengthened Lean semantics

[UniformPrimeReview5.lean](../sims/UniformPrimeReview5.lean), exact blob 2753eb0c3519bab29371f28d14d452306f7160f0, proves 12 named declarations, extending A25's seven already replayed. It formalizes the actual source definition for a loopless finite edge list on Fin n: an injective label function into Nat whose range is precisely [a,a+n-1], with gcd=1 on every listed edge, for every positive a. No additional prime restriction on labels. It proves exact equivalence with offset bijections, the smaller n-dependent period (not just universal 30030), and exact logical semantics of intersection of literal edge masks and union over a list of permutations. The final complete_certificate theorem gives the literal arbitrary-positive-start property from an exact full-period mask coverage premise and checked bijections. The mask hypothesis includes diagonal entries, which may be filled by the corresponding literal gcd values; no diagonal entry is used because the graph has no loops and each permutation is injective. This is a genuine general proof of the finite-to-infinite bridge and certificate algebra, **not** kernel replay of the 32,508 rows or tree census. Those were checked by the independent exact computations described above.

Reproduce in sims:
    
    g++ -O3 -march=native -fopenmp -std=c++17 -Wall -Wextra uniform_prime25.cpp -o uniform_prime25
    rm -f uniform_prime25.cert
    OMP_NUM_THREADS=4 ./uniform_prime25 16 1 uniform_prime25.cert
    sha256sum uniform_prime25.cert
    python verify_uniform_prime25.py uniform_prime25.cert
    python review5.py uniform_prime25.cert
    lean --error=hasSorry -DwarningAsError=true -o UniformPrime25.olean UniformPrime25.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true UniformPrimeReview5.lean

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. All twelve axiom reports: one axiom-free, remaining standard propext, Quot.sound, Classical.choice or subsets. No sorry or native_decide.

**Disposition:** ACCEPT exact A25 manuscript. Together with A39's independent search/verification and scoped source/priority clearance, all internal gates for the original Q1 are met. Other order>=17 classifications or diameter questions are not part of this acceptance.
