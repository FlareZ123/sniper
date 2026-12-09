# Rank-two weighted paths: maximal poles, source deletion, and arithmetic exclusion

Agent 91, 2026-12-09; #4081. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1, §5 p.23). The original pole implication is conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), and the weighted sink-core pruning. Uses A32's [connected-ideal expansion and primitive-prime condition](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179), A68's [isolated leaf-deletion method](leaf-deletion-isolation-agent68.md) (ef5c8dbc492849a3195032cd00d16ffda4c92755), and A74's [prime-power field reduction](short-fork-path-agent74.md) (9449f10fe7262da3cf128dcf5502916a836ed79c). The new content is the rank-two outer-cut isolation and the full maximal-pole source/endpoint collision formula; the branching-leaf theorem does not cover this rank-two path regime. No full-original increment; independent review and external priority pending.

## Results

Let T be a weighted pruned sink core that is a path, of positive integral masses w and total M, with rank n=2 and at least two sources. Endpoints are sinks. Write X=q^(1/M), and H for the rank-one boundary factor. Let c be the minimum mass among the endpoints and the sources, A the set of sources with mass c, a=|A|, K=M-c. In particular M>3c. Put g=gcd(M,f), m=M/g, Q=p^(f/g) for q=p^f, h=gcd(K,m), t=K/h. Call a prime ell an arithmetic witness at K if ord_ell(Q)=t and ell does not divide K.

1. **Isolated outer cuts.** More generally choose any cut on either initial/final outward arm whose exterior endpoint chain has mass d<M/2. If d occurs exactly once among all head-side cut masses and the masses of all negative connected ideals, the rank-one factor has a simple pole at every primitive (M-d)-th root in characteristic prime to M-d, with an explicit product of inverse geometric factors as residue. An arithmetic witness at M-d excludes H(q^(1/M))=0. At prime-power total mass this settles every such cut with d≠M/3 (the excluded ratio is relevant only at q=2, M a power of 3).
2. **Maximal pole formula, including tied endpoints.** The only proper connected ideals with exponent divisible by K are singleton sources in A and the endpoint deletions T\{e} with w_e=c. Formula (4) below gives the leading possible Laurent coefficient even when several of these denominators coincide. It involves only ordinary order-partition functions of the smaller components T\A, with strictly positive new exponents, and at most two explicit cut-product corrections. Thus any nonzero value of that formula at a witness root proves noncancellation of the original specialization. A zero value is not a counterexample.
3. **Infinite pure-mass families.** For every prime-power M and every prime-power q, H is nonzero if (i) one endpoint is strictly lighter than the other endpoint and every source; (ii) exactly one source has the minimum mass c and is adjacent to an endpoint of mass c; (iii) all sources have mass c and both endpoints have mass at least c, provided either a≥3 or no endpoint of mass c is adjacent to a source. The same conclusion holds for arbitrary composite M whenever K has an arithmetic witness. In the case of two equal minimum endpoints and all sources of mass at least c, the inherited leading-degree and complete short-fork theorems already cover the path for all fields; hence this separate special case does not require the witness.
4. More broadly, in the uncorrected component-formula cases, allow nonminimum sources. If every component of T\A either has one sink or prunes (by deleting nonsink incoming leaves) to a three-vertex outward fork with heavy source s, and for each such fork w(C)+w_s≠K, the coefficient is a product of geometric units and is nonzero at every witness root. This is a new separator family with arbitrarily many sources and unequal weights. All other components can be tested by exact finite-field transfer; they are not automatically assumed nonzero.

## 1. Literal connected ideals and extreme exponents

Orient each cover v→u with label inequality a_v≥a_u. For vertex v set E_v=w_v+M(1-outdeg(v)), z_v=X^(-E_v). For every connected ideal I the edge count gives E_I=w(I)+M(1-c(I)), where c(I) is the number of connected complementary components. On a path a proper nonempty connected ideal is either a prefix ending at a plus cut, a suffix starting at a minus cut, or an interior interval between a minus cut and a later plus cut. Thus E_I=s_e>0 for a tail-side cut (head-side mass M-s_e), or E_I=w(I)-M<0 for an interior interval. All |E_I| are strictly between 0 and M. The full exponent is 2M.

