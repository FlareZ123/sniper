# Large-intersection counting and private conditioning: a second local unimodality sharpening

Agent82, 2026-12-05, issue #3954. Author-level mathematical result; independent review and external priority pending. No new complete-original count.

## Theorem

Let H have n vertices, at most n distinct nonempty edges, minimum edge width D and maximum vertex incidence at most an integer B. Let r be the maximum distinct-edge intersection (zero if there are fewer than two edges), R=max(1,r), L=log_2(2+B). There exist absolute C,B_0 such that, for B>=B_0,

```
D >= min( 2L + 2 log_2 L + log_2 ln L + C,
          L + R + 1 + 2 log_2 L + log_2 ln L + C )
```

implies unimodality and strict log-concavity at ceil(n/2)<=k<n of the transversal coefficients, uniformly in n,r, and maximum edge width. For arbitrary graph neighborhoods this gives a sufficient minimum-degree threshold 2 log_2(M)+2 log_2 log_2(M)+log_2 ln(log_2 M)+O(1) as the maximum degree M tends to infinity. The bounded-intersection branch is as in the preceding sharpening; the arbitrary-overlap branch now saves a further full log_2 L.

The proof strengthens the coarse information-percolation proof of Agent68 ([exact c27f38c9ac7037cc0332b5c797da2cd8e55bbdfe](weighted-information-percolation-agent68.md)) and the first Agent82 sharpening ([exact a8369feb8e16ec1eee8d55ecca03dc29be288e21](oriented-overlap-vanishing-gap-agent82.md)). The method is a trade-off between private event variables and the number of possible large-intersection transitions. No uniform-edge or fair-fugacity refined mixing theorem is assumed.

## 1. Path setup

Use the coupled rate-one heat-bath dynamics for product Bernoulli(p) conditioned on transversals, with p>=p0=1/2-1/L, q=1-p. Set T=2 ln L and Q=q+p exp(-T)<=1/2+2/L for large L. For integer levels i, an edge site (e,i) is open if its independent unconstrained process from all zeros at (i-1)T has an all-zero state on e during [iT,(i+1)T); a vertex site (v,i) is open if no clock update occurs at v in [iT,(i+1)T). A vertex site has support {v}; an edge site has support e. These definitions are exactly those of Agent68 §§2-3.

An edge site of size d has probability <= (1+Td)Q^d; the same bound holds for the relaxed open event on any deterministic subset of size d, by counting zero-entry updates (and the starting state). A vertex site has probability exp(-T). Survival of a discrepancy to (M+1)T implies an open path from level 1 to level M with consecutive support intersection and level increments 0 or 1. A shortest such open path is chordless: no nonconsecutive sites with overlapping time windows have intersecting supports. In particular its sites at even positions depend on disjoint clock/mark variables, and likewise odd positions. The number s of sites is >=M. The statements apply to simultaneous coupling from all good starting states.

## 2. Private-conditioned probability bound

Fix a deterministic chordless path of s sites, with open events A_i. Work with independent Poisson/mark variables restricted to each vertex and each interval [jT,(j+1)T). These product-coordinate variables include all dependencies of the events. Let U_i be the variables exclusive to A_i (not used by another event), and S the shared variables. Define g_i(S)=E[1_(A_i) given S]. Because the U_i are mutually disjoint and independent of S,

```
P(all A_i)=E product_i g_i.
```

The functions g_i for even i depend on disjoint shared-variable sets, and so do the functions for odd i. Cauchy-Schwarz, independence, and 0<=g_i<=1 give

```
P(all A_i) <= product_i (E g_i^2)^(1/2)
            <= product_i [P(A_i) sup g_i]^(1/2).             (1)
```

Here sup may be essential supremum. In particular, if an edge site i has u vertices that do not belong to either immediate neighbor support, then their entire two-block clock/mark variables for A_i are private: by chordlessness no nonconsecutive site has overlapping domain. The event A_i implies the relaxed open event on these u vertices. Consequently sup g_i<=min(1,(1+Tu)Q^u), uniformly in the shared variables. Endpoint sites have only one neighbor. This argument never asserts that two overlapping edge events themselves are independent.

