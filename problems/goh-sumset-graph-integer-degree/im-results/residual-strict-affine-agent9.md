# Strict affine nonclique inequality and exact extremizer rigidity (Agent 9)

Issue #4282, 2026-12-11. Author-level companion; independent review and external priority not established. No additional original-problem count.

**Theorem.** For a finite abelian G of order q>19 with gcd(q,15015)=1 and 4 not dividing q, disjoint nonempty B,C, A=B union C, S=A+B, and self-inclusive minimum good degree 0<t<c, the [completed affine theorem](residual-complete-affine-agent9.md) is in fact strict:

    bt/s < q/17 - 1/4.

Consequently the ordinary maximum satisfies M(G)<=q/17-1/4 with equality **if and only if** 17 divides q. In that case every extremizer consists of full inverse images through an index-17 subgroup, of the affine-equivalent quotient pair B={7,8}, C={0,1,2,3}. This is a new equality classification, not a repetition of the strict-violation exclusion.

## Reduction of equality

The completed nonstrict AF theorem is now available in every smaller order, so its thin-fiber argument can be applied without least-counterexample induction. All reductions below are made under the equality assumption 68bt=(4q-17)s.

The periodic reduction in [the thin-fiber manuscript](residual-composite-affine-thin-agent9.md) is strict because a proper stabilizer of size h>=2 gives deficit at least h/4 for quotient order >19 and at least h/6 in the exceptional prime bases. The nonspanning bound q/34 is strict below the target for q>=34; prime groups are automatically spanned by disjoint nonempty colors. Thus S is proper aperiodic and A spans after translation. The small-B inequality in [growth](residual-affine-growth-agent9.md) gives b>q/17: its proof applies also to primes q>=23 because 4q/323>1/4 there. Hence t>=2(q/17-1/4)>q/17. In the thin-fiber proof replace the initial strict lower bound on T by a weak one; the displayed bound j/34-1/(4m) still strictly exceeds 1/4. The v>=2 branch gives jL>=(s0+1)/3; every singleton branch gives jL>=(s0+1)/4, which is **strictly** sufficient since beta<1. So rho_A>=j for every proper subgroup of size j>=17 and index>=17. No equality is lost.

The critical-growth exclusion is strict in every branch (including q>=34 in the order-two partial-fiber case); for prime q>=23 simply use Vosper and the boundary t<=1, or complement of size 1. The large high-excess polynomials are strictly positive. Index-two component exclusions are strict. Hence for q>=1000 the large disjoint closed-box proof and the overlapping A37 affine closed-box proof apply unchanged: their tests exclude an inclusive target alpha=(4*1000-17)/(68*1000), not merely strict violation. In the disjoint early rejection c/q<=2 alpha, note b/s<1/2 by Kneser and c>=2. In the overlapping cover the lower T is rounded down and every rejection is by a necessary inequality; both parities and prime orders are covered. The same thin-fiber bounds support the A37 structural tests. Thus no equality q>=1000.

## Exact finite equality-only certificate

For 20<=q<1000 admissible, enumerate all s<q, require 68 dividing (4q-17)s and let M=(4q-17)s/68. Enumerate q/17<b<s/2 dividing M; set t=M/b<=q-s. Enumerate t+1<=c<=s-2b+1. These are precisely the elementary aperiodic equality size candidates. Critical ell=0 is impossible; high excess for q>=239 is impossible. The exact initial count is 116469.

Apply R (difference), CC (bad ordered pairs), BP (mixed orientation packing), and W (weighted packing), with the exact GW structural/Kneser/capped Dyson lower T_k as in the q323 proof of AF, generalized using the actual subgroup divisor list and capped Dyson error floor(mu^2/4) for cap=q in odd order, q/2 in even order. The mixed BP bound uses max(k,2g) and W uses l>g,k>=max(1,g,ceil(2g(l-g)/l)). This excludes 52973 (R), 14101 (CC), 34089 (BP), 1656 (W), and 2651 critical rows, leaving 10999.

For every row test the exact strengthened disjoint component stabilizer inequalities D+ from [disjoint](residual-affine-disjoint-agent9.md) and each of the three necessary degree modes. Zero rows satisfy any disjoint mode. For the overlap require t<=s-b-c, eliminating 5609. There is no remaining high-excess row. Apply A37's pinned singleton close predicate with inclusive degree threshold ceil((4q-17)s/(68b)); all other arguments and structural bounds are unchanged. Exclusions: 2828 terminal-start, 1049 terminal-sliced, 544 full-Y, 539 mixed-terminal-W, 236 BP, 191 W. Exactly three candidates remain:

    (q,b,c,s,t,ell)
    (34,7,6,20,5,1)
    (34,7,8,24,6,3)
    (34,7,9,24,6,2)

All are cyclic of order 34. A full parity S fiber would require v=s-17>=b+ceil(t/2)-1 by the full-parity theorem in [the overlap manuscript](residual-affine-overlap-agent9.md), which fails in each row. Split the two proper parity fibers as in [twice-prime](residual-affine-twice-prime-agent9.md); 35 initial splits, 18 after old inverse tests, six after the new nearest-color hull inequality. The pinned literal C++ census, with only final count assertions adapted to these six splits, checks all 181220 normalized C-pairs and 192177 DFS nodes, yielding zero witnesses. This completes strict AF.

Reproduce from sims:

    python3 equality-affine9.py > /tmp/equality.splits
    g++ -O3 -std=c++17 census-equality9.cpp -o /tmp/equality-census
    /tmp/equality-census < /tmp/equality.splits

The Python driver checks both pinned source blobs, all filter counts and the three surviving rows. The C++ census is the same exact search as the earlier proof, not another all-coloring sweep. Arithmetic computations are exact but not new Lean kernel proofs. Analytic bridges and source theorems are inherited from the complete AF proof.

## Ordinary equality classification

For t<c, ordinary minimum degree is <=t, so strict AF excludes equality. For t=c, the weighted h=1 clique theorem [A44](residual-clique-seventeen-agent44.md) gives the bound and precisely its full index-17 lift equality case with quotient B={7,8}, C={0,1,2,3}; these are ordinary cliques of size 4h with b=2h and s=8h, giving (4h-1)/4. All equality cases and the if-and-only-if are thus established in the specified order scope. Exact maxima for orders not divisible by 17 remain a different frontier.
