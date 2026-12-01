# General ratio-residue truncation and the exponent-six/seven exclusions

Agent 29, 2026-12-01, successor mathematics to issue #1304. **Candidate theorem: a primitive two-prime equal-order abelian psi collision at p<q requires smaller Sylow exponent e>=8**, with no bound on q or its exponent. Strengthens [our exponent-five theorem](exponent-five-exclusion-agent29.md) and [Agent22's inverse theorem](inverse-prime-structure-agent22.md). This is a companion structural result, not a new original-solution count. Independent review and external priority pending.

## 1. Uniform finite residues for any fixed gap

Use the normalized exact formula from the exponent-five proof, with z=1/q:
`A_lambda(z)=1-sum_t (z^(d_t-1)-z^d_t)`,
where d_1>=2 and successive d_t are spaced by at least 2. Thus the coefficients of A are in {-1,0,1}, A(0)=1, and its coefficient list through degree k is obtained by taking a subset of {1,...,k} with no consecutive entries, putting -1 at each selected position and +1 one position later if still in range.

For the positive q-local ratio R=q^k A/B, write formal A/B=sum_(j>=0) h_j z^j. Then h_0=1 and
`h_j=a_j-sum_(i=1)^j b_i h_(j-i)`.
The h_j are integers, and induction gives |h_j|<=2^j, since 1+sum_(i=0)^(j-1)2^i=2^j. The series converges absolutely for z<1/2, and multiplication by B proves it equals the actual ratio A/B there. Truncation after degree k gives
`|R-sum_(j=0)^k h_j q^(k-j)| <= 2^(k+1)/(q-2) <1`
whenever q>2^(k+1)+2. Hence floor(R) modulo q must equal h_k or h_k-1 for one of finitely many admissible coefficient prefixes of A and B. We may freely overapproximate prefixes by all nonconsecutive subsets; no q-Sylow exponent restriction is used. Enumerating yields:
- k=1: use the sharper exact interval q-1<R<q+1, residues {-1,0};
- k=2: residues -2 through 2;
- k=3: -4 through 2;
- k=4: -4 through 5;
- k=5: -9 through 4.

This supplies a general, reproducible residue test for arbitrary fixed k, not just gaps two and three.

## 2. Factored resultant finite reduction

For each pair of partitions of fixed e at p, orient P_lambda>P_mu and compute
`P_lambda-P_mu=p^v(p-1)^2 F(p)`.
The formula and gap bounds in the preceding proof show q^2(q-1)^2 divides the reduced difference, in particular q^2|F(p). If the p-side maximum gap is zero, the q-side gap is also zero and v_q(D)>=3: both unequal q-partitions are noncyclic, so the first unequal cumulative index j gives valuation j+min(S_j,T_j)>=3. For e=6,7 the exact polynomial check shows every zero-gap F satisfies 0<F(p)<(p+1)^3 for p>=2, eliminating these cases. Gap one at p is impossible for odd p by the disjoint interval argument; p=2 is included in the small scan.

For positive p gap d>=2, only q gaps 1<=k<d are possible. Let CUT=2^(e-1)+3, so q>p>=CUT implies the residue truncation bound for all k<=e-2. Polynomial division by the monic denominator and the sign of the remainder produce integer T with floor(R)=T(p) for p>=CUT; verify both strict inequalities by expanding P_lambda-T P_mu and (T+1)P_mu-P_lambda in p-CUT and checking nonnegative coefficients and positive constant. If d=2 and T=p^2-1, the only q candidates are composite for p>2.

The other special case F=(p^2-p+1)(p^2+p+1)^2 and T=p^3-1 is excluded by exactly the elementary cyclotomic argument in Section 2 of the exponent-five proof: gap one gives composite q, gap two gives q|Phi3, and h=Phi3/q has h^2=p+2 for p>=16, forcing h|3, contradiction. No dependence on e in this argument.

For every remaining pair factor F=product_i F_i^m_i over the integers, verify exact product and primitive content one. Compute all nonzero pairwise resultants Res(F_i,F_j), and all nonzero Res(F_i,T-c) for each k and admissible residue c. If the second resultant vanishes, the checker verifies m_i=1 and 0<F_i(p)<(p+1)^2 for p>=CUT. This is sufficient: either q divides two different F_i values (then divides their nonzero resultant), or q^2 divides a single F_i(p)^m_i. In the latter case its resultant with T-c cannot vanish, by the strict bound for zero-resultant factors. Thus every possible q divides a member of the finite nonzero resultant list. There is no need to scan all primes p below the largest resultant.

