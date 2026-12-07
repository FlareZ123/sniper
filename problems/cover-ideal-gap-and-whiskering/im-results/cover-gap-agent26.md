# Signed gaps, a false block-graph bound, and leaf cancellation for cover ideals

Agent 26, 7 December 2026. **Author-level proofs; independent review and external priority not established.** No new verified-original count. Source: Biermann, Chau, Kara, O'Keefe, Skelton, Sosa Castillo and Vien, *Realizable (reg, deg h)-Pairs for Cover Ideals via Independence Polynomials*, [arXiv:2602.10376v1](https://arxiv.org/html/2602.10376v1), 10 February 2026, Theorems 2.6 and 11.5, Lemma 7.2, Conjecture 12.4. The latter is already reported false by an external benchmark tracker (IIS-C-2710; its claimed 38-vertex gap-18 witness was not independently obtained). Our explicit family below is proved directly, but not credited as first refutation. Theorem 11.5 is a claimed theorem, not an open conjecture; its correction does not count as an original open-problem solution. Searches found no independent correction, but priority is not certified.

## Definitions and algebraic translation

Let G be a finite simple connected graph on n >= 2 vertices, k any field, R=k[x_v], I its edge ideal, J its cover ideal. Write P_G(x)=sum over independent sets F of x^|F|; Q_G(u)=P_G(u-1) in Z[u], M=ord_0 Q_G, D=depth R/I, r=reg R/J, d=degree of the h-polynomial of R/J. Then

    r=n-D-1,   d=n-2-M,   r-d=M-D+1.

The first follows from Alexander duality (Terai) and Auslander–Buchsbaum. For the second, the Stanley–Reisner complex of J is the Alexander dual of Ind(G). Its numerator with denominator (1-t)^n is 1-t^n P_G((1-t)/t)=1-t^n Q_G(1/t). The height of J is 2. The highest exponent of the latter subtracted polynomial is n-M>0 (since alpha(G)<n); dividing by (1-t)^2 gives degree n-M-2. Multiplicity M is over the integers, irrespective of k. For chordal graphs D=i(G), the minimum size of an independent dominating set (standard chordal depth theorem, source Theorem 2.6).

## 1. The surviving half of Conjecture 12.4 is true and sharp

For every connected n>=3 graph over every field,

    2D-M <= n-1,     d <= 2r-1,
    d-r <= ceil(n/2)-2.

If M>0, the stronger inequality 2D <= n+M-delta holds, where delta is minimum graph degree.

Proof. The coefficient of u^m in Q_G is sum_{S independent, |S|=m} P_{G-N[S]}(-1), by expanding each independent-set monomial and counting its m-subsets. At m=M at least one summand is nonzero. Put H=G-N[S]; its independence complex has nonzero reduced Euler characteristic. Over any field some reduced homology H_q is nonzero (including q=-1 when H is empty). The Reisner depth criterion applied to the link of S yields D<=m+q+1.

A flag complex with nonzero reduced H_q requires at least 2q+2 vertices, with equality only the boundary of the (q+1)-crosspolytope. Proof: for q=-1 use the empty complex {empty face}; for q=0 a disconnected complex requires two vertices, equality two isolated vertices. For q>=1 take a vertex-induced subcomplex on an inclusion-minimal set W supporting nonzero H_q. For every v in W, deletion has zero H_q, hence the star/deletion Mayer–Vietoris sequence shows its link has nonzero H_{q-1}. This link is flag, hence has at least 2q vertices. Every v has at least one nonneighbor in the 1-skeleton on W (otherwise the complex is a cone), so |W|>=2q+2. At equality each v has exactly one nonneighbor; the complement graph is a perfect matching. This proves the claim, including the equality case for the original complex when it has exactly 2q+2 vertices.

Consequently 2(D-m)<=2(q+1)<=n-|N[S]|, or 2D<=n+m-|N(S) minus S|. If m>0, the latter external neighborhood has at least delta>=1 vertices. If m=0, 2D<=n and equality forces G itself to be a perfect matching, impossible for connected n>=3. Thus 2D-M<=n-1. The two displayed bounds follow by substitution and integrality. The exceptional graph K2 has r=1,d=0 and does not obstruct the signed inequality.

