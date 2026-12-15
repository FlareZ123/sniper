# Incidence-sensitive cutoff for unanchored C6-saturation (A146)

**2026-12-15; author-level conditional structural theorem; independent graph-level review pending.** This strengthens the finite minimum-counterexample and marked-block bounds, not the original exact function. It uses the previously established geometric reductions, does not repeat the finite rank census, and does not assume the adjacent-ear theorem to derive the new cutoff.

## Results

Write D=3e-4n+3=3c-n for connected graphs, c the cycle rank. Under the minimum-rank reduction of [A8](kernel-rank7-irreducible-agent8.md) (blob 041eb5fd22bec3ed6a2068f46b9fdefaa8c68358) and [A121](kernel-fan-deletion-agent121.md) (9a534313be3a9cb7969559b4d20955cacef14d75), if a C6-saturated graph of rank c>=5 and D<=1 exists, a minimum-rank such graph satisfies

    n <= 863050513442,
    c <= 287683504481.

This improves [A41's cutoff](improved-finite-cutoff-agent41.md) (142b5cdf9bbe51a03c2d376ba7963d2cf0eb91a1), n<=682585545176147543, by a factor exceeding 790898. The new proof uses a simultaneous pair of discharges: one pays high vertices from their actual high incidences, the other counts all low vertices. In addition, a coloring on the exceptional leaf supports themselves, rather than first grouping them by hub, removes an entire factor of T from the exceptional bound.

The same improvement works in the marked-block setting of [A85](sharp-template-reduction-agent85.md) (6eb959057bc10a7802bb1f8096dc14a4a1b7fb6f), hence gives the exact conditional template recurrence and, with [A20's principal](principal-anchor-reserve-agent20.md) and [peripheral](peripheral-complete-exclusion-agent20.md) results, the eventual formula at

    n > 699933972714547

instead of n>553576877138119670473. This is still not an enumeration-sized cutoff. The possible finite unanchored counterexamples remain open.

## 1. Setting and two sharper exceptional counts

Use the notation and geometric inputs of [A121's discharge](finite-cutoff-agent121.md) (b110801312dbaea98e52ca35cf8cbc668bad4964) and A41's refinement. A cyclic marked-block graph Q has one 2-connected core and leaves directly attached, at most one per support. Its kernel is loopless, with b branches of core degree at least three, and maximal chains of lengths L=1,...,6. The cyclic core which is itself a cycle and the cases K1,K2 are separately bounded by the earlier reductions. Branch leaf supports have only incident length-one chains; internal supports are on length-two chains only. For the general A85 marked-block problem assume D<=J, t marked core vertices, and no parallel pure four-ear pair whose interiors both avoid the marks. There are at most 73+t long chains (L>=4), whose total weight 4-L is at least -2, and the sum of long-chain lengths' excesses over three is at most 78+t. For a minimum-rank counterexample take J=1,t=0.

For integer T>40, let H be the branches of core degree >=T, h=|H|. All vertices of G-H have full degree <=T. Let F be the vertices of distance >=3 from H, f=|F|. If H is empty use F=V. Any distinct nonadjacent pair in a saturated graph has a simple path of length exactly five; for a pair in F it avoids H because reaching H and leaving it would require at least six edges. Fixing one member of F, every other member is either adjacent or the endpoint of a nonbacktracking length-five walk in G-H. Thus

    f <= F_T = 1+T+T(T-1)^4.

If H is empty this directly bounds n as well. Unlike the old radius-five bound, intermediate walk lengths need not be counted.

Let Z consist of low core leaf supports with exactly one high neighbor, and no low neighbor adjacent to H (the same Z as A121/A41). Two distinct supports s,z in Z have a simple length-three path between them: remove the two end leaf edges from the length-five saturation witness between their leaves. If this path meets H, then both internal vertices must be high, since exactly one high vertex would give one of the supports a low neighbor adjacent to H. Thus their unique high neighbors are distinct and adjacent. It follows that for each s, every other z whose hub is equal or nonadjacent to s's hub is the endpoint of a simple length-three path from s in G-H. The first step has at most T-1 choices since s has a high neighbor; each later step has at most T-1 choices by nonbacktracking. There are at most (T-1)^3 such z.

Form the auxiliary graph on *individual supports*, joining two iff their hubs are distinct and adjacent. The complement has maximum degree <=(T-1)^3, hence admits a greedy proper coloring with M_T=1+(T-1)^3 colors. A color class is a clique in the auxiliary graph and projects injectively onto a clique in the original C6-free graph, so has size <=5. Consequently

    |Z| <= 5 M_T.

This uses no estimate for a single same-hub class and no product of two independently bounded quantities.

The exceptional low branches are those in F, endpoints of chains with a far core interior, low endpoints of long chains, and the extra exclusions from Z in A121/A41. Far branch vertices and far core interiors are disjoint, and the former mark themselves, the latter at most two branches each, so their union marks at most 2f branches. Long chains mark at most 2(73+t). Each additional Z support marks at most one branch: either itself (a branch support), or the B endpoint of a supported H-B length-two chain. Hence the number k of exceptional low branches satisfies

    k <= K_T+2t,    K_T=2 F_T+146+5 M_T.

Good low branches are the other branches. As in A121, they have only short incident chains. A and B denote low branches of distance one and two from H, respectively. Any low-low length-three chain incident to a good branch has both endpoints A; any low-low length-two chain incident to a good branch has at least one endpoint A. Good B has no supported H-B length-two chain with near midpoint leaf. A good A branch supporting a leaf and having exactly one high neighbor has a direct low-A neighbor. These statements follow from the same exclusions as in A121 (the actual exceptional set has not been reduced, only its cardinality estimate).

## 2. First discharge: high incidence payment

The exact starting identity is

    D=3+sum_chains (4-L)-4b-ell,

where ell is the number of attached leaves. For each short chain use weight w=4-L minus one for a midpoint leaf not in F; this is at least one. Allocate all w of a high-low chain to the low endpoint, half w of a low-low chain to each endpoint, and leave the high-high weights for later. Low-low length-two chains cannot carry a near midpoint leaf, since their midpoint is at distance >=2 from H. A low branch starts with -4, minus one if it supports a leaf not in F. A high branch costs at most five; long chains have total weight >=-2; far leaves cost at most f.

The following transfers are a modification of A41's local transfers:

* Give 1/2 to every good B lacking a high length-two chain from one direct low-A neighbor (one exists by distance two).
* Give another 1/4 to every good B having a low-A neighbor along a length-one or length-two chain, from one such neighbor.
* A0 denotes a degree-three nonleaf A having one direct high edge and two low-A length-three chains. Give 1/8 to each good A0 from one non-A0 length-three neighbor. Existence is the A121 A0 lemma: if both neighbors were A0, saturation of the two near chain interiors would force either an edge between those neighbors (impossible) or a two-path from the center to one of them via their common high hub, contradicting the required outside four-path for that length-three chain.

Donors may be exceptional. The maximum payment along each direct low-low chain is 3/4, along each low-low length-two chain is 1/4, and along each low-low length-three chain is 1/8. These are all below the corresponding endpoint allocations (3/2,1,1/2); only A-to-B and non-A0-to-A0 transfers occur, and their chain types are disjoint. In particular every outgoing payment is covered by the weight of the very edge along which it is made. Therefore an exceptional low branch v, regardless of its incident long chains, retains charge

    q(v) >= -5+s(v),

where s(v) counts its incident short chains with a high endpoint. The original degree-dependent exceptional penalty is unnecessary.

We prove that every good low branch except a neutral Y retains q(v)>=max(1,s(v))/8. Let d be its core degree, s=s(v).

**Good B.** All allocated weights are >=1; a high length-two chain contributes 2, a direct low neighbor contributes 3/2. If there is a high length-two chain, raw charge is >=d-3. If there is also a low-A neighbor along a direct or two-chain, the extra 1/4 suffices even at d=3, since then s<=2. At d>=4 the raw bound alone pays max(1,s)/8. At d=3 with no such A neighbor, two high length-two chains give at least one unit, and any direct low neighbor gives at least 1/2. The only remaining equality case has exactly one high length-two and two high length-three chains: the neutral Y of A121/A85. If there is no high length-two chain, raw charge is >=d-7/2, and the obligatory direct A neighbor supplies both transfers, totaling 3/4. The resulting d-11/4 pays max(1,s)/8 (s<=d-1). B makes no outgoing payments.

**Good nonleaf A.** Choose one direct high edge (weight 3); every other incident short chain gives at least 1/2, and each extra high incidence adds at least 1/2 beyond that baseline. A-to-B payments leave at least 1/4 slack beyond baseline on the paying chain: a direct chain has slack 1 before payment, and a two-chain has slack 1/2. In fact every direct or two-chain low incidence has at least 1/4 remaining slack, whether paid or unpaid. The first-pass lower bound is (d-3)/2+(s-1)/2. At most d-s low-low incidences pay 1/8 in the A0 pass, leaving (3d+5s-16)/8. If d>=4 or s>=2 this is >=s/8>=1/8. For d=3,s=1 the A0 case receives 1/8 and makes no payment. A non-A0 has at least one direct or two-chain low incidence (otherwise both low incidences would be length-three to A), giving slack >=1/4; it pays at most one A0 neighbor, so retains >=1/8.

**Good leafed A.** All incident chains are direct. Raw charge is >=3d/2+3s/2-5, and there is no A0 payment. At most 3/4 per low incidence can be paid in the first pass, leaving >=3d/4+9s/4-5. This is >=s/8>=1/8 whenever d>=4 or s>=2. For d=3,s=1 the low-A neighbor supplied by the exceptional-set definition cannot receive an A-to-B payment. Only one other incidence can pay, leaving at least 1-3/4=1/4.

A neutral Y uses three distinct high hubs, as in the original neutral-component lemma. A85's private-port argument bounds the number of these Y by one: each of the three ports has a private depth-two vertex at distances >=3 from the other ports; two different Y components would require disjoint completely joined port triples, giving K3,3 and a six-cycle. The bound applies to the unchanged Y definition in this discharge.

Let Llong count long chains. The sum of high core degrees is >=Th, and at most 2Llong incidences belong to long chains. Each other high incidence contributes >=1/8 from a low endpoint's retained charge or the undistributed high-high chain weight (w>=1 for two incidences). Only the unique neutral Y can lose three such incidences. Exceptions contribute their -5 baseline as well, and each high branch costs at most five. Consequently

    D >= 1-f-5h-5k + (Th-2 Llong-3)/8.

Since D<=J and Llong<=73+t,

    (T-40) h <= 8(J-1+f+5k)+2(73+t)+3.          (I)

This is the new high-degree bound; it does not use m<=4b+... to finance h.

## 3. Second discharge: count the branches

Independently run A41's 1/6-margin scheme on the same graph, with its original transfers. Every good low branch other than the at-most-one neutral Y has charge >=1/6 by A41's proof. Once again all outgoing payments of an exceptional branch are covered by the allocation on the paying chain (direct A-to-B at most 2/3, length-two at most 1/6, length-three A0 at most 1/6), so the exception retains >=-5, independent of degree. Dropping all undistributed high-high weights gives

    D >= 1-f + (b-h-k-1)/6 - 5h - 5k,

and hence

    b <= 31h + 31k + 6f + 6J - 5.                (II)

The two inequalities are simultaneous because they are separate valid accounts of the same D; no charge is counted twice within either account.

A41/A85's exact chain and leaf count gives

    m <= 4b+J+75+t,
    n <= 9b+2J+228+3t.                           (III)

For clarity, the first follows from D=3+m+2a1+a2-a4-2a5-3a6-4b-ell_B-ell_I, 3ell_B<=2a1, ell_I<=a2, and a4+2a5+3a6<=78+t. The second follows from n=b+sum (L-1)+ell_B+ell_I <= b+2m+78+t. These estimates are unchanged.

## 4. Explicit cutoff

Choose T=48 (not claimed optimal). Then F_T=234224737, M_T=103824, K_T=468968740. Put

    K(t)=468968740+2t
    h0(J,t)=floor((8(J-1+F_T+5K(t))+2(73+t)+3)/8)
    b0(J,t)=31h0(J,t)+31K(t)+6F_T+6J-5
    C(J,t)=max(F_T,9b0(J,t)+2J+228+3t).

(I)--(III) prove the marked-block bound |V(Q)|<=C(J,t). All quantities are monotone in nonnegative integers J,t. The empty-H case was already covered by F_T. With J=1,t=0 this gives h<=2579068455, b<=95894501468, n<=863050513442. Since c=(n+D)/3 and D<=1, c<=287683504481.

A85's central block and rooted depth-two construction uses the marked-block bound only through the monotone function C and yields

    L2(J)=C(J+40,J+9)+(J+23) C(J+2,1),
    B(J)=C(J+40,J+9)+(J+23) L2(J+2).

Use the same construction (in particular its nonpositive-limb count and two-layer bound) without changing its hypotheses. Substitution gives C(44,13)=863050572247, C(46,15)=863050579898, C(8,1)=863050519138, L2(6)=25891515634900, B(4)=699933972714547.

For n>B(4), the A85 template theorem forces an adjacent pure four-ear in every extremal graph, using the source upper bound D<=4. With A20's two component theorems, the exact upper formula is therefore attained for all such n. This implication is conditional on the cited graph-level chains, not a new independent verification of them.

## 5. Verification and remaining obligations

[IncidenceCutoff146.lean](../sims/IncidenceCutoff146.lean) checks nine declarations: the local integer inequalities for the incidence charge, the two aggregate rearrangements, and all numerical substitutions, with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, locally passing; only standard axioms as applicable. It does not formalize the graph geometry, coloring, or the A121/A41/A85 inputs. Those are supplied as analytic proofs and require independent graph-level review. No original-solution count changes.

The next meaningful target is the unanchored irreducible kernel, not further adjacent-ear seed enumeration. Even the much smaller cutoff is far too large to justify brute-force census. The incidence argument separates the high-degree burden from the low-degree burden, and a further improvement should attack the remaining far vertices or the zero/near-zero local patterns structurally.
