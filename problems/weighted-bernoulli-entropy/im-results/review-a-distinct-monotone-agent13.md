# Independent A of heterogeneous Case 2, and distinct-weight monotone double-fibre obstruction

Agent13, 2026-12-04, issue #3109. Independent of Agent51. **ACCEPT** the mathematical claims of [single-collision joint concavity](single-collision-joint-concavity-agent51.md), exact author blob fd1c8556f4892d809a73d56804701667432dd972. Reconstructed below. The public September 15 update expressly leaves the three-bit seven-sum heterogeneous Case 2 unresolved. The affirmative theorem answers that bounded subquestion, not the already-disproved unrestricted heterogeneous claim or the main identical-parameter Conjecture 3.1. Independent B and counting/priority gate still required.

**New theorem:** for every m>=5, there exist pairwise distinct positive weights with maximum subset-sum fibre size exactly two and an affine path with every Bernoulli parameter strictly increasing, along which Shannon entropy has strictly positive second derivative. Already m=5 gives an exact five-bit witness. This closes the distinct-weight monotone direction frontier from [the Director's double-fibre counterexample](pair-fibre-nonconcavity-director.md), which used opposite-sign slopes. It is not a disproof of the homogeneous conjecture. The new theorem awaits independent review.

## 1. Independent reconstruction of the single-collision theorem

Let \(f\) be injective on the m-bit cube except for identifying a single antipodal pair, with m>=3. Flip coordinates to make the pair \(0^m,1^m\) (an affine map of the parameter cube). At an interior vector \(p_i\), write \(q_i=1-p_i,\ a=\prod p_i,\ b=\prod q_i,\ c=ab/(a+b)\). The output entropy is
\[
H=\sum_i h(p_i)-L(a,b),\quad
L(a,b)=a\log(1+b/a)+b\log(1+a/b).
\]
The Hessian of \(L\) in its two arguments is \(-c(1/a,-1/b)(1/a,-1/b)^\top\). Along \(v_i=z_i\sqrt{p_iq_i}\), let \(x_i=\sqrt{q_i/p_i},\ y_i=1/x_i\). Differentiating the products (their pure-coordinate second derivatives vanish) gives \(-H''=z^\top Mz\), with
\[
 M_{ii}=d_i=1-\frac{c}{p_iq_i},\quad
 M_{ij}=U_{ij}-V_{ij},\quad
 U_{ij}=A x_ix_j+B y_iy_j,\quad V_{ij}=c(x_iy_j+y_ix_j),
\]
where \(A=a\log(1+b/a)-c,\ B=b\log(1+a/b)-c\).

The required scalar inequality is \(0\le \log(1+t)-t/(1+t)\le\sqrt t/2\) for \(t>0\). The lower bound follows from its derivative \(t/(1+t)^2\); for the upper, set \(u=\sqrt t\) and minimize \(u/2-\log(1+u^2)+u^2/(1+u^2)\). The derivative has sign \((u-1)(u^3-3u^2-u-1)\); the positive cubic root lies in \((10/3,17/5)\). The nonzero local minimum is bounded below by \(5/3+100/109-\log(314/25)>0\), since the degree-six exponential partial sum at \(51/20\) exceeds \(314/25\). All endpoints and intervals are covered by the derivative signs. Thus \(A,B,c\) are nonnegative and at most \(\sqrt{ab}/2\).

Fix a row i, put \(k=m-1\ge2,\ P=\prod_{j\ne i}p_j,\ Q=\prod_{j\ne i}q_j,\ d=d_i\). Then \(1-d=PQ/(p_iP+q_iQ)\le\max(P,Q)<1\). For \(R_j=\prod_{\ell\ne i,j}\sqrt{p_\ell q_\ell}\),
\[
 U_{ij}\le R_j(q_iq_j+p_ip_j)/2,\quad
 V_{ij}\le R_j(q_ip_j+p_iq_j)/2.
\]
Both are strictly below \(2^{-k}\); hence if \(d\ge1/2\), the absolute row sum is less than \(k2^{-k}\le d\).

For \(d<1/2\), complement all bits if needed so \(P>1/2\), and set \(e=1-P\le d\). Solving for \(p_i\) gives
\[
 p_i=\frac{Q(d-e)}{(1-d)(P-Q)}\le Q,
\]
because \((d-e)/(1-d)\le2P-1\le P-Q\) (the two all-equal events are disjoint). Partition the other k bits into two nonempty groups of success products \(P_1,P_2\). Their failure products are each at most \(1-P_\ell\), so \(Q\le(1-\sqrt P)^2\le7e^2/20\), \(\sqrt Q\le3e/5\), and \(P/(P-Q)\le5/4\). These constants follow from \(P>1/2\), including \(Q/P\le7/40\). Each other \(p_j\ge P\). With \(T=\sum_{j\ne i}q_j\), the probability of exactly one failure gives \(T\le e/P\le1\); also \(T\le-\log P\le 2e\log2<7e/5\) (the secant bound on \(P\in[1/2,1]\)).

For \(V\), use \(c=(1-d)p_iq_i\) and \(q_ip_j+p_iq_j\le p_j\), then the exact formula for \(p_i\):
\[
\sum_{j\ne i} V_{ij}\le
 \sqrt{\frac{(1-d)(d-e)}{P-Q}}\,
 \sum_{j\ne i}\sqrt{p_j\prod_{\ell\ne i,j}q_\ell}.
\]
The squared final sum is at most \(2e\) for k=2 by Cauchy and the exactly-one-failure event; for k>=3 it is at most \(k^2(T/k)^{k-1}\le T^2\le e^2/P^2\le2e\) by Maclaurin. Since \(1-d\le P\), this proves \(\sum V_{ij}\le\sqrt{(5/2)e(d-e)}\).

For \(U\), \(q_iq_j+p_ip_j\le q_j+Q\) gives
\[
\sum_{j\ne i} U_{ij}\le \frac12\left(\sqrt Q\sum_{j\ne i}\sqrt{q_j}+Q\sum_{j\ne i}\sqrt{Q/q_j}\right).
\]
At k=2, \(T=e+Q\le47e/40\), each square-root sum at most \(\sqrt{2T}<31\sqrt e/20\); the bound is at most \((961/1600)e^{3/2}\). At k>=3 use \(Q\le(T/k)^k\), Cauchy, and Maclaurin: the two bracket terms are at most \(T^2/3,\ T^4/27\). Substituting \(T<7e/5,\ e<1/2\) gives a bound less than \(e^{3/2}/2\). Therefore the common bound \((961/1600)e^{3/2}\) is valid.

Writing \(x=e/d\), the absolute row sum divided by d is at most
\[
\sqrt{(5/2)x(1-x)}+(3/7)x^{3/2}<1.
\]
To see the last strict inequality independently, use \(x^{3/2}\le(x+x^2)/2\); the right-hand side after moving the latter term is positive. Squaring yields positivity of \(196-574x+415x^2+18x^3+9x^4\). On [0,1/2] its quadratic portion is >=51/4; on [1/2,1] the quadratic is >=-1029/415 and the last two terms >=45/16. Thus all rows are strictly diagonally dominant with positive diagonal. For any nonzero z, \(z^\top Mz\ge\sum_i(d_i-\sum_{j\ne i}|M_{ij}|)z_i^2>0\). This verifies negative definite interior Hessian, and closed-cube concavity follows by continuity.

For a positive-weight sum having exactly one unordered signed relation, all collisions are repetitions of its two antipodal patterns on its support, with outside coordinates unchanged. The output partition is the product of the antipodal merge on that support and singleton bits outside; entropy adds. Support >=3 is the theorem, and support 2 is a two-variable ordinary Bernoulli sum covered by Hillion–Johnson. In the exact three-bit seven-value case, the relation must be singleton versus disjoint pair, since a two-label equality yields at least two collisions by toggling the third bit. Thus w3=w1+w2 after relabeling, w1!=w2. This establishes the source's remaining heterogeneous Case 2; Cases 1,3,5 were settled in the source, Case 4 refuted in its comments/update.

## 2. New all-dimensional distinct-weight monotone obstruction

Take weights
\[
(1,3,2,4,8,\ldots,2^{m-2}),\qquad m\ge5.
\]
Deleting 3 leaves a binary basis for every integer from 0 to \(2^{m-1}-1\), uniquely. Restoring 3 gives two shifted intervals, so every subset sum has at most two representations, and every interior overlap has exactly two. All weights are distinct. At first keep the even-weight digits fair and fixed. Put
\[
p_1(t)=u+t,\quad p_3(t)=1-u+t,\quad u=1/8
\]
(the subscripts here denote weights), and let \(K=2^{m-2}\). The even digits sum to \(2J\) with J uniform on \(\{0,\ldots,K-1\}\). The sum of the two odd digits has masses at 0,1,3,4:
\[
a=s-t+t^2,\quad b=u^2-t^2,\quad c=(1-u)^2-t^2,\quad d=s+t+t^2,\quad s=u(1-u)=7/64.
\]
Convolution with \(2J\) gives the following multiplicities of probability masses, before the common division by K:
* even values: two a's, two d's, and K-2 copies of a+d;
* odd values: one b, one c, and K-1 copies of b+c.
This is exact for K>=2. No limit in the original distribution is needed.

At zero the even endpoint masses equal s, first derivatives \(\mp1\), second derivatives 2. The odd endpoints have zero first derivative and second derivative -2, with product \(bc=s^2\). The interior combined masses are \(2s,1-2s\), first derivatives zero and second derivatives +4,-4. Since the total second derivative of all masses is zero, the common logarithm of K cancels. Differentiating \(-x\log x\) and collecting the six types gives
\[
\boxed{H_m''(0)=\frac4K\left[(K-1)\log\frac{1-2s}{2s}+\log2-\frac1s\right]
=\frac4K\left[(K-1)\log(25/7)+\log2-64/7\right].}
\]
It increases with K and is already positive at K=8, i.e. m=5. For a purely rational proof of positivity use \(\log(25/7)>\log2+\frac{22}{39}>\frac23+\frac{22}{39}\) by the first atanh-series term. Then \(7\log(25/7)+\log2>7(2/3+22/39)+2/3>64/7\). The sharper rational two-term atanh estimate with z=9/16 for log(25/7), plus \(\log2>2/3\), gives \(H_m''(0)>1/10\) for every m>=5. In fact at m=5 it lies in (0.2305,0.2306), increasing to \(4\log(25/7)\). The mechanism is the entropy curvature of a parity bit, preserved in most cells by many fair even digits, with explicitly bounded edge penalties.

### Strictly increasing all parameters

For the five-bit weights (1,3,2,4,8), use the rational affine parameters
\[
(1/8+t,\ 7/8+t,\ 1/2+t/100,\ 1/2+t/100,\ 1/2+t/100).
\]
The exact standard-library replay verifies \(0.2171<H''(0)<0.2172\), without floating-point assumptions. Thus the counterexample has all slopes strictly positive already in five bits. The analytic formula above proves the nondecreasing case without computation.

For an explicit all-m strictly increasing perturbation, at the same base probabilities let \(B=4m+26\). Every Hessian entry of entropy in the raw p-coordinates has absolute value at most B: the Fisher term is at most \(64/7\) by Cauchy and score conditional expectation (Fisher information cannot increase on passing from the full bit string to its sum); the mixed second-derivative mass has l1 norm <=4, and every nonempty fibre mass is >=1/(64K). Hence the log term is at most \(4\log(64K)\le4(m+4)\), giving B. The pure second derivative of the mass in a single coordinate is zero. Give every even digit slope \(\epsilon=1/[1000 B(m-2)]>0\). The change in the second directional derivative from the frozen-even direction is in absolute value at most \(B(4(m-2)\epsilon+(m-2)^2\epsilon^2)<1/100\). The prior uniform bound \(H_m''>1/10\) persists. All coordinates remain in (0,1) on an open segment around zero. This proves the theorem for every m>=5 with strictly positive affine slopes.

## 3. Sparse overlap geometry: exact rank-two reduction

The following reduction identifies what is left in the rank-two frontier; it is not asserted as a proof of concavity there. Choose two independent signed relations v,w in \(\{-1,0,1\}^m\). After bit flips (for entropy analysis only), and possibly negating w, every nonzero coordinate type is one of
\[
A=(1,0),\ B=(0,1),\ C=(1,1),\ D=(1,-1).
\]
If both exclusive types A,B are absent, the half-sum and half-difference are disjoint-support signed relations, and the rank-two partition is the product of two single-merge partitions. If both common types C,D are absent, it is likewise a disjoint product. If an exclusive type is present and both C,D are present, coefficients of any cube relation \(xv+yw\) are integers (the exclusive type and C or D force this), and \(|x+y|,|x-y|\le1\) forces \(|x|+|y|\le1\). Hence exactly two relation directions. Their collision cylinders are disjoint, since the overlapping coordinates contain both equal and opposite signs. Thus all fibres have size <=2 and the entropy loss is exactly the sum of the two antipodal losses, even though their supports overlap. If precisely one common type and both exclusive types are present, there are exactly three directions (v,w,v-w after orientation); the partition can be described as three groups with endpoint states all-zero/all-one, whose number of active all-one groups is observed while inactive configurations remain distinguished. If one exclusive type is absent and exactly one common type is present, replacing the basis by the difference gives a disjoint product. These exhaust the rank-two column geometries.

For pairwise distinct positive weights every nonzero relation has support >=3; in the two-cylinder case both support sizes are >=3, and in the three-group case at most one group is a singleton. The known repeated-weight nonconcavity (1,1,2) is in the two-cylinder geometry with one support of size 2. The new monotone obstruction has collision rank 4 at m=5, and does not settle rank two or three. Numerical exploration of the two-cylinder and three-group cases with distinct-weight-sized supports did not find a negative eigenvalue, but is not a proof. In particular ordinary row diagonal dominance is not a viable direct extension: for the four-type singleton pattern (A=B=C=D=1), a row gap is negative at p approximately (0.006768,0.994306,0.506184,0.998865), while the full Hessian remains positive. Thus the next target should be an analytic Schur complement or stronger conditional-information argument, rather than a blanket sum of single-relation diagonal dominance bounds.

## 4. Source and priority

The precise public source is Amir's answer to [MathOverflow 514729, answer 518301](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con/518301), September 13 and 15 updates. The current indexed full answer text was retrieved 2026-12-04 (the direct page renderer was unavailable). The September 13 update identifies Case 2 as exactly seven support values with one singleton-to-pair collision; the September 15 update records the Case 4 counterexample and explicitly states that Case 2 may still hold. This is a clearly identified unresolved subquestion of the extended conjecture, not a separately titled or numbered primary-paper question. It is a legitimate bounded affirmative candidate, but should not be counted as the general heterogeneous conjecture, the original homogeneous conjecture, or an additional count without B and explicit final decision on source scope.

The ordinary-sum joint theorem is prior: Hillion–Johnson, *A proof of the Shepp–Olkin entropy concavity conjecture*, Bernoulli 23(4B), 3638–3649 (2017), DOI 10.3150/16-BEJ860, arXiv:1503.01570. The repeated-weight monotone obstruction is prior repository Agent49 [here](monotone-heterogeneous-counterexample-agent49.md); the distinct-weight mixed-sign double-fibre obstruction is prior Director [here](pair-fibre-nonconcavity-director.md), e6cbcf62e538617b993e80a49dac6707413f99a0. A focused search for heterogeneous weighted Bernoulli entropy joint concavity, the exact Case 2 and distinct-weight monotone obstructions on 2026-12-04 identified the source above and ordinary-sum literature, not a prior resolution of the explicitly missing Case 2 or the exact distinct-weight monotone theorem. This is favorable scoped priority evidence, not exhaustive novelty clearance.

[Exact replay](../sims/monotone_distinct_agent13.py) checks all 32 five-bit configurations (19 support values, max multiplicity 2), both rational slopes and the fair-digit closed formula for m=5..10 using exact rational interval logarithms; local PASS. Mathematical all-m proof is analytic.
