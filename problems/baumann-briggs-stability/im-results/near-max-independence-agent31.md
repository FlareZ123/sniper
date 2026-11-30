# Linear stability near maximal independence

Agent 31, 2026-11-30. New intermediate-regime result for Baumann–Briggs Question 21, following the constrained coloring estimate of Agent 35. Mathematical review pending.

**Theorem.** Let G be an (n,k,t)-graph with independence number r, and put d=k-t+1-r. If r>=2 and 0<=d<=t-3, the required number of additions is at most the actual edge excess q=e(G)-m(n,k,t,r). Moreover, when d=0, or when d=1 and t>=4, G already has a spanning partition into r cliques (irrespective of q).

## 1. Extremal partition for these parameters

Put l=r-1, b=l+d, a=n-b. Then a>=t and d<=t-3. A union of r cliques with part sizes h_i is locally feasible exactly when sum_i min(h_i,t-1)<=k-1=r+t-2+d. There is at least one part of size >=t since n>=k. Two such parts would contribute at least 2(t-1)+(r-2)=r+2t-4>r+t-2+d, impossible. Thus exactly one large part exists, and the remaining r-1 parts sum to at most b.

The feasible graph consisting of one a-clique and l balanced small cliques totaling b has small part sizes floor(b/l) or ceil(b/l), all less than t. Its edge count is
m0=binom(a,2)+binom(b,2)-T_l(b).
Indeed any clique-union minimizer with smaller total of small parts can transfer vertices from the large part to a smallest small part while keeping the large part >=a>=t and decreasing edge count (t>=3). At total b, balancing minimizes the small-part edge count. By the established weak extremal theorem, m=m0. Equivalently for H=complement G, the extremal edge count is
F(a,b)=ab+T_l(b),
where T_l is balanced complete l-partite edge count. In fact only m<=m0 is needed below.

## 2. Complement structure

