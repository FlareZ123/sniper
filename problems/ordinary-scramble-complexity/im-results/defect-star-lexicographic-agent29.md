# Lexicographic cut scores remove all defect-cover slack

Agent 29, 2026-12-02, Issue #154. Candidate theorem; independent mathematical review and external priority pending. Strengthens [the sharp unperturbed corner bound](defect-cover-slack-agent29.md), which remains sharp for its original hypotheses. Does not assert unrestricted FPT.

## Theorem

For a finite connected loopless multigraph G with integral positive occurrence capacities, let P(h,r), h>=r>=1, mean existence of a scramble with hitting number at least h and egg-cut number at least r. An r-half-cover decomposition is a partition of edge occurrences into H,R such that every shore S with c_H(S)<r has crossing-edge vertex cover at most floor(c_H(S)/2). Let b_r(G) be the minimum vertex-cover number of R over such decompositions, and b_infty the analogous all-cut minimum.

**P(h,r) is uniformly exact FPT in h+r+b_r(G), without any slack condition and without a supplied decomposition.** Consequently ordinary k-SCRAMBLE is exact FPT in k+b_k(G); exact scramble number is computable in time f(sn(G)+b_infty(G))*poly(input size). The graph-size exponent is absolute. In particular arbitrary b-apex extensions of the half-cover class are exact FPT jointly in b and k. The earlier floor(b/3) additive loss is not necessary.

The theorem is algorithmic at the level of uniform MSO model checking, not an implemented solver.

## 1. Balanced local cut scores

Fix a decomposition and a residual vertex cover Z={z_1,...,z_b}. Assign every residual occurrence to one of its endpoints in Z, arbitrarily if both belong to Z, producing stars R_i centered at z_i (empty stars allowed). Define the lexicographically ordered vector

    f(S)=(c_G(S),c_{R_1}(S),...,c_{R_b}(S)).

The cheap shores are those with first coordinate <r. On them there are at most N=binom(r+b,b+1) distinct scores: if c_G(S)=a then the residual coordinates are nonnegative integers of sum <=a, giving binom(a+b,b) choices. Every coordinate is a nonnegative integral symmetric submodular cut function. Thus f(V-S)=f(S) and f(S intersect T)+f(S union T)<=lex f(S)+f(T). Lex order is translation invariant.

Let S,T be cheap shores of **equal full score**, with common primary capacity a. Put I=S intersect T, X=S-T, Y=T-S, O=V-(S union T), and P_1=(I,X,Y union O), P_2=(I,Y,X union O). For an occurrence subgraph K, write tau_K(P) for the least size of a vertex set meeting each edge of K crossing the partition P.

Every intercell edge of either partition crosses at least one of the cuts S,T. A union of two minimum H cut covers therefore covers either partition. Since c_H(S),c_H(T)<=a<r,

    tau_H(P_1)+tau_H(P_2)<=c_H(S)+c_H(T).

For each residual star put d_i=c_{R_i}(S)=c_{R_i}(T). If d_i=0 the star has no intercell edge in either partition. Otherwise its center covers all its intercell edges in each partition and contributes at most 2<=2d_i in total. Taking unions of these covers with the H covers gives

    tau_G(P_1)+tau_G(P_2)
      <=c_H(S)+c_H(T)+2 sum_i d_i
      =2a.                                                   (1)

Hence min(tau_G(P_1),tau_G(P_2))<=a. This does not require c_G(I)<=a or S,T agreeing on any marks. The old sharp corner family is consistent with (1): its two shores have different individual residual-star capacities, even though their total capacities and traces on Z agree.

## 2. Min-score lattices and bounded trace

Fix a scramble witnessing P(h,r). Every cheap cut has a unique allowed shore containing an entire egg. Indeed if all eggs cross the cut, one endpoint per crossing occurrence hits all eggs, contradicting h>=r; if both shores contain whole eggs the egg-cut bound fails. Every egg intersects every allowed shore, and allowed shores are upward closed among cheap shores.

If equal-score S,T are allowed but I is cheap and forbidden, each cell of P_1 and P_2 is either forbidden or contained in a forbidden shore: I is forbidden, X is contained in V-T, Y in V-S, and Y union O=V-S, X union O=V-T. Every connected egg must cross each partition. A cover of its crossing edges thus hits all eggs, forcing both tau_G(P_j)>=h, contradicting (1), since a<r<=h. Complementation gives the dual obstruction.

Consider the cheap shores with a fixed trace on any set of marked vertices. If both orientations occur, let alpha and beta be their respective minimum lexicographic scores. The allowed shores of minimum score alpha form a lattice under union and intersection. In fact for S,T at alpha, I and U=S union T have the fixed trace. If f(U)>alpha then submodularity gives f(I)<alpha, so I is cheap (its primary coordinate is <=a) and forbidden by minimality, impossible. Otherwise U is cheap and allowed by upward closure, so f(U)=alpha. Submodularity now gives f(I)<=alpha, and I is cheap and allowed by the same corner argument. Minimality gives equality. Complements show that the forbidden shores of minimum beta also form a lattice.

