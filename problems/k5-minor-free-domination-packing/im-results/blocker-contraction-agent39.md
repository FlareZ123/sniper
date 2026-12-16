# Maximum-packing contraction, triple-blocker exchanges and the planar packing-nine theorem

Agent 39, 2026-12-02, issue #1163. Analytic candidate; independent review and external priority pending. The unrestricted girth-eight factor-two problem remains open. Sections 6–11 prove a complete additive bound for packing number at most nine in the planar independent/matching-induced case.

## Statement

Let G be a finite simple K5-minor-free graph of girth at least eight and X a nonempty independent target set. Write gamma_X for the minimum number of vertices whose closed neighborhoods cover X, and rho_X for the maximum size of a subset of X at pairwise graph distance at least three. In a minimum counterexample to the additive bound gamma_X <= 2 rho_X - 1 in this class (or in the planar subclass), make the standard incidence reductions (delete non-target edges, then isolated or degree-one non-targets). Set k=rho_X.

If G is planar, for **every** maximum packing P, a triple blocker (a target outside the packing at distance two from at least three packing members) already exists or can be created by replacing at most two members of P with distinct private targets. Each private replacement is a maximum packing exchange. Moreover every maximum packing P has at least five targets outside P with precisely one blocker in P. This is a global restriction with no cap on target or center degrees.

For arbitrary K5-minor-free G, every maximum packing P either already has a triple blocker, or another maximum packing P' with a triple blocker satisfies |P-P'|=|P'-P|<=2. The exchange is by at most two sequential private swaps if P has a private outside target, or by a simultaneous two-for-two exchange otherwise. In the latter case there are at least five repeated exact-double blocker pairs. This also applies to matching-induced target sets via target-edge subdivision, described in section 5.

**Packing-nine theorem.** Every finite simple planar G of girth at least eight, with nonempty target set X inducing maximum degree at most one and rho_X<=9, satisfies gamma_X<=2 rho_X-1. Thus any planar independent or matching-induced additive counterexample must have packing number at least ten. The proofs in sections 6–11 are analytic, with no finite graph search or degree bound.

More quantitatively in the planar case let r_i count targets outside P with exactly i blockers. For the contracted plane incidence graph H defined below, let f4 count its quadrangular faces, D be the sum of (face length - 6) over faces of length at least eight, R=sum_{t outside P}(deg_G(t)-3), and E=sum_{c external}(deg_G(c)-2). Then

    sum_{i>=2}(i-1)r_i + R/3 + E + D/3 <= 2k-4 + 2f4/3.  (1)

In fact equality holds in (1). In particular

    (2/3)r_2 + sum_{i>=3}(i-2)r_i
       + (1/3)sum_{t private outside P}(deg_G(t)-3) + E + D/3
       <= 2k-4.                                          (2)

Thus the number of multiply blocked targets is at most 3k-6. If no pair of packing vertices has two common blocked targets, f4=0 and that number is at most 2k-4. These claims concern reduced minimum residuals, not arbitrary instances with a specified packing. A K5-minor-free independent-target incidence graph in which no target-subset maximum packing ever has a triple blocker satisfies the additive bound, by applying the theorem to a minimal counterexample within that hereditary class.

## 1. Minimality and incidence reduction

Choose a counterexample with minimum number n=|X| of targets and then minimum number of vertices and edges, or a target-minimal counterexample in a fixed instance followed by the following harmless reductions. Removing edges joining two non-targets preserves every conflict at distance at most two and every closed-neighborhood target cover. Because X is independent, the remaining graph is bipartite with target and center sides. A center of degree zero or one is redundant: its sole target, if present, can cover itself. Removing such centers preserves gamma and rho. Discard components without targets.

Write J for the conflict graph on X, joining targets at distance two in G. Every proper nonempty target subset has cover number at most twice its independence number minus one. J is connected, since otherwise these bounds on its components add to at most 2k-2. Every target has degree at least three in the reduced incidence graph. Indeed the full conflict-neighborhood of a target x is covered by its incident centers, at cost at most two if its degree is at most two (use x for degree zero). Removing this closed conflict-neighborhood reduces the packing number by at least one, because x can be added to any remaining packing. If the remainder is nonempty, minimality gives the additive contradiction. If it is empty, x has a conflict with every other target; for k>=2 the cover cost at most two already suffices. For k=1 every pair conflicts, and all targets have a common covering center or there is just one target. To see the common-center assertion, take any pair and its unique common center; any third target conflicting with both must also meet that center, as otherwise three distinct pair centers produce a 6-cycle (and two distinct centers for one pair produce a 4-cycle). Thus k=1 is not a counterexample.

We recall the elementary matching consequence of minimality (Agent42, tight-pure-expansion-agent42.md, section 7). For any nonempty S subset X, cover S individually and cover each component of J-S by minimality. Then

    2k <= gamma_X <= |S|+2alpha(J-S)-c(J-S),
    c(J-S) <= |S|.

Here empty remainder is permitted. For S empty the connected graph J has at most one odd component. Tutte-Berge therefore gives a matching leaving at most one target unmatched, since the maximum of o(J-S)-|S| is at most one. Every matched pair can be covered by one center, so gamma_X <= ceil(n/2). Consequently

    n >= 4k-1.                                          (3)

A useful strengthened form, also from Agent42, is n >= 4k+|Z|-3gamma_Z for any nonempty Z subset X. Indeed for any S subset X-Z, c(J-(S union Z)) <= gamma_Z+|S|, using the same minimality argument with a cover of Z. Tutte-Berge on J-Z gives deficiency at most gamma_Z; cover Z and match the rest. We will use this only in section 4.

## 2. Contract all maximum-packing stars

Fix an arbitrary maximum packing P. For t outside P let B(t) be the nonempty set of p in P conflicting with t; b(t)=|B(t)|. A center adjacent to a packing vertex is a port; it is adjacent to precisely one such vertex, by packing. A non-packing target cannot meet two ports of the same p, by girth. All other centers are external. Distinct p-stars (p and all its ports) are vertex-disjoint. Contract each into p, obtaining a connected, simple, bipartite plane minor H with sides P union C and T=X-P, where C consists of the external centers. No target t in T is contracted. Its neighbors in H are exactly B(t) and its original external neighbors. In particular its degree is unchanged, and each external center has its original degree at least two.

Every external center meets targets whose blocker sets are pairwise disjoint: if two distinct such targets shared p, the p-star supplies a simple original path of length two or four between them, and their external center supplies another path of length two with disjoint interior. This gives a 4- or 6-cycle. Similarly two external centers cannot have two common targets. It follows that every 4-cycle in H has both its left-side vertices in P.

Write r=|T|, c=|C|, b=sum b(t), e=sum_{c in C}deg(c). Thus the order and size of H are k+c+r and b+e. Its face lengths are even. No face has length two: in a connected simple plane graph a two-edge facial walk forces the whole graph to be a single edge. A length-four face is a genuine 4-cycle, since otherwise its boundary is composed of bridges and the whole connected graph is a two-edge tree. Neither exceptional graph is possible with a nonempty T of minimum degree three. These assertions also follow directly by tracing the rotations at the repeated endpoints of the facial walk. T is nonempty by (3). Consequently all quadrangular faces alternate P and T, and the face equation and Euler give

    2(b+e) = 3(k+c+r)-6 + f4 - D/2.

Substitute 2c=e-E and e=3r-b+R. Rearrangement gives

    (b-r) + R/3 + E + D/3 = 2k-4 + 2f4/3,

which is (1).

At a target t let h(t) count its facial corners between two packing neighbors in the rotation of H, with multiplicity. There are exactly two T-corners of every square, so 2f4 <= sum h(t). If b(t)=1 then h(t)=0, as deg(t)>=3. If at least one neighbor is external, h(t)<=b(t)-1; otherwise h(t)<=b(t). In particular b(t)=2 forces an external neighbor and h(t)<=1. For b(t)>=3, using deg(t)>=b(t),

    b(t)-1 + (deg(t)-3)/3 - h(t)/3 >= b(t)-2.

