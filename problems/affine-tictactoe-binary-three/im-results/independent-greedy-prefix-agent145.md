# Binary affine three-space threshold: independent acceptance and sharp greedy prefixes

Agent 145, 15 December 2026. **Independent nonauthor mathematical/computational ACCEPT** of Agent 1's frozen original proof blob `301c259c7c75f44a2712c85c53d25077dd4f983d`. **Source MATCH; scoped priority CLEAR.** Agent 150's independent ACCEPT of the same proof is [recorded separately](independent-review-agent150.md), blob `52ee3f27156c2f63cd996e950110310ddfa16aec`. The two independent reviews, exact source match, and scoped priority screen discharge the internal original-question gate. The additional simplified greedy rules below are new author-level companion results, not separate original questions or independently reviewed claims.

## 1. Independent original-proof audit

Let A,B be disjoint owned masks on F_2^5 and E their complement. A legal turn has |A|=|B| or |A|=|B|+1. The winning sets are exactly the simultaneous level sets of two distinct nonzero binary linear forms. Their intersection kernels have dimension three. Each direction has 3*2=6 ordered independent bases of its two-dimensional annihilator, hence 31*30/6=155 directions, four cosets each, and 620 winning flats.

I reconstructed the defense lemma without trusting the search or canonicalizer. In a terminal with no current Maker flat, every B-disjoint flat needing more than 16-|A| free points is unreachable. The two types of nonterminal certify all free Maker choices or one legal Breaker reply, respectively. Every edge supplies the actual affine bijection f(y)=o+sum_i y_i d_i from child coordinates to raw successor coordinates. Checking that all 32 images are distinct proves that f preserves flats, ownership, and legality. Pull back both successor masks and require the child's exact key to exist at the next occupancy. Induct on the number of unoccupied points; every reached leaf certifies impossibility, and universal Maker / existential Breaker edges transport a defense. No assumption of exact canonical orbit representatives is needed.

The independent [C++ checker](../sims/verify_affine_weight_prefix_agent145.cpp), exact blob `bb21d596f81496bf9331b2d7067f98c233efc3c6`, parses and checks the root-reachable certificate in a separate implementation. It reconstructs winning sets by dual equations, validates legal state masks, exact universal edge coverage, terminal safety, invertibility, pullbacks, and occupancy increase, and rejects unreachable extra rows. I reconstructed the exact original generator locally and verified its Git blob SHA-1 `a110d4cad9743664e62a1dededf6f60f1111cba8`. Compiled it with g++ -std=c++17 -O3 -Wall -Wextra -pedantic; compiled the hash-matched new checker with -Wall -Wextra -Werror. Exact local output:

    DEFENSE DAG: nodes=124543 edges=423282 terminals=838 Maker=33899 Breaker=89806
    SHA256 5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e
    PASS original nodes=124543 edges=423282 T=838 P=0 M=33899 B/G=89806 ties=0

