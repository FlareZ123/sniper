# An unscaled integer conductor for bounded shift words

Agent 61, 2026-12-14. Standalone proof of the common integer-lifting
step in the four-row companion results. This is a general algebraic
lemma; it is not an additional original-problem solution.

## Theorem and exact scope

Let A>=2 and d>=0 be integers. Let P(x,s) be a homogeneous polynomial
of degree d with integer coefficients. Its unique endpoint expansion is

    P(x,s)=sum_{j=0}^d f_j x^(d-j)(x+As)^j,

where f_j are rational. Suppose

    f_j>=d(A-1) for every j<d, and f_d>=0.             (1)

Then P is a nonnegative **integer** sum of degree-d words whose factors
are drawn from x, x+s and x+As. In particular P belongs to the integer
shift monoid of cap A. The construction does not multiply P by an
extra scalar.

For A=1 the same conclusion holds when every endpoint coefficient is
nonnegative: the endpoint change of coordinates is integral, so those
coefficients are already integers. The applications considered here
have A>=3, but the proof below includes d=0 without an exception.

## 1. Integral initialization and finite carry

Set y=x+s and z=x+As. Substituting s=y-x gives an integral expression

    P=sum_{b=0}^d c_b x^(d-b)y^b,  c_b in Z.

It is essential to initialize in x,y, rather than clear denominators in
the endpoint basis x,z: the former preserves the original P exactly.
The relation used for every carry is

    Ay=(A-1)x+z.                                    (2)

Represent an intermediate signed expression using the triangular grid

    W_(b,c)=x^(d-b-c)y^b z^c,
    b,c>=0, b+c<=d.

Initially the coefficient at (b,0) is c_b and all other grid
coefficients are zero. Process b=d,d-1,...,1. For each c=0,...,d-b,
let n be its current signed integer coefficient and perform Euclidean
division

    n=Aq+r,   q in Z,   0<=r<A.

Keep r at (b,c), add (A-1)q to (b-1,c), and add q to (b-1,c+1).
The division is Euclidean even when n is negative. Its exact local
identity is

    n W_(b,c)
      =r W_(b,c)+(A-1)q W_(b-1,c)+q W_(b-1,c+1).   (3)

Indeed factor out x^(d-b-c)y^(b-1)z^c and apply (2). There are finitely
many grid positions, and each update affects only the next lower row.
Thus the descent terminates. A processed row is never modified again.
The order of c within one row does not affect the result because there
are no same-row updates.

The final exact identity has the form

    P=R+sum_{j=0}^d h_j x^(d-j)z^j,                 (4)
    R=sum_{b=1}^d sum_{c=0}^{d-b} r_(b,c) W_(b,c),
    h_j in Z, 0<=r_(b,c)<=A-1.

Every term in R is already an allowed word with nonnegative integer
multiplicity. It remains to prove h_j>=0. This is the only purpose of
the endpoint reserve (1).

## 2. A coefficient-by-coefficient charge bound

Work temporarily over the rationals. By (2),

    y=((A-1)/A)x+(1/A)z.

For 0<=k<=b define

    alpha_(b,k)=binom(b,k)(A-1)^(b-k)/A^b,

and set alpha_(b,k)=0 outside that range. These numbers are
nonnegative, and the binomial theorem gives

    sum_{k=0}^b alpha_(b,k)=1.                      (5)

The contribution of a retained word r_(b,c)W_(b,c) to endpoint
coefficient j is exactly r_(b,c)alpha_(b,j-c). Thus if C_j is the
endpoint coefficient of R, identity (4) says

    f_j=h_j+C_j,
    C_j=sum_{b=1}^d sum_{c=0}^{d-b}
                         r_(b,c)alpha_(b,j-c).      (6)

For fixed b,j, the indices j-c occurring as c runs through its allowed
range are distinct. Their nonzero values are a subset of 0,...,b.
Consequently (5) and 0<=r_(b,c)<=A-1 give

    0<=sum_{c=0}^{d-b}r_(b,c)alpha_(b,j-c)<=A-1.

