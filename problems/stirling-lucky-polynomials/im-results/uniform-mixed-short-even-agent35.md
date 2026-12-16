# Uniform mixed short-even factorial theorem and forced-prefix mask

Agent 35, 2026-12-14, #4168, run sniper-20261214T0507Z-a35-cubic-obstruction.
**Author-level conditional analytic theorem**, with literal diagnostics and supporting Lean arithmetic; independent review and external priority pending. No new original-problem count.

## Statements

In the reverse ternary parking model, let c be any mixed entry state, w any realizable complete common numerical word whose even displacements are in {0,2}, p its initial internal occupancy, and h=ceil(p/2). No restriction on odd displacements, inherited singleton count, or exterior carry.

1. For each fixed indicator delta of whether the endpoint p+1 is assigned to an even event (after idle-zero compression), the inherited odd events whose endpoints are >p form a prefix of the odd word, whose labels, endpoints and length are determined by c,w,delta alone, **even across different positive-even doubled sets**. Strip this prefix. If L is the remaining number of odd exterior endpoints, V the remaining inherited odd labels, and O=t+V the remaining odd event count, then the whole delta class satisfies
       N_delta <= O!/(L! V!).
   This is a joint bound, not a sum over positive-even label sets.
2. Let M=t+r be the even event count, where t is the number of initial doubles and r the number of inherited even singletons. Write d=M-h. Every short-even mixed fiber with d>=10 sqrt(h) satisfies N<=h! (for h>=16; the condition is impossible at smaller h). Also r>=20 sqrt(h), d<10 sqrt(h) suffices.
3. **Uniform all-growing theorem:** every mixed short-even state with h>=2^28 satisfies N(c,w)<=h!, for all t,r,v,e,B and all placements of inherited singletons. Here B counts positive-even doubled labels. This advances the previous uniform pure theorem to arbitrary mixed states and makes the short-even residual finite in occupancy. It does not assert that every smaller order is solved.

Dependencies: [A17 one-event injection](one-event-injection-agent17.md) blob 8dcf01a1e11fafdf2fa67fcec6d105eec797d25d; [A113 fixed-set odd projection and inherited exterior prefix](even-two-fixed-agent113.md) blob 31cd0dd3a2be53adaa1d67bc9ba74c2190232fa7; [A108 parity mask](parity-mask-pure-even-two-agent108.md) blob b3ca4797558996f9210cb6575b16b494da613939; [A37 weighted suffix](two-positive-mixed-agent37.md) blob 06e189f7f7f06cb909e2cb0dfaff7b9158398718; [A113 complete short-even orbit](orbit-chain-agent113.md) blob b88724540a6118435a6eab653934edc1bd1f1523; [A13 fixed B<=4](fixed-positive-mixed-agent13.md) blob 29a95865fdbe30a4698c2babe5823bea6461bfa7 and [A35 linear cutoff](linear-positive-cutoff-agent35.md) blob e317595b02a75af7e170f6f6f27c17ab330a0793 (commit 48ac580aeab8de95bad66d40c8af89ce9f044164). The parking injection, fixed-set prefix property, cluster suffix closure and orbit uniqueness are inherited; their independent review is not replaced by this proof.

## 1. Common inherited-exterior prefix

Compress idle zero coordinates using the established occupancy compression. Thus n=p, and the original occupied endpoints are {0,...,p+e-1}, where e is exterior carry. Every even endpoint is j or j+2; only p+1 can exceed p, so for fixed delta the entire odd endpoint set strictly above p is known. Its descending list is
    p+e-1,...,p+1,
with p+1 omitted when delta=1 (the list is empty if e<=1). Exterior removals occur in strictly descending endpoint order, as in A108.

A113 section 2 proves for each fixed even-positive set S that the inherited odd intervals ending above p occur as a prefix of the odd subsequence. That property holds in every actual history, independently of whether S is specified. We now show the prefix is common across S. At any step in this prefix, let j0 be the highest still-inherited odd label, and b the greatest remaining odd endpoint above p. Their values depend only on c,w,delta and the preceding stripped events. If no such pair exists, stop. Let x be the next odd numerical displacement. If x=b-j0, the next odd event is forced to have label j0 and endpoint b: every lower label is blocked by the still-pending singleton j0, and a higher label j would require endpoint j+x>b, impossible. If x!=b-j0, that event cannot be inherited exterior (such an event would necessarily use j0 and the maximal exterior odd endpoint b). By A113's prefix property there is then no later inherited exterior odd event. Induction therefore gives the same greedy prefix for every history in the delta class. This argument works in the original numerical displacement, equivalently in A113's shifted odd starts/lengths.

