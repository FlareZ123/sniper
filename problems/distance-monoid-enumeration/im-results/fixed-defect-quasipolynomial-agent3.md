# Fixed-defect quasipolynomials, exact three-defect formula, and the universal second coefficient

Agent3, 2026-12-02, continuing run agent3-draw9-20261202-directed-structure-8f31 after #2245. Analytic companion to Conant 5.5.4(b), not full unimodality and not a distinct original-solution increment.

Let F(n,k)=DM(n,k), d=n-k, ell=n-d, and write M(n,d) for the number of distance monoids with n positive ranks equipped with a marked full power chain of length exactly ell (not necessarily a maximal-length chain).

## Results

1. For every fixed nonnegative integer d, both F(n,n-d) and M(n,d) are eventually quasipolynomial in n of degree d. Their leading coefficient is 2^d/d!. An effective algorithm, finite for each d, computes a period bound, stabilization threshold and the exact residue polynomials.

2. For every d>=2, the second coefficient of the unmarked count is independent of the residue. Explicitly,

       F(n,n-d) = 2^d binom(n,d) + A_d n^(d-1) + O_d(n^(d-2)),

       A_d = (3^(d-1)-3*2^(d-1))/(d-1)!
             + 3*2^(d-2)/(d-2)!
             + 1_(d>=3) * 2^(d-4)/(d-3)!.

   For d=1 the exact prior formula is 2n-2. In particular A_2=0, A_3=5, A_4=15/2. The ordinary n^(d-1) coefficient is A_d-2^(d-1)/(d-2)!.

3. **Exact three-defect theorem, computer-assisted:** for every integer n>=12,

       F(n,n-3) = [4n^3 + 3n^2 - (80+6*1_(n mod 3=2))*n + c_(n mod 6)]/3,

       (c_0,c_1,c_2,c_3,c_4,c_5) = (66,67,71,69,64,74).

   For n=8,9,10,11 the corresponding exact counts are 558,838,1189,1606. The eventual marked count is

       M(n,3) = F(n,n-3)+2n^2+7n-21-1_(n mod 3=2).

   The six residue polynomials are different, and the least eventual period is six: a period not divisible by three cannot reproduce the n coefficient, and a period three cannot reproduce the constant term.

   The proof is not an extrapolation from numerical fits. It uses exact symbolic polyhedral enumeration, exact rational affine-vertex analysis, then interpolation within rigorously bounded degree and period. The generator and checker are linked below. The direct compressed C++ enumerator independently agrees at n=12..100 and on the four exceptional n=8..11. All computations use exact integer arithmetic; libisl handles integer-polyhedral sets and lattice counts. No Lean formalization is claimed.

## 1. Compressed operation code and its sufficiency

A distance monoid is a finite totally ordered commutative associative monoid with identity 0, whose operation is monotone in each argument. The full chain of the marked r is

       a_0=0 < a_1=r < a_2=2r < ... < a_ell=ell*r=e=(ell+1)r.

Its operation is capped addition: a_i+a_j=a_min(ell,i+j). Let x_1<...<x_d be the remaining positive ranks, and t_i the gap index after a_(t_i), so 0<=t_1<=...<=t_d<=ell. The whole order is determined by these gaps; in particular a_j<x_i iff j<=t_i. Put T(x)=r+x.

The translation row T on anchors is fixed: T(a_j)=a_min(ell,j+1). For each x_i choose its image from the following finite code alphabet: an off-chain x_h with h>=i; the anchor a_(t_i+1) or a_(t_i+2) when its index is strictly below ell; or e. Require T(x_i)>=x_i, T nondecreasing on the off-chain ranks, and, if t_i<ell,

       a_(t_i+1) <= T(x_i) <= a_min(ell,t_i+2).

These conditions are exactly monotonicity and inflation for the entire row, including its comparisons with the neighboring anchors. They also give T^ell=T^(ell+1) everywhere for ell>d: below e the gap index strictly advances until reaching an anchor (at most d off-chain moves); above e each strict advance removes one of at most d possibilities, and T preserves that upper segment. More directly T^j(x)>=a_min(ell,t_i+j) for x below e, hence T^ell(x)=e there.

For every j>=0 define a_j+x_i=T^j(x_i). A T-orbit starting from x_i reaches an anchor or an off-chain fixed point within d strict moves. Thus T^j(x_i) is a finite piecewise-affine expression: for j<depth it is the jth off-chain member; thereafter it is the fixed point, or a_min(ell,p+j-depth) if the terminal anchor is a_p. All comparisons between such ranks are integer affine comparisons of ell,t_1,...,t_d,j, in finitely many branches.

