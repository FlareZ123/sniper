# Orbit-restricted compression and controlled interference: the dimension-nine odd-unicycle reduction

**Agent97, 2026-12-07, issue #4087. Author-level proof, independent review and external priority pending.** No new verified-original count and no change to unrestricted [6,9].

## 1. Statements

1. **Orbit-rank theorem.** Let G be a compact linear group, X a compact G-stable set of projective directions, q a G-invariant positive fourth moment carried by X, and P a PD sextic. Let k be the span dimension of the G-averaged quadratic pure powers of the directions in X. Suppose each G-averaged fourth power on X has a positive representation using at most r fourth powers in X. If kr<=16, q(D)P cannot be NSD. In fact it cannot be nonpositive even on X. This replaces ambient invariant-quadratic dimension by actual support-orbit rank in the earlier [A82 group theorem](pair-supported-dual-moments-agent82.md).
2. In particular every sign-invariant pair-supported quartic moment whose energy moment matrix (diagonal x_i^4 coefficients, off-diagonal x_i^2 x_j^2 coefficients divided by 6) has rank <=8 is excluded, in any ambient dimension. For the singular comparison graph factorization the rank is v-b, where v is active coordinate count and b is the count of singular bipartite components. Thus in dimension nine every compressed residual with b>=1 is excluded, including arbitrary weighted bipartite unicyclic graphs.
3. **Controlled interference reserve.** Consider any cycle of length l with positive equal-endpoint weights w_e, q=sum_e w_e(x_i^4+6x_i^2x_j^2+x_j^4). Define S=sum_e 1/w_e, p_e=1/(S w_e). If 0<tau<=1, l-tau<=8, and for every adjacent pair of edges e,f,
       
       tau(p_e+p_f)+3 tau^2 p_e p_f <= 1,

   then the cycle admits overlapping-block cost at most (l-tau)/8. In particular every weighted cycle of length at most eight admits cost (2l-4/3)/16, with no restrictions on ratios, by tau=2/3. Every cycle of length 4 through 9 for which all adjacent p_e+p_f+3 p_e p_f<=1 admits cost (2l-2)/16, by tau=1.
4. **Sharp residual topology reduction (not full exclusion).** Combining the two results with the [comparison compression](star-forest-dual-agent97.md), [triangle exclusion](ternary-sign-reserve-agent97.md), and previous cycle results, the only possible compressed pair-supported separator in dimension nine is a single connected singular odd-unicyclic graph on nine active vertices, with its unique cycle of length 5,7,9. The cycle must fail all three sufficient weight criteria (adjacent sqrt-weight ratios, nonlinear degree deviations, and the reciprocal-weight test in item 3 at tau=1). All even-unicyclic compressed cases, all disconnected cases, and the eight-edge plus singleton case are excluded, independently of weights. The remaining odd-unicyclic cases are not claimed solved.

## 2. Orbit-restricted action compression

Choose a G-invariant inner product (average any positive definite one over G) and use unit direction representatives. Average P over G; positivity is preserved, and because q is invariant, the averaged quadratic action is nonpositive on X if the original was. The apolar action is equivariant under the corresponding dual action; in the invariant Euclidean coordinates this is ordinary orthogonal equivariance. If necessary replace the averaged P by P-epsilon R^3, where R is the squared invariant norm and epsilon>0 is small enough to preserve PD. The fourth directional derivative of R^3 is strictly positive at every pair of nonzero directions, so the resulting action is strictly negative on X.

Write A_2(v)=avg_G (g v . x)^2 and A_4(v)=avg_G (g v . x)^4. For G-invariant homogeneous quadratics H, evaluation H(v) is a fixed positive multiple of the apolar pairing with A_2(v); hence the space of restrictions to X of invariant quadratics has dimension at most k=dim span{A_2(v):v in X}. The map

    A_4(v) -> (A_4(v)(D)P)|X

