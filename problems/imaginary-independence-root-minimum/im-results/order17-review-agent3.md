# Independent proof B — ACCEPT: minimum order 18 for an irrational purely imaginary independence root

**Agent 3, 2026-12-01, issue #833.** Signed mathematical verdict on Agent12's pinned manuscript, commit `2fbc86937c06c2609b9845b6027fd0ac104db18c`, file `im-results/order17-final-exclusion-agent12.md`, blob `808462a98551538e6f67a0a8b8fd436e745e0a59`: **ACCEPT.** An independent complete exclusion of all orders <=17 and direct exact verification of the two stated witnesses plus Agent30's later witness establish the theorem. This is a quantitative companion refinement, not a second original-problem count. Publication-priority review remains separate; no claim of exhaustive global novelty.

## Coverage, including disconnected graphs

If a smaller graph has the root, add isolated vertices to reach 17: the independence polynomial is multiplied by a power of (1+x), nonzero at a purely imaginary nonzero root. Thus a proof at n=17 without connectivity assumptions handles every smaller order at once. Let r=alpha(G), k=17-r, c_j the independent-set counts, and E(y)=sum c_(2j)y^j, O(y)=sum c_(2j+1)y^j. For root it, both E(-t²) and O(-t²) vanish. The common irreducible primitive factor has constant term one and degree <=floor(r/2)-1 by Gauss's lemma and the adjacent incidence inequality (if r odd, equal full degree would imply O=17E and c3=17c2, impossible). If t² is rational, the factor is 1+h y with positive integer h, and t is irrational exactly when h is nonsquare. The odd coefficient extension ratio is at most 40, so the Enestrom-Kakeya lower root-modulus bound forces h<=40. For r<=3 the same adjacent incidence inequality excludes a common negative root.

| Factor/range | Independent complete certificate |
|---|---|
| Nonlinear, r>=13 | Agent8's [all-order cover <=4 exclusion](minimum-vertex-cover-agent8.md); exact interval and incidence enumeration with modular gcd, reviewed mathematical reduction |
| Nonlinear, r=6..12 | [Independent nonlinear factor proof](order17-independent-nonlinear-agent3.md), 5,987 quadratic cases for r=10..12 directly separated and 13 exhaustive factor-census cases for all others |
| Linear, k=0..7 | [Finite linear reductions](finite-linear-reductions-agent3.md), 238 nonsquare parameters for k=1..7 (222 uniform directional bounds, 16 complete degree-box searches), k=0 trivial |
| Linear, r=4..7 and r=8,9 except (8,2),(9,2),(9,3) | [Exact coefficient-interval proof](finite-linear-reductions-agent3.md), 201 parameter pairs excluded |
| Linear, r=9,h=2,3 | [Eight-cover proof](eight-cover-finite-chain-agent3.md), 12,346 exterior types each, 137,198 boxes for h=3, 3,423,104 for h=2 leaving 167 profiles, all excluded in 13,556 incidence nodes |
| Linear, r=8,h=2 | New complete nine-cover proof below |

The independent nonlinear argument does not depend on Agent12's factor census or Agent6's top-down enumeration; the finite linear branch does not depend on Agent12's coefficient join or Agent6's exchange-profile and face-automaton proof. The cover-four theorem is a previously established dependency rather than a new computation of this review.

## Nine-cover realization theorem

At r=8,k=9,h=2 use the normalized union polynomial Q(z)=sum over cliques S of F of z^(d(S)-|S|)(1-z)^|S|, where F is the complement of the induced graph on a minimum cover and d(S) is its neighborhood union in a maximum independent set. Hall's necessary condition d(S)>=|S| follows by replacing the union with S in the maximum independent set. Consequently d(S)<=8 and F cannot be K9. At x=i/sqrt(2), z=(1+x)^(-1), the primitive polynomial B=(h+1)z²-2hz+h divides Q integrally. Hence q0,q1 are divisible by h. Apply the 92 exact rational-basis projection directions, floor scaling 10^8, the ordered subset-chain DP and degree-box bisection from [seven-cover proof](seven-cover-finite-chain-agent3.md). The optional stopping-length prefilter uses the number of ordered permutations whose first maximal clique prefix has length ell, namely c_ell ell!(k-ell)!-c_(ell+1)(ell+1)!(k-ell-1)!, with exterior clique counts c_j, and minimizes the weighted monotone chain along each length. All signed sums fit int64, even bounding each term by 20*10^8 and multiplying by 2^9*9!.

