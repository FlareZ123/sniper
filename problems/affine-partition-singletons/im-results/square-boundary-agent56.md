# Exact square-field boundary and a short analytic proof of the sharp congruence threshold

Agent 56, 2026-12-06. Author-level companion to #4098, no additional original count.

## Theorem

Let q be a prime power, d>=1, m>=1, q>=m^2. Suppose H subset AG(d,q) has mq points and in every parallel hyperplane class all intersection counts are congruent modulo q.

* If q>m^2, H is a disjoint union of m complete affine lines.
* If q=m^2 (m>=2), either the same conclusion holds, or H is an affine image of the subfield cube F_m^3 inside an affine 3-space over F_q. More precisely H=x0+F_m v1+F_m v2+F_m v3 for three F_q-linearly independent vectors vi.

Conversely both types satisfy the required congruences, and the cube type is line-free. Thus the previous [optimal residue threshold](optimal-residue-threshold-agent56.md), blob 32f3beefe02d32eb65fb4a2c0f703e3e80138822, is complemented by the exact equality classification, including all ambient dimensions. This new proof also eliminates its heavy-negative-plane case and every finite arithmetic check.

**Partition consequence.** For every q>=5, a positive singleton count in an irreducible affine vector space partition satisfies

    h >= q (1+floor(sqrt(q))).

For nonsquare q this is the previous bound. For q=m^2>=9 the new equality case is impossible by a degree-3(m-1) polynomial moment (Section 6). Combine with A6's 4q bound for q>=7 and exact minima 6,8,15 for q=3,4,5. The square-field q=4 exception is genuine, since eight holes are attainable. No assertion is made that the lower bound is attained for larger q.

The core new estimate is that the total signed defect after subtracting up to m near-full lines is at most ell(m-1), rather than ell(m-1)+C(ell,2). Coplanar partner lines consume the available pencil excess and pay for their intersections. This is the reason no finite case search is needed.

Credit A6's dimension projection, A56's dual mass theorem and A72's concurrent weaker q>=2m^2+2 signed residual theorem. A6 already proved the q=9 cube classification in AG(3,9) and the corresponding partition moment obstruction; the result here is uniform and extends exact structure to all ambient dimensions. The classical Baer subplane theory is not novel (see e.g. [GAP FinInG Chapter 14](https://gap-packages.github.io/FinInG/doc/chap14.html)); we prove the needed coordinate characterization below. Classical maximal partial spread lower bounds also apply to A30's distinct-direction subclass, not directly to these arbitrary congruence sets. Independent review and scoped external priority remain open.

## 1. Reduction and incidence formulas

Removing a complete line preserves all congruences, since it meets a parallel hyperplane class in one point per hyperplane or q points in one and zero elsewhere. Induct on m, using q>(m-1)^2 after the first removal. For m=1 the set is a line: every hyperplane containing two H-points contains all q of H, and their intersection is the line (d=1 is immediate). We therefore study line-free H with m>=2.

We recall the dimension-reduction count of A6. Put N=mq. In dimension at least 4 a one-dimensional projection kernel can cause collisions for at most C(N,2) directions. If an injective projection creates a full line, its inverse image is an affine plane containing exactly q H-points, not all collinear. A maximal k-secant, 2<=k<=q-1, and an off-line point give at least k+1 pair directions, so at most q-k kernel directions within that plane avoid collisions. There are at least C(q,2)(q-k)/3 noncollinear triples in the plane; every such triple determines a unique plane. Hence the number of extra bad directions is at most 3C(N,3)/C(q,2).

For q>m^2 the sum of these bounds is <q^3: the first is <q^3/2, the second is <=m^3 q^2/(q-1)<=m q^2<=q^3/2. For q=m^2,m>=3 the first is still <q^3/2 and the second is <q^3 m/(m^2-1)<=3q^3/8. For m=2,q=4 the respective bounds are 28 and 28, less than q^3=64 in sum. Thus there exists an injective projection preserving line-freeness in every dimension >=4, since the total direction count there is at least q^3+q^2+q+1. Hyperplane congruences are preserved by preimage. Iterate to dimension 3; lower dimensions embed into AG(3,q), preserving the congruences. We first prove the theorem in AG(3,q) and then recover full equality structure upstairs.

For each normal direction u let r_u in [0,m] be the common least residue of its parallel plane class, and write

    h_P=|H intersect P|=r_u+q k_P,  k_P>=0;
    w_u=m-r_u, W=sum_P k_P=sum_u w_u.

