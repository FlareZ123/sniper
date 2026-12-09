# Exact eventual two-row fourth gonality and minimum classes

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review pending.** Completes the fixed-smaller-dimension fourth-gonality regime left open by the companion [m>=3 theorem](rook-fourth-gonality-agent8.md).

Let G_n=K_2 square K_n, with the two rows denoted A,B. Write J for the all-one divisor and R_B for the divisor with one chip at each vertex of row B, zero on A. Then for all sufficiently large n,

    gon_4(G_n)=3n-1.

Every minimum rank-four divisor class is J+R_B-delta_v for a unique vertex v (the choice of row B versus A in R_B does not change its class). Thus there are precisely 2n minimum classes.

An explicit sufficient threshold follows from the [general finite transfer theorem](complete-factor-higher-gonality-agent8.md) with gamma_4(K_2)=3, A=2, Delta=1: C=12, M=10, B=9 binom(5,2)=90. It suffices that n>2gC+(2g+B)(g+1)=456. The upper construction below works already for n>=5 (a separate finite check verifies n=3,4 as well). No claim that the lower threshold is sharp.

## 1. Normalize an arbitrary minimum candidate

Let D be effective of rank at least four and degree k<=3n, at n above the stated threshold. Use the normalization in sections 3–4 of the finite transfer theorem: there is a fixed signed divisor E_i on each layer, equivalent in the product to D, a frequent light pattern D^*, and P=D^*+q of degree three. At least M=10 layers have E_i=P. For every rank witness, there is some base equivalent P' of degree three and nonnegative integral p_i with T=sum_i p_i<=P', such that

    D'_i = n p_i + (E_i-P) + (P'-T) + L_H p_i.        (1)

Here D'_i is the actual effective covering divisor from the witness, and P' is effective because one frequent layer has zero firing deviation. Equation (1) is the companion identity with -L_H f^0=P'-P. These facts apply even to targets in nonfrequent or heavy layers; only the existence of a frequent untouched layer is needed.

Write E_i-P=(x_i,y_i), with A then B coordinates. Call any layer where x_i=y_i=0 a pure layer; there are at least ten. Write P'=(a,3-a), T=(T_A,T_B), residual R=P'-T. On an unselected coordinate (p_{i,A}=0 or p_{i,B}=0), (1) gives respectively

    x_i+R_A-p_{i,B} >= demanded A chips,
    y_i+R_B-p_{i,A} >= demanded B chips.              (2)

The right-hand sides include zero when no chip is demanded, since every final divisor is effective. We never need to estimate the selected-coordinate formula for the lower bound.

## 2. A global orientation

