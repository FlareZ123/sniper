# Separated-prime lowering and matching-singleton exclusion for B4 terminals

Agent 87, issue #4375, 2026-12-12. Analytic extension of [odd-phase ordering](gap-phase-order-agent87.md). Author-level, independent review/priority pending; no full-original count.

## 1. Odd phase on the whole B1 subgroup

Let A be a first orbit of type B1 (mixed first line deficient in W2) and H its generated subgroup. Every nonzero v in H has a balanced earliest eigenline of odd-order root-of-unity slope, or has a scalar Fourier block. Its projection minima agree and are at most two.

If W1(v) is nonzero choose u in A with u+v in A (choose a maximal-rank representative avoiding the single forbidden residue in each odd primary, then CRT). Multiplication by the first vector of slope z(u) sends W1(v) into the B1 line of slope z(u+v). Thus W1(v) is a mixed line of slope z(u+v)/z(u), an odd-order root by the phase lemma. Otherwise v is a sum of two A members, whose product gives an odd-root slope in W2(v), the earliest nonzero block. If W2(v) is full, the block is scalar. At the origin the constant line has slope +1, its complement slope -1, and B4 forces the zero contrast grade to be two.

The ordered rule (O) therefore applies to all these subgroup blocks, also to the origin and a subgroup block on a primary axis. Every nonzero primary-axis state inside H is M1=(1,2), C2=(2,2), or M2=(2,3); its pair is congruent in order to (0,2) at the axis prime. If f1=f2 and a B1 orbit has a nonzero p-coordinate, this gives f0=f1=f2. If f3 differs from this residue, all primary-axis frequencies are full by W2: any M2 axis would contradict the origin residue pair, while all other axis shapes fill by two.

## 2. Separated-prime first-support lowering

Fix p with f1!=f2 (f_i=lambda_i mod p). Lower the p-coordinate rank of any B1 orbit to any rank no larger than its original rank, preserving the other rank coordinates. If the resulting tuple is nonzero, it has first support on both sheets. Indeed, the new tuple lies in H and so has the property above. If first support were absent, its earliest grade would be two, with odd slope or a scalar pair. Ordered p-fiber congruence with the original B1 would force f1=f2.

The new orbit may be M1 or B1, but when it replaces factors in a four-letter word still attaining B4 it must be B1, since an upgraded first factor gives purity by five. At a separated prime we can assign its positive target rank to one selected factor with sufficiently high original rank, lower every other factor's rank there to zero, and retain a shortest B1 word. At a zero target rank lower all selected ranks there to zero. If any lowered tuple becomes the zero tuple, delete that factor, contradicting minimality. Thus a separated prime never requires an essential high cancellation in a suitably chosen shortest word.

In family I (paired A at active 1 and inactive 4), lower either strict high rank of A to its required residual b1 or U if that prime is separated. Two copies of the lowered orbit plus B,C attain the terminal and must be B1, giving the forbidden single-high family. Thus **f1=f2 at both cancellation primes in I**.

In family II (two disjoint high pairs A,A,B,B), if any primary were separated, lower the rank of its pair orbit to its target rank, retaining the other coordinate ranks. The new doubled word attains the terminal, giving a forbidden single-high pair. Thus **f1=f2 at all four primes in II**. Every prime occurs in B1, so f0=f1=f2 everywhere as well.

## 3. Family III: no matching singleton at either high owned rank

For A,A,B,C with A owning 1,2, B,C exactly owning 3,4, the phase note excludes an exact A-owned rank and the case where at each owned coordinate at least one singleton matches A's rank. Suppose at owned coordinate q, C has rank equal to A, while at the other owned coordinate p both singleton ranks are strictly below A. Both A-owned ranks are strictly high above target.

At q the subword AA can have the same maximum rank as A: the complementary B+C can take that maximum rank, and AA supplies a residual of that maximum rank since the full target is lower. At p the maximum AA residual rank is strictly below A. At the two singleton-owned coordinates AA can take A's own cross-ranks, the exact owner adjusting the residual. Thus A and AA can agree outside p. Ordered phase congruence gives f1=f2 and f3=f4 at p.

Compare AB and AAB (omit the matching singleton C). At q both can attain A's rank, since the complementary A+C can take that rank and the remaining C has that high rank. At p the single A in AB is uniquely maximal, whereas AAB has rank at most max(target_p,rank_p(C)), strictly smaller. At 3,4 the exact B owner and omitted exact C owner allow agreement. Hence f2=f3 and f4=f5. Thus f1=...=f5; f6 is distinct by prime-unit residue nonconstancy.