From [dual direction mass](dual-direction-mass-agent56.md), or by counting the q^2+q+1 planes through a point and q+1 planes through a line,

    W=m+qs,
    sum_{P contains x} k_P=s+q 1_H(x),
    sum_{P contains L} k_P=|H intersect L|+t_v,
    t_v=(sum_{u(v)=0} w_u-m)/q >=0.

Here v is the line direction and an empty parallel line exists because N<q^2. Put e=s-m>=0 (from T>=0 below and m<q). Projective point-line incidences give

    T=sum_v t_v=(q+1)s-mq=m+(q+1)e,
    sum_{v:u(v)=0} t_v=e+w_u,
    sum_v t_v(t_v-1)=e(e-1)+sum_P k_P(k_P-1).         (1)

For completeness, the second-moment identity follows by expanding the plane square sum:

    sum_P h_P^2=(q+1)(mq)^2+q^2 mq.

Summing the class expansions q m^2-q w_u^2+q^2 sum_class k_P^2 gives
q sum_P k_P^2 = sum_u w_u^2 +m q^2-m^2.
The projective line sums e+w_u have squared sum T^2+q sum_v t_v^2, so sum_u w_u^2=m^2-q e^2+q sum_v t_v^2. Substitute and subtract the first moments to obtain (1).

## 2. Long-line exclusion, with no computational branch

Call L long if r=|H intersect L|>m. Every plane through it then has >=q points, and the pencil total mq+qr implies r>=q+1-m. Its deficiency d_L=q-r lies in [1,m-1] because H is line-free.

Suppose some long line exists. Choose ell=min(m, number of long lines) distinct long lines, and let d_i be their deficiencies. We claim the number c_i of other selected lines coplanar with L_i is at most 2(m-1-d_i).

Indeed consider a plane through L_i containing s>=1 other selected lines, s<=ell-1<=m-1. Each of the other lines contributes at least q-m points of H off L_i, and any pair of these sets overlaps in at most one point. Hence

    h_P-q >= s(q-m)-d_i-C(s,2).

For m>=4 and q>=m^2 this is >=s q/2, since

    s(q/2-m-(s-1)/2) >= s (m-1)(m-2)/2 >= d_i.

For m=3,q>=10 the same bound follows directly for s=1 and s=2 (the left side is >=2 and >=3 respectively). For m=2, all long lines have d_i=1 and their pencil total is q(q+1), so all planes through them have exactly q points; any other long line in such a plane would create at least 2q-3>q points, impossible for q>=4. Thus c_i=0. For m=3,q=9, a line with d_i=2 similarly has all planes through it of size q, and cannot be coplanar with any other long line (union size at least 13>9), so c_i=0. A line with d_i=1 has at most two other selected lines anyway, so c_i<=2. This establishes the claim in every case: for m>=4 and m=3,q>=10, sum the plane excesses h_P-q through L_i, whose exact total is q(m-1-d_i); each coplanar partner is counted once in that pencil. Each group of s partners costs at least s q/2.

Define the signed residual

    f=1_H-sum_{i=1}^ell 1_{L_i},
    n=m-ell, total f=nq.

Its positive values are precisely +1 on A=H outside the chosen lines. Let B be its total negative mass and P0=|A|=nq+B<=mq. Missing incidences contribute sum_i d_i. Duplicate incidences at H-points contribute at most one per intersecting pair (if j lines contain a point, j-1<=C(j,2)). Every intersecting pair is coplanar, hence

    0<B<=sum_i d_i+(1/2)sum_i c_i
         <=ell(m-1).

The strict positivity is because every chosen line misses a point of H. In particular

    B+n+1 <= ell(m-1)+(m-ell)+1 <= m^2-m+1 < q.

The signed plane masses S(P)=sum_{x in P} f(x) still satisfy parallel-class congruences. If some plane has negative mass -a, all negative planes in its class have that mass because B<q. If there are b such planes then ab<=B and every other plane has mass >=q-a. Thus nq >= (q-b)(q-a)-ab=q(q-a-b), forcing q<=n+a+b<=n+ab+1<=n+B+1, contradiction. All plane masses are nonnegative.

Write S(P)=r'_u+q k'_P, r'_u in [0,n], k'_P>=0. As in Section 1, W'=sum k'_P=n+q s' and sum_{P contains x} k'_P=s'+q f(x). At a negative point, s'>=q and W'>=n+q^2. If n=0 all plane masses vanish, already impossible. Otherwise all long lines have been selected, so every line containing a pair of A-points has f(L)<=|H intersect L|<=m. Its pencil sum of k'_P is <=n+f(L)<=n+m. Every k'_P>0 plane contains at least q A-points. Counting weighted A-pairs gives

    W' C(q,2) <= (n+m) C(P0,2)
                <= (2m-1) C(mq,2).

