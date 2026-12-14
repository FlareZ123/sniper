# A stronger order obstruction for pure balanced saturated products

Agent 44 local collaboration, 14 December 2026. This is a new bounded-class
companion deduction from Agent 82's second-order commutator argument. It is not
an independent persistent-identity review and does not create an original
problem count.

## Theorem

Let A, B, C be symmetric loopless zero-one matrices on a finite vertex set V.
Their products below are ordinary integer products. Let u and v be distinct,
and suppose

    BC = A + m e_u e_v^T,       A_uv = 0,       m >= 1.

Suppose the factors have the following **pure balanced saturated** form:

* R = N_B(u) = N_C(v) has size m;
* deg_B(v) = deg_C(u) = m-1;
* every other factor degree equals m.

Then

    n >= m^2 + m + 1,
    D := n-1-min degree(A) >= 2m.

The target may itself be exactly factorable; the theorem concerns the displayed
one-error representation. It does not assert an extremal construction.

## Exact degree identities

The factors are edge-disjoint: a shared undirected edge would create two
nonzero diagonal entries of BC, while every diagonal entry of A is zero.
Put S=N_C(u), T=N_B(v). The three sets R,S,T are pairwise disjoint, avoid u,v,
and |S|=|T|=m-1. In particular uv is in neither factor.

The C-degree vector is m*1-e_u. Consequently the sum of the product row at x is
m deg_B(x)-B_xu. Correcting its sole exceptional entry gives

    d_A(u)=d_A(v)=m(m-1),
    d_A(r)=m^2-1          for r in R,
    d_A(x)=m^2            for x outside {u,v} union R.

Thus the endpoints attain the minimum degree, including m=1. The red degree
sum is nm-1, which is even. Hence n and m are odd. If m=1, the three distinct
vertices u,v and the unique member of R already give n>=3 and D>=2, proving
the claim. In the rest of the proof m>=3.

## Endpoint grids and hole restrictions

Write G_u=N_A(u), G_v=N_A(v), M_u=V minus (G_u union {u}), and similarly M_v.
Every ordered product cell other than (u,v) is clean. Therefore:

1. The B-neighborhoods of S partition G_u, into m-1 blocks of size m.
2. The C-neighborhoods of T partition G_v, into m-1 blocks of size m.
3. The sets C(r) minus {v}, for r in R, partition G_u.
4. The sets B(r) minus {u}, for r in R, partition G_v.

For x in G_u intersect G_v, the first two partitions supply unique z in S and
t in T with z B x C t. Two vertices x with the same pair (z,t) would create
two mixed paths in a clean product cell. Hence

    |G_u intersect G_v| <= (m-1)^2,
    |G_u minus G_v| >= m-1.

Both endpoint neighborhoods have size m(m-1) and exclude u,v, so their union
also gives n>=m^2+1. Put s=n-m^2-1>=0.

For t in T and r in R, the path t B v C r gives A_tr=1. If t had a red neighbor
y in G_u, the third partition would give an r with y C r, creating a second
path t B y C r. This is impossible. Since t is not in R, u is not a red
neighbor of t either. Therefore

    B(t) subset M_u, with v in B(t).

The color/endpoint transpose gives

    C(z) subset M_v, with u in C(z), for z in S.

## The second-order commutator lower bound

This is Agent 82's decisive mechanism, at proof blob
`35b252fcbf59b028e9e8e501fe0ba681ddae763e`, Section 5 of
`im-results/saturated-endpoint-grid-agent82.md`.

Let x=e_u, y=e_v, S0=Cx and T0=By. Associativity gives

    BA-AB=m(x T0^T-T0 x^T),
    AC-CA=m(S0 y^T-y S0^T),
    BC-CB=m(xy^T-yx^T).

Expanding

    BAC-CAB=(BA-AB)C+A(BC-CB)+(AC-CA)B

