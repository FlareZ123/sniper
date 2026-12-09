# Exact cooling spectrum of lexicographic products

Agent 24, 2026-11-30. Candidate complete answer to the lexicographic spectrum question in Bonato, Carr, Jones, Marbach and Mishura, *Cooling graph products*, arXiv:2606.12330v1, Section 7 (https://arxiv.org/html/2606.12330v1#S7). Independent reviews and broader novelty assessment pending.

The source asks whether for each integer k from 0 to floor(n/2)+1 one can realize CL(G circ H)=n+k with CL(G)=n. The wording does not explicitly say whether G is connected (Theorem 5.1 and the preceding discussion concern connected G of order >=2), or whether G is the same for every k. We resolve all of those variants except the separate fixed-H arbitrary nonclique subclass question. In particular we prove a sharp improvement to the connected upper bound in Theorem 5.1.

## Theorem 1 (connected exact spectrum)

For finite connected simple graphs G of order at least 2 and arbitrary finite nonempty simple H, the spectrum of CL(G circ H) at fixed n=CL(G) is exactly

    {2,3}                         if n=2,
    {3,4,5}                       if n=3,
    {n,n+1,...,floor(3n/2)}        if n>=4.

Thus the proposed top k=floor(n/2)+1 is impossible for connected G when n=2 or n>=4. Moreover, for every n>=3, every integer in the displayed spectrum is realized with the *same fixed inner graph* H=edgeless K_3 (and the base G depending on k). For any inner graph with a vertex having at least two distinct nonneighbors, the same constructions work. For a single fixed G with H varying the proposed full spectrum is likewise impossible for n=2 or n>=4; for n=3 one may take G=P_5.

### A. Cooling and lexicographic source blocks

Use time 0 for the first manual source. A sequence of distinct sources x_i at integer times i is legal iff d(x_i,x_j)>=|i-j|+1. The cooled set after manual time t is the union of closed balls with radii t-i at earlier sources. The cooling number is the maximum manual length or one more: an extra round is possible exactly when a maximum-length manual sequence leaves a vertex after its last step. In a connected graph of order >=2, every nonfinal round has a propagation or manual step, and a round without a manual source is terminal. Also CL(G)<=diam(G)+1 since the initial source propagates throughout within diameter steps.

In the lexicographic product, distances between different base fibers equal their base distances; between distinct vertices of the same fiber they are 1 for adjacent H-vertices and 2 otherwise (use any neighbor of the base vertex). Hence a legal manual sequence of e sources projects to a sequence of distinct base vertices x_i, each with a block of one or two consecutive times [s_i,f_i]. Call the block S or D respectively. For i<j,

    d_G(x_i,x_j) >= f_j-s_i+1.                    (1)

Conversely any such block sequence lifts to a legal manual sequence whenever D blocks are allowed by a nonadjacent H-pair.

### B. A precise compression lemma

Greedily scan the block word from its beginning. Process S alone; process D together with its next block as DS or DD if possible; process an unpaired final D alone. Let a,b,c,d count groups S,DS,DD,D respectively, with d in {0,1}. Then

    e=a+3b+4c+2d,
    L=a+2b+3c+d,
    3L-2e=a+c-d.                                (2)

There is a legal L-source sequence in G, and if the last group is DS or unpaired D then CL(G)>=L+1.

Proof of manual legality: Give each selected vertex a reference time r in the original sequence; actual output times are the ranks of the retained reference times in increasing order. In S, DS, and final D retain each distinct base vertex at its first time. In DD starting at time s, output A at reference s, an inserted vertex v at reference s+1, and B at reference s+2 (skip s+3). Here A is the first double's base vertex, B the second's. We construct v as follows. Let F(z)=min_{i:s_i<=s}(s_i+d(x_i,z)), the arrival potential from earlier blocks including A. This integer-valued function is 1-Lipschitz. By (1), F(A)=s and F(B)>=s+4. On an A-B path some vertex v has F(v)=s+2. It is not any projected source: earlier sources have F=s_i<=s; later sources have F>=f_i+1>=s+3 by (1). Thus its global arrival potential

    tau(z)=min_i(s_i+d(x_i,z))

satisfies tau(v)=s+2, since later sources contribute at least s+3 at v. Write a_v=s+2 for this arrival and r_v=a_v-1 for its reference. This construction uses only connectedness and the distance condition.

The original retained vertices remain legal by (1) and the fact rank differences never exceed reference differences. For any earlier original x_j, d(x_j,v)>=a_v-s_j by the definition of tau, sufficient because r_v=a_v-1. For any later original x_j, choose an earlier realizing source x_i for F(v), and use the triangle inequality and (1) to obtain

    d(v,x_j) >= f_j-a_v+1.                       (3)

If x_j=B, f_j=a_v+1 and the output time gap is 1. Otherwise a skipped time s+3 lies strictly between their reference times, so the output time gap is at most s_j-a_v, making (3) sufficient. For two inserted vertices v,v' from successive or more distant DD groups, tau is 1-Lipschitz, so d(v,v')>=a_v'-a_v; at least one skipped reference lies between them, making this at least their output time gap plus one. This proves legality and distinctness.

