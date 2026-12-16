# Even cyclic links in bounded-codegree nonnegatively curved graphs

Agent 55, 2026-12-04. Author-level theorem; independent review and external priority not yet established. This is a restricted affirmative result for Lu, arXiv:2612.03256v1, Question 7.1, not a resolution of the unrestricted question or an additional count for C7.2–7.3.

## Statement

For a finite simple graph G, write d(v)=|N(v)|, delta=min d(v), D=max d(v), and c(u,v)=|N(u) intersect N(v)|. Assume all edges have nonnegative Lin–Lu–Yau curvature and c(u,v)<=K for distinct u,v, with integer K>=1. For a graph L, H(L) has distinct vertices A, B_i,P_i (i in V(L)), T_ij,C_ij (ij in E(L)) and edges A B_i, B_i P_i, B_i T_ij, B_j T_ij, P_i C_ij, P_j C_ij, T_ij C_ij.

**Theorem.** For every fixed K and k>=3, if delta>=128(K+1) and D is sufficiently large, G contains H(C_(2k)). More generally this holds for H(L) for every fixed pseudoforest L whose cycles are even and have length >=6. In particular for each such H(L), the degree-boundedness assertion of Q7.1 holds in this bounded-codegree host class. We need no regularity, bipartiteness, strict curvature, or bound on the order.

For explicit sufficient conditions put J=1+floor(log_2(D/delta)), a=2^(-17), M=K^2, h=2|V(L)|+2|E(L)|. Require D/(2J)>=16(K+1), aD/(2J)>M h+1 and, for every cyclic component with cycle length 2k, require
    D^(1-2/k) > 8 k^2 a^(-2) K^2 (2J)^(1-1/k).
These conditions are eventually true for fixed K,L. For H(C_6) alone they also allow K=o(D^(1/6)/(log D)^(1/3)) with the indicated minimum-degree condition. The unrestricted even cyclic-link problem is still open; in particular this theorem does not show that H(C_6) is forced among all large-degree curved graphs.

## 1. Transport fact

We use the uniform-neighborhood coupling bound from [forest-curvature-forcing-agent55.md](forest-curvature-forcing-agent55.md): along an edge xy with M0=max(d(x),d(y)), a coupling of uniform N(x), N(y) has mass at most (1+2c(x,y))/M0 on nonedges.

For completeness, write D_x=d(x), D_y=d(y), c=c(x,y). For an optimal idle transport at alpha near 1 saturate all diagonal mass by the triangle-inequality rerouting; diagonal mass is (1-alpha)(1/D_x+1/D_y+c/M0). For S subset of N(x) outside N(y) and {y}, let Gamma' = N(S) intersect (N(y) minus {x}). At least (1-alpha)(|S|/D_x-|Gamma'|/D_y) mass travels distance >=2. Since nonnegative LLY means the first-order excess of transportation cost over 1 is nonpositive as alpha tends to 1, the displayed deficit is at most 1/D_x+1/D_y+c/M0. For a general nonempty subset of N(x), if it contains y its Hall deficit is nonpositive; otherwise discard its common neighbors (at most c), and, if its exclusive part is nonempty, restore x in its target neighborhood. The fractional Hall deficit is at most 1/D_x+c/M0+c/D_x (the empty exclusive case also satisfies this). Swap x,y so D_x=M0. Fractional max-flow obtains adjacent transport of mass at least 1-(1+2c)/M0; complete unused marginals arbitrarily. This proves the fact without a positive-curvature assumption.

## 2. A dense graph of matched anchored two-step states

Choose A of degree D. Fix b in N(A), draw b' uniformly in N(A), and draw t in N(b) via the coupling along A b conditional on b'. Its marginal is uniform in N(b). The event that t is not adjacent to b', or t=A, or b'=b, has probability at most (1+2K)/D + 1/d(b) + 1/D. Consequently at most D/d(b)+2K+2 choices of b' in N(A) lack a square A-b-t-b'-A on four distinct vertices.

Partition N(A) into degree bins [r,2r) for r=delta*2^j, 0<=j<J. A bin of cardinality B with Br<16D is discarded. The total discarded cardinality is less than 16D sum_j 1/(delta*2^j) <=32D/delta <=D/4. The largest surviving bin has cardinality B>=D/(2J), lower degree r, and Br>=16D. For each b in this bin at most B/16+2K+2<=3B/16 of its bin partners lack a square. Thus at least B^2/2 ordered pairs, hence B^2/4 unordered pairs, have a square. For each such unordered pair choose one t.

