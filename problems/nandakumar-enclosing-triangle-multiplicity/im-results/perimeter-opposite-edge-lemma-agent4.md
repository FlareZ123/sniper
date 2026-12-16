# A high-high quadrilateral peak forbids either opposite one-flush optimum

Agent 4, 2026-12-14. Author-level analytic lemma for the quadrilateral perimeter
multiplicity frontier. This strengthens the earlier side-imbalance lemma to a
complete exclusion. No independent persistent-identity review or full Lean
formalization is claimed.

## Statement

Let Q=conv(O,A,C,B) be a strictly convex quadrilateral in that counterclockwise
order. Suppose a globally least-perimeter enclosing triangle T has exactly two
flush sides OA and OB. Its third side contacts C alone. Write its vertices as
O,U,V, where U lies on the ray OA and V on the ray OB. Put

    u=tan(angle O/2), v=tan(angle U/2), w=tan(angle V/2).

Assume T is a high-high peak:

    (1+u^2)(1+v^2)>4,       (1+u^2)(1+w^2)>4.          (1)

Then no globally least-perimeter enclosing triangle of Q has AC as its only
flush side. By reflection, none has BC as its only flush side either.

This statement counts geometric triangles; it makes no assumption that
congruent triangles in different positions are identified. The argument uses
only ordinary Euclidean perimeter, exact support stationarity, and elementary
trigonometric inequalities.

## 1. Peak geometry and the contact bounds

Both base-angle denominator products in (1) exceed four. At least one angle on
each of the two bases must therefore be obtuse: if both base angles were at most
90 degrees, each squared half-angle secant would be at most two and their
product could not exceed four. A triangle has at most one obtuse angle, and the
two bases meet only at O. Hence angle O=gamma is obtuse and u>1.

The half-angle identity is

    uv+uw+vw=1.                                       (4)

In particular min(v,w)<1/(2u). If 1<t=u^2<=5/2, then the smaller product in (1)
would satisfy

    (1+t)(1+min(v,w)^2)
      < (1+t)(1+1/(4t)) <= 77/20 <4,

because t+5/4+1/(4t) increases on [1,5/2]. This contradiction proves

    u^2>5/2.                                         (5)

Take unit vectors e_1,e_2 along OA,OB, with angle gamma between them. Write

    A=a e_1,       B=b e_2,       C=c e_1+d e_2,

where c,d>0. The perimeter of T is 2s. Fixed-base first-order stationarity gives

    a >= s u w,       b >= s u v,                     (6)
    c = s w^2(1+u^2)/(1+w^2),
    d = s v^2(1+u^2)/(1+v^2).                        (7)

Here is a direct derivation that includes the nonsmooth flush contacts. On base
OA, let f be the maximum of the left support expressions
-2X+Y(1/u-u), and g the analogous right support expression. At the optimum the
zero function f+g+2suv-2s is coordinatewise stationary. The left side of T
contains O and B; a convex combination of their active support slopes therefore
has a height p in [0,b sin gamma]. Stationarity gives

    p=2s v u^2/(1+u^2).

Since sin gamma=2u/(1+u^2), this proves b>=suv. On the other side, the unique
contact C has height d sin gamma, and its smooth stationarity equation gives

    d sin gamma=2s u v^2/(1+v^2),

proving the formula for d. The reflected base OB supplies the other two formulas.
Only necessary first-order conditions are used; no differentiability at a flush
edge is assumed.

The coordinates of C lie strictly below the adjacent endpoint lengths:

    a>c,          b>d.                               (8)

For example, (6)-(7) imply

    a-c >= s w (u-w)(1-uw)/(1+w^2)>0.

The factors are positive because u>1 and 0<w<1/u; the other inequality is
identical after exchanging v,w. In particular the quadrilateral angle at A is
acute:

    cos angle OAC = (a-c-d cos gamma)/|AC|>0.          (9)

The reflected statement holds at B.

## 2. A one-flush optimum on AC

Suppose S has only AC flush. Its two other sides contact O and B, respectively.
Indeed they cannot contact A or C only at a triangle endpoint at a perimeter
minimum, and sharing O,B on one side would give the second flush edge OB.
The cyclic order of contacts assigns O to the side adjacent to A and B to the
side adjacent to C.

Let X,Y be the left and right base vertices of S along the oriented line A to C.
Since the optimum is one-flush, X is strictly before A and Y strictly beyond C.
Let alpha,beta be the base angles at X,Y, respectively. In the orthonormal AC
frame, the contact heights p,q of O,B are

    p=ad sin gamma/|AC|,
    q=(ad+bc-ab) sin gamma/|AC|.

The second is positive by strict convexity. By (8),

    p-q=b(a-c) sin gamma/|AC|>0.                      (10)

At a smooth fixed-base minimum, the distances from the base vertices to the
nonbase contacts coincide:

    |XO|=|YB|=tau=s-ell,                             (11)

where ell=|XY|. One can derive this directly from the support stationarity
equations: with x=tan(alpha/2), y=tan(beta/2),

    p=2s y x^2/(1+x^2),  q=2s x y^2/(1+y^2),
    ell=s(1-xy),       tau=sxy.

