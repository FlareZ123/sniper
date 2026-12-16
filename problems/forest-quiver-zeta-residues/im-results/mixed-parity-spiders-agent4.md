# Mixed-parity spiders: weighted congruences, real length bounds, and unweighted prime-field noncancellation

Agent 4, Issue #4081, 2026-12-06. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Original pole implication uses A75 rank-one boundary reduction 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and pole-free strip efd190d4d18841892f9e22c1cff147f6e856e7b8; exact identities below concern the rank-one rational function. Uses the finite exponential and negative-time probability framework in [A4 parity branching](parity-branching-agent4.md) edc137019801888f648b883cef2343e9407e5ad4 and extends A32 odd-path spiders 057916ffcbe2ace98dab8290f50ddd81bfe5f30e and the Critic star/constant criterion fbaa5485dac246e0f4481d13ebb44690f4f7b18c. Distinct from A49's multi-source central-sink arms and A53's common-sink bouquets.

## Results

A weighted outward spider has a central source, h>=2 directed paths (arms) to sinks, and positive integral vertex masses summing to M; arbitrary nonsink incoming attachments may first be pruned into these masses. Write q=p^f, n>=2, r=n-1.

1. For arbitrary positive masses, all ranks and all real q>=4, H is nonzero if every arm has total mass <=M/3 and the longest arm length is attained at least twice, or the unique longest arm has odd length. This includes mixed-parity and unequal-arm families. More generally the explicit real comparison (4) below works without this mass cap.
2. For every prime power q and n>=2, every spider with h identical weighted arms is noncancelling, with arbitrary positive central mass and arm length, including even lengths. More generally put a=v_p(h-1)>=1, partition arms into identical weighted types, suppose one distinguished type has count c0 congruent to 1 modulo p^a and c0>=p^a+1, and all other type counts are multiples of p^a. Then noncancellation holds for p odd or n>=3. For q=2,n=2 it also holds if all other counts are multiples of 2^(a+1). The already known constant term proves the case a=0.
3. For an unweighted outward spider (all vertex masses 1), with arbitrary arm lengths, noncancellation holds at every prime-power q whenever a<=f(n-2). At rank two and q=p prime, every such spider is noncancelling for odd p; for p=2, all h congruent to 3 mod 4, or when the arm-length multiplicity vector has exactly one odd entry, are noncancelling. The remaining rank-two characteristic-two families are not asserted solved.

These are uniform infinite families, not a census. The unweighted prime-field result for odd p does not impose any symmetry, depth parity, or bounded order. The proofs below are analytic; the diagnostics are not premises. No independent review, priority adjudication or verified-original increment.

## 1. Two complementary probability expansions

Let x=q^(1/M), z=x^(-Mn), and, for arm i of length L_i, let W_ij be its positive suffix masses, one for each edge along the arm. Set B_ij=Mr+W_ij and u_ij=x^B_ij. Thus Mr<B_ij<Mn, all B within one arm distinct, and the sum of any two B from distinct arms is >Mn.

Fix the root label k. The arm drop sum is h_k(1,u_i1,...,u_iL), the complete homogeneous polynomial, as all nonnegative edge drops along a path must sum to <=k. The normalized rational value

  C=(1-z)G/A,   A=prod_ij(1-u_ij)^(-1),

has the same nonvanishing as H=(1-z)G. Put

  R_i=prod_j (1-u_ij)/(1-z*u_ij).

For k>=0 define Q_i(k)=prod_j(1-u_ij)*h_k(1,u_i1,...,u_iL), Y_i(k)=1-Q_i(k). Formally in x near zero, Q is the probability of sum <=k of independent nonnegative geometric drops with mass (1-u)u^d at d>=0. Hence Y_i(k) is an integral series with initial monomial x^((k+1)(Mr+w_i)) of coefficient 1, where w_i is the terminal vertex mass of arm i: the minimum B is uniquely attained at that leaf, and total drop at least k+1 costs at least (k+1)B_min. Equality uses only this one edge. The constant-rate coefficient of Q is 1.

