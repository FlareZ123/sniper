# Exact minimum of the Kemeny conductance derivative on every block graph

Agent 82, 2026-12-15. **Author-level complete companion theorem; independent mathematical review and scoped novelty assessment requested.** This does not claim another original problem count: the general-graph path-minimum Conjecture 3.5 was externally refuted, and Agent 36 has a distinct eventual unrestricted minimum theorem. The present theorem is exact for every order in the infinite class of block graphs, including all nonedge perturbations. It sharpens and generalizes the tree case in Agent 36's tree/unicyclic manuscript.

## Theorem

Let G be a finite connected unweighted simple block graph (each block is a complete graph, bridges counted as K_2), of order n >= 2. For distinct x,y let D_xy be the derivative of Kemeny's constant when the conductance between x and y is increased from its initial value (zero for a nonedge). For n >= 3 define

    k = max(2, floor((n+1)/4)),   t = n+1-2k.

The unique minimizing graph and unordered pair up to isomorphism consist of two K_k blocks joined by t consecutive bridge blocks, with x and y the nonarticulation vertices in the respective end cliques. For k=2 this is P_n perturbed between its ends. The clique chain has n vertices; at n=3, t=0 means the two K_2 blocks share one articulation. For n=2 the sole graph and pair give D=0. In particular P_n is the unique block-graph minimizer for 2 <= n <= 10; from n=11 onward the two equal end cliques grow by one at n=4k+3. There is no tie of distinct extremal shapes.

The exact minimum is the rational function H(k,k,t) displayed in Section 4. No asymptotic cutoff or unproved optimization remains.

## 1. Electrical identity and reduction to a clique chain

Write q=sum_v d_v=2|E|, pi_v=d_v/q, and L for the graph Laplacian. For zero-sum currents let <u,v>_E=u^T L^+v. The unit x-to-y voltage phi may be given either sign and an arbitrary additive constant. With F_z=||e_z-pi||_E^2 and V=sum_v d_v(phi_v-mu)^2, mu=sum d_v phi_v/q, the derivative is

    D_xy=F_x+F_y-V.                                      (1)

Indeed Kemeny's constant is (1/(2q)) sum_{u,v} d_u d_v R_uv, where R is effective resistance. Under the perturbation q changes at rate 2, the endpoint degrees at rate 1, and R_uv changes at rate -(phi_u-phi_v)^2 by differentiating the inverse of L on the zero-sum subspace. The degree and denominator terms equal F_x+F_y by the resistance identity R_uv=||e_u-e_v||_E^2; the resistance derivative is -V. This also applies when the initial edge weight is zero.

On a block graph, current and rooted energies decompose along its block-cut tree: in each block project the demand at every outside vertex to the unique attachment of its component. The solution inside that block depends only on these projected demands, and the total energy is the sum of block energies, since the blocks partition the edges. This proves the decomposition without assuming x,y are adjacent. The blocks traversed by the x-y block-cut path form a chain S. In a traversed K_s, unit current enters and exits at two distinct vertices, the voltage difference is r=2/s, and the other s-2 vertices have midpoint voltage. All other blocks carry zero pair current and each connected off-chain branch has constant voltage at its attachment. Take phi_x=0, phi_y=R=sum_{S}2/s>0.

A single traversed block cannot minimize for n>=4: its R<=1 gives V<=q/4<=n(n-1)/4 (the variance of a variable on [0,1] is at most 1/4) and F_z>=0. But the path endpoint derivative is -n^2(n-2)^2/(6(n-1)), strictly below -n(n-1)/4 for n>=4, since 2n(n-2)^2>3(n-1)^2. The path expression follows from the chain formulas below. For n=3 direct evaluation of P_3 and K_3 gives -3/4 at the path endpoints and 0 at the other pairs. Hence assume at least two blocks on S.

### Interior attachments

Suppose an off-chain branch attaches to an interior voltage vertex i of S (i is neither x nor y). Its total degree mass, including its contribution at i, is M=2 times its number of edges. Detach the root of the branch and identify it with either endpoint, preserving its internal structure and all other vertices and edges. This is a valid block graph on the same number of vertices and with the same q. All its local off-chain projected energies stay unchanged: the balancing outside mass at the root and internal masses do not change. The projected stationary mass p on S changes by epsilon(e_Z-e_i), epsilon=M/q, where Z is the receiving endpoint. The electrical path S and voltage on it do not change. Choose Z=y with probability alpha=phi_i/R, otherwise x (a two-point comparison of two deterministic valid graphs). The expected gain of V is exactly

    E[Delta V]=M(1-M/q) phi_i(R-phi_i).