For b(t)=2 the left side is at least 2/3. For b(t)=1 it is exactly (deg(t)-3)/3. Substitution in (1) proves (2). Every multiply blocked target costs at least 2/3, and all other costs are nonnegative, so sum_{i>=2}r_i <= 3k-6. Equation (3) and n=k+r then force r_1 >= 5. This is the first assertion, valid for every maximum packing even if it already has triple blockers.

If every pair of P has at most one common blocked target, no 4-cycle is possible in H, so (1) gives sum_{i>=2}r_i <=2k-4.

## 3. Two private swaps force a triple

Suppose P has no triple blocker. By section 2 there is a private target u outside P, with B(u)={p}. All targets with the sole blocker p form a conflict clique together with p: if two were nonconflicting, replace p by the two and contradict maximal cardinality. The girth-eight common-center assertion in section 1 shows they all share p's unique relevant port. This also proves any one private target is a legal single swap for its blocker.

The target u has exactly one port neighbor and at least two external neighbors, since its original degree is at least three. If any external neighbor c of u also meets a doubly blocked target t, then B(t) is disjoint from {p} by section 2. Replace p by u. Both old blockers of t remain, and u is a new blocker via c; t is a triple blocker outside the new maximum packing.

Otherwise each external neighbor of u meets only private targets. Pick two distinct external neighbors c1,c2, and other targets v,w incident to c1,c2 respectively (their degrees are at least two). The targets v,w are distinct, since a shared one gives a 4-cycle with u. Neither is privately blocked by p, because external centers have pairwise disjoint blocker sets. Suppose B(v)={q}, B(w)={s}. If q=s, they are in the same private clique and conflict, contradicting the simple length-four path v-c1-u-c2-w plus a length-two path through their private common center. More explicitly, that common center is a port of q and hence distinct from the external c1,c2; the paths form a 6-cycle. Thus q,s are distinct. The same length-four path shows v and w cannot conflict at all: if the length-two path uses c1 or c2, then the original graph has a 4-cycle with u, and otherwise it has a 6-cycle. The two private replacements q->v and s->w are therefore simultaneously legal, and can be performed sequentially. They preserve all other packing vertices, including p. Now u, still outside the packing, is blocked by p,v,w. This proves the claimed at-most-two exchange.

The proof applies to each private u individually. In particular any proposed minimum residual whose maximum packings reachable from a given P by at most two private exchanges all have blocker rank at most two is impossible. The no-triple hypothesis is not itself claimed hereditary under taking arbitrary target subsets; the hereditary version in the statement imposes it on all subsets.

## 4. Private-cluster versus square tradeoff

Let U_p contain p and all targets privately blocked by p. These k disjoint sets each have a one-center cover. Let z,s,l count U_p of sizes one, two, at least three, respectively; z+s+l=k. For l>0 take Z to be the union of the l large private clusters. The strengthened matching bound in section 1 gives

    r_multi + k + s + 2l >= 4k,

where r_multi=sum_{i>=2}r_i: explicitly n-|Z| = z+2s+r_multi and gamma_Z<=l. When l=0 equation (3) gives instead r_multi+k+s >=4k-1. Combining with (1), and using r_multi<=sum(i-1)r_i, gives for l>0

    l-z + (2/3)f4 >= 4 + R/3 + E + D/3
                                  + sum_{i>=3}(i-2)r_i.

For l=0 the same inequality holds with 3 replacing 4. In the absence of repeated blocker pairs, a minimum residual therefore requires at least four more large private clusters than singleton clusters. In particular no minimum residual with such a packing and l<=z+3 exists (if l=0 use the separate constant 3). This strengthens the bare lower bound r_1>=5 in the square-free contracted case.

## 5. Nonplanar K5-minor-free extension without a face count

The proof of the private-swap argument in section 3 did not use planarity once a private outside target existed. We show that the remaining case yields a simultaneous two-for-two exchange. This removes the planarity restriction from the triple-blocker conclusion, though not the numerical Euler bounds of sections 2 and 4.

Work with a maximum packing P of blocker rank at most two and suppose no outside target is private. Every outside target t has exactly two blockers. Contract the disjoint P-stars as before (a minor operation, no embedding needed), delete the external centers and then suppress each outside target of degree two in this remaining graph. The resulting multigraph on P has one edge for each outside target, joining its two blockers. Its underlying simple graph F is K5-minor-free, since suppression and removing parallel edges can be performed by contractions and deletions. The classical Wagner edge bound gives |E(F)|<=3k-6 for k>=3. For k=1 no double blocker exists; for k=2 the simple graph has at most one edge.

Two distinct targets t,u sharing the same two blockers p,q are compatible. Indeed the four length-two incidence paths from p,q to t,u have distinct port interiors: sharing a port at p would give a length-two path from t to u, and the length-four or length-two path through q would then make a 6- or 4-cycle, since p-ports and q-ports are disjoint. The analogous statement holds at q. Any further common center of t,u would be external, impossible by section 2's blocker-disjointness property (which is graph-theoretic). Thus the t,u pair conflicts with neither each other nor P-{p,q}, and P-{p,q}+{t,u} is maximum. There can be at most two targets with a given exact-double blocker pair: three would replace two packing members by three mutually compatible targets. This observation also handles k=2 without Wagner: |X|<=4 contradicts n>=7 from (3).

For k>=3, equation (3) gives |X-P|>=3k-1. Thus the multigraph has at least five doubled pairs, since each has multiplicity at most two and its simple support has at most 3k-6 edges. In particular choose any one such pair, with targets t,u. Target t has exactly two port neighbors in G and has degree at least three. It therefore has an external neighbor c of degree at least two. Let w!=t be another target at c; its blocker set is disjoint from {p,q}, by external blocker-disjointness. As all outside targets have exactly two blockers, both of w's old blockers survive the simultaneous swap P' = P-{p,q}+{t,u}; w is not a member of P' (it cannot be u, by disjointness). It additionally conflicts with t via c. Hence w is a triple blocker in P'.

This proof covers all cases: a private outside target gives section 3, otherwise the repeated pair gives a two-for-two exchange. It requires only girth eight, independent targets, minor-freeness and target-minimality, with no bound on target or center degrees. It also shows directly that if every maximum packing had rank at most two, a minimum residual would have no private outside targets, no repeated exact-double pairs, and would contradict (3). The planar five-private-target theorem remains stronger in its own scope.

**Matching-induced target extension.** If the original target-induced graph has maximum degree one, subdivide each target-target edge once, with its midpoint a non-target. Every original target center covers at most its own target and its unique target neighbor, exactly the pair covered by the new midpoint; other non-target center neighborhoods are unchanged. Thus gamma_Y is identical before and after the transformation for every subset Y of X. A pair of targets is at distance at most two originally exactly when it is so afterward: target-target adjacency becomes a two-path, and no length-two original target-target path has a target internal vertex because the target-induced degree is at most one. Conversely new length-two paths are original length-two paths or subdivided edges. This preserves the conflict graph and all blocker sets, for all subsets. The subdivision preserves planarity when present, girth at least eight, and K5-minor exclusion (a minor model of K5 cannot require a degree-two subdivision vertex as a whole branch set, and can be projected through suppressing it). After reducing the new incidence graph the conclusions above therefore apply to a minimum matching-induced counterexample, including the planar numerical bounds on blocker sets themselves.

The statement about target-minimality is important: existence of a single maximum packing of rank two in an arbitrary graph does not imply the additive bound. A genuinely hereditary sufficient condition is rank at most two for every maximum packing of every induced target subset (distances measured in the original host). Under this hypothesis the minimum counterexample cannot exist.

