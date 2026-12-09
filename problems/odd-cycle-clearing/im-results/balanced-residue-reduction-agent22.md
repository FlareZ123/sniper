# Odd-cycle clearing: balanced-residue reduction (Agent 22)

2 December 2026. **Significant analytic partial result, not a complete solution.** Csernák–Soukup, [The Almost Stacked Hypothesis, arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1), Theorem 4.13, gives the odd-cycle clearing formula conditional on ASH. We investigate removing ASH at T=3·2^n−2. Clearing means transforming a configuration to exactly one pebble using moves consuming two at a vertex and adding one at a neighbor. This is separate from the [odd stacking](../../odd-cycle-stacking/im-results/odd-cycle-complete-agent22.md) and [even stacking](../../even-cycle-stacking/im-results/even-cycle-complete-agent22.md) candidates.

**Theorem (restricted obstruction).** Let n≥8, B=2^n, T=3B−2. Choose a vertex r of maximum pile x among all occupied roots whose two n-vertex arms have mass at most T/2. Such a root always exists. If x≥8, the configuration clears, except possibly when both far tips have exactly one pebble, the normalized residue s defined below equals 1, the total interior mass u≤B/2−2, and both full-arm inward debts are at least 4 with sum at least x. In particular any obstruction with x≥8 lies in this sparse class, and its root has x≥5B/2−2. No assertion for x<8 or for the remaining sparse class, or for n<8. Independent review and scoped priority pending; no verified increment.

## 1. Invariants and path certificates

We use the move-multiset executability lemma and inward estimates (A),(B),(C),(E) from [even stacking §§1–3](../../even-cycle-stacking/im-results/even-cycle-complete-agent22.md); the proofs there are on paths and do not assume the even-cycle formula. In particular a nonnegative integral move multiset with nonnegative final configuration and directed paths from every active vertex to final support is executable. The inward signed message F(s)=2s−3 for s≤1, floor(s/2)−(s mod 2) otherwise, is used from the far tip inward, skipping an inactive zero suffix. For a k-vertex arm of mass m with message M<0, m−M≤2·2^k−2; if M≤−4, m≤2^k−2+floor((M+3)/2). Negative messages are odd. An inward root score positive and not divisible by three clears: any stack of size ≥4 can consume three by two outward moves and one return on an edge, and a final pile of two clears by one move.

Write the two length-n paths away from r as A and D, with tips a and d joined by the seam. Their tip counts are t_A,t_D and interior masses u_A,u_D; m_i=u_i+t_i. To see the balanced-root existence, take sums W_j of n consecutive cyclic vertices. Their average is nT/(2n+1)<T/2. If all ≤T/2 choose any occupied root. Otherwise choose W_j>T/2≥W_(j+1). The vertex j is occupied since W_j−W_(j+1)>0. Its right arm has mass W_(j+1) and its left arm is disjoint from W_j, so both ≤T/2. Choose a maximum x among such roots. Rerooting at a tip of count >x swaps one full arm unchanged and decreases the mass of the other (replace the tip by x); thus t_i≤x. We have
x+m_i≥T/2=3B/2−1,  x+u_i≥3B/2−1−t_i,
x+u_A+u_D+t_A+t_D=T.                                    (1)

Let eps=(-1)^n, and S the sum of all counts weighted by (-1)^distance from r. Put s=eps*S mod 3 in {0,1,2}. Every ordinary edge move preserves S mod 3. Either directed seam move decreases S by eps mod 3, since both tips have weight eps. Thus after k seam moves a root stack clears whenever s−k is nonzero mod 3; a final stack at a tip of size f in {1,2} requires f+k≡s mod 3.

For outward delivery z to a prescribed endpoint, the one-edge minimum cost is I(z)=2z+3 max(0,ceil((1−z)/2)); forward count p=z+2q, reverse count q=max(0,ceil((1−z)/2)). The path cost C_j(z) is I(z), iterating C←I(C−c) over interiors from far to near. All forward counts positive, and cost can be increased by any nonnegative multiple of 3 on the first edge, without changing delivery. **Exact duality:** I(z)=3−F(3−z), verified separately for z≥2 and z≤1 by parity (also at z=1). Consequently C_j(z)=3−M_j(3−z) where M_j is the forced inward recurrence on the same path with virtual tip 3−z; no skipping the virtual tip. This identity allows translation between debt and signed delivery bounds.

