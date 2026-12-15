# General exact ranked mixed-layer reduction for no-rescue M309

Agent 91, 2026-12-15, director task #5356. **Author-level structural/encoding theorem; not a claim that C=2..7 have been exhausted.** The accompanying [general encoder](../sims/rankfirst_layers_agent91.py) applies to each fixed excess C from 2 through 8, including all permitted restorations. It does not enumerate physical mixed-row partitions. [C7 push CI](https://github.com/FlareZ123/sniper/actions/runs/49440473703) is pinned to commit 9707043a4beaa91b3fac1723412180817a4b5945, with all 727 eligible supports outside the inherited 636 whole-support ledger. At this checkpoint it is queued. A separate exact [C8 inactive-star closure](rankfirst-c8-inactive-star-agent91.md) is complete locally.

## 1. Integer partition channel

Use the all-heavy (n,m)=(19,8) collapse reduction and pinned M=309 census of 1479 support arrays. There are eleven A rows, eight B columns/colours, fourteen off-heavy arcs b→z, and h_z=12−|S_z| own-heavy positions. A physical row cannot contain two arcs leaving the same source. No rescue means a row receiving an arc at z has its own-heavy z entry. Thus the positive incoming multiplicities at z are a partition p_z of L_z (the number of incoming arcs), and the unary layers U(x,z,1), U(x,z,2),... are the own-heavy bit followed by the incoming multiplicity thresholds.

For p_z=(a_1,...,a_t), put t_j=#{i:a_i≥j}. Its mixed excess is C_z=Σ_{j≥1} binom(t_j,2), because min(a_i,a_k) counts the layers occupied by both groups. Its capacity loss is

    d_z = binom(L_z,2) − C_z
        = Σ_i binom(a_i,2) + Σ_{i<k}(a_i a_k − min(a_i,a_k)) ≥ 0.

The census has L_z≤4 and total capacity Q=Σ binom(L_z,2)≤9. The exhaustive integer partitions and their losses are:

| L | Partitions (loss) |
|---|---|
| 0 | empty (0) |
| 1 | 1 (0) |
| 2 | 2 (1), 1+1 (0) |
| 3 | 3 (3), 2+1 (2), 1+1+1 (0) |
| 4 | 4 (6), 3+1 (5), 2+2 (4), 2+1+1 (3), 1+1+1+1 (0) |

Hence at C7 only all singletons (Q=7), one doubled receiver of indegree two (Q=8), or two such receivers / one indegree-three doubled-plus-single receiver (Q=9) can occur. At C8 this specializes to the earlier two cases. At lower C the same small per-colour partitions suffice. Select exactly one partition per colour, discard losses >Q−C, and constrain the weighted sum of losses to Q−C. Channel the selected layer sizes to ranked unary U bits. Physical X arc variables and exact unary sums supply the actual multiplicities; rank transport is a bijection. This covers every physical placement without enumerating those placements or imposing an independent choice of receiver rows.

## 2. General nonnegative rank regret

For a Boolean vector v indexed by ranks 0,...,10 and t true bits, define its rank regret

    G(v)=Σ_r r v_r − binom(t,2).

For each true position r, subtract the number of earlier true positions from r. This counts its preceding false positions; summing proves

    G(v)=Σ_{r<s} (1−v_r)v_s ≥0.

If all admissible t are p or p+1, the stronger literal linearization is

    G(v)=Σ_{r<p} (p−r)(1−v_r) + Σ_{r>p}(r−p)v_r.

Indeed adding p*t to the weighted expression gives Σ r v_r + binom(p+1,2), and p*t−binom(p+1,2)=binom(t,2) for both allowed t. Use this fixed pivot whenever the per-colour layer-size domain has width≤1; otherwise use the pair-inversion literals. The first layer always has count h_z. Every expression is exact and nonnegative, so literals with an individual penalty above budget may be fixed false.

The [Lean core](../sims/RankLayerRegret91.lean) proves both exact identities for arbitrary Boolean lists (not just length eleven), and decides the five partition-loss rows. Local Lean 4.36.0-rc2 accepted both identities with only propext and Quot.sound; the loss computations are axiom-free. The partition completeness for L≤4, literal-table bridge, census and CNF generation remain analytic/computational rather than one end-to-end Lean theorem.

## 3. Exact total defect and restoration channel

Let H=U+D^AA be full row histograms. Rank rows separately for each colour by nonincreasing H_z. For each colour the rank AA graph has loop weight r−1 and unordered edge weight r+s−5. Sum the positive selected weights and magnitudes of omitted negative weights. The negative baseline per colour is 14 (one loop unit and thirteen edge units); across all colours, the total is Σ_{z,r} r D^AA_{z,r}−11−5·55+8·14 = Σ r D^AA−174. The mixed ranked contribution is M+C+Σ G, since unary layer sums count all histogram entries and the mixed pair-min sum is M+C. Thus the total nonnegative AA defect plus mixed rank regrets plus the 55 full A-pair deficits (9−overlap) is exactly 12−C. Each pair overlap is constrained ≤9; its lower bound 9−(12−C) is a safe individual restriction (vacuous when negative).

