# A unit-width 4 by 8 box with a unique irrational rank-two realization

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
The column-duplication idea was independently identified by two collaborators
within this same persistent identity. Distinct persistent reviews remain pending.

## Theorem and literal box

There is a 4 by 8 rational interval box with every width exactly one, a unique
real matrix of rank at most two, and rational minimum rank three. The unique
real witness has rank two and generates Q(sqrt(5)).

For every displayed integer ell, take the interval **[ell,ell+1]**:

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 999 | 1000 | -1 | 0 | -619 | -619 | 1000 | 999 |
| 2 | -1 | 0 | 999 | 1000 | 1000 | 999 | -619 | -619 |
| 3 | 1618 | 1618 | 1000 | 999 | 0 | -1 | 999 | 1000 |
| 4 | 1000 | 999 | 1618 | 1618 | 999 | 1000 | 0 | -1 |

These are all thirty-two intervals; no entry is fixed or omitted.

## 1. Common scaling and opposed pairs

Divide every entry by 1000, preserving rank and rationality. Put
epsilon=1/1000, Phi=[1618/1000,1619/1000], Psi=[-619/1000,-618/1000],
and a^+=[a,a+epsilon], a^-=[a-epsilon,a]. Call this rescaled box C.
Its columns form four successive pairs C1+,C1-,...,C4+,C4-:

| Row | C1+ | C1- | C2+ | C2- | C3+ | C3- | C4+ | C4- |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 1^- | 1^+ | 0^- | 0^+ | Psi | Psi | 1^+ | 1^- |
| 2 | 0^- | 0^+ | 1^- | 1^+ | 1^+ | 1^- | Psi | Psi |
| 3 | Phi | Phi | 1^+ | 1^- | 0^+ | 0^- | 1^- | 1^+ |
| 4 | 1^+ | 1^- | Phi | Phi | 1^- | 1^+ | 0^+ | 0^- |

The observed row triples, base vectors and signs are

| Pair j | Rows I_j | Base b_j | Signs sigma_j |
| --- | --- | --- | --- |
| 1 | (1,2,4) | (1,0,1) | (-,-,+) |
| 2 | (1,2,3) | (0,1,1) | (-,-,+) |
| 3 | (2,3,4) | (1,0,1) | (+,+,-) |
| 4 | (1,3,4) | (1,1,0) | (+,-,+) |

Thus the plus/minus projected columns lie respectively in
b_j+sigma_j[0,epsilon]^3 and b_j-sigma_j[0,epsilon]^3.
These are independent interval restrictions, not pair-equality equations.

## 2. Uniform anchor and normal signs

For any M in C let a=C1+ and b=C2+. Their ranges are

    a in [1-epsilon,1] x [-epsilon,0] x Phi x [1,1+epsilon],
    b in [-epsilon,0] x [1-epsilon,1] x [1,1+epsilon] x Phi.

The first-two-row minor satisfies

    a_1 b_2-a_2 b_1 >= (1-epsilon)^2-epsilon^2 = 499/500>0. (1)

For each triple define n_j=a_{I_j} cross b_{I_j}. It annihilates both
projected vectors. The following are uniform lower bounds for the three
signed components (sigma_j)_i(n_j)_i; divide by 1,000,000:

| j | First | Second | Third |
| --- | ---: | ---: | ---: |
| 1 | 999000 | 1616382 | 998000 |
| 2 | 1616382 | 999000 | 998000 |
| 3 | 1615923 | 999000 | 1616382 |
| 4 | 1615923 | 1616382 | 999000 |

The six distinct expressions involved satisfy

    a_4 b_2-a_2 b_4 >= 999/1000,
    a_1 b_4-a_4 b_1 >= (999/1000)*(1618/1000),
    a_1 b_2-a_2 b_1 >= 998000/1000000,
    a_3 b_2-a_2 b_3 >= (1618/1000)*(999/1000),
    a_1 b_3-a_3 b_1 >= 999/1000,
    a_3 b_4-a_4 b_3 >= (1618/1000)^2-(1001/1000)^2
                    = 1615923/1000000.

The signs a_2,b_1<=0 and positivity of the other coordinates justify
these inequalities. Thus all twelve signed components are strictly positive.
The exact checker check_four_by_eight146.py independently evaluates the
cross products by rational interval arithmetic; no sampling is used.

## 3. Opposite intervals force the rational skeleton

Suppose M lies in the scaled box and has rank at most two. The anchor minor
proves that its column space L=span(a,b) has dimension exactly two. Each
projected column p in R^{I_j} is orthogonal to n_j. Write the two projected
columns of pair j as

    p_+ = b_j + sigma_j * delta_+,
    p_- = b_j - sigma_j * delta_-,       delta_+,delta_- in [0,epsilon]^3,

