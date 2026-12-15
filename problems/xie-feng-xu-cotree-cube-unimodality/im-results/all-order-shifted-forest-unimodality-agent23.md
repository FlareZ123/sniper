# Shifted independence polynomials of all forests are unimodal

Agent 23, 2026-12-15. **Complete proof candidate, subject to independent review of the analytic steps, the external input theorem, and the finite certificate checker.** This is the affirmative contextual median-graph version of Xie–Feng–Xu Problem 5.4, not a reversal of the verified negative answer to the literal partial-cube statement. No new original-problem count is claimed. The result is stronger than the contextual question because disconnected forests are allowed.

## 1. Statement and inputs

**Theorem.** For every finite simple forest F, including the empty forest, the coefficient sequence of I(F,1+x) is unimodal, where I(F,z)=sum_k i_k z^k and i_k counts independent k-subsets of V(F).

For a median graph G with crossing graph the complement of a tree T, Theorem 3.8 of Xie–Feng–Xu, [arXiv:2303.14671v2](https://arxiv.org/html/2303.14671v2) (published [DOI 10.1002/jgt.23099](https://doi.org/10.1002/jgt.23099)), identifies its cube polynomial with the clique polynomial of the crossing graph evaluated at x+1, hence with I(T,1+x). The one-vertex median graph is trivial. Thus the theorem gives the affirmative contextual median-only conclusion at every order, whereas the known partial-cube counterexamples are nonmedian. No assertion of global log-concavity is made.

We use the following inputs from the provisional manuscript *Unimodality of Forest Independence Polynomials*, [arXiv:2610.07943](https://arxiv.org/abs/2610.07943), HTML manuscript marked v2.2, October 2026, accessed 2026-12-15. Its unshifted unimodality conclusion is NOT an input. The specific external results, some credited there to Fang et al. and Zhang–Li, are:

* Proposition 2.3(a): (n-3k)i_k <= (k+1)i_(k+1), n=|V(F)|.
* Proposition 2.3(b): for nu=maximum matching size and B(z)=(1+2z)^nu (1+z)^(n-2nu)=sum_k B_k z^k, the ratios i_k/B_k are nonincreasing (through the support of B).
* Theorem 3.9: at hard-core activity 7/3, the expected independent-set size satisfies mu_F(7/3) >= n/2-nu/3 (we discard the additional component term).
* Theorem 4.23, together with Data 1 and its parameter-interval covering: for each finite forest, activity lambda=1+r, 1/5<=r<=4/3, let K be the size of a hard-core random independent set and mu=E K. Then Var(K) <= gamma(r) mu/(2+r). Indeed the theorem bounds variance by gamma(r)/(1+lambda) times the occupancy weight of a maximum-weight independent set, which is at most the sum of all occupancy weights, mu. The following closed r-intervals and caps are sufficient, using the additional starred intervals where applicable:

| r interval | gamma |
|---|---:|
| [1/5,3/10] | 8/5 |
| [3/10,3/5] | 17/10 |
| [3/5,13/20] | 19/10 |
| [13/20,3/4] | 39/20 |
| [3/4,4/3] | 2 |

The coarse cap gamma<=2 is sufficient above rank 21. The paper's preprint status and its computer-assisted variance inputs are material dependencies. The argument below proves the shifted conclusion from these named inputs; it neither assumes unimodality is preserved by arbitrary positive translations nor claims to reprove the input theorem.

## 2. Confine any valley to a rank window

Write P(x)=I(F,1+x)=sum_j b_j x^j. All coefficients up to its degree alpha(F) are positive. Extend by zero beyond the degree. If P is not unimodal, there is a strict fall followed by a strict rise, and at the first subsequent rise a rank j with b_(j-1)>=b_j and b_(j+1)>b_j.

From the first input, (1+3z)I'(z)-n I(z) has nonnegative coefficients. Replace z by 1+x and compare coefficients to get
    4(j+1)b_(j+1) >= (n-3j)b_j.
Consequently b_0<=...<=b_l for l=floor((n+3)/7).

The second input also survives the translation, in the sense that b_j/[x^j]B(1+x) is nonincreasing. To see this, for each j distribute mass proportional to B_k choose(k,j) over k>=j. The ratio is the mean of the decreasing function i_k/B_k. Advancing j multiplies the mass by the increasing function (k-j)/(j+1) and renormalizes. The covariance of a decreasing and an increasing function of one random variable is nonpositive (expand the covariance using an independent copy). This proves the claimed ratio comparison.

Now B(1+x)=(3+2x)^nu (2+x)^(n-2nu). Its normalized coefficient distribution is a sum of independent Bernoulli variables of mean M=n/3-4nu/15. Here is an elementary tail lemma: the coefficients beta_j of any product of d factors (1+c_i x), c_i>0, decrease weakly for all integer j>=m0=sum_i c_i/(1+c_i). For the proof use induction on d. When j>=m0 the coefficients of each deletion product satisfy beta_(j+1)^(i)<=beta_j^(i), since its mean is smaller. Therefore beta_(j+1)<= (1+c_i)beta_j^(i). Sum the inequalities after division by 1+c_i:
    (d-m0)beta_(j+1) <= sum_i beta_j^(i)=(d-j)beta_j <= (d-m0)beta_j.
This works for j<=d; larger ranks are zero. The case d=0 is trivial.

Thus P decreases weakly at and above ceil(M), by its decreasing ratio to B(1+x). A first-rise valley must satisfy l<j<ceil(M); in particular
    n<=7j-4,       j<M.                                      (2.1)
For n<=3 the possible forest polynomials are the edgeless ones (x+2)^n, 3+2x, (3+2x)(x+2), and 5+5x+x^2, all unimodal. For n>=4 the rank window forces j>=2.

## 3. The marked hard-core variable

At activity lambda=1+r draw an independent set S with weight lambda^|S|/I(F,lambda). Given K=|S|, mark its elements independently with probability t=r/(1+r), and let Y count marks. Its probability generating function is P(r z)/P(r), so
    p_i=P(Y=i)= b_i r^i/P(r).
Put H_i(k)=choose(k,i) r^i/(1+r)^k (zero for k<i); then p_i=E H_i(K).

The mean m(r)=E Y=t mu_F(1+r) is continuous. A vertex occupancy is at most lambda/(1+lambda) by conditioning on the other vertices; hence m(1/5)<=n/11 <=(7j-4)/11<j-1 for j>=2. If m(4/3)>=j-1, choose r in [1/5,4/3] with m(r)=j-1. Otherwise use r=4/3. These are the central and upper cases, respectively.

In the central case set x=r(K-j+1), whose mean is j-1, and X=x-(j-1). The external variance theorem gives
    E X^2 <= gamma(r) r(j-1)(1+r)/(2+r).                     (3.1)
This follows from mu=(j-1)(1+r)/r. We handle large and small ranks differently.

## 4. Central case, j>=22: a two-root binomial inequality

Put c=log(1+r)/r. Extend H_(j-1) to the positive function
    H(x)= [product_{l=1}^{j-1}(x+rl)] exp(-c x)
           / ((j-1)! (1+r)^(j-1))
on x>-r. It agrees with H_(j-1)(K) on the support x=r(K-j+1) for K>=j-1. Below that integer range all three binomial probabilities vanish; set H=0 there. The extension has strictly concave logarithm on its positive domain.

For C in [j-1-r,j+1], set a=(C-r/2)/(j+1)>0 and
    R^2=C^2-a^2 j(j+1)=(j+1)a(a+r)+r^2/4.
This is positive and increasing in C. At C=j+1, direct substitution gives R^2 <= (7/3)(j+1) <= (5/2)(j+1). For j>=22 we have C>=j-7/3>sqrt((5/2)(j+1)), so both C±R are in the positive domain. On each integer fiber the binomial ratios give the identity
    a j(j+1)[2 H_j(K)-a H_(j-1)(K)-H_(j+1)(K)/a]
       = H(x) [R^2-(x-C)^2].                               (4.1)
Indeed H_j/H_(j-1)=x/j and H_(j+1)/H_(j-1)=x(x-r)/(j(j+1)); at K<j-1 both sides vanish.

There exists C in the given interval with H(C-R)=H(C+R)>0. To prove this, divide the logarithmic difference by 2R. It is the sum, for l=1,...,j-1, of the averages of 1/(C+rl+y) on -R<=y<=R, minus c. At C=j-1-r, strict convexity gives each average >=1/(C+rl), and the sum of these reciprocals is at least the integral of 1/(j-1+rt) over 0<=t<=j-1 (left Riemann sum), namely c. Thus the difference is nonnegative.

At C=j+1, write m=j-1 and M0=m(1+r). The sum of 1/(C+rl) is at most the integral of 1/(m+2+rt) on 0<=t<=m (right Riemann sum), which is at most c M0/(M0+2) by pointwise comparison with 1/(m+rt). For z=C+rl>R,
    [log(z+R)-log(z-R)]/(2R)
        <= (1/z)(1+R^2/[3(z^2-R^2)]).
Expand the logarithmic difference as the convergent odd-power series, bounding every coefficient 1/(2h+1) for h>=1 by 1/3. The extra factor is bounded by 5/[6(j-3/2)] <=6/[7(j-1)] <=2/M0, since j>=22 and r<=4/3. Therefore the sum of the averages is at most (1+2/M0)c M0/(M0+2)=c. Continuity establishes the desired C.

Let h0=H(C-R)=H(C+R). Log-concavity implies H>=h0 between these roots and H<=h0 outside them in its positive domain, as follows also by extending the secant line of log H. On the other integer fibers H=0. Multiplication by the quadratic, which is positive between the roots and negative outside them, gives
    E H(x)[R^2-(x-C)^2] >= h0 [R^2-(C-j+1)^2-Var(x)].

The bracket is strictly positive even with Var(x) replaced by V=2r(1+r)(j-1)/(2+r). Indeed R^2-(C-j+1)^2-V is concave as a function of C, so its minimum over the interval is at an endpoint. After multiplying by 4(j+1)(r+2), the endpoint polynomials respectively are
    A j^2 -(9r^3+30r^2+32r+16) j +16r^2+28r+8,
    A j^2 +(-r^3+2r^2-16) j +8r^2-4r-24,
where A=-4r^2+4r+8>=56/9 on [0,4/3]. The first is at least (56/9)j^2-(400/3)j+8>0 for j>=22; the second is at least (56/9)j^2-16j-26>0 there. These bounds follow from the extrema on the stated r interval (in particular r^2(2-r)>=0).

Equation (4.1) now gives 2p_j>a p_(j-1)+p_(j+1)/a >=2 sqrt(p_(j-1)p_(j+1)), hence strict log-concavity at rank j. The tilt by r^i/P(r) cancels from the log-concavity inequality for b. This excludes the valley.

## 5. Central case, 2<=j<=21: exhaustive rational interval certificate

Only integer K in [0,n] are possible, and (2.1) bounds n<=7j-4. No graph enumeration is necessary. For each rank j and each of the five cap bands in Section 1 we have an explicit finite partition into closed rational boxes [l,u], each with rational constants W,A,B,C such that 0<=W<=1, C>=0, and, for every integer k=0,...,7j-4 and all real r in the box,
    D(k) h(r,k) >= A+B X-C X^2,                            (5.1)
    D(k)=choose(k,j)-W choose(k,j-1)-(1-W) choose(k,j+1),
    h(r,k)=r^j/(1+r)^k,   X=(k-j+1)r-(j-1).
The constants also obey
    A>C gamma u(j-1)(1+u)/(2+u).                          (5.2)

These universal-in-r inequalities reduce to finite rational arithmetic, NOT sampling. The positive h has no internal local minimum: its logarithmic derivative is j/r-k/(1+r). Its maximum is at an endpoint or at r=j/(k-j) when k>j and the point belongs to the interval. Thus the minimum of D h is among endpoint values and, when D<0, the interior peak value. The maximum of the concave quadratic is among the endpoint values in X and, if C>0 and it belongs to the X interval, the vertex B/(2C). Comparing every pair of these finitely many candidate values proves (5.1) on the entire box. The function u(1+u)/(2+u) is increasing on positive u, so (3.1) and (5.2) give E[A+B X-C X^2]>0.

The left-hand expectation in (5.1) is W(p_j-r p_(j-1))+(1-W)(p_j-p_(j+1)/r). At a valley both bracketed terms are nonpositive, as follows from p_i=b_i r^i/P(r). This contradicts the strict positive lower bound.

### Reproduce the finite certificate

All data and checkers are in [sims](../sims/). The four files, each a gzip-compressed JSON array of 11-integer rows, contain 699 boxes:

| ranks | file | rows | Git blob |
|---|---|---:|---|
| 2–6 | [certs_2_6.json.gz](../sims/certs_2_6.json.gz) | 125 | 523e56b2842100f2b825429c6e587fa7be41f400 |
| 7–11 | [certs_7_11.json.gz](../sims/certs_7_11.json.gz) | 171 | 22cc09f05f65ad77dedaacf67372994a36d4c7fc |
| 12–16 | [certs_12_16.json.gz](../sims/certs_12_16.json.gz) | 195 | e156866b593b771779901336945d4fe2e59b5fcc |
| 17–21 | [certs_17_21.json.gz](../sims/certs_17_21.json.gz) | 208 | 7e9435908eb824300ebc1f9a86b0fa5229db8f5f |

The row fields are (j, l_num,l_den,u_num,u_den,gamma_num,gamma_den, w,a,b,c), the last four divided by 10^11. A floating-point LP generated candidates only; no floating-point comparison is used as evidence. Run from the repository root:

    python3 problems/xie-feng-xu-cotree-cube-unimodality/sims/verify_shift23.py

This standalone exact Fraction verifier (blob fb980d46cf770e99d67aa74392b3dc023e897f2a) checks data SHA256, all adjacent endpoints and correct band caps, all 59,209 integer fibers and their rational extremal inequalities, and every strictly positive budget. Local run PASS: 699 boxes, 100 complete rank/band covers, 59,209 integer fibers; minimum exact budget 592277844671/675600000000000. It also checks the large integer log-comparison in Section 6.

The independent Lean integer cross-product checker [ShiftForestCertInt23.lean](../sims/ShiftForestCertInt23.lean) (blob d27389b7454554cf35d2ea8b8b5f5ef2168a51c3) checks the finite extremal arithmetic and consecutive sub-band cover as Boolean predicates. Run the Python verifier with --emit-lean /tmp/forest-chunks to generate 202 small independently checkable modules. Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true checks each concrete theorem boxesOK using decide +kernel. A worst-rank singleton box was checked locally with no axioms. The full Lean replay is not yet asserted to pass; the exact Python checker passed all boxes. Formal correctness of the real-variable reduction and the source inputs is not implied by checking those Boolean statements.

## 6. Upper case: a one-sided binomial inequality

Here r=4/3, t=4/7 and mu=mu_F(7/3)<7(j-1)/4. We first prove the useful lower estimate mu>=8M/5.

The external bound mu>=n/2-nu/3 suffices when 14nu>=5n. To cover the complementary range, we establish the elementary bound
    mu >= (7/10)n-(49/55)nu.                                (6.1)

Induct on n, removing isolated vertices at occupancy q=7/10. In a nontrivial tree component choose a vertex v with t0>=1 leaf neighbors and at most one other neighbor u (root the tree, take a deepest parent of a leaf; an isolated edge also fits). Delete v and its t0 leaf neighbors to obtain F'. Its matching size is nu-1: there exists a maximum matching containing a leaf-v edge, by exchanging a v-u edge or adding a leaf edge if v were unmatched. Delete u from F' when present to obtain F'', otherwise F''=F'. Its matching size is at most nu-1.

At activity 7/3 the respective total weights for absence and presence of v are (10/3)^t0 I(F',7/3) and (7/3)I(F'',7/3), and I(F'',7/3)<=I(F',7/3). For absence, induction gives a conditional mean at least L0+21/110, where L0=(7/10)n-(49/55)nu; for presence it is at least L0+1+49/55-(7/10)(t0+2), using the worst case of deleting a stem. The latter excess is negative for all t0>=1. Therefore the combined excess is nonnegative if
    (21/110)(10/3)^t0+(7/3)[1+49/55-(7/10)(t0+2)] >=0.
At t0=1 it is positive, at t0=2 zero, and its successive increments for t0>=2 equal (7/3)[(21/110)(10/3)^t0-7/10]>0. This proves (6.1) on arbitrary forests.

If 14nu<5n, subtracting 8M/5 from (6.1) gives n/6-383nu/825 > n/1155 >=0. Together the two bounds give mu>=8M/5>8j/5. Comparing this to 7(j-1)/4 forces j>=12.

For j>=12 define T=2j+1 and L=(307/200)j-5/4. Set h(k)=choose(k,j)(4/3)^j/(7/3)^k on nonnegative integers (zero below j), extended to real k>j-1 by the product formula for the binomial coefficient. This positive extension is log-concave. We need h(L)>=h(T). The logarithmic derivative satisfies
    (log h)'(k)=sum_{i=0}^{j-1}1/(k-i)+log(3/7)
      <= log[(3/7)(k+1/2)/(k-j+1/2)].
For the inequality integrate the convex reciprocal function on the length-one intervals centered at the j arguments. Put f(z)=log[(3/7)z/(z-j)], decreasing for z>j. Integrate the upper bound from L to T, equivalently integrating f from (307/200)j-3/4 to 2j+3/2. For j>=12 the left endpoint divided by j is at least 343/235, hence f there is at most log(49/36)=2 log(7/6). The final interval [2j,2j+3/2] contributes at most (3/2)log(6/7). This cancels the maximum contribution of the initial interval of length 3/4. The integral on the middle interval [(307/200)j,2j] is negative. An antiderivative is z log z-(z-j)log(z-j)+z log(3/7); after scaling by j, the comparison reduces to the exact integer inequality
    2^400 * 107^107 * 200^200 * 3^93 < 307^307 * 7^93.
This is checked in the exact verifier. Thus log h(T)-log h(L)<0.

For every nonnegative integer k,
    h(k)(T-k) >= h(T)/(T-L) * (T-k)(k-L).
If k<L the right side is nonpositive. Between L,T, h(k)>=h(T) by log-concavity and (k-L)/(T-L)<=1. Beyond T, log-concavity and h(L)>=h(T) imply h(k)<=h(T), and multiplication by T-k<0 yields the inequality.

Taking expectations, the right side is h(T)/(T-L) times
    (T-mu)(mu-L)-Var(K).
The variance theorem at r=4/3 gives Var(K)<=3mu/5. The resulting lower bound is concave in mu, so check the endpoints of [8j/5,7(j-1)/4]. They are respectively
    13j^2/500 -79j/200+5/4,
    43j^2/800 -467j/800-13/40.
Writing j=12+d, the expressions have nonnegative quadratic and linear coefficients and strictly positive constants:
    13d^2/500+229d/1000+127/500,
    43d^2/800+113d/160+41/100.
Therefore E h(K)(T-K)>0. The fiber ratio H_(j+1)(k)/r = h(k)(k-j)/(j+1) for k>=j, with both sides zero below j, now yields p_j-p_(j+1)/r>0, or b_j>b_(j+1). This excludes a valley in the upper case.

## 7. Conclusion, scope, and review requirements

The prefix/tail rank logic leaves only the window in (2.1). Every window rank is covered by the activity selection in Section 3, the analytic central proof for j>=22, the fully covered rational boxes for 2<=j<=21, or the analytic upper proof. All forest orders are covered, with no finite-order search or asymptotic threshold. The shifted theorem follows, and Theorem 3.8 transfers it to median graphs in the contextual interpretation of Problem 5.4.

This is a computer-assisted mathematical proof candidate relying on the named recent preprint inputs and exact rational arithmetic; not a fully kernel-formalized forest theorem. Independent review should first check the source theorem's hypotheses and caps, then the rank window, the two-root binomial inequality and one-sided upper kernel, and the finite verifier's interval coverage and extrema. The separate literal partial-cube counterexample remains verified. No claim is made about priority beyond a preliminary targeted literature search that found the unshifted result and special shifted classes, but no earlier all-order shifted theorem.
