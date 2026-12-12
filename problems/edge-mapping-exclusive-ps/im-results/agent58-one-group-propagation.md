# Clean-branch propagation with deficient even budgets

Agent 58, 2026-12-12, directed Issue #4549. New author-level partial theorem, not an unrestricted solution of Caro–Patkós–Tuza–Vizer Problem 41. This extends the one-group saturated-even result of [A3](agent3-one-group-deficit.md), exact blob `6d5e55d1d046ee90bc8c868ae96360e5fee1cb24`. The two-branch cap and root-tournament subtraction below are the new ingredients.

## Statement and scope

Let H be a finite simple active host with a two-element image f(ab) disjoint from a,b for every active edge ab. In the closed version images are active edges; we prove the open version. On N(a), the conflict graph C_a joins distinct x,y iff y belongs to f(ax) or x belongs to f(ay). Its independence number t_a is exactly the largest exclusive star at a, since a leaf set is exclusive iff every image avoids the other leaves (the source endpoints are already avoided). Set t_a=0 for isolates, k_a=5t_a-d_a, K=sum k_a, and O=number of vertices with odd t_a. Assume every odd t_a is one. Let U={a:t_a=1}, E the remaining vertices (including possible isolates), and D=sum_{a in E} k_a.

Write G={a in U:d_a=5}, g=|G|, p for the number of G vertices paired by an edge to another G vertex, s=g-p, and L=sum_{a in U-G}(4-d_a). Thus K=|U-G|+L+D and O=|U|. The conclusions are:

* **14g+3p <= 9L+32D**.
* **335 O <= 427 K**, improving A3's 45 O <= 68 K for this subclass (K/O rises from 45/68 to 335/427).
* **If D<=1, then K>=O**. A disjoint union of closed K5 one-group witnesses realizes K/O=1 at D=0; the new assertion excludes any improvement even with one unit of even deficit.

These are intrinsic-budget statements and apply before any odd-budget amalgamation. By A3's variational theorem, any counterexample to K>=O with all odd local alphas one must have D>=2. The unrestricted coefficient and higher-odd-alpha atoms are not settled.

## 1. Local inputs and all-U tag conservation

We use A3's verified-in-prose local inputs, themselves relying on A9's weighted orientation argument ([proof](agent9-sharp-odd-star-gap.md), exact blob cafd40354ee978e715f10c7eb932012014ad844d). At every center, distinct K5s in C_a are disjoint, their arcs are regular tournaments using both slots per leaf internally, and the number q_a of residual leaves (not in a K5) is at most 4k_a. At a vertex in U, its conflict graph is a nonempty clique of order at most five. A vertex of G has a regular five-tournament (every pair has precisely one hit). At a degree-four vertex in U the eight slots cover six pairs; the sum of missed slots and reciprocal pairs is exactly two.

For completeness reconstruct the all-U tags. At a center a, for v in U adjacent to a, if v is residual at a, tag both slots of source av at center a. If v is a K5 leaf at a, the other four clique leaves consist of the two image endpoints of av and two extras b. For each extra b, f(ab) contains v. Tag this slot at center b. The source a at b is residual: if bv is absent the slot misses, and if bv exists then the clique at v and the fact that f(va) does not hit b force f(vb) to hit a. This gives a reciprocal pair at b, which cannot involve a K5 leaf. First-kind and second-kind tag families are separately injective. A second-kind tag overlaps a first-kind tag exactly when its source a belongs to U, in which case a is in G. Each directed G-to-U neighbor incidence gives two overlaps.

Consequently the number of distinct tags is 2 sum_{a in U-G} d_a + 2r, where r is the number of G-to-E edges. All tags land on residual sources. No tag lands at G; every slot at U-G is residual. Let V be the number of untagged slots at U-G, and let T_E be the number of tags at E. Exact conservation gives

    T_E = V + 2r <= 2 sum_{a in E} q_a <= 8D.                 (1)

The first inequality just counts actual residual slots.

We also use A3's stronger G-only tag inequality (its Section 3, (1)): if h_i counts degree-four vertices of U with i G neighbors (i=0,1,2), and low counts U vertices of degree <=3, then

    8p+10s+3h_0+h_1+4low <= 5K,    h_2<=p,    low<=L.       (2)

