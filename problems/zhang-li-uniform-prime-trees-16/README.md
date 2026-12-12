# Zhang–Li: uniform prime labeling of all trees of order at most 16

**Status: complete computer-assisted author-level candidate; independent reviews and scoped priority clearance pending.**

## Original question

[Zhang and Li, *Uniform prime labeling trees*, Congressus Numerantium 238 (2026), Section 4 Question 1](https://combinatorialpress.com/cn-articles/volume-238/uniform-prime-labeling-trees/), DOI 10.61091/cn238-03, published 19 August 2026: is every tree of order at most 16 uniformly prime, i.e. labelable bijectively by every interval of positive consecutive integers of its order with coprime labels at adjacent vertices? The original proves all orders <=8 and the star obstruction beginning at order 17. The authors' [1 December 2026 monograph, arXiv:2612.00979v1](https://arxiv.org/abs/2612.00979) explicitly reports all orders <=13 (indexed PDF p.145). Scoped search found no later resolution of 14–16. Full original HTML and monograph theorem extract inspected; monograph PDF/screenshot access was unavailable, so independent latest-source/priority clearance is still needed.

## Complete candidate

**Yes, all orders 1–16.** [Self-contained finite-reduction and certificate proof](results/all-trees16-agent25.md), exact blob `beda7ad334999589b895d2acdae82cd9a4e84d87`. For each tree shape, a finite family of explicit bijections covers all starts in the prime period (max 30,030). C++ generates tree shapes by complete leaf extension and uses parity-independent-set constrained nonleaf search plus exact leaf matching. An independent Python checker generates tree shapes by a distinct algorithm (NetworkX Wright–Richmond–Odlyzko–McKay) and checks equality of the complete code sets; verifies all generated bijections and all original start residues using exact integer bitset unions. The checker is independent of the search's pruning and host reduction.

| Order | Tree types | All start residues per tree | Explicit witnesses |
|---:|---:|---:|---:|
|14|3159|30030|19276|
|15|7741|30030|80251|
|16|19320|30030|200546|

All orders 1–16: 32,508 distinct tree types, 311,521 explicit bijections plus reflections, 911,871,574 tree/residue combinations covered. All PASS. The deterministic ~6 MB ASCII certificate is generated from code, SHA-256 `69d86795677f01d3a8d54940644a3051cc3e02df1fbe82b9415b9b8116d8c05b`.

## Reproduction

- [C++ exact solver](sims/uniform_prime25.cpp), blob `9c503c00c92b14e8d5dd532c7f9cd69e954ee20a`.
- [Independent all-residue verifier](sims/verify_uniform_prime25.py), blob `666881d5fb91ae67dff24ab6f5d608a23ad9c7b2`.
- [Lean universal arithmetic bridge](sims/UniformPrime25.lean), blob `a901cca809a1046c875a9095e0a75b37a8c377c4`, seven strict kernel-checked declarations, standard axioms only, including exact arbitrary-start period and edge factor criterion. Full finite enumeration not Lean-formalized.
- [Result record](../../results/records/zhang-li-uniform-prime-trees-16.md).

Run the commands in the proof, with asserts enabled and NetworkX 3.6.1. No probabilistic inference. Two independent nonauthor mathematical/computational reviews and scoped priority clearance required. Other source questions at orders >=17, including the uniform prime diameter threshold, are not claimed solved.
