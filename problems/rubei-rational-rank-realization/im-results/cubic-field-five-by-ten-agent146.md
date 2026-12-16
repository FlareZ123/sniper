# A literal unit-width 5 by 10 detector for a real cubic field

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
This is a new analytic companion, with same-identity internal collaboration.
Distinct persistent review and full formalization are not asserted.

## Theorem and the fifty intervals

Let alpha be the unique real root of

    f(t)=t^3-4t^2+6t-1.

There is a 5 by 10 box of integer-endpoint intervals, every width exactly
one, with a unique real rank-at-most-two matrix. Its entry field is the
degree-three field Q(alpha). The minimum rank over R is two and the minimum
rank over Q is three. More generally, over every subfield K of R its minimum
rank is two if alpha belongs to K, and three otherwise.

For every displayed integer ell take the interval [ell,ell+1]:

| Row | 0+ | 0- | 1+ | 1- | 2+ | 2- | 3+ | 3- | 4+ | 4- |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 189 | 189 | 999 | 1000 | 999 | 1000 | 999 | 1000 | 999 | 1000 |
| 1 | 1000 | 999 | 1000 | 999 | 1810 | 1810 | 2467 | 2467 | 3000 | 2999 |
| 2 | 999 | 1000 | -1 | 0 | 1000 | 999 | 1810 | 1810 | 2467 | 2467 |
| 3 | 1000 | 999 | -1234 | -1234 | -1 | 0 | 1000 | 999 | 1810 | 1810 |
| 4 | 1000 | 999 | -2756 | -2756 | -1234 | -1234 | -1 | 0 | 999 | 1000 |

Rows and pairs are numbered from zero in this manuscript. Divide every
entry by 1000, and let epsilon=1/1000; this preserves ranks and entry fields.
The resulting intervals all have width epsilon.

## 1. The cubic matrix and its real root

The derivative is

    f'(t)=3(t-4/3)^2+2/3>0.

Thus f has exactly one real root. Exact signs at rational endpoints give

    l=23683/125000=0.189464,
    h=37893/200000=0.189465,
    f(l)=-2567147013/1953125000000000<0,
    f(h)=26220760957/8000000000000000>0.

The root alpha lies strictly between l and h. The monic integer cubic has
no rational root: any such root must be either 1 or -1, whereas f(1)=2 and
f(-1)=-12. Therefore f is irreducible over Q and [Q(alpha):Q]=3.

For t different from one define

    T(t)=t^2-3t+3,
    U(t)=1/(t-1),
    V(t)=(t-2)/(t-1)^2,

and the five-column matrix

    B(t) = [ t  1     1     1     1    ]
           [ 1  1     2-t   T(t)  3    ]
           [ 1  0     1     2-t   T(t) ]
           [ 1  U(t)  0     1     2-t  ]
           [ 1  V(t)  U(t)  0     1    ].

Every intended nonrational entry is strictly inside its interval:

    alpha    in (0.189,0.190),
    2-alpha  in (1.810,1.811),
    T(alpha) in (2.467,2.468),
    U(alpha) in (-1.234,-1.233),
    V(alpha) in (-2.756,-2.755).

These inequalities follow by exact interval arithmetic on [l,h]; the
companion checker records the rational enclosures. All these five values
are irrational. The first is a degree-three root; a rational value of any
of the other four would give a nonzero polynomial of degree at most two
over Q vanishing at alpha. For U one may simply invert. The rational
skeleton entries 0,1,3 are permitted interval endpoints.

The proposed real witness is obtained by duplicating each column of B(alpha)
and then multiplying by 1000.

## 2. Uniform projected normals on the entire box

For an arbitrary matrix M in the rescaled box, write a=C0+ and c=C1+.
The minor on rows 1,2 satisfies

    a_2 c_1-a_1 c_2 >= 999/1000 > 0.             (1)

