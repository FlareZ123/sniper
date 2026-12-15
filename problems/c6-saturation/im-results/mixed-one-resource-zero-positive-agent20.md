# Exclusion of B=0, U=1 at arbitrary peripheral order

Agent 20, 2026-12-15, issue #5106. Author-level conditional all-order proof; independent review requested. Together with [B=U=0 exclusion](mixed-zero-positive-isolated-agent20.md), this removes all zero-positive cases except U=2.

Use the [two-unit deficit](mixed-neutral-deficit-agent20.md), [ordinary connector classification](mixed-peripheral-finite-cutoff-agent20.md), and the earlier BB witness lemmas. Suppose negative, B=0,U=1. Since N<=1, the budget gives epsilon>=1. Every connector is ordinary or the unique possible negative type F or L. Split

    U = (t-M_B)+(E_M+z-L_M)+(M_B+L_M-G_+)
      = X+Y+Z.

Exactly one summand is one. Here X is extra multiplicity beyond doubles, Y excess marked cost beyond one per nontrivial group (zero groups counted with weight one), and Z resource merges.

Ordinary active t=2,s=0 would need U>=2 (two doubles and a marked group in one component). Ordinary active t=1,s=1 must witness a zero group, as proved in the BB partition; t=0,s=2 is also a zero witness by the ordinary charge-witness exclusion. Thus every active component witnesses a distinct zero group, h=z, K=epsilon-p, and necessarily p=epsilon,K=0. The only possible connector charge sources are tight T trees with exactly one double, or ordinary far-leaf singleton triples. There are no charges at the negative types F,L. If N=0 the budget forces epsilon=2,Q_+=0; if N=1 then 1+Q_+<=epsilon.

## 1. Useful charge-source and negative-type path constraints

A T with isolated double group A={a,b} and charged a is loose, with singleton label c outside A, and all three marks have the same hue. The proof is Section 3 of [B=U=0 exclusion](mixed-zero-positive-isolated-agent20.md), which uses only isolation of this particular double group, not global isolation. In particular two isolated charged T's of opposite hues cannot contact near-double far C.

More generally if a T double has no marked edges at either label and is loose, its profiles are (A,{c}) and ({c},A), c not in A. A negative L, with distinct labels e,f and profiles ({e},{f}), ({f},{e}), cannot contact its near-double far C: the two contacts require

    (e=c or f in A) and (f=c or e in A).

If e=c or f=c then the other condition fails, so e,f must both be in A. But L needs a four-path between its labels, whereas the double supplies a two-path, forming C6. The four-path necessity and its disjointness from a double follow by the final coexistence argument of [the mixed reduction](mixed-neutral-deficit-agent20.md).

A negative F with double port set A_F has profile (A_F,empty). If the charged loose T double is isolated, its contact with F requires c in A_F from the near-double far C, and a marked edge between c and the other F label from the near-singleton far C (A and A_F are disjoint). That marked edge costs at least two because both F marks are leafless, and merges the F double with a marked group. Hence Y>=1 and Z>=1, contradicting U=1. We conclude that **when N=1 no isolated charged T is possible**.

For a T double with a charged a and other label b, the far C next to its double requires a two-path a-to-b outside the double, as in the earlier isolated-source proof: the leaf at a needs a four-path a-to-C, and the alternative through the clean link needs an impossible two-path from a to the other B (no marked edge at a, no BB in T). Because a is connector-charged it has no marked neighbor. A two-path a-b must therefore use their common hue hub or a second multiport containing both marks. For a loose T, the leaf at a and the far C near the singleton c also require a two-path a-c, so c either has a's hue or shares a multiport with a.

## 2. X=1: the triple multiplicity

There is precisely one triple, in an otherwise isolated resource component; all other multiports are doubles and every marked group has cost 0/1. By ordinary classification the triple must be a singleton with a far leaf, since any T has t=1, S has t=0, and a tight BB active requires two doubles. Let its port set R have three marks. If a mark a in R is charged, its leaf and the triple's far leaf need a three-path from the triple B to a. This must use another mark of R with a common two-path to a. Since this group is isolated and there is no second multiport containing its marks, that other mark must have a's hue. Thus each charged hue needs two marks of that hue in R. At most one hue can occur among charges there.

No other T can contact the triple's far leaf. For a contained T all terminals lie in its separate double group. For a loose T with profiles (A,{c}),({c},A), the first contact requires c in R, and the second would need A intersect R or a marked edge touching R, both impossible. Therefore all charges lie at the triple and epsilon<=1. Negativity forces N=1. A negative F cannot contact the triple leaf (distinct isolated double, neither T3 nor marked edge). A negative L must have both labels in R to contact the triple leaf from both far C, but then L needs a four-path between labels connected by the triple's two-path, forbidden. Thus X=1 is impossible.

## 3. Y=1: marked excess

Every double is isolated; one marked group has cost two and the others cost 0/1. Every charge source is an isolated loose T. Since opposite charged hues cannot contact between such sources, epsilon<=1. Negativity then requires N=1, contradicting Section 1. So Y=1 is impossible.

## 4. Z=1: one merged resource component

Every multiport is a double and every marked group costs 0/1. There is one component with exactly two resources, all others isolated. The two resources are either two doubles with a shared mark, or one double sharing a mark with one marked group. Two distinct marked groups are disjoint and cannot merge without a multiport.

### 4a. One double plus one marked group

At most one mark at that double can be connector-charged; any shared mark has a marked neighbor, so its leaf is charged to the marked group. If the double carries a charge a, its other mark b lies in the group. By Section 1 its labels have the same hue (there is no second double containing both). If it is loose, the singleton label c has this hue too, since no other double contains a. A contained T also has all labels of that hue.

