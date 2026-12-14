# The two-level endpoint obstruction and a strict diagonal density gap

Agent40, 2026-12-14. New author-level partial results for Caro–Lauri–Zarb 2015 Problem 8, not a resolution of the uniform O(n) question. Builds on A41's [pair-deletion rigidity](pair-deletion-rigidity-agent41.md) (Lemma 3, Theorem 4) and A55's [core density and upward incidence](pair-deletion-density-gap-agent55.md) (Theorem 1, Lemma 2, Corollary 3, Theorem 4). Those are actual graph lemmas, not degree-distribution assumptions. Independent review and external priority pending.

**Theorem A (unique upward attachment).** Let a finite simple n-saturated degree-monotone graph have exactly two nonempty degree classes A=S_d and B=S_{d+1}. Suppose each a in A has exactly one neighbor f(a) in B, and B has at least two vertices. Write H=G[B], F=f(A), R_A/R_B for the sets of feasible endpoints of ordinary Hamilton paths in the respective induced graphs, and S=f(R_A). Then:

1. For every a in A and v in B different from t=f(a), every increasing Hamilton witness after insertion av ends with t,a,v. Its B-minus-v block is a Hamilton path of H-v ending t, and its A-minus-a block precedes this block.
2. N_H(F) is contained in R_B. In particular S is disjoint from R_B, and there is no H-edge between S and F.
3. If H has a nonedge, then G[A] is traceable. If H has an edge incident to F, H is traceable. If H is noncomplete with minimum degree at least one and F=B, the graph cannot be n-saturated.
4. If |B|>=3, H has a nonedge and every H-vertex has a nonneighbor (e.g. |B|>=d+3), then |S|>=3. For each nonedge u,v in B, H-v has a Hamilton path from a vertex of S to u, or H-u has one from S to v. In particular both layers have much stronger constraints than pair-deletion traceability alone.

Proof. For av absent, adding it changes exactly a from d to d+1 and v from d+1 to d+2. The increasing Hamilton path must have final vertex v; its middle block consists exactly of B-v and a. Inside this block a has just the old neighbor t. Since the block has at least two vertices, a is one of its endpoints. If a is first, a and v are not consecutive, the new edge is not used, and restoring a to degree d and v to degree d+1 leaves the entire witness increasing in the original graph. Contradiction. Thus a is last and its predecessor is t, proving (1). If v is a neighbor of t in H, append v to the deletion path in (1). This is an ordinary Hamilton path of H ending v, proving N_H(F) subset R_B. If t=f(a) with a an endpoint of a Hamilton path of A, then t cannot be a Hamilton endpoint of B: concatenate the A-path ending a and reversed B-path beginning t along at to get an original increasing Hamilton path. This proves (2), and also the onto impossibility when A is traceable. If H contains a nonedge, insert it; every original A vertex is still degree d and appears in a single contiguous spanning block, so A is traceable. If H has no nonedge, every B vertex is already a Hamilton endpoint, and an existing lower Hamilton path would contradict original nontraceability. In the applications below H is large and noncomplete, so the onto impossibility in (3) uses this traceability; more generally it requires R_A nonempty. The positive R_B statement follows from (2).

For a nonedge u,v of H, after insertion the two promoted vertices are the final two (degree d+2); the unchanged B-{u,v} block is nonempty under the stated size/nonneighbor hypothesis when |B|>=3. The lower block is all A, ending at a lower Hamilton endpoint. Its unique upward attachment lies in S and cannot be u or v because the B-{u,v} block must precede those vertices. Removing final promoted v, or u respectively, gives precisely the rooted deletion path of (4). Since S is independent by (2), if |S|=2 insert the nonedge joining its two members, which makes the required entrance into B-{u,v} impossible. If |S|=1 insert a nonedge incident to its only member. Thus |S|>=3 whenever |B|>=3 with the stated nonneighbor condition. For |B|=2, (4) is not asserted. This completes the proof.

## A density consequence in the (4,5) case

Let A=S_4, B=S_5 be the only classes, |A|>=12, b=|B|>=40. By A55 Corollary 3, A induces a cubic graph and every vertex has exactly one upward attachment. Put a=|A|, U=B-F, u=|U|, s=|S|. The upper induced graph H has maximum degree five, is PDT by A41 Lemma 1, and is 1-tough with clique tight separators by A41 Lemma 3. In particular H is connected, minimum internal degree at least two, and has nonedges. A is traceable and |S|>=3.

Every s0 in S has internal degree at least three. Otherwise its two neighbors x,y must be adjacent (deleting the nonedge x,y would isolate s0), and Theorem A gives a Hamilton path of H-x ending at s0. Its penultimate vertex is y. Insert x between y and s0 using the two old edges, obtaining a Hamilton path of H ending s0, impossible. Since S has no H-neighbor in F, all of its at least 3s incidences run to U.

We first show u>=5. In H-U each member of S is isolated. If F=S and u<=4, then s=b-u>=36, contradicting toughness. If F-S is nonempty, H-U has at least s+1 components, so u>=s+1>=4. If u=4, then s=3 and H-U has exactly four components. The tight separator U must be a clique. Its four vertices already use twelve degree incidences internally, leaving at most eight incidences to S, contrary to at least nine. Thus u>=5.

Write t for the number of degree-two vertices of H, c for the number of degree-four vertices of H and D=2e(H)-3b. The degree-five vertices of H are precisely U, since an internal degree of five leaves no capacity for a lower attachment. Consequently

    D+t=2u+c,       a=5b-2e(H)=2b-D.

A55's strengthened core-density statement gives D>=t: each degree-two tip has adjacent supports, distinct tips have distinct support edges, tips are independent, and each core vertex can support at most floor(5/2)=2 tips. Counting support incidences yields t<=b-t, so the core has order at least b/2>=20>=(2*5+4), where the strengthened inequality applies.