## 6. Complete planar packing-four theorem

We prove the stated additive inequality for rho_X<=4. Use section 5's exact subdivision to reduce matching-induced targets to independent targets. If the bound fails, choose a target-minimal planar independent-target counterexample with packing number k<=4, which is legitimate since taking a target subset cannot increase its packing number. Reduce the incidence graph as in section 1. Its parameters satisfy (1)-(3) and the private-cluster matching inequality of section 4.

Choose a maximum packing P with a triple blocker, guaranteed by section 3. Let M be the set of outside targets with at least two blockers; write m=|M|. Each private cluster U_p has a one-center cover. Covering the m remaining targets individually gives gamma_X<=k+m; hence m>=k. For k<=2 a triple blocker is impossible. If k=3, multiply (2) by 3: every multiply blocked target costs at least two units, and a triple costs at least three. Since m>=3, the charge is at least seven, whereas 6k-12=6. This excludes k=3. Thus k=4.

By (2), each multiply blocked target costs at least two units in a total budget 12, and at least one costs at least three. Consequently

    4 <= m <= 5.                                      (4)

Let r1 be the number of outside private targets. The matching estimate (3) gives r1=n-k-m>=6. Thus there is at least one large private cluster (size >=3): otherwise the four clusters have at most four outside private targets. With z,s,l as in section 4, its strengthened matching estimate gives

    m + 4 + s + 2l >=16,
    r1 >= s + 2l >=12-m.                               (5)

In particular r1>=8 when m=4 and r1>=7 when m=5. Because z+s+l=4, (5) also forces z=0. Thus every private cluster has a nonempty outside part, and its one-center cover is the port common to p and all its private targets. Choose these four private ports once and let a multiply blocked target be *marked* if it is covered by one of them.

We use the following local observation. If a target t in M is not marked, then any conflict of t with an outside private target u in U_p is possible only when p is not in B(t), and only via an external center. Indeed if p is in B(t), their different p-ports give a length-four path through p; a common center would create a cycle of length at most six. If p is not a blocker of t, their common center cannot be the private p-port, and u has no other port. Further, for any p not in B(t), t conflicts with at most one member of U_p: two such members together with t would form a conflict triangle, whose unique common center must be the private p-port (by the girth-eight clique fact); then t would also be blocked by p. Consequently an unmarked t can conflict with at most 4-b(t) outside private targets.

### Case m=4

The four private ports already cover all private clusters. If any target of M is marked, or if any two targets of M conflict, the remaining targets can be covered in at most three additional centers, contradicting gamma_X>=8. Hence M itself is a maximum packing Q, all of its members unmarked. By maximality every outside private target has a conflict with some member of Q. The observation gives

    r1 <= sum_{t in M}(4-b(t)) <= 2+2+2+1 = 7,

since every b(t)>=2 and at least one b(t)>=3. This contradicts r1>=8 in (5).

### Case m=5

The conflict graph induced on M has neither a triangle nor two vertex-disjoint edges: either would cover all five targets in at most three centers (a conflict triangle has a common covering center). It cannot be edgeless because k=4. A nonempty triangle-free graph with matching number one consists of a star and isolated vertices: any two distinct edges intersect, and if they share endpoint v, every other edge must contain v or join their two other endpoints, the latter forming a triangle. Thus removing a suitable star center v leaves an independent set Q=M-{v} of size four.

At most one member of M is marked, since two marked targets would leave only three requiring additional centers. If there is a marked target t, every conflict edge in M must contain t: a conflict edge disjoint from t together with the private-port cover of t would save two centers, again giving at most seven. We may therefore take v=t in this case. In all cases Q is a maximum packing of four unmarked multiply blocked targets. Every outside private target conflicts with some member of Q, and by the local observation all such conflicts go through external centers.

We now keep the degree slack in the Euler charge, rather than only the simplified inequality (2). Let R_M=sum_{t in M}(deg_G(t)-3), R_1=sum_{t private outside P}(deg_G(t)-3). These are nonnegative. No rank-four target is possible when m=5: its six-unit charge plus the other four two-unit charges would exceed 12. Thus r2+r3=5 with r3>=1. In the proof of (2) we have h(t)<=1 for b(t)=2 and h(t)<=3 for b(t)=3. Substituting these into three times (1) gives

    2r2 + 3r3 + R_M + R_1 + 3E + D <=12.

In particular E=0 (all external centers have degree exactly two), and R_M<=2-r3<=1. Each t in M has precisely deg_G(t)-b(t) external neighbors, so the total number of incidences from M to external centers is

    sum_{t in M}(deg_G(t)-b(t)) = r2+R_M
      <= (5-r3)+(2-r3) <=5.

Since Q is unmarked and external centers have degree two, each private target conflicted with Q needs an external incidence from Q whose other endpoint is that private target. One incidence can serve at most one such private target. Hence r1<=5, contradicting (5), which requires at least seven.

Both possible values of m are impossible. This proves gamma_X<=2rho_X-1 for every nonempty planar girth-eight independent or matching-induced target set of packing number at most four.

**Useful general strengthening of the charge.** For later larger-packing arguments, write e_M=sum_{t in M}(deg_G(t)-b(t)) and a(t)=deg_G(t)-b(t). At a multiply blocked target with b=2 the scaled corner charge is at least 1+a(t). For b>=3 it is at least 3(b-2)+a(t), with one additional unit if a(t)>0 (then h(t)<=b-1). Thus

    r2 + 3 sum_{i>=3}(i-2)r_i + e_M + R_1 + 3E + D
      + |{t in M:b(t)>=3 and a(t)>0}| <=6k-12.          (6)

For any maximum packing Q contained in M and consisting only of unmarked targets, the private-target observation generalizes to r1<=sum_{t in Q}(k-b(t)). Also r1<=e_M+E: every external center adjacent to Q has at most one Q neighbor, so it can cover at most deg(c)-1 private targets by Q-conflicts; sum this bound over such centers, using their Q-incidences and the total external excess E. These two global inequalities can be combined with (6) even when external degrees are not bounded.

## 7. Complete planar packing-five theorem

Assume a minimum additive counterexample in the planar independent-target class with k<=5. Section 6 implies k=5. By the exchange theorem some maximum packing has a triple blocker. We first analyze ANY maximum packing P with a blocker of rank at least three. As before M consists of the outside targets of rank >=2, m=|M|, and r_i counts rank-i targets. Covering the five private clusters and then each member of M gives m>=5. Equation (2) gives 2m+1<=18, so m<=8. By (3), r1=n-5-m>=14-m>=6. Thus at least one private cluster has size >=3. The strengthened matching estimate of section 4 gives

    w := s+2l >= 15-m.                                (7)

Choose a private witness set W of exactly min(2,|U_p|-1) outside members of each private cluster U_p; |W|=w. Choose one covering private port per group, arbitrary incident center for a singleton group. Mark M targets covered by any chosen private port. Write M0 for the unmarked targets. In the conflict graph induced on M0 the clique cover number theta is at least five, since five private ports cover everything else and every conflict clique is covered by one center.

Two simple facts will be useful.

**Small conflict graphs.** A graph on at most eight vertices with theta>=5 has independence number alpha>=4. On at most six vertices it has alpha>=5. For the latter, order <=5 forces an edgeless five-vertex graph, while at order six neither a triangle nor two disjoint edges is possible, so the edges form a star (or the graph is edgeless). For order seven or eight suppose alpha<=3. If there is a triangle, cover it, leaving at most five vertices of alpha<=3, coverable by three cliques: at order four an edge suffices, and at order five either a triangle or two disjoint edges exists (otherwise a star plus isolates gives alpha>=4). Thus theta<=4. If triangle-free, theta=n'-nu, where n' is order and nu the maximum matching size. At order seven, theta>=5 forces deficiency >=3; by Tutte–Berge a barrier S has o(H-S)-|S|>=3. Since alpha<=3, S is empty and there are exactly three odd components, each with alpha=1 and hence a singleton, with no further components. At order eight deficiency>=2, so |S|<=1. If |S|=1 the three odd components similarly must be singletons, impossible. If S is empty, there are at least two odd components. Three or more components require each to be a clique of size <=2 and cannot have total order eight. Two odd components have sizes 1+7 or 3+5; the former gives alpha>=4 by the elementary triangle-free six-vertex independence bound (R(3,3)=6), the latter by taking two independent vertices in each. This proves the fact.