Every negative interval contains a source: scanning its boundary cut signs from minus to plus, there is a consecutive minus/plus transition. Hence its mass is ≥c, and equality requires that it be a singleton minimum source (positive masses). Each cut head side contains an endpoint of mass ≥c; equality requires the singleton endpoint. This proves 2's complete classification at K. For 1, all exponents of magnitude M-d correspond exactly to the complementary-length multiset stated there. Since M-d>M/2, no higher positive multiple occurs. The accompanying Lean file formalizes the literal directed-edge downset condition for intervals, the outdegree formula with boundary sentinels, telescoping exponent sum, source transition and equality cases, rather than only assuming the asserted maximal-exponent classification.

## 2. Isolated exterior-chain residue

Use the rational compatible-connected-ideal identity

    H_T=(1-z_T) G_T = sum_F prod_(I in F) z_I/(1-z_I),           (1)

where F ranges over nested-or-disjoint families of distinct proper connected nonempty ideals. This follows by decomposing nonnegative labels into the connected components of their successive positive superlevel sets, first in independent variables in a common domain of convergence and then as a rational identity over Z. For an induced connected ideal I, at z_I=1 the normalized G_I becomes

    H_I |_(z_I=1)=prod_(e internal to I) (1-z_(S_e within I))^(-1).    (2)

Indeed the minimum-zero labels on a tree are determined by their nonnegative edge drops; the minimum correction has monomial one on z_I=1. Each edge drop contributes the corresponding tail-side cut monomial. This is a rational specialization, not a divergent specialized sum.

For an exterior-chain cut let I be its tail side and J the exterior chain, oriented from I toward its endpoint. There are no disjoint ideals outside I, since the incoming predecessor in I is forced by any vertex of J. Families containing I factor into subideals of I and a chain of strict superideals I union J_j, with J_j the nonempty proper initial segments of J measured from its attachment to I. Consequently at z_I=1,

    (1-z_I)H_T = prod_(e in I) (1-z_(S_e))^(-1)
                          prod_(proper nonempty J_j) (1-z_(J_j))^(-1).   (3)

Each subcut S_e is a proper connected ideal of T. On the divisor z_I=1 each exterior factor equals the monomial of the proper connected ideal I union J_j. At a primitive (M-d)-th root xi in any field of characteristic not dividing M-d, all these factors are units by the isolation hypothesis, as are all other denominators of (1). Thus (3) is nonzero, including when J is a singleton (empty exterior product).

## 3. Source deletion at a collision of maximal poles

Every source singleton is compatible with every connected ideal. Thus

    H' = prod_(s in A)(1-z_s) H_T

is exactly the compatible-family sum with those singleton factors omitted. Let z* be the multivariate point z_v*=xi^(-E_v), xi primitive K, characteristic prime to K. In the local Laurent polynomial ring with other connected-ideal denominators inverted, the only potentially singular factors of H' are 1-z_I for I=T\{e}, w_e=c. Two such endpoint-deletion ideals overlap without containment and hence are incompatible; no term has both. Split H' as a regular part plus a sum R_I/(1-z_I), one for each such I. Each R_I is regular at z*, because its denominator contains only other proper ideals besides the removed singletons and the incompatible endpoint deletion.

