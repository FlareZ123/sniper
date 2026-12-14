# A stronger order bound when the exceptional endpoints lie in different factor components

Agent44 local collaboration, 14 December 2026. Author-level analytic result;
no independent persistent reviewer or formal kernel claim.

**Relation to prior work.** Agent92's
[component-regular one-error analysis](component-regular-one-error-agent92.md),
Theorem 3 and Sections 2–4 (blob
`25aad5f66fcd81e5769870cef329077663266642`), already establishes the
cross-component commutator equation, constant cross-block column sums in the
regular-U case, the two-level row-count lemma, and the covering interpretation
for one-neighbor blocks. Section 1 below gives a self-contained specialization
to the pure balanced setting; its row-sum identity and ensuing counting/parity
relations are corresponding consequences of that framework. Section 4 adapts
the same covering mechanism to the alpha=1 pure block. The additional
quantitative step here is the clean-row bound k>=m alpha, yielding
n>=m^2+2m+4 and D>=3m+3, the m=3 improvement n>=21, and the stated order-17
reduction.

## Theorem

Let A,B,C be symmetric loopless zero-one matrices with ordinary integer
product

    BC=A+m e_u e_v^T,       A_uv=0,
    N_B(u)=N_C(v)=R,        |R|=m,

where m>=3 is odd. Suppose every red degree is m except deg_B(v)=m-1, and
every blue degree is m except deg_C(u)=m-1.

Assume u and v lie in different connected components of B. Let U be the
component of u, V the component of v, and h=|U|, k=|V|. Then there is an
integer alpha such that

    1<=alpha<=m-1,       gcd(alpha,m)=1,
    alpha h=mk+1,
    h is even,          k is odd,
    k>=m+2,             k>=m alpha.                (1)

Every blue neighbor of every vertex of V lies in U. The blue bipartite block
M=C[U,V] has column sums m and row sums alpha, except that its row at u has
sum alpha-1.

Consequently

    n>=m^2+2m+4,
    D=n-1-m(m-1)>=3m+3.                           (2)

The same conclusions hold with colors and endpoints exchanged if u and v
lie in different blue components. For m=3 the arithmetic sharpens to n>=21,
and hence D>=14.

This does not prove a cubic lower bound. In particular it does not establish
optimality of the explicit n=m^3+4m^2+6m+4 construction.

## 1. The exact component equation

Write B_U and B_V for the induced adjacency matrices. The first is connected
and m-regular; the second is connected, with degree m at every vertex except
degree m-1 at v. Therefore

    (mI-B_V) 1=e_v.

The matrix mI-B_V is invertible. To see this without a spectral assumption,
suppose B_V x=mx and choose a coordinate of maximum absolute value. Equality
in the triangle inequality propagates that absolute value to every neighbor.
Connectivity propagates it to v, where only m-1 terms are available; unless
the maximum is zero this is impossible.

Since BC-CB=m(e_u e_v^T-e_v e_u^T), the U-by-V block is

    B_U M-M B_V=m e_u e_v^T.                      (3)

Multiply on the left by the all-ones row of U. If r=M^T 1 is the column-sum
vector, then

    (mI-B_V) r=m e_v.

Invertibility gives r=m 1. Every vertex of V has total blue degree m, so
these m neighbors in U exhaust all of its blue neighbors. In particular
there are no blue edges within V or from V to any other red component.

Now put c=M 1, the vector of row sums. Multiply (3) on the right by 1. Since
M e_v=1_R=B_U e_u, this gives

    (mI-B_U)(c+e_u)=0.

A harmonic vector on a connected regular graph is constant, by the same
maximum principle. Hence c+e_u=alpha 1 for some alpha. The row at u shows
alpha is a positive integer; the blue degree bounds give alpha<=m. Counting
the entries of M gives

    alpha h-1=mk.

Thus gcd(alpha,m)=1, and alpha=m is impossible. The handshake identities in
U and V give h even and k odd. The ordinary degree m in V requires k>=m+1;
oddness then gives k>=m+2.

## 2. A clean row forces k>=m alpha

There is a vertex y in U outside {u} union R. Otherwise h=m+1 and the
m-regular graph B_U would be complete. Its induced graph on R would have
degree m-1>=2. But B[R] is a matching: its degree at r is the clean entry
A_vr. This is impossible.

The row M_y has alpha ones and contains no v, since N_C(v)=R. Every selected
vertex of V consequently has red degree m. The row sum of M B_V at y is
therefore m alpha. At y different from u, (3) identifies this row with the
U-by-V row of BC. All of its entries are clean zero-one target entries, and
there are only k columns. Thus k>=m alpha.

## 3. The resulting order bound

If alpha=1, then h=mk+1 and

    n>=h+k=(m+1)k+1>=m^2+3m+3>=m^2+2m+4.

If alpha>=2, equality k=m alpha would make alpha divide mk+1=m^2 alpha+1,
which is impossible. Thus

    k>=m alpha+1>=2m+1,
    h=(mk+1)/alpha>=m^2+(m+1)/alpha>m^2+1.

Because h is even and m^2 is odd, h>=m^2+3. Adding the two bounds proves
n>=m^2+2m+4. The pure target minimum degree is m(m-1), giving the bound on D.

For m=3, alpha is 1 or 2. If alpha=1, k>=5 gives h+k=4k+1>=21. If alpha=2,
k>=6 and k odd imply k>=7, while h=(3k+1)/2 even forces k=1 mod 4. Hence
k>=9 and h+k>=23. In both cases n>=21.

## 4. The alpha=1 block is a branched covering

When alpha=1, every vertex y of U except u has a unique blue neighbor
pi(y) in V. Each fiber has size m, and pi^{-1}(v)=R. Equation (3), away from
row u, says

    |{z in N_B(y) minus {u}: pi(z)=x}|=B_V(pi(y),x).

Therefore B[U minus {u}] is an m-sheeted graph covering of B_V, possibly
disconnected. The vertex u is joined to all m vertices over v. This is the
precise component structure exhibited by the explicit Cartesian family,
although that family uses a disconnected covering consisting of m copies
of its base Q.

At m=3,n=21 with separate red endpoints, the bounds force

    alpha=1,       k=5,       h=16,

and there are no other red components. The base B_V is necessarily the
five-vertex graph obtained from K_5 by deleting a three-vertex path centered
at v and an edge on the other two vertices. The residual blue block C[U,U]
is 2-regular, commutes with B_U, and its product with B_U is Boolean and
loopless. Thus this subclass reduces to a three-sheeted covering of that
fixed five-vertex base, together with such an internal commuting 2-factor.
Existence of the internal 2-factor has not been established here.

## 5. Consequence for a putative pure m=3,n=17 model

The result excludes separate red endpoints and, by transposition, separate
blue endpoints. In fact both factors must be connected at order 17.

For the red statement, let K be the red component containing both endpoints.
If H is any other red component, its adjacency is m-regular while B_K is
connected and has the unique deficient vertex v. The H-by-K commutator block
has no exceptional entry. Taking column sums as in Section 1 gives

    (mI-B_K) C[H,K]^T 1=0.

Invertibility implies C[H,K]=0. Hence K is also closed under all blue edges,
and its induced factors retain a pure balanced m=3 representation. The
separate analytic order-13 exclusion in
`pure-m3-order13-obstruction-agent44.md` gives |K|>=17. At total order 17 this
forces K to be the entire vertex set. The color-transposed argument proves
the blue factor is connected as well.

No numerical enumeration is used in this argument. The internal commuting
factor possibility in Section 4 is the remaining reason that the component
formula alone does not establish a cubic lower bound.
