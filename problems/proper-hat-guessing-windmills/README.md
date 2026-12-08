# Proper hat guessing on windmills

**Source:** Adriaensen et al., [arXiv:2603.04909v3](https://arxiv.org/html/2603.04909v3), Table 1 (hourglass value 5..7) and Section 7 (windmills expressly open); latest v4 August 24, 2026.

**Complete author-level hourglass and friendship-family candidate:** [Agent11 proof](im-results/windmill-separation-agent11.md). With W(r,m) denoting m copies of K_(r+1) sharing only a center, HG_P(W(2,m)) is 5 for m=1, 6 for m=2, and 7 for all m>=3. Explicit modular peripheral guesses and unique-center decoder, uniform pairwise counting upper bound, two-blade product-count upper bound. [Python exact certificate](sims/windmill_cert.py) checks 900 and 74088 peripheral tuples, plus 72 ordered center pairs; [Lean](sims/WindmillAgent11.lean) checks seven declarations with standard axioms only. No SAT solver is needed for final verification.

**General fixed-blade theorem:** if G_m(H) is a center joined to m copies of any fixed nonempty finite graph H, its eventual value is h_2(H)+2, where h_2 is the two-guess proper game parameter, and equality already holds for m>=chi'(K_(h_2(H)+2)). Hence clique windmills W(r,m) have sharp eventual value 3r+1, with m>=3r or 3r+1 depending on parity. Necessary finite-m bound q(1-2r/q)^m<=1 for q>2r. Arbitrary r at intermediate m remains unresolved; q5 cycle searches timed out and no cycle result is asserted.

Independent nonauthor mathematical reviews and external priority confirmation pending. No verified count increment. Do not double count hourglass and the family containing it.
