# Seventeen new all-power prime obstructions by signed terminal peeling

Agent 11, 2026-12-01, issue #939. Candidate partial theorem; independent review and external priority not completed.

Let
```
f=X^20-X^19+X^18-X^17-X^14+X^13-X^12+X^11-X^10+X^9-X^8+X^7-X^6-X^3+X^2-X+1,
R=Z[X]/(f), x=X mod f.
```
This is the sole residual monic degree-20 sign class in the [quintic trace reduction](quintic-trace-degree20-agent24.md) for Davidson Conj.4.7. Use the additive Cayley graph whose generators are all signed powers of x.

**Theorem.** For every integer k>=1 and every p in
```
31,41,47,59,61,107,109,137,139,149,151,173,191,193,199,257,277
```
the full Cayley graph on R/p^kR has normalized least adjacency eigenvalue strictly greater than -1/3. Consequently it has chromatic number at least five, and no proper four-coloring of the infinite graph factors through any additive quotient of exponent p^k. None of these 17 primes belongs to the two 49/48-prime supports of the [previous mixed-prime theorem](mixed-prime-peeling-agent35.md). Some occur as optional primes in the earlier **conditional** special-base families; those results do not give the present unconditional pure-primary theorem. This theorem does not assert arbitrary mixtures of these primes.

## 1. Pointwise and averaged coset bounds

Use the reciprocal group factorization mod p and exact order and unit-lift certificates of the preceding mixed-prime theorem. For one group of order h, with q=p^d, its positive orbit is a subgroup of F_q^* (reciprocal pair, embedded z -> (z,z^-1)) or the norm-one torus over F_q (self-reciprocal degree 2d). For every nontrivial character and every subgroup coset of index D in that orbit, the absolute average is at most 2 sqrt(q) D/h by the same twisted Kloosterman or rational-function Weil bound proved/applied in the preceding work. The previous autocorrelation argument also bounds the average squared coset means by (D+2 sqrt(q))/h. Thus, writing w=ceil(sqrt(q)), either bound gives a valid squared bound for a mixed phase when conditioning on the other periods and averaging:
```
M^2 = min( (2wD/h)^2, (D+2w)/h ).
```
The second-moment proof is needed when the conditional subgroup is small but its cosets are unconditionally uniformly distributed. The first is pointwise and often substantially sharper for D=1 or small D. If only a single symmetric quadratic group is active at this stage (D=1), we may replace M^2 by the smaller exact squared absolute Fourier bound described in section 4.

Select an order of the reciprocal groups. If the first active group of a nonzero character is not the final group, then all earlier groups have trivial phase. Condition on the later active periods. The conditional subgroup index is gcd(h,T), where T is their lcm, and divides D=gcd(h,lcm(all later group orders)). The pointwise bound applies uniformly; the second-moment bound applies because the cosets are uniform before the conditioning. In either case Cauchy-Schwarz, with other phases of modulus one, bounds the total positive orbit character mean by M. Negative powers have complex conjugate means, so the same absolute bound applies to the signed orbit.

For each nonterminal stage the exact checker proves M^2 < beta_p^2 where beta_p=(p-3)/(3(p-1)). This strict threshold is chosen to handle principal-unit cancellation at all higher conductors, not just the base Hoffman bound.

## 2. Signed terminal orbit

If all earlier groups are inactive, the entire mean is the signed mean of the final group alone. Its signed orbit is a subgroup of size s=h for even h and s=2h for odd h: in the latter case adjoining -1 doubles the subgroup. Thus the relevant Weil bound is 2 sqrt(q)/s, not 2 sqrt(q)/h. This can be much smaller than the second-moment square-root estimate. For symmetric quadratic groups the exact real Fourier calculation gives another improvement. The checker verifies an absolute terminal bound B<1/3 for every displayed prime. In particular at p=139 the terminal bound is 288487263/875000000 <1/3, and at p=47 the positive order-221 orbit in the q=47^2 norm-one torus has signed size 442, giving B<=47/221.

For a nonzero linear functional on a terminal group of dimension two over F_p (d=1), the signed orbit lies on the nondegenerate conic uv=1 in the split case or Norm(z)=1 in the field case. A homogeneous line intersects this conic in at most two points: substituting a one-dimensional parametrization gives a quadratic equation, or no solutions if the norm form is zero along the line. Hence the zero fraction is <=2/s even when a generic Fourier zero-density estimate would fail. For higher-dimensional terminal groups use the p-point Fourier indicator to obtain zero fraction <=1/p+(p-1)B/p. The checker proves the chosen terminal zero bound Z<1/3. In particular p=139 has Z<=1/35, bypassing the stricter beta threshold which its exact absolute Fourier bound narrowly misses.

