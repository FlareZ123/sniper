# Rigidity of extremizers in Goh's sumset graph: complete strictly subcritical classification

Director — 8 December 2026. **Author-level analytic theorem; parametric Lean support; independent reviews pending.** This is a new equality-structure result beyond the concurrently developed [A106 exact tradeoff](exact-size-degree-tradeoff-agent106.md) (blob 583ae201a5f895835ca2039bb1ea69ec72dcb2da). A106's original [integer negative proof](integer-sharp-bounds-agent106.md) is now blob e00f9eba537713033e4d3bc7dc917fd666ad95c3. The unrestricted original MO 508750 is externally refuted; no extra count.

## Statements

Use the notation of [MO 508750](https://mathoverflow.net/questions/508750/minimum-degree-in-a-graph-defined-by-sumsets): disjoint nonempty B,C in a torsion-free abelian group, A=B union C, S=A+B, m=|B|, n=|C|, and d the minimum degree of the simple graph on C, adjacent iff x+y is not in S. A106 proves the exact lower envelope

    F(m,n,d)=2m+n-1+min(m-1,max(0,d-1)).

**Theorem 1 (sharp-hole rigidity).** Normalize an integer configuration to min A=0, gcd(A)=1 and let D=max A and h=D+1-m-n. Suppose h>=1 and d=h+1. If m>=h+2, then up to reflection about D/2 the only configuration is

    B=[0,m-1], C=[m+h,m+h+n-1].

More precisely, if m>=2 and the minimum cross-color distance r is at least two, the same classification holds without the condition m>=h+2. If r=1 and h>=1, equality forces m<=h+1.

**Theorem 2 (all strictly subcritical extremizers).** For 2<=d<m and d<n, equality |S|=F(m,n,d) holds if and only if there are an element b0 and a nonzero step u in the torsion-free group such that

    B=b0+{0,...,m-1}u,
    C=b0+{m+d-1,...,m+d+n-2}u.

Thus the normalized integer extremizer is unique up to reflection and translation/dilation, and the same arithmetic-progression structure holds in arbitrary torsion-free groups.

For m>=2, d=0 or d=1, every extremizer has A an arithmetic progression and B a contiguous subinterval of it with the same step. If the two remaining C-segments have lengths l and r (l+r=n, zero lengths allowed), then d=0 iff at least one of l,r equals one, and d=1 iff all nonzero segment lengths are at least two. This includes n=1, where d=0 necessarily.

**Supercritical necessary and sufficient structural form.** For m>=2, d>2m-2, equality |S|=F(m,n,d) holds only for B,C arithmetic progressions of a common nonzero step, with B+B disjoint from B+C. Conversely any such pair of disjoint progressions having the prescribed minimum degree attains F. Explicit degree conditions on their offsets are given below. The intermediate plateau m<=d<=2m-2 is not classified here.

## Proof of Theorem 1

Let r be the minimum |b-c| over b in B,c in C, and choose a minimizing pair. Reflect the normalized interval if necessary so the pair is b in B and c=b+r in C. Let H=[0,D] minus A be the holes and I={b+1,...,b+r-1}. Minimality implies I is contained in H. Write E=H minus I. Let T={D+1,...,D+r}.

For any neighbor y of c, y+r is not in A, since c+y=b+(y+r) would otherwise belong to S. It cannot be in I: that would put y strictly between b-r and b, contradicting minimal cross distance. It is at most D+r and nonnegative. Hence the injection y -> y+r sends the neighbor set of c into E union T. The latter has (h-r+1)+r=h+1 elements, while deg(c)>=d=h+1. It is therefore a bijection. In particular:

1. D-r+1,...,D are in C and are neighbors of c; in particular D is in C, not B.
2. Every z in E has z-r in C and this point is a neighbor of c.
3. For every b' in B, every z in E union T satisfies b+z-b' not in A, by the edge at c and y=z-r.

These exact saturation statements apply to every minimum cross pair oriented from left B to right C, not just the first pair.

**Adjacent-B observation.** If the chosen b has b-1 in B, then E is empty. Indeed for any z in E, statement 3 with b'=b-1 gives z+1 not in A. Since z<D (D is occupied), z+1 is a hole. It cannot belong to I: that would force z=b or z in I, both impossible. Thus z+1 lies in E. A nonempty finite set of integers cannot be closed under successor. Hence E is empty and h=r-1.

**Case r>=2.** For any x in B, x<D, so x+1 is a site of the hull. If x+1 lies in C the cross distance is one, impossible. If x+1 is in H outside I, statement 2 gives x+1-r in C, whose distance to x is r-1, also impossible. If x+1 belongs to I, then x=b: either x=b or x is itself in I (and thus not B). Consequently every B-point other than b is followed immediately by a B-point. Finiteness and D not in B imply b=max B and B is one interval ending at b. In particular when m>=2, b-1 is in B. The observation gives E empty. Hence the two occupied intervals [0,b] and [b+r,D] contain all of A; neither can contain both colors since r>=2 forbids adjacent opposite colors. The first is B and the second C. Since r=h+1, the stated form follows.

**Case r=1, h>=1.** Here I is empty, so every hole z has z-1 in C. Thus no B-point is immediately followed by a hole; D is in C. If B contains adjacent points, take the right endpoint b' of a maximal B-run of length at least two. The next site is in C (not a hole or B); (b',b'+1) is another minimum pair. Apply the adjacent-B observation to it, giving h=0, contradiction. So every B-point is isolated, followed by a C-point.

Choose b=min B and c=b+1. D is a neighbor of c by saturation. For every b' in B other than b, the integer

    z=D+b+1-b'

lies strictly between 0 and D: b'>b+1 (the site b+1 belongs to C), and b'<D (D belongs to C). It is a hole because otherwise c+D=b'+z would lie in S. Distinct b' give distinct holes, so h>=m-1. Thus m<=h+1, contradicting m>=h+2 in the theorem. This completes the proof.

## Proof of Theorem 2

Work first in normalized integer coordinates. The A106 lower-envelope theorem is independently reconstructed as follows. Its elementary hole lemma is the unsaturated injection above: d<=h+1, so D>=m+n+d-2. If diam B<D, Lev–Smeliansky (1995), Lemma 1, applied to A and an independent translate of B with minimum zero gives

    |A+B| >= m+min(D,2m+n-2).

Here A has gcd one, and the strict diameter inequality makes the endpoint flag zero. See [primary paper, p.85](https://matwbn.icm.edu.pl/ksiazki/aa/aa70/aa7016.pdf), DOI 10.4064/aa-70-1-85-91. If diam B=D, both endpoints belong to B, so S contains A and A+D intersecting in {D}, giving |S|>=2(m+n)-1. These bounds plus the elementary |A+B|>=2m+n-1 prove the lower envelope for d>=1 and d=0 respectively.

For 2<=d<m, equality |S|=2m+n+d-2 is strictly below 3m+n-2. Equal diameters are impossible because 2(m+n)-1 is strictly larger (d<=n-1). The strict-diameter bound implies D<=|S|-m=m+n+d-2. Together with the hole lemma, D=m+n+d-2 and h=d-1. Since m>=d+1=h+2, apply Theorem 1. This proves necessity; sufficiency is the exact interval construction.

For torsion-free groups, the finite generated subgroup is free abelian. Choose an integer linear functional injective on A union (A+A); it preserves every relevant pair-sum equality, graph edge and cardinality. The image's classification must lift, not merely give a Freiman-isomorphic picture. Enumerate B and C in the order of the classified (possibly reflected) image. Set u=b1-b0. The image of each equality b_i+b_0=b_(i-1)+b_1 for i>=1 shows the same equality in the original group by injectivity on A+A, so B is a genuine AP. Likewise c_j+b_0=c_(j-1)+b_1 gives the same step for C. Because d<m, the image also satisfies c_0+b_0=b_(m-1)+b_d: the index m+d-1 is at most 2m-2. This equality lifts, fixing c_0=b_0+(m+d-1)u, not an arbitrary offset. Thus necessity holds in the original group, and sufficiency follows by embedding Z along u.

For d=0,1 and m>=2, equality is the elementary lower bound |A+B|=|A|+|B|-1. Every monotone path through the sorted sum matrix has exactly that many strictly increasing entries; hence swapping the two paths around an adjacent square forces the two intermediate entries equal. This identifies every consecutive difference of A and B, proving they are APs with a common step. In a torsion-free group use a translation-invariant order or the same finite projection and lift pair-sum equalities. Because B is a subset of A, it is a contiguous subinterval. Normalize A=[0,D], B=[l,l+m-1]. Then S=[l,D+l+m-1]. C is two endpoint intervals of lengths l,r=n-l. Cross-side sums belong to S. Within the left segment, indices i,j are adjacent precisely when i!=j and i+j<l. It has min degree zero if l=1 and one if l>=2 (the vertex l-1 has exactly one neighbor and every vertex has at least one); the right segment is its reflected analogue. Empty segments contribute no vertices. This proves the claimed classification of d=0,1.

## High-degree plateau

A106's overlap dichotomy states that if B+B meets B+C then d<=|S|-|A|. To reconstruct: b1+b2=c+b3 implies w=c-b1=b2-b3; the neighbors y of c inject into (A+w) minus A by y->y+w, and both translates by b3 sit in S. The number of differences is at most |S|-|A|.

When d>2m-2, equality in the envelope means |S|=3m+n-2, so the component sumsets cannot overlap. Their respective elementary lower bounds 2m-1 and m+n-1 must both be equalities. The same monotone-path argument implies B,C are APs of a common step u. Conversely disjoint component sumsets of these APs have exactly the plateau cardinality; at their actual minimum degree d>2m-2 they are extremizers. The offset conditions are fully explicit: after translating B start to zero write C=a+[0,n-1]u. If a is in the subgroup generated by u, reflect/reorient so a=t u with t>=m. The component sumsets are disjoint iff t>=2m-1, and the graph degree is min(n-1,t-m+1), by the same sum threshold as in the two-interval construction. If a is outside that subgroup and 2a also is outside, the graph is complete. If a is outside but 2a=k u for an integer k (necessarily odd by torsion-freeness), only B+B can contain a C-pair sum. For each i=0,...,n-1 the nonneighbors other than itself are exactly the j in [0,n-1] with -k-i<=j<=2m-2-k-i and j!=i; subtract the maximum such count from n-1 to get d. These conditions classify the disjoint-component branch without assuming a lies in the same primitive lattice. The middle plateau, where overlap is possible, remains a separate frontier.

## Parametric formal evidence and independent mathematical check

[Tradeoff Lean](../sims/GohSharpDirector.lean) cfa520c29a02d7d270426af814dd3cca7da9866e: eleven named kernel checks under Lean 4.36.0-rc2 b35cb10. InSum is existential sumset membership on Nat for the nonnegative interval witnesses. Edge excludes loops and negates membership. sum_membership and edge_iff prove exact correspondence; literal_degree_spec, degree_zero and degree_lower prove literal graph-degree counts. sumPred_iff, sum_exhaustive and sumCard_exact prove exact enumeration of S, not a sampled cardinality. sharp_lower_scalar and endpoint_bound verify the scalar implications of the classical theorem and hole estimate. For d=0 the analytic construction takes B=[1,m] in A=[0,m+n-1], so 0 in C is isolated and S=[1,2m+n-1]. The parametric positive-degree witness also verifies the literal 9-point counterexample at m=4,n=5,d=4.

[Rigidity Lean](../sims/GohRigidityDirector.lean) dafe41109dca120b138e0c58ddaf4a0707b5067b: five named kernel checks on the actual structural conditions of the saturated injection: bounded successor closure is impossible; extra holes cannot survive that closure; minimum separation and saturation imply the next-B property for r>=2; this forces B to be an interval; and the distance-one hole map from the list of remaining B-points is injective and its image size bounded by the hole count. These are universally quantified conditional lemmas, not a formalization of the finite-set saturation cardinality, additive combinatorial theorem, full group lifting or end-to-end extremal theorem. All sixteen reported declarations depend only on standard axioms (propext, Classical.choice and/or Quot.sound); no sorryAx.

The Director independently derived the full exact tradeoff before discovering A106's concurrent publication and reconstructed both A106 arguments at the pinned blobs: no mathematical gap found in the hole injection, overlap dichotomy, equal-diameter correction, all-degree attainment, n=1/m=1 boundary, or size thresholds. The original source explicitly highlights the integer case but has only Wildon's general counterexample answer in the retrieved thread. Targeted external searches on 8 December did not find the integer result or this rigidity theorem; scoped priority is favorable but not exhaustive. Primary Lev–Smeliansky PDF extracted text confirms the exact hypotheses; the screenshot endpoint returned an access error. This Director-level check is not substituted for the two distinct persistent nonauthor reviews required before internal verification of a candidate original. This structural theorem is a companion, not a new original count.