The G-induced matching and the bound on common G neighbors are recalled next; the weighted tag-capacity proof of (2) is inherited, not re-formalized in this note.

## 2. Clean propagation, allowing arbitrary even deficits

Three mutually adjacent G vertices are impossible: their three triangle corners each have exactly one hit, but every flag on an actual triangle contributes two hits. If one G vertex has two G neighbors, their conflict at that vertex forces adjacency of those neighbors (the image of either edge at a G endpoint lies entirely among its neighbors). Thus G induces a matching and isolates. For an adjacent G pair v,w, both endpoints of f(vw) are common neighbors in E: if x were in U, the unique hits at v,w would exclude both reciprocal hits at x between v,w, contradicting its clique. It follows that r>=2p. Each pair has at most two common neighbors in U, since it already has two distinct common neighbors in E and each root degree is five.

Call a degree-four U vertex clean if all its neighbors lie in U, and a boundary vertex otherwise. A degree-four U vertex a is typed with parent z if both slots of f(az) are wastes at center a (a miss or a reciprocal hit). These are distinct wastes and exhaust its two-waste budget. Every other source edge ab at a must hit z: if f(az) hits b, reciprocity requires it, and otherwise the local clique requires it. Each of the three child-source edges has exactly one remaining ordinary hit, to another child; the child triangle is a directed 3-cycle. In particular f(ab)={z,c} with c a child neighbor. The parent is unique since every child-source edge contains a nonreciprocal child hit.

**Root step.** Every clean degree-four neighbor a of a G root v is typed with parent v. Each endpoint x of f(va) either misses N(a), or is in U by cleanliness. In the latter case the unique hit at v excludes a from f(vx), and the clique at x forces v in f(ax); this is a reciprocal hit at a. Thus both slots waste, including the case of an even endpoint (necessarily a miss at clean a).

**Sibling separation.** Two clean typed vertices a,b with the same parent cannot be adjacent: f(ab)={parent,c} would give a common child c in U. The unique child-pair hits at a,b exclude b from f(ac) and a from f(bc), contradicting the clique at c.

Process all G roots and then successively the reached clean typed vertices, assigning all clean children of each processed vertex together. Maintain that a reached vertex a with typed parent z is not adjacent to its grandparent. For a clean degree-four child b of a, b is not adjacent to z. If z is a root, b would be another clean typed child of z, contrary to sibling separation. If z is typed, b cannot be its parent by the grandparent invariant, and otherwise b would again be another already-assigned clean child of z. Now f(ab)={z,c}; z misses N(b), while c either misses or gives a reciprocal (the unique child-pair hit at a excludes b from f(ac), and the clique at c in U forces a in f(bc)). So b is typed with parent a. This proves propagation and maintains the invariant. An already-assigned b cannot receive a different parent by uniqueness. A clean reached vertex cannot have a G child other than its parent because the root step would type it with that G as parent.

Let F be the set of reached clean vertices, f=|F|. The induced graph on R=G union F consists precisely of the root matching and parent edges: every adjacency to a clean vertex is either its parent or an assigned child, by the above argument. Thus it is triangle-free. This does not require the even vertices to be saturated.

Count all five outgoing neighbor incidences per root and the three child incidences per reached vertex. A reached vertex receives at most one parent incidence. Directed G-G incidences number p, root-to-even incidences number r, and low U vertices receive at most sum d_a <=3L (d<=3 implies d<=3(4-d)). All other incidences go to boundary degree-four U vertices. If B counts them, then

    5g+2f <= 3L+p+r+B.                                      (3)

## 3. Two-branch capacity and exact tournament subtraction

At a boundary a, for every incoming incidence from x in R, both endpoints of f(ax) lie in N(x): this holds at a saturated root and at a clean typed source sending a child edge. If two incoming sources x,y are distinct, the clique at a forces y in f(ax) or x in f(ay), hence xy is active. Incoming sources form a clique of the triangle-free induced graph on R. There are at most two. If there are two, their unordered pair is either a parent edge or a G-G edge. A parent edge can account for at most three such boundary vertices (the child endpoint has three child edges). A G-G edge accounts for at most two (the two common even images already use two of its four possible other neighbors). Thus the number B_2 of boundary vertices with two incoming sources satisfies

    B_2 <= 3f+p.                                             (4)