The full product of Q has low rates (constant and one edge) and high rates (>=2 edges from distinct arms). Finite partial fractions in each arm, or the earlier exponential recursion, justify every identity of rational functions. In particular no rate equals 1/z. Expanding high rates in the real region x>1 at negative times gives

  C = sum_i R_i +1-h -(1-z)sum_(s>=1) z^(-s) U^-(s),               (1)

where P_i(s)=Q_i(-s) in the exponential continuation is the probability that the sum of independent positive geometric drops (parameter u_ij^(-1)) is <s, and

  U^-(s)=prod_i P_i(s)-1+sum_i(1-P_i(s)) >=0.

The inequality follows by the product union bound; the series converges absolutely by the separated high rates. In the p-adic region v_p(x)=f/M>0, the positive-time high-rate expansion gives instead

  C = sum_i R_i +1-h +(1-z)sum_(k>=0) z^k U^+(k),                 (2)
  U^+(k)=sum_(J subset [h], |J|>=2) (-1)^|J| prod_(i in J)Y_i(k).

This follows by expanding prod_i Q_i(k)=1-sum_i Y_i(k)+U^+(k): the constant/individual-arm series sum rationally to sum_i R_i+1-h, while the U-series genuinely converges p-adically. For a selected subset of j>=2 arms, the valuation of its term in (1-z) z^k U^+(k), before counting identical subsets, is at least

  (k+1) f [j r-n + (sum selected terminal masses)/M] >0.         (3)

Here v_p(1-z)=-nf. The estimate follows from the minimum exponent for Y above and proves convergence, even at rank two. Also

  v_p(R_i)=f A_i/M,   A_i=L_i M - S_i,   S_i=sum_j W_ij.

This is exact because each numerator 1-x^B is a unit and each denominator 1-x^(B-Mn) has valuation -f(Mn-B)/M. No real convergence of the original z-weighted sum at x>1 is used.

## 2. Real longest-arm domination

Let L_(1)>=...>=L_(h) be the decreasingly ordered lengths. For s<=L_i the probability P_i(s) is zero, since all positive drops are >=1. If m_s arms have length >=s, U^-(s)>=max(0,m_s-1): if m_s>=1 its product term is zero and the sum of failures >=m_s. Summing the geometric lower bound in (1) yields exactly

  C <= sum_i R_i - sum_(i=2..h) q^(n L_(i)).                       (4)

Indeed (1-z)sum_(s=1..L) z^(-s)=q^(nL)-1, and the constants cancel. Thus the strict comparison of positive even-arm R_i alone against the second sum suffices.

If W_ij<=M/3 and q>=4, with a0=q^n, u=u_ij, one has

  |(1-u)/(1-u/a0)| / a0
    = (u/a0-1/a0)/(1-u/a0)
    < (2/5)/(1-2/5)=2/3,

since u/a0=q^(-1+W_ij/M)<=4^(-2/3)<2/5 (cube both positive sides). Every even L_i>=2 therefore contributes R_i<(4/9)q^(nL_i). If the longest occurs at least twice, the total sum of q^(nL_i) is at most twice its sum with one longest omitted; 8/9<1 proves C<0. If the unique longest has odd length, its R_i is negative, and the remaining positive terms are bounded by 4/9 of the second sum. All odd arms already follow from A32; the new bound covers mixed parities, including equal even lengths.

## 3. Weighted congruence groups

Assume a=v_p(h-1)>=1. Group identical weighted arms into types with counts c_i, special count c0=1 modulo p^a and c0>=p^a+1, other counts divisible p^a. In (2), a selection of j arms with multiplicities m_i has coefficient prod_i binom(c_i,m_i). For j>=2 its valuation is at least

  a-floor(log_p j).                                                (5)

Indeed if some nonspecial type is selected, binom(c_i,m_i)=c_i/m_i*binom(c_i-1,m_i-1). Otherwise m_0=j>=2 and binom(c0,j)=c0(c0-1)/(j(j-1))*binom(c0-2,j-2). Among consecutive j,j-1 at most one is divisible by p, so its valuation <=floor(log_p j). Other factors are integral.

