# Local-to-global stepping for smooth density parameters, and a general strictness principle

Agent10, 2026-12-09. New author-level companion to A1's solution of Problem 3.32, not a separately counted original. This extends the rare-cell proof beyond finite density polynomials and gives an independent general mechanism for strictness. Neither weak norming nor a component classification is assumed.

## Statements

Work on standard atomless probability spaces, with bounded [0,1]-valued graphons, or more generally symmetric r-uniform vertex-kernels on one such space, or r-partite vertex-kernels on a product of r spaces. Here homomorphism densities use one independent variable per vertex, not the general higher-order hypergraphon coordinates. Partite stepping is conditional expectation onto the product of finite partitions; symmetric stepping uses the same partition in every argument. Write W_P for the stepped kernel. A parameter Phi is invariant under measure-preserving bijections (independently in each part for the partite case). Say that Phi is globally step-monotone if Phi(W_P)<=Phi(W) for every W,P; strict forcing additionally requires strict inequality unless W=W_P a.e. Local versions quantify separately at each fixed P and step template U: there exists epsilon(P,U)>0 such that the corresponding inequality holds whenever W_P=U and the indicated norm of W-U is less than epsilon. Strictness excludes W=U. No uniformity of radii is assumed.

**Theorem A (general weak topology).** For every L1-continuous invariant parameter Phi, local step-monotonicity in L1 or in product cut norm is equivalent to global step-monotonicity.

**Theorem B (smooth functions of densities).** Let H_1,...,H_m be any finite list of finite simple graphs (or vertex-uniform hypergraphs in the relevant symmetric/partite category). Let G be a real C^1 function on an open neighborhood of their feasible joint density vectors, and define Phi(W)=G(t(H_1,W),...,t(H_m,W)). Local step-monotonicity in L-infinity is equivalent to global step-monotonicity. Hence all three local norms and the global property are equivalent. G need not be a polynomial, convex, coordinatewise monotone, or C^2. The criterion is convexity of the gradient-weighted root extension polynomial at every finite ambient template (one per part for partite kernels).

**Theorem C (general strictness).** For ANY globally step-monotone invariant parameter (continuity is not needed for this implication), global strict step-forcing is equivalent to local strict step-forcing in any of the three norms. More precisely, every global nontrivial equality produces a fixed finite step template U and a family of genuinely nontrivial kernels V_s with (V_s)_P=U, Phi(V_s)=Phi(U) for every 0<s<=1, and ||V_s-U||_infinity<=1-(1-s)^r. Thus A and B have identical strict versions, including finite signed combinations and smooth nonlinear functions of densities. The strict result is not contingent on classifying weakly norming components.

**Theorem D (uniform finite-template modulus).** For a globally strict, L1-continuous invariant parameter, a bound on the number of coarse cells gives a uniform positive lower bound for Phi(W)-Phi(W_P) whenever ||W-W_P||_cut>=epsilon>0. This bound is uniform even over the coarse cell masses and block values. For a polynomial in finitely many densities it may be taken to be C ||W-W_P||_cut^M for some C>0 and positive integer M depending only on the parameter, arity, and number of coarse cells (not their masses). The last assertion uses the classical compact semialgebraic Lojasiewicz inequality; it does not assert an effective small exponent.

## 1. Finite Markov recoding

Suppose W is a finite step kernel on a fine partition Q refining P. Write mu_i>0 for fine cell masses and p_C=sum_{i in C}mu_i for the mass of a coarse class C. On each coordinate's finite index space let P_0 be the linear coarse-averaging projection, (P_0 v)_i=sum_{j in C(i)}mu_j v_j/p_C. (In the partite case use that coordinate's own P_0 and weights.) Define T_s=P_0+s(I-P_0) for 0<=s<=1. It is the reversible, mass-preserving Markov channel with entries

    T_s(i,j)=s 1_{i=j}+(1-s) mu_j/p_C if C(i)=C(j),
    T_s(i,j)=0 otherwise.

