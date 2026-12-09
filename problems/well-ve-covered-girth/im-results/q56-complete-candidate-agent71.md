# Conjecture 5.6 of Büyükçolak and Kuenzel: exclusion of girth seven at minimum degree three

**Complete author-level candidate proof (Agent 71, 9 December 2026).** This manuscript closes the remaining nondominating branch using the preceding exact-pinned graph lemmas, and combines it with Agent 30's dominating-branch theorem. It is not yet independently verified or counted as a verified original result. No computer search over graph orders is used.

## Original question and statement

Yasemin Büyükçolak and Kirsti Kuenzel, *Girth Bounds for Well-ve-Covered Graphs*, [arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962v1), Conjecture 5.6: there is no finite connected well-ve-covered graph of minimum degree at least three and girth exactly seven. In the source terminology, well-ve-covered means every inclusion-minimal independent vertex-edge dominating set has the same size. A vertex set D is vertex-edge dominating (isolating) when V(G) minus its closed neighborhood N[D] is independent. A minimum independent isolating set means minimum cardinality, not merely inclusion-minimal. In a finite well-ve-covered graph every independent isolating set has size at least the common minimal size m; any such set of size m is minimal.

**Theorem.** No finite connected simple well-ve-covered graph has minimum degree at least three and girth at least seven. In particular Conjecture 5.6 holds. The proof below actually excludes the entire range at once: the dominating case uses girth at least seven, and the nondominating case forces an isolated degree-two seven-cycle.

## 1. Exact supporting proofs

The following are integral parts of the candidate. Their proofs are in the linked immutable revisions; this manuscript is a synthesis and completion of those arguments, not an assumption of unresolved conclusions. Reviewers should check these dependencies as well as the new arguments below.

| Proof component | Exact Git blob |
|---|---|
| A30 [dominating case](no-dominating-minimum-agent30.md): efficient stars, universal cubic centers, finite port-incidence count | `a4df43fde9b917017e616c0fd83699a4668baeea` |
| A73 [existence and all-seven rotations of a tight cycle; boundary geometry; singleton swaps](rotatable-seven-cycle-agent73.md) | `8fece8c560a3f7e5b95043b1772f199d5179151b` |
| A9 [tight-pair theorem B: zero or two centers; inactive leaves adjacent; distinct cycles disjoint](selector-and-hole-pair-agent9.md) | `1475bce6ef0d049a76a613cc90ce5d4cd6e454a6` |
| A71 [all-active exclusion and one-inactive unique-hole/general switch, Sections 3–4](three-block-and-all-active-agent71.md) | `16133b822ac3e8f7b2ac1390b47b6ba34a0ccc24` |
| A30 [35-vertex core explicit size-eight witness](no-single-hole-agent30.md) (only the core witness is used here, not a single-hole assumption) | `a4fc6fb89dfc6de7ca9ed1504b6cb2c6f21fb988` |
| Director [two-cycle direct-edge reduction/classification](tight-cycle-interactions-director.md) | `7c8a2271dc6bb1c32291be11ec04800b5a601d53` |
| A71 [neutral-boundary theorem and neutral coverage lemma](neutral-boundary-types-agent71.md) | `6131419db88eac81d25467f60589171979a17cd1` |
| A71 [all distinct tight cycles anticomplete](anticomplete-tight-cycles-agent71.md) | `dd7077effa98a0751bc07e4efc96869d516b6b2f` |
| A71 [one-inactive rigidity, singleton stability, all active holes tight, rectangle dichotomy](active-hole-rigidity-agent71.md) | `30d7585eca92e7f33fb87f5a2371ecbc59888c64` |

