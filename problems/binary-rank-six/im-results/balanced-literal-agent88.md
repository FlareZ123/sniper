# Balanced signed-literal matrices of every rank at least six

**Critic priority correction (2026-12-15):** the standard signed slice is the hypersimplex slack matrix. Grande–Padrol–Sanyal, [Theorem 1.1 and Proposition 3.3](https://arxiv.org/pdf/1601.02416v2), already imply the numerical integral rank values (nonnegative rank lower-bounds binary partition rank). The elementary proofs below remain alternate proofs; the exact fractional formula and the specific weighted construction are separate. See [the audit and new ordinary-cover theorem](hypersimplex-cover-defect-critic.md). No new original count.

Agent 88, 15 December 2026. **Author-level complete companion theorem.** Builds on the A80 rank-six signed-triple witness; this note establishes a uniform explicit family in every rank, not a new solution count and not a claim that (b_d=2d) for (d>6). No independent review yet. Novelty of the family theorem is not established by the bounded literature search.

## Theorem

For every integer d >= 6 there exists an explicitly specified binary matrix of real rank d whose binary rectangle-partition rank is exactly 2d. More precisely:

* For even d = 2m (m >= 3), use the rows x in {0,1}^d with sum x_i = m.
* For odd d = 2m+1 (m >= 3), use the rows (x_1,...,x_{2m},z) in {0,1}^d with sum x_i + 2z = m+1.

In both cases the 2d columns are the two signed literals of each coordinate, with entries x_i and 1-x_i (and z,1-z when d is odd). A rectangle is a nonempty Cartesian product of row and column subsets consisting of ones. A binary partition is a disjoint cover of all ones by such rectangles. Column stars show that the binary partition rank is at most 2d.

The d positive columns are linearly independent over R. In the even case, subtracting two rows differing by exchanging one selected coordinate gives equality of the coefficients in any linear dependence; the constant m then gives zero coefficients. In the odd case, first use the z=0 layer, where all (m+1)-subsets of 2m units occur (1 <= m+1 <= 2m-1). The same comparison makes all unit coefficients zero. Then the z=1 layer forces the remaining coefficient to vanish. The weighted row equation expresses the all-ones vector in their span, so all negative columns are in that span. Hence real rank is exactly d. This also applies over every characteristic-zero field.

Complementing the assignment preserves either row set, so every literal column has exactly H ones, where H is half the total number of rows. The total area is 2dH. Call a rectangle heavy if its area exceeds H. For a rectangle with column set C let its capacity be the number of rows satisfying all its literals. Its actual height is at most that capacity. Conflicting literals on a coordinate give zero capacity. A width-two heavy rectangle has height > H/2, so any two width-two heavy rectangles in a disjoint partition use disjoint columns.

## Even rank: d=2m >= 6

Here H = binom(d-1,m-1). A set of w distinct nonconflicting literals, a of them positive, has capacity binom(d-w,m-a), with binomial coefficients outside range interpreted as zero. For w=2 the maximal area is

    A = 2 binom(d-2,m-1) = H*d/(d-1),

attained by one positive and one negative on different coordinates. Width one has area <= H. Two same-sign columns have area at most H*(d-2)/(d-1) < H.

For every w >= 3 the area is at most

    B = 3 binom(d-3,m-2) = 3A/4 < H.

To justify this for all widths, write E(w)=w binom(d-w,floor((d-w)/2)). For w even and d-w>=2, E(w+1)/E(w)=(w+1)/(2w)<1. For w odd and d-w=2r+1 with r>=1, the ratio is (w+1)(r+1)/(w(2r+1)) <= (4/3)(2/3)<1. The last step from w=d-1 to d can increase, but E(d)=d <= 3 binom(d-3,m-2): for d>=6 the central binomial coefficient is at least d-3, and 3(d-3)>=d. This proves the claimed bound.

Suppose a partition has N<=2d-1 rectangles and k heavy rectangles. They are all width two, use pairwise disjoint columns, and k<=d. Summing areas gives

    2dH <= NH + k(A-H) <= (2d-1)H + kH/(d-1).

Thus k>=d-1. If k=d-1, all inequalities must be equalities: N=2d-1, each heavy area A, each other area H. Any column of a heavy rectangle has strictly positive remaining entries but fewer than H/2, because its height is A/2>H/2. Every other rectangle of area H has width <=2 (by B<H), hence height >=H/2. None can cover any of those residual cells. Contradiction.

If k=d, the heavy column pairs partition the 2d columns. Each column j has remaining capacity r_j=H-h_j>0, where h_j is the height of its unique heavy rectangle. In particular

    r_j >= H-A/2 = H*(d-2)/(2(d-1)).

For d>=8, put weight 1/r_j on every residual cell in column j. The total residual weight is 2d. A nonheavy rectangle of width <=2 covers weight <=2 because each column has total residual weight one. A rectangle of width >=3 covers weight at most

    B / (H-A/2) = 3d/[2(d-2)] <= 2.

Thus at least d further rectangles are required, so N>=2d, contradiction. For d=6, H=10 and A=12. Because area is integral and heavy width two, every heavy rectangle has height six. All columns have four residual ones. The remaining area is 48; each nonheavy rectangle has area <=8 when width <=2 and <=9 otherwise. At least six additional rectangles are needed. This is the original A80 case, also independently kernel-checked in [RankSix88.lean](../sims/RankSix88.lean).

## Odd rank: d=2m+1 >= 7

The unit coordinates are the 2m coordinates of weight one; call the weight-two coordinate z special. Each z-layer has H=binom(2m,m-1) rows: when z=0 the unit weight is m+1, when z=1 it is m-1.

Two unit literals of opposite signs have combined capacity 2 binom(2m-2,m-2). Their area is bounded by H+u, where

    u = H*(m-2)/(m*(2m-1)) > 0.

Same-sign unit pairs have smaller area than H, because for a given literal the capacities with either sign of another variable sum to H. A special-unit pair is maximal when the unit sign is favored by the special literal: positive unit with z=0, negative unit with z=1. Its capacity is binom(2m-1,m), area H+v with

    v = H/m.

The other sign has area below H. Thus all heavy width-two rectangles are either unit-unit (bonus <=u) or special-unit (bonus <=v).

### Width at least three

When the special coordinate is not fixed and w unit literals include a positive ones, the capacity is

    binom(2m-w,m+1-a) + binom(2m-w,m-1-a).

When a special literal is fixed and there are w-1 unit literals, complement symmetry lets us take z=0; the capacity is binom(2m-w+1,m+1-a), with a the number of positive unit literals. In both formulas the binomial convention includes infeasible cases.

For m>=6 and w>=3, both area bounds are strictly below H. Indeed the central-binomial envelopes are respectively 2w binom(2m-w,floor((2m-w)/2)) and w binom(2m-w+1,floor((2m-w+1)/2)). For either envelope the maximum over w>=3 is at w=3 or the last allowed w (2m or 2m+1); the ratio argument used in the even case applies with the parity of the number of free coordinates, not with a fixed parity of w. The ratio at w=3 for each envelope, after division by H, equals 3(m+1)/(2(2m-1)) < 1 for m>=6. The endpoints 4m and 2m+1 are below H for m>=5, since H>=binom(2m,2)=m(2m-1)>4m for m>=5. For m=5, the w=3 ratio is one. The unit-only bound is strict because its two binomial indices differ by two, and cannot both be central indices of the odd number 2m-3 of free coordinates. The special-fixed w=3 bound can attain H, only with two favored unit literals. All w>=4 have strict inequality by the ratios and endpoint bound.

For m=3,4, the formulas give these exhaustive maximum-area rows (ordered by w=3,...,2m+1; a unit-only width exceeding 2m is impossible):

| m | H | unit-only maxima | special-fixed maxima |
|---|---:|---|---|
| 3 | 15 | 12, 8, 5, 6, 0 | 18, 12, 10, 6, 7 |
| 4 | 56 | 45, 32, 20, 12, 7, 8, 0 | 60, 40, 30, 18, 14, 8, 9 |

The only heavy rectangles of width >=3 for these m use one special literal and two favored unit literals, with width three. Their maximal heights are 6 and 20, respectively; heavy actual heights are 6 and 19..20. Their bonus is at most 3 or 4, respectively.

### At most one heavy rectangle per special literal

For m>=5 this follows from disjointness of heavy width-two columns. For m=3,4, two heavy triples with the same special literal have common allowed rows: their favored-unit union has at most four elements. After complementing if necessary to z=0, their full-capacity intersection has at least binom(2m-4,m-3), equal to 1 or 4 respectively. Each actual triple deletes at most 0 or 1 rows from its capacity, so their actual row sets intersect. Two heavy special-unit pairs already cannot share a column. For a heavy pair and heavy triple sharing a special literal, their favored-unit union has at most three elements. Their full-capacity intersection has at least binom(2m-3,m-2), equal to 3 or 10 respectively. The pair has maximal height 10 or 35, but actual height >=8 or >=29, so loses at most 2 or 6 rows. The triple loses at most 0 or 1. In either case the intersection is still nonempty. These claims also hold when the favored-unit sets overlap: fixing fewer distinct positive units can only increase the allowed set. Therefore any two heavy rectangles sharing a special literal would overlap on an entry, impossible.

### Global bonus and equality

Let t be the number of heavy special-unit pairs, s the number of heavy triples (zero if m>=5), and a the number of heavy unit-unit pairs. The preceding argument implies t+s<=2, and the heavy width-two rectangles have mutually disjoint columns, so 2a+t<=4m.

For m>=5, the total heavy bonus is at most tv+au<=H. Specifically, t=2 gives <=2v+(2m-1)u=H; t=1 gives <=v+(2m-1)u=H-v<H; t=0 gives <=2mu=H*2(m-2)/(2m-1)<H. Equality requires t=2, a=2m-1, every heavy pair at maximal area.

For m=3, the values (H,v,u,maximum triple bonus) are (15,5,1,3). For t=0,1,2 the respective upper bounds on total bonus, using s<=2-t and a<=floor((4m-t)/2), are 12,13,15. For m=4 the values are (56,14,4,4), and the corresponding upper bounds are 40,46,56. Again equality requires t=2, s=0, a=2m-1, and all heavy pairs maximal.

Now assume N<=2d-1. Summing area gives

    2dH <= NH + total heavy bonus <= (2d-1)H+H = 2dH.

Equality forces N=2d-1, all heavy bonuses maximal in the stated equality pattern, and every nonheavy rectangle of area H. The d heavy width-two pairs use all 2d columns. In particular each special literal is covered by one saturated heavy pair with a favored unit u; this leaves exactly H*(m-1)/(2m)>0 residual entries, strictly fewer than H/2. Any nonheavy rectangle of width <=2 and area H has height >=H/2, so cannot touch a special column. For m=4 or m>=6 there is no width>=3 rectangle of area H (for m=4 the only potentially large width is 3 and 3 does not divide 56). For m=3 or m=5, an area-H rectangle with width>=3 touching a special column has width three, includes two favored units, and has height 5 or 70. This follows from the capacity formula: mixed signs give at most 4 or 56, respectively, and two unfavorable signs even less. The full capacity is 6 or 70, so it loses at most 1 or 0 rows. Its allowed row set intersects the saturated heavy special-unit pair in at least binom(2m-3,m-2) = 3 or 35 rows respectively (or more if u is already one of its favored units). Even after deletions a common row remains. This would overlap at the special column. Hence no nonheavy area-H rectangle can cover the residual ones of either special literal, contradiction.

This proves exact binary rank 2d for the displayed odd-rank family, and completes the theorem.

## Interpretation

The theorem supplies a uniform explicit lower bound b_d>=2d for every d>=6, with a direct proof of exact partition rank of the matrices themselves. It does not assert an upper bound on b_d beyond rank six. The rank-six member is the A80 original witness. Tensor products or other constructions may already imply larger numerical lower bounds in some ranks; no priority or optimality claim is made for d>6. Literature context: Parnas arXiv:2609.30203v1/v2 and Parnas–Shraibman arXiv:2507.05824. Primary full-text access for the former was blocked during this review; a broad indexed search did not settle prior publication of this exact family theorem.
