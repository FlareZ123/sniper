# Elimination of the entire three-site (4,8,12) K=6 profile

Agent 122, 2026-12-15. **Author-level bounded-profile theorem**: there is no intrinsic counterexample K<O with exactly three sites, deficits (1,2,3) and residual sizes (4,8,12). This completes the third of the four profiles left by the [dominant-row reduction](agent122-three-site-dominant.md), conditional on the cited graph lemmas and exact finite certificate bridges. No unrestricted result is claimed.

## 1. Exhaustion of the scalar cases

The [Hall-aware ledger](agent122-k6-three-site-ledger.md) and its exact integer replay leave 24 rows in 12 canonical support keys. All have B=L=0, the q12 site y odd, and no incoming hole at y. There are 21 rows with p_y=0; the other three are exactly masks 48,49,52, n=10, odd sites all three, S=5, and (p_0,p_1,p_y)=(2,1,1). The q12 row exposes both other sites in these three masks.

## 2. A stronger pure residual twelve-leaf cover obstruction

**Lemma.** In an intrinsic host with at most three sites and B=0, a q12, h=3 residual row of entirely good leaves cannot be covered entirely by pure residual paired cycles. There is no assumption of closure, and the centre may have paths on other (regular) leaves.

Each pure cycle has length at least six (A58: length five requires five deficient leaves). Therefore the cover is one 12-cycle or two 6-cycles. Choose orientation of each cycle so the ordinary step-two direction is forward. For each vertex i of a cycle with successor s, predecessor p and r=s(s(i)), A58 gives the full regular-five normal form at i:

    f(yi) = {r,z_i}
    f(i,s(i)) = {y,r}
    f(i,r) = {p(i),z_i}
    f(i,z_i) = {p(i),s(i)}

The y-group at i is {y,p(i),s(i),r,z_i}; z_i is distinct from these, and not the reverse step-two vertex. All except z_i are represented on the 13-label support consisting of y and its residual row. z_i may be hidden, and in that case we impose only the flags actually visible. Every residual edge has a mandatory internal red image r, so an independent set of four residual leaves has at most four cross flags into regular groups, and extends through every regular group. This contradicts h=3. Thus alpha(R_y)<=3 even without row closure.

Because cycle leaves have no unmatched extras at y and B=0, an image flag F(i,j,y) on a pair of residual-cycle leaves is present exactly for the prescribed paired adjacency. Indeed if both ends are nonresidual in one another it would be a paired edge; if exactly one is residual it would be an actual tag at y with a cycle source, impossible; mutual residuality is excluded.

Encode these forced flags and exact represented group memberships, with actual E,F,Q,G, every f edge having at most two represented image flags, Q meaning nonresidual neighbor, regular group relation G transitive, within-group one-way flags, group sizes <=5 and projected in/out-degree bounds for regular five-tournaments. A projected independent four-set is forbidden by the preceding argument, and a residual K5 is forbidden by the regular-group removal. Permit TWO arbitrary residual vertices to be deficient (their Q variables are unconstrained except the actual regular laws). If the actual row has fewer than two deficient leaves, designate extra saturated vertices as potentially deficient; this only relaxes. The two positions have six rotation orbits on the 12-cycle and four orbits on the two 6-cycles under independent rotations and interchange of the cycles. Reflections need not be used. This is the entire case set of the [generator](../sims/pure12_cycles122.py) (10 formulas).

All ten CNFs were locally solved by CaDiCaL 2.1.2 and their complete LRAT proofs accepted by the strict Lean 4.36.0-rc2 Std.LRAT checker. The [manifest](pure12-122-manifest.json) gives exact CNF/LRAT SHA256s, clause counts and proof action counts. This proves the lemma subject to the graph-to-CNF necessity above; no original host size bound.

For the 21 ledger rows p_y=0, pathless parity requires an even number of mixed full five/regular cycles since t_y and h_y=3 are both odd. Two mixed cycles consume ten residual leaves and leave two unable to lie on cycles; zero mixed means the lemma applies. All 21 rows are excluded.

## 3. Exact geometry of the remaining closed one-path cases

For the three remaining rows the supported saturated set consists of ten vertices all exposed by y, and both other sites are in R_y. Thus W=R_y union {y} has 13 labels and contains every residual leaf and every actual-tag endpoint of ALL rows. B=0 means every residual-source edge's two image vertices are actual tag endpoints, hence in W. In particular R_y is CLOSED: both images of each y-residual edge lie in R_y. Every regular group at y has only saturated leaves and is undamaged. All its paired cycle orbits are full fives, since A35 short regular orbits need deficient vertices.