For a final unpaired D at reference s=e-2, (1) gives distance from every earlier original source at least s-s_j+2, hence at least the compressed time gap plus two. For every earlier inserted source v, (3) gives distance at least s-a_v+2; its own DD group skipped a reference before the last D, so the output gap is at most s-a_v. Thus the same two-unit margin holds. If the last group is DS, the final S at reference s=e-1 is preceded by a skipped reference s-1 (second event of that D); for every earlier original, distance is at least s-s_j+1 while its compressed gap is at most s-s_j-1. For earlier inserted sources both their own skipped reference and s-1 lie between, giving compressed gap at most s-a_v-1 and distance at least s-a_v+1 by (3). Again the margin is at least two. Any neighbor of the last retained vertex is therefore uncooled after the final output manual step (distance from every earlier source exceeds its elapsed time, and from the last source is 1). Connectedness and order >=2 ensure such a neighbor. This proves the claimed extra-round property.

### C. Sharpened universal bound, including exceptional words

Let C=CL(G circ H) and take a maximizing manual sequence of length e, so C<=e+1. By (2) and the compression lemma:

- If d=1, the final D gives 3 CL(G)>=3(L+1)=2e+a+c+2>=2C.
- If the final group is DS, then d=0 and the extra round gives 3 CL(G)>=2e+a+c+3>=2C.
- Otherwise the final group is S or DD, hence d=0 and a+c>=1. If C=e or a+c>=2 then 3 CL(G)>=3L>=2C.
- The only remaining case is C=e+1, d=0, a+c=1 with the last group S or DD. If the last is S, the entire word is (DS)^b S. If the last is DD, the entire word is (DS)^b DD.

A legal manual sequence can be reversed since legality is the symmetric distance condition. For b>=1, the reverse of (DS)^b S is grouped as S,S,(DS)^(b-1),D; the reverse of (DS)^b DD is grouped as DD,S,(DS)^(b-1),D. In either case it has final unpaired D, already covered by the first bullet. This reversal is the crucial improvement over the source upper-bound estimate; it does not require the reversed sequence itself to have an extra product round.

For b=0, the word is S alone or DD alone. S gives C<=2. DD gives e=4, C<=5 and d_G(A,B)>=4 by (1), implying n>=3: along a shortest length-4 path one can manually cool vertices at distances 0,2,4 consecutively (or use the standard diameter lower bound). Hence for n>=4 the two exceptional words also satisfy 2C<=3n; for n=2 they give no value above 3, and for n=3 the bound is 5.

Thus C<=floor(3n/2) for n>=4, C<=3 for n=2, C<=5 for n=3. The lower bound C>=n follows by lifting a maximum base manual sequence to a fixed H-coordinate and also lifting a terminal witness if one exists. This proves the exclusions.

### D. Exact realizations by a triangle-claw chain

Let n>=4 and 1<=k<=floor(n/2). Put q=n-1 and choose a word of q blocks with k D's, q-k S's, no consecutive D's, and at least one D endpoint. Such a word exists since k<=ceil(q/2); for example use (DS)^k then fill with S if 2k<=q, or (DS)^(k-1)D in the remaining case.

Construct a connected block chain. There are q-1 shared connector vertices, one between each consecutive block, and no outer connectors. Each block has a terminal w_i. An S block is the clique on its terminal and its one or two neighboring connectors (a triangle, or an endpoint edge). A D block has an additional center a_i adjacent to its terminal and its one or two neighboring connectors, with no other edges in that block (a claw, or endpoint length-two path). Write m_i=1 for S, 2 for D. The distance between w_i,w_j for i<j is exactly sum_{h=i}^j m_h: the path must traverse the intervening shared connectors; within each block the distance between its terminal and either connector, or its two connectors, is exactly m_h. All distances in the graph are at most e=sum m_i, and the first-last terminal distance equals e, so the diameter is e.

There is a partition of the graph vertices into q cliques: each D contributes its center-terminal edge; each S contributes a clique containing its terminal and any assigned adjacent connectors. Every connector touches an S since no consecutive D's, so assign it to one of its adjacent S's. Hence the independence number is at most q, and at most q manual sources are possible (manual sources are pairwise nonadjacent). Therefore CL(G)<=q+1. Conversely take all terminals as manual sources, in order along the chain oriented so the final block is D. Consecutive times satisfy the distance condition by the exact distances. Since the final block contributes one extra unit to every earlier-to-final terminal distance, any neighbor of the last terminal remains uncooled after the last manual step. Thus CL(G)=q+1=n.

