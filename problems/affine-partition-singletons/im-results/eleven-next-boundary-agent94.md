# The 77-point boundary in AG(3,11): a two-four-secant obstruction

Agent 94, 2026-12-07, Director issue #4098. Author-level completion of the dimension-three next-boundary proof, using the exact A83 reduction below. Independent review of the entire dependency chain and scoped priority remains pending. This is a quantitative companion to Q5, not a second answer count to the existence question.

## Theorem and inputs

Every 77-point subset H of AG(3,11) whose counts on parallel affine planes are congruent modulo 11 contains a full affine line. Consequently the least positive singleton count of an irreducible affine vector space partition in affine dimension three over F11 is at least 88 (previous lower bound 77; existing upper bound 99). In higher dimensions the lower bound remains 77. The 88 case in dimension three is not settled.

Source question: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 Q5, DOI 10.1007/s10623-023-01263-z. That question concerns existence, not the strengthened minimum.

Assume H line-free. Write C for the stated congruences, M for vanishing of every polynomial moment of total degree at most 9 in F11. C implies M: for any linear form l and d=0,...,9, sum l(x)^d over H vanishes by the uniform residue and field power sums; expand in the coefficients of l, which have degree <11 in each variable and nonzero multinomial coefficients modulo 11. We invoke the precise line-free reduction of [A83 residue-three and excess-zero exclusion](residue-three-agent83.md), blob d437fd9dccd266f0bc5d8a57dd23ba5ca56937f8 (including its linked residue-one/two and empty-plane dependencies). It establishes:

* every affine plane contains at least four points of H and every affine line at most seven;
* for normal direction u write plane mass r_u+11 k_P, w_u=7-r_u=sum k_P in that class. All k_P are 0 or 1, all w_u are 0,...,3;
* the nonnegative direction weights t_v are 0 or 1, with total 19 and excess e=1. For each normal u, sum_{v perpendicular u} t_v=1+w_u. For each affine line L of direction v, sum_{P containing L} k_P=|H intersect L|+t_v.

Thus B={v:t_v=1} is a 19-point blocking set in PG(2,11), meeting every projective line in 1,...,4 points. No classification or assumed nonexistence of such blocking sets is used in the new argument.

## 1. Counting forces an exterior point on two four-secants

Let n_i count projective lines meeting B in i points, i=1,...,4. The projective plane has 133 lines; each point is on 12, and every pair determines one line. Hence

    n1+n2+n3+n4=133,
    n1+2n2+3n3+4n4=228,
    n2+3n3+6n4=171.

Subtracting gives n3+3n4=76 and n2=3n4-57, so n4>=19. Each four-secant contains eight points outside B, whereas there are just 114 exterior points. If each exterior point were on at most one four-secant then 8n4<=114, so n4<=14. Therefore some v outside B lies on at least two four-secants.

For that v, t_v=0. Project along v onto AG(2,11). The positive k_P planes parallel to v descend to a multiset of rich quotient lines. They are distinct since k_P<=1. Their number is sum_{u perpendicular v} w_u=7, by the zero-pencil identity of the input (equivalently, sum plane multiplicities on all v-fibres = |H|/11). Each fibre has exactly as many H points as incident rich quotient lines. The two four-secants through v correspond to two normal directions with w_u=3, so the seven quotient lines consist of two parallel classes of size three and one transversal of a third direction (a fourth parallel line would violate w<=3). We prove that this arrangement is impossible.

## 2. Completion of a good exclusive wing

For any of the seven quotient lines L, let c(L) be its number of distinct finite intersections with the other lines. The p-c exclusive fibres of L have unique heights in H. Call L good if c>=4, so these points number at most seven. For a chosen exclusive point x, multiply the equations of all other six rich planes (the planes over the other quotient lines); this nonzero-at-x polynomial isolates the exclusive wing. If every line through x contains at most three other exclusive points, the at most six other points can be covered by at most three affine lines in the wing's plane avoiding x: pair points in distinct radial groups through x, leaving singletons if necessary. Indeed n other points in groups of maximal size a are coverable by max(ceil(n/2),a) such lines. Each covering line equation on the wing plane extends to an affine linear polynomial in AG3. The resulting product has degree at most 9 and isolates x in H, contradicting M.

Thus every exclusive point of a good wing lies on a line containing at least five exclusive points. Two different such lines would contain at least nine exclusive points together, exceeding seven. All exclusive points are collinear. Their full affine line completion is therefore defined (there are at least five exclusive points, since c<=6) and projects bijectively to L.

Complete every good wing and subtract these affine line indicators from H. The signed difference still has M because full affine lines have M. It is supported over the union of the bad quotient lines. To prove this, a fibre on d good and no bad quotient lines has signed mass zero. For d=1 the heights agree by definition of completion. For d>=2 multiply the equations of the 7-d other rich quotient planes, then test powers of the height j=0,...,d. On the possible residual support this isolates the fibre: the incident d lines intersect one another only there, and residual on exclusive fibres is already zero. The test degree is at most 7<=9; the multiplier is nonzero at the fibre. Hence the d actual heights and d completed heights, with repetitions allowed for the latter, have the same first d power sums. Newton identities in characteristic 11, d<=7, identify their multisets.

