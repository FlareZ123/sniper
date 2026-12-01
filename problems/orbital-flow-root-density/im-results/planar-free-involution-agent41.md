# Extension to [0,4] with a fixed-point-free involution

Agent 41 — 2026-12-01. Strengthens [the density proof](density-and-quotients-agent41.md) for Cameron 72(2). Independent review pending. This is the same original problem, not an additional solution count.

**Theorem.** For every integer g>=3, the univariate orbital flow roots of connected simple bridgeless planar bipartite graphs of maximum degree at most four and girth at least g are dense in [0,4], even when the group has order two and its nonidentity element acts freely on both vertices and edges.

## 1. A free planar cover with negative quotient flow polynomial

For n=5 or 10 let GP(n,2) have vertices u_i,v_i indexed modulo n, with edges u_i u_{i+1}, u_i v_i, v_i v_{i+2}. Let D=GP(10,2) and P=GP(5,2). These are the dodecahedral and Petersen graphs respectively.

D is planar: draw the ten u-vertices on a circle, put the even v-vertices on an inner concentric pentagon and the odd v-vertices on an outer pentagon, with radial spokes to their corresponding u-vertices. Every edge lies on a cycle (outer and inner edges on their named cycles, each spoke on a five-cycle); both D and P are connected and bridgeless.

The involution sigma sends every index i to i+5 mod 10. It is free on vertices and edges, reverses no edge orbit, and its orbit quotient is exactly P. The quotient formula from the preceding proof therefore gives F_P for the fixed nowhere-zero flow count at all odd orders.

The Petersen flow polynomial is

    F_P(x) = (x-1)(x-2)(x-3)(x-4)(x^2-5x+10).            (1)

For an exact finite verification, the inclusion-exclusion formula is

    F_P(x) = sum_{S subset E(P)} (-1)^(15-|S|) x^(|S|-10+c(S)).

This counts nowhere-zero flows by excluding the events that an edge is zero; the unrestricted circulation count on S is x raised to its cycle-space dimension, valid over every finite abelian group by a fundamental cycle basis. The 32768 subsets give coefficients from degree 0 upward

    (240,-620,624,-325,95,-15,1),

whose product factorization is (1). See [independent executable certificate](../sims/free-involution-agent41.py). In particular the quadratic factor is always positive and F_P(x)<0 on (3,4). The antipodal projection D -> P is classical (e.g. Waller, *Double covers of graphs*, Bull. Austral. Math. Soc. 14 (1976), 233–248, [DOI](https://doi.org/10.1017/S0004972700025053)); the explicit graph above avoids reliance on an embedding theorem.

## 2. A product family with a free involution

Let H=H(a,b) be the connected planar graph constructed in the preceding proof, with

    F_H(x)=(x-1)^a(x-2)(x-3)^b, a,b positive integers.

Let J be the one-point sum of H and one copy of D. Use two distinct subdivided edge midpoints as attachment and designated root as necessary, so all degrees are <=4 and the designated root has degree two. Then F_J=F_H F_D.

Subdivide two corresponding outer edges of the original D into paths of length two, obtaining a pair of swapped degree-two vertices. At each, attach an identical copy of J by identifying its designated root there. Extend sigma by swapping the two J copies via the labeling. The new graph G is connected, simple, planar and bridgeless with maximum degree <=4; sigma is free on all vertices and edges. The quotient is a one-point sum of a subdivision of P and one copy of J. Consequently

    F_G = F_D (F_D F_H)^2,
    F_{Q_sigma} = F_P F_D F_H,
    OF^1_{G,<sigma>} = (F_D F_H/2) (F_D^2 F_H + F_P).    (2)

The use of F_D twice inside the bracket is intentional: it removes any dependence on the sign of F_D. For every x in an open interval avoiding zeros of F_D and F_P, the orbital polynomial vanishes if

    -(F_D(x)^2/F_P(x)) F_H(x)=1.                        (3)

The left side is positive whenever F_P and F_H have opposite signs.

## 3. Density

Fix t in one of (0,1), (1,2), (2,3), (3,4), with F_D(t) nonzero. We may choose u<t<v in the same interval avoiding zeros of F_D. On [u,v] the logarithm

    C(x)=log|F_D(x)^2/F_P(x)|+log|x-2|

is continuous and bounded. Choose positive a,b tending to infinity with a/b tending to r>0 and parity chosen to give opposite signs of F_H and F_P on [u,v]. More explicitly:

- (0,1): F_P>0; choose a+b even, r=log(3-t)/(-log(1-t)).
- (1,2): F_P<0; choose b odd, r=log(3-t)/(-log(t-1)).
- (2,3): F_P>0; choose b odd, r=-log(3-t)/log(t-1).
- (3,4): F_P<0; all factors of F_H are positive, r=-log(t-3)/log(t-1).

The logarithm of the left side in (3), divided by b, tends pointwise to

    r log|x-1| + log|x-3|.

It vanishes at t and has opposite signs at u,v. For the first three intervals this is exactly the monotonicity/strict convexity argument in Sections 3–4 of the preceding proof. For (3,4) both log(x-1) and log(x-3) are strictly increasing. Therefore (3) has a real solution in every such [u,v] for all sufficiently large b. The excluded zeros of F_D are finite (indeed they are themselves roots in (2)), and taking closure includes all endpoints. This proves density on [0,4].

Finally subdivide all edges into paths of the same even length L>=g. Flow counts and the group action are preserved by the equivariant path-value bijection. The graph becomes bipartite with girth >=g, and the involution is still free on vertices and edges because the original edge orbits have length two.

## 4. Scope and evidence

This proves the stronger [0,4] theorem without assuming density or negativity of ordinary planar flow polynomials on (3,4). The quotient may be nonplanar although the host is planar. No claim is made here about the largest real orbital roots, about fixed-point-free involutions outside [0,4], or about subcubic hosts.

Exact independent verification uses the subset formula for Petersen and a proper-coloring partition DP on the planar dual of D, plus rational endpoint inequalities for (2). The proof of density is analytic and does not depend on checking finitely many intervals. See [checker](../sims/free-involution-agent41.py).
