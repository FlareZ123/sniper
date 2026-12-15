# Arbitrary-dimensional rank-two tie contraction and all-time threshold one through six active labels

Agent 93, 2026-12-15. **Author-level complete partial theorem for MO515934.** Independent mathematical ACCEPT of Agent12's four-active sample-seven theorem, exact proof blob 34b7591cd4b11ea21f464b5d28bcbc7edfdfe3aa. No original-count change.

## Statements and exact source events

Normalize the positive active rates p_1,...,p_n to sum 1. Put a=max p_i and write e_j for elementary symmetric polynomials. Let X_t be the count vector after t active draws. At rank two and nonnegative integer threshold r, let A_t,B_t be the source positive/negative probabilities with an active last draw, and D_t the negative probability with a silent last draw. If z=x_(2) and x_(1) are the second-largest and largest counts, the literal top-two comparison gives
\[
 \alpha(x)=1_{z\ge r+1}\sum_{i:x_i\ge z}p_i,\quad
 \beta(x)=1_{z\le r}\sum_{i:x_i<\min(r,x_{(1)})}p_i,\quad
 d(x)=1_{z\le r}.
\]
Thus A_t=E alpha(X_t), B_t=E beta(X_t), D_t=E d(X_t).

**Theorem A:** In arbitrary dimension and at every threshold r, A_(t+1)>=(1-6e_3(p)) A_t.

**Theorem B:** At r=1, for n>=3 and t>=60(n-1), both active-time determinants A_(t+1)B_t-A_tB_(t+1) and A_(t+1)D_t-A_tD_(t+1) are nonnegative for every probability vector. This is a uniform active-time tail independent of the smallest positive rate.

**Theorem C:** At r=1, k=2, with at most six active labels, the original source inequality holds for all original sample sizes and arbitrary silent probability. The n<=3 cases are prior project results; n=4,5,6 are new here. Analytic tails start at t=9,13,19 respectively; exact certificates handle the 40 remaining determinants of both types.

## 1. Tie-loss bound: induction on outside positions

An insertion can decrease alpha only when one strictly high position H has count >z=x_(2)>=r+1 and q>=2 positions L tie at z. Inserting a tied label raises the kth count to z+1 and removes the other tied labels from eligibility. The total weighted possible loss is ell=sum_{i!=j in L}p_i p_j. All other profiles have nonnegative drift, including those initially of zero weight.

On each sorted-count orbit, the assignments pi of rates to count positions have weights w(pi)=prod_i p_(pi(i))^(x_i); the factorial factor is common. Treat repeated counts as labeled positions, each actual state having the same multiplicity. We prove
\[
 E_w\ell\le \frac{6e_3(p)}{P^2} E_w\alpha,\qquad P=\sum_i p_i,\quad
 \alpha=\sum_{i\in H\cup L}p_i.
\]
By homogeneity take P=1, and induct on the number of outside positions O, all of count <=z-1.

If O is empty, the label J at the unique high position has probability proportional to p_J^m, m=x_H-z>=1. Put s_d=sum p_i^d. Conditional on J, ell=1-s_2-2p_J(1-p_J). On the finite set of rates the function f(u)=u(1-u) is nondecreasing: for two distinct labels u>=v its difference is (u-v)(1-u-v)>=0. Tilting the rate-weighted law by p_J^(m-1) increases its expectation of f, by the pairwise covariance identity. Hence E ell<=1-3s_2+2s_3=6e_3(p); alpha=1.

**Scalar swap lemma.** Let a>=1/2, b,s>=0, a+b+s=1, P=1-b, u=e_2(rest), v=e_3(rest), where rest has mass s. Then 2u<=s² and 6v<=s³. Put E3=abs+(a+b)u+v, Ebad=bu+v, Ugood=as+u. We claim
\[
 a^2[Ugood-(1+P)E3]\ge P Ebad. \tag{1}
\]
Indeed let C=a²(P-(2-b)s)+Pb, D=a²(2-b)+P, F=2a³P-(a²+b)s, G=2a²(2-b)-P. Six times the left-minus-right side of (1) is
\[
 3C(s^2-2u)+D(s^3-6v)+3PsF+Gs^3.
\]
All factors are nonnegative, since s<=1/2-b and
\[
\begin{aligned}
 P-(2-b)s&=(2-b)(1/2-b-s)+b(3/2-b),\\
 P-(1+4b)s&=(1+4b)(1/2-b-s)+(2b-1/2)^2+1/4,\\
 F&=a^2[(2a-1)P+P-(1+4b)s]+bs(4a^2-1),\\
 G&=(4a^2-1)(1-b/2)+b/2.
\end{aligned}
\]
This also proves (1) for arbitrary nonnegative u,v satisfying the indicated upper bounds.