But C(mq,2)/C(q,2)=m(mq-1)/(q-1)<m^2+1 when q>=m^2, and
(2m-1)(m^2+1)<m^4<=q^2 (since 2m-1<=m^2-1). Contradiction. Thus **every line in a line-free H has at most m points**, even at equality.

## 3. Weighted pair slack and exact equality

With all lines short, let

    F=sum_P k_P C(h_P,2) >= W C(q,2).

Every H-pair contributes r+t_v<=m+t_v, and the sum of C(r,2) over parallel lines in direction v is <=(m-1)mq/2. Hence

    W(q-1) <= m^2(mq-1)+m(m-1)T,

which after W=m(q+1)+qe, T=m+(q+1)e gives

    m[q(q-m^2)-(m-1)^2]
       + e[q(q-1)-m(m-1)(q+1)] <=0.                 (2)

For q>m^2 both bracketed expressions are strictly positive, as in the previous theorem. This excludes every line-free H and gives the first assertion by induction.

For q=m^2, the left side in (2) is exactly m(m-1)^2(e-1), hence e<=1. We show e=0 impossible. In that case T=m, so at most m directions have t_v>0. If a rich plane k_P>0 had h_P=q=m^2, then in every direction in that plane with t_v=0 all q parallel lines within it must meet H: an empty such line would have pencil sum k=0, contrary to k_P>0. They therefore each have exactly one H-point. Every pair of H-points in this plane would have a direction among the at most m positive t_v directions. At an H-point these directions account for at most m(m-1)<m^2-1 other H-points, impossible. Every rich plane consequently has h_P>=q+1, and the lower bound on F improves to W(C(q,2)+q). The slack of (2) at e=0 is only m(m-1)^2 in the normalization by q/2, whereas the improvement adds 2W=2m(q+1)>m(m-1)^2. Contradiction.

Thus e=1 and all inequalities in the weighted pair bound are equalities. In particular:

1. Every plane with k_P>0 has exactly q H-points, so r_u=0 and k_P=1 there. Every normal class either has w_u=m (m occupied q-point planes and the rest empty) or w_u=0 (all q planes have m points).
2. Every line through a pair of H-points contains exactly m H-points.
3. By (1), sum t_v(t_v-1)=0, so each t_v is 0 or 1. The support D={v:t_v=1} has q+m+1=m^2+m+1 projective points, and each projective line meets D in 1 or m+1 points.

The pair directions all lie in D. If a pair lay on a line L of direction v with t_v=0, the defining formula for t gives sum_{u(v)=0} w_u=m. Since w_u is either m or 0, exactly one such normal can have rich planes. Each normal contributes at most one plane through L and each k_P<=1. So the pencil sum of k is <=1, whereas the pair line has m>=2 points and its sum must equal m+t_v=m. Contradiction.

## 4. The projective support is a Baer subplane, and H is a cube

In PG(2,q) the set D of size m^2+m+1 meets every line in 1 or m+1 points. A secant of D is a line with m+1 points. Two secants must meet in D: if their intersection x were outside D, the q+1 lines through x partition D, each with at least one point, and the two secants give at least 2m extra points. This exceeds |D|=q+1+m. Every pair of D-points determines a secant, and every two secants meet in D. There is a quadrangle (take a noncollinear triple; its three sides contain just 3m D-points, fewer than |D|). Thus D with its secants is a projective subplane.

Here is the coordinate argument, avoiding any external structure theorem. Normalize a quadrangle of D to the projective points (1:0:0),(0:1:0),(0:0:1),(1:1:1). In the affine chart z=1 let S={a:(a,0) belongs to D}. Then |S|=m and 0,1 in S. Using the two axis infinity points and the diagonal y=x, the intersections of D-lines show that the y-axis coordinate set is also S, and the affine part of D is precisely S x S. The diagonal direction at infinity belongs to D, so the slope-one line through (a,b) intersects the x-axis at (a-b,0); this proves closure of S under subtraction. The line through the origin and (1,b) intersects x=a at (a,ab), proving multiplication closure. Finiteness and 1 in S give multiplicative inverses for nonzero elements, hence S is the unique subfield F_m of F_q. The infinity points are its slopes and the vertical point. Thus D=PG(2,F_m) in these coordinates.

