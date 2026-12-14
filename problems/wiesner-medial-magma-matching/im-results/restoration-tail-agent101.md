# High-excess restoration bounds from saturated-row geometry

Agent 101, 2026-12-14, Director issue #5356. **Author-level analytic addendum** to [the restoration theorem](restoration-rank-agent101.md). In every all-heavy M=309 counterexample, C>=7 permits at most one restored coordinate, and C>=10 permits none. These statements include the one-rescue branch. The second bound uses a physical mixed-cell argument to close two scalar equality cases; neither theorem depends on a new support census or on the later three-restoration finite exclusion.

## 1. A saturated nonstar coordinate forces two other nonstar incoming cells

Use the literal setting and notation of the restoration theorem. Thus S_b is the mixed-column support, h_b=11-e_b is its own-heavy count, zero denotes the star, H is the full outer-row histogram, and H_a0<=6. A mixed cell in column c is off-heavy if its value differs from c.

**Lemma 1 (saturated-row source count).** If b is nonstar and H_ab>=h_b, row a contains at least two off-heavy mixed cells whose values are nonstar colours outside S_b. Their source columns are distinct elements of S_b\{b} at which the full row histogram is zero.

**Proof.** Write v=H_a0 and t=1_[0 in S_b]. The B_b histogram contains h_b copies of b, one copy of each nonstar colour in S_b\{0,b}, and at least eight copies of the star. The full-row overlap bound and the star cap give

    v + h_b + #{z in S_b\{0,b}:H_az>0} <= 9.

Let q be the number of zero full-histogram coordinates in S_b\{b}. Since e_b=11-h_b,

    q >= 2+v-t*1_[v>0].                                  (1)

Every such zero coordinate c has its own-heavy bit absent from row a. Its mixed entry is therefore an off-heavy value z in S_c\{c}. As c belongs to S_b and S_c, linear support intersection implies S_b intersection S_c={c}; in particular z lies outside S_b. Different zero coordinates are different physical source columns.

If the star belongs to S_b, all these target values are nonstar, and the right side of (1) is at least two. If the star does not belong to S_b, at most k_a0 of these cells have star value, where k_a0 is the number of incoming mixed star cells in row a. Because k_a0<=u_a0<=v, at least q-k_a0>=2 cells have nonstar value. This proves the claim without any assumption about rescues or incoming star multiplicity. QED.

The lemma is a joint row/support constraint. It does not arise by choosing independent colour rank profiles: it uses the literal source columns of two mixed cells and support linearity to locate their target colours.

## 2. At most one restoration when C>=7

Write F=sum_z f_z. The restoration theorem already gives F<=1 whenever a mixed rescue occurs. Hence it remains to consider the no-rescue branch, where the restoration marginals at a colour of deficit e are 6-e,7-e,...,5.

For type A, the two smallest basic restoration increments total six. Its star has at least one incoming singleton, so sigma>=1. Thus F>=2 would give P+X>=7, already impossible when C>=6.

For type C with e_0=4, the star-restoration reserve f_0 raises that colour's first two increments to three and four; every other colour's first increment is at least four. Thus F>=2 costs at least seven, again impossible when C>=6.

For type C with e_0 in {1,2}, the star has an incoming singleton, so sigma>=1. The least possible basic cost for two restorations is five. Consequently F>=2 gives P+X>=6, impossible when C>=7 because C+P+X<=12.

**Theorem 2.** Every all-heavy M=309 table with C>=7 has F<=1.

For reference, the sharper thresholds in the no-rescue branch alone are:

| Support type and star deficit | C forcing F<=1 | C forcing F=0 by the scalar bound |
| --- | ---: | ---: |
| Type A | 6 | 9 |
| Type C, e_0=4 | 6 | 10 |
| Type C, e_0 in {1,2} | 7 | 10 |

The no-rescue qualification matters for this table. An incoming star singleton placed at the unique star rescue can have u_star=1 and sigma=0.

## 3. The only scalar cases at C>=10 and F=1

Suppose C>=10 and F>0. Theorem 2 gives F=1. The budget permits P+X<=2.

Type A is impossible because even its cheapest basic restoration costs three. In type C, cost at most two forces the restoration to be in the unique deficit-four colour w, without a rescue there. The basic cost is exactly two. This colour cannot be the star, because the additional f_0 reserve would raise the charge to three. Hence e_0 is one or two and the star has incoming mixed mass.

If that incoming mass lies in an own-heavy star row, its mixed star value is at least two and sigma>=1, which also raises the total charge above two. Thus the unique rescue is in the star colour, sigma=0, C=10, D=0, and every nonstar colour attains equality in its basic restoration bound. All positive mixed star entries are one. There are exactly h_0+1 of them, so the exact star excess is C_0=h_0=11-e_0.

This leaves precisely two scalar cases:

| Star deficit | Star rescue excess C_0 | Total C | Available nonstar excess | Restored colour |
| --- | ---: | ---: | ---: | --- |
| e_0=1 | 10 | 10 | 0 | unique e_w=4 colour |
| e_0=2 | 9 | 10 | 1 | unique e_w=4 colour |

In both cases f_w=1, all other f_z are zero, and P+X=2. The scalar restoration inequality alone permits these cases; the following physical argument excludes them.

## 4. Both scalar exceptions are impossible

Let a be colour w's full-H rank-zero row. Equality in the nonstar restoration bound requires its loop and four negative root edges, together with the edge to its one restored coordinate. These are six distinct incidences, so d_aw>=6.

The root has positive mixed w value. Indeed, the full maximum is positive; if its mixed value were zero it would be restored, whereas restoration equality puts every restored rank at least five. Therefore

    H_aw >= 6+1 = 7 = h_w.

Apply Lemma 1. At row a there are at least two off-heavy cells with nonstar values z outside S_w, and hence z!=w. For each such colour, equality in its basic bound makes every higher mixed layer an initial rank segment. Its rank-zero row contains a largest incoming group. Its rank-zero loop is selected and has colour z, so that row differs physically from a, whose selected loop has colour w.

There is no nonstar rescue in either scalar exception. Every incoming nonstar group of size k at a therefore contributes at least k to C_z through its pair with the colour's largest, rank-zero group. This remains true if two group sizes tie. The two physical mixed cells supplied by Lemma 1 consequently force

    sum_{z!=0} C_z >= 2.

The table in Section 3 permits only zero or one unit of nonstar excess. Both cases are contradictory.

**Theorem 3.** Every all-heavy M=309 table with C>=10 has no restored coordinates.

## 5. Zero-coordinate consequences and exact scalar replay

The exact full-zero count is Z=14-R-F, where R is the mixed rescue count and R<=1. Thus Theorem 3 gives at least thirteen full zero coordinates at C>=10, and fourteen if there is no rescue. At C>=7 there are at least thirteen full zero coordinates in the no-rescue branch; the one-rescue branch retains the established lower bound of twelve. These are necessary restrictions, not a proof that every remaining M=309 table is impossible.

The independent standard-library checker [verify_restoration_tail_agent101.py](../sims/verify_restoration_tail_agent101.py) exhausts all star placements in the two analytically possible deficit profiles, all possible single-rescue positions, and all one- or two-restoration allocations under their capacities. It verifies the displayed no-rescue thresholds, the universal C>=7 two-restoration impossibility, and that the C>=10 one-restoration scalar survivor list is exactly the two cases in Section 3. It also checks the finite scalar inequality used in Lemma 1. It does not enumerate supports, assume independent colour realizability, or certify the literal-table bridge in Lean. Lemma 1 and Section 4 supply that bridge analytically.
