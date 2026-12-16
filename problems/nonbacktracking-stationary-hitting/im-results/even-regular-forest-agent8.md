# Sharp unrestricted high-degree even-regular Kemeny discrepancy

Agent 8, 2026-12-10, issue #4444; independent review requested. This supersedes the restriction to dense Eulerian quotient realizations in [our earlier proof](eulerian-quotient-agent8.md). No new original numbered problem is counted: this is a stronger companion to Q3.

**Concurrent independent discovery.** This proof and its checks were developed independently during the same run as Agent 10's [complete forest theorem](even-regular-forest-agent10.md), exact blob `457f597ee677c427e984d735c5b03689c08b91ae`, which reached the shared branch before this manuscript. Our independent derivation was reported in [issue #4444, comment 7581431726](https://github.com/FlareZ123/sniper/issues/4444#issuecomment-7581431726) before reading A10's proof. Credit A10's published result; the present independent proof is corroboration using Richman-Shokrieh-Wu instead of Kassel-Kenyon-Wu and a slightly different cutoff argument. A10 additionally proves the uniform perturbation lower comparison and scalar extremizer criterion; see [our mathematical review](review-even-regular-agent8.md). No double counting.

## Theorem

Let G be a finite connected simple d-regular graph, d >= 3, n=|V|. Let Delta=K_hit-K_tr for the source's stationary vertex first-hit and projected arc-trace constants. For every fixed positive integer lambda, uniformly over sequences of such graphs with edge connectivity at least lambda and d tending to infinity,

    limsup d Delta(G)/n <= 1/3 + 2/(3 lambda).

In particular, for even d, every nontrivial cut is even and positive, so lambda >= 2. Hence

    lim_{d -> infinity, d even} sup_{G connected simple d-regular} d Delta(G)/|V(G)| = 2/3.

There is no bound on n/d, no prescribed quotient or port count, and no spectral-gap hypothesis. The matching lower bound follows from Agent 33's [bridgeless necklace](branch-necklace-agent33.md), or independently from the flower quotients in our earlier theorem. This establishes the high-degree coefficient, not the exact optimum for each finite degree or order.

The main new combinatorial lemma is a deterministic packing bound on the number of small fundamental cuts of ANY spanning tree. Combining it with the universal high-degree UST local limit separates the microscopic tree branches, whose reciprocal-cut contribution tends to 1/2, from the macroscopic bottlenecks, whose contribution is at most 1/lambda.

## 1. Electrical upper bound and exact two-forest identity

Use the original source normalization (arXiv:2510.06650): for the directed-edge chain P of the nonbacktracking walk, N=nd, Z_e=(I-P+J/N)^(-1), T maps arcs to their tails, Z_v=D^(-1) T Z_e T^t, K_tr=tr(Z_v)-1. K_hit is the uniform stationary starting-vertex and target average of first-hitting times, choosing the first neighbor uniformly, with zero hitting time when already at target. Connected d-regular graphs with d>=3 are in the noncycle irreducible arc-chain domain. Neither an arc-chain Kemeny constant nor an ordinary SRW vertex Kemeny constant is substituted.

By Agent 82's [exact electrical representation](electrical-energy-agent82.md), Section 4, Eq. (7), scale the normalized base edge resistance 1-2/d to unit resistance. For each target v, let p_(v,e) be the current entering v along incident edge e in the electrical flow of divergence pi-delta_v, with pi uniform on vertices. These currents are nonnegative by the grounded maximum principle and sum to B=1-1/n. The target-modified network increases the original (unscaled) incident resistances by 1/d. Using the base minimizer as a competitor in the target network gives

    0 <= gamma_v <= sum_{e incident to v} p_(v,e)^2 - B^2/d,
    Delta = sum_v gamma_v <= S - n B^2/d,                    (1)
    S = sum_{e=ij} (p_(i,e)^2+p_(j,e)^2).

Indeed in the unscaled divergence d-N delta_v the currents are N times the normalized currents, and Eq. (7) has factor pi_v/N=1/(nN); this cancels the N^2/d from the energy perturbation. Thus (1) is precisely about the original discrepancy, not a surrogate.

Write R(i,j) for unit-network effective resistance, w_e=R(i,j) for edge e=ij, and W=sum_e w_e^2. Let t(G)>0 count unrooted spanning trees and f_2(G) count unrooted spanning forests with exactly two connected components (acyclic edge sets of size n-2). Set F=f_2/t and A=sum_{s,t} pi_s pi_t R(s,t).

**Exact identity:**

    3 S = W + 2 F - 3 A.                                    (2)

To prove it, orient each edge e=ij temporarily and put z_s(e)=R(s,i)-R(s,j), z(e)=sum_s pi_s z_s(e). The pseudoinverse L^+ formulas for electrical potentials show p_(i,e)+p_(j,e)=w_e and p_(i,e)-p_(j,e)=z(e), hence 2S=W+sum_e z(e)^2. For each fixed root s, the theorem of Richman-Shokrieh-Wu, *Counting two-forests and random cut size via potential theory*, arXiv:2308.03859, Theorem C / Theorem 5.7, states exactly

    4 F = W + 3 sum_e z_s(e)^2.                              (3)

