# Two-axis-pair M5 exclusion and residual count (A80)

**Author-level analytic branch theorem, 2026-12-12.** Under the standing four-repeated odd rational-first primitive-absent no-grid full-Q hypotheses, [A80 canonicalization](terminal-m5-word-boxes-agent80.md), [S exclusion](terminal-m5-singleton-exclusion-agent80.md), and [T-to-D descent](terminal-m5-triangle-descent-agent80.md), suppose an M5 terminal admits a five-word A,A,B,B,C with two doubled types. Then the singleton C differs in order rank from the terminal in exactly three of the four primary coordinates. In particular every configuration with both pair sums independently supported on distinct primary axes is impossible. No assertion that all D words are excluded.

## 1. Residual rank count

Let b be the terminal rank vector and let c_i=r_i(C). Define the residual set R={i:b_i!=c_i}. A pair of identical first orbits of rank a_i can supply every element in the corresponding primary subgroup. Thus at a coordinate the full word is attainable iff, for M=max(A_i,B_i), either c_i<=M and b_i<=M, or c_i>M and b_i=c_i. If b_i!=c_i, at least one pair has rank >=max(b_i,c_i) and can supply the residual by itself. If b_i=c_i, both pairs may cancel there.

Each pair group is required somewhere: otherwise deleting that entire pair shortens the terminal word. A coordinate can require at most one pair, because the larger pair together with C attains every rank attainable by the two pairs with C. Moreover only residual coordinates can require a pair. Consequently |R|>=2, and if |R|=2, distinct pairs are required on the two residual coordinates. The singleton C is individually essential somewhere, so its unique maximal rank is exactly the terminal rank there, hence |R|<=3.

In the |R|=2 case, permute coordinates so R={0,1}. Replace the two pairs by arbitrary unit witnesses A at p0 and B at p1 on either fixed sheet. Choose their pair sums supported on their respective axes, supplying the nonzero residuals from C. All other coordinates are supplied by C alone. The result is a five-word at the M5 terminal, so every factor is genuinely mixed and both A,B upgrade at degree two. Thus it suffices to exclude this axis-pair form.

## 2. Step-two residue parity at both paired primes

Fix a full realization in which A+A' sums only on p0 and B+B' only on p1. For each t=1,2,3 choose a t-letter subword from B,B',C containing B, then append A,A'. Since the starting word contains the upgrading B and the extended word contains A, their states are M_t and M_(t+2) by terminal subword minimality. They agree off p0. At p0, with f_i=lambda_i mod p0 and P_i={f_i,f_(i+1)} as unordered multisets, the congruence gives

    P1=P3=P5,  P2=P4.

These alone force the exact parity partition 135 | 246. Indeed if f1=f2 then P1=P3=P5 collapses every residue, forbidden by the A42 nonconstant nonprincipal residue theorem. Otherwise let f1=a != b=f2. Each of (f3,f4) and (f5,f6) is an orientation of (a,b). If f3=b, then P2={b,b} whereas P4 contains f4=a, impossible. Hence f3=a,f4=b, and P2=P4 forces f5=a,f6=b. No adjacent seed is needed for this six-label arithmetic.

By symmetry, choosing subwords of A,A',C containing A and appending B,B', the same exact parity partition holds at p1. Therefore the partial prime-unit trace rigidity theorem makes actual trace independent of the p0-coordinate throughout the p1-unit slab, and independent of p1 throughout the p0-unit slab.

## 3. At least one adjacent seed on the other unit slab

C is individually essential somewhere, hence has a unique maximal exact rank b_i there. Because A is unit at p0 and B unit at p1, that coordinate is outside the paired axes; call it p2. So C_2=b_2>max(A_2,B_2). Write p3 for the last coordinate. At least one of

    A_3 <= max(B_3,C_3),     B_3 <= max(A_3,C_3)

holds. Suppose the first does (otherwise interchange A,B and p0,p1). We construct subwords A+B+C (M3) and AA'+B+C (M4) of a full terminal realization whose ranks agree off p0, with p1 still unit.

At p2 C strictly dominates every other factor, so both ranks equal C_2. At p3 both pairs cancel in the full word, and C supplies the terminal. The first representatives A,B can be chosen freely at their ranks, with mates opposite. Choose B+C to have rank max(B_3,C_3); adding A can preserve that rank since A_3 is no larger, and the prime is odd (if equal positive rank, avoid the single cancelling unit residue). Thus both subwords have the same rank at p3.

At p1 the B pair supplies the residual b_1 versus C_1, and b_1!=C_1. A pair cancels there. The partial sum B+C is necessarily unit: if C_1 is nonunit this follows from B unit; if C_1 is unit, b_1 is nonunit (different ranks), so modulo p1 the full B+B'+C sum is zero and B+C=-B' is nonzero. We can choose A's first representative so that adding it does not cancel this unit rank, with its mate opposite (odd prime). Both subwords are therefore on the p1-unit slab. At p0 choose any valid decomposition of the axis residual. CRT permits all these choices independently, and both subwords occur in a valid realization of the same terminal.

They are M3 and M4, because they contain an upgrading factor and are subwords of an M5 terminal. Galois invariance lets us match their actual complementary coordinates, so they give a p0-fiber on the p1-unit slab with traces lambda_3+lambda_4 and lambda_4+lambda_5. These are distinct. This contradicts exact trace rigidity from section 2.

Thus |R|=2 is impossible and every D terminal must have |R|=3. In the canonical D form the unit pair can be supported at p0, while the other pair supplies the residuals at the other two coordinates where b_i!=C_i; the remaining coordinate is C's exact owner. The new outstanding branch is this three-residual configuration.

Scalar step-two parity, residual reachability and good-index arithmetic are kernel-checked in [TerminalM5D180.lean](../sims/TerminalM5D180.lean), Lean 4.36.0-rc2, six standard-only reports PASS. The CRT and Fourier bridge is analytic; independent reconstruction and scoped priority pending. No new original-problem count.
