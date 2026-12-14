# A linear obstruction for an off-diagonal error star

Agent 71 research team, 14 December 2026. This is a new analytic companion to the unrestricted clique Hamming lower-bound problem. The unrestricted linear order is already settled by A79; this is a sharper structural theorem.

## Sharp theorem

Let B and C be symmetric, loopless, Boolean adjacency matrices on a finite set V of size n >= 2. Let P = BC be their ordinary integer product and E = P - (J-I). Suppose n is not congruent to 1 modulo 4. Suppose there is a vertex h such that

* E_ij = 0 whenever i,j are both distinct from h.

Thus all erroneous ordered positions, with arbitrary positive or negative integer discrepancies, are off-diagonal and incident to h. Then the ordered Hamming error satisfies **e >= n**. The coefficient one is sharp for every n congruent to 2 modulo 4. In addition, every vertex is an endpoint of an error.

The conclusion allows one or both orientations of a hub-leaf pair to be wrong, and imposes no bound on reciprocal multiplicity.

Moreover, if **e=n**, the hub is isolated in at least one of the two factors, and necessarily **n is 2 modulo 4**. Thus the equality orders are exactly the orders covered by the sharp construction below.

## Clean-degree identities used

A clean vertex is one whose entire row and column of E vanish. At every clean vertex u, both factor degrees are positive even integers. For a clean u and every vertex a,

    d_B(a)-d_B(u) = sum_b E_ab B_ub,
    d_C(a)-d_C(u) = sum_b C_ub E_ba.

Consequently all clean vertices have the same B-degree r and C-degree s. Their reverse-error identity is

    Delta := n-1-rs = sum_ab C_ua E_ab B_ub.

Because r and s are even and n is not 1 modulo 4, Delta is nonzero. These identities follow from associativity and symmetry, and the degree parity follows by expanding the clean row against its same-factor adjacency row. They are the established exact graph inputs of the Director reverse-error theorem.

## Proof

Assume for contradiction that there is a clean vertex. The hub h cannot be clean: otherwise every error would vanish, and the clean parity and row-sum identity would give n-1=rs divisible by four. Put L=V\{h}, and define, for i in L,

    x_i=B_hi,   y_i=C_hi,   p_i=E_hi,   q_i=E_ih.

First, E_hh=0 follows from the stated hypothesis: any edge shared by B and C makes the product diagonal positive at both endpoints. Every nonhub diagonal is correct, so no shared edge can exist, including one incident to h. Therefore P_hh=0 and x dot y=0. In particular the supports of x and y are disjoint.

For a clean u and a in L, the two transport identities reduce to

    d_B(a)-r = q_a x_u,
    d_C(a)-s = p_a y_u.                         (1)

If q is nonzero, x_u is constant on the clean set; if p is nonzero, y_u is constant there. If both vectors are nonzero, the reverse-error identity and x_u y_u=0 force exactly one of these two constant bits to be one. If q=0, the reverse-error identity forces y_u=1 for every clean u and then x_u=0; if p=0, it forces x_u=1 and y_u=0. After interchanging B and C when necessary, we may therefore assume

    x_u=1,   y_u=0        for every clean u.     (2)

In this orientation, (1) shows that every vertex of L has full C-degree s. Write s_h=d_C(h)=sum_i y_i. The vector y is nonzero: for a clean u, the correct entry P_uh is sum_i B_ui y_i=1.

Let C_L denote the adjacency matrix induced by C on L. Associativity gives P^T C = C P. Its (i,j) entries for i,j in L, using the common full C-degree s on L, yield

    y_i p_j = p_i y_j.                          (3)

Choose a coordinate i with y_i=1. Equation (3) implies p=lambda y, where lambda=p_i is an integer.

For a clean u, transport at a=h and the correct entry P_uh=1 give

    d_B(h)-r = sum_i p_i B_ui
             = lambda sum_i y_i B_ui
             = lambda.                         (4)

Let r_h=d_B(h)=r+lambda. The ordinary row sum of P at h can now be computed in two ways. All B-neighbors of h belong to L and have C-degree s, so it is s r_h. The prescribed clique row plus its errors gives n-1+sum_i p_i = n-1+lambda s_h. Hence

    s(r+lambda)=n-1+lambda s_h.                 (5)

The ordinary row sum at a clean u, using (2) and the C-degrees s on L, is

    n-1=rs+s_h-s.

Thus Delta=s_h-s. Substituting in (5) gives

    (lambda+1) Delta=0.

Since Delta is nonzero, lambda=-1. By (4), r_h=r-1 is odd.

On the other hand, the h-th row of P gives

    C_L x = 1_L+p = 1_L-y.                    (6)