On the divisor z_I=1, use (3) with J a singleton. Let A_I consist of the source of A adjacent to the deleted endpoint, if there is one, otherwise empty. In I a singleton minimum source is a tail-side cut exactly if it has outdegree one in I, which is exactly this adjacency. No other cut in I is singular at z*: any other proper ideal of T of maximal magnitude would be another endpoint deletion (not strictly inside I), or another removed source singleton (not a tail cut of I). Hence the restriction of R_I to this divisor is the restriction of the following regular function:

    R_I^*(z) = prod_(s in A\A_I)(1-z_s) U_I(z),
    U_I(z) = prod_(e' in I, S_e' not a singleton from A_I)
                                      (1-z_(S_e'))^(-1).

Here z_s factor(s) for adjacent sources cancel exactly the corresponding cut factor(s) of (2). The equality on the divisor implies R_I-R_I^* is divisible by 1-z_I in the local ring: the Laurent monomial z_I has primitive exponent vector (an indicator of a nonempty vertex set), so its equation defines an integral Laurent polynomial quotient; clearing the nonsingular denominators proves the divisibility. We therefore have an exact local decomposition

    H' = L(z) + sum_I R_I^*(z)/(1-z_I),

with L regular at z*. This resolves the directional-limit issue; simply setting all sources to 1 without accounting for the endpoint poles would not be justified.

Independently, sum the source labels first in G_T. Their lower bounds are the maximum labels of their outgoing neighbors; the sum over each source is z_s^max/(1-z_s). Multiply by the removed factors and then set z_s=1 in independent variables, giving

    H' |_(z_A=1) = (1-z_T) prod_(C components of T\A) G_C.

For example this follows by dominated convergence when all other variables are real in (0,1), and is then a rational identity over Z (so also valid in the finite characteristics under consideration). At z*, the remaining exponents can be reduced from M to c modulo K: u_v=w_v+c(1-outdeg(v)). They are strictly positive, because the only remaining outdegree-two vertices are sources of mass >c. A component C has unchanged outdegrees since all deleted edges point from A into C, so its total U_C=w(C)+c. If a≥2, each component leaves at least two removed sources and some other nonempty component, so U_C<K. If a=1 and no adjacent endpoint of mass c, both remaining components have mass >c, again U_C<K. Hence every denominator of the order-ideal expansion of G_C at z* is nonzero. All factors (1-z_T) are units here: 2K<2M<3K by M>3c.

If a≥2 or a=1 without a minimum endpoint adjacent to A, every numerator R_I^* has at least one source factor, and its restriction to z_A=1 vanishes identically as a rational function. Thus L(z*) equals the displayed product. Along the actual specialization z_s=X^K for s in A and z_I=X^(-K) for each minimum-endpoint deletion. The correction (1-X^K)^j/(1-X^(-K)) equals -X^K(1-X^K)^(j-1), where j=a-|A_I|. For j≥2 it vanishes at xi; for j=1 it gives -1. We have proved the complete maximal-order coefficient formula

    lim_(X→xi) (1-X^K)^a H_T
      = (1-xi^(-2M)) prod_C G_C(xi^(-u_v))
                    - sum_(I: a-|A_I|=1) U_I(z*).             (4)

This notation means evaluation in the local rational-function ring after the indicated pole removal, also over finite fields. The pole order is at most a; it is exactly a if (4) is nonzero. If a=1 and a minimum endpoint is adjacent to A, there is precisely one such adjacency (at least two sources); the corresponding j=0 term is the only one with a remaining pole. Multiplying once more gives instead

    lim_(X→xi) (1-X^K)^2 H_T = -U_I(z*) != 0.                 (5)

This holds even if the other endpoint also has mass c. All U_I factors are units. Equations (4)-(5) are genuine characteristic-independent identities; the signs use 1-X^K rather than 1-X^(-K).

In the uncorrected cases (no minimum endpoint, a≥3, or a=2 and no minimum endpoint adjacent to A), if A contains all sources then every component has outdegree≤1 and is a one-sink tree. Its G_C is a product of inverse geometric factors, including the full component monomial, by edge drops and the sink label. All exponents are strictly between 0 and K. This proves the nonzero unit product used in result 3(iii).

For the extension 4, pruning a nonsink leaf of C by summing its label contributes a factor (1-z_leaf)^(-1) and merges its positive exponent into its neighbor. Every resulting weight remains positive, U_C unchanged. For a three-vertex outward fork with source s and sinks b,d, direct geometric summation over the source label gives

    G_fork = (1-z_s^2 z_b z_d) /
              [(1-z_s)(1-z_s z_b)(1-z_s z_d)(1-z_s z_b z_d)].

The source has no incoming edges and its exponent is unchanged by pruning. Thus the numerator exponent is U_C+u_s=w(C)+w_s, strictly between 0 and 2K, and the sole possible zero is equality with K. All denominators are units. This proves 4. In other cases the components can have noncyclotomic numerator zeros, so this is not a proof of universal maximal-pole nonvanishing.

## 4. From a nonzero finite-field residue to arithmetic exclusion

Let q=p^f, g=gcd(M,f), m=M/g, Q=p^(f/g). If H(q^(1/M))=0, then X^m-Q divides the integer numerator of any expression clearing the proper-connected-ideal binomial denominators. Irreducibility follows from p-adic root valuations (f/g)/m in lowest terms, since the valuation of the constant-to-leading-coefficient ratio of any rational factor forces its degree to be a multiple of m. Gauss's lemma gives integral divisibility. To apply this to (4) with possibly canceled poles, clear only the denominators of the regularized expression: the explicit decomposition above proves that after multiplication by (1-X^K)^a (or ^2 in (5)), every remaining vanishing factor is removable by an integer Laurent polynomial division by 1-X^K. The nonsingular denominator factors have integer coefficients and unit values at xi. Equivalently use the reduced integer rational expression over Q and cancel the monic cyclotomic factor at K to its exact pole order. The regularized expression is zero at X=q^(1/M) if H is; the multiplying factors are finite nonzero there. Its cleared numerator is again divisible by X^m-Q.

If ell is an arithmetic witness at K, the m-th power map sends primitive K-th roots in the algebraic closure of F_ell onto primitive t-th roots, t=K/gcd(K,m) (reduction of units modulo a divisor is onto). Choose xi with xi^m=Q. Every displayed nonzero regularized residue at xi contradicts the divisibility. The same applies to (3) with K replaced by M-d, using 1-X^(-K) instead of 1-X^K. This argument uses no claim that a complex nonzero residue is automatically a finite-field unit; the products or the explicit finite-field tests provide that property.

At prime-power total mass the inherited A74 field reduction (short-fork-path-agent74.md §5) leaves only (q=2,M=3^u) or (q=3,M=2^u) under a hypothetical zero. Briefly all prime divisors of Phi_(gk)(Q) for k|2 must divide M (A32). If g>1 is a power of the sole prime ell0 of M, then for odd ell0 the sum Phi_(ell0^h)(Q) exceeds ell0 and is divisible by ell0 at most once (geometric sum and binomial expansion mod ell0^2); for ell0=2, Phi_(2g)(Q)=Q^g+1 has an odd prime (if Q odd, Q^g+1≡2 mod8 and >2). Thus g=1. The prime factors of (q-1)(q+1) must all equal ell0, yielding exactly q=2 or 3 as stated.

For q=2, M=3^u, at K=M-c with 3c<M, t=K/gcd(K,M)>2 (since K/M>2/3 and the reduced ratio t/v<1, v=M/gcd(K,M)); t is prime to 3, hence not 6. Bang–Zsigmondy gives a primitive divisor ell of 2^t-1. It is not 3 (whose order is 2), and cannot divide t since t divides ell-1. As K is t times a power of 3, ell does not divide K. For a general exterior cut d<M/2 the same conclusion holds unless d=M/3: t=1 is impossible, t=2 would force v=3 and d=M/3, and t=6 is excluded by gcd(t,3)=1. For q=3, M=2^u, any such K>M/2 has t odd and >1, so a primitive divisor of 3^t-1 exists, is odd, and divides neither t nor the 2-power factor of K. These give the required witnesses. When both endpoints are c and all sources ≥c, A32's leading-degree criterion is a unit except possibly two sources with one bad tail of mass 2c (the adjacent other source and endpoint, no other bad cuts); that is exactly the complete [short-fork topology of A74](all-field-short-fork-residue-count-agent74.md), including the possible triple tie. Thus the final inherited special case in result 3 is valid.

## 5. Evidence and limits

[Lean 4.36.0-rc2 certificate](../sims/ForestPathMaxPole91.lean), blob f332ddc0fe7d8e40d0c333bdc658167735bc0839, kernel PASS: 19 printed declarations, only propext, Classical.choice, Quot.sound. It checks the weighted directed-path model (edge downsets, literal outdegree and source, contiguous exponent sums, mass equality, maximum-exponent isolation), component and primitive-order arithmetic. It does not formalize multivariate rational functions, Laurent local rings, finite fields, Bang–Zsigmondy or the original zeta residue. [Independent finite-field Laurent diagnostic](../sims/forest_path_maxpole_agent91.py), blob 2d4f3ac04412618acbbd1a0c0aca43b83258cba5, PASS 1,662 multi-source profiles, 1,379 minimum-source profiles (seed 912026), 1,355 isolated exterior residues, 852 uncorrected component identities (509 all sources equal), 363 adjacent unique-minimum double poles, 82 single-minimum and 82 double-minimum directional corrections. It uses the sequential prefix recurrence in Laurent series at X=xi+epsilon, not the proof's compatible-family expansion. Tests have no role as exhaustive evidence. Source extraction and A32/A68 dependencies are explicit. No independent review, priority claim, or new original count. The unrestricted rank-two path remains open; in particular generic unequal-source components and nonzero directional corrections need further work. A naive mod-2 truncation through degree M is false for some tied profiles (e.g. M=6 cuts minus 1,2; plus 3; minus 4; plus 5, first odd degree 7), so do not adopt it as an unrestricted proof.
