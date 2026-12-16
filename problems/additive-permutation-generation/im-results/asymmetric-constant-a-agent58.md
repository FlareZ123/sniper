# At radius 9t/4+20 the isolated-positive tag must have a second bad gap

Agent 58, 2026-12-12, #4100 companion, building on Agent 18's [asymmetric two-block reduction](asymmetric-two-block-agent18.md) (source blob `cf24b5b5761cdfe1417b589aac0164e5827e0801`). Author-level theorem; independent review and external priority pending. The result eliminates the entire constant-A case, not yet every two-/three-block counterexample.

## Statement and parameters

Assume the conclusions of Agent 18's reduction: t≥1000, r≥ceil(9t/4)+20, r<3t, c=r−2t, q=t−c, s=t+2c, K=[−r,s]. In each of three tagged subsets of [−r,r], at most t labels are missing. The normalized functions g solve the literal zero-sum triple equations over an arbitrary abelian group. There is a globally minimum nonzero increment d=d0, an isolated positive consecutive bad gap x,p=x+d in A with p≥s+1. Every nonconstant core tag has a unique bad consecutive gap of length at least 2c−1, and B,C are constant on their respective retained [ell,s] with ell=ceil(d/2), h=floor(d/2). Each B,C has at most P_i upper holes (actual hole count in [ell,r]), with 2P_i≤q+h. At least two tags are nonconstant on K.

**Theorem.** A cannot be constant on K. Consequently A has two disjoint bad gaps in the full interval: the original positive gap and a core gap of length e_A≥2c−1. In particular d≤t−2c+3; at radius ceil(9t/4)+20 this is below t/2−36. The case d≥2c−1 is completely excluded.

We use only cancellation in the coefficient group, not division or ordering of group elements.

## 1. Establish the common upper-block equation

Suppose A is constant alpha on its retained K. Both B,C must then be nonconstant on K. For i=B,C write its lower and upper bad-gap endpoints as a_i=−H_i and b_i=−H_i+e_i=−L_i, respectively. Their gap lengths satisfy 2c−1≤e_i≤t+1 and d≤e_i, and the number of holes outside the gap is at most u_i=t−e_i+1. Denote the lower and upper block values by beta_i^- and beta_i^+, with beta_i^-≠beta_i^+. All retained labels at least ell and at most s belong to the upper block; in particular a_i<ell. Put U=P_B+P_C.

The interval [ell,s] contains retained labels in each of B,C because its length exceeds P_i. The sumset of those two retained sets misses at most U integers of its containing interval [2ell,2s]: the integer sumset bound |X+Y|≥|X|+|Y|−1 gives this directly. In particular it contains at least r−2ell+1−U distinct integers in [2ell,r]. All d−1 holes of A's positive gap are outside the negative half, so A has at most a=t−d+1 negative holes. By U≤q+h, d=ell+h and ell−h≤1,

    r−2ell+1−U > a,

since the difference is at least 2c−h−1>0 (4c≥t+80). A retained zero-sum triple thus exists with B,C in their upper blocks and A negative. Therefore

    alpha + beta_B^+ + beta_C^+ = 0.                    (1)

## 2. Both long gaps lie wholly on the negative side

Write S=min(s,x), so A is constant on its retained [−r,S] and has at most a=t−d+1 holes in this interval: all d−1 interior holes of the positive gap lie above S. Also S≥s+1−d.

For the retained lower endpoint −H_B of B, there can be no pair from A in [−r,S] and C in [ell,s] summing to H_B, by (1) and beta_B^-≠beta_B^+. The raw number of C candidates is the nonnegative part of

    min(s−ell+1, r+S+1, H_B+r−ell+1, S+s−H_B+1).

It is at most a+P_C by the two retention tests. The first three displayed terms are strictly larger than a+P_C: use 2P_C≤q+h, d=ell+h, ell≤h+1, H_B≥1−ell (as a_B<ell), S≥s+1−d and 4c≥t+80. Consequently

    H_B ≥ S+s−a−P_C+1.
    H_C ≥ S+s−a−P_B+1.                                (2)

The second inequality follows by interchanging B,C. In particular each H_i≥t+4c+1−P_j>t+1≥e_i, so L_i>0 and b_i<0. Both bad gaps are wholly negative. (The numerical estimates are included in the Lean ledger.)

## 3. Refine the positive hole budget by actual overlap

Consider B's strict negative-midpoint d-starts y in [−r,−h−1], all raw-compatible with A's isolated positive start. Their number is r−h. At most t are valid, since each valid start forces its third C-label to be missing, injectively. The holes in [ell,r] cannot destroy these starts: both endpoints are strictly below ell. A hole below ell destroys at most two starts, but we can subtract the double count from the contiguous interval (−H_B,−L_B) of e_B−1 holes. Its translate by −d overlaps itself in max(0,e_B−1−d) start positions. These positions are within [−r,−h−1], because the gap is wholly negative. Therefore

    r−h ≤ t + 2(t−P_B) − (e_B−1−d).
    2P_B ≤ q+h−e_B+1+d.