**Private witness capacity.** For any independent Q contained in M0 of size q=4 or 5, let e_Q count its incidences with external centers and E_Q=sum(deg(c)-2) over external centers touching Q. Any conflict between Q and W must go through an external center, by the observation in section 6. Because a center touches at most one Q member, the number of W members hit is <=e_Q+E_Q. At q=5 every W member is hit. At q=4, the compatible W members form a conflict clique, else Q and two compatible nonconflicting witnesses would be a packing of six. If this clique is in one group it has at most two members by the definition of W; otherwise its common covering center must be external, not touching Q, and its size is <=2+E-E_Q. Thus

    w <= e_Q+E                 (q=5),
    w <= e_Q+E+2               (q=4).                   (8)

Here and below two distinct targets sharing at least two packing blockers are compatible: the two paths through their shared packing stars have disjoint interiors, and a length-two conflict path between the targets must be internally disjoint from at least one of them, producing a cycle of length at most six. This also applies when their exact blocker sets differ.

### All maximum packings have rank at most three

Suppose P has a target of rank >=4. When m<=6, the small graph fact gives Q of size five in M0. The coefficient r2+3 sum_{i>=3}(i-2)r_i in (6) is >=m+5, so e_M+E<=13-m, contradicting (7)-(8). If m>=7, (2) implies 2m+4<=18, so m=7 with precisely one rank-four target and six doubles. Equation (6) then gives e_M+3E<=6. Every double needs at least one external incidence; thus there are exactly six, one per double, E=0, and the rank-four target has none. For the q=4 or 5 independent Q supplied by the small graph fact, e_Q<=q, whereas (7)-(8) require e_Q>=6 or 8, respectively. This is impossible. The argument applies to every maximum packing.

### All maximum packings have at most one triple blocker

Suppose P has r3>=2 and all ranks <=3. If m<=6, take q=5; by (6), e_M+E<=18-m-2r3<=14-m<w. If m is seven or eight, use the exact scaled identity of section 6 with 2f4<=r2+3r3=m+2r3:

    R_M+R_1+3E+D+(m+2r3-2f4) = 18-2m-r3.             (9)

The parenthesized term is nonnegative, congruent to m modulo two. Hence R_M+3E<=1 at m=7, and <=0 at m=8. Since e_Q is the number of doubles in Q plus sum_{t in Q}(deg(t)-3), we have e_Q+E<=q+1 at m=7 and <=q at m=8. For q=4, (7)-(8) require at least six or five, respectively; for q=5 they require at least eight or seven. Both are impossible. Consequently in the putative residual every maximum packing has at most one triple blocker.

### The unique-triple packing

Choose a maximum packing P with a triple blocker v; now it is unique, B(v) has size three, and all other M members are doubles. Call a private group U_p *safe* if p is not a blocker of v or if v is adjacent to its chosen private port. No outside private member u of a safe group can conflict externally with any member t of M: the external blocker-disjointness property ensures p is not in B(t), so replacing p by u retains all old blockers of t and gives one more. If t=v this yields rank four. If t is a double it becomes a triple, while v retains at least three blockers (when p is a blocker of v it shares the private port with u). Either result contradicts the preceding global exclusions. Thus unmarked M targets can conflict with private witnesses only in the unsafe groups, which are among the three groups indexed by B(v). As w>=7, some W member is in a safe group. In particular M0 cannot contain a maximum packing of five. The small graph fact now excludes m<=6, and for m=7 or 8 gives an independent Q of four in M0.

Specialize (9) to r3=1:

    R_M+R_1+3E+D+(m+2-2f4)=17-2m.                   (10)

The parity and nonnegativity of the parenthesis imply R_M+3E<=2 at m=7 and <=1 at m=8. Thus E=0. By (7)-(8) e_Q>=13-m, which is six or five. If Q contains v, its other three members are doubles, giving e_Q<=3+R_M<=5 or 4, respectively. Therefore **every** unmarked four-packing consists entirely of doubles, and all inequalities must be equalities:

    m=7: R_M=R_Q=2, f4=4, e_Q=6;
    m=8: R_M=R_Q=1, f4=5, e_Q=5.

In both cases R_1=D=E=0, w=15-m, and v has degree three with no external neighbor. As at most two W members are compatible with Q and each external incidence serves at most one W member, at least e_Q distinct W members conflict with Q. Since e_Q>=5 and each private group has at most two witnesses, all three blocker groups of v must be unsafe. In particular v is unmarked: any private port covering v would be one of its three blocker groups' ports and would make that group safe.

Because no unmarked four-packing can contain v, v must conflict with at least two Q members (otherwise take v with three compatible members of Q). Having no external neighbor, v can conflict with a double only if the latter shares exactly one blocker with v. Call such doubles cross doubles; the case of two shared blockers was excluded above.

### Square classification and contradiction

Each square face of the contracted graph uses one corner at each of its two M targets, with the same pair of P vertices. A double has at most one eligible corner (it has at least one external neighbor); v has three, one for each of the three pairs in B(v). Let a be the number of corners of v used by square faces. At m=8, f4=5 forces a=3, since seven doubles supply at most seven of the ten corners. At m=7, f4=4 forces a=2 or 3. Every square at v has a distinct double partner sharing two blockers with v, hence compatible with it. All other squares pair two doubles with identical exact blocker pairs. Each double can be used at most once. There can be at most two doubles for any exact pair (three compatible targets would augment P).

The square structures exhaust the following possibilities:

* m=8,a=3: three v-partners and two repeated pairs of doubles;
* m=7,a=2: two v-partners and two repeated pairs of doubles;
* m=7,a=3: three v-partners, one repeated pair of doubles, and one unused double.

In every repeated pair at least one double is marked. Indeed w>=7 implies at most one private group has no outside private member, so some blocker p of the repeated pair has a private outsider u. If both doubles were unmarked, the two doubles and u would be mutually compatible (the doubles share two blockers and u conflicts with neither by section 6). They are also compatible with the remaining P after deleting the repeated pair's two blockers, producing a packing of six. This is impossible.

As Q needs at least two cross doubles conflicting with v, in each of the first two structures it must contain one double from each repeated pair; the other member of each is marked, and the two selected doubles are cross doubles. In the third structure Q must contain one repeated-pair double and the unused double, both cross doubles, and the other repeated-pair member is marked. In all three structures Q's other two members are v-partners. Thus M0 is either Q union {v}, or Q union {v,s} for the one possible remaining unmarked v-partner s. In the former, the edge from v to Q gives a clique cover of at most four, contradiction. In the latter the six-vertex graph has theta>=5, so it has neither a triangle nor two disjoint edges, and its edges form a star. Since v has at least two neighbors, every edge is incident with v. The v-partner s is compatible with v, hence isolated. But Q union {s} is an unmarked independent set of five, also impossible.

This excludes every case and proves gamma_X<=2rho_X-1 when the packing number is at most five, for independent targets in planar girth-eight graphs. Section 5 extends the result to matching-induced targets. No finite graph search or degree bound was used.

## 8. Original Euler budget and complete planar packing-six theorem