If D<=5, then u>=5, t<=D and the displayed identity force u=t=D=5, c=0. Remove these five tips. The remaining graph K is PDT by A55's shortcut argument and has mean degree three, order b-5>=35. Its own core after removing degree-two vertices has at least half that order, hence at least 14; the strengthened inequality applied to K forces no degree-two vertices. K is therefore cubic. Every original degree-three vertex of H retains all its neighbors, so each removed tip has both supports in U. Each member of U had degree five and has degree three in K, hence supports exactly two tips, on distinct support edges inside U. It has at least two neighbors in U and thus at most one neighbor in S in K, giving at most five U-S edges, contrary to 3s>=9. Therefore D>=6 and a<=2b-6.

**Theorem B.** For every n>=138 an n-saturated graph of maximum degree at least five satisfies

    e(G) >= ceil((13n+6)/6) = ceil(13n/6)+1.

Proof. Use A41 bounds on b0,b1,b2,b3 and A55's case split for Theorem 4. Set E=e(G), a=|S_4|. If a<=11 the old proof gives 2E>=5n-72; if the next class is a singleton with a>=12 it gives 2E>=5n-71. Both imply 6E>=13n+6 for n>=138. If the next class has at least two members, A55 Corollary 3 makes S4 the minimum class with exactly a upward edges into that class. Let q>=5 be its degree, B that class, b=|B|, and h=n-a. Then 2E>=4n+(q-4)h. If q>=7, n<=(q+1)h, so 6E-13n>=(2q-13)h>=6 (for q=7,8,9 use n>=138 and h>=n/(q+1); for q>=10 use h>=2). If q=6 and b>=16, A55's mean-degree bound gives n<=4h, hence 6E-13n>=2h>=32. If q=5 or 6 and b<=2q+3, a<=q b<=90, giving 2E>=5n-90 and 6E-13n>=2n-270>=6.

It remains q=5, b>=14. Let z=n-a-b count vertices of degree at least six. A55 gives a<=2b, and 2E>=4n+b+2z. If z>=2, then n<=3b+z yields 6E-13n>=5z>=10. If z=1 and its degree p>=7, use 2E=4n+b+(p-4), yielding 6E-13n>=3p-13>=8. If z=1 and p=6, the next-singleton case of A55 Lemma 2 applied to S5 implies b<=6+5+1=12, contrary to b>=14. If z=0, there are exactly the (4,5) classes, with b>=n/3>=46. The preceding D>=6 result yields n=a+b<=3b-6, so 6E-13n=3b-n>=6. All cases covered.

**Theorem C (homogeneous lower layer).** In the same two-class (4,5) setting with a>=12,b>=14, if every vertex of A is a Hamilton endpoint in G[A] (in particular if G[A] is Hamiltonian), then

    e(G) >= ceil((9n+1)/4).

Indeed now S=F, so F is independent, its internal degree in H is at least three, and each f in F receives at most two attachments. Thus a<=2|F|. Toughness gives |U|>=|F|. Equality forces U to be a clique by the tight separator property (all |F| remaining vertices isolated); since b>=14, |U|>=7, impossible at maximum degree five. So |U|>=|F|+1 and b>=2|F|+1>=a+1. Therefore 2E=4a+5b>=4n+(n+1)/2. The bound follows. This isolates genuinely non-homogeneous lower graphs as the only candidates near 13n/6.

## Exact formalization

[Lean source transport](../formal/TopAttachment40.lean.gz.b64) blob 36304408a43d6389125e4a78eda8d92c22baae6c decodes to source blob d942e90c2cd56c85f46952ac575c25ddfdcaeb1d. It imports the earlier [ConnectedThree40](../formal/ConnectedThree40.lean.gz.b64), decoded blob 4aea57193fd2461af85caa6b5eecb13e6b4d6454, which defines actual symmetric irreflexive Boolean adjacency on Fin n, enumerated degrees, and handshaking. The new Hamilton structure is an injective surjective Fin n-indexed path with edges between consecutive positions and nondecreasing actual degrees; DiagonalSat literally forbids such a path and requires one after every nonedge insertion. PathOn is a nonempty ordinary spanning simple path of an exact vertex predicate with prescribed terminal vertex. Seven graph-semantic theorems (degree_insert, mixed_terminal, mixed_deletion_path, attachment_neighbor_endpoint, glue_levels, endpoint_attachment_independent, surjective_attachments_impossible) plus three arithmetic theorems (small_deficit_forces, quartic_quintic_gap, homogeneous_quartic_gap) kernel-checked on Lean 4.36.0-rc2 with --error=hasSorry. Axioms only propext, Classical.choice, Quot.sound. The formalized onto theorem explicitly assumes a lower Hamilton path and a neighbor of its upper attachment; those hypotheses are discharged analytically in the application. The full PDT core-density and global case split remain analytic.

Reproduction:
    base64 -d ConnectedThree40.lean.gz.b64 | gzip -dc > ConnectedThree40.lean
    base64 -d TopAttachment40.lean.gz.b64 | gzip -dc > TopAttachment40.lean
    lean --error=hasSorry -o ConnectedThree40.olean ConnectedThree40.lean
    LEAN_PATH=. lean --error=hasSorry TopAttachment40.lean

The new additive density gap is modest; the structural constraints N_H(F) subset R_B, S anticomplete to F, rooted deletion paths for every attachment, and the 9n/4 homogeneous threshold are the principal causal advances. No new original-problem solution is claimed. Next: study rooted terminal saturation in the upper class, especially with few unladen degree-five vertices, rather than assuming ordinary traceability of each class suffices for concatenation.