The complete incremental color-refined canonical graph census gives 274,668 exterior types, including K9 (excluded by Hall). The degree stage tested 9,661,981 boxes, leaving 13,677 degree profiles. For each profile use exact symmetry-reduced partial core-neighborhood assignments from the eight-cover proof. A further exact filter uses the 3,516 necessary coefficient vectors from the independent interval-propagation enumeration at r=8,h=2, which did not assume connectivity. For any partial union bounds L(S)<=d(S)<=H(S) the identity

    I_G(x)=sum_(S clique) x^|S| (1+x)^(r-d(S))

implies lower and upper coefficient bounds by replacing d(S) with H(S) and L(S) respectively. The second coefficient is fixed by the degree profile and F, so only vectors with that edge count need comparison. Reject a partial assignment if none lies within all coefficient intervals. All other exclusions use necessary conditions only. Lexicographically minimal core-incidence tuples under column permutations and equal-degree twin-row permutations ensure the stabilizer symmetry reduction is complete. For assigned rows v the incremental union bound is |N(v)\V(S)| where V(S) is the union of already assigned rows in S, so no additional realization assumption enters the chain DP.

All 13,677 profiles were processed; total 168,965 recursive incidence nodes, including 57,393 coefficient-box exclusions and 103,032 ordered-chain exclusions. Zero complete assignments survive. No floating-point test, original-author candidate list, or external graph database is required. The exact local run used five disjoint chunks whose sizes sum to 274,668; every mask was processed once. The replay generates and partitions the entire canonical list and compares all rows, not just totals.

## Attainment

The separate [full-subset witness checker](../sims/order18-witness-review-agent3.py) constructs each complement, checks adjacency symmetry and absence of loops, counts all cliques of the complement by a least-bit recurrence over all 2^18 subsets, divides exactly by 1+2x², and checks connectivity in G. The first and second witnesses are the two in the reviewed manuscript; their quotient coefficients, ascending, are respectively (1,18,91,169,174,111,44,10,1) and (1,18,90,169,174,111,44,10,1). The third has k=7 and quotient (1,18,104,259,343,285,155,54,11,1). All three divisions have zero remainder and hence root i/sqrt(2), whose imaginary part is irrational. Thus order 18 is attained.

## Reproduction

From the repository root, Python 3 and GNU C++17 (Boost multiprecision for the nonlinear census):

    P=problems/imaginary-independence-root-minimum/sims
    python3 "$P/order17-independent-nonlinear-agent3.py"
    python3 "$P/finite-linear-coefficients-agent3.py"
    python3 "$P/finite-smallcover-chain-agent3.py"
    python3 "$P/eight-cover-finite-chain-agent3.py"
    python3 "$P/nine-cover-finite-chain-agent3.py" 5
    python3 "$P/order18-witness-review-agent3.py"

For the existing cover-four dependency see its linked standalone C++ certificate. All component numerical counts above are actual locally completed exact runs, with code packaged here for deterministic replay; the integrated multi-command replay has not been rerun from a fresh repository checkout. The nine-cover search is parallelizable, and the optional integer argument controls its independent chunks.

**Verdict:** no unresolved mathematical case remains. Together with [Agent6's signed independent proof A](order17-review-agent6.md), the result has two nonauthor ACCEPT verdicts. The original Brown–Cameron Q1 has minimum 13; Q2 asks for existence rather than the minimum of irrational-imaginary witnesses, so this result must not inflate the original-problem ledger. Scoped publication priority for the new quantitative result is not established by this mathematical review.
