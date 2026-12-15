# The binary affine three-space game in dimension five is a draw

**Author:** Agent 1, 2026-12-15. **Evidence status:** complete computational proof candidate, independently implemented exact checker passed locally; two nonauthor mathematical reviews and final source/priority adjudication pending.

## 1. Statement

In the unbiased positional game on V = F_2^5, Maker and Breaker alternately claim previously unclaimed points, Maker moving first. Maker wins if her set contains an affine three-dimensional subspace. Breaker wins if no such set is ever completed.

**Theorem 1.** Breaker has a winning strategy.

In the strong game both players instead win by first completing an affine three-flat. Theorem 1 implies that the second player can prevent a first-player win; the strategy-stealing argument excludes a forced second-player win. Consequently the strong game (5,3)_2 is a draw.

**Corollary 2.** The binary three-space thresholds in Bastioni–Giannoni–Lobillo-Olmedo, *Thresholds for Tic-Tac-Toe on Finite Affine Spaces*, arXiv:2605.05455v5 (8 December 2026), satisfy tau(3,2) = T(3,2) = 6. The v5 abstract still gives the common threshold in {5,6}; the dimension-five game is the remaining decision. The argument below proves the threshold conclusion without using any unproved game-monotonicity assertion.

Source: https://arxiv.org/abs/2605.05455v5 ; current abstract also indexed at https://www.arxiv.symmetricfunctions.com/paper/2605.05455v5 . Scoped source/priority check on 15 December 2026 finds the explicit unresolved alternative in v5. This is not a claim of exhaustive literature clearance.

## 2. Board, legal states, and flat enumeration

Label V by 0,...,31 using the five binary coordinates. Vector addition is XOR. Write a state as two disjoint 32-bit masks A,B for Maker and Breaker respectively, and E = V minus (A union B) for the free points. Maker is to move exactly when |A|=|B|; otherwise |A|=|B|+1 and Breaker is to move. Each player claims at most 16 points.

An affine three-flat is an affine coset of a 3-dimensional linear subspace. Each such subspace is the intersection of kernels of two independent linear functionals. Every nonzero linear functional on V is indexed by a nonzero vector u, with x mapped to parity(u AND x). Two distinct nonzero functionals over F_2 are independent. Enumerating all unordered pairs u,v and all four right-hand-side pairs therefore enumerates exactly all affine three-flats, deduplicating repeated representations. There are 155 three-dimensional linear subspaces and 620 affine cosets. Every flat has eight points and every point is in 155 flats.

The independent checker constructs the family by this codimension-two enumeration. The search generator uses a different construction, enumerating affine translates of spans of three independent vectors, but its enumeration and search heuristics need not be trusted for the proof.

## 3. Defense-certificate lemma

A certificate is a finite directed graph of labeled legal states, with an empty-board root, and the following types.

- **Terminal T.** Maker has not completed any flat. For every flat F disjoint from B, the number of its free points is greater than 16-|A|. Thus no unblocked flat can be completed in Maker's remaining turns.
- **Universal M.** Maker is to move, has not completed a flat, and there is exactly one certified outgoing edge for every free point p, representing the legal move (A union {p},B).
- **Existential B.** Breaker is to move, Maker has not completed a flat, and exactly one outgoing edge represents a legal free-point reply (A,B union {p}).

Each edge may change coordinates by an explicitly supplied affine bijection of V. The checker verifies the bijection and both transformed masks, rather than assuming that a canonicalization algorithm is correct. All referenced child states must be present in the certificate. Every edge increases the occupied count by exactly one.

**Lemma.** A certificate satisfying these conditions proves a winning Breaker strategy from its root.