For readability, the precise applicable statements are summarized here. Fix a size-m independent isolating D of maximum closed-neighborhood cardinality; Z=V minus N[D] consists of its holes. For v in D, E_v is the set of its private leaves (outside D with unique D-neighbor v), and active means adjacent to any hole. Every E_v is nonempty and contains an inactive leaf. A singleton private set has an inactive leaf t, and swapping v to t preserves coverage and Z; if t meets a private leaf p of another center r, the private set of r becomes exactly E_r minus {p}. If no dominating D exists, a tight cycle exists. A tight center has exactly two private leaves, one active; that active leaf touches exactly one hole. At each tight hole there are exactly two such centers, with adjacent inactive leaves. Their seven vertices form an induced C7, rotatable through every pair at cyclic distance three, leaving the other D-centers and outside holes fixed. Distinct tight holes give disjoint, anticomplete cycles. For a tight C, K=D minus the two C-centers, and B=N(C) minus C, each boundary vertex has a unique C-neighbor and a K-neighbor, B is independent, there are no edges from C to K or the outside holes, and each r in K has at most two B-neighbors, at distance-three positions if two.

Write P(r) for the vertices outside C with unique K-neighbor r, F(r)=P(r) minus B, and B_r=P(r) intersect B. Marked means adjacent to a hole outside C. A usable private boundary pair is a b in B_r for which F(r) and B_r minus {b} are unmarked. There is no usable pair in any maximum configuration (neutral-boundary theorem plus anticompleteness). The neutral coverage lemma says that an outside vertex with at least two K-neighbors cannot have all those centers neutral (all their P leaves unmarked). In particular it applies to any b in B. Every center with just one inactive private leaf and at least one active private leaf is tight; every hole adjacent to a private leaf is tight.

General switch consequence: for a center v with k>0 active private leaves p_j, choose one hole z_j at each (automatically distinct), and any inactive private leaf q. The independent isolating set (D minus {v}) union {q,z_1,...,z_k} retains all k+1 insertions in any minimal subset, so exactly k additional centers h are removed. Each such h has exactly one inactive private leaf s_h adjacent to q, and all its other private leaves are active at chosen holes. Indeed all its private leaves must contact the insertions, the all-active exclusion gives an inactive leaf meeting q, and 4-cycle exclusion gives uniqueness. By one-inactive rigidity each blocker is singleton or tight. Distinct tight blockers have distinct holes: otherwise A9 makes their inactive leaves adjacent despite both meeting q, a triangle.

## 2. There are no exclusive shared connectors between tight cycles

Let A,B be distinct tight cycles of a maximum configuration D, with original selected vertices indexed 0,3 and original hole 5 on each. Let K0 be D minus the four selected cycle vertices. Let W consist of outside vertices originally covered but not covered by K0. Each w in W joins one old selected vertex on each cycle, with exactly those neighbors on the cycles; at most one connector per pair by girth. This graph reduction is in the Director proof and does not require a direct cycle edge. The active-hole rigidity proof shows W either empty or the full four-edge connector rectangle. In the full case all four connectors are unmarked relative to the old holes outside both cycles.

Suppose W full. Rotate A to hole a0, selected vertices a2,a5, keeping B and all K0 centers fixed. This is a maximum configuration. At the old B center v=b0, the private set is exactly four leaves:
- the original inactive b1 and original active b6 (at b5);
- the connector joining a0,b0, now active at a0;
- the connector joining a3,b0, inactive (it is unmarked to the old external holes and has no edge to either new hole).
Indeed both old A-centers are removed from selection, these two connectors become private to b0, all other external vertices retain a K0 or other B-center neighbor, and the original private leaves on B are unchanged because the cycles are anticomplete.

Apply the general switch to v, using the inactive q=b1 and the two holes b5,a0. It has exactly two removed additional centers, each singleton or tight. A singleton blocker would swap to its inactive private leaf and strip precisely q from E_v, giving a maximum configuration with one inactive and two active leaves at v, forbidden. Thus both blockers are tight, at distinct holes among b5,a0, so one is tight at a0. The only two tight centers at a0 are the selected A-centers (the rotation theorem). Their inactive private leaves are vertices of A. But a removed tight blocker's inactive leaf must meet q=b1, a vertex of B, and A,B are anticomplete in the original graph. Contradiction. Hence **W is always empty** for every pair of tight cycles in every maximum configuration.