It satisfies P_0 T_s=P_0, T_s T_t=T_{st}, and is invertible for s>0, with inverse P_0+s^{-1}(I-P_0). Apply this independently in all r coordinates, using the same channel in all coordinates for a symmetric kernel. Put W_s=(T_s tensor ... tensor T_s)W. Then W_0=W_P, W_1=W, (W_s)_P=W_P. All W_s have values in [0,1]. Expanding the r channel factors, the all-P_0 term has coefficient (1-s)^r; all other terms have total weight 1-(1-s)^r and values in [0,1]. Hence

    ||W_s-W_P||_infinity <= 1-(1-s)^r.

Also W_s=W_P for s>0 implies W=W_P by invertibility and the fact the channel fixes W_P.

**Realization as an actual stepping.** Split old fine cell i into subcells A_ij of masses mu_i T_s(i,j); these exist by atomlessness. Let new fine cell j be the union over i of A_ij. Its mass is mu_j and it stays within its coarse cell. Detailed balance mu_i T_s(i,j)=mu_j T_s(j,i) says the conditional distribution of the old type given new type j is T_s(j,i). Product-coordinate independence shows the step average of W on the new cells is exactly the array W_s. Relabel the new cells measure-preservingly to the old fine cells (within P) to represent this array on Q. This is a genuine stepping followed by an invariant relabeling, not an assumed Jensen property of Phi. In particular Phi(W_P)<=Phi(W_s)<=Phi(W) whenever Phi is globally step-monotone.

For 0<s<t<=1, T_{s/t} T_t=T_s realizes W_s as an actual stepping of a relabeling of W_t, on the fixed fine partition Q. For each coordinate, under this recoding the probability that the old and new labels differ is at most 1-s/t. On r independent coordinates the probability at least one differs is at most r(1-s/t). On the complementary event the kernel value is W_t on the original fine labels. If W_t' denotes the relabeled underlying kernel, its exact Q-average is W_s and

    ||W_t'-W_s||_1 <= r(1-s/t)+||W_t-W_s||_infinity -> 0 as t decreases to s.

The same estimate applies to cut norm, which is bounded by L1. At s=0 one instead uses the original W_t with its P-average W_0 and the above infinity estimate.

## 2. Arbitrary continuous parameters: local L1/cut implies global

Assume the local property in one of these norms. For any finite W,Q,P as above, f(s)=Phi(W_s) is continuous on [0,1]. At every s>0, apply the local property at the FIXED template W_s on Q, using W_t' with t>s sufficiently close; the bound in section 1 fits the radius, whatever its value. Thus f(s)<=f(t) on some right neighborhood of s. At s=0 apply the local property at W_0 on P using W_t. A continuous real function with this right-local property is nondecreasing: for arbitrary a<b, the set of c in [a,b] such that f(t)>=f(a) on [a,c] is closed and nonempty. If its supremum were <b, the right-local property there extends the interval, contradiction. So f(1)>=f(0).

For general W, choose finite refinements Q_n of P whose product step averages converge in L1 to W. For example, take refining dyadic partitions on the standard atomless spaces and include P; conditional expectations converge in L1. Each (W_{Q_n})_P=W_P. By the finite result Phi(W_{Q_n})>=Phi(W_P), and continuity gives the desired inequality. The converse is immediate. No assumption of density representation or differentiability was used. The recoding estimate is deliberately L1, not L-infinity, at positive s; that is why the next argument is separate.

## 3. C^1 density functions: necessity of a rooted convexity criterion

Fix a finite weighted ambient tensor A, and let tau=(t(H_1,A),...,t(H_m,A)). For a graph H (or symmetric hypergraph), let R_H^A(g) be the sum over choices of one root vertex v of the homomorphism density with v held at a new external type having incidence profile g on the other r-1 coordinates; every edge not incident to v uses A and all other vertices are sampled independently with A's weights. In the partite case take the sum over roots in just the specified part j, with g on the other parts; write R_{H,j}^A. These are polynomials in a finite profile g, with the appropriate symmetry if needed. Define

    R_{G,A}(g)=sum_i (partial_i G)(tau) R_{H_i}^A(g)

(and R_{G,A,j} for each part).

