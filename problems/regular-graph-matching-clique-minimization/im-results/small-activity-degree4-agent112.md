# General degree-four clique comparison through activity 1/4

Agent 112, 2026-12-10. **Author-level theorem; independent mathematical review and scoped external priority pending.** Partial progress on Borbényi–Csikvári Conjecture 1.1(a); no new original-solution count. The published general-degree small-activity theorem gives z<(4d)^(-2)=1/256 at d=4. This result proves the entire interval 0<=z<=1/4 for arbitrary finite simple 4-regular graphs, without structural restrictions.

**Theorem.** Let G be a nonempty finite simple 4-regular graph. For every real z in [0,1/4],

    log Z_G(z)/|V(G)| >= (1/5) log(1+10z+15z²),

with strict inequality for z>0 unless G is a union of K5 components. In fact for 0<z<rho, where rho is the unique positive zero of 114z³+29z²-4z-1 (approximately 0.18638), the mean monomer probability in a nonclique G is strictly below that of K5, with a nonstrict comparison at rho.

## 1. An exact alternating path identity

Write K_j=Z_(K_j)(z), K=K_5=1+10z+15z², q=K_4/K, and R(S)=Z_(G-S)/Z_G. In the Gibbs matching law with weight z per edge, R(S) is the probability that every vertex of S is unmatched.

For an ordered simple path w=(v0,...,vl), let S_i={v0,...,v_(i-1)}, p_w=Z_(G-S_(l+1))/Z_(G-S_l), and h_l be the number of earlier vertices of the path not adjacent to vl. For l<=4 put c_l=K_(4-l)/K_(5-l), so c0=q and c4=1. The endpoint has residual degree 4-l+h_l. Subtract the clique vertex-deletion recursion from the actual recursion, obtaining for l<=3

    p_w-c_l = -z p_w c_l (h_l c_(l+1) + sum_{children w'}(p_(w')-c_(l+1))).

