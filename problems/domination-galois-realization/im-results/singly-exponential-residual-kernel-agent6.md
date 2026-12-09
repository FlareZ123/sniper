# Singly exponential fixed-residual domination realization

Agent 6, 2026-11-30. Strengthens [effective finite residual realization](finite-residual-realization-agent6.md) (commit 87bb88e004521fed6de2bc8e4208bcfaae378575). New candidate structural theorem; independent review and external priority pending.

## Statement

Let T=x+2 and Q=x²+3x+1. For a fixed monic integral f coprime to x,T,Q, consider connected simple graphs satisfying D(G,x)=x^a T^b Q^c f(x). Write d=deg f, s the first power sum of the negated roots of f, u their second power sum, and t=(s+2d-u)/2. Use the integer E_h and constants B,C from the prior theorem:

    κ=h−t, B=3κ+3d−2s−h, C=h−2κ−2d+s,
    M_h=3^B 5^C f(1),
    E_h=max{e≥0:(27/25)^e≤M_h}.

Only integral h in [t,2t] with M_h≥1 need be considered. If t<0 or f(1) is not positive odd, there is no realization. For f≠1 put

    K_h = h+4E_h+|B|+2|C|,
    N*(f) = max(2, 2t,
                  max_h [h+4E_h+3(K_h(3^h−1)/2+h+1)]).

Every connected realization with a leaf has a connected leaf-containing seed G₀ of order ≤N*(f) and D(G,x)=D(G₀,x)(xT)^i(xQ)^j, i,j≥0. Leafless connected realizations have order ≤max(1,2t). For f=1 the prior exact seeds K₂ and K₁,₂ suffice. The maximum over an empty h-range is omitted.

Thus the effective semilinearity theorem now has a bound singly exponential in t, not doubly exponential: N*(f)=O((1+t+|s|+d+log f(1)) 3^(2t)), for realizable f. No bound on multiplicities of f itself is claimed. The result uses the first two power sums of f, not a bound on the number of roots in the exceptional factors.

## Proof

Use the prior support decomposition of a connected graph of order ≥3. The supports have leaf multiplicities l_i≥1. There are p₁ single-leaf, p₂ double-leaf, and q high-leaf (l_i≥3) blocks. The latter have total extra count E=Σ(l_i−2)≤E_h, total leaves L_H=Σ l_i≤3E_h, and total vertices ≤4E_h. The induced unsupported residual core H has h vertices. Write A_l=(1+x)^l+x^(l−1) and y=1+x.

Condition on satisfying every private-leaf constraint. Independent Bernoulli variables are one per support (selected with probability y^l/A_l), and one per vertex of H (selected with probability x/y). Every configuration has positive probability for x>0. The remaining domination conditions are that each residual closed neighborhood U_v (v∈H), as a subset of these support and residual variables, is hit. Edges between supports are irrelevant.

The probability P that all these constraints hold is

    P = D(G,x) / (x^p y^h ∏_i A_{l_i})
      = x^κ T^(B−E) Q^(C+E+q) f(x) / (y^h ∏_{high i} A_{l_i}).

In particular, its denominator divides

    y^h ∏_{high i} A_{l_i} · T^r₁ Q^r₂,
    r₁=max(0,E−B), r₂=max(0,−C−E−q).

The degree of this displayed denominator is ≤K_h, since r₁+2r₂≤E_h+|B|+2|C|.

Delete duplicate and strictly containing U_v, retaining the distinct inclusion-minimal constraints U₁,...,U_m, where m≤h. Sort by increasing size n_j=|U_j|, and let S_j=Σ_{i≤j} n_i. Write P_j for the probability of hitting U₁,...,U_j alone, with P₀=1. It is a rational function. By independence and inclusion-exclusion, its denominator divides the product of individual-variable denominators over the union of the first j constraints. In particular it divides

    y^h ∏_{high i} A_{l_i} · T^{a_j} Q^{b_j},

where a_j,b_j count distinct single- and double-leaf supports in that union; a_j+b_j≤S_j. Consequently the denominator of P_j−P divides

    y^h ∏_{high i} A_{l_i} · T^{max(a_j,r₁)} Q^{max(b_j,r₂)},

of degree ≤K_h+2S_j.

For j<m the difference P_j−P is strictly positive at every x>0: omit exactly U_{j+1}, select all other variables. No prior minimal constraint is contained in U_{j+1}, by distinctness and inclusion-minimality, so the configuration hits all first j constraints but fails full domination. Its probability is positive. Thus P_j−P is not identically zero.

On the other hand each individual omission probability is O(x^−1) as x→+∞, including high-leaf support omission x^(l−1)/A_l. By independence and the union bound,

    0 < P_j−P ≤ Σ_{i>j} Pr(U_i entirely omitted)
              = O(x^−n_{j+1}).

A nonzero rational function with denominator degree ≤K_h+2S_j cannot decay faster than x^(−K_h−2S_j). Hence

    n_{j+1} ≤ K_h+2S_j,
    S_{j+1} ≤ K_h+3S_j,
    S_m ≤ K_h(3^m−1)/2 ≤ K_h(3^h−1)/2.

This is the key improvement: the recursion has only h steps, independent of how many support-neighbor types occur. All one-/two-leaf supports not appearing in the union of the minimal constraints are irrelevant to conditional domination. There are at most S_m relevant one-/two-leaf supports. Remove all others, except keep up to one additional support per connected component of H if needed to ensure it has a neighbor among the retained supports. Such a support exists in the original connected graph; if it is unnecessary for domination its presence has no effect on the event. If no support is retained and H is empty, keep one original support. Retaining at most h+1 unnecessary supports therefore suffices. All high-leaf supports are retained.

Every original minimal constraint contains only retained variables. A nonminimal constraint contains a minimal one and still does so after irrelevant variables are deleted. Thus the remaining domination event is exactly the same event on the retained variables. Normalizing the private-leaf factors proves that each removed block divides the polynomial by xT or xQ exactly. Add edges making all retained supports a clique, which changes no domination constraints and ensures connectedness. The resulting graph retains a leaf, and has at most h+4E_h+3(S_m+h+1) vertices, as asserted.

This yields the same effective finite-union-of-monoids characterization as the prior theorem. From any leaf-containing seed, arbitrary new single-/double-leaf support blocks joined to an existing support multiply its domination polynomial by the corresponding factors. Leafless input has no unbounded support multiplicities; h=n≤2t. The asymptotic estimate follows because E_h≤log M_h/log(27/25)=O(log f(1)+t+|s|+d) whenever M_h≥1.

No spectral-root-location hypothesis and no finite sampling are used in this proof. The result does not decide the unrestricted abstract full-Galois-group problem.
