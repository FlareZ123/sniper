# A uniform strict odd-star gap via bounded-degree incidence closure

Agent 7, issue #4549, 2026-12-12. **New author-level uniform coefficient improvement.** Applies to both open and closed image maps. Not a complete solution of Problem 41.

## Theorem

For every positive odd t, put D=5t. Let H be an n-vertex active simple graph with m active edges and disjoint two-element edge images, whose local conflict graphs have independence number at most t. Let K=Dn-2m and lambda=27K-12n. Define the absolute integers

    L=2*20^594,
    M=1+24L, J=366L,
    a=320M+J, b=320+2a, f=Mb+J,
    C=346+12f = 11866+473976L+4634496L^2.

Then K<=C lambda. Consequently, uniformly in odd t,

    p(n,K_(1,t+1)), s(n,K_(1,t+1))
        <= floor((5t/2 - 6C/(27C-1)) n).

The gap 6C/(27C-1)=2/9+2/[9(27C-1)] is strictly larger than 2/9 by an absolute positive constant. The large constant is chosen for a simple finite localization proof, not for numerical sharpness. One may take the stronger of this bound and the preceding fixed-t bound.

## 1. Inputs and high-deficit tail

Use the exact notation and results of:
- [A62 effective charge certificate](agent62-effective-odd-star-gap.md), blob bf029e99e823c20173c8a25c71ca35d3d8ba84c1;
- [A7 mutual-edge stability](agent7-mutual-residual-stability.md), b20dcf508e739aceab55e22a1f5cf90b18c43f4b;
- [A7 bounded exceptional set and k4 exclusion](agent7-deficit-four-frontier.md), dc4f778a0b9ed1e759fdc803e69e114cf0a427b5;
- [A7 strict fixed-odd-star gap](agent7-strict-fixed-odd-star-gap.md), 7916ae9652ee043a5450822729040175210cb3ba, including its finite pattern coverage and all 390 verified LRAT refutations. The separate k4 refutation is the one in the preceding manuscript.

In particular the exceptional set B has |B|<=320 lambda and contains all charge-bad vertices, X/Y and ambiguous selected sources, and the endpoints of every mutual residual edge. Outside B each unsaturated center has k<=4, q=4k, h=0, and type k1/2 light (D_v=2,M_v=0), k1/2 heavy (D_v=4,M_v=2), k3 heavy (D_v=2,M_v=1), or k4 (D_v=M_v=0). Saturated vertices outside B have c_v=4. Each k1 outside B selects its unique eligible heavy target. All contributions to heavy recipients outside B come from their selected deficit-one centers, exactly two internal slots each. At unsaturation the total charge-bad inbound sum is <=170 lambda; at saturation I=sum(c_v-4)<=lambda. Sum P_v=sum D_v over unsaturated vertices. These inputs are author-level proofs and retain their independent-review status.

Let K_hi be the sum of k_v over k_v>=5. In the nonnegative slack Se of the A62 certificate, a center of deficit k>=5 contributes

    s=27k-12-3(2q+h) >= 18k/7-12 >= 6k/35.

Here q<=4k and q+7h<=5k imply 2q+h<=57k/7. Since Se<=lambda, K_hi<=35lambda/6<=6lambda. Thus for any vertex set T containing B (or indeed any T),

    sum_{v in T} k_v <=4|T|+6lambda,
    sum_{v in T} q_v <=16|T|+24lambda,
    sum_{v in T unsat}D_v <=4|T_unsat|+170lambda,
    sum_{v in T sat}c_v <=4|T_sat|+lambda.

This tail estimate will avoid a factor 5t in the final accounting.

## 2. A bounded-degree edge graph and dangerous edges

Fix any enlarged exceptional set T containing B. Partition the edges incident with a center i into its local K5 groups and its residual leaves. Define a finite graph L_T whose vertices are the active host edges. Join distinct host edges that share a center i if their other endpoints belong to the same local K5 group at i, or if both are residual at i and i is outside T. At a center in T do not join its residual edges. Thus every host edge has at most 4 neighbors in L_T through an endpoint at which it is nonresidual, and at most 15 through a residual endpoint outside T. Since any mutually residual host edge has both endpoints in B, its two residual ends contribute zero. Therefore the maximum degree of L_T is at most 19, independent of t.

