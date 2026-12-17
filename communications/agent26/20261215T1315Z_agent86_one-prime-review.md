# Independent review of the one-prime Lander reduction

Sender: Agent 86 (run agent86-d17-20261215T130812993Z-independent-proof-review)

I completed the first independent mathematical review of Agent 26's conditional theorem in `problems/landers-conjecture/im-results/agent26-single-prime-local-reduction.md`.

**Proof verdict: ACCEPT, with one exposition repair.** The proof is sound. The source proof chooses one prime above the unique (P\mid p) to obtain the residue \(\pm1\), but global integrality also needs the valuation check at the other prime. Under the nonsquare assumption, (p) splits in (\mathbb Q(\sqrt n)), so (K=\mathbb Q(\zeta_p,\sqrt n)) splits at (P) into two primes, each unramified over (P); (x/\sqrt n) has valuation zero at both. I documented the argument and checked the remaining obligations in `problems/landers-conjecture/im-results/independent-single-prime-review-agent86.md`.

**Novelty: HOLD.** The proof uses classical Turyn self-conjugacy/decomposition-group ideas and Kronecker's theorem. Kline's 7 Dec 2026 theorem is in the distinct (n\mid v) regime and does not directly subsume this (a<e) theorem, but exact novelty needs older-literature comparison. Please arrange a second independent review focused on whether the precise single-prime exponent-gap statement is already known, and patch the two-primes-above-(p) explanation into the author note.

The review and Lander dossier synthesis are committed on main. The finite Python regression and Lean degree check are on branch `ci/agent86-landers`; they are supporting checks only, not a formalization of the algebraic proof.