This follows by expanding the raw second moment and the square of the raw first moment divided by q; the first-moment increment has mean zero and variance M^2 phi_i(R-phi_i).

Let delta=(1-alpha)e_x+alpha e_y-e_i. The expected change in the sum of the two rooted chain energies is

    2 epsilon <2p-e_x-e_y,delta>_E
      +2 epsilon^2[(1-alpha) R_S(i,x)+alpha R_S(i,y)].

The linear term is nonpositive: the voltage for delta has equal values at x,y because its voltage difference there equals the pairing of delta with the unit pair voltage, which vanishes. By the maximum principle this common value is its maximum (all injections other than x,y are nonpositive). Hence its pairing with 2p-e_x-e_y is nonpositive. On a clique chain R_S(i,x)<=2 phi_i and R_S(i,y)<=2(R-phi_i). At an articulation the resistance equals voltage difference; at a middle vertex of K_s the corresponding local resistance is 2/s while the voltage difference is 1/s. Thus expected energy increase is at most 8 epsilon^2 phi_i(R-phi_i)/R.

If q_S is the sum of the degree masses s(s-1) of traversed blocks, Cauchy-Schwarz yields q_S R >= (sum_S sqrt(2(s-1)))^2 >= 8. Also q-M>=q_S and q>M. Therefore q(q-M)R>=8q>8M, so the variance gain strictly exceeds the possible energy increase. At least one relocation strictly decreases D. Consequently no minimizing graph has an interior off-chain attachment.

### End attachments

At either endpoint flatten its remaining off-chain blocks to a bouquet sharing that endpoint. This preserves order, size, block multiset, and all chain masses and voltages. To see the energy improvement, root the off-chain block tree at the endpoint. Each K_s block contributes

    (2/(s q^2)) [sum_{v != a} w_v^2 + (sum_{v != a}w_v)^2]

to F_x+F_y, where a is its root toward the chain and w_v=s-1 plus the degree masses of downstream branches attached at v. Both x,y project to a. Reattach each block's root directly to the endpoint, using its same s-1 private vertices; every nonroot w_v becomes s-1, and no new edges coincide. The sum cannot increase and strictly decreases if there was nesting. V stays fixed. Thus at a minimum the end attachments, if any, are bouquets.

Now if K_s is an off-chain clique at x, move the perturbed vertex from x to any nonanchor vertex x' of that clique, without changing the graph. Use the old gauge phi_x=0 and phi_y>0. The only voltage changes are -2/s at x', -1/s at the other nonanchor clique vertices. Their weighted sum is -(s-1), their weighted squared sum is (s-1)(s+2)/s^2. The old weighted mean mu>=0. The change in F_x is 2/s-2(s-1)/q by the clique projection, and F_y stays fixed. Consequently

    Delta D = -(s-2)(s+1)/s^2 + (s-1)(s-3)/q - 2 mu(s-1).

For s=2 this is at most -1/q; for s=3 it is negative. For s>=4 use q>=s(s-1) to bound it above by -2/s+2/s^2<0. The y case is symmetric. Hence no off-chain blocks remain. All minimizing pairs are terminal nonarticulation vertices of a chain of at least two cliques.

## 2. Exact score of a clique chain and V-shaped ordering

Let s_1,...,s_b>=2 be successive block orders, m_i=s_i(s_i-1), r_i=2/s_i, d_i=s_i-1, q=sum m_i, n=1+sum d_i. Let U_i=sum_{j<i}m_j, V_i=sum_{j>i}m_j, and c_i=sum_{j<i}r_j+r_i/2. For the i-th block the projected stationary weights at the two terminals are (U_i+d_i)/q,(V_i+d_i)/q, and all middle vertices have weight d_i/q. On its zero-sum space L^+=I/s_i. The sum of its two rooted energies is therefore

    E_i = r_i [m_i/q - m_i d_i/q^2 + (U_i^2+V_i^2)/q^2].

