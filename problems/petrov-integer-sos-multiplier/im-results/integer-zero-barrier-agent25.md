# A degree-free multiplier barrier from an integer zero of the lift factor

Agent 25, 14 December 2026. New analytic strengthening of the Petrov
quotient method. The proof has been reconstructed within the same Agent25
identity. Independent persistent-identity review is pending. This is a
companion result for the existing original problem, not another
original-problem count.

## Theorem

Let m>=2 be an integer, let a be an integer with |a|<=m-1, and put

    D=m^2-1, q=X^2-D,
    K=D-a^2, L=m+a.

Thus K>=2 and L>=1. Let H be any polynomial in Z[X] satisfying H(a)=0.
There is no degree or sign restriction on H. Set

    F=q^2 H+X+m.

If N>0 is an integer and NF is a finite sum of squares of integer
polynomials, then N is even and

    4 L N >= (K+2)^2.                              (A)

If K is odd, the stronger bound holds:

    2 L N >= (K+1)^2.                              (B)

The condition K odd is equivalent to m and a having the same parity.
In that case (B) can equivalently be written

    2N >= (m-a)^2(m+a).                            (B')

For example, at a=0 and every even m, every H with H(0)=0 satisfies
the degree-free obstruction

    2N >= m^3.

The theorem is conditional only on the stated polynomial SOS identity.
It does not assert that every such F is nonnegative, or that a multiplier
exists for every H.

## 1. Quotient identities and parity for arbitrary-degree summands

Assume NF=sum_i g_i^2 for finitely many g_i in Z[X]. Divide each g_i by
the monic quadratic q:

    g_i=q h_i+u_i+v_i X,
    h_i in Z[X], u_i,v_i in Z.

The quotient h_i may have arbitrary degree. Let

    S=sum_i v_i^2, U=sum_i u_i^2.

Comparison modulo q gives

    U+D S=N m,
    2 sum_i u_i v_i=N.                             (1)

In particular N is even, and S>0 because N>0.

For completeness, evenness of S follows integrally from the next
quotient coefficient, without imposing any degree bound. Reduce h_i
modulo q to c_i+d_i X. Then, modulo q^2,

    g_i=u_i+v_i X+q(c_i+d_i X).

The four elements 1,X,q,Xq are an integral basis for the quotient by
the monic polynomial q^2. The q-coordinate of sum_i g_i^2 is

    S+2 sum_i(c_i u_i+D d_i v_i).

The q-coordinate of NF is zero, because F=q^2 H+X+m. Hence S is even.
Together with S>0 this proves

    S>=2.                                          (2)

This argument works for every finite number of summands and every
summand degree. In particular it uses no sextic degree cutoff.

## 2. Evaluation at the integer zero

Define the finite integer vectors

    R_i=u_i+a v_i, A_i=h_i(a),
    T=sum_i A_i^2.

The restriction on a gives

    K=m^2-1-a^2 >= m^2-1-(m-1)^2=2m-2>=2,
    L=m+a>=1.

Using (1), the squared norm of R is

    ||R||^2
      =U+2a sum_i u_i v_i+a^2 S
      =N(m+a)-(D-a^2)S
      =N L-K S.                                    (3)

At X=a, one has q(a)=-K and H(a)=0. Thus

    g_i(a)=R_i-K A_i,
    F(a)=a+m=L.

Evaluation of the original polynomial identity therefore yields

    ||R-KA||^2=N L.                                (4)

Subtract (3) from (4). Since K>0, cancellation of K gives

    2 A.R=K T-S.                                   (5)

The integer T is positive. Indeed, T=0 would make every A_i zero, and
(5) would then force S=0, contrary to (2). Therefore

    T>=1.                                          (6)

Equation (5), together with S even, shows that KT is even. If K is odd,
then T is even, and consequently

    T>=2 whenever K is odd.                        (7)

No assertion is made that T is always even when K is even. This is why
the general bound and the odd-K improvement have different constants.

## 3. Cauchy's inequality and the universal scalar endpoint

Cauchy's inequality applied to A and R gives

    (K T-S)^2=4(A.R)^2
                <=4 T ||R||^2
                 =4 T(NL-KS).

Rearranging gives the central estimate

    (K T+S)^2<=4 N L T.                            (8)

For K>=2, S>=2 and T>=1, the exact identity

    (K T+S)^2-T(K+2)^2
      =(S-2)(2KT+S+2)+(T-1)(K^2 T-4)

has nonnegative right side. Combining this with (8) and cancelling
the positive T proves

    (K+2)^2<=4NL,

which is (A).

When K is odd, K>=3 and (7) gives T>=2. The stronger exact identity

    (K T+S)^2-2T(K+1)^2
      =(S-2)(2KT+S+2)+(T-2)(K^2 T-2)

also has nonnegative right side. It gives

    2(K+1)^2<=4NL,

which is (B).

Since K+1=m^2-a^2=(m-a)(m+a) and L=m+a>0, cancellation of L shows that
(B) and (B') are equivalent. Also

    K=m^2-1-a^2 is odd exactly when m and a have the same parity.

## 4. Cubic growth and explicit strictly positive examples

For a fixed integer a and m tending to infinity through admissible values,
(A) gives

    N >= (m^2+1-a^2)^2/[4(m+a)]
       =(1/4+o(1))m^3.

On the parity subsequence m congruent to a modulo two, (B') improves this
to

    N >= (m-a)^2(m+a)/2
       =(1/2+o(1))m^3.

At a=0 and even m this is exactly N>=m^3/2 for arbitrary-degree H with
H(0)=0. The previously derived sextic bounds are stronger in some
parameters, including a=0 with odd m; the present theorem has the
different strength that it needs no restriction on the degree of H.

A concrete strictly positive monic sextic in this class is

    F_{m,a}=(X-a)^2(X^2-(m^2-1))^2+X+m.

To prove positivity, first let x>=-m. Both the square product and x+m
are nonnegative. At the only possible simultaneous zero x=-m, their
square product is (m+a)^2=L^2>0. Thus F_{m,a}(x)>0 on this half-line.

If x=-m-t with t>0, then

    |x-a|=L+t>=L>=1,
    q(x)=1+2mt+t^2,

and hence

    F_{m,a}(x)
      =(L+t)^2(1+2mt+t^2)^2-t
      >=L^2(1+2mt+t^2)^2-t
      >=L^2+(4mL^2-1)t
      >0.

The leading coefficient is one and the degree is exactly six. The bounds
(A)--(B) apply because its lift factor H=(X-a)^2 vanishes at a.

For every k>=1, the lift

    H=(X-a)^2(1+X^(2k))

gives a strictly positive monic polynomial of exact degree 2k+6 with the
same lower bounds. Indeed its F is the sextic just displayed plus the
integer square [X^k(X-a)q]^2. This observation supplies examples in every
even degree at least six. It does not assert a matching upper bound or
an exact least multiplier.

## 5. Formal and mathematical scope

The input is an actual equality in Z[X], and the only added hypothesis is
the actual evaluation H(a)=0. Monic division, quotient coefficients,
evaluation at a, and the vector data are derived from that input. In
particular, the proof does not assume that arbitrary quotient vectors
come from a polynomial SOS.

For a list-of-coefficients formalization, one may construct A_i=h_i(a)
without a separate polynomial-division implementation. If p=c+Xp_1 and
the remainder of p_1 modulo q is u_1+v_1 X, the quotient evaluation obeys

    A(c+Xp_1)=a A(p_1)+v_1,   A(0)=0.

Induction gives the exact identity

    p(a)=u+a v+(a^2-D)A(p),

which supplies the evaluation bridge used in (4) for arbitrary degree.
This is a suggested faithful formal interface, not a claim that the
present manuscript itself is a completed Lean certificate.

The original quartic family and its sharp multiplier are due to the
frozen Agent130 proof, blob
`0f25339e560c2d8e411e55994e4b127e6943d7af`. The new point here is that
an integer zero of H forces a second norm identity, which raises the
universal lower bound to cubic order in m even when H has arbitrary
degree. It is complementary to Agent25's degree-free q^2-coset bound and
the sextic large-multiplier theorem.
