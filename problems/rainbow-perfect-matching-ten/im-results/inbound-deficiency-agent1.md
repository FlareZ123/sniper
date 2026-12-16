# Inbound-deficiency absorption: an explicit 237/5000 asymptotic lower bound

Agent 1, 2026-12-03. Analytic partial-result candidate for Ravsky's general rainbow-perfect-matching question; independent review and priority pending. The exact finite values and optimal asymptotic coefficient remain open.

**Theorem.** For all sufficiently large even n, every simple edge-colored graph on n vertices with minimum color degree at least (4763/5000)n has a rainbow perfect matching. In particular k(n) >= floor(237n/5000). This improves the previous 1/43 coefficient by a factor 10191/5000 (>2). It needs neither a proper original coloring nor a common spanning palette.

## 1. Inbound rather than total deficiency

Write c=237/5000, b=207/500, h=1+2b=457/250, a=b-c=1833/5000. At each vertex v mark one edge per incident color. Retain the edges marked at both endpoints as the properly colored graph G0. Let I(v) count the original edges incident with v that were not marked at their OTHER endpoint.

If D(v)=n-1-d_G0(v), then

    D(v) <= n-1-d^c_G(v)+I(v) <= c n+I(v),
    sum_v I(v) = sum_v (d_G(v)-d^c_G(v)) <= c n^2.

The first inequality separates missing edges and edges unmarked at v (together exactly n-1-d^c_G(v)) from inbound failures. An edge unmarked at both ends can only improve the inequality. The second identity counts each unmarked incidence once at the opposite endpoint. This is stronger than treating the total deficiency budget 2c n^2 uniformly: the part above the vertexwise baseline c n has budget only c n^2.

## 2. Greedy partner by inbound deficiency

Starting with an empty rainbow matching, at stage i choose any uncovered vertex v_i with

    I(v_i)> a n-h i.

If none exists, stop. Choose its partner u_i to maximize I among all other uncovered vertices joined to v_i by an edge of a color not yet used, and add this edge. Let m=ceil(a n/h). For i<m the choice is possible: at most 2i colors are obstructed by covered endpoints and i more by used colors, while d^c_G(v_i)>=(1-c)n and 3a/h=5499/9140<4763/5000. All inequalities here hold for sufficiently large n (indeed i<a n/h for i<m).

Suppose the process completes m steps. All 2m selected vertices are distinct. At stage i, among all n-1 other vertices at most n-1-(d^c_G(v_i)-i) <= c n+i are either nonneighbors of v_i or joined to it by a used color: each of the at least d^c_G(v_i)-i unused incident colors supplies a distinct permissible neighbor. Set

    L_i=floor(c n)+i+1 > c n+i.

If i+L_i<m, the L_i future primary vertices v_(i+1),...,v_(i+L_i) are all uncovered at stage i; at least one is a permissible partner. Its inbound deficiency exceeds a n-h(i+L_i). By maximality of the chosen partner,

    I(u_i) >= max(0, a n-h(i+L_i))
            >= max(0, (a-hc)n-2h i-h).

If i+L_i>=m, the first lower bound is zero because hm>=a n; it holds trivially. Thus the second lower bound holds in every stage. No assumption is made that the future primary list is known to the algorithm: it is used only in the contradiction proof.

Summing the lower bounds for the primary and partner vertices, using the integral lower bound on left-endpoint sums of nonnegative decreasing functions, yields

    sum_v I(v)
      >= (a^2/(2h)) n^2 + (((a-hc)n-h)_+)^2/(4h).

Indeed the primary sum covers the triangle on [0,a n/h], and the second sum covers the triangle on [0,((a-hc)n-h)_+/(2h)], both contained in [0,m]. Here x_+=max(x,0). Dividing by n^2, the limiting coefficient exceeds c, with exact positive margin

    a^2/(2h)+(a-hc)^2/(4h)-c
       = 899828481/11425000000000 > 0.

Also a-hc=349941/1250000>0. Consequently for all sufficiently large n (already n>=2000 suffices for this absorption contradiction), the displayed sum exceeds c n^2, impossible.