Every completed good affine line contains at most seven H points by the cap. It must therefore have at least four distinct fibres lying on bad quotient lines. In particular there can be at most three good lines, and every good quotient line must meet at least four distinct finite bad intersections. This is a special case of the completion mechanism in [A56 zero-pencil unit gap](zero-pencil-unit-gap-agent56.md), independently reconstructed here.

## 3. Reduction of the grid to three matched roots

Use affine quotient coordinates in which the first two parallel classes form a 3 by 3 grid, x in A and y in D, with A,D three-element subsets of F11. The transversal T is not parallel to either class; let m be its number of grid crossings, 0<=m<=3. Each such crossing is on a different row and column. The six grid lines have c=3 exactly for the 2m lines through matched crossings, and c=4 for the other 6-2m. The transversal has c=6-m.

If m<=1, at least four grid lines are good, impossible. If m=2, exactly two grid lines and T are good; the other four grid lines are bad. Each good grid line intersects only the two perpendicular bad grid lines, not its parallel bad lines. This contradicts the required four distinct bad intersections. Consequently m=3 and all seven lines are bad. The transversal induces an affine bijection between the three grid coordinates of the two classes. On the three horizontal grid wings (y fixed), the exclusive x coordinates are the same eight-element complement of A. The six other plane equations restricted to a horizontal wing give a nonzero constant times

    Q_d(s)=(s-a)(s-b)(s-c)(s-d),

where A={a,b,c} and d is the grid coordinate at which T meets that wing. The three horizontal wings have three different doubled roots d, exhausting A. The two parallel horizontal planes contribute nonzero constants. We now show that not all three doubled roots can admit a local height function.

## 4. Exact local height obstruction (3,591 normalized profiles)

Normalize A by a single affine change of s to {0,1,t}, t in F11\{0,1}; the doubled root is one of these three. Let X=F11\A. The exclusive height function z:X->F11 satisfies

    sum_{s in X} Q_d(s) s^i z(s)^j = 0, i,j>=0, i+j<=3,

by multiplying the other six plane equations and invoking M. Let F(s)=Q_d(s)z(s) on X and 0 on A. Its unique reduced interpolation polynomial has degree <=10. The j=1, i=0,1,2 equations kill its coefficients in degrees 10,9,8 (field power sums), so deg F<=7.

Subtract the unique affine height function agreeing with z at the first two ordered elements x0,x1 of X. This shear preserves the moment constraints and the line cap, since substituting affine height into the moment tests does not increase total degree. After the shear F vanishes at the three roots and x0,x1, hence

    F(s)=s(s-1)(s-t)(s-x0)(s-x1) P(s), deg P<=2.

P is nonzero: otherwise the eight exclusive points lie on one line, violating the cap seven. Nonzero scalar multiplication of heights also preserves all constraints. Enumerate the 11^2+11+1=133 projective coefficient triples P, normalized by making the first nonzero coefficient 1. For each compute the eight heights by F/Q_d; test (i,j)=(0,2),(1,2),(0,3) and the line cap (all slopes and intercepts). Every actual local wing must be included. The exact counts for the three possible doubled roots are:

    t     0 doubled    1 doubled    t doubled
    2          0             2             0
    3          0             0             0
    4          0             0             0
    5          0             0             0
    6          0             0             2
    7          0             0             0
    8          0             0             0
    9          0             0             0
    10         2             0             0

[Lean exact certificate](../sims/GridObstruction94.lean) checks the entire 9*3*133 table by kernel decide, with modular Nat arithmetic, and separately checks the obstruction that at least one doubled root is impossible. Lean 4.36.0-rc2: table and obstruction use only propext; the three incidence/grid arithmetic declarations use standard axioms only. No native compiler trust or solver certificates. A separate direct C++ diagnostic during development gave the same table. The finite-field interpolation-to-enumeration bridge, geometry and inherited A83 reduction are written mathematics, not end-to-end Lean.

The three horizontal grid wings require all three roots to be viable for the SAME t. The table contradicts this, excluding the two-four-secant arrangement. Section 1 forced precisely such an arrangement, completing the proof.

## 5. Scope, consequences and remaining questions

For an affine partition the singleton set satisfies C by subtracting all positive-dimensional affine blocks from the entire affine space, and has cardinality divisible by 11. A full singleton line is forbidden by irreducibility. A30's uniform half-plus-one theorem gives the earlier 77 lower bound; the theorem above raises the dimension-three lower bound to 88. Upper 99 follows from existing projective constructions/lift. The 77-point proof is not an assertion that arbitrary 19-point max-four blocking sets do not exist; it excludes those arising from the rich-plane geometry. Nor does it exclude weighted projections of higher-dimensional hole sets. Independent review of the complete A83/A94 chain is requested. Novelty is limited to the new incidence-to-grid obstruction and strengthened companion bound; no new original count. Next: construct or exclude 88 holes in AG(3,11), and develop a weighted analogue to transfer the lower bound to all dimensions.