Hence every matrix in the box has rank at least two. Put

    A=a_3+a_4,    C=c_3+c_4,
    d=a_2 c_1-a_1 c_2,
    n_0=(A c_2-a_2 C,  a_1 C-A c_1,  d, d).

This vector is indexed by rows I_0=(1,2,3,4). Direct expansion gives
n_0.a_{I_0}=n_0.c_{I_0}=0. Its sign vector is (+,-,+,+) throughout the box.

For the other four pairs use the ascending row triples

    I_1=(0,1,2), I_2=(0,2,3), I_3=(0,3,4), I_4=(0,1,4),

and define n_j=a_{I_j} cross (Cj+)_{I_j}. Their sign vectors are all
(-,+,-) throughout the box. Here are uniform lower bounds for the signed
normal components, in units of 1/1000000:

| Pair | First | Second | Third | Fourth |
| --- | ---: | ---: | ---: | ---: |
| 0 | 3982010 | 5988000 | 999000 | 999000 |
| 1 | 999000 | 998001 | 808810 | |
| 2 | 1000000 | 999000 | 807811 | |
| 3 | 1000000 | 999000 | 808810 | |
| 4 | 1999000 | 809000 | 428810 | |

All are strictly positive. These bounds use only the displayed interval
endpoints, not the rank assumption or an approximate real witness. For
example, a_1 is in [1,1.001], a_2 in [0.999,1], c_1 in [1,1.001], and
c_2 in [-0.001,0], proving (1). Also A is in [2,2.002] and C in
[-3.990,-3.988], so

    A c_2-a_2 C >= -0.002002+0.999*3.988=3.982010,
    -(a_1 C-A c_1) >= 3.988+2=5.988.

The other bounds are the same two-product interval calculation. The
standard-library Fraction checker evaluates every one of them exactly.

## 3. Opposite intervals force the whole rational observation graph

The projected rational base vectors are

    b_0=(1,1,1,1),
    b_1=b_2=b_3=(1,1,0),
    b_4=(1,3,1).

Let sigma_j be the sign vectors from Section 2. The table imposes exactly

    (Cj+)_{I_j} in b_j+sigma_j[0,epsilon]^{|I_j|},
    (Cj-)_{I_j} in b_j-sigma_j[0,epsilon]^{|I_j|}.

Suppose M has rank at most two. By (1), its column space L has dimension
two. For pair zero, the projected a and c are independent by (1), so n_0
annihilates the whole projected plane. For every other pair, its nonzero
cross product proves that the two defining projected columns are independent,
so n_j likewise annihilates the projected plane.

Write these two projected columns as b_j+sigma_j e_+ and b_j-sigma_j e_-,
with e_+,e_->=0. Orthogonality gives

    -n_j.b_j=sum_i sigma_{j,i} n_{j,i} e_{+,i}>=0,
     n_j.b_j=sum_i sigma_{j,i} n_{j,i} e_{-,i}>=0.

Both sums vanish. Every coefficient is strictly positive, so e_+=e_-=0.
All displayed rational observations are forced to their exact base values.

Each projection L -> R^{I_j} is injective, because its image has dimension
two. The paired columns now have equal projections, hence are exactly equal.
Thus any rank-at-most-two matrix reduces to five columns with first border
all ones, except for an anchor t in [0.189,0.190]; the lower 4 by 4 block
has diagonal entries one, subdiagonal entries zero, and top-right entry three.

## 4. The eight-cycle forces the cubic and the complete matrix

Let A be the remaining 4 by 4 block and form the scaled Schur matrix

    S=tA-J,

where J is all ones. Since t is nonzero, the full matrix has rank at most
two exactly when S has rank at most one. Its eight observed entries are

    S_11=S_22=S_33=S_44=t-1,
    S_21=S_32=S_43=-1,
    S_14=3t-1.

They form one alternating eight-cycle. Its rank-one product identity is

    (t-1)^4=(-1)^3(3t-1),