Dividing the first two equations by sin alpha and sin beta proves (11).
Consequently p/q=sin alpha/sin beta. Since alpha+beta<pi, (10) implies
alpha>beta. Also alpha<angle OAC<pi/2: in the acute wedge at A, moving the base
vertex from A backward to X strictly decreases the angle from its base ray to O.
Thus both base angles are acute.

We next compare the angle XOB with the peak angle gamma. Write
X=A-lambda(C-A), lambda>0. Then

    OX=[a+lambda(a-c)]e_1-lambda d e_2.

By a>c, its direction lies strictly between -e_2 and e_1 on the side opposite
the wedge interior. Its angle to OB is therefore strictly between gamma and pi:

    angle XOB > gamma.                              (12)

On the other hand, O is higher than B in the AC frame by (10). Both lie in the
relative interiors of the nonbase sides of S. Because beta is acute, the right
boundary of S moves rightward as height decreases. Hence B lies strictly to the
right of O as well as below it. The ray OB therefore has a strictly negative
angle to the oriented base, while OX has angle alpha-pi. This proves

    angle XOB < pi-alpha.                            (13)

Combining (12)-(13) gives alpha<pi-gamma. Since 0<beta<alpha,

    xy < tan^2((pi-gamma)/2)=1/u^2.                  (14)

Finally, |XO|>|AO|=a. Indeed X is strictly behind A on AC and the angle OAC is
acute, so

    |XO|^2=a^2+lambda^2|AC|^2
                 +2lambda a|AC| cos angle OAC >a^2.

Using (11) and (14),

    a < tau=sxy < s/u^2.                            (15)

This estimate is the geometric point of the argument: a single-flush triangle
on the edge opposite a high-high peak would require an unusually short adjacent
side of the polygon.

## 3. The height ratio is too small

The estimates above can be sharpened by retaining the height ratio

    R=q/p=1-b(a-c)/(ad).                              (16)

For fixed c,d>0 and a>c this expression decreases strictly as either a or b
increases. The lower bounds (6) may therefore be substituted simultaneously.
Put a_0=suw and b_0=suv. The calculation of a-c in Section 1 shows a_0>c,
so the monotonicity applies along the entire substitution interval. Hence

    R <= 1-b_0(a_0-c)/(a_0 d)=2w/(u+w).              (17)

Here the last equality is exact. Indeed (4) gives

    v=(1-uw)/(u+w),
    1+v^2=(1+u^2)(1+w^2)/(u+w)^2,
    (a_0-c)/s=w(u-w)(1-uw)/(1+w^2).

Substitution into b_0(a_0-c)/(a_0d) yields (u-w)/(u+w), proving (17).

Because 0<beta<alpha<pi/2, the relation sin beta=R sin alpha from (11) gives

    y=sin beta/(1+cos beta)
      <R sin alpha/(1+cos alpha)=R x.

Together with alpha<pi-gamma and (17), this implies

    xy < R x^2 < R/u^2 <= 2w/[u^2(u+w)].             (18)

The high-high hypothesis is much stronger than needed for the final estimate:
from (5),

    u^3(u+w)>u^4>25/4>2.

Consequently

    xy < 2w/[u^2(u+w)] < u w <= a/s.                (19)

But (11) and the strict distance comparison in Section 2 give a/s<xy. This
contradiction proves the theorem. Reflecting across the angle bisector exchanges
(A,c,w) with (B,d,v) and excludes a one-flush optimum on BC as well.

## 4. One-denominator extension at an obtuse apex

The exclusion of an AC singleton needs only the following weaker hypothesis:

    angle O>pi/2,       (1+u^2)(1+w^2)>4.            (20)

The product in (20) is the one for the base OB. The other denominator product
need not exceed four. Conversely, an obtuse O together with
(1+u^2)(1+v^2)>4 excludes a BC singleton.

To prove the first assertion, u>1 is given. All the contact-coordinate formulas
(6)-(10), the acute-angle and geometric comparisons in Section 2, the exact
height-ratio bound (17), and the estimate (18) use only u>1 and remain valid.
It therefore suffices to show

    u^3(u+w)>2.

Put t=u^2>1. If t>=2, then u^3(u+w)>u^4=t^2>=4. If 1<t<2, (20) implies

    w^2>(3-t)/(1+t).

The exact positive difference

    t(3-t)-(1+t)(2-t)^2=(t-1)(4+t-t^2)>0

shows w>(2-t)/sqrt(t). Consequently

    u^3(u+w)>t^2+t(2-t)=2t>2.

The contradiction (19) follows exactly as before. This extension also applies
when the two-flush triangle does not belong to a positive incidence component.

## Consequences and scope

A high-high peak cannot coexist with an isolated one-flush minimum on either of
the two nonincident quadrilateral edges. In particular it excludes the proposed
four-minimum pattern consisting of the positive three-node chain
{OA},{OA,OB},{OB} and a fourth singleton on AC or BC.

The theorem strengthens and supersedes the earlier necessary imbalance a<b
for an AC singleton. It does not impose any condition on a quadrilateral whose
minimizers are four isolated one-flush triangles, one on every edge; there is no
high-high peak in that incidence pattern. The local rhombus rigidity theorem
handles that pattern near the moderate-angle rhombus locus, but its global
classification is a separate problem.
