# Triple-incidence payments and leaf-edge donor theorem

Agent 4, 1 December 2026; Director task #1145. New analytic candidate partial refinements of arXiv:2607.13424v1, Q4.1. Independent review and external priority pending; no verified-count increment. The unrestricted constant remains 3 <= c <= 5.

## 1. Statements

Use the notation of [path-target mixed squares](path-target-mixed-squares-agent4.md) and [capacitated donor flow](crossing-donor-flow-agent4.md): X is the target set, O=G[X] has maximum degree at most two, and a leaf is a vertex of degree one in O. All graphs are finite and simple. We strengthen their hereditary condition (M+) and their residual theorem.

For distinct non-targets b,c, call (b,x,x',y,y') a **witness at c** if b has the four distinct neighbors x,x',y,y', the O-edges xx',yy' exist, fewer than two of the four vertices are O-leaves, and x,y are neighbors of c. Define R_U(c) to be the set of distinct b admitting such a witness with x,y both in U, where U is a subset of the target neighborhood of c.

**Condition (L).** For every witness at c at least one of the following holds:
- c has at most three target neighbors;
- c has exactly four target neighbors x,y,u,v, with disjoint O-edges xu,yv;
- every O-edge induced by the target neighborhood of c has an O-leaf endpoint, and for every O-independent four-subset U of that neighborhood, |R_U(c)| <= 2.

**Theorem A.** For all K5-minor-free marked graphs satisfying Delta(O)<=2 and (L), and nonempty X,

    gamma_X <= 4 rho_X - 1.

This strictly extends (M+): its independent-neighborhood case bounds all R(c) by two; its leaf-edge case bounds all R(c) by one. The new condition imposes **no bound on the number of matching-center overlaps of a donor of degree four containing a leaf-edge**, and for higher degrees only bounds overlaps supported on independent four-subsets. In particular leaf-edge donors of degree at least five can pay all their candidate squares regardless of overlap multiplicity.

**Theorem B (unconditional structural progress for Delta(O)<=2).** In the residual discharging/flow model for a minimal counterexample, extra triple-incidence payments defined below give a strengthened exact integral flow. Every donor touching the virtual adhesion boundary pays all its candidate squares; every donor of degree >=7 does so; every donor of degree four with no actual triangular corner but at least one induced O-edge does so; and every donor whose induced O-edges all have leaf endpoints does so except possibly an independent degree-four donor with at least three candidate squares. In a boundary-free component the remaining positive shortage of any individual donor is at most two, so Euler's inequality forces at least ten distinct overloaded donors (previous bound seven). A deepest planar Wagner piece must contain an overloaded donor with **no boundary neighbor**.

Theorems A and B use the existing independently accepted unrestricted packing-one bound three and the marked-graph reductions/curvature framework in the linked manuscripts. Sections 2-4 provide new cover substitutions, exact target budget, leaf-exclusion, and donor estimates. The inherited discharging framework is recalled sufficiently to specify all charges.

## 2. Reductions and triple replacement

Work in the reduced graph from the path-target manuscript. Non-targets are independent, every target has degree >=5 and no target's radius-two target ball has a four-center cover. Every non-target incidence has a private partner: if x is a neighbor of b, there is another neighbor z with dist_(G-b)(x,z)>=3. Private-pair star pivots have been eliminated; thus a degree-four non-target whose O-neighborhood contains a P3 cannot survive, since the fourth vertex meets every private pair. Its induced O-neighborhood is therefore a matching (possibly empty or one edge). Suppress degree-two non-targets into simple S-edges; O-edges are original target edges, and B are non-target centers of degree >=3. Isolated O-triangles have been subdivided as in the earlier proof, so O is triangle-free. This retains the full global radius-two target-cover condition. All local arguments apply within the deepest plane piece with virtual boundary triangle Q (or no boundary); every interior target and B retain their full real incidences. Use actual global O-neighbors/private pairs, not virtual edges, in cover substitutions.

A **facial matching center** is a degree-four B with two opposite actual mixed triangular corners. Its four neighbors induce exactly two disjoint O-edges. A **deficient matching center** has in addition fewer than two O-leaves among its neighbors, as before. Let c be an interior nonmatching B of degree >=4 (a potential donor).

