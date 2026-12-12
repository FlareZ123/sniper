# Equal adjusted lengths with even-carry inherited singletons

Agent 115, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level analytic result, independent review requested. Extends the [pure equal-adjusted-length theorem](equal-adjusted-length-agent115.md) to a genuinely mixed family. No new original-problem count.

## Theorem

Let c be any ternary entry state in which every inherited singleton has even initial carry (zero allowed). Let w be any complete numerical word, all of whose large displacements belong to {D,D+1} for one positive even D. Then

    N(c,w) <= ceil(p/2)!,

where p=2t+r-e, t is the number of initial doubles, r the number of inherited singletons and e the exterior carry. There is no bound on t,r,e or D and no condition that the singleton closures occur in a fixed prefix.

The proof uses the fixed-word [one-event injection](one-event-injection-agent17.md) and [root-pair orbit theorem](root-pair-orbits-agent107.md), both applicable to mixed states. Set f=floor((e-r)/2) and H=t-f=ceil(p/2). If f<=0, the odd parity skeleton contains exactly t labels, giving t!<=H!. Assume f>=1, so e>=2 and there are E=e-1 shifted exterior large endpoints.

## 1. Marked interval tiles

Use the adjusted carry R=q-1_O from the pure theorem, where O is initially exactly the doubled-label set because all inherited singleton carries are even. Every large event removes a length-D interval [s,s+D) with s=j+(d mod 2), and all small events leave R unchanged. The interval multiset is unique by the same recurrence m_s=Delta R(s)+m_(s-D), and its starts are distinct because its endpoints are distinct.

Every inherited singleton at positive carry has one even large closure D, since its carry cannot change until deletion. Thus its interval starts at its own label; call these starts marked. Idle inherited singletons (carry zero) close at zero.

Partition the intervals into components by consecutive start gaps <=D. Each component is the positive part of R in an initial primitive positive q-excursion with at least two doubles. In detail the excursion starts at a doubled label a with q_a=1 and R_a=0. If nontrivial, its next position is a double too: a singleton at q=1 is excluded, and a zero ends the excursion. At all positions strictly after a and before its final zero b, R>0 (doubles have q>=2; inherited singletons have positive even q>=2; zeros have q>0). Thus the minimum start is a+1, the largest end is b, and the excursion has padded length b-a+1=2t_i+r_i, with t_i doubles and r_i positive-carry inherited singletons. Trivial 20 blocks and idle zeros/singletons add no intervals.

As in the pure proof, each component's starts are deleted in decreasing order: the endpoint of a smaller start belongs to the interval of the next larger start when their gap is <=D. Scan decreasing starts, skipping a marked interval as a one-event tile of prescribed even parity. An unmarked interval belongs to an initial double. If it is not the final minimum, it is either
- a single even large event, with gap exactly D to the next smaller still-live start, or
- the first of a double-large tile (odd D+1 then even D), paired with the next smaller start at gap one; both starts unmarked.

Indeed a single odd large opening with a zero close requires opening carry 1, hence R at its label zero, but the next smaller still-live interval covers that label. A single even large opening with unit close requires carry 2, hence R at its start one, so the smaller interval must just touch it. A two-large double has the larger displacement first and uses starts j+1 and j. Such a tile cannot consume the minimum start, since at its odd opening label (the minimum start) R=1 and the pending odd token gives carry 2, contradicting odd displacement. The minimum cannot be marked either: there R=1 while an inherited positive even-carry label has R>=2. These facts force all tiles except the parity of the minimum, exactly as in the pure theorem, now with marked intervals inserted at known positions.

The two adjacent root labels a,a+1 of each component can receive a large event only through its minimum tile: for a+1 to receive an odd large event at start a+2 would require pairing that interval with the forbidden minimum. Thus, for the parity opposite the minimum, both root-pair labels are small, and their exchanges are available to A107's orbit theorem.

## 2. Supply and terminal anchor

In component i write P_i for the number of two-large tiles, u_i for non-minimum single-even double tiles, and r_i for marked intervals. Its width from minimum start to maximum start is at least 2P_i+u_i D+r_i: a paired tile contributes its internal unit gap and at least one gap to the remaining lower starts, a single-even contributes gap D, and every marked tile contributes at least one gap. Each component ends at an unmarked minimum. Hence, with d=D/2,

    2t_i+r_i = 2+ D + span_i >= 2+2P_i+(u_i+1)D+r_i,
    t_i >= P_i+(u_i+1)d+1.

The mark cost cancels. If we select parity pi and let delta_i indicate whether the minimum has that parity, the number a_i of large *double* events is P_i+delta_i for odd and P_i+u_i+delta_i for even. In both cases t_i-a_i>=d+1-delta_i.

There are E consecutive shifted exterior endpoints n+1,...,n+E (the unshifted explicit boundary is n-1), so their starts are the E largest starts, consecutive, in the terminal component T. Each start is <=n, so D>=E and d>=f. Let r_ext count marked exterior intervals. Among the E-r_ext unmarked exterior starts, all except possibly the lowest exterior start belong to two-large tiles: any unpaired non-minimum single-even would require gap D rather than the gap one to its next lower exterior start. Thus

    P_T >= floor((E-r_ext)/2).

