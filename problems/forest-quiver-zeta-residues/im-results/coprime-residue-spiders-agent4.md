# Unweighted spider noncancellation beyond prime residue fields

Agent 4, Issue #4081, 2026-12-06. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional on A75's exact rank-one residue reduction `93d23c96f9b8cef8a2b523f3cdd970dddf82b419` and pole-free strip `efd190d4d18841892f9e22c1cff147f6e856e7b8`. Uses the exact positive-time expansion in [mixed-parity spiders](mixed-parity-spiders-agent4.md) `331895df7e92f5f43bc495ed3d77ab06823289d2`; the previous rank-two prime-field proof is not repeated as a new claim.

## Theorems and remaining scope

Let T be an unweighted outward spider with h>=2 arms of positive lengths L_i, M=1+sum L_i, q=p^f and rank n>=2. Let g=gcd(M,f), d=M/g, and c_L be the multiplicity of length L.

1. If g=1, H is nonzero for **every odd p, every f, every rank n>=2 and all unweighted arm lengths**. For p=2 the same holds when h is even, h=3 mod 4, or exactly one c_L is odd. This extends the previous prime-field and high-rank results to arbitrary coprime extension degrees at all ranks. More generally the explicit d-separation tests in Sections 2–3 apply when g>1.
2. At rank two in characteristic two, the previously missing h=1 mod 4 and multiple odd-length-type cases have a new certificate: write S={L:c_L odd}, a=min S, b=second-smallest S. For g=1, noncancellation holds if |S|=3, if all S have the same parity, if a,b have opposite parity, or, when a,b have the same parity epsilon, if the least opposite-parity length c is not a+b+3+epsilon. For g>1 the same certificate works if the specified odd (or exceptional even) exponent is <d. The remaining mixed-parity tie with >=5 odd types is not claimed solved.
3. At n>=3, p=2, h odd with multiple odd types, noncancellation follows from the same d-separation test whenever the k=1 pair polynomial is not zero modulo 2; in particular this holds when the odd types include both parities.

All are uniform infinite families, not a census. The unrestricted original 5.3, arbitrary weighted arms, the remaining noncoprime extension degrees and the indicated characteristic-two cases remain open. No independent review, priority verdict, or verified count increment.

## 1. Exact positive-time block expansion

Use x=q^(1/M), r=n-1, z=x^(-Mn), u_j=x^(Mr+j) for positions j=1,...,L (unweighted suffix masses), and normalized C=(1-z)G/A as in the earlier manuscript. Nonzero C iff nonzero H. Set
  R_L=prod_(j=1..L) (1-u_j)/(1-z*u_j),
  F_(L,k)=h_k(x,x^2,...,x^L),   k>=1.
The normalized tail for total drops >=k is
  Y_L(k-1)=x^(kMr) [F_(L,k)+O(x^M)]
with integer coefficients (each extra drop or factor from prod(1-u_j) costs at least M). The exact integral, x-adically convergent series is
  C=1-h+sum_L c_L R_L+
    sum_(k>=1) sum_(J subset arms, |J|>=2)
      (-1)^|J| (x^(Mn)-1) x^(kM(|J|r-n))
      prod_(i in J) [x^(-kMr) Y_(L_i)(k-1)].                  (1)
Each product in the last line has minimum degree >=k|J| before the displayed shift. This follows by the rational low-rate/high-rate split of the earlier proof, or directly from its equation (2); only the high-rate part is summed in the x-adic region. The factor R_L has exact valuation f A_L/M with A_L=LM-T_L and T_L=L(L+1)/2. Here v_p(x)=f/M; all series have integral coefficients and converge p-adically. No convergent original real root-label sum is assumed.

For a fixed arm subset size j, grouping identical lengths gives binomial multiplicities. Put alpha=v_p(h-1). The constant-unit case alpha=0 is known. When alpha>=1, let b0<=alpha be the largest exponent for which the vector (c_L) is a single standard basis vector modulo p^b0 (b0=0 means no such congruence modulo p). If b0>=1 denote the special length by L0. For j>=2 every grouped selection has coefficient valuation >=b0-floor(log_p j), by c/m*binom(c-1,m-1) for a selected nonspecial type or c(c-1)/(j(j-1))*binom(c-2,j-2) for special-only selection. When b0=0 use the stronger trivial lower bound 0.

