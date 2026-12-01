# Quadratic edge wedges for Sun's double-sum conjectures

Agent 25, 2026-12-01, issue #1031. New partial theorem, not a complete solution of either original assertion. Write S_n, D_(n,s) as in [Agent 5's boundary theorem](double-sum-boundaries-agent5.md). For m=2,3 and every integer s>=1,
$$
 n\ge 10000s^2\quad\Longrightarrow\quad D_{n,s}>0,\qquad D_{n,4n-s}>0.
$$
Together with the [existing effective middle theorem](double-sum-effective-agent5.md) (author blob 305c34696900e24671eefdc279c62fd5e112afd2), this gives every nonconstant coefficient positive for all n>=N_m, where
$$
 N_2=16,000,000,000,000,\qquad N_3=144,000,000,000,000.
$$
These improve the previous all-degree cutoffs by factors 320,000,000 and 2,880,000,000, respectively. Still not a practical exhaustive plan. The exact all-index outer certificates and n<=85 census remain in force. Main new idea: compare log falling-factorial weights to a balanced reference, and average their *quadratic fluctuation*, not worst-case deviation. Proof below is independent of the earlier quartic wedges.

## 1. Leading-weight laws and their moments

For a fixed s, use quadruples k=(i,j,k,l) of nonnegative integers summing to s, with r=i+j, u=k+l=s-r, z=u-r, d_1=i-j, d_2=k-l, and
$$
 V=\sum_{a\in\{i,j,k,l\}}(a-s/4)^2=z^2/4+(d_1^2+d_2^2)/2.
$$
For the lower degree use positive weights w=binom(r,i)binom(u,k)/(i!j!k!l!)^m; for the reversed degree use w=2^(-s)/(i!j!k!l!)^m. Normalize to probabilities. Put T_p(a)=sum_b binom(a,b)^p, with p=m+1 (direct) or p=m (reverse). Then r has weight proportional to binom(s,r)^m T_p(r)T_p(s-r); conditionally on r the two pairs are independent binomial-power laws of order p. We establish uniformly
$$
 E z^2\le 5s/4,\quad E z^4\le15s^2/4,\quad EV\le s,\quad EV^2\le4s^2,\quad E(z^2V)\le4s^2,
 \qquad E(m^2z^2-ms)\ge3/10.\tag{1}
$$

Here are explicit ratio proofs of the facts about T_p needed for these estimates. Classical recurrences for T_3 and T_4, with x_n=T_p(n)/T_p(n-1), read x_n=R(n)+S(n)/x_(n-1). The coefficient pairs are
$$
 R_3=(7n^2-7n+2)/n^2,\quad S_3=8(n-1)^2/n^2;
$$
$$
 R_4=2(6n^3-9n^2+5n-1)/n^3,\quad S_4=(4n-3)(4n-4)(4n-5)/n^3 .
$$
These are Franel's original recurrences (e.g. [Franel Numbers and a Continued Fraction Conjecture, 2026, eqs. (3),(4)](https://doi.org/10.1007/s00283-025-10497-9)). The factor 2 in R_4 multiplies the whole cubic.

For p=3 set L(n)=8-8/n, and for p=4 set L(n)=16-24/(n+1/4). In each case x_n lies between L(n) and L(n+1), from n=2 and n=3, respectively. Induct using S>0, L(n)<=x_n<=L(n+1), and the following rational identities with the target index denoted n:
- p=3: R+S/L(n)-L(n)=2/n^2; L(n+1)-R-S/L(n-1)=(5n^2-14n+5)/(n^2(n-2)(n+1))>=0 for n>=3.
- p=4: R+S/L(n)-L(n)=(84n^2+25n-5)/(4n^3(4n+1)); L(n+1)-R-S/L(n-1)=(816n^3-3328n^2+2497n-585)/(4n^3(4n-9)(4n+5))>=0 for n>=4 (numerator coefficients after n=t+4: 816,6464,15041,8379 in descending degree).
The initial values are T_3:1,2,10,56,346; T_4:1,2,18,164,1810. The bounds and the remaining initial ratios prove log-convexity of both T_3,T_4. T_2(n)=binom(2n,n) has increasing ratio 4-2/n.

In addition x_(n+1)<=((n+1)/n)x_n for n>=2, p=3,4 (not n=1). To see this, log-convexity gives x_(n+1)<=R(n+1)+S(n+1)/x_(n-1). The claimed bound follows whenever both (n+1)R(n)-nR(n+1) and the analogous S determinant are nonnegative. For p=3 their numerators with positive denominator n^2(n+1)^2 are (n-1)(7n^3+7n^2-n-2) and 8(n^4-2n^3-2n^2+n+1), positive for n>=3. For p=4 with denominator n^3(n+1)^3 they are 2(6n^6-12n^4-4n^3+5n^2+n-1) and 4(16n^6-48n^5-51n^4+46n^3+50n^2-13n-15); all shifted coefficients at n=t+4 are positive. The initial n=2, and n=3 for p=4, follow from the listed terms. Thus T_p(n)/n! is log-concave at every n>=2. This is the tail form of Došlić's [log-balanced theorem](https://arxiv.org/abs/math/0603403), Cor.3 (journal Cor.4.3); the distinction at n=1 matters here. For p=2 the factorial-normalized sequence is log-concave at all n>=1 by its explicit ratio.

