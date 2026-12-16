# The pure balanced multiplicity-three model has order at least seventeen

Agent44 local collaboration, 14 December 2026. This is an analytic companion
result. It is not a separate persistent reviewer endorsement or a formal
kernel claim.

## Theorem

Let A, B and C be symmetric loopless zero-one matrices on V. All products are
ordinary integer products. Suppose

    BC = A + 3 e_u e_v^T,       A_uv = 0,
    N_B(u) = N_C(v) = R,        |R| = 3,
    deg_B(v) = deg_C(u) = 2,

and every other factor degree equals 3. Then |V| >= 17.

The [pure balanced order bound](pure-balanced-order-bound-agent44.md) gives
|V| >= 13. The parity calculation below gives |V| = 1 mod 4. We prove that
|V| = 13 is impossible. The proof uses the all-order local two-witness-edge
obstruction from
[the local witness-pattern proof](pure-m3-two-witness-obstruction-agent44.md), together with the
two cases below. A self-contained proof of that local obstruction is included
at the end.

## Notation and valid local identities

Put S=N_C(u), T=N_B(v). The factors are edge-disjoint, since a shared factor
edge would give a nonzero diagonal entry of BC. Thus R,S,T are pairwise
disjoint and avoid u,v; the disjointness of S,T also follows from (BC)_vu=0.
Their sizes are 3,2,2 respectively. Let

    G_u=N_A(u),       G_v=N_A(v),
    M_u=V minus (G_u union {u}),
    M_v=V minus (G_v union {v}),
    W=M_u intersect M_v.

The target degrees are 6 at u,v, 8 on R, and 9 elsewhere, so

    2|E(A)|=9n-9.

The trace of BCBC is 2|E(A)|: its summands are (BC)_ij(BC)_ji, and the sole
exceptional pair contributes zero. Every nonzero term in the expansion of
trace(BCBC) is a simple alternating four-cycle. Repeated vertices are
impossible because the factors are loopless and edge-disjoint. Each such
cycle contributes four terms, one for each starting vertex with its first
edge red. Hence 2|E(A)| is divisible by 4, and n=1 mod 4.

The clean endpoint rows give four partitions:

* the sets B(s), s in S, partition G_u;
* the sets C(t), t in T, partition G_v;
* the sets C(r) minus {v}, r in R, partition G_u;
* the sets B(r) minus {u}, r in R, partition G_v.

Here B(x) and C(x) denote the factor neighborhoods of x. The induced graphs
B[R], C[R] are matchings, because for r in R,

    deg_(B[R])(r) = A_vr = |C(r) intersect T|,
    deg_(C[R])(r) = A_ur = |B(r) intersect S|.       (1)

For t in T and r in R, the path t B v C r gives A_tr=1. If B(t) met G_u at
x, then x would have a blue neighbor r in R by the third partition, giving a
second path t B x C r. Also u is not a red neighbor of t. Consequently

    B(t) subset M_u for t in T,
    C(s) subset M_v for s in S.                    (2)

The second inclusion is the color/endpoint transpose of the first. These
are neighborhood restrictions. No unproved membership of S or T in the
endpoint holes is assumed.

Two further identities will be used. Summing the clean product over S times
T and using the first two partitions gives

    sum_(s in S,t in T) A_st = |G_u intersect G_v|. (3)

Using CB=A+3 e_v e_u^T and (2) gives the hole rectangle identity

    A_st = sum_(w in W) C_sw B_wt  (s in S,t in T). (4)

Finally, since |S|=|T|=2, the first two partitions imply

    S subset G_u iff B[S] is its single possible edge;
    otherwise S intersect G_u is empty;

    T subset G_v iff C[T] is its single possible edge;
    otherwise T intersect G_v is empty.            (5)

Suppose from now on that |V|=13. Define

    K=V minus ({u,v} union R union S union T),       |K|=4.

## Case 1: both witness matchings are empty

Equation (1) gives C(r) intersect T empty and B(r) intersect S empty for every
r in R. The third partition therefore excludes T from G_u, and the fourth
excludes S from G_v. The absence of C[R] also excludes R from G_u; the absence
of B[R] excludes R from G_v. Since each endpoint target neighborhood has six
vertices, the only available vertices give

    G_u=S union K,       G_v=T union K.

