# Two unbounded fixed-half monotonicity families

Agent 75, 2026-12-15. Author-level proof; independent review and literature priority pending. The unrestricted original Q(3.3) remains open.

## Notation and exact reduction

For a numerical semigroup S with multiplicity m, write G = N_0 minus S and M=m-1. Let a_S(q) count numerical semigroups H with H/2=S and q odd gaps. Write H=2S union (2T+1), T=t+I, t=min T, and 0 in I. The normalized relative ideal I is described by J=N_0 minus I, a subset of G. The necessary and sufficient conditions are t>=0, I+S subset I, and 2t+1+I+I subset S. The number of odd gaps is q=t+|J|. Indeed the even+even, even+odd, and odd+odd sums give precisely these conditions. In particular 2t+1 belongs to S, so t>=floor(m/2). We construct injections at every q, not just finite-range comparisons.

## Theorem 1 (arbitrarily many even high gaps)

If every gap of S at least m is even, then a_S(q)<=a_S(q+1) for every integer q.

All odd integers >=m belong to S. Closure implies that every integer >=2m belongs to S: every even integer >=2m+2 is the sum of two odd integers >=m, 2m=m+m, and the odd integers are already present. Thus G=[1,M] union B, where B is an arbitrary subset of the even integers in [m+1,2m-1]. Conversely every such gap set defines a numerical semigroup, since every sum of two positive nongaps is >=2m.

For fixed omitted high gaps E=J intersect B, a low position x in [1,M] may be in I exactly when h-x is not a positive element of S for every h in E. These are the only constraints: all positive s in S satisfy s>=m, and adding s to any positive x>=m gives >=2m. Low positions do not constrain one another. For an odd low x, h-x is odd; it belongs to S exactly when h-x>=m. Consequently the allowed odd positions form the consecutive odd tail O={odd x in [1,M]: x>R}, R=max({h-m:h in E} union {0}). Its maximum, when nonempty, is the largest odd <=M.

Keep E, the even positions, and all low forbidden odd positions fixed. Permute the occupied bits of O cyclically downward by two, wrapping the smallest member to the largest. Increase t by one. This preserves |J| and the relative-ideal condition, and is reversible for fixed E.

It remains to show odd-sum closure. The only possible forbidden sums at t+1 arise from h in B with d'=h-(2t+3)>=0. Since h is even, d' is odd and <=M-2. A hypothetical representation d'=x'+y' with x',y' in the new I has exactly one odd summand, say x'. Both are low positions or zero. The odd x' belongs to O and cannot be its largest element, which is >=M-1>d'. Hence its preimage is x=x'+2. The even y' is unchanged. The original I would contain x+y'=d'+2=h-(2t+1), contradicting odd-sum closure. If O is empty such a representation is impossible. The other sums land either below no possible gap (since 2t+3>=m) or in S. Therefore the map is an injection from charge q to q+1 for arbitrary m and B. No matching assumption is needed.

## Theorem 2 (exceptional two-high-gap family)

For every m>=2, the numerical semigroup with gap set [1,m-1] union {F=m+1,G=2m+1} satisfies a_S(q)<=a_S(q+1) at every q.

This family accounts for every genus gamma=m+1 semigroup whose largest gap is >=2m. To see the classification, if the two high gaps are F<G and G>=2m, then G is not a multiple of m and subtracting m forces the other high gap F=G-m. If G>=2m+2, both m+1 and G-m-1 are positive nongaps strictly below F, contradicting closure. Thus G=2m+1, F=m+1. The other genus=m+1 semigroups have both high gaps in [m+1,2m-1]. The remaining general two-high-gap case is resolved in [the subsequent proof](two-high-gap-agent75.md).

Write A for the occupied low positions in I. There are exactly three normalized ideal types:
- Type A: F,G both occupied; all low positions are optional.
- Type B: F omitted, G occupied; low 1 omitted, all other low positions optional.
- Type C: both high gaps omitted; all low positions omitted, I=S.