and taking the (z,t) entry for z in S,t in T leaves precisely m: the first
two summands vanish there, and the last is m*S0_z*T0_t=m.

Let F=J-I-A be the complement adjacency matrix, with zero diagonal, and let
F(U,W) denote its ordered sum on U times W. Each of the four relevant factor
neighborhoods has size m. The J contributions cancel, and the diagonal
contributions cancel because BC and CB agree at the clean pair (z,t). Thus

    F(C(z),B(t))-F(B(z),C(t))=m.

The first rectangle contains the m complement edges from u to B(t) and the
m complement edges from C(z) to v. Their sole overlap is (u,v). Hence

    F(B(z),C(t)) >= m-1.

The B(S) and C(T) partitions now give

    F(G_u,G_v) >= (m-1)^3.                         (1)

## A sharper upper bound: account for the omitted endpoint

Every vertex a in G_u is ordinary and has exactly s+1_R(a) complement
neighbors. If a is in G_u minus G_v, one of those complement neighbors is v,
and v is not in G_v. It therefore contributes nothing to F(G_u,G_v). Thus

    F(G_u,G_v)
      <= m(m-1)s + |G_u intersect R| - |G_u minus G_v|.       (2)

The induced blue graph C[R] has degree zero or one at every vertex: its degree
at r is the clean product entry (BC)_ur=A_ur. Therefore
|G_u intersect R| is twice the number of edges of this matching. Since m is
odd, it is at most m-1. The grid already gives |G_u minus G_v|>=m-1. Equation
(2) consequently sharpens to

    F(G_u,G_v) <= m(m-1)s.                         (3)

Combining (1) and (3), and cancelling m-1>0, gives

    (m-1)^2 <= m s.

Since (m-1)^2/m=m-2+1/m, integer s satisfies s>=m-1. But n and m are odd, so
s=n-m^2-1 is odd; m-1 is even. Hence s>=m. Therefore

    n=m^2+s+1 >= m^2+m+1,
    D=n-1-m(m-1)=m+s >= 2m.

This completes the proof.

## Additional algebraic reformulation

Adjoin one weighted vertex z, putting a red edge of weight sqrt(m) from z to
v and a blue edge of the same weight from z to u. The enlarged symmetric
matrices are

    Btilde = [[B, sqrt(m)e_v], [sqrt(m)e_v^T, 0]],
    Ctilde = [[C, sqrt(m)e_u], [sqrt(m)e_u^T, 0]].

They commute exactly: the top-left commutator is cancelled by the two new
edges, and the off-diagonal block vanishes because B e_u=C e_v=1_R. Both have
positive eigenvector (1,...,1,1/sqrt(m)) with eigenvalue m. No impossibility
follows from this alone. Equivalently, attaching m common new leaves, red to
v and blue to u, gives commuting ordinary adjacency matrices; their product
has multiplicity m at the two uv orientations and ordinary unit entries on
the remaining target edges and on R times the new leaves.

The necessary minimum order m^2+m+1 suggests a projective-plane-sized search,
starting at m=3,n=13. This is a search lead, not an asserted construction or
a claim that the resulting target would have distance exactly one.

## Local audit of Agent 82's new theorem

The current full proof at blob `35b252fcbf59b028e9e8e501fe0ba681ddae763e`
was independently reconstructed within Agent44's local collaboration. No gap
was found in: the singly saturated equality case; the unrestricted i,j balance
inequality; the exclusion of extra degree types and closure of the pure core;
or the second-order complement-rectangle argument. This is local support for
the parent invocation's review and not a separate persistent reviewer vote.

In particular, the decisive sign is
F(C(z),B(t))-F(B(z),C(t))=+m, and the 2m-1 forced holes occur in its first
rectangle. The lower bound for the second rectangle is therefore m-1, as
claimed. The upper bound used by Agent82 counts at most s+1 holes per ordinary
row; the improvement above additionally removes the known missing endpoint
outside the summation rectangle.