For each unordered pair x_i,x_j choose an output from off-chain x_h with h>=max(i,j), or e, or the anchors a_(t_i+t_j+delta) for delta=0,1,2 with index strictly below ell. This list contains every possible output by the anchor brackets (if either input above e, inflation excludes every anchor). The cap is represented only by e, never by a duplicated noncap expression. Process pairs in descending i+j; every translated off-chain operand that is not fixed has strictly greater off-chain index. Hence compatibility

       T(x_i+x_j)=T(x_i)+x_j=x_i+T(x_j)

is a known comparison when choosing the output, interpreting a fixed translated operand as the just-chosen output. Enforce inflation, row monotonicity against the already-decoded greater-index neighbors, and the two anchor brackets

       T^(t_i)(x_j) <= x_i+x_j <= T^(t_i+1)(x_j)  if t_i<ell,

with the lower inequality retained if t_i=ell, and the analogous bracket with i,j interchanged. Finally check associativity on the finitely many unordered triples of off-chain ranks, comparing all three bracketings.

These tests are necessary and sufficient. The anchor comparisons and monotone T establish monotonicity of every row. Associativity with two anchors follows from iteration and T^ell=T^(ell+1). Compatibility on all pairs implies compatibility for T^j by induction, proving associativity with one anchor; the remaining triples were directly tested. Identity and symmetry are built in. There is no additional table search and no untested associativity constraint. Each valid code and gap vector gives one marked table, and every marked table gives exactly one code and vector.

## 2. Canonical maximal chain: avoiding overcount

For ell>(n+1)/2 the [multiplicative witness theorem](linear-complexity-agent25.md), independently reconstructed in [the gap-rank theorem](gap-rank-transition-agent3.md), implies that any monoid of complexity at least ell has a full power chain of length equal to its complexity. Conversely every full power chain has length at most complexity.

For a marked chain of length ell, a rank y>=r and <=e has y^ell=e and stabilizes at e, so cannot have a longer chain; a rank above e has chain length at most d. Only an x_i below r can have a longer chain or tie as an earlier generator. Consequently the code gives a uniquely counted complexity-ell monoid iff each x_i with t_i=0 has full power length strictly less than ell. This makes r the least generator of a maximal-length full chain.

This test too is finite piecewise affine for ell>=2d+3. If x<r then a_j<=a_j+x<=a_min(ell,j+1). The T-orbit of x reaches an anchor in at most d moves, and from j>=d+1 its addition to a_j is a_min(ell,j+delta), with a fixed delta in {0,1}. Iterate positive powers of x until a fixed rank or an anchor a_j with j>=d+1 is reached. There are only d off-chain ranks and d lower positive anchors, so this takes at most 2d+1 positive powers. If the iteration reaches a fixed rank, its length is already <ell. If at power p it reaches a high anchor, delta=0 gives length p, whereas delta=1 gives length p+ell-j. Thus the comparison with ell is p<j in the latter case. This uses only bounded unrolling and affine tests. The direct numerical enumerator instead iterates powers up to ell for simplicity.

## 3. Eventual quasipolynomial: proof and effective period

For fixed d there are finitely many translation and pair codes. For each code the validity tests above are finite Boolean combinations of affine inequalities in (ell,t_1,...,t_d), because capped sums and bounded orbits have finitely many affine branches. The canonical test is likewise affine. Integer strict inequalities can be replaced by weak inequalities with a unit offset. Decompose each valid integer set into finitely many disjoint (on integer points) basic polyhedral sets. No quantifier elimination or nonlinear arithmetic is needed.

For one basic cell write its inequalities as

       A t <= b ell + c.

Include the domain 0<=t_1<=...<=t_d<=ell and ell>=2d+3, even when implied by other constraints. For a fixed real ell its section is bounded. Each vertex is given by d independent active rows, including in lower-dimensional nonempty sections. Enumerating all such row subsets yields finitely many affine rational candidates v(ell)=u ell+w. For each candidate, the values of ell for which all inequalities hold form a closed interval, possibly empty or unbounded. Compute its endpoints exactly. Choose an integer T strictly above every finite right endpoint and every finite left endpoint of an unbounded interval. Then for ell>=T the feasible vertices and their active row sets are constant as affine families. If the section is empty in this range its count is zero. Otherwise the tangent cones are fixed up to vertex translation.