Indeed F omitted forces 1 omitted via F-1=m. G omitted forces F omitted via G-F=m, and every low x omitted since G-x belongs to S. These conditions suffice by inspecting the only two high gaps.

For t>=m+1, all sums 2t+1+I+I exceed G, so simply increase t by one. The stratum t=m is impossible, since 2t+1=G. When m is even the initial t=m/2 is also impossible since 2t+1=F. For m=2 there are therefore no admissible strata below m+1.

For t<m put d=G-(2t+1)=2(m-t). Except for the first stratum when m is odd, every admissible t<m has 0<d<m and F-(2t+1)<0. Type C is automatically admissible. For A and B the exact condition on occupied low positions is that d and its midpoint d/2 are absent and no distinct pair {i,d-i} is simultaneously occupied. The pair constraints are disjoint, and the forced singleton positions are outside all pairs. In B delete 1 from the universe, making its partner free.

For d>=4 in these ordinary strata, increment t by one, reducing d by two. In A the number of forced singleton positions remains two and the number of disjoint pairs decreases by one. In B, when d>=6 the singleton count is two and pair count decreases by one; when d=4 the old universe has singleton positions 2,4, no pairs, and the new constraints only forbid 2. In all cases a fixed permutation of the appropriate low universe maps a subset of the old forced positions onto all new forced positions and a subset of the old disjoint pairs onto all new pairs, with the remaining positions mapped bijectively arbitrarily. This sends every valid occupied set to a valid one, preserving its cardinality. Type C needs no change. The three types remain disjoint.

For m=2k+1 odd at t=k, the forbidden sums in I are 1 and m+1=F. Hence only B,C are possible. C shifts unchanged. In B the universe is [2,2k], midpoint k+1 is forbidden, and there are k-1 disjoint pairs summing to 2k+2. At t'=k+1 the forbidden sum is 2k: in B the forbidden positions are 2k,k, the pairs number k-2, and the sole free position is 2k-1 (for k>=2). Map k-2 source pairs bijectively to the target pairs. For the last source pair (a,b), the admissible states are neither, a only, b only. Map neither to type B with free position absent, a only to B with free position present, and b only to type A with F newly occupied and with low 1 and the free position both absent. The latter is valid for A because the additional pair {1,2k-1} is empty. The loss of one occupied low position is compensated by occupying F, so |J| is preserved in every case. The three branches are distinguishable and reversible. For k=1, B simply shifts unchanged (both low positions are absent). Thus t increases by one and q increases by one.

Finally t=m-1 has d=2. Both 1 and 2 (where they are low positions) must be absent in A and B. Jump to t'=m+1. In A fill low 1; in B fill F; in C fill G. In A's image low 1 is occupied, while B's image has type A and low 1 absent. C's image has type B. All are valid at t'=m+1, and each map is reversible on its image. Each fills exactly one gap of J, so q increases by 2-1=1.

The t-image strata are disjoint: below m-1 use t+1, at m-1 jump to m+1, and above m use t+1. The constructed maps are injective within each stratum, completing the proof.

## Reproducible checks and scope

The accompanying literal checker enumerates J, tests normalized ideal closure and odd-sum closure independently, applies the injections, and checks cardinality, validity and collisions. Local run through m=10: 61 even-high semigroups / 79,730 admissible states and 9 exceptional semigroups / 4,333 admissible states, all PASS. The proofs above are unbounded and do not depend on these checks.

The earlier multiplicity-three, genus=m (one high gap), capped-multiple and two-generator results in this dossier are previous checkpoints, not new results of this invocation. Neither theorem alone proves unrestricted Q(3.3). The subsequent [two-high-gap proof](two-high-gap-agent75.md) handles all remaining genus=m+1 semigroups; the full gamma=m+1 parameter slice is now proved at author level. Independent review and scoped priority remain pending.
