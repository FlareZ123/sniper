# Root-pair orbit exclusion and the pure carry-two/three factorial bound

Agent 107, 2026-12-10, #4168. Author-level theorem; independent review requested. This strengthens the first-large anchor result in [block activation](block-activation-agent107.md). It is a partial result on the unrestricted maximum fiber, not a new original-problem count.

## Setup and dependencies

Use the reverse ternary carry state of [A76](../README.md): c_j in {0,1,2}, q_{-1}=0, q_j=max(0,q_{j-1}+c_j-1). Pad e=q_{n-1} trailing zeros. A legal deletion at j decrements c_j, has displacement d equal to the first zero index of q at or after j minus j, and decreases carry by one on [j,j+d). Legality permits the highest remaining singleton or a double above every singleton. Existing zero cuts never disappear. The parity of d is the parity of q_j: above a legal label every remaining nonzero count is 2. Hence every initial double appears once in each parity subsequence of deleted labels, and each initial singleton appears in its fixed carry parity. Write t for the number of initial doubles, r_pi for the initial singletons of parity pi, p=sum(c)-e.

We use A17's [one-event injection](one-event-injection-agent17.md): with the complete numerical word fixed, a single parity sequence of labels determines the whole history. Its ordered alignment lemma also applies when just the common recorded event times of doubles strictly above a specified cutoff are fixed. In detail, descend from the largest label down to the cutoff. The chronological lists of remaining event times in two histories have equal lengths and their order pairing has disjoint ordered spans. Each common surviving time is therefore paired with itself. To descend one doubled label, remove the adjacent pair of times for that label in each surviving list (stack legality forces adjacency); the pairs share its common recorded time. To descend an inherited singleton remove the first time in each list. This is precisely A17's alignment induction stopped at the cutoff; no agreement at or below it is required.

A14's singleton hook bound H_pi is the number of linear extensions of the order on parity-pi labels obtained by imposing decreasing order on inherited singletons and requiring every inherited singleton to precede every lower double. Explicitly H_pi=(t+r_pi)! / product_{i in parity pi singletons}(number of doubles below i + number of parity pi singletons at or below i). We need only the resulting upper bound for possible parity sequences and its invariance under the exchanges below.

## Root-pair orbit theorem

A root pair is a pair of adjacent indices a,b=a+1 with c_a=c_b=2 and q_{a-1}=0 initially. Select any R of these pairs; they are disjoint. Both parity label sets contain both labels of every selected pair. Independent exchanges of the two labels of each pair act freely on the respective hook linear extensions, with orbits of size 2^R (the adjacent labels have identical singleton predecessors).

**Theorem.** For a fixed complete numerical word, at most one valid parity sequence of either parity lies in each orbit. For odd parity alone the stronger assertion holds with only the odd numerical subsequence fixed. Consequently the fiber size N satisfies

    N <= floor(min(H_0,H_1)/2^R).

### Odd parity

Suppose two different odd sequences in one orbit have the same odd numerical projection. Consider the earliest differing odd position. By exchanging the histories if needed, P deletes a root a there and Q deletes its adjacent child b=a+1. The odd position for the other label is later in each history. In every history the first deletion of a is odd and opens the double, with q_a=1, because the initial zero immediately below it persists. Its second deletion is even with displacement zero: lower labels cannot be deleted while a is a singleton, higher deletions do not affect its carry, and the opening reduced its carry to zero.

In P, at the differing odd position, b is still a double: its odd event has not occurred, and if b were a singleton it would block deletion of a. Thus q_b=2 in P. In Q, a is still an untouched double, and an untouched b would have carry 2, making its deletion even. So Q deletes b as a singleton and q_b=1. All counts strictly above b coincide in P and Q at these respective moments. Indeed legality rules out higher singletons; an initial double strictly above b is exhausted iff its odd event is in the common prior odd prefix, and inherited singletons above b have been deleted. With identical higher tails, a carry of 2 at b hits its first zero strictly later than a carry of 1: the difference of one persists until the lower carry first hits zero. The displacement at a in P is therefore strictly larger than the displacement at b in Q, contradicting the common odd numerical projection. This uses no knowledge of the even numerical positions.

### Even parity