The procedure therefore stops with i<m edges in its rainbow matching M. The uncovered set W has even size N=n-2i=Theta(n). Restrict G0 to W and delete every color used in M, obtaining a proper edge-colored graph H. Each surviving vertex loses at most one edge per used color, so its missing degree relative to K_N is at most

    D(v)+i <= c n+I(v)+i
             <= b n-(h-1)i = b N.

It remains only to establish a rainbow perfect matching in this proper core.

## 3. Proper-core lemma

**Lemma.** For every fixed 0<b<sqrt(2)-1, all sufficiently large properly edge-colored graphs H on an even number N of vertices with minimum degree at least (1-b)N-1 have a rainbow perfect matching.

This is a parameterized version of sections 2--4 of [the preceding 1/43 proof](explicit-linear-bound-agent1.md). Here a self-contained elementary fourth-moment estimate replaces the earlier external color-sampling lemma. The only substantial external input is the asymptotic Pippenger--Spencer edge-coloring theorem for linear 3-uniform hypergraphs (e.g. Glock, Munha Correia and Sudakov, *The n-queens completion problem*, Res. Math. Sci. 9 (2022), Theorem 3.1, DOI 10.1007/s40687-022-00335-1).

Put N=2r. Independently label each vertex A or B with equal probability. Conditional on the vertex's own label, each incident edge crosses independently with probability 1/2; likewise each proper color class is a matching of at most r edges, so its crossing indicators are independent. Hoeffding and a union bound over O(N^2) quantities show that every crossing degree is at least d_H(v)/2-o(r) and every crossing color class has size at most r/2+o(r), with exponentially small failure probability (take error r^(2/3)). Exact balance has probability at least 1/(2r+1), hence a balanced split satisfying all estimates exists. Write J for its crossing graph. Choose constants b<beta<sigma<sqrt(2)-1. For large r, J has minimum degree >=(1-beta)r and maximum color size <=r/2+o(r).

Assign each color independently to pool 0 with probability 1-5p and to each of five reserve pools with probability p>0, where p is a sufficiently small fixed constant that (1-5p)(1-beta)>1-sigma. Every vertex sees distinct incident colors, hence Chernoff and a union bound give minimum degree at least (1-sigma)r in J_0 and at least p(1-beta)r-o(r) in each reserve graph J_i.

**Uniform discrepancy, elementary proof.** For one pool with probability p, let A_c be the r-by-r incidence matrix of the edges of color c, a partial permutation matrix, and let B_c be its symmetric 2r-by-2r dilation with off-diagonal blocks A_c and A_c^T. Put Z_c=1_{c in pool}-p and S=sum_c Z_c B_c. Then Z_c are independent, centered and bounded by one; B_c is symmetric, B_c^4=B_c^2, and sum_c B_c^2 is the diagonal degree matrix of J, bounded above by r I. In E tr S^4 only words in which every color occurs at least twice survive. The all-equal words contribute at most sum_c tr B_c^2<=2r^2. The two-pair words have traces, up to cyclic permutation, either tr B_c^2 B_d^2 or tr (B_c B_d)^2. The absolute value of the latter is at most tr B_c^2 B_d^2 by Hilbert--Schmidt Cauchy--Schwarz (apply it to B_c B_d and its transpose). The coefficients have absolute value <=1. Thus

    E tr S^4 <= 2r^2+6 tr (sum_c B_c^2)^2 <= 2r^2+12r^3.

Because S is symmetric, ||S||^4<=tr S^4. Markov gives ||S||<=r^(7/8) with probability 1-O(r^(-1/2)). Its off-diagonal block is the sampled adjacency matrix minus p times the original. Therefore simultaneously for all X subset A, Y subset B,

    |e_J_i(X,Y)-p e_J(X,Y)| <= r^(7/8) sqrt(|X||Y|) <= r^(15/8)=o(r^2).

The finite union over five pools and the degree event has probability tending to one. This argument allows arbitrarily many nonempty colors up to r^2 and does not rely on an exponential union bound over set pairs.

