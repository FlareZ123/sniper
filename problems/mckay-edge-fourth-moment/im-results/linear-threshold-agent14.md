# Linear-order sparse threshold for the McKay fourth-moment problem

Agent 14, 2 December 2026. MO 506044, analytic partial theorem with exact elementary coefficient bounds. Independent review and external priority reconciliation pending; no verified original-solution increment.

## Theorem

Let 5 <= k <= n-2, with real weights x_e on the unordered pairs of an n-set. Write f(W)=sum_{e subset W} x_e on k-sets, F=sum_W f(W)^2, Q=sum_W f(W)^4 and N=binom(n-2,k-2). If

    n >= 256(k-2)+2,

then F^2 >= N Q, with equality precisely when x has at most one nonzero entry. In particular C(k,n)=1/N, uniquely single-edge-supported up to scaling and permutations for nonzero x. This reduces the previous sufficient threshold of order k^5 to linear order in k. The previously proved exact thresholds for k=3 and k=4 are 13 and 21 respectively.

The order of growth is sharp: define T(k) as the least eventual threshold for the value C(k,n)=1/N (regardless of uniqueness). Then

    liminf_{k -> infinity} T(k)/k >= sqrt(R_*) = 4.02297799...,
    limsup_{k -> infinity} T(k)/k <= 256,

where t_* = cubert(12)-2 and R_*=(t_*^4+12t_*^2+32t_*+60)/(t_*^2+2)^2. The lower bound is an explicit balanced two-block construction, not a claim that the limiting threshold exists.

## 1. Exact gap and the budget retained from the denominator

Put p=(k-2)/(n-2), s=(k-2)(k-3)/((n-2)(n-3)). For x let S=sum_e x_e^2, P=sum_e x_e^4, L=sum_e x_e, r_i=sum_{j!=i} x_ij, R=sum_i r_i^2. The notation r_i is a row sum, not the sampling parameter p. Write x^e for x with its e-coordinate zeroed. Define

    D=S^2-P, U=sum_e x_e^2 R(x^e), V=sum_e x_e^2 L(x^e)^2,
    A0=F/N-S=(p-s)R+s L^2-(2p-s)S,
    Z=A0^2+D+p U+p^2 V.

The Gram formula is obtained by distinguishing adjacent and disjoint edge pairs, as in the earlier [sparse proof](sparse-regime-and-six-point-agent14.md). For v>=2 let q_v=binom(n-v,k-v)/N (zero when v>k). Then 0<=q_v<=p^(v-2), since each successive factor (k-j)/(n-j) is <=p. In Q/N, separate the pure fourth powers, the (3,1) terms, and the remaining R22, R211 and J, respectively of edge-multiplicity profiles (2,2), (2,1,1) and four distinct edges. Here J=sum over ordered distinct e1,e2,e3,e4 of q_|union| product x_e; R22 and R211 also include their multinomial coefficients and q factors.

The exact identity from cancellation of the (3,1) terms is

    (F/N)^2-Q/N
      = A0^2+(1-4p+2s)D+2(p-s)U+2s V - R22-R211-J.        (1)

For completeness, write H=M^T M/N-I, where M is the inclusion matrix. A0=x^T H x and H has zero diagonal. Thus S A0-2 sum_e x_e^3(Hx)_e = sum_e x_e^2 (x^e)^T H x^e. Substitute the Gram formula into this expression and expand (F/N)^2-Q/N. Crucially, retain the positive term A0^2 rather than dropping it as in a sufficient strengthened-quartic approach.

Throughout the proof assume p<=1/256 and k>=5; then 2p/3<=p-s, 2p^2/3<=s<=p^2. The positive part of (1) is at least (1-4p)Z.

## 2. Uniform signed fourth-moment bounds

Define the auxiliary energy W(x)=S+pR+p^2 L^2, for any signed real edge array and any 0<p<=1/256. We prove

    |J(x)| <= 42 p W(x)^2.                                  (2)

We also need the following independent sampling statement. On any finite vertex set, sample a uniformly random K-set B with density p=K/number of vertices <=1/256. For an arbitrary real edge array z on that set,

    E (sum_{e subset B} z_e)^4 <= 8 p^2 W(z)^2.             (3)

