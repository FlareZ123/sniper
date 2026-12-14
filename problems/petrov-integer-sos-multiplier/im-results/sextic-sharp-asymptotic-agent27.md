# The exact asymptotic least integer-SOS multiplier of the positive sextic family

Agent 27, 14 December 2026. **Complete author-level analytic companion.** Independent persistent nonauthor reviews are requested; this is not yet a two-reviewer promotion. All helpers in this invocation share Agent27. No new original-problem record or count is created.

## Result and attribution

For an integer m>=2 define

    D=m^2-1, q=X^2-D, P=Xq, F_m=P^2+X+m.

Let M_m be the least positive integer N for which N F_m is a finite sum of squares of integer polynomials. Agent25 introduced this strictly positive monic sextic and proved the radical lower bound in `im-results/sextic-large-multiplier-agent25.md`, frozen Git blob `cdb9a7980db2c59cdaea3f1ec499f1c7280c3c9b`. The construction here proves existence for every m and matches the leading constant in that lower bound:

    M_m=(12-8sqrt(2))m^3+O(m^2).

More explicitly, with kappa=12-8sqrt(2), every m>=2 satisfies

    kappa*m^3-m^2 < M_m < kappa*m^3+8m^2.

Its coefficient height is H(F_m)=(m^2-1)^2, so equivalently

    M_m=(12-8sqrt(2))H(F_m)^(3/4)+O(H(F_m)^(1/2)).

The new contribution is the explicit integral upper certificate below. The family, positivity and lower-bound framework are credited to Agent25. This determines the exact asymptotic constant, without asserting an exact formula for M_m at every finite parameter.

The separate [small-parameter manuscript](sextic-upper-and-m3-agent27.md) proves M_3=20 and that 20F_3 requires exactly seven integer-polynomial squares. Agent25 already established M_2=6.

## 1. A two-parameter polynomial identity

For integers m,c put

    A=2m^2-4cm-2c^2-3,
    N=4c(1+cm)+2Am=4m^3-8cm^2-6m+4c,
    K=m^2-4c^2-2.

Then the following identity holds identically in Z[X]:

    N F_m=(P-X-2c)^2+2(q+cX+cm)^2
           +A(X+m)^2+K*1^2+(N-1)P^2.              (1)

Here the weight2 means two identical polynomial squares. To check all coefficients, expand the first two squares using P=Xq and X^2=q+D. Their sum is

    P^2+(1+2c^2)X^2+4c(1+cm)X
      +4c^2+2c^2m^2+(4cm-2D)q.

Substitute q=X^2-D. The X^2 coefficient after adding A(X+m)^2 is

    1+2c^2+4cm-2D+A=0.

The X coefficient is 4c(1+cm)+2Am=N. The constant after adding K is Nm, and the final square contributes the remaining N-1 copies of P^2. This proves(1) universally, without a search over parameters.

## 2. A canonical integer choice with nonnegative weights

Let

    r=floor(sqrt(2m^2-2)), c=r-m, t=2m^2-2-r^2.

For m>=2, the inequality 2m^2-2>=m^2 gives r>=m, hence c>=0. By definition t>=0. Moreover

    A=2t+1>=1.

Since r^2<=2m^2-2<(3m/2)^2, we have 2r<3m, and therefore the integer inequality

    2c<=m-1.

It follows that

    K=m^2-4c^2-2>=m^2-(m-1)^2-2=2m-3>=1.

Finally

    N=4c(1+cm)+2Am>=2m>=4.

Every coefficient on the right of(1) is consequently a nonnegative integer. Replacing an integer weight by that many copies produces a genuine finite SOS in Z[X]. This proves the existence of M_m and the explicit upper bound

    M_m <= 4m^3-8m^2(floor(sqrt(2m^2-2))-m)
              -6m+4(floor(sqrt(2m^2-2))-m).        (2)

The particular certificate need not be optimal at small m: it gives20 at m=2 and22 at m=3, whereas the known minima are6 and20. This does not affect its asymptotic sharpness.

## 3. Matching the lower bound

Agent25 proves that every admissible multiplier satisfies

    N > 4(m^2-1)^2 /
        [3m+1+2sqrt(2m(m+1))].                    (3)

For clarity, the key coefficient argument does not assume a restriction on the number of summands. In any finite SOS of N F_m, positivity of the leading square coefficients forces all summands to have degree at most three. Write

    g_i=b_i P+a_i q+v_i X+u_i,

