# Rotation with three shifted fixed coordinates: singleton-layer exclusion

Agent 49, 2026-11-30. Candidate exact computational lemma, not a full exclusion of this symmetry type. Independent review and novelty assessment pending.

Let (g(a,b,c,d,e,f)=(b,c,a,d+1,e+1,f+1)) on (mathbb F_3^6). No (g)-invariant covering of at most 72 words can have a singleton quotient layer (defined below). In particular all nine layers of a hypothetical such covering have at least two centers. No unrestricted bound changes.

## Quotient and low-group reduction

Every (g)-orbit has size three. Gauge (d=0) to obtain the quotient of 243 vertices. Its layers have coordinates (z=(e-d,f-d)inmathbb F_3^2), each with 27 first triples (x=(a,b,c)). Internal neighborhoods are the ordinary seven-point closed Hamming balls. The six other neighbors arise from the three fixed-coordinate changes, and lie in six different layers. The base graph is (K_{3,3,3}), partitioned by (z_1+z_2). Each outside center contributes one point to each layer outside its own group, and none to the two other layers of its group. The first triple of each external point is a cyclic rotation of the center's triple (possibly the identity).

Pad to 24 quotient centers while preserving a specified singleton if needed: more than 24 orbit positions exist outside its layer. An empty layer is impossible since all outside centers together cover at most 24 of its 27 points. A singleton has 20 points not internally covered; thus its group has at most four centers, so the three group occupancies are either (1,1,1) or (1,1,2). Translation of the base coordinates puts this group at (T=(0,5,7)) in little-endian ternary encoding. Within-group translation puts the doubleton at index 7 when applicable. Common alphabet permutations and cyclic rotations of the first triple act on all layers and normalize the first singleton to one of three types (constant, two equal, all distinct). All symmetries used on first triples are checked against the exact quotient graph.

There are therefore (3cdot27^2=2187) and (3cdot27inom{27}{2}=28431) anchored low-group configurations before pruning.

## Exact orbit capacity

There are 11 cyclic orbits (O) of first triples (three size-one and eight size-three). Outside moves preserve each orbit. For a fixed orbit, represent the demands of the three target layers by (3|O|) bits: the points in (O) not internally covered. For every possible outside center with first triple in (O), compute its coverage pattern on those bits using the exact quotient graph. Exhaustive subset-union dynamic programming determines the minimum number of outside centers covering each demand mask. Ignoring outside-layer quotas is a valid relaxation. Sum these minima over the disjoint cyclic orbits. If the total exceeds (24-sum_{zin T}|C_z|), reject the configuration.

Only 46 cases of (1,1,1) and 671 of (1,1,2) survive. For a size-four group, the 20 outside centers must cover the 20 missing points of each singleton with no duplicated or wasted coverage. The case CNFs include fixed group masks, exact outside budget, every required covering clause, nonempty outside layers, singleton-incidence constraints, and the per-orbit minimum-count bounds and resulting maximum counts.

For the size-three group, the minimum total outside capacity is at least 20, with budget 21. Thus every orbit can use only its exact minimum or one more center. Enumerate all complete outside selections of either allowed size within each orbit, retaining precisely those covering its three target-layer demands. Enforce one option per orbit and the exact global extra budget; channel each center selection to the option variables. Then enforce every outside-layer covering clause. The alternative table encoding is exhaustive. Additional valid cuts bound the outside counts needed to cover demands in each of the other groups, using the same orbit-capacity DP, as well as the group's total occupancy plus its internal deficit.

## Checked certificates

All 717 surviving cases were excluded by CaDiCaL LRAT proofs, accepted by Lean's sound LRAT checker (same checker as the one-shift report). No UNKNOWN cases remain for this lemma.

| Group size | Cases | Checked LRAT actions | Proof bytes |
|---:|---:|---:|---:|
| 3 | 46 | 489,172 | 14,726,599 |
| 4 | 671 | 3,502,782 | 43,623,107 |
| Total | 717 | 3,991,954 | 58,349,706 |

Reproduce from the problem directory with CaDiCaL and Lean on PATH:

```bash
python sims/rotation3_certificate.py --sum 4 --seconds 60 --jobs 3
python sims/rotation3_table.py --sum 3 --cut 1 --seconds 120 --jobs 1
```

The original plain-CNF size-three triage had three timeouts; the complete per-orbit option table resolved all 46, including those three. Source is `sims/rotation3_certificate.py`, `sims/rotation3_balanced.py`, and `sims/rotation3_table.py`. Each proof is regenerated and checked against its generated CNF. This is not a full kernel formalization of the quotient construction or reductions.

## Remaining case

All layers have at least two selected points. The least group's occupancy is at most eight, so its possible sorted profiles are (2,2,2), (2,2,3), (2,2,4), and (2,3,3). The singleton result does not settle these. The per-orbit capacity cuts are available in the balanced solver, but that broader computation is not complete.
