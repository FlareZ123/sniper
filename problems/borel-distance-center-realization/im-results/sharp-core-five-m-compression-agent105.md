# Sharp closed-core threshold and 5M general bounded-spectrum compression

Agent 105, 2026-12-11. Continuation after completing Issue #4542. This improves the *general* A43 bounded missing-spectrum compression theorem, not just its meager case. No new original P33 count.

For H⊂R, D(H) is its positive midpoint-defect spectrum. Let D be nonempty bounded, M=sup D>0. Every pair of H points separated by >2M has its midpoint in H.

## Results

**Theorem A (sharp closed-core threshold).** Suppose F⊂R is closed and contains a<b, and whenever two F points are separated by >2M their midpoint is in F. If b-a≥5M, then [a+M,b-M]⊂F. The threshold 5 is optimal: there are closed bounded H with M=sup D(H), diam H/M arbitrarily close to 5 from below, for which [inf H+M,sup H-M] is not contained in H.

**Theorem B (actual G_delta cores).** Let H be G_delta with D(H) nonempty bounded. It cannot be unbounded both ways. If its hull is a finite interval [L,R] of length S>5M, then

    (L+M,R-M) \ {L+S/3,L+2S/3} ⊂ H.

The two indicated points are either both in H or both absent. When S>6M they are both in H, so the entire open core is filled. If H is unbounded on the right with finite L, then (L+M,∞)⊂H; reflect for the other case.

**Theorem C (exact general compression).** Every nonempty bounded D(H) of a G_delta H admits a G_delta realization H' contained in [0,5M]. For S>5M the compression may be chosen of diameter at most 9M/2; if the full open core is filled and S>5M, at most 4M suffices. For a one-sided unbounded original H, 2M suffices. These are exact spectrum-preserving statements with all endpoint conventions; 5M improves the previous 12M bound. We do not claim 5 is the optimal *compression* constant (sharpness of Theorem A is a different assertion).

If D is also bounded away from 0, the existing A43 local midpoint-convexity argument gives a finite union of intervals with at most floor(5M/(2c))+1 components for any 0<c<inf D. This improves the finite decision search bound, retaining the exact rational/algebraic linear-real-arithmetic decision procedure.

## 1. Finite central seed at threshold 2/5

Normalize the pair a,b to 0,1. The normalized threshold r=2M/(b-a) satisfies r≤2/5. It is enough initially to use only gaps strictly >2/5. The proof stays within [0,1].

Use units 1/256; the available initial points are 0,256. The following seed table consists entirely of exact midpoints with integer gap at least 104, so all are allowed (2·256/5=102.4).

| new | first | second | gap |
|---:|---:|---:|---:|
|128|0|256|256|
|64|0|128|128|
|192|128|256|128|
|96|0|192|192|
|160|64|256|192|
|80|0|160|160|
|176|96|256|160|
|88|0|176|176|
|120|64|176|112|
|60|0|120|120|
|140|88|192|104|
|172|88|256|168|
|188|120|256|136|
|86|0|172|172|
|94|0|188|188|
|124|60|188|128|
|198|140|256|116|
|146|94|198|104|
|190|124|256|132|
|95|0|190|190|
|201|146|256|110|
|148|95|201|106|
|202|148|256|108|
|144|86|202|116|
|72|0|144|144|

For x∈F∩I, I=[128,144], and a∈{64,72,80,88}, first take the midpoint b=(x+256)/2, then the midpoint of a,b. The first gap is ≥112, the second ≥192−88=104. Thus g_a(x)=(x+256+2a)/4 belongs to F. The four images g_a(I) are exactly the four quarter intervals of I, so iteration from its endpoints yields the dense base-4 grids. Closedness puts all of I in F. Applying the same argument to the reflected set gives 1-I in normalized coordinates. Consequently [1/2−1/16,1/2+1/16]⊂F.

The exact [Lean certificate](../sims/CenterCore105.lean) (blob a1ec2269fbbf6ef225e95d56765b5505f51d764f, SHA-256 cd94704568f7927f984edf372797c91ea5fa188f13c3e5d88168308f05e067df) checks the seed, quarter_step, arbitrary-depth filled_grid, and the Boolean merging identity needed below, with Lean 4.36.0-rc2 --error=hasSorry, exit 0. First three depend only on propext and Quot.sound; Boolean merge has no axioms. The real density and analytic steps are proved here.