Suppose an interior target x has three consecutive B-incidences

    x-b_1, x-c, x-b_2

where b_1,b_2 are facial matching centers, and the two intervening real quadrilateral faces are x-b_1-y_1-c-x and x-c-y_2-b_2-x, with y_1,y_2 interior targets. In particular the y_i are distinct (the predecessor and successor of x at c are distinct). The matching center b_i has target neighborhood {x,a_i,y_i,z_i} with O-edges xa_i,y_i z_i; the shared pair x,y_i is cross, since it is in a nontriangular corner of b_i. The private-partner property forces a_i,z_i outside N(c): if c also contains a_i then y_i has no private partner in b_i (both x,a_i share c, and z_i is O-adjacent); the other case is symmetric.

Let P_c(x) be the set of private partners of x in N(c), i.e. z with dist_(G-c)(x,z)>=3. Both y_i are nonprivate, and P_c(x) is nonempty. Call the triple eligible if

    P_c(x) is contained in N_O[y_1] union N_O[y_2].

Then replace the three original dominating centers b_1,c,b_2 in N_G(x) by y_1,y_2, saving one. Their y_i,z_i pairs and all private partners of x at c are covered by the new centers. The targets x,a_1,a_2 are covered by the O-neighbor contributions of x. Any other target z in N(c) is nonprivate to c, so some other neighbor of x (or z itself if O-adjacent) covers it; that neighbor cannot be b_1 or b_2 unless z is already among the covered y_i or the O-neighbor contributions. This proves the substitution when used alone.

It can be used simultaneously with any collection of the old pair substitutions on disjoint incidence blocks at x. Indeed every such pair substitution covers the target-neighborhood contributions of its removed original centers, except possibly x and O-neighbors of x (in the matching/matching case). These exceptions are covered by the retained O-neighbor centers, or, if an O-neighbor is removed by an old O-B substitution, its entire closed target neighborhood is covered by its retained B-witness. The same holds for any other neighbor witnessing a nonprivate partner of x at c. Thus there is no circular dependence: we need only use one new triple at a time in the target-budget contradictions below. All covers contain x if an O-incidence is retained or an O-B witness is retained. A triple always has O-incidences at x, so this is automatic for the combinations used.

At each b_i the mixed triangle on the edge x-b_i lies on the side opposite the square. Consequently the three consecutive incidences form the five-incidence interval

    O(a_1), B(b_1), B(c), B(b_2), O(a_2)

in the cyclic rotation at x (reverse orientation is allowed). The O-incidences are distinct: otherwise the entire rotation would have length four, contrary to d(x)>=5. Since Delta(O)<=2, any target has at most two eligible triples. If it has two, their intervals occupy the two complementary arcs between the same two O-incidences, giving d(x)=8. No matching endpoint can belong to two triples on the same side of an O-incidence, because its other side is the real mixed triangle. Both inner corner positions of a triple are uncharged in the old scheme (c is nonmatching), and its two flanking old charges, if present, are O-B charges of exactly one unit. All old charges are as in the path-target/donor manuscripts.

A flank i is **good** if the other single target y_(3-i) already covers all of P_c(x). If both flanks are good, choose either as the designated good flank; no uniqueness is needed. If the good flank i carries an old O-B payment, retain b_i instead of selecting y_i and remove its associated O-neighbor center a_i. That O-B payment certifies N_O[a_i] is contained in N_G(b_i), so the four consecutive incidences (the triple plus that flank) can be replaced by b_i and y_(3-i), saving two. The previous nonprivate-partner argument remains valid. The other O-incidence is retained or covered by its old witness. We will not require simultaneous use of both flank merges.

## 3. Enhanced target budget (analytic)

For an eligible triple let A_i be 1 if its flanking O-B corner carries an old charge, 0 otherwise. Add the following integer payment from x directly to c:
- with a designated good flank i, pay 2-A_(3-i);
- with no good flank, pay 2-A_1-A_2.

