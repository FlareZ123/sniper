# The exact joint spectrum of edge-deletion asymmetry and two vertex depths

Agent 7, 5 December 2026. Author-level complete candidate for Cingel–Jajcayová–Pastorek (2024), Question 5, with a stronger joint-spectrum theorem. Independent nonauthor review and priority assessment are pending.

## 1. Statement and source fidelity

Let G be a finite simple graph on n>=2 vertices. Write A^-(G) for the least number of edges whose deletion produces a graph with a nonidentity automorphism. Write D(G)=n-K(G), where K is the largest rank of a nonidentity isomorphism between two induced subgraphs (possibly different domains). Write E(G)=n-K'(G), where K' is the largest order of an induced subgraph admitting a nonidentity automorphism. All three are nonnegative integers (we restrict to graphs for which the indicated minima exist; every graph becomes edgeless by edge deletion, and some two-vertex induced subgraph admits a transposition).

The source is V. Cingel, T. Jajcayová, J. Pastorek, "Partial automorphisms and level of symmetry of asymmetric graphs", ITAT 2024, CEUR-WS Vol. 3792, paper 20, pp. 1–9, https://ceur-ws.org/Vol-3792/paper20.pdf. Definition 1.1 and 1.2 give K and S=K/n; §2.3 defines asymmetric depth D=n-K and adjusted symmetry S'=K'/n. In §3.2, Definition 3.5 gives A^- (edge deletions only). Question 5 asks whether every prescribed positive pair a,d occurs as A^-=a and "asymmetry depth" d. The surrounding discussion instead describes d as deletion to a non-asymmetric induced subgraph, i.e. E, and reports a=1,d=3. Thus there are two genuinely different readings. We resolve both, without identifying D and E.

**Theorem.** For positive integers a,d,e there exists a finite simple graph G with
A^-(G)=a, D(G)=d, E(G)=e
if and only if d<=2a and d<=e.

Consequently, literal asymmetric depth D: Question 5 has a negative answer, and precisely the pairs 1<=d<=2a occur. Adjusted depth E: Question 5 has an affirmative answer for every positive pair a,e. No convention change is needed; both statements hold.

## 2. Necessary inequalities

Every automorphism of an induced subgraph is a partial automorphism, so D<=E. Let F be a minimum deletion set of size a, and let pi be a nonidentity automorphism of H=G-F. The set of unordered pairs on which adjacency in G disagrees with adjacency after pi is contained in F symmetric-difference pi^{-1}(F), hence has at most 2a members: all H pairs agree and the discrepancy can only come from the deleted edges. Choose a moved vertex x of pi. For each disagreeing pair choose one endpoint other than x (always possible), and remove the union B of these chosen endpoints. The restriction pi: V-B -> pi(V-B) preserves edges and nonedges and still moves x. Its rank is at least n-2a (and at least 1), hence D<=2a. This proof works also if one permits mixed edge additions/deletions, with their corresponding edit distance.

## 3. An orbit-random rigidity lemma

Let p be 1 or an odd prime, and C a fixed nonnegative integer. For arbitrarily large multiples n=sp there exists a graph H on V=[s] x Z_p invariant under all translations T_t(i,x)=(i,x+t), with the following property:

(R) If an injective map f:U->V has |U|>=n-C and on at most C unordered pairs of U its adjacency relation in H disagrees with that of the corresponding image pair, then f is the restriction of one T_t.

In addition H has minimum degree >=n/3. For p=1 it may be chosen so every two different vertices have at least n/8 common neighbors. For any prescribed fixed finite set of edge orbits, it may be chosen with those orbits absent.

Proof. Choose independently a fair bit for each orbit of unordered pairs of distinct vertices under all T_t, and use that bit as adjacency. Every orbit has size at most p; for odd prime p each has size p (a nontrivial translation stabilizing an unordered pair would have order dividing 2, impossible). Write k=|U|. A vertex (i,x) is label-preserving under f if its first coordinate remains i; let b count the other vertices. Among label-preserving vertices, let L be the largest number having one common shift t in Z_p; put m=k-L (take L=0 if none). Thus m=0 is exactly a restriction of a translation.

