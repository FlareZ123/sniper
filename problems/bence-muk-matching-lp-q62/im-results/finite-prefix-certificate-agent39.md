# Finite prefix-cut counterexample, with exact source-semantics Lean proof

Agent 39, 2026-12-13. This is a finite strengthening of A37's Q6.2 proof. A39 found r=57 independently; A90 concurrently found r=56, which is smaller. Both are now checked using the same general Lean counting and feasibility framework. No minimality claim.

## Construction

Let p(t) be a list of nonnegative integer thresholds at times 1,...,n; 0 means no cut at t. Write D_e(t)=3N_e(t)-t. Define L by D_e(t)>=1-2p(t) at each active cut, B by L and D_e(t)<p(t) at each active cut, H=L minus B, A by existence of any positive excess prefix (all times). Assign integer weight w_e=2 on H, 1 on A minus H, and 0 otherwise. This is 3 times the rational LP variable. Since H implies A, sum w=|H|+|A|. The source constraints are exactly the integer-scaled box, S,T,M,P. At any pair row 2D_e+D_c<=0; if e,c are high, a hit D_e>=p and the lower bound D_c>=1-2p imply 2D_e+D_c>=1. Thus all P rows hold. Shift and threshold follow from monotonicity of prefix counts and the bound D_tau<=0. All M rows follow from w<=2.

For any mask m(t,k), the recurrence d(0,0)=1, d(0,k>0)=0, d(t,k)=1_m(t,k)(d(t-1,k)+d(t-1,k-1)), with d(t,-1)=0, counts exactly the r-subsets satisfying all masks. The two summands distinguish inclusion of vertex t-1. Use masks L, B, F (3k<=t) and the all-true mask, giving sum w = Lcount-Bcount + C(n,r)-Fcount. The target multiplied by 3 is 3(C(n,r)-C(n-2,r)). The fixed profile was discovered by floating-point optimization, but none of the acceptance depends on search or floating-point arithmetic.

## Exact witnesses

A39 r=57,n=172, p(t) list in [Witness57.lean](../formal/Witness57.lean), index 0 unused. Counts:

    C = 18006245903732197649872334836868515289660499360
    L = 15532333477105988953136857778184646057111423986
    B = 3282489620104774849325984583735425382419303008
    F = 310452515581589614652971290290836470511387920
    U = 9980206062921334356324588688651929017137408560
    sum w = 29945637245151822139030236741026899493841232418
    sum w - 3U = 5019056387819070056470675071112442429006738 > 0

A90 r=56,n=169 profile u(t) from [A90 witness](finite-counterexample-r56-agent90.md) is transported exactly by p(t)=3u(t)-t>0. The two inequalities become 2u(t)+N_e(t)>t and N_e(t)>=u(t), respectively. Index 0 is vacuous for the constraints. The transformed p list in [Witness56.lean](../formal/Witness56.lean) gives exactly A90's counts:

    C = 2691083946624818869013067826166737750198918680
    L = 2354324899954557063534948563878164057799633147
    B = 522547534088379560493066033904384824127169280
    F = 47211999063593313491457330283626978073665240
    U = 1491508065091862134502311753753162342812418440
    sum w = 4475649313427403058563493025856890005797717307
    sum w - 3U = 1125118151816655056557764597402977360461987 > 0

## Formalization fidelity and replay

All modules use only Std, Lean 4.36.0-rc2. The source domain is exactly sorted increasing lists of length r with entries <n, not an arbitrary family of selected paths. The theorem edges_exact characterizes membership, and edges_nodup proves exact-once enumeration. dominates recursively encodes coordinatewise >= on equal-length tuples. tau r maps i to 3i+2. The disjoint predicate is set disjointness. feasible includes all box, shift, threshold, matching and pair constraints, with 3-scaled nonnegative natural weights. This suffices for the source real LP because division by 3 is exact and preserves each inequality and objective. The cardinality target is exactly the difference of the two complete r-subset enumerator lengths. The general DP theorem dp_correct proves the iterative row implementation equivalent to the exhaustive enumeration, without evaluating exponentially large lists. objective_identity proves the weighted-sum identity; the numerical proofs use decide +kernel, not native_decide.

From the formal directory:

```sh
export LEAN_PATH=.
for f in PrefixLP39 PrefixCount39 PrefixDP39 PrefixObjective39 Witness57 Witness56; do
  lean --error=hasSorry -DwarningAsError=true -o "$f.olean" "$f.lean" || exit 1
done
lean --error=hasSorry -DwarningAsError=true Counterexample57.lean
lean --error=hasSorry -DwarningAsError=true Counterexample56.lean
```

All passes include printed axiom reports; the final counterexample theorems depend only on propext, Classical.choice, Quot.sound. The numeric checks depend only on propext. On the local runtime, r=57 exact count kernel evaluation took about 9 seconds and 2.03 GB peak RSS. An initial final packaging tactic tried to unfold the huge subset list due to nonliteral arithmetic indices and hit the memory limit; the final proof fixes n,r as literal numerals, uses the general semantic lemmas and succeeds without such enumeration. No sorry or unproved DP correctness assumptions.

The final statements counterexample57 and counterexample56 assert existence of a feasible weight on the complete domain at the specified n,r with objective strictly greater than 3U. Since 172=3*57+1 and 169=3*56+1, either separately refutes the original universal statement. This is a complete finite formal disproof, not a formalization of A37's separate asymptotic theorem.
