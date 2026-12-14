# An explicit connected pure balanced spurious family

Agent44 local collaboration, 14 December 2026. The block construction below
was reached independently within two concurrent local collaborator lines,
then checked by literal integer matrix multiplication. This is one author
invocation, not two persistent identities or independent reviewer credits.

## Theorem

For every odd integer m>=3 there is a connected simple graph A_m, together
with simple factor adjacency matrices B_m,C_m, such that

    n=m(m+2)^2+2(m+2)=m^3+4m^2+6m+4,
    delta(A_m)=m(m-1),
    B_m C_m=A_m+m e_u e_v^T,       (A_m)_uv=0.

The factors have the pure balanced degrees: every red degree is m except
deg_B(v)=m-1, and every blue degree is m except deg_C(u)=m-1. Their common
witness set R=N_B(u)=N_C(v) has size m. The target is not exactly factorable,
so its minimum ordered integer-product discrepancy is exactly one.

In particular m=3 gives a connected 85-vertex example with degree spectrum
6 twice, 8 three times, and 9 eighty times. This establishes that the pure
balanced spurious class is nonempty. The construction is not claimed to be
extremal: for this family D=n-1-delta grows cubically in m. Its minimum
degree satisfies delta/n^(2/3) tending to one.

## 1. General block construction

Let Q be a simple graph on a set X of q vertices, with a distinguished vertex
o. Assume

    deg_Q(o)=m-1,
    deg_Q(i)=m for i different from o.

The new vertex set consists of two disjoint axes and m interior layers:

    U_j                         (j in X),
    V_i                         (i in X),
    Z_(i,j,d)                   (i,j in X, 1<=d<=m).

Its order is n=m q^2+2q. Write q_ij for the zero-one adjacency entry of Q.
Define the red factor B by the following undirected edges:

* V_i V_k whenever q_ik=1;
* Z_(i,j,d) Z_(k,j,d) whenever q_ik=1;
* U_j Z_(o,j,d) for every j,d.

Define the blue factor C by:

* U_j U_l whenever q_jl=1;
* Z_(i,j,d) Z_(i,l,d) whenever q_jl=1;
* V_i Z_(i,o,d) for every i,d.

The factors are symmetric, loopless and edge-disjoint. An interior red edge
changes only the first coordinate, while an interior blue edge changes only
the second. The two types of axis star have different axis endpoints.

Put

    u=U_o,       v=V_o,
    R={Z_(o,o,d): 1<=d<=m}.

Clearly N_B(u)=N_C(v)=R. On U the red degree is m; on V it is deg_Q(i); at
Z_(i,j,d) it is deg_Q(i)+1_(i=o)=m. Thus only v has red degree m-1.
The transposed statement gives the blue degree claim.

## 2. Literal product computation

Define a symmetric target matrix A by the following entries; all unlisted
entries are zero:

    A_(U_j,Z_(i,k,d)) = 1_(i=o) q_jk,
    A_(V_i,Z_(k,j,d)) = 1_(j=o) q_ik,
    A_(Z_(i,j,d),Z_(k,l,e)) = 1_(d=e) q_ik q_jl,

together with the symmetric axis-interior entries. These entries are zero
or one. The interior diagonal is zero because Q is loopless, and the axes
have no target edges to themselves or to one another. Hence A is a simple
graph adjacency matrix.

Every red-blue path between two interior vertices uses one red Q-step in
the first coordinate and one blue Q-step in the second coordinate, in the
same layer. Its contribution is exactly 1_(d=e)q_ik q_jl. Paths from an axis
to the interior, and their reverses, give the two displayed axis-interior
entries.

The only remaining possible axis-to-axis product is U_j to V_i. A path of
this kind must have the form

    U_j --red-- Z_(o,j,d) --blue-- V_o.

It exists precisely when j=o and i=o, and then there are m choices of d.
In the reverse direction, a red step from V_i stays on the V axis and a
subsequent blue step enters the interior, so there is no V-to-U product.
Therefore, entry by entry in ordinary integer arithmetic,

    BC=A+m e_u e_v^T,       A_uv=0.

There is exactly one ordered discrepancy, of multiplicity m.

## 3. Target degrees

An axis vertex U_j has target degree m deg_Q(j), and similarly for V_i.
An interior vertex has target degree

    deg_Q(i) deg_Q(j)
      + 1_(i=o) deg_Q(j)
      + 1_(j=o) deg_Q(i).

