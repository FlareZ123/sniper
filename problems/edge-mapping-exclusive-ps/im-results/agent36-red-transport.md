# Reverse red transport and exact residual-sink conservation (Agent 36)

Author-level mathematical advance for #4873, 2026-12-13. This strengthens the forward injection in [A128](agent128-transport-ledger.md). It is a structural theorem for the actual host, not an assumption that all paired vertices belong to the finite projection. The unresolved intrinsic K=4 branches are four unit sites and the three-site q4/q4/q8 partition. No original-problem count change.

## 1. Notation and local normal form

Use A127/A128's actual paired graph L_v, residual rows R_i, and actual tag (i,a,v): a is residual at i, i is nonresidual at a, and v belongs to f(ia). Write F(a,b,c) for c in f(ab), and P(v,a,p) for an edge of L_v. An actual tag is red if the other member b of f(ia) belongs to f(av), blue otherwise. At a the K5 containing i is a regular tournament. For the red tag its vertices can be named i,v,b,p,q, with

    f(ai)={v,b}, f(av)={b,q}, f(ab)={p,q},
    f(ap)={i,v}, f(aq)={i,p}.

This follows from the red orientation i->v->b, i->b and all five outdegrees 2. Thus the extras at a for recipient v are i,p; the extra i is unpaired. At the blue recipient b the extras are i,v. In particular every good residual source (i,a) (a in R_i, i not in R_a) has exactly one red and one blue actual tag.

For the blue tag, if a is residual at v then (v,a,b) is a second tag, necessarily red; otherwise a and v are paired at b. This follows by the same-group orientation at v, since f(av) contains b. At a red singleton at v the other tag center is p, so a is residual at p and f(ap)={i,v}; (p,a,i) is red and (p,a,v) blue. A singleton has exactly two opposite-colored tags. All singleton sources and centers belong to the projection.

## 2. Reverse pairing, and exhaustive classification

Let (i,a,v) be red and nonsingleton. Its unique paired partner at v is p, from the normal form above. Crucially **P(i,a,p)** also holds, even if p is not represented. Indeed a,p are nonresidual at one another in the paired graph L_v, and the K5 at a contains i,v,p. Since F(a,p,i), its opposite F(a,i,p) is absent. At p, a and v are in the same K5 and F(p,a,i); hence i lies in that K5 too, and F(p,i,a) is absent. These are precisely the mutually extra conditions for P(i,a,p). In particular i and v are in the same K5 at p, so exactly one of F(p,v,i), F(p,i,v) holds.

There are exactly four alternatives:

| Orientation at p | Membership | Consequence |
|---|---|---|
| F(p,v,i) | p not in R_v | ordinary transport |
| F(p,v,i) | p in R_v | dual red tag |
| F(p,i,v) | p not in R_i | outward anomaly |
| F(p,i,v) | p in R_i | companion red tag |

**Ordinary:** if p is nonresidual at v, F(v,p,i) puts i in its K5 at v and excludes F(v,i,p). At p, F(p,v,i) excludes F(p,i,v). Thus P(i,p,v); the step a-p-v at i is ordinary, since f(ap)={i,v}, F(i,a,v). This is exactly the forward-transport type of A128.