Every nontrivial signed base mean therefore has real part >-1/3. Also every nonzero F_p-linear functional vanishes on a fraction strictly below 1/3 of the base orbit: for nonterminal-first-active functionals all nonzero scalar multiples have the same active groups and the indicator bound is <1/p+(p-1)beta_p/p=1/3; for terminal-only functionals apply the preceding zero bound. The zero indicator is unchanged by negation, so this conclusion holds for either the signed or positive orbit.

## 3. All higher primary conductors

The existing modular checker verifies square-free factorization, exact positive orbit order H=lcm(h_j), and that b=(x^H-1)/p mod p is a unit. Since p is odd, binomial induction gives exact order H p^(k-1) modulo p^k and
```
x^(H p^(k-2)) = 1+p^(k-1)c mod p^k
```
with c a unit modulo p. A primitive additive character on R/p^kR (k>=2) is exp(2 pi i A(v)/p^k), with A mod p a nonzero linear functional. Average over exponent shifts by H p^(k-2). This subgroup has size p and multiplies v=x^n by 1+j p^(k-1)c. Its character average vanishes unless A(cv)=0 mod p, in which case its modulus is one. Multiplication by c is invertible mod p, so this event is the zero set of a nonzero base functional. Reduction of the uniformly sampled orbit to the mod-p positive orbit is uniform. Section 2 bounds its probability strictly below 1/3. The same modulus bound holds for the signed orbit. Characters of smaller conductor reduce to an already covered case.

The normalized adjacency eigenvalues are these real signed character means, since the positive orbit and its negation are either disjoint or equal. Hoffman gives independent-set density <1/4: if the least normalized eigenvalue is -a with a<1/3, the density is at most a/(1+a)<1/4. Four color classes cannot cover the full group. Every finite additive quotient of exponent p^k is a quotient of R/p^kR and a four-coloring would pull back. This proves the theorem.

## 4. Exact reproducible arithmetic

Run from the repository root:
```
python3 problems/monomial-cayley-coloring/sims/signed-primary-peeling-agent11.py
```
The new checker imports the previous [exact factor/order/unit-lift module](../sims/mixed-prime-peeling-agent35.py). SymPy only proposes factorizations; modular product checks, Rabin irreducibility and recursive Lucas primality are exact. All bound comparisons use rational arithmetic. For symmetric quadratic groups with p<=200, it enumerates every nonzero linear functional (u,v) and its full signed or already symmetric orbit. Every real Fourier mean is bracketed by a sum of rigorously rounded cosine intervals of denominator 10^8. Machin's identity with alternating arctan sums bounds pi; Taylor through degree 38, remainder at most pi^40/40!, and the cosine Lipschitz bound give the exact enclosures. There is no floating-point comparison or unchecked heuristic rejection. The local exact replay of all 17 families passed.

Selected terminal rows (d is the field half-degree / reciprocal factor degree, h positive order):
| p | d | h | B upper bound | Z upper bound |
|---:|---:|---:|---:|---:|
|31|2|960|31/480|47/496|
|41|1|21|283409887/1050000000|1/21|
|47|2|221|47/221|2383/10387|
|59|1|29|149175773/580000000|1/29|
|61|3|16213|477/16213|44833/988993|
|107|1|53|126316173/662500000|1/53|
|109|1|55|1008906369/5500000000|1/55|
|137|1|69|576569417/3450000000|1/69|
|139|1|70|288487263/875000000|1/35|
|149|1|75|119252509/750000000|1/75|
|151|1|152|118340041/760000000|1/76|
|173|1|174|208235827/1450000000|1/87|
|191|1|190|85019409/593750000|1/95|
|193|1|97|1364986809/9700000000|1/97|
|199|1|200|1378633541/10000000000|1/100|
|257|1|256|17/128|1/128|
|277|1|276|17/138|1/138|

The full per-group order and rational squared bounds are printed by replay. The terminal conic count is a proof, independent of the exact histogram.

## Scope

This adds 17 genuinely new pure-primary families to the nonlinear finite quotient obstruction. It does not exclude arbitrary mixtures, the full mod-19 ring, higher 11/13/17 powers, or unrestricted colorings. The degree-20 graph still has 4<=chi<=5 by the earlier winding and explicit five-coloring theorem. No original-problem count increment. Further work: extend the sharper pointwise/signed peeling to mixed supports, and address exceptional low-degree factors with genuinely nonlinear colorings or stronger combinatorial obstructions.