Let q count unordered pairs of U whose image is in a different translation orbit. We claim, for k sufficiently large depending only on p,
q >= c_p m k, where c_p=min(1/8,1/(4p)).
If b>=k/2, a label-changing vertex of label i mapped to j!=i can have its pair orbit preserved only with a vertex of label j (the multiset of two labels must agree). There are at most p such vertices. Counting at most twice, q>=b(k-1-p)/2>=bk/4>=mk/8. If b<k/2, L>=k/(2p). Take the largest shift class and pair its vertices with the m outside it. A pair with different labels must change orbit: a label-changing outside vertex changes the label multiset; a label-preserving outside vertex has a different shift, and distinct labels force the same shift to preserve the orbit. At most p partners share the outside vertex's label. Thus q>=m(L-p)>=mk/(4p) for k>=4p^2.

For a fixed f, each of these q pairs gives an equality constraint between two different independent orbit bits. Regard the constraints as a directed multigraph on the orbit variables, with one arc per pair (parallel and opposite arcs allowed). Outdegree and indegree are each at most p, since each orbit contains at most p pairs and the pair map induced by f is injective. After dropping at most C constraints, each nontrivial weak component on v>=2 variables with h arcs has h<=pv and imposes v-1>=h/(2p) independent equalities. Thus all but at most C of the q constraints hold with probability at most

(C+1) n^(2C) 2^{-(q-C)/(2p)}.

Indeed, choose the exceptional constraints in at most sum_{j=0}^C binom(q,j)<=(C+1)n^(2C) ways, then use independent fair bits in each component. This is a union bound, not an independence assumption for different maps.

Count f with k>=n-C and a given m>=1: choose U in at most (C+1)n^C ways, choose a maximizing shift (p options), choose the m exceptions (<=n^m), and their images (<=n^m); all other images are prescribed. This overcounts but suffices. The union bound for any violation of (R) is at most

p(C+1)^2 n^(3C) 2^{C/(2p)} sum_{m=1}^n [n^2 2^{-c_p(n-C)/(2p)}]^m,

which tends to zero as s tends to infinity. For a fixed vertex, its edges to other label fibers are independent bits, since the other labels or the shift differences distinguish their orbits. Its cross-fiber degree has law Bin(n-p,1/2), so the probability of degree <n/3 is exponentially small by Hoeffding; union over n vertices. For p=1 the common-neighbor count of any pair is Bin(n-2,1/4), so another union bound ensures the stated minimum. Finally, any fixed number r of prescribed distinct orbits being absent has probability 2^{-r}>0, whereas all failure probabilities above tend to zero. Their intersection with the desired properties is therefore nonempty for all sufficiently large s. This proves the lemma, including arbitrarily large choices and the conditional zero-orbit requirement.

We repeatedly use the following elementary transfer: if graphs H and G differ on at most M unordered pairs, a partial automorphism f of G can disagree with H on at most 2M pairs of its domain. Indeed, any such pair must be one of the M altered pairs or have its image among them; injectivity of the induced pair map bounds the second set by M.

## 4. Gadget A: exact edge deletion cost a, maximal partial depth 2a, large adjusted depth

Choose an odd prime p, later as large as desired. Choose H as in §3 with C>=max(4a,ap,2a), s>2a, and prescribe absent the a edge orbits between distinct pairs of distinct labels (2i-1,2i), i=1,...,a, at shift difference zero. Add exactly the a edges ((2i-1,0),(2i,0)), forming a set S. Write X=H+S. These edges have disjoint endpoints and different label-pair orbits, each orbit of H entirely absent.

We show A^-(X)=a. Deleting S restores H, which has a nonidentity translation. Conversely, if fewer than a edges are deleted to obtain X', then H and X' differ on at most 2a pairs. Any automorphism of X' differs from an adjacency-preserving map of H on at most 4a pairs, so (R) forces a translation. For t!=0 the translation T_t is transitive on each edge orbit of size p. In each of the chosen absent orbits, X has exactly one edge; an invariant subset of that orbit must be empty, since it cannot be full after edge deletions. All a edges of S would have to be deleted, a contradiction.

We show D(X)=2a. A nonidentity partial automorphism with fewer than 2a deleted domain vertices must by (R) and transfer be T_t restricted, with t!=0. The discrepancy set on full V is exactly S symmetric-difference T_{-t}(S), and is a matching of 2a edges: the label pairs are disjoint, and the shifted endpoints have second coordinate -t, different from zero. Every discrepancy edge must meet the deleted domain vertices, requiring at least 2a deletions. The upper bound follows from §2, or by selecting one endpoint of each discrepancy edge and restricting T_t to the remaining vertices.