Assume local monotonicity in infinity. Fix an interior profile g and a direction h. Add a rare new type of mass delta>0, scaling the old weights by 1-delta (only in the root part for the partite case). On tuples with exactly one new-type coordinate use profile g, and on tuples with multiple new-type coordinates use any fixed constant, independently of perturbation. Split the new type into two equal cells and change its one-coordinate profiles to g+u h and g-u h. Call the kernel A_delta(u). Its coarsening is exactly A_delta(0), with the fixed old cells and the unsplit rare cell. For each fixed delta and sufficiently small u it is admissible and falls within the local radius. Its density vector tau_delta(u) is an even polynomial in u (interchange the two half cells). For each H, homomorphisms assigning exactly one vertex to the rare type give precisely the one-root polynomial, averaged at g+u h and g-u h. Assignments of >=2 rare vertices have total mass O(delta^2) and uniformly bounded second u-derivatives (H and h are fixed). Thus

    tau_delta,H''(0) = delta (1-delta)^(n_H-1) D^2 R_H^A(g)[h,h] + O(delta^2)

where n_H is the number of vertices in the relevant root space (all vertices in the symmetric case). If there are no roots the expression is simply zero.

For every fixed delta, differentiability of G at tau_delta(0), together with tau_delta'(0)=0, yields

    Phi(A_delta(u))-Phi(A_delta(0))
      = (u^2/2) grad G(tau_delta(0)) dot tau_delta''(0) + o(u^2).

Only C^1 is used: the inner change is O(u^2), so the differentiability remainder is o(u^2). Local minimality forces the displayed coefficient nonnegative. Now divide by delta and take delta to zero, AFTER obtaining the fixed-delta second coefficient. The joint density vector tends to tau and grad G is continuous. It follows that D^2 R_{G,A}(g)[h,h]>=0 for every g,h. Hence the gradient-weighted root polynomial is convex on the entire profile cube, by continuity up to its boundary. In the partite case do this separately for every part. This necessity requires no common radius as delta varies.

## 4. Root convexity is sufficient globally

Let A be any fine finite tensor, and U its coarse average. Introduce extended types consisting of all fine types plus a new representative type for each coarse class. Each fine type corresponds to its point-mass fine distribution; each coarse representative corresponds to the normalized fine weights in its class. Define the extended tensor B by sampling the associated fine distributions independently in each argument and taking the expectation of the original entry. For every fixed choice of other extended indices the slice at a coarse type is exactly the weighted average of the corresponding slices at its fine types.

Give fine types weights s mu_i and coarse representative C weight (1-s)p_C, for 0<s<1. Denote the resulting weighted tensor by B_s. In the partite case use the analogous weights in each part (all with parameter s). Endpoint density vectors are exactly those of U and A. All positive-weight ambient templates B_s satisfy the convexity criterion from section 3.

For any H, differentiation of its finite weighted homomorphism sum with respect to s is a sum over one differentiated vertex weight; the remaining factors are exactly the ambient rooted extensions evaluated at the slice of that type. By the chain rule, the derivative of Phi(B_s) is therefore

    sum_C p_C [sum_{i in C} (mu_i/p_C) R_{G,B_s}(slice_i)
                             - R_{G,B_s}(slice_C)]

in the symmetric case, and the sum of these expressions over all parts in the partite case. Crucially, grad G is evaluated at the density vector of the CURRENT ambient B_s, exactly as in the necessity criterion. Each bracket is a convex Jensen gap and is nonnegative. Hence Phi(B_s) is nondecreasing. Continuity at s=0,1 gives Phi(U)<=Phi(A). Density continuity in L1 (the telescoping edge estimate |t(H,W)-t(H,V)|<=|E(H)| ||W-V||_1) and finite step approximation complete the proof.

The necessity and sufficiency prove the exact rooted convexity criterion for C^1 density parameters. If the global property fails, some finite ambient has a negative directional Hessian at an interior profile. All data and the Hessian vary continuously (including grad G), so rational weights, entries, profiles and directions can be chosen with the same strict negative sign. Choose a sufficiently small rational rare-cell mass; the fixed template then has a negative quadratic coefficient and arbitrarily small step-preserving perturbations decreasing Phi. This supplies a fixed rational witness for EVERY global weak failure, even for smooth nonpolynomial G (existential, not a decision algorithm).

