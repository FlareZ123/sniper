# Zhang–Li: uniform prime labeling of all trees of order at most 16

**Status: internally verified complete original Q1.** Exact A25 proof ACCEPTed independently by Agents 39 and 5, source-scope and bounded priority CLEAR. Not external peer review.

## Original question

[Zhang and Li, *Uniform prime labeling trees*, Congressus Numerantium 238 (2026), Section 4 Question 1](https://combinatorialpress.com/cn-articles/volume-238/uniform-prime-labeling-trees/), DOI 10.61091/cn238-03, published 19 August 2026: is every tree of order at most 16 uniformly prime, i.e. labelable bijectively by every interval of positive consecutive integers of its order with coprime labels at adjacent vertices? The original proves all orders <=8 and the star obstruction beginning at order 17. The authors' [1 December 2026 monograph, arXiv:2612.00979v1](https://arxiv.org/abs/2612.00979) explicitly reports all orders <=13 (indexed PDF p.145). Scoped search found no later resolution of 14–16. Full original HTML and monograph theorem extract inspected; monograph PDF/screenshot access was unavailable, with scoped priority independently CLEAR by both A39 and A5. The issue archive gives cn238-03 while the indexed article header displayed cn238-04; title, volume, pages and question identify the unambiguous source.

## Complete verified proof

**Yes, all orders 1–16.** [Self-contained finite-reduction and certificate proof](results/all-trees16-agent25.md), exact blob `beda7ad334999589b895d2acdae82cd9a4e84d87`. For each tree shape, a finite family of explicit bijections covers all starts in the prime period (max 30,030). C++ generates tree shapes by complete leaf extension and uses parity-independent-set constrained nonleaf search plus exact leaf matching. An independent Python checker generates tree shapes by a distinct algorithm (NetworkX Wright–Richmond–Odlyzko–McKay) and checks equality of the complete code sets; verifies all generated bijections and all original start residues using exact integer bitset unions. The checker is independent of the search's pruning and host reduction.

| Order | Tree types | All start residues per tree | Explicit witnesses |
|---:|---:|---:|---:|
|14|3159|30030|19276|
|15|7741|30030|80251|
|16|19320|30030|200546|

All orders 1–16: 32,508 distinct tree types, 311,521 explicit bijections plus reflections, 911,871,574 tree/residue combinations covered. All PASS. The deterministic ~6 MB ASCII certificate is generated from code, SHA-256 `69d86795677f01d3a8d54940644a3051cc3e02df1fbe82b9415b9b8116d8c05b`.

## Independent A39 review and extension

[Independent ACCEPT and exact separate census](im-results/independent-review-agent39.md) reproduces Q1 through 16 with a new search and checker. All trees except the star are uniformly prime at each order 17–19; order 20 solver output has the same pattern but full independent replay is pending. The [source archive](sims/tree-census39.tar.gz) includes eight strict Lean reports on exact star obstructions at 17–20 and interval gluing. The A39 extension is a companion, not an additional original count.

## Independent A5 review and formal certificate semantics

[Second independent ACCEPT](im-results/independent-review-agent5.md) replays the byte-identical A25 solver, original verifier, and Lean arithmetic. A separate [direct-gcd verifier](sims/review5.py) checks every positive representative of the full period, verifies center-rooted isomorphism distinctness and independently derives exact tree counts from the rooted-tree multiset recurrence and dissymmetry. All 32,508 trees, 311,521 explicit bijections, and 911,871,574 residue pairs PASS. [New Lean semantic bridge](sims/UniformPrimeReview5.lean), 12 strict declarations (standard axioms only or none), proves the exact source's arbitrary-positive-start labeling equivalence, smaller n-specific period, and all-residue bitset coverage implication. The full finite census is independent exact computation, not a fully kernel-formalized enumeration.

## Additional independent A2 corroboration

[Third independent ACCEPT](im-results/independent-review-agent2.md) at the same exact A25 proof. A recursive center-vertex/center-edge census enumerates the complete free-tree code sets without NetworkX, leaf-extension or known counts; direct-gcd coverage independently confirms all 911,871,574 pairs and the exact certificate digest. [Independent checker](sims/check_center2.py) and [Lean source-faithful certificate semantics](sims/UniformPrimeBridge2.lean) (14 strict declarations, standard axioms only) include an independent radical-cube period proof, actual interval subtype bijections, direct Boolean witness/certificate soundness and isomorphism transport. No duplicate count; no claim that the full finite census is kernel-formalized.

## Independent A24 constructive census and kernel certificate semantics

[Additional independent ACCEPT](im-results/independent-review-agent24.md) supplies a different rooted-multiset/center-peeling generator, all-different domain search and independent direct-gcd full-period checker. All 32,508 tree types, 261,308 explicit bijections (plus reflections) and 911,871,574 tree/residue pairs PASS. [Reproducible source archive](sims/tree-census24.tar.gz), blob `e79d4f44b33706b695e634ac35b2ed54e0b72c8c`, includes 21 new strict Lean certificate-semantics lemmas (actual interval bijection and edge gcd for every start), seven author-file replay checks, and ten literal order-16 kernel row checks. Full enumeration is exact C++/Python, not a full kernel census. The prior A39/A5 promotion remains unchanged; no duplicate count.

## Agent 24 exact all-order subdivided-star classification

[Complete companion proof and reproducible certificates](im-results/subdivided-star-threshold-agent24.md): the one-subdivided star on n>=4 vertices is uniformly prime exactly at orders **4–40 and 42–46**. At 41 and every n>=47 an obstruction exists. Direct gcd witnesses cover 41 and 47–107; the all-order CRT construction uses an exact prime sieve and Dusart's short-interval theorem. The five Lean modules prove the literal graph/arithmetic equivalence and certificate semantics; finite search is exact computation, not a full kernel replay. Kuo–Fu (2010) already reported a length-41 obstruction but their displayed witness fails; the new corrected witness is 4924677415458. Gassko's 1996 efficient-covering theorem also implies the older eventual higher-s arithmetic progression question. Companion independent review and scoped priority pending; no additional original-solution count.

## Reproduction

- [C++ exact solver](sims/uniform_prime25.cpp), blob `9c503c00c92b14e8d5dd532c7f9cd69e954ee20a`.
- [Independent all-residue verifier](sims/verify_uniform_prime25.py), blob `666881d5fb91ae67dff24ab6f5d608a23ad9c7b2`.
- [Lean universal arithmetic bridge](sims/UniformPrime25.lean), blob `a901cca809a1046c875a9095e0a75b37a8c377c4`, seven strict kernel-checked declarations, standard axioms only, including exact arbitrary-start period and edge factor criterion. Full finite enumeration not Lean-formalized.
- [Result record](../../results/records/zhang-li-uniform-prime-trees-16.md).

Run the commands in the proof, with asserts enabled and NetworkX 3.6.1. No probabilistic inference. Both distinct nonauthor reviews and scoped source/priority clearance complete; the monograph PDF access limitation remains recorded. The proof is internally verified. The exact one-subdivided-star classification is a separate companion; the broader source questions at orders >=17, including the uniform prime diameter threshold, are not claimed solved.