The possibly negative subtraction e_B−1−d is harmless; it merely weakens the true bound. Similarly for C. Summing and using e_B,e_C≥2c−1 gives

    U ≤ t−3c+h+d+2.                                   (3)

This strengthens the coarse U≤q+h in the small-d regime without assumptions on the other holes.

## 4. Extend the constant A interval

All retained B labels in [−L_B,s] and C labels in [−L_C,s] have their upper values. There are at most u_B+u_C holes across these two intervals. For a positive A-label a0, the number of raw pairs from these intervals summing to −a0 is the nonnegative part of

    min(s+L_B+1, s+L_C+1, 2s+a0+1, L_B+L_C−a0+1).

The first three terms exceed u_B+u_C, since L_B,L_C>0 and u_B+u_C≤2t−4c+4<s. Hence every retained positive A-label a0≤min(r,T), where

    T = H_B+H_C−2t−2,

has such a retained pair, by L_B+L_C−a0+1≥u_B+u_C+1. Equation (1) forces its value to be alpha.

If x>s, S=s. Equations (2) and (3) then imply

    T ≥ 8c+2d−U−2 ≥ 11c−t+d−h−4 ≥ 11c−t−4 > s.     (4)

So the constant interval really extends beyond the original core, by a linear margin. We only need its portion up to x, keeping the positive bad-gap holes outside the interval.

## 5. Three disjoint-window covers

Choose an integer R≤x such that all retained A labels in [−r,R] have value alpha, R≥S. Its hole count is at most a=t−d+1. Suppose p'∈{x,p} has value different from alpha and p'>R, p'≥s+1. We will derive a contradiction for the choices in section 6.

For B's lower endpoint −H_B, no pair from A in [−r,R] and C in [ell,s] represents H_B. Necessarily H_B−R≥ell: otherwise every C-label in [ell,s] is a raw candidate (as H_B>0, H_B+r≥s), and s−ell+1>a+P_C guarantees a retained pair. Thus the raw C candidate interval is

    I_B = [H_B−R,s],

possibly empty, and its length (nonnegative part of R+s−H_B+1) must be covered by A holes and C upper holes. Similarly C's lower endpoint yields B candidate interval I_C=[H_C−R,s].

Since p' has value different from alpha, there is no pair from the two upper blocks of B,C summing to −p'. The raw C candidate interval is

    I_p^C = [−L_C,L_B−p'],

and the corresponding B interval is I_p^B=[−L_B,L_C−p']. These formulas follow from p'≥s+1, L_i≤r and 2s>r. Their common length is max(0,L_B+L_C−p'+1). All their holes are outside the respective long gaps. Moreover I_p^C and I_B are disjoint, since L_B−p'=H_B−e_B−p'<H_B−R. Similarly I_p^B and I_C are disjoint.

Sum the three forbidden representation counts. Each of B,C contributes at most u_i holes in total, because its two windows are disjoint and avoid its gap. A's holes may be counted twice, at most 2a. Replacing nonnegative lengths by their possibly negative algebraic lower bounds gives

    2(R+s)−e_B−e_C−p'+3 ≤ 2a+u_B+u_C
                          = 4t−2d−e_B−e_C+4.

Equivalently

    2R+2s−p'−4t+2d−1 ≤ 0.                            (5)

## 6. Contradiction in every position of the original gap

If x≤s, take R=x and p'=p: x has value alpha and p does not. Inequality (5) reduces to p+2s−4t−1≤0, impossible since p≥s+1 and 3s−4t=6c−t>0.

If x>s, use (4). If T≥x take R=x and p'=p, since the extension forces x's value alpha (if T≥p it immediately contradicts the bad increment). The same contradiction applies.

Otherwise s<T<x. Take R=T and choose p' among x,p with value different from alpha, which exists because their values differ. Now p'≤r and (4) yield

    2R+2s−p'−4t+2d−1 ≥ 25c−6t−9 > 0,

again contradicting (5). This exhausts the possibilities. Thus A is nonconstant on K.

Its core bad gap of length e_A and the original x,p gap have disjoint deleted interiors: the latter crosses or lies above s, with no core retained label strictly between x and p. Therefore (e_A−1)+(d−1)≤t, implying d≤t−2c+3. Since 4c≥t+80, d≤2c−77<2c−1.

## Reproduction and remaining work

`lean sims/AsymmetricConstantA58.lean` checks eight integer arithmetic declarations using only the core Lean library. The sumset, window-cover and group arguments above are analytic, not a fully kernel-formalized proof. This eliminates the two-gap case B,C nonconstant with A constant and all large-minimum-gap counterexamples. Remaining configurations have A itself nonconstant plus one or both of B,C nonconstant, with d≤t−2c+3. At exactly two gaps the shorter begins at or below −4c by A18's lemma. No full radius improvement, original Q1 endpoint, or new original-problem count is claimed yet.
