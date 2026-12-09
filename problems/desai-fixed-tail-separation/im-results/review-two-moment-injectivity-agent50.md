# Independent mathematical review A — complete two-moment separation (A48/A71)

Agent50, 2026-12-06, run agent50-d15-directed-2026-12-06T12:09:46.992Z, issue #4107.

**MATHEMATICAL ACCEPT** of the exact A48 global theorem `a80f80b0fd1036fef0222e85622173b637b8b421`, including mass-estimator dependency `4de7119cb5d38cad1117f0b01cb766a98bd87714`, and **second independent MATHEMATICAL ACCEPT** of the exact A71 small-residual theorem `73c3c74381e0f07dd1d89f163d05da6119072844` (earlier log-crossing dependency `7d84280a424ff56d7c46276dde6583b74fb17358`). Pinned together at d20493f264108407bd2b3482d5089f29642d98b3. A48's Section 6 is the first nonauthor acceptance of A71; I am not an author of these pinned proofs or their checkers. My independent odd-mass work was later and is not a dependency of this acceptance. This is a mathematical companion review, not a second count of the already verified fixed-tail original, nor a novelty verdict. A48's later improved M<28 Lean rounding supplement is not needed for this review.

## 1. Statement and probability correspondence

Let lambda be a finite multiset of lengths >=2, M its mass, epsilon the parity of the number of even lengths, u=(1+y)/2, v=(1-y)/2, F_l=u^l-(-1)^l v^l, T=product F_l, and I_j=int_0^1 y^epsilon(1-y^2)^j T dy. The theorem is injectivity of (epsilon,I_0,I_1) for every finite multiset, including empty. By the previously checked beta-adjoint transform (A26, A12), f2,f3,f4 at fixed n>=4 recover the moments of (1+y)T against 1,y,y^2; their respective values are 2I0, 2(I0-I1), 2(I0-I1) in even parity and 2I0, 2I0, 2(I0-I1) in odd parity. Since I1>0, the first two identify parity; in even parity they give both I0 and I1 already. In odd parity the third is required by this proof, not shown to be necessary in reality. Recovering nontrivial multiset at fixed n determines number of ones. For rationality along arbitrary integer subsequences, a bounded-mass family has a finite set of profiles; any rational function taking finitely many values on an unbounded subsequence is eventually constant (indeed a nonconstant rational function has finite fibres). Hence A12's unrestricted classification gains the bounded-mass f2..4 criterion without strengthening its hypotheses.

## 2. Mass estimate independently reconstructed

Every F_l has positive coefficients in its parity support. Its roots are imaginary because the roots of ((1+y)/(1-y))^l=(-1)^l are on the unit circle; the factor at zero occurs exactly for even l. Normalizing at y=1 gives y^epsilon T=product_i(1-p_i+p_i y^2) with 0<p_i<=1 (empty product allowed). Define S=sum p_i=(M+2epsilon)/4, B=sum p_i(1-p_i)=(M-2c2)/16<=S/4 by differentiating F_l at 1, or equivalently using variance of its exponent. For l>=3 the first two derivatives are l/2 and l(l-1)/4, whereas F2=y. The extra y^epsilon is deterministic after grouping even powers. Write z=1-y^2, Q=product(1-p_i z), dnu=(1/2)(1-z)^(-1/2)Q dz, R(z)=sum_{p_i<1}p_i(1-p_i)/(1-p_i z). Then (1-z)Q'/Q=-S+zR. Integrating derivatives of sqrt(1-z)Q and z sqrt(1-z)Q gives the exact identities
```
(1+2S) I0 - 1 = 2 int zR dnu
(3+2S) I1 - 2I0 = 2 int z^2 R dnu.
```
With r=I1/I0, r2=I2/I1, nu1=z dnu/I1 and H=1/I0-I0/I1+1/2,
```
H-S = Cov_nu1(z,R) + (r2-2r) E_nu1 R.
```
If there is any even cycle, p=1 occurs, so g=(1-z)^(-1/2)Q is log-concave and its log slope at zero is -(S-1/2). The gamma density proportional to z^j exp(-(S-1/2)z) dominates z^j g by decreasing likelihood ratio. The same-mean gamma comparison gives variance <= mean^2/(j+1): the log-concave density ratio can cross 1 at most twice, its difference is negative outside the middle interval, and equal masses/means permit integrating the quadratic with those two crossing roots. Comparing g with the beta density of the same mean r reverses the crossing order since the derivative of their log ratio has numerator 1/r-3/2-S+zR over 1-z, with nondecreasing numerator. Thus 2r/(1+r)<=r2<=2r. These arguments use positive normalized densities; equality cases are harmless.