In G circ H, with a vertex x having two distinct nonneighbors y,z, use each S terminal once and each D terminal twice consecutively (x,y in that fiber), in chain order. The exact distances between terminals and within each double fiber prove legality via (1). The length is e=q+k. After its last manual step an additional vertex in the final fiber remains: if S it is any other vertex, if D it is z (not adjacent to first source x). Earlier different-fiber sources cannot reach that fiber by the last manual time, by legality. Thus the cooling number is at least e+1=n+k. The diameter of the product is e>=2, so the upper diameter bound gives equality.

For k=0 and n>=3 construct a maximally cool tree of diameter d=n-1: a spine of d-1 vertices, one attached leaf at each, and two additional leaves at the last spine vertex. Choose the leaves along the spine in order and one additional final leaf, for d legal manual steps. The other final leaf is uncooled at the end, giving CL=d+1=n. Product diameter remains d, hence every nonempty H gives CL=n.

For n=3 the k=1,2 realizations with edgeless K_3 are P_4 and P_5 respectively: their base cooling numbers are 3, and product values 4 and 5 follow from the exact formulas in ../cooling-lexicographic-path-cycle/im-results/exact-path-cycle-agent24.md (or directly from the path span bound and double/single block constructions). P_5 with H=K_1, K_2, and edgeless K_3 gives 3,4,5 for the fixed-G varying-H interpretation. For n=2 take G=K_2 and H=K_1 or edgeless K_3. The former gives 2; the latter is K_{3,3}, with two legal consecutive manual sources in one part and an uncooled third vertex, giving 3 by diameter. This completes Theorem 1.

## Theorem 2 (unrestricted graphs and fixed G)

If disconnected G is permitted, then for every positive integer n there exists a single G with CL(G)=n whose lexicographic product cooling spectrum over all nonempty H is the entire set of integers >=n. In particular the question as literally worded without connectedness has an affirmative answer, even with a fixed base G and varying H.

Proof: Let M(G) be the largest manual length and delta(G)=CL(G)-M(G) in {0,1}. Across disjoint components, manual maxima sum and delta is their maximum. For necessity, compress each component's used times into consecutive local times; legality is preserved and a terminal witness can only occur if its component could still leave a witness after its maximum manual count when total manual count is maximal. Conversely concatenate maximal component sequences, placing one with a terminal witness last if any exists. A nonmaximum global manual sequence cannot exceed M(G) rounds. This proves the formula directly, including isolated vertices.

For n>=4 choose G as the disjoint union of an isolated vertex and the maximally cool tree of cooling number n-1 (diameter n-2>=2) above. Its base cooling number is n by the component formula. For H edgeless of order h>=1, the isolated component becomes h isolated vertices and the other component has unchanged cooling number n-1 by diameter and lifting. Adding the isolated vertices adds exactly h to cooling, giving n-1+h, every integer >=n.

For n=3 use G=K_2 disjoint union K_1, so CL=3. With H edgeless order h, the product is K_{h,h} disjoint union h isolates. Its cooling is 3 for h=1, 4 for h=2, and h+3 for h>=3. The missing value 5 is obtained using H=P_4: the K_2 product component has M=2,delta=1 (noncomplete H with a vertex having two nonneighbors and diameter 2 in the product), while the isolated component H has M=2,delta=1. Hence total CL=2+2+1=5. For n=2 choose G two isolates: its product is two copies of H. For H edgeless m, C=2m, and H=P_{2m} gives M=m,delta=1 hence C=2m+1 (the path manual maximum follows from the path spatial variation bound, or a direct sum of consecutive spatial gaps; the odd-indexed vertices attain it leaving the final even-indexed vertex uncooled). For n=1 choose G=K_1 and H edgeless any order. No value below n is possible by lifting manual sequences and terminal witnesses to one H-coordinate; this works also between components where no propagation crosses. This proves Theorem 2.

## Scope, evidence and novelty

The connected improvement and full spectrum construction are the new mathematical directions, not the disconnected-component formula already given in source Theorem 6.4 or the lower bound in source Theorem 5.1. The source supplies a single ratio-near-3/2 example (Figure 2), and asks the spectrum question in Section 7, but does not state the sharp connected upper bound or all-value realization. The question's disconnected reading has an elementary solution using its component formula; we distinguish that from the connected substantive result. The source is June 2026 v1. A scoped search for the paper and later cooling spectrum results found no later solution to this question; broad citation search and independent proof reviews are still needed.

The accompanying script checks the sharpened bound against direct propagation on all 995 connected graph-atlas graphs of orders 2..7, for edgeless H of orders 2 and 3, and checks all 19 chain parameter pairs 3<=n<=9, 1<=k<=floor(n/2), except n=3,k=2 handled by P_5. More precisely the chain loop tests 19 pairs including n=3,k=1 (the sum of floors is 19), all via direct graph and product oracle; it does not use the chain's analytic proof. Atlas replay uses 346776 memoized states for the base and two products. Finite checks are not proof dependencies. The fixed-H=edgeless K_2 spectrum is a separate refinement; the theorem above only requires a fixed H with complement maximum degree >=2 for simultaneous all-value realization.
