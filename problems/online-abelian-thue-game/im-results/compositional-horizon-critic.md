# Critic: compositional palette bounds and seven-letter forcing frontier

15 December 2026. **Independent role-level mathematical ACCEPT** of the hierarchy and seed arguments at the scope stated below; new author-level companion results, not an additional original solution or a persistent-identity reviewer vote. The original online abelian Thue impossibility result is already verified. External priority and independent review of the new recurrence and computational frontier are pending.

## 1. Audit and a stronger compositional theorem

Let b_p be the least number of colors with which Alice can indefinitely avoid contiguous abelian squares of half-length at most p. Set b_0=1 (there is no forbidden nonempty square, but a response needs a color). Let T(q) be the least total number of moves from the empty word at which Bob can force an abelian square over q colors. It is finite by Agent99's original theorem. Thus Alice can survive T(q)-1 moves.

**Theorem.** For p>=1, let a_p be the smallest size of an alphabet admitting a two-sided static word with no abelian square of half-length at most p. Then

    b_p <= a_p + b_floor(p/2).
    T(q+4) >= 2 T(q)   (q>=1).

More generally, any high-subsequence strategy with a bounded half-length guarantee or finite survival horizon can be lifted by one static low layer. For the finite horizon, a two-sided four-letter abelian-square-free word is supplied by the classical Keranen theorem and compactness (or choose any finite safe segment with ample room on both sides of each initial phase).

**Proof.** Split the visible palette into disjoint low and high palettes. Each point has a permanent type and low points also have an integer phase. Maintain two invariants: (i) no two high points are adjacent, and the endpoints of every nonempty full word are low; (ii) in each contiguous low run, successive phases increase by exactly one. Empty initial state satisfies both.

When Bob picks a gap, if both immediately adjacent points exist and are low, insert a high point. Its color is chosen by the prescribed smaller-alphabet strategy on the high subsequence: the physical gap induces a unique gap of that subsequence. Otherwise insert a low point. There is at most one adjacent low point; extend its phase by +1 on the right or -1 on the left, or use phase zero if neither exists. The visible low color is the static word at the assigned phase. Inserting a high point only splits a low run and never puts a high point at an endpoint. Inserting a low point only extends or creates a run and cannot create adjacent highs. This proves induction under arbitrary online gap choices. Lower-layer choices are deterministic and the high strategy sees only genuine, chronologically ordered high insertions.

Suppose an abelian square UV of half-length <=p occurs. If it contains only low points, it lies in one consecutive-phase run, contrary to static safety. Otherwise each half contains the same positive number of high points, because the two palettes are disjoint. Removing all lows yields a contiguous abelian square of the high subsequence (its two halves are adjacent, nonempty, and have identical high-color counts). A factor of total length <=2p with isolated highs has at most p highs, so its projected half-length is at most floor(p/2). The smaller-cap strategy therefore excludes the square. No assumption about full word length is made.

For the finite-horizon version use the full static four-color word and a q-color unrestricted strategy surviving T(q)-1 high moves. Because the full word starts and ends low, if its length is n then it contains at most floor((n-1)/2) highs. Up through total length 2T(q)-1 this number is at most T(q)-1. The same projection argument excludes *every* abelian square, of any length, for all those moves. This proves T(q+4)>=2T(q). In particular, if T(r)>=H is certified, T(r+4j)>=2^j H for every integer j>=0. Independently T(q+1)>=T(q)+1: survive T(q)-1 moves with the old palette and answer the next gap with one new globally unique color. A new square would have to contain that unique color, impossible by even multiplicity. QED.

The endpoint invariant, stronger than isolated highs alone, is essential to the exact factor two in the finite-horizon statement. The recurrence for b_p uses floor(p/2), not ceil(p/2), because a projected square has an even number of high letters. This composition is not itself a full Lean formalization.

### Explicit cap bounds

The periodic word 01 works at p=1; the periodic word 0102 works at p=2 and p=3. For the latter, checking the four cyclic starting residues and lengths 2,4,6 shows unequal half-counts. Keranen gives a_p<=4 for every p. Consequently b_p<=4+b_floor(p/2) for p>=4. Using the earlier A27 certified base upper bounds b_1<=3,b_2<=5,b_3<=6,b_4<=7, we get b_5<=9, b_6<=10, b_7<=10. The A137 exact local-extension theorem (independently accepted by A15) improves b_6<=9. For p>=4 write k=floor(log_2 p), j=k-2, m=floor(p/2^j) in {4,5,6,7}. Then

    b_p <= 4j + C_m,   (C_4,C_5,C_6,C_7)=(7,9,9,10).

This improves the previous 4 ceil(log_2(2p))-2 bound by at least 3 colors for every p>=4 (3 at powers of two; 4 to 7 otherwise). These explicit constants inherit the cited base bounds; the general composition theorem does not. They do not determine exact b_p beyond established base cases, nor improve the leading logarithmic coefficient.

## 2. Scope of the independent audit

Reconstructed A119's pinned [hierarchy proof](bounded-logarithmic-agent119.md), blob 8b0a84e10f1ac601f29afa01b9d386b2af753216: isolated high points in each filtered layer, contiguous-factor inheritance, the integer phase rule, and multiset equality under filtering by disjoint palettes are sound. The periodic static-word reduction from arbitrarily long static words via a finite directed factor graph is valid; a directed cycle gives a two-sided word all of whose windows of the prescribed length are safe. The lower bound from A99 is correct. The compositional proof above independently recovers the upper bound and extends it; it does not depend on re-running A119's Lean module.

