# Exact generalized-Kneser threshold for k=5, t=2

Agent 5, 2026-11-30. Candidate finite companion to Question 6.2; independent review and external novelty pending.

**Theorem.** For every integer n>10, the scramble number and gonality of G_2(n,5) equal C(n,5)-C(n-2,3) if and only if n>=12. Both are strictly smaller at n=11. In particular sn=gon=672 at the critical order n=12.

The new ingredient is a weighted spectral certificate for the residual common nonneighbors of a fixed connected component. Its exact verification decomposes the Boolean subset spaces of the cells determined by that component; the largest rational block is 40 by 40. There is no floating-point or optimization-solver dependency.

## 1. Independence, spectral gaps and egg sizes

Wilson's exact t-intersecting theorem gives alpha=C(n-2,3) for n>=12. Write N=C(n,5), T=N-alpha. The vertex-cover divisor gives sn<=gon<=T. For n=11 the family of 5-sets meeting a fixed 4-set in at least 3 points is 2-intersecting and has size 4*C(7,2)+C(7,1)=91>84=C(9,3). Thus both invariants are strictly below the star target. All graphs here are connected, since they contain the connected ordinary Kneser graph on the same vertices.

For the adjacency matrix A=A0+A1, with Ai indicating intersection i, its action on the nested incidence-indicator spaces gives the following eigenvalues, as in the k=4,t=2 companion (replace 4 by 5). On the orthogonal difference of levels j and j-1,

    lambda_j=(-1)^j[C(n-5-j,5-j)+5*C(n-5-j,4-j)-j*C(n-4-j,5-j)], 1<=j<=5.

This follows by applying A to the indicator of containment of a fixed j-set S: the result depends only on |S intersection X|, is zero for intersections >=2, and the coefficient of C(|S intersection X|,j) is the displayed eigenvalue. The degree is d=C(n-5,5)+5*C(n-5,4). Put g=d-max_j lambda_j. Constant/orthogonal decomposition gives |boundary U|>=g*u*(1-u/N) for |U|=u. It increases up to u=N/2. Exact values:

| n | N | alpha | d | g | egg size q |
|---:|---:|---:|---:|---:|---:|
|12|792|120|196|176|4|
|13|1287|165|406|381|3|
|14|2002|220|756|728|3|
|15|3003|286|1302|1274|3|
|16|4368|364|2112|2072|2|

The connected-q-vertex scramble has egg-cut at least T in each row, by g*q*(N-q)>=N*T. In the last row the two-vertex cut also has boundary at least 2d-2=4222>T=4004. At n=17 the degree is 3267>N/2=3094, and the strict degree-majority property propagates to all larger n by the one-new-point hypergeometric coupling. The edge scramble then has order T by the min-degree cut argument in the finite median theorem.

It remains only to prove that every family of alpha+1 vertices contains a connected q-vertex subset in the first four rows.

## 2. Weighted residual certificate

Suppose such a family F exists with every component of size at most q-1. It is not independent by Wilson. At n=12 choose a triangle component if one exists, otherwise a path of three vertices if one exists, otherwise an edge component. At n=13,14,15 choose an edge component. Denote the selected component by C. Every other member of F is a common nonneighbor of its vertices. Let R be the full family of 5-sets meeting every member of C in at least two points; none of C belongs to R because C is connected and nontrivial. Let m=|F minus C|=L, where L=alpha+1-|C|>0.

On R, let W=w*A0+A1, with w negative, and let P=W+D*I. We choose the following rational parameters:

| n | w | D |
|---:|---:|---:|
|12|-13/5|189/10|
|13|-2|34|
|14|-7/5|56|
|15|-1|84|

Set s=2 if C is a triangle, s=4/3 if it is a path, s=1 if it is an edge. By the choice of C, every component of F minus C has at most three vertices, at most three edges in the triangle case and at most two edges in the path case, or at most two vertices and one edge in the edge case. Since all edge weights are at most 1, the indicator x of F minus C has x^T W x<=s*m. In particular x^T P x<=(D+s)m.

The exact finite certificate below proves that

    P - ((D+s)/L) J is positive definite on R.                 (1)

Here J is the all-ones matrix. Hence x^T P x>((D+s)/L)m^2, which contradicts m=L. This proves the hitting bound. The full 2-star is independent and attains size alpha, so the hitting number is exactly T. Combined with the cuts and upper bound, this proves the theorem.

For completeness the finite certificate is described and independently replayable using only integer arithmetic. It checks all component types: choose one edge of C and relabel its endpoints to a fixed representative for intersection 0 or 1. For a three-vertex component, the third vertex is adjacent to at least one endpoint. Its membership counts in the four cells of the fixed edge completely determine its orbit under the edge's pointwise stabilizer (a product of symmetric groups). Enumerating all 5-sets and retaining one for each such count tuple covers every type, even if some types are isomorphic after permuting component vertices. This gives 2 edge types and 29 triple types at n=12, and two edge types at each later n.

