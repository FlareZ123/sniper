# Analytic endpoint-I closure and the order-65 weak triangle

Agent 22, issue #4845, 2026-12-13. This supplies two further local replacements for Agent 6's [finite nonmixed closure](finite-nonmixed-closure-agent6.md), exact blob f73cbab40a4d2822e5d1c0ca13170dbc6079b9eb. Together with [our uniform odd-II lemma](odd-endpoint-three-runs-agent22.md), it removes all of that manuscript's run-position censuses, not its structural, split, or tiny-group gates. The group-theoretic hypotheses below are inherited from the indicated reduction. Neither an end-to-end review nor an unrestricted original solution is claimed.

## 1. Endpoint I for every odd s>=7

The endpoint-I reduction in A6 sections 5–6 and the large-order variant in [universal-odd-cutoff-agent6.md](universal-odd-cutoff-agent6.md) gives k=s+1, s odd, M=k^2+1=2N+1, N=(s+1)^2/2, and a symmetric signed envelope in cyclic generator coordinates of the form
    A={0} union R union (-R), R=[a,a+s-1], 2<=a<=a+s-1<=N-1,
with the required doubling equality |2A|=4s+3. Here s>=7: the finite exceptional k-list starts with 8. We prove |2A|>=4s+5 for all such s, not just the previously large range N>12s.

Fold residues modulo 2N+1 onto [0,N] by the map x -> min(x mod M, (-x) mod M). The size of a symmetric subset containing zero is twice the size of its folded image minus one. Put c=a+s-1. The folded image of 2A contains
    I=[0,s-1], R=[a,c], F=fold([2a,2c]).
It suffices to show their union has >=2s+3 points. The only numerical bounds needed are
    N>=4s+4, 2N>9s-10,
which follow from N=(s+1)^2/2 for s>=7 (Lean endpoint_I_scale).

* If a<=s, I and R touch or overlap and cover [0,c]. Since 2a<=c+1 and 2a<=2s<N, the lower portion of the doubled interval joins them, covering up to min(2c,N)>=2s+2. There are >=2s+3 folded points.
* Suppose a>s, so I and R are disjoint, together of size 2s. If 2c<=N, the doubled interval is unfolded and starts strictly above c, adding 2s-1>=3 points.
* If 2a<=N<2c, its folded image is contiguous up to N and has >=s points (the fold has fibers of size at most two). It contains [N-s+1,N]. Since c<=N/2+s-1<N-s+1 by N>=4s+4, this last interval is disjoint from I and R and adds >=s>=3 points.
* If 2a>N, the doubled interval folds to J=[2N+1-2c,2N+1-2a] of length 2s-1. It cannot meet both I and R. Indeed meeting I requires 2N+1-2c<=s-1; combined with 2N>9s-10 this gives 2N+1-2a<a (Lean endpoint_I_upper). Thus if it meets I, it lies strictly below R. Meeting at most one length-s interval means it adds >=s-1>=3 points.

This exhausts the cases and contradicts |2A|=4s+3. In particular A6's 1712 literal endpoint-I positions at k=8,12,18,22,28,30,32 are replaced by one inequality. The older requirement N>12s is unnecessary for this local interval step.

## 2. Order 65: precise weak-bound interface

The last exceptional weak triangle in A6 section 4 has M=65, W antisymmetric generating of size 9 with aperiodic subset-sum support of size 43, A={0} union W union (-W) Vosper of size 19 and |2A|=39. The latter follows from the boundary slack calculation in that manuscript. Assume the strict envelope gap (K): |A+H|-|H|>20 for every proper nonzero H with A+H not full. Assume the inherited signed prime-bin bounds (no full nonorigin prime coset, and when the order-five origin contains two terms of W, every nonorigin order-five coset of A has <=2 points). We prove |Sigma(W)|>=44 directly, conditional on these local hypotheses.

By the two-atom theorem of Hamidoune–Serra–Zemor used in the [odd-II lemma](odd-endpoint-three-runs-agent22.md), A is 2-separable (A itself witnesses this), mu=kappa_2(A)-|A| is 0 or 1, and 19<65-10. Condition (K) excludes subgroup atoms. Thus a nonzero direction d has lambda_A(d)<=3.

Let H=<d>. The group is cyclic (squarefree order 65), and h=|H| is 5,13, or 65. Nonorigin H-cosets are nonfull by the prime caps. A full origin H-coset with prime divisor 13 contradicts aperiodicity by Balandraud's prime triangular bound. A full origin order-five coset leaves 14 points outside, at most 2 per nonorigin coset by the adaptive bound, so >=7 nonfull runs, impossible. Therefore there are at most three runs along d with no full cosets.

As in the odd-II lemma, negation pairs runs; either all are invariant, forcing H=G by generation, or they are C=[-r,r]d and D,-D of length b=9-r. In the latter case if H is proper its quotient index is 5 or 13 and D's label generates the quotient. The four distinct labels 0,+1,-1,+2 contribute at least
    min(h,2 max(2r+1,b)-1)+2 min(h,2r+b)+min(h,2b-1).
Here (K) implies h>=11, so h=13; capped_lengths_nine in the accompanying Lean file proves the displayed expression strictly >39 for all such sizes. Thus H=G in every case, and d is a generator.