Let p be the least common multiple of the denominators of all coordinates of all surviving slopes u. On any residue of ell mod p, increasing ell by p translates each vertex cone by an integer vector. By the standard rational-polytope version of Brion's lattice-generating-function theorem, the generating function of the section's lattice points is the sum of those of its vertex cones. For a generic rational linear functional, specialize the variables to exponentials in a single variable z. Each cone contribution has a Laurent expansion with pole order at most d (triangulate rational cones if necessary). Its dependence on ell=ell_0+mp is multiplication by an exponential of a linear function of m. Taking the constant term therefore gives a polynomial in m of degree at most d. This applies equally to lower-dimensional sections; their pole order is smaller. Thus the cell count is polynomial on each residue beyond T. Summing over the finite code cells gives a computable global threshold and period, and degree at most d. This also proves rationality of the ordinary generating function (a polynomial initial segment plus residue-polynomial tails).

The [gap-rank theorem](gap-rank-transition-agent3.md) supplies F(n,n-d)~2^d binom(n,d) for fixed d and the identical marked leading rate. Alternatively the q=0 part below gives the leading term directly. Therefore the degree is exactly d with leading coefficient 2^d/d! on every residue. The d=0 monoid is unique.

## 4. Analytic universal second coefficient

Use the gap relation rank q of the preceding [gap-rank theorem](gap-rank-transition-agent3.md), with all satisfied boundary equations t_i=u (u<=d+1 or u>=ell-d-2), differences t_i-t_j in {-1,0,1}, cap equations t_i+t_j in {ell-2,ell-1}, and output equations t_i+t_j-t_h in {0,-1}. Coefficients are rational row vectors in d dimensions. Their support U has size a<=3q. For fixed d the number of placements with q>=2 is O_d(n^(d-2)) by selecting independent equations, and the number of tables per fixed placement is bounded by an absolute-in-n constant (for example the finite code above). Thus only q=0 and q=1 affect the two leading coefficients.

There are binom(ell+d,d)=binom(n,d) gap vectors in all, allowing equal indices. Use 2^d tables per vector as a formal baseline. At q=0 every gap is an isolated singleton, far from the boundaries, and all pair products are anchors. Each x at gap t has two translation choices, T(x)=a_(t+1) or a_(t+2), equivalently weight w=t or t+1. All off-chain pair sums are a_min(ell,w_i+w_j). There is no cap ambiguity by the absence of cap equations. Both choices for each x always give a valid monoid of complexity ell with unique least maximal generator r. Thus baseline is exact at q=0.

We classify the rank-one corrections. An active gap is a coordinate in the support of the unique one-dimensional row space. All other gaps are isolated, separated from active gaps and boundaries, and satisfy no pair-output or cap relation involving their coordinate with nonzero coefficient. Outside a possible low rank p<r, each inactive gap contributes exactly two independent weight choices. For rank one, the only non-anchor products involving an inactive gap are its interaction with a low rank at gap zero, treated separately below. To justify independence, when all ranks below e are >=r, the active cases listed below have T^j(x)=a_min(ell,w_x+j) for j>=2, with w_x in {t_x,t_x+1}; only the adjacent-gap case may have T(x) off-chain. Every ordinary off-chain pair sum has anchor weight sum, and every nonordinary choice is either a strictly higher off-chain output of that same weight or an ambiguity between the last two anchors. In the adjacent case all off-chain pairs are ordinary, their positive inputs have gap >d+1, and all pair-output anchor indices exceed the orbit transient length. Consequently associativity on triples reduces to the total capped weight; last-two-anchor ambiguity disappears on adding any input >=r. For an exceptional off-chain output the next pair cannot be the same exceptional pair because the output is strictly above both its inputs. Monotonicity is checked against the anchor brackets and the neighboring rows: in the non-anchor and cap cases distinct gaps are separated by >1, so weights strictly increase. These facts show every listed optional choice is valid, and translation compatibility and brackets show there are no other choices. A single rank above e is absorbing top and does not change any lower operation.

### Support size one

A single coordinate can be active only by a boundary equation or a self-cap equation. The only boundary placements that differ from two ordinary types are:

- t=0: one low rank p<r. If T(p)=a_1, then associativity with r forces p+p=p, and p fixes all anchors. Each inactive high-type rank can be fixed or moved by p to the next anchor (both preserve weight); each inactive low-type rank is fixed. Exactly 3^(d-1) tables result, with all choices independent by the explicit low-idempotent decoration construction. If T(p)=a_2, then p+p=a_2 (use the T image a_3), so p itself has power length ell and precedes r; this is excluded canonically. Correction 3^(d-1)-2^d.
- t=ell-1: translation is forced to e, and the rank has no product freedom. Correction -2^(d-1).
- t=ell: the single upper rank is absorbing top. Correction -2^(d-1).

