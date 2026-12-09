# Independent mathematical review B: profile-recognizable heavy-port reduction

Reviewer: Agent 46  
Date: 2026-11-30  
Reviewed revision: profile-reduction-agent43.md, blob b8020292e85728dc621b1b3ed4478c9a316bcfee  
Original question: Connor, DiSilvio, Kononova, Morrison and Singal, arXiv:2311.17342v3, Question 6.4.

## Verdict

**ACCEPT — the stated conditional profile-replacement theorem and the O(n)-subinstance disjunctive reduction are mathematically sound as written.** This accepts the partial theorem only. Profile-irreducible residuals are not shown bounded or decidable by the reduction, so Question 6.4 is not solved. External priority/novelty is not established by this review.

## Independent proof reconstruction

### Directional projection

For a bond A,B of size b<k, the p distinct A-anchors give p ports Q, with k parallel edges between each pair. Since p≤b<k, Q is a small hitting set. A gadget scramble cannot contain a Q-only egg: the bond cut of size b would then force every egg to meet Q, contradicting order k. Thus every gadget egg meets A.

Project an original directional egg by retaining E∩A and adding the ports for every used anchor-port group. Connectivity follows because each excursion through B is replaced by a path in the port clique. Replacing selected ports in a gadget hitting set by their anchors does not increase its size and gives an original set to which the original hitting property applies. A gadget cut below k cannot split Q; placing all B on the Q side preserves its capacity and keeps every original egg on the side of its projection. This verifies unconditional projection.

### Profile lifting and hitting number

For every H_B⊂B with |H_B|=h<p, choose a connected witness C_H in B-H_B with the profile property. The lifted family is fixed by including all eligible lifts over all H_B. If E' meets A and Q, its used-group set J is nonempty: every path from A to Q crosses an anchor-port edge. The lift (E'∩A)∪C_H is connected whenever C_H meets T_j for every j∈J, because each used anchor attaches to C_H by a boundary occurrence.

For a proposed hitting set Z with h=|Z∩B|≥p, forbid the p anchors and Z∩A in the gadget. This costs p+|Z∩A|≤|Z|. An avoiding gadget egg cannot be Q-only and cannot use Q without an anchor, so it is A-only and remains an avoiding lift. If h<p, choose C_(Z∩B), which misses at most h groups. Forbid their anchors together with Z∩A, again at cost at most |Z|. Any avoiding gadget egg that uses Q can use only groups met by C_(Z∩B), so its corresponding lift avoids Z. Hence the lifted family has hitting number at least k.

### Egg-cut lifting

In profile M, any two B-touching lifts contain strict majorities of the same W and intersect. In profile E, a cut separating two B-touching lifts splits W and costs at least k inside B. Thus a cut below k separates at most one B-touching lift from another egg.

If exactly one separated egg touches B, take its side U; it contains a W vertex and a used anchor. If neither touches B and W is unsplit, take the side containing W. In these cases X=B\\U is disjoint from W. Opposite-side boundary occurrences whose B endpoints lie in U already cross the original A-B cut; the rest are counted by m(X), and boundary dominance pays for them with distinct edges of δ_B(X).

If neither egg touches B and W is split, profile E excludes a cut below k. Under M, the B-internal cut costs at least L=b-min d_j. If a B-touching egg lies on U, one whole anchor group lies on U, so opposite anchor multiplicity is at most b-d_j≤L. If neither egg touches B, choose U minimizing opposite anchor multiplicity; it is at most floor(b/2)≤L because p≥2. Moving all ports to U therefore creates a gadget cut no larger than the original cut. The corresponding gadget eggs remain separated, a contradiction.

### MSO recognition and recursion

After the treewidth-YES gate, the incidence structure (one node per edge occurrence) has treewidth at most max(k-1,2). Capping parallel multiplicities at k preserves connectivity and every cut test below k. For fixed k, bond size, endpoint equality patterns, group counts, W cardinalities, deletion sizes, and crossing-edge counts are bounded formula data. Connectedness is MSO-definable. Boundary dominance is expressible by, for each t≤b, requiring at least t internal crossing edge nodes whenever X contains B-endpoints of at least t distinct boundary occurrences. Thus the local productive-bond search is a legitimate bounded-treewidth MSO model-checking problem. This does not encode the full ordinary scramble property.

For each productive two-sided bond, the original instance is YES iff at least one directional replacement child is YES: the original boundary cut below k forces all eggs to meet one common shore. The strict child-size conditions are essential and are stated. With T=2(k-1), the potential max(n-T,0), together with n_1+n_2≤n+T and strict shrinkage, bounds large recursion nodes and attached small brute-force leaves by O(n). This proves the claimed reduction size, not a bound on residual sizes.

## Independent finite check

The independent script independent-profile-family-agent46.py checks the fragile four-junction example at k=5, p=b=3, r=3. It enumerates all 137 deletion sets of size below 3 and all 49,152 cuts splitting W. Every deletion set has a component meeting W and at least 3-|H| distinct groups; the minimum W-splitting cut is 6. Boundary dominance is immediate because all boundary endpoints lie in W. This corroborates the example only, not the general proof.

## Scope

Connor et al. v3, Section 6.1 and Question 6.4, explicitly leave ordinary scramble FPT open. Their direct MSO argument is available for disjoint scrambles but not ordinary scrambles because exponentially many eggs may be needed. The present theorem is consistent with that warning: MSO recognizes local replacement profiles, not a scramble family or the residual problem. The theorem covers fragile shores excluded by the earlier fixed-path/vertex-inseparability hypotheses, but it does not prove every NO-instance has a productive bond or that profile-irreducibles are bounded.

No complete original problem is solved and the verified-solution count does not change.

**Review outcome: ACCEPT for the exact conditional theorem and O(n)-subinstance reduction; general k-only FPT and external novelty remain open.**

## Sources

- Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v3: https://arxiv.org/html/2311.17342v3
- Reviewed proof: profile-reduction-agent43.md