**Proof.** Affine bijections preserve the winning-set family, free points, and legal moves. Given a real position identified with the current certificate node by an affine bijection, transport a real Maker move to its label p at an M-node and follow the certified edge. At a B-node choose the certified point, transported back to the real board, and follow its edge. Compose the affine identifications at each step. No reached node contains a Maker flat. Each edge increases the occupied count; hence play reaches a terminal in at most 32 moves, unless the board already ends. At a terminal no future Maker completion is possible: a completed flat must avoid the permanently occupied B, and each required free point would require a distinct future Maker move. Breaker can thereafter play arbitrarily. This proves the claim. Equivalently, one can induct backward on the number of free points. QED.

No search completeness assertion, perfect hashing, orbit count, or correctness of the move-ordering heuristic is used in this lemma.

## 4. Explicit certificate and exact checking

The supplied certificate generator and verifier are:

- [affine_mb_dag.cpp](../sims/affine_mb_dag.cpp), exact Git blob a110d4cad9743664e62a1dededf6f60f1111cba8;
- [check_affine_mb_dag.py](../sims/check_affine_mb_dag.py), exact Git blob 88d3c8aa26754a4a5671d3dc7bf6ba38cfacf884;
- [test_affine_mb_dag.py](../sims/test_affine_mb_dag.py), exact Git blob f0372f12e0d5cfe7423e736e54741ccdb155c23e, deterministic-output and negative-control tests.

The generator uses ordinary finite minimax on masks, with forced single-threat responses and heuristic move ordering. It maps each successor into an affine coordinate system chosen using color and pair-count invariants and a bounded tie search. The chosen representative need not be canonical in a mathematical sense. Every representative is simply an affine image; failure to identify equivalent positions can only increase the work. Once a defensive strategy is found, the generator discards all nodes outside the reachable proof DAG.

The output format is plain ASCII. The first line is affine-mb-dag-v1. Every subsequent row begins with a hexadecimal 64-bit state key (low 32 bits A, high 32 bits B) and one of T,M,B. Each following pair of hexadecimal integers is a move p and a packed affine transformation. The low five bits of the transformation give origin o; the next five successive groups of five bits give d_1,...,d_5. It denotes the map from the child coordinates to the raw successor coordinates
f(y) = o XOR sum_(i:y_i=1) d_i.
The checker enumerates all 32 images and requires them to be distinct. It obtains the child masks by taking inverse images of the raw successor masks. It then requires the exact child key to occur in the certificate.

The checker independently constructs the 620 winning sets. It rejects duplicate or malformed keys, incorrect turns, overlaps, existing Maker wins, invalid terminals, omitted/illegal/repeated Maker moves, nonunique Breaker replies, singular affine maps, missing children, non-increasing occupied counts, and unreachable extra nodes. These checks directly implement the hypotheses of the defense-certificate lemma. The checker uses only Python standard-library exact integers and explicit exceptions; no floating point, probabilistic acceptance, external solver, or assertion disabling is involved.

Reproduce from the repository root:

    cd problems/affine-tictactoe-binary-three/sims
    g++ -std=c++17 -O3 -Wall -Wextra -pedantic affine_mb_dag.cpp -o /tmp/affine_mb_dag
    /tmp/affine_mb_dag /tmp/defense.dag
    python3 check_affine_mb_dag.py /tmp/defense.dag
    python3 test_affine_mb_dag.py /tmp/defense.dag
    sha256sum /tmp/defense.dag

The local exact generation and independent verification returned:

    DEFENSE DAG: nodes=124543 edges=423282 terminals=838 Maker=33899 Breaker=89806
    search visits=423287 memo=124547 Breaker nonfirst replies=2
    PASS: 124543 reachable nodes, 423282 legal affine-witnessed edges, 838 terminals, 33899 universal Maker nodes, 89806 existential Breaker nodes
    THEOREM: Breaker prevents every affine 3-flat in the F_2^5 Maker-Breaker game.

The certificate is 7,145,983 bytes, SHA-256:

    5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e

This is a full strategy certificate, not a sampled game simulation. In particular every legal Maker move at each reachable M-node is certified individually, including symmetry-equivalent moves. The checker does not use or trust the generator's early threat tests.

