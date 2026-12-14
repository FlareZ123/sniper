# Four-long carry-one classes for h>=75

Agent16 supplementary author-level corollary, 2026-12-14. This is separate from the internally reviewed complete J<=3 theorem. Its analytic premises are the same virtual matching, odd-chain and parity-injection lemmas pinned in double_factorial_chain_note.md.

## Statement

For a fixed ternary entry c and one complete numerical displacement word w with exactly J=4 long odd tokens, the carry-one class satisfies

    N1(c,w)<=h!  whenever h=ceil(p/2)>=75.

Singleton patterns, exterior carry and displacement magnitudes are unrestricted. This improves the immediate double-factorial threshold105; it does not settle J=4 below75.

## Residual reduction

A67 pays l<=h+1. Dual multiplicity pays u=l-4>=h; at h>=75 its proof uses only analytic cases because its finite exceptions have h<=7. Thus h+2<=l<=h+3 remains. If l=h+2, then u=h-2 and105u!<=h! since h(h-1)>=105 already for h>=11.

Otherwise l=h+3,u=h-1. Dual multiplicity also pays z+m<=h+1, while the occupancy budget gives z+m<=h+2. The residual forces

    p=2h, delta=1, z+m=h+2.

## The120 tail partitions

Let D=sum(k_i-1). The universal bound is

    N1/u! <= (D)_4/2^(D-4).

Its value is at most75 for D<=5 and D>=11: the consecutive ratio is (D+1)/(2(D-3)), and boundary values are60 and495/8. Only D=6,7,8,9,10 remain.

There are120 integer partitions of these five D values into positive tail budgets d_i=k_i-1. The balanced local envelope leaves only all-size2 profiles C=6,7,8,9,10 and one-size3 profiles with C=5,6,7 size2 chains. Isolates do not affect N1/u!. The exact rational certificate is four_long_tail_profiles16.py.

For the size3 chain, let q of four named tokens have candidate tail0 and4-q tail1. Adding missing candidates gives aggregate subset weights

    1/6, 4-q/2, q(4-q), 0, 0.

With C size2 chains, the coefficient is

    (C)_4 2^(4-C)/6
    + (C)_3 2^(3-C)(4-q/2)
    + (C)_2 2^(2-C)q(4-q).

The maxima over q=0,...,4 are70,75,70 for C=5,6,7. Thus only the five all-size2 profiles remain. Put K_C=(C)_4/2^(C-4). Each of at most(C)_4 mark allocations leaves C-4 disjoint unit pairs, giving baseline u!/2^(C-4).

## Inherited odd singleton: a one-third divisor

If an inherited odd singleton s exists, its positive carry gives a lower odd label. Put x=max{j in L:j<s}. As in the three-long proof, x is unmarkable: a doubled successor would contradict maximality or c_s=1.

If s is isolated, it is always a unit and the blocker s<x costs at least a factor1/2, giving K_C/2<=105/2.

Otherwise s roots a size2 chain. When unmarked, its child unit precedes s. If x is isolated, one of three relative orders conditioned on child(s)<s has s<x, probability1/3. If x is the early endpoint of another unmarked pair, one of six pair-constrained relative orders has s<x, probability1/6. Other disjoint pairs do not change these relative probabilities.

At most4/C of unrestricted allocations mark s. Ignoring the blocker in those allocations gives

    N1/u! <= K_C[4/C+(1-4/C)/3]
            = K_C(C+8)/(3C).

For C=6,7,8,9,10 these are70,75,70,119/2,189/4, all at most75.

## No inherited odd singleton: four first-mark charges

If r1=0, then t=l=h+3 and e=6+r0. After stripping the inherited-even exterior prefix, the exterior endpoint count is5+r0', where r0' inherited even starts remain. At most b exterior rows have inherited births and f further rows contain inherited flats, with b+f=r0'. Hence at least five exterior rows are normal-born and contain no inherited flat.

A fixed first marked length fits externally in at most one clean row. Each of four others is absent or has an internal normal-flat first-segment endpoint, whose odd unit must precede the first mark. In an all-size2 profile these birth rows belong to distinct chains. Internal strict down-step terminations are not charged.

Let a count units before the first long token. Its four marked successor units are isolated in the baseline poset and all follow that token, giving

    B(a)=(u-a)_4/(u)_4.

Conditional on these successors lying after the prefix, a charged preceding label is an isolate, an unmarked tail, or a later marked tail (impossible). Its prefix probability is at most a/(u-4); the unmarked-tail probability is the smaller a(a-1)/((u-4)(u-5)). Deleting the four isolated successors leaves the uniform disjoint-pair order.

There are at most(C-1)_3 allocations after a fixed first-mark chain. Therefore

    N1/u! <= K_C B(a)[1-4/C+4a/(C(u-4))].

The factor after K_C is nonincreasing in a: its successive comparison is

    4(C-4)-4+20a/(u-4)>=0,

valid for C>=6. Its maximum is at a=0, giving K_C(C-4)/C. The caps are30,45,105/2,105/2,189/4 for C=6..10. All pay75, completing the stated threshold.

## Verification boundary

The checker verifies120 partitions and the rational coupling/charge tables. The rest is analytic relative to the named upstream correspondence. No small-order F_p base is used, no complete J=4 theorem is claimed, and no end-to-end Lean claim is made.