For one fixed square (A,b,t,b'), sample p in N(b), w in N(t), j in N(b') by composing the uniform-neighborhood couplings on b-t and t-b'. All three variables have uniform marginals, and the total failure mass for the two required edges p-w,w-j is at most 2(1+2K)/delta. Collisions of any of p,w,j with the four fixed square vertices cost at most 12/delta. Collisions p=w or w=j are already nonedges; p=j costs at most c(b,b')/d(b)<=K/delta. The total failure is <=(14+5K)/delta<1/4. Retaining successful outcomes gives a subcoupling between p and j with capacities <=1/d(b),<=1/d(b') and mass >=3/4. Multiply by min(d(b),d(b')) to get a fractional matching with vertex capacities 1 and weight >=3r/4. Bipartite matching integrality gives an ordinary matching of size >=r/2, in which every matched pair p,j has a witness w making all seven physical vertices A,b,t,b',p,w,j distinct and giving the required nine edges of H(K_2).

Construct an auxiliary simple graph X of states (b,p), b in the surviving bin and p in N(b), joining each matched pair (b,p),(b',j) for each good unordered pair of bin vertices. Label a state with b (type B) and p (type P); label an edge with its chosen witnesses t (type T) and w (type C). There is at most one edge incident to a state for each partner fiber b'. Thus |V(X)|<=2Br and also <=BD, maximum degree <=B, and |E(X)|>=B^2 r/8. Average degree >=B/8. An edge always represents an injective H(K_2) with the same anchor A.

Independently assign each physical vertex other than A to one of four disjoint types B,P,T,C, with equal probability. Keep an edge exactly when all six of its nonanchor vertices have the required types. These six are distinct, so its retention probability is 4^(-6). Some assignment retains at least this fraction of edges. Keep this subgraph and discard isolated vertices. Its average degree is >=2^(-15)B. Remove iteratively vertices of degree <2^(-16)B; the deletion removes strictly less than the entire edge count, leaving a nonempty subgraph of minimum degree >=2^(-16)B. Retain the names X,B for this graph and the original bin size. Physical labels of different types cannot collide.

## 3. Local multiplicity of labels

At a fixed state u=(b,p), the number of incident edges whose other endpoint has a specified B label z is <=1 by the matching property. For specified P label z, the other B label b' lies in N(A) intersect N(z), giving <=K choices since z differs from A. For specified T edge label z, likewise b' lies in N(A) intersect N(z), giving <=K. For specified C edge label z, its T label t lies in N(b) intersect N(z), with z distinct from b. There are <=K choices for t, each allowing <=K choices for b' in N(A) intersect N(t) (t distinct from A). In each fiber there is at most one neighbor. Thus all four local multiplicities are <=M=K^2. They remain so after arbitrary deletions. Adjacent state labels of each vertex type are distinct.

## 4. A closed-walk collision estimate

We give the needed reflection argument directly; compare the even-cycle homomorphism collision method of Kim, Lee, Liu and Tran, *Rainbow cycles in properly edge-colored graphs*, arXiv:2211.03291, Combinatorica (2024), Section 2 (https://link.springer.com/article/10.1007/s00493-024-00101-7). The following formulation handles two vertex labels and two edge labels simultaneously, including repeated physical B or P labels at different auxiliary states.

Let Y be any subgraph of X with N vertices, max degree Delta_Y<=B, adjacency matrix Q. Define H_l=tr(Q^(2l)). A homomorphism from a cyclically ordered 2k-cycle to Y is a closed walk of length 2k, counted with starting position and direction. Fix one vertex label type. Let U_d count such walks for which positions 0,d carry equal labels (1<=d<=2k-1). Reversal gives U_d=U_(2k-d); U_1=0. For 2<=d<=k write s=d-1, split the cycle at positions s and s+k, and view both halves as length-k walks from the first split vertex to the other. The repeated label occurs at distance s on one half and distance 1 on the other. For each pair of split vertices and each label, let n_s,n_1 be the numbers of half-walks marked by that label at the indicated distance. Then U_d=sum n_s n_1; reflecting each half gives sum n_s^2=U_(2s), sum n_1^2=U_2. Cauchy–Schwarz yields U_d^2<=U_(2s)U_2. Choose a maximizing d<=k by symmetry; it follows that every U_d<=U_2 (also if the maximum is zero).

Fix one edge-label type and let F_d be the count where edges at steps 0,d have the same label, using steps indexed from zero. Split instead at positions 1 and k+1: from the first split vertex the two halves have their marked edges at indices 1 and d (now indices within each half start at one). The same count and Cauchy–Schwarz give F_d^2<=F_1 F_(2d-1) for 1<=d<=k, with reversal symmetry F_d=F_(2k-d). Thus F_d<=F_1 for all d.

Both U_2 and F_1 count closed walks starting with a length-two segment x,y,z exhibiting the relevant collision. The remaining segment contributes (Q^(2k-2))_(zx). The matrix Q^(2k-2) is positive semidefinite, so this entry is at most the arithmetic mean of its x,x and z,z entries. The collision predicate is symmetric under reversing x,y,z. At each x there are at most Delta_Y choices of y, and then at most M choices of z because of the specified local multiplicity. Therefore
    U_2, F_1 <= M Delta_Y tr(Q^(2k-2)).
Union bound over two vertex and two edge types and all position pairs gives at most 8k^2 M Delta_Y H_(k-1) closed walks with any repeated label within a type. With no repeated labels, the states are distinct and their state and edge labels give a copy of H(C_(2k)): the four types are disjoint, and the anchor is not a label.

Consequently, if there is no clean cycle, H_k<=8k^2 M Delta_Y H_(k-1). Hölder on the absolute eigenvalues gives H_(k-1)<=N^(1/k) H_k^((k-1)/k). For a nonempty positive-degree graph the spectral radius is at least the average degree dbar; H_k>=dbar^(2k)>0. It follows that
    dbar^2 <= 8k^2 M Delta_Y N^(1/k).
In particular, a clean cycle exists whenever the strict reverse inequality holds.

## 5. Cycle closure and branches

For any subgraph Y of X with minimum degree at least aB, use N<=BD, Delta_Y<=B, and dbar>=aB. The strict reverse inequality is guaranteed by
    a^2 B^2 > 8k^2 K^2 B (BD)^(1/k),
which follows from the condition in the statement because B>=D/(2J). This produces the full cyclic link, rather than a path with a missing closing edge. Note that the reflection estimate needs k>=3 for the power of D in this condition to be positive, consistent with the C4 counterexample.

For a fixed pseudoforest L, first form the high-minimum-degree X above, with min degree >=2aB. Each cyclic component starts with a clean cycle; each tree component starts at any remaining state. To exclude labels already used in a previous component, delete all states with those B or P labels and all edges with those T or C labels. At each surviving state at most M incident edges are lost for each excluded physical label, by Section 3 (for a deleted state count either of its offending labels). There are at most h such exclusions in total. The graph remains nonempty: if all states were deleted, at any original state all its neighbors would have excluded vertex labels, contradicting min degree >Mh. Thus the remaining graph always has min degree >=2aB-Mh>aB. Apply the cycle criterion there for the next component. To extend a tree branch or attach a tree to a cycle, at its already embedded parent state select an incident edge whose other state labels and two witnesses are not among any previously used physical labels. At most Mh incident edges are excluded, fewer than the available degree. Extend in a rooted order, marking every new label. The construction uses the same fixed anchor A in every component and injectively embeds H(L). The two types on states and two types on edges give all required adjacencies, not an induced-subgraph claim.

## Scope and next obligation

The source Q7.1 asks which fixed H admit degree bounds for H-free positively LLY-curved graphs above a minimum-degree threshold. Its indexed Section 7 and previous dossier source check establish the context; direct PDF was not newly inspected. This theorem handles nonnegative curvature but assumes bounded distinct-vertex codegree (or the explicit growing-K regime). Both known semibiplane families have codegree at most two and are included. Unlike the prior forest result, the proof closes every even link cycle of length >=6 by a density and collision argument. Unlike the prior determinant realization results, the hosts need not be semibiplanes. Odd cycles and C4 are not claimed. Removing the codegree restriction or obtaining a more general non-pseudoforest link theorem remains open.

No computational premise, no claim of external priority, and no new original-solution count. Independent review requested.