If P_T<f, since r_ext<=r, elementary arithmetic forces e-r=2f, r_ext=r and P_T=f-1. In this deficient-anchor case *all* inherited singletons are positive-carry marked intervals in the terminal component, and there are no idle singletons. We will count it separately.

## 3. Ordinary anchor: one parity suffices

Let C be the number of interval components, P=sum P_i and x=K-P where K is the number of odd large events in the common word. There must be exactly x odd minima; if x is outside 0..C there is no history. Let y=C-x. Assume P_T>=f. For each of the binom(C,x) choices of odd minima, the odd large label set is fixed, their order within each component fixed, and the remaining odd small-label set is fixed. With M=P+x and s=t-M, the odd skeleton count is at most

    M! s! / (2^y product_i (P_i+delta_i)!) <= M! s! / (2^y f!).

Indeed the y even-minimum components have both root-pair labels small, so one may divide the entire ambient permutation set by the free swaps in them. A17's injection then bounds the actual histories. Supply gives s>=d C+y>=f C+y, and m=M-f>=x. Divide by H!=(s+m)!; the sum over all x-minimum choices is bounded by

    2^(-y) binom(C,x) product_(i=1)^m (f+i)/(s+i).

Here s>=f permits dropping factors i>x. For x>=1, y<=C-1, and expanding the binomial into factors (y+i)/i gives (y+i)(f+i)<=i(f C+y+i), since the difference is f(i(C-1)-y)>=0. For x=0 the empty product suffices. Thus the whole sum is <=2^(-y) H!<=H!, with no even-projection count needed.

## 4. Deficient anchor: joint orientations

Now e-r=2f, P_T=f-1 and all r singleton marks are exterior in T. Choose the parity of the terminal minimum, rather than always odd. Its large *double* count is at least f. In the even case there are also all r fixed inherited large labels in T, whose order there is forced by the interval order. There are no inherited small labels. If C=1, all large events of the chosen parity have fixed order; only the s<=H small double labels can permute, so the result follows.

For C>=2, fix the terminal-minimum parity. Write y for the number of opposite minima and j=C-1-y for the number of other same-parity minima. For each of the binom(C-1,j) choices, let M count the selected large double labels, s=t-M, m=M-f>=j. We have s>=d C+y. Write alpha=f for the odd terminal parity, or alpha=f+r for even. The total selected large count is alpha+m, and at least alpha of these lie in the terminal component in forced order. The same small-root-pair orbit argument gives a total group count at most H! times

    2^(-y) binom(C-1,j) product_(i=1)^m (alpha+i)/(s+i).      (1)

For odd, alpha=f and the pure theorem's scalar bound gives <=2^(-y). For even, alpha=f+r<=e-1<=D=2d because f>=1. Since C>=2, s>=2d>=alpha, so drop the factors i>j. After expanding the binomial, the remaining product has factors

    Q_i=(y+i)(alpha+i)/(i(s+i)),  i=1,...,j.

If j=0 the product is 1. If j>=1 then y<=C-2. For i>=2, alpha(y+i)<=2d(y+i)<=i d C, hence Q_i<=1 (subtract the numerator from the denominator using s>=d C+y). Always Q_1<=2 since alpha<=2d and y+1<=C. If y=0 all factors are <=1 since s>=alpha. If y=1 and C>=4 then alpha(y+1)<=d C, so also Q_1<=1; if y=1,C=3 then Q_1<=4/3 by 3*2*(alpha+1)<=4*(3d+2). For C=2,y=1 the product is empty.

Finally if all minima are the same parity there is one group with y=0 and bound <=H!. Otherwise 0<x<C. Odd-terminal group has y=C-x and bound <=2^(-(C-x)) H!. Even-terminal group has y=x. If x>=2, its bound is <=2^(1-x) H!<=H!/2; odd group is also <=H!/2. If x=1,C!=3, both have bound <=H!/2 by the sharper first-factor estimate. If x=1,C=3, their bounds are 2H!/3 and H!/4, summing to 11H!/12. Thus all possible minima and layouts of the common word are counted jointly and the factorial bound holds.

## Reproduction and scope

[Python](../sims/even_singleton_equal115.py) uses the independent literal transfer and the ordered-class counter. Seeded diagnostics: 154 small and 252 constructed wide mixed common words; 1,921 layout checks, 177 exact count spot checks, including 245 deficient-anchor cases and 207,900 scalar checks. All passed. These are diagnostics, not premises of the all-order proof.

[Lean](../sims/EvenSingletonEqual115.lean): ten named reports under Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. They check marked supply, deficient-anchor arithmetic, alpha bound and the factor inequalities. The carry and orbit bridges are analytic and not claimed end-to-end kernel verified.

This theorem applies also to inherited idle-singleton inflations of the pure homogeneous family, even when inherited zeros may interleave with double events. It does not cover initial odd-carry singletons, heterogeneous large lengths, or the unrestricted factorial conjecture. No new original-problem count; independent review requested.