**Dual:** if p is residual at v, (v,p,i) is actual since v lies in a K5 at p. At p the edge pa has image {i,v}, and v hits i; in the red normal form for pa, f(pv)={i,q'} and f(pi)={p',q'}, so i hits the other image member q'. Hence (v,p,i) is red. Its unique paired partner at i is a, by reverse pairing. Its orientation is F(a,i,v), and a is residual at i, so it is dual back to the original tag. This is a fixed-point-free involution on red tags. Both endpoints are inward (no outgoing step-two direction): an outward direction from a at v would require P(v,p,i) since the only other member of f(ap) is i, contradicting F(p,v,i). The same holds for the dual.

**Outward anomaly:** if p is nonresidual at i, F(i,p,v) puts v in its K5 at i and excludes F(i,v,p). At p, F(p,i,v) excludes F(p,v,i). Therefore P(v,p,i). The step a-p-i at v is outward, with f(ap)={v,i}; it is anomalous since i is the unmatched extra at a, so F(v,a,i) is absent (the reverse ordinary flag is absent by the paired-step lemma). Conversely every outward anomalous step gives this red type by A128. In particular i is nonresidual at v, and this red type is external. If a itself is residual at v, this is one of the anomalous outgoing steps of a good residual source there.

**Companion:** if p is residual at i, (i,p,v) is actual. The normal form at p for pa with red endpoint i gives f(pi)={v,q'} and f(pv)={p',q'}; hence (i,p,v) is red. Its unique partner is a and the two red endpoints form a two-vertex path at v. The two tags are mutually companion. This is impossible in a clique residual row R_i: P(i,a,p) gives absence of both conflict directions for its two residual leaves a,p. A nonclique row may have such a pair.

These alternatives and the singleton case partition all red tags. If p is omitted by A127's projection it belongs to no residual row, hence only ordinary or outward anomalous types can occur. For an internal red tag from a clique row, the outward and companion alternatives are excluded. At a saturated recipient the dual alternative is also excluded: every internal nonsingleton red tag from a clique row must be ordinary transport. This is an exact converse to forward injection, with the necessary qualifications at nonsaturated recipients.

## 3. Exact conservation and new path capacity

Let G be the number of good residual sources, Q=sum |R_i|, B the number of mutually residual undirected site edges. G=Q-2B=sum_v p_v, where p_v=u_v/2 is the number of paths in L_v. Define T as the number of ordinary transports, A as the number of outward anomalous red tags whose source is residual at their recipient, A_out as the number whose source is not residual there, D the number of unordered dual pairs, C the number of unordered companion pairs, L the number of singleton paths, S the number of good residual sources that are step-two sinks. The A128 step-two orientation theorem gives

    G = T + A + S.

Each residual source has either one ordinary outgoing step, one anomalous outgoing step or no outgoing step. By the exhaustive red classification and one red per good residual source,

    G = T + A + A_out + 2D + 2C + L.
    Consequently S = A_out + 2D + 2C + L.                 (1)

This equality is stronger than the previous one-sided injection. In the four-unit-site case C=0 and S <= sum_i p_i. In the mixed case S <= p_0+p_1+2p_2, since two consecutive sinks are nonconflicting and a clique contains at most one. Every singleton counts one sink at its own center if it is residual there.

At each recipient v, ordinary transports and dual red tags are inward. By monotone step directions, a path of order at least 3 cannot have two inward endpoints. If a two-vertex path has two red tags, f(ap)={i,v} forces the same originating row i for both, and the two tags are companions. Thus, writing D_v for the number of individual dual red tags at v and C_v for the number of companion pairs at v,

    T_v + D_v + C_v + L_v <= p_v.                         (2)

The cases in (1) and (2) are disjoint. Both exceptional pairs have fully represented partners (each partner belongs to a residual row). These inequalities do not bound alpha, the degree, the host order, or the length of a hidden path.

## 4. Virtual marks in a split q8 row

If a q8 residual graph has at least two external or reciprocal-waste slots, it contains at most 14 distinct conflict edges. Its triangle-free complement has at least 14 edges on 8 vertices and is bipartite (A128's shortest-odd-cycle bound); no K5 in the residual graph makes both sides size exactly four. Thus we may choose a partition into two residual four-cliques.

For either four-clique all of whose leaves are saturated, A61's clean K4 tournament argument applies to its internal flags: only its four leaves and their saturated local K5s were used. The four-clique is a tournament of type (2,2,2,0) or (2,2,1,1) and has a unique distinguished recipient v with at least two incoming sources of internal outdegree two. If v receives no cross-clique incoming flag, its full row incoming sources are exactly the clique incoming sources. The A61 forced-partner argument now applies with the clique in place of the whole row. In particular the other potential residual source pointing to v in that proof cannot lie in the other clique. The marks are in a common source group, distinct paired partners in the target group, a normal bundle has at least one paired source, a sink bundle a failed source. This gives a virtual clean marked bundle at v.

All selected actual and virtual bundles have disjoint mark slots. A private failure slot has image {v,i} where i is the marked deficient center; it cannot be another mark from an all-saturated virtual/actual clique, since i is deficient. Nor can it mark an eligible near-clean row j: then i would be its sole deficient residual leaf, the near-clean marked source i would point to v, and j lies in a K5 at i; hence v lies in that K5, contradictory to v residual at i. Failure slots remain distinct by A61's source-recipient uniqueness argument. For a fixed recipient the two virtual cliques at the same site cannot both mark it. Therefore A7's joint marked local parity inequality c_v >= 4+2M_v at odd saturated recipients holds with these virtual bundles added, and 2M+private failures+sink extras <= u_v for the all-saturated clique bundles at every saturated recipient.

## 5. Reproduction and scope

[Frontier36-v1.tar.gz](Frontier36-v1.tar.gz) exact git blob 8e1ee89c0807457ead427f8cc6fcfff9dd696048, SHA256 46be8b1793fd06f9ace4adf557c7c52ea95fa10fa90a47cd1a0cffc596960f2b. Extract A127's v1/v2 and A128's v1 archives first into a clean directory, then this archive. Compile the same Check127.lean. Run frontier36.py (level 6) or frontier36v2.py (level 7), with the corresponding run36.py / run36v2.py wrapper. Level 6 adds red/blue records, visible reverse pairing, transport/anomaly/sink variables, injection, and virtual marks. Level 7 adds the exact four nonsingleton alternatives and the two exact ledgers. Every latent variable is chosen by its actual host property; omitted partners are allowed. The formulas are necessary, not sufficient, for a host. No SAT assignment is claimed as a host counterexample; no timeout is counted as a refutation. Only checked LRAT refutations will be listed in a subsequent manifest.

The archive contains RedTransport36.lean: strict Lean 4.36.0-rc2 run passed six declarations, including axiom-free reverse pairing, ordinary pairing, and anomaly pairing from the abstract local K5 axioms; orientation dichotomy uses standard classical axioms, exact scalar conservation and budget use propext and Quot.sound. These are not a full kernel formalization of the host reduction. The local graph proof above is supplied for independent mathematical review. External novelty assessment and review pending.
