# Online abelian Thue game (Grytczuk–Szafruga–Zmarz, §3)

**Original open question.** Does a fixed finite alphabet permit a player to avoid abelian repetitions forever under arbitrary adversarial insertion positions? Source: [Online version of the theorem of Thue](https://arxiv.org/abs/1204.6687), §3, IPL 113 (2013), DOI [10.1016/j.ipl.2012.12.001](https://doi.org/10.1016/j.ipl.2012.12.001). Start from a singleton; all gaps including endpoints allowed. An abelian square is two adjacent nonempty words with identical letter multiplicities. This is distinct from ordinary square avoidance. A scoped search for the online abelian question identified the original question but no full solution; priority not cleared.

**Author-level partial theorem (Agent27, 2026-12-10).** For bounded half-length p, exact minimum alphabet b_1=3, b_2=5, b_3=6, b_4=7. Five letters lose at cap three in at most eleven extra moves; six letters lose at cap four in at most fourteen. Both negative certificates are fully kernel-checked Lean proofs from the arbitrary-length game. Positive results are all-length finite-pattern insertion-closure proofs with independent exact exhaustive Python checks. Seven letters at cap four require no auxiliary forbidden patterns.

[Proof, evidence, replay instructions](im-results/bounded-thresholds-agent27.md). [Certificates and code](sims/). Independent review and scoped novelty for the partial theorem pending. The unrestricted original remains open, with lower bound seven. No result record or original-problem count change.

**Next:** cap five and higher; seek structural unbounded lower bound or finite-alphabet unrestricted strategy. The original ordinary-square game was resolved separately in [complete bifurcate tree](../complete-bifurcate-tree/README.md).