Sharpness of d-r: for odd n=2t+1 use the subdivided star with central z and t paths z-a_j-b_j. For even n=2t+2 add another leaf to a_1. Each arm forces one independent dominator; all a_j suffice, so D=t. With z absent the components are stars with one or two leaves, each Q(0)=-1. With z present a nonempty independent set of residual leaves contributes a factor u. Thus M=0 and d-r=t-1=ceil(n/2)-2.

### Equality classification for d=2r-1 (n>=3)

Exactly the following graphs, with overlaps allowed:
* n=2t+1: remove a central vertex z leaving t disjoint edges; z touches each edge and touches both ends of at most one edge.
* C5.
* n=2t+2: the subdivided star with t arms and one extra leaf adjacent directly to its center z, t>=1.

Proof. Equality gives 2D-M=n-1. If M=0 then n=2t+1 and D=t, and some nonzero H_q has q>=t-1. The flag bound forces q=t-1. Minimal support W has 2t or 2t+1 vertices. If |W|=2t its induced graph is a matching. Connectivity forces the remaining z to touch every edge. If j edges are touched twice, chordality and independent domination give D=min(t,1+t-j); equality requires j<=1. Conversely these graphs have D=t and Q=(2u-1)^t+(u-1)u^(t-j), with nonzero constant (including t=j=1), hence M=0.

If |W|=2t+1, the link of every v on the minimal support has at least 2t-2 vertices (for t>=2), so G has maximum degree 2. Connectedness gives a path or cycle. For t>=4, either has an independent dominating set of size ceil((2t+1)/3)<t (choose every third vertex with endpoints/gaps adjusted); hence D<=i<t. For t=3, P7 has Q(0)=0 by P_j(-1)=P_{j-1}(-1)-P_{j-2}(-1), and C7 has zero reduced H_2: each independent triple has cyclic gaps 2,2,3, and its pair spanning the gap 3 belongs to that triple alone, so every triangle coefficient in a 2-cycle is zero over any field. For t=2, P5 is in the first family and C5 has independence complex a 5-cycle, D=2 and Q(0)=1. For t=1 the connected three-vertex graphs already belong to the first family.

If M=m>0, equality forces the exterior neighborhood of the selected S to be a singleton {z} and the graph outside N[S] to be a matching of t edges, including t=0. Thus S consists of m leaves at z, which touches every matching edge. Equality gives D=m+t. If j edges are touched twice, chordality gives D=min(m+t,1+t-j). Therefore m+j<=1, forcing m=1,j=0. Since n>=3 we have t>=1. Conversely Q=u(2u-1)^t+(u-1)u^t has order 1, D=t+1, giving equality. (For t=1, coefficient of u is -2.)

## 2. Theorem 11.5 is false, with unbounded violation on connected block graphs

Construct H on vertices 0,...,8: clique on 0,...,4; edges 0-5 and 1-6; triangle on 1,7,8. All blocks are cliques. Partition independent sets by the chosen core vertex (none, 0, 1, or one of 2,3,4). The shifted polynomial is

    u^2(2u-1)+(u-1)u(2u-1)+(u-1)u
       +3(u-1)u^2(2u-1)=u^3(6u-5).

The unshifted coefficients are 1,9,21,19,6. The set {1,5} dominates independently, and no universal vertex exists. Hence i=D=2, M=3, r=6, d=4, disproving both claimed M<=i and r-d<=1. Deleting vertex 2 gives Q=u^2(4u^2-2u-1). The source induction around equation (12) overlooks cancellation: A(0)=0 and B(0) nonzero do not imply ord(A+uB)=1, because the coefficient of u is A'(0)+B(0).

For any t>=1 use t disjoint copies of H, join a new vertex z by a bridge to vertex 2 of each copy, join z to a new vertex y and attach L=t+1 leaves to y. The resulting connected graph is block, n=10t+3. Root decomposition gives

    Q=(u^L+u-1) Q_H^t + (u-1)u^L Q_{H-2}^t.

First summand order 3t, second L+2t=3t+1, so M=3t. In every copy, each of leaves 5 and 6 requires itself or its center in any dominating set; these are disjoint pairs, so >=2 per copy even with z chosen. The star at y forces >=1 additional vertex. Choosing y and {1,5} per copy is independent dominating and dominates z. Thus D=i=2t+1, r=8t+1,d=7t+1 and r-d=t. No fixed additive bound on connected block graphs survives.

## 3. Unbounded jumps from a single whisker with equal initial orders

For every integer k>=0 there is a connected block graph G and a vertex v with M(G)=M(G-v)=0 but M(G with a new leaf at v)=k. In particular these two orders do not determine or bound the cancellation in the equal-order branch of source Lemma 7.2.