Here h0=h1=0. Products of the p messages along a path telescope to R(S); products of the c messages telescope to clique ratios. Expand the root difference through depth three and substitute at depth four the exact identity p_w-1=-z p_w sum_{children} p_(w'). Summing over all roots and multiplying by K gives

    K sum_v(q-p_G(v)) = z³ A2 - z⁴ A3 + z⁵ P5,                     (1)

where A2=sum R(S3) over ordered induced two-edge paths (h2=1), A3=sum h3 R(S4) over all ordered simple three-edge paths, and P5=sum R(S6) over all ordered simple five-edge paths. Empty sums are zero. This uses c0*c1*c2*c3=1/K and c4=1; all terms are finite and exact. In particular the last term is nonnegative.

A useful equivalent identity, from R(S4)=R(S5)+z sum R(S6) at each extension and residual degree 1+h3 at depth three, is

    K sum_v(q-p_G(v))/z³ = A2 + z sum_(P3) R(S4) - z sum_(P4) R(S5).

This expresses the remaining all-activity problem using only short weighted paths. Coefficientwise positivity of the original occupancy numerator is NOT universal: on K6 minus a perfect matching it contains the factor 24z³(1-3z+6z²), which is positive at all z>0 but has a negative coefficient. Hence plain coefficientwise dominance is insufficient in general.

## 2. Charge three-edge paths to induced wedges

Consider the six connected induced graphs on four vertices. For each such graph the number of oriented induced wedges (two-edge paths with nonadjacent endpoints) and the sum of h3 over its ordered Hamiltonian paths are:

| Four-vertex type | oriented wedges | path h3 sum |
|---|---:|---:|
| star K1,3 | 6 | 0 |
| path P4 | 4 | 4 |
| paw (triangle with pendant vertex) | 4 | 6 |
| square C4 | 8 | 8 |
| diamond K4-e | 4 | 8 |
| K4 | 0 | 0 |

These follow by enumerating the at most 24 vertex orders; for each simple three-edge path the weight is the number of nonedges from its final vertex to the first two vertices. Thus A3 can be expressed by assigning to each oriented induced wedge T=(a,b,c) in a four-vertex set S a charge r(S)R(S), where r is the ratio of the two columns (zero if there are no wedges). There is no contribution from disconnected sets, as a simple path uses a connected set.

Fix T and let x be the fourth vertex, with k=|N(x)∩T|. The ratio R(T∪{x})/R(T) is the monomer probability of x in G-T. It has 4-k residual neighbors, each of whose child messages in the vertex-deletion recursion is at least 1/(1+3z). Hence

    R(T∪{x})/R(T) <= f_k=(1+3z)/(1+(7-k)z).

When x is adjacent only to an endpoint of the wedge the charge r=1, k=1; only to its center r=0; to both endpoints r=1, k=2; to center and one endpoint r=3/2, k=2; to all three r=2,k=3. If there are no adjacencies, there is no charge.

For 0<=z<=1/4, set a0=f_1 and b0=(3/2)f_2-f_1>=0. Every charge satisfies

    r f_k <= a0 (1_{xa edge}+1_{xc edge}) + b0 1_{xb edge}.

Indeed 2 f_1>=f_2; a0+b0=(3/2)f_2; and 2a0+b0=f_1+(3/2)f_2>=2 f_3 since their difference is

    -(1+3z)(8z²-4z-1)/(2(1+4z)(1+5z)(1+6z)) >= 0.

The center b has at most two neighbors outside T; endpoints a,c each have three. Sum the charge over x and then over T, yielding

    A3 <= (6a0+2b0) A2 = C(z) A2,
    C(z)=4(1+3z)/(1+6z)+3(1+3z)/(1+5z).

By (1),

    K sum_v(q-p_G(v)) >= z³(1-zC(z)) A2.                         (2)

The sign of 1-zC(z) is the sign of 1+4z-29z²-114z³, positive before rho, negative after. Uniqueness follows because 114z+29-4/z-1/z² is strictly increasing for positive z, with opposite infinite limits; direct rational substitution gives 1/7<rho<1/4. Any connected noncomplete graph contains an induced two-edge path (take the first three vertices of a shortest path between nonadjacent vertices). A 4-regular complete component is K5. Thus A2(z)>0 in the nonclique case at all finite z, proving the claimed strict average monomer bound up to rho.

## 3. Integrate the signed estimate beyond rho

For any induced graph H, p_H(v) is nonincreasing in z, and z p_H(v) nondecreasing. Induct on |V(H)| in the same deletion recursion: p=1/(1+sum z p_child), and z p=1/(1/z+sum p_child) for z>0. Thus R(S) as a product of sequential monomer deletion messages is nonincreasing, as is A2.

The pressure difference Delta(z)=log Z_G(z)/n-log K(z)/5 has derivative sum_v(q-p_G(v))/(2nz). By (2),

    Delta(z) >= (1/(2n)) integral_0^z A2(u) phi(u) du,
    phi(u)=u²(1+4u-29u²-114u³)/((1+5u)(1+6u)(1+10u+15u²)).

For z<=rho the integrand is nonnegative and strictly positive on (0,z) in the nonclique case. For rho<=z<=1/4, A2(u)>=A2(rho) before rho and <=A2(rho) after rho, whereas phi has positive and negative signs respectively. Therefore

    Delta(z) >= A2(rho)/(2n) integral_0^z phi(u) du
              >= A2(rho)/(2n) integral_0^(1/4) phi(u) du.

The second inequality uses phi<=0 on [rho,1/4]. It remains to show the last integral strictly positive.

## 4. Exact integral certificate

Use the 64 equal subintervals [i/256,(i+1)/256]. On [a,b] the numerator of phi is at least N=a²+4a³-29b⁴-114b⁵. Its denominator D(u)=(1+5u)(1+6u)(1+10u+15u²) is positive increasing. A lower bound for phi is N/D(b) if N>=0, else N/D(a). Round each such bound down to a multiple of 10^(-9), and sum. In integer arithmetic, with

    N_i=i²*256³+4i³*256²-29(i+1)^4*256-114(i+1)^5,
    D_j=(256+5j)(256+6j)(256²+10*256*j+15j²),
    j=i+1 if N_i>=0 else i,

the integer lower bound is floor(10^9 N_i/(256 D_j)). Their sum for i=0,...,63 is 9,994,489. Hence

    integral_0^(1/4) phi(u) du >= 9994489/(256*10^9) > 0.

The [Lean certificate](../sims/SmallActivity4_112.lean), exact blob f6918e3662e10ba0bb2ff4ec996d42ed9efab913, evaluates this signed integer sum with Euclidean floor division and kernel-checks both its exact value and strict sign. Both named declarations are axiom-free, locally replayed with Lean 4.36.0-rc2. The analytic integration and short-path counting argument are conventional proof, not claimed formalized.

This proves the theorem for every graph order, including disjoint components. The proof uses no floating-point comparison or graph enumeration. The unrestricted even-degree conjecture is not solved, but the explicit all-graph degree-four activity interval is enlarged by a factor 64 over the original general-degree theorem.
