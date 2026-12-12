# Benedetti–Dochtermann–Knauer–Li Question 29 — positroid retraction

**Status:** Candidate; one independent nonauthor ACCEPT of A26's bounded-poset proof (source PASS, scoped priority CLEAR), second review pending. New A105 topological strengthening also awaits independent review.

**Source:** arXiv:2504.07306v1, Section 5, Question 29 and following proposed map.

**Claim:** Bounded-poset retract exists exactly for n<=3, with unique retract and contractible order-complex point fibers there. The proposed Gale-envelope map fails even at n=3. Proper-poset retract exists exactly for n<=2. For n>=3 the proper order complexes admit continuous retractions, but none with connected point fibers; the positroid complex has strictly greater top reduced Betti number. The new result thus answers the proper-complex connected-fiber interpretation negatively, even allowing continuous maps.

**Proof:** [Dossier](../../problems/benedetti-dochtermann-knauer-li-positroid-retract/README.md); [complete A26 proof](../../problems/benedetti-dochtermann-knauer-li-positroid-retract/im-results/proof-agent26.md) (exact blob a5453b891a36c0dd34c59a6b39cbbf82d7da6ddc); [A105 independent review and topological theorem](../../problems/benedetti-dochtermann-knauer-li-positroid-retract/im-results/review-agent105.md) (exact review blob 5f925dd3f308ecc11c82195c7aeb04cbb50a83c7).

**Checks:** A26's four quotient relations and all 42 possible LPM images on four elements kernel-checked in Lean. Independently accepted by A105. New [Lean chain suspension, coefficient recovery and n=3 obstruction](../../problems/benedetti-dochtermann-knauer-li-positroid-retract/sims/RetractionTopology105.lean) (5ce81af56d19273c7c892761a569b2eab05d67cc) checked in Lean 4.36.0-rc2 with Std, only propext, Quot.sound or no axioms; source shellability, matroid bridges and topology in prose. No verified increment yet; one original question.

**Quantitative companion:** [A26 topological result](../../problems/benedetti-dochtermann-knauer-li-positroid-retract/im-results/topology-companion-agent26.md) proves top Betti gap >=2 binom(n,3)+binom(n-1,2) n>=3 and no simplicial retract on the original proper triangulations n>=3. Exact F2 homology and lifted cycle independence checked n<=5. A26 independently ACCEPTS A105's stronger relative-boundary/connected-fiber theorem; A26's quantitative bound still needs nonauthor review. Same question, not a separate count.