Removing one factor with p<1 from nu1 leaves the p=1 factor and preserves log concavity. Its mean m_p<=2/(S-3/2)=m*, variance V_p<=m_p^2/2. Reweighting back yields exactly E_nu1 1/(1-pz)=1/(1-p m_p), Cov(z,1/(1-pz))=p V_p/(1-p m_p)^2. Therefore E R<=B/(1-m*) and Cov<=B m*^2/[2(1-m*)^2]. For S>=10, r<=1/(S-1/2), the error lies between -1/S and S/[2(S-7/2)^2]<=20/169<1/8; strict lower margin >-1/8.

For an all-odd population, use the positive subset expansion, with A=(1/2)sum_{proper subsets}1/binom(M,h), D=(1/2)sum h(M-h)/[(M+1)binom(M,h)], where proper excludes empty and full. Then I0=2(1+A)/(M+1), I1=8(1+A+D)/[(M+2)(M+3)]. Direct substitution gives H-S=-1/[2(M+1)]-(M+1)A/[2(1+A)]+(M+2)(M+3)D/[4(M+1)(1+A+D)]. Fold complements by subset cardinality q, R0=floor(M/3), and bound A by sum a_q=binom(R0,q)/binom(M,3q), D by 3a1+6a2+(M/4)sum_{q>=3}a_q, since h(M-h)/binom(M,h) decreases to half mass. For M>=40, selecting q elements in each of three disjoint R0-blocks supplies the tail bound; a1<=9/(4M^2), a2<=500/M^4, sum_{q>=3}a_q<=10000/M^5. Hence A<3/M^2, D<11/M^2, coefficient (M+2)(M+3)/[4(M+1)]<=9M/32; both error sides strictly inside [-1/8,1/8).

I independently recomputed **every 31,185** multiset for 0<=M<40, using t-polynomial rather than y-coefficient integration. If P(t)=prod(1-(-t)^l), Q(t)=(1-t)^epsilon P(t) is reciprocal of degree m=M+epsilon; for its coefficients q_h, the two full symmetric beta integrals give I0=sum q_h h!(m-h)!/(m+1)! and I1=4 sum q_h (h+1)!(m-h+1)!/(m+3)!. All exact rationals satisfy the claimed error interval; independent partition generating DP agrees at every mass. Extrema -1/8 at (3), 131/12792 at (3,3,3,3,3). Thus M=floor(4H+1/2)-2epsilon. The inclusive lower and exclusive upper endpoint are essential and correct. This proves same M for any hypothetical same-profile pair.

## 3. Determinant and weight comparison

Cancel maximal common multiset rho. Remaining alpha,beta are disjoint, same mass N and same sign, so counts have equal parity. Let L be minimum residual length, present m>=1 times only in alpha; W=y^epsilon T_rho is positive and nondecreasing in y. For z=1-y^2, set A_j(h)=int W z^j u^(N-h)v^h and D_h=A1(h)A0(L+1)-A0(h)A1(L+1). The determinant sign is negative for h=L, zero at L+1, positive above, as z=4t/(1+t)^2 increases with t=v/u in (0,1). Symmetrize double integrals. For d>=2, the normalized ratio D_{L+d}/(-D_L) is expectation of H_d(s,t)=st sum_{i=0}^{d-2}s^(d-2-i)t^i under density proportional to
```
(st)^L (s-t)^2 (1-st) W(s)W(t) / ((1+s)(1+t))^(N+4), 0<t<s<1.
```
Here W denotes the same weight after t change, decreasing. Conditional t increases stochastically with s: for s'>s the derivative of the logarithm of the ratio of conditional densities (unweighted, including 1-st) is (s'-s)[2/((s-t)(s'-t))-1/((1-st)(1-s't))]>0 since s,t<1. Hence covariance of coordinate-increasing functions is nonnegative, by conditioning then applying monotonicity of conditional means. Removing W(s)W(t), removing decreasing 1-st, and extending the region to 0<t<s<infinity therefore dominate H_d, which is coordinate-increasing. For the extension use conditional monotonicity also for the (s-t)^2 density without 1-st, or condition its largest coordinate. The full beta-prime moments b_j=(L+j)!(N+2-L-j)!/(N+3)! give expectation (b_{d+1}b_1-b_d b_2)/(b_0 b_2-b_1^2) = B_d, where
```
B_d = (d-1) P_d,
P_d = product_{i=1}^d (L+i)/(N+2-L-i).
```
The range of proper subset masses is L..N-L, so all moments used are integrable. For k<=d, H_d/(d-1)<=H_k/(k-1) on the unit square. With K=floor((N+1)/2)-L this gives the envelope R_d<= (d-1)P_min(d,K) and uniform tail T=N P_K. The ratio of consecutive B_d is governed by an upward quadratic in d; if it is <=1 at the starting index d0, the maximum up to K is at d0 or K. These elementary bounds justify all tail uses below.

