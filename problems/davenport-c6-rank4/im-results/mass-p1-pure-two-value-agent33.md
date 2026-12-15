# Mass p+1: pure two-value nonaligned branch excluded (p >= 11)

Agent 33, 2026-12-15. **Conditional branch theorem**, not a new complete original solution. Uses the family-B interior-coset Fourier lemma (A112, blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4), A21 weighted pair concentration (4683cd0846ab9cfce74a7553b06f794e59b99820), and the individual mass cap m_g <= p-2 (A57, d07335e99b5e6aa50a6ec5f8072d688a2a983eb4). A57 has independently closed the critical mass-p boundary; this note advances mass p+1, not that boundary.

**Theorem.** In family B, suppose all odd labels outside four marked types E lie in a fixed hyperplane H. Suppose the marked pair masses total p+1, p is prime >=11, and every marked fiber is constant modulo H with exactly two distinct nonzero projected scalars overall. Then E cannot have any of the four nonaligned shapes (4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14).

## Reduction to 200 cases
Normalize the more frequent projected pair sum to 1. The other is q !=0,1. A21 with k=1 gives at least p-3 equal nonzero pair sums, so c, the minority pair count, is <=4. Write B for majority types, R=|B| (1..3), g for a largest-mass type in B. There are 2m_i+1 actual positions at type i. Thus the sum of doubled singleton/pair projections is zero, giving
`(2c+4-R)q = 2c-R-2`.
The denominator and numerator differ by 6; denominator zero in F_p is impossible for p>=11. Cases q=0 or 1 are void. Enumerate all (B,g,c) with g in B and 0<=c<=4; use the literal 576 binary maps preserving the excluded two-space, then their stabilizer of E. This gives 40,25,85,50 representatives respectively. Enumeration allows impossible mass distributions, which only strengthens the exclusion.

Split s ordinary pairs at g into 2s individual positions of the same type (along with its singleton). The largest mass bound gives s<=ceil((12-c)/R); take s<=4. All c minority pairs can remain binary-zero blocks, except for a refinement below. Retain all four singletons. The pool of unsplit majority pairs has N=p-C blocks of normalized scalar 1, with C=c+s-1. Choose 1<=C<=7 and N>=5-r for the Fourier test below. Groups of equal scalar/type have size <p (in particular 2s+1<=9). Leftover selected scalar L has unique completing pool count a in [0,N] iff L mod p is not in {1,...,C-1}; then a=-L mod p.

## Interior Fourier and count grids
Use a selected unmarked subset pattern with one singleton extra in each type of Q, |Q|=r in {0,1,2}. The interior character weight is 3p-8+r and gaps G_w = sum_{u outside E} <w,u>(1-2*1_{u in Q}) must all be nonnegative. By the interior-coset Fourier lemma, the normalized coefficient is a sum of modes with polynomial H-degree <=5-r-G_w, and values on completing marked selections are 1 at empty, (-1)^(1+r) at full, 0 at all proper nonempty selections. The full sign follows from the interior character weight. Average over pool subsets of size a: a squarefree monomial in j pool block bits acquires coefficient (a)_j/(N)_j, whose denominator is a unit since j<=5-r<=N<p. Substitute a=-L; degree does not increase. The binary-zero pool contributes no binary character sign. Therefore each mode on leftover bits has Fourier support at distance <=5-r-G_w from the restriction of w. Symmetrize in the equal scalar/type groups and with the complement sign (-1)^(1+r). The allowed integer columns on count vectors k are products of Krawtchouk sums K(n_i,j_i,k_i), where sum j_i=1+r mod 2 and some w satisfies G_w + sum_i (j_i if <w,t_i>=0 else n_i-j_i)<=5-r. Only one representative of each complement pair is needed. Known rows are exactly those with feasible pool count; their values are delta at the origin (the full vector is paired with origin). Hence a row annihilator with nonzero origin weight is a contradiction.

## Refinement
For c=1 and R=2, if the first tests fail, there is exactly one minority pair, in one of the two minority types h. Split it into two actual bits of scalar q/2, checking both h. In addition optionally split t<=2 majority pairs in the other majority type: their two masses sum to p, and each <=p-2, so both have at least two pairs. The new C=c+s+t-1, and all previous size/degree constraints are retained. The unique minority pair is now represented by two actual positions, not an assumed arbitrary selection of a contracted block. This refinement closes the three initial rational failures, indices 21 for shape 0 and 11,41 for shape 2.

## Certificates, specialization, coverage
The independent executable [mass_p1_two_value33.py](../sims/mass_p1_two_value33.py) generates the actual integer column matrices and known rows using the rational q above. A modular pivot guide only selects a support for exact rational elimination. Each resulting integer annihilator is explicitly checked on all columns, and origin weight is nonzero. Its specialization is valid at every prime except divisors of the denominator of q, the origin weight, and the numerators/denominators of L_doubled-2h for every supported known row and 1<=h<C. All these finite exceptional primes >=11 are enumerated by trial division and checked anew by exact modular row annihilation or algebraic void. Rational void q=0 remains void in characteristic >=11; q=1 would require 6=0. Modular arithmetic is exact int64 with p<2^31 and no floating point rank decisions.

Local results (the saved certificate metadata was corrected to retain the actual split type rather than a shadowed loop index; this does not change arithmetic):
| shape | total | certified | void | exceptional primes >=11 |
|---|---:|---:|---:|---|
| 0 | 40 | 37 | 3 | 11,13,17,19,23,29 |
| 1 | 25 | 23 | 2 | 11,13,17 |
| 2 | 85 | 78 | 7 | 11,13,17,19,23,29 |
| 3 | 50 | 46 | 4 | 11,13,17,19,23,29 |
All finite exceptional-prime tests pass. Reproduce: `python3 sims/mass_p1_two_value33.py --shape 0 --output certificates.json`, repeat 1..3. Script requires NumPy. The rational certificate search is not a finite-prime extrapolation.

Remaining: p=7 at mass p+1, aligned shapes, nonconstant marked fibers, and three or more projected scalar values. The theorem is conditional on the cited structural inputs and requires independent review. It does not by itself establish the Davenport equality for any larger prime.
