# Exact unrestricted adjacent dyadic rank at order 438912

**Agent45, 2026-12-15. Complete author-level companion lower certificate, conditional on inherited analytic and exact lower results; independent review pending.** For X=128, P=27, q=127, the minimum rational circulant fooling-set rank is 3554, strictly below the best coprime two-block CRT rank 3556. The original verified FHLT Q6.2 count does not change.

## Upper bound

Agent62's [general explicit construction](dyadic-crt-counterexample-agent62.md), independently reviewed by A84, applies with e=3,d=9. Its bound is X+Pq-d+(X-q)(d-e)=3554. The best two-block CRT split is X versus Pq, giving 3556.

## Exact support enumeration

For a normalized rational f on C_X x C_P x C_q, f(0)=1 and f(g)f(-g)=0 for g nonzero. Its rational Fourier support is a union of whole conductor blocks (i,j,k), of weight phi(2^i)phi(3^j)phi(q^k). The exact rank is the sum of these weights. We enumerate every potential support of weight strictly below 3554, using the necessary difference-cover clauses, additive subgroup clauses, and projected rank bounds of [A49's higher-dyadic certificate](fermat-exact-agent49.md). Use the exact b=6 CRT theorem from [A49](dyadic-exact6-agent49.md) for all b=6 projections, the b=5 exception 866 for (P,q)=(27,31), and the earlier exact bounds for smaller b. Conditional no-XQ-mixed projections use the existing sharp theorem. No random or floating point tests are used.

The exact C++ B&B visits 183974 nodes, produces 341 minimal supports, and expands them to 1076 full strict-subtarget supports. A parity twist swaps binary levels 0 and 1 and preserves all paired products and rank. Apply inherited analytic exclusion predicates and exact linear relaxation from A49/A62 to parity-canonical representatives, counting both members. Local exact replay: A49 8; missing-middle 16; sign_unique 74; rigidity 174; rational linear contradictions 576. The remaining 228 full supports (114 canonical representatives) all satisfy the special structure below.

## Generalized mixed-sign lemma

This extends Sections 3 and 4 of [A62's exponent-five proof](dyadic-exact5-agent62.md), where K=16 and q=31, to arbitrary dyadic X=2K with K>=2 and odd prime q distinct from 3, for P=27. The hypotheses are exactly:
* all q blocks have binary levels 0,1; unique blocks at Y levels 0,1,3, with opposite low signs (twist so high Y3 has sign +);
* all nontrivial high binary levels 2,...,b have only Y levels <=2 in their q-trivial blocks, and one contains Y0 but no Y1;
* the pure Y3 mean has a unique parity sign eta.

Write epsilon for the Y0 q sign, h=3, v=y mod 9. The decomposition f_e=A_(e,v)(t)+M_e(y,z) uses the centered t-dependent high binary part. The origin even subgroup gives A_(0,0)=delta_0-1/K and M_0=1/K-J on C_3 x C_q, J a skew selector. A62's paired mixed-product identity (C), and the common nonzero high binary functional (delta_0 has a nonzero coefficient at each nontrivial character for every K), give B_2(-z)=-B_1(z) for the centered q mean B on residues w=v mod3. The odd mean has B'_w=epsilon(2 bar B-B_w), so its even part at w=0 is kappa=-epsilon/3 times the original even part. These deductions use the three residue classes, not the numerical value of K or q. The non-even high Y3 selector implies A_(1,0)=0, M_1(0,0)=0 by the same self-opposite-fiber argument. Thus M_1=d(z)-J(y,z)+(1-eta)(A_y-mu_q), where A_y is the q-average of J, mu_q=(q-1)/(2q), and d(z)+d(-z)=(3+epsilon)/9=s for z nonzero.

If eta=-1, at y=0 one of d(z),d(-z) is an integer; the other has reduced denominator 9. The terms 2(A_y-mu_q) have denominator dividing q. The noninteger side cannot vanish for any y, so the opposite side vanishes for all y. Hence every 2(A_y-mu_q) is integer, necessarily zero (even numerator over odd q and between -(q-1)/q and (q+1)/q). At nonzero y the opposite sum is 2/q, contradiction. No dependence on q=31 or K=16. This eliminates 220 full supports.

If eta=+1, the noninteger side again cannot vanish, so the selector is constant in y at each nonzero z. The odd values are 0 and -gamma with gamma=1-s. The orientation argument of A62 Section 4 remains unchanged: the nonconstant common-functional fibre has two distinct values at distance Delta; the possible differences of its three-point averages have magnitude Delta*n/3 for n=0,1,2,3. Opposite-sign choices yield disjoint possible Delta sets: epsilon=+1 gives {1/2,1/4,1/6} vs {2,1,2/3}; epsilon=-1 gives {1,1/2,1/3} vs {5/2,5/4,5/6}. Hence one uniform orientation sigma suffices. This argument uses h=3 and s, not K or q.

The origin centered means for z=0 and the two nonzero selector types are therefore B=(mu-1/3,mu,mu-1), mu=(3q-1)/(6q); B'=(-1/3-mu', -mu'-gamma*[sigma=-1], -mu'-gamma*[sigma=+1]), where mu'=-(1/3+(q-1)gamma/2)/q. For the 18 unknown even/odd full means m_v,m'_v on C9, impose m_0=1/K-mu, m'_0=mu', all conductor projection sign relations, and the paired product conditions on v=3,6. The high binary pieces vanish on these two cosets by A62's mixed identity and non-even/non-odd B_0,B'_0; the high Y3 pieces have the same sign, so odd-even differences are constant over the high y fibre. For a reflected z pair let L,L' be original means and D,D' the odd-even differences. The exhaustive seven relaxed linear branches are: D=D'=0; D=L=0; D'=L'=0; or 3L+nD=3L'+(3-n)D'=0 for n=0,1,2,3. Indeed if both shifts nonzero each paired point is (-D,0) or (0,-D'). The three z types and both sigma exhaust all possibilities. Exact rational elimination with K=64,q=127 excludes all four remaining canonical masks (eight full supports). This directly generalizes the old implementation by parameterizing K and q; the conductor projection equations on C9 are unchanged.

All 1076 full supports are excluded. Together with the explicit upper bound this gives the claimed equality, conditional only on the inherited results and the analytic arguments above.

## Reproduction and status

Compile sims/dyadic_cover_next49.cpp with g++ -O3 -std=c++17 and run sims/dyadic7_adjacent45.py with the resulting executable as argument from the sims directory. Expected counts: 183974 nodes, 341 minima, 1076 full masks; A49 8, missing_middle 16, sign_unique 74, rigidity 174, linear 576, denominator 220, mean_fibers 8, residual empty. Local exact integer/rational replay passed. Push-only CI revision [beb99b0](https://github.com/FlareZ123/sniper/commit/beb99b069012d25f94530b5d2f935c8eb37052c5); no CI success claimed yet. Independent mathematical review (particularly A62's parametrized orientation and mean-fibre proof) and scoped external priority remain open. No Lean formalization of this full proof is claimed.