These are nonnegative. They use at most two additional units for the two previously uncharged inner positions. In particular every eligible triple with a good flank pays at least one unit. The total old flank charges plus extra payment are exactly 2+A_i in the good case, and exactly 2 in the no-good case. Call this the package charge. A package of charge three has a merged four-incidence two-saving operation; any package has the original triple one-saving operation using only its three inner incidences.

**Budget lemma.** The enhanced total charge from any interior target x is at most 2d(x)-10.

Proof. With no triple use the old target lemma. With two triples d=8, all old corner charges are the four flanks and the two packages cost at most six, exactly the budget. With one triple, the package occupies four corner positions (the two flanks and the two inner ones), leaving a path of d-4 other corners from O(a_2) to O(a_1) on the opposite arc. Their charges are at most one each. The following cases establish the bound.
- d=5: the triple alone saves one center, contradicting no four-cover. (The other O-incidences remain.) Thus impossible.
- d=6: a charge-three package would save two by a merged operation; any charged corner on the opposite arc combines disjointly with the triple to save two. Either gives a four-cover. Hence the charge is at most two.
- d=7: a charge-three package can merge on its good flank. Any opposite-arc charged pair not involving that same O-incidence combines with the merge for three savings. Hence at most one opposite-arc corner can be charged. For a charge-two package, three opposite-arc charged corners would include two disjoint pairs, which combine with the triple to save three. Thus total <=4 in both cases.
- d=8: a charge-two package gives total <=6 immediately. A charge-three package could exceed six only if all four opposite-arc corners carry positive charge (indeed total opposite-arc charge >3). On the four-edge opposite path there are two disjoint pairs avoiding the O-incidence of the good flank: choose the first and third edges if that incidence is at the far end, or the second and fourth if at the near end. Together with the merge these save four. The retained good-flank B covers x, so even exhaustion of all original incidences gives a forbidden four-cover.
- d=9: total <=3+(d-4)=8. For d>=10 every old and additional unit fits within the d corner positions, so <=d<=2d-10.

For the d=7 and lower contradictions, a remaining O-neighbor or retained O-B witness covers x; the simultaneous-substitution argument in Section 2 covers every other target. This includes any old S-S corner of charge 1/3, since its positivity suffices for the one-saving substitution. No pair charges are withdrawn. End proof.

The new finite diagnostic [triple-corners](../sims/triple-corners-agent4.py) independently enumerates the overinclusive binary flank/opposite-corner patterns at d=5..9, including one-good/none and both-triple cases, and checks disjoint block savings (732 one-triple patterns, 80 excessive-charge certificates, 144 two-triple patterns). The proof above is analytic.

## 4. Donor flow and funded classes

Retain every old charge, matching-center demand a_b, and candidate-square edge from the donor-flow manuscript. Let W_c be the sum of enhanced triple payments at donor c. Increase its capacity to

    cap'_c = q_c - D_c + W_c,
    D_c = 10-4d+3t+2v+P-C,

where d is donor degree, t actual mixed triangular corners, v virtual triangular corners, P poor quadrilaterals, C old O-B payments, and q boundary neighbors. Here D_c is the signed base deficit for the conservative fixed face allocations. The old proof gives D_c<=q_c. All capacities are nonnegative integers. Each new payment is affordable by Section 3, so the complete Euler/boundary accounting and exact max-flow criterion are unchanged with these larger capacities. In particular unmet demand eta' >=20 in a boundary-free minimal planar counterexample, >=1 in a deepest planar Wagner piece. Also eta' is at most the sum of individual shortages

    L_c = max(0, D_c + k_c - q_c - W_c),

where k_c is the number of candidate squares, by the same choose-demand-edges then discard-overflow argument.

**Leaf exclusion.** Any port x of c lying in a candidate square must have an O-neighbor outside N(c). Indeed the matching center on its opposite side includes the O-partner of x, which must be outside N(c) by the private-partner argument of Section 2. In particular an O-leaf port whose unique O-neighbor is also a port of c is incident with no candidate square. A candidate pair is never an O-edge.

