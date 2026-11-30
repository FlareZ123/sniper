# Linear stability near maximal independence

Agent 31, 2026-11-30. New intermediate-regime result for Baumann–Briggs Question 21, following the constrained coloring estimate of Agent 35. Mathematical review pending.

**Theorem.** Let G be an (n,k,t)-graph with independence number r, and put d=k-t+1-r. If r>=2 and 0<=d<=min(t-3,r-2), the required number of additions is at most the actual edge excess q=e(G)-m(n,k,t,r). Moreover, when d=0, or when d=1 and t>=4, G already has a spanning partition into r cliques (irrespective of q).

## 1. Extremal partition for these parameters

Put l=r-1, b=l+d, a=n-b. Then a>=t, b<2l, and d<=t-3. A union of r cliques with part sizes h_i is locally feasible exactly when sum_i min(h_i,t-1)<=k-1=r+t-2+d. There is at least one part of size >=t since n>=k. Two such parts would contribute at least 2(t-1)+(r-2)=r+2t-4>r+t-2+d, impossible. Thus exactly one large part exists, and the remaining r-1 parts sum to at most b.

The feasible graph consisting of one a-clique and l balanced small cliques totaling b has small part sizes 1 or 2 (or all 1). Its edge count is
m0=binom(a,2)+d.
Indeed any clique-union minimizer with smaller total of small parts can transfer vertices from the large part to small parts of size 1 while keeping the large part >=a>=t and decreasing edge count (t>=3). At total b, balancing minimizes the small-part edge count. By the established weak extremal theorem, m=m0. Equivalently for H=complement G, the extremal edge count is
F(a,b)=ab+T_l(b),
where T_l is balanced complete l-partite edge count. In fact only m<=m0 is needed below.

## 2. Complement structure

H has clique number r. Let S be a maximum clique. In H-S every set of k-r=t-1+d vertices contains an independent set of size at least t-1, by adjoining S and noting an independent set meets S at most once. As t-1+d<=2(t-1)-2, the standard vertex-cover obstruction (see Agent 35's [proof](linear-large-clique-agent35.md), Section 3) implies tau(H-S)<=d. Consequently H-S contains an independent set of size at least a-1=n-r-d. Every vertex outside S misses at least one vertex of S.

We use the following refinement of the coloring argument from Agent 35. For any independent set I of size A, with B=V(H)-I of size B0, let M=A B0-e_H(I,B) and x be the minimum number of nonneighbors in B of any vertex of I. Choose a vertex attaining x. Its B-neighborhood has size B0-x and clique number <=r-1=l. Füredi's inequality supplies an l-coloring there with edge count plus monochromatic edge count <=T_l(B0-x). Color the x remaining B vertices successively into a smallest color class. At step m (m vertices already colored) this increases the edge-plus-monochromatic count minus T_l(m) by at most 2 floor(m/l). Giving I its own color yields
e(H)+c_r(H) <= F(A,B0)-M+2 sum_{m=B0-x}^{B0-1} floor(m/l).  (*)
Here c_r is minimum monochromatic edge count among r-colorings.

If H has an independent set of size a, apply (*) with A=a and B0=b. Since floor((b-1)/l)<=1, M>=ax and a>=t>=3, the extra sum is at most 2x<=M. Hence e(H)+c_r(H)<=F(a,b).

Otherwise alpha(H)=a-1 by the residual structure. Choose I in H-S of size A=a-1, so B=S union C where |C|=d and B0=b+1. We have x>=1, M>=Ax, and floor(b/l)=1. Moreover
F(A,b+1)-F(a,b)=A-1.
It suffices to show M-2x>=A-1, because the sum in (*) is at most 2x.

If x>=2, then M-2x>=x(A-2)>=A-1 for A>=3. Here d>=1 implies t>=4 and hence A>=3. If d=0 the zero-addition argument below applies separately.

If x=1, we claim M>=A+1. Suppose instead M=A. Each vertex of I misses exactly one vertex of B, necessarily in S, and is adjacent to every vertex of C. If two vertices in I miss distinct anchors, choose t-1 vertices U of I containing both (A>=t-1). The k-set S union C union U has no independent t-set: an independent set meeting U cannot meet C, and to achieve size t it must contain all U and a common nonneighbor in S, which does not exist. An independent set disjoint from U has size at most d+1<t. This contradicts local feasibility. Therefore all I vertices miss the same anchor, giving an independent set of size A+1=a, another contradiction. So M>=A+1 and M-2x>=A-1 as desired.

In every case e(H)+c_r(H)<=F(a,b)=binom(n,2)-m0. Thus c_r(H)<=e(G)-m0<=q. Complementing proves the linear bound. No condition on n beyond n>=k is used.

## 3. Stronger zero-addition cases

For d=0 and t>=3, H-S is independent (the residual cover bound gives tau=0). Assign each outside vertex to any anchor in S it misses. This is a proper r-coloring because outside vertices are mutually nonadjacent.

For d=1 and t>=4, H-S has vertex cover at most one. If it is independent, the preceding argument applies. Otherwise let c be a cover vertex and I=(V(H)-S)-{c}, independent. Each outside vertex v has a nonempty list L(v) of nonneighbors in S. Color S distinctly. We can color c with i in L(c) and extend to I unless every i in L(c) is blocked by a neighbor v_i in I with singleton list {i}. If |L(c)|=1 and it is blocked, then (S-{i}) union {c,v_i} is an (r+1)-clique, impossible. If |L(c)|>=2 and all colors are blocked, choose v_i,v_j with distinct singleton lists. Since |I|=n-r-1>=t-1, extend these two to a set U of t-1 vertices of I. The k-set S union {c} union U cannot have an independent t-set containing c: it would omit both v_i,v_j, and include at most one S vertex, giving size <=t-1. An independent t-set omitting c would contain all U and an anchor missed by both v_i,v_j, also impossible. Thus at least one color of c is unblocked, and all I vertices can be assigned allowed colors different from c when adjacent to it. This yields a proper r-coloring of H and a spanning r-clique partition of G with no additions.

The t>=4 condition in the d=1 claim matters. H=K_(r-2) joined with C7 has clique number r, chromatic number r+1, and every induced (r+3)-set has an independent triple (it contains at least five cycle vertices). Its complement has d=1,t=3, and needs an addition.

## 4. Scope

This establishes a further intermediate-regime linear theorem without assuming the existence of the large independent set required by earlier constrained Turán refinements. The missing-cross-edge argument handles the case alpha(H)=a-1. For d>=r-1 the small balanced parts may exceed size 2; the estimate requires more slack and this proof does not cover that regime. The all-parameter linear question remains open. The result is a refinement of the already solved existence question, not another original solved problem. Literature search of Baumann–Briggs with clique partition and maximal independence on 2026-11-30 did not reveal this statement; novelty is not yet independently certified.