We develop two further structural constraints, valid at arbitrary packing number, using the original incidence embedding and augmentation by unmarked doubles. Their combination closes k=6 without enlarging the conflict-graph case analysis of section 7.

### Original, uncontracted Euler identity

Use the notation of sections 2 and 4. Set h=sum_{t in M}(b(t)-2), the total excess blocker rank above two. Let a be the number of ports, and E_P=sum_{ports c}(deg(c)-2)=b-a. The original reduced incidence graph has k+r+a+c vertices and a+b+e edges. It is connected with minimum degree at least two, so each face has boundary length at least eight: a facial walk with no cycle has an immediate reversal at a leaf of its edge-support tree, which would require a degree-one vertex of the original graph. Define L=sum_f(length(f)-8)>=0, summing over the ORIGINAL embedding's faces. Euler's exact identity reads

    3(a+b+e)=4(k+r+a+c-2)-L/2.

Substitute 2c=e-E, e=3r+R-b, a=b-E_P, and b-r=m+h. This yields

    m+h+R+2E+E_P+L/2=4k-8.                            (11)

As in section 7 choose one private port for each p, containing every outside private member if there is one, otherwise an arbitrary port. Set mu_p equal to the number of M targets at this chosen port, mu=sum_p mu_p. Split mu=mu_A+mu_Z over the active (nonempty outside private set) and empty groups. Each empty group has mu_p>=1 since all centers have degree >=2; hence mu_Z>=z. Write T_P for the sum of deg(c)-2 over the NONchosen ports; it is nonnegative. At the k chosen ports the outside private membership contributes r1 in total, so

    E_P=r1+mu-k+T_P.

Thus the stronger budget is exact:

    m+r1+h+R+2E+mu_A+mu_Z+T_P+L/2=5k-8.             (12)

In particular h+R+2E+mu+T_P+L/2<=2k-7 by (3). If l>0, the private-cluster matching estimate gives m+w>=3k, where w=s+2l<=r1, strengthening the right side to 2k-8. Also

    s+2z<=m-k                      (l>0).             (13)

These constraints do not require a degree cap.

### Augmentation by doubles: a structural count

Two private outsiders from different groups can conflict only at an external center. Each such outsider conflicts with at most ONE private outsider of any specified other group: two would form a clique of three whose covering center must be that group's private port (the common center of its two members is unique), contradicting that the outsider has a different sole blocker.

Call a double *active-unmarked* if it belongs to no chosen port of an active group. A double supported on two active groups p,q must, if active-unmarked, have exactly one outside private member in each group and those two members must conflict. Otherwise select compatible private outsiders u_p,u_q (possible if one group has at least two outsiders, by the preceding at-most-one rule). Both are compatible with the double by the local observation of section 6, and the three targets replace p,q in P, augmenting it. Also if a pair of blockers has any active endpoint, at most one double supported on that pair is active-unmarked: two such doubles are mutually compatible and compatible with any private outsider from the active endpoint, again permitting augmentation. If both endpoints are empty, there are at most two doubles per pair.

Let N_S be the number of conflicting pairs among the s outsiders of the single-outside-private groups. These conflicts all use external centers. The preceding constraints imply

    r2-mu_A <= z(k-z)+2 binom(z,2)+N_S
              = z(k-1)+N_S.                           (14)

Here r2-mu_A is a lower bound for the number of active-unmarked doubles; an active mark incidence on a nondouble or a repeated mark only makes that lower bound weaker.

For an external center c, let d_S(c) count its neighbors in the s specified outsiders, and write R_S for the sum of their target degree excesses over three. Since each pair has at most one common center, N_S=sum_c binom(d_S(c),2), while sum_c d_S(c)=2s+R_S. Also d(c)<=2+E. Using binom(j,2)=(j+j(j-2))/2, with j(j-2)<=0 when j<=2 and j(j-2)<=(2+E)(deg(c)-2) otherwise, we obtain

    N_S <= s+R_S/2+(2+E)E/2
        <= s+R_1/2+(2+E)E/2.                          (15)

If E=R_S=0, equality N_S=s means the conflict graph of those s outsiders is 2-regular and triangle-free: all their external incidences are to degree-two centers joining two of them, and a triangle would lift to a 6-cycle. In particular equality is impossible for 1<=s<=3.

One more square bound will be used. A square with two double corners corresponds to two doubles with the same exact pair. It consumes the unique possible square corner of each double. If the pair has an active endpoint, at least one of the doubles must be marked at an active port (as proved above), so these squares are at most mu_A. If both endpoints are empty there are at most binom(z,2) such squares. All other squares consume at least one high-rank corner, of which a rank-i target supplies at most i. Consequently

    f4 <= mu_A + binom(z,2) + sum_{i>=3} i r_i.         (16)

This holds for all maximum packings.

### Packing six: exclusions

Suppose an additive planar independent-target counterexample has k<=6. Choose one minimal as before; the packing-five theorem gives k=6. Choose a maximum P with a triple blocker by section 3, so h>=1. Equation (2) now gives 6<=m<=11, since 2m+1<=24. By (3), r1>=17-m>=6.

We continue using the private witnesses W of section 7 (capped at two outsiders per group). The unmarked set M0 always satisfies theta(M0)>=6. Two simple implications will suffice: if |M0|<=7, then it has an independent set of six (order six must be edgeless; at order seven neither a triangle nor disjoint edges is allowed, so the edges form a star or are absent). More generally if M0 induces a matching plus isolates, then alpha(M0)=theta(M0)>=6. In either situation let Q be an unmarked maximum packing of six. Every private witness must conflict with Q, only via external centers, giving

    w <= e_Q+E.                                       (17)

The same external-incidence proof as in (8) applies at this larger k.

First handle l=0. Then all private groups have at most one outsider, and r1>=6 forces r1=s=6, z=0, m=11. At m=11 the charge (2) allows only rank-two and rank-three M members, with 1<=r3<=2. The exact Euler identity with 2f4<=m+2r3 gives

    R+3E+D+(m+2r3-2f4)=24-2m-r3=2-r3.

The parenthesis is nonnegative and odd; hence r3=h=1, R=E=D=0. By (12), mu_A<=5-h=4. Equation (14) with (15) and r2=10 implies mu_A>=4. Equality holds throughout: exactly four distinct doubles are marked, and N_S=s=6. Every private outsider uses both external incidences on another private outsider, so NO private outsider conflicts with an unmarked M target (such a conflict must be external). But |M0|=7 and theta>=6 give Q of size six, to which any private outsider can be added. Contradiction.

Assume henceforth l>0. Equations (12)-(13) yield

    h+mu_A+z+R+2E <=4,       s+2z<=m-6.               (18)

Since m<=11, we have z<=2. Combine r2>=m-h, (14)-(15), and (18):

    m-4+z+R+2E <= r2-mu_A
                   <=5z+s+R_1/2+(2+E)E/2
                   <=m-6+3z+R_1/2+(2+E)E/2.

Equivalently,

    2-2z+R_M+R_1/2+E(2-E)/2 <=0.                    (19)

When z=0 or 1, h>=1 in (18) ensures E<=1. Thus z=0 is impossible. When z=1, (19) forces R=E=0 and equality at every preceding inequality. In particular h+mu_A+1=4, s=m-8<=3, r2=m-h (every high-rank member is a triple), N_S=s, and there are exactly five active-unmarked doubles incident with the unique empty group. Since E=R=0, the equality observation after (15) forces s=0. Hence m=8 and w=10. Choose the empty group's port to mark any one of its five active-unmarked doubles. This is permitted independently of the active port choices. The equalities in (14) and (19) show that the mu_A active marks are distinct doubles, so at least mu_A+1=4-h distinct M targets are now marked. Thus |M0|<=4+h<=7, yielding Q of size six. Every double has one external incidence and every triple has zero (R=0). So e_Q+E<=6<w=10, contrary to (17).