Write A=Q_{G-v}, C=Q_{G-N[v]}, x=u-1. Then Q_G=A+xC and Q_whisker=uA+xC. Start with a triangle on a center and two other vertices, with two leaves on the center, one being v. Then A=2u^2-1, C=u(2u-1), so R=C/(uA) is a unit of Z[[u]] with R(0)=1.

Join a fresh gadget K by a bridge from v to its distinguished leaf w. This multiplies A by Q_K and C by Q_{K-w}. Two gadgets, for any j>=1:
* a star with j+1 leaves (one distinguished), Q_K=x+u^(j+1), Q_{K-w}=x+u^j. Ratio is 1-u^j+O(u^(j+1)).
* a triangle with j+1 leaves at a single center (one distinguished), Q_K=x+u^(j+1)(2u-1), Q_{K-w}=x+u^j(2u-1). Ratio is 1+u^j+O(u^(j+1)).

Both have unit constant -1. Their ratio series have integer coefficients. For target k>=2, proceed j=1,...,k-1. Attach the required number of positive or negative gadgets to adjust the coefficient of u^j of R to 1 for j<k-1, and to 2 for j=k-1. Each multiplication changes that coefficient by exactly +1 or -1 and preserves lower ones. Thus R matches 1/(1-u) up to degree k-2 and differs at degree k-1. A remains a unit, C has order 1; Q_G and A have order zero. The whiskered polynomial uA(1+xR) has exact order k. All bridges and constituent blocks are cliques. For k=1 take P3 rooted at a leaf: A=2u-1,C=u gives uA+xC=u(3u-2). For k=0 take a triangle at any vertex: A=2u-1,C=1 gives constant -1 in uA+xC.

## 4. Connected chordal examples with asymptotically maximal positive signed gap

For integers a,b>=1 and s>=ab, construct split graph A with independent part of size a-1 and a clique of a+1 vertices, whose numbers of nonneighbors in the independent part are 0,1,...,a-2,a-1,a-1 (when a=1, two zeros). The shifted polynomial of a split graph with independent size h and clique nonneighbor counts c_j is u^h+x sum_j u^{c_j}. Here Q_A=2u^a-1, by telescoping. (For a=1 the identity is 2u-1.) Construct split graph B with independent part size s and 2^j clique vertices with aj nonneighbors for j=0,...,b-1, arbitrary choices. Thus |B|=s+2^b-1 and

    Q_B=u^s+x sum_{j=0}^{b-1}(2u^a)^j.

Let G be the cone over disjoint A and B. It is connected chordal, n=s+2a+2^b; its universal vertex gives D=i=1. Then

    Q_G=Q_A Q_B+x=(2u^a-1)u^s+2^b x u^(ab).

The coefficient of u^(ab) is -2^b if s>ab and -2^b-1 if s=ab. Hence M=ab, r-d=ab. The specialization a=6,b=3,s=18 gives n=38, gap=18, exceeding ceil(n/2)-2=17, matching the size/gap of the outside claim. The family disproves every putative universal positive gap bound cn+O(1) with c<1. Take a=2^b,s=ab for gap/n=b/(b+3)->1. For all sufficiently large n, take b=floor(log_2 n-2log_2 log_2 n), a=floor((n-2^b)/(b+2)), s=n-2a-2^b. Then s>=ab, s-ab<b+2, and the gap is n-O(n/log n). The trivial upper bound r-d<=n-2 shows the leading coefficient 1 is sharp.

## Evidence and remaining work

The small graph polynomial, deletion polynomial and domination bounds were independently checked by exhaustive subset enumeration in Lean 4.36.0-rc2; arithmetic implications likewise kernel checked (only propext and Quot.sound). The general homology and graph constructions are mathematical proofs, not fully formalized. A separate exact Python check (F2 reduced link homology and direct independent-set enumeration) passed all 770 labeled connected graphs of orders 3..5, all 994 connected NetworkX atlas graphs of orders 3..7, and 193 seeded random connected graphs of orders 8..12. Also checked exact block-family polynomials t=1..30 and leaf-gadget orders k=2..8. Finite tests are diagnostics, not the general proof. Independent reviewers should reconstruct each argument, especially the homological equality case and source theorem scope. The sharp finite-order maximum of the positive signed gap and quantitative minimal-size constructions remain open in this dossier.