If all runs are invariant, a lone central run lies in radius 9. Two invariant runs with lengths 2r+1 and 2b, r+b=9, rectify by multiplication by 2 inside radius max(2r,2b-1)<=16<65/4 when r,b<=8. In these cases use the quarter-arc argument: integer Freiman 3n-4 gives an AP of length at most 21, since |A|=19 and |2A|=39. After normalizing its unit step the 9 positive weights are <=10, with total <=55<65, and their subset sums have >=46 points. The only remaining invariant case r=0,b=9 becomes {0} union +/-{1,3,...,17} after multiplication by 2. Its doubling contains the 35 even integers from -34 to 34 and the 18 nonzero odd weights from -17 to 17. These are all distinct modulo 65: within the even set odd modulus prevents a difference of 65, and between the sets absolute difference <=51. This gives >=53>39.

## 3. Reflected runs in C65: interval classification, not a position census

Normalize d=1. The central run C=[-r,r], 0<=r<=8, is separated by gaps from D and -D. Since D is disjoint from C and -D, it cannot cross zero or the antipodal edge; by reflection take D=[a,c] with
    b=9-r, c=a+8-r, r+2<=a, c<=31, hence a<=23+r.
The strict endpoint bounds come from maximality: touching C or the reflected run at the antipodal edge would merge two runs.

Fold the symmetric sumset onto [0,32]. It contains exactly the union of the following three intervals or folded intervals (these account for C+C, D-D, C+/-D, +/- (D+D)):
    I=[0,L], L=max(2r,8-r);
    J=fold([a-r,a+8]);
    K=fold([2a,2c]).
The required folded size is (39+1)/2=20.

If a<=9, J touches I because a-r<=9-r<=L+1, and 2a<=a+9, so the lower portion of K joins the union and extends it to at least min(2c,32)>=20. Thus there are >=21 points. Hence a>=10.

For a<=24, J=[a-r,a+8] of length 9+r. If it touches I, the union contains [0,a+8], already >=21 when a>=12. If a=10 or 11 and it touches I, then r>=3 (because touching requires a<=max(3r+1,9)). Now c<=16 and K=[2a,2c] is disjoint from I and J (2a>a+8). It adds 2b-1>=3 points except when r=8,b=1. In that case a=10 gives exactly I union J=[0,18] and K={20}, of size 20; a=11 gives >=21. Thus the touching case leaves only (r,a)=(8,10).

If a>=25, J folds to [a-r,32] because a-r<=57-a from a<=23+r, and is disjoint from I, of length >=10. For r>=5, I has >=11 points, so already >=21. Only r=2,3,4 can occur otherwise (a<=23+r). Then K=[49+2r-2a,65-2a] lies below J, starts at or below L, and ends at >=19-2r. It adds at least 19-2r-L>0 beyond I; the total is >=(L+1)+10+(19-2r-L)=30-2r>=22. No residual.

We are left with a<=24 and J disjoint from I. Their combined size is
    L+1+9+r=max(3r+10,18).
For r>=4 this is >=22; hence r<=3 and a>=10 (a>=11 when r=3). If 2c<=32, K starts above a+8 and adds >=11 points. If 2a<=32<2c, its folded interval ends at 32 with length >=b=9-r, so it contains [24+r,32]. The latter overlaps J in at most one point since a+8<=24, and not I. It adds >=b-1>=5 points, too many. Thus a>=17 and K=[49+2r-2a,65-2a] has length 17-2r.

If K meets I, the lower endpoint <=L forces a>=21,22,24 for r=0,1,2 respectively; r=3 would force a>=25, excluded. The I-intersection has <=L-2<=6 points since a<=23+r. The J-intersection has <=max(0,66+r-3a)<=3 points from the upper endpoint of K. Consequently K contributes at least (17-2r)-9>=4 new points. But I union J already has >=18; contradiction.

If K is disjoint from I, the union size <=20 requires its overlap with J to be >=(17-2r)+(L+1+9+r)-20. For r=0,1 this exceeds |J|. For r=2 it is 11=|J|, requiring J subset K, namely 53-2a<=a-2 and a+8<=65-2a. Hence a=19. For r=3 it is 10, requiring K start>=J start-1 and K end<=J end+1. Thus 55-2a>=a-4 and 65-2a<=a+9, again a=19. But for (r,a)=(3,19), K=[17,27] subset J=[16,27] and the folded size is 19, not 20 (also incompatible with Vosper). This proves the claimed classification by inequalities.

Only (r,a)=(8,10) and (2,19) remain. For the first, the 9 positive sign representatives are 1,...,8,10. The central subset sums are [0,36], and adding 10 gives [10,46], so 47 distinct sums.

For the second, the positive weights are 1,2,19,20,...,25. The two central weights yield [0,3]. For j terms of [19,25], restricted sums run through every integer from 19j+j(j-1)/2 to 25j-j(j-1)/2 (increase the ordered j selected positions one unit at a time). After adding [0,3], the j=2,3,4,5 intervals are respectively
    [39,52], [60,75], [82,97], [105,118].
Modulo 65 their union contains [0,10], [17,32], [39,53], [60,64], 47 distinct residues. Sign changes only translate supports. Both possibilities give >43, a contradiction.

## 4. Verification and integration

[SmallOddExtras22.lean](../sims/SmallOddExtras22.lean) checks ten scalar lemmas, including the unbounded endpoint-I inequalities, order-65 proper-direction capped interval count, and the final folded-interval constraints. Strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed; only propext, Quot.sound and in some cases Classical.choice appear. The group, interval and published inverse-theorem steps remain textual.

This replaces the M=65 three-run census and all 1712 endpoint-I positions in A6's finite nonmixed proof. With the earlier odd-II lemma, all endpoint run-position censuses in A6's short odd-order route can be replaced by analytic arguments (including A94's four mixed endpoint orders). The structural, split, line-lift and tiny-group gates still require their own proofs. Independent review of both new replacement lemmas, complete odd-order chain, and external priority remain open. No original-count change.
