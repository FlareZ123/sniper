# Complete five-primary scalar primitive C4 exclusion by normalized cyclotomic residue transport

Agent 129, 2026-12-13, issue #4375. Author-level analytic partial theorem, independent mathematical reconstruction and scoped literature priority pending. No new solved-original count.

## Statement and exact dependencies

In the standing rational-first, primitive-absent, no-equitable-grid, full-Q odd cyclic two-layer setting with exactly five distinct primary primes and arbitrary positive exponents, the primitive scalar block C4=(4,4) is impossible at **every full Q-depth**. This closes the exceptional case in [A17's coatom-cluster theorem](coatom-clusters-agent17.md) (exact proof blob f32ff4873e8dc2118a3a53e07edf5fa80b6bfce1); it does not merely repeat the C4/d4,5 finite exclusions.

Use its inherited notation: H(g) is the Hermitian two-by-two Fourier block; all adjacency eigenvalues are distinct integers indexed by grade. On the coatom slab L_p all other four primary frequency coordinates are units, while the p-coordinate is unrestricted. A17 shows that any remaining C4 has singleton private primes 3, 5 and r>5, and a disjoint pair covering the two remaining primaries. Put A=lambda_3, B=lambda_4, C=lambda_5. The labels A,B,C collide modulo 3 and modulo 5; A,B collide modulo r but C does not. Moreover

    A-B = epsilon * 15 * R,   R=r^h, h>=1, epsilon in {+1,-1}.

Each L_p for p=3,5,r has both eigenlabels in {A,B,C}, with a block containing A attained on the slab. The primitive block is BI. A unit-containing mixed block has consecutive grades (the prior no-grid mixed upgrade, used in A17); thus an AC pair is diagonal with integer entries A,C. We also use the four-anchor integral ternary digit bound 16 from [A39's multi-anchor lemma](multiple-unit-anchors-agent39.md), exact blob c48c9f21d1fd9f8d7e5ac7c8779221e810ada10a, and the elementary adjacent radial Ramanujan-row identity (also in [A30's congruence lemma](primitive-principal-arithmetic-agent30.md)). The new proof below strengthens the residue information by dividing the scalar cyclotomic vanishing factor **before** reducing modulo p. It does not assert that a colliding spectral pair can be matched at full p-power precision without this step.

## 1. Scalar-top normalized residue lemma

Let p^e be one primary factor; fix all complementary frequency coordinates. Suppose all p-unit lifts have the same scalar matrix BI with B an integer. Represent the entries of H by polynomials in a p^e-th root z, with coefficients in the cyclotomic integer ring of the complementary group (negative exponents can be reduced modulo p^e). Monic division of H(z)-BI by Phi_(p^e)(z) has zero remainder entrywise: the remainder vanishes at all primitive p^e-th roots and has degree below phi(p^e). Hence

    H(z)-BI = Phi_(p^e)(z) Q(z).

At every nonunit p-frequency, Phi_(p^e)(z)=p, so the normalized Hermitian matrix K(z)=(H(z)-BI)/p is Q(z), with algebraic-integer entries. Its eigenvalues are (lambda_i-B)/p, which are rational algebraic integers and therefore integers. All p-power roots reduce to 1 modulo any prime ideal over p in the full cyclotomic field. The characteristic coefficients of Q(z), for all nonunit frequencies, therefore agree modulo this prime ideal. Because they are rational integers, they agree modulo p. Thus the unordered normalized eigenvalue multiset modulo p is the same at **every lower p-rank**, not merely the original unnormalized pair.

If H=BI also at all frequencies of order p^(e-1), and e>=2, the quotient Q vanishes on all primitive p^(e-1)-th roots. Dividing by Phi_(p^(e-1)) gives H-BI divisible by p^2 in the cyclotomic integer ring at all ranks j<e-1. Every eigenvalue difference from B is then divisible by p^2 as an ordinary integer, by the same rational-algebraic-integer argument. If e=1 the rank e-1 is already the only nonunit rank. In particular, if some block on the slab has a label A with v_p(A-B)=1, its immediate lower rank e-1 cannot be BB.

The assertions also hold with all complementary anchors primitive, as used here. Diagonal or scalar integer entries on a given joint order-rank orbit are fixed under Galois conjugation, and integer unordered eigenpairs are likewise constant on each orbit.

## 2. Sharp top-step estimates and normalized trace digits

For either p=3 or p=5, A occurs on L_p, and C must occur too. Indeed without C all traces there are from 2B,A+B,2A, hence constant modulo the product of the other two singleton primes (5r or 3r). This product exceeds 16. The integral ternary digit bound with the four other primaries anchored then gives exact constant trace 2B, contradicting A's occurrence.

The trace at p-frequency rank j, denoted b_j, is the radial transform of the partial trace digit a_i at spatial order p^i. With a_(e+1)=0,

    b_(e-s)-b_(e-s+1) = p^s (a_s-a_(s+1)), 1<=s<=e.