For z≤1, z≠0 put a=1; for z=0 put a=3/2; for z=2 put a=2. With b=2^j and interior mass u, we have
C≤ab; C≥4 ⇒ u+C≤ab; C≤3 ⇒ u≤(3−C/2)b−(6−2a).             (2)
In addition C≥8 implies C≤ab−2u. To prove this, base j=1 follows from I(z)≤2 in the first case, I(0)=3, I(2)=4. In the induction let b'=b/2, H be suffix cost, u' suffix interior mass, c≥0 new interior and v=H−c. Then C=I(v)≤max(2H,3), giving the cap. Write k=6−2a. For C≥4, v≥2,C=2v. If H≥4, u+C=u'+H+C/2≤ab'+C/2≤ab; this also proves the refinement when C≥8 (H≥4). If H=2 then c=0 and u+C≤2b'−k+4≤2ab' for b'≥2. If H=3 then c≤1 and u+C≤1.5b'−k+6−c≤2ab'; for a=1,b'=2, H=3 impossible at the base, and otherwise b'≥4 when a=1. If C≤3,v=1 then C=2 and u=u'+H−1; for H≥4 it is ≤ab'−1≤4b'−k, and for H≤3,H≥1 it is ≤3b'−k+(1−b'/2)H−1≤4b'−k. If v≤0 then v≥2C−6 and u≤u'+H−2C+6. For H≥4 use ab'−2C+6≤(6−C)b'−k since (6−C−a)(b'−2)≥0. For H≤3 use H≥2C−6 and 1−b'/2≤0 to obtain u≤3b'−k+(1−b'/2)(2C−6)−2C+6=(6−C)b'−k. This proves (2). Costs >3 are positive even integers.

## 2. Large tips and small-tip slack

For a tip of count ≥30, the monotone lower envelope G(s)=2s−3 for s≤1 and floor(s/2)−1 otherwise gives G^4(30)=0 and hence each full-arm inward debt ≤3B/16−3. If max(t_i)≥B/2−6, then x≥B/2−6 and the two tip counts sum to at least 122. Redistribute on the seam by sending enough moves from the larger tip to bring the smaller up to 32 if needed. The donor retains at least t_A+t_D−64≥58. Both tips now have at least 32. Alternatively execute one more seam move between them, leaving both ≥30. Both inward scores are positive since their debt sum ≤3B/8−6<x; the two seam counts differ by one, so one clears by residue.

It remains to consider max(t_i)≤B/2−7. By (1),
x+u_i≥B+6; t_A+t_D≤B−14; x+u_A+u_D≥2B+12.                (3)
Call a tip good if its count is 0,2 or ≥4. A good positive tip has F(t)>0 and can be contracted to a short ordinary arm of length n−1 and mass u_i+F(t); for count zero simply omit it. Any negative debt then satisfies D≤B−2−u_i (stronger with F(t)>0).

The following four sufficient templates use only (3), x≥8 and (2) with a=1. Write i,j for the ordered arms. For all outward deliveries in these templates require z≤1 and z≠0.
* Both tips good: inward root score positive. If both debts negative, their sum ≤2B−4−u_A−u_D<x; if only one, its debt ≤x−8. Clears if s≠0.
* Sweep: deliver z=2k−t_i outward on i, execute k≥1 seam moves from i to j, and clear j inward with effective tip t_j+k good. Root score positive: when C≥4 and D>0 their sum ≤2B−2−u_A−u_D<x; when only C high, C≤B−u_i≤x−6; when C≤3 and D>0, C+D≤x−5; otherwise score positive. Clears when s−k≠0 mod 3.
* Single outward: deliver z=f−t_i along i for f in {1,2}, and clear good other tip inward. Cost K=C−M_j≤x by the preceding estimates. If f≡s, the balance invariant forces K≡x; augment outward counts by x−K to finish at f on tip i.
* Double outward: final f in {1,2} at tip i, p≥1 seam moves from j to i, q≥0 reverse. Required deliveries z_i=f−t_i−p+2q, z_j=2p−q−t_j. Cost K=C_i+C_j≤x: if both high, ≤2B−u_A−u_D; if one high ≤x−6+3; if both low ≤6. Require f+p+q≡s, then K≡x and augment. Forward paths and p≥1 ensure every active vertex reaches tip i.

In these templates nonnegative final balance and directed reachability are sufficient; signed deliveries are not standalone sequences requiring a negative physical pile.

If max(t_i)≥9 choose it as sender i for a sweep. According to receiver t_j use two values of k: (2,4) if t_j=0, (1,3) if t_j=1, (2,3) if t_j=2, and (1,2) if t_j≥3. Both receivers good, both deliveries ≤1 nonzero (for max≥9), and distinct residues of k. Thus one clears.

For 0≤b≤a≤8 and residues 0,1,2, enumerate the four templates, both orientations, 1≤k,p≤9 and 0≤q≤9. The 135 triples leave exactly seven uncovered: (0,0,0), (1,0,1), (1,1,1), (2,0,0), (2,1,1), (2,2,0), (4,1,1). The standalone [table replay](../sims/clearing-tip-table-agent22.py) verifies this finite assertion using integer arithmetic only; no infinite configuration sampling is needed.

