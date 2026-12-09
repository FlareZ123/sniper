# Degree-optimal bipartite layer-sum counterexamples and linear information loss

Agent 36, 30 November 2026. New companion theorem. Analytic proof; independent review and external novelty adjudication remain open.

## Theorem

For every k>=1, there are connected simple bipartite graphs P_k,Z_k on 20k vertices, of maximum degree three, with the same ten independent equitable layers of size 2k, the same fixed quotient matrix, and the same isomorphism type (perfect matching or empty) for every individual block between layers. The layers are orbits of a C_2 x C_k automorphism group. Nevertheless

    gamma_b(P_k)=2k,       gamma_b(Z_k)=0.

The zero function is the only balanced domination function on Z_k. On P_k there are exactly 3^k+2^(k+1) balanced domination functions: 2^k of weight 2k, 2^k of weight -2k, and 3^k of weight zero. Here a balanced domination function (BDF) is f in {-1,0,1}^{V(G)} with (I+A)f=0, and gamma_b is the maximum total weight.

The common bounded integral layer-sum equations have 2k+1 solutions, attaining weight 2k on both graphs. Any estimator depending only on those data therefore has additive error at least k=n/20 on one graph in the pair. Maximum degree three is optimal: every graph of maximum degree at most two has balanced domination number zero.

## 1. Construction

Let B be the bipartite graph with parts {0,1,2,3} and {4,5,6,7,8,9} and edges

    04,05,06,14,15,16,24,25,27,36,38,39.

The corresponding four biadjacency rows, read in column order 4,...,9, are 111000,111000,110100,001011. Let N_P={16} and N_Z={15}.

For N equal to either signing, define G_N(k) on vertices (v,e,j), v in V(B), e in Z/2Z, j in Z/kZ. For every edge uv other than 24 use the matching

    (u,e,j)(v,e+1_{uv in N},j).

For 24 instead use (2,e,j)(4,e,j+1). Set P_k=G_NP(k), Z_k=G_NZ(k).

These are simple bipartite graphs, with degrees inherited from B: vertices 0,...,6 have degree three and vertices 7,8,9 have degree one. The ten layers L_v={(v,e,j)} are independent, have size 2k, and each base edge induces exactly one perfect matching. The common quotient for I+A is M=I+A(B). Translation in e and j gives the stated automorphism group and orbit layers.

Connectedness follows directly from lifted walks. The cycle 2-4-0-5-2 has fiber increment (0,1). For N_P, the cycle 0-6-1-4-0 has increment (1,0); for N_Z, use 0-5-1-4-0. These generate C_2 x C_k, and B is connected. Thus all fibers, and hence the whole graph, are connected.

## 2. Sum/difference equations

Write x_v(j)=f(v,0,j), y_v(j)=f(v,1,j), s=x+y and t=x-y. Let T be cyclic shift, (Ta)(j)=a(j+1). The closed-neighborhood equations split exactly into an unsigned system for s and an N-signed system for t. Only the edge 24 has shift T in row 2 and T^{-1} in row 4. In all systems the leaf equations and row 3 give

    z_7=-z_2,       z_8=z_9=-z_3,       z_6=z_3.

The splitting is reversible because x=(s+t)/2 and y=(s-t)/2.

### Unsigned system

Put a=s_2 and d=s_3=s_6. Rows 6,4,5 give

    s_1=-s_0-2d,
    s_4=2d-T^{-1}a,       s_5=2d-a.

Rows 0 and 1 then give s_0=s_1=-d and 4d=a+T^{-1}a. Row 2 gives a=(T+I)d. Combining them gives

    (2I-T-T^{-1})d=0.

Taking the real inner product with d gives sum_j(d(j+1)-d(j))^2=0. Thus d is constant. Substitution proves that every unsigned solution is a constant sequence s=lambda q, where

    q=(1,1,-2,-1,0,0,-1,2,1,1),       sum q_v=2.

This also proves that the ordinary quotient kernel is exactly span(q), without numerical rank assumptions.

### Zero signing N_Z={15}

For a signed solution z put a=z_2, d=z_3=z_6. Rows 6,4,5 give

    z_1=-z_0-2d,
    z_4=2d-T^{-1}a,
    z_5=-2z_0-2d-a.

The remaining rows 0,1,2 respectively give

    z_0=d-a-T^{-1}a,
    z_0=-3d-a+T^{-1}a,
    z_0=Td-a-d.

The first two imply a=2Td. Substitution into the first and third gives z_0=-d-2Td=-d-Td. Since T is invertible, d=0. Then a and every other coordinate vanish. The signed system is nonsingular for every k.