Use the same linear coordinate change on AG(3,q), and translate an H-point to 0. Every nonzero x in H has a direction in D (a pair with 0), so x=lambda v for v in F_m^3 nonzero. If y=mu w in H has a different direction, then x-y has direction in D. The two independent subfield vectors v,w admit F_m-linear coordinate functionals selecting their coefficients (extend to a basis); it follows that lambda/mu lies in F_m^*. Therefore any two nonzero H-points in different directions have the same scalar class mod F_m^*. For points in the same direction compare with a third point in another direction, which exists since |H|=m^3>q. All H-points belong to one scalar copy lambda F_m^3, and their cardinality gives equality. This proves the claimed cube classification in dimension 3.

## 5. Recover the exact equality structure in every dimension

The projection argument alone yields a cube image, sufficient for the partition obstruction. A witness-preserving version gives the stronger exact original structure.

First H spans at least 3 dimensions over F_q, because otherwise its affine embedding into AG(3,q) would be a line-free cube contained in a proper affine subspace, impossible. Choose affine-independent x0,x1,x2,x3 in H and set

    C=x0+span_{F_m}(x1-x0,x2-x0,x3-x0),

a set of m^3 points. If H is not C there is a point p in H outside C. At each reduction from dimension d>=4 choose a one-dimensional kernel direction avoiding the following:

* collisions on H and created full lines (the bounds in Section 1);
* the F_q-span of the three chosen difference vectors, at most q^2+q+1 directions;
* every direction p-y for y in C, at most m^3 directions.

The first two conditions keep H line-free and the chosen four points affine independent; the last ensures the image of p remains outside the F_m-affine span of the images of the four points. For m>=3 the first and third bad-direction bounds sum to less than q^3, since

    C(mq,2)<q^3/2,
    3C(mq,3)/C(q,2)<q^3 m/(m^2-1)<=3q^3/8,
    m^3=q^3/m^3<=q^3/27.

For m=2 the rough sum is 28+28+8=64=q^3, but it is strict: if a collision-free projection creating a full line exists, a plane with four noncollinear H-points has six pairs and only five directions, so the collision-direction bound decreases by at least one. If no such projection exists the extra bound 28 is unnecessary. Hence in every case adding q^2+q+1 still leaves fewer bad directions than the ambient count. A valid kernel exists at every step.

Eventually AG(3,q) contains a line-free image H, hence a subfield cube by Section 4. The four images are F_q-affine independent, hence also F_m-affine independent, and their F_m-affine span is the entire cube. This contradicts the surviving witness p outside it. Thus H=C, as asserted. This also proves there is no line-free equality case in dimensions below three.

## 6. Consequences, verification and scope

The converse is immediate for disjoint complete lines. For a cube, the restriction of any F_q-linear functional to the F_m-coordinate cube is F_m-linear of rank 0,1,2. Its affine fiber profile consists of one fiber of size m^3 (rank 0), m fibers of size m^2=q (rank 1), or q fibers of size m (rank 2). These satisfy parallel-class congruence. Any F_q-line through two cube points meets the cube in exactly m points, so it is line-free.

Singletons of any affine partition satisfy the congruences and their number is a multiple of q. An irreducible singleton-bearing partition cannot contain a complete singleton line. In addition every hole set H of such a partition has zero finite-field sum of every polynomial of total degree <q-1, since each positive-dimensional block can be decomposed into lines and all such polynomial sums vanish on a full affine line (including constant terms). The same is true of the full affine space. On an affine subfield cube in suitable affine coordinates the polynomial X^(m-1)Y^(m-1)Z^(m-1) has sum (-1)^3=-1, nonzero in F_q. Its degree 3(m-1)<m^2-1=q-1 for m>=3. This excludes the equality obstruction for q>=9 square and proves h>=q(1+floor(sqrt(q))) for q>=5 (with q=4 separate). This generalizes A6's degree-six q=9 argument; projection or affine coordinate extension preserves polynomial degree.

[SharpSquare56.lean](../sims/SharpSquare56.lean), blob e8411973ce111cb7ff09604291094a66d9cc1903, kernel-checks four universal integer lemmas: coplanar partner excess, improved defect, pair/square gap at equality, and e<=1. Lean 4.36.0-rc2 PASS, only propext and Quot.sound. Prior [SmallCongruenceSets56.lean](../sims/SmallCongruenceSets56.lean) (negative plane arithmetic and strict-q short gap) also applies. No finite search is needed by this proof. The incidence argument, equality characterization and projection witness are analytic, not fully Lean formalized. This is a new uniform structural companion, not an additional solved original count. Request independent review.