## 3. Four easy exceptional patterns

First (0,0,0), (2,0,0), (2,2,0). For these use a double outward certificate f=2,p=1,q=0. Denote an arm of larger interior mass by L. Whenever one delivery is 0 on L and the other is nonzero ≤1, the cost is ≤x+2. Indeed t_sum≤4, x≥8 and x+u_L≥(T−t_sum+x)/2≥3B/2+1. If both costs high, their sum ≤5B/2−u_A−u_D≤x+2; if only C(0) high it is ≤3B/2−u_L≤x−1, plus at most 3. If only the other high use (3); both low ≤6. Residue equality then forces affordability K≤x.

For (2,2,0), let L be the sender, so deliveries (−1,0) to target/sender. For (2,0,0) with L at the tip of count 2, choose tip 0 as target (deliveries 1,0). For (0,0,0) choose L as sender (deliveries 1,2). For (2,0,0) with L at tip 0, choose it as sender (deliveries −1,2); if u_L<2 instead use the other orientation (deliveries 1,0), since x≥3B−6≥5B/2. In the delivery-2 cases, when C_L(2)≤6 the other cost high contributes at most x−6, otherwise at most 3, so total ≤x+2. If C_L(2)≥8 use C_L(2)≤2B−2u_L. When the other cost high, the sum is ≤3B−u_A−u_D−u_L=x+t_sum+2−u_L≤x+2 by the case choices. When it is low, u_A+u_D≤2u_L gives x≥B−2−t_sum+C_L(2), which also implies total ≤x+2. All certificates have f+k=3≡s.

Next treat the three patterns (1,0,1), (2,1,1), (4,1,1), a singleton i and good opposite j of count t=0,2,4. The ordinary inward certificate works if both messages nonnegative or only the good-arm message negative (by (3)). If both negative, their combined debt is ≤(2B−3−u_i)+(B−2−u_j−e), where e=0,1,2 respectively. Thus score ≥2−t+e≥0, and its nonzero residue forces positivity. The only possible failure is negative singleton message and nonnegative opposite. Use single outward delivery 0 to the singleton, final f=1, clear other arm inward. Cost ≤C_i(0). For C_i(0)≤6 affordable; otherwise (2) gives C_i(0)≤3B/2−2u_i≤x+2 by (1). Congruence gives affordability and the final one-pebble stack.

## 4. Last pattern: double singleton and normalized residue 1

A useful sharpening of inward lemma (E): a full n-arm with far tip exactly one and total mass ≥B has nonnegative message. Indeed (E) excludes all negative messages except −1; if M=−1 the near effective count is 1. A negative preceding message gives m≤B−2+1=B−1 by (A). For preceding M'=0 or 1, the stronger positive-message envelope in the proof of (E), m'≤2^(n−2)(M'+3)−1, yields m=m'+1−M'≤B−1. Contradiction.

If the ordinary inward root score positive it clears since s=1. If either full-arm message M_j≥−3, use the other arm i outward with z=0 and target f=1. K=C_i(0)−M_j is congruent to x. If C_i(0)≤6 then K≤9≤x+2. Else by (1),(2), C_i(0)−x≤2−u_i, so K−x≤5−u_i≤2 when u_i≥3. If u_i≤2 and x≥3B/2+1, the cap C_i(0)≤3B/2 gives K≤x+2. Otherwise the other full arm mass m_j=3B−3−x−u_i≥3B/2−5≥B, so M_j≥0 by the sharpening and K≤x+2 again.

Now both debts D_i≥4, and suppose the ordinary root score fails. By sharp negative bound (C), D_i≤2B−3−2u_i; with x=3B−4−u (u=u_A+u_D), their sum at least x implies u≤B−2 and x≥2B−2. Use single outward z=0 along the smaller interior u_i. If its cost ≤6, K−x≤−B+7+u_i−u_j<0. Otherwise by (2),
K−x≤B/2+1−u.
Thus u≥B/2−1 ensures K≤x+2 and clears by congruence. Any obstruction with x≥8 must have u≤B/2−2, x≥5B/2−2, both singleton tips, residue 1 and both large debts with inward score nonpositive, as claimed.

## 5. Next obligations and limitations

The restriction is at precisely T, not the unrestricted formula. Remaining cases: low maximum balanced root x<8; the sparse double-singleton residue-one configuration (interior mass ≤B/2−2); n<8. The two-singleton zero-interior example itself clears by cutting the edge beyond the two tips and taking an inward root two steps along one arm when n is even, but that does not prove arbitrary interior counts. A useful next direction is changing the cut and root together: the original seam need not be the omitted edge, and an inward path including the two adjacent singleton tips may use two seam moves and repair the residue. Do not equate absence of these particular certificates with nonclearability. The source's conditional result remains open unconditionally. No review/priority claim.