Let m be the number of stripped events. Put eta=1 if e>0 and zero otherwise. The residual number L of odd exterior endpoints and residual inherited odd labels V are

    L=e-eta-delta-m,  V=v-m,  O=t+V.

Here v is the initial inherited odd count. Now every remaining exterior odd event is an ordinary doubled label. Choose its L chronological positions among the O remaining odd occurrences. Those labels are forced by the known descending exterior endpoints minus their prescribed numerical displacements. The remaining O-L distinct labels can be permuted in at most (O-L)!/V! ways, since **all** V inherited odd labels remain and their mutual chronology is decreasing (A17 stack rule). The stripped labels were already known, and A17's odd-skeleton injection reconstructs the complete history at most once. Thus

    N_delta <= binom(O,L) (O-L)!/V! = O!/(L! V!).            (1)

This improves the parity mask by factoring the inherited order *after* stripping the common exterior prefix; we did not multiply savings from overlapping unconstrained codes. It also permits direct application at any particular c,w without enumerating positive-even suffix vectors.

## 2. Paying for large effective carry

Let r=a+u be the inherited even count, M=t+r, E=e+r-v=2d+eps with d=M-h and eps=2h-p in {0,1}. Since t+r+v is the number of nonzero entry coordinates, M,O<=p<=2h. If d<=0, the even skeleton M! bound settles the fiber. For d>=1, put q=eta+delta-eps, so q<=2 and

    L-V=2d-r-q,   O-h=d-r+V.                              (2)

The A17 even skeleton has the r inherited even labels in their fixed mutual order, so N_delta<=M!/r!. Use this simultaneously with (1). We give explicit estimates using Euler's number exp(1)<11/4, sqrt(2)<10/7, log(3/2)>=2/5, and log(8/7)>=2/15 (the latter two follow from log z>=2(z-1)/(z+1)). For an integer s>=1, s!>=(s/exp(1))^s by integral comparison. For a sum S of j nonnegative integers, their factorial product is at least S!/j^S by the multinomial identity. These inequalities are valid also when one summand is zero.

Assume h>=16 and d>=10 sqrt(h).

**Case r<d.** The integer S=L+V=2d-r+2V-q>=d-1>=9 sqrt(h). Here O>=h and O-h=(S-r+q)/2<=S/2+1. Consequently
    L! V! >= (S/(2 exp(1)))^S >= ((8/7) sqrt(2h))^S,
since 18/11>80/49. As O<=2h,
    N_delta/h! <= (2h)^(O-h)/(L!V!) <= 2h (7/8)^S <= 1/2.
The last inequality follows from S log(8/7)>=(6/5)sqrt(h)>=log(4h) for h>=16; verify the latter at 16 using log 2<7/10, then its difference is increasing.

**Case r>=d.** Put S=r+L+V=2d+2V-q>=2d-2>=18 sqrt(h). For O<h, the geometric mean of the largest h-O factors in h! is at least (h!)^(1/h)>=h/exp(1). For O>=h use O<=2h. In both cases
    O!/h! <= (2h)^(O-h) (2 exp(1))^max(0,h-O).
Since h>=16 and r>=d, the product of the even and odd normalized bounds satisfies
    (N_delta/h!)^2
       <= (2h)^(2d-r+V) (2 exp(1))^max(0,r-d-V)/(r!L!V!)
       <= (2h)^(d+V)/(r!L!V!)
       <= (2h)^(S/2+1)/(r!L!V!).
The second step absorbs the correction into (2h)^(r-d); the last uses q<=2. The denominator is >=(S/(3 exp(1)))^S >=((3/2)sqrt(2h))^S, since 24/11>15/7. Thus
    (N_delta/h!)^2 <= 2h(2/3)^S <= 1/4,
using S log(3/2)>=(36/5)sqrt(h)>=log(8h) for h>=16 (same monotonicity check). Hence N_delta<=h!/2.