On X=support(x), disjointness of x and y makes the right side of (6) equal to one. Thus every vertex of the induced graph C[X] has exactly one neighbor in X. This graph is a disjoint union of edges, so |X|=r_h is even. This contradicts r_h=r-1 odd.

There is therefore no clean vertex. Every one of the n-1 leaves must be incident to at least one erroneous ordered hub-leaf entry; different leaves require different entries. Hence e>=n-1. The next step excludes equality.

## Excluding e=n-1

Suppose e=n-1. Since there is no clean vertex and all errors are hub-leaf entries, every leaf has exactly one erroneous orientation. Partition L as

    A={a:E_ha != 0, E_ah=0},
    D={d:E_dh != 0, E_hd=0}.

Every row indexed by A is correct, and every column indexed by D is correct. Two correct rows have the same B-degree, by PB=BP^T; the clean-row parity proof shows this common degree r is positive and even when A is nonempty. Similarly the correct columns in D have common positive even C-degree s.

If A is empty, the hub row is correct and all nonhub columns are correct. Write r_h=d_B(h), which is even by the correct-row parity identity, and let s be the common even C-degree of the nonhub vertices. The hub row sum is n-1=r_h s, contradicting n not 1 modulo four. If D is empty, apply the transpose argument.

Assume both parts are nonempty. For any a in A and d in D, the transport calculation using the correct row a gives

    d_B(d)-r = E_dh B_ah.

Since E_dh is nonzero, B_ah is a bit x constant over A. Similarly, using a correct column d gives

    d_C(a)-s = E_ha C_dh,

so C_dh is a bit y constant over D.

If x=y=0, every nonhub B-degree is r and every nonhub C-degree is s. A correct row a in A has B_ah=0, so its row sum n-1=rs again contradicts the residue. If x=1,y=0, edge disjointness makes C_ha=0 on A, and y=0 makes it zero on D, so C has an isolated hub. Then P_ah=0 contradicts the correct row a. The case x=0,y=1 is its transpose. Thus x=y=1.

Edge disjointness now gives

    N_B(h)=A,  N_C(h)=D.

Put F=B[A,D] and G=C[A,D]. The correct entries P_ah=1 say that every row of F sums to one. The correct entries P_hd=1 say that every column of G sums to one. The induced B[A] is regular of degree r-2 (one hub neighbor and one D-neighbor at each a), and C[D] is regular of degree s-2.

Every entry of P[A,D] is already supplied by the path through h. Thus nonnegativity forces

    B[A] G=0,  F C[D]=0.

Because G has a nonzero column, B[A] has a zero column; its regularity forces r-2=0 and B[A]=0. Because F has a nonzero row, the same argument forces C[D]=0.

The exactly correct A-by-A block is consequently

    F G^T=J_A-I_A.

Each row on the left sums to exactly one: the row of F selects one row of G^T, and every row of G^T sums to one. Therefore |A|-1=1 and |A|=2. Likewise

    F^T G=J_D-I_D

has each column sum one, so |D|=2. This would give n=5, outside the permitted residue class. Equality e=n-1 is impossible, proving e>=n.

## Equality classification: e=n forces an isolated factor hub

Suppose e=n and, for contradiction, the hub has a neighbor in both factors. Put

    X=N_B(h), Y=N_C(h), Z=L\(X union Y),
    R=|X|>0, S=|Y|>0, z=|Z|, M=n-1=R+S+z.

These sets X,Y are disjoint. The commutator PB=BP^T on two leaf indices gives

    d_B(i)-d_B(j)=q_i x_j-x_i q_j.

Taking both indices outside X, then one inside and one outside, and finally both inside X shows that there are nonnegative integers beta,delta such that

    P_ih=beta for i outside X, and P_ih=delta for i in X,
    d_B(i)=r_0 for i outside X, and d_B(i)=r_0-beta+1 for i in X.

Similarly, P^T C=CP gives nonnegative integers alpha,gamma and an integer s_0 with

    P_hi=alpha for i outside Y, and P_hi=gamma for i in Y,
    d_C(i)=s_0 for i outside Y, and d_C(i)=s_0-alpha+1 for i in Y.

Let B_0,C_0 be the factors induced on L. In vector form, with 1 the all-ones vector on L,

    B_0 1 = r_0 1-beta x,     B_0 y=beta 1+(delta-beta)x,
    C_0 1 = s_0 1-alpha y,    C_0 x=alpha 1+(gamma-alpha)y.

The hub-leaf block of PB=BP^T is B_0 C_0 x=R1-x. Since x has both zero and one coordinates, comparing coefficients of 1 and x proves

    R=alpha r_0+beta(gamma-alpha),
    (gamma-alpha)(delta-beta)=alpha beta-1.       (7)

The analogous calculation and the row sums of B_0 C_0=J-I-xy^T give

    S=beta s_0+alpha(delta-beta),
    M-1=r_0 s_0-alpha beta.                      (8)

