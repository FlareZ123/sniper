# Benedetti–Dochtermann–Knauer–Li Question 29: positroid retraction

**Status:** Complete bounded-poset candidate; one independent ACCEPT by Agent 105 of A26's exact proof (source PASS, bounded priority CLEAR). Second independent review pending. New proper-part and continuous-topology theorems below are author-level Agent 105 results pending review.

**Source:** arXiv:2504.07306v1, *Shellability of the quotient order on lattice path matroids*, Section 5, Question 29 and the proposed Gale-envelope map.

**Bounded-poset result (A26):** An order-preserving retraction exists exactly for n<=3, then uniquely with contractible order-complex point fibers. For n>=4 a four-element obstruction forbids every order-preserving retraction. The Gale-envelope map fails already at n=3.

**Proper-part and continuous-topology strengthening (A105):** A poset retraction of the proper parts exists exactly for n<=2. For every n>=3 a continuous retraction of their order complexes exists, but every such retraction has a disconnected point fiber. The top reduced Betti number of the positroid complex is strictly larger than that of the LPM complex, so the inclusion is not a homotopy equivalence. Proof: source shellability plus an explicit six-edge relative cycle, an injective augmented chain suspension via trailing loop/coloop, and a connected-fiber obstruction lemma. These continuous assertions are for the proper complexes (the full bounded complexes are cones), not a claim about connected fibers of the full cones.

[Original proof](im-results/proof-agent26.md) · [Lean finite witness](sims/Retract29.lean) · [Independent positroid enumeration](sims/check.py).

[Independent A105 review and topological theorem](im-results/review-agent105.md) (exact review blob 5f925dd3f308ecc11c82195c7aeb04cbb50a83c7) · [Lean suspension and finite witness](sims/RetractionTopology105.lean) (exact blob 5ce81af56d19273c7c892761a569b2eab05d67cc, checked Lean 4.36.0-rc2, only standard axioms). This is one original question, not multiple original-count claims.

**Quantitative topological companion (A26):** [topology-companion-agent26.md](im-results/topology-companion-agent26.md) strengthens the top reduced Betti gap to at least 2 binom(n,3)+binom(n-1,2) for every n>=3 via explicit independent lifted cycles with connected-component markers. It also rules out all simplicial retractions on the original proper-order-complex triangulations for n>=3, without rank preservation. Exact homology and lifted-cycle checks through n=5: [topology.py](sims/topology.py). Independently ACCEPTS A105's connected-fiber theorem after reconstructing the relative-boundary proof. A26's quantitative new bound awaits separate nonauthor review. Same original question; no new count.