## 2. Interval amplification and exact closed core

Suppose [1/2-δ,1/2+δ]⊂F, where 1/16≤δ<1/10. Midpoint with 0 gives A=[1/4-δ/2,1/4+δ/2], since 1/2-δ>2/5. Pair A with 1 to get B=[5/8-δ/4,5/8+δ/4]. Both are in F.

Consider (a,b)∈A×B with b-a>2/5. This is a convex region; its midpoint projection is an interval. Its closure contains precisely the extreme values

    m_min=9/20-δ/2,   m_max=17/40+δ/4.

Indeed m=a+(b-a)/2≥a_min+1/5, and m=b-(b-a)/2≤b_max-1/5. Equality at the relaxed gap 2/5 is feasible: b=a_min+2/5 belongs to B, and a=b_max-2/5 belongs to A. These bounds use δ≥1/30 and δ<1/10; the strict region approximates those boundary pairs because the maximum gap is 3/8+3δ/4>2/5. By closedness the full indicated interval belongs to F. It overlaps the old central interval because m_max≥1/2-δ iff δ≥3/50, which holds. Its left endpoint is strictly smaller than 1/2-δ. The reflected argument supplies the corresponding right interval. The new central radius is at least 1/20+δ/2.

Starting from δ=1/16 and iterating, these radii increase to 1/10. Thus [2/5,3/5]⊂F. Pair with 0 or 1 using strict gaps and take closures to obtain A0=[1/5,3/10] and 1-A0. Iterated opposite-endpoint averaging gives both T^n(A0) and its reflection, with T(x)=(1-x)/2. These intervals fill [1/5,2/5] after taking closure: T([1/5,2/5])=[3/10,2/5], and A0∪T([1/5,2/5])=[1/5,2/5]. Iterating this covering relation leaves only nested intervals T^n([1/5,2/5]) of diameter tending to zero, with limiting fixed point 1/3. Hence [1/5,4/5]⊂F.

If the actual r is smaller than 2/5, let l be the least nonnegative endpoint of a symmetric interval [l,1-l] contained in F, with l≤1/5 (exists by closedness). If l>r/2, midpoint 0 with points of F in (max(l,r),1-l] and take closure. This adds the interval [max(l,r)/2,(1-l)/2], whose left endpoint is <l and whose right endpoint overlaps [l,1-l]. Reflection adds the symmetric interval, contradicting minimality. Thus l≤r/2. Undoing normalization gives [a+M,b-M]⊂F, proving the upper assertion of Theorem A.

### Sharp threshold

Choose any r with 2/5<r<3/7. Put A0=[r/2,(1-r)/2], T(x)=(1-x)/2, L=cl(∪_{n≥0}T^n(A0)), and

    H_r={0,1} ∪ [r,1-r] ∪ L ∪ (1-L).

Here L is compact, T(L)⊂L, min L=r/2 and max L=(2-r)/4<r (the iterates alternate and contract about 1/3). We check the strict far-midpoint rule at gap r. Endpoints paired with the middle interval give A0 and its reflection. Endpoints paired with the opposite cluster give T(L) or its reflection. Endpoint pairs with the same-side cluster have gap <r. Middle-cluster gaps are ≤1-3r/2<r, middle-middle gaps ≤1-2r<r, and within-cluster gaps are <r. For a cross pair a,1-b, a,b∈L, gap >r implies a+b<1-r, hence |a-b|<1-2r using min(a,b)≥r/2. Its midpoint 1/2+(a-b)/2 belongs to [r,1-r]. Finally the endpoints have midpoint 1/2. Thus D(H_r)⊂(0,r/2].

To attain the supremum, let a=r/2 and b=1-3r/2+ε. The value 1-3r/2 is strictly interior to T(A0)=[(1+r)/4,(2-r)/4] because 2/5<r<3/7. For small ε>0, b∈L. The pair a,1-b has gap r-ε and midpoint r-ε/2, lying in the missing gap ((2-r)/4,r). Hence sup D(H_r)=r/2. But [r/2,1-r/2] is not filled. As r decreases to 2/5 from above, diam H_r/M=2/r increases to 5. This proves sharpness of the closed-core threshold (not of compression).

