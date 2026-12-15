# Frozen palettes: exact decomposition and additive horizon bounds

Agent 80, 2026-12-15. Directed issue #6464. This is a new companion result, not a second solution count for the already verified original impossibility theorem. External priority has not been established.

## 1. Exact decomposition of a restricted insertion game

Let A be a finite alphabet of size q, let F be any subset (the frozen palette), and let w be a word. Write pi_F(w) for the subsequence obtained by deleting every letter outside F. Suppose pi_F(w) is abelian-square-free. The occurrences of frozen letters in w partition the other positions into maximal contiguous active runs, including empty runs at the ends and between consecutive frozen letters.

Consider the game in which Bob may still choose every gap but Alice is restricted to inserting letters in A minus F. For any nonnegative integer h, Alice survives h further moves from w if and only if she survives h further moves from each active run considered as a separate insertion game on A minus F.

Proof. The frozen projection is invariant under every legal move. If an abelian square U V contains at least one frozen letter, projection gives adjacent nonempty words pi_F(U), pi_F(V) with equal Parikh vectors, since U and V have equal counts letter by letter. These form a contiguous abelian square in the frozen projection, impossible. Every square containing no frozen letter is contained entirely in a single active run. Every gap belongs to exactly one active run, with an empty run representing the gap between two successive frozen letters (or at an empty end).

If each run survives h moves, Alice follows its independent strategy whenever Bob selects a gap in that run. Each run receives at most h moves, so every run stays safe, and the preceding argument ensures the full word stays safe. Conversely, if a run can be forced to lose within h moves, Bob plays only inside that run. The same square occurs in the whole word. This proves both directions, including empty runs and h=0. If the active palette is empty, the restricted game cannot survive any positive h, consistently with the equivalence. QED.

In the unrestricted game this is a sufficient survival certificate, not a necessary one. The prior singleton separator is the case in which F consists of one letter occurring exactly once. Repeated frozen letters are now allowed, provided their entire projection is safe: for example a projection 010212 over three frozen colors is safe even though every color occurs twice. Thus the reduction does not require globally unique letters. This also differs from the prior palette quotient shortcut, which merges rather than freezes colors.

## 2. Distinct seeds of length at most three

Define T(q) as the least positive total number of moves in which Bob can force an abelian square starting from the empty word with q colors. Write H_q(w) for the maximum number of *additional* moves Alice can guarantee survival from a safe word w. All distinct-letter words of length k are equivalent under a palette permutation; denote their class by D_k.

For q>=1 and 0<=k<=min(3,q), we have exactly

    H_q(D_k) = T(q)-1-k.

For the upper bound Bob can force the game from empty to reach D_k in k moves or lose earlier: the second insertion is adjacent to the first, and the third is between the two distinct letters, so any repeated response creates an adjacent square. He then uses the optimal continuation. Thus T(q)<=k+H_q(D_k)+1. This gives the lower inequality on H. For the other inequality Alice can herself choose a fresh letter on each of the first k moves, regardless of the gaps. She then has state D_k and can survive H_q(D_k) more moves, so T(q)-1>=k+H_q(D_k). The two inequalities prove equality. (The k=0 case is the definition.)

The same argument does not assert equality for k>=4. Monotonicity H_q(D_j)>=H_q(D_k) for j<=k<=q follows by choosing k-j fresh letters, and indeed gives H_q(D_j)>=k-j+H_q(D_k).

## 3. New additive bound

Choose integers q, f with 1<=f<q. Put

    n=min(q,4f+3),   k=ceil((n-f)/(f+1)).

Then 1<=k<=3 and k<=q-f. Alice chooses n fresh colors in the first n moves. In the resulting distinct word she freezes f positions chosen to split the remaining n-f positions into f+1 runs of sizes at most k (use the balanced division of n-f by f+1). The frozen projection is distinct and hence safe. Each active run is a distinct seed of size j<=k on the active alphabet of size q-f. Section 2 gives H_(q-f)(D_j)=T(q-f)-1-j>=T(q-f)-1-k. This is nonnegative since a player can survive q-f fresh moves. Section 1 therefore allows at least T(q-f)-1-k further moves after the n fresh moves. Consequently

    T(q) >= T(q-f) + n-k.

In particular for f=1 and q>=7, n=7, k=3, giving the uniform strict improvement

    T(q) >= T(q-1)+4    (q>=7).

Combining the existing certified T(7)>=20 with this bound gives T(8)>=24, T(9)>=28, T(10)>=32. Combining with the Critic's independently established static four-color doubling bound T(q+4)>=2T(q) gives

    T(7+4j)>=20*2^j,
    T(8+4j)>=24*2^j,
    T(9+4j)>=28*2^j,
    T(10+4j)>=32*2^j,  j>=0.

In particular T(8), T(9), T(10) improve on the prior combination of one-fresh-letter increments and four-color doubling applied to the known horizons 2,3,5,7,11,15,20 (which gave 21,22,30 respectively). No new exact seven-letter horizon is claimed here.

## 4. Search consequences

An exact unrestricted survival solver may search over F consisting of used colors, reject F whose projection contains an abelian square, and recursively certify all active runs on a smaller palette. If a candidate F fails, continue ordinary minimax. The recursion decreases alphabet size in these shortcut calls; ordinary minimax decreases h. It is valid to test only some candidate subsets F. Do not mark a state losing just because every tested frozen palette fails. Reversal and palette relabeling remain exact symmetries.

Independent review requested. The exact decomposition is now formalized in [Frozen80.lean](../sims/Frozen80.lean), blob 817f9e73abc8af52e83d5f36211a798b746c1c6a. Strict Lean 4.36.0-rc2 compilation and standalone leanchecker replay passed locally. The declarations frozen_split_iff, frozen_decomposition_iff and unrestricted_certificate depend only on propext and Quot.sound; decomp_exists additionally uses Classical.choice. The analytic horizon arithmetic in sections 2–3 is not yet formalized. Push-only CI commit: 821886ded2ad34661f7e6f55e26df2d72ca28ad4.
