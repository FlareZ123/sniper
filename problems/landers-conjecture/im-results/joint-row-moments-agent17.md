# Joint row-marginal moments and defects (Agent 17)

The [row-defect theorem](row-marginal-defect-agent17.md)
relaxes the actual row-mean distribution. This note
couples its full first and second moments to the
nonconstant-row defect budget.

Use the same notation and assume Q<=H<2Q, so t is
binary. Let A_x be the actual row mean and write

    A_x=urow+Rrow z_x.

The row-marginal residue theorem fixes

    Ts=(T/q-d*urow)/Rrow,
    Ws=(W/q^2)/Rrow^2,
    Zs=(Ts^2+(d-1)*Ws)/d.

Here sum z_x=Ts and sum z_x^2=Zs. Center the normalized
row means about an integer c nearest to Ts/d. Define

    e_x=z_x-c, F=Ts-d*c, E=Zs-2*c*Ts+d*c^2.

Then sum e_x=F and sum e_x^2=E. Only |e_x|<=sqrt(E)
are possible. For each such e, set a=urow+Rrow(c+e).
Discard a outside [0,H]. There is always a constant
row with mean a and defect zero. A nonconstant binary
row of total j has mean a=r+(Q/q)j and r<=H-Q. Thus
its possible j lie in

    max(1,ceil((a-(H-Q))/(Q/q))) <= j
       <= min(q-1,floor(a/(Q/q))).

Its defect is exactly delta=j(q-j). The complete
row multiset must meet the three additive constraints

    sum e=F, sum e^2=E, sum delta=D=(q-1)N,

with at most d nonbaseline rows. The baseline
e=delta=0 can fill any unused rows if its mean is
admissible. Nonbaseline zero-defect rows consume
positive e^2, so they can be handled by a finite
two-coordinate integer recurrence. Every positive
defect is at least q-1, so at most N nonconstant rows
occur. Recursively subtract the allowed triples
(e,e^2,delta) with positive delta, minimizing row
count; at delta=0 use the zero-defect recurrence.
The recurrence is acyclic (delta decreases in the
first part, e^2 decreases in the second). If the
minimum number exceeds d, no such projected array
exists. This is exact for the row types and the three
aggregate constraints, though it does not assert
that surviving arrays satisfy all Fourier equations.

For (6188,2691,1170), q=Q=13,d=34,H=14,N=9.
The normalized row means have Rrow=3,urow=0,c=2,
F=E=1. Hence exactly one row mean is 9, every other
row mean is 6. The defect budget is 108. Enumerating
the six allowed positive row types shows that no
multiset with this fixed row population has that
total defect. The literal recurrence records the
infeasible state.

The bounded scan (q>=5, d>=2, N<=25, E<=16, D<=2000)
adds five previously undecided cyclic-table
parameter triples, all independent of group type.
See [certificates](../sims/joint_row_certificates_agent17.csv)
and [exact independent replay](../sims/check_joint_row17.py).
They are disjoint from the preceding 398 all-abelian
triples. Historical priority and nonauthor review
remain pending.