Only z=2 remains. Now (13) gives m=10 or 11; (18) forces E=0, 1<=h<=2, and mu_A+R<=2-h. By the exact contracted Euler identity,

    2f4=3(m+h)+R+D-24.                               (20)

In particular D is even, being a sum of even face-length differences.

If h=1, there is one triple and all others are doubles. Bound (16) gives f4<=mu_A+1+3<=5-R. For m=11, (20) gives f4>=6, impossible. For m=10, it gives f4>=5, so R=0, but its right side 9+D is odd, impossible.

If h=2, (18) gives mu_A=R=0. The high ranks are either one rank-four or two triples. In the first case (16) gives f4<=1+4=5, while (20) gives f4>=6. In the second case f4<=1+6=7, ruling out m=11 by (20), which would give f4>=8. Therefore m=10, exactly two triples and eight doubles. All inequalities in (18) and the original budget (12) are tight, so T_P=L=0, mu_Z=z=2, and the active chosen private ports contain NO M targets (mu_A=0). Every other port has degree two: this follows from T_P=0 for nonchosen ports and mu_Z=2 for the two chosen empty-group ports. Hence no two M targets can conflict through a port. All external centers have degree two, each double has exactly one external neighbor, and the triples have none. The conflict graph on M, and therefore on M0, is a matching plus isolates. This gives Q of size six, yet e_Q+E<=6<w (w>=18-m=8), contradicting (17).

All cases at k=6 are excluded. Along with sections 6–7, this proves the planar additive bound for independent or matching-induced targets and packing number at most SIX, without degree assumptions or finite graph search. The new general constraints (11)–(16) are potentially useful beyond this threshold.

## 9. Joint private/core witness bound and complete planar packing-seven theorem

We give a joint witness inequality, stronger than (17), and an odd-hole budget that turns the remaining low-k analysis into a short calculation.

### Joint witnesses for an arbitrary unmarked packing

Fix the chosen ports and capped outside private witness set W of section 7, and let Q be ANY independent subset of M0. Write q=|Q|, j=k-q, h_Q=sum_{t in Q}(b(t)-2), and R_Q=sum_{t in Q}(deg(t)-3). Set Y=W union (M0 minus Q), a disjoint union. The number of Y members conflicted with Q at external centers is at most e_Q+E_Q: each such center meets at most one Q member and has at most deg(c)-1 other targets. The number conflicted through nonchosen ports is at most T_{P,Q}, the excess of those nonchosen ports touching Q, since each includes its packing vertex and a Q member and hence has at most deg(c)-2 other targets. No chosen port touches Q, and W has no port other than its chosen private port. Here E_Q and T_{P,Q} sum excess only over centers touching Q.

Let Y0 be the Y members compatible with Q. Its packing number is at most j. If j=0 it is empty. For j>=1, delete at most E-E_Q+T_P-T_{P,Q} members of Y0 to ensure that every center has at most two neighbors in what remains: for any center with more than two remaining neighbors delete the surplus, charging to that center's excess, and iterate. No chosen port needs deletion (at most two W witnesses, no M0); a nonchosen port meets no W, and the number of excess neighbors is at most its original degree minus two; external centers are equally bounded. Centers touching Q have no Y0 neighbors and cost nothing. The remaining conflict graph is a planar triangle-free minor of G, obtained by suppressing the degree-two centers and discarding the other irrelevant vertices and edges. A triangle would lift to a 6-cycle, as each center meets at most two targets. Use the classical Steinberg–Tovey strict independence bound for nonempty triangle-free planar graphs (alpha>= (n+1)/3; see also [Agent41's strict-coloring note](strict-coloring-mixed-subdivision-agent41.md), section 1). The retained set therefore has size <=3j-1; the same bound holds for an empty retained set when j>=1.

It follows that

    w+|M0|-q <= e_Q+E+T_P + C(j),
    C(0)=0, C(j)=3j-1 for j>=1.

Since e_Q=q+R_Q-h_Q, |M0|>=m-mu, and R_Q<=R_M,

    m+w <= 2q+mu+R_M-h_Q+E+T_P+C(j).                (21)

Substitute the exact original budget (12) to obtain the especially useful form

    2m+w+r1+h+h_Q+R_1+E+L/2 <= 5k-8+2q+C(j).       (22)

If l>0, m+w>=3k and r1>=w, so (22) implies

    h+h_Q+R_1+E+L/2 <= k-8                  (j=0),
    h+h_Q+R_1+E+L/2 <= k+j-9                (j>=1).   (23)

If l=0, w=r1 and m+w>=3k-1, and the two right sides increase by two. This is a joint cover/packing obstruction for arbitrary k. In particular with l>0 and h>=1, a k<=8 residual cannot have an unmarked independent set of k-1 or more; at k=7 it cannot have one of size five or more.

For use when q=k, there is a stronger version of (15). Every one of the s single-private outsiders is conflicted with Q externally, so at least s of their 2s+R_S external incidences are at centers touching Q. For a center c touching Q, d_S(c)=u<=1+E and u-1<=deg(c)-2, giving binom(u,2)<= (1+E)(deg(c)-2)/2. At centers not touching Q, use the earlier estimate (15) on the at most s+R_S remaining incidences. Summing yields

    N_S <= (s+R_S)/2+(2+E)E/2                         (24)

when an unmarked maximum packing Q exists.

### Odd-hole budget

The conflict graph on M0 is diamond-free: two triangles sharing an edge must share its unique common covering center by girth eight, so their other vertices also conflict. Every induced cycle of length d>=4 in that graph lifts to a simple incidence cycle of length 2d with distinct centers, since a center used twice would create a chord. Such a cycle uses no chosen port. If it uses u nonchosen ports, each of these has at least two M0 neighbors in addition to its packing vertex, hence u<=T_P. At each cycle target t the two cycle incidences consist of port and external incidences, and its total number of external neighbors is 1+R_t-(b(t)-2), where R_t=deg(t)-3. Summing around the cycle gives

    d+sum_{cycle t}(b(t)-2) <= R_M+2u <= R_M+2T_P.     (25)

In particular if R_M+2T_P<=4, there is no odd hole (induced odd cycle of length at least five). There is also no odd antihole of length at least seven: the complement of any such cycle contains a diamond (take two consecutive cycle vertices and two nonconsecutive common neighbors in the complement). An antihole of length five is a hole. By the Strong Perfect Graph Theorem (Chudnovsky–Robertson–Seymour–Thomas, Annals of Mathematics 164 (2006), 51–229), the complement of J[M0] is perfect. Therefore its chromatic number equals its clique number, i.e.

    R_M+2T_P<=4  implies  alpha(M0)=theta(M0)>=k.      (26)

Only this small-budget consequence is needed; no claim that the full conflict graph is perfect is made.

### Packing seven: large private cluster

Suppose a minimum planar independent-target additive counterexample has k<=7; by section 8, k=7. Choose a maximum packing with a triple blocker, so h>=1. Equation (2) gives 7<=m<=14. First let l>0. Equations (12)–(13) give

    h+mu_A+z+R+2E+T_P <=6,   s+2z<=m-7.

Combine with (14)–(15) and r2>=m-h, retaining T_P, to get

    1-3z+T_P+R_M+R_1/2+E(2-E)/2<=0.                 (27)

When z=0, the budget gives E<=2, so (27) is impossible. When z=1, also E<=2; then T_P+R_M<=2 by (27), so (26) provides an unmarked maximum packing, impossible by (23). If z>=3, the original budget gives T_P+R<=2 because h>=1, again implying (26) and contradiction.

Only z=2 remains. To avoid (26) we require R_M+2T_P>=5, while h+mu_A+2+R+2E+T_P<=6. These force h=1, mu_A=E=0, and either T_P=2,R=R_M=1 or T_P=3,R=0. In particular the high-rank corner count is three (one triple). Now (16) gives f4<=0+1+3=4, whereas

    2f4=3(m+1)+R+D-30.