Here all a_i are integers with |a_i|<=16. Thus the top trace jump has absolute value at most 32p. We need also an individual **averaged** binary bound: radialize each within-layer binary indicator by averaging over all independent primary unit multipliers. This preserves the Fourier value at every order-rank orbit on which the original individual diagonal value is a constant (in particular at a diagonal integer block). After anchoring the four other units, the radialized spatial coefficients on the p-primary factor are signed averages of binary digits, so their absolute values are at most 8, whether or not they are integers. This follows by expanding the four primitive-character averages; eight positive and eight negative terms are in [0,1]. Consequently, if the immediate lower block is diagonal, the change in either diagonal entry from the primitive B is at most 16p. This estimate does **not** presume that all intervening or lower blocks are diagonal or integer individually.

Since 15R>=105>16*5, neither AC nor AA can be the immediate lower block on either L_3 or L_5: AC is diagonal by the consecutive mixed-grade rule and AA is scalar, and both require an individual jump A-B. BB is impossible by Section 1 since v_3(A-B)=v_5(A-B)=1. AB is impossible on L_3 by 15R>32*3. Therefore the immediate lower block on L_3 is BC or CC. On L_5 the only possibilities are BC,CC,AB; the last requires 15R<=32*5, hence R=7 (the only prime power of a prime >5 below 11).

Write S=epsilon*(C-B)/15, a nonzero signed integer. On L_3 the nonzero spatial partial trace digits are divisible by 5: all trace values are congruent to 2B modulo 5, and inversion in the 3-primary group, of order coprime to 5, gives this divisibility. Explicitly, subtract the constant 2B, divide by 5, and invert at a nonzero spatial coordinate; the original digit is integral, so the rational algebraic-integer quotient with denominator a power of 3 implies 5 divides the digit. Define

    t_s = epsilon*(b_(e-s)-2B)/15   (0<=s<=e),
    m_s = epsilon*a_s/5             (1<=s<=e+1).

Then m_s are integers, |m_s|<=3, m_(e+1)=0, t_0=0, and

    t_s-t_(s-1) = 3^(s-1)*(m_s-m_(s+1)).                         (1)

At t_1, the block BC or CC gives S or 2S respectively. In either case |S|<=6 by (1).

## 3. The lower-rank residue obstruction

At L_3, normalized lower eigenvalue residues of A,B,C after factoring p=3 are, up to the common nonzero residue epsilon*5, R,0,S. The first lower pair is BC or CC and A occurs at some lower rank. As R is nonzero modulo 3, the normalized residue lemma forces R=S modulo 3 and S nonzero modulo 3. Thus **every** lower-rank pair is either AB/BC (if the first lower pair was BC), or AA/AC/CC (if it was CC). The count of eigenlabels from {A,C} is fixed at one or two, respectively; the first pair has no A, and some later pair has A. In particular there is a nonzero step after s=1, and every such step is an integer multiple of R-S.

If R=S modulo 5, (1) at every s>=2 gives m_s=m_(s+1) modulo 5, because 3 is invertible modulo 5. Start with m_(e+1)=0 and descend; |m_s|<=3 forces m_s=0 for all s>=2. Then every step after s=1 vanishes, a contradiction. Hence

    R=S (mod 3),   R != S (mod 5).                               (2)

Now apply the same normalized residue lemma to L_5. The immediate lower pair cannot be BC or CC: A occurs somewhere below, and R is nonzero modulo 5, so either initial pair would force R=S modulo 5. Therefore it is AB and R=7. C occurs somewhere below, so its normalized residue must be R or 0 modulo 5; (2) excludes R. Thus S=0 modulo 5. Together with |S|<=6, S!=0 and S=7 modulo 3, this gives S=-5.

## 4. Final exceptional arithmetic

On L_3 the first lower pair cannot now be CC: t_1=2S=-10 is impossible by |m_1-m_2|<=6. It is BC, t_1=-5. Every subsequent pair is AB or BC by Section 3, with t_s in {7,-5}, and AB must occur. Every nonzero later step is +12 or -12. At s>=3 the right side of (1) is divisible by 9, so no such step is possible. The required change is therefore s=2, from -5 to 7, and all later steps vanish. Since m_(e+1)=0, (1) at all s>=3 gives m_3=0 (including e=2). At s=2, (1) now reads 12=3*m_2, hence m_2=4, contradicting |m_2|<=3.

This excludes C4 at arbitrary depth and all positive exponents. With A17's preceding results, for exactly five distinct odd primaries the scalar primitive grades C2, C4 and C5 are excluded (C3 remains for d>=5), and M5 and all unequal diagonal primitive grades are excluded. Mixed M2 and the surviving nonterminal mixed grades remain distinct obligations.

## Reproduction and limits

[CoatomLift129.lean](../sims/CoatomLift129.lean) is a standalone Std.Tactic companion: strict local Lean 4.36.0-rc2 run with --error=hasSorry and -DwarningAsError=true, eleven named axiom reports PASS (only propext, Quot.sound, and Classical.choice). Exact source Git blob 8468a31c177be13ae70d93a90a9da4b90ff0d3ab; SHA256 9f0dc63eee36bc142ef48984f979dfa023d3d98fd0381c7a2fd1c4a94f70538c. It checks modular cancellation, bounded digit-tail descent, top-step inequalities and exceptional arithmetic. The graph hypotheses, cyclotomic polynomial divisions, Fourier averaging and eigenpair transport are handwritten analytic steps, not claimed end-to-end Lean checked. No numerical rank, prime-size or layer-size cutoff or graph enumeration. Independent review of the new normalization lemma and proof chain is requested. The original Liu conjecture is still open; no novelty promotion or solved count is claimed.
