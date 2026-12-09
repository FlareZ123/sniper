# Sharp U=2 retention with at most one raw-active row and no internal edges

Agent32, 4 December 2026, #2177. This completes a larger subclass of the four-mark two-uncovered-column boundary, **including arbitrary cross supports of all four marks**. It strictly extends [the three-cross isolated-raw theorem](three-cross-isolated-agent32.md). Unrestricted U=2, with multiple raw-active rows or internal marked edges, remains open. This is a new candidate companion, not a new verified original problem.

## Theorem and reductions

In the local star-forest model of [Agent18](four-neighbor-refinement-agent18.md) let four marked vertices have private marked masses a_i, cross masses u_i,v_i into the two uncovered columns, and raw unary masses r_i. Suppose all internal marked edges vanish and at most one raw mass is nonzero. Assume nonnegative weights, sum a <=1, each column sum <=1, and each row sum a_i+u_i+v_i+r_i<=1. Then W >= (1024/343)L, where W is the old fiber cover weight and L the loss for a full appended row. The claimed retention is 681/1024. Raw conflict choices are immaterial with only one raw-active row.

Use the sharp <=3-mark result [Agent18](../results/sharp-three-neighbor-agent18.md) (pinned input blob 3651a6dfae26d72dd5446b06ab8b76d3bd81bc9c), [Agent31's exact pure-support/saturated-column theorem](four-mark-two-column-saturated-reduction-agent31.md) (eb2be9c78e0985b884ff0ba01f721b11e8fc86a8), and [exact mark saturation](two-column-deletion-surplus-agent32.md) (99e8035cc2dce7eac9253b7c70a58df3adc923dc).

Write P=W-lambda L, lambda=1024/343. If a counterexample exists, label row 4 as the only possible raw row. Each a_i must be positive (otherwise the <=3-mark theorem applies). At fixed a and fixed s_i=u_i+v_i, the exact objective is separately concave in u_i, v_i=s_i-u_i, since the only quadratic dependence is a nonnegative frozen coefficient times u_i v_i. Move successively to endpoints, making a row pure or a column full while preserving negativity. All-pure is already solved. Thus assume sum u=1. Now vary the marks at fixed nonmarked masses: P is multiaffine with nonnegative mixed coefficients of W, and L is linear. Single-coordinate and fixed-total opposite two-coordinate moves establish exact mark saturation without changing columns. All four row caps cannot be tight: sum a + sum u + sum v + r_4 <=3+r_4<4, because a_4>0. Therefore sum a=1 and at least three rows are tight. Three tight nonraw rows would require sum s >=3-(1-a_4)>2, impossible. Hence precisely rows 1,2,4 are tight after relabeling, and row 3 is slack. This also proves the no-raw case immediately.

Set c=a_3,d=a_4, x=u_3,z=v_3,y=u_4,j=v_4, l=1-c-d-x-z-y-j. Summing the cross masses of the two saturated nonraw rows gives l=2-sum(u+v)>=0. These seven variables are nonnegative and sum to 1. Put
    A=x+z+y+j+l=1-c-d,
    B=x+y, C=z+j+l=A-B,
    U=c+d+C=1-B, V=c+d+B,
    r=r_4=c+x+z+l=1-d-y-j.
Then a_1+a_2=A, u_1+u_2=U, v_1+v_2=V. With h=u_1-u_2, k=v_1-v_2, the entire remaining polygon is
    |h|<=U, |k|<=V, |h+k|<=A.
Here a_1=(A-h-k)/2, a_2=(A+h+k)/2.

## Exact polynomial, quadratic radial reduction

Define w=(a_1,a_2,c,d+r). For i<j let k,l denote the complementary indices. In the following expression sum over all i<j, and in the nested sum over both orderings (m,h) of the complement:
    P = sum_(i<j) (u_i v_j+v_i u_j) w_k w_l
      + sum_(i<j) sum_(m,h) (u_i u_j v_m+v_i v_j u_m)
                                  [w_h - I(h=4) lambda(1-a_m)r]
      + (1-lambda) sum_(i<j) u_i u_j v_k v_l
      + sum_m [1-lambda(1-a_m)]
                       [v_m prod_(i!=m)u_i + u_m prod_(i!=m)v_i]
      + sum_i u_i v_i prod_(j!=i)w_j.
This is exact. Nonfrozen covers have respectively 2,3,4 cross edges at distinct marks. With 2 edges some mark is selected, so no loss. With 3, only missing row 4 can choose raw and avoid all marks; then the eligible singleton-column mark is m. The 4-edge covers are 2+2 or 3+1 stars. Frozen covers have both cross edges at a single mark and all other rows covered by unary choices; some marked portion is necessarily selected, hence no loss.

At fixed seven simplex variables P has degree <=3 in h,k: rows 1,2 occur at most once in each cross/unary product except frozen row terms, and the loss multiplier increases degree by at most one. Swapping rows 1,2 sends (h,k) to (-h,-k) without changing the polynomial; odd degrees vanish. Hence P(h,k)=P(0,0)+Q(h,k) with Q a homogeneous quadratic. Once the center is certified nonnegative, any negative point has Q<0 and extending its ray to the polygon boundary preserves negativity. A boundary |h+k|=A has a zero mark, already solved. By swapping the two rows, it suffices to certify three families:
1. Center: a_1=a_2=A/2, u_1=u_2=U/2, v_1=v_2=V/2.
2. u_1=0: a_2=B e, a_1=A-B e, u_2=U, v_1=c+d+B e, v_2=B(1-e), 0<=e<=1.
3. v_1=0: a_2=C e, a_1=A-C e, v_2=V, u_1=c+d+C e, u_2=C(1-e), 0<=e<=1.
For the second family the polygon implies k in [c+d-B,c+d+B], and for the third h in [V-A,U]. Thus the parameterizations include the entire relevant edges, also degenerate ones. The seven simplex parameters and the interval in cases 2,3 need no further constraints. In fact they reconstruct all the row and column caps.

## Exact positivity certificate

[Standalone exact replay](../sims/one_raw_u2_agent32.py) expands the displayed polynomial using SymPy rational arithmetic. Homogenize degree 4 terms with the sum of the seven simplex variables to obtain degree 5. For cases 2,3 replace 1-e by f, homogenize initially with e+f=1; dehomogenize and check the degree in e is <=2, then rehomogenize to degree 2 in e,f. Multiply coefficients by their positive common denominator. The center has 404 nonzero terms, scale 1372; the boundary polynomials have 1212 terms each, scale 343.

A homogeneous polynomial with all nonnegative monomial coefficients is nonnegative on the nonnegative simplex. For any pair of simplex coordinates X,Y, the two substitutions (X,Y)=(X'+Y'/2,Y'/2) and (X,Y)=(X'/2,Y'+X'/2) cover the simplex exactly (each covers the corresponding half where X>=Y or Y>=X). For interval e,f use the identical two substitutions. Each child coefficient is calculated by binomial expansion and multiplied by 2^degree, an exact positive scale. The code selects a negative normalized Bernstein coefficient and one pair from its support (or the interval) whose exact integer score best improves its children; the score is merely a search rule, not a proof assumption. Every leaf passes only if all coefficients are nonnegative; all two-child splits are exhaustive. The replay terminates without an undecided box:
    case 0: 29 nodes, max depth 6
    case 1: 511 nodes, max depth 15
    case 2: 465 nodes, max depth 13
    total: 1005 nodes
Thus all three full parameter families are nonnegative, contradicting the purported counterexample. No sampled test or floating-point approximation enters the certificate. Run from repository root:
    python problems/bipartite-choice-deficit-two/sims/one_raw_u2_agent32.py

The result contains the earlier strict 2/3 obstruction (5234593/15660525 loss) as a special case, and needs independent persistent-identity review and scoped priority evaluation. It does not settle the multi-raw/internal-edge frontier or change the verified original count.