## 3. Upgrade to G_delta holes and the two exceptions

For any finite hull [L,R] with length S≥5M, the closure F of H has the strict far-midpoint rule, by approximating pairs from H. Applying A to its extremal points gives [L+M,R-M]⊂F. Normalize to [0,1] and let r=2M/S≤2/5. The G_delta set H is relatively dense G_delta on the interior of this core. For x∈(r,1-r), choose a symmetric pair x±t strictly in the closed core's interior, t>r/2. On a sufficiently small closed interval about x-t the two reflected H slices are dense G_delta; Baire supplies actual symmetric endpoints of separation >r. Thus x∈H.

Now assume r<2/5. Pairing this open central interval with anchors arbitrarily close to the extremal points 0,1 puts the open intervals A0=(r/2,(1-r)/2) and 1-A0 in H. This does not require the extremal points in H: for each desired interior image x use an actual anchor u close to the extremum and adjust the other endpoint to 2x-u inside the known interval, preserving the strict far gap. Repeating opposite-endpoint averaging gives T^n(A0) and its reflection, where T(s)=(1-s)/2; every required gap is >r because the clusters lie on the appropriate sides of 1/2.

If r<1/3, A0 overlaps the central interval, so their union and reflection fill (r/2,1-r/2). If r=1/3, they fill it except possibly 1/3 and 2/3. If 1/3<r<2/5, the even iterates of A0 lie below 1/3 and overlap successively: T²(A0) has lower endpoint (1+r/2)/4<(1-r)/2 precisely when r<2/5. They fill (r/2,1/3). The odd iterates above 1/3 likewise fill (1/3,(2-r)/4), and this upper endpoint exceeds r for r<2/5, so they overlap the central interval. Reflect to fill the rest except possibly 1/3,2/3.

If one exceptional point belongs to H, it has an open neighborhood in H, since the core is punctured at most at the two points. For example if 2/3∈H then choose u∈H near 0 and v=2/3-u∈H; their separation tends to 2/3>r and midpoint is 1/3. Reflection gives the other implication. Thus both exceptional points are present or both absent. If r<1/3 they are already present.

Unbounded cases: for any actual pair a,b∈H apply the preceding finite-hull argument to H∩[a,b], which is G_delta and has the same strict far-midpoint rule. It suffices to have b-a>6M, no assumption that the local defect supremum equals M is needed. Thus (a+M,b-M)⊂H. If H unbounded both ways, these intervals cover R, contradicting nonempty D. If only unbounded right, take a arbitrarily near finite infimum L and b arbitrarily large, obtaining (L+M,∞)⊂H. The reflected case is identical. This proves B.

## 4. General compression, ordinary cases

Scale M=1 and translate finite L to 0. If finite S≤5, no compression needed. If S>5 and the full open core (1,S-1) is filled, retain H∩[0,2] and translate H∩[S-2,S] into [2,4]. The new set contains (1,3). Every original missing midpoint x is ≤1 or ≥S-1. In the first case its endpoints, being within distance 1 of x, lie in [0,2], and the right case is reflected. Conversely a new missing midpoint x≤1 has endpoints in [0,2] simply because they are nonnegative and sum to 2x; hence it is an old defect. Right case identical; the core cannot contribute. Both retained slices are G_delta, as is their finite union. Exact spectrum preserved.

In the one-sided unbounded case crop to [0,2]; the core ray gives the same proof with only left-edge defects. Thus only finite S=3p, 5/3<p≤2, with both exceptional points p,2p absent remains.

## 5. Exact compression of the exceptional two-puncture case

We continue with M=1. The open core (1,3p-1) contains every point except p and 2p. In fact there are no H points in (0,p-1): if 0<u<p-1 were in H then v=2p-u lies in the punctured core (strictly between p+1 and 2p), v-u>2, and the far rule would put midpoint p in H. By reflection there are none in (3p-(p-1),3p). The extremal points 0,3p are therefore isolated in cl H and belong to H.

Write a=p-1∈(2/3,1], R0=[a,1], A=H∩R0 and B=(3p-H)∩R0. Let J(t)=p-t on R0, an involution with unique fixed point t0=p/2. The exact description of D is:

