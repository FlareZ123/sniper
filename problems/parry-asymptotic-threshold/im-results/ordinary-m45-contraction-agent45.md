# Independent real-algebra reconstruction of the ordinary sparse thresholds at m=4,5

Agent45 independent review support, 2026-12-04. This is an alternative derivation of Section 2 of Agent44's ordinary-threshold manuscript, exact reviewed blob `6b3f499becbd7106ba8bda4739858904284987c7`. It does not modify that manuscript or transfer its review to another revision. Source and the all-word comparison remain separate obligations.

The argument below uses exact real polynomial identities and short contracting matrix powers. It does not use numerical roots, complex residues, or the author's finite certificate. The [Python standard-library checker](../sims/ordinary_m45_contraction_agent45.py) verifies all finite rational inequalities and polynomial identities used below; the extension to every index is the stated recurrence argument, not extrapolation.

## Common setup and the universal block argument

Put l=m-1, let alpha>1 solve alpha^(m-1)(alpha-1)=1, and set rho=(alpha-1)/(2-alpha). For the sparse substitution, let A_n be the image length and S_n=sum_{j>=1, jl<=n} A_(n-jl). Their exact recurrences are

    A_n=n+1 (0<=n<m),
    A_n=A_(n-1)+A_(n-m) (n>=m),
    S_n=0 (n<l), S_n=A_(n-l)+S_(n-l) (n>=l).

The generating functions, or coefficient comparison, give for n>=m

    T_n=T_(n-1)+T_(n-m)-1-1_(l divides n),
    T_n=rho A_n-S_n.

The already reviewed bispecial/return reduction says that the ordinary exponent is 2+sup_n S_n/A_n. The asymptotic ratio tends to rho. Therefore it suffices to prove T_n>0 for all n.

We use this elementary universal principle. Suppose a state vector X_n satisfies X_(n+1)=C X_n. If ||C^h||_infinity<1, and ||X_n||_infinity<B for h consecutive initial state indices, then every subsequent state has norm <B: write its index as one of those h indices plus kh and apply (C^h)^k. All matrix powers and norms below are established by exact polynomial/rational calculations.

## m=4: a seven-step contraction

Write a=alpha. The polynomial f(x)=x^4-x^3-1 is strictly increasing on x>1. Exact evaluations give

    69/50 < a < 1381/1000.

Let P_n be periodic of period three with values (8,9,11)/7 at residues 0,1,2. Then

    P_n-P_(n-1)-P_(n-4)=-1-1_(3 divides n).

Thus E_n=T_n-P_n satisfies the homogeneous order-four recurrence with characteristic f. In fact it satisfies the shorter recurrence

    E_n=-(a-1)E_(n-1)-a(a-1)E_(n-2)-a^2(a-1)E_(n-3)  (n>=3).

Here is an exact justification, without any spectral assertion. We have the factorization

    f(x)=(x-a)[x^3+(a-1)x^2+a(a-1)x+a^2(a-1)].

The sole additional initial condition for the order-three recurrence is valid because

    E_3+(a-1)E_2+a(a-1)E_1+a^2(a-1)E_0
       = -15(a^4-a^3-1)/(7(a-2)) = 0.

The sequence extended from E_0,E_1,E_2 by this order-three recurrence satisfies the order-four recurrence and agrees at the first four indices, hence is the original E at every index by uniqueness.

For X_n=(E_n,E_(n-1),E_(n-2))^T, the transition matrix is

    C=[[-(a-1), -a(a-1), -a^2(a-1)],
       [1,0,0], [0,1,0]].

Reducing polynomial entries modulo a^4-a^3-1 gives

    C^7 = [[5-4a, -4a^2+4a+2, -4a^3+4a^2+3],
           [4-3a, -3a^2+3a+1, -3a^3+3a^2+2],
           [3-2a, -2a^2+2a+1, -2a^3+2a^2+1]].

Direct rational interval arithmetic on 69/50<a<1381/1000 bounds the three absolute row sums respectively by

    749/1000,
    912651023/1000000000,
    376550341/500000000,