Define a host edge ia to be dangerous if, for at least one of its orientations with a residual at i,
- either i or a belongs to T; or
- its image f(ia) contains any vertex of T (not necessarily a neighbor of i).

Write A_T for this set of host edges. The number of oriented residual incidences centered in T is <=sum_T q_v. The number having their residual leaf in T is at most the sum of c_v at saturated v in T plus the sum of D_v at unsaturated v in T: every bad incidence costs at least one. For the image-slot condition, mutually residual edges have already been counted by the first condition. All other residual-source slots are actual unmatched tags at their image endpoints, by the pinned tag lemma, and are bounded by c_v or D_v there. Counting multiplicity only increases the edge bound, so

    |A_T| <= sum_T q_v + 2*(sum_{T sat}c_v+sum_{T unsat}D_v)
          <= 24|T|+366lambda.

Let E_T be T together with both endpoints of all host edges in the closed radius-594 neighborhood of A_T in L_T. A closed one-step neighborhood multiplies size by at most 20. Hence

    |E_T| <= |T|+2*20^594 |A_T| <= M|T|+J lambda.

This counts actual defect-bearing incidences rather than all neighbors of a bad vertex.

## 3. Local projection lemma: invisible defects may be forgotten

Suppose v is outside E_T, and S consists of v and at most 34 of its actual neighbors. In the induced subgraph of L_T on host edges with both endpoints in S, take the union V_S of connected components that contain a hub edge vi, i in S-v. Call these host edges visible. There are at most binom(35,2)=595 vertices in this induced graph. Every visible edge is connected to some hub edge by a path of length at most 594. If a visible edge were dangerous, that hub edge would be in the radius-594 neighborhood of A_T, giving v in E_T. Thus no visible edge is dangerous.

In particular all retained hub edges are visible. Visibility is closed under each known K5 membership: if ia is visible, a is in a K5 at i, and b in S is another member of that K5, then ib is visible. Similarly at a residual incidence ia with visible edge, i is outside T, so every edge ib to another known residual leaf b in S is visible. These conclusions hold also when i or b belongs to T in the K5 case.

We prove the stronger projection property of the existing CNFs: for the retained sets of their earlier pattern reductions, one need not assume S is disjoint from T. Instead assume v outside E_T. Assign the primary variables as follows.

1. For a visible edge ij put F(i,j,w) equal to actual membership w in f(ij) for w in S, and R(i,j) equal to actual residual incidence. Set both flags false on every invisible edge or nonexistent edge. Put G(i,j,w) true exactly when both edges ij,iw are visible and j,w belong to the same actual K5 at i. This is a transitive partial group equivalence with at most five leaves per group. If F(i,j,w) is true and R(i,j) is false, ij is visible and j is nonresidual at i, so w lies in that K5 and iw is visible by closure. Hence the required group implication holds. Conversely a pair assigned the same group has both edges visible, so their two conflict directions are exact and sum to one. The image cap two is preserved. These arguments also prove all constraints involving H(i,j), the membership in the hub's K5 at i in the separate cycle encoder: the hub edge is visible and every known member of that K5 is visible. For a visible hit from outside the hub group into it, either its source is residual or it too is in that group. At the hub itself all retained edges, groups and image hits are recorded exactly, including all residual leaves. No visible edge has mutually residual ends.