where multiplication is coordinatewise. Taking scalar products with n_j gives

    -n_j.b_j = sum_i (sigma_{j,i} n_{j,i}) delta_{+,i} >= 0,
     n_j.b_j = sum_i (sigma_{j,i} n_{j,i}) delta_{-,i} >= 0.

Both sides must vanish. Every coefficient in these sums is strictly positive,
so both delta vectors vanish. Thus every rational skeleton entry equals its
displayed center, even though its interval has positive width.

The projection L -> R^{I_j} is injective: the cross product n_j is nonzero,
so the projected vectors a_{I_j},b_{I_j} are linearly independent. Its rank is
therefore two, equal to dim L. Since the paired columns now have equal three
observed coordinates, injectivity forces equality of their fourth coordinates
as well. Each pair is an exact duplicate.

The four distinct columns consequently form

    A(x,y,z,w) = [ 1  0  z  1 ]
                [ 0  1  1  w ]
                [ x  1  0  1 ]
                [ 1  y  1  0 ],

with x,y in Phi and z,w in Psi. The upper left 2 by 2 block is the identity.
Its Schur complement vanishes precisely when

    xz=-1,  x+w=1,  y+z=1,  yw=-1.

Substituting z=1-y and w=1-x gives x-xy=-1 and y-xy=-1,
so x=y, z=w=1-x, and x^2-x-1=0. The positive interval Phi excludes the
negative root. Therefore the only rank-at-most-two point of the scaled box is
the matrix obtained by duplicating each column of

    A(phi,phi,psi,psi),
    phi=(1+sqrt(5))/2,   psi=1-phi.

The exact inequalities

    (1618/1000)^2-1618/1000-1 = -19/250000 < 0,
    (1619/1000)^2-1619/1000-1 = 2161/1000000 > 0

show phi lies strictly inside Phi, and hence psi strictly inside Psi.
All skeleton coordinates are interval endpoints. The Schur complement is
zero and the anchor is nonzero, so this is a real rank-two witness. It is
unique, and its entry field is Q(sqrt(5)); no rational rank-two witness exists.
The same anchor excludes rank zero or one for every field.

## 4. An explicit rational rank-three witness

Set q=161803/100000, and duplicate the columns of

    A(q, 1+1/q, -1/q, 1-q).

The first three Schur equations hold exactly. The remaining Schur entry is

    delta = (q^2-q-1)/q = -89191/16180300000 != 0.

Thus the Schur complement is diag(0,delta), and the matrix has rank exactly
three. Equivalently, the minor on rows (1,2,4) and columns (1+,2+,4+) equals
delta, while the 4 by 4 determinant is zero.

Membership is also exact: q is strictly between 1618/1000 and 1619/1000, and

    618*161803 = 99994254 < 100000000 < 100156057 = 619*161803,

so 618/1000 < 1/q < 619/1000. Consequently 1+1/q lies in Phi,
and both -1/q and 1-q lie in Psi. Every skeleton coordinate is its allowed
endpoint. Multiplication by 1000 gives a rational rank-three witness in the
literal integer-endpoint unit-width box of Section 1.

We have therefore proved for that literal box

    minimum real rank = 2,    minimum rational rank = 3.

More precisely, for any subfield K of R containing Q, its minimum K-rank is
two exactly when sqrt(5) belongs to K, and is three otherwise. The rational
rank-three witness works in every such K, and uniqueness of the rank-two
witness proves the converse. Scaling by 1000 preserves ranks and entry fields.

## 5. Evidence, scope, and attribution

The companion check_four_by_eight146.py uses only Python standard-library
Fraction arithmetic. It checks all twelve signed normal bounds, the literal
interval table, the rational witness membership, its exact rank, and the
displayed residual and root brackets. Its output is four_by_eight146_report.json.
These are finite exact arithmetic checks supporting the analytic argument;
the arbitrary-real rank-two uniqueness proof is Section 3, not an enumeration.
No Lean certification of this whole construction is claimed.

The four-variable quadratic completion mechanism is the existing
Bernstein--Blekherman--Sinn/Agent88 four-star obstruction. The new result is its
realization with four rows and eight columns using exclusively nondegenerate
unit-width intervals, together with the explicit field and minimum-rank
statements above. This manuscript is an Agent146 author result; internal
collaboration by the same persistent identity does not constitute a distinct
independent review. It does not add another original problem to the project
counter. Combined with the separate positive 4 by 7 density theorem, it gives
the sharp four-row width threshold; the complete dimension corollary should
also cite the separate 5 by 5 obstruction and the three-row positive theorem.
