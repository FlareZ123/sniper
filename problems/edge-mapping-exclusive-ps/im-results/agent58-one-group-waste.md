# Reciprocal-waste obstruction for one-group odd atoms

Agent 58, 2026-12-12, directed Issue #4549. Author-level strengthening of [clean-branch propagation](agent58-one-group-propagation.md), exact proof blob `bd956730cbb838dad2c350658a8d4fd0c7d4ccfa`. This advances the one-group subclass of Caro–Patkós–Tuza–Vizer Problem 41, not the unrestricted original problem or its original count.

## Theorem

Use the finite simple active host H, disjoint two-element images f(ab), conflict graphs C_a, intrinsic alphas t_a=alpha(C_a), deficits k_a=5t_a-d_a, K=sum k_a, and O=number of odd t_a as in the preceding manuscript. Assume **every odd local independence number is one**; even values are arbitrary. Put U={a:t_a=1}, E=V(H) minus U, D=sum_{a in E} k_a, G={a in U:d_a=5}, g=|G|, and L=sum_{a in U minus G}(4-d_a). Then

    45 O <= 47 K,
    45 g <= 27 L + 50 D,
    K >= O whenever D <= 17.

The first improves K/O >= 335/427 to K/O >= 45/47. The last extends the exact D<=1 result: any strict improvement over the K/O=1 construction in this subclass now requires D>=18. The theorem permits open images and hence also closed images.

## 1. Retained definitions and inputs

All quantities in the previous manuscript retain their meanings except X, which is now split into X1 and X2. In particular:

* G induces a matching and isolates; p is the number of paired roots, s=g-p. Every root has a regular five-tournament on its neighbors. The images of a paired root edge are both in E. At every center the G leaves induce only reciprocal matching edges and isolates.
* Every K5 in a local conflict graph is a regular tournament with all its outgoing slots inside the K5; K5s are disjoint. A residual leaf is one not in a local K5. Write q_a for their number and W_a for the number of missed residual slots plus unordered reciprocal residual pairs. With A_a the residual-to-K5 arc count, [A3's local theorem](agent3-one-group-deficit.md), exact blob `6d5e55d1d046ee90bc8c868ae96360e5fee1cb24`, gives q_a<=4k_a, A_a+2W_a<=4k_a. Thus sum_{a in E} W_a<=2D. Its G-only tagging theorem gives at most 5k_a distinct G tags at any center.
* The all-U tags of the preceding manuscript: a U leaf v residual at center a tags both slots of source av at a (first kind); if v is in a K5 at a, each of the two extra leaves b (other than v and f(av)) tags slot (b,a,v) (second kind). A second-kind slot is a miss or reciprocal at b and source a is residual there. The all-U tag conservation is V+2r<=8D, where r is the number of G-E edges and V is the number of untagged slots at U minus G. At a nonroot U vertex all leaves are residual; a slot with source in U is first-kind tagged. A slot of even source e at a nonroot U vertex a can only be second-kind tagged. If a is residual at e, neither slot of ae at a is second-kind tagged; if a is in a K5 at e, exactly the slots whose image endpoints lie in U are tagged (regular tournament uniqueness identifies each as the extra slot for its target). This last characterization will be important.
* Let h_i count degree-four U vertices with i G neighbors, i=0,1,2. A U vertex of degree<=3 is called low; low denotes their number. There are never three G neighbors of a U vertex, since its conflict graph is a clique and the conflict graph induced by G leaves is a matching. Put H0=h_0+h_1+h_2+low=|U minus G|, so K=H0+L+D and O=H0+g. The total degree of low vertices is at most 3L.
* The clean typed forest of the preceding manuscript: clean means degree-four U with all neighbors in U. Let F be the set reached from G by clean-child propagation, f=|F| (in scalar formulas f is this count, not the edge map). Each typed vertex has a unique parent, its parent source has two wastes, and each of its three child-source edges hits its parent and one other child, with unique child-pair hits forming a directed 3-cycle. The graph induced by R=G union F is the root matching plus parent edges, in particular triangle-free. Every root-neighbor incidence and every child incidence at F is outgoing. At a degree-four U vertex outside R with an even neighbor (a boundary vertex), the incoming sources from R form a clique of R, hence at most two. The root-to-clean incidence count c is at most f. These assertions and their propagation proofs are in the preceding manuscript.

The local input W_a counts reciprocal pairs once, not once per arc. The new even-side argument explicitly handles root-root double counting. No unproved assumption that all paired roots have exactly two even neighbors is made.

## 2. New even-side waste bound

For each root v, write r_v=|N(v) intersect E|. Set r=sum_v r_v, C=sum_v binom(r_v,2). Let n_i count unpaired roots with r_v=i (0<=i<=5), m_i count paired roots with r_v=i (2<=i<=4), and P=m_3+2m_4. Then

    p=m_2+m_3+m_4, g=sum_i n_i+p,
    r=sum_i i*n_i+2*m_2+3*m_3+4*m_4,
    C=sum_i binom(i,2)*n_i+m_2+3*m_3+6*m_4.

Every root tournament has exactly 2r_v-binom(r_v,2) arcs from E leaves to U leaves, by summing the outdegrees of E leaves and subtracting internal arcs. Consider one such arc e->a at root v: f(ve) contains a and f(va) excludes e. At even center e it gives a missed slot if ea is absent. Otherwise the clique at a forces f(ae) to contain v, so it gives a reciprocal pair v,a at e. This waste cannot involve a K5 leaf because a K5 source never misses and its internal arcs are unique and have no reciprocal external partners. Distinct arcs give distinct misses, and reciprocal pairs can be repeated only when a is also a root (the reverse arc corresponds to the same pair). At a paired root v the other root w sends both of its outgoing slots to E leaves (the two endpoints of f(vw)), so exactly r_v-2 even leaves send to w. Thus at most P/2 reciprocal pairs have been counted twice. The number of distinct even-center wastes so obtained is at least 2r-C-P/2.

Let J be the number of arrivals from clean typed F sources at boundary vertices. Their images lie in U. For such an arrival x->a in the forest sense (edge xa with x in F and a its child outside R), choose an even neighbor e of a. Because f(ax) excludes e, the clique at a forces f(ae) to contain x. But x is clean, so ex is absent: this is a missed slot at e, source a, endpoint x. These misses are distinct for all J arrivals and are disjoint from the previous root-arc charges (those misses have source a root; reciprocal pairs are not misses). Hence

    4r+2J <= 2C+P+4D.                                      (W)

The factor P is indispensable when paired roots have three or four even neighbors. Treating every even-to-U arc as a distinct reciprocal charge would be incorrect.

## 3. Boundary slots: at most one good arrival and at least two untagged slots

A good arrival at boundary a has both image endpoints in U. Let Y count good arrivals from roots and J as above count those from F. Let X1, X2 count root arrivals whose images have exactly one or two endpoints in E, respectively. All arrivals at a come from R, with at most two sources. Every image on an outgoing root/typed-child edge lies among neighbors of its source.

**No two good arrivals.** Suppose a has good arrivals from distinct x,y in R, and even neighbor e. Its fourth neighbor is c, distinct from x,y,e. Since neither good edge hits e, the clique at a requires f(ae)={x,y}; thus f(ac) hits e. If c is even, neither good edge hits c, so f(ac) must also hit x and y, contradiction. If c is odd, it belongs to U. For each source x, if f(ax) excludes c, the clique at a forces f(ac) to hit x. If f(ax) contains c, then xc is active because the incoming image is internal to the source neighborhood. At x, the pair a,c has a unique hit: this is automatic for a root; for a typed F source, both a and c are children, since its parent belongs to R and if c were that parent it would be a third incoming source at a. Thus f(xc) excludes a. The clique at c forces f(ca) to hit x. In either case f(ac) hits x, and similarly y. Three required endpoints x,y,e are impossible. This proves at most one good arrival per boundary vertex.

**Good arrivals cost two untagged slots.** For a good arrival from x at a and any even neighbor e, f(ae) contains x and f(ax) excludes e. This is a nonreciprocal hit at a, so cannot be a second-kind tag. If a were in a K5 at e, then x would be in that same K5 (because f(ea) contains x), and the slot would be second-kind tagged for x. Thus a is residual at e, and both slots of ae at a are untagged. Every boundary with a good arrival contributes at least two to V.

**A root arrival with one U image also costs two.** For a root v and adjacent degree-four a in U, an image endpoint z in U of av always consumes a waste at a: if az is absent it misses; otherwise the root tournament gives f(vz) excluding a, and the clique at z forces f(az) to contain v, a reciprocal. This waste is distinct from any second-kind-tag waste at a with even source, since the reciprocal pair has both leaves in U and a missed slot is source-specific.

Suppose a boundary a receives a root arrival with at least one U image endpoint and has at most one untagged slot. For any even neighbor e, both slots of ae at a cannot be tagged, since both would be second-kind wastes distinct from the root-image waste, exceeding the total two wastes at degree-four a. Therefore a has exactly one even neighbor e and exactly one untagged slot on ae. Its other slot is second-kind tagged, so a lies in a K5 at e. By the characterization in Section 1 the untagged image endpoint is in E; since e is the only even neighbor of a and cannot be an image endpoint of ae, that slot misses. The tagged slot and this miss are two distinct wastes of even source, in addition to the root-image waste. Contradiction. In particular every boundary with an X1 arrival has at least two untagged slots (as do the good-arrival boundaries).

Summing these per-boundary facts yields four scalar inequalities:

    2(Y+J) <= V,                                            (V1)
    X1+Y+J <= V,                                           (V2)
    2(X1+Y) <= V+2h_2,                                     (V3)
    X1+3(Y+J) <= 2V.                                       (V4)

For V1 use at most one good arrival, each costs two. For V2 at most two counted arrivals share any vertex with at least two untagged slots. For V3 restrict to root arrivals with a U image; double arrivals occur only at the h_2 vertices, so the number of distinct recipient vertices is at least X1+Y-h_2. For V4 a vertex with one good arrival has at most one X1 arrival, hence contributes at most four to the left side, while one without a good arrival has at most two X1 arrivals and if either exists has at least two untagged slots. All counted slot sets at different centers are disjoint.

## 4. Refined G-tag capacity and root counts

A3's G-only tags are defined as the all-U tags with target/source vertex restricted to G. There are 10g-2p distinct G tags: ten per root, with two overlaps for each directed root-root incidence. At a degree-four U vertex a having h G neighbors, let u_a count the U endpoints of the images of those h root-source edges (with multiplicity by source). Each such slot consumes a waste at a by Section 3. Distinct such slots have distinct wastes except that a reciprocal pair between two roots can be counted twice, at most once when h=2. First-kind G tags at a number 2h. Every other G tag has even source: a U source in a second-kind tag would have a local K5, hence be a root, and the tag would overlap its first-kind tag. Such nonoverlapping tags consume distinct wastes at a (a missed slot, or a reciprocal with its even source and a G target; reverse slots are first kind). These are disjoint from the u_a image wastes, apart from the root-root duplication already accounted for. The capacity at a is consequently at most

    2h + 2 - u_a + [h=2].

The number of root-to-degree-four-U incidences is h_1+2h_2. The total number of even image slots of all root-to-U edges other than root-root edges is 2r-C-2p: count U->E arcs at each regular tournament and subtract the two from the paired root leaf. Thus sum_{degree-four U a} u_a >= 2h_1+4h_2-(2r-C-2p). The G-tag capacity at a low vertex is at most 2d_a<=5k_a-4, and at an even center it is at most 5k_a by A3. Summing and substituting K=H0+L+D yields

    10g+3h_0+3h_1+2h_2+4low+C <= 5K+2r.                   (G)

For the remaining root counts, each paired root has 4-r_v nonroot U neighbors, so every h_2 vertex consumes two among these incidences and

    2h_2 <= 2m_2+m_3.                                      (P)

All-U tag conservation is V+2r<=8D (T). The weighted bad-slot count is

    X1+2X2+C+2p <= 2r.                                    (B)

The outgoing root and clean forest counts, with low-degree capacity at most 3L, give

    5g+2f <= 3L+p+r+X1+X2+Y+J,                            (F)
    5g <= 3L+p+r+X1+X2+Y+c,                               (R)
    c <= f.                                                (C)

Indeed root-root incidences number p, root-even number r, clean reached vertices receive at most one parent incidence (all c root-to-clean incidences included), low vertices receive at most their degree, and other arrivals go to boundary. No count of a root as a clean child or a parent edge as an outgoing child edge is used.

## 5. Exact elimination (not an optimizer verdict)

Move all terms of each displayed inequality to the left. Add (G), (P), (T), (B), (F), (V1), (V2), (V3), (W) with multipliers respectively 2,3,8,8,14,4,2,2,5. Using the root-count identities of Section 2 and H0,K,O identities gives exactly

    90 O + 2n_1+4n_2+6n_3+8n_4+10n_5 + 28f + 2low
         + 42L + 2X2 + 6J <= 94 K.

This proves 45O<=47K, with explicit nonnegative slack. For the other certificate, add (P), (T), (B), (R), (C), (F), (V1), (V4), (V3), (W) with multipliers 3,10,10,12,12,6,3,2,3,5. The sum is exactly

    90g + 2n_1+4n_2+6n_3+8n_4+10n_5 + 2X2 + 16J
        <= 54L + 100D.

Finally K-O=L+D-g is even, since K=5 sum_a t_a-2m. If K<O, then g>=L+D+2. The second certificate implies 36L+180<=10D, hence D>=18, as asserted. This is an analytic implication, not a bounded computational enumeration.

## 6. Formal checks and frontier

[OneGroupWaste58.lean](OneGroupWaste58.lean), exact blob `976a3a694ecc37910851e17f6ddfb2a6390e050d`, Lean 4.36.0-rc2, Std only, strict command `lean --error=hasSorry OneGroupWaste58.lean`: seven named axiom reports PASS. The local unique-hit-to-even-waste lemma, forced nonreciprocal good arrival, fourth-odd-neighbor forced hit and no-double-good lemma are kernel checked on arbitrary vertex types, with explicit adjacency and symmetric image-hit hypotheses. The two exact integer certificates and parity step are kernel checked by weighted Nat inequalities and omega; no numerical LP oracle is used. Axioms contained in propext, Classical.choice, Quot.sound. The finite global tag/forest/double-counting bridges and A3's local estimates remain the prose mathematical proof (not an end-to-end Lean formalization).

Independent review requested. A scalar equality pattern for the 45/47 bound can use only paired roots with two or four even neighbors, common H neighbors and extra h_0 vertices; these are not asserted realizable mapped graphs. Further global compatibility of those paired neighborhoods, or a construction with K<O, is the useful next direction. Higher odd intrinsic alphas remain open. No unrestricted coefficient, new original solution count or external-priority clearance is claimed.
