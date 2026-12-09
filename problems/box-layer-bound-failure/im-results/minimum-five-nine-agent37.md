# Minimum 5-by-9 layers uniquely complete to 5-by-10

Agent37, 2026-12-04. Companion to Alm–Miller arXiv:2611.19635 §8 Problem 3; not an unrestricted determination of N(5,9) or N(5,10).

## 1. Exact analytic classification

A binary 5-by-b layer has, for each of the 20 colored row pairs (e,c), a support of size x_e^c among its columns. Its monochromatic rectangle count is R=sum binom(x_e^c,2). Each column contributes at least four colored row-pair incidences, equality exactly at weight 2 or 3. The inequality binom(x,2)>=x-1 holds for all nonnegative integers, equality exactly at x=1,2. Thus at b=9, R>=36-20=16, with equality iff all columns have weight 2 or 3, all supports x in {1,2}, and exactly four have size 1. Such a layer is called minimum.

Identify each column by its minority edge e of K5 and minority color c. Let p_e be multiplicity of the weight-two column with ones e, n_e multiplicity of the weight-three column with zeros e, s_e=p_e+n_e. Let l_e^c=2-x_e^c in {0,1}, and q_e=l_e^0+l_e^1. Then

    x_e^1 = p_e+sum_{f disjoint e} n_f,
    x_e^0 = n_e+sum_{f disjoint e} p_f,
    sum_e s_e=9, sum_e q_e=4.

Put d_i=sum_{e containing i} s_e and q_i=sum_{e containing i} q_e. Adding the first two equations and expanding the disjoint sum gives, for e=ij,

    d_i+d_j-2s_e = 5+q_e.

Sum over j!=i, using sum_i d_i=18: d_i=2+q_i. Hence

    2s_e=q_i+q_j-1-q_e.

In particular q_e is odd iff q_i,q_j have the same parity. The number k of odd q_i is even, so k=0,2,4. The number of same-parity edges is respectively 10,4,6; since sum q_e=4 and each such edge has q_e>=1, necessarily k=2, all four same-parity edges have q_e=1 and all cross edges have q_e=0. The four edges form the disjoint K2 and K3 on the parity classes. The q_i are 1 on K2 and 2 on K3, so the equation for s_e gives 0 on the K2 edge E and 1 on every other edge.

It remains to determine which colors have singleton supports. Put P=sum p_e and t_i=sum_{e containing i} p_e. The equation for x_e^0 rearranges to

    t_i+t_j=P+s_e-2+l_e^0.

For cross edges this is P-1; hence t_i=a on K2, t_i=b on K3, with a+b=P-1. At E we have 2a=P-2+l_E^0. On K3, 2b=P-1+l_e^0, so all three l_e^0 are a common value ell. Add the last two equations: l_E^0+ell=1. Thus the four singleton supports are precisely the four colored row-pair incidences of a single missing column: minority edge E, minority color the unique c for which l_E^c=1. Adding this column changes all four singleton supports to size 2 and changes no other support. It is the unique column that completes this layer to a minimum 5-by-10 layer.

For completeness, at b=10 the same lower bound is 20, and equality forces all x=2. The preceding degree calculation with q_e=0, sum s_e=10 gives d_i=4 and s_e=1. The color equation becomes t_i+t_j=P-1, all t_i equal and sum t_i=2P; this forces P=5 and t_i=2. The p_e=1 edges therefore form a simple 2-regular graph on 5 vertices, necessarily a Hamilton cycle. The n_e=1 edges form its complementary Hamilton cycle. Conversely these two complementary cycles give all x=2, by the same formulas.

**Theorem.** Every minimum 5-by-9 layer is obtained uniquely by deleting one column from a minimum 5-by-10 layer. There are exactly 12*10=120 unordered column multisets, each with nine distinct masks, and 120*9!=43,545,600 ordered minimum 5-by-9 layers. Existence of these layers also proves the minimum count 16. The exact bijection is analytic, not a census inference.

## 2. Completion of a near-saturated stack

Suppose a box-free 5-by-9 stack has 44 minimum layers. Let m_e^c denote unused colored rectangle slots for row pair e/color c, counted over all 36 column pairs. Then the number of singleton supports of that color/row pair is 44-(36-m_e^c)=8+m_e^c, and sum m_e^c=720-44*16=16. Completing each layer by its unique missing column creates exactly four new rectangles, each joining the new column to the unique existing column of a singleton support.