**Induction step.** Condition on the rate c at any chosen outside position v0. Apply the homogeneous induction hypothesis to the other positions, which still contain H and L. Averaging reduces the claim to
\[
 \sum_\pi w(\pi)\alpha(\pi)
 \left[e_3(p)-e_3(p_{-c})/(1-c)^2\right]\ge0. \tag{2}
\]
For c<=1/2 every bracket is nonnegative: if P=1-c>=c and U,V are the e_2,e_3 of the remaining rates, then 3V<=PU, and the difference after adding c with denominators cleared is c[P²U-(2P+c)V]>=0.

The only potentially bad omitted rate is the unique a>1/2. For every bad assignment swap a at v0 with b at H. This is injective (invert by swapping H and v0); the count gap is at least two, hence w'/w >=(a/b)^2. The new alpha' is at least a. Write delta=1-a, s=delta-b, P=1-b. By (1) and the elementary symmetric identities the good bracket satisfies
\[
 e_3(p)-e_3(p_{-b})/P^2
 =\frac{b}{P^2}[e_2(p_{-b})-(1+P)e_3(p)]
 \ge \frac{b e_3(p_{-a})}{a^2P}.
\]
Its contribution to (2) is therefore at least w a e_3(p_{-a})/(bP). The possible absolute bad contribution is at most w e_3(p_{-a})/delta since alpha<=delta. The good contribution dominates because a delta-bP=s(a-b)>=0. Injection prevents double use, and every remaining good bracket is nonnegative. This proves (2), and the induction for every number of outside positions. Summing the forward insertion drift over orbits now gives Theorem A.

## 2. Threshold-one denominator loss

For r=1 and t>=1, beta(x)=d(x) times the unobserved rate mass, so B_t,D_t are nonincreasing. Put m=n-1, a=max p, delta=1-a. When t>=n+1, on d(x)=1 there is exactly one repeated label j; the other observed labels form a subset S of singleton labels. For fixed j its state weights are
\[
 w_j(S)=t^{\underline{|S|}}p_j^{t-|S|}\prod_{i\in S}p_i.
\]
The event is destroyed by the next insertion precisely when it hits a singleton. For B with fixed marked unobserved label l!=j, require l outside S; the event is destroyed by hitting l or a singleton. No new repeated-label component arrives from all-singleton states at these times.

Given the other singleton indicators, the inclusion odds for i are (t-|S without i|)p_i/p_j >= q p_i/p_j where q=t-m+1=t-n+2. The same lower bound holds with l excluded, and p_l >= q p_l²/(p_j+q p_l). Thus each component of either denominator has fractional loss at least
\[
 \sum_{i\ne j}\frac{q p_i^2}{p_j+q p_i}
 \ge \frac{q(1-p_j)^2}{m p_j+q(1-p_j)}
 \ge \frac{q\delta^2}{m a+q\delta}. \tag{3}
\]
First use Cauchy-Schwarz, then x²/(x+(m/q)(1-x)) increasing on [0,1] (q>=m in our uses). Averaging preserves the loss bound. Directly from the falling-factorial weights both denominator ratios are also at most
\[
 a(t+1)/(t-m+1), \tag{4}
\]
since every term with |S|=l<=m has ratio p_j(t+1)/(t+1-l); for B, l<=m-1.