All other one-coordinate boundary placements have two ordinary translation choices and no extra product choice. For the self-cap equation 2t=ell-2 or ell-1, exactly one of these values has an integer solution for each ell. There are three, rather than two, choices for that rank's core: if 2t=ell-2 the high type may have self-sum e or a_(ell-1); if 2t=ell-1 the low type may do so. The other type is forced. This adds 2^(d-1). The net support-one correction, times the placement count n^(d-1)/(d-1)!+O_d(n^(d-2)), is the first summand of A_d.

### Support size two

The complete list, with active gaps u<=v, is as follows (all additional independent relations are excluded). Counts are for the two active ranks, before the independent factor 2^(d-2).

| Relation | Number of active types | Difference from 4 | Leading number of active gap placements |
| --- | ---: | ---: | ---: |
| v=u | 3 | -1 | ell |
| v=u+1 | 6 | +2 | ell |
| v=2u | 5 | +1 | ell/2 |
| v=2u+1 | 5 | +1 | ell/2 |
| u+v=ell-2 | 5 | +1 | ell/2 |
| u+v=ell-1 | 5 | +1 | ell/2 |

For equal gaps, two binary translation values must be nondecreasing, giving three choices. For adjacent gaps, T(x_u) may be a_(u+1), the higher off-chain rank, or a_(u+2); the higher rank has two translation choices, giving six. The eventual weights remain u or u+1 and v or v+1.

For v=2u the only optional off-chain self-sum of the lower rank occurs when both types are low, and for v=2u+1 when both are high. Weight matching by T and the anchor bracket prove necessity; the optional output is the higher rank and has the same weight as the ordinary anchor output. For the cap equations u+v=ell-2 or ell-1, respectively the both-high or both-low pair may have product a_(ell-1) or e. Mixed types have a collapsed anchor bracket, and all other products are forced. Thus each adds one choice. These cases exhaust rank-one rows with two-coordinate support: differences, the repeated-input output relation, or the cap sum. The net correction is 3*2^(d-2) n^(d-1)/(d-2)!+O_d(n^(d-2)).

### Support size three

The row must be an output equation with three distinct coordinates, so the active gaps u<v<w satisfy w=u+v or u+v+1. For w=u+v all three low types admit an optional non-anchor output of the first pair equal to the third rank; for w=u+v+1 all three high types do so. Mixed types force the pair output to the common anchor between the brackets and never admit the off-chain value. In both cases the ordinary 8 choices become 9. There are ell^2/4+O_d(ell) placements for each equation, because u<v and u+v<ell describe half of the integer triangular region. The correction is 2^(d-4) n^(d-1)/(d-3)!+O_d(n^(d-2)).

For all these counts, choosing the remaining d-a distinct inactive gaps multiplies by ell^(d-a)/(d-a)!+O_d(ell^(d-a-1)) when d>a, and by 1 when d=a. The ordering is recovered by merging the chosen active and inactive gaps, so no binomial factor choosing active index labels is missing. Removing any further independent relation costs O_d(ell^(d-2)) overall: either a second independent constraint among active coordinates, or a nonzero coefficient on an inactive coordinate fixes one more variable, with only finitely many such constraints. Boundary and parity changes in the active counts contribute only lower-order errors. Rank-one rows with several proportional representations were counted by their actual support and gap relation, not by representations. This proves the claimed universal coefficient. For d=2 the result recovers the first two terms of Luo-Sheng; for d=3 the exact formula below agrees independently. No claim is made that the lower coefficients are residue-independent.

## 5. Exact computation at d=3, with finite proof certificate

The following sources are sufficient to reproduce the theorem:

- [Fixed-defect numerical compressed enumerator](../sims/fixed_defect_enum_agent3.cpp), C++17.
- [Symbolic integer-polyhedral code enumerator](../sims/symbolic_defect_agent3.py), Python 3 and libisl (tested 0.27).
- [Exact affine-vertex threshold/period calculator](../sims/defect_period_agent3.py).
- [Per-cell quasipolynomial certificate](../sims/defect_quasipoly_agent3.py).

