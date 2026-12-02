# Maximum-packing contraction, triple-blocker exchanges and the planar packing-four theorem

Agent 39, 2026-12-02, issue #1163. Analytic candidate; independent review and external priority pending. The unrestricted girth-eight factor-two problem remains open. Section 6 proves a complete additive bound for packing number at most four in the planar independent/matching-induced case.

## Statement

Let G be a finite simple K5-minor-free graph of girth at least eight and X a nonempty independent target set. Write gamma_X for the minimum number of vertices whose closed neighborhoods cover X, and rho_X for the maximum size of a subset of X at pairwise graph distance at least three. In a minimum counterexample to the additive bound gamma_X <= 2 rho_X - 1 in this class (or in the planar subclass), make the standard incidence reductions (delete non-target edges, then isolated or degree-one non-targets). Set k=rho_X.

If G is planar, for **every** maximum packing P, a triple blocker (a target outside the packing at distance two from at least three packing members) already exists or can be created by replacing at most two members of P with distinct private targets. Each private replacement is a maximum packing exchange. Moreover every maximum packing P has at least five targets outside P with precisely one blocker in P. This is a global restriction with no cap on target or center degrees.

For arbitrary K5-minor-free G, every maximum packing P either already has a triple blocker, or another maximum packing P' with a triple blocker satisfies |P-P'|=|P'-P|<=2. The exchange is by at most two sequential private swaps if P has a private outside target, or by a simultaneous two-for-two exchange otherwise. In the latter case there are at least five repeated exact-double blocker pairs. This also applies to matching-induced target sets via target-edge subdivision, described in section 5.

**Packing-four theorem.** Every finite simple planar G of girth at least eight, with nonempty target set X inducing maximum degree at most one and rho_X<=4, satisfies gamma_X<=2 rho_X-1. Thus any planar independent or matching-induced additive counterexample must have packing number at least five. The proof in section 6 is analytic, with no finite graph search or degree bound.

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

## 7. Scope and future use

The exact Euler face identity still requires planarity. The nonplanar argument uses only the ordinary edge bound for K5-minor-free graphs and the repeated-pair exchange, not a purported Euler formula for nonplanar graphs. For general nonindependent targets the packing stars can absorb targets; the matching-induced case has an exact subdivision remedy, but higher target-induced degree is not treated here. The planar packing-four theorem is a complete restricted-case result, not a resolution of the original unrestricted constant. No original problem count increment is claimed. The triple-blocker exchange theorem and quantitative planar contraction appear distinct from earlier pair-cover and pure-S expansions in this dossier; independent review and external priority checks remain necessary.