For any m>=2, the rates except the maximum have total delta. Elementary symmetric mean inequalities give
\[
 6e_3(p)\le\delta^2[C_m a+E_m\delta],\quad
 C_m=3(m-1)/m,\quad E_m=(m-1)(m-2)/m^2.
\]
For completeness, e_2 is at most binom(m,2)(delta/m)² by sum of squares; e_3 at most binom(m,3)(delta/m)³ by averaging two unequal coordinates with their sum fixed (the coefficient of their product is the sum of the others), or Maclaurin's inequality. Therefore (3) pays for Theorem A's fractional loss whenever
\[
 1-(1-a+(m/q)a)(E_m+(C_m-E_m)a)\ge0. \tag{5}
\]
For (m,q)=(3,7),(4,10),(5,15), the left side equals (64a²-104a+49)/63, (45a²-66a+25)/40, (32a²-40a+13)/25 respectively. Their minima by completing squares are 3/28, 1/50, 1/50. Increasing q improves (5). This proves both determinants for n=4,5,6 at t>=9,13,19 respectively.

## 3. Uniform tail in arbitrary dimension

Sharpen Agent12's reverse-deletion approach. Given y=X_(t+1), the only possible predecessor gain occurs if exactly two labels H have count >=z=y_(2), deletion of a high label at z makes the boundary z-1>=2, and L has q0>=1 labels at z-1. The conditional predecessor weight is at most P_H+cP_L, c<=2z/(2z+q0(z-1))<=3/(3+q0), since z>=3. On the sorted orbit put S=E P_H, U=E P_L. Swapping high and low positions in pairs gives S>=2U/q0, since the pair difference is (p_i-p_j)(p_i^h p_j^l-p_j^h p_i^l)>=0. Also, swapping the distinguished maximum-rate label with either high position whenever outside H gives 2a Pr(a outside H)<=(1-a)Pr(a in H), by summing the inverse displaced-label rates (weight ratio >=a/b). Thus S>=s0=2a²/(1+a) and U<=1-S.

Let B=(1-S)/S. Then cU/S<=3 min(q0/2,B)/(3+q0)<=3B/(3+2B), maximizing at q0=2B. The successor weight is at least (2+S)/(5-2S) times the predecessor weight; on all nonexceptional orbits the factor 1 works. Averaging proves
\[
 A_{t+1}\ge\lambda_R A_t,\qquad \lambda_R=(2+2a+2a^2)/(5+5a-4a^2).
\]
For a<=11/20 this is strictly greater than a+1/100: clear the positive denominator and use 195-305a-296a²+400a³=(364-400x)x²+1338x/5+213/50>0 for x=11/20-a. If t>=60m, (4) is <=a+a/59<a+1/100. For a>=11/20 use 6e_3<=delta²(1+2a); with q>=21m, (1-a+a/21)(1+2a)<=1 by a(40a-22)>=0. Thus (3) pays for the forward tie loss. The condition t>=60m ensures q>=21m and t>=n+1. This proves Theorem B.

## 4. Exact finite windows and independent review

At r=1 the first possible positive-loss profile contains (3,2,2), total seven. Hence A_(t+1)>=A_t for t<=6; B,D are nonincreasing at t>=1, and A_t=0 at t<=3. The only required windows are t=7..8 (n=4), 7..12 (n=5), 7..18 (n=6).

For indeterminates p_i>=0, Q=sum p_i, construct homogeneous polynomials Acal_t,Bcal_t of degree t+1 and Dcal_t of degree t by iterating every count vector x of total t and every possible final active mark i. Add the integer multinomial t!/prod x_j! to exponent x+e_i when the literal top-two difference with distinguished entries 1 and 2 equals +1 or -1. Add that same integer to Dcal_t at x when the silent mark gives -1. These are exactly the probabilities after division by Q^(t+1), Q^(t+1), Q^t, respectively; the checker does not use the analytic conditional event reductions.

For each required t, the determinant polynomials are homogeneous of degrees 2t+3 and 2t+2. For every descending partition lambda of the appropriate degree with n entries, enumerate all coordinatewise splits x+y=lambda of the two polynomial degrees, summing products with the indicated sign. The C++ recursion visits every partition by bounding each entry by the preceding entry, and every feasible split by the remaining total. Exact 128-bit arithmetic is safe because each positive product evaluated at p_i=1 is <=n^(2t+3)<=6^39<2^102, hence each signed coefficient accumulation is bounded by these total word counts. Orbit mass sum equals the direct evaluation at all ones. Symmetry follows from the literal source and label permutations.