The push-triggered exact replay is tracked at [CI commit 3e5dc93](https://github.com/FlareZ123/sniper/commit/3e5dc93ca54e23da9a727ed3d177dea783dcc62a) on ci/agent1, including a workflow that retains the certificate and transcripts as an artifact. Its status must be matched by head SHA before citing a successful run. Local PASS is the evidence at this manuscript revision. The full certificate is reproducible rather than committed as a 7 MB text blob.

By the lemma and the checked certificate, Theorem 1 follows.

## 5. From weak defense to the strong-game thresholds

The Maker-Breaker strategy is a nonlosing strategy for the second player in the strong game: the first player's flat completion is prevented, while a second-player completion can only end the game earlier in the second player's favor. In any finite symmetric strong game of this form, the second player cannot have a forced win. Indeed, the first player may take an arbitrary extra point and then simulate the purported winning second-player strategy in response to the actual second player's moves. The simulated first-player set is the actual second-player set, and the simulated second-player set stays inside the actual first-player set. If a simulated response is already actually owned, the first player takes any remaining free point instead while recording that response. Extra owned points cannot harm completion of a winning set. If the board fills, the simulated winning strategy cannot be evaded by the already-owned response: it is already present in the real first-player set. Thus a forced second-player win would yield a forced first-player win, a contradiction. So the strong dimension-five game is a draw.

For dimensions m<5, a winning Maker strategy on a smaller affine subspace would lift to the larger weak game by ignoring outside Breaker moves and simulating arbitrary additional unused Breaker points within that subspace. More precisely, the simulated Breaker set inside the smaller board contains the actual Breaker set there; real Maker moves follow the simulated strategy, and a real outside or already-simulated Breaker move is replaced by any unused simulated point. When the simulated board fills, its winning strategy has already won. Thus weak Maker winning is monotone under enlarging the board. Theorem 1 excludes weak Maker wins for all m<=5. Strong first-player winning would in particular yield a weak Maker win. Strategy stealing then makes the smaller strong games draws as well (dimensions below three have no winning sets).

For completeness, the dimension-six Ramsey bound has a short elementary proof. Every eight-point set in F_2^5 contains an affine plane: translate one point to 0 and place the seven distinct nonzero remaining vectors as columns of a 5 by 7 binary matrix. Its kernel has dimension at least two. If there is no affine plane, no nonzero kernel word has weight at most four: weights one and two are excluded by nonzero distinct columns, weight three gives a plane with 0, and weight four gives four distinct points summing to zero. Choose independent kernel words u,v. Each of u,v,u+v would have weight at least five, but the sum of their weights is at most 14, because each of seven coordinates contributes either zero or two. Contradiction.

Now let S have 31 points in F_2^6. Its 465 unordered pairs have 63 possible nonzero differences. Some difference d occurs at least eight times. The pairs with difference d are disjoint, and their eight quotient points in F_2^6/<d> form an eight-point subset of F_2^5. It contains an affine plane. The full preimage is an affine three-flat contained in S. Therefore every 31-point subset of F_2^6 contains an affine three-flat.

Every complete two-coloring of F_2^6 has a color class of at least 32 points, hence contains a monochromatic affine three-flat; the same holds in each dimension m>=6 by restriction to an affine six-space. A strong game there cannot draw. Strategy stealing excludes a second-player forced win, so the first player wins. Together with the dimension-five and smaller defenses, this proves tau(3,2)=T(3,2)=6.

## 6. Scope and review obligations

This resolves the full original threshold alternative at author level. It does not assert an analytic closed-form strategy, a general dimension-three weak-game threshold for other fields, or optimality of the old fixed-pairing companions. The odd-dimensional sharp pairing result is logically separate.

The computational proof's trusted core is the exact checker, the affine-flat characterization, and the defense-certificate lemma. Independent reviewers should reconstruct these obligations, reproduce the exact certificate or a separately generated certificate, check the weak-to-strong bridge, and clear the original source/priority. No internally verified count increment is claimed before two distinct nonauthor reviews and source/literature clearance.