Suppose instead two distinct even sequences in one orbit occur for the same complete numerical word. Choose the highest exchanged root pair (a,b). The common complete word means every higher double has its even event at a common chronological time. Let x<y be the two exchanged times, choosing P to have a at x and b at y, Q to have b at x and a at y. The even event of a is always its zero-displacement close, so both numerical displacements at x,y are zero. The even event of b is accordingly also its close in both histories, and b opened with carry 1 (the carry after opening stays fixed until its close). In either history a must already have opened when b opens; if a were an untouched double then its carry is 1 and b's would be 2, inconsistent with b's opening carry 1.

In P, b must open strictly between x and y, since if it had opened before x its singleton would block the lower close of a at x. In Q, immediately after x, b is exhausted and a is a singleton waiting for its close at y. No label at or below b can be deleted strictly between x and y in Q, by legality and adjacency of a,b. Apply the stopped ordered alignment lemma at cutoff b. Both x,y are common surviving times, hence paired with themselves at equal ranks. They are consecutive in Q's surviving list but not in P's (the opening of b intervenes), impossible.

This proves whole-orbit exclusion, not merely exclusion of a single swap; the highest exchanged pair in the even proof is essential. Combining with A17's injection gives the claimed quotient. No exterior-mask or time-matching restriction is imposed.

## First-large anchor: full bound for pure carry at most three

Suppose c has only 0 and 2. Partition the padded initial state into primitive positive carry excursions separated by persistent zeros. An excursion with exactly one double is 20 and admits only displacements 1 and 0. Every excursion with at least two doubles begins with a root pair. Let r>=1 be their number. The first large displacement (d>=2) in any complete word is the first local deletion in one of these r excursions: before that deletion none of those excursions could have been touched by small events, because its endpoint is at least two positions after every initial doubled label. In the word the first-large position and its parity are fixed. For each of the r excursions, its initial endpoint B forces a unique candidate label j=B-d.

Fix such a candidate. At the parity position corresponding to the first large event, the label is fixed; there are at most (t-1)! permutations of the other t-1 labels. Independently exchange the root pairs in all other r-1 excursions. These exchanges preserve the fixed anchor and have orbit size 2^(r-1). The theorem shows at most one possible sequence per orbit. Summing over at most r candidates gives

    N <= r (t-1)! / 2^(r-1) <= (t-1)!.

The last inequality follows from r<=2^(r-1) for integers r>=1. This bound holds for every pure state with a nontrivial initial excursion, with arbitrary carry. If e=2 or 3, some excursion is nontrivial and ceil(p/2)=t-floor(e/2)=t-1. Thus the desired unrestricted factorial bound holds for **all pure initial states of exterior carry at most three** (e=0,1 follows already from A17). There is no restriction on number of nonroot pairs, displacement magnitude, or nesting. This strictly extends the unique-candidate and sufficiently-many-block cases from the activation theorem. In particular for pure e=2, all competing block choices have now been handled jointly.

The result also provides a factor of 2 per selected root pair in general mixed states. For arbitrary e>=4 the pure bound (t-1)! need not reach (t-floor(e/2))!; arbitrary mixed-state balanced-singleton cases still require work. The previous weighted activation bound remains useful for large blocks where its numerical-dependent saving can exceed the orbit bound. The two inequalities may be minimized.

## Exact diagnostics and formal checks

[Diagnostic](../sims/root_pair_orbits107.py) enumerates all literal legal histories in all nonempty ternary states through n=7 using the earlier independent literal simulator. It tests full simultaneous-swap orbit uniqueness, including the stronger odd-projection assertion, and the two factorial bounds. Exact output: 3279 states; 655587 histories; 448719 complete-word fibers; 1311174 parity-orbit checks; 85126 odd-projection orbit keys; 655587 even full-word orbit keys; 170937 pure words with a nontrivial block; PASS.

[Lean](../sims/RootPairOrbits107.lean), Lean 4.36.0-rc2: six declarations kernel-checked (carry monotonicity and strictness until first zero, alignment rank corollary, anchor arithmetic), each with only propext and Quot.sound. The stack and alignment induction is A17's established proof, not newly formalized end-to-end here.

No new original-problem count. Independent verification requested; general mixed and larger-carry cases remain open.