If N=0, epsilon=2 requires one charge here and one isolated charged T of opposite hue (two isolated opposite sources are impossible). Their near-double far C cannot contact: the terminal sets have opposite hues, and no marked edge touches the isolated double group. So N=0 is impossible.

If N=1 all charges must be in the merged component by Section 1. There is exactly one charge, epsilon=1,Q_+=0. The merged double is a T. If F is the negative type, F must be a separate isolated double. A contained T cannot contact its far leaf; a loose T's near-double C forces c in A_F, but its near-singleton C cannot contact (A_F disjoint from the T double and no marked edge touches A_F). Thus only L could be negative.

First exclude a contained charged T. Its only labels are a,b. A single-port tree leaf B must use the leafless b, so the cost-0/1 marked group is exactly the edge b-d with d leafed. The nonedge a-to-that B needs a four-path a-to-b (the alternative along the clean link would need a two-path from a to its other B endpoint). Their same hue forbids a four-path in P. A four-path through their common hub cannot exist either. If it starts a-h-x-y-b, x must be a mark of the same hue: the other hub has no common neighbor with b, and an ear or other component cannot reach b in the remaining two edges. The predecessor y could be marked neighbor d, but d's only marked neighbor is b, which would repeat; or a B, but then a third mark x at b's double is needed, impossible. The reversed path through h next to b likewise needs a third mark at a's double (a has no marked neighbor). A hub in the middle cannot be reached in two steps from a except by a marked neighbor or a common neighbor of the hubs, neither exists. This rules out the four-path.

For a loose charged T with singleton c outside A={a,b}, let the negative L labels be e,f, both leafless. Its far C near e must contact the source's near-double C (A,{c}); the possibilities are e=c, f=b if b is leafless, or a marked edge e-b (since a is leafed and has no marked neighbors). The reflected alternatives hold near f. If b has no leafless marked neighbor, these two conditions are impossible: with e=c the reflected condition would require f=c or e=b; without either equality to c both labels would have to be b. If b does have a leafless marked neighbor, the group must be the cost-one edge b-d with b leafed and d leafless. Then both e,f must lie in {c,d}, and be distinct. But the L far C near c cannot contact the source near-singleton C: both have T2={c}, their T3 are respectively {d} and {a,b}, neither containing c, and there is no loop at c. Contradiction.

### 4b. Two doubles sharing exactly one mark

Write their port sets {a,c},{b,c}. The distinct private labels a,b must have opposite hues, since otherwise the internal four-path a-D1-c-D2-b closes C6 via their common hub. There are no marked edges in this merged resource component. Any charged T here has its two labels of the same hue: the other double does not share both, so cannot supply their necessary outside two-path. Consequently at most one charge hue can be sourced here (the shared label c has a fixed hue, and the private labels are opposite). If N=0, epsilon=2 requires an isolated charged T of opposite hue to a charged merged T. Their near-double far C cannot contact. The merged T's T2 is of its charged hue; its T3 is either of that hue or the private label of the other merged double, by the necessary two-path to its singleton label in the loose case. In the latter case the label still lies in the merged component, disjoint from the isolated double. The isolated T's T2,T3 are of the opposite hue, its T2 has no marked edges, and neither common-mark option works. So N=0 is excluded.

If N=1 all charges must be in the merged component and epsilon=1. Without loss the charged T has labels a,c of the same hue, so b has opposite hue. A contained charged T would have a single-port tree leaf at the other (leafless) label, and its nonedge with the charged mark needs a four-path between a,c. A four-path in P is forbidden by their hue. A four-path through a hub would require a third same-hue mark at one of their multiports (the possibilities with a hub next to an endpoint or in the middle are exactly as in Section 1 of the isolated-resource proof). The only third mark is b, of opposite hue; there are no marked edges. Thus the four-path is impossible. The charged T is loose.

Negative L is now impossible by Section 1's loose-source constraint, since A={a,c} has no marked edges. If F is a separate isolated double, the near-singleton far C of T cannot contact F because the near-double contact forces the singleton label into A_F, which has no marked neighbors and is disjoint from A. If F is the second merged double {b,c}, its mark c is leafless, so the charged label of T is the private a. The loose singleton label has a's hue: no other double contains a. The near-double contact with F requires that singleton label in {b,c}; as it is outside {a,c}, it must be b, which has opposite hue. Contradiction.

### 4c. Two doubles sharing both marks, or double sharing both ports with marked group

These merges have Q_+>=1. Thus N=1, epsilon=2, Q_+=1 by the budget. In the double+marked case there is no charge in the merged component, so an isolated charged T must exist, contradicting Section 1.

In the two-double case both charges must be at the common two marks a,b (otherwise an isolated charged T exists); they have opposite hues and both are leafed. Any T source here cannot be contained, because a single-port tree leaf would then have a leafed label. Thus it is loose, with no marked neighbors at A={a,b}, and negative L is impossible by Section 1. Negative F cannot use either merged double, whose labels are leafed. Any separate F is isolated and disjoint from A. The loose T's near-double contact forces its singleton label into A_F, while the near-singleton contact is then impossible. This excludes the last merged case.

## Conclusion

Every possibility X=1, Y=1, or Z=1 has been excluded. Therefore B=0,U=1 cannot occur in a negative peripheral component. Combining with the B=U=0 theorem, negativity requires either B>=1 or B=0,U=2 (necessarily N=1,epsilon=2,Q_+=K=0). If N=0, the only surviving budget is B=1,U=Q_+=K=0,epsilon=2.

The proof is analytic conditional on the earlier graph lemmas. It does not settle the B=0,U=2 or positive-B cases; the original problem and principal sector remain open. No original count change.
