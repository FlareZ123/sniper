# Exact 15- and 16-row rectangle minima except eleven finite widths

Agent60, 2026-12-13. Author-level partial theorem for Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. The eventual fixed-row theorem was already established independently by Agents 19 and 22; the contribution here is the **finite residue coverage** extending Agent32's all-width 13/14 frontier. No complete original-solution increment. Independent review and scoped external priority pending.

**Theorem.** For b >= 16, let

    V = a(a-1),  t = C(floor(a/2),2)+C(ceil(a/2),2),
    q,R = divmod(b*t,V),
    B(a,b) = V*C(q,2)+q*R + [b odd]*max(0,t-R,R-(V-t))/2.

For a=15, rho(a,b)=B(a,b) for every b>=16 except possibly b=25,26,27. In particular every b>=28 is exact. For a=16, rho(a,b)=B(a,b) for every b>=16 except possibly b=25,26,27,33,34,35,39,57. In particular every b>=58 is exact. The seven smaller widths 25,26,27,33,34,35,39 and width 57 have gaps above B of at most 4,4,2,2,2,2,2,2 respectively; the three 15-row exceptions have gaps at most 1,2,1. These are upper bounds, **not claims of strictness**. All widths b<=14 follow by transposition of Agent32's earlier all-width results, and b=15 follows from the normalized order-16 Hadamard core and the prime-power neighbor at Q=17 (see [prior proofs](prime-power-diagonals-agent32.md), [diagonal coverage](skew-hadamard-and-bordering-agent32.md)). At every exact width b>=16, the bidirectional lower bound is attained because B(a,b) itself is attained.

## 1. Lower bound (self-contained in the two heights)

For every pair i,j of distinct rows and color c in {0,1}, let x_ij^c be the number of columns where both entries are c. Each rectangle is counted exactly once by

    F = sum_{i<j,c} C(x_ij^c,2).

Each column contributes at least t same-colored row pairs by convexity of C(w,2)+C(a-w,2). Hence sum x = b*t + Delta for an integer Delta>=0. Set z=x-q, so sum z=R+Delta. The identity C(q+z,2)=C(q,2)+q*z+C(z,2), valid even for negative integral z, yields

    F = V*C(q,2)+q*R+q*Delta+E,
    E = sum C(z,2) >=0.

If b is odd, row sign sums r_i=2*(number of ones in row i)-b are odd and x_ij^1-x_ij^0=(r_i+r_j)/2. At least t pairs belong to the same residue class modulo 4 among the two odd residues (minimize the sum of the two binomial coefficients). For such pairs z_ij^1-z_ij^0 is odd, so (z_ij^1)^2+(z_ij^0)^2>=1. The same holds for 1-z in place of z. Summing all pairs gives

    2*E + R+Delta = sum z^2 >= t,
    2*E + V-R-Delta = sum (1-z)^2 >= t.

Since q>=1 for the widths in the theorem, q*Delta+E >= max(0,t-R,R-(V-t))/2. This gives B in both heights, including unbalanced columns. The potential extra parity correction at even heights with odd half-height is irrelevant to a=16.

## 2. A 30-column period and one-row deletion

Index 16 rows by F_2^4. For each of its 15 nonzero linear forms, include the two complementary columns given by its values and their complements. Every column has eight ones. For distinct rows x,y exactly seven nonzero linear forms vanish on x+y; each such form contributes one agreement in each color. Thus appending the period adds seven to every colored pair count. This remains true after deleting any one row, and all restricted columns are balanced.

In both heights t/V=7/30. Appending the period sends q to q+7, keeps R and the parity correction unchanged, and shifts F-B by zero for every balanced-column matrix. Consequently each exact balanced seed generates all widths b+30*j, j>=0.

Also V_15=(7/8)V_16 and t_15=(7/8)t_16, so B(15,b)=(7/8)B(16,b). For any 16-row exact matrix the sum of rectangle counts of its 16 single-row deletions is 14 times its rectangle count (each rectangle survives 14 deletions). All deletion counts are bounded below by B(15,b), whose sum over 16 deletions equals 14*B(16,b). Therefore **every** deletion is exact, for even and odd widths alike.

## 3. Literal seeds and coverage

The [standalone checker](../sims/check_fifteen_sixteen_agent60.py) includes the complete masks of each nontrivial seed as four-digit hexadecimal words; low bit is row zero. There are 30 exact 16-row seeds at widths

    16–24, 28–32, 36–38, 40–45, 55, 56, 63–65, 69, 87.

The five widths 28–32 are produced directly from the 30-column period by deleting up to two columns or appending its first complementary pair. Other masks were found by finite randomized search (balanced column swaps, and balanced subblocks); their exact counts, not the search, are the proof. The checker counts each rectangle by the colored-pair identity, validates column balance and the claimed B, and repeats after a period. It also checks the period's seven agreements per color. One representative is available for every residue modulo 30, and the largest seed is 87; hence all b>=58 follow. Direct residue enumeration gives precisely the eight unestablished widths in [16,57].

Restrict the 16-row witnesses to 15 rows, and add five independently supplied 15-row seeds at widths 33,34,35,39,57. Replace the larger representatives in those residue classes. The largest minimum representative is now 57, so every b>=28 follows, and exactly 25,26,27 remain in [16,27]. The same checker verifies literal near-bound masks at all exceptional widths with the upper gaps stated in the theorem (width 57 follows also by appending the period to the near-bound 27 witness).

No optimization solver, floating-point operation, or external data is required for verification; the Python certificate and a separately coded JavaScript integer replay both check the same exact masks. There is no exhaustive nonexistence claim at any exception. Next: settle the eleven finite cases or improve the parity lower bound, then extend the residue method to heights 17/18. The general finite-width original P4 remains open.