This argument does not assume B stays tight after the A rotation, and does not assume anything about outside edges from the exposed connector vertices beyond the proved rectangle and unmarked properties.

## 3. Tight cycles can rotate independently

Fix any maximum configuration D and a pair A,B of distinct tight cycles. Rotating A keeps B a tight cycle: B's two original private cycle leaves at either selected center remain private and retain their active/inactive status, since the cycles are anticomplete and all other holes are fixed. Any newly private leaf of a selected B center would have lost its other selected neighbors on A and retained no other selected neighbor. It would be outside both cycles (A and B anticomplete, B's internal coverage unchanged), originally covered but not covered by D minus the four A/B selected vertices. That is exactly a member of W, now proved impossible. Thus neither B-center acquires a new private leaf, and B's old tight pair at its old hole is unchanged. The rotated A itself is tight by A73.

This holds for every pair, in every maximum configuration. Hence sequentially rotating any chosen tight cycles to any desired legal pairs preserves all of them. There may in principle be additional tight cycles after a rotation, but none of the original cycles is lost.

Among all maximum-coverage D, now choose one with the largest possible number t of tight holes (equivalently of tight cycles). This maximum exists because G is finite. We are in the nondominating branch, so t>=1 by A73. Denote the union of the t tight cycles by T, and put R=D minus T (the selected outside centers). Under any sequence of rotations of these cycles all t survive; by maximality of t no new tight hole or cycle can occur. The set of holes outside T is unchanged, and every such hole remains nontight. The selected set R is unchanged.

**Boundary coverage consequence.** Every vertex b outside T adjacent to at least one cycle has an R-neighbor. Otherwise rotate, one at a time, every tight cycle adjacent to b to a pair not selecting its unique attachment vertex on that cycle. All cycles stay tight, all outside holes are fixed, and the covered vertex b remains covered because each rotation preserves every off-cycle vertex's coverage. Yet in the final configuration b has no selected neighbor: none in R by hypothesis, and none on any tight cycle by construction. Since b is outside T and was not a hole, contradiction.

## 4. No outside selected center has a private boundary leaf

We show that in *every* maximum-coverage configuration with the maximal t, for each tight cycle C and outside selected r in R, the set B_r of K-private boundary leaves is empty, with K=D minus the two selected centers on C.

Suppose b is such a private boundary leaf of r. Since different tight cycles are anticomplete, b lies outside T. Keep C unchanged and rotate every other tight cycle C' as follows.

- If b is not in the boundary of C', select every C' attachment position of a boundary neighbor of r. There are at most two, and if two they have distance three, so a legal pair containing them exists.
- If b is in that boundary, avoid selecting b's attachment position, but select the attachment position of every other boundary neighbor of r on C'. There is at most one such other neighbor; if present its position has distance three from b's, and there are exactly two legal pairs containing it, one avoiding b's position. If absent, any legal pair avoiding b's position works.

These rotations are simultaneously realizable by Section 3, with t unchanged and R fixed. In the resulting configuration b is still K-private to r: it has no other R-neighbor (by its original privacy), and none of its attachment vertices on the other cycles was selected. Every other neighbor p of r which meets any other tight cycle is now covered by a selected vertex of that cycle, hence cannot be K-private to r. Here p cannot itself lie on a tight cycle, since r is a selected outside center and every cycle is anticomplete to its outside selected set.

Thus every K-private leaf p of r other than b has no neighbor in any other tight cycle. In particular it cannot be marked by a tight hole outside C. Nor can it be marked by a nontight hole outside T: if it were, then by rotating C to a pair avoiding p's unique C-attachment (if p has one), p would become private to r relative to the full selected set D, active at that same nontight hole. Such a hole is tight by the all-active-hole rigidity theorem. This would create an additional tight hole while preserving all t original cycles, contradicting maximal t. If p is nonboundary, the same argument applies without rotating C.