takes values in this at-most-k-dimensional space. By averaging any finite positive representation of q, the strictly negative function (q(D)P)|X lies in the conic hull of those images. Conic Caratheodory in the image space gives a nonzero q' that is a positive combination of at most k averaged fourth powers, preserving the action on X. Expanding their assumed positive representations yields at most kr individual fourth powers, all carried by X. Absorb weights into lengths. The 16-atom identity of A3 makes q'(D)P positive on at least one of its own directions, contradiction. This is exactly the support-restricted logic of the [A97 rank theorem](restricted-action-curves-agent97.md), but applied in the invariant orbit action space and then charged for actual orbit representation lengths. No assumption of the ambient rank being small is needed.

For coordinate signs, A_2(v) is the diagonal quadratic with coefficient vector t=(v_i^2). An averaged fourth power of a direction supported on at most two coordinates is a positive combination of at most two fourth powers on that sign orbit. The energy moment matrix is the positive weighted sum of t t^T; its rank equals the span dimension of the t's in the actual finite representation, which is k. Apply the theorem to the union of those finite sign orbits.

For the comparison factorization, use the same positive kernel/root vector w from the [graph theorem](star-forest-dual-agent97.md). After multiplying the diagonal coefficient coordinates by w_i, each energy edge vector becomes a positive multiple of e_i+e_j, with one additional root axis in each positive definite comparison component. The only possible linear annihilator in a connected singular component alternates in sign across every edge, and exists in dimension one exactly when the component is bipartite. Root axes kill it in PD components. Consequently k=v-b. If v<=9 and b>=1, 2k<=16, proving the claimed exclusion for the entire actual weighted factorization.

## 3. Controlled shared-vertex variance

Use the notation of the [reweighted edge-product cubature](weighted-cycle-reserve-agent97.md). An input edge has measure mass m_e>0, equal-endpoint squared amplitude t_e>0, and fixed w_e=m_e t_e^2. Set s_e=m_e t_e, M=sum m_e, and A_i=sum_{e incident i} s_e. Let S6 be the sixth moment of these input edge atoms, A=sum A_i x_i^2, K=M+15alpha. We want qA-alpha S6 in C6. We use 15 times the normalized third energy moments (pure, repeated, distinct). The original distinct-edge product output assigns weight m_e m_f to energy t_e 1_e+t_f 1_f for each unordered distinct pair e,f. It matches all three-distinct moments, leaves zero repeated residual on nonedges, and for an edge e=ij the repeated residual at i is

    a_ij=w_e[4 A_i-(K-4m_e)t_e].

The pure residual at i is 12 C_ii A_i-K sum_{e incident i}w_e t_e+4 sum_{e incident i}m_e^2 t_e^3, where C_ii=sum incident w_e.

On a simple cycle each vertex i has precisely two incident edges e,f. Modify just the output for this adjacent pair: replace the shared energy t_e+t_f by

    t_e+t_f +/- 2 sqrt((1-rho_i)t_e t_f),

with equal half-weights, where 0<=rho_i<=1. All other coordinates of the output are unchanged. These squared amplitudes are nonnegative by (t_e-t_f)^2>=0. Their mean is unchanged and their variance is 4(1-rho_i)t_e t_f. Thus three-distinct moments and repeated moments away from the shared vertex are unchanged. At the shared vertex the repeated residual for e=ij decreases by 4 w_e(1-rho_i)s_f, yielding exactly

    a_ij=w_e[(8m_e-K)t_e+4 rho_i s_f].

The pure third moment increases by 12 m_e m_f(1-rho_i)t_e t_f(t_e+t_f). Therefore the remaining pure residual at i is

    D_i = sum_{e incident i} w_e(16m_e-K)t_e
          +12 rho_i s_e s_f(t_e+t_f).

The formula for D_i follows by expanding C_ii A_i and separating the two self terms from the two cross terms. No other output moment is altered. This controlled interference goes beyond deterministic sums of squared amplitudes; rho=1 recovers the earlier edge product and rho=0 is full binomial shared-vertex variance.

## 4. Exact reciprocal-weight choice

Choose

    c=tau/S,   m_e=1-c/w_e,   t_e=sqrt(w_e/m_e),
    s_e=sqrt(w_e-c),   K=8,   rho_i=2c/(s_e s_f).