Write N_s=sum_(L>=s)c_L and V_(s,k)=F_(s,k)-F_(s-1,k), where F_(0,k)=0. Its first term is x^(k-1+s) with coefficient 1. The pair polynomial for k has coefficient binom(N_s,2) on V_(s,k)^2, and (N_s-1)N_t on V_(s,k)V_(t,k) for s<t. These counts follow by choosing distinct actual arms supporting the two positions. They apply at every k. For later use, every nonzero count entry satisfies s+t<=M-h+1.

## 2. First pair block and higher-block separation

For odd p, b0<alpha, the following leading-p-adic coefficient computation is the key (and reproduces the previous prime-field count step):
* b0=0: choose the first s0 with N_s0 !=1 mod p. If N_s0 !=0 mod p, take e0=2s0; otherwise take e0=s0+t0 for the first t0>s0 with N_t0 !=0 mod p. Such t0 exists, since otherwise the cumulative vector would be 1 then 0, contradicting b0=0. The earliest nonzero count entry modulo p is unique.
* b0>=1: put epsilon_s=1 for s<=L0, 0 otherwise, d_s=(N_s-epsilon_s)/p^b0, and let s0 be the first p-unit d_s. It exists since b0<alpha and maximality. Mod p^(b0+1), the off-diagonal count is p^b0 d_s for s,t<=L0, zero for s<=L0<t, and -p^b0 d_t for L0<s<=t. The same holds for diagonal after division by 2. The unique first entry of valuation b0 has e0=2s0 if s0<=L0, else e0=L0+1+s0. In particular e0<=2s0.

In either case, after removing the common shift M(n-2), the k=1 pair polynomial has coefficient valuation >=b0 everywhere, exactly b0 at e0 and >b0 before e0. Moreover 2<=e0<=M-h+1<M. At n=2 the combined pair series over k has the same property: every later k with a valuation-b0 entry has degree >=e0+2(k-1), and errors shifted by M have no effect on the minimum. At n>=3 all k>=2 have additional shift >=M. Thus the pair block has minimum valuation at most
  B=b0+f(n-2)+f e0/M.
If e0<d=M/g, all degrees <=e0 have distinct fractional valuations (f/g and d coprime), and the minimum is uniquely realized by one degree e in [2,e0]. Higher degrees have strictly greater valuation than B.

Higher subsets cannot reach this minimum. Relative to the pair shift, j>=3 has extra base degree M(j-2)(n-1). For b0>=1 and odd p, except p=3,j=3,n=2, the inequality
  f(j-2)(n-1)-floor(log_p j)>=f
follows from floor(log_p j)<=j-3 for j>=4 and p>=3, or n>=3. For b0=0 use integrality. The positive remaining degree and e0<M then give >B. In the exceptional triple case, mixed-type triples have valuation >=b0; only all-three-same-type coefficients can have b0-1. Writing c_L=1_(L=L0)+3^b0 d'_L, one has binom(c_L,3)/3^(b0-1)=d'_L mod 3. The k=1 leading triple polynomial after scalar/shift removal is therefore sum_L d'_L F_(L,1)^3=sum_s d_s x^(3s) mod 3, by Frobenius. Its first degree 3s0>e0; its base p-valuation b0-1+f is >=b0. All remaining coefficients at valuation >=b0 have extra base f, and k>=2 or omitted x^M terms have base >=2f and coefficient valuation >=b0-1. They too have >B. This handles p=3 without falsely assuming f=1 or ordering valuation solely by coefficient divisibility.

For p=2, b0>=1 (including b0=alpha), the same count matrix gives off-diagonals of valuation >=b0, diagonals >=b0-1, with equality at the first s0 for which (N_s-epsilon_s)/2^b0 is odd. Such s0 exists by maximality or d_1=(h-1)/2^alpha odd. Set e0=2s0, coefficient bound beta=b0-1. The same pair proof applies with B=beta+f(n-2)+f e0/M. Higher j>=3 are separated by
  1+f(j-2)(n-1)-floor(log_2 j)>=f,
since floor(log_2 j)<=j-2. If alpha=1 and b0=0, use e0=2 and beta=0 (binom(h,2) odd). At n>=3 and b0=0 one may also use any first odd coefficient e0 of the k=1 pair polynomial, beta=0; all later k and higher subsets have at least one extra M shift. Its degree automatically satisfies e0<=M-h+1. If the odd types have both parities, this polynomial is nonzero mod 2: after multiplying by (1+x)^2/x^2 its odd part is the product of the even-length and odd-length support polynomials, whose smallest mixed sum occurs uniquely.

For odd p, b0=alpha, every high subset has valuation >alpha (j=2 has no binomial loss, j>=3 has shift covering floor(log_p j)); no pair minimum is needed.

## 3. Separation from *all* low linear terms and the constant

