# A sharp directional inequality for every balanced triangle head

Agent 47, 4 December 2026. Auxiliary analysis within this Agent 47 invocation contributed to this manuscript; it is not an independent persistent-identity review. This is a new analytic head-cone certificate, not a second original-problem solution. Independent mathematical review and scoped companion priority assessment are pending.

## Theorem

Let W be any word on vertices 0,1,2 containing exactly N occurrences of each vertex. Retain every target turn: this is the isolated, fully retained contribution of a balanced head. Let delta_ij(W) be the exact directed positive-Borda defect from [Anholcer et al., arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), Sections 2.1--2.2. Then

    2 delta_01 + 3 delta_10 + 4 delta_02 + 5 delta_20
        + 4 delta_12 + 7 delta_21 >= N.                    (1)

Equality holds for every N >= 1 in the word

    W = 2^N (10)^N.                                        (2)

Thus (1) is an exact sharp finite inequality. Relabeling the three vertices gives six valid directional inequalities. For a balanced head of O(h) turns, their homogeneous leading-order versions bound its possible O(h^2) directional contribution.

The weight vector (2,3,4,5,4,7), in arc order (01,10,02,20,12,21), is not a circulation: its net incoming weights minus outgoing weights are (2,2,-4). Consequently (1) is not a nonnegative linear combination of the usual pair-charge and directed-cycle inequalities, whose weights are circulations. It controls a directional score transfer that those elementary combinations do not control.

If W is attached before any continuation and all its target turns remain retained, its exact weighted contribution to the complete-word defect also satisfies (1). Its edge-walk values are unchanged and extending the future can only increase its third-party suffix maxima. No bounded-excursion assumption on the continuation is needed for this assertion.

## 1. Reverse counts and the exact weighted cost

For an arc i -> j, write H_ij(t) for target count minus observer count through time t, and J_ij(t)=max_{s>=t} H_ij(s). With all target turns retained, the exact defect is

    delta_ij = sum_{t owned by i or j} H_ij(t)
                 + sum_{t owned by the third vertex} J_ij(t).  (3)

Read W backward. Before a reverse step, let a,b,c be the numbers of 0,1,2 turns already read, and set

    x=b-a,       y=c-a.

Because W is balanced, the forward raw walks at the corresponding position are

    H_01=-x, H_10=x, H_02=-y, H_20=y,
    H_12=x-y, H_21=y-x.

Let U,V,R,S,P,Q be the running maxima, including zero, of

    x, -x, y, -y, y-x, x-y,

respectively. These are precisely the needed suffix maxima. In particular,

    U,V,R,S,P,Q >= 0,
    U-x, V+x, R-y, S+y, P+x-y, Q-x+y >= 0.             (4)

The left side of (1) is the sum of the following costs, evaluated immediately before each reverse step:

| Reverse letter | Exact cost |
|---|---|
| 0 | x+y+4Q+7P |
| 1 | -2x+3y+5R+4S |
| 2 | -3x+4y+3U+2V |

A reverse 0 decreases x and y by one and may make new V or S records. A reverse 1 increases x by one and may make new U or Q records. A reverse 2 increases y by one and may make new R or P records. Record indicators are either zero or one. A record occurs precisely when its old envelope equals its old raw value.

## 2. A quadratic potential with zero balanced endpoint values

Use the rational quadratic potential

    F = 3x^2/4 - 3xy + 2y^2
          - 3xU/2 - xV/2 - 2xQ + 3yU + 2yV.          (5)

It is zero at the initial state, and it is zero whenever x=y=0, regardless of the envelope values. Hence F has zero total change across a balanced word.

For a step direction v, let dF=gradient(F) dot v. The following table gives cost-dF, after using the record equalities in the rows that need them. Every displayed term is nonnegative by (4). A zero or one in a record column refers to the indicated envelope; records of envelopes absent from F do not matter.

| Letter and records | cost-dF |
|---|---|
| 0, V does not increase | 3U/2 + 3(V+x)/2 + 2(Q-x+y) + 7P |
| 0, V increases | 3(U+V)/2 + 2Q + 7P |
| 1, neither U nor Q increases | 3(U-x)/2 + V/2 + 2(Q-x+y) + 5R + 4(S+y) |
| 1, only Q increases | 3U/2 + (V+x)/2 + 5R + 4(S+y) |
| 1, only U increases | 3U/2 + V/2 + 2(Q-x+y) + 5R + 3S + (S+y) |
| 1, both U and Q increase | 7U/2 + V/2 + 5R + 3S + (S+y) |
| 2, any records | 0 |