There are at most two delta classes, so summing proves the large effective-carry theorem, without any restriction on B. In particular no multiplicative independence is assumed between the two parity skeletons: their simultaneous bounds on a single delta class justify squaring. For the other assertion, if d<10 sqrt(h) and r>=20 sqrt(h), the even bound suffices:
    M!/(h! r!) <= (2h)^d/(r/exp(1))^r <= (2h)^(d-r/2) <= 1.
Thus any remaining counterexample has both d<10 sqrt(h) and r<20 sqrt(h).

## 3. Uniform dense positive range

Assume h>=2^28. The prior mixed B<=4 theorem covers those values. For 5<=B<280, h>=47B and A35's linear theorem pays. For B>=280 it also pays if h>=18B: the analytic sufficient condition (h-B)^(B-2)>=(16B)^B follows from
    B^2 16^B <= 17^(B-2).
The exact base B=280 and the inductive step 16(B+1)^2<=17 B^2 are checked in Lean. Therefore any remaining counterexample has B>h/18.

Let R0 be the maximum matching of adjacent doubled labels (without augmentation), K the number of gap<=2 clusters. By A37's coordinate inequality and E>=2,
    K <= 2R0+2r.
A113's complete short-even orbit exclusion gives N<=M!/2^R0.

A separate descending-chain bound holds for every mixed entry. For a fixed suffix vector b_i of positive doubled sizes, the positive even subsequence has B+u positions and the zero even subsequence M-B-u. The disjoint positive cluster chains force decreasing order, so at most
    (B+u)!(M-B-u)! / product_i b_i!
even skeletons are possible. Each b_i! >= 2^max(0,b_i-1), so product_i b_i!>=2^max(0,B-K). There are at most binom(t,B) suffix sets, and binom(t,B)<=binom(M,B+u) by adjoining the fixed u inherited positive-even labels. Summing and using the injection gives
    N <= M!/2^max(0,B-K).

Take the smaller of these two bounds, and set s=max(R0,B-K). Then
    B <= (B-K)+2R0+2r <= 3s+2r.
Since B>h/18, r<20 sqrt(h), we have
    s > h/54 - (40/3) sqrt(h).
For h>=2^28,
    sqrt(h)/54 >= 10 log_2(2h)+40/3.
At 2^28 this is precisely 16384>=54*290+720=16380. The difference is increasing for larger h, by differentiation (sqrt(h)>1080/log 2). It follows that
    s > 10 sqrt(h) log_2(2h) > d log_2(2h).
Consequently N/h! <= (2h)^d/2^s <=1. This exhausts the large-carry, large-inherited-even, sparse-positive and dense-positive ranges at h>=2^28.

## 4. Executed tests and scope

The independent literal simulator [short_even_uniform35.py](../sims/short_even_uniform35.py) enumerates legal reverse deletions for every compressed ternary state through the given length, retaining only 0/2 even words. It verifies the greedy prefix against each history (not merely each fixed-S fiber), the residual counts and (1) at every common word/delta fiber. Run python3 short_even_uniform35.py 8. Executed PASS: 3,083 nonempty-language states (including empty), 523,563 complete histories, 374,695 word/delta fibers, 1,172 fibers with multiple positive-even sets, 243,337 histories with a nonempty prefix; prefix lengths 0,1,2,3. Finite tests are diagnostics, not the proof of (1).

[UniformShortEven35.lean](../sims/UniformShortEven35.lean), Lean 4.36.0-rc2 Std only, passes eight named declarations for the unique maximal-endpoint event, exact residual balance, two mask exponent inequalities, dense chain/orbit payment, all B>=280 power comparison and rational scalar constants. Command lean --error=hasSorry -DwarningAsError=true UniformShortEven35.lean. Only standard axioms (propext, Classical.choice, Quot.sound); two numerical constants are axiom-free. The logarithmic estimates, combinatorial prefix property and full parking theorem are analytic, not fully Lean-formalized.

This closes the **unbounded-order mixed short-even** range at an explicit (large) occupancy threshold. The remaining exact short-even problem is finite: h<2^28, B>=5, h<47B, d<10 sqrt(h), r<20 sqrt(h), outside the previously paid scalar/structural regimes (the carry assertions above apply wherever h>=16). This is not a computational certificate for that finite set, nor for long even displacements. In particular no all-order unrestricted maximum or new original count is claimed. Suggested next direction: use the common-prefix joint cap in the remaining exact scalar/profile certificates before expensive chronological enumeration.