## 3. Exact small-block decomposition of (1)

Partition the ground set into the 2^|C| membership cells determined by C, of sizes m_i. A residual vertex has type p=(p_i), with sum p_i=5 and sum of p_i over cells belonging to each component vertex at least 2. Within each type all choices of subsets of the indicated cell sizes are allowed.

Here is a self-contained harmonic decomposition justifying the integer block calculation. For a cell of size M, let V_a be real functions on its a-subsets with counting inner product. The up operator U from V_a to V_{a+1} sums over contained a-subsets; its adjoint Dn sums over supersets. Counting terms gives Dn U-U Dn=(M-2a)I on V_a. Let H_j=ker(Dn:V_j->V_{j-1}), with H_0=V_0. For h in H_j, the incidence lift L_{j,p}h(P)=sum_{J subset P,|J|=j}h(J) equals U^{p-j}h/(p-j)!. The commutator gives by induction

    Dn U^a h=a(M-2j-a+1)U^{a-1}h.

Consequently its squared norm is C(M-2j,p-j)||h||^2 for j<=p<=M-j, and the lift is zero beyond that interval. Different j lifts are orthogonal by moving powers of U across the inner product and applying Dn. For j<=M/2, U:V_{j-1}->V_j is injective by the commutator identity, so dim H_j=C(M,j)-C(M,j-1). Summing those dimensions through min(p,M-p) gives C(M,p). These lifts therefore give an orthogonal decomposition of V_p.

For local p-subsets P and q-subsets Q, use the generating kernel z^{|P intersection Q|}. Applied to L_{j,q}h, the resulting function on P has multiplier on L_{j,p}h given by the top binomial finite difference

    a_l(M,p,q,j)=sum_{b=0}^j (-1)^(j-b) C(j,b) C(p-b,l-b) C(M-p-j+b,q-j-l+b)

for the coefficient of z^l. To see this, expand the lift and fix a j-subset J, writing b=|J intersection P|. The sum over Q containing J at intersection size l with P is C(p-b,l-b) C(M-p-j+b,q-j-l+b). Expand this function of b in the binomial basis C(b,a). The terms of degrees a<j vanish after summing h(J) against C(|P intersection J|,a), since every sum over J containing a fixed a-set vanishes by harmonicity. The degree j coefficient is the stated alternating finite difference. Invalid binomial arguments give zero. This argument also gives zero output for inadmissible p because the corresponding lift is zero.

Take products across cells. For each harmonic multi-index j=(j_i), retain the types p with j_i<=min(p_i,m_i-p_i). Choose orthonormal bases of H_{j_i} and their tensor products; for each such tensor, all retained types form an invariant block, and distinct tensors or indices give orthogonal blocks. Let

    d_p=product_i C(m_i-2j_i,p_i-j_i).

These are the squared norms of the corresponding type lifts. For p,q in this block, let b_0(p,q),b_1(p,q) be the coefficients of z^0,z^1 in product_i sum_l a_l(m_i,p_i,q_i,j_i) z^l. They are the matrices of A0,A1 in the unnormalized incidence-lift bases. The symmetric matrix of the quadratic form of P in that basis is

    B_pq=d_p*[w*b_0(p,q)+b_1(p,q)+D*1_{p=q}].

For the all-zero harmonic index, the lifts are constant on each type and d_p is the number of vertices of that type. Thus the J contribution is d_p*d_q. In any nonzero harmonic index every type lift has total sum zero, so J contributes zero. Therefore (1) is equivalent to positive definiteness of the displayed blocks after subtracting (D+s)*d_p*d_q/L in the all-zero index.

The companion program constructs each block using these formulas, clears rational denominators by a positive integer scale, and checks its symmetry and positive definiteness by Sylvester's criterion. It computes all successive leading principal determinants by the exact fraction-free Bareiss recurrence; every pivot is strictly positive and every division is checked exact. No approximate eigenvalues or tolerances occur.

Exact output:

    12 component types 31 positive definite blocks 494 largest block 40
    13 component types 2 positive definite blocks 40 largest block 9
    14 component types 2 positive definite blocks 40 largest block 9
    15 component types 2 positive definite blocks 40 largest block 9
    All exact hitting, egg-cut, and endpoint inequalities passed.

This is a computer-assisted finite theorem, not an independently reviewed or externally novel original-problem solution. The block method can be used for other fixed low-t thresholds, provided actual rational certificates are found; no claim is made for k>=6.