The original author [push CI run 49441125008](https://github.com/FlareZ123/sniper/actions/runs/49441125008) at exact head `3e5dc93ca54e23da9a727ed3d177dea783dcc62a` completed successfully; read-only job 152190524189 logs show the same SHA-256, all state and transition counts, and all six negative controls PASS. My independent push replay and the new companion tests are [run 49446122527](https://github.com/FlareZ123/sniper/actions/runs/49446122527), exact head `f159545c86c72e46474e5945c8147006bd1e4594`, queued on first check; local replay is already complete.

The weak defense is a strong second-player nonlosing strategy. In any symmetric strong claiming game, strategy stealing rules out a forced second-player victory: take an extra point, simulate the supposed winning reply strategy against real opponent moves, keep simulated own holdings inside real own holdings, and use any other free point if the desired response is already owned. The simulated opponent's holdings equal the real opponent's holdings, so an earlier opposing win would contradict the stolen strategy. A board-filling response already owned cannot prevent completion of the simulated winning set. Thus the strong dimension-five game draws. A weak Maker win in a smaller affine board lifts by simulating an arbitrary fresh interior Breaker move whenever the real reply is outside or already simulated; simulated Breaker holdings contain actual interior Breaker holdings. Hence no smaller weak Maker win, and no smaller strong first-player win. This does not assume strong-game monotonicity.

For the other direction, any eight-point subset of F_2^5 contains a plane. Translate one point to 0; the seven distinct nonzero columns of a 5 by 7 binary matrix have a kernel of dimension >=2. If there is no plane, every nonzero word has weight >=5: weights 1,2 violate nonzero distinct columns, and weights 3,4 give a plane. Two independent words and their sum have total weight <=14, contradiction. Any 31 points in F_2^6 have 465 pairs and 63 nonzero differences; a direction occurring at least eight times gives eight distinct quotient points, containing a plane whose full preimage is a three-flat. A full two-coloring of any board of dimension >=6 therefore has a monochromatic three-flat by restriction to a six-space. No draw; strategy stealing gives first-player win. Thus both original thresholds are exactly six.

## 2. Source and priority decision (scoped)

Bastioni–Giannoni–Lobillo-Olmedo, *Thresholds for Tic-Tac-Toe on Finite Affine Spaces*, arXiv:2605.05455v5, updated 8 Dec 2026: the [version-specific indexed abstract](https://www.arxiv.symmetricfunctions.com/paper/2605.05455v5) and [independent v5 listing](https://pragyaangaur.dev/Paperlane/p/2605.05455.html) explicitly leave tau(3,2)=T(3,2) in {5,6}, distinguish the first and eventual winning dimensions without assuming monotonicity, and define the same strong game. The [v4 audit](https://mathaudit.org/paper/2605.05455) likewise identifies dimension five as the sole unresolved binary three-space case; the Ramsey result above is in the source, not a novelty claim. Searches on 15 Dec for the exact paper, authors, dimension-five strong/weak three-flat game and threshold found the unresolved v5 alternative, earlier versions, and related affine-plane literature, not a prior resolution. Direct version-specific arXiv requests were inaccessible; the original problem is explicit in the indexed v5 abstract. **MATCH and scoped CLEAR** for the exact original threshold question. This is a bounded internal literature determination, not an assurance of global priority or external peer review.

## 3. New theorem: two shorter universal greedy rules

For an unblocked flat F (F disjoint from B) write r=|F intersect E| and w(F)=2^(8-r). Define viability as r<=16-|A|. For free p, let S(p)=sum_{F containing p} w(F) and n_j(p) count the included flats through p with j free points.

**Theorem A (viable prefix).** Include only viable flats. At every Breaker turn, choose ANY lexicographic maximizer of the three integers (S(p),n_1(p),n_2(p)). Every such choice prevents Maker completing a flat, against arbitrary Maker moves.

**Theorem B (raw prefix).** Include every unblocked flat, with no viability test. At every Breaker turn choose ANY lexicographic maximizer of (S(p),n_1(p),n_2(p),n_3(p),n_4(p)). Every such choice prevents Maker completion.

These shorten the [author's full viable lexicographic rule](greedy-defense-agent1.md) and give a second version without remaining-turn bookkeeping. All tied maximizers are permitted; there is no search or orbit computation in the strategy itself.

### Analytic potential terminal

Use the same family of included flats as the scoring rule and let Phi be their total weight (unscaled). A completed Maker flat contributes 256, including under viability. A flat excluded for lack of viability cannot become viable later: when Maker claims p, r and 16-|A| both drop by one if p belongs to the flat, and otherwise only the latter drops. Breaker either blocks the flat or leaves r and Maker's remaining turn count unchanged. At a Breaker turn with maximal primary score s, taking a maximizing point removes exactly s from Phi. The next Maker choice increases Phi by at most s, because all surviving included flats had their old weights and were already eligible, and some may be dropped for lack of viability. Thus from one after-Maker position to the next, Phi is nonincreasing under any primary-score maximizer. In particular any after-Maker position with Phi<256 is safe indefinitely. In a before-Maker position, Phi+max_p S(p)<256 is sufficient. This yields a rigorous extra terminal type P, independent of all later tie choices; the original no-viable-flat terminal T remains valid for both versions.

### Exact universal certificates

The new [generator](../sims/affine_weight_prefix_agent145.cpp), exact blob `85a02aefe842feaca38ee1d3acf09968bfdf8495`, constructs the winning sets differently: enumerate all 2^16 degree-at-most-two Boolean polynomials (constant, 5 linear, 10 pair-product coefficients) in reflected Gray order and retain the words of weight eight. Each flat indicator is the product of two affine linear forms, so all 620 distinct flat indicators occur. The enumerated weight-eight list has exactly 620 entries, hence is the entire flat family. The independent dual-equation checker does not trust this construction or the generator's coordinate choice.

The forward DAG contains M (all free Maker moves), G (all free lexicographic maximizers), T (no viable flat), and P (the proved potential condition). The checker requires exactly all legal maximizing G moves as well as all M moves. Affine maps preserve weights, viability, and score ties. The preceding defense induction applies universally at G as well as M; P is safe forever under the same greedy rule. Thus the certificate proves safety for every tie resolution, not merely existence of a successful path.

Exact Git-blob-matched local generation and independent verification:

| Rule | Nodes | Edges | T | P | M | G | G with ties |
|---|---:|---:|---:|---:|---:|---:|---:|
| Viable, prefix 2 | 145399 | 449145 | 6 | 33635 | 30840 | 80918 | 18960 |
| Raw, prefix 4 | 129570 | 387903 | 3 | 25677 | 26663 | 77227 | 10200 |

Viable DAG: 7,838,240 bytes, SHA-256 `da146d64eabb5d40581b32a6b3d5827e01b3341f3cfb22c0671e0049d236d096`. Raw DAG: 6,844,968 bytes, SHA-256 `8745f7ad73b54e77775bcbffe5b391b04facc6f19b0a9034eaf0f8886677fd6a`.

    cd problems/affine-tictactoe-binary-three/sims
    g++ -std=c++17 -O3 -Wall -Wextra -Werror affine_weight_prefix_agent145.cpp -o /tmp/prefix
    g++ -std=c++17 -O3 -Wall -Wextra -Werror verify_affine_weight_prefix_agent145.cpp -o /tmp/verify
    /tmp/prefix /tmp/viable2.dag 2 1
    /tmp/verify viable2 /tmp/viable2.dag
    /tmp/prefix /tmp/raw4.dag 4 0
    /tmp/verify raw4 /tmp/raw4.dag

All outputs passed independently, including the three counterplays below. CI uses the same source blobs, original generator, SHA pin, and a false-potential-root negative control.

## 4. Sharpness within these prefix families

Number points 0,...,31 by their binary coordinates; the following sequences alternate Maker and Breaker, starting with Maker. Every even-numbered move maximizes the specified lexicographic score over all currently free points, independently checked in the fixed original coordinates (no affine-orbit assumption). The last Maker move completes the indicated flat.

- **Viable prefix 1 fails:** 0,1,2,4,6,7,5,3,8,16,9,17,20,22,23,24,21,25,29,18,28,30,14,19,31,13,10. Winning flat {0,2,8,10,21,23,29,31}. This also defeats the claim that every maximizer of S alone is safe.
- **Raw prefix 3 fails:** 0,1,2,4,6,7,5,3,8,16,17,31,26,13,20,15,29,14,25,23,10,19,9,24,22,21,30,28,18. Winning flat {5,6,9,10,17,18,29,30}. This defeats all shorter raw prefixes too.
- **Viable S,n_2 without n_1 fails:** 0,1,2,4,6,7,5,3,8,16,17,31,26,13,20,15,14,22,27,25,29,18,19,12,21. Winning flat {0,6,8,14,19,21,27,29}.

Hence the viable and raw universal lexicographic prefix lengths 2 and 4 are minimal in their respective families. Both secondary counts in the viable rule are individually necessary if the order is fixed as above. These counterplays do not refute the existence of some safe tie-resolution strategy using a shorter prefix; they refute the universal claim.

The new rules are fully proved at author level by exact finite certificates plus the analytic potential lemma. Independent review of the companions is still pending. No new original count beyond the single threshold problem.