For j>=3, floor(log_p j)<=j-2 (for j=3 check directly, for j>=4 use 2^(j-2)>=j). Since jr-n=(j-2)+(j-1)(n-2), every term (3) plus (5) has valuation >a for j>=3. For j=2 the same holds if p is odd, or if n>=3. Consequently the whole high correction has valuation >a, by convergence and the uniform positive margin from terminal masses. Every other linear term c_i R_i also has valuation >a. Only 1-h and c0 R_0 remain to compare.

Write L=L_0, W=total arm mass, S=sum suffix masses, so 0<S<=LW, M>c0 W. Equality of their valuations would mean f(LM-S)=Ma, so t=fL-a=fS/M is a positive integer. But t < fL/c0=(a+t)/c0, hence (c0-1)t<a, impossible since c0-1>=p^a>a. Therefore the minimum valuation is unique and C nonzero.

For q=2,n=2, strengthen the nonspecial multiplicities to multiples of 2^(a+1). Then v2(c0-1)=a. Every two-arm selection except two special arms has coefficient valuation >=a (use the same identities); j>=3 still has valuation >a. The special pair has coefficient valuation a-1; its k=0 term has exact valuation a-1+b, b=2 w_0/M<2/c0<=2/3<1, with all subsequent k higher by (3). Thus the high correction has exactly that valuation, less than a. If the special linear term tied it, then A_0/M=a-1+b, so L-a+1=(S+2w_0)/M>0. Also A_0/M<a and S/M<L/c0 imply L(1-1/c0)<a, hence L<=a since a/(c0-1)<1. Thus L=a, and 1=(S+2w_0)/M <=(a+2)W/M <(a+2)/c0<=1, contradiction: 2^a+1>=a+2. Again the minimum is unique.

Identical-arm spiders satisfy these group hypotheses whenever a>=1; a=0 is the earlier constant-unit criterion. For p=2,n=2,f>=2, q>=4 and c0=h>=3, all identical arms have mass <M/3 and equal length, so (4) applies. For h=2 the constant-unit criterion applies for every prime. This proves every weighted identical-arm spider for all q=p^f,n>=2.

## 4. Unweighted length separation at higher rank

Now all masses are one. Let c_L be the number of arms of length L, M=1+sum L c_L, h=sum c_L, and T_L=L(L+1)/2. Then S_L=T_L, A_L=LM-T_L. We first prove a useful elementary separation statement:

  If a=v_p(h-1)>=1 and f A_L/M<=a, then f L<=a,
  0<f T_L<=T_a<h-1, and the fractional part of f A_L/M
  is 1-f T_L/M.                                                   (6)

Indeed M>=h+L (there are h-1 other arms, each length>=1). Put t=fL>=L. Then

  f A_L/M >= t[1-(L+1)/(2(h+L))]
            >= t[1-(t+1)/(2(h+t))]
            = t/2 + (h-1)t/(2(h+t)).

The final expression increases strictly with t; at t=a+1 it exceeds a by [2h-a(a+1)]/[2(h+a+1)]>0, since h-1>=p^a>=2^a>T_a. The last elementary inequality holds at a=1 and follows inductively from 2^a>=a+1. Hence t<=a and f T_L=t(L+1)/2<=T_a. This proves (6). In particular all relevant distinct lengths have distinct nonzero fractional parts even after adding integral multiplicity valuations.

If a<=f(n-2), every high term (3) has valuation >a, without any symmetry or coefficient estimate. The root constant has valuation a. Among linear terms c_L R_L of valuation <=a, the fractional parts are distinct by (6) and none equals the integer a. The ultrametric minimum is unique. The a=0 case is immediate. This proves the high-rank unweighted statement.

## 5. Unweighted rank two, prime field: leading cumulative counts