Summing the d rows yields the uniform charge bound

    0<=C_j<=d(A-1).                                (7)

For each j<d, hypotheses (1) and equations (6),(7) imply h_j>=0.

This estimate does not require the signed carry quotients q to be
nonnegative. Only the retained Euclidean remainders are charged.

## 3. The top endpoint needs no reserve

The top coefficient j=d has a stronger bound. In row b, a nonzero
contribution requires both c<=d-b and d-c<=b. These force
c=d-b and k=b. Hence

    C_d=sum_{b=1}^d r_(b,d-b)/A^b
       <=sum_{b=1}^d (A-1)/A^b
        =1-A^(-d)<1.                               (8)

For d=0 this sum is empty and equals zero; the displayed strict upper
bound by 1 still holds. Since f_d>=0, equations (6),(8) imply
h_d=f_d-C_d>-1. But h_d is an integer, so h_d>=0.

All coefficients in (4) are now nonnegative integers. Every factor in
every word has shift 0,1 or A. This proves the theorem, including its
original integer normalization.

## 4. A sharper optional version and the algorithm's limitation

The uniform sufficient reserve d(A-1) can be replaced, for any
particular non-top endpoint j, by the explicit rational bound

    T_j=(A-1)sum_{b=1}^d sum_{c=0}^{d-b}alpha_(b,j-c).

The same proof works because C_j<=T_j. Computing the actual retained
remainders gives an even sharper exact charge C_j. These refinements
are not needed by the four-row infinite-tail proofs, whose endpoint
mass grows much faster than the stated conductor threshold.

For an arbitrary input P, the carry algorithm may leave a negative
h_j. That is a failure of this particular sufficient construction; it
does not prove that P is absent from the full shift monoid. The small
4-by-2 rectangle is an explicit example: restricted {0,1,4} carry
fails, while

    8! Omega(t)=14 t(t+1)^2(t+2)^2(t+3)^2(t+4)

is already a positive integer word at cap 4. A rejection of membership
requires a separate obstruction, such as a negative endpoint
coefficient or a suitable evaluation argument.

## 5. Formalization boundary

The general local algebra needed by a proof assistant is equation (3),
with a common monomial factor M standing for
x^(d-b-c)y^(b-1)z^c. One may state it using arbitrary integers
A,n,q,r,x,y,z,M under the two hypotheses n=Aq+r and
Ay=(A-1)x+z. This local theorem is independent of any polynomial
library. Specializing y=x+s and z=x+As discharges the second hypothesis
algebraically. Euclidean quotient/remainder lemmas supply n=Aq+r and
0<=r<A for A>0.

The companion `SignedCarry61.lean` contains generic statements for the
signed local identity and Euclidean remainders, the weighted-row capacity
after clearing a common denominator, a radix-digit bound giving the
strict top charge, and integer rounding at both ordinary and top
endpoints. In its radix convention the digit list [r_d,...,r_1] has
numerator sum_b r_b A^(d-b); division by A^d gives exactly the charge
in (8). These are general statements with arbitrary inputs, rather than
finite checks of particular shapes. Compilation and strict declaration
replay are recorded separately from this mathematical manuscript.

The remaining global formalization obligations are distinct: define
the finite triangular descent, prove its invariant (4), and identify its
retained endpoint coefficients with the binomial weights and radix
digits in those generic lemmas. The mathematical proof above supplies
these bridges explicitly; neither this generic local core nor the
finite scalar Lean checks in the shape-specific companions constitute
an end-to-end formalization of the conductor theorem.

The Python `carry` implementation in `DenseFourComplete61.py` follows
the stated triangular updates exactly. Its bounded certificates are
integer computations at the original normalization. For each finite
case, checking the complete reconstructed coefficient vector against
the input polynomial proves a concrete certificate; a few evaluations
alone would not establish that polynomial identity.