There is one path at y. Every regular label on this path contributes all five leaves. Ordinary two-step arrows cannot change a regular label, and no ordinary R-to-regular step exists by closure. Any different-label anomalous step is sourced at a path endpoint and targets a good deficient leaf, necessarily residual at y. Delete the anomalous source endpoints (at most two). Each retained parity strand has constant label. Any regular label survives deletion because it has five leaves. If a deleted endpoint had regular label A and targeted R, its retained parity would be R and A would occur on the opposite parity; the adjacent retained neighbor of the deleted endpoint would then also be A, impossible for a paired edge. (A path of order at most two has no step-two anomaly, and in a longer path the endpoint's neighbor is retained.) There can be no different-label anomaly with a regular target. Hence there are no different-label anomalies at all, and the original path has constant labels on each parity strand.

If the path is entirely regular, it uses two complete regular fives; residual cycle parity requires zero or two mixed cycles, and two leave two residuals uncovered. Zero means the pure-cover lemma applies, even though p_y=1. If the path is mixed, it uses a complete regular five and four, five or six residuals. Odd t_y requires an odd number of mixed cycles, necessarily one. Its five residual leaves leave one, two or three residuals uncovered, too few for a pure cycle. Thus the unique path is PURE RESIDUAL.

Now the number M of mixed full cycles is even. If M=2 the path has order two (no residual-only cycles). If M=0 then all other residual leaves are in pure cycles of length >=6. Since the path is nonempty there is at most one pure cycle. Thus the exact component shapes (path order, pure cycle order, mixed cycle count) are

    (1,11,0), (2,10,0), (3,9,0), (4,8,0), (5,7,0), (6,6,0),
    (12,0,0), (2,0,2).

This is a finite cover of actual residual components, not a bound on hidden regular paths or host order.

## 4. Eight necessary component projections

The [level-1 generator](../sims/closed12_onepath122.py) uses symbolic labels for the q4 and q8 sites among the twelve residual vertices, so it covers the three masks without any additional labeling assumptions. Exactly one vertex is q4, one q8, the others saturated. The q12 row is fixed, all residual incidence counts of the other sites are exact, and all their residual-edge images are represented because W contains the entire actual-tag support. No mutual residual pair is permitted. Every site is odd. The ledger has S=5, n=10, H=4, Q=24, B=L=0. The path charge is an equality: the five odd saturated recipients each have p=3 and the five even saturated recipients each have p=1. This gives EXACT actual-tag counts (6 and 2, respectively) and site counts 4,2,2.

The other clauses are the actual E/F/Q/G projection laws, q4 residual clique, q8 alpha<=2 (cross-slot cap four), K5-free residual, residual external+reciprocal waste caps 2 and 4, closed q12 alpha<=3. At y the paired edges among represented leaves are exactly those of the prescribed pure path/cycle. Each pure leaf's group at that leaf containing y consists of y, its two image endpoints, plus its two extras; the latter are represented paired neighbors or actual tag origins at y. The exact extras count is two, with actual tag counts 2 minus paired degree. On a mixed cycle, both regular partner neighbors are outside W; each residual orbit is directed with successor the ordinary red image. The same normal form as A58 shows that f(i,successor) has its blue target as its only represented image (other image hidden), and f(i,blue target) has both hidden regular neighbors as images. Thus exact represented group membership and these flag equalities are necessary, not a claim that the hidden regular leaves can be completed.

For the pure path at y, the two-step orientation is the actual A48 exclusive ordinary/anomaly flag, with anomaly source at an endpoint, and the actual A128 forward-prefix/backward-suffix rule. The pure cycle flags are those of Section 2. The level-1 global paired constraints are exactly the A48 actual Pa predicate (which requires both paired leaves good, both edge endpoints nonresidual in one another, both adjacent to the center, and F of that edge hitting the center). A represented leaf's paired+tag count is at most two, and equals two if the regular group containing the center at that leaf is fully represented. A paired edge cannot be a residual conflict, paired triangles/four-cycles are impossible, and every two-step has exactly one direction and ordinary/anomaly alternative, the anomalous source being an endpoint. These are necessary for the actual host, whether or not its other paths are represented. In particular we do NOT use stronger level-2 red endpoint rules in these certificates.

All eight level-1 CNFs returned UNSAT and their complete LRAT proofs passed strict Lean Std.LRAT locally; the [exact manifest](closed12-122-manifest.json) includes digests and 59,114–97,150 proof actions per formula. A local command timeout interrupted the first attempt at the eighth proof file; it was regenerated separately and fully checked, with exact CNF digest unchanged. The generator is deterministic and independent of that interruption.

Together Sections 2–4 exhaust the 24 scalar rows. This excludes the entire (4,8,12) profile for K=6 with three sites. Combined with the two empty-ledger profiles and the dominant-row theorem, the only remaining three-site K=6 profile is (8,8,8), reduced to 54 canonical support keys. Independent mathematical review and CI replay remain requested. No new verified-original count.