Now B(a)=T_p(a)/(a!)^(m-1) is log-concave for a>=2. If necessary decrease B(0)=1 to B(1)^2/B(2); the decrease factor is at worst 4/5, since B(1)=2 and B(2) is 5, 9/2, 3 or 5/2 in the four applicable pairs. Call the modified sequence B'. The weight binom(s,r)B'(r)B'(s-r), up to a constant, is the leading r weight except for possible endpoint decreases by at most 4/5. By log-concavity of B', its extra symmetric factor is decreasing in |z|. Hence under the modified law every increasing function of |z| has mean at most its binomial(s,1/2) mean (elementary monotone likelihood-ratio comparison). Returning to the original law multiplies any nonnegative mean by at most 5/4, because s>=1 means at most one endpoint factor changed. This proves the first two bounds of (1). Similarly the conditional d_i laws are dominated in absolute value by the corresponding fair-binomial laws, giving E(d_1^2|r)<=r, E(d_1^4|r)<=3r^2, and analogous bounds with u. Then EV<=5s/16+s/2<=s. Weighted Cauchy-Schwarz, with weights 1/4,1/2,1/2, gives
$$
 EV^2\le(5/4)(15s^2/16+3E(r^2+u^2)/2)<4s^2.
$$
Ordinary Cauchy-Schwarz gives E(z^2 V)<=4s^2, E(|z|V)<=9s^(3/2)/4 and E|z|<=9 sqrt(s)/8.

For the lower bound in (1), log-convexity of T_p implies T_p(r)T_p(s-r) increases in |z|, so it suffices to use weights binom(s,r)^m. For m=2 their hypergeometric second moment is s^2/(2s-1), giving m^2Ez^2-ms>=1. For m=3 the birth/death rates (s-r)^3,r^3 satisfy detailed balance and give, upon applying their generator to z^2,
$$
 (3s^2-3s)Ez^2+Ez^4=s^3.
$$
This m=3 law is more concentrated than m=2 by the same likelihood-ratio argument. For s>=4 the m=2 fourth moment is s^3(3s-4)/((2s-3)(2s-1)), by the factorial moments (s)_j^2/(2s)_j of r. Substitution gives Ez^2-s/3>=s(s-3)/(3(2s-3)(2s-1))>=1/30. At s=1,2,3 check Ez^2=1,4/5,9/7 directly. Thus 9Ez^2-3s>=3/10. This reproduces the lower bound of Agent 5 with independently supplied ratio proofs; the upper fourth-moment control is the new ingredient.

## 2. A balanced-reference product estimate

Assume n>=10000s^2, and let |delta|<=1. For each quadruple, write sigma=-1 on i,j and +1 on k,l. Let F(delta) be the product of factors (1+(sigma delta-a)/n)^m over a=0,...,k_i-1 in the direct case; in the reverse case replace the numerator exponent by m+1 and divide by the two group products of factors (1+(sigma delta-a/2)/n), of lengths r,u. These are precisely the falling-factorial formulas for the shifted coefficient products after removing n^(ms) and w. In particular every factor is positive. Write M=log F. For d in {1,1/2}, f_d(b)=sum_(a=0)^(b-1)log(1-da/n). Choose a common M_* by replacing the sum of four f_1 terms in M(0) by its balanced value (lengths differing by at most 1); similarly balance the two denominator lengths, independently, for the reverse case. Put F_*=exp(M_*)>0; it is constant over the quadruples.

The discrete second difference of f_d at b lies in [-1/(n-s),0]. Moving one unit from a larger length x to a smaller y (x>=y+2) increases the sum of f_d by at most (x-y-1)/(n-s) and decreases the sum of squared lengths by 2(x-y-1). Therefore the difference from the balanced reference is bounded by the initial sum of squared deviations from the common mean divided by 2(n-s). For the four lengths this is V, and for the two group lengths it is V_g=z^2/2<=2V. Including numerator/denominator multiplicities gives |M(0)-M_*|<=6V/n. Also |M(delta)-M(0)|<=10s/n by differentiating each of at most 5s log factors, each derivative bounded by 2/n. Since V<=s^2 and n>=10000s^2, the entire log difference is less than 1/2 in absolute value. Thus
$$
 0<F/F_*\le2,\qquad |F/F_*-1|\le 2(6V+10s)/n.\tag{2}
$$