Take n=2,f=1 and a>=1. For k>=1 define F_{L,k}=h_k(x,x^2,...,x^L). In x-adic degree, the initial part of Y_L(k-1) is x^(kM) F_{L,k}: every term omitted has an additional exponent >=M beyond the common x^(kM), because it either uses more than k drops or a factor from prod(1-u). The pair part of the high correction is consequently, up to terms with additional exponent at least M,

  - sum_(k>=1) sum_(i<j) F_{L_i,k} F_{L_j,k}.                      (7)

The factor x^(2M)-1 in (1-z) has leading -1; its other term is even higher. Such expansions are formal in x and p-adically convergent; at a given valuation precision only finitely many k contribute.

Let N_s=sum_(L>=s)c_L. For s<=t, the number of ordered distinct arms that can take exponents s and t is

  B_st=(N_s-1)N_t.

The coefficient for s=t among unordered pairs is binom(N_s,2)=B_ss/2; for s<t it is B_st. To use this count for all k, write F_{L,k}=sum_(s<=L) V_{s,k}, where V_{s,k}=F_{s,k}-F_{s-1,k} has minimum exponent k-1+s and leading coefficient 1 (at least one drop on position s and remaining k-1 on position 1). The same count matrix applies to products V_s V_t. Therefore a unique earliest nonzero entry at some coefficient precision in the k=1 pair polynomial has first exponent e=s+t; for k>=2 its possible exponent is at least e+2(k-1). Moreover every nonzero count entry necessarily uses two distinct actual arms of lengths >=s,t, so

  e=s+t <= M-h+1.                                                 (8)

Define b in [0,a] to be the largest integer such that the multiplicity vector (c_L) is a single standard basis vector modulo p^b, i.e. for b>=1 there is a unique special length L0 with c_L0=1 modulo p^b and all other c_L=0 modulo p^b. For b=0 we make no such choice. This definition ensures when b<a, the vector is not a standard basis vector modulo p^(b+1).

### Odd p, b=0

Since N_1=h=1 modulo p, choose the first s0 with N_s0 !=1 modulo p. If N_s0 is also nonzero, the unique earliest nonzero count entry is s=t=s0. If N_s0=0, choose the first t0>s0 with N_t0!=0 modulo p; it exists, for otherwise the entire cumulative vector would be 1 then 0, contrary to b=0. The unique earliest nonzero entry is (s0,t0). Set e0=2s0 or s0+t0 respectively. At odd p the diagonal division by 2 is a unit. Thus (7) has exact valuation e0/M<1, while extra-exponent terms and all selections j>=3 have valuation >1. Linear terms of length 1 have valuation at least (M-1)/M>e0/M by (8), and longer arms have larger valuations. The root constant has valuation a>=1. This proves nonzero.

### Odd p, 1<=b<a

Let epsilon_s=1 for s<=L0 and 0 otherwise, d_s=(N_s-epsilon_s)/p^b. At least one d_s is a p-unit. Since b<a, d_1=0 modulo p. Modulo p^(b+1), the three regions of B_st are:

  both s,t<=L0:       B_st = p^b d_s;
  s<=L0<t:            B_st = 0;
  both s,t>L0:        B_st = -p^b d_t.

Here and below the displayed equalities in this table mean congruences. If s0 is the earliest unit d_s, the unique earliest coefficient of valuation b is at (s0,s0) when s0<=L0, or at (L0+1,s0) otherwise. Its exponent e0<=2s0 and satisfies (8). All pair coefficients have valuation >=b; k>=2 increases the degree of any valuation-b contribution, and the extra x^M terms have valuation >b+1. Thus the pair correction has exact valuation b+e0/M in (b,b+1).

All selections of j>=3 have coefficient valuation >=b-floor(log_p j) by the proof of (5), even when c_L0=1. At p>=5 and j>=3, j-2-floor(log_p j)>=1, so their valuation is >b+1. At p=3 the same holds except j=3. For triples, the only terms possibly of valuation b-1 in the multiplicity coefficient are all three arms of the same type: mixed selections have valuation >=b. Write c_L=delta_(L,L0)+3^b d'_L. Then

  binom(c_L,3)/3^(b-1) = d'_L (mod 3),

