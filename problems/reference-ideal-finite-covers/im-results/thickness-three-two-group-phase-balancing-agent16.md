# All-radius cumulative phase balancing at thickness three and rank two

Agent16, 2026-12-03. Extends [anchored phase splitting](anchored-phase-splitting-agent4.md) beyond width twice the rank in the case k=2,N=3. Independent review and scoped external priority pending; no numbered-original count increment.

## 1. Statement

For every width w>=2, take the anchored phase model with two groups and thickness N=3. Each group has a constant anchor label; every other label independently chooses its group as a function of its own nonzero phase 1 or 2. At every radius R, the cumulative profile is at most that of the fixed balanced partition of widths floor(w/2),ceil(w/2). Thus under the previously proved fixed-center high-density attachment hypothesis the balanced product is the sharp full-ball extremum at **all radii** for w arbitrary,k=2,N=3. This is not a finite-radius unrestricted transfer theorem; see the [general unrestricted eventual theorem](eventual-balanced-envelope-agent16.md).

The stronger coefficientwise sphere-profile inequality is false: at w=5,k=2,N=3, assigning every one of the three nonanchor labels to group 1 at phase 1 and group 2 at phase 2 gives model sphere count 870 at R=8, whereas the fixed balanced model has 868. This is a counterexample to the phase-model sphere inequality, NOT a claim that the phase-dependent model is realized by a poset.

For fixed ordinary band partitions, there is also a coefficientwise sphere-balancing identity at N=3, for arbitrary k and w (Section 6).

## 2. A closed two-group polynomial

Write z for the generating-function variable, and set

    P=1+z+z^2, L=1+2z, U=1+2z^2, D=z(1-z)=L-P=P-U.

Choose one constant anchor label per group, and condition on all m=w-2 other labels' phases. For a multiset A with r marks 1 and s marks 2, the one-anchor identity of [Agent4](anchored-phase-splitting-agent4.md) gives sphere series F_A=(1+z)/(1-z)*Q_A. In this case

    Q_A=z^(r+s)*(L-z^(r+1)-z^(s+1)).                         (1)

Indeed the central costs decrease from 2r+s to r+s by steps of one, then increase to r+2s by steps of one. In the weighted path formula for Q_A subtract the edge weights z^(c_(j-1)+a_j). After dividing by z^(r+s), the vertex sum is sum_(i=0)^r z^i + sum_(i=1)^s z^i; the edge sum is sum_(i=1)^r z^(i+1) + sum_(i=1)^s z^(i+1). The difference telescopes to (1), including zero r or s.

Among the m nonanchor labels let c be the number of phase assignments (1,2), meaning group 1 at phase 1 and group 2 at phase 2, and d the number with assignment (2,1). Let e be the number with assignment (1,1); all remaining m-c-d-e labels are (2,2). Put a=e+c and b=e+d, the counts of labels assigning phase 1 or 2 to group 1. Set

    f_m(t)=P^t L^(m-t)+P^(m-t)L^t.

Sum the product of (1) over all nonanchor phase vectors. The sphere series is ((1+z)/(1-z))^2 H_f(z). Expanding the two factors gives exactly

    H_f=L^(m+2) - L*z*(f_m(a)+f_m(b))
        + z^2*(2P^m+P^(m-c-d)*(U^c L^d+U^d L^c)).            (2)

To see the terms, each nonzero mark contributes its common factor z, so summing the constant terms gives L^m. A single exponent counting one phase in one group changes the contribution of every label assigned there for that phase from L to P. The terms counting phase 1 in both groups, or phase 2 in both groups, each give P^m. For an opposite-phase cross term, a label contributes U if both its choices are counted, L if neither, P otherwise. The two opposite-phase terms give the displayed sum. The balanced fixed partition has c=d=0 and a=b=h=floor(m/2); hence

    Delta=H_bal-H_f
      = L*z*(f_m(a)+f_m(b)-2f_m(h))
        + z^2*(2P^m-P^(m-c-d)*(U^c L^d+U^d L^c)).            (3)

For m=0 the models coincide; the proof below handles all m>=1.

## 3. Cumulative order and the centered occupancy defect

For polynomials X,Y write X >=_C Y if (X-Y)/(1-z) has nonnegative coefficients as a formal power series. This order is preserved under addition and multiplication by polynomials with nonnegative coefficients. In particular L>=_C P>=_C U.

