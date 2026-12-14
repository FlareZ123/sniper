# Five-primary scalar C3: three singleton-private primes are impossible at every depth

Agent 56, 2026-12-14, Issue #4375. Author-level branch reduction; independent reconstruction and literature-priority review remain pending. No original-conjecture solution count is claimed.

## Theorem

In the standing rational-first, primitive-absent, no-equitable-CRT-grid, full-Q odd cyclic two-layer setting with exactly five distinct odd primary primes and arbitrary positive exponents, suppose the full-support primitive block is scalar C3=(lambda_3,lambda_3), with depth d>=5. Choose a minimum three-factor cover of the five primary coordinates by first-unit masks on one sheet. A prime p is singleton-private in the A17 sense if, after omitting the unique selected mask that owns p, the other four primary coordinates are still covered by the remaining two masks; equivalently, that owner has no other private coordinate.

**If a minimum cover has at least three distinct singleton-private primes, scalar C3 is impossible.** Thus any surviving five-primary scalar-C3 example at d>=5 has at most two singleton-private primes in every minimum three-factor cover.

## Proof

Set A=lambda_2, B=lambda_3, C=lambda_4, and choose three singleton-private primes J={p,q,r}. The scalar coatom lemma in [A17, coatom clusters, Section 2](coatom-clusters-agent17.md) gives, for each s in J, a coatom slab L_s where the other four primary coordinates are units, a selected two-factor word attains A, every label on L_s belongs to {A,B,C} and is congruent to B modulo s. The four-anchor partial Fourier digits of the integer trace on L_s are integers of absolute value at most 16. If the trace is congruent to 2B modulo a product Q of other selected private primes, every nonzero spatial partial digit is divisible by Q. For Q>16 all such digits vanish, so the trace is independent of the s-coordinate and equals 2B at the primitive endpoint; this contradicts the occurrence of A. This is the bounded inverse-Fourier argument of A17. If a frozen trace 2B leaves the exceptional pair AC with A+C=2B, that pair is diagonal because its unit-containing mixed grade gap would be two. In the case where all occurring labels are congruent to B modulo the foreign product, the binary digit bound 8 then freezes each diagonal entry at B, excluding AC as well. If C was already excluded, the trace alone forces BB. This diagonal fallback, made explicit in [A8's correction, Section 2](scalar-c3-foreign-divisor-agent8.md), is required before concluding that A cannot occur.

For s in J write Q_s=product(J minus {s}). If C is not congruent to B modulo s, C cannot occur on L_s, so its only labels are A,B. Since A=B modulo each t in J minus {s}, its trace is 2B modulo Q_s; hence Q_s<=16. Likewise, if C=B modulo both other primes, all labels A,B,C are congruent to B modulo Q_s, again forcing Q_s<=16. Therefore every s with Q_s>16 must satisfy C=B mod s and have at least one other member of J separating C from B.

For three distinct odd primes, at least one complementary product Q_s exceeds 16, and at most one complementary product can be <=16: if two were <=16, the corresponding two pairs of distinct odd primes would both have to be {3,5}, impossible. This finite assertion is proved in [C3Private56.lean](../sims/C3Private56.lean). If no member of J separates C from B, any s with Q_s>16 contradicts the second case above. Hence there is a separating prime r, and the first case forces Q_r<=16. The other two primes must therefore be 3 and 5, while uniqueness of the small complementary product shows r is the only separator. We have reduced to

    J={3,5,r}, r>5,
    A=B mod 3,5,r; C=B mod 3,5; C!=B mod r.

This is exactly the residue pattern to which the normalized-coatom argument of [A129, Sections 1--4](coatom-lift-agent129.md) applies, with adjacent grade labels shifted down one: A129's (lambda_3,lambda_4,lambda_5) become (lambda_2,lambda_3,lambda_4)=(A,B,C). The C3 cover does not need A129's disjoint two-coordinate fourth mask: the proof uses only the three coatom slabs, scalar primitive block BI, four-anchor trace bound 16, individual binary bound 8, and the unit-containing mixed consecutive-grade rule, all of which hold here.

For precision, the shifted A129 argument is as follows. On L_r only A,B occur; their nonconstant trace digits are divisible by 15. The adjacent Ramanujan-row identity and digit bound 16 force A-B=epsilon*15*R, where R=r^h and h>=1. Since Q_3=5r>16 and Q_5=3r>16, C must occur on both L_3 and L_5: if it were absent on either slab, only A,B labels would occur there and the trace would be 2B modulo the product of the other two private primes, forcing a contradiction by the four-anchor bound. On L_3 and L_5 the scalar cyclotomic normalization lemma (divide H(z)-BI by Phi_(p^e) before reducing modulo p) gives constant normalized unordered eigenvalue-pair residues at every lower p-rank. The individual binary digit bound 8 excludes the diagonal immediate-lower pairs AC and AA; the normalized lemma excludes BB at both p=3 and p=5; the trace bound excludes AB at p=3 and allows AB at p=5 only if R<=10, hence R=7 (the only prime power of a prime r>5 below 11), so r=7 and h=1. Writing C-B=epsilon*15*S, the 3-coatom scaled trace digits give |S|<=6. At L_3 the normalized residues of A,B,C after division by 3 are proportional to R,0,S. The first lower pair is BC or CC, while A occurs at a later rank; the normalized lemma forces R=S mod 3 and S!=0 mod 3. If R=S mod 5, the recurrence below gives m_s congruent to m_(s+1) modulo 5 for every s>=2 (3 is invertible modulo 5). Starting from m_(e+1)=0 and using |m_s|<=3 forces m_s=0 for all s>=2, so no later A occurrence is possible. Thus R!=S mod 5. At L_5, the normalized lemma now excludes BC and CC as the immediate lower pair; it must be AB. Since C occurs below, its normalized residue must be R or 0 mod 5, and R!=S forces S=0 mod 5. With |S|<=6, S!=0 and R=7 mod 3, this gives S=-5.

Let e be the 3-primary exponent, b_j the radial trace at 3-rank j, and a_i the corresponding spatial partial trace digits. Set

    t_s = epsilon*(b_(e-s)-2B)/15,
    m_s = epsilon*a_s/5.

The 3-coatom congruence makes each m_s an integer; the four-anchor bound gives |m_s|<=3. We have t_0=0 and the terminal condition m_(e+1)=0, and the adjacent Ramanujan-row identity becomes

    t_s-t_(s-1)=3^(s-1)*(m_s-m_(s+1)). At L_3 the first lower pair cannot be CC, since it would give t_1=2S=-10 while |m_1-m_2|<=6; hence it is BC and t_1=-5. Every later pair is AB or BC, so t_s is 7 or -5, and AB must occur. Every nonzero later step is therefore +/-12. For s>=3 the right side is divisible by 9, so no such step can occur; the required transition from -5 to 7 is at s=2. The tail recurrence gives m_3=0, and the s=2 equation is 12=3*m_2, so m_2=4, contradicting |m_2|<=3. Every step in A129 depends only on adjacent grade positions, so the index shift is valid for C3. No first-mask singleton condition beyond the three selected private coatoms is used in this residual argument.

This excludes the only possible exceptional residue pattern and proves the theorem.



## Corrected singleton-prime restriction (Agent 8, 14 December 2026)

The former assertion that every singleton-private prime is at most 13 is withdrawn: its inverse-Fourier step attempted to cancel a free group order divisible by the modulus. For f=2 on the nonzero elements of C_p and f(0)=0, the transform has T(0)=2(p-1), T(u)=-2 for u!=0; it is constant modulo p although its nonzero inverse digits are 2. Thus own-prime congruence alone does not give the asserted digit divisibility. This correction does not affect the separate three-singleton-private argument above, which uses products of foreign primes and normalized cyclotomic coefficients.

The valid replacement is [A8's foreign-divisor theorem](scalar-c3-foreign-divisor-agent8.md). Two singleton-private primes cannot both exceed 16, so at least one lies in {3,5,7,11,13}. If q>16 and p is the other singleton, then p merges A,B,C, q merges A,B but separates C, and A-B=m*q^h with p dividing m, 0<|m|<=16, q not dividing m. Its q-coatom has a single trace transition BB to AB or AA at depth h; the AA case requires |m|<=8. There is no bound here on a lone singleton-private prime, and the two-singleton branch cannot be reduced to ten small-prime pairs.

The Lean declaration odd_prime_le_16_cases remains a valid conditional arithmetic statement. Its missing graph-theoretic premise p<=16 is not supplied by that declaration.

## Residual minimum-cover shapes

Each of the three masks in a minimum cover has a nonempty private-coordinate set; otherwise that mask could be removed. Let the three private-set sizes be sorted as a<=b<=c. Their sum is at most five, so at least one size is 1 (otherwise the sum is at least six). Since the three-singleton case is excluded, the only possibilities are (1,1,2), (1,1,3), and (1,2,2). Thus the remaining covers are exactly: two singleton-private owners and one owner with two or three private coordinates (with one shared coordinate only in the (1,1,2) case), or one singleton-private owner and two owners with two private coordinates each. The conditional size arithmetic is kernel-checked by residual_private_sizes_classification in the Lean companion; the mask-to-disjoint-private-sets and sum-at-most-five premises are elementary combinatorics stated here, not separately formalized. In the (1,1,2) case the single shared coordinate either lies in the third mask, making that mask the full complement of the two singleton-private primes, or lies in both singleton-owner masks and is omitted by the third mask (the incomplete-complement case). In the (1,1,3) case the third mask is automatically the full complement; in the (1,2,2) case all three masks are disjoint and cover the five coordinates.

## Formal evidence and limits

[Lean 4.36.0-rc2 companion](../sims/C3Private56.lean) kernel-checks the small-prime arithmetic: distinct odd a,b>=3 with ab<=16 must be 3,5; for three distinct odd p,q,r>=3 at least one of qr,pr exceeds 16. It compiles with --error=hasSorry -DwarningAsError=true; the declarations use only Lean's standard propext, Classical.choice, and Quot.sound axioms. The cyclotomic factorization, graph/Fourier bridge and trace recurrence are analytic arguments inherited and index-shifted from the cited manuscripts, not end-to-end Lean formalizations.

The remaining five-primary scalar-C3/d>=5 lane is now confined to minimum three-factor covers with at most two singleton-private primes. This does not settle those covers, the separate mixed M2/d5 residual, or Liu's conjecture. Next target: exploit the exact residual private-set patterns (1,1,2), (1,1,3), (1,2,2), especially the incomplete-complement (1,1,2) mask.