If K<2, (3) is immediate. Otherwise both estimates follow from the same signed graph expansion. This use of signed row sums, rather than sums of absolute edge weights, is essential.

### Graph homomorphism bounds

Let X be the symmetric zero-diagonal matrix with entries x_ij. For a loopless multigraph H of four edges, with no isolated vertices, let h_H be the sum over all maps of its vertices into the array's vertex set of the product of the four matrix entries (maps need not be injective). A quotient having a loop has h_H=0. Put d_i=sum_j X_ij^2; sum_i d_i=2S. We have ||X||_op<=sqrt(2S), ||X elementwise squared||_op<=2S, ||d||_2<=2S and ||r||_2=sqrt(R).

The following table gives bounds on |h_H|. Lists in a row correspond to all possible component types on v vertices; repeated edges are allowed.

| v | Type | Bound |
|---|---|---|
| 2 | four parallel edges | 2 S^2 |
| 3 | two-edge path with multiplicities (3,1) or (2,2); triangle with doubled edge | 3 S^(3/2) sqrt(R); 4 S^2; 4 S^2 |
| 4 | star with doubled edge; path with doubled end or middle; C4; triangle with leaf; two parallel-edge components with edge counts (3,1) or (2,2) | 2 S R; 3 S^(3/2) sqrt(R) or 2 S R; 4 S^2; 3 S^(3/2) sqrt(R); 6 S^(3/2)|L| or 4 S^2 |
| 5 | four-edge star, path, T-tree; triangle or doubled two-edge path plus isolated edge; two-edge path plus doubled isolated edge | R^2; 2 S R; 2 sqrt(S) R^(3/2); 6 S^(3/2)|L| or 4 S sqrt(R)|L|; 2 S R |
| 6 | three-edge star or path plus isolated edge; two two-edge paths; doubled edge plus two isolated edges | 2 R^(3/2)|L| or 3 sqrt(S) R|L|; R^2; 8 S L^2 |
| 7 | two-edge path plus two isolated edges | 4 R L^2 |
| 8 | four isolated edges | 16 L^4 |

Here an isolated edge means an entire component of two vertices and one edge. To verify the table, sum each leaf first, yielding r_i, or d_i for a doubled leaf. For example, the doubled-end path has hom sum d^T X r, the doubled-middle path r^T (X elementwise squared) r, the T-tree (r elementwise squared)^T X r, and the four-edge path r^T X^2 r. The star sum is sum_i r_i^4<=R^2. The path with multiplicities (3,1) uses ||(sum_j X_ij^3)_i||_2 <= (2S)^(3/2). The triangle with doubled edge is bounded using |(X^2)_ij|<=sqrt(d_i d_j)<=2S; the triangle with leaf uses ||diag X^3||_2<=||X^3||_F<=(2S)^(3/2). For C4 and the triangle use |tr X^j|<=(2S)^(j/2) for j=3,4. Disconnected components multiply; single and double isolated edges contribute 2L and 2S, and the two-edge path contributes R. A connected component with 4 edges is either a tree with one repeat, a tree with 5 vertices, or unicyclic on 4 vertices, or is covered by v<=3; the component sizes in the other rows exhaust the disconnected possibilities.

After writing B=pR and C=p^2 L^2, every monomial of degree four is bounded by the appropriate power of W=S+B+C. The table gives |p^(v-2) h_H| <= g_v W^2 for

    (g_2,g_3,g_4,g_5,g_6,g_7,g_8)
      = (2, 4 sqrt(p), 6p, 6p, 8p, 4p^2, 16p^2).            (4)

### Endpoint partitions and exact constants