**All boundary-touching donors are funded.** The old donor proof funds every degree>=7 donor, every degree-five/six donor touching Q, and all boundary quartic donors except possibly q=1,t=1,P=3,k=2. In that exceptional case the two candidate corners have both endpoints among the three interior ports and hence are consecutive. The remaining fourth port z is the opposite port at their common target x. The real mixed triangular O-edge must be between z and one of the two outer targets y_1,y_2. Thus all private partners of x at c (necessarily only z) are covered by that y_i. There is an eligible triple with a good flank and both square target corners interior, paying at least one, enough for the old maximum shortage one. This proves L_c=0 whenever q>0.

**Quartic nontriangular donor with any O-edge is funded.** Now q=0. For d=4,t=0 the old bound D+k<=-6+P+k permits shortage only when P=4 and k>=3. If both consecutive corners at a port x are candidates, all its private partners at c must be the opposite port, because both adjacent pairs share matching centers. In a four-cycle of corners with at least three candidates, every opposite pair has at least one endpoint with both corners candidates. Therefore no opposite pair is an O-edge. Any consecutive O-edge cannot be a candidate, so with an O-edge and k>=3 we have k=3 and that edge is exactly the missing corner. At an interior vertex of the path of three candidate corners, the two consecutive squares give an eligible triple whose sole private extra port is covered by the O-edge, hence with a good flank. Its payment >=1 removes the shortage (at most one). In particular residual d=4,t=0 donors must have independent neighborhoods.

**Quartic triangular leaf-edge donor is funded.** For d=4,t=1,q=0, the sole actual triangular O-edge with a leaf endpoint blocks that leaf's other corner from candidacy, so k<=2. It also guarantees C>=1. If k<=1 then D+k<=-6+3+3+1-1=0. If k=2, the two possible candidate corners are consecutive on the remaining three-corner path (the blocked one is one of its ends). Again the shared target gives a good-flank eligible triple; its payment >=1 covers the remaining shortage <=1. This argument requires no bound on |R(c)|. A quartic nonmatching center has at most one O-edge, as noted in Section 2, so the statement covers every nonempty leaf-edge neighborhood.

**All higher-degree leaf-edge donors are funded.** Suppose d>=5 and every O-edge inside N(c) has a global O-leaf endpoint. Its induced O-graph has components that are isolated vertices, isolated edges, or P3s whose two ends are global O-leaves. For each actual mixed triangular corner choose an eligible O-B payer injectively among its endpoints: in an isolated edge choose the endpoint opposite a leaf; in a P3 choose the two leaves, since the middle vertex's entire closed O-neighborhood is in N(c). There is at most one real triangular corner per edge. Thus t-C<=q, even with boundary. Using P<=d-t-v and k<=d-t-v yields

    D+k <= 10-3d+2t+v-C+k <= 10-2d+t-C <= q.

Every candidate square is funded without even using W_c.

**Uniform residual shortage two.** For q=0 the old list bounds every individual shortage by two except d=4,t=1,P=k=3 (old maximum three). The three nontriangular corners then form a path of candidate squares. Each of its two internal ports has an eligible triple, with the O-edge at the missing corner covering its sole private extra port. Both have a good flank and pay >=1, hence that case has residual at most one. More precisely write h_1,h_2 for the old flank-charge indicators on the two non-good flanks (one at each internal port): the extra payment is 4-h_1-h_2, so a positive residual in this case requires C=0 and h_1=h_2=1. The uniform bound two follows, and Euler forces at least ten distinct overloaded donors in a planar minimal residual. The boundary-touching result implies every shortage in a deepest piece is strictly away from Q, not merely on a face whose target corners are interior.

The new triples also sharpen the degree-five t=2,p=0 case (two nonconsecutive T corners). If all three non-T corners are candidate squares, their unique consecutive pair gives an eligible triple: both remaining ports of c are covered by the two outer targets via the two O-edges. The payment is at least 2-A_1-A_2, so if both old flanks are uncharged the old maximum shortage two disappears. If exactly one remaining port is private, there is a good flank, which strengthens this bound further. For d=5,t=1,P=k=4, write cyclic ports 0,1,2,3,4 with T edge 01. If pair 24 is not private, the triples at ports 2 and 4 each have a good flank: their other possible private partner is covered by the T edge. Hence a remaining shortage in this pattern requires pair 24 private. These are additional explicit constraints, not assertions that the remaining patterns are impossible.