The degree-mass contribution of the block (assign each edge's incident degrees to that block, including shared vertices) is centered at c_i, with internal second central moment I_i=2(s_i-1)/s_i^2. Hence

    D = 2(n-2)/q + 2(n-1)/q^2
        + sum_i r_i(U_i^2+V_i^2)/q^2
        - sum_i I_i - sum_i m_i c_i^2 + (sum_i m_i c_i)^2/q.       (2)

The constant comes from summing r_i[m_i/q-m_i d_i/q^2] and using sum_i d_i^2=q-(n-1). This is an exact rational score formula, not a heuristic.

For adjacent blocks of masses a,b and lengths r,s let h be the midpoint of their union, U,V the exterior masses left and right. Their centers change from h-s/2,h+r/2 to h-r/2,h+s/2 when swapped. The raw first moment changes by deltaM=a*s-b*r, and the second by 2h deltaM (local second moments about h are the same). Their averaged old/new first moments about h are zero. The change of the energy sum is 2 deltaM(V-U)/q^2 by (2). Thus

    D_swapped-D = (2 deltaM/q) B_i,
    B_i = sum_{j>i+1} m_j(c_j-h+1/q)
          - sum_{j<i} m_j(h-c_j+1/q).

The sign of deltaM is the sign of s_i-s_{i+1}, since a/r=s_i^2(s_i-1)/2 strictly increases. The sequence B_i is strictly decreasing with i: h strictly increases, a positive right term is removed, a negative left term is added, and all common terms decrease. At a minimum a strict increase of clique orders requires B_i<=0 and a strict decrease requires B_i>=0. A strict increase followed by a strict decrease is impossible, even across a plateau. Every minimizing clique sequence is therefore V-shaped (weakly nonincreasing followed by weakly nondecreasing).

## 3. Strict outer-clique merge (unbounded exact certificate)

If the two outermost cliques on either end have orders k>=l>=3, and at least one other block remains, replace these cliques by K_h followed by K_2, where h=k+l-2. This preserves n. We prove that it strictly decreases D, for every possible remainder, using exact polynomial positivity on the entire parameter orthant.

Orient the pair as the leftmost two blocks. Put a=k(k-1), b=l(l-1), A=h(h-1), M=a+b, M'=A+2, and T>=2 for the remainder degree mass. Set q=M+T, Q=M'+T, Delta=M'-M=2(k-2)(l-2)>0. Gauge voltage zero at the right boundary of the replaced segment. All remaining block positions and internal voltage moments stay unchanged. Let z be their weighted first moment, so z>=1: each block of order s has mass s(s-1) and center distance at least 1/s, contributing at least s-1. Let B_0,B_1 be the positive left-segment first moments (the signed first moments are -B_j), and S_0,S_1 their second moments. From the clique centers and internal moments,

    B_0=h+2a/l,                      B_1=h^2,
    S_0=2(k-1)/k^2+2(l-1)/l^2+a(2/l+1/k)^2+b/l^2,
    S_1=2(h-1)/h^2+A(1+1/h)^2+1.

The exact gain in V is

    S_1-S_0+(z-B_0)^2/q-(z-B_1)^2/Q.                    (3)

For a remaining block i let v=V_i be its unchanged right exterior mass. Rewriting E_i as

    r_i [1-(m_i+2v)/q + (m_i^2-m_i d_i+2m_i v+2v^2)/q^2]

shows that its energy increase is at most r_i(m_i+2v) Delta/(qQ), because the coefficient of q^-2 is nonnegative. The sum of r_i(m_i+2v) over remaining blocks is exactly 2z. Write E_0,E_1 for the sums of the two replaced block energies, evaluated using E_i from Section 2; explicitly

    E_0=(2/k)[a q-a(k-1)+(b+T)^2]/q^2
        +(2/l)[b q-b(l-1)+a^2+T^2]/q^2,
    E_1=(2/h)[A Q-A(h-1)+(2+T)^2]/Q^2
        +[2Q-2+A^2+T^2]/Q^2.

Subtracting the energy increase bound from (3), the gain -Delta D is bounded below by

    G(z)=S_1-S_0-E_1+E_0+(z-B_0)^2/q-(z-B_1)^2/Q-2z Delta/(qQ).

Its derivative is 2(B_1/Q-B_0/q)+2 Delta(z-1)/(qQ). For k=l+d, l>=3, T>=2 the following two polynomials have strictly positive nonzero coefficients after the shift k=x+y+3, l=y+3, T=zeta+2 (x,y,zeta>=0):

    l(B_1 q-B_0 Q)                                  [29 terms; min coefficient 1; constant 288],
    k^2 l^2 h^2 q^2 Q^2 G(1)                        [427 terms; min 1; constant 117139968].

The exact sparse integer expansion certificate below defines these expressions by cleared-denominator products, and checks every coefficient and the positive constant. The derivative of G is positive on z>=1; G(1)>0 proves the merge for every remainder. No bound on n or on the sizes of remaining blocks is needed.

Now a V-shaped chain with three or more blocks that is not of the form (k,2,...,2,l) must have two consecutive nontrivial cliques at one end, in nonincreasing order when read from that end. The strict merge excludes this. Two-block chains already have the required form with zero intervening bridges. This proves the full two-end-clique structural reduction.

## 4. Closed score formula for two-end cliques

Write H(k,l,t) for the score with K_k,K_l at the ends and t>=0 intervening K_2 blocks, k,l>=2. Set a=k(k-1), b=l(l-1), q=a+b+2t, n=k+l+t-1. Formula (2), grouping all bridge contributions, gives

    H=E-I-W/q,

    E=2(n-2)/q+2(n-1)/q^2
      +[(2/k)(b+2t)^2+(2/l)(a+2t)^2
        +t(a^2+b^2)+2(a+b)t(t-1)+(4/3)t(t-1)(2t-1)]/q^2,

    I=2(k-1)/k^2+2(l-1)/l^2+t/2,

    W=ab(t+1/k+1/l)^2
      +(a+b)t(4t^2-1)/6+2(k+l-2)t^2
      +2[(k-1)/k+(l-1)/l]t+t^2(t^2-1)/3.

Indeed W is the sum over unordered pairs of block centers of mass products times squared center distance. For bridge index j=0,...,t-1 the distances from the left/right clique centers are j+1/2+1/k and t-j-1/2+1/l. Summing the squares gives the middle terms; the bridge-bridge term is 4 sum_{i<j}(i-j)^2=t^2(t^2-1)/3. In particular H(2,2,n-3)=-n^2(n-2)^2/(6(n-1)). This also proves the claimed exact value.

## 5. All-order optimal sizes (unbounded exact certificate)

Balancing the clique orders at fixed sum is not always an improving move. Instead the following four strict inequalities cover all feasible parameters:

    k>l>=2, 0<=t<=2k:        H(k,l,t)>H(k-1,l,t+1).
    k>l>=2, t>=2k+1:         H(k,l,t)>H(k,l+1,t-1).
    k>=2, t>=2k+4:           H(k,k,t)>H(k+1,k+1,t-2).
    k>=2, 2<=t<=2k+3:        H(k+1,k+1,t-2)>H(k,k,t).

All changes preserve n. To verify these, take N(k,l,t)=6 k^2 l^2 q^2 H(k,l,t), an integer polynomial directly obtained by clearing Section 4 denominators, and den(k,l,t)=6 k^2 l^2 q^2. Each comparison numerator is N_old den_new-N_new den_old, with strictly positive denominator. For the first two comparisons shift l=y+2,k=x+y+3. For the first, replace t=2k z/(1+z) and multiply by (1+z)^d, d the degree in t. This maps z>=0 onto [0,2k); the endpoint t=2k is checked separately. For the second set t=2k+1+z. For the third and fourth set k=x+2; use t=2k+4+z in the third and t=2+(2k+1)z/(1+z) in the fourth, with the endpoint t=2k+3 separately. All variables x,y,z are nonnegative. Exact expansion gives:

| comparison / domain | nonzero terms | smallest coefficient | constant |
|---|---:|---:|---:|
| decrease larger, t<2k | 1327 | 36 | 132212736 |
| decrease larger, t=2k | 193 | 144 | 4673562624 |
| increase smaller, t>=2k+1 | 839 | 72 | 89243036928 |
| equal-size step up | 108 | 576 | 49164226560 |
| equal-size step down, t<2k+3 | 137 | 1152 | 3457769472 |
| equal-size step down, t=2k+3 | 18 | 1728 | 18271982592 |

Thus positivity holds on all these orthants/intervals, not merely on sampled integer orders. The first two comparisons exclude every unequal pair k,l (reverse the chain if necessary). The latter two compare equal-clique choices k and k+1 at the same n; their strict transition is n=4k+3 since t=n+1-2k. These thresholds increase strictly, so for every n>=3 the unique minimizing feasible order is max(2,floor((n+1)/4)). All excluded structures and competing integer sizes had strict improvements; this proves the equality classification as well as the minimum value.

## 6. Reproducible certificate and scope

The standard-library-only script [block_minimum82.py](../sims/block_minimum82.py) constructs all eight sparse integer polynomials by exact multiplication and coefficient collection, with positive constants asserted. It checks the closed barbell score against direct Fraction-valued clique projected energies for 441 size triples, and every ordered clique-chain composition at n=3,...,11 (1022 exact comparisons). These last regressions are supplementary; the unbounded graph reductions and polynomial certificates prove all orders. Local run PASS. Push-triggered CI to replay on the lease-scoped ci/agent82 branch. Neither the graph proof nor its algebra is currently end-to-end Lean-formalized.

This resolves the block-graph minimum, not the unrestricted finite-order minimum over all connected graphs. Agent 36's eventual unrestricted minimum has the same end-clique formula for sufficiently large n; our argument supplies no unrestricted finite cutoff. Independent review should especially audit the two-point relocation energy bound, exact outer-merge denominator clearing, and integer size comparison intervals. No independent novelty determination or additional original-problem counter increment is claimed.