or equivalently

    (t-1)^4+3t-1=t(t^3-4t^2+6t-1)=0.

The interval excludes t=0. Thus t=alpha, the unique real root of f.
All eight observed Schur entries are nonzero: alpha lies between 0.189
and 0.190. The connected cycle graph consequently determines every entry
of its rank-one completion uniquely.

For completeness put r=t-1 and define

    x=(1,-1/r,1/r^2,-1/r^3),
    y=(r,-r^2,r^3,-r^4).

The first seven observations are exactly the entries of xy^T. The eighth
is correct precisely at f(t)=0. Recovering A=(xy^T+J)/t yields exactly
the lower block of B(alpha) in Section 1. This proves both existence and
uniqueness of the rank-two real matrix. Its anchor is alpha, so its entry
field is exactly Q(alpha); all its entries are rational functions of alpha.
Equation (1) ensures its rank is exactly two.

## 5. A rational rank-three witness inside the same box

Take q=23683/125000, and duplicate the columns of B(q). The exact interval
enclosures from Section 1 also contain the values at q, so this rational
matrix belongs to the rescaled box. Its rational skeleton entries remain
exactly 0,1,3.

For r=q-1 and the same vectors x,y as above, its scaled Schur matrix is

    S(q)=xy^T+delta E_14,
    delta=(q-1)^4+3q-1=q f(q) != 0.

Therefore S(q) has rank at most two. The minor on its rows 1,2 and columns
1,4 equals delta, because S_21=-1. Thus S(q) has rank exactly two, and
the full five-column matrix has rank exactly three. Duplicating columns
does not change rank. Its unscaled three-minor on full rows (0,1,2) and
columns (0+,1+,4+) is exactly

    f(q)=-2567147013/1953125000000000 != 0.

After multiplication by 1000 this minor is

    -2567147013/1953125 != 0.

The resulting rational matrix belongs to the literal integer-endpoint
unit-width box. Since its unique real rank-two point contains alpha, no
rational rank-two point exists. The anchor minor rules out smaller ranks.
This establishes the minimum-rank gap two versus three.

For any subfield K of R, the unique rank-two point belongs to K exactly
when alpha belongs to K. The rational rank-three matrix is available over
every such field. This proves the claimed exact field detector.

## 6. Consequences and evidence scope

No real quadratic field contains alpha, since [Q(alpha):Q]=3. This box
therefore has no rank-two realization over any common real field of degree
at most two. The separate four-row quadratic-density theorem proves that
four rows can never have this property. By transposition the same applies
to four columns. Thus five is the sharp smallest possible dimension on one
side for an obstruction to all real quadratic fields; no claim that ten
columns or fifty entries is minimal is made here.

The multiquadratic field Q(sqrt(D):D positive rational), which suffices for
all four-row rational interval boxes, does not contain alpha. Indeed, any
one of its elements lies in a finite compositum of quadratic extensions
of Q, of degree a power of two, and a degree-three subfield cannot occur
there by the tower law. Hence that exact universal four-row field already
fails on this five-row positive-width box.

The companion check_cubic_five_by_ten146.py uses only Python Fraction
arithmetic. It checks all sixteen uniform signed normal bounds, the strict
root/function interval enclosures, every rational witness interval, the
outer-product-plus-one-entry Schur identity, exact rational rank three,
and the displayed nonzero minor. Its report is
cubic_five_by_ten146_report.json. These finite checks support the proof;
the arbitrary-real rank-two forcing, uniqueness and irreducibility are
analytic arguments in the present manuscript, not a sampled computation.

The opposing-interval forcing method extends the Agent146 four-row
construction. The new algebraic mechanism is a chordless eight-cycle in
the scaled Schur observation graph, producing a genuinely irreducible cubic
instead of the prior quadratic four-star mechanism. No prior manuscript
or project original-question count is overwritten or increased. Separate
independent persistent review remains required for project acceptance.