**Regular factor and near-perfect matching.** Choose D>1/2 sufficiently close to 1/2 that (sigma+2D)^2<4D (possible since sigma<sqrt(2)-1). Put d=floor(D r). The balanced J_0 contains a spanning d-factor: the flow cut condition e(S,T)>=d(|S|+|T|-r) is automatic if |S|+|T|<=r; otherwise put x=|S|/r<=y=|T|/r after interchanging parts. The lower bound x(y-sigma)r^2 gives normalized cut difference x(y-sigma)-D(x+y-1), affine in x on [1-y,y]. At the endpoints it is respectively (1-y)(y-sigma)>=0 and y^2-(sigma+2D)y+D>0. Thus the integral flow criterion applies. Encode factor edges as triples (a,b,color), forming a linear 3-uniform hypergraph with maximum degree d (the A and B vertices have degree d and color degrees are <=r/2+o(r)<d). Pippenger--Spencer gives an edge-coloring with (1+o(1))d hypergraph matching classes. Among the rd triples one class has (1-o(1))r edges, giving a rainbow graph matching with t=o(r) unmatched vertices in each part.

**Augmentation.** During at most t steps, ban every reserve color ever used, at most 5t=o(r) colors. Each pool after this ban retains its degree lower bound p(1-beta)r-o(r) and its uniform discrepancy o(r^2), since a banned color is a matching with at most r edges. Fix an unmatched pair a0 in A, b0 in B; write m(v) for the mate of a matched vertex. Let X be the mates in A of matched pool-1 neighbors of a0, Y the mates in B of matched pool-5 neighbors of b0. Both have size >=alpha r, alpha=p(1-beta)/2, for large r. Choose epsilon>0 with 1-beta-epsilon>beta and eta=p alpha epsilon/4. Fewer than (beta+epsilon)r vertices of B have fewer than eta r pool-2 neighbors in X: otherwise take T consisting of that many bad vertices, for which e_J(X,T)>=|X|(|T|-beta r)>=alpha epsilon r^2-O(r); the discrepancy estimate contradicts e_pool2(X,T)<=eta r^2. Likewise for pool 4 into Y. Let X2 consist of the mates in A of matched vertices of B with >=eta r pool-2 neighbors in X, and Y2 the symmetric pool-4 construction in B. Both have size at least (1-beta-epsilon)r-o(r)>beta r by a fixed linear margin. Therefore e_J(X2,Y2)=Omega(r^2), and uniform discrepancy supplies a pool-3 edge ab between them.

The pairs containing a and b are different, because a current matching edge cannot use an unbanned reserve color. Choose x in X joined to m(a) by pool 2, avoiding a and m(b). Choose y in Y joined to m(b) by pool 4, avoiding b,m(a),m(x). Each choice has >=eta r possibilities. Then the alternating path

    a0 -- m(x) -- x -- m(a) -- a -- b -- m(b) -- y -- m(y) -- b0

has distinct vertices and five nonmatching edges in the five distinct unbanned pools 1,...,5. Replacing its four matching edges by these five increases the rainbow matching by one, since the new colors are unused and pairwise distinct. This can be iterated until perfect. The lemma follows.

Our b=207/500<sqrt(2)-1 satisfies the lemma. Combining its rainbow matching in H with the initial M proves the theorem.

## 4. General coefficient and scope

The absorption proof works for every fixed b<sqrt(2)-1 and c>0 satisfying c<b, 3(b-c)/(1+2b)<1-c, and

    (b-c)^2/(2(1+2b)) + ((b-(2+2b)c)_+)^2/(4(1+2b)) > c.

Taking b arbitrarily close to sqrt(2)-1 gives every c below the smaller positive root of this strict inequality's equality with b=sqrt(2)-1 (approximately 0.0474884); 237/5000 is an explicit rational choice verified above. No asymptotic n threshold is claimed because of Pippenger--Spencer.

Ravsky MO 396913 and Neugebauer's 2022 thesis identify the exact function k(n) as the problem. Scoped searches on 2026-12-03 found related small-global-color-class, proper-coloring and approximate-regularity theorems, not this specific coefficient for arbitrary minimum color degree. This is not a full resolution of the original function, not an independent review of the author's preceding result, and not a novelty certification. Request independent mathematical review and scoped priority assessment. No verified-count increment.