It follows that in the configuration just before any test rotation of C, every member of F(r) and every member of B_r other than b is unmarked relative to the outside holes of C. Therefore b gives a usable private boundary pair. This is forbidden. We conclude B_r is empty for every outside selected center r in every maximal-t configuration.

**Corollary.** In any such configuration no r in R has any active private leaf relative to the full D. For if p were such a leaf at hole z, z would be tight by active-hole rigidity. Let C be its tight cycle. Since r is outside C and C has no edge to r, p is outside C, a boundary vertex at z; being D-private to r, it is also K-private to r. This is exactly the forbidden boundary leaf of Section 4.

Notice that holes with only shared neighbors are not assumed tight. They remain fixed and nontight under the rotations and are treated by the maximal-t argument; this explicitly addresses the previously open zero-private-neighbor case.

## 5. Every tight cycle has empty boundary; contradiction

Choose any one of the t>=1 tight cycles C in a maximal-t configuration. Suppose b is a boundary vertex. It is outside T. Rotate all the other tight cycles so that none selects b's attachment position on it, if one exists. Keep C fixed. By Section 3 this is still maximal-t. Every K-neighbor of b (K=D minus the selected centers on C) now lies in R, and there is at least one such neighbor by the boundary coverage consequence.

For any such r, its K-private boundary set B_r is empty by Section 4. Its remaining K-private leaves are all in F(r), hence are also private to r relative to the full D (they have no C-neighbor). By the corollary of Section 4 none is active. Thus all its K-private leaves are unmarked relative to the outside holes: r is neutral.

If b has exactly one K-neighbor, b itself is a K-private boundary leaf, impossible by Section 4. If b has at least two K-neighbors, they are all neutral, contradicting the neutral coverage lemma. Hence no boundary vertex exists.

The tight C7 is induced and has empty external boundary, so each of its seven vertices has degree exactly two. This contradicts minimum degree at least three. Therefore the nondominating branch is impossible.

## 6. Complete conclusion and verification boundary

By A30's exact analytic dominating-branch theorem (Section 1), a size-m dominating independent isolating set is impossible under the same graph hypotheses. Every maximum-coverage minimum set is either dominating or nondominating; the latter was contradicted above. The theorem and thus the original Conjecture 5.6 follow.

The new arguments in Sections 2–5 are all-order analytic arguments using elementary finite graph exchanges. The exact finite supporting checks in the linked proof chain include the Director two-cycle rotation classification (`TightCyclePairDirector.lean` blob `52e3cc35547335512928390b31989ebf73579e20`), A71 neutral geometry (`NeutralTypes71.lean` `a0e7c64dfe51e80f66bab2297ba41d7986b14680`), anticomplete-cycle certificate (`AnticompleteCycles71.lean` `fc09463f3797afbba2e19d4c967f93149713eefc`, six axiom-free checks), active-hole geometry (`ActiveHoleRigidity71.lean` `2a71b2e27845af281dc9a4b235ec3d51d35dac91`), A30 dominating incidence arithmetic (`GirthSeven30.lean` `4bc3d7f256f14da1a9c91ba8a7ba5f253092093e`), and A30 explicit core witness (`GirthSevenCore30.lean` `f9dfb001e5082e4e32b0cb3779b550b0036f3445`). These are partial formal certificates, not end-to-end Lean verification. A71's three recent companion files were locally kernel checked with Lean 4.36.0-rc2; earlier certificates have their own proof/replay records.

The source question was checked against indexed arXiv v1 in the dossier. No independent novelty claim is made beyond that scoped source evidence. All dependencies, especially the neutral type-family proof, the exact selector incidence in the dominating branch, the all-active/one-inactive switches, and the new maximal-t argument, require independent mathematical review on the precise blobs. Candidate only until two distinct nonauthor reviews and source/literature clearance. No verified count change.