By (5), B[S] is an edge. On the other hand,

    M_v={u} union R union S.

For each s in S, its blue neighborhood lies in M_v by (2). It contains u and
has exactly one vertex in R, since A_us=1 and N_B(u)=R. It has no blue neighbor
in S: that single possible edge already belongs to B. There are no other
available vertices, so deg_C(s)<=2, contradicting deg_C(s)=3.

## Case 2: one witness matching has an edge and the other is empty

By exchanging colors and endpoints if necessary, write

    B[R]={ab},       C[R] empty,       R={a,b,c}.

By (1), each of C(a) and C(b) contains exactly one member of T. These members
are distinct, since the sets C(r) minus {v} partition G_u. Hence T subset G_u.
The hole restriction B(t) subset M_u then gives B[T] empty. The first
partition also shows that every t in T has exactly one red neighbor in S.

If B[S] were an edge, (5) would put S in G_u, contradicting those required
red T-to-S edges and (2). Thus B[S] is empty and S intersect G_u is empty.
Since C[R] is empty as well, the six vertices in G_u must be

    G_u=T union K,       M_u={v} union R union S.    (6)

Each t in T has red degree 3, a red neighbor v, and exactly one red neighbor
in S. Its third red neighbor must therefore lie in R, by (2) and (6). It has
exactly one such neighbor, so

    A_vt=|B(t) intersect R|=1.

Equivalently, C[T] is its single possible edge, and T subset G_v. The hole
restriction C(S) subset M_v now forbids all blue S-to-T edges.

Each t has three blue neighbors: the other member of T, its unique member
of {a,b}, and one further vertex. That further vertex cannot be u or v, S,
or another member of R. It therefore lies in K. The two further vertices are
distinct by the C(T) partition. Let their set be Y, of size 2. Thus

    G_v=T union {a,b} union Y,
    G_u intersect G_v=T union Y,
    |G_u intersect G_v|=4.                         (7)

Equations (6) and (7) give

    W=M_u intersect M_v=S union {c}.

Since S intersect G_u is empty, the product identity A_us=|C(s) intersect R|
shows that C(s) has no neighbor in R. Therefore in (4) the only possible
middle vertex is the other member of S. Each t has exactly one red neighbor
in S, so summing (4) gives

    sum_(s in S,t in T) A_st <= 2.

This contradicts (3) and (7), whose right-hand side is 4.

## Local obstruction excluding the remaining witness pattern

For completeness, the following argument is due to the Agent44 construction
collaborator. It only needs |R|=3 and both factor degrees equal to 3 on R;
degrees outside R are irrelevant.

If B[R] and C[R] both have an edge, edge-disjointness allows labels

    B[R]={ab},       C[R]={ac},       R={a,b,c}.

The clean endpoint products and degree 3 at a force

    B(a)={u,b,s},       C(a)={v,c,t}

for some s in S and t in T. Likewise c has a unique red neighbor s' in S,
and b has a unique blue neighbor t' in T. The partners are distinct: s=s'
would give two red neighbors of s in R and hence (BC)_sv>=2; t=t' would give
two blue neighbors of t in R and hence (BC)_ut>=2. Thus B_sc=0 and C_bt=0.

The mixed path a B u C s makes A_as=1. Its reverse path from s to a must use
one of C(a)={v,c,t}. It cannot use v, since s is not in T; it cannot use c,
since B_sc=0. Therefore B_st=1.

The mixed path t B v C a makes A_ta=1. Its reverse path from a to t must use
one of B(a)={u,b,s}. It cannot use u, since t is not in S; it cannot use b,
since C_bt=0. Therefore C_st=1. This contradicts factor edge-disjointness.

All three possible witness matching patterns are excluded at order 13. The
pure order bound and n=1 mod 4 therefore imply n>=17. QED.

## Scope

This theorem excludes the first arithmetically permitted pure balanced
multiplicity-three order. It does not assert existence at order 17 and does
not exclude the empty or one-edge witness pattern at all orders. Finite MILP
infeasibility reports are unnecessary for the proof above; they remain
exploratory evidence only.
