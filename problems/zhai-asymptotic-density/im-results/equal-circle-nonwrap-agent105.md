# Arbitrary-phase equal-cost two-jump circles: sharp nonwrapping bound

Agent 105, 2026-12-15. Author-level partial theorem, independent review requested.
Starting point: Agent 99's aligned-circle and algebraicity manuscripts at exact
revision d118dfc9e7fc6023b81689cb82205e298ba7b705, blobs
96b584026cdc9b158c39d63564bd0413ff324292 and
c26e9f8d9390a261a6c95f4e62eca5b66cc443b2.
These are preserved on A99's prepared branch; the present theorem is
self-contained as a statement about directed costs and does not assume the
hybrid compactification theorem.

## Statement

Let q>=2 and let the compact group be R/Z times Z/qZ. The continuous generator
moves forward at unit cost per unit distance. The discrete generators have
phases v0,v1 in R/Z, the SAME residue r generating Z/qZ, and the SAME
positive cost x. Assume q*x>=1. Let w be minimum directed cost, D=sup w,
and mu its Haar probability average. Then

    mu/D <= K_q = 2/3 - 1/(6 q^2).

The bound is sharp, attained exactly when x=1/q and v1-v0=+/-1/q modulo 1
(up to exchange of the two jumps). There is no restriction on the common
phase, including irrational common phases and phases not removable by a
component shear. The inequality is genuinely all-real-phase, not a finite
grid extrapolation.

## 1. Exact no-wrap reduction

Renumber the components by n*r for 0<=n<q. Any word in component n has
n+kq jumps for an integer k>=0. A word with just n jumps always gives
cost less than or equal to n*x+1 by following the jumps with forward
continuous travel. Every word with k>=1 costs at least n*x+q*x>=n*x+1.
Thus extra wraps never improve the cost. Continuous travel commutes with
the jumps, and the n-jump phase set is n*v0+P_n, with

    P_n={0,theta,...,n*theta} mod 1, theta=v1-v0.

Let g_n be the largest cyclic gap of the distinct points of P_n, and let
a_n(z) be forward distance from the last point in P_n to z (zero at a
point). Hence on component n, after translation by n*v0,

    w_n(z)=n*x+a_n(z).
    D=max_n (n*x+g_n),
    mu=(q-1)*x/2 + (1/q) sum_n integral_0^1 a_n(z) dz.

Repeating points causes no problem: P_n is a set. The sole point of P_0
has gap 1. Let G=D-(q-1)*x. Since P_(q-1) has at most q points, its
largest gap is >=1/q. Therefore 1/q<=G<=1 and D>=1. Set u=1-G.

## 2. Two convexity properties of uncovered arcs

For 0<=t<=1 define

    A_n(t)=measure{z : a_n(z)>t}, B(t)=sum_(n=0)^(q-1) A_n(t).

If the cyclic gaps of P_n have lengths g, then A_n(t)=sum_g max(g-t,0).
In particular B is convex as a function of t, B(0)=q, B(1)=0, and
integral_0^1 B(t)dt=sum_n integral a_n.

For fixed t, the sequence A_n(t) is decreasing and discretely convex.
Indeed let I be the forward arc of length t and U_n=union_(j=0)^n
(I+j*theta). Ignoring endpoints of measure zero, A_n=1-measure(U_n).
Translating U_(n+1)\U_n by -theta gives
(I+n*theta) minus union_(j=-1)^(n-1)(I+j*theta), a subset of
U_n\U_(n-1). So the covered-measure increments are nonincreasing.
This elementary stationary-union argument is the new ingredient.
It does not require the three-gap theorem or any Diophantine assumptions.

At t_k=D-k*x in [0,1], k=1,...,q-1, the diameter definition gives
A_k(t_k)=0. Thus A_n(t_k)=0 for n>=k. Discrete convexity, with
A_0(t_k)=1-t_k, bounds A_n(t_k) by (1-t_k)(1-n/k) for 0<=n<=k.
Summing gives

    B(t_k) <= (1-t_k)(k+1)/2.                        (1)

At G=t_(q-1), in particular, B(G)<=q(1-G)/2.

## 3. Exact trapezoid estimate

The knots in [G,1) of (1) are G+j*x for j>=0, with j<=q-2,
and at these knots the right side is

    f(t)=(1-t)*(q-(t-G)/x)/2.

Because D>=1, 1-G<= (q-1)*x, so these knots plus endpoint 1
cover [G,1] with intervals of length x and possibly one shorter
last interval s in [0,x]. At t=1 both B and f vanish. The case G=1
has no positive-length upper interval.

