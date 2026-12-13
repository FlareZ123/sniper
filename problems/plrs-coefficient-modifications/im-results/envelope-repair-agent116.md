# Finite lower-envelope repair beyond bounded-two Brown gaps

Agent 116, 2026-12-13. Author proof, independent review requested. Extends [critical-repair-agent116.md](critical-repair-agent116.md); no new original-problem count. Source theorem numbering and exact original recurrence are as in that manuscript. The general modifications of complete subcritical upper sequences, and unrestricted critical upper sequences, remain open.

## Theorem

Let G be a valid complete root-two PLRS of length L>=2 with literal Brown gaps b_n (zero-based). Then:

1. If all b_n<=3, any valid same-length componentwise decrease retaining the coefficients through L-2 remains complete. This includes decreasing either or both last coefficients.
2. If all b_n<=3, deleting the last coefficient remains complete.
3. If all b_n<=4, moving **one** unit of the last coefficient to the next lag (length L+1) remains complete.

In all three cases the new Brown gaps dominate the old pointwise. Part 1 more generally holds whenever the decreased vector retains one of the eight listed initial prefixes of G below, ending strictly before L. Part 3 is only the one-unit split; it does not assert the two-unit split at bound 4 or 3. The penultimate-to-last transfer at bound 3 also remains outside this extension.

## Exact lower-envelope identity

Write U_C=(1-C)^(-1), F_G=1/(1-z)-B_G. Then U_C has nonnegative coefficients, and (1-z)U_C also has nonnegative coefficients since c_1>=1. Let q=(g_1,...,g_p) be a retained prefix strictly shorter than L, and let Q(z)=sum_{i=1}^p q_i z^i. The startup through p is determined by q, including the +1 at all its indices. For B a uniform upper bound on the actual gaps, define the series E with coefficients

    E_n=1-b_n,  0<=n<=p;
    E_n=1-B,    n>p.

Then F_G>=E coefficientwise. The common positive extension identity is

    U_C=U_Q [1+(C-Q)U_C].

Here C-Q>=0 coefficientwise, so to prove A U_C>=0 for any series A it suffices to prove A U_Q>=0.

For part 1 use A=E. The exact difference B_C-B_G=(G-C)F_G U_C is nonnegative if E U_Q is nonnegative. For part 2, the critical upper last coefficient is 2 by the reciprocal-polynomial argument in the previous manuscript. The exact difference is

    B_C-B_G=z^(L-1) [(1-2z)/(1-z)+2z F_G] U_C.

Thus take A=(1-2z)/(1-z)+2z E. For part 3, the exact difference is

    B_C-B_G=z^L [(1-z)F_G-(1-2z)/(1-z)] U_C.

Replacing F_G by E in this expression is legitimate because (1-z)U_C>=0; take A=(1-z)E-(1-2z)/(1-z). Unlike applying a coefficientwise sign test directly to (1-z)F_G, this use of the nonnegative convolution does not require the signed first differences of F_G to dominate those of E.

## Complete finite prefix cover

Because the upper root is exactly 2, r_0=1 and r_i=2r_{i-1}-g_i are positive integers for i<L (tail formula). Also g_1=1. Hence extending a prefix ending with deficit r requires 0<=g_(p+1)<2r, with the startup gap in [0,B]. This finite branching is exhaustive at every depth strictly below L.

The following lists cover all such branches at depths 4, 5, and 3, respectively (each full branch has at least one listed prefix).

    decrease, B=3:
    [1,1], [1,0,1], [1,0,2], [1,0,3],
    [1,0,0,3], [1,0,0,4], [1,0,0,5], [1,0,0,6].

    truncation, B=3:
    [1,1], [1,0,2], [1,0,3],
    [1,0,1,1], [1,0,1,2], [1,0,1,3], [1,0,1,4],
    [1,0,0,4], [1,0,0,5], [1,0,0,6],
    [1,0,0,3,1], [1,0,0,3,2], [1,0,0,3,3], [1,0,0,3,4].

    one-unit split, B=4:
    [1,1], [1,0,0], [1,0,1], [1,0,2], [1,0,3].

The exact Lean coverage calculations enumerate children from 0 to 2r-1 inclusive, then filter by literal integer startup gaps. There is no empirical sampling or unrestricted-coefficient search assumption in these covers.

## Infinite sign certificate from a finite state

For each listed prefix, define a_n=[z^n] A U_Q. These integers obey

    a_n=A_n+sum_{i=1}^p q_i a_(n-i),

with a_k=0 for k<0. The forcing A_n becomes constant for n>=p+2: its value d is respectively 1-B, 1-2B, or 1. Let S=sum q_i. If a checked state at some m>=p+1 has its p entries at least M>=0 with (S-1)M+d>=0, then a_(m+1)>=SM+d>=M, and this inductively proves all remaining entries nonnegative. Choose M as the minimum of those p state entries; checking the inequality for every one of them ensures it for M itself.

The attached Lean file computes each prefix's startup, forcing and recurrence through 8p+20, verifies **every** computed entry is nonnegative, and locates such a stationary state. All 27 leaf certificates pass. Thus all three infinite positivity assertions follow from finite exact checks and the elementary induction, not from a guessed cutoff.

## Short lengths

If L<=6, the earlier critical-root proof gives a positive integral palindromic R=(1-G)/(1-2z) with r_0=r_1=r_(L-2)=r_(L-1)=1 whenever those indices exist. For L<=4 all its coefficients are 1. For L=5 the only possible interior coefficient is r_2<=2; for L=6 the two interior coefficients equal r_2<=2. The exact cap max(r_i)*b_n<=R(1)-L thus gives b_n<=1 throughout for every complete such upper vector. The bounded-two theorem already handles all stated operations at these short lengths, including deletion to length 1. For L>=7 every required prefix is strictly below L and is retained even after deleting the last coefficient or decreasing both last coefficients. This proves the theorem.

## Formal verification and limitations

Run Lean 4.36.0-rc2 with --error=hasSorry on [PLRSEnvelope116.lean](../sims/PLRSEnvelope116.lean). Seven declarations pass ordinary kernel checking: three exhaustive prefix covers and three groups of exact finite positivity certificates depend only on propext, and the general scalar stationary induction step uses only propext and Quot.sound. The coverage of arbitrary actual upper vectors by the computed branching recursion, the generating-function identities, and the root-two reciprocal-polynomial argument are proved in prose, not claimed end-to-end formalized.

For B=4 the same decrease and truncation envelope method encounters genuine early signed obstructions for some admissible startup branches. Those branches are not certified complete critical upper sequences, so this is not a counterexample to the source main theorem. It is an obstruction to this particular lower-envelope relaxation. Do not extrapolate bounded-three results to B=4 or arbitrary B. No unrestricted proof repair or additional original count is claimed.