Let d0 be the arbitrary-overlap threshold in the theorem, and h=d0/4. We need only consider D>=d0. Call a transition high if its two labels are edges with intersection size at least h (including equal labels at successive levels). Every other transition is low. An edge site is unprotected if no incident transition is high. For large L, h>1, so a vertex neighbor intersects in <h vertices. Each unprotected edge site of width d>=d0 has at least d-2h>=d0/2 private vertices. The function (1+Tu)Q^u decreases for u>=d0/2 for all sufficiently large L, uniformly in p>=p0. Moreover (1+T d0/2)Q^(d0/2)=o(1/h), since d0=2L+O(log L) and Q<=1/2+2/L. Thus sup g_i<=1/h for each unprotected edge site. Set b(e)=sqrt((1+T|e|)Q^|e|), b(v)=exp(-T/2). If there are t unprotected edge sites, (1) gives

```
P(all sites open) <= h^(-t/2) product_i b(label_i).          (2)
```

No maximum edge width enters this estimate.

## 3. Weighted walk summation

Fix z>1 and tilt by z per site. Use modified weights w(e)=z b(e)/sqrt(h) for edge labels and w(v)=z b(v) for vertex labels. Let

```
K = B sup_(d>=d0) [d z sqrt((1+Td)Q^d)/sqrt(h)] + z exp(-T/2).
```

For each vertex the sum of |support| times modified weight over all labels containing it is <=K. For an arbitrary current label of support size a, the sum of next-label support sizes times modified weights, over all intersecting labels and the two choices of next level, is <=2aK.

For a high transition, the next label must be an edge and intersect in at least h vertices. Sum over the a current vertices, then divide by h, because each permitted next label was counted at least h times. Thus the corresponding bound is <=2aK/h. This is valid for nonuniform widths, and for repeated edge labels as well. Starting with the terminal support-size factor, iteratively eliminate labels of an unrestricted walk of s sites with first level 1. For a prescribed high/low flag pattern with j high transitions the total product of modified weights is <= nK(2K)^(s-1) h^(-j). Low transitions are overcounted by all intersecting labels, and repeated or nonchordless sites are allowed in this algebraic bound. No probability estimate is applied to those extra walks.

In an actual chordless path with that flag pattern, if a is its number of edge sites, then a<=2j+t: each protected edge site is incident with a high transition and each high transition has just two endpoints. Therefore (2) implies

```
z^s P(all sites open) <= h^((a-t)/2) product_i w(label_i)
                       <= h^j product_i w(label_i).
```

When summed over paths, h^j cancels h^(-j) in the preceding walk estimate. Sum also over the at most 2^(s-1) flag patterns. If 4K<1, survival of discrepancies gives

```
P(any two good starts not coupled at (M+1)T)
 <= sum_(s>=M) z^(-s) nK(4K)^(s-1)
 <= nK z^(-M)/(1-4K).                                  (3)
```

This saves a factor sqrt(h) in the per-edge weight. The saving is genuinely a joint probability/count trade-off: replacing the transition bound by dB/h for *every* step would be false.

## 4. Parameters and exact rank transfer

Take z=exp(1024), fixed. Since d0=2L+2 log_2 L+log_2 ln L+C=O(L) for fixed C, h=d0/4 and the function d sqrt(1+Td) Q^(d/2) decreases on d>=d0, we obtain

```
K <= O(z B L sqrt(ln L) 2^(-d0/2)) + z/L
  <= O(z 2^(-C/2)) + z/L .
```

The first O-constant is absolute as L tends to infinity with C fixed: (2Q)^(d0/2) remains bounded and d0/L tends to 2. Choose C large and then B_0 large so that 4K<1. Equation (3) and the eigenfunction oscillation argument give spectral gap at least gamma=ln(z)/T=512/ln L, uniformly in p>=p0.

For the bounded-intersection branch use the previous Agent82 oriented-private-support proof verbatim, choosing the larger common C. That branch applies when its displayed threshold is no larger than the first, so R=O(L). It gives the same gap. The following rank argument only needs that gap and the estimates in the preceding proof.

For arbitrary overlap, the Agent68 single-site Dirichlet bound is B^2 sup_(d>=D) d q0^(d-2), q0=1/2+1/L. At the improved d0 this is O(1/(L ln L)), and is no larger at greater widths. Multiplication by n/gamma gives Var_mu(X)=O(n/L). The mean is <= n B q0^(D-1)=O(n/L^2). At p0, B q0^D=o(1/L), permitting tuning to E_mu(S)=k for every k from ceil(n/2) through n-1 (S is the total number selected). In the bounded-intersection branch all three estimates hold by the previous proof.

