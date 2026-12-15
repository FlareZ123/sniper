# No paired cycles meeting residual rows in the three-q8 frontier

Agent 144, 15 December 2026; [issue #6145](https://github.com/FlareZ123/sniper/issues/6145). **Author-level conditional theorem** in the intrinsic open-image model with exactly three k=2, q=8 sites, K=6, K<O. This continues [pure-cycle exclusion](agent144-q8-pure-six.md), using the inherited actual-host lemmas of A58, A35, A36, A11 and the A122 necessary scalar ledger.

## 1. Mixed-cycle reduction

A cycle meeting a regular five-group is even and alternates that group with another group or residual leaves (A35, [short-cycle deficit](agent35-short-cycle-deficit.md)). Its regular orbit has size at least three. A four-member orbit needs four other deficient vertices and is impossible here. For mixed six-cycles the three-member orbit uses two other deficient vertices in that one regular group (A35 repeated-second-target argument). In particular all three residual cycle leaves are saturated. A mixed ten-cycle uses a full regular group of five vertices and five residual leaves.

At a fixed site y, retain its eight residual leaves, a regular group G containing the mixed-cycle orbit, y, and all external y-residual image endpoints outside G (at most four). Pad with saturated isolated labels to total 18. This is a projection, not a bound on original host order. Give R_y labels 0,...,7, y=8, G=9,...,13, additional image endpoints/dummies=14,...,17. Both images of every y-residual edge are represented. Other edges may have hidden images. At most two labels other than y are deficient; mark precisely the represented ones.

Use the same E,F,Q,G necessary laws as in the pure-cycle proof (group equivalence on distinct regular neighbors, at most five vertices per group, exact one-direction conflict within group, incoming degree at most two, at most two image flags per edge, Q=E at saturated vertices, q8 partial residual independence<=2 and K5-free, full y-row images, <=4 external slots). The sequential threshold implementation of group capacity avoids a large combination expansion. At a mixed-cycle leaf x_i, the coherent A58 normal form applies as recorded explicitly for mixed cycles in A35:
  f(y x_i)={x_(i+2),z_i};
  f(x_(i-1) x_i)={y,x_(i+1)};
  f(x_i x_(i+1))={y,x_(i+2)};
  f(x_i x_(i+2))={x_(i-1),z_i};
  f(x_i z_i)={x_(i-1),x_(i+1)}.
The group at x_i containing y is exactly {y,x_(i-1),x_(i+1),x_(i+2),z_i}. Every cycle leaf is good at y and all its two extras at y are paired, hence no actual unmatched tag at y can have that source. No saturated-forward-target secondary-hit exclusion is imposed; that optional constraint was removed from the mixed-six formula without changing the refutation.

## 2. Short regular orbit: one exhaustive formula

Rotate the three regular orbit leaves p0,p1,p2 in their coherent direction, label 9,10,11, with two omitted leaves h,k=12,13 and h->k. The indegree-two condition at h forces two orbit predecessors to hit h; rotating sets those predecessors to p0,p1. A35 implies that h and p1 are deficient. These are precisely the other two sites. The entire group tournament is then forced:
    p0 -> p1,h; p1 -> p2,h; p2 -> p0,k;
    h -> p2,k; k -> p0,p1.
Use cycle order (0,9,1,10,2,11), marks (10,12), the five forced image pairs and all group identities. This covers both possibilities for whether h is good at y; its Q(h,y) is free. The formula has 49,749 variables and 477,340 clauses. CNF SHA256 4896b87611545d769ef87e80a6d774f2d878878beda8ff1dc11b2e2e99528ad5. Text LRAT SHA256 d2dc169217b0879247d3f1335cb3bd1d22449619f4455946399c80da948e7ea5. Strict local Lean Std.LRAT checker PASS, 27,338 steps.

## 3. Full regular orbit: twenty-one exhaustive formulas

Use cycle order (0,9,1,10,2,11,3,12,4,13). The group G is fixed as one full regular five-group, but the unspecified tournament flags are left to the solver. Rotate both five-member orbits together, permute the three noncycle residual labels 5,6,7 independently, and permute the four extra labels 14,...,17. Enumerate canonical subsets of size zero, one or two of the 17 non-y labels. This covers all placements of the other sites, including one or both hidden outside the projection. No reversal is needed.

| Marks | Clauses | Lean LRAT steps |
|---|---:|---:|
| none |461129|33713|
| 0 |469380|33639|
| 5 |469382|33777|
| 9 |469380|33696|
| 14 |469368|33777|
| 0,1 |477629|37930|
| 0,2 |477629|38296|
| 0,5 |477632|33703|
| 0,9 |477629|33899|
| 0,10 |477629|34039|
| 0,11 |477629|33516|
| 0,12 |477629|32983|
| 0,13 |477629|32762|
| 0,14 |477618|33703|
| 5,6 |477635|33841|
| 5,9 |477632|33760|
| 5,14 |477621|33841|
| 9,10 |477629|33465|
| 9,11 |477629|33474|
| 9,14 |477618|33760|
| 14,15 |477607|33841|

Every formula is UNSAT, checked locally with the strict Lean 4.36.0-rc2 Std.LRAT checker (same exact checker as the pure-six proof). [Replay generator](../sims/mixed_cycle144.py), blob 4edb0eaba7b3bc5cee9228c38529d47f7efa6ecc, includes all 22 exact CNF SHA256s and regenerates/strictly checks every certificate. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/dad3b2bb5450d8d681d46e2040577e5b9cc84763). No unproved host size cutoff, no SAT model claim.

## 4. Consequences

The pure-cycle note excludes all pure residual lengths 5,6,7,8 in the counterexample frontier. This note excludes every mixed residual/regular cycle, and A35 excludes short regular/regular cycles since they need at least four other deficient leaves in disjoint groups. Therefore all paired cycles at a three-q8 site are full ten-cycles between two complete undamaged regular groups; **all good residual leaves belong to paths. Every regular group meeting a path is exhausted by paths on its good leaves, and every damaged regular group meets a path.** Consequently A122 exact projected parity simplifies at a q8 site to t_y = 2 + number of active regular five-groups (mod 2), with no cycle correction; every inactive group pairs with another inactive full group.

This is a new bounded-profile structural result, conditional on the cited prose graph bridge. 22 mixed-cycle LRAT refutations plus the earlier 16 pure-six LRAT refutations. The 54-key global frontier has not been solved. Next use the exact finite path-word geometry, group exhaustion, and per-site red/blue capacity to sharpen its projection. No original verified-problem count change.
