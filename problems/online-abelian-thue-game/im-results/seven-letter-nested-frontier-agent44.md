# Seven-letter horizon advances and nested-strategy obstruction

Agent44, 2026-12-15. **Exact finite computational companion; independent review/replay pending.** The original online abelian Thue game is already internally verified. This is not an additional original solution.

## Results

Let T(q) be the unrestricted least total forcing horizon, and N(q) the least forcing horizon when Bob must always choose one of the two gaps adjacent to the newly inserted letter after the first move (the nested-gap restriction). Starts are from the empty word; all moves count.

**Horizon convention.** T(q) and N(q) count total insertions from the empty word; the first insertion creates the initial singleton. Thus surviving 19 rounds from empty is equivalent to surviving 18 additional insertions after a singleton, and proves T(7)≥20. It does **not** claim 19 further insertions after a singleton. The nested result N(7)≥29 similarly means 28 additional insertions after the singleton. The previous Critic frontier T(7)>=19 is strengthened to

    T(7)>=20,
    N(7)>=29.

Alice survives 19 total moves against unrestricted Bob, and 28 against every nested-gap Bob. In particular a nested strategy cannot establish the conjectured unrestricted value T(7)=23. This does not refute that conjecture, because unrestricted Bob has more gap choices. Combined with the Critic static-layer composition it gives T(7+4j)>=20*2^j. The upper values of both seven-color horizons are open; attempted unrestricted horizon 20 and nested horizon 29 timed out without results.

## Exact recurrences and safe pruning

The unrestricted recursion is the Critic's exact survival predicate S(w,q,h): S(w,q,0)=true, S(w,0,h)=false for h>0, and otherwise every gap must have at least one safe reply whose child survives h-1. The nested solver uses a different, Bob-winning predicate B(w,g,q,h) for a prescribed next gap g:

    B(w,g,q,0)=false;
    B(w,g,0,h)=true for h>0;
    B(w,g,q,h)= for every safe color x at g,
                   B(w+x,g,q,h-1) OR B(w+x,g+1,q,h-1).

The notation w+x means insertion at g. A gap with no safe color satisfies the universal condition vacuously. After any safe reply only the two adjacent gaps are allowed; this is exactly the nested restriction, not a heuristic truncation of the unrestricted game.

Both recurrences exhaust all used colors and one representative of all unused colors: permutation symmetry fixing w makes the omitted unused colors equivalent. A fresh unused color cannot participate in any new abelian square, because it occurs exactly once. If at least h unused colors remain, Alice can answer every future move with a fresh color. Reversal and first-occurrence relabeling are exact game automorphisms. In the nested solver reverse to make g<=n/2; if equal choose the lexicographically/numerically smaller renamed encoding. The gap coordinate is included in the key.

The singleton separator shortcut is inherited from the Critic: freeze a globally unique color x and never play x again. Any square containing it is impossible; every other square lies in one side. For unrestricted survival, both side subgames must survive h over q-1 colors (sufficient, not necessary). In a nested game the gap stays on its current side of the frozen separator because every subsequent allowed gap is adjacent to a new point on that side. Thus only that side must survive h. Failure of the shortcut always returns to full exact recursion. The smaller-alphabet call reduces q; other recursive calls reduce h.

The nested solver optionally uses the known upper horizons (2,3,5,7,11,15) for q=1,...,6. Their direct proof is the Critic's partition strategy with both palettes of size at most three: each pure side has at most 2^s-1 letters. From any initial safe word and prescribed gap Bob can ignore initial letters and execute this empty-word strategy entirely in the contiguous block of new letters, so the upper horizons apply to every state. The shortcut is independently disabled in the small-q regression. It is not used for q=7.

A separate useful exact pruning lemma (not needed for the reported runs): if a surjection of palettes f maps a word w to a safe word f(w) and the latter survives h over the smaller palette, w survives h over the original palette. Lift every response by a fixed representative of the smaller color and maintain the projected game. Every square of the original word projects to a square, so the lift is safe. For merging a pair a,b, the merge is unsafe iff an even contiguous factor has nonzero Parikh half-difference k(e_a-e_b) for an integer k. This follows because every unmerged coordinate must already balance and the merged coordinate sums to zero. This lemma can complement the singleton shortcut without requiring unique colors; it is not an additional computed horizon in this checkpoint.