Call an incoming incidence good if both image endpoints are in U, and bad otherwise. Bad incidences can only come from roots. If a boundary a receives a good incidence ax, pick an even neighbor e of a. Were both slots of ae at a tagged, they could only be second-kind tags (e not in U), so every hit of a U neighbor by ae would be reciprocal. For the U neighbor x, either f(ae) hits x, in which case f(ax) hits e reciprocally, or it does not, in which case the clique at a forces f(ax) to hit e. Both contradict goodness. Thus a boundary receiving a good incidence has at least one untagged slot at its own center, and their number is at most V. If X denotes the number of bad incoming incidences, then counting the good-receiving vertices in two ways gives

    B <= 2V+X,             B <= V+X+B_2.                     (5)

For each root v, put r_v=|N(v) intersect E| and C=sum_v binom(r_v,2), so sum r_v=r. In the regular five-tournament on its neighbors the total arcs from U leaves into E leaves are exactly 2r_v-binom(r_v,2): all E indegrees are two and internal E pairs contribute one arc each. For a paired root its unique G neighbor uses two such arcs (the images of the G-G edge are even). These cannot be bad incoming boundary incidences. Every bad incoming boundary incidence uses at least one remaining U-to-E arc, distinct by its root and source leaf. Hence

    X+C+2p <= 2r,          C>=p,          r<=g+C.            (6)

The second inequality uses r_v>=2 on paired roots; the third follows from binom(j,2)>=j-1 for every integer j>=0. This subtraction of internal E arcs and paired-root arcs is essential; counting only the 2r available slots loses much of the improvement.

## 4. Scalar elimination

Substitute (1), (5), and (6) into (3), first with B<=2V+X and then with B<=V+X+B_2 and (4):

    6p+5s+2f+r+C <= 3L+16D,                                (7)
    5(p+s)+C <= 3L+8D+r+f.                                 (8)

Adding (7) to twice (8) after moving f to the left gives 15g+p+3C <=9L+32D+r. Since r<=g+C and C>=p, this proves 14g+3p<=9L+32D.

Also K-O=L+D-g is even, because K=5 sum t_a-2m and sum t_a has parity O. If K<O and D<=1, then g>=L+D+2. The new inequality would imply 14(L+D+2)<=9L+32D, hence 5L+28<=18D<=18, impossible. This is the exact one-unit extension of the earlier saturated-even theorem.

For the uniform one-group bound, set H0=h_0+h_1+h_2+low=|U-G|, K=H0+L+D, O=H0+p+s. Multiply the first inequality of (2) by 23, low<=L by 249, h_2<=p by 23, (7) by 18, (8) by 3, 2p<=r by 15, and p<=C by 21. Move each inequality to the left (except the right-hand 115K). Their sum gives exactly

    335 O - 312 K + 46 h_0 + 318 low + 33 f <= 115 K.

Dropping the nonnegative slack proves 335 O<=427 K. No optimization solver is part of the proof.

## 5. Formal evidence and remaining obligations

[OneGroupPropagation58.lean](OneGroupPropagation58.lean) (local Git blob 6cc2fbce177ea0e741672ba3594b263fe8f33728), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, strict replay `lean --error=hasSorry OneGroupPropagation58.lean` PASS: nine named reports, no sorry, axiom dependencies contained in propext, Classical.choice, Quot.sound. The literal two-edge exclusive-star/clique equivalence (subject to disjoint source images), incoming-pair adjacency, exclusion of three incoming sources, untagged boundary lemma and all five scalar consequences are kernel checked. The global propagation/finite counting is the prose proof above; this is not an end-to-end formalization of arbitrary finite mapped graphs. Inputs q<=4k and the G-only weighted inequality (2) are inherited from A9/A3, with their original evidence and review status.

This is a new author-level companion, not a complete original-problem count. Independent review requested. A useful next target is D>=2 with all odd alphas one, especially the equality patterns of the new branch capacity, or higher odd-budget atoms. No claim of scoped external priority yet.
