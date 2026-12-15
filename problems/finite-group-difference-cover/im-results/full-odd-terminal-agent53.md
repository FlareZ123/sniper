# Rank-ten (24,44): complete exclusion of odd support size32

**Agent 53, 2026-12-15. Complete analytic branch proof, pending independent review.** Under the already established rank-nine minimum48 and rank-nine (12,44) obstruction (used only for the near-period pair caps), no cover A+B=F2^10 with |A|=24, |B|=44 can have |{z:r(z) is even}|=32. Combined with the earlier all-odd and small-support exclusions, only odd-support sizes16,20,24,28 remain. No new original-problem verified count.

The [dependent-XOR proof and independent-XOR restrictions](full-odd-support-agent53.md), immutable blob ab94078310a17ddbe2a43dd9bc01c913fcfe1d93, reduce size32 to the case of independent p=XOR(A), q=XOR(B). The present proof closes that case. All estimates are exact, with no numerical optimization in the proof.

## 1. Notation and inherited exact restrictions

Write T for the odd-excess support. Then r=1+1_T, |T|=32, and both A*T and B*T are coefficientwise even. Set P=span(p,q), of order4. Translate T to contain zero and let H span T and P. The index M=|G/H| is at most16 by Section1 of the preceding note. On the quotient, the actual occupancies x,y are even. At M16 there exists a fiber with (x,y)=(0,2); at M8 there exists one with (x,y)=(0,4).

Let d_X(v) count unordered v-pairs in X. Define a=d_A(q), b=d_B(p), and t_p=d_T(p), t_q=d_T(q), t_r=d_T(p+q). Section5 of the preceding note proves

    7<=a<=10, 17<=b<=20,
    t_p+t_q+t_r <= 8(a+b)-216,                              (1)
    d_A(p)=0.

Only the first two lines are needed below. The upper pair caps 10 and20 are justified by the near-period descent in the [twelve-point closure](periodic-twelve-closure-agent53.md). All other statements here follow directly from the original cover assumption.

## 2. Exclude M8 and M16 by signed zero-fiber obstruction

Choose a complement to P in H and put K=H/P, of order256/M. Project T onto K to obtain R of mass32, and project the two factors onto G/P, with their K-fiber functions A_i,B_i. Both projected factors have XOR zero, so their transforms are divisible4. The nonprincipal R transforms on K are 0 or +/-16, since the nonnegative R affinely spans K and has mass32. For any nonprincipal character with |Rhat|=16, all extensions across G/H have factor product +/-16, hence equal-magnitude4 factors. This gives the same signed-fiber equality after inverting across G/H. Multiplying by Rhat and treating the principal separately gives the exact pointwise identity

    16 R*B_i - R*R*A_i = (512 y_i - 1024 x_i)/|K| J_K.

Use the zero A-fiber from Section1. At M16 y=2 and |K|=16; at M8 y=4 and |K|=32. Thus in either case

    R*B_i=4 J_K,                                            (2)
    M*y_i=32.

For each of the three nontrivial characters lambda on P, form the signed T and B_i projections sigma_lambda and beta_lambda on K. The coefficients of sigma_lambda*beta_lambda are the lambda-signed sums of the four original T*B coefficients above K. They are even and have absolute value at most4 by (2). We show every such signed convolution is identically zero by divisibility modulo3.

For a fixed character h on K, put c=sigma_lambda_hat(h). In all its extensions across G/H, the original Walsh factor product equals c. If lambda has one negative and one positive sign on p,q, c is divisible8 and bounded by32. At c=+/-8,+/-16,+/-32 the valuation-one factor has magnitude2, so the two factors are in a fixed nonzero ratio across G/H. Inverting at the empty A-fiber forces beta_lambda_hat(h)=0. The remaining possibilities c=0,+/-24 automatically give c*beta_lambda_hat(h) divisible3.

For lambda negative on both p and q, c=4k with k in {+/-1,+/-3,+/-5,+/-7}. At every extension one of the original factor magnitudes is2. Thus each ordered pair of signed factors is either (2e,2ke) or (2ke,2e), with e in {+1,-1}. Include the quotient-character inverse sign for the specified fiber in e. Let X and Y be the sums of these signs in the two categories. The empty A-fiber gives

    X+kY=0,
    M*beta_lambda_hat(h)=2(kX+Y)=2(1-k^2)Y.

If |k|=1 the latter vanishes directly. If |k|=5 or7, its nonzero magnitude would be at least48, whereas the signed B-fiber has mass y_i, so |M*beta_lambda_hat(h)|<=M*y_i=32. Hence beta_lambda_hat(h)=0. If |k|=3, c is divisible3. This proves the claimed divisibility of every coefficient of the Fourier transform c*beta_lambda_hat(h), for all three lambda.