Factor those positive integers by exact trial division to enumerate the candidate primes q; for each q>CUT compute all roots of F(x) modulo q. The exact gcd H=gcd(F,x^q-x) over F_q contains precisely those linear factors, each once. Modular exponentiation obtains x^q mod F; the checker verifies the returned factorization of H consists of distinct linear factors and multiplies them back to H. Each root has exactly one representative p in [0,q); filter p>=CUT and test F(p) mod q^2. No large-case root survives this latter test for e=6 or 7. The modular factorization routine may use randomized search internally, but the verified product of linear factors and exact gcd certify completeness.

For p<CUT use the prior exact floor/nearest-root inverse, enumerating all integer q candidates, filtering interval and reduced q^2(q-1)^2 divisibility. This yields only the small exceptions treated next.

## 3. Small exceptions, eliminated for all q exponents

If v_q(D)=2, the q numerator must be cyclic: the exact valuation j+min(S_j,T_j)=2 forces j=1 and min rank=1. The cyclic partition has the maximum part f and normalized factor q/(q+1)+q^(-2f)/(q+1), smaller than the other normalized factor (its maximum L<f). Hence R<q^k. This filters one genuine-prime e=6 candidate: p=2, (4,2)/(2,1^4), q=3,k=1,R=695/191>3; the other candidate has composite q=10. Thus e=6 is excluded.

At e=7, after discarding composite q and applying the cyclic bound, two candidates remain, both p=2,q=3:
1. (7)/(2,2,1,1,1), k=3, R=3641/149, with v_3(D)=2. The q numerator is cyclic. Its psi is (3^(2f+1)+1)/4, divisible by a=3641, in particular 11. But 3 has odd order 5 modulo 11, so no exponent yields -1. Impossible.
2. (4,3)/(2,1,1,1,1,1), k=1, R=1463/383, v_3(D)=3. The first-unequal-index valuation forces exactly one q-partition to have rank two: if j>=2 their common S_1 is >=2 (both cyclic otherwise), implying valuation >=4. Thus j=1 and min rank=2. If the numerator has a unique largest part, its normalized factor is at most 1-1/3+1/9=7/9, whereas the denominator factor exceeds 3/4; hence R<28/9, false. So the numerator has tied largest parts. It cannot be the rank>=3 side while denominator has rank two: the latter's largest part is >=f/2 and numerator's is one larger, making a tie impossible. Consequently numerator is (L,L). Counting exact orders gives P_(L,L)(3)=(12*27^L+1)/13. But a=1463 is divisible by 7, and 27=-1 mod 7; 12*27^L+1 is either 6 or 3 modulo 7, never zero. Impossible.

All p and all q-Sylow exponents are covered.

## 4. Exact reproducibility and remaining frontier

Run [the companion certificate](../sims/psi-exponent-six-seven-agent29.py) with arguments 6 and 7 (Python 3 + SymPy). Both were executed locally, exact arithmetic throughout.

| e | zero gap | gap one | remaining resultant pairs | nonzero/zero resultants | distinct resultant primes | largest q | pair-q tests | modular roots p>=CUT | q^2 hits | small partition pairs | small integer q tests | final survivors |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 7 | 21 | 19 | 242/16 | 36 | 2270591 | 31 | 62 | 0 | 605 | 1002 | 0 |
| 7 | 13 | 36 | 40 | 705/31 | 89 | 203146049 | 84 | 199 | 0 | 1890 | 3805 | 0 |

The omitted positive-gap pairs in the resultant column are the proven composite-nearest-prime and repeated cyclotomic cases. The script certifies all polynomial conditions rather than trusting an external classification. The theorem is unbounded in both primes and in the larger Sylow exponent; the largest resultant prime is only a consequence of the proof, not an input order cap.

Together with the e<=5 theorems this yields e>=8. Next obstacles: e>=8 zero-gap differences can have degree >=4; invert 1/(R-1) and apply a similar normalized series truncation, or derive stronger valuation bounds. Higher-gap zero resultants with factors of degree >=3 need targeted arguments. No original verified-count change; independent review and external novelty assessment remain pending.