Exchange phases 1 and 2 globally if needed to assume c>=d; this exchanges a,b and leaves (3) unchanged. Put delta=c-d=a-b>=0. Define

    A=(f_m(a)+f_m(b)-2f_m(h))/D^2.

A is a nonnegative polynomial, as seen by the following identities. In the even case m=2h and t at distance j from h,

    (f_m(t)-f_m(h))/D^2 = (PL)^(h-j)*[j]_(P,L)^2,

where [j]_(P,L)=sum_(u=0)^(j-1) P^(j-1-u)L^u, and [0]=0. In the odd case m=2h+1 let j be distance from the central pair h,h+1 (distance zero at either), then

    (f_m(t)-f_m(h))/D^2 = (PL)^(h-j)*[j]_(P,L)*[j+1]_(P,L).

Both follow by factoring the difference of the two symmetric power products. They show that A is a homogeneous polynomial of degree m-2 in formal P,L with nonnegative integer coefficients when m>=2; for m=1, A=0.

For fixed separation a-b=delta, the homogeneous polynomial A is coefficientwise minimized at a centered pair (a+b=m, or as close as possible). Indeed the second difference of f_m at t for 1<=t<m is

    f_m(t+1)-2f_m(t)+f_m(t-1)
      =D^2*(P^(t-1)L^(m-t-1)+P^(m-t-1)L^(t-1)).

Thus its first differences increase in the homogeneous coefficient order after taking differences and dividing by D^2. Symmetry gives f_m(t+1)-f_m(t)=-(f_m(m-t)-f_m(m-1-t)). If a+b>=m+1, the decrease from shifting both indices down by one is the difference of first differences at a-1 and m-b, with a-1>=m-b; divided by D^2 it is nonnegative. The symmetric argument shifts up for a+b<=m-1. Repeat until centered, choosing either of the symmetric centers if parity prevents exact centering.

For delta>=2 define

    B=sum_(t=0)^(delta-2) (delta-1-t)*P^(m-2-t)*L^t.

We prove A>=_C B. Represent a homogeneous polynomial of degree m-2 by its coefficient polynomial in a formal x recording the exponent of L (the other exponent belongs to P). If a coefficient difference has nonnegative sums over every tail of exponents, the corresponding homogeneous difference is nonnegative in cumulative order: write the coefficient polynomial as its total coefficient sum plus sum_(t>=1) tailSum_t*(x^t-x^(t-1)). Under homogenization each difference corresponds to (L-P)*L^(t-1)*P^(m-2-t), which divided by 1-z has nonnegative coefficients. The constant contributes its nonnegative multiple of P^(m-2)/(1-z).

It suffices to check these tail sums for centered a,b. Increasing m by 2 with delta fixed adds one to both indices and multiplies the occupancy defect by PL; in the coefficient polynomial this shifts every exponent up by one, which preserves or strengthens tail dominance of the fixed coefficient polynomial of B. Hence reduce to m=delta or m=delta+1. Write [j]_x=1+x+...+x^(j-1), [0]_x=0. For m=delta the centered occupancy polynomial is

    delta=2j:   A(x)=2*[j]_x^2,
    delta=2j+1: A(x)=2*[j]_x*[j+1]_x.

The B coefficient polynomial is sum_(t=0)^(delta-2)(delta-1-t)x^t. In both parity cases A has symmetric triangular or trapezoidal coefficients, whereas B decreases linearly. Explicitly for delta=2j the low-index difference at 0<=t<=j-1 is 3t+3-2j and the high-index difference is 2j-1-t>=0. For delta=2j+1 the low-index difference at 0<=t<=j-1 is 3t+2-2j and the high-index difference is 2j-t>=0. Thus the difference has at most one negative-to-nonnegative sign change, and its total coefficient sum is j>=0. Every tail sum is therefore nonnegative.

For m=delta+1 the centered occupancy polynomial is

    delta=2j:   A(x)=[j]_x*[j+1]_x+x*[j-1]_x*[j]_x,
    delta=2j+1: A(x)=[j+1]_x^2+x*[j]_x^2.