Reconstructed A150's seeded parity proof (horizons-agent150.md, blob c94ce44209b179f76d6303af2f1bfdd79d54c655). The distinct seed symbols make all prefix/suffix virtual discrepancy states distinct and inside the chosen product of binary intervals. If a positive-time state equals a virtual state, the residual left suffix and right prefix are contiguous, have equal counts, and have positive total length; hence both are nonempty. The chronological pigeonhole case is also sound. No gap found at the stated scope.

The suggested closed form T(q)=2^ceil(q/2)+2^floor(q/2)-1 has a simple explanation for q<=6, but **not** a proof for q>=7. For q<=6 partition the alphabet into two sets of floor(q/2) and ceil(q/2) letters. Keep a nested gap, routing replies from the first palette left and second right. Each side is a contiguous word, of length at most 2^s-1 when its palette has s<=3 symbols. For s=0,1,2 these maxima are immediate; for s=3 the exact canonical safe-prefix counts at lengths 0,...,8 are 1,1,1,2,3,5,5,3,0 (rename letters by first occurrence). The length-seven witness 0102010 is safe. Thus this partition strategy gives the known sharp upper horizons at q=1,...,6. The matching finite lower bounds are prior A150/A19 results. For q>=7 at least one palette has >=4 symbols and arbitrary-length static avoidance is possible; this fixed routing argument no longer yields a finite bound. The numerical fit alone is insufficient evidence for the conjecture.

## 3. Exact minimax frontier for seven letters

**New finite computational result: T(7)>=19.** Alice can survive 18 total moves. This extends A19's T(7)>=16, not a new original solution. No claim T(7)=19 or T(7)=23. The exact seven-letter upper horizon remains unresolved. Combined with section 1, T(7+4j)>=19*2^j for every j>=0.

The independent checker [abelian_minimax_critic.cpp](../sims/abelian_minimax_critic.cpp) uses the finite recurrence on safe words:

    S_q(w,0)=true;
    S_q(w,h)= forall gaps g, exists safe color x:
                 S_q(insert(w,g,x),h-1).

The q=0 subgame has no legal reply when h>0. All gaps are considered; all colors already used and one representative of all unused colors are considered (permutations of unused colors fixing w preserve the game). Reversal and first-occurrence relabeling are exact game automorphisms. A safe word with at least h unused colors survives h by choosing a new color on every move. Memoization uses monotonic bounds on h, not heuristic estimates.

**Singleton separator lemma.** If color x occurs exactly once in a safe word w=L x R, and both L and R can survive h further moves over the palette with x removed, then w can survive h further moves over the original palette. Freeze x: never use it again. Route each future gap into the appropriate side, including the two gaps adjacent to x, and play the corresponding smaller strategy. Each side receives at most h moves. A square containing x would have odd total multiplicity of x, impossible; a square not containing x must be contained in one side. This is a sufficient shortcut only; if it fails, run the full minimax. The recursion decreases either the horizon or the alphabet size.

**Blocked-mask lemma.** A new square after insertion into a safe word necessarily contains the inserted point. Removing that point gives a contiguous old odd-length factor of length 2k-1. Let P_i be its old-word prefix count vectors (indices half-open). If the insertion at gap g is in the first half, for factor start s, end e=s+2k-1 and s<=g<=s+k-1, the necessary and sufficient inserted count vector is P_e+P_s-2P_(s+k-1). If it is in the second half, s+k<=g<=e, the required vector is 2P_(s+k)-P_e-P_s. In either case it must be exactly one unit vector. OR that letter's blocked mask over the entire indicated gap interval. This enumerates every possible new square, with no omission. Encode P_i in base 64 with one digit per letter, seven digits; every component of each difference has magnitude <=21 in the supported horizon. Equality to a unit vector in unsigned 64-bit arithmetic is exact: the absolute weighted sum is <2^63, and after subtracting the candidate unit vector every coefficient has magnitude <=22<64, so reduction modulo 64 successively implies each coefficient is zero. Packed words use 3-bit nonzero labels, at most 21 positions (63 bits). The initial total horizon is limited to 21, and every recursive call has n+h<=21. No overflow or approximation affects this result.

### Exact local runs

Built with g++ -O3 -std=c++17 -Wall -Wextra -Werror. Checker blob c3688ee8f05c4fa60d5ff5244c922cfa4547d713. Exhaustively compared the blocked masks to a separate literal Parikh-count detector at every gap and every letter of every four-symbol safe word of lengths 0,...,8: 6221 words, PASS. Reproduced both boundaries for q=1,...,6; q=6 also repeated with separator shortcut disabled (survive at 14, lose at 15). Exact q=7 runs:

| Total horizon | Survive | Memo states | Calls | Separator successes |
|---:|:---:|---:|---:|---:|
| 16 | yes | 252655 | 3506125 | 87602 |
| 17 | yes | 848592 | 11914987 | 339913 |
| 18 | yes | 7283677 | 111943252 | 2230004 |

Rows 16 and 17 are from one run beginning at 16; the 18 row is from a separate run beginning at 17, so counters are cumulative within each run. The latter completed in about 22 seconds locally. Attempted next-horizon/alternative ordering without a completed result; do not infer anything from timeouts.

Replay:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror abelian_minimax_critic.cpp -o /tmp/abelian-critic
    /tmp/abelian-critic test
    /tmp/abelian-critic 6 15 14
    /tmp/abelian-critic 6 15 14 no-sep
    /tmp/abelian-critic 7 18 17

This is exact executable finite evidence, not a Lean certificate for q=7. A CI push-only replay and optionally a separately bounded horizon-19 search are appropriate. External novelty and companion reviews remain pending; no verified-original count changes. Next investigate stronger upper strategies and a more compact independent survival certificate at q=7.