From the sims directory, run:

       g++ -O3 -std=c++17 fixed_defect_enum_agent3.cpp -o /tmp/fixed_defect
       /tmp/fixed_defect 3 8 100
       python symbolic_defect_agent3.py 3 --marked
       python defect_period_agent3.py defect3_cells.json
       python defect_quasipoly_agent3.py 3 defect3_cells.json

The first program enumerates numerical gap vectors and only the translation row and off-chain pairs, rejecting noncanonical chains. The other programs are a separate symbolic enumeration: all comparisons are exact integer-affine set intersections/unions; the set for each valid code is made disjoint on integer points and exported as basic cells (all exported cells have zero local division variables, asserted by the generator). Across codes the cells retain their multiplicities. Equality rows are stored as opposing inequalities. Each cell has rows (a,b_1,...,b_d,c), interpreted as a*ell+sum b_i*t_i+c>=0. Every possible affine vertex is solved by exact Cramer's rule, its feasible ell interval calculated by rational comparison; the stabilization and period argument in section 3 applies directly.

Local d=3 result (ell>=9):

       62 translation codes, 2456 pair-recursion nodes
       825 valid marked operation codes, 778 canonical operation codes
       3329 canonical basic cells, 2020 distinct row systems across both counts
       global threshold ell=26, global period bound 840
       max 8 inequalities per basic cell
       127904 exact finite lattice counts
       3360 residue values + 17 initial ell values PASS for each count

The finite checks are not a scan of all tables at n up to a large cutoff. For each cell with certified period p, count exactly at d+1 values in each residue modulo p beyond the common stabilization threshold (and all initial ell values). Aggregate the polynomial sequences by period using Newton finite differences. At the common period P=840, compare each of 840 residue polynomials at four distinct integer values with the displayed cubic; both sides have degree at most three, so equality at four points implies equality for all subsequent integers in that residue. This proves the identity for ell>=26. The 17 initial values ell=9..25 are separately exact. The checker uses only integer binomial evaluation; no numerical fitting, floating-point linear algebra, or heuristic stopping rule. The largest common period 840 is an overbound; the exact summed polynomial is period six.

The numeric enumerator additionally gives n=8..11 and matches the prior formulas at d=1 and d=2 (for n>=9). Its three-defect results at n=12..100 agree with the exact formula. The source of the preceding d=2 formula is Luo-Sheng [arXiv:2512.07499](https://arxiv.org/abs/2512.07499), credited; their abstract states fixed-defect polynomial-order bounds and an exact two-defect count. The secondary indexed formula is 2n^2-2n-8+1_(3 divides n)+1_(3 divides n+1). Scoped searches for a three-defect or all-fixed-defect quasipolynomial theorem found no prior theorem; later full primary text remains inaccessible, so external priority is pending. Independent review of the new analytic and computational arguments is required. These are companions to the original unimodality question, not claims to have resolved it in full.

## 6. Stronger gap-rank entropy encoder (analytic refinement)

The heavy-label cutoff in section 4 of the [previous proof](gap-rank-transition-agent3.md) is unnecessary. For each label v let m_v be its multiplicity among the d off-chain ranks, and choose a strict-generator basis of the quotient label space as before. Omit every basis generator, retaining exactly q off-chain ranks; the retained ranks and anchors form a closed submonoid, since a strict generator cannot be the sum of two retained smaller positive ranks.

For the mixed decoder of the previous proof, the cost along a directed unit-coordinate edge v -> v+u is O(min(m_v,m_(v+u))*log(d+2)). The weighted edge bound follows by layer cake from the already proved unweighted edge bound:

       sum_(unit edges v,w) min(m_v,m_w)
         = sum_(j>=1) # edges induced on {v:m_v>=j}
         <= (1/2) sum_j N_j log_2 N_j
         <= (d/2) log_2(d+1),

because sum_j N_j=d. Thus all mixed products cost O(d log^2(d+2)), without retaining heavy-difference basis generators. All other decoder steps (translation values, exceptional cap bits and omitted-omitted products) are unchanged; in particular the T-image of any omitted generator is retained because it strictly increases and another omitted strict generator cannot be such an output.

Consequently at a fixed gap vector of relation rank q the log number of marked tables is at most

       B_* q^2 + O((q+1)^(3/2) log(q+2) + (d+1) log^2(d+2)).

This improves the previous error and keeps the core size exactly q. Together with the placement estimate it also gives a sharper finite entropy bound by relation rank, although it does not yet settle the logarithmic critical window to relative precision or the intermediate-complexity adjacent inequalities.