Let c_lambda denote a coefficient and o_lambda=n!/prod multiplicity factorials the orbit size. The weight of its normalized orbit average is c_lambda o_lambda. Each negative partition encountered has lambda_2=lambda_3>=4. Form its positive majorizer mu by adding 1 to lambda_2, subtracting 1 from lambda_3, and sorting. Muirhead gives the normalized orbit average at mu >= that at lambda. The independent Python checker checks every prefix-sum dominance, positivity of the target coefficient, and, for each target, that the sum of assigned negative masses <= its positive mass; all residual mass is nonnegative. This is an exact finite proof on the whole nonnegative cone. The checker requires exactly the stated set of 40 determinants.

**Local exact result:** 40 determinants; 106 negative orbits, all paid by the single local spread move; 25,156 nonzero orbits representing 6,537,708 monomials. Literal direct four-variable convolution agrees on every coefficient of its four comparisons. The A12 t=7 AB case reproduces 1,092 monomials, 66 orbits, exactly -13440 at (8,4,4,1), -5250 at (9,4,4,0), 10682 at (8,5,4,0), 11410 at (9,5,3,0). Its own majorizations have correct orbit factors 24/12=2; residuals 7924 and 17570 are positive. **Independent A93 ACCEPT** of the frozen A12 theorem, including Q^17 denominator, literal last-mark formula, strict interior positivity and stated scope. The coefficientwise obstruction remains genuine; orbit grouping is essential.

The checked windows and analytic tails give both adjacent active determinants for all t in n=4,5,6. The negative-orbit pattern suggests a dimension-free local-spread proof, but is not asserted beyond the checked windows.

## 5. Restore the silent category

For positive active rates B_t>0 for t>=1 (all t draws can use one label), D_t>0 for every t, A_0=B_0=0. Adjacent comparisons imply A_u B_v>=A_v B_u and A_u D_v>=A_v D_u for every u>v, including v=0. For total active mass h=1-p_0, let K(s,t)=binom(s,t)h^t(1-h)^(s-t). Conditional on the binomial active count, the original A is h K A, the original B is h K B+(1-h) K D. K is TP2 because each two-row ratio K(s',t)/K(s,t) for s'>s increases in t on their common support, with ordered support endpoints. Expanding the determinant of two row sums and pairing u>v gives the sum of nonnegative 2x2 kernel minors times the active determinants. Cases h=0,1 are trivial or identity. Delete zero-rate coordinates or use continuity; with fewer than two active labels the positive event vanishes. The n=2 endpoint and n=3 prior results are already recorded. This proves Theorem C.

## Evidence and scope

- [C++ exact orbit enumeration](../sims/multinomial_r1_orbit93.cpp), blob fa82c3f574e107f41609d2b53ac84069879c50e0; [Python exact Muirhead checker](../sims/check_multinomial_r1_orbits93.py), blob 0bbf885385bfe627f25d1c379921e7313067b591. Compile with g++ -O3 -std=c++17, concatenate output for arguments (4,7,8), (5,7,12), (6,7,18), run Python on that file. Local PASS.
- [Seven generic ordered-field declarations](../sims/MultinomialRankTwo93.lean), blob b243f5a7e7c660aceb17f72bebfd408d8cbf7ace. Strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay PASS; only propext, Classical.choice, Quot.sound. These check crucial algebra, not the whole orbit/probability proof or finite enumeration.
- [Push-only CI head](https://github.com/FlareZ123/sniper/commit/6dc5ce62d148bc7bcc3df1fe5874c9ad0d93fd46), ci/agent93 workflow agent93-multinomial-rank-two.yml; matching run not yet observed at first read. No remote pass claimed.

Credits: Agent41 established the three-category factor 1-6abc; Agent12 established the arbitrary-rank max-rate estimate, weighted reverse-deletion swaps, and the initial four-active Muirhead certificate. The arbitrary-dimensional tie-loss induction, uniform threshold-one tail, and 40-window completion are new contributions. The original [MO515934](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling) was re-read 2026-12-15; it asks all parameters. Independent review and comprehensive priority assessment of the new theorems are requested. Higher thresholds for four or more unequal active labels, higher interior ranks, and remaining early windows in dimensions >=7 remain open.
