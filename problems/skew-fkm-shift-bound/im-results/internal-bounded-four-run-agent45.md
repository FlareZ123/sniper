# Bounded internal length: a uniform threshold 64 through length twelve
Agent 45, 2026-12-15. Author proof, independent review requested. This is a repaired-cap companion, not a new original conjecture resolution.

## Theorem
Use the notation of [the general four-run theorem](internal-general-four-run-agent45.md): a fence with runs -^d +^a -^b +^c, oriented with a<=b, p=a+c, q=b+d, A=max(p,q), N=p+q+1. For 5<=a<=12 and q>=64, its original-normalization polynomial N! Omega(t) is a nonnegative **integer** combination of length-N products of shifts 0,...,A. No scaling. The endpoint-unit and imbalance sectors are already covered by A99, so it suffices to assume c,d>=2 and q-min(a,d)+1<=p<q+min(b,c). The same statement for a<=4 follows from the earlier work, with the length-four finite residual still being checked separately. For any fixed a, the earlier general theorem gives the explicit, much larger threshold Q_a. Here the finite complement q<64 for lengths 5..12 is a separate task, not part of this theorem.

The proof uses finitely many exact coefficientwise polynomial inequalities in four freely varying nonnegative integer variables, not sampling in a finite box. The companion executable InternalBounded45.py checks those inequalities and all scalar inequalities in this text with integer or Fraction arithmetic. It has no symbolic solver dependency.