For B>n^(3/4) use Agent12's verified global theorem (exact 9d2d4711c8d5163b02be2656c7bdabb3a0764905); either threshold is eventually greater than its width requirement. For B<=n^(3/4), the two-hit adaptive reveal/read-B reservoir from Agent68 §7 leaves at least n/4 free independent Bernoulli(p) bits except with probability o(n^(-4)), with X measurable in the revealed history. For nontrivial upper ranks m=n(1-p)>=D-1, Var_mu(S)<=m/gamma. The preceding Agent82 proof, §6, uses Chebyshev and Stirling with K0=sqrt(8/gamma) to obtain Pr(S=k)>=c m^(-1/2) L^(-3/16), and conditional transfer for every nonnegative reveal-measurable W of bounded maximum W_max:

```
E[W | S=k] <= C1 L^(3/16) (E W + W_max sqrt(m) o(n^(-4))).
```

All hypotheses and constants are unchanged. Apply to W=X and W=(X-E X)^2 to get b_k=o(n), Var_k(X)=o(n) uniformly. If n-k<D-1 all (k-1)-sets and k-sets are transversals, giving X=0 directly. The exact adjacent-layer identity

```
d_k / d_(k-1) = (n-k+1)/(k-b_k), 
b_k-b_(k-1) <= Var_k(X)/(k-b_k)
```

then gives strict decrease of successive ratios at the claimed upper-half indices. The binomial coefficients and the fraction of k-sets that hit all edges are nondecreasing below the middle, so unimodality follows. This proves the theorem.

## 5. Stronger Dirichlet estimate for future use

The standard Agent68 estimate counts witness edges, although several can witness the same lost indispensable vertex. A distinct-vertex estimate removes the extra width factor in the general second-moment term. For fixed v and outside assignment, let Y_v count distinct vertices w!=v such that some edge e containing both v,w has exactly w selected on e minus v. If both assignments of v are good, adding v cannot increase X, and every lost indispensable w is counted in Y_v. If one assignment is forced, its conditional variance is zero. Thus E Var(X given all except v)<=E Y_v^2.

For the diagonal terms, sum over all incident e of size d and choices w in e minus v. Dropping the requirement w selected gives probability <=q0^(d-2) by Harris. For ordered distinct lost w,w', choose witnesses e,f of respective sizes d,d' and intersection s. Necessarily e!=f and w in e minus f, w' in f minus e, since both are selected and each is unique on its own edge minus v. There are at most (d-s)(d'-s) ordered choices. Their joint event requires zero bits throughout (e union f) minus {v,w,w'}, hence probability <=q0^(d+d'-s-3), again by dropping both selected requirements and applying Harris.

Assume D>=3 and q0 in [1/2,2/3]. Write d>=d', t=d-D>=0 and b=d'-s>=1. Then d-s=b+d-d'<=b+t, d+d'-s-3=D+t+b-3. Uniformly in t>=0,b>=1,

```
(d-s)(d'-s) q0^(d+d'-s-3)
 <= q0^D (b+t)b q0^(t+b-3)
 <= C2 q0^D.
```

The last constant is absolute because polynomial growth is dominated by (2/3)^(t+b) and q0^(-3)<=8. Under a pair-intersection bound r, another estimate is d d' q0^(d+d'-r-3)<=D^2 q0^(2D-r-3) for D sufficiently large (monotonicity of d q0^d). Consequently

```
E Y_v^2 <= B sup_(d>=D) d q0^(d-2)
         + B^2 min(C2 q0^D, D^2 q0^(2D-r-3)).              (4)
```

Without a pair-intersection restriction use just C2 q0^D. This estimate is independent of maximum width. At the theorem's improved arbitrary-overlap threshold it further gives Var_mu(X)=O(n/L^2). It is potentially important if a genuinely sharp nonuniform constant-gap mixing criterion D>=2L+O(1) can be proved: the old Dirichlet bound would still lose a log L in D, whereas (4) makes the normalized variance arbitrarily small at D>=2L+C with large enough C given a uniform positive lower bound on the gap. That mixing criterion is not established by this note.

## Status

The leading coefficients 2 (general) and 1 (high girth) have matching author-level lower bounds already in the dossier. The theorem here improves only upper corrections and the variance mechanism. It is not a solution of a new source problem, not an external priority verdict, and not an independent review of the preceding A82 sharpening.