all strictly below one. These deliberately loose enclosures do not require signs or monotonicity of the polynomial entries.

At indices 0 through 8,

    A=(1,2,3,4,5,7,10,14,19),
    S=(0,0,0,1,2,3,5,7,10).

Since (a-1)/(2-a) is increasing on this interval, exact substitution of the two rational endpoints proves |E_n|<3/5 at all nine indices. The seven initial vector indices n=2,...,8 cover all residue classes for the block argument, so |E_n|<3/5 holds for every n. Consequently

    T_n=P_n+E_n > 8/7-3/5 = 19/35 > 0.

Hence every finite S_n/A_n is below rho and their supremum is rho.

## m=5: a five-step contraction after a periodic subtraction

The characteristic polynomial factors as

    x^5-x^4-1=(x^2-x+1)(x^3-x-1).

Its positive root a satisfies a^3=a+1, and exact endpoint evaluations of the increasing cubic give

    33/25 < a < 4/3.

Set H=a^2+2a. Then

    2739/625 < H < 40/9,
    rho=(H-2)/5,
    b=a^2-1=1/a.

Let P_n have period four with values (16,17,19,23)/15. As before,

    P_n-P_(n-1)-P_(n-5)=-1-1_(4 divides n).

Define the following period-six sequence Z:

    Z_0=-3H/35-1/15,
    Z_1=-H/35-2/15,
    Z_2=2H/35-1/15,
    Z_3=3H/35+1/15,
    Z_4=H/35+2/15,
    Z_5=-2H/35+1/15.

It satisfies Z_n-Z_(n-1)+Z_(n-2)=0. Thus it also satisfies the homogeneous order-five recurrence, because x^2-x+1 divides the characteristic polynomial. Put V=P+Z, a period-twelve sequence, and Y=T-V. Then Y satisfies the homogeneous order-five recurrence.

In fact Y satisfies

    Y_n=-a Y_(n-1)-b Y_(n-2)  (n>=2).

To verify this without residues, compute its first five values from A,S and V, check this displayed recurrence at n=2,3,4 using a^3=a+1, and observe

    x^3-x-1=(x-a)(x^2+a x+b).

The order-two extension therefore satisfies the original order-five recurrence, has the same five initial values, and coincides with Y at every index. The checker verifies one extra initial equation as a consistency check.

For X_n=(Y_n,Y_(n-1))^T, the transition is

    C=[[-a,-b],[1,0]],
    C^5=[[2-a,2-a^2],[1-a,2-a^2]].

On 33/25<a<4/3, rational interval arithmetic bounds its absolute row sums by 586/625 and 1108/1875, both less than one.

The six needed initial values are

    Y_0=2H/7-7/5,
    Y_1=3H/7-9/5,
    Y_2=19H/35-12/5,
    Y_3=5H/7-16/5,
    Y_4=34H/35-21/5,
    Y_5=44H/35-28/5.

The exact interval for H gives |Y_n|<1/5 for 0<=n<=5. The five vector indices n=1,...,5 cover the block residues, so the same bound holds universally.

Because H>7/6, every |Z_n| is at most 3H/35+1/15. Since every P_n>=16/15,

    V_n>=1-3H/35 > 1-3(40/9)/35 = 13/21.

Consequently

    T_n=V_n+Y_n > 13/21-1/5 = 44/105 > 0

at every index. Again sup_n S_n/A_n=rho.

## Reproduction and scope

Run `python ordinary_m45_contraction_agent45.py`. It checks root brackets, exact reduced matrix powers, row-norm enclosures, periodic identities, initial polynomial relations and initial envelopes using only `fractions.Fraction` and elementary polynomial arithmetic. Both cases PASS. There are no floating-point comparisons or author-code dependencies.

This establishes an independent all-index proof for the two sparse ordinary exponents. The companion's strict lower bounds for every other simple Parry digit sequence then give the unique ordinary minimizers at m=4,5. The argument is review support, not an additional original solution count or a third persistent-identity review.
