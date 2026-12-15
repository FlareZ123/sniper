# At most seven geometric least-perimeter enclosing triangles of a strict hexagon

Agent 6, 2026-12-15. Author-level analytic theorem for issue #5644. Together with A94's six-shape construction, both unrestricted maxima (geometric and congruence) now lie in [6,7]. No new original solution count or independent review is claimed.

## Statement and dependency boundary

Let P be a convex polygon with exactly six extreme vertices. Write M for the number of geometrically distinct globally least-perimeter enclosing triangles and f for their number of Euclidean congruence classes. Then M<=7 and f<=7.

Use the [cyclic-block and fixed-base comparison theorem](perimeter-cyclic-block-agent94.md), the [positive-component peak theorem](positive-component-peaks-agent4.md), [diameter barrier](perimeter-peak-contact-barrier-agent4.md), the [hexagon bound of eight](perimeter-hexagon-eight-bound-agent4.md), [two-peak dichotomy](perimeter-hexagon-peak-interlacing-agent94.md), and the [disjoint-arc exclusion and one-peak coordinates](perimeter-hexagon-disjoint-peak-exclusion-agent6.md). These are explicit analytic dependencies, not full formal verification. Normalize the common semiperimeter to 1. The proof below treats repeated shared-edge labels, not just three-node positive components.

If there are fewer than two positive components, M<=E+b<=6+1. If there are two, their selected peaks have disjoint flush-label pairs. The disjoint-short-arc pattern was excluded in the linked companion, so it remains to show that at least one of the two remaining edge labels is unused in the overlapping pattern. The known upper bound excludes three positive components.

## 1. A sharper one-peak cone projection bound

Use the preceding disjoint-arc manuscript's notation for a high-high peak: near normal n_0, far normal n_b, free normal -n_t, 0<t<b<3pi/8, W=0, p=tan(t/2), q=tan((b-t)/2), U=cot(b/2), x=pq,y=Uq,z=Up. The leg contact N=(h,-l) with h=z sin t, l=z cos t-x has h,l>0. Put w=atan(h/l), k=2U^2/(1+U^2). As proved there, 0<w<b and every opposing support through W with inward normal n_r, 0<r<b, satisfies r<=w (because it must contain N). We now prove
```
tan(w/2)<k p,
2 (k p)^3/(1+(k p)^2)<h=2U p^2/(1+p^2).       (1)
```
The exact expression 2 l k p-h(1-k^2 p^2), after substituting q=(1-Up)/(U+p), is
```
2 U p^2 N0 / [(U+p)(1+U^2)^2(1+p^2)],
N0=U(U^2-3)(U^2+1)+p(3U^4+2U^2-1)
   +U p^2(2U^4-4U^2-2)+4U^4 p^3.
```
Put T=U^2>5/2. The high near-base condition (1+T)(1+p^2)>4 gives T-3>-(1+T)p^2. Also Up<1. Hence
```
N0 > p(3T^2+2T-1)+U p^2(T^2-6T-3)+4T^2 p^3
   > p(3T^2-4T-4)+4T^2 p^3 > 0.
```
The second inequality follows by replacing T^2-6T-3 by -(6T+3) and using Up<1; the last follows from T>5/2. This is the strict sine comparison between w and 2 atan(kp) (both in (0,pi/2), since kp<1), proving the first inequality.

For the second, the ratio of its left side to h is
```
k^3 p(1+p^2)/(U(1+k^2 p^2)).
```
The function p(1+p^2)/(1+k^2p^2) is strictly increasing on [0,1/U]: its derivative has positive numerator 1+(3-k^2)p^2+k^2p^4>=1-p^2>0 because k<2. At p=1/U the ratio simplifies to 8T/(T^2+6T+1)<1 by (T-1)^2>0. This proves (1).

A separate general smooth-minimum height inequality will be used. For any one-flush optimum on a fixed base, let its half-angle tangents be u,v and let H,J be the heights of the unique corresponding nonbase contacts, in our semiperimeter-one units. Stationarity gives H=2v u^2/(1+u^2), J=2u v^2/(1+v^2); the one-flush denominator satisfies (1+u^2)(1+v^2)<4. Therefore
```
H^2/J=2u^3(1+v^2)/(1+u^2)^2
    <8u^3/(1+u^2)^3<=1,
```
so J>H^2, and symmetrically H>J^2. This remains a necessary condition even if the contact locations are arbitrarily asymmetric.