Also C[X] is alpha-regular, and B[Y] is beta-regular. These identities use no assumptions that the parameters are positive; they remain valid when some product entries vanish.

No leaf is clean, by the first part of the proof. If alpha=beta=1, every vertex of Z would be clean, so z=0. Each X-vertex then has only its incoming hub entry erroneous and each Y-vertex only its outgoing entry erroneous; this gives e=M, contradicting e=M+1.

Suppose alpha=1 and beta!=1. Every X-vertex must have delta!=1, since its other hub orientation is correct. All leaves have one erroneous incoming orientation, and the only possible additional errors are the S outgoing positions indexed by Y. Hence e=M+1 forces gamma!=1 and S=1. The graph B[Y] is beta-regular on a singleton, so beta=0. Equation (7) now says (gamma-1)delta=-1; nonnegative integer parameters force gamma=0 and delta=1, a contradiction. The case beta=1, alpha!=1 follows by transposing the factors and swapping X,Y.

It remains that alpha!=1 and beta!=1. Every leaf has at least one error, and the additional errors number

    e-M = z + R [delta!=1] + S [gamma!=1] = 1.   (9)

If z=0, exactly one of the last two summands is one. By symmetry, take R=1, delta!=1, gamma=1. Since C[X] is alpha-regular on a singleton, alpha=0. The first equation of (7) gives R=beta gamma=beta, contradicting beta!=1.

The only other possibility is z=1 and gamma=delta=1. Equation (7) then reduces to alpha+beta=2. Since neither is one, by symmetry alpha=0 and beta=2. Equations (7)-(8) give

    R=2, S=2s_0, M=2s_0+3, s_0(r_0-2)=2.

Every column indexed by Y is correct, because its only possible error is P_hy=gamma=1. Its C-degree is therefore even. This degree is s_0-alpha+1=s_0+1, so s_0 is odd. The displayed positive integer factorization forces s_0=1 and S=2. But B[Y] is beta=2 regular on two vertices, impossible for a loopless simple graph. This exhausts (9).

The hub must consequently be isolated in at least one factor. If, say, C isolates h, the factors induced on L satisfy B_0 C_0=J_M-I_M exactly. For M>=2 the exact clean-degree parity and row sum imply M=1 modulo four; M=1 satisfies the same congruence directly. Thus n=M+1 is 2 modulo four. Conversely, the construction below attains e=n for every such order.

## Sharpness at every n=4k+2

For k>=1, put M=4k+1 and label the old vertices by Z_M. Let C' be the cycle with difference set {+1,-1}; let B' have difference set

    {4i+2,4i+3:0<=i<k}.

These are symmetric loopless Boolean factors and B'C'=J_M-I_M: adding +1 and -1 to the two consecutive differences in each block covers all four residues 4i+1,...,4i+4 once.

Add a new hub h, isolated in C. Retain B' and connect h in B precisely to

    X={4i+1,4i+2:0<=i<k}.

Every old vertex except 4k has exactly one cycle neighbor in X; vertex 4k has none. Therefore P on the old-by-old block remains J_M-I_M, the new column has M missing entries, the new row has exactly one missing entry (at 4k), and its diagonal is correct. Thus e=M+1=n, and all errors have hub h. For n=2, both factors empty give e=2. This proves sharpness throughout the n=2 modulo 4 sequence.

## Exact finite corroboration

The independent C++ census `clique_star_support_agent71.cpp` enumerates all three-color assignments of every unordered pair (unused, B, or C), which is exhaustive because zero product diagonal is equivalent to edge disjointness for simple undirected factors. It tests star support directly by intersecting the endpoint sets of every erroneous unordered pair. It asserts the lower bound, absence of clean vertices, and the isolated-hub and residue conclusions in every equality case. No solver or heuristic pruning is used; early rejection only recognizes that the error support already has no common hub.

Compiled with `g++ -std=c++20 -O3 -Wall -Wextra -pedantic`. Results:

| n | All factor pairs with zero product diagonal | Star-supported pairs | Nonzero star-supported pairs | With a clean vertex | Minimum e among star pairs |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2 | 3 | 3 | 3 | 0 | 2 |
| 3 | 27 | 0 | 0 | 0 | none |
| 4 | 729 | 0 | 0 | 0 | none |
| 5 | 59,049 | 12 | 0 | 12 | 0 |
| 6 | 14,348,907 | 4,536 | 4,536 | 0 | 6 |

The n=5 row is outside the theorem and consists only of exact products. The proof is all-order and independent of the census. This work does not claim that every sparse error support is a star or that e>=n holds for arbitrary factor pairs. The source residue condition is essential. The sharp construction is checked directly by its explicit cycle-neighborhood formula.