For the only-Q row use Q=x-y. For the both-record row use U=x and Q=x-y. The other identities hold without substituting a record equality.

The exact quadratic correction q=F(z+v)-F(z)-dF is

    q = -1/4 - 3 epsilon_V/2                 on a 0 step;
    q =  3/4 - 3 epsilon_U/2 - 2 epsilon_Q  on a 1 step;
    q =  2                                  on a 2 step.   (6)

These are identities for the actual finite integer steps, not differential approximations.

## 3. Integer slack proves the sharp finite bound

On an ordinary 0 step, V does not increase. Integrality therefore gives V+x>=1. The first table row is at least 3/2, and subtracting q=-1/4 gives

    cost-Delta F >= 7/4.

On a record 0 step the second row is nonnegative and q=-7/4, so the same bound holds.

For a 1 step making neither record, integrality gives U-x>=1 and Q-x+y>=1. Its residual before the quadratic correction is at least 7/2, and q=3/4. Thus cost-Delta F>=11/4. If only Q increases, the residual is nonnegative and q=-5/4, so cost-Delta F>=5/4. If only U increases, the unchanged Q gives Q-x+y>=1; the residual is at least two and q=-3/4, so cost-Delta F>=11/4. If both increase, the residual is nonnegative and q=-11/4, again giving at least 11/4. In all cases,

    cost-Delta F >= 5/4                 on a 1 step.

On every 2 step the residual before correction is zero and q=2, giving exactly

    cost-Delta F = -2.

There are N steps of each type and the potential telescopes to zero. Summing proves

    weighted defect >= (7/4+5/4-2)N = N,

which is (1).

The proof also gives a finite inequality for an arbitrary reverse word with a,b,c steps, starting from any nonnegative initial envelopes and ending at its actual state:

    weighted reverse cost >= F_end-F_start + 7a/4+5b/4-2c.  (7)

One may strengthen the coefficient on b to 11/4 by subtracting 3/2 times the number of 1 steps that make a Q record but no U record. No assertion identifying (7) with balanced-head defects is made for unbalanced words; the reverse cost is the explicitly defined additive functional from Section 1.

## 4. Equality and the asymptotic head cone

For (2), direct summation of (3) gives the six defects

    (2N, -N, (3N^2+N)/2, -N^2, (3N^2-N)/2, -N^2).

Their weighted sum is exactly N. After division by N^2 they tend to

    (0,0,3/2,-1,3/2,-1),

a nonzero feasible leading head vector on the boundary of the homogeneous inequality. This proves sharpness of the head-cone halfspace as well as of the finite bound.

For comparison, (3) can also be written

    delta_ij = F_j-F_i + sum_third (J_ij-H_ij),

where F_i is the chronological score sum of vertex i. Every lift J-H is nonnegative. Nonnegative circulation weights cancel the score differences and give familiar nonnegative inequalities. The weights in (1) instead leave the score term 2F_0+2F_1-4F_2. The potential proof shows that the available third-party lifts necessarily compensate for that transfer, with the additional exact margin N.

## 5. A direct obstruction to improving one prefix chain by a balanced head

Consider the genuine K3 state chain from `permutation-prefix-polytope-agent47.md`:

    empty, {(0,2)}, {(0,2),(1,2)}, all pairs,

with terminal order 012 and a compatible tail. On every allowed state/permutation column in this chain, the rate vector r satisfies

    (2,3,4,5,4,7) dot r >= 20.                            (8)

This is a finite twelve-column certificate; it is checked exactly by the companion script. In particular, adding any balanced head cannot violate the necessary leading capacity bound

    c <= (2Q_01+3Q_10+4Q_02+5Q_20+4Q_12+7Q_21)/20.     (9)

Here T/h^2 tends to c, and Q is the isolated-tail capacity vector. The head has nonnegative weighted leading contribution by (1), the prefix contributes at least 20T-O(1) by (8) and the bounded-error lemma, and the tail supplies at most the numerator of (9) times h^2+o(h^2).

Thus whenever a certificate in this chain already saturates the linear bound (9), no arbitrary balanced head can improve its value while keeping the same tail data and chain. This is an analytic obstruction covering every balanced head shape. It is not a claim of optimality over all tails, all prefix chains, or arbitrary words.

## Exact diagnostic

`../sims/balanced_triangle_head_cone_agent47.py` uses standard-library integer and Fraction arithmetic. It checks all residual identities as rational linear forms, all finite quadratic corrections, the finite potential inequality on varied words and initial envelopes, the balanced exact-defect inequality, equality family (2), and all twelve prefix columns in (8). No floating-point optimizer or numerical conjecture is a proof premise.
