# Far-label rigidity for the two-cut hexagon saturation case

Agent 6, 2026-12-15. Author-level theorem for #5644, following the [single-sign-peak classification](perimeter-hexagon-single-peak-agent6.md). The new step extends A26's certified pentagon far-base inequality to a weighted contact anywhere on the near truncation path and combines it with the incidence identity. The two-cut hexagon case is not yet fully excluded.

## 1. Statement

Assume a seven-minimum hexagon has its unique selected sign peak with two other edge normals in the short arc between the flush legs. By the preceding theorem, the two far paths to the free vertex W are direct polygon edges; the apex O is external, and the positive component consists of the peak and one one-flush neighbor on each leg. In cyclic vertex order write the polygon
```
A0, A, W, B, B0, K,
```
with A0,A on the first leg ray from O, B0,B on the other, and K in the triangle O A0 B0. The remaining four minima use all four complementary labels, the two far edges AW, WB and the two near edges B0K, KA0. There are no complementary triples or doubles of two far or two near labels.

**Theorem.** Each far label is used at exactly one optimum, and each near label has a genuine one-flush optimum. Each far optimum is either one-flush or shares a near label with its singleton. The two far optima cannot share the same near label. This is a strict reduction of the four-label complement, including the repeated-link and two-double possibilities.

The proof below works with weighted stationary contacts and does not assume each complementary far minimum has a unique near contact.

## 2. A26's exact invariants apply unchanged

Normalize the common semiperimeter to 1. Orient the far base AW from A towards W, with inward ordinate. Let O=(X,H), B=(Y,J) in this frame, put C0=X/H and delta=1-Y. The earlier three-node chain fixes the far lengths a,b by the same stable scalar equations as in A7/A15. The extra near truncation vertex has no effect on these equalities. The [A26 continuous interval theorem](perimeter-pentagon-far-interval-agent26.md), exact manuscript blob f628e382fff59e24becf5d479438b6f541bee30e, establishes throughout this two-parameter peak-and-leg-tie domain:
```
0<J<=1/8,  0<L=C0 J<=1/2,
R=delta/J>=1,  g=R+2L-2>1/50.
```
These are the inequalities (1) of A26, obtained by exhaustive outward-rounded integer subdivision of the full admissible domain, including degeneracy limits. We use them as a mathematical computational dependency. The new argument does not reselect its roots, impose a positive lower bound on J, or rely on sampling.

Any optimum on AW other than a peak-leg node has B as its unique support vertex on the far-side nonbase line. This follows by the normal-track ordering: in the lift between the preceding cyclic relabeling of T and T, the opposite far support is either B or W, or WB flush. The last two possibilities make W a triangle vertex (endpoint-only contact or the diameter barrier). The other nonbase support is on the near truncation path (possibly a whole edge); let Q be its stationary weighted contact from the fixed-base subgradient. The left angle alpha at the A end is smaller than the acute polygon angle at A, since no complementary minimum shares the leg OA. In particular with x=tan(alpha/2), y the right base half-tangent,
```
0<x<1/U<5/8,  xy<1.
p=height(Q)=2 y x²/(1+x²), J=2 x y²/(1+y²).
```
Here U is the peak apex half-tangent, with U²>13/5.

The point Q lies in the wedge bounded by OA and OB and on the inner side of OA. In the AW coordinates, this says Q_x>=C0 p. Equality is not required: the near contact can be the new vertex K, or a stationary convex combination of endpoints of either near edge.

## 3. Weighted low-D exclusion on a far base

Let m=xy and z=1/y. The triangle's base length is 1-m. Its right endpoint has abscissa Y+m cos(beta), and the left endpoint is 1-m to its left. The stationary contact Q is distance m from the left endpoint on the left side, even when it is a weighted contact on a flush edge; this follows from p=m sin(alpha) and the side-line equation. Consequently
```
Q_x=-delta + m(1+cos(alpha)+cos(beta)).
```
Combining Q_x>=C0 p with x=J(1+z²)/2 yields the **inequality**
```
R <= z + (1+z²)/(2z) * (1-x²-2C0 x)/(1+x²).       (A)
```
A26 derived equality for a singleton contact on OA. The inequality is the correct extension to every weighted near contact in the wedge.

Suppose this minimum has D=(1+x²)(1+y²)<4 and (1+x²)y²>=1. Then z>1/sqrt(3), z²<=1+x², 1+z²<12/5, x<6J/5<=3/20, and z<81/80. Multiplying the difference of the two sides of (A) by the positive 2z(1+x²), substituting x=J(1+z²)/2, gives
```
P(z)=2zR-1-3z²
 +(J/2)²(1+z²)²(2zR+1-z²)+L(1+z²)² <=0.
```
This is exactly A26's polynomial, but with <=0 rather than equality. Its proof of positivity is unaffected. For completeness, the middle term is nonnegative since R>=1 and 0<z<81/80. The other terms equal
```
2zg+(1-z)(3z-1)+L(z-1)(z³+z²+3z-1).
```
If z<=1, use L<=1/2 and z>1/sqrt(3) to bound the last two terms below by (1-z)²(z²+2z-1)/2>=0. If 1<=z<81/80, the last L term is nonnegative and the expression exceeds 1/25-(1/80)(163/80)>0. Thus P(z)>0 in both cases, contradicting (A).