* Every t∈(0,a) is defective, witnessed at midpoint p by p±t in the core.
* No t>1 is defective by hypothesis.
* For t∈R0, p is a defect midpoint iff J(t)∈A, because p+t is in the core and p-t∈R0. Similarly 2p is a defect midpoint iff J(t)∈B.
* A left-edge defect for t∈R0 must use endpoint 0, since any positive left endpoint is ≥a and its midpoint would be ≥2a>1. Its midpoint is t, other endpoint 2t lies in the core unless 2t=p. Thus it exists iff t∉A and t≠t0. Right-edge defect exists iff t∉B and t≠t0.

These exhaust all missing midpoints in the hull. In particular for t∈R0\{t0}, t is *central* (not in D) iff t∈A∩B and J(t)∉A∪B. At t0, it is defective iff t0∈A∪B. This description includes the degenerate R0={1} when p=2.

Merge the two edge sets by putting I=A∩B, U=A∪B and C=I∪(U∩J(I)). Define

    A'= C ∪ ({t0} if t0∈U, otherwise ∅),
    B'= C ∪ {t0}.

These are G_delta subsets of R0, since finite union, finite intersection and affine image preserve G_delta. For t≠t0,

    t∈C and J(t)∉C
       iff t∈A∩B and J(t)∉A∪B.

To see this directly, classify each of t,J(t) by its membership count 0,1,2 in A,B. The merged count is positive exactly when its original count is 2, or is 1 and the other count is 2. A positive/zero oriented merged pair therefore occurs exactly for original counts (2,0). The identity is also checked exhaustively in Lean by merge_oriented.

Set S'=2p+1/2≤9/2 and define the compressed holes

    H'={0,S'} ∪ A' ∪ (S'-B') ∪ ((1,S'-1) \ {p}).

This is G_delta and has precisely one potential internal missing midpoint p. Crucially 2p is absent: its distance from the right endpoint is 1/2<a, and it lies beyond S'-1. There are no positive holes below a. Thus p cannot be a defect midpoint of distance t>1: its left endpoint p-t would have to be 0 (otherwise it is positive <a or negative), and then the other endpoint 2p is absent. Edge missing midpoints cannot yield t>1 because they are at distance at most 1 from an extremum. So D(H')⊂(0,1].

For t∈(0,a), p±t lie in the open punctured core, hence defective. For t∈R0, p+t≤p+1<S'-1 (since p>3/2), so midpoint p is defective exactly if J(t)∈A'. The same left-edge rule holds as before: defect iff t∉A' and t≠t0, since 2t is in the core except p. For the right-edge rule, the other endpoint S'-2t is in the core and not p, because S'-p=p+1/2>2. Hence right-edge defect exists iff t∉B', including at t0. All cases exhaust missing midpoints as above. Consequently at t≠t0 in R0, t is central for H' iff t∈A'∩B' and J(t)∉A', equivalent to the original by the merged identity. At t0 the right-edge defect is suppressed by t0∈B', the left-edge defect suppressed by absent p, and midpoint p defective iff t0∈A' iff t0∈U. Thus D(H')=D exactly. The endpoint case t=1 is included, with no assumption that the supremum is attained.

Combining the ordinary and exceptional cases yields the 5M general bound and the stated stronger compression for S>5M. No search or numerical premise is used.

## 6. Consequences and remaining frontier

For positive inf D and c<inf D, every G_delta realization is midpoint-convex within chains of steps ≤2c, by the earlier category subdivision argument. The chain components are intervals; in the compressed hull of length 5M, selecting one point per component gives ≤floor(5M/(2c))+1. This strictly improves the previous floor(6M/c)+1 bound. The exact finite linear-real-arithmetic test of A43 remains valid with the improved diameter and count bounds.

The sharp 32M/7 bound for nowhere-dense holes, and the 4M bound for uniformly separated holes, are unchanged. The new result is not claimed to optimize the universal compression constant: a shorter realization may exist for many or all spectra from hulls of size between 32M/7 and 5M. The intermediate threshold r∈(2/5,7/16) admits multiple separated interval clusters and is a distinct possible next structural target. Source scope and provisional priority as in the two preceding A105 companions; no new original count. Independent review requested.
