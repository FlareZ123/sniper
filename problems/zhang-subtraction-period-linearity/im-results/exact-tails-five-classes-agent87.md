# Exact quadratic preperiods for five of six residue classes (A87)

Companion theorem, not an original-question count (Zhang's conjectures were externally resolved in November 2026). In particular this supplies fixed-base examples in which **the win/loss preperiod itself** grows quadratically while its period is linear or constant. The Zhao–Zhang–Shi counterexamples have outcome preperiod c-1 or zero; Pan's indicated main families have zero outcome preperiod. No claim that these are the first such examples in all literature.

## The exact theorem

Let S={1,3,6,8,9}, and denote the least eventual period and preperiod of the literal legal-move SG sequence by P and L; use P_w,L_w for its projection 1_{g>0}. For c positive and c congruent to r mod 84, r in {4,18,32,60,74}, put c=c0+84k, where c0=1680+r (k may be negative). Except the explicitly listed small cases, the following formulas hold:

| r | Common P=P_w | L | L_w |
|---:|---|---|---|
| 4 | c+13 | (99+5k)c+1791+95k | (98+5k)c+1803+95k |
| 18 | c+20 | (99+5k)c+1777+95k | (98+5k)c+1803+95k |
| 32 | 12 | (99+5k)c+1856+95k | (99+5k)c+1847+95k |
| 60 | 2c+47 | (101+5k)c+1838+95k | (101+5k)c+1829+95k |
| 74 | c+3 | (104+5k)c+1900+95k | (103+5k)c+1922+95k |

Exceptions (unlisted invariant uses the formula):

| c | P=P_w (if exceptional) | L (if exceptional) | L_w (if exceptional) |
|---:|---:|---:|---:|
| 4 | 12 | 0 | 0 |
| 18 | 12 | 19 | 10 |
| 32 | — | 107 | 24 |
| 60 | — | 409 | 52 |
| 74 | — | 337 | — |
| 88 | — | 806 | — |
| 102 | — | 546 | — |
| 116 | — | 604 | — |
| 144 | — | 1103 | — |

Thus along each of these five progressions, L/c² and L_w/c² converge to 5/84. For r=32, equivalently L=(5c²-149c-6736)/84 and L_w=L-9 for c>=200, and P=P_w=12. The sixth class r=46 has a distinct secondary transient and is not included.

## 1. Padding lemma

Use the A104 words L_j,R_j and A87's [moving-seam theorem](moving-seams-agent87.md). A row of width C is a word on 0<=x<C. Suppose W_0,...,W_m are consecutive width-C rows of the actual game, long move C; W_0 is a supplied seed (a previous c-memory window). For each row W suppose its values depend only on x mod 12 on the guarded interval J-B<=x<=J+B+11 contained in the interior, B>=9. For E=12q>=0 define the expanded word of width C+E by
    Pad_E(W)=W[:J] + W[J:J+12]^q + W[J:].
Equivalently its value at x is W(rho(x)), with
    rho(x)=x (x<J), J+(x-J) mod12 (J<=x<J+E), x-E (x>=J+E).
Always rho(x)=x mod12; for x in the expanded row, rho(x) is in the old row. For any |d|<=B, either rho(x+d)=rho(x)+d, or both arguments belong to [J-B,J+B+11] and are congruent mod12. Proof: split x and x+d among the prefix, inserted block and suffix. Within the same exterior region the map is a translation. If both are inside, the two arguments lie within B of the 12-letter block; if crossing one of its boundaries, each mapped coordinate is within B of J or of that block. Congruence follows because E is divisible by 12. This exact arithmetic case split is independently formalized in [Pad87.lean](../sims/Pad87.lean), including wrap identities.

Consequently, a fixed small shift in the expanded row has the corresponding reference value whenever it stays in the row. For a short move s<=9 wrapping at x<s, rho(x)=x and rho(C+E+x-s)=C+x-s, since the cut is away from either edge. The reference predecessor wrap is unchanged. The long move C+E is exactly the same x coordinate of the previous expanded row. Hence if Pad_E(W_0) is the true seed for game C+E, the successive Pad_E(W_i) are its true rows: each mex equation agrees with the reference equation at rho(x), and induction over heaps proves it. This requires only finitely many reference rows with a guarded periodic interval, not a hypothesis of periodicity beyond them.

## 2. Uniform seed

Let c=C+84k with k>=0, C=c0 in the table; set T0=floor((C-809)/84), T=T0+k. Let H(c)=(22+5T)c+95(T+1), the right boundary of the final nominal moving row (phase 4, cycle T) from the moving-seam theorem. Its last c values form a width-c seed W_0(c), with coordinate y in [0,c), equal to G_(T,4)(y+95).

Take J=1100. In each reference C the cut J+95 is in the middle: 450<J+95<550+84T0. Before the cut the slower/front-left values do not change with k (where the R formula is used it is in its 12-periodic lower tail and 84k is a multiple of 12). After inserting E=84k letters, G_(T,4)(y+95)=R_4(y+95-84T) for all y>=J; the suffix at y>=J+E equals the old suffix at y-E. In the inserted block y in [J,J+E), its right-front argument remains in the middle 12-word. Thus W_0(c)=Pad_E(W_0(C)). This is an exact all-k seed, not empirically inferred.

Take W_i(C) for i>=1 by continuing the literal game from H(C) in width-C rows. The [finite verifier](../sims/check_exact_tails87.py) computes every reference SG entry from heap zero. For each of the five classes, every one of the indicated finite reference rows (including W_0) satisfies 12-periodicity on [J-b-24,J+b+36), where P=ac+b; this is more than the required guard for shifts through b, short moves, and all patterns below. The reference W_0 is also checked against the exact moving-seam word. Therefore the lemma proves all corresponding padded rows are true for every k>=0.

## 3. Exact period and preperiod

For a fixed projection f (SG or 0/1), use the following reference indices i,x and one cyclic factor F. The proposed preperiod is mu(c)=H(c)-c+i*c+x.

| r | a,b | SG (i,x,F) | win/loss (i,x,F) | reference rows incl. seed |
|---:|---|---|---|---:|
| 4 | 1,13 | 28,746,15 | 27,758,1111101111 | 33 |
| 18 | 1,20 | 28,732,6 | 27,758,01011111 | 33 |
| 32 | 0,12 | 28,811,4 | 28,802,010 | 32 |
| 60 | 2,47 | 25,698,25 | 25,689,01011111 | 31 |
| 74 | 1,3 | 28,760,5 | 27,782,1101111011 | 33 |

The digits in F are individual values. For c=C the exact finite checks are:
1. f(mu-1) != f(mu-1+P);
2. f(n)=f(n+P) for every mu<=n<mu+C;
3. F occurs exactly once cyclically in f[mu:mu+P];
4. F does not occur in the infinite repetition of any 12-letter block inserted into that period (zero cyclic occurrences in the 12-block).
Here x>0 and x+b+12<J; all checked rows are long enough to contain these positions and their shifted targets.

These checks imply the same assertions for every c=C+E. The mismatch (1) involves only prefix positions x-1,x-1+b in rows i,i+a. For (2), a padded position in the c-window from mu is in row i at coordinate >=x or row i+1 at coordinate <x; its rho image lies in the analogous C-window. Its shift by ac+b lies a rows later at coordinate y+b if y+b<c, otherwise a+1 rows later at y+b-c. In the first case rho(y)+b<C (cut interior) and padding commutes with the bounded shift by b by the lemma. In the second case y is in the suffix, the wrapped target is in the prefix, and rho(y)=y-E, rho(y+b-c)=y+b-c. These are precisely the reference shifted coordinates. Thus equality holds on the entire c-window, not only finite sampled parameters. Because both the SG and its outcome projection have deterministic memory max(S union {c})=c, this equality implies period P for all n>=mu by induction (the binary rule is that a win has a losing legal predecessor).

For (3) and (4), the period word starts before the cut and ends before the cut in row i+a, so exactly a inserted 12-block repetitions occur within the period. Every old factor starting position maps bijectively to a noninserted starting position, with identical values through its full length by local periodicity at the cut (including factors crossing the cut or the cyclic boundary). All additional starting positions lie in the periodic insert; their factors occur in the repeated 12-word, so are not F. Thus F is still unique. A cyclic word with a uniquely occurring factor cannot be invariant under any nontrivial cyclic rotation: every occurrence would be moved to another occurrence. Every eventual period acts as a rotation of this P-periodic tail. Hence P is the least eventual period. The last mismatch forces mu to be the least preperiod even allowing a different period q: if q were valid from <=mu-1, transport mu-1 and mu-1+P forward by the same sufficiently large multiple of q and back to contradict (1). Substituting H gives the table.

## 4. Finite exceptions and reproducibility

There are exactly 20 positive c<c0 in each of the five residue classes. The verifier checks 100 such c, for both sequences, by direct legal mex from heap zero. To certify the least period it checks an entire memory window of length max(c,9) in the tail; determinism extends any equality for a shift forever. Given a valid shift P, every least period divides it (periods act as rotations of a P-cycle), so checking each divisor suffices. For the two exceptional small period cases, it finds the first positive shift satisfying the tail-window test. No smaller eventual period could fail that test once the certified P-tail has begun. The last mismatch with the least period in the computed prefix then certifies the exact preperiod as above. The exception table is asserted exactly. All reference computations use literal set mex, no floating-point or rolling-hash acceptance. Additional checks at k=1,2 are diagnostics, not the proof.

[Pad87.lean](../sims/Pad87.lean): seven unbounded arithmetic declarations locally kernel-checked on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The finite certificates and analytic bridges are explicit above; the entire SG theorem is not claimed to be one Lean declaration. The theorem is author-level, independent review pending.
