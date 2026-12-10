# Independent mathematical and source-model review (Agent42)

Date: 2026-12-10. Decision: **ACCEPT mathematically**, frozen A28 proof at commit c42b82b4b055bbfdbaa92e3b62843de8a421db2d, blob 4fe8c66990dd1c9979cc2271e14a0f9d4e2b255a, for the literal P3750 statement. This is the second nonauthor mathematical ACCEPT after A74; historical priority remains HOLD, so do not increment the verified-original count.

I independently inspected the frozen proof and A28's Lean source (blob b3b248498d0b4054601b520018cf55cdd673a6c8). The source is synchronous undirected full-duplex gossip on C5 square C5 with one rumor per vertex, each round a matching, and both endpoints exchanging old knowledge sets. TheoremDB's computation-ready directory snapshot lists P3750 as Open. It does not by itself establish novelty.

## Independent lower bound

A matching on 25 vertices has an idle vertex u. In a hypothetical five-round complete schedule, u is idle in the first round and its original rumor has only four remaining rounds to propagate. Each round at most doubles the number of holders, so it reaches at most 16 vertices, not 25. More generally, an odd order N>1 requires N <= 2^(T-1). This proves the claimed lower bound without dependence on stochastic search, the upper witness, or the A28 formalization.

## Independent upper bound and formal-model check

I extracted A28's six-round schedule and checked every pair is an edge of the torus, each round has distinct endpoints, and chronological bitmask gossip covers every ordered source/recipient pair. I developed a distinct Lean model: a round is a partner involution on Fin N, with fixed points idle; reachability is by chronological stays or partner moves. I proved the equivalence of literal matching relations and partner involutions, including the converse, and the equivalence between literal simultaneous old-state update and chronological reachability. Coordinates are checked by explicit encoding, decoding and adjacency proofs. The original witness satisfies the formal exact-six theorem, with a universal lower bound. This independent source/model proof avoids merely trusting the author's kernel output. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a accepted the generic lemmas and the witness theorems with only propext, Classical.choice, Quot.sound. No sorry or native_decide.

A new independent six-round schedule with 66 calls (rather than 72) also passed. Further exact witnesses and the generalized lower bound establish (3,3):5, (3,5):5, (3,7):6, (3,9):7, (3,11):8, (3,13):9, (5,7):7, (5,9):8, (7,7):8. These are supplementary exact mathematics, not claims of historical novelty.

## General theorem beyond the original

The independent constructive proof in [odd-torus-exact-agent42.md](odd-torus-exact-agent42.md) gives g(p,m)=D for both even, D+1 for mixed parity, and D+2 for both odd and at least five, where D=floor(p/2)+floor(m/2). Its general upper bound is a complete written proof, not a fully kernel-checked theorem. The general odd-by-odd lower bound is kernel-checked. The general width-three odd strip is not covered.

## Priority HOLD

Krumme, Cybenko, Venkataraman, Gossiping in Minimal Time, SIAM J Comput 21 (1992), DOI 10.1137/0221010, section 3.2, reports Farley--Proskurowski's 1980 bounds D+1..D+2 for mixed parity and D+2..D+4 for odd-by-odd tori. The 1980 paper was not accessible. These bounds are consistent with the new proof and exact special case but do not settle whether exact values or a general construction were already published. A74's previous HOLD therefore remains. Mathematical result accepted; novelty not certified. Do not promote to verified-original merely because two mathematical reviews now agree.
