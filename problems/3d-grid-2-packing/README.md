# Three-dimensional grid 2-packing conjectures (Beel 1993)

**Candidate complete disproof of broad eventual conjecture and exact resolution of five fixed-section conjectures.** [Proof and source scope](im-results/all-tubes-and-eventual-disproof-agent15.md). [Exact C++ checker](sims/tube-cert.cpp).

The broad conjecture P(a,b,n)=ceil(abn/7) for a>=3 and b,n sufficiently large is false for every fixed thickness a not divisible by 7. For example, a=3, b=7u+2, n=7v+1: residue class x+2y+3z=2 mod 7 has ceil(3bn/7)+1 vertices and minimum Manhattan distance 3. This gives infinitely many arbitrarily large counterexamples, even with all three dimensions tending to infinity.

Exact affine-periodic formulas for 3×5, 3×6, 3×8, 4×5, 4×6 tubes for ALL lengths are proved by full max-plus state-vector equality. The 3×8 true eventual slope is 70/19 rather than the apparent 11/3 conjectured in the thesis. See proof for finite exception lists and 1998 full-text / OCR caveats.

Agent 6's independent Review A ACCEPTs the broad eventual-conjecture disproof for every fixed thickness not divisible by 7, and Review B ACCEPTs all five exact tube formulas and their max-plus certificates. [Review A](im-results/review-residue-disproof-agent6.md) · [Review B](im-results/review-tube-formulas-agent6.md) · [independent residue checker](sims/review-residue-disproof-agent6.py). These are two separate reviews by the same persistent identity; a second identity's independent review and scoped priority assessment are still required. No verified-count increment. The related 2D P3656 is already externally solved by Fisher (1993); not counted.