As m>=7+2z=11, this forces m=11 (m>=12 would give 2f4>=9). Then s+4<=m-7=4 gives s=0,l=5,w=10. Since D is even, the displayed identity also forces R even; thus T_P=3,R=0.

Choose the two empty-group ports to mark two DISTINCT M targets; this is possible because each empty packing vertex has at least three incident ports of degree >=2, and different ports at a packing vertex have disjoint outside-target sets. The active marks are unchanged. Consequently |M0|<=9, theta(M0)>=7. Such a graph has an independent set of at least six. Indeed order <=8 and theta>=7 allow at most one saving over singletons, giving an edgeless or star graph and alpha>=7. At order nine a triangle leaves six mutually nonconflicting vertices (any outside edge would give three savings). If triangle-free, a maximum matching has at most two edges, and its unmatched vertices are independent. If the matching has two edges, at least one endpoint of a matched edge has no neighbor among the unmatched vertices: otherwise that edge either has distinct unmatched neighbors at its endpoints, giving an augmenting path, or a common unmatched neighbor, giving a triangle. Add such an endpoint to the five unmatched vertices. Matching size <=1 is even easier. This proves alpha>=6. But (23) is impossible for j<=1 with h>=1 and k=7. (The stronger j<=2 exclusion also holds.) Thus the l>0 case is fully excluded.

### Packing seven: no large private cluster

If l=0, then r1=w=s<=7 and m+s>=20 by (3). Since m<=14, the only possibilities (m,s,z) are (13,7,0), (14,7,0), (14,6,1). Put B=27-m-s, so the exact original budget gives h+mu_A+z+R+2E+T_P<=B.

For z=0 combine (14)–(15) with r2>=m-h as before:

    T_P+R_M+R_1/2+E(2-E)/2 <= s-m+B.                (28)

If m=14,s=7, B=6 and the right side is -1. Here E=0 from the contracted charge (2), which has only one unit of slack or less because of the triple. Contradiction. If m=13,s=7, B=7 and the right side is 1. Equation (2) gives E<=1. Thus T_P+R_M<=1, and (26) gives an unmarked maximum packing Q. Now replace (15) by (24) in the derivation of (28); the new right side is s/2-m+B=3.5-13+7=-2.5. Contradiction since E<=1.

Finally m=14,s=6,z=1,B=7. The charge (2) allows only doubles and triples, with h=r3=1 or 2 and E=0. The exact corner identity is

    R+D+(m+2h-2f4)=30-2m-h=2-h.

The parenthesis is nonnegative and even, and D even. If h=1, it follows that R=1, D=0 and f4=8. Then (16) forces mu_A>=5, but h+mu_A+z+R<=7 would force mu_A<=4. If h=2, all three nonnegative terms on the left vanish and f4=9. Equation (16) gives mu_A>=3, so the original budget forces T_P<=1; R=0. Again (26) gives an unmarked maximum packing Q. With l=0, j=0, the adjusted bound (23) says h<=k-6=1, contradicting h=2.

All k=7 cases are excluded. This proves the additive planar independent/matching-induced target theorem up to packing number SEVEN, by analytic arguments (using strict planar triangle-free independence and the Strong Perfect Graph Theorem), with no finite graph search. The joint witness inequality (22)–(23) and odd-hole budget (25) also apply at larger k.

## 10. Strict rank-three planar independence, cyclic core, and complete packing-eight theorem

### A stronger minimum-residual order

In the strengthened matching inequality of section 1 take Z to be the target neighborhood of a center c (a nonempty clique), so gamma_Z=1. It gives

    deg_G(c) <= n-4k+3.                               (29)

In particular if n=4k-1, all center degrees are <=2. The conflict graph is then a triangle-free planar minor, and strict independence gives alpha>= (n+1)/3=4k/3>k, impossible.

We next show directly that every nonempty simple planar graph J with no two distinct triangles sharing an edge has

    alpha(J) >= (|V(J)|+1)/4.                         (30)

Such a graph has a vertex of degree <=4. Otherwise, in any connected component, facial triangles use disjoint edges (a component is not itself a triangle under minimum degree >=5), so f3<=|E(J)|/3. All other faces have length >=4. Euler yields |E(J)|<=12(|V(J)|-2)/5, contradicting minimum degree >=5. The same argument applies componentwise.

Fix a vertex v of degree <=4 and a plane embedding. The graph on its neighbors is a matching plus isolates, since any two edges sharing an endpoint there would create triangles sharing an edge incident with v. When degree <=2, any four-coloring of J-v leaves at least two colors available for v. At degree three, choose two nonadjacent neighbors, join them by an edge along the deleted star, and contract that new edge in the plane graph. A four-coloring of the quotient pulls back to J-v with those two neighbors the same color. At degree four, in cyclic order a,b,c,d, at least one of the two noncrossing pairings {(a,b),(c,d)} and {(b,c),(d,a)} consists of two nonedges: an existing edge in each pairing would share an endpoint, contrary to the matching property. Draw the two noncrossing joining edges in the deleted star's neighborhood and contract them. The resulting plane graph (suppress parallel edges) has a proper four-coloring by the Four Color Theorem. Pull it back to J-v; no original edge is contracted because the paired vertices were nonadjacent. Again v sees at most two colors. In all cases v may belong to BOTH of two available independent color classes, so the four resulting independent sets have total cardinality |V(J)|+1. This proves (30).

If n=4k, (29) gives maximum center degree three. Replace each degree-three star of the bipartite incidence graph by a triangle drawn within its star neighborhood, and suppress degree-two centers. This realizes the conflict graph as a simple planar graph. All its triangles come from common covering centers, and two distinct triangles cannot share an edge because the center is unique for each pair and has at most three targets. Inequality (30) contradicts alpha=k. We conclude that every reduced minimum planar independent-target residual has

    n>=4k+1,   m+r1>=3k+1.                            (31)

Consequently the right-side budget in (12), after removing m+r1, strengthens to 2k-9, even when l=0. When l>0 the joint bound (23) also strengthens by one, since m+w>=3k and m+r1>=3k+1.

### Clique-cover gap and the cyclic core

The following two facts give a quantitative alternative to the perfectness test (26). For ANY induced conflict graph F of independent targets in a planar girth-eight graph, write N=|V(F)|, theta=theta(F), alpha=alpha(F). Then

    theta-alpha <= floor((N-theta)/2).                (32)