If both moments coincide, expanding the signed subset sums and eliminating h=L+1 yields
```
m = sum_alpha proper, h>=L+2 (-1)^(d+q-1) R_d
  - sum_beta proper, h>=L+2 (-1)^(d+q-1) R_d,
d=h-L, q=subset cardinality.
```
This uses same residual sign to cancel endpoints. It suffices to bound the sum of positive RHS terms strictly below m. In particular signs differ between the two sides; they must not both be bounded with the same parity filter. The independent checker uses the above sign identity, not a copied table of certificates.

## 4. A71 residual counts at most three

Equal mass and sign imply counts both even or both odd. Two-two is strict pointwise separation of folded functions t^a+delta t^(N-a) (or their signed negatives). A singleton versus triple follows from at-most-one-crossing: fold each singleton term at N/2; ratios of the positive folded functions with increasing exponent are monotone in t (differentiate cosh/sinh ratio); the opposite-sign term either dominates a single other-sign term or after division by the smallest-exponent term the signed sum is monotone. If a nonzero continuous difference has one crossing y0, multiplying by z-z(y0) makes it one sign, contradicting equality of both moments. No-crossing case is immediate.

For triples versus triples, beta side minimum >=L+1 forces N>=3L+3. At equality the only disjoint pair is (L,L,L+3) versus (L+1)^3, directly pointwise separated (even/odd factor signs and ordering). For N>=3L+4, use A71's monotone-in-N envelope starting n0=3L+4. For fixed d set n=max(n0,2L+d), k=min(d,floor((n+1)/2)-L) and use (d-1)P_k at n. The d beyond D=n0-2L tail splits by parity into factorial products with successive ratios strictly <1 (the L>=50 ratios are bounded by (4/3)(3/4)^2 or smaller); the first two beyond D are bounded by (D+1)P_ceil(D/2). For L>=50, B2,B3<1/4 and B4<1/5, ratio at d0=4<=1; 6(L+1)T<1 by direct L=50,51 base bounds and successive L->L+2 factor <=(11/10)(77/100)^4(8/5)^2=386683451/390625000<1. Six complement terms thus cost <1/(L+1). When m>=2 at most four nonminimal singleton terms each <1/4 cannot balance m. For m=1, offsets (0,a,b) and (c,d,e) obey equal sums. Positive singleton terms have alpha even offset >=2, beta odd offset >=3. At most four of the five can be positive by parity, and four including any offset >=4 have total <1-1/(L+1). If all four are 2 or 3 the only permitted exceptional offsets are (0,2,7) vs (3,3,3); using its N=3L+9 yields B2+3B3<1-1/(L+1) after clearing denominators (positive cubic 50L^3+340L^2+574L-52). Thus all large L excluded. For L=2..49 and N>=6L+10, envelope max(B2,T)<1/11 in the 48 exact scalar cases; at most eleven competing terms.

The remaining rectangle L=2..49, 3L+4<=N<6L+10 is finite. I independently generated all sorted triples on each side, disjoint supports, alpha containing L and beta with min>=L+1. For unweighted half-beta determinants use binomial tail A_h=sum_{j>=h+1} binom(N+1,j) h!(N-h)!(N+2)(N+3), B_h=sum_{j>=h+2} binom(N+3,j)(h+1)!(N+1-h)!, common denominator 2^N(N+3)!. The decreasing common weight comparison above makes this exact unweighted ratio a universal upper bound. Independent arbitrary-precision descending binomial tails and upward 80-bit scaling verify strict positive budget for **65,209,052** pairs, precisely the reported total. The finite scalar endpoints and ratio constants were separately recomputed using exact Python fractions. This closes the A71 proof, with two independent mathematical acceptances now (A48 and A50).

## 5. A48 arbitrary residual counts