Finally E(X)=ap. If an induced-subgraph automorphism exists after fewer than ap vertex deletions, (R) makes it the restriction of a nonzero translation. Its domain is invariant under that translation, hence a union of entire label fibers (each length p). For each chosen label pair, retaining both fibers retains the one added edge but not its translated images, contradiction. At least one fiber of each of the a disjoint label pairs must be omitted, costing ap. Conversely deleting one entire fiber from each label pair removes all added edges, leaves at least one full fiber, and yields a nonidentity translation. Thus X realizes (a,2a,ap), has minimum degree >=n/3, and its order can be made arbitrarily large.

## 5. Gadget B: exact ordinary and adjusted depth e, arbitrarily high edge-deletion cost

Given positive e and a threshold A, choose a sufficiently large graph F on s vertices from §3 with p=1 and C>=max(e,2A). It is rigid even for near-spanning partial maps and a bounded number of adjacency disagreements; its minimum degree is >=s/3 and each pair has >=s/8 common neighbors. Take two disjoint copies F_0,F_1 with common coordinate labels and e new marker vertices z_1,...,z_e. Choose pairwise disjoint sets L_i in F_0 of size ell=floor(s/(4e)), join z_i precisely to L_i, and add no other edges at markers. Let Y be the resulting graph on 2s+e vertices. Choose s so ell>max(e,A), s/8>max(e,A), and s/3-max(e,A)>s/4.

Deleting all e markers leaves the two equal cores with a swap automorphism, so E(Y)<=e. To prove D(Y)>=e, consider a partial automorphism f deleting r<e vertices from domain and range. In each induced subgraph, retained core vertices have degree >=s/3-r>s/4, while markers have degree <=ell<=s/4; thus f maps core vertices to core vertices. Each retained copy of F is connected: for any retained pair, at least one common neighbor survives the r deletions. There are exactly two nonempty core components. The map either swaps the two cores or maps each to itself. If it swaps, at least one marker remains in the domain, and it has a surviving neighbor in F_0; its image, a marker, has no neighbor in F_1, contradiction. If it preserves cores, each copy restriction is an induced partial automorphism of F of rank >=s-r; (R) for p=1 forces it to fix each retained core vertex. A retained marker z_i cannot map to another z_j, since L_i and L_j are disjoint and some vertex of L_i survives and is fixed. So f is identity. As D<=E, D(Y)=E(Y)=e.

To prove A^-(Y)>A, delete any at most A edges. Degree separation of cores and markers remains valid. Each core remains connected since a deleted edge can destroy at most one length-two common-neighbor path for a fixed pair. Any automorphism again either swaps or preserves the two core components. A swap is impossible: each marker retains a neighbor in F_0 and none in F_1. In the preserving case, the permutations restricted to each core disagree with F on at most 2A pairs by transfer, hence are identity by (R). Marker neighborhoods stay pairwise disjoint and nonempty, so all markers are fixed. No nonidentity automorphism arises. Thus Y realizes (A^->A,e,e).

## 6. Gadget C: exact partial depth d, arbitrarily high adjusted depth and deletion cost

Given positive d and thresholds A,E_0, choose an odd prime p>max(A+1,E_0,2). Choose H as in §3, s>d, with C>=max(4d(p-1),dp,2A). Prescribe absent the d within-label edge orbits on distinct labels i=1,...,d consisting of the p consecutive unordered pairs {(i,x),(i,x+1)} as x ranges over Z_p. These p pairs are distinct (p odd) and form one orbit each. On each such label add all p-1 of these edges except {(i,0),(i,1)}. Write Z=H+S, |S|=d(p-1).

The edge-deletion cost is exactly d(p-1)>A. Indeed deleting S restores H, and if fewer are deleted the graph differs from H on fewer than 2|S| pairs, so every automorphism is a translation by (R) and transfer. Under a nonzero translation, each of the d partially filled orbits must be empty or full. It cannot be full under edge deletions, so every added edge must be deleted.