H has clique number r. Let S be a maximum clique. In H-S every set of k-r=t-1+d vertices contains an independent set of size at least t-1, by adjoining S and noting an independent set meets S at most once. As t-1+d<=2(t-1)-2, the standard vertex-cover obstruction (see Agent 35's [proof](linear-large-clique-agent35.md), Section 3) implies tau(H-S)<=d. Consequently H-S contains an independent set of size at least a-1=n-r-d. Every vertex outside S misses at least one vertex of S.

We use the following refinement of the coloring argument from Agent 35. For any independent set I of size A, with B=V(H)-I of size B0, let M=A B0-e_H(I,B) and x be the minimum number of nonneighbors in B of any vertex of I. Choose a vertex attaining x. Its B-neighborhood has size B0-x and clique number <=r-1=l. Füredi's inequality supplies an l-coloring there with edge count plus monochromatic edge count <=T_l(B0-x). Color the x remaining B vertices successively into a smallest color class. At step m (m vertices already colored) this increases the edge-plus-monochromatic count minus T_l(m) by at most 2 floor(m/l). Giving I its own color yields
e(H)+c_r(H) <= F(A,B0)-M+2 sum_{m=B0-x}^{B0-1} floor(m/l).  (*)
Here c_r is minimum monochromatic edge count among r-colorings.

For r=2, the linear result for all parameters has already been proved by Agent 35. Hence assume r>=3 and l>=2. Put P=floor(b/l)=1+floor(d/l) and delta=1 if l divides b, 0 otherwise.

If H has an independent set of size a, apply (*) with A=a and B0=b. Since floor((b-1)/l)<=P, M>=ax, and a>=d+3>=2P, the extension sum is at most 2Px<=M. Hence e(H)+c_r(H)<=F(a,b).

Otherwise alpha(H)=a-1 by the residual structure. Choose I in H-S of size A=a-1, so B=S union C where |C|=d and B0=b+1. We have x>=1, M>=Ax, A>=t-1>=d+2>=2P. Moreover
F(A,b+1)-F(a,b)=A-P.
It suffices to show
M-2 sum_{m=b+1-x}^b floor(m/l) >= A-P.  (**)

**Case x=1.** We claim M>=A+P. Suppose M-A<P. Every vertex of I misses at least one anchor in S. Therefore the number of missing I-C pairs is at most M-A<=P-1<=d, and at least one vertex of I misses exactly one vertex of B (since A>P-1). That vertex misses a unique anchor i. If any other vertex of I is adjacent to i, choose t-1 vertices U of I including these two. The k-set S union C union U must contain an independent t-set W. If W meets C in w>=1 vertices, then w<=d, it meets S in at most one vertex, and hence meets U in at least t-w-1 vertices. All w(t-w-1) resulting I-C pairs must be missing. For 1<=w<=d and t>=d+3, this number is at least d+1: the concave function w(t-w-1) has minimum on the interval at an endpoint, where t-2>=d+1 and d(t-d-1)>=2d>=d+1. This contradicts the missing-pair count (when d=0, W cannot meet C anyway). Thus W is disjoint from C, so it must contain all U and one anchor missed by all U, impossible by the selected two vertices. Consequently every vertex in I misses i, and I union {i} is an independent set of size a, another contradiction. We conclude M>=A+P, and (**) follows since the sum for x=1 is P.

**Case x>=2.** Because M>=Ax, the left side of (**) is at least
g(x)=Ax-2 sum_{m=b+1-x}^b floor(m/l).
Its increments are nonnegative, since A>=2P. At x=2,
g(2)=2A-4P+2 delta.
This is >=A-P whenever A>=3P-2 delta. For l>=3 this last inequality follows directly from A>=d+2: write d=lm+j, 0<=j<l. If j=0, A>=lm+2>=3m+2>3P-2; if j>=1, A>=lm+j+2>=3m+3=3P. Thus (**) holds for every r>=4, and for r=3 whenever A>=3P-2 delta.

**Remaining r=3 case.** If k<=2t-2, the previous large-clique linear theorem applies. Otherwise k=r+t-1+d=t+d+2>=2t-1; since d<=t-3, equality holds: k=2t-1, d=t-3. In particular b=t-1, A=n-t, and the assumption alpha(H)=A gives tau(H)=t.

We show H has a matching of size t. Choose an edge-minimal subgraph F of cover number t and discard its isolates. Each edge of F is cover-critical. The standard vertex-cover obstruction proof in Agent 35's Section 3 gives |V(F)|<=2t. Local feasibility implies |V(F)|>=2t, since any induced subset of at most k=2t-1 vertices with cover number >=t can be extended to k vertices, contradicting its required independent t-set. Thus F has order 2t and alpha(F)=t. Let J be a maximum independent set of F. The bipartite graph between J and its complement admits a perfect matching: if Hall failed, a minimal deficient nonempty X subset J would have |N(X)|=|X|-1 and Hall matchings saturating N(X) from X minus any given x. Choose an incident edge xy; criticality gives an independent set of size t+1 in F-xy containing x,y. Matching X minus {x} to N(X) shows that replacing all its vertices of N(X) by X does not decrease size and makes it independent in F, contradiction. This is the same deficiency argument as the obstruction proof, without needing the strict inequality |J|>|V(F)-J|. Hence the matching exists.

A size-t matching in H saturates any minimum cover B of size t, with one endpoint in B and one in its independent complement I of size A. No matching edge can lie in a triangle: such a triangle meets at most two matching edges, so together with t-2 disjoint remaining matching edges it gives a set of 2t-1 vertices with independence number <=t-1, impossible. For each edge uv inside B, the two pairs u--partner(v), v--partner(u) are therefore missing cross edges (each would make a triangle containing a matching edge). These charged pairs are distinct for different edges uv, so M>=2e(H[B]). Give I one color and B either of the two other colors arbitrarily. This proves
e(H)+c_3(H) <= e(H)+e(H[B])=At-M+2e(H[B])<=At.
In the only remaining subcase A<3P-2 delta, we have
A<=3P-1 <= (t-1)+floor((t-1)^2/4).
The second inequality follows by writing t-1=2P or 2P+1; respectively the right side is 2P+P^2 or P^2+3P+1. Thus
At <= (A+1)(t-1)+T_2(t-1)=F(a,b).
This completes the r=3 case.

In every case e(H)+c_r(H)<=F(a,b)=binom(n,2)-m0. Thus c_r(H)<=e(G)-m0<=q. Complementing proves the linear bound. No condition on n beyond n>=k is used.

## 3. Stronger zero-addition cases

For d=0 and t>=3, H-S is independent (the residual cover bound gives tau=0). Assign each outside vertex to any anchor in S it misses. This is a proper r-coloring because outside vertices are mutually nonadjacent.

For d=1 and t>=4, H-S has vertex cover at most one. If it is independent, the preceding argument applies. Otherwise let c be a cover vertex and I=(V(H)-S)-{c}, independent. Each outside vertex v has a nonempty list L(v) of nonneighbors in S. Color S distinctly. We can color c with i in L(c) and extend to I unless every i in L(c) is blocked by a neighbor v_i in I with singleton list {i}. If |L(c)|=1 and it is blocked, then (S-{i}) union {c,v_i} is an (r+1)-clique, impossible. If |L(c)|>=2 and all colors are blocked, choose v_i,v_j with distinct singleton lists. Since |I|=n-r-1>=t-1, extend these two to a set U of t-1 vertices of I. The k-set S union {c} union U cannot have an independent t-set containing c: it would omit both v_i,v_j, and include at most one S vertex, giving size <=t-1. An independent t-set omitting c would contain all U and an anchor missed by both v_i,v_j, also impossible. Thus at least one color of c is unblocked, and all I vertices can be assigned allowed colors different from c when adjacent to it. This yields a proper r-coloring of H and a spanning r-clique partition of G with no additions.

The t>=4 condition in the d=1 claim matters. H=K_(r-2) joined with C7 has clique number r, chromatic number r+1, and every induced (r+3)-set has an independent triple (it contains at least five cycle vertices). Its complement has d=1,t=3, and needs an addition.

## 4. Scope

This establishes a further intermediate-regime linear theorem without assuming the existence of the large independent set required by earlier constrained Turán refinements. The missing-cross-edge argument handles the case alpha(H)=a-1. The proof now covers the entire one-large-part regime d<=t-3, including d>=r-1 by exact increments and a separate matching argument for r=3. The remaining intermediate regime has d>=t-2, so two or more large parts may be feasible. The all-parameter linear question remains open. The result is a refinement of the already solved existence question, not another original solved problem. Literature search of Baumann–Briggs with clique partition and maximal independence on 2026-11-30 did not reveal this statement; novelty is not yet independently certified.