Consider an *unconditioned* three-letter word A+B+C, not required to be a subword of a realization of the four-word target. At q at least two maximal ranks are equal to A's rank, so its sum can have target rank b_q. At 3,4 the exact singleton owners dominate and give target ranks. At p A is uniquely maximal, giving that high rank. This is a frequency in the p-fiber of B4 with both projections <=3. Its three-factor mixed product times full W2(0) fills it by five. But lambda_6 is isolated modulo p, and B4's pair contains it. Every block in this fiber must contain label 6. Contradiction.

Hence **both singleton ranks are strictly below A at both owned coordinates**. If one owned primary p is separated, lower A there to max(b_p,rank_p(B),rank_p(C)), strictly smaller. The doubled orbit still reaches B4, so is B1. If this rank equals b_p, the single-high exclusion applies. If it exceeds b_p, a singleton matches it, now forbidden. Thus **f1=f2 at both cancellation primes in III**.

In family IV (high triangle plus exact isolated singleton), if a triangle primary is separated, lower the two high contributing ranks there so exactly one retains the target rank and the other becomes zero. The same word still reaches B4 and all factors are B1. Double the opposite triangle edge (covering the other two high coordinates) and use the exact singleton at the lowered coordinate and the original isolated singleton. This gives family III: the opposite edge dominates the singleton ranks at its owned coordinates and matches the rank of the lowered exact singleton at one high shared coordinate. This is the matching-singleton case just excluded. Thus **f1=f2 at all three high triangle primes in IV**.

## 4. Terminal isolation and pair-axis constraints in family II

Let the pair-owned coordinates be p,q and r,s. The two A members can have sum supported exactly on p,q at target ranks (and the B pair analogously on r,s). Both blocks are B2 by the shortest-word subword theorem. All four target-rank primary-axis states lie inside B1 subgroups, hence have the odd-phase property and are M1, C2 or M2. The two axes in a pair cannot both be M1 or be M1 and C2: multiplying their first projection and full grade-two axis block would give purity by three in B2.

For p in the first pair, compare the B2 pair-axis block to its q-axis deletion. Ordered congruence gives

    f4 = f_(h_q), where h_q is the full grade (2 or 3) of the target-rank q-axis.    (1)

Here f0=f1=f2. The p-cleared terminal is the sum of that q-axis and B2 on the other pair. It has both projections <=4 and fills by h_q+2<=5. Therefore lambda_6 cannot be isolated modulo p. If h_q=2 its residue must coincide with a label <=4. These facts apply symmetrically at all four primes.

For each sheet, the projection grade X and purity grade P of the p-cleared block satisfy

    X >= 6-h_p,   P >= 6-l_p,
    X <= 2+l_q,   P <= 2+h_q,                            (2)

where (l_p,h_p),(l_q,h_q) are the target-rank axis states. The lower inequalities follow by adding the p-axis pure or mixed vector to obtain B4, whose purity is six; the upper inequalities follow by multiplying the q-axis block with the B2 other-pair line. In particular:
* If both p,q axes are C2, the p-cleared block is C4, forcing f6=f4=f2 at p.
* If p is M1 and q is M2, the p-cleared block is M4, odd-phase from the degree-four product. Thus f6=f5, f4=f3 at p. The q-cleared block is M3, odd-phase from the degree-three product, so at q f1=f2=f3=f4=f6 and f5 is distinct.
* If p is C2 and q is M2, the p-cleared block is C4 or M4 (the latter odd by the same product), giving f6 in {f4,f5} and f4=f3 at p. At q, (1) and its own M2 axis give f1=f2=f3=f4; its q-cleared block fills by four, so f6 joins these, with f5 distinct.
* If both p,q axes are M2, f1=f2=f3=f4 at each. The cleared block fills by five, so either f6=f5 distinct from the first four, or f6 joins the first four and f5 is distinct. Thus each prime has one of the two partitions 1234|56 and 12346|5.

These are uniform necessary conditions, not an exclusion of all remaining pair cases. In particular every pair with at least one M2 target-rank axis has at least one prime of type 12346|5 or 1234|56. They permit a smaller terminal-specific rank-cube check.

## Status

No numerical exponent or prime cutoff; unequal sheet support allowed. Families I--IV now have nonseparated primes at every essential high cancellation coordinate in their displayed canonical word. III's high pair strictly dominates both singleton ranks at both owned coordinates; II has all four primes nonseparated with the additional axis-state and residue restrictions. Other terminals and d4/d5 are not covered. No full B4 exclusion or original solution is claimed.