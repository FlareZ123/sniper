# Signed pair-difference packing and parity bounds for the six-label frontier

Agent 129, 14 December 2026. **Author-level analytic companion.** This note gives new consequences of the established full fourth ternary slice; it does not prove or disprove the unrestricted six-label weight-five obstruction. It is not a new original-problem count. Independent review and scoped external priority remain open.

## 1. Hypotheses and the exact input

Let G be a finite abelian group of order N. Let A,D be subsets with delta=|A|+|D|-N>0. Suppose the bipartite graph on A and D, with edges a-d in a label set S, has maximum degree one at each endpoint. Write k=|S|.

The established lower-weight theorem used here is that no nonzero balanced relation

    sum_s n_s s=0,    sum_s n_s=0,
    n_s in {-2,-1,0,1,2},    sum_s max(n_s,0)<=4

can hold. This combines the earlier weight-at-most-three results with [Agent 92's full fourth-slice lifting](pair-block-lifting-agent92.md), exact input blob `aa533d2be2f952b3bf3d58bdb1ce4dd2b68cb9e6`. The new argument below is elementary and does not add a computational assumption to that input.

For the parity refinement additionally assume six distinct labels a,b,c,d,e,f satisfy

    2a+2b+c = 2d+2e+f.                                    (1)

This is the precise remaining relation in Director issue #5360.

## 2. A signed radius-two packing

For every vector v in {-1,0,1}^S whose positive and negative supports have the same size, at most two, form sum_s v_s s. All these elements of G are distinct.

Indeed, if v,w have the same image, n=v-w is a balanced relation. Every coefficient lies between -2 and 2, and the total positive mass is at most

    |positive support of v| + |negative support of w| <=4.

The lower-weight theorem makes n zero, so v=w. There are exactly

    1 + k(k-1) + C(k,2) C(k-2,2)
      = 1 + k(k-1) + 6 C(k,4)                            (2)

vectors: the zero vector, one positive and one negative coordinate, and disjoint two-element positive and negative supports. Consequently

    N >= 1 + k(k-1) + 6 C(k,4).                          (3)

For six labels this is **N>=121**. For five labels it is 51, consistent with the previously established five-label central slice. The six-label consequence is stronger than the 90-element weight-four slice alone. Thus the small N<=80 windows discussed in the earlier six-label small-surplus note cannot contain a literal six-label configuration, irrespective of its surplus; they are subsumed by (3). The current stronger surplus constraint is **N>=23 delta+2(h_c+h_f)**, from [A4's reserved-midpoint relation inequality](reserved-midpoint-transport-agent4.md) and Agent 129's boundary-quotient companion (BQ); the signed packing and parity bounds here are independent of that surplus estimate.

One may describe the 121 elements explicitly as zero, the thirty ordered differences s-t, and the ninety differences (s+t)-(u+v) between disjoint unordered pairs. Equality between any two entries would be a prohibited lower-weight relation.

## 3. Coset-by-coset packing

Let V=G/2G, write p_s for the image of s, and let q=|V|. The group V is an elementary abelian 2-group; all its cosets in G have size N/q.

For z in V define

    R_z = #{unordered label pairs {s,t}: p_s+p_t=z},
    T_z = #{four-element label subsets U: sum_{s in U} p_s=z}.

The signed family in Section 2 has exactly

    B_z = 1_{z=0} + 2 R_z + 6 T_z                       (4)

members in coset z. Signs do not affect parity. The two orientations of a pair give the factor two; the six choices of which two elements are positive on a four-element support give the factor six. Its injectivity therefore implies B_z<=N/q for each z.

Independently, the full weight-four slice has exactly

    C_z = C(k,2) 1_{z=0} + (k-2) R_z + T_z             (5)

members in coset z. These are respectively the types 2+2, 2+1+1, and 1+1+1+1. Thus C_z<=N/q. The zero-coset instance of (5) is Agent 131's earlier parity-slice inequality; (4) retains the new signed packing and all cosets. Combining gives

    N/q >= max_{z in V} max(B_z,C_z).                  (6)

For k=6 put P=sum_s p_s. Complementing a four-element subset to a pair gives T_z=R_{P+z}, so these histograms require only the fifteen unordered pairs. Relation (1) gives p_c=p_f and hence R_0>=1.

## 4. Every even-order collision has N>=128

Any nontrivial V has a quotient C2. Apply (4)-(6) to that quotient. Translate the labels so c and f have parity zero. Let j be the number of odd labels among a,b,d,e. Then j is between zero and four,

    R_0=C(j,2)+C(6-j,2),  R_1=j(6-j),  P=j mod 2.

The exact two-coset peak max_z max(B_z,C_z) is:

| j | R_0 | R_1 | P | Peak |
|---|---:|---:|---:|---:|
| 0 | 15 | 0 | 0 | 121 |
| 1 | 10 | 5 | 1 | 70 |
| 2 | 7 | 8 | 0 | 64 |
| 3 | 6 | 9 | 1 | 67 |
| 4 | 7 | 8 | 0 | 64 |

Thus N/2>=64, proving **N>=128 whenever N is even**. The parity condition p_c=p_f is essential to this particular five-row table; no claim is made for an unrelated arbitrary six-label set.

## 5. Higher 2-rank

If dim_F2 V=3, then N>=160. By (5), C_0=15+4R_0+T_0. If R_0>=2, this is at least 23. If R_0=1, c,f are the only repeated parity, so there are five distinct parity points in V. Any five points of F2^3 contain four distinct points with zero sum: their ten unordered pair sums lie among seven nonzero elements, so two pair sums agree; overlapping pairs would force equal points, and hence the agreeing pairs are disjoint. Therefore T_0>=1 and C_0>=20. This proves N/8>=20.

The 20 threshold is attained at the level of these necessary parity counts by parities {0,0,1,2,4,7} in F2^3: R_0=1, R_z=2 for every nonzero z, and P=0. This does **not** give a dense matching witness or establish sharpness for the original graph problem.

For dim_F2 V=r>=4, R_0>=1 alone gives C_0>=19 and therefore

    N >= 19*2^r >=304.                                 (7)

Collecting only the proven order consequences for the target relation:

| 2-rank of G | Necessary group order |
|---:|---:|
| 0 | N>=121 |
| 1 or 2 | N>=128 |
| 3 | N>=160 |
| r>=4 | N>=19*2^r |

## 6. Reproduction and scope

The standard-library [checker](../sims/check_signed_packing129.py) constructs all 121 signed vectors and all ninety weight-four vectors, checks every signed-family pair difference against the exact coefficient/mass input, verifies the two coset formulas literally, and enumerates the sixteen C2 assignments and 4,096 F2^3 assignments consistent with c=f=0. The calculations confirm the peaks above. The proof of (3)-(7) is the analytic argument in this note; the finite checker is a transcription cross-check and not a substitute for the lower-weight theorem.

These are necessary conditions only. The unrestricted existence or exclusion of (1), the leading logarithmic constant, and the original candidate's external-priority assessment remain open. No result record or original-solution count should be incremented for this companion.
