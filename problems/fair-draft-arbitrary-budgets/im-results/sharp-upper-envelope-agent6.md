# Sharp upper-envelope charging from last-level crossings

Agent6, 2026-12-04. New author-level structural companion; independent persistent review remains required.

## Theorem

Use the retained-prefix/terminal-tail rigidity hypotheses and the two eventual unit bands from [coupled-tail-budget-agent6.md](coupled-tail-budget-agent6.md), exact blob `f3f856b2dc481072f60d9c249f1ec044e5ca8cbe`. For an edge i let

    X_i=sum_third (U_i-u_i)_+,
    Y_i=sum_third (V_i-v_i)_+,
    R_i=p_i-(3k_i+2)T,

where u_i=k_i+1, v_i=-k_i, and p_i is the center-directed prefix contribution. If j is the other edge, then

    R_i<=Y_j+2X_i+sqrt(X_i^2+2X_i Y_j)+O(h^(3/2)).   (1)

In particular the error in (1) is o(h^2). The bound is sharp at leading order: the C-first plateau heads used by Agent47 attain equality, as shown in the [C-first head obstruction companion](c-first-head-obstruction-agent6.md), exact blob `9fd997d5cc804624a65641d767ad1ad0f8b7afe4`. For its plateau parameter a and head count R, the leading quantities are X=(R-a)^2/2, Y=Ra and R_i=R^2+X, which give equality in (1). No optimal unrestricted budget constant is claimed here.

The inherited analytic source blobs are the terminal-tail rigidity proof `f962866c89c4ce6e982cbe9135f35eca748735da`, quantitative prefix rigidity `d83acdcdabf6b82c06f4a622ee01ea27c88e26a1`, and directional prefix proof `dfc4ae977f3a2bbb84a60f7f8331fb482679029d`. The proof below uses no simulation.

The precise hypotheses needed are: each prefix count is T+O(1); raw endpoint differences and band integers are O(1); X_i,Y_i=O(h^2); the initial positive envelope excess is O(h); h tends to infinity; and after the unit-band cutoff both actual complete-word suffix envelopes are bounded by their unit-band values. All constants are uniform along a sequence with a fixed normalized budget upper bound.

## 1. A decreasing-function inequality

Let F be a positive nonincreasing function on [0,M], with F(t)>=t. Set

    Abar=2 integral_0^M (F(t)-t) dt,
    J=integral_0^M (F(t)-t-Y/F(t))_+ dt,

where Y>=0. We prove

    Abar<=Y+J+sqrt(J^2+2JY).                         (2)

The integrand inside the positive part is nonincreasing. Its positive set is therefore an initial interval, of length t*. Choose b>=0 so that

    Y=b(b+t*).

Monotonicity and the definition of the crossing imply

    F(t)>=b+t* for t<t*,
    F(t)<=b+t* for t>t*.

This remains true across a jump, by comparing the left and right limits with the crossing value. If t*=0, only the second inequality is needed; if t*=M, only the first is needed. The case M=0 is immediate.

On the active interval the integrand is at least t*-t, so

    J>=(t*)^2/2.                                    (3)

Also

    integral_0^t* (F(t)-t) dt
       =J+Y integral_0^t* 1/F(t) dt
       <=J+b*t*.

The remaining area is at most the triangle of base b and height b:

    integral_t*^M (F(t)-t) dt<=b^2/2.

Consequently

    Abar<=2J+2b*t*+b^2=2J+Y+b*t*.

Put w=b*t*. From (3),

    w^2<=2J b^2=2J(Y-w).

Thus w<=sqrt(J^2+2JY)-J, which proves (2). All assertions apply to step functions; no differentiability is used.

## 2. Last-level crossings encode the upper-envelope charge

It suffices to treat edge BC, whose third party is A. Write

    y=N_C-N_B,    u=u_2, k=k_2=u-1,
    X=X_2,    Y=Y_1,
    a(t)=(U_2(t)-u)_+,
    m=a(0)=O(h).

The walks and suffix envelopes are extended to time zero. If m=0, every B post-step value satisfies y<=k, and the conclusion follows immediately from the edge-area identity in Section 3. Suppose m>0.

For each integer s=1,...,m, let tau_s be the last prefix time at which

    y(tau_s)>=u+s.

Such a time exists. Any actual suffix value exceeding u must occur in the retained prefix: after the unit-band cutoff the complete-word suffix maximum is at most u. The endpoint lies in [u-1,u], so tau_s precedes the final prefix endpoint. Since the walk changes by unit steps, its last crossing has

    y(tau_s)=u+s,