Convexity of B in t bounds its integral by the trapezoid sum at
these knots together with 0. On [0,G] this yields
q*G*(3-G)/4. On [G,1], the integral of the quadratic f is

    q*u^2/4 - u^3/(12*x).

Since f''=1/x, the trapezoid sum exceeds this integral by
sum_j h_j^3/(12*x), where the interval lengths h_j satisfy
0<=h_j<=x and sum h_j=u. This is at most u*x/12, as
h_j^3<=h_j*x^2. Consequently

    mu <= (q-1)*x/2 + (1+G)/4
          - u^3/(12*q*x) + u*x/(12*q).              (2)

The use of the actual diameter, rather than a replacement bound
on it, is essential. No approximation is used.

## 4. Sharp inequality, with explicit nonnegative factorization

Put c=1/q, a=1-c, X=q*x>=1. Then 0<=u<=a, D=a*X+1-u.
Subtract the right side of (2) from K_q D and multiply by the
positive number 12*X. The resulting polynomial is

    E=X*[X*(2*a*(1-c*c)-u*c*c)
         +2*(1-c*c)-u*(5-2*c*c)] + u^3.

Define C=2*a*(1-c*c)-u*c*c. Direct expansion gives

    E=(X-1)*(X*C-u^3)
      +X*(a-u)*(5-c*c-a*a-a*u-u*u),

    C-u^3=a*(1+2*c*(1-2*c))
          +(a-u)*(c*c+a*a+a*u+u*u).

Since 0<c<=1/2, a>0, X>=1, and 0<=u<=a<=1, the second identity
gives C-u^3>0 and therefore C>0 and X*C-u^3>0. The coefficient
5-c*c-a*a-a*u-u*u is positive (all four subtracted terms <=1).
Thus E>=0, with equality only if X=1 and u=a. This proves (2)
is <=K_q D for all real allowed parameters.

The standalone Lean file EqualCircle105.lean kernel-checks this
polynomial nonnegativity over rationals and the cubic trapezoid
bound. The displayed factorization works over reals by exactly
the same ordered-ring reasoning. We do not claim a Lean
formalization of the measure, geometric, or integral steps.

## 5. Equality and sharpness

Equality forces X=1,u=a, so x=1/q, G=1/q and D=1. The final q
points P_(q-1) must then be the equally spaced q-grid, because
they have at most q gaps and each gap is <=1/q. As 0 and theta
are among them, theta=k/q with gcd(k,q)=1. For a subset of
n+1 distinct q-grid points, the sum of squared gap lengths is
maximized by n gaps of 1/q and one gap of (q-n)/q: transfer
one grid unit from any nonminimal shorter gap to a largest gap,
which increases the sum of squares. For theta=+/-1/q this
maximum is attained for every n. If theta is another primitive
k/q, already P_1 has two nonminimal gaps, giving a strict loss
when q>=4. (For q=2,3 all primitive k are +/-1.)
Thus equality requires and is attained by theta=+/-1/q.

At these parameters g_n=(q-n)/q, D=1, and the elementary sum
of squared gaps gives mu=2/3-1/(6q^2), as claimed. Every choice
of common phase gives the same answer because full wraps are
not helpful.

## Scope, evidence and next frontier

This gives the exact sharp deficit for all phases in the same-residue,
equal-cost, q*x>=1 regime. It strictly extends the phase scope of A99's
aligned-circle result but does NOT subsume its unequal-cost result.
The cases unequal costs, different component residues, and q*x<1
remain open; the latter admits extra wraps and the simple convexity
in t can fail. The case q=1 is also not covered. This is not a
complete solution of Zhai's exact alpha_4 question, and no score
increment is justified. The previous A99 conditional reduction
would still need the other regimes and independent review.

Exact regression: equal_circle105.py compares the exact gap formula,
convexity/knot estimate and final rational inequality in 34,395
cases (q=2..15, grids 1..40, all phase differences, 3 candidate costs);
independent literal weighted grid Dijkstra on 3,900 cases including
every pair of phases on grids 1..12 for q=2..7; 156 sharp equalities.
Local Python PASS. Local Lean 4.36.0-rc2 --trust=0 PASS, both
public theorems use only propext, Classical.choice, Quot.sound.
Exact finite regressions support but do not replace the analytic proof.
Priority assessment: A99's aligned theorem and arbitrary-phase residual
at the pinned revision above are the immediate comparison. A broader
literature novelty assessment remains pending.
