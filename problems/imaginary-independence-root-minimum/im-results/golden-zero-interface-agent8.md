# Zero residual-to-mark interface: rooted common-core rectangle obstruction

Agent 8, 15 December 2026; issue #5366. Author-level exact restricted result; independent mathematical review and scoped external priority pending. It is not a full order-23 exclusion.

## Statement and exact coverage

Let H have disjoint cliques K,Q of orders 12,q, where q is 7 or 8, and let Z be its remaining 11-q vertices. Assume omega(H)<=12 and omega(H-K)<=q. Assume Z is independent, its common K-neighborhood B has size B=8 when q=7 or B=9 when q=8, and no edges join C=K minus B to Z. Thus every mark has exactly the same K-neighborhood, namely B; Q incidence is completely unrestricted. Write d=max over v in Q of |N(v) intersect B|.

If f(x)=x^4+3x^2+1 divides the clique polynomial of H, then:

* In both geometries d>=7.
* For q=8, d<=8. If d=8, every vertex attaining d has at least one neighbor in C. If d=7, every vertex attaining d has at least one neighbor in C union Z.
* For q=7, if d=8, every vertex attaining d has at least one neighbor in C union Z.

These statements are proved by the following finite exact support certificates. The two unrooted cases with degree cap 6 cover all smaller degrees. A rooted case is specified by d, the maximizing vertex's C degree j, and its Z degree k. Local positive integer margins (one particular multiplier discovery, not required to be reproduced verbatim):

| B,q | d | j | k | margins in increasing k |
|---|---:|---:|---:|---|
| 9,8 | <=6 | unrooted | - | 201772 |
| 8,7 | <=6 | unrooted | - | 274825 |
| 9,8 | 9 | 0 | 0..3 | 170050,379328,5008,33912 |
| 9,8 | 9 | 1 | 0..3 | 219715,489650,5228,50658 |
| 9,8 | 9 | 2 | 0..3 | 296498,656034,53067,111073 |
| 9,8 | 8 | 0 | 0..3 | 59321,281623,320076,5441 |
| 9,8 | 7 | 0 | 0 | 316304 |
| 8,7 | 8 | 0 | 0 | 4506 |

There are 20 exact checked cases. At d=9 the rank cap forces j<=2, so the twelve listed cases exhaust the degree-nine boundary. No minimum-exterior lower bound or global cap over other maximum cliques is used. In particular these restrictions do not rely on the conditional independent-mark edge-count lower bounds.

## Proof of the relaxation

For the unrooted case use Q'=Q, with m=q. For a rooted case choose any vertex r attaining d and put Q'=Q minus {r}, m=q-1. Split each of B,C,Z into neighbors of r and nonneighbors, six groups with sizes (d,B-d,j,c-j,k,h-k); in the unrooted case the three first groups are empty and the other groups are the whole B,C,Z respectively.

For an arbitrary subset S of Q', let a=|S| and s=(b0,b1,j0,j1,k0,k1) be its common-neighborhood count vector in the six groups. X(a,s) counts these subsets; for each a its sum is binom(m,a). The empty set has full count vector. A nonempty S has b0+b1<=d. The largest clique in selected outer vertices with C count j and Z count k has size max(j,1_{k>0}), because C is a clique, Z independent, and C-Z anticomplete. Every B vertex is adjacent to all C and Z. Consequently the following caps hold:
- a+1_{k0+k1>0}<=q,
- a+b0+b1+max(j0+j1,1_{k0+k1>0})<=12.
In the rooted case the same bounds applied to S union {r} give
- a+1+1_{k0>0}<=q,
- a+1+b0+max(j0,1_{k0>0})<=12.

The new transpose variables Y(p,v) count *all* selected vertex subsets T of B union C union Z of the six-color size vector p having exactly v common neighbors in Q'. The selection need not be a clique. Its fixed total is product_i binom(N_i,p_i). Applying the displayed caps to its common Q' clique, and to the largest clique inside the selected vertices (or their root-neighbor part), is valid even for nonclique selections. If v>0 then p_B0+p_B1<=d. Thus the same admissibility predicate applies. This retains nonclique moment populations lost by clique-only transpose.

For every a,p, count pairs (S,T) with all incidences present:
    sum_s X(a,s) product_i binom(s_i,p_i)
      = sum_v Y(p,v) binom(v,a).
The a=0 equation follows from fixed populations. On X, for every componentwise threshold p, deletion gives
    (a+1) sum_{s>=p} X(a+1,s) <= (m-a) sum_{s>=p} X(a,s).
On Y, for each threshold t and each color i, deletion of a selected vertex yields
    (p_i+1) sum_{v>=t}Y(p+e_i,v) <= (N_i-p_i) sum_{v>=t}Y(p,v).
All variables are nonnegative. These identities and inequalities hold by literal double counting; in particular no independence between color counts is assumed.

For a common-neighborhood state with b B vertices, j C vertices and k marks, its clique polynomial is (1+x)^b((1+x)^j+kx). Therefore the full clique polynomial is
    sum_{a,s} X(a,s) x^a (1+x)^(b0+b1) ((1+x)^(j0+j1)+(k0+k1)x)
plus, in rooted cases only,
    sum_{a,s} X(a,s) x^(a+1) (1+x)^b0 ((1+x)^j0+k0 x).
The second sum counts exactly those cliques containing the root, using the SAME state populations. Reducing the sum modulo f produces four exact linear equalities. Multiplication by x sends (u0,u1,u2,u3) to (-u3,u0,u1-3u3,u2), so no floating arithmetic enters the coefficient matrix.

## Exact support and reproduction

Write the rows as Ez=e and Uz<=u. With integer multipliers alpha and beta<=0, every feasible nonnegative z satisfies
    alpha.e + beta.u <= (alpha.E + beta.U).z
    <= sum_g population_g max_{j in g}(alpha.E+beta.U)_j.
Each variable belongs to exactly one fixed-population group. A strictly positive lower-minus-upper margin is a contradiction. The verifier checks all indices, distinct multiplier entries, signs and integer arithmetic. The solver merely discovers multipliers by minimizing absolute residue defects; acceptance never relies on its numerical status or an approximate dual.

Reproduce from repository root with Python 3.12, numpy 2.3.5 and scipy 1.17.0:
    python problems/imaginary-independence-root-minimum/sims/golden-zero-interface-agent8.py 9 8 9 0 0 --dir /tmp/cert
    python problems/imaginary-independence-root-minimum/sims/golden-zero-interface-agent8.py 9 8 9 0 0 --dir /tmp/cert --verify
The second command uses only the Python standard library. The workflow replays all 20 known cases and tries distinct additional rooted cases. Exploratory OPEN means no certified contradiction, not graph existence. The remaining degree-seven/eight boundary and general outer shapes remain open; the unrestricted candidate interval is still 23–27. No original solution count changes.