A linear term relevant to a minimum <=alpha must satisfy f A_L/M<=alpha. Set t=fL. Since M>=h+L,
  f A_L/M >= t[1-(L+1)/(2(h+L))]
           >= t[1-(t+1)/(2(h+t))].
The last expression strictly increases in t; at t=alpha+1 it exceeds alpha by (2h-alpha(alpha+1))/(2(h+alpha+1))>0, since h-1>=2^alpha>T_alpha. Thus fL<=alpha and 0<f T_L<=T_alpha<h-1. The elementary triangular inequality follows from fL<=alpha and L<=alpha.

Consequently, if d>floor(T_alpha/f), all such linear terms have distinct nonzero fractional parts: their degrees A_L mod d are d-T_L (M is a multiple of d), and lengths give distinct T_L. The constant 1-h has valuation alpha, an integer. In the pair cases above, assume the stronger explicit test
  d > e0+floor(T_alpha/f).                                     (2)
Then the unique minimum of the high block has fractional residue of degree e in [2,e0], disjoint from every relevant linear residue d-T_L. If the high minimum is above alpha it is irrelevant; otherwise it cannot tie any relevant linear term or the constant. Thus among the high block, all linear terms, and the constant the least valuation is unique and C!=0. In the odd-p b0=alpha case the weaker test d>floor(T_alpha/f) suffices. This argument allows nonspecial linear terms to precede the high block at higher ranks and does not presume they are negligible.

For g=1, (2) follows from e0<=M-h+1 and T_alpha<h-1. This proves Theorem 1 and the rank>=3 mixed parity criterion in Theorem 3. When g>1, the stated tests are sufficient, not necessary; no cancellation theorem for the other cases is asserted.

## 4. Characteristic two at rank two: odd-degree pair certificate

Suppose h=1 mod 4, |S|>=3, S={L:c_L odd}. In (1), at n=2 all j>=3 terms start in degree >=M, every R_L starts in degree >=M-1, and all pair errors have degree >=M. Modulo 2 and degrees <M-1 the only nonconstant contribution is therefore
  P(x)=sum_(k>=1) e_2(F_(L_i,k): actual arms).
Same-length diagonal contributions are squares and have only even degrees. Hence its odd part depends only on the distinct odd types S. Let a<b be the two least such types. We prove precise first-odd-degree formulas, including the sole tie for three types.

Over F_2, let D_k=prod_(j=1..k)(1+x^j), and P_k(Y)=prod_(j=0..k-1)(1+x^j Y). The elementary complete-homogeneous identity
  F_(L,k)=x^k P_k(x^L)/D_k