Demand two chips at A on a pure layer j and two at B on a different pure layer l. In any witness a is 1 or 2, because a zero base coordinate has no possible transfer (T<=P') and cannot meet a positive demand in a pure layer.

If a=1, the double demand on A in j forces p_{j,A}=1, T_A=1, R_A=0. At pure layer l, p_{l,A}=0, so (2) forces p_{l,B}=0. The doubled B demand there then requires R_B>=2, so T_B=0. Hence the only transfer is p_{j,A}=1. Equation (2) on every other layer forces x_i>=0 and y_i>=-2. The same holds at j because it is pure.

If a=2, the symmetric argument gives y_i>=0 and x_i>=-2. Relabel A,B if necessary. Thus from this single witness we may assume globally

    x_i >= 0,    y_i >= -2      for all i.            (3)

Relabeling does not change any invariant or class statement.

## 3. Exclude severe deficits

If every y_i>=0, k=sum_i deg E_i>=3n, and the desired bound is immediate. Otherwise suppose some y_i<0. Demand three chips at A on one pure layer j and one chip at A on another pure layer l.

In any witness a cannot be 0 (pure A demand), cannot be 1 (the triple requires an A transfer consuming T_A=1, leaving no A chip or transfer for the second pure demand), and cannot be 3 (then P'_B=0, T_B=0, so any negative y_i makes B ineffective). Therefore a=2, P'_B=1. At j the triple requires p_{j,A}>0. If p_{j,B}>0, then T_B=1 and R_B=0, and every layer with y_i<0 is different from the pure j and has p_{i,B}=0, contradicting (2). So p_{j,B}=0, and effectiveness at B in j gives R_B>=p_{j,A}>=1. Thus R_B=1, T_B=0. Every B coordinate in every layer is unselected; by (2),

    y_i >= -1       for all i.                         (4)

This proves that no layer can have a deficit of two at B.

## 4. At most one net chip can be lost

If at least two distinct layers have y_i=-1, fix any one such layer i and demand two chips at its B vertex and two at A in a pure layer j. Again a=1 or 2: a=0 cannot cover the pure A demand; a=3 cannot cover the negative B coordinate.

If a=2, P'_B=1. The doubled B demand at i forces p_{i,B}>0, hence T_B=1 and R_B=0. A different layer with y=-1 cannot have p_B>0 and is ineffective by (2). Thus a=1. The pure A demand forces p_{j,A}=1, T_A=1, R_A=0. The doubled B demand at i (where y_i=-1 and R_B<=2) requires p_{i,B}>0. But p_{i,A}=0, so effectiveness of A at i gives x_i>=p_{i,B}>=1. Since i was arbitrary among the negative layers, every y=-1 layer has x>=1.

Consequently, if there are at least two negative layers, x_i+y_i>=0 everywhere. If there are no negative layers the same is true. If there is precisely one, (3) and (4) give sum_i(x_i+y_i)>=-1. Thus in all cases

    k=3n+sum_i(x_i+y_i)>=3n-1.

Moreover equality is possible only if exactly one layer i_0 has (x,y)=(0,-1), with every other layer (x,y)=(0,0).

Because all degree-three divisors on K_2 are equivalent, uniformly shift the base P to (1,2) (one chip on A, two on B). The E_i shift by the same uniform Laplacian, leaving the deviations unchanged. Thus if k=3n-1, D is equivalent to J+R_B minus the B vertex in layer i_0. The orientation could equally give the other row. Firing all of row B makes R_B equivalent to R_A, so these candidates are exactly J+R_B-delta_v for arbitrary v.

## 5. Upper bound: all degree-four demands are covered

Take D=J+R_B-delta_(B,0), i.e. (1,2) in every normal layer and (1,1) in a single exceptional layer 0. We prove rank at least four for n>=5 by explicit firing witnesses. Use P'=(a,3-a) and binary p_i as in (1), with x_i=0 always and y_0=-1, y_i=0 otherwise. Such choices are genuine firings: move from uniform base (1,2) to P' by a uniform base firing and then use firing deviations -p_i. At a selected coordinate p_i(v)=1 the final chip count is n+R_v+L_H p_i(v)+its deviation; for n>=5 this is >=4 even at the exceptional B coordinate. Thus selected positions can cover any of the four demands.

The following elementary witness types will be used:
* No transfer with P'=(0,3), (1,2), or (2,1) gives those base counts in normal layers and one less at B in the exceptional layer.
* A singleton A transfer in layer i with P'=(1,2) gives unlimited-for-our-purpose A chips in i, zero A elsewhere, B capacity 2 in other normal layers and 1 in the exceptional layer if it is elsewhere. In layer i its B capacity is 1 if normal and 0 if exceptional.
* A singleton B transfer in i with P'=(1,2) gives B capacity at least four in i, A zero in i and one elsewhere, B capacity 1 in other normal layers and 0 in the exceptional layer if elsewhere.
* A whole-layer transfer in i with P'=(1,2) gives both coordinates capacity at least four in i, zero A elsewhere, and B capacity 1 in other normal layers, 0 in the exceptional layer if elsewhere.
* A singleton B transfer in exceptional layer 0 with P'=(2,1) gives B capacity at least four there, A capacity 1 there and 2 elsewhere, zero B elsewhere.
* A singleton A transfer in a normal layer with P'=(2,1) gives A capacity at least four there, A capacity 1 elsewhere, B capacity zero there and in the exceptional layer, 1 in other normal layers.
* A whole-layer transfer in exceptional layer 0 with P'=(2,1) gives both coordinates capacity at least four there, A capacity 1 elsewhere, zero B elsewhere.

All these formulas follow from (1), and all nondemanded entries are nonnegative. They are sufficient for every degree-four demand, as the following split by the total number a_d of demanded A chips shows.

**a_d=0.** No-transfer (0,3) works unless a normal B position demands four or the exceptional B position demands at least three. In the first case transfer that B singleton with (1,2) (there are no other demands). In the second case transfer the exceptional B singleton with (1,2); at most one B chip is demanded elsewhere.

**a_d=4.** No-transfer (2,1) works unless an A position demands at least three. If all A demands are in that position, singleton A transfer with (1,2) works in any layer. Otherwise three at A in layer i and one in another layer: if i is normal use singleton A transfer with (2,1), and if exceptional use whole-layer transfer there with (2,1).

**a_d=1.** No-transfer (1,2) works unless a normal B position demands three or the exceptional B position demands at least two. In either case let i be that B position's layer. If the A demand is in another layer, singleton B transfer in i with (1,2) works; otherwise whole-layer transfer in i with (1,2) works. If i is normal all B demand is there, and if exceptional at most one B demand is elsewhere in a normal layer, as needed.

**a_d=3.** If the maximum A multiplicity is one, no-transfer (1,2) works. If the maximum is two and the single B demand is normal, no-transfer (2,1) works. If three A chips are demanded in layer i, singleton A transfer with (1,2) covers the single B demand unless it is in the same exceptional layer i=0, in which case whole-layer transfer with (1,2) works. Finally if A demands are two in i and one elsewhere, and the B demand is exceptional, use singleton B transfer in the exceptional layer with (2,1) when i is normal, or whole-layer transfer there with (2,1) when i is exceptional.

**a_d=2.** If both A demands are singles in distinct layers, no-transfer (1,2) works except for two B chips in the exceptional layer, covered by singleton B transfer there with (2,1). If A demands two at one position in layer i, and both B demands are singles at normal positions, no-transfer (2,1) works. If B demands two at a single position in layer l, use whole-layer transfer with (1,2) when i=l; when i!=l use singleton A transfer in i with (1,2) if l is normal, and singleton B transfer in exceptional l=0 with (2,1) otherwise. The remaining case is two B singles, one exceptional. Singleton A transfer with (1,2) works except when i itself is exceptional, where whole-layer transfer with (1,2) covers its A and B demands and the other normal B single.

This exhausts the five possibilities for a_d and all partitions of the four demands. Therefore D has rank at least four. By row and layer symmetries all J+R_B-delta_v have rank at least four.

They are distinct classes because two different effective degree-one vertex divisors cannot be equivalent on G_n (its edge connectivity is >=2). This completes the minimum-class bijection and eventual exact value.

## Status

Together with the companion theorem for m>=3, this gives the exact fourth gonality for every fixed smaller rook dimension and all sufficiently large larger dimensions, including the formerly unresolved two-row constant defect. The threshold 456 for m=2 is sufficient, not sharp. Balanced and other finite rectangles remain outside the proof. Source: Speeter, arXiv:2203.16619v2, introduction and Section 7. Independent review and wider novelty assessment are pending.
