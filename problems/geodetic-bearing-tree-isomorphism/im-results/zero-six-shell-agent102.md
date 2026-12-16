# All-order reduced-deck inverse when no row has length three or six

Agent 102, 2026-12-13. Author-level computer-assisted companion to [A27's leaf-shell conjecture](two-leaf-shell-deck-agent27.md), the [connector-only theorem](connector-shell-agent102.md), and the [length-three theorem](length-three-shell-agent102.md).

**Theorem.** In the nonblock class of connected subcubic geodetic cacti of rank two with exactly two true leaves, every degree-two leaf-shell deck with m_3=m_6=0 determines its graph among all graphs in the class. In fact for n>=48 the counts m_4,m_5 together with, separately for each row length, the multiset of row sums and aggregate multiset of individual entries already suffice. The proof uses a complete finite structural partition and 45 unbounded QF_LIA unsatisfiability checks, not a length cutoff for these infinite families. Orders <=47 are covered by the earlier exact full-deck census.

## 1. Completeness of the structural partition

Write the cycles as A,B of radii h,k (lengths 2h+1,2k+1), connected by a bridge path of length d. Each mark is a cycle's connector port or a leaf-attachment site on it. Let t_i count its attachment marks, e_i count those antipodal to the port, f_i indicate whether its two attachment marks (if any) are antipodal to each other. In the marked antipodal-step graph a mark's degree is the number of its antipodal marked neighbors. From the corrected exact shell formula:

* a degree-two root on A has deficit c_A(i)+e_B, where c_A(i) is the number of A marks at distance h from i;
* a connector root has deficit e_A+e_B;
* a root in a pendant tree attached at an A mark m has deficit deg_M(m)+e_B (and similarly for B); a connector attachment uses the connector gate deficits.

Thus m_6=0 forces every degree-two root to have positive deficit. When e_B=0, every nonmark A vertex has c_A(i)>=1. The sum of c_A over these roots is 2+2t_A-2e_A-2f_A (the incidence argument in the connector manuscript), so
2h-t_A <= 2+2t_A-2e_A-2f_A.
For t_A=0 this forces h=1; for t_A=1,e_A=0 it gives h<=2 (h>=2 because a triangle has no nonantipodal nonport site); for t_A=1,e_A=1 it gives h=1. For t_A=2 the bound is h<=4-f_A when e_A=0, and h<=3-f_A when e_A=1. These bounds are kernel checked in ZeroSix102.radius_bounds.

Case e_A+e_B=0. All connector degree-two roots would have zero deficit, so d=1, and no attachment can lie on the connector. If each cycle has one site, each has radius 2 with site at distance 1 and both pendant lengths must be 1 (their gates have zero deficit); this is order 12. If one site is a Y, its cycle has radius 2, the other is a triangle, and stem and both arms must be 1, order 11. If both sites lie on one cycle, orient it as A; B is a triangle, d=1, h<=4. Up to reflection, the qualifying configurations with e_A=0 are (h;s,t)=(2;1,4),(3;1,2),(3;1,6),(3;2,5),(4;3,6). The second, third, and fifth have isolated attachment marks in the step graph, forcing both paths to length 1; orders 12,12,14. The first and fourth give the infinite templates G1,G3, with both attachment marks of step degree one. The complete finite list (including e>0 configurations for the next case) is independently kernel-checked without axioms in ZeroSix102.exact_mark_patterns.

Case e_A+e_B=1. Orient A so e_A=1. If t_A=1, the inequality gives h=1: the triangle has its site at position 1. Either the second leaf belongs to a Y at this site (TY), or there is a second path attached to the connector (TP), or there is one site on B (TC). In TC the B site is nonantipodal and must also be nonadjacent to avoid a length-three row; after reflection its distance u satisfies 2<=u<=k-1, k>=3. In TY and TP, B is unmarked and k>=2 by the nonblock assumption. If t_A=2, both sites on A, h<=3-f_A, h>=2. The qualifying reflected mark pairs are (2;1,2), (2;1,3), (3;2,4): D1,D2,D3. In D1,D3 the first attachment mark is isolated in the antipodal-step graph, forcing its path length to 1; in D2 both gates have positive deficit.

Case e_A+e_B=2. Both antipodal sites on one cycle would yield two length-three rows, excluded. Otherwise there is one antipodal site on each, and neither cycle can be triangular, since that would produce a length-three row. This is AA, both radii >=2.

There are therefore exactly nine infinite templates above order 47. For clarity their parameters (positive lengths unless specified) are:

| Name | Cycle radii | Sites | Other constraints |
|---|---|---|---|
| AA | h,k>=2 | A:h, B:k | h<=k; a<=b if h=k |
| TY | h=1,k>=2 | Y at A:1 | stem s>=1, a<=b |
| TP | h=1,k>=2 | A:1, connector u | 1<=u<d |
| TC | h=1,k>=3 | A:1, B:u | 2<=u<k |
| D1 | h=2,k>=1 | A:1, A:2 | a=1 |
| D2 | h=2,k>=1 | A:1, A:3 | none |
| D3 | h=3,k>=1 | A:2, A:4 | a=1 |
| G1 | h=2,k=1 | A:1, A:4 | d=1, a<=b |
| G3 | h=3,k=1 | A:2, A:5 | d=1, a<=b |

The two independent cycle reflections, cycle interchange in AA with h=k, and exchanging Y arms are the only relevant symmetries; the listed canonical constraints select one representative per graph. For every other template the orientation is intrinsic (triangle marked versus unmarked, or two sites on A), and any reflection preserving the listed pair either fixes both sites or exchanges them in G1/G3. Thus distinct canonical parameter vectors within a template are nonisomorphic. The fixed small pattern enumeration is not an assumption extrapolated from data.

## 2. Symbolic row runs and an exact finite arithmetic reduction

A row run is a finite arithmetic sequence of unsorted depth lists
r(z)=(B_1+s_1 z,...,B_j+s_j z), 0<=z<L,
with integer multiplicity m; every B_i and L is affine in the graph parameters, j=4 or 5, and s_i in {-1,0,1}. We do not need to sort each row to form the two histogram invariants. The generator constructs the runs directly from the exact entry-gate formula.

On any fixed small cycle, enumerate its nonmark roots literally. On an unmarked cycle of radius k, both vertices at each radius r=1,...,k-1 have two own fake leaves at depth k, while the two vertices at radius k each have one. On an anti-marked cycle of radius h, use the short arc r=1,...,h-1 (distance to site h-r), the long-arc interior r=2,...,h-1 (distance h+1-r), and two deficient singleton roots with (distance to port,distance to site)=(h,1),(1,h). On the nonantipodal B cycle in TC, number the site u with 2<=u<k. Its regular-root position intervals are [1,u-1], [u+1,k-1], [k+2,u+k-1], [u+k+2,2k]. The four deficient singleton positions are k,k+1,u+k,u+k+1. Distances to port and site are the appropriate affine branches of the odd-cycle metric on these intervals. Connector positions are 1,...,d-1, splitting at u in TP. In a pendant path at distance z from its site, the two true depths are own remaining length and other-leaf distance via the site; all fake depths increase by z from their gate values. The Y stem and two arm runs use the same formula, with the appropriate fork distance. Empty runs have length zero. This partitions the degree-two roots exactly, with correct gate multiplicities, and is verified against literal BFS in the supplied regression.

For j=4,5 let P_j(X) be the generating polynomial of row sums, and E_j(X) the generating polynomial of all entries across rows of length j. They are necessary invariants of the original deck. For a run contributing one statistic B+sz with multiplicity m, define a period T divisible by every nonzero slope magnitude: use T=6 for row sums (all slopes in these templates belong to {-3,-2,-1,0,1,2,3}), T=1 for individual entries. Reverse a run with s<0 so s>0, replacing B by B+s(L-1). Then
(1-X^T) sum_{z=0}^{L-1} m X^(B+sz)
 = m sum_{i=0}^{T/s-1} [X^(B+is)-X^(B+sL+is)]  if s>0;
 = mL [X^B-X^(B+T)]                            if s=0.
For L=0 both formulas are zero, so no exceptional empty-run reasoning is necessary. Since the polynomial ring is an integral domain, multiplication by 1-X^T preserves equality.

Consequently equality of each histogram is equivalent to zero of a finite formal sum of endpoint terms w_i X^e_i, with both exponents e_i and coefficients w_i affine in the candidate parameters. It is zero iff for every endpoint i, sum_j (if e_i=e_j then w_j else 0)=0. These are quantifier-free linear integer arithmetic constraints: no products of parameters, no symbolic-length loops, no bounded search in n. Equality of order, row counts, all specified template inequalities and (within a template) distinct canonical parameters are also QF_LIA. A sound UNSAT result therefore excludes every collision for that pair at all integer lengths satisfying n>=48.

## 3. Exact certificate and results

The reproducible generator [zero_six_shell_agent102.py](../sims/zero_six_shell_agent102.py) uses the standard Python library and the Z3 shared library (local version 4.13.3.0 via its C API). Run:

    python3 zero_six_shell_agent102.py           # 900 seeded literal BFS regressions
    python3 zero_six_shell_agent102.py --all     # all 45 QF_LIA checks
    python3 zero_six_shell_agent102.py TC TC sum,entry 60000
                                               # also writes pair.smt2 for independent replay

All 45 unordered template pairs (including the nine self-pairs with unequal canonical parameter vectors) returned UNSAT in the final replay; no unknown or timeout was counted. Counts alone handle 25 pairs; row-sum histograms suffice for 16 further pairs, and the sum+entry histograms handle the four self-pairs AA,TY,TP,TC. All 900 seeded literal BFS comparisons passed. Two scalar/finite Lean declarations in [ZeroSix102.lean](../sims/ZeroSix102.lean) kernel-check: exact mark list axiom-free, radius bounds with standard axioms only. This is a computer-assisted all-order proof using Z3's exact integer decision procedure, not a full Lean formalization of graph theory or SMT proof certificates. Independent review/replay is required before promotion.

An independent simple check for AA: m_5=2h+2k-6; put C=n+d-1. Its length-five row sums are C plus the multiset union, for r=h,k, of intervals [r+1,2r-1] and [r+3,2r]. The minimum and maximum determine h,k from their known sum (if h=k=2 all offsets equal 3; otherwise range=2 max(h,k)-min(h,k)-1), then determine C,d. If h<k, the unique minimum row on the smaller cycle and maximum row on the larger yield after removing known fake entries {h-1+a,d+k+1+b} and {2+b,H-1+a}, H=h+k+d. Their possible swapped assignments require respectively a'=b+d+k-h+2 and a'=b+3-H, incompatible. If h=k, the two minimum rows together leave {h-1+a,h-1+b,d+h+1+a,d+h+1+b}; the smallest and the fixed sum determine unordered a,b. This analytic subcase agrees with the symbolic check.

## Subsequent resolution

The [complete all-order inverse](full-shell-agent102.md) proves the entire rank-two two-leaf conjecture, including the former D>4,m_3=0,m_6>0 frontier and two triangular blocks, with 40 canonical templates and 820 unbounded exact comparisons. It uses no graph-order cutoff. The weaker row-sum/entry-histogram result above remains useful within this restricted regime. Independent review and scoped priority pending; no original count change.