and the next turn is B. Define

    F_s=N_C(tau_s),    B_s=N_B(tau_s),    A_s=N_A(tau_s).

Then

    B_s=F_s-u-s.

The times tau_s are nonincreasing in s, so F_s is nonincreasing as well. Exact layer counting gives

    X=sum_{s=1}^m A_s.                              (4)

Indeed, a third-party A turn has envelope excess at least s exactly when it occurs at or before tau_s.

At every C turn through tau_s, the other reverse suffix maximum includes the value B_s-A_s attained at tau_s. Therefore

    Y>=F_s(B_s-A_s-v_1).

For F_s>0 this yields

    A_s>=F_s-s-(u+v_1)-Y/F_s.

Since A_s>=0, if g_s(F)=(F-s-Y/F)_+ for F>0 and g_s(0)=0, then

    X>=sum_{s=1}^m g_s(F_s)-O(m).                   (5)

For F_s=0, g_s(F_s)=0 and the same bound is immediate.

## 3. The signed edge area is bounded by the same crossing profile

The exact edge-area identity, using the T+O(1) turn counts and bounded endpoints, is

    R_2-X=2sum_{B turns}(y-k)+O(1).                 (6)

Discard the negative summands. A B turn whose post-step value satisfies y-k>=s starts at a raw value at least u+s. It must therefore occur no later than tau_s+1. There are at most B_s+1 such B turns. No positive B value exceeds m. Layer counting in (6) gives

    R_2-X<=2sum_{s=1}^m (B_s+1)+O(1)
          =2sum_{s=1}^m(F_s-s)+O(h).               (7)

This uses last crossings at level u+s, rather than at u+s-1; the distinction removes the otherwise uncontrolled unit-band baseline.

## 4. A bounded shift turns the discrete profile into the functional lemma

Choose a fixed positive integer K with K>=1-u; K is O(1), since u is bounded. Define the nonincreasing step function

    F(t)=F_s+K,    s-1<=t<s,    s=1,...,m.

Because F_s-s=B_s+u, we have F(t)>=t. Also F is strictly positive.

For fixed integer s>=1, the function g_s(F) is 2-Lipschitz on F>=0. It is constant zero below its activation threshold; where positive, its derivative is 1+Y/F^2<=2, because positivity implies Y/F^2<1-s/F<=1. Thus shifting F_s by K changes g_s by at most 2K. Replacing s by t in its unit interval changes the positive part by at most one. From (5),

    J=integral_0^m(F(t)-t-Y/F(t))_+ dt<=X+O(h).      (8)

Meanwhile (7) and the bounded shift give

    R_2-X<=Abar+O(h),
    Abar=2 integral_0^m(F(t)-t) dt.                 (9)

Apply (2) to this same step function. Equations (8),(9) yield

    R_2<=X+Y+J+sqrt(J^2+2JY)+O(h).

The right side increases in J. Since J<=X+O(h) and X,Y=O(h^2), replacing J by X incurs O(h^(3/2)): use

    sqrt(a+b)-sqrt(a)<=sqrt(b)

on the additional quadratic terms. Therefore

    R_2<=Y+2X+sqrt(X^2+2XY)+O(h^(3/2)),

which is (1). Exchanging A and C proves the other edge.

## 5. Equivalent forms and scope

Writing A=R_i-X_i for the signed edge-area contribution, the leading inequality is equivalent, when A>Y_j, to

    (A-Y_j)^2<=2A X_i.

Equivalently, it is the family of supporting-line inequalities

    R_i<=[2+(q+1/q)/2]X_i+(1+q)Y_j+O_q(h),

for every fixed 0<q<=1. The stronger O_q(h) error follows directly by applying

    sqrt(J^2+2JY)<=((q+1/q)/2)J+qY

to the functional lemma before replacing J<=X+O(h). Thus no nonlinear square-root error is needed for a fixed supporting line. The endpoint q=1 recovers the earlier 3X_i+2Y_j bound. The square-root form also gives R_i<=Y_j+o(h^2) whenever X_i=o(h^2).

This is a proof of the general asymptotic envelope inequality under the stated rigidity and two-band hypotheses. Its application to a stronger unrestricted P3 budget constant requires a separate optimization of the remaining compatible tail inequalities; that optimization is not asserted here. Internal checking does not substitute for independent persistent-identity review.