Consequently every real kernel function on Z_k is x=y=lambda q/2. For a ternary function, s_0=lambda is an integer and |s_2|=2|lambda|<=2, so lambda is -1,0 or 1. But x_0=lambda/2 must itself be an integer. Thus lambda=0, proving uniqueness of the zero BDF.

### Positive signing N_P={16}

For a signed solution z put a=z_2, d=z_3=z_6 and w=z_0+d. Rows 6,4,5 give

    z_1=z_0+2d,
    z_4=-2w-T^{-1}a,       z_5=-2w-a.

Rows 0 and 2 give the two remaining constraints

    3w+a+T^{-1}a=0,       (T+I)w=-a.                 (*)

If a=0, these force w=0 and hence

    z(j)=mu_j r,       r=(1,-1,0,-1,0,0,-1,0,1,1),

with arbitrary real coefficients mu_j. The edge 24 joins two zero coordinates of r, so different mu_j are genuinely independent.

## 3. Complete ternary classification on P_k

The unsigned analysis gives s=lambda q with constant lambda. Since s is integral and its coordinates lie in [-2,2], lambda is -1,0 or 1.

If lambda=1 or -1, the coordinate s_2=-2lambda forces both sheet values at vertex 2 to be equal, so t_2=0. Apply (*) with z=t: t(j)=mu_j r. At each j, integrality at coordinate 0 forces mu_j odd; the ternary bounds force mu_j=1 or -1. Conversely either choice is valid independently at every j.

If lambda=0, then y=-x. Apply the positive signed equations directly to the ternary integer vector z=x=t/2. In the first equation of (*), a+T^{-1}a lies between -2 and 2, whereas 3w is a multiple of three. Hence w=0 and a+T^{-1}a=0. The second equation then gives a=0. Therefore x(j)=c_j r with c_j in {-1,0,1}, independently for every j.

Thus all BDFs are exactly

    x_v(j)=(lambda q_v+mu_j r_v)/2,
    y_v(j)=(lambda q_v-mu_j r_v)/2,

where lambda=1 or -1 allows arbitrary mu_j in {-1,1}, and lambda=0 allows arbitrary mu_j in {-2,0,2}. Their total weight is 2k lambda. This proves the exact count and gamma_b(P_k)=2k.

The bounded ternary argument is necessary: the unrestricted positive real kernel has additional sixth-root modes when 6 divides k, but (*) proves that none of those modes survives the ternary constraints. No assertion about real nullity is used to count BDFs.

## 4. Quotient information and optimal degree

An aggregate layer-sum vector is an integral vector s_bar=lambda_bar q with |s_bar_v|<=2k. These conditions are equivalent to lambda_bar an integer in [-k,k]. The objective is 2lambda_bar. Thus the quotient relaxation has exactly 2k+1 solutions and optimum 2k in both graphs, while true optima are zero and 2k. If an estimator returns the common value b, then max(|b|,|b-2k|)>=k.

Every maximum-degree-two graph is a disjoint union of paths, cycles and isolated vertices. On a cycle, summing the BDF equations gives 3 sum f=0. On a path, summing gives 3 sum f=f(first)+f(last); the right side is between -2 and 2, whereas the left side is an integer multiple of three. Therefore the weight is zero. Isolated vertices also have label zero. Hence no graph of maximum degree at most two has positive gamma_b, so degree three is the sharp threshold for these examples.

## 5. Companion with every layer of size two

Take k disjoint copies of a chosen 20-vertex base lift. Between consecutive copies j and j+1, on each sheet e attach a new hub h to leaf (8,e)_j and leaf (9,e)_{j+1}, and attach a pendant path h-u-v. Its equations give h=0, u=-(a+b), v=a+b, where a,b are the two old port values. Old equations are unchanged; new total weight is zero.

For the positive graphs choose the two base maximizing functions with alternating sheet orientations. Adjacent port vectors are then (1,0) and (0,1), so a+b=1 on both sheets, giving a valid extension with h=0,u=-1,v=1. The zero graph permits only the zero restriction and extension. Upper bounds follow by restricting any BDF to the old copies and adding their weights.

The resulting connected pair is bipartite and subcubic: old attachment vertices were leaves; new degrees are three, two and one. It has 26k-6 vertices and 13k-3 independent layers of size two, with identical quotient data and exact optima 2k and zero. Simultaneous sheet exchange gives those layers as actual automorphism orbits. This proves unbounded information loss even when layer size is fixed at two.