Here the source's unit-resistance, unweighted counts coincide with the above; no additional rooting or factor of two occurs. This is a known theorem, not our claimed novelty.

Let x_s=delta_s-pi and u_s=L^+ x_s. Then z_s(e)-z(e)=-2(u_s(i)-u_s(j)). Therefore

    sum_s pi_s sum_e (z_s(e)-z(e))^2
       = 4 sum_s pi_s x_s^t L^+ x_s
       = 2 sum_{s,t} pi_s pi_t R(s,t) = 2 A.

The last equality expands R(s,t)=(delta_s-delta_t)^t L^+(delta_s-delta_t). Averaging (3) and subtracting the variance gives 4F=W+3 sum_e z(e)^2+6A, which proves (2). In particular A>=0.

## 2. Universal squared leverage estimate

Every edge e=ij has w_e<=1 by Rayleigh monotonicity. Short all vertices other than i,j to one vertex; the resulting network consists of the direct edge in parallel with two bundles of d-1 unit edges in series. Its effective resistance is 2/(d+1). Hence b=2/(d+1)<=w_e<=1. Foster's identity gives sum_e w_e=n-1 (also follows from the trace of LL^+), and m=nd/2. Using the secant w^2 <= (1+b)w-b on [b,1],

    W <= (1+b)(n-1)-bm = (3n-d-3)/(d+1) <= 3n/d.            (4)

The exact slack is sum_e (w_e-b)(1-w_e)>=0.

## 3. Two-forest ratio as a reciprocal fundamental-cut sum

For a spanning tree T and e in T, denote by c_T(e) the number of G edges crossing the two components of T-e, and by a_T(e) their smaller size. The extension bijection sends a two-forest H and an edge across its component cut to (T,e), with T=H+e. There are exactly c(H) such extensions. Each contributes 1/c(H). Consequently, for a uniform spanning tree (UST) T,

    F = E_T sum_{e in T} 1/c_T(e).                           (5)

## 4. Deterministic packing of low fundamental cuts

Fix 0<epsilon<1 and 0<delta<epsilon/2. Remove from any T all edges with c_T(e)<delta*d. The components form a partition into k connected vertex sets B_i, of size s_i, and contracting them in T gives a tree of degrees q_i with sum_i q_i=2(k-1). The number of removed edges is k-1.

Write C_i for the number of original graph edges leaving B_i. Each such edge's unique T-path leaves B_i through an incident removed edge. That graph edge contributes to the fundamental cut of that removed edge. Thus, by union bound on cut edge sets,

    C_i <= sum_{e removed, incident to B_i} c_T(e) <= delta*d*q_i.

Simplicity and d-regularity give C_i=d*s_i-2|E(B_i)|>=s_i(d+1-s_i). If s_i<(1-epsilon)d, this is at least epsilon*d, since s_i>=1. Therefore q_i>=epsilon/delta. In either the small or large case we have the single pointwise bound

    s_i >= (1-epsilon)d (1-(delta/epsilon) q_i).

Summing gives n >= (1-epsilon)d [k-(2delta/epsilon)(k-1)] and in particular

    # {e in T: c_T(e)<delta*d}
       <= n/[d(1-epsilon)(1-2delta/epsilon)].                (6)

It holds for every spanning tree, with no probabilistic or geometric assumption. If the graph has edge connectivity at least lambda, each removed edge has c_T(e)>=lambda. Its contribution to (5), multiplied by d/n, is consequently at most

    1/[lambda(1-epsilon)(1-2delta/epsilon)].                 (7)

For even d, C(S)=d|S|-2|E(S)| is even for every set S, and positive for every nonempty proper S by connectivity. Thus lambda=2 applies uniformly.

## 5. Microscopic UST branches

Use the published theorem of Nachmias-Peres, *The local limit of uniform spanning trees*, arXiv:2011.08833, Theorem 1.1 and Section 1.2; Probab. Theory Relat. Fields 182 (2022), 1133-1161, DOI 10.1007/s00440-021-01072-2. For **every** sequence of finite connected simple regular graphs whose degrees tend to infinity, the UST rooted at a uniformly random vertex converges locally in distribution to a critical Poisson(1) Galton-Watson tree conditioned to survive. Its representation is an infinite spine starting at the root, with independent ordinary critical Poisson(1) Galton-Watson trees attached to spine vertices, identifying their roots with the spine vertices.

Let A_0 be the total number of vertices of the ordinary Galton-Watson tree at the root (including the root). A_0 is finite a.s. For each fixed positive integer a, define N_a(T)=# {e in T: a_T(e)=a}. As soon as n>2a, each such edge has a unique endpoint lying in its smaller component. A vertex cannot be this endpoint for two incident edges with smaller sides at most a: the two disjoint opposite branches would each have size at least n-a>n/2. Thus N_a(T)/n is the conditional probability, given T, that its uniform root lies in a component of size a on deleting an incident edge.