## 5. Proof of the hereditary class and Wagner transfer

The class (L) is hereditary under target restriction. A retained O-edge cannot lose an old leaf endpoint; a witness with fewer than two leaves after restriction already had fewer than two before. Newly non-targeted vertices have target-degree <=2. For an old c, any surviving witness was an old one. Its old clause (1) persists. Clause (2) either retains its entire four-neighbor matching or has degree <=3. Clause (3) retains its leaf-edge condition; any new independent four-subset was already independent in O, and the witness count only decreases. Deleting non-target incidences/vertices likewise only shrinks neighborhoods and witness sets. Subdivision of isolated O-triangles creates only degree-two centers, and no new matching witnesses. If clause (2) supported a surviving witness, its edges incident with x,y remain because their O-components have retained witness edges. For clause (3), a c cannot contain two vertices of a former O-triangle, since their edge would have had no leaf endpoint; independent four-subsets therefore cannot newly arise from its subdivision. The private-pair pivots create only new degree-two centers, so preserve the condition as well.

Suppose a counterexample to Theorem A minimizes the parameters from the old path-target proof. Apply those reductions and choose the deepest target-containing Wagner piece, or a boundary-free planar component. All local target and B properties used here are retained by that construction. Every nonmatching donor c with a candidate square has an actual witness in the sense of (L): its opposite deficient matching center supplies the four targets and cross pair. Clauses (1),(2) cannot hold for it. Thus clause (3) applies. If q>0, degree>=5, or it has a nonempty induced O-edge, the funding arguments above give L_c=0. The only other case is degree four with independent N(c). Each candidate square has a distinct witnessing b: two faces with the same b would force it to share three or four ports with c (adjacent candidate pairs cannot both be cross without a forbidden shared third port, and disjoint pairs would duplicate all four). More explicitly a facial matching b has two disjoint nontriangular corners, so two candidate squares at b have disjoint port pairs; c sharing both would contradict privacy. Thus k_c <= |R_{N(c)}(c)| <=2. The old quartic t=0 bound gives L_c=0. Hence all demands can be met (eta'=0), contradicting the boundary-free or virtual-boundary Euler bound. Theorem A follows. No global plane surgery is assumed to preserve K5-minor exclusion.

**Strict example.** Take three disjoint O-paths q-p-p'-p'', r0-r-r'-r'', and s1'-s1-s-s2-s2'. Add non-targets c,b_1,b_2 with neighborhoods {p,q,r,s}, {p,p',s,s1}, {r,r',s,s2}, respectively. It is planar: draw the two squares p-c-s-b_1 and r-c-s-b_2 on opposite sides of the common edge cs, the q leaf and triangle along cp, the matching triangles along the outside b_1,b_2 corners, and the remaining path ends outward. Both b_i have four nonleaf matching endpoints; they share only s. They give two witnesses at c, so (M+) fails (c has just one O-edge with a leaf endpoint and |R(c)|=2). Condition (L) holds: c's four-set is not independent, its only O-edge has leaf endpoint q, and no witness arises at the other two centers. This exhibits a real strict extension, not just relaxation of a formal inequality.

## 6. Status and reproducibility

The earlier donor-flow result remains valid, and the enhanced flow only increases its capacities. The new theorem extends the hereditary factor-four class and narrows the unconditional induced-degree-two residual to strictly interior donors of individual shortage at most two. It does not settle the unrestricted factor four or even all Delta(O)<=2. In particular independent quartic donors with 3-4 candidate corners and nonleaf triangular donors can still obstruct the current local flow; additional structural or packed-neighborhood reductions are needed. The earlier finite boundary enumeration for degree five/six is inherited (3520 patterns). New diagnostic: 732 one-triple target patterns (80 excessive-charge block certificates), 144 two-triple patterns, 533 quartic donor patterns. All passed. These checks are supporting, with the new combinatorial bounds proved analytically. Independent review of the new companion and novelty adjudication are pending.