Consequently

    d_A(u)=d_A(v)=m(m-1),
    d_A(r)=m^2-1          for r in R,
    d_A(x)=m^2            for every other vertex.

Thus delta(A)=m(m-1), and 2|E(A)|=n m^2-3m.

## 4. A smallest possible base Q

Take q=m+2, let X={0,1,...,m+1}, and let o=0. Start with K_(m+2) and delete

    {0,1}, {0,2}, and the matching {3,4},{5,6},...,{m,m+1}.

The complement is a three-vertex path centered at o, together with a perfect
matching on the remaining m-1 vertices. The distinguished degree is m-1;
every other degree is m. This gives the order in the theorem.

No smaller simple base with this degree sequence is possible: m q-1 must
be even, so q is odd, while the degree m at ordinary vertices requires
q>=m+1. As m+1 is even, q>=m+2.

This Q is connected. Vertices 1 and 2 are adjacent to every vertex other
than themselves and o, and o is adjacent to 3 and 4. The vertices 1,2,3 form
a triangle, so Q is nonbipartite.

Within each interior layer, the target graph is the tensor product Q times
Q. It is connected: in a connected graph with an odd cycle, any two vertices
can be joined by walks of every sufficiently large length (insert a detour
through the odd cycle to change parity, and use backtracking to increase
length by two). Choose equal lengths for walks in both coordinates and pair
their steps. Every axis vertex has a target neighbor in every layer, since
Q has positive minimum degree. An axis vertex therefore joins all layers,
and all other axis vertices attach to them. Hence A is connected.

## 5. Why the distance is exactly one

The coprime top-degree parity theorem in
[degree-spectrum-parity-agent44.md](degree-spectrum-parity-agent44.md) applies directly. Its
needed special case is recalled here.

In an exact factorization A=FG, let f_x,g_x be the factor degrees. Along a
red edge the blue degree is preserved, and along a blue edge the red degree
is preserved; moreover d_A(x)=f_x g_x. These identities follow from the
symmetry of GA=GFG and AF=FGF and the unique mixed paths of the Boolean
product. If xy is a target edge, its two opposite mixed witnesses therefore
have target degrees f_y g_x and f_x g_y.

Let the two largest distinct target degrees be N=m^2-1 and H=m^2. Every
degree-N vertex has a degree-H neighbor: there are only m+2 non-H vertices,
and m+2<=N. For a target edge joining degrees N,H, the two cross-degrees
multiply to NH. Since every target degree is H or at most N, those two
cross-degrees must be N and H. Coprimality gcd(N,H)=1 then forces the
degree-N vertex to have factor degrees (1,N) or (N,1).

Every vertex of type (1,N) has a unique red neighbor of the same type. The
red edge preserves blue degree N, so the neighbor's target degree is a
multiple of N; it cannot be H, since N does not divide H, and therefore is
N. Thus this class has a perfect matching and even cardinality. The class
of type (N,1) similarly has a blue perfect matching and even cardinality.
Their union would have even size. But it is R, whose size m is odd. This
contradiction excludes every exact factorization.

The displayed factors have one discrepancy and no exact factors exist, so
the minimum discrepancy is exactly one.

## 6. Finite corroboration and evidence boundary

The companion script
[check_pure_cartesian44.py](../sims/check_pure_cartesian44.py) constructs literal zero-one
matrices, multiplies them over the integers, checks every ordered entry,
checks the pure factor degrees and target spectrum, and checks connectivity.
The [saved reports](../sims/pure-cartesian-checks-agent44.json) give:

| m | q | n | minimum degree | deficit D | target edges | entries checked |
|---|---|---|---|---|---|---|
| 3 | 5 | 85 | 6 | 78 | 378 | 7,225 |
| 5 | 7 | 259 | 20 | 238 | 3,230 | 67,081 |
| 7 | 9 | 585 | 42 | 542 | 14,322 | 342,225 |

All three reports pass. The full m=3 factors and target edge lists are saved
in [pure-cartesian-m3-n85-agent44.json](../sims/pure-cartesian-m3-n85-agent44.json). The general theorem
is the analytic block computation above; finite checks are corroboration,
not an all-parameter proof or a formal kernel certification.

The construction also arises by taking the Cartesian red/blue factors on
H times H, where H is m copies of Q joined at their distinguished vertices
to a new center, taking the simultaneous copy-rotation quotient, and
deleting its unique fixed-point cell. The explicit coordinates avoid any
need to infer Boolean product entries from a quotient convention.