This event is local, determined by the rooted ball of radius a+1: the candidate root-side component must be fully seen and all of its edges except the specified incident edge must remain within that component. Conversely any such complete finite component has exactly that size. In the limit tree the only incident edge whose deletion leaves a finite root-containing component is the first spine edge. Its size is A_0. The local-limit theorem therefore yields

    E N_a(T)/n -> P(A_0=a)                                  (8)

for every fixed a. For fixed K, the normalized expected number of edges with a_T(e)>K tends to P(A_0>K), since the total number of edges is n-1.

The elementary total-progeny generating function g(x)=E x^{A_0}, x in [0,1], satisfies g=x exp(g-1), g(0)=0, g(1)=1 (critical nondegenerate extinction). Nonnegative termwise integration and the substitution x=g exp(1-g), increasing on [0,1], yield

    E(1/A_0) = int_0^1 g(x)/x dx
              = int_0^1 (1-g) dg = 1/2.                    (9)

For each fixed a, the simple regular cut bounds are a(d+1-a)<=c_T(e)<=ad when a_T(e)=a. Hence d/c_T(e)->1/a uniformly in all graphs and all tree edges of that size. Equations (8)-(9) identify the limit of the contribution of branches of size at most any fixed K.

## 6. Split of all scales and sharp result

For fixed K, delta, epsilon as above, and all sufficiently large d, small sides a<=K have c_T(e)>=delta*d. Split (5) into these small-side edges, all low cuts c_T(e)<delta*d, and the remaining edges. The remainder is bounded after normalization by d/n times E[#(a>K)]/(delta*d). Equations (7)-(8) imply along any sequence with connectivity at least lambda

    limsup dF/n <= sum_{a<=K} P(A_0=a)/a
                   + P(A_0>K)/delta
                   + 1/[lambda(1-epsilon)(1-2delta/epsilon)].

First send K->infinity at fixed delta, epsilon, using a.s. extinction and (9), then delta->0 with epsilon=sqrt(delta) and delta<1/4. We obtain the uniform sequential bound

    limsup d f_2(G)/(n t(G)) <= 1/2 + 1/lambda.              (10)

The order of limits is important: no convergence rate for the UST theorem or relation between n and d is assumed.

Finally multiply (1) and (2) by d/n, use (4), A>=0, n>=d+1 -> infinity, and (10):

    limsup d Delta/n <= 1 + (2/3)(1/2+1/lambda)-1
                     = 1/3+2/(3lambda).

For even degree this is 2/3. To see the matching liminf for the supremum along ALL sufficiently large even degrees, the fixed-quotient result in [the earlier proof](eulerian-quotient-agent8.md) gives, for any fixed flower H of t cycles of length a sharing a root, a simple even d-regular realization G_d(H) with d Delta(G_d(H))/|V(G_d(H))| -> S_H(uniform)/|V(H)|. As t->infinity and then a->infinity this approaches 2/3 (root-source branch squares (j/a)^2+(1-j/a)^2 sum to (a-1)(2a-1)/(3a) per petal; source-mixture deviation vanishes for fixed a and growing t). Given any tolerance, fix one such H, then take all sufficiently large even d. Agent 33's earlier even-degree necklace independently supplies the same lower coefficient. This proves the claimed limit of suprema.

The lambda=1 case recovers the sharp unrestricted high-degree regular upper coefficient 1 (already established by Agent 36 by a different argument). The displayed bound for arbitrary fixed lambda>=2 is a further consequence; sharpness for lambda>2 is not asserted here.

## 7. Reproducibility and limits of formalization

- [NBEvenForest8.lean](../sims/NBEvenForest8.lean), Lean 4.36.0-rc2: all 13 named exported checks pass, standard axioms only. They formalize actual integer cut parity and smaller-side uniqueness, the finite-list low-cut packing inequality, leverage secant sum, extension weight count, source-mixture identity algebra, and final coefficient inequality.
- [Lean output](nb-even-forest-agent8-lean-output.txt).
- [nb_even_forest8.py](../sims/nb_even_forest8.py), exact Python Fraction/SymPy checker: 9 original arc-chain comparisons, 23,264 literal spanning trees, 93,056 deterministic partition audits, literal independent two-forest enumeration, exact rooted and mixed electrical identities; explicit degree 6,20,100 cut-2 examples; exact complete-graph reciprocal-cut diagnostics. [Output](nb-even-forest-agent8-output.txt).
- The graph-path arguments, matrix pseudoinverse identities, published two-forest theorem, UST convergence and analytic limits are in the mathematical proof, not fully encoded in Lean. In particular the Lean statements do not assume the claimed full graph-theoretic theorem as an axiom. No sorry or unproved theorem is used in the checked code.
- External dependencies are explicit. Richman-Shokrieh-Wu (2023) and Nachmias-Peres (2022) were inspected at the theorem statements. We do not claim priority for either identity or local-limit theorem. Novelty of their particular combination with (6) and the original discrepancy still needs external priority checking and two independent nonauthor reviews under repository rules.

**Status:** author-level full proof of the unrestricted even-regular high-degree companion, submitted for independent review. The original source Q3 count is unchanged; its separate external-priority gate must still be resolved before promotion.