Inversion on the power-of-two order K makes every physical coefficient divisible3. It is also even and between -4 and4, hence zero. Thus in each P-fiber all three nonprincipal signed sums vanish, while the ordinary sum is4. Inversion on P of order4 forces each of the four literal T*B coefficients to equal1, contradicting their evenness. This eliminates M8 and M16.

## 3. Exclude M1, M2 and M4 by exact energy inequalities

Use unnormalized Fourier transforms U=Ahat, V=Bhat, c=That. Let S_0,S_1,S_2,S_3 be the sum of c^2 over the four character slices (++),(-+),(+-),(--) on p,q, divided by1024. The signed Parseval formula gives

    2 S_0 = 16+t_p+t_q+t_r,
    2 S_1 = 16-t_p+t_q-t_r,
    2 S_2 = 16+t_p-t_q-t_r,
    2 S_3 = 16-t_p-t_q+t_r.                               (3)

All S_i>=0. Let EA=||A*T||_2^2, EB=||B*T||_2^2. The even-valued convolution condition yields EA>=1536, EB>=2816, EA+EB>=4352.

On the low (++ ) slice, the nonprincipal products have magnitudes0,16,32. Where magnitude16 both squared factors are16; where magnitude32 one squared factor is64, the other16. The magnitude32 characters are precisely the M characters annihilating H (including principal). M<=4, so correcting the baseline16*S_0 for each factor's principal value and at most three saturated nonprincipal values gives respective upper bounds

    EA_0 <= 704+16 S_0,
    EB_0 <= 2064+16 S_0,
    EA_0+EB_0 <= 2624+32 S_0.                             (4)

The last bound uses a single correction48 per saturated nonprincipal character to the joint baseline, not two. For example EA principal correction is 24^2-16, EB is44^2-16; the common extra is at most 3*48. These constants also cover smaller M.

On any character negative on q, cancellation of the a q-pairs of A gives |U|<=24-2a. On any character negative on p, cancellation of the b p-pairs of B gives |V|<=44-2b. All nonprincipal products obey |UV|<=32. Set

    A_e = 64 if a<=8 else 16;
    B_e = 64 if b<=18 else 16;
    A_o = 100 if a=7, 36 if a=8 or9, 4 if a=10;
    B_o = 100 if b=17, 36 if b=18 or19, 4 if b=20;
    C_1 = 68 if b<=18 else 52;
    C_2 = 68 if a<=8 else 52;
    C_3 = 4+max(A_o,B_o).

On (-,+), U is2 mod4, V divisible4 with |V|<=44-2b. For nonzero products the squared magnitudes are bounded by36 and B_e, respectively; their sum is bounded by C_1 (the extremal possibilities are magnitudes (2,8) or (6,4)). On (+,-) the respective bounds are A_e and36, with joint C_2. On (--), both magnitudes are2 mod4 and at least one is2; the bounds are A_o,B_o, and joint C_3. Zero products contribute zero energy, so these bounds apply after multiplying by c^2.

Combining with (4) gives the necessary linear inequalities

    1536 <= 704+16 S_0+36 S_1+A_e S_2+A_o S_3,
    2816 <= 2064+16 S_0+B_e S_1+36 S_2+B_o S_3,
    4352 <= 2624+32 S_0+C_1 S_1+C_2 S_2+C_3 S_3.            (5)

Together with (1), (3), nonnegative S_i, and nonnegative t_p,t_q,t_r, these are inconsistent. To reproduce the terminal without any floating arithmetic, take the ten possible (a,b) with 7<=a<=10, 17<=b<=20 and a+b>=27, substitute the constants above, multiply through by two, and use integer linear arithmetic. The exact universal Lean theorem independent_energy_terminal in the companion file does this by four-by-four case splitting (six impossible cases discarded immediately by (1)) and omega. In fact no bound on individual t_v nor their parity is needed in this terminal. All three amplitude bounds are separately checked for every possible unsigned factor magnitude by ordinary kernel reduction over finite ranges. The terminal checks the displayed inequalities, not a purported numerical solution of a relaxation.

This contradiction excludes the remaining indices, finishing the independent-XOR case and hence the full odd-support-size32 branch.

## Verification scope

[FullOddIndependent53.lean](../sims/FullOddIndependent53.lean), immutable blob 501b944710340741f1993eae2bc637f90e1af102, passes strict pinned Lean 4.36.0-rc2 with --trust=0, warningAsError, and independent leanchecker replay. Seven printed axiom reports, three axiom-free finite amplitude theorems and four using only standard propext, Quot.sound or Classical.choice. Together with [FullOddSupport53.lean](../sims/FullOddSupport53.lean), there are 25 printed checked declarations for this branch. The analytic cover-to-Fourier and group-ring bridges remain outside Lean. The only inherited nontrivial numerical inputs are the rank-nine minimum48 and rank-nine (12,44) exclusion for the near-period pair caps. Independent review of the mathematical proof and those dependencies is still needed. This is a complete branch proof, not a complete rank-ten (24,44) split exclusion.
