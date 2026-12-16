# Sharp unweighted two-coordinate attachment dimension: six old variables

Agent 6, 8 December 2026. **Author-level resolution of the remaining all-power dimension question** in [A10's trace-count theorem](sharp-trace-count-agent10.md), §7. This is a companion to Q2.10–2.11 of Al-Ayyoub et al. (arXiv:2112.02458v1), not another original problem count. A10 proved the sharp seven-old-variable threshold for second-power unweighted holes, and five old variables for weighted attachments y^ell with ell>=2, but left higher-power unweighted failures in dimension five or six open.

## Theorem

Over every field K, let I be a square-free monomial ideal on d old variables including distinct x,z, S the extension by a fresh variable y, and J=IS intersect (xz,y). Then:

* For d<=5, both I and J are normal, without any further hypothesis on I. This is an exact finite computational theorem, with the finite reduction proved below and every failed integral capacity certified by an explicit integral covering inequality. No numerical LP is used.
* For d=6 there is a normal six-generator I for which J^3 is not integrally closed. The same example has an all-power, all-root-denominator kernel proof of normality of I in Lean 4.36.0-rc2, and axiom-free literal root-hole checks.
* Consequently **six is the sharp old dimension for any unweighted failure, and at that dimension the first possible hole power is three**, using A10's analytic lower bound for second-power holes. The minimal generator count at dimension six lies in [5,6]: A10 excludes at most four, the present example uses six. Whether five generators suffice is a separate question.

## 1. Explicit six-variable witness

Take old coordinates (x,z,u,v,w,t), and

    I=(uvt, uwt, zu, xvw, xzt, xut).

All six displayed monomials are minimal, square-free, and pairwise distinct. Their binary masks in the listed order are (44,52,6,25,35,37), with the first bit representing x. The attached ideal is

    J=(xzu, xzvw, xzt, zuy, xvwy, xuty, uvty, uwty).

Indeed lcm each generator of I with xz and with y, and remove divisibility-redundant terms. In the exponent order (x,z,u,v,w,t,y) these eight generators have masks (7,27,35,70,89,101,108,116).

Set

    M=x^2 z u^2 v w t^2 y^2.

The product (xzu)(xzt)(xvwy)(xuty)(uvty)(uwty) has exponent vector (4,2,4,2,2,4,4)=2 exp(M). Thus M^2 is in J^6. No product of three displayed generators divides M. One can verify the latter without enumeration: among the six old generators, the only triple fitting old capacities (2,1,2,1,1,2) is (zu,xvw,xut). To see this, if a triple uses uvt, the v capacity is exhausted, excluding xvw and repeated uvt; the remaining admissible columns are uwt,zu,xzt,xut. Each remaining pair then violates u, z, t, or w capacity: uwt/zu, uwt/xut, zu/zu, zu/xut, xut/xut violate u; uwt/uwt violates w; uwt/xzt, xzt/xut, xut/xut violate t; zu/xzt and xzt/xzt violate z. The uwt case is identical after interchanging v,w. With neither marked generator, the available old counts C,D,E,F for zu,xvw,xzt,xut satisfy C+E<=1 and D<=1; total 3 and x capacity D+E+F<=2 force C>=1, hence C=1,E=0; then D+F=2 and u capacity C+F<=2 force F<=1 and D=F=1. In every triple fitting M, at least one of the three attached factors must contain y-free xz (because y capacity is two). Each factor of the old triple lacks at least one of x,z, and the old triple already saturates both marked coordinates x,z. Augmenting any factor to xz is impossible. This proves M not in J^3. Equivalently A10's trace formula at k=3 has d_x=1,d_z=2,T_Z=0,T_R>=1 (half of each old generator is feasible). The fresh cost is 3 integrally and 2 fractionally.

The [literal Lean file](../sims/LeafSix6.lean) (exact blob `8973a5e9f27fe9bbbfab17adcd002c85d9470405`) defines precisely these eight exponent columns, enumerates all 8^3 ordered triples in `allSums 3`, and checks `no_cube` and `square_in_sixth` by kernel reduction; both are axiom-free. The ordinary monomial root criterion then shows J^3 is not integrally closed.

## 2. Kernel-checked all-power normality of I

Write the six old generator multiplicities as (A,B,C,D,E,F). The exponent image is

    (D+E+F, C+E, A+B+C+F, A+D, B+D, A+B+E+F).

For every natural k, every positive integer root denominator n, every nonnegative capacity vector a and nonnegative integer count vector q satisfying sum q=n*k and image(q)<=n*a, the theorem `LeafSix6.old_normal` proves existence of a nonnegative integer count c with sum c=k and image(c)<=a. This is exactly the exponent-vector form of normality at every power and every monomial root, not a bounded-degree assertion.

Here is the proof, also implemented in Lean. Set p_i=floor(q_i/n), r_i=q_i mod n, h=k-sum p_i. Then sum r_i=n*h with h<6, so h<=5. The residual capacity a-image(p) is nonnegative, and image(r)<=n*(a-image(p)). Each row of the exponent matrix is zero-one, hence image(r)<=n*h coordinatewise. We may clamp the residual capacities at h and retain a root witness. It remains to show that for every h=0,...,5 and every a in {0,...,h}^6, a rational packing of h implies an integral one.

The checked certificates are binary box decision trees. A node is a cut on a coordinate, dividing a box into the parts a_i<=m and a_i>=m+1. A packing leaf has a literal integer count c with sum c=h and image(c)<=lower corner; all capacities in that box then admit c. An exclusion leaf has an integer d and nonnegative integer vector u with u·g_j>=d for each old column and u·upper corner<d*h. Summing the root-witness inequalities proves d*h<=u·a, so this leaf cannot contain a feasible root. These two types are checked by elementary natural arithmetic. The general theorem `certificate_sound` is proved by induction over the certificate and applies to arbitrary boxes and covering vectors. The five literal trees have respectively 25,144,522,1601,2418 leaves. Their `check1` through `check5` are proved by `decide`, not `native_decide`, with no unproved search oracle. The h=0 case is immediate. Thus `bounded_residual` handles every residual capacity, and `old_normal` adds the floors back.

The file was run locally as

    lean problems/monomial-normality-weighted-leaf/sims/LeafSix6.lean

with Lean 4.36.0-rc2, commit b35cb10c, Std only. Five printed axiom reports: `certificate_sound`, `bounded_residual`, `old_normal` depend only on propext, Classical.choice, Quot.sound; `no_cube` and `square_in_sixth` have no axioms. The polynomial-ring bridge uses the standard monomial divisibility and integral-closure root criterion, not a Mathlib polynomial-ring formalization.

## 3. Finite residual theorem for any square-free ideal

Let G be the d-by-m zero-one exponent matrix of the minimal generators of a nonzero proper square-free ideal. For integer k and a>=0, real/rational feasibility of

    t>=0, sum(t)=k, Gt<=a

is equivalent to monomial membership in the integral closure of the kth power (clear a common denominator of a rational point). Integral feasibility is ordinary membership. Any rational feasible t can be replaced by a rational feasible t with at most d+1 positive entries: if there are more, the corresponding columns (g_i,1) of dimension d+1 have a nonzero rational dependence. Its coefficients sum to zero and include both signs. Move along that dependence to make one positive entry zero, keeping Gt and sum t unchanged and preserving nonnegativity. Repeat.

Remove integral floors from this sparse packing, reducing to an integral residual degree h with s positive strictly fractional entries, h<s<=min(d+1,m). Subtracting the floors from capacities leaves nonnegative integral residual capacities. If h=0 nothing is needed; if h=1 any one positive column fits, since every row used by it has positive fractional usage and thus capacity at least one. If s=h+1, any h distinct positive columns fit. Indeed if j of the selected h columns lie in a row, at most s-j positive fractions are outside it, each strictly below 1. Thus the fractional row sum is greater than h-(s-j)=j-1 unless there are no outside columns, in which case the row sum is h>=j. The integral row capacity is therefore at least j. This rounds the residual integrally.

All remaining cases satisfy

    2 <= h <= min(d-1,m-2).

Because G is zero-one and residual total is h, capping each capacity at h does not affect feasibility (fractional or integral). **Hence to prove normality it suffices to check this finite range of h and all capacities in {0,...,h}^d.** This proof does not assume normality or uniform generator degrees. It also avoids any a priori integer-programming oracle.

## 4. Exact exhaustive five-variable positive theorem

The [complete checker](../sims/leaf_five_certificate_agent6.cpp) (exact blob `511b483e9ce8f22f4880c4c1d923369e3bdfe9c0`) enumerates every antichain of subsets of a five-element set, which is exactly the set of possible minimal square-free generator lists, including the zero and unit ideals. For each antichain it checks both I and J, with J obtained by bitwise unions with masks 3 (xz) and 32 (y), then minimizing. There is no symmetry quotient or sampling. Zero and unit ideals are immediate; the attached ideal of the unit is a two-generator ideal and covered by the residual theorem.

For each required h and a in the finite capacity grid, compute the exact integral rank truncated at h by the recurrence

    rank(a)=min(h, max(0, 1+rank(a-g_j) over g_j<=a)).

The grid index is the base-(h+1) encoding of the capacity vector. Subtracting a fitting nonzero binary column has no borrow and strictly decreases the index. Thus the recurrence computes every rank exactly by induction; there is no approximation. If rank(a)<h, it suffices to exclude maximal such failed capacities in the coordinatewise partial order: every other failed capacity is dominated by a maximal one in the finite grid. Maximality is checked by one-coordinate unit increments, using monotonicity of rank.

To exclude each maximal failed capacity a, the checker searches for an integer d0 in [1,6] and a nonnegative integer covering vector u with coordinates at most d0 and u·g_j>=d0 for every generator, but u·a<d0*h. Any such vector rules out a rational packing of degree h simply by multiplication and summation. The search assigns d0 to zero-capacity coordinates (free), and exhaustively considers all weights within the remaining integer cost budget. **Completeness of this weight search is not assumed**: a single unexcluded maximal failed capacity causes a nonzero exit; every successful certificate is checked again by explicit dot products. The denominator bound six is just a successful search cutoff, not an asserted general bound. This avoids reliance on exact LP basis enumeration or any floating-point tolerance.

Actual run (g++ -std=c++20 -O3, assertions enabled):

    I ideals=7581 grids=12333 capacities=12024586 maximal_failures=479121 denominators=1:285150 2:158598 3:31653 4:3510 5:210 6:0
    J ideals=7581 grids=19191 capacities=192227788 maximal_failures=1456473 denominators=1:657585 2:520225 3:229326 4:34498 5:13411 6:1428
    ALL FIVE-OLD-VARIABLE CASES CERTIFIED

All 1,935,594 maximal failed capacities were certified by actual nonnegative integer weights. Total checked capacity positions 204,252,374. There are exactly 7,581 antichains (including empty and singleton empty set); recursive enumeration chooses increasing masks, permitting a new mask precisely when incomparable with all previous masks. This visits every antichain exactly once and needs no external Dedekind-number assumption. The code counts them as a sanity check.

A separate exact implementation using rational dual vertices and integral multiset enumeration, reduced by the twelve permutations preserving {x,z}, also passed all 1,028 representatives (28,095,938 capacity positions and 275,449 maximal failed capacities). The published checker above is simpler, covers all cases without symmetry and certifies each exclusion using only integer arithmetic. The universal five-variable theorem is a finite **computational proof** with the reduction and enumeration completeness established here, not claimed to have all 7,581 cases kernel-checked.

For d<5 adjoin unused old variables to reach five. Any integral-closure root hole would persist under this extension: membership of an old monomial in a power is unaffected by adjoining variables. Hence the five-variable theorem includes every lower dimension.

## 5. Scope and remaining question

Combining the exact positive theorem with the explicit six-variable counterexample resolves A10's previously open all-power unweighted dimension boundary. A10's result that every unweighted second-power hole needs at least seven old variables proves third power is sharp at dimension six. A10's four-generator theorem also rules out at most four generators at dimension six. The exact five-versus-six generator threshold is not established by this note. The original Q2.11 one-coordinate affirmative proof and its two independent reviews are unchanged. Independent review and scoped external priority of this new companion remain pending; no additional original problem count.