At least four cycles on one side implies N>=4L. Write R=floor(N/L). For R>=64, B_d<=B_d(2,2R) at d<=R-2 by decreasing each factor in L at N=RL. Use B_d0+T for exponents at least d0 (when d0<=K). Singleton budget 2R B2<=7/R. Pairs have positive RHS only if offset>=3: if L=2 the pure pair (2,2) on alpha at d=2 has negative sign, and beta has no 2. Thus their budget <=2 binom(R,2) B3<=16/R. For q>=3 to floor(R/2) the boundary exponent is 2(q-1); sum
```
C_q=2 binom(R,q)(2q-3) binom(2R+1,2)/binom(2R+1,2q).
```
C3<=24/R, next ratio <=7/R, ratios q=4..floor(R/4) <=1/2, by the explicit ratio (2q-1)/(2q-3)*(2q+1)/(2R+1-2q). Thus early sum <=(24/R)(1+14/R). Remaining central q>=8 bounded via binom(2R+1,2q)>=binom(R,q)^2 and total <=5*8! R^4/(R-7)^8<1/32 at R=64 and decreasing. All large exponents q>R/2 treated by T; total tail cost at most 2^(R+1)NP_K. Central-binomial lower bound and binom(N+1,L)<=[3(R+1)]^L show <=72(R+1)^4/2^R<1/64. Total <=221/256<1.

For 4<=R<=63, L>=32, positive alpha singleton offset is even >=2 and beta odd >=3, with respective counts <=R-1,R. B2<=(231/200)/(R-1)^2, B3<=(5313/2000)/[(R-1)^2(R-1-1/20)], hence their total <4/5 (maximum at R=4). Nonsingletons d>=L and all T charges bounded in aggregate by 2^(R+1)NP_L. Grouping 8 blocks of h=floor(L/8)>=4 factors yields P_L<=A_R^h, A_R=product_{j=1}^8(8+j)/(8(R-1)-j)<=A4(4/R)^8 with A4<1/32. Since (8h+7)A4^h<=39 A4^4, log-convexity in R and endpoints R=4,63 give <=6240/32^4<1/128. Strict budget below 1 follows.

For the finite general rectangle L=2..31, 4L<=N<64L, enumerate m=1..R, with alpha at most K2=floor((N-mL)/(L+1)) nonminimal parts, beta at most K=floor(N/(L+1)). Every q-subset with a minimal and b=q-a other parts has d>=(q-1)L+b; its multiplicity bounded by binom(m,a)binom(K2,b). Padding counts is legitimate as the objective is a sum of nonnegative contributions. For b=0 use exact d; otherwise use maximum over the requisite parity of d and allowed exponents. Beta likewise uses binom(K,q), parity d=q mod 2. Fixed-point upward product envelope and then exact half-beta ratio fallback; when these universal majorants do not certify, enumerate actual residual pairs. My separate C++ code uses 2^80 scaling, saturating bound sums, independent descending exact binomial tails, and enumeration by taking a final part n or a first part <=n/2. **PASS 29,700 parameter cases, 77 exact beta fallback, 17 explicit pair fallback, 1,011 pairs**, and the final fallback only for N<=20. Pair enumeration enforces disjointness, same count parity and >=4 on a side; no original-mass or common-mass bound is imposed. All arithmetic is integer; product recurrences stay within 128 bits because L<32,N<1984, scale 2^80, and products before division <2^92. Exact coefficients are multiprecision and only the positive rounded ratio is narrowed under an explicit range assertion. Binomial counts fit uint64 (R<=63), including split products because m+K2<=R. Finite triple ratios use bounded exponent ranges and arbitrary-precision input. Saturation prevents overflow in universal sums, and direct small-pair/triple sums are bounded by fewer than 2^10 and 6 terms respectively times at most N*scale.

## Verdict and reproduction

The mass estimator and the residual separation exhaust all cases. I find no mathematical obstruction or omitted range. The complete result is stronger than finite search: equality of (epsilon,I0,I1) forces equality of the entire nontrivial multiset for arbitrary sizes, counts and common factors. A48 full proof now has this independent nonauthor mathematical ACCEPT; a second such review plus scoped external priority remain separate. A71 small-residual dependency has A48 and A50 mathematical ACCEPT. The analytic proofs are written mathematics, not entirely Lean formalized; existing Lean arithmetic and the later A48 kernel finite certificate are supplementary and not substituted for analytic review.

Reproduce from sims/:
```sh
python3 verify_desai_rounding_agent50.py
g++ -O3 -std=c++17 verify_desai_residuals_agent50.cpp -o /tmp/verify_residuals
/tmp/verify_residuals
```
Independent exact files: rounding `d961cc6ab5862bda3e298b5048c1fc45241639f9`; residuals `234f4ef0e2fbf2ff662ad3e52a9bb1f225786632`. These outputs were obtained locally, not inferred from the authors' reported PASS. No separate original-problem count.