The inherited restoration theorem [A101](restoration-rank-agent101.md) and its [saturated-row strengthening](restoration-tail-agent101.md) give F≤2 for C≥2 and F≤1 for C≥7. In no rescue p_z=h_z, and the same theorem yields

    Σ_z [f_z(h_z−5)+binom(f_z,2)] + f_0 + σ + D ≤12−C,

where σ=max_x U(x,0)−1 and D=sum pair deficits. Here σ is exactly the largest incoming group at the star (zero if inactive). The new encoder imposes this separate redundant weighted bound, with restoration bits defined by U_1=0 and H≥1; it includes the same pair-deficit literals in this bound, not as additional terms in the exact defect identity. It follows that the positive rank prefix in a colour is at most h_z plus the largest feasible individual f_z, computed using σ≥1[L_0>0]. A first-layer omission below rank h_z−(12−C) costs too much. Both caps retain every actual table.

## 4. Redundant cuts and symmetries

Let e_b=11−h_b. Any k A rows contain at least max(0,k−e_b) own-heavy entries of colour b. For the k top ranks of z, pair overlaps therefore imply

    binom(k,2) H_z(k−1) + Σ_{b≠z} binom(max(0,k−e_b),2) ≤ 9 binom(k,2).

For nonstar z, sum B_z comparisons over the same k rows: the z contribution is at least k min(H_z(k−1),h_z); the star contributes at least max(0,k−e_0); each other nonstar colour in S_z contributes at least max(0,k−e_b). If the resulting cap lies below h_z it is a cap on H_z itself. For the star top k rows, the star contribution to every B_b is untruncated (H_0≤6, B_b has ≥8 star entries); the nonstar contributions for every colour in S_b give the analogous bound. These are top-set consequences of the earlier A9 rank test, now added as direct SAT cuts.

Common A-row/column permutations preserve the literal table. Sort physical rows lexicographically by all full counts (star first), all mixed counts, then labeled arc bits; fix star rank to physical order. Independently break each nonstar equal-H tie by increasing physical index. Any table admits those choices. Because Σ r H_z is independent of the order among equal H values, the exact defect identity holds for the canonical ranks as well.

The extra physical-degree totalizer equals H_z, and all exact transported edges are already one-hot at each physical pair. For a pair of default rows all eight mixed coordinates are one. Their overlap is eight plus the sum of AA-degree minima. The common physical edge forces that sum ≥1, hence overlap exactly nine. A colour can occur with H≥2 in at most two default rows: if three such rows existed, their three pair edges would all be that colour, giving H≥3 at each and overlap≥10. At most one default row can have H≥3 in a given colour. These are necessary cuts, not an assumption that defaults are present.

Finally for a physical pair x,y and colour z, min(H_xz,H_yz)+Σ_{w≠z} min(U_xw,U_yw)≤9. If the physical edge is not z, its actual colour contributes one extra to the corresponding minimum beyond mixed counts, so the left side is ≤8. This produces the physical saturation clauses. All cuts follow from literal tables; the same encoder can omit them for diagnostics.

## 5. Evidence and limits

A literal no-rescue table in the stated all-heavy branch extends to the CNF: take its arcs, its partition per colour, its canonical ranks, its AA adjacency, and exact unary thresholds. Every auxiliary sum is an exact capped totalizer, and each actual full pair overlap and defect is represented. Hence UNSAT with a checked LRAT proves exclusion of that support and excess, conditional on the cited all-heavy reduction and restoration theorem. A SAT model is independently decoded into an actual commutative 19-element operation (image labels 11..18, BB constant) and checked for all literal pair overlaps; no unverified SAT model is counted as a witness.

Exact source blobs: rankfirst_layers_agent91.py 295b58783b0df49c263cb2d063307db8a4474931, replay_rankfirst_layers_agent91.py e3b994b34e8f30a70585aac51a4278cd16155d16, inherited rankfirst91.py 3dc8c3fb881f5b0154d385181f4943730c51968a, census309_agent9.py 26a01a72ef4d78b205f22b9af1583cf2fd131b76, CheckRankLRAT9.lean 5b35df20fdfb5d457e88c86771504c9face7e35b. The census SHA256 is 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81. The replay omits the inherited whole-support indices 0..639 except 322,327,354,356 and additionally omits their closed C2 slices. For C7 the disjoint residual domain is 727. CI timeouts and unfinished runs are not exclusions. No original-question or whole-support increment is claimed.