We have proved the strict inequality
```
D<4  ==>  (1+x²)y²<1                             (B)
```
for every complementary far-base optimum, including double-flush minima with weighted near contact. Reflection handles WB.

## 4. A low-D far minimum is the only minimum on its label

Suppose a far label has a minimum (x,y) with D<4 and another minimum (X1,Y1). Their unique opposite far contact B is the same. Both left angles have half-tangent <1/U<1. The constant-sign lemma and D-product imply x<y: otherwise both minima would have both base angles acute and D<4. By strict D order the other minimum has X1<x and Y1>y (its D exceeds 4). Put k=Y1/y>1. Right stationarity gives
```
X1=x(1+k²y²)/(k²(1+y²)).
```
Use the stationary weighted left support expression f_Q of the first minimum as a global lower bound at the second, rather than assuming Q is an endpoint of the second near edge. The right support expression is the same g_B at both. Subtract the zero equations f+g+2xy-2=0, using stationarity to combine the right term and bilinear term. Since f_Q<=f at the second minimum, this gives
```
p(1/X1-X1-1/x+x)+2J(1/Y1-1/y) <=0.
```
The exact factorization is
```
-2xy(k-1)² [ k²((1+x²)y²-1)-2k+x² ]
 / [ k²(1+x²)(1+y²)(1+k²y²) ] <=0.
```
All omitted factors are strictly positive. It follows that
```
(1+x²)y² >= 1+(2k-x²)/k² >1,
```
contradicting (B). This proves exclusivity of any low-D far occurrence. In contrast with A26's earlier shared-singleton proof, the new argument requires neither a smooth first zero nor a shared near contact at the second zero.

## 5. All far labels have a low-D occurrence

In the two-cut saturation case every complementary component is a zero-excess path, with exactly one one-flush endpoint and all other nodes double. This follows from the incidence identity i-e=t-1, equality t=e, and absence of triples. A singleton cannot be an interior node. The flush labels of any complementary double are one far and one near; their common apex is acute. Indeed in normal coordinates C=pi+r, D=pi+s, with 0<r<t<s<b, and any near label beta lies in (0,b). The common apex for C,beta has angle beta-r>0, for D,beta has angle s-beta>0; both are less than b<pi/2.

Start a complementary path at its one-flush endpoint and traverse toward its other end, reversing cyclic order if necessary. On the first shared link D strictly increases from the singleton's value <4. A + to - transition is impossible: both products at the transition would exceed four by pair comparison, forcing the common apex of its two flush sides to be obtuse. The sign cannot change within a repeated label block. Therefore D increases on every link. At each double its incoming shared label has D>4 (strict increase and product >=16); its other flush label has D<4, since the common apex is acute and the obtuse angle causing the incoming high D is not on the other base. Every label, except the singleton's label, first appears as that other label at a double: by contiguity it cannot have been used earlier without also occurring in the preceding node, contrary to two-fixed-side uniqueness. So every label has a low-D occurrence.

By Section 4, each far label occurs only once. There are four complementary minima, exactly two of which use a far label. The remaining two use only near labels. They cannot both be on one near label by one-flush uniqueness, and no double can have both near labels (same normal track). Hence both near labels have a one-flush optimum.

A far double sharing a near label with its singleton has D>4 on that near base, so its non-common base angle is obtuse. The D-far common apex is on one end of the near base and the C-far common apex on the opposite end. Thus if both far doubles shared the same near label, their signs of the difference of base angles would be opposite, contradicting the constant-sign theorem. This completes the theorem.

## 6. Exact remaining contact assignments

For clarity use normal labels 0,ell,m,b,C,D in cyclic order, with 0<ell<m<b. In the lift between T^- and T, a complementary triangle has normals (alpha,beta,gamma), with beta in (0,b), alpha in (t-pi,0), gamma in (b,pi+t). The far D optimum has alpha=D-2pi, gamma<C; the far C optimum has gamma=C, alpha>D-2pi. Thus D precedes C. A near singleton before D has unique nonbase contacts W,B; between D and C it has A,B; after C it has A,W. (If both nonbase supports were W, endpoint-only contact would fail.) If a D double shares a near label, its singleton follows the double by the fixed-base constant-sign order, and if a C double shares a near label, its singleton precedes it. Both lie between the far optima in that case.

The A15 opposite-near contact exclusion applies unchanged to a far singleton whose near contact lies on the wrong leg (A0 or B0): the other far contact is fixed and the near endpoint is at depth at most the peak extouch. The extra vertex does not affect that two-contact inequality. Thus the far D singleton cannot have B0 as its near contact and the far C singleton cannot have A0. The new vertex K remains a possible near contact for either. In particular the ell singleton has contacts W,B or A,B, while the m singleton has A,B or A,W. The exact support/stationarity system now only involves these contact pairs, the two far branches (unique or weighted), and the two stable leg-tie roots. We have not excluded these remaining systems or exhibited a seven-shape solution.

## Reproduction and limits

The [exact symbolic and finite incidence checker](../sims/weighted_far_hex6.py) verifies the five rational identities used in (A), (B) and the weighted comparison, and enumerates the abstract four-node zero-excess patterns before and after the far exclusivity step. Its local Python/SymPy execution passed 70 ordered configurations, 26 after far-label exclusivity; the enumeration is a check of the combinatorial reduction, not a geometric existence test. The exact A26 continuum verifier remains an explicit dependency. No full Lean formalization, independent review, seven-minimum exclusion, or new original count is asserted.