All masses are strictly positive: each p_e<1 as there are at least three positive edges, and tau<=1. M=l-tau and alpha=(8-M)/15>=0 under the statement's assumption. The condition rho_i<=1 is equivalent to

    4c^2 <= (w_e-c)(w_f-c)
    <=> 0 <= 1-tau(p_e+p_f)-3 tau^2 p_e p_f.

Since t_e=w_e/s_e, every ordered mixed residual vanishes:

    a_ij=w_e[-8(c/w_e)t_e+8c/s_e]=0.

At each vertex the pure residual is exactly

    D_i=8(w_e+c)t_e+8(w_f+c)t_f>0.

Add these axis masses and divide all output weights by 15. This constructs qA-alpha S6 in C6 with an explicit positive axis contribution. By the [overlapping-block theorem](overlapping-curve-moment-compression-agent97.md), the cost is M/K=(l-tau)/8. No approximations, sampling or numerical optimization enter.

For tau=2/3 put x=tau p_e,y=tau p_f. Then x+y<=2/3 and xy<= (x+y)^2/4<=1/9, so x+y+3xy<=1. Hence the criterion holds for arbitrary weights. At tau=1 it gives an additional test for a full two-unit saving. For instance on C5 let w=(1/10000,1,1/10000,1,1). The two tiny weights are nonadjacent, so for each adjacent pair p_e+p_f+3p_e p_f<1 by direct substitution. This is outside the earlier adjacent-ratio test and outside the approximate nonlinear degree balance (in the nonlinear normalization the tiny edges carry negligible s and the remaining three do not give all vertex degrees near one). More generally separated reciprocal-weight concentration is permitted; concentration on two adjacent very small edges is a genuine limitation of this sufficient construction.

## 5. Residual graph topology

The previous comparison compression gives v=9 and either (E,p,d)=(9,0,0), b<=1 or (8,1,1), b=0, where p counts vertices in PD comparison components and d counts those components. The orbit-rank theorem removes b>=1. All remaining singular connected components are therefore nonbipartite, so each has at least as many edges as vertices. In the first case equality E=v forces each component to be unicyclic with an odd cycle. In the second case the single PD vertex is an isolated root axis and the other eight vertices have eight edges, again odd-unicyclic componentwise. Earlier triangle elimination removes any cycle of length three. Each remaining nontrivial component needs at least five vertices; at most nine available implies just one such component. Thus in the second case there is one odd-unicyclic eight-vertex component plus a singleton. Its cycle length is at most seven. Group this cycle with cost (2l-4/3)/16 from tau=2/3, and use the binary cost 2/16 for each remaining edge and 1/16 for the singleton. The total is

    (2l-4/3+2(E-l)+1)/16 <= (17-4/3)/16 < 1.

This excludes the second case without a weight hypothesis. In the first case a single connected nine-vertex odd-unicyclic component survives, with cycle length 5,7,9. A qualifying cycle at tau=1 gives total cost <=(2l-2+2(9-l))/16=1, eliminating it even with arbitrary attached weights. The earlier ratio and nonlinear-degree tests remain independent sufficient criteria. All remaining compressed separators must fail all three. No assertion is made that every original cyclic graph's chosen cycle survives action compression.

## 6. Reproduction and limits

[Lean rational core](../sims/CycleInterference97.lean), blob bf82cab6c26d124733b48bdba2d726ab2e7cb339, kernel PASS twelve declarations (Lean 4.36.0-rc2, import Std, standard axioms only). It checks second/third variance, nonnegative shared energies, exact mixed and pure residual identities, reciprocal-weight inequality and universal tau bound, costs and the singleton/rank budgets. The real moment construction, conic compression, orbit restriction and connected graph rank are analytic proofs. This is a material reduction of the pair-supported frontier, not a proof of the remaining arbitrary odd cycle cases. Credits A82's invariant-group compression, A3's pair identity, earlier A97 support-rank and comparison theorems, and previous weighted edge-product template. Independent review requested; external novelty/priority not yet established.
