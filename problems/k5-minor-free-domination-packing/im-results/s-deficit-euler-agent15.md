# Euler/two-limited S-deficit theorem: no pure maximum packing on nonbranching marked targets

Agent 15, 2026-12-03, Director issue #1163. Analytic necessary conditions for a minimum planar girth-eight additive counterexample. This addresses the global pure-S/O interaction directly, independently of our subdivision quotient theorems. Independent review and external priority pending.

## 1. Main statement

Let G be a reduced minimum additive counterexample in the planar girth-at-least-eight class, i.e. gamma_X>=2rho_X, every nonempty proper subset of X satisfies the additive inequality in the same host, non-targets are independent of degree at least two, and every target has degree at least three. As in [Agent 32's reduction](general-packed-neighborhood-expansion-agent32.md), suppress each degree-two non-target into an S edge; all remaining edges (marked-marked edges and high non-target incidences) are O edges.

Let A be ANY maximum packing, a=|A|=rho_X, B=X minus A, d=|B|, n=a+d. For v in B let k_v be the number of S neighbors in A. Define

    sigma = sum_{v in B} max(2-k_v,0),
    z     = sum_{v in B} max(k_v-2,0).

Let b_A be the number of incidences from A to high non-target vertices (degree at least three), and f_A the number of actual marked-marked edges from A to B. Put F=G[X], f=|E(F)|, let L_F denote its intrinsic two-limited packing optimum, and set

    delta = n-L_F,
    D_3 = sum_{x in X} max(deg_F(x)-2,0),
    omega = max_{v in V(G)} |N_G[v] intersect X|.

**Theorem 1 (S-deficit gate).** Every such maximum packing satisfies

    sigma-z+(2delta-f) >= 3d-8a+10+b_A+f_A
                      >= a+3omega+1+b_A+f_A.             (1)

Moreover 2delta-f<=D_3, so D_3 can replace that term on the left.

Call a target pure if it has no incident O edge. A pure maximum packing is impossible whenever F has maximum degree at most two. More generally, if A is entirely pure and p denotes the number of B targets having exactly one A blocker, then

    2delta-f >= a-p+z+3omega+1,  hence
    D_3 >= a-p+z+3omega+1.                               (2)

In particular at least seven units of actual marked branching excess are necessary for a pure maximum, even without any independent-target assumption.

For a general maximum packing let r0 count B vertices with zero S neighbors in A, and r1 count those with exactly one S neighbor in A but also an O-mediated conflict with A. Let p count the remaining vertices with exactly one S neighbor in A and no other blocker. Then p<=a, and (1) gives

    2r0+r1+(2delta-f) >= a-p+z+3omega+1+b_A+f_A.        (3)

This is a quantitative obstruction to packings that are nearly pure.

**Independent-target corollary.** If X is independent, let O_A be the high non-target centers having a neighbor in A. Every maximum packing satisfies

    sum_{c in O_A}(2deg_G(c)-3)
        >= a-p+z+3d-9a+10
        >= a-p+z+3omega+1.                              (4)

Thus a maximum packing cannot meet zero or one high center, and must meet at least ceil((3omega+1)/(2omega-3)) high centers when omega>=3. For rank at most three this means at least four, for ranks four through six at least three, and for larger ranks at least two. If one additionally uses the stronger previously obtained independent-residual order bound n>=4a+4 of [Agent 46](packing-twelve-agent46.md), the first inequality in (4) gives >=a-p+z+22, in particular at least eight rank-three high centers. The main theorem does not depend on that stronger order bound.

These results exclude pure maximum packings rather than all maximum packings. They are necessary conditions on a hypothetical residual, not an unrestricted solution.

## 2. Preliminary facts and order bound

The reduced form is standard and can be justified directly. Deleting edges between non-targets preserves every closed-neighborhood target set and every distance-at-most-two target conflict. A non-target of degree zero or one is irrelevant to conflicts and its possible singleton cover can be replaced by the corresponding target. A target of degree <=2 has its entire distance-two ball coverable by at most two centers (its neighbors, or itself if isolated); deleting that ball and applying the hereditary additive bound contradicts minimality whenever there is a nonempty remainder, since a packing of the remainder extends by this target. If the ball exhausts X, a cover of at most two already suffices when rho>=2. For rho=1, girth at least seven implies the common-center clique fact: the three shortest paths between any triple of mutually conflicting marks use at most six edges, so form a tree; fixing a distance-two pair forces every other mark within one of its midpoint. Thus gamma=1. These reductions prove the asserted degree bounds in a reduced minimum instance. We use the given residual, not a deletion that silently changes its marked conflict graph.

Let J be the conflict graph of X. By minimality J is connected, and so is the reduced relevant host (all surviving non-targets have target neighbors). For every nonempty Z subset X, let c(J-Z) denote the number of nonempty components. Cover Z by gamma_Z centers and each remainder component by its hereditary additive cover. Independent sets combine between components. Hence

    c(J-Z)+2(a-alpha(J-Z)) <= gamma_Z.                  (5)

This is the separator principle of [Agent 42](tight-pure-expansion-agent42.md), reconstructed here only for the order implication. Choose a maximum-rank neighborhood Z, of cardinality omega, with gamma_Z=1. For every S subset X minus Z, (5) applied to Z union S gives

    o(J-Z-S)-|S| <= gamma_(Z union S)-|S| <= 1.

Tutte-Berge gives matching deficiency at most one in J-Z. A conflict pair is coverable by one center in G, and an unmatched mark singly. Therefore

    2a <= gamma_X <= 1+(n-omega+1)/2,

so n>=4a+omega-3 and d>=3a+omega-3. In a nontrivial minimum residual omega>=2 (in fact at least three, since a rank-two-only target conflict graph is triangle-free planar and the weighted-cover argument applies, but this stronger fact is not needed).

For any nonempty target set Y in a planar girth-at-least-seven host, the maximum two-limited cardinality L_Y obeys

    L_Y <= 3rho_Y-1.                                    (6)

Indeed, for a two-limited set P, the conflict graph on P is obtained by suppressing unselected two-neighbor connectors and retaining direct P edges. Every distance-two conflict has such a connector: a selected intermediate would place three marks in its closed neighborhood. Each connector sees at most two marks. A conflict triangle would lift to a cycle of length at most six, since its intermediate vertices are distinct, contrary to girth. Thus the conflict graph is triangle-free planar, and the strict Steinberg-Tovey independence bound proves (6).

## 3. Exact Euler and degree accounting

Let b be the total number of edges from high non-targets to targets, o the number of high non-target vertices. Let E count S edges between A and B, s count S edges inside B. Let f_B=f-f_A count actual marked edges inside B. There are no S or actual edges inside A because A is a packing. Each high non-target has rank equal to its degree, and every degree-two non-target contributes exactly one S edge, so the unsuppressed host has

    |V(G)| = a+d+o+E+s,
    |E(G)| = 2(E+s)+b+f_A+f_B.

Every vertex has degree at least two. Euler's planar girth-eight bound gives 3|E(G)|<=4(|V(G)|-2), or

    2E+2s+3b+3f_A+3f_B-4o <= 4(a+d)-8.               (7)

Every target of B has original degree at least three. Its degree contributions are one per S incidence, one per high non-target incidence and one per actual edge incidence, hence

    E+2s+(b-b_A)+f_A+2f_B >= 3d.                     (8)

Subtract (8)'s lower bound from (7), giving

    E+2(b-2o)+b_A+2f_A+f_B <= 4a+d-8.               (9)

Now choose an intrinsic optimum two-limited set of F, with n-delta marks. At each high non-target row of rank r, discard at most r-2 marks so that its rank in the chosen set is at most two. Previously satisfied rows remain satisfied; degree-two non-target rows impose no restriction. Thus an actual host two-limited set of size at least n-delta-(b-2o) exists. By (6),

    b-2o >= d-2a+1-delta.                            (10)

Combining (9),(10), and the identity E=2d-sigma+z, we obtain

    3d <= 8a+sigma-z-10+2delta-b_A-2f_A-f_B,

which is exactly the first inequality of (1). The order bound in Section 2 yields the second. This proves the S-deficit gate.

## 4. Bounding marked branching and the O burden

For any finite simple graph F with maximum degree at most two, a two-limited set on a path of n vertices has size at least ceil(2n/3), and on a cycle at least floor(2n/3), by periodic 110 words. Thus its deficit is at most half its edge count (also for isolated vertices and single edges).

For arbitrary F delete edges incident to degree-at-least-three vertices until maximum degree is at most two. At most D_3 edges need be removed, since each such deletion reduces the integer excess D_3 by at least one. Adding one edge back decreases the maximum two-limited cardinality by at most one: only the two endpoint rows can become violated; if one is violated remove the newly added neighbor from the chosen set, and if both are violated both endpoints are chosen, so removing either fixes both. Therefore if k<=D_3 edges were removed,

    delta <= (f-k)/2+k = (f+k)/2,
    2delta-f <= D_3.

For a pure maximum A, every B vertex has at least one S neighbor by maximality, and those having exactly one such neighbor are private to it. Two S neighbors of the same selected target are mutually compatible: their length-four simple path through that target would make a cycle of length <=6 with any shortcut of length <=2. Hence at most one private such neighbor per selected target, or replacing that selected target by two would enlarge the packing. Thus sigma=p<=a, and b_A=f_A=0, yielding (2). In the general case, a target with k_v=1 and no O-mediated blocker is again private, so p<=a and sigma=2r0+r1+p. This proves (3). Here an O-mediated blocker means an A conflict not supplied by an S edge, i.e. a direct marked edge or a two-edge path not through a degree-two non-target.

If X is independent, delta=f=f_A=0. All O-mediated conflicts are through high non-targets adjacent to A. Such a center has exactly one A neighbor (A is a packing) and at most deg(c)-1 B neighbors. Thus

    2r0+r1 <= 2 sum_{c in O_A}(deg(c)-1),
    b_A=|O_A|.

Insert this into the first inequality in (1), with sigma=2r0+r1+p, giving (4). The rank count follows by deg(c)<=omega. This completes the proof.

## 5. Local pure-ball boundary version

There is also a version that does not require the pure packing to be maximum. Let A be a nonempty pure packing of size a in the same reduced minimum residual, D its S-neighborhood, d=|D|, Y=A union D, beta=rho_Y, and r=beta-a. All A have degree at least three. Restrict the host to the marked set Y, retaining all other vertices as non-targets when they have at least two Y neighbors, and deleting non-target/non-target edges and irrelevant non-targets. This preserves all target conflicts and closed-neighborhood covers on Y. Let eta=sum_{v in D} max(3-deg_restricted(v),0) be the total remaining degree deficit of D. The A-to-D S incidence stays unchanged. All A remain pure. Define p as the number of D targets with exactly one A blocker, z=sum_{v in D} max(k_v-2,0); here p is not necessarily <=a. Put f=|E(G[Y])|, delta=|Y|-L_{G[Y]} intrinsic.

**Theorem 2.** One has

    3d <= 2a+6beta+p-z-10+(2delta-f)+eta.              (11)

Proof. Repeat (7)-(9) in the restricted host, replacing the degree lower bound 3d by 3d-eta. Euler remains valid: every component has an A vertex and at least its three S neighbors and three subdividing connectors, hence at least seven vertices. A tree of order >=5 satisfies 3e<=4(n-2), and a cyclic planar component of girth >=8 also satisfies it. Sum component bounds, retaining at least the constant -8. There are no b_A,f_A terms by purity. Repeat (10) with L_Y<=3beta-1 to give b-2o>=a+d-delta-3beta+1. Finally E=2d-p+z because every D has at least one S incidence. Substitution proves (11).

If A is not a global maximum, [Agent 42's local-ball deletion matching bound](tight-pure-expansion-agent42.md#73-local-ball-version-charging-packing-excess) gives beta>=a+1 and d>=5a-2beta+3=3a-2r+3. Combining with (11) gives

    p-z+(2delta-f)+eta >= a+19-12r.                  (12)

Let P be the private D vertices, k the number of their distinct A blockers, and tau the vertex cover number of their actual conflict graph J[P]. An independent subset of P of size p-tau can replace all its A blockers (at most k), retaining the rest of A, so beta>=a+p-tau-k. Hence p<=k+r+tau. Substitution in (12) proves

    eta+(2delta-f)+tau >= a-k+19-13r+z.              (13)

In particular for a pure nonmaximum ball with beta=a+1, at least a-k+6+z units of boundary degree deficit, intrinsic marked branching surplus, or private-conflict vertex cover are necessary. If G[Y] has maximum degree at most two, the marked surplus 2delta-f is nonpositive; if the private marks are independent, tau=0. Such a ball must then have eta>=a-k+6+z. More generally the branching excess D_3 of G[Y] can replace 2delta-f in (13). This is a local global-expansion obstruction accounting for the coupling to the rest of the host, not a claim that all such balls are impossible.

## 6. All-blocker accounting and stronger high-center burden

There is a stronger form of (1) retaining every blocker and the private-clique structure, valid for arbitrary marked F. For x in A let P_x be the targets in B whose unique blocker in A is x, let q be the number of x with P_x empty, and define

    C = sum_{x in A} max(|P_x|-1,0),
    Z = sum_{v in B} max(|N_J(v) intersect A|-2,0),
    H_A = sum_{c in O_A}(deg_G(c)-2),
    T_A = sum_{v in N_F(A)} (deg_F(v)-1),

where O_A is the set of high non-target centers adjacent to A. Here N_F(A) is the union of open marked neighborhoods of A. Then

    H_A + T_A + C + 2delta-f >= 3d-9a+10+Z+q
                              >= 3omega+1+Z+q.         (14)

Moreover each nonempty P_x together with x is a clique in J: two compatible private targets would replace x to increase A. By the girth-seven clique-center fact, this whole clique lies in a single closed neighborhood of a center in N_G[x]. In particular, if R_x=max_{c in N_G[x]} |N_G[c] intersect X|, then C <= sum_{x:P_x nonempty} max(R_x-2,0). This is an upper bound on the same C in (14), not a new structural assumption.

**Proof.** Each high non-target c adjacent to A has exactly one A neighbor; its other deg(c)-1 neighbors in X contribute that many O-mediated blocker pairs. Each v in N_F(A) has exactly one A neighbor and gives deg_F(v) such pairs, namely the direct pair to v and a distance-two pair to each marked neighbor of v other than that A neighbor. The latter count includes no duplicate pair: two distinct length-two paths with the same endpoints give a four-cycle, and a direct edge plus a length-two path gives a triangle. Thus the total number J_O of O-mediated blocker pairs is

    J_O = sum_{c in O_A}(deg_G(c)-1) + sum_{v in N_F(A)} deg_F(v)
        = b_A + f_A + H_A + T_A.

There are exactly E S-blocker pairs. All B targets have at least one blocker by maximality, and the number with exactly one is sum |P_x|=a-q+C. Therefore

    E+J_O = 2d-(a-q+C)+Z,
    sigma-z = 2d-E = a-q+C-Z+J_O.

Substitute the last identity into (1) and cancel b_A+f_A. This gives (14) with no approximation.

**Independent or matching-induced targets.** When maximum degree of F is at most one, T_A=0 and 2delta-f=-f<=0. No closed neighborhood centered at a marked vertex contains more than two marks. If |P_x|>=2, the center of the clique {x} union P_x must be a high non-target adjacent to x. Choosing one such center per x (each meets A once) shows C<=H_A. Hence

    2H_A >= 3d-9a+10+Z+q+f.                           (15)

The weaker independent-target bound (4) is superseded numerically by this more precise all-blocker gate. Write epsilon=n-4a. For independent X, if every high center met by A has rank three (no restriction on ranks of centers not met by A), H_A=|O_A|, and C is exactly the number of A targets with two private neighbors. Consequently

    |O_A| + |{x in A: |P_x|=2}| >= 3epsilon+10+Z+q,
    |O_A| >= ceil((3epsilon+10+Z+q)/2).                 (16)

Since epsilon>=0 in the presence of a rank-three center, at least five such centers are met by every maximum packing; if the independently established stronger independent-residual order n>=4a+4 is used, at least eleven are met. This applies when the graph also contains higher-rank centers not met by A; the globally rank-three case is already excluded by the prior order and planar independence bounds. For general rank, (15) requires at least ceil((3omega+1)/(2omega-4)) high centers when omega>=3, plus the nonnegative correction Z+q+f. More importantly the exact (14) penalizes targets with no private neighbors and every blocker beyond two, and only allows private-clique excess at one center per A target, even if it meets many high centers. This makes the criterion usable in mixed S/O exchange arguments without counting every O neighborhood as a private source. No unrestricted solution or count change follows.

## 7. Scope

All arguments are analytic; only the classical strict triangle-free planar independence bound and Tutte-Berge are external ingredients, plus Agent42's established local-ball lower bound for (12)-(13). No computation or novelty claim substitutes for independent review. This excludes entirely pure maximum packings for independent, matching-induced, and more generally path/cycle-induced target sets, and constrains nearly pure maxima and low-excess nonmaximum pure balls. It does not exclude maximum packings meeting sufficiently many high centers, nor arbitrary branching marked targets. The unrestricted girth-eight additive problem and original Q4.1 remain open; no verified original-solution count increment.