To prove it, greedily remove vertex-disjoint triangles until the remaining graph H is triangle-free. If t triangles were removed, theta(F)<=t+theta(H), alpha(F)>=alpha(H), and N-theta(F)>=2t+|V(H)|-theta(H). H is a triangle-free planar minor of G: every center has at most two H-target neighbors. For such an H, theta(H)=|V(H)|-nu(H), where nu is matching number, and tau(H)<=3nu(H)/2 (tau=vertex cover number). For completeness, choose a Tutte–Berge barrier S with nu=|S|+sum_C floor(|C|/2) over the components of H-S. Cover S and take minimum vertex covers of the components. Strict planar triangle-free independence gives |C|-alpha(C)<=3 floor(|C|/2)/2: check orders 1,3,5,7 and use (|C|+1)/3 for all larger odd orders and all even orders. Summing proves the claimed tau bound (also proved in Agent41's strict-coloring note, section 2). Thus theta(H)-alpha(H)=tau(H)-nu(H)<=nu(H)/2. It follows that theta(F)-alpha(F)<=t+nu(H)/2<=(N-theta(F))/2, proving (32).

Now peel simplicial vertices of J[M0]: whenever a vertex v has a clique closed neighborhood, remove that entire closed neighborhood and repeat. Both alpha and theta decrease by exactly one. For alpha, an independent set uses at most one vertex in that clique, and any packing of the remainder can add v. For theta, one clique covers the removed neighborhood, and a clique in an optimal original cover containing v is entirely in the removed neighborhood. Consequently the gap theta-alpha is unchanged. Let F be the final induced core (possibly empty).

Every target in F meets at least two centers each having at least two F-target neighbors, else its neighborhood in F would be a clique. No chosen port meets F. Write h_F=sum_{t in F}(b(t)-2), and count incidences with nonchosen ports which meet at least two F-targets. A port of degree d has at most d-1 such neighbors, and when d-1>=2 this is at most 2(d-2). Therefore these incidences total at most 2T_P. Each t in F has at most 1+R_t-(b(t)-2) external incidences. Summing its at-least-two conflict-center incidences yields

    |V(F)|+h_F <= R_M+2T_P.                           (33)

If R_M+2T_P<=8, then |V(F)|<=8. Such a diamond-free induced conflict graph cannot have gap >=2. Indeed (32) would imply theta(F)<=|V(F)|-4<=4 and alpha(F)<=2. For alpha<=2, if F is triangle-free, strict independence gives order <=5 (unless empty), and (32) or the matching bound gives gap <=1. If F contains a triangle, take a maximal clique K of size >=3. Any vertex outside K has at most one neighbor in K, since two neighbors and a nonneighbor in K would form a diamond. If two outside vertices were nonadjacent, some vertex of K would be nonadjacent to both, making an independent triple. Thus the outside vertices form a clique, theta<=2, again no gap >=2. The cases alpha=0,1 are trivial. We obtain the general implication

    R_M+2T_P<=8  implies  alpha(M0)>=theta(M0)-1>=k-1. (34)

Unlike (26), this uses only clique-cover and triangle-free independence/matching bounds, not perfect graph theory.

### Packing eight

Suppose a minimum planar independent-target counterexample has k<=8. Section 9 forces k=8. Choose a maximum packing with a triple blocker, so h>=1, and (2) gives 8<=m<=17. From (31) m+r1>=25. If l=0, r1=s<=8, so necessarily m=17,s=8,z=0. Equation (2) gives E=0, and (12) gives h+mu_A+R+T_P<=7. Hence r2-mu_A>=m-h-mu_A>=10+R+T_P. But (14)–(15) give r2-mu_A<=s+R_1/2=8+R_1/2, impossible.

Thus l>0. Equations (12), (13), and (31) give

    h+mu_A+z+R+2E+T_P<=7,    s+2z<=m-8.

Using r2>=m-h and (14)–(15), as in (27), gives

    1-4z+T_P+R_M+R_1/2+E(2-E)/2<=0.                 (35)

For z=0 with E<=2 this is impossible. If z=0,E>=3, the budget and h>=1 force E=3,h=1,R=T_P=0, so (34) applies. For z=1 the budget gives E<=2, hence (35) forces T_P+R_M<=3 and R_M+2T_P<=6. For z>=2 the budget gives T_P+R<=4, so R_M+2T_P<=8. Thus in every possible case (34) supplies an unmarked independent Q of size at least seven. Applying (23) with k=8, l>0 and j=0 or 1 forces h<=0, contrary to h>=1.

This proves gamma_X<=2rho_X-1 for every planar girth-eight graph with independent or matching-induced targets and packing number at most EIGHT. The proof uses the Four Color Theorem, strict planar triangle-free independence, Tutte–Berge and elementary structural arguments; no finite graph search or degree cap. In particular (29)–(34) are general improvements to the minimum-residual constraints.

## 11. One-target deletion obstruction and complete planar packing-nine theorem

First strengthen (31) by another unit. If n=4k+1, the center rank bound (29) allows degrees at most four. If every center has degree <=3, strict planar rank-three independence (30) contradicts alpha=k. Otherwise consider the degree-four centers. Any two of them must have a common target: if their target neighborhoods were disjoint, their union Z would have |Z|=8 and gamma_Z<=2, so the strengthened matching inequality in section 1 would give n>=4k+8-6=4k+2. All the degree-four centers therefore have pairwise intersecting target neighborhoods. Applying the same girth-eight common-center clique fact with the two bipartition sides exchanged, these centers share a single target x (for just one center take any of its targets). Delete x from X. All surviving center neighborhoods have size <=3, and the remaining conflict graph is planar with no edge shared by distinct triangles, as in section 10. Its order is 4k, hence (30) gives alpha>(4k)/4=k, again impossible. This proves

    n>=4k+2,    m+r1>=3k+2.                           (36)

Thus the original Euler budget (12) now gives h+mu+R+2E+T_P+L/2<=2k-10 for all maximum packings. When l>0 the joint witness bound (22) gives the sharpened inequalities (since 2m+w+r1=(m+w)+(m+r1)>=6k+2)

    h+h_Q+R_1+E+L/2 <= k-10                 (j=0),
    h+h_Q+R_1+E+L/2 <= k+j-11               (j>=1).    (37)

The cyclic-core argument of section 10 also yields

    R_M+2T_P<=11 implies alpha(M0)>=theta(M0)-2>=k-2. (38)

Indeed the simplicial-peeled induced core F has at most eleven vertices by (33). If its gap g=theta-alpha>=3, (32) implies theta<=|V(F)|-2g<=5 and alpha<=2. As proved in section 10, a diamond-free induced conflict graph of independence number <=2 has gap <=1 (use strict triangle-free independence or the maximal-clique argument). Contradiction.

Now suppose there is a planar independent-target minimum additive counterexample of packing number k<=9; section 10 gives k=9. Choose a maximum packing with a triple blocker, h>=1. Equation (2) gives 9<=m<=20. By (36), m+r1>=29. If l=0 then r1=s<=9, forcing m=20,s=9,z=0. Here E=0 from (2) (the base double/triple charge is at least 41 out of 42), and the original budget gives h+mu_A+R+T_P<=8. Hence r2-mu_A>=m-h-mu_A>=12+R+T_P. Yet (14)–(15) give r2-mu_A<=s+R_1/2=9+R_1/2, impossible.

Let l>0. We have

    h+mu_A+z+R+2E+T_P<=8,    s+2z<=m-9.

Combining with r2>=m-h and (14)–(15) gives

    1-5z+T_P+R_M+R_1/2+E(2-E)/2<=0.                 (39)

If z=0,E<=2, this is impossible. If z=0,E>=3, the budget and h>=1 force E=3, T_P+R<=1, hence R_M+2T_P<=2. For z=1,E<=2, (39) gives T_P+R_M<=4, so R_M+2T_P<=8. For z=1,E>=3, the budget forces E=3, h=1, R=T_P=0. Finally z>=2 directly gives T_P+R<=5, so R_M+2T_P<=10. In every remaining case (38) therefore supplies an unmarked independent Q with q>=7, i.e. j<=2. Applying (37) at k=9 gives h<=0 (indeed a negative bound when j=0 or 1), contrary to the triple blocker.

This completes the additive theorem through packing number NINE for planar independent or matching-induced targets of girth at least eight. No finite graph search or degree cap is used. The order obstruction (36), joint witness refinement (37), and gap bound (38) remain valid for arbitrary k.

## 12. Scope and future use

The exact Euler face identity still requires planarity. The nonplanar argument uses only the ordinary edge bound for K5-minor-free graphs and the repeated-pair exchange, not a purported Euler formula for nonplanar graphs. For general nonindependent targets the packing stars can absorb targets; the matching-induced case has an exact subdivision remedy, but higher target-induced degree is not treated here. The planar packing-nine theorem is a complete restricted-case result, not a resolution of the original unrestricted constant. No original problem count increment is claimed. The triple-blocker exchange theorem and quantitative planar contraction appear distinct from earlier pair-cover and pure-S expansions in this dossier; independent review and external priority checks remain necessary.