follows by the standard geometric-alphabet recurrence (or q-binomial product). Write P_k(Y)=sum_(i=0..k) A_(k,i) Y^i, whose coefficient A_(k,i) has initial monomial x^(i(i-1)/2) with coefficient 1. Since |S| is odd, in the pair polynomial over distinct types the contributions linear in a nonconstant term cancel. Constant terms are even in degree. Thus its odd part is that of
  sum_(i>=1) S_i(x) E_2(Y_l^i)
     +sum_(1<=i<j) T_ij(x) M_ij,
  Y_l=x^l (l in S),  M_ij=sum_(l!=l') Y_l^i Y_l'^j,
  S_i=sum_(k>=i) x^(2k) A_(k,i)^2/D_k^2,
  T_ij=sum_(k>=j) x^(2k) A_(k,i) A_(k,j)/D_k^2.                (3)
All S_i and denominators are even series. S_1=x^2 times an even unit; dividing (3) by S_1 therefore reduces odd degrees by exactly two. Each T_ij/S_1 has least degree 2j+i(i-1)/2+j(j-1)/2-2 with coefficient 1. The smallest monomial of M_ij, for i<j, is uniquely x^(ja+ib). Also
  T_12/S_1 = x^3+x^4+x^6+x^7+O(x^8).                         (4)
For completeness this needs no infinite-product theorem: S_1/x^2=1+O(x^6), by summing k=1,2,3 through degree four after division. T_12 through degree nine has k=2 contribution x^5+x^6+x^7+x^8, k=3 contribution x^7, k=4 contribution x^9; k>=5 starts at degree eleven. This gives (4).

If a,b have opposite parity, the unique least odd contribution in (3)/S_1 is x^(a+b) from E_2(Y), all cross-power terms start later. Thus e=a+b+2 is the first odd degree of P. Otherwise let epsilon=a mod 2=b mod 2 and c be the least opposite-parity odd type, if any. E_2(Y) has first odd degree a+c (none if c absent), while the first candidate from (4) and M_12 has degree 2a+b+3+epsilon after dividing by S_1. This latter coefficient is unique when c is absent or c>=a+b+3+epsilon: other same-parity lengths differ by >=2, and contributions from c have gap >=a+3. If c is earlier, the E_2(Y) coefficient is strictly earlier than any cross-power odd coefficient. Higher mixed powers (i,j)!=(1,2) start at degree >=3a+b+7; diagonal powers i>=2 are even for even i, and for odd i>=3 their first odd degree is strictly greater than a+c. Thus, unless c=a+b+3+epsilon, the first odd degree e is
  e=2a+b+5+epsilon (no c),
  e=min(a+c+2,2a+b+5+epsilon) (c exists).                     (5)
For no c, the third distinct same-parity length is >=a+4. Since M-1>=sum_(l in S)l+(h-|S|) and h>=5, (5) gives e<M-1 except potentially |S|=3,h=5,S={a,a+2,a+4} with a odd and both extra arms of length 1. If c exists and no tie, e<=a+c+2<M-1.

In the tie with exactly three odd types S={a,b,c}, put c=a+b+3+epsilon. The two odd monomials of E_2(Y) are x^(a+c) and x^(b+c). The leading appropriate-parity coefficients of T_12/S_1 times x^(2a+b)+x^(a+2b) cancel these two monomials exactly. The next appropriate coefficient of (4) is at degree 6 if epsilon=1 (leading was 4), or at 7 if epsilon=0 (leading was 3). The reversed monomial has gap b-a>=2; when epsilon=0 a gap of 2 uses the absent x^5 coefficient, and a gap of 4 only cancels the other E_2 monomial. When epsilon=1 a gap of 2 only cancels the other E_2 monomial. Terms involving c in M_12 start contributing to odd degree strictly later: if epsilon=1 then 2a+c+3=3a+b+7>2a+b+6, and if epsilon=0 then 2a+c+4=3a+b+7>2a+b+7. All higher mixed powers start at >=3a+b+7, and all other odd diagonal contributions are later. Therefore the exact first odd degree of P is 2a+b+8 if epsilon=1, and 2a+b+9 if epsilon=0. The first is strictly below M-1 because b>=3 and h>=5. The second is <=M-1, with equality only a=2,b=4,c=9,h=5 and both extra arms length 1.

Both mass-boundary exceptions are handled by the degree-four coefficient of the *whole* pair polynomial. In these configurations (h=5 and exactly two extra copies at length 1), after dividing by S_1 the degree-two coefficient is binom(c_1,2)=1 mod 2; no distinct positive lengths have sum two. The constant coefficient vanishes because binom(h,2) is even; all linear-in-Y terms cancel because h is odd, and higher powers cannot reach degree two. Thus P has coefficient 1 at x^4, with 4<M-1.

Finally any exhibited odd coefficient at exponent e<M-1 (or exceptional degree 4) and e<d proves noncancellation: in (1) its coefficient is a 2-unit. In the p-adic field x^d=2^(f/g), degrees with the same residue and larger exponent add multiples of 2, and there is no smaller nonnegative exponent in this residue. The d residues form a basis, since v_2(x)=f/M has denominator d and x satisfies the degree-d equation. Thus that residue-class coefficient cannot be zero. In particular g=1 always meets the test. This proves Theorem 2 without assuming f=1 or any special even multiplicities.

## 5. Reproduction and limits

[Lean arithmetic core](../sims/ForestSpiderCoprimeAgent4.lean), Lean 4.36.0-rc2 b35cb10, ten named declarations kernel PASS, only standard foundational axioms. The shifted-block comparisons, triangular product, residue separation, mass bounds and equality boundary are formalized; not the p-adic field, complete homogeneous identities or original zeta statement.

[Exact diagnostic](../sims/forest_spider_coprime_agent4.py), deterministic seed 40810926, PASS 68 coprime extension-degree/rank evaluations with f>=2, 1094 parity-support first odd coefficient checks, 18 boundary evaluations (10 distinct). Integer coefficient truncation and exact residue grouping x^d=p^(f/g), and bit-polynomial arithmetic over F_2; no floats and no finite-test premise. The first broader diagnostic run exceeded the local timeout; only the smaller completed test counts are claimed.

The all-q literal original remains open. In particular the mixed parity tie c=a+b+3+epsilon with >=5 odd length types can genuinely cancel several early odd coefficients; replacing it by a universal first-odd-degree claim would be false. Further work should exploit more than the first mixed power, or the exact residue-class expansion, rather than repeat the solved prime-field odd-p cases.