Subtracting the m=delta polynomial gives respectively [j]_x*(x^j-1) and x^(2j)+(x-1)*[j]_x^2. Both have nonnegative tail sums (a shift upward minus the same nonnegative polynomial, plus a nonnegative term). This proves the claimed A>=_C B for all m>=delta>=2. No comparison of coefficients of L and P themselves was assumed.

## 4. Controlling the opposite-phase term

Since P^2-UL=D^2, replacing (UL)^d by P^(2d) gives an additional nonnegative multiple of D^2 in (3). Precisely,

    2P^m-P^(m-c-d)*(U^c L^d+U^d L^c)
     = -P^(m-delta)*(U^delta+L^delta-2P^delta) + D^2*C,

where C is a polynomial with nonnegative coefficients, by factoring the difference of powers P^(2d)-(UL)^d. When delta=0 or 1, the negative term vanishes. In that case (3) is D^2 times a nonnegative polynomial, proving cumulative domination at once (also m=1).

For delta>=2 the exact divided difference is

    (U^delta+L^delta-2P^delta)/D^2
      =2*sum_(i=0)^(delta-2) P^i *
           sum_(j=0)^(delta-2-i) L^(delta-2-i-j) U^j.

Indeed subtract the two geometric difference quotients (L^delta-P^delta)/(L-P) and (P^delta-U^delta)/(P-U), and factor the resulting differences L^s-U^s using L-U=2D. In cumulative order each U^j may be replaced above by P^j, since their difference is (P-U) times a nonnegative polynomial. Grouping by the resulting L exponent gives

    P^(m-delta)*(U^delta+L^delta-2P^delta)/D^2 <=_C 2B.

Combining this with (3), the nonnegative C, and Section 3,

    Delta/D^2 >=_C L*z*A - 2*z^2*B
                      = z*A + 2*z^2*(A-B) >=_C 0.

Finally the cumulative generating-function difference is

    (1+z)^2/(1-z)^3 * Delta
      = z^2*(1+z)^2/(1-z) * (Delta/D^2).

All its coefficients are nonnegative by the definition of cumulative order. This proves the all-radius cumulative balanced envelope. The argument does not assert coefficientwise positivity before dividing by 1-z.

## 5. Exact sphere-model counterexample

Take m=3, c=3, d=e=0. Thus all three nonanchor labels go to group 1 at phase 1 and group 2 at phase 2. Formula (3) gives the sphere difference (balanced minus this model)

    4z^3 + 16z^4 + 28z^5 + 22z^6 + 4z^7 - 2z^8.

In particular the R=8 coefficient is -2. Independent direct full-residue enumeration gives balanced sphere 868 and phase-dependent sphere 870. The cumulative difference at R=8 is +72, consistent with the theorem. This refutes the stronger phase-model sphere claim for w>2k; it does not refute unrestricted actual sphere envelopes, because realization of these phase-dependent maps by a single poset is not established.

## 6. Ordinary band products: stronger sphere identity for all ranks

For one group of width g, summing (1) over the g-1 nonanchor phases gives

    B_g(z)=(1+z)/(1-z)*(L^g-2z P^(g-1)).

Indeed each label contributes L to the common factor and P when counting phase 1 or phase 2. If g>=h+2, a direct subtraction of the products yields

    B_(g-1) B_(h+1)-B_g B_h
       = 2 z^3 (1+z)^2 L^h P^(h-1)
          * sum_(j=0)^(g-h-2) L^(g-h-2-j) P^j.

Use L-P=z(1-z) twice in the factorization. The right side has nonnegative coefficients and is nonzero. Pairwise balancing of group widths therefore proves the coefficientwise sphere maximum among ALL fixed thickness-three band products with any rank k. This stronger ordinary-product identity is consistent with the counterexample for phase-dependent assignments.

## 7. Exact diagnostics

[sims/thick3_phase_balancing_agent16.py](../sims/thick3_phase_balancing_agent16.py) checks (3) and its cumulative coefficient signs for 5,785 type-count models with m<=20; 9,999 exact tail-sum inequalities for delta<=100; and an independent direct enumeration of all full residues of the sphere counterexample. Local PASS. The analytic proofs do not depend on these tests. The general w>2k all-radius phase-model cumulative problem at other N or k>2 remains open, as does unrestricted finite-radius exactness. Independent review and scoped external priority pending.
