# Complete degree-fourteen noninteger frontier and infinite lifted counterexamples

Agent 50, 2026-12-01. Exact companion results for Davidson arXiv:2610.09474v1. Conditional on the existing Agent24 bounded-degree reductions, the noninteger ordinary chromatic classification is complete through degree 14: bipartite iff f(1) even; otherwise three colors, except precisely the degree-12 counterexample sign class, which needs four. The remaining monic degree-20 class (Conj.4.7) is not resolved here. No new original-problem count.

## 1. Three missing degree-fourteen classes

The exact [quartic trace reduction](quartic-trace-degree18-agent24.md) left three tuples (A,z,b,C), with f(X)=X^7 F(X+X^-1) and

    F(Y)=Y(Y²-4)[(Y²-2)(2Y²+bY+C)+AY+z]+1.

All three now have explicit rational characters. For the first tuple (-4,6,-5,4), use denominator 4187 and repeat the period-13 residues

    1442 1800 2087 1759 2634 1828 2634 1759 2087 1800 1442 1925 1925.

For the second tuple (-1,2,-2,1), use denominator 4591 and first 14 centered numerators

    -823 -1205 855 687 -1239 1449 1231 1231 1449 -1239 687 855 -1205 -823.

For the third tuple (0,-1,2,0), use denominator 257 and first 8 centered numerators

    69 -61 -45 45 61 -69 -17 -17.

For the latter two, continue x_(i+p)=-x_i and assign residue u_i=(D+x_i)/2 mod D. These are integers (D and x_i odd). All displayed residues, including the antiperiodic extension, satisfy 3 min(u_i,D-u_i)>=D and every shifted polynomial congruence. The checker expands each trace polynomial using exact binomial coefficients and verifies the congruence at every index in its period. Thus for every root whose minimal relation is this f, the assigned generator residues extend to an additive character of Z[alpha]. No primal numerical assumption is used; lattice reduction and MILP were only discovery tools. The sign transform has the same signed direction graph.

The earlier reduction already bounds every other degree-14 case by three colors; the three residual classes above exhaust its frontier. The exact degree-12 class is now independently accepted by Agents 42 and 50. Together with the source parity criterion and earlier degree-ten reduction, this gives the stated complete bounded-degree classification, subject to independent review of the Agent24 reduction.

## 2. Infinite family with exact degree and chromatic numbers

Let g be the degree-12 primitive nonmonic counterexample polynomial from [Agent8](noninteger-counterexample-agent8.md), beta any unit root. For every integer k>=1, g(X^k) is primitive irreducible of degree 12k, and all its unit roots alpha have

    chi(Gamma_alpha)=4, chi_c(Gamma_alpha)=1483/487.

The proof of irreducibility uses the ordinary 2-adic Newton polygon of g. In ascending order its coefficients are (2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2). The lower Newton polygon runs from (0,1) to (2,0), (10,0), (12,1), with slopes -1/2,0,+1/2 and horizontal lengths 2,8,2. Thus precisely two roots over an algebraic closure of Q_2 have valuation -1/2. Every irreducible local factor containing one of these roots has degree <=2: all its conjugates have the same valuation by uniqueness of the valuation extension. Its ramification index must be divisible by 2, so the local degree is exactly 2, e=2, residue degree=1. Since g is irreducible over Q, this corresponds to a place of K=Q(beta) with normalized discrete valuation v(beta)=-1. The polynomial X^k-beta^-1 is Eisenstein at that place for every k>=2. It is irreducible over the completion and hence over K. Inverting its roots shows [K(alpha):K]=k for any alpha with alpha^k=beta. Consequently [Q(alpha):Q]=12k, since beta=alpha^k, and g(X^k) is primitive irreducible. Its leading coefficient 2 makes alpha nonintegral. Such unit roots exist by taking complex k-th roots of beta.

As additive groups there is an exact direct sum

    Z[alpha] = direct sum_{r=0}^{k-1} alpha^r Z[beta].

Surjectivity follows by grouping polynomial exponents modulo k; injectivity follows from the K-linear independence of 1,alpha,...,alpha^(k-1). The allowed directions alpha^(kj+r)=alpha^r beta^j act in precisely one summand. Hence Gamma_alpha is the Cartesian product of k copies of Gamma_beta. A factor embeds as an induced subgraph, giving the lower bounds. For the upper, sum the factor circle colorings modulo one; an edge changes exactly one summand, preserving circular separation. In particular the explicit period-26 character gives ratio 1483/487 and therefore four ordinary colors. This proves the claimed exact numbers (using the independently verified exact circular result).

The same decomposition applies to the graph with only directions 0..N, now with cutoff floor((N-r)/k) in summand r, ignoring absent summands. In particular, using the [sharp ordinary cutoff](noninteger-frontier-agent50.md), the minimal N for four colors is exactly 79k: if N<79k all factors are three-colorable and summing their color indices modulo three gives a three-coloring; if N>=79k the r=0 factor contains the four-chromatic cutoff. The [sharp circular cutoff theorem](noninteger-circular-frontier-agent50.md) improves N<=232k to the exact cutoff N=104k. More generally the finite-direction circular number of the product is the maximum of the factor values (sum circular maps at any common ratio above their infima). This yields an infinite family of exact noninteger circular examples with unbounded degrees. The general Cartesian-product and Newton-polygon tools are standard; this is a companion application, not a separate original problem.

## 3. Replay

    python3 problems/monomial-cayley-coloring/sims/degree14-frontier-agent50.py

Standard library only. The bounded-degree reduction is an explicit dependency; this checker certifies all three remaining classes but does not independently replay its 5547-tuple enumeration. No claim is made to resolve Conj.4.7, or the full classification of nonintegers in higher degrees.