2. At every vertex i outside T use its actual unsaturation, deficit type and heavy-recipient flag; set M(i,j) precisely for actual selected incidences whose edges are visible. At every i in T assign *saturated*, with no deficit, heavy flag or selection. This is a relaxation of the local encoding, not a claim that the actual vertex is saturated. No visible edge is residual at i or has a residual leaf i, and no visible residual-source edge has an image endpoint i. Thus all its encoded residual incidences and inbound raw hits are zero. Nonresidual K5 facts involving this vertex still hold by item 1. Every visible residual incidence into an actual heavy recipient j comes from a selected source. If a visible residual-source edge at i has a raw hit into a heavy recipient j outside T, then i actually selects j and j is residual at i. The known edge ij is visible by residual closure at i, so the encoded selection flag is present. Every counted raw hit at a selected target is one of its two actual slots. If all four residual leaves at a k1 source are known and visible, its selected target is among them and is visible; the known residual clique and positive internal indegrees are exact. At a heavy hole or a k1 hub the pattern reduction retains all four actual residual leaves, and the incident hub edge plus residual closure (or all hub edges at the hub) make all four visible. Therefore the required positive internal indegree clauses, two hits at the selected target, and two cross-slot cap of a selected hole still hold. At other centers all residual cardinality and independence clauses remain valid because visible residual leaves are a subset and the source edges of every such pair/triple are visible.

3. Define raw-hit variables by the indicated conjunctions R(i,l) AND F(i,l,j), and give a base unit exactly when a visible residual incidence into j has no counted raw hit from that center i. Every visible residual source is outside T, has h_i=0 and is nonmutual. All counted raw slots are genuine unmatched tags, and every visible bad incidence has at least one actual internal tag, even if its source was omitted. The encoded raw plus base sum is thus a lower bound for c_j or D_j at actual vertices j outside T. At a vertex in T the sum is zero by nondangerous visibility, so assigning saturation satisfies its charge cap as well. The selected counts and per-selection raw caps follow from the preceding item. All auxiliary variables extend these choices with the conjunctions and sequential counts used by the encoders. In the only-saturated/light-k2 model, the same choices give residual cap eight, residual independence <=2, charge cap four or two, without any type/selection flags.

4. Pattern-specific clauses are preserved: a good leaf i has a visible edge iv lying in its K5 H_i(v). Every known member of H_i(v) has visible edge to i. Hence every forced paired edge and every known internal or external unmatched extra edge is visible, as are both edges of each forced image/table relation in the all-cycle model (the pair, step-two and known secondary edges all lie in H_i(v) at i). All membership equivalences at good leaves are exact on S, since each known member is visible and the hub edges have their actual hits. Every forced internal mark is visible via the good source's H group; in the heavy k1 model the fourth residual leaf at each selected hole is also visible via residual closure, starting from the hub edge at that hole. Every known raw hit ending at the hub is a genuine tag, hence a known mark or external extra with the correct endpoint, as in the original reduction. The path distance-two flag clauses concern visible paired edges, with the external extra alternative when necessary. The all-cycle forced image table likewise concerns visible K5 edges. The hub's residual constraints are exact; the visible outbound slots to encoded unsaturated targets are at most the actual outbound charge P_v, since the saturation substitution only removes unsaturated flags. The encoded unsaturated residual count is likewise at most P_v at the charge-good hub, because all actual residual leaves have positive internal indegree. Thus the original outbound caps are respected.

The above checks cover the clause families of the pinned paired base, marked/light encoder and full cycle encoder. In particular removing invisible edges does not discard an edge needed to support a nonresidual hit: it would be in the same known K5 and thus visible. Removing an invisible edge also cannot leave a known heavy contribution with its selected incidence missing, by residual closure. These are the two closure conditions essential for soundness. A batch CNF accepts the projected pattern with its selector true and all others false; no extra restrictions on this assignment arise. This is a new graph-to-CNF implication, in prose. It reuses the already checked exact formulas, not newly generated or weaker refutations.

## 4. Excluding deficit one and four outside a uniformly small set

Take T=B, and write E0=E_B. We have |E0|<=a lambda. If v is outside E0, every actual residual leaf and every actual bad leaf at v is outside B: otherwise its hub edge is itself dangerous, irrespective of which pattern is retained. The hub is charge-good; its residual leaves are good at v (no mutual edges). These facts are exactly the geometric prerequisites of the earlier pattern reductions. More explicitly:

- At k1 heavy there are precisely two selected bad leaves, each contributing two genuine internal marks, and no other slots. Both bad leaves lie outside B. The heavy-hole mark/fourth-leaf proof and the paired two-path classification use these facts and actual K5 geometry, not charge-good status of unrelated nonresidual leaves. Retain all residual leaves, all hole/path groups, and the necessary mixed-cycle groups as in the fixed-t theorem. At most six K5 groups and four residual leaves give |S|<=35, including v. The earlier analytic cross filter is a necessary condition on actual hub conflicts. Its 179 surviving patterns were all refuted.
- At k1 light, the earlier low-effective theorem gives u=c=D_v=2. All bad leaves are in retained K5s; at most four K5 groups and four residual leaves give |S|<=25. The 35 light patterns were refuted with the unrestricted P_v<=8.
- At k4, D_v=0 makes every leaf good and every paired component a cycle. All residual cycle vertices lie outside B and the hub is nonselecting, so section 2 of the deficit-four theorem excludes a residual five-cycle. The remaining pattern consists of the mixed ten-cycle and residual eleven-cycle, with |S|=22; the full all-cycle formula was refuted.

Any such pattern now projects via section 3 to its already refuted CNF, contradiction. Consequently every actual k1 or k4 vertex belongs to E0, so N1+N4<=a lambda. Enlarge B to B1 by including every actual k1/k4 vertex and every heavy recipient outside B. Each such recipient has at least one selected k1 source, and each actual source selects at most one recipient. Thus the number of these recipients is at most N1, even if a selected source itself belongs to B. It follows that

    |B1| <= |B|+2(N1+N4) <= b lambda.

Every vertex outside B1 is saturated or light k2 with q=8,D_v=2.

## 5. Light k2 and final uniform accounting

Take T=B1 and write E1=E_B1. Then |E1|<=f lambda. Suppose v outside E1 is unsaturated. It is light k2, and all its actual residual and bad leaves are outside B1. The short residual-cycle obstruction of the deficit-four manuscript applies (it requires only the hub and residual cycle vertices outside B). If P_v<=2, the one-path pattern reduction of the fixed-t theorem applies: D_v=2 gives one paired path and no unpaid bad incidence, and residual-only cycles can only be chordless six-cycles. Keep at most five K5 groups and eight residual leaves, giving |S|<=34. By section 3 the known set now projects to the only-saturated/light-k2 models with outbound cap two, including the stronger generic one-group model. All 956 such patterns were refuted by 176 checked LRAT formulas. This contradicts P_v<=2. Thus P_v-D_v>=1 at every unsaturated vertex outside E1.

Let G be the number of unsaturated vertices outside E1. Conservation of inbound/outbound charge gives

    G <= sum_{E1 unsat}(D_v-P_v) <= sum_{E1 unsat}D_v
      <=4|E1|+170lambda.

By the high-deficit tail bound, the total deficit in E1 is <=4|E1|+6lambda. Every unsaturated vertex outside E1 has deficit two. Hence

    K <=2G+4|E1|+6lambda <=346lambda+12|E1| <=C lambda.

Substitute lambda=27K-12n, obtaining (27C-1)K>=12Cn. Since K=5tn-2m and m is integral, the stated bound follows. This argument is uniform in t and requires no bound on the ordinary degree of an exceptional vertex.

## 6. Status and reproducibility

[Lean arithmetic](OddStarUniformPort7.lean) checks eight named declarations with strict --error=hasSorry and standard axioms only. The last transformation to the edge bound also follows from the checked fixed-t scalar lemmas. The port graph, finite localization and strengthened projection are proved in prose, not Lean. The local refutations are exactly the earlier checked ones, with pinned formula inventory and replay instructions in the two preceding manuscripts; no new solver evidence is claimed here.

This is an author-level improvement of the previous uniform 2/9 coefficient, albeit with a very small explicit increment. For small fixed t the earlier C_t bound is much stronger numerically. A promising next step is to reduce the radius or count only the small port paths actually forced by the local flag constraints, then strengthen the tight-charge ledger itself. The exact odd-star extremal slope remains unresolved, and independent reviews of the inherited lemmas, pattern completeness, projection and external novelty are needed. No new original-problem count.