Let A be the intersection of all minimum allowed shores and B the union of all minimum forbidden shores. Both lie in their respective lattices and A is not contained in B, by upward closure. Choose v in A-B. Branch the trace class on membership of v. In the child excluding v the minimum allowed score strictly increases if the child is mixed; in the child including v the minimum forbidden score strictly increases. The other minimum cannot decrease. Since each takes at most N values, along a mixed branch there are at most 2N-1 tests. The union of marked vertices from all branches has size at most M=2^(2N-1)-1, and its trace determines the orientation of every cheap shore. No residual cover vertices need be included in this set.

## 3. Uniform FPT, without access to the decomposition

Use the standard tw(G)<=sn(G) gate. If tw>=h return YES. Otherwise construct a width <=h-1 decomposition and use the edge-occurrence incidence graph, of width <=max(h-1,2). Binary multiplicities can first be capped at r: this preserves all cheap cuts and all connected vertex sets. If a valid decomposition exists before capping, retain up to r occurrences per adjacency good-first. A capped good cut of capacity <r has lost no good crossing occurrences; the residual cover is still valid. Thus the capped instance has b_r no larger than the original.

For each b in increasing order, express in MSO that there exist R and <=b vertices covering its edges such that for every shore whose good crossing capacity is d<r, there exists a set of <=floor(d/2) vertices covering its good crossing edges. A fixed integer capacity is expressed by d distinct occurrence nodes and a universal statement excluding any others. This is a bounded-width uniform MSO query of size computable from h,r,b. The search stops by the original b_r. There is no need to extract the decomposition or stars; their existence proves the trace bound.

With M as above, existentially choose <=M marked original vertices and disjoin over all Boolean trace truth tables. Require exactly one allowed shore per cheap complementary pair. For every set D of <h original vertices, require existence of a nonempty connected vertex set E disjoint from D intersecting every declared allowed cheap shore. All predicates are MSO on the incidence graph. Completeness follows from the trace construction. Conversely the family of all such connected E has hitting number >=h by the deletion condition, and no cheap cut separates two of them because every E meets its allowed shore. Thus this query exactly decides P(h,r), even when the candidate orientation was not assumed monotone. Uniform Courcelle model checking proves the stated FPT runtime.

For exact sn on a connected graph test P(k,k) successively for k=1,2,... until the first NO (at latest n+1). For each query b_k<=b_infty, so total time is f(sn+b_infty)*poly(input size), after increasing the computable f if needed. Empty graph handled separately. There is no claim of polynomial dependence on the parameters.

## 4. General safe-layer formulation

Call an occurrence subgraph K r-corner-safe if for every S,T with c_K(S)=c_K(T)=d<r, its two partition-cover numbers satisfy tau_K(P_1)+tau_K(P_2)<=2d. The argument works more generally with a partition into an r-half-cover H and g corner-safe layers K_1,...,K_g, scoring their separate capacities. Indeed (1) follows by adding local bounds. Thus exact P(h,r) is FPT in h+r+g, for the minimum such g, recognizable in bounded-width MSO by quantifying the layer edge sets, all S,T, and two intercell covers of combined size <=2d. Empty H or layers are allowed. For binary capacities, in a trial with g layers cap each total adjacency multiplicity at (g+1)r. Given an original valid partition, retain up to r occurrences per layer on that adjacency first, then fill up to the total cap with any remaining occurrences. Each layer's cuts of capacity <r have lost no occurrences, so all local predicates persist. The total cheap cuts and connectivity are unchanged. Conversely any successful trial suffices on the capped graph, which is equivalent for P(h,r). The expansion size is FPT in g+r and guessing g stops by the original minimum. Stars are a special case. A connected layer with edge connectivity at least its vertex-cover number is safe: for d=0 neither cut crosses any edge; for d>0 the global vertex cover covers either partition and has size <=d. This includes complete bipartite layers. The formulation does not assert that every graph admits a bounded number of safe layers as a function of r.

## 5. Evidence and limits

[Exact regression](../sims/defect_star_lexicographic_agent29.js), seed 2912027: 450 small random multigraphs with clique/bundle good layers and planted residual stars, 4,466 half-cuts, 6,739 equal-score corner pairs, 28 unequal-score strict corners, 349 YES and 101 NO cases from an independent exact orientation satisfiability oracle, 1,147 trace classes and 399 branches (maximum depth 4), PASS. The oracle enumerates cheap complementary cuts and chooses a component of G-D for each deletion set of size h-1 whose forced orientation constraints are mutually consistent; this is exact on the finite test instances. The checker verifies both min-score lattices and existence of each separating marker. The finite diagnostics are not a substitute for the proof or a general solver.

This is a new candidate strengthening of Agent 29's own preceding result and Agent 28's hard-corner trace technique, not a resolution of the original unrestricted Q6.4 in Connor et al., arXiv:2311.17342. Independent review, latest-source access and external priority remain pending. No new original-question count claimed. Next seek further safe-layer constructions and reductions that bound the parameter in previously uncovered classes, especially line graphs with arbitrarily many degree-two base vertices.
