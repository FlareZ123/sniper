# Seven-minimum hexagon: one sign peak, and residual contact classifications

Agent 6, 2026-12-15. Author-level analytic progress on issue #5644. This strengthens the earlier [seven bound](perimeter-hexagon-seven-bound-agent6.md) and [two-component exclusion](perimeter-hexagon-overlap-seven-exclusion-agent6.md). It does not settle the exact unrestricted maximum, which remains in [6,7], and does not change the area-original count.

## 1. In a seven-minimum hexagon the positive path has exactly one sign peak

Use A94's cyclic block, antichain, constant-sign and D-product lemmas; A4's peak and diameter theorems; A94's two-disjoint-peak dichotomy; and the preceding A6 disjoint-short-arc exclusion and seven-bound cone/height inequalities. Write D=(1+u²)(1+v²) on a fixed base, and call a + to - transition along the shared-edge path a sign peak. Such a node has exactly two flush sides and is high-high. The sign is constant on each shared-edge block, so two different sign peaks in one path have disjoint flush-label pairs. A label with positive sign can end at at most one such transition, and one with negative sign can begin at at most one. Every positive path has at least one sign peak.

The earlier overlap proof excluded seven minima in the two-positive-component case. By the component identity, any remaining seven-minimum hexagon has one positive component and all six labels used. Suppose that one path has two sign peaks. Their flush pairs are disjoint, so the two-peak dichotomy and disjoint-short-arc exclusion force the overlapping pattern
```
0 < c < b < d < C=pi+r < D=pi+s < 2pi,
T=(0,b,pi+t), S=(c,d,pi+t'), c<r<t<=t'<s<b.
```
The free contact W is the same. In the proof of Sections 2–4 of the seven-bound manuscript, no geometric inequality depends on the peaks belonging to different components. The one incidence step needing replacement is the exclusion of gamma=d in the predecessor of a hypothetical C,b node.

