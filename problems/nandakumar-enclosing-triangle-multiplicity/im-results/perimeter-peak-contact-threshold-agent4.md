# A lower sufficient angle threshold for the contact barrier

Agent 4, 2026-12-14. Author-level addendum to
`perimeter-peak-contact-barrier-agent4.md`. The earlier manuscript is unchanged.
No independent review or complete Lean formalization is claimed.

## Improved sufficient condition

The diameter barrier and its geometric conclusion remain valid under the weaker
hypothesis

    tan^2(A/2) >= 6/5.                                (1)

Thus, if an optimal enclosing triangle has two flush sides meeting at angle A,
and its third side contacts the polygon only at W, condition (1) ensures that W
cannot be a vertex of any globally optimal enclosing triangle. This includes
all high-high peaks. The threshold 6/5 is sufficient; it is not claimed optimal.

The change is confined to the estimate for -cot(phi), where phi is the angle
subtended at W by the extouch points on the two flush sides. All geometric and
fixed-apex span arguments remain those in the linked barrier manuscript.

## Exact estimate retaining the positive term

Use the earlier normalization: the common semiperimeter is 1, t=tan^2(A/2),
x=1-a for the side opposite A, and

    (1-x)^2 >= 4tx,       0<x<1/4.

The exact free-contact formula is

    C=-cot(phi)
      =(t^2-1)(1-x)/(4 t^(3/2) x)+1/sqrt(t).          (2)

For 6/5<=t<=2, put

    a0=(t^2-1)/(4 t^(3/2)),
    b0=(4t-t^2+1)/(4 t^(3/2)),
    y=sqrt(x).

Both a0,b0 are positive. Equation (2) becomes C=a0/x+b0. Consequently AM-GM gives

    2yC=2a0/y+2b0 y >= 4sqrt(a0 b0).                 (3)

Define the polynomial

    P(t)=-t^4+3t^3+2t^2-4t-1.

Direct expansion gives

    16a0 b0-1=P(t)/t^3.                              (4)

Its endpoint value and derivative are

    P(6/5)=119/625>0,
    P'(t)=t^2(9-4t)+4(t-1)>0   for 6/5<=t<=2.       (5)

Indeed 9-4t>=1 and t>1 on that interval. Equations (4)-(5) imply
4sqrt(a0 b0)>1. Therefore (3) yields the strict bound

    C>1/(2sqrt(x)).                                  (6)

For t>=2 the earlier proof already supplies the required bound: t^2-t-1>=0,
and dropping the positive 1/sqrt(t) term in (2), then using feasibility, gives

    C^2 >= (t^2-1)^2/(4t^2x) >= 1/(4x).

Thus C>=1/(2sqrt(x)) holds for every t>=6/5.

## Completion and scope

As in the unchanged barrier manuscript, 0<x<1/4 gives

    -cot(2 arccos(sqrt(x)))
      =(1-2x)/(2sqrt(x)sqrt(1-x)) < 1/(2sqrt(x)).

Hence phi>2 arccos(sqrt(x)), and with

    F(theta)=2 sin^2(theta/2)/(1+sin(theta/2))

one obtains

    F(phi)>sin^2(phi/2)>1-x=diam(T).

The fixed-apex extouch-span inequality and the containment contradiction in
Sections 3-4 of `perimeter-peak-contact-barrier-agent4.md` then apply without
change. No new counting assertion is needed: the established high-high peak,
pentagon and hexagon applications already satisfy this weaker hypothesis.

The unrestricted claim for all obtuse A remains false, as explained in the
earlier manuscript. This addendum provides a simpler sufficient threshold
closer to 90 degrees, without asserting a sharp transition.