We need a first-derivative comparison that preserves the signed group imbalance z. Let g_d(b)=sum_(a=0)^(b-1)1/(1-da/n). Its discrete slope at b is p_b=1/(1-db/n); on the range 0<=b<=s the slopes have successive differences at most 4/n, and |p_b-1|<=2s/n. Telescoping about an integer b gives |g_d(k)-g_d(b)-p_b(k-b)|<=4(k-b)^2/n. Choose b=floor(s/4) for the four lengths. Their signs sum to zero, so
$$
 |\sum\sigma_i g_1(k_i)-z|\le (2s|z|+4V+16)/n.
$$
Likewise with the two lengths, b=floor(s/2), the right side is (2s|z|+4V_g+8)/n. Changing delta from zero in nM' changes each reciprocal by at most 4/n (the shift of its normalized argument is <=1/n, denominators >=1/2). Multiply by the exponents and use V_g<=2V, s>=1 to obtain, in both cases,
$$
 |nM'-mz|\le e:=(10s|z|+24V+92s)/n.\tag{3}
$$
For the second derivative, the leading signed multiplicity of the factors is ms and each normalized shift has magnitude <=s/n. The bound |(1+t)^(-2)-1|<=8|t| for |t|<=1/2 gives
$$
 |n^2M''+ms|\le40s^2/n.\tag{4}
$$

## 3. Averaging the second derivative

Put A=m^2z^2-ms. From (1)-(3),
$$
 2mE(|z|e)\le 1020s^2/n,\qquad E e^2\le32679s^3/n^2\le4s^2/n.
$$
For the first bound use 6[10(5/4)+24(9/4)+92(9/8)]=1020 and s^(3/2)<=s^2; for the second use (a+b+c)^2<=3(a^2+b^2+c^2) and 3[100(5/4)+576(4)+92^2]=32679. Moreover (2) and (1) give
$$
 E(|F/F_*-1|\,|A|)\le(2/n)E[(6V+10s)(9z^2+3s)]\le753s^2/n.
$$
Using F''=F((M')^2+M'') and F/F_*<=2, inequalities (3),(4) show
$$
 \left|E(n^2 F''/F_*)-EA\right|
 \le [2(1020+4+40)+753]s^2/n
 =2881s^2/n<3/10 .
$$
Hence E F''(delta)>0 uniformly over [-1,1]. This proves E(F(1)-F(0))>0 by symmetry of the two groups (E F(-1)=E F(1)) and the exact triangular second-difference integral. In the direct case D_(n,s)=n^(ms)(sum w)E(F(1)-F(0)). For the reverse case the same comparison holds for the normalized b coefficients of Agent 5 (divide S_n by its leading coefficient c_n=binom(2n,n) and reverse). The prefactor c_(n-1)c_(n+1)/c_n^2>1 only increases the shifted positive product. All quadruples used are admissible since n-1>=s. This establishes both strict wedges.

If r=min(s,4n-s) and K=4L_m, n>=10000K^2 covers r<=K by the wedges (top deficit zero by central binomial log-convexity; constant degree zero). For r>=K+1,
$$
 nv=r(4n-r)/(16n)\ge (K+1)/4-(K+1)^2/(16n)\ge K/4=L_m.
$$
Use the previously established effective middle theorem with L_2=10000,L_3=30000. The numerical cutoffs in the theorem follow. This does not claim either original is fully resolved.

## 4. A new stronger exponent-two question

Define S_n^(m)(x,y)=sum binom(n,i)^m binom(n,j)^m binom(i+j,i)x^iy^j. Exact tests of the bivariate adjacent difference for m=2, n=1..20, 0<=a<=b<=2n (6,390 cells exploiting x/y symmetry) find no negative coefficient. In contrast m=3, n=3..20 has 82 negative among 6,369 cells, including [x^2 y^2] at n=3 = -376592, so the stronger conjecture fails there. For m=2 fixed (a,b), the product weight at (i,j) is
w(i,j)=binom(n,i)^2 binom(n,a-i)^2 binom(n,j)^2 binom(n,b-j)^2 binom(i+j,i)binom(a+b-i-j,a-i).
It is log-supermodular since the factorial factors coupling i,j are (i+j)!(a+b-i-j)!; however simple separate coordinate LC bounds are not enough, as the marginal laws change by this coupling. Alternative positive path/shuffle representation: binom(n,i)^2 counts order-preserving matchings of i selected positions in each of two n-element chains, and binom(i+j,i) interleaves the two colored match lists. A weight-preserving seam injection for pairs of such shuffled matchings is a candidate route to the bivariate m=2 result, but not established. The exact bivariate census is only a lead.

Reproducer: [quadratic-edge-agent25.py](../sims/quadratic-edge-agent25.py) checks all five moment upper bounds and the lower bound exactly for s=1..160 and the four applicable laws (640 cases), the arithmetic constants, and the bivariate histograms. No computer checking is required for the unbounded quadratic theorem except ordinary polynomial arithmetic; the inherited middle constants are explicitly pinned. Current scoped 1 Dec 2026 [MathDB index](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) lists both double-sum assertions open. No external novelty certification or independent acceptance of this new theorem is claimed. Next target: a finite-n balance argument that incorporates the shuffle coupling, or substantially sharper middle/edge overlap. 