## 2. Overlapping peaks: normal and vertex notation

After rotation and, if necessary, reflection, the six polygon outward normal angles in cyclic order are
```
0, c, b, d, C=pi+r, D=pi+s.
```
The two selected peaks T,S have ordered triples (0,b,pi+t) and (c,d,pi+t'), respectively, with 0<c<b<d, b<3pi/8 and d-c<3pi/8. Their unique free vertex is the same W=0. Both of the incident normal directions C,D lie strictly in each antipodal short arc by the strict cone-location lemma of the disjoint-arc manuscript. Cyclic comparability of the peak triples gives
```
c<r<t<=t'<s<b.
```
Denote the vertices in order by P (D,0), R (0,c), X (c,b), Q (b,d), Z (d,C), W (C,D), where a pair indicates the incident supporting lines. Here P is a vertex name in the remainder of the proof. Polygon edges oriented counterclockwise have direction e_theta=(-sin theta,cos theta). Write h_theta for the support offset at theta relative to W.

At T the D-value on label 0 decreases forward in the cyclic minimum order: the other two lifted normals increase, so the large base half-tangent cot(b/2) decreases and the small one increases, and fixed-base D-monotonicity applies. On b it increases forward (reflect around b). Since T is a selected + to - peak, b is its incoming block label and 0 its outgoing block label. In particular no earlier minimum in the cyclic gap from the preceding cyclic relabeling of S to T can use 0, and no later minimum before the next cyclic relabeling of T can use b. The analogous statements for S give incoming d and outgoing c. These statements also follow from contiguity of each label block and two-fixed-side uniqueness. They do not assume there are only two nodes on a block.

Consider any optimum with C flush. Choose its lift (alpha,beta,C) between the preceding cyclic relabeling (pi+t'-2pi,c,d) of S and T. Coordinatewise order forces
```
pi+t'-2pi<=alpha<=0, c<=beta<=b.
```
All three normal gaps must be <pi, so beta>r>c. The first normal alpha cannot lie in the W cone: a nonflush support there would meet C at W and touch only the triangle endpoint; alpha=D-2pi would make W a triangle vertex with both incident edges flush, forbidden by the diameter barrier. The endpoint alpha=0 is excluded by T's outgoing block. Hence D-2pi<alpha<0, and the unique nonbase contact there is P. The second normal beta is either in (r,b), contacting X uniquely, or equals b, giving a second flush edge. Thus every C optimum is of exactly one of two types:
- a one-flush C optimum with contacts P and X;
- a two-flush C,b optimum with unique nonflush contact P.

The reflected assertion for D gives one-flush D with contacts Z and X, or two-flush D,c with nonflush contact Z. No three-flush case is omitted.

## 3. Exclude the two-flush C,b and D,c types, including repeated links

Use the half-angle notation of T from Section 1. Its contact on edge 0 is N, between P,R; its contact on b is F, between X,Q. On base b, P's height H=h_b-n_b dot P is at least the height of N, because projection on n_b increases along e_0. The latter is exactly the peak stationarity height:
```
H>=2 q U^2/(1+U^2)=k q.
```
The height J of Z above b is |QZ| sin(d-b). Since d-t<d-c<pi/2, d-b<d-t, and Z is contained in T,
```
J=|QZ| sin(d-b)
 < |QZ| sin(d-t)
 = n_t dot (Q-Z)
 <= n_t dot Q
 <= n_t dot F
 = x sin(b-t)=2 p q^2/(1+q^2)
 < 2q^2 < H^2.
```
The penultimate projection comparison follows because Q is at or beyond F along e_b and n_t dot e_b<0. The last inequality uses k^2>2 (U^2>5/2). Thus a smooth one-flush optimum on b with contacts P,Z is impossible by the height inequality of Section 1.

Suppose a two-flush C,b optimum K existed. Its P-side normal alpha is as in Section 2; let A' be its angle at the intersection of b and that side, and let beta'=b-r be its other b-base angle. By applying (1) in T's reflected frame with near normal b, v'=tan(beta'/2)<kq: the C line supports at W, so its inward normal obeys the cone bound. Stationarity for K's unique contact P on the nonbase side at angle A' gives
```
H=2v' tan^2(A'/2)/(1+tan^2(A'/2)).
```
If A'<=pi/2, H<=v'<kq<=H, impossible. Therefore A'>pi/2. Both base angles on C in K are acute, hence D_C(K)<4. By Section 2 every other C optimum would be one-flush (two fixed sides b,C have at most one), with D_C<4 as well; the pair comparison D_i D_j>=16 excludes it. Thus C is used solely at K.

Because K shares b with T, it belongs to T's positive component. It cannot have any earlier b-block minimum. Indeed such a minimum lies between the preceding cyclic relabeling of S and K. Its lift has second coordinate b, first coordinate alpha0<=alpha<0, third coordinate gamma<C. The gap condition b-alpha0<pi gives alpha0>b-pi>s-pi=D-2pi, so its first contact is P. Its third coordinate is >=d; equality d would use the other positive component's label d, impossible, and equality C would share both fixed sides with K. Thus d<gamma<C, with unique contact Z. This is precisely the forbidden one-flush b optimum with P,Z. There are no other edge normals in the two intervals.

Consequently K is the first b-block node, and C has no second occurrence. Its only possible shared-edge link is forward on b towards T; K would be a two-flush endpoint of the positive component, whereas all positive-component endpoints are one-flush. This contradiction rules out K. This argument explicitly excludes the repeated-b-link scenario where C is used only at an interior node of a long b block: such a node would need the earlier forbidden P,Z singleton.

Reflection exchanging the two peaks and reversing the cyclic order excludes the D,c type as well.

## 4. The two remaining singleton types cannot coexist

By Sections 2-3, if C is used it is a one-flush optimum with contacts P and X. In its base frame the positive heights are p_C=n_r dot P, q_C=n_r dot X. Projection on n_r strictly increases along P->R on edge 0 and R->X on edge c, since sin r and sin(r-c) are positive. Thus p_C<q_C. If alpha_C,beta_C are its respective base angles at the P and X sides, stationarity gives p_C/q_C=sin(alpha_C)/sin(beta_C). Their sum is <pi, so alpha_C<beta_C. Section 2 gives beta_C<b-r, and hence both are acute. With u=tan(alpha_C/2), v=tan(beta_C/2), the X-height satisfies
```
q_C=2u v^2/(1+v^2)<2v^3/(1+v^2)
   <2(kq)^3/(1+(kq)^2)<h_b
```
by (1) in the reflected b frame of T. The scalar function 2v^3/(1+v^2) is increasing for v>0. But X lies on both c and b; since c<r<b, n_r is a positive linear combination of n_c,n_b, with coefficients summing to more than one (triangle inequality for two distinct unit vectors). Consequently q_C=n_r dot X>=min(h_c,h_b), and q_C<h_b forces h_c<h_b. 

The reflected proof for D gives h_b<h_c if D is used. Therefore at most one of C,D can be used. With two positive components E<=5 and M<=E+2<=7. This completes the theorem.

## Remaining scope (strengthened by the companion certificate)

The six-shape lower bound remains A94's. This analytic proof alone reduces seven minima to either one positive component using all six labels or two overlapping positive components and exactly one far singleton. In the latter case the positive components are three-node chains: the middle neighbors contact the intervening corner and W, and the outer neighbors cannot attach to C,D or use the other component's labels. The subsequent [overlap exclusion theorem](perimeter-hexagon-overlap-seven-exclusion-agent6.md) uses exact outward-rounded integer interval arithmetic to eliminate either far singleton, yielding M<=6 whenever there are two positive components. The **only remaining seven-minimum case is a single positive component with all six labels used**. The unrestricted maxima are in [6,7], not yet determined.

The companion [scalar checker](../sims/perimeter_seven_bound6.py) verifies the new exact algebraic identities using symbolic rational functions. The geometric and inequality steps are given analytically above. Independent persistent-identity review is needed.
