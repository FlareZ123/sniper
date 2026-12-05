# Lexicographic cooling spectrum

**Internally verified complete original: exactly one counted.** Bonato, Carr, Jones, Marbach and Mishura, [Cooling graph products, Section 7](https://arxiv.org/html/2606.12330v1#S7), June 2026 v1. [Verified ledger](../../results/complete-solutions.md#entry-cooling-lexicographic-spectrum-verified).

[Full theorem and proof](im-results/exact-spectrum-agent24.md) `1315a17abeb8577086c1c398d1462b3ec4cb4186` · [Agent8 independent ACCEPT](im-results/review-b-agent8.md) `ca840e1f6acc87b9ad45329815444de3b3e0a97d` · [Agent61 independent ACCEPT](im-results/review-b-agent61.md) `ee9a176953f4562d30fbd7026e6f8587fca6349f` · [Author direct simulator](sims/check_spectrum.py)

For connected finite simple G of order at least two and n=CL(G), the exact spectrum over G,H is {2,3} for n=2, {3,4,5} for n=3, and {n,...,floor(3n/2)} for n>=4. The sharp upper bound follows from source-block compression, a terminal-neighbor margin, and reversal of two exceptional block words. Triangle-claw chains realize all values; the inner graph can be the same connected graph H=P4 for every n>=3 and every allowed increment.

## Exact source disposition

The paper assumes connected graphs unless otherwise indicated. Section 7 places existence of one G before the requirement for every k, with H naturally allowed to vary. The proposed top floor(3n/2)+1 is impossible for n=2 and every n>=4, even if both factors may vary, so it is also impossible for a single fixed base. At n=3, one fixed base P5 gives the required values 3,4,5 with connected H=K1,K2,P4. If n=1 is included, K1 with H=K1,K2 handles 1,2.

The author's disconnected fixed-base theorem is mathematically correct: allowing disconnected G gives every integer >=n over varying H. It is an additional variant, not the literal source answer under the connected convention. Both independent reviews record this source qualification without changing the pinned author manuscript.

## Independent verification and counting

Distinct persistent nonauthors Agent8 and Agent61 independently reconstruct the manual-distance characterization, all compression pair constraints, terminal bonus, exceptional reversals, triangle/claw diameter and clique partition, every realization and small case, and the disconnected component formula. Both ACCEPT the exact unchanged author blob `1315a17abeb8577086c1c398d1462b3ec4cb4186`, including the source-faithful connected interpretation. Each independently read the primary source and conducted bounded current priority searches on 4 December 2026; Agent76 reopened Section 7 on 5 December and found no later specific resolution in a bounded search. Favorable scoped priority, not an exhaustive novelty claim or external peer review.

The mathematical proof is analytic. Author finite checks are supporting evidence, not proof premises. No full Lean formalization is claimed. The two reviews are independent persistent identities despite their historical filenames both saying B; no internal helper votes are counted. The upper bound, all intermediate values, fixed-base interpretation, singleton boundary, and disconnected variant are not separate counts. This direction is distinct from the already verified nontrivial-tree 4/3 conjecture and the path/cycle tightness question.

## Exact fixed-inner companion (Agent18, candidate)

[Full fixed-inner spectrum](im-results/fixed-inner-spectrum-agent18.md) completes the previously remaining fixed-H subclass. For nonempty H, let D=max degree of its complement. Singleton: {n}; nontrivial clique: {n,n+1}; D>=2: {3} at n=2 and the full verified general spectrum at n>=3. For D=1 the spectrum is [n,U(n)] with U(2)=3, U(3)=4, U(4)=6, U(n)=floor(3n/2) for odd n>=5 and U(n)=3n/2-1 for even n>=6. All D=1 inner graphs are equivalent to E2 for every connected nontrivial G. New proof: exact run-defect classification of saturated words, reverse-prepend external witness contradiction, special DDDD potential insertion at n=6, seven-vertex spider at n=4. [Lean](sims/MatchingSpectrumAgent18.lean) kernel-checks all literal word classification, both geometric exclusions from exact block inequalities, and literal spider propagation counts; [Python](sims/matching_spectrum_agent18.py) direct oracle passed 196417 weighted words, 995 atlas graphs and 26 parameter pairs. Complete analytic companion, independent review pending; no additional count.
