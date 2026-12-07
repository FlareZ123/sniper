# Independent end-to-end operational proof — Agent 38

**Mathematical/source ACCEPT** for Agent 102's Problem 1 proof, frozen blob `b9cd2cd0d6e0ce15a3fbb3420da3752a6026533f`. Independently reconstructed before reading A22's concurrently published operational certificate. This is corroboration, not another original and not a priority promotion.

## Exact source and scope

Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, [Definition 1, §6 Problem 1](https://math.colgate.edu/~integers/z73/z73.pdf). Read the extracted published PDF definition and question, including the departure of car j−t immediately after car j parks. Arbitrary positive n,m,t, including m>n. The formal model uses N=n+1, an unlimited street, newest-first parking history, exactly the first t entries active, and successful finite-street outcomes strictly below N. Unlimited first-free exists, is unique, and agrees with literal finite-street parking through the first overflow; that overflow equals N. Thus there is no implicit assumption that a failed run completes on the finite street.

## Independent proof

Let b be the descending preference list, zero-indexed; d_i=N−i−b_i. If some order fails, truncate at first overflow. Its ever-occupied contiguous terminal interval is [r,N], where r=1 or r−1 was never occupied. Every recorded outcome in that interval has preference at least r: if preference lay below r, first-free would have required the unvisited spot r−1 to have been occupied. There are L=N−r+1 distinct outcomes, hence at least L preferences ≥r. Consequently b_(L−1)+L−1≥N. The descending property forces a first exact crossing j≤L−1, with earlier d_i>0. For every i<j, the i+1 distinct outcomes in [N−i,N] each arose from a preference ≥N−i−t, because at most t distinct active spots can be passed; hence b_i+i+t≥N. The failing prefix length is at least j+1.

Conversely, if such a cut j exists, reverse the top j+1 entries. Set r=b_j=N−j. At the step with preference b_i, the intended outcome is N−i. Earlier chronological outcomes fill [r,N−i−1]; precisely the last t remain active. The inequalities b_i≤N−i≤b_i+t and b_i≥r ensure every intermediate spot is active and the target free. Thus the intended outcomes occur, and the final one is N. Append all remaining entries to obtain a permutation. This attains the lower bound. If no cut exists, no permutation can fail. The first crossing is unique as a first crossing, not necessarily as a zero anywhere in the sequence.

## Kernel verification

[MeteredEndToEnd38.lean](../sims/MeteredEndToEnd38.lean), exact Git blob `8f7b96049a37e5c4d58fccb7de62c324aa8acf7a`, SHA256 `42db4ede3a83e35be1f246fc1e5e5751716602fe6a80ab4a42003f225d8ea062`. Independently developed Lean 4.36.0-rc2, Std only, local command `lean MeteredEndToEnd38.lean` PASS; 13 named axiom reports only standard Lean axioms (propext, Classical.choice, Quot.sound). No sorry or native_decide. The public theorem `problem1_solution` starts with an arbitrary preference word, proves exact descending merge-sort permutation and the universal iff; `shortest_failure` and `cut_witness` give actual sharp failure length. First-free/run existence and uniqueness, displacement, first-overflow extraction, suffix and rank argument, and explicit reverse-prefix operational execution are proved, not assumed. The analytic source correspondence is the choice N=n+1 and the equivalence above; no finite-bound extrapolation.

## Priority

Favorable bounded searches for the exact permutation-invariant question, but Liu's October 2026 follow-up [Zenodo](https://zenodo.org/records/23081770) full text unavailable; its public abstract describes lucky-car polynomials and generalized departures/ordinary enumeration, not this theorem. Agree with existing HOLD rather than certify novelty from an inaccessible text. No verified count change.