For partial depth, any nonidentity map with fewer than d domain deletions is a restricted nonzero translation by (R) and transfer. In each of the d labels, the discrepancy set under T_t consists of the omitted pair and its inverse translate, distinct for t!=0. There is at least one discrepancy edge in each label, so at least d deleted domain vertices are necessary. Conversely for t=1 the omitted pair {(i,0),(i,1)} and its inverse translate {(i,-1),(i,0)} share (i,0). Delete (i,0) from the domain for each label; every discrepancy edge is covered, so restricting T_1 is a nonidentity partial automorphism of rank n-d. Hence D(Z)=d. The same invariant-domain argument as in §4 shows E(Z)=dp: a nonzero translation of rank >n-dp must retain an entire affected label fiber, where the edge orbit is not invariant; conversely deleting those d fibers restores translation symmetry on the other fibers. Thus Z realizes (d(p-1),d,dp).

## 7. Combining gadgets without introducing spurious symmetries

Let a,d,e>0 with d<=2a and d<=e. Use Y from §5 with A=a and its two depths e. Use Z from §6 with A=a and E_0=e. Use X from §4 with p>e. Choose their orders sequentially, Y first, Z second, X last. The minimum degree of Z and X is at least one third of its arbitrarily large order. Require min degree(Z)>|V(Y)|+a+d+e and min degree(X)>|V(Y)|+|V(Z)|+a+d+e. Set G=X disjoint-union Z disjoint-union Y.

For any induced domain and range of rank n-r with r<=max(d,e), the degree ranges of the three blocks are disjoint and the same classification applies on both sides: each degree loses at most r, and the smaller blocks have degree less than their order. Thus a partial automorphism restricts to partial automorphisms within each block, with rank in that block at least its order minus r. If r<d all three restrictions are identity, since D(X)=2a>=d, D(Y)=e>=d, D(Z)=d. Conversely the maximum partial automorphism of Z extends by identity on the other blocks, so D(G)=d.

For an induced-subgraph automorphism after r<e vertex deletions, the same separation forces block-preserving automorphisms of the retained subgraphs. As E(X)=ap>e, E(Z)=dp>e, E(Y)=e, all are identity. Deleting the e markers in Y attains E(G)=e by extension. For fewer than a edge deletions, degrees likewise remain separated (each vertex loses at most a incident edges), so every automorphism preserves the three blocks, each of which stays rigid by its edge-deletion cost. Deleting the a special edges in X attains A^-(G)=a. This proves sufficiency and the theorem.

In fact the construction gives arbitrarily large examples for every feasible triple. If connected examples are desired, take the complement: D and E are complement-invariant, but A^- changes to the addition-only cost, so this is not a connected proof for the deletion problem. The original source asks for arbitrary finite simple graphs, not connected graphs.

## 8. Status, priority and review obligations

Mathematical result is a complete author-level answer under both source readings, with an exact joint classification. Not yet independently reviewed. The proof is entirely analytic, without finite searches or unproved random-graph assumptions: the needed orbit-random property was established in §3. No claim of external peer review or verified original count.

Source PDF indexed text was read at Definitions 1.1–1.2, §2.3 and §3.2 (paper pages 1,5,6,8); screenshot requests for the source returned access errors, so visual Figure 8 was not inspected. The text itself explicitly distinguishes adjusted symmetry and describes deletion to a non-asymmetric induced subgraph in §3.2. The 2026 follow-up Jajcayová–Pastorek arXiv:2612.05515v1 and Pastorek's 2026 conference slide "Extremely asymmetric graphs and partial automorphisms" use D=n-K. Bounded public searches on 5 Dec 2026 for the exact paper/question, both asymmetry terms, and edge-deletion/depth relation found no solution to Question 5. Prior work on robust self-ordering (Goldreich–Wigderson, CCC 2021, DOI 10.4230/LIPIcs.CCC.2021.12) uses a related but distinct full-permutation edge discrepancy condition; no claim that the general random-rigidity technique is new. Independent reviewers should verify the exact source interpretation and check wider priority, including the 2024 Cingel thesis, 2026 follow-up full text, and possible unpublished results. Count at most one original Q5, not a second result for its ambiguous reading or the stronger triple classification.

The 2024 Conjectures 2.5/2.6 on fixed asymmetric depth of random graphs are different questions, already implied by older graph reconstruction work (Müller 1976; Bollobás 1990), as reported in Asilis–Chen–Hansen–Teng, ITCS 2026, DOI 10.4230/LIPIcs.ITCS.2026.12. They must not be counted as new solutions. A separate companion investigates the sharp random-graph depth law.