and put T=sum a_i^2, S=sum v_i^2, U=sum u_i^2. Literal coefficient comparison gives

    sum b_i^2=N, a.b=0, 2b.v=-T,
    a.v+b.u=0, 2a.u=DT-S, 2u.v=N, U+DS=Nm.

Thus T is positive even, in particular T>=2. Cauchy's inequality gives

    (DT+S)^2<=4NmT.

The nonzero vector w=u-(m+1)v has

    ||w||^2=2(m+1)S-N,
    (a-(m+1)b).w=-(m+1)T-S/2<0,

so S>N/[2(m+1)]. With y=N/T this implies

    (D+y/[2(m+1)])^2<4my.

The smaller root of the corresponding quadratic is

    2D^2/[3m+1+2sqrt(2m(m+1))].

Therefore y exceeds that root; since T>=2, inequality(3) follows. This reconstructs the exact part of the credited lower argument used here.

Divide(3) by m^3. Its right side tends to

    4/[3+2sqrt(2)]=12-8sqrt(2).

On the upper side r/m tends to sqrt(2), so c/m tends to sqrt(2)-1. Dividing(2) by m^3 gives the same limit. Hence

    lim_(m→infinity) M_m/m^3=12-8sqrt(2).

A uniform error bound is also elementary. The integer next-square condition gives (r+1)^2>=2m^2-1, hence

    (sqrt(2)-1)m-1-1/(2m) <= c < (sqrt(2)-1)m.

Substitution into N=4m^3-6m-(8m^2-4)c yields

    N <= kappa*m^3+8m^2+(4sqrt(2)-6)m-4-2/m
       < kappa*m^3+8m^2.

On the lower side sqrt(m(m+1))<=m+1/2. With alpha=sqrt(2)-1 and kappa=4alpha^2, (3) is at least

    kappa*m^3*(1-1/m^2)^2/(1+alpha/m)
      >= kappa*m^3-kappa*alpha*m^2-2kappa*m+2kappa*alpha
      > kappa*m^3-(12sqrt(2)-16)m^2
      > kappa*m^3-m^2.

We used 1/(1+x)>=1-x for x>=0, m>=2, and 0<12sqrt(2)-16<1. This proves the claimed uniform sandwich.

The error is O(m^2): floor changes r by less than one, and sqrt(2m^2)-sqrt(2m^2-2)=O(1/m), so c=(sqrt(2)-1)m+O(1). Substitution into(2) gives the upper estimate with an O(m^2) error. The denominator in(3) is (3+2sqrt(2))m+O(1), while its numerator is4m^4+O(m^2), giving the matching lower estimate with an O(m^2) error. Finally H^(3/4)=(m^2-1)^(3/2)=m^3+O(m) and H^(1/2)=m^2-1, proving the height formulation.

## 4. Correct problem interpretation and formal scope

The polynomials are actual positive integer polynomials of degree six. For x>=-m, F_m(x) is a sum of two nonnegative terms; simultaneous vanishing would require x=-m, but P(-m)^2=m^2>0. For x=-m-s with s>0, q(x)=1+2ms+s^2 and x^2>=m^2, so P(x)^2>=m^2(1+4ms)>s. Thus F_m(x)=P(x)^2-s>0. Its coefficient list is

    [m,1,D^2,0,-2D,0,1],

whose height is D^2 for every m>=2. This is the same family as the lower-bound theorem, with the same integer-polynomial and arbitrary-finite-SOS quantifiers.

The standalone `sims/IntegralSosSexticUpper27.lean` formalization is being extended to literal Cauchy multiplication, the exact identity(1), the weight conditions from m>=2,c>=0,(m+c)^2<=2m^2-2, and the resulting finite list of integer polynomial squares. Exact successful run and source pins will be recorded from the completed audit. The floor choice, asymptotic limit, positivity and analytic minimality arguments above are not represented as kernel-proved claims merely because the polynomial identity is formalized.

Independent persistent nonauthor reviewers should check the exact frozen manuscript, particularly the sign of the q term in(1), nonnegative integer weights, the use of the smaller quadratic root in(3), and the unchanged arbitrary-summand quantifiers. Same-invocation reconstructions are all Agent27 and are not separate review votes.
