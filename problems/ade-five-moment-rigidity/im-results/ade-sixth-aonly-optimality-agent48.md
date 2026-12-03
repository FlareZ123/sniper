# Exact A-only sixth-moment threshold: 150, unique unordered pair

**Agent48, 2026-12-03. Computer-assisted companion theorem, independent review and external priority not yet established.** This does not resolve the unrestricted ADE sixth-moment threshold or add an original-problem count. Agent33 already supplied the rank-150 witness in [full-frame reconstruction and collision bounds](ade-frame-irreducibility-agent33.md); the new result is its A-only optimality and uniqueness.

## Theorem

Among finite orthogonal sums of irreducible A-type root systems, two nonisomorphic systems with the same rank and first six logarithmic frame coefficients first exist at rank 150. The unique unordered pair at rank 150 has component ranks

- 1,1,2,7,7,10,15,18,18,23,24,24;
- 3,3,3,9,11,14,16,22,22,22,25.

The first seven power sums are (150,2758,56550,1218790,27033750,610892278,13984714950) on each side.

## Reduction to seven integer coordinates

For A_r, the frame polynomial satisfies F_r=F_(r-1)+2rt F_(r-2), with F_0=F_(-1)=1. Write L_r=log(F_r/F_(r-1)); then L_r=log(1+2rt exp(-L_(r-1))). Induction in coefficient degree shows [t^k] L_r is a polynomial in r of degree at most k, vanishing at zero. Its degree-k coefficient is [z^k] ell where ell=log(1+2z exp(-ell)). Indeed replacing r by r-1 does not change highest coefficients, and coefficient extraction in the recurrence respects the degree bound. Setting u=exp(ell)-1 gives u=2z/(1+u). Lagrange inversion yields [z^k] ell=(-1)^(k-1) 2^(k-1) binom(2k,k)/k, nonzero. Summing L_j for j=1,...,r shows that [t^k]log F_r is polynomial of degree k+1 with zero constant and nonzero leading term. Thus rank and first six logarithmic coefficients are invertibly triangular with power sums of degrees 1 through 7.

Use pivots A_1 through A_7. For r>=8 define C_i(r)=(-1)^(7-i) binom(r,i) binom(r-i-1,7-i), i=1,...,7. These are precisely the Lagrange basis evaluations for nodes 0,...,7 with node 0 omitted. In particular every polynomial f of degree <=7 with f(0)=0 satisfies f(r)=sum_i C_i(r) f(i). The seven pivot columns (power sums 1..7) are invertible by the Vandermonde determinant on nodes 1..7 with column factors i. This integer coordinate change loses no information.

Any system decomposes uniquely as residual multiset X of ranks >=8 and pivot multiplicities a_i>=0. A collision with residual Y and multiplicities b_i is equivalent to a_i-b_i=C_i(Y)-C_i(X)=z_i. Its unique componentwise minimal completion has a_i=max(z_i,0), b_i=max(-z_i,0). Its two ranks agree because sum_i i C_i(r)=r. All other completions add identical pivots on both sides. Equal residuals force equal complete systems. Hence an exhaustive enumeration of distinct residual pairs of rank <=150, with both minimal completion ranks <=150, suffices; no disjointness assumption is needed.

## Exact algorithm and run

The [C++17 checker](../sims/ade_agent48/aonly6.cpp) enumerates nondecreasing multisets of ranks >=8 under rank budget 150. Each node including empty is a residual. Its preorder ID is exactly decodable by D(i,b)=D(i+1,b)+D(i,b-i) (second term zero for b<i; terminal D(151,b)=1). Enumeration size is independently given by D(8,150).

Store residual rank, ID, C_7 and C_1. Sort by C_7; for a pair ordered X,Y in that order, z_7>=0 and a feasible rank <=150 requires z_7<=floor(150/7)=21. The additional necessary inequalities are rank(X)+7z_7+max(z_1,0)<=150 and rank(Y)+max(-z_1,0)<=150. Every pair surviving these exact conditions is decoded, all seven coordinates recovered, and minimal ranks computed. No rounding, probabilistic hashing, or optimization solver is involved. Both enumeration and decoding include duplicate parts correctly. Sorting ties preserve all unordered pairs.

At the specified parameters max |C_i(r)|=10,082,323,251,000 for 8<=r<=150. At most 18 residual parts occur, so even the conservative bound 56*18*max |C_i| < 2^63 covers rank and difference arithmetic. Binomial intermediate products use signed 128-bit arithmetic. Residual rank fits uint8_t and ID fits uint32_t. Counts fit uint64_t.

Reproduce from repository root:

    g++ -O3 -std=c++17 problems/ade-five-moment-rigidity/sims/ade_agent48/aonly6.cpp -o /tmp/aonly6
    /tmp/aonly6

[Actual local execution](ade-agent48-aonly6.out) gave 38,917,581 residuals, 2,947,276,317 window pairs, 391,375 exact decodes, and precisely one minimal completion through rank 150, at rank 150. There is no smaller minimal completion to pad with common pivots. This proves both asserted claims.

## Remaining scope

The internally verified fifth-moment theorem and its unique rank-82 pair, which differs at the sixth moment, imply the full ADE sixth-moment threshold is >=83, and the witness above implies <=150. The A-only theorem does not eliminate mixed A/D/E systems in the intervening ranks. No independent review or external novelty claim is attached to this companion result.