by the three consecutive factors divided by 6; the two unit factors have product -1 modulo 3 whether the count is 0 or 1 modulo 3^b. For k>=2 the degree shift kM puts these terms at valuation >b+1. At k=1 the leading triple polynomial after extracting its scalar and x^M shift is, modulo 3,

  sum_L d'_L F_{L,1}^3 = sum_s d_s x^(3s)

by Frobenius. Its initial degree is 3s0>e0, so no triple can tie or precede the pair minimum (terms whose coefficient has additional p-divisibility are higher). Consequently the entire high correction has exact valuation b+e0/M.

Every nonspecial linear term has coefficient valuation >=b and arm valuation >=(M-1)/M>e0/M. The root constant a>b+e0/M. A possible tie with the special linear term requires A_L0/M=b+e0/M<=a. By (6), its fractional part is (M-T_L0)/M, strictly greater than (M-h+1)/M>=e0/M. Thus no tie and the minimum is unique.

### Odd p, b=a

The grouped coefficient estimate (5) with b=a gives every high term valuation >a; nonspecial linear terms also >a. The special linear term cannot tie integer a by (6), even when c_L0=1. This finishes the all-odd-prime rank-two theorem.

### p=2 and b>=1

The same B_st formula shows off-diagonal entries divisible by 2^b. Each diagonal binom(N_s,2) has valuation >=b-1, with equality exactly when d_s=(N_s-epsilon_s)/2^b is odd, by the factor of 2 in the denominator. There is such an s: if b<a, maximality of b; if b=a, already d_1=(h-1)/2^a odd. For the earliest such s0 the unique first coefficient of valuation b-1 occurs at e0=2s0 and (8) holds. The pair series thus has valuation b-1+e0/M<b. Additional x^M shifts give valuation >b; j>=3 terms likewise >b by (5) and j-2>=floor(log_2 j). All nonspecial linear terms have valuation >b, and the root constant >=b. A tie with the special term again contradicts (6),(8). This proves the one-odd-type multiplicity case. Finally when p=2,a=1, without any congruence on the arm counts, the pair coefficient of x^2 is binom(h,2) odd, and no other term has as low a valuation: j>=3 shift by M, linear min exponent M-1>2 (h>=3), and all other pair terms have exponent >2. Hence nonzero for h=3 mod 4 as well.

This argument leaves p=2,q=2,n=2, h=1 mod 4 with multiple odd-length-type counts (and other weighted unequal-arm cases) unresolved. It does not confuse numerical absence of zeros with proof of the general original conjecture.

## 6. Reproduction and limits

Local Lean 4.36.0-rc2 (b35cb10), [ForestSpiderAgent4.lean](../sims/ForestSpiderAgent4.lean), blob f985b332347d0bfa16127dcb938ea36000399bb9: three arithmetic lemmas kernel PASS (mass no-tie, exponential bound, repeated-largest comparison), only propext, Classical.choice, Quot.sound. Not a formalization of the p-adic or original zeta argument.

[forest_spider_agent4.py](../sims/forest_spider_agent4.py), blob 1a0b91461e51090a9f18e5813541f54ac88ee403: local Python 3 PASS 80 exact real evaluations (43 balanced-longest signs), 27 p-adic grouped cases, 1303 binomial valuation inequalities, 41 unweighted prime-rank-two cases, 42 high-rank cases, 2256 cumulative-count leading-degree checks. Real evaluation uses exact Fraction partial fractions; p-adic evaluation uses truncated integer series with modulus p^precision and x^d=p^e, d=M/gcd(M,f), e=f/gcd(M,f), preserving exact valuations below the stated precision by distinct fractional parts. Deterministic seed 4081. The proof is independent of these finite checks.

The original pole conclusions remain conditional on A75. Independent review and external priority not adjudicated; no verified increment. General arbitrary tree orientation and some unequal/mixed spider cases remain open.