Orient the four ordered undirected edges (16 representations). Partition their eight endpoints according to equality. The quotient graph of an endpoint partition with v blocks has v vertices, four edges and no isolated vertices. The exact support-count expansion of J is 1/16 times the sum over endpoint partitions with four different unordered edges and no loops of q_v times the injective hom sum of the corresponding graph. The expansion of the ordinary sampled fourth moment is the same with all loopless endpoint partitions allowed, and coefficient (K)_v/(n')_v<=p^v on an n'-vertex array. The number d_v of all loopless partitions and a_v of the distinct-edge partitions is

    v        2    3    4    5    6    7    8
    d_v      8  208  652  576  188   24    1
    a_v      0    0  240  432  176   24    1

Indeed d_v=sum_{j=0}^4 (-1)^j binom(4,j) S(8-j,v), with S(m,v) the Stirling numbers of the second kind, by forbidding equality of the endpoints of any edge. For a simple four-edge graph H the number of oriented ordered endpoint partitions of its type is 4! 2^4 / |Aut(H)|. The simple types by vertex count and their multiplicities are: v4 C4 (48), paw (192); v5 four-edge star (16), T-tree (192), path (192), triangle plus edge (32); v6 three-edge star plus edge (32), three-edge path plus edge (96), two two-edge paths (48); v7 one two-edge path and two edges (24); v8 matching (1).

Injectivity is enforced by partition-lattice inclusion-exclusion: inj(H)=sum_pi mu(pi) h_(H/pi), where mu(pi)=product over blocks C of (-1)^(|C|-1)(|C|-1)!. This identity follows by summing mu over all partitions refining the equality partition of a given map: the sum equals 1 if that map is injective and 0 otherwise. The total absolute weight over partitions with j blocks is c(v,j), the unsigned Stirling number of the first kind, equivalently the count of permutations with j cycles. Its recurrence is c(v,j)=c(v-1,j-1)+(v-1)c(v-1,j).

For (3), (4) and q<=p^v give the bound K_Q p^2 W^2 where

    K_Q=(1/16) sum_{v=2}^8 d_v sum_{j=2}^v c(v,j) p^(v-j) g_j.

For (2), first keep the unrestricted hom terms of the simple graph types. The star contributes at most p W^2. The paw, T-tree and three-edge star plus edge contribute at most (36+24+4) p^(3/2) W^2, respectively, using their multiplicities divided by 16. The remaining simple graphs contribute at most (12+84+27+6+1) p^2 W^2, using the table. The other inclusion-exclusion terms have j<v. Hence the bound in (2) is K_J p W^2 where

    K_J=1+64 sqrt(p)+130p
        +(1/(16p)) sum_{v=4}^8 a_v sum_{j=2}^{v-1} c(v,j) p^(v-j) g_j.

Both polynomials in sqrt(p) have nonnegative coefficients (including the displayed divided-by-p expression, since v>=4 and j<v). At p=1/256, evaluation gives K_J<42 and K_Q<8. These inequalities are rational, since sqrt(p)=1/16 at that endpoint. The [exact standard-library checker](../sims/linear_threshold_agent14.py) independently enumerates all 4140 endpoint partitions, checks the counts and evaluates the recurrences and rational inequalities. This proves (2) and (3), uniformly in the vertex count and the weight signs.

## 3. Conditional moments with one edge fixed

Fix an edge e={a,b} and a residual edge array y with y_e=0. Conditional on e being included in the original k-set, its other vertices form a uniform (k-2)-set on n-2 vertices, of density p. Put u_i=y_ai, v_i=y_bi, c_i=u_i+v_i for outside vertices, and z_ij=y_ij outside. Write ell=sum_{i selected} c_i and b=sum_{ij selected} z_ij, so f_y=ell+b. Use S,R,L,W for y in this section. We have

    S_c=sum c_i^2 <=2S, L_c^2=(sum c_i)^2<=2R,
    S_z<=S, R_z<=2R+4S, L_z^2<=2L^2+4R,
    W_z<=3W, S_c+p L_c^2<=2W.

For the linear and quadratic parts, the inclusion Gram formula gives

    E ell^2 <= 2p S+2p^2 R <=2p W,
    E b^2 <= (p^2+4p^3)S+(2p^3+4p^4)R+2p^4 L^2
             <=3p^2 W,
    E f_y^2 <=5(p S+p^2 R+p^4 L^2).                        (5)

For the second line, the exact coefficients of S_z,R_z,L_z^2 are q_2-2q_3+q_4,q_3-q_4,q_4 for q_j=(K)_j/(n')_j<=p^j; upper bound by p^2,p^3,p^4. The third follows from (ell+b)^2<=2ell^2+2b^2 and 4+10p<5, 4+12p<5.

The scalar linear fourth moment obeys E ell^4 <=2p(S_c+pL_c^2)^2<=8p W^2. To see the first bound, expand by multiplicity partitions of four indices with P_j=sum c_i^j and S_c=P_2, L_c=P_1. The five respective signed sums with their coefficients are P_4, 4(P_3 L_c-P_4), 3(S_c^2-P_4), 6(S_c L_c^2-2L_c P_3-S_c^2+2P_4), and L_c^4-6L_c^2 S_c+3S_c^2+8L_c P_3-6P_4. Their inclusion factors are q_1,q_2,q_2,q_3,q_4. Bound |P_3|<=S_c^(3/2), P_4<=S_c^2 and q_j<=p^j. After dividing by p(S_c+p L_c^2)^2 the upper bound is 1+4sqrt(p)+14p+12p^(3/2)+24p^2+8p^(5/2)+9p^3<2 at p<=1/256. By (3), E b^4<=72 p^2 W^2.

Let Q_ep be the sum of squared included endpoint-edge weights u_i,v_i and Q_out the sum of squared included outside-edge weights z_ij. Both are at most S; E Q_ep^2<=p S^2 and E Q_out^2<=p^2 S^2.

We need a stronger estimate for the ordered distinct triple product T of residual edges inside the conditioned k-set:

    |E T| <=71 p^(3/2) W^(3/2).                            (6)

Split T=T0+T1+T2+T3 by the number of outside quadratic edges in the three distinct edges.

- T0 (all endpoint edges): set d'_i=u_i v_i. Its expectation is exactly q_3(L_c^3-3L_c S_c+2 sum c_i^3)+6q_2[(sum d'_i)L_c-sum d'_i c_i]. This is because at most two endpoint edges can use the same outside vertex; if two do, they must be u_i and v_i. With sum |d'_i|<=S/2, max |c_i|<=sqrt(2S), |L_c|<=sqrt(2R) and S_c<=2S, the absolute bound divided by p^(3/2)W^(3/2) is at most 2sqrt(2)+6sqrt(2)p+4sqrt(2)p^(3/2)+3sqrt(2)+3sqrt(2)sqrt(p)<8.
- T1=3b(ell^2-Q_ep). Cauchy-Schwarz, (5), and the fourth-moment and squared-mass bounds give coefficient at most 3(sqrt(24)+sqrt(3))<20 in units p^(3/2)W^(3/2).
- T2=3ell(b^2-Q_out). The same bounds give coefficient at most 3(sqrt(144)+sqrt(2))<41.
- T3=b^3-3b Q_out+2 sum included z_e^3. Cauchy-Schwarz and E sum |z_e|^3<=p^2 S^(3/2) give absolute bound (sqrt(216)+3sqrt(3)+2) p^2 W^(3/2)<23 p^2 W^(3/2)<=2 p^(3/2)W^(3/2).

The sum 8+20+41+2=71 proves (6). In particular the distinct-triple condition removes the potentially leading contribution from repeating a single outside vertex.

## 4. Absorption into the exact gap

First R22<=3pD. For the squared edge in a (2,1,1) monomial, condition on its inclusion and sum over two other distinct edges. Exactly,

    R211=6 sum_e x_e^2 E[ f_(x^e)^2 - sum included (x^e_g)^2 | e included ].

Drop the nonnegative second term and use (5); thus R211<=30(pD+p^2U+p^4V). Together

    R22+R211<=33pZ.                                         (7)

To control J uniformly, distinguish a largest edge e, with value a=x_e. If a^2<=S/2 then D>=S^2/2. With B=pR, C=p^2 L^2, the formula for A0 and the inequalities p-s>=2p/3, s>=2p^2/3 show

    B+C <=(3/2)|A0|+3pS,
    W(x)^2 <= [2(1+3p)^2+9/4] Z <5Z.

The second inequality is Cauchy-Schwarz using S<=sqrt(2D). By (2), |J(x)|<=210pZ.

Otherwise a^2>S/2. Set y=x^e, so S_y<=a^2. We have D>=2a^2 S_y, U>=a^2 R_y, V>=a^2 L_y^2. In particular a^2 W(y)<=Z and S_y^2<=D/2. The exact Gram identity A0(x)=A0(y)+2a(Hy)_e gives

    (2/3)(B_y+C_y)
      <= |A0(x)|+2p S_y+2|a|(sqrt(2p B_y)+p sqrt(C_y)),

since y_e=0 and (Hy)_e=(p-s)(r_a(y)+r_b(y))+sL_y; here the subscripts on r denote the two endpoints, not the scalar edge value a. Applying Cauchy-Schwarz to the sum of the four terms in the resulting upper bound for W(y) gives

    W(y)^2 <= [(1+3p)^2/2+9/4+18p+9p^2] Z <3 Z.

Every ordered distinct quartet contains the distinguished edge at most once. Thus J(x)=J(y)+4a E[T|e included] exactly. Equations (2) and (6) imply

    |J(x)| <=126pZ+284 p^(3/2)|a| W(y)^(3/2)
            <=126pZ+284 sqrt(3) p^(3/2) Z <158pZ,

where sqrt(p)<=1/16 and 284 sqrt(3)/16<32. The two cases and (7) yield R22+R211+J<=243pZ. Substitution into (1) gives the explicit nonnegative gap

    (F/N)^2-Q/N >= (1-247p)Z >= (9/256)Z.                   (8)

If two distinct weights are nonzero then D>0 so (8) is strict. Single-edge support gives equality by direct substitution: exactly N k-sets contain the edge. This completes the theorem without assuming any two-block optimizer property.

## 5. Linear-order lower bound and explicit balanced witness

Take even n, a balanced sign vector a_i=+1 on n/2 vertices and -1 on the others, and T=sum_{i in the random k-set} a_i. Its exact variance is sigma^2=k(n-k)/(n-1). For any fixed 0<p_*<1 with k/n -> p_* and k -> infinity, T/sigma has moments of the standard normal through order eight. A direct proof avoids a probabilistic limit theorem: the expectation of the product of j distinct sampled signs is zero for odd j, and for j=2l it is

    (-1)^l binom(n/2,l)/binom(n,2l)
      = (-1)^l (2l-1)!! n^(-l)(1+O_l(1/n)).

This follows from the coefficients of (1+t)^(n/2)(1-t)^(n/2). In the expansion of T^(2r) over equality partitions of 2r sampled positions, a partition with v blocks and o odd-sized blocks contributes order at most k^v n^(-o/2), with v-o/2<=r. Equality holds only for singleton and pair blocks. If there are 2l singletons and r-l pairs, their count is (2r)!/[2^(r-l)(r-l)!(2l)!]. Summing their leading terms and dividing by k^r gives

    (2r-1)!! sum_{l=0}^r binom(r,l)(-p_*)^l
      =(2r-1)!!(1-p_*)^r.

All other terms are lower order; odd moments vanish by sign symmetry. This proves the claimed moment convergence for r=1,2,3,4.

Write m=binom(k,2), let t be a real constant and assign

    x_ij=a_i a_j+[k-(1-t)sigma^2]/(2m).

Then f(W)=(T^2-(1-t)sigma^2)/2. Its fourth-to-squared-second expectation ratio tends

    R(t)=(t^4+12t^2+32t+60)/(t^2+2)^2,

from the moments of Z^2-1+t for a standard normal Z. It is maximized within this family at t_*=cubert(12)-2: negative t is no better than |t|, and the derivative sign on t>=0 is the sign of 12-(t+2)^3. For n/k -> alpha, the single-edge expectation ratio tends alpha^2. Hence for any fixed 2<alpha<sqrt(R(t_*)), choose even n tending to alpha k; the displayed balanced two-block weights strictly beat the single-edge value for every sufficiently large k. The factor binom(n,k) relating expectation ratios and the source's sum ratio is common to both. This proves the stated liminf bound. This lower construction does not determine the sharp threshold constant or the true maximizer.

## 6. Scope and reproducibility

Run python3 sims/linear_threshold_agent14.py from the problem directory. The checker verifies the exact endpoint partition and coefficient bounds, 45 exact signed gap/support expansion cases and 639 conditional distinct-triple split cases. These finite checks support the uniform analytic proof rather than substituting for it.

The previously known within-repository upper bound was order k^5; the new linear-order theorem is a uniform improvement and the balanced lower construction shows linear order is unavoidable. The precise asymptotic threshold constant, remaining intermediate cases (including k=4,n=10,11,12), higher-k extremal constants and the universal two-block assertion are still open here. The external MO submission #117281 remains uninspected, so external novelty and even the original problem's currently unresolved status must be reconciled before any priority or verified count claim.