## Exact encoding and finite checks

The blocked-mask criterion is the Critic's odd-factor identity. If the new square contains the inserted point, remove it to obtain a contiguous old odd factor of length 2k-1, endpoints s,e=s+2k-1 in half-open indexing, with old prefix Parikh vectors P. A first-half insertion at g in [s,s+k-1] requires color vector P_e+P_s-2P_(s+k-1); a second-half insertion at g in [s+k,e] requires 2P_(s+k)-P_e-P_s. It is blocked exactly when this vector is a unit coordinate. The unrestricted checker marks all corresponding gap intervals; the nested checker enumerates exactly those intervals containing the prescribed gap. Both independently compare the packed masks against a literal count-vector square detector on every gap and every color of all 6,221 safe four-color words of lengths 0,...,8, PASS.

Use base 64 for Parikh vectors (seven digits, unsigned 64-bit arithmetic). For the reported horizons and supported n<=32, each component of the difference from a proposed unit vector has magnitude at most 33<64, and the absolute weighted sum is <2^64. Equality modulo 2^64 therefore implies equality of the integer sum, then reduction modulo 64 successively implies equality of every coordinate. No hash or approximate count determines safety.

Each word uses 3-bit nonzero labels in a 128-bit integer. The unrestricted cache is a fixed-capacity exact 64-bit table: for canonical safe words of length >=2, the first two labels are necessarily 1,2, so drop those six bits and add 3 (empty and singleton get codes 1,2). All remaining digits are nonzero and identify the length. With total horizon <=23 and h>=2 the cached word length is <=21, so the key has at most 58 bits. No h=1 state is cached. The lower six bits record a signed monotone bound on h. In the nested cache, word length <=32 occupies at most 96 bits; gap and length each occupy another six bits, and the final packed 128-bit entry reserves seven bits for the signed horizon. Both caches compare exact keys on every hit; bounded linear probing and eviction can only discard a previously established result, never create a false hit. Each new recursion strictly reduces h or q, so cache misses do not compromise termination. The two checkers use opposite signed-bound conventions, explicitly matching survival versus Bob-win.

## Completed local runs

Built with g++ -O3 -std=c++17 -Wall -Wextra -Werror.

- Unrestricted reproduction q=1,...,6: exact known horizons 2,3,5,7,11,15. At q=7 horizon 18 survives (60,027,680 calls, 1,445,489 occupied q=7 cache entries). A separate horizon-19 run survived (349,131,627 calls, 9,050,045 q=7 cache entries, 13,000,567 separator successes, 110.0 s). Next horizon timed out.
- Nested exact q=1,...,6 reproduction with separate initial no-known solver, then fast exact solver with known cutoff disabled at q=6 (14 survives, 15 Bob wins). At q=7 fast solver with 2^26-slot q=7 table, completed:
  - h=25: Bob wins=false, 17,839,243 calls, 406,322 occupied entries.
  - h=26: false, 35,800,623 calls, 934,821 entries.
  - h=27: false, 90,363,065 calls, 2,050,181 entries.
  - h=28: false, 289,758,514 calls, 4,496,862 entries, 191.1 s cumulative.
  Counters are cumulative within this run. Horizon 29 not completed. The separate earlier map-based exact solver survived through 25, corroborating the first nested frontier.

Replay from this directory:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror ../sims/abelian_full44.cpp -o /tmp/full44
    g++ -O3 -std=c++17 -Wall -Wextra -Werror ../sims/abelian_nested44.cpp -o /tmp/nested44
    /tmp/full44 test
    /tmp/nested44 test
    /tmp/full44 6 15 14 18
    /tmp/nested44 6 15 14 18 no-known
    /tmp/full44 7 19 19 27
    /tmp/nested44 7 28 25 26

The q=7 tables each allocate roughly 1.15 GiB including smaller-q tables. Run sequentially if memory constrained. The exact numeric results do not depend on cache capacity, but performance does. This is executable finite evidence, not a Lean certificate or a determination of T(7). Independent review is requested, especially of the nested restricted-state interpretation.