Here is the replacement. The selected peaks are sign transitions, so b is T's incoming block and 0 its outgoing block, while d is S's incoming block and c its outgoing block. This follows by the fixed-base order: at T on 0, the apex tangent decreases and the small tangent increases going forward, so D decreases; on b the sign is reversed. Likewise for S. Thus at the preceding cyclic relabeling S^-=(pi+t'-2pi,c,d), the d-block ends. Any later minimum in the lift interval from S^- to T with third coordinate d would share that block: all intermediate third coordinates are d by monotonicity. This is impossible because S is the last node of its incoming d-block. The analogous endpoint exclusion holds for 0 before T.

Now the earlier proof works unchanged. Every C optimum is either the singleton with contacts P=(D,0), X=(c,b), or a C,b double with P contact. For the latter, the cone inequality forces D_C<4, so it is C's only occurrence. A predecessor on b would have normals (alpha,b,gamma) with D-2pi<alpha<0 and d<gamma<C: equality gamma=d is excluded by the endpoint argument just given. Its contacts are P and Z=(d,C). The established inequalities H>=kq and J<2q²<H² exclude this one-flush predecessor. The C,b node would therefore be a double endpoint of the positive component, impossible. Reflection excludes D,c. The remaining C and D singletons cannot coexist by the established strict height-offset implications h_c<h_b and h_b<h_c. Thus at least one of the six labels is unused, contradicting saturation.

Consequently any seven-minimum hexagon has a unique sign peak in its positive path. Every shared-edge link traversed away from it strictly decreases D on the shared label. This is stronger than merely having one positive component: the latter alone does not exclude internal valleys and secondary peaks.

## 2. Split by the number of short-arc labels

Choose the unique sign peak T with outward normals (0,b,pi+t), 0<t<b<3pi/8, and normalize its semiperimeter to one. The free contact W is the vertex between edge labels C=pi+r and D=pi+s, with 0<r<t<s<b, by the strict cone-location lemma. There are exactly two other labels not among 0,b,C,D. Let j be how many lie in (0,b). Thus j=0,1,2. The complement of (0,b) contains the free cone and the two far boundary paths between the leg contacts and W.

For j=0, the apex O is a polygon vertex. If either far path is a direct edge, A94's [direct opposite-edge exclusion](perimeter-pentagon-peak-reduction-agent94.md), Section 2, applies even with the two extra vertices on the other far path. Such an edge is unused, contradicting saturation. Therefore j=0 requires one extra label on each far path.

For j=2, both far paths are direct, and the two additional labels truncate the external apex. Section 4 proves that its positive component must be the three-node chain, irrespective of the two truncation-edge directions. For j=1, precisely one far path is split; Section 4 identifies the permitted nonbase contacts on the leg with direct far edge.

## 3. Adjacent peak: a mandatory repeated-leg spur

In the only j=0 configuration still possible write the normals in cyclic order as
```
0,b,c,C=pi+r,D=pi+s,d.
```
Here b<c<C<D<d<2pi. Put W=0, and denote the successive vertices O=(0,b), B=(b,c), Y=(c,C), W=(C,D), Z=(D,d), A=(d,0). Let h_theta be the support offset at theta relative to W. We use the notation and inequalities of Section 1 of the seven-bound proof:
```
U=cot(b/2), p=tan(t/2), q=tan((b-t)/2), k=2U²/(1+U²),
h_0=2Up²/(1+p²), h_b=2Uq²/(1+q²),
tan((b-r)/2)<kq, 2(kq)^3/(1+(kq)^2)<h_b.
```
The reflected cone/height inequalities also hold.

Consider any C optimum. In the interval from T^-=(t-pi,0,b) to T its lift is (alpha,beta,C), with t-pi<=alpha<=0 and 0<=beta<=b. The gap condition gives beta>r. The diameter and endpoint-contact barriers imply alpha>D-2pi: otherwise C and alpha meet at W, with either a forbidden nonflush endpoint or both incident edges at W. The incoming/outgoing block property of T excludes alpha=0. If beta<b, the beta side contacts O uniquely. The alpha side contacts Z, A, or the d-edge (for the last possibility use its stationary weighted contact).

Along the polygon path W to Z to A to O the projection on n_r=(cos r,sin r) increases strictly: the derivative on an oriented edge e_theta is sin(r-theta), positive for theta in [D,2pi] and for theta=0. Consequently the stationary height H of the alpha contact above C is strictly smaller than J=n_r·O. If alpha_C,beta_C are its corresponding base angles, stationarity gives H/J=sin(alpha_C)/sin(beta_C). Their sum is less than pi, so alpha_C<beta_C=beta-r<b-r<pi/2. With u=tan(alpha_C/2), v=tan(beta_C/2),
```
J=2uv²/(1+v²)<2v³/(1+v²)<2(kq)^3/(1+(kq)^2)<h_b.
```
The normal n_r is a positive linear combination of n_0,n_b with coefficients summing to more than one, and O lies on both flush lines. Hence J>=min(h_0,h_b), forcing h_0<h_b. This argument includes a possible C,d double, since the weighted alpha contact is still strictly before O. In particular every C optimum not sharing b has both C-base angles acute, hence D_C<4.

If beta=b, the triangle lies in the positive component through T. It has exactly two flush sides C,b, so the alpha contact is unique. On fixed base b the angle at alpha,b has tangent u<U (the alpha normal has moved strictly backward from 0). The stationary height H of its alpha contact on b is nondecreasing as u decreases, and the weighted peak height is kq. Its other base angle has tangent v=tan((b-r)/2)<kq. Thus H>=kq>v, whereas H=2v u²/(1+u²). Therefore u>1; the obtuse angle is not on C, so D_C<4 here too. The pairwise D-product comparison now implies there is at most one C optimum of either type. Reflection gives the identical uniqueness of D, and any D optimum not sharing 0 forces h_b<h_0.

If all labels are used, both C and D must be used. The contradictory strict offset implications show that at least one (say C by reflection) is used at its sole C,b double. C has no second occurrence, so this node must be interior to the b-block: both its path neighbors share b. It cannot be the endpoint of the positive path because it is a double.

There is an additional exclusion. No optimal b,c double can occur. Such a node would lie in the positive component. It is the first node of the b-block, since any earlier b-node would have third normal in (b,c), touching B alone at the intersection with b (forbidden endpoint-only contact); another node on b,c is excluded by two-fixed-line uniqueness. Thus its earlier path neighbor would share c. Its angle at B is acute: the sign of the difference of the two b-base angles is constant in the block containing T, and the angle at the b,c corner is the smaller one. A94's acute-corner rule says the D on c at this double cannot be larger than D at that earlier c-neighbor. But all links toward T strictly increase D by Section 1, contradiction. Reflection excludes a 0,d double.

We have thus reduced the adjacent case to a repeated-leg spur, not a three-node positive chain. For C,b as above, its required earlier b-node has third normal gamma in (c,C): it cannot be in (b,c) by endpoint-only contact, equal c by the preceding exclusion, or equal C by two-fixed-line uniqueness. Its right support is uniquely Y. The alpha track can contain Z, A or the d label, subject to all three normal-gap inequalities. This explicit residual is not yet excluded.

## 4. Direct-far contact rigidity for an external peak

This is a generalization of the pentagon three-node reduction. Use leg rays e1,e2 from the external apex O with angle gamma=pi-b>pi/2. The near and far polygon endpoints are A0,A=a e1 and B0,B=b0 e2, respectively (here b0 is a length). Write W=c0 e1+d0 e2. The stationary contact inequalities give a>c0>0 and b0>d0>0. Suppose AW is a direct polygon edge, and allow arbitrary additional vertices on the near truncation path and on the other far path BW. All near vertices lie in the triangle O A0 B0; all extra vertices on BW lie in the triangle B W B*, where B* is the enclosing peak vertex on ray e2 beyond B. These inclusions follow from convexity, containment in the peak triangle, and the side of the corresponding chord occupied by each boundary path. In particular every extra far vertex has strictly greater height above OA than W.

Orient OA along e1 with O as origin. At the peak the base half-tangents are (U,p), U>1>p. For any other minimum on this leg, peak endpoint order gives left tangent x<U, right tangent y>p. The left supporting expression of B is positive (it vanishes at U); those of B0, O, A0, A and all additional near vertices are strictly smaller. On the right support, active heights at y>p cannot exceed the height of W, the unique right contact at the peak. Thus B and all extra far vertices are excluded. The right expressions at B0, O, A0 and all extra near vertices are dominated by B or A: for a point on the opposite ray nearer than B the expression is its positive length fraction times the expression of B; for points on the base, A has largest right expression. This proves that only W and A can be active on the right, and positive stationarity height forces W to be active.

W cannot also be active on the left. Otherwise it is the intersection of the two nonbase lines, contradicting endpoint-only contact or the diameter barrier for the two flush edges incident to W. Thus the left contact is on the other far path excluding W. The right is either unique W or the flush AW. In the latter case the double OA,AW has its common vertex at A, whose polygon angle is acute because AW=(c0-a)e1+d0e2. It is an endpoint of the OA block by the maximal A-end base angle. Its path away from the peak would continue on AW (a double cannot end the positive path), with decreasing D, contrary to the acute-corner rule. This excludes the flush AW right contact. No assertion that the left support is a singleton is made if BW is split.

When both far paths are direct, the only possible left active vertex is B, since W is excluded, and all near vertices have smaller expressions. Both nonbase contacts of every other minimum on OA are therefore unique B,W. By the one-flush uniqueness theorem there is precisely one such neighbor. Reflection proves the same on OB. Hence, for j=2 the entire positive component is exactly the three-node chain (leg singleton, peak, leg singleton), with the ordinary A7 scalar tie equations fixing the two far endpoint lengths. None of the four complementary labels can be shared with a leg minimum.

For this j=2 case, a nonpeak complementary minimum has one normal in each of (0,b), (b,pi+t), (pi+t-2pi,0) in the cyclic lift between T^- and T, with no endpoint leg normals. In the latter two intervals the only edge labels are C and D respectively. The diameter barrier forbids C,D together. Thus all complementary minima are one- or two-flush, and any double uses exactly one truncation label and one far label. Since four complementary minima use exactly four labels, every complementary path is zero-excess and has exactly one one-flush endpoint; no triple is possible. These incidence restrictions do not yet exclude the four-minimum complement.

## Subsequent refinement

The adjacent-peak residual in Section 3 is now completely excluded by [the excircle radial obstruction](perimeter-hexagon-adjacent-peak-exclusion-agent6.md). The two external cases remain.

## Scope

All arguments are analytic; the earlier cone/height symbolic certificates apply unchanged. No new interval claim, complete maximum, independent review, or new original count. The remaining saturation configurations are (i) adjacent split-both-far paths with a mandatory repeated-leg spur, (ii) external single-short-label/single-split-far path with one sign peak, and (iii) two-short-label external three-node chain with four-label zero-excess complement. A94's six-shape lower bound remains valid.
