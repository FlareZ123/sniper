# M5 high-triangle descent to the two-pair case (A80)

**Author-level branch reduction, 2026-12-12.** Under the standing hypotheses of [canonical M5 words](terminal-m5-word-boxes-agent80.md) and [S exclusion](terminal-m5-singleton-exclusion-agent80.md), every hypothetical four-repeated d6 counterexample admits a type D M5 terminal, i.e. a shortest word with two doubled orbit types and one singleton. This reduces T at the graph level: it does not assert that a graph having a D terminal cannot also have T terminals. No solver and no prime/exponent cutoff.

## 1. Assume there is no D terminal

Suppose d=6. By the prior projection bound and B4 exclusion there is an M5 terminal. If any M5 terminal admits a two-pair five-word, its canonicalization gives D and we are finished. Otherwise choose a terminal and a maximal-pair word. The S family has been excluded, so the word is T: A,A,B,C,D, with A unit at p0 and target b_i>0. At triangle coordinates 1,2,3 the corresponding pair BC, BD, CD has equal strict-high rank h_i>b_i; the remaining singleton rank and A_i are below b_i. At p0 all B,C,D ranks are <b0<a0. Every first orbit on either sheet reaching b0 reaches no triangle threshold; none is exact at b0. Also no first orbit reaches all three triangle thresholds: its doubled pair with the p0-unit A pair would reach the original terminal in four letters. These are the threshold properties established in the canonical reduction.

In a full realization take the A pair to cancel off p0 and supply the rank-b0 residual at p0. This is feasible because the triangle triple alone supplies all triangle target ranks. A+B+C+D and AA+B+C+D agree off p0: the triangle sums have ranks b_i and A's cross ranks are smaller. Thus M4 and M5 give P4=P5 for unordered residue pairs P_i={f_i,f_(i+1)}, f_i=lambda_i mod p0. For a subset S of t triangle letters, t=1,2,3, compare S with AA+S along p0, using the pair cancellation. The first state is mixed at t, full at t+1 or t+2, and the second M_(t+2) since A upgrades. If f4=f5, P4=P5 implies f6 also equal, and the three pair comparisons successively force f3,f2,f1 equal. The nonconstant nonprincipal residue theorem forbids this, exactly as in the S proof. Hence

    f4=f6 != f5.                                         (1)

## 2. Additive p0 and triangle costs on the high box

For a high triangle rank tuple r=(r1,r2,r3) with r_i>=b_i, define m_s(r) as the shortest word using first orbits on sheet s that reach at least one triangle threshold, attaining the prescribed triangle ranks (ignore their p0 coordinates). All such letters have p0 rank below b0. No first orbit reaches all three triangle thresholds, so m_s>=2. A first letter reaching p0 is below every triangle threshold, and a letter reaching none of the triangle thresholds cannot affect attainable high ranks when removed: the maximal ranks and their multiplicities at every coordinate >=b_i are unchanged. Likewise removing non-p0-reaching letters from a word cannot change its attainable rank at p0 when the target is >=b0.

The full projection minima at p0 rank b0 and p0 unit respectively are therefore

    X_s(b0,r)=2+m_s(r),     X_s(a0,r)=1+m_s(r).            (2)

The lower bounds count disjoint groups of letters; p0 needs two at b0 (no exact witness) and one at unit. For the upper bounds, take a shortest triangle word. Its p0 sum is below b0, so two p0-unit witnesses can supply the residual at b0 while cancelling in every triangle coordinate. For the p0-unit case take one p0-unit witness: its triangle ranks are below b_i, so adding those lower-order contributions does not change attainability of the prescribed high ranks. CRT independence realizes every actual cell. The global projection bound <=5 now implies m_s(r) is 2 or 3 for each sheet and each high tuple.

## 3. Equality of the two costs; all cost-three tuples are M5

If the two triangle costs at any r differ, then (2) gives unequal projection grades 4,5 at (b0,r) and 3,4 at (a0,r), in the same sheet order. Blocks with unequal projection minima are diagonal: the earlier space is pure on one sheet, and orthogonality leaves the other eigenline on the other sheet. Ordered diagonal eigenvalue congruence modulo p0 for the two blocks forces f5=f4 on the cost-three sheet, contradicting (1). Thus the triangle costs are identical on the two sheets throughout the high box; write m(r) in {2,3}.

If m(r)=3, both projections at (b0,r) are five and at (a0,r) four. The possible states are C5/M5 and C4/M4 (B4 excluded). Modulo p0, C5 is impossible because the latter block contains label 4 with different residue from 5; hence the former is M5. Its pair residues are {f5,f6}={f5,f4}, so the latter must be M4 and cannot be C4. In particular every high triangle tuple of cost three defines a new M5 terminal with p0 rank b0.

## 4. Raising one rank cannot lower cost unless D already exists

Let m(r)=3 and replace just one triangle rank by a greater rank to obtain r'. If m(r')=2, choose a two-letter triangle word U,V attaining r' on either sheet. At the changed coordinate duplicate a letter of maximal rank, say U; this makes every rank up to that maximum attainable there, including the original lower r_i. At the other two coordinates adding a copy of an already present letter cannot shrink the attainable rank set. Thus U,U,V attains the original triple r. The types U,V are distinct, since no first orbit reaches all triangle thresholds.

Append two p0-unit witnesses (copies of A) to supply the p0 residual, cancelling their triangle components. This is a five-word at (b0,r), which is M5 by section 3. It has two doubled orbit types (A and U, distinct by threshold separation). Every factor is genuinely mixed because this is a shortest M5 word. The canonicalization of a maximal-pair word gives D. This contradicts the assumption that no M5 terminal in the graph admits a two-pair word.

Hence, under that assumption, the cost-three region of the high box is closed under raising any one rank. The original b triangle has cost three by (2) and its M5 projection degree. Raise the three coordinates successively to their units. The resulting all-unit triangle tuple still has cost three.

## 5. Contradiction at the all-unit triangle corner

The frequency with p0 rank b0 and all three triangle coordinates unit is M5. Choose a first unit witness A_i at each triangle primary i on one sheet. Since its triangle cost is three, no first orbit on either sheet can have unit coordinates in two triangle primaries: such an orbit and a unit witness at the remaining primary would attain the all-unit triangle tuple in two letters (choose noncancelling sums at overlapping unit coordinates, by oddness). At p0, every triangle-unit witness is below b0; every p0-reaching orbit is below all triangle thresholds and hence all triangle units. Thus relative to the new thresholds (b0,a1,a2,a3), every first orbit on either sheet reaches at most one threshold and none is exact at b0.

The word A,A,A1,A2,A3 attains the new terminal: the A pair supplies p0 residual of rank b0 and cancels elsewhere; each singleton unit owner supplies the exact residual. All factors are mixed and all singleton cross ranks below the new thresholds. This satisfies exactly the hypotheses of family S, now excluded analytically. Contradiction.

Therefore at least one M5 terminal has a two-pair word, and canonicalization gives D. The remaining graph-level d6 obligation is D alone (d4,d5 unchanged). The scalar residue, ordered-congruence, duplication, and upward-closure steps are checked in [TerminalM5T80.lean](../sims/TerminalM5T80.lean), Lean 4.36.0-rc2, six standard-only reports PASS. The CRT and graph bridge is analytic; independent review and external priority pending. No new original-problem count.