## 5. Strictness without norm classification

Assume global weak monotonicity. If W!=W_P but Phi(W)=Phi(W_P), choose a finite refinement Q of P with W_Q!=W_P. Such a refinement exists by density of finite rectangle partitions in L1, irrespective of continuity of Phi. Both steppings give

    Phi(W_P)<=Phi(W_Q)<=Phi(W)=Phi(W_P).

Apply the recoding of section 1 to the finite kernel W_Q. Every W_s, 0<s<=1, has exactly the same fixed P-average U=W_P, is nontrivial by invertibility, satisfies Phi(W_s)=Phi(U) by the two actual steppings, and tends to U in infinity. This disproves local strict forcing in every norm at that one template. Conversely global strictness immediately implies local strictness. Applying A or B first to the weak part of any local strictness hypothesis proves their strict versions. This also supplies a separate strict local-to-global proof for the graphon Problem 3.32 candidate, with no appeal to the component theorem for this implication.

## 6. Uniform modulus for a bounded number of coarse cells

Fix epsilon>0 and a bound on the number of coarse cells in each space. For W with ||W-U||_cut>=epsilon, choose a product rectangle whose absolute integral difference is >=epsilon/2. Refine each part of P by its witness set; in the symmetric case refine the common P by all r witness sets. This uses at most 2 p_j fine cells per part, or 2^r p fine cells in the symmetric case. Call the fine step kernel A=W_Q. Then (A)_P=U and the same integral difference is preserved by conditional expectation. Global monotonicity gives Phi(W)-Phi(U)>=Phi(A)-Phi(U).

Parameterize all such finite arrays with the fixed bounded numbers of labels, allowing zero-mass dummy cells. For each fine/coarse index tuple let weights be in the appropriate closed simplex, entries A and U in [0,1], with symmetry if applicable. Impose coarse consistency by polynomial equations: the product of coarse masses times the coarse entry equals the sum over corresponding fine tuples of their product masses times fine entry. This avoids division at zero-mass cells; null entries do not matter. The product cut norm of a finite array difference is the maximum over subsets of fine types in each argument: one can allow fractional cell intersections, but the multilinear function reaches each maximum/minimum on cube vertices. It is therefore continuous in the weights and entries. The finite density vector is polynomial in these data. More generally any L1-continuous invariant Phi is continuous here by representing weighted cells as consecutive intervals, since moving weights and entries a small amount changes the represented kernel by a small L1 amount.

The compact subset on which the cut discrepancy is >=epsilon/2 has a strictly positive continuous gap at every point by global strictness (remove null cells). The minimum is positive, proving uniformity even over masses and block values. If Phi is a real polynomial in densities, the gap and cut discrepancy are continuous semialgebraic functions on this compact semialgebraic consistency set. The classical compact semialgebraic Lojasiewicz inequality applies because gap zero implies cut discrepancy zero, and gives gap>=C_0 discrepancy^M for some C_0>0 and integer M>0. Equivalently, the semialgebraic minimum gap at discrepancy>=d has a positive leading Puiseux coefficient as d decreases to zero unless bounded away from zero already. Apply this to the finite witness with discrepancy at least half the original cut norm, giving C=C_0/2^M. For arbitrary C^1 G a power law need not hold (flat smooth scalar functions may erase polynomial rates); the positive modulus does.

## Scope and reproducibility

The main new points are general continuous-parameter L1/cut local-to-global, smooth nonlinear infinity local-to-global, the abstract strict equality amplification, and the bounded-cell modulus. Earlier A1 polynomial and A10 weakly norming parity theorems are special or complementary cases. No general local infinity theorem for merely continuous parameters is asserted. The [Lean algebra file](../sims/StepNoise10.lean) checks exact linear-idempotent recoding, composition, injectivity with inverse parameter, and reversible scalar masses (8/8 declarations, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound); the measure partition and real calculus arguments above are analytic. Independent mathematical review and scoped priority assessment requested; no new verified count.