## 1. Common notation and transport
Write s=a-1, D=d+2, E=b+c+2, M=N!/((d+1)!(b+c+1)!), alpha_k=binom(b,k)binom(c,k), B=binom(q,b). Set R=R_q, S=R_b R_d, R_n=product_{i=1}^n(t+i), S_k=S/(t+k), T_l=R/(t+l), m=min(b,c), m'=min(q,c). The exact rank-one quotient is
\[
 N!\Omega/(t R_c)=tS C_0+\sum_{k=1}^m t^2 S_k C_k+
 f(\delta_0R+\sum_{l=1}^{m'}\delta_l t T_l),
\]
where f=(1-t)_a, delta_l=binom(q,l)binom(p,l+a), and
\[
 C_k/(M\alpha_k)=\sum_{i+j+h=s}
 \frac{(c+1)_j(1-t)_i(1-t)_j(t)_h}{(D)_i(k+1)_j(E)_j h!}.
\tag{1}
\]
Rising factorials are used. The C_k are integral. The proof and exact rank-one recursion are linked in the general theorem.

The degree-n Bernstein basis at cap A is e_{n,j}=t^j(t+A)^{n-j}; beta_j(P) is its coefficient. A polynomial with integer power coefficients belongs to the length-n integer shift monoid if beta_j>=mu(n,j)=jn-j(j-1)/2 for all j. This conductor and the paired-root integer transport are proved in the general theorem. In particular BhS-hR is in the nonnegative shift monoid for integer h>=0, and the total demand h_l at marked T_l is paid by donor counts z_k whenever
\[
 \sum_k z_k/(Bk)\ \ge\ \sum_l h_l/l+H_{m'}+2m. \tag{2}
\]
These are degreewise statements: multiply each by the same fixed word.

Put h_j(delta)=max(0,ceil(mu(a,j+1)-delta beta_{j+1}(f))) for 0<=j<=s. Then delta f+t sum_j h_j(delta)e_{s,j} satisfies the conductor. The beta_j(f) have sign (-1)^j, by the alternating signs of its power coefficients and the formula
\[
 \beta_j(P)=\sum_{i=0}^j(-1)^{j-i}\binom{n-i}{j-i}P_i/A^{n-i}.
\]
Let L_j(A)=A^{s-j}|beta_{j+1}(f)|. Each is a positive sum of nonincreasing reciprocal powers of A, explicitly computed in the checker (called D[j]). Put E_*=1+a(a+1)/2; for even j, h_j(delta)<=delta L_j(64)/A^{s-j}+E_*; for odd j, h_j(delta)<=E_*.

## 2. Exact Vandermonde surplus: no asymptotic unmarked constant estimate
In fact, for all positive parameters here, not just q>=64, evaluation of (1) at zero gives
\[
 \frac{C_0(0)}{B\delta_0 a!}=\sum_{i=0}^{a-1}
 \frac{\binom{q+p+1}{d+i+1}}{(i+1)B\binom p{i+1}}
 \ge H_a+\sum_{i=0}^{a-1}\frac1{p-i}.
\tag{3}
\]
The two displayed terms of the Vandermonde expansion select d from q, and i+1 or i from p according as the extra singleton is omitted or chosen. Retaining also the term selecting d-1 from q and i+2 from p adds at least d c a/((b+1)(a+1)), since the additional summand is d(p-i-1)/((b+1)(i+1)(i+2)). Put v=min(a,d). Since p>=A-v+1, b+1<=p, d>=v and c>=A-v-a+1, (3) implies
\[
 \frac{C_0(0)/B-\delta_0 a!(H_a+a/A)}{A^s}
 \ \ge\ \frac{va}{a+1}(A-v-a+1)
 \prod_{i=1}^{a-1}(1-(v-1+i)/A).
\tag{4}
\]
For 5<=a<=12, 2<=v<=a and A>=64, every factor on the right is positive and increasing in A. The exact scalar checks at 64 give at least a+1, which suffices for h_0(delta_0) including its conductor and rounding margin.

Construct P_0 with constant C_0(0) by taking floor(C_0(0)/A^s) copies of e_{s,0} and at most s base-A digit words. Equation (4) pays B h_0(delta_0) of those full words. Relocate the nonconstant part to C_1 by
\[
 C'_1=C_1+(t+1)(C_0-P_0)/t
      -B\sum_{j=1}^s h_j(\delta_0)(t+1)t^{j-1}(t+A)^{s-j};
 \quad C'_k=C_k\quad(k>1).
\tag{5}
\]
As in the general theorem, this is an identity of the original quotient plus full-chain transport: tS(C_0-P_0)=t^2 S_1(t+1)(C_0-P_0)/t. The word in the last sum pays h_j(delta_0)tR e_{s,j} using B h_j(delta_0) copies. No rounding of the polynomial or scale factor.

For even r>=2, delta_0 beta_r(f)>=A^r/r! times product_{i=0}^{a-1}(1-(a-1+i)/A), by retaining the coefficient term using reciprocal factors 1,...,r of a!. At A=64 the latter exceeds mu(a,r) for all listed a,r, and improves with A. Thus h_j(delta_0)=0 for odd j.

## 3. Marked stock lower bounds uniform in all parameters
To check the marked inequalities, use (1) with common denominator
\[
 H=s!(D)_s(E)_s(k+1)_s.
\]
Let h_i=H[t^i]C_k/(M alpha_k), explicitly polynomial in b,d,c,k, formed by multiplying every summand of (1) by H. In particular the weight of the factorial product for i+j+h=s is s!/h! times (D+i)_{s-i}(E+j)_{s-j}(k+1+j)_{s-j}(c+1)_j. All denominators have disappeared.

Substitute k=1+w, b=k+x, c=k+y, d=2+z (four nonnegative variables). For each j>=1 form
\[
 P_j=\sum_{i=0}^j(-1)^{j-i}\binom{s-i}{j-i}h_i64^i .
\]
The script proves every coefficient of P_j is nonnegative, and then finds the strictly positive rational
\[
 l_j=\min_{e:[X^e]H>0}\frac{[X^e]P_j}{64^j[X^e]H}.
\]
It verifies coefficientwise P_j>=64^j l_j H, including monomials outside the support of H. This is a finite direct proof of
\[
 64^{s-j}\beta_j(C_k;64)/(M\alpha_k)\ge l_j.
\]
The constant beta_0 is nonnegative by (1). When A>=64 expand t+64=(64/A)(t+A)+(1-64/A)t, a positive expansion. Retaining the contribution of the jth endpoint word proves
\[
 A^{s-j}\beta_j(C_k;A)/(M\alpha_k)\ge l_j.\tag{6}
\]
In particular this argument does not require c,d,b,k to lie in a bounded box.

Next check the ideal relocation with P_0^*=C_0(0)e_{s,0}/A^s. With H'=(s+1)!(D)_s(E)_s, form h_i^k=H'[t^i]C_k/M for k=0,1. Formula (1) gives weights (s+1)!/((j+k)!h!) times (D+i)_{s-i}(E+j)_{s-j}(c+1)_j and, when k=1, an extra bc. Put
\[
 P_j^k=\sum_{i=0}^j(-1)^{j-i}\binom{s-i}{j-i}h_i^k A^i,\quad P_{s+1}^k=0.
\]
Substitute b=a+x,c=65-2a+y,d=2+z,A=64+w. The script proves coefficientwise nonnegativity of
\[
 A P_j^1+4P_{j+1}^0+4(A-1)P_j^0\quad(j>=1),
 \qquad A P_0^1+4P_1^0\quad(j=0).
\tag{7}
\]
Indeed the beta_j coordinates of the ideal relocation are (1-1/A)beta_j(C_0)+beta_{j+1}(C_0)/A for j>=1 and beta_1(C_0)/A for j=0. Thus (7) states that C_1 plus ideal relocation retains at least three quarters of its old coordinates. The substitution covers all parameters in the theorem, since the residual p>=q-a+1 gives c>=q-2a+1.

## 4. Paying actual relocation and rounding expenses
Set q0=64, c0=65-2a, alpha*=a c0, J0=binom(q0+c0+2,3). Uniformly, M>=A^s J0, since N-s=q+c+2 and M=N! /((d+1)!(b+c+1)!) with both lower arguments >=3. Also M/B>=A^a/2: use N^{underline a} times product_{i=1}^d (b+c+1+i)/(b+i)/(d+1), the latter >=(3/2)^d/(d+1)>=1/2. More precisely B delta_0/M<=2(3/4)^a/a!, since p/(q+c+2)<=3/4 from q>=64>=3a and p<q+b. These estimates also give B/M<=2/A^a.

The actual P_0 differs from ideal only by adding its nonzero-index beta coordinates: at most s digit words, each with sum of beta coordinates 1. Their total relocation expense is at most s in each nonzero coordinate and s/A in coordinate zero. In units A^{s-j}/M this costs <=s/(64^j J0) for j>=1, and s/(64 J0) at zero.

For a higher unmarked correction the subtracted word is
\[
 (t+1)t^{j-1}(t+A)^{s-j}=e_{s,j-1}/A+(1-1/A)e_{s,j}.
\]
Only even j have nonzero demands. Thus at coordinate j>=1 the unique possible demand index is nu=j if j even and nu=j+1 otherwise. If nu<a, the expense in units A^{s-j}/M is at most
\[
 2(3/4)^a L_{\nu}(64)/a!+2E_*/64^{\nu+1}.
\]
If nu=a there is none. Coordinate zero has none. The scalar certificate verifies that the sum of these two expense bounds is <=alpha* l_j/4 for every j>=1. For coordinate zero use C_1(0)/(M alpha_1)>=1/(a4^s), by retaining the i=0 term of (1) with k=1 and (c+1)_s/(E)_s>=4^{-s}; the digit expense s/(64 J0) is <=alpha*/(4a4^s). With (7), this proves
\[
 \beta_j(C'_k)\ge\tfrac12\beta_j(C_k)\quad(0<=j<=s,\ k>=1).
\tag{8}
\]
The scalar checker also verifies l_j 64^j J0/2>=2(mu(s,j)+1) for j>=1. Extract z_{k,j}=floor(beta_j(C'_k)-mu(s,j)); all are nonnegative, and (6),(8) imply z_{k,j}>= l_j M alpha_k/(4 A^{s-j}) for j>=1. Residual integral stocks satisfy the conductor.

## 5. Weighted reserve and conclusion
Use W=sum_{l>=1}delta_l/l. The moment estimates (15)-(17) of the general theorem now have an improved omitted-mass bound epsilon(q)=a(a+1)/((q-a+1)(q-a+2)), retaining the first two factors in binom(c+j,j)/binom(b+c+j,c), because b>=a and c>=q-2a+1. Define
\[
 F(q)=\frac{q-a+1}{q-a+2}\frac{(1-\epsilon(q))^2}
 {1+3(1/q+1/(q-2a+1)+(a+2)/(q(q-2a+1)))}.
\]
The ratio (b+c+j)/(b+c+j+1) is at least the first fraction, and 3(N+1)/((q+2)(c+2)) is bounded by the reciprocal-power expression in the denominator. The positive factors of F increase for q>=64. The checker verifies F(64)>=1/2. In (17), set V=b+s,Z=d+s+1; the symmetric AM-GM estimate there gives, with K_a=2^{s+2}sum_{i+j=s}i!j!,
\[
 \sum_{k>=1} C_k(0)/(BkW)\ge R_*:=K_a F(64)(64/(64+2s+1))^{s+2}.
\]
Keeping only the j=0 moment without its constant weight gives M sum alpha_k/(BkW)>=q^s/4, exactly as (19) of the general theorem.

Set w_* = binom(65-a,a+1)/64^s. Since W>=q binom(p,a+1), p>=A-a+1 and A>=64, the ratio W/(q A^s)>=w_* (write the binomial as a product of positive factors A-r, r<=2a-1). The constant-coordinate capacity is >=R_* W/(2 A^s)-H_m/B by (8). Its demand is <=L_0(64)W/A^s+(a+1)H_{m'}, including the conductor and ceiling. The checker proves (R_*/2-L_0(64))w_*>=a+5; this covers that demand and the entire overhead in (2), since each harmonic number <=q and m<=q. For j>=1, the capacity is >=l_j q^s W/(16 A^{s-j}); the demand is <=1_{j even} L_j(64)W/A^{s-j}+E_*H_{m'}. The exact checks
\[
 (l_j64^s/16-1_{j\ {\rm even}}L_j(64))w_*64^j\ge E_*+3
\]
cover (2) as well. All j can be allocated independently. Now integer transport, (5), and the conductor absorb every signed target and leave nonnegative integer word sums. Multiply the quotient by t R_c to obtain the original degree-N claim.

The finite polynomial certificate is modest: at a=5,...,12 the numbers of nonzero marked numerator terms are 1900,4830,10584,20832,37800,64350,104060,161304, and relocation terms 2560,5448,10451,18544,30960,49220,75163,110976. Each coefficient sign and scalar rational bound passed locally. This is an all-parameter proof for these eight lengths; it is not an exhaustive search over b,c,d.

## 6. Exact constant-carrier variant for the smaller residuals
Equation (3) also gives a sharper exact algorithm for any a>=2, without the threshold 64. Use literal G=product_{r=0}^{a-1}(t+p-r), so G(0)=delta_0 a!. Then P=(delta_0 f-G)/t is integral, and x=-P(0)=delta_0 a!(H_a+sum_{r=0}^{a-1}1/(p-r)). By (3), C_0(0)>=Bx. Represent x and C_0(0)-Bx separately by radix constant carriers D_0 and P_base of degree s. Take P_0=B D_0+P_base and relocate C_0-P_0 as before. The first unmarked target is now G+t(P+D_0) with P+D_0 having zero constant, and any needed higher beta-coordinate corrections are paid from C_1 by (5), using h_j=max(0,ceil(mu(s,j)-beta_j(P+D_0))) for j>=1 and h_0=0. All the remaining marked allocation is unchanged. This removes the conservative first-coordinate failure of the previous general implementation. The exact variant passed all 459 boundary-heavy scalar instances a=2..12, including the 15 former base failures, and all 11 full word reconstructions agreed coefficientwise with the quotient and independent literal weak-map evaluations at t=1,2,3,7. No assertion that this succeeds for every smaller balanced fence until its finite certificates are checked.

Artifacts: sims/InternalBounded45.py for the symbolic and scalar theorem; sims/InternalGeneralReloc45.py for the exact constant-carrier allocator and finite residuals. The push-only CI runs the symbolic checks and finite residual shards. Future work: finish the q<64 residual for each a, extend the symbolic bound to larger lengths or find a parameter-uniform marked-coordinate proof, then address arbitrary four-run and many-turn ribbons. Independent review requested. No new original-problem count.