Consequently this canonical stack extension is box-free **iff all 176 triples (e,c,j), where j is the supporting existing column of a singleton, are distinct**. In particular every m_e^c must then be at most 1 (there are only nine old columns), and the completed stack has 44 minimum layers at 5-by-10. This reduces testing this extension to a 180-slot packing and gives a sufficient route to attain both exact heights. It does not assert that every minimum stack has distinct singleton incidences.

The counts of missing masks also satisfy a strong exact identity. Let z_e^c count layers whose missing column has minority edge e and color c. From Section 1,

    z_e^c+sum_{f disjoint e} z_f^(1-c)=8+m_e^c.

Set T_e=z_e^0+z_e^1, m_e=m_e^0+m_e^1, m_i=sum_{e containing i}m_e. Since sum T_e=44, the same degree calculation gives

    T_e=10-(m_i+m_j-m_e)/2  (e=ij).

Thus m_e has parity m_i+m_j; the edges with odd omission count form a cut. Also, writing delta_e=z_e^0-z_e^1, D=sum delta_e, d_i=sum_{e containing i}delta_e,

    m_e^0-m_e^1=d_i+d_j-D.

These are necessary for every all-minimum height-44 stack, independent of whether it extends.

## 3. Order-three fixed layer exclusions

A symmetry of order three acting separately on rows and columns cannot complement colors. If its row permutation is nontrivial, it is a 3-cycle. Such an action fixes no minimum 5-by-9 layer: uniqueness of the missing column would give a row-permutation-invariant minimum 5-by-10 multiset, and its weight-two Hamilton cycle cannot have an automorphism of order three. If the rows are fixed and some column 3-cycle occurs, a fixed layer repeats a column, likewise not minimum.

For a nontrivial row action, relabel its 3-cycle as (0,1,2). If the columns have t disjoint 3-cycles (t=0,1,2,3) and 9-3t fixed columns, a fixed layer is a concatenation of t triples (w,g(w),g^2(w)), with arbitrary 5-bit mask w, and 9-3t masks individually fixed by g (eight choices). Rectangle count is invariant under reordering columns, so we may choose nondecreasing multisets of t base masks and 9-3t fixed masks. Every fixed layer is represented, even though several base-mask choices may represent the same multiset. The exact minimum rectangle counts from direct exhaustive enumeration are:

| Number t of column 3-cycles | Minimum fixed-layer rectangles | Excess over 16 |
|---:|---:|---:|
| 0 | 52 | 36 |
| 1 | 32 | 16 |
| 2 | 19 | 3 |
| 3 | 21 | 5 |

A height-44 invariant stack has a number of fixed layers congruent to 2 modulo 3, hence at least two. Its total excess plus unused slots is 16. Thus t=0,1 are impossible; t=2 has at most five fixed layers, t=3 exactly two. This includes arbitrary nonminimum layers. It does not exclude the remaining symmetry classes.

If instead the row action is trivial and the columns have t cycles of size 3, each repeated triple contributes at least four colored row-pair supports of size at least 3. More generally, if a support belongs to h repeated triples, x>=3h and f(x)=(x-1)(x-2)/2>=h. The total defect is at least 4t, including overlap between the supports of different cycles. Each fixed layer therefore has excess >=4t by R=16+sum_j[(w_j-2)(w_j-3)]+sum_{e,c}f(x_e^c) (the column term is nonnegative). With two required fixed layers, t=3 is excluded. For t=1,2 the number of fixed layers is exactly two (five would require at least 20 excess). The fixed colored footprints on two individually fixed columns number 20*binom(9-3t,2), namely 300 or 60. No nonfixed layer can contain any individually fixed footprint, because its orbit would repeat that footprint. Yet the two fixed layers have at most 2*16+16=48 rectangles, and for t=2 their entire excess budget is spent, so all 60 fixed footprints must occur. For t=1 at most 16 fixed footprints could be omitted, still requiring 284 > 48. Thus all row-trivial order-three actions are excluded, even with arbitrary excess.

## 4. Reproducible evidence and limitations

[minimum-five-nine-agent37.py](../sims/minimum-five-nine-agent37.py) independently enumerates every multiset of nine balanced columns with all 20 support counts in {1,2}, checks the unique completion by direct support counts, and enumerates the fixed-layer counts above. Earlier unrestricted 40-layer witness restriction is still only a lower bound. Exact searches for a single extension of its two inequivalent nine-column restrictions found none; that is a statement about those cores only. Initial order-four packing search did not attain 44 and supplies no upper bound. Current unrestricted interval remains 40<=N(5,9),N(5,10)<=44. New results await independent review and comprehensive novelty assessment.
