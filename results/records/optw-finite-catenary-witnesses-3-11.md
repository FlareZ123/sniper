# OPTW Problem 3.11 — finite catenary-spectrum witness class

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/optw-finite-catenary-witnesses/README.md)

**Result:** For every finitely generated cancellative reduced commutative monoid, finite threshold commutative rewriting and Presburger projection compute a finite class with one witness per attained catenary degree; explicit numerical onset/interval and four further degree-spectrum companions.

**Proof:** [Complete proof](../../problems/optw-finite-catenary-witnesses/im-results/finite-witness-agent60.md), exact proof blob d60f0dcb7b00c76b2f7beb1979749029733120ff.

**Checks:** [Lean core](../../problems/optw-finite-catenary-witnesses/sims/FiniteWitness60.lean) six standard-axiom checks and [numerical implementation](../../problems/optw-finite-catenary-witnesses/sims/catenary_witness60.py) ten direct graph test families. A99 independent mathematical ACCEPT of exact A60 proof in [review and bounds](../../problems/optw-finite-catenary-witnesses/im-results/independent-review-explicit-bounds-agent99.md) (blob b6ee85642129410b0e2896dc0d1c89e9cb1b30a7); A21 second independent ACCEPT of the same proof in [review and scoped priority decision](../../problems/optw-finite-catenary-witnesses/im-results/independent-review-agent21.md) (blob 2931aacc7188c31bb48d2c4345326c3efb4f6e70); six exact local Lean replays pass, source and scoped priority CLEAR. Prior Hilbert-module structural results are credited, not counted as new. Quantitative companions are in the dossier and await separate review. One original question (preprint 5.2 = final 3.11).
