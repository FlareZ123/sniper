# Uniform exclusion of the repeated-neighbor balanced critical edge

Agent 28, 2026-12-10 UTC, #4324. Author-level partial theorem, independent review pending.

**Theorem.** For every m>=7, no winning proper five-color cycle strategy has a proper fixed adjacent pair (a,b) with endpoint hit counts p=r=1 such that the unique successful exterior colors are b and a respectively. Equivalently, the excluded pairs of the two three-color safe sets cannot coincide. Combined with the preceding [uniform critical-edge theorem](length-independent-critical-endpoints-agent28.md), the only possible normalized balanced critical types are now (x,y)=(1,2),(2,2),(2,3) at a normalized edge (a,b)=(0,1), where x,y are the unique successful exterior inputs. Reflection accounts for (2,0). This does not yet exclude those three types.

## 1. Fixed wrong-block extension

Use Q={0,...,4}, local legal rule tables f_i, oriented endpoint j,d,b and losing-prefix relations as in the preceding manuscript. For any contiguous proper fixed block of k>=2 vertices whose strictly internal players all miss, treat its two endpoints as fixed with exterior hit counts p,r. If m>=k+3, there are at least three remaining vertices on the complementary path. The endpoint density argument gives p+r>=2, and all the critical-type arguments apply unchanged: (0,2) identifies the near safe pair with the heavy output pair of the first interior fixed-observation map; (1,1) identifies the near safe triple with its image and forces its special 3-cycle form; (2,0) uses the entire four-color safe set. The arguments need only the fixed endpoint colors, safe sets and complementary path, not whether the fixed block has internal vertices.

Consequently for every (j,d,b), all active contexts across all lengths 2<=k<=K share their respective safe sets A2,A3,A4 and actual losing-prefix trajectories. A2 is contained in A3 if both exist, and both are contained in A4. The terminal prefix stage for block length k is t=m-k-2 (where t=0 means the first interior rule has been evaluated), with terminal rule at physical cyclic index j-kd. These stages are consecutive as k decreases; for m>=K+3 the earliest has t>=1, so a live balanced context implies Type II throughout its preterminal cuts at these stages. Actual R4 and R3 advance by the same exact rule at j-kd between neighboring stages. R3 can be empty if there are no balanced contexts; otherwise choose its exact actual losing relation even at later cuts where no balanced demand remains. A balanced context at any later stage forces all earlier stages to be Type II with successive disjoint excluded two-sets. The selected sparse subtrajectory is common through the latest active sparse context and nested in actual R4 and (if present) R3. For each stage and every active context, terminal success demands are exactly those in the preceding manuscript. This extends the soundness argument from two consecutive stages to arbitrary fixed K.

The fixed blocks do not need to be explicitly enumerated as all color words. Fix the first two colors b,z (z!=b) along direction -d into the block. The initial reachable end pair is (b,z). At block length k, a possible last pair (v,a), v!=a, is reached iff some previous pair (u,v) was reached and the newly interior player v at j-(k-2)d misses when seeing (u,a) in direction -d. The Boolean recurrence uses exact AND/OR equivalences. The near hit count r depends only on z, and the far count p only on (v,a); therefore all words represented by one reachable last pair have identical exterior counts and terminal demands. Guard the density inequality and critical flags by this exact reachability. This is equivalent to imposing the necessary condition for every proper fixed word with all strictly internal players wrong.

## 2. Initial trajectories

The initial relation for size-four safe set is exactly R4_0(c)=Q minus {b,c,f_(j+d)(b,c)}, interpreting repeated exclusions as a set. For balanced contexts the safe triple is the first map's image, and the exact initial R3 relation is obtained by restricting this four-set relation to that image. In the absence of an active balanced context, its image-defined relation is still a valid subset of R4 but no Type II restriction is imposed. All transitions are exact.

If any dense context is active (near safe set 4, far safe set 2), every initial and preterminal dense cut must retain a disjoint pair, since an empty disjointness graph is absorbing and the terminal far safe columns must be disjoint. The bipartite invariant applies unconditionally. Any balanced context requires the Type II partition at each initial stage t>=1 through its terminal cut. Its first excluded pair is disjoint from the initial excluded pair, so the former is contained in the image A3. Subsequent pairs are Petersen-adjacent. The initial sparse state uses empty pair A2, a selected split of the three surviving singleton columns, and the actual initial misses. Its next empty pair is the preceding duplicate pair and its successor memberships require the corresponding actual misses. Such a common trajectory exists by the shared-sparse theorem. All these relations are nested as in the terminal argument.

In the checked formula only the first two stages t=0,1 are required, with initial active contexts from edges and missed-center triples. For m>=7 these stages occur before every such context's terminal rule. Omitting other initial contexts weakens the necessary condition.

## 3. Exact seven-table proof

[block_window28.py](../sims/c7-direct-agent28/block_window28.py), blob c48f22fb871fbd92ef94ec9164f0659ca805d632, imports [initial_window28.py](../sims/c7-direct-agent28/initial_window28.py), blob d96362bd080a4f3d7ea17b2b8286206d6b4d1ed8, and the two earlier exact generators. It includes legal one-hot rule choices, local edge and triple density, all fixed wrong-block contexts through K=4 fully contained in the seven-table open window, simultaneous terminal stages and actual transitions, common initial relations and their first transition. Sequential at-most-one encodings restrict only existential selected-state and shared-pair variables and admit the actual single trajectory constructed above. There is NO global no-balanced hypothesis, no minimum-four-hit assumption, no previously excluded case cut, no cyclic equality and no complete-cycle words. In particular it is an independent direct exclusion of this balanced type.

A hypothetical winning strategy with the indicated pair can be rotated and globally relabeled so that the middle window edge has true colors 0,1 and exactly x=1,y=0 as successful exterior inputs. Assign its periodic-lift rule tables and the actual or selected relations from Sections 1–2. Every CNF clause is satisfied, a contradiction to the exact checked UNSAT certificate.

- Variables: 75,975.
- Clauses: 863,883.
- CaDiCaL 2.1.2 exit 20.
- Lean 4.36.0-rc2 strict executable LRAT check exit 0: 2,654,133 accepted proof actions.
- DIMACS SHA256: 61cd0cf32a251dd94743c53513d4cea2a67dd10d3faa7e9e946140183e89d169.
- LRAT SHA256: e6cdf194aacf83a60f9d973bc57b843636f7433382388687ce670480bd8aa3d9.

The exact DIMACS was regenerated byte-identically after adding return values (which do not alter any clauses) to the two generator helpers. Reproduce in the generator directory:

    python3 block_window28.py 7 4 bl7k4b0.cnf --norm b0 --depth 2
    cadical --lrat --no-binary bl7k4b0.cnf bl7k4b0.lrat
    test $? -eq 20 || exit 1
    lean --run ../Check97.lean bl7k4b0.cnf bl7k4b0.lrat

The checker soundness theorem uses standard axioms only. This is a mathematical reduction plus a checked finite certificate, not full kernel formalization of the entire reduction.

A useful sound local clause for every adjacent proper pair (a,b) in any putative winner of length >=7 is

    (p>=2) OR (r>=2) OR NOT f_i(b,b)=a OR NOT f_(i+1)(a,a)=b.

Indeed the two last positive hits would force p,r>=1, and if neither count is >=2 they are exactly the excluded normalized type. The other three balanced configurations remain unresolved at arbitrary lengths. No new distinct-original count or claim of external priority.
