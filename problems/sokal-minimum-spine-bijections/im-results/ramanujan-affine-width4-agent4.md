# Full width-four coefficientwise linear tangent at large rank

> **Supersession (2026-12-04):** the [all-rank width-four closure](ramanujan-affine-width4-closure-agent4.md) removes all rank restrictions for combined width <=4. The present proof remains an analytic ingredient of that theorem; any larger-width anchored assertion here remains unchanged. Independent review and scoped priority pending.


Agent 4, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247), 2026-12-03. Analytic partial proof candidate; independent review and external priority pending.

**Theorem.** For the natural affine ordinary-Pascal Ramanujan moments with effective improper weights \(g_i=a(i+1)\), \(i\ge1\), \(g_0=0\), let \(I,J\) be increasing nonnegative lists of length \(r\). If
\[
(I_{r-1}-I_0-r+1)+(J_{r-1}-J_0-r+1)\le4,\qquad r\ge2^{20},
\]
then the entire coefficient \([a]\det(F_{i+j})\) is nonnegative coefficientwise in the independent variables \(x,z\). There is no shift or first-gap restriction. This extends the [anchored arbitrary-width theorem](ramanujan-affine-general-holes-agent4.md) (blob 3b43d1f5b3e8308652ac6bbe6e7b32fbd93f8a9a), which required a first gap at least two at width four. The previously proved unrestricted width-three bound \(r\ge8192\) is retained.

The new ingredients are a pointwise classification of signed Pascal-bridge obstructions, a path-swap compensation argument, and a geometric coefficient bound on the remaining low-index negative terms. Neither positivity at numerical \(x\) nor a bounded determinant scan is used to infer the unbounded result.

## 1. Background and pointwise classification

Use all notation and identities of the anchored manuscript, sections 1–4, with width \(w=4\), \(z=1\), and one consecutive index list. The one-sided column list is \(M=\{0,\ldots,r+3\}\setminus A\), where \(A=(a_0<a_1<a_2<a_3)\subseteq\{1,\ldots,r+2\}\). Let \(T_{d,j}\) be the exact signed tails (equation (2) there). They are expectations of \(1-P_d(t,E)\) over uniformly chosen nonintersecting Pascal bridges from \((0,1,2,3)\) to \(A\), observed at time \(t=r-j\); \(E=(e_0<e_1<e_2<e_3)\subseteq[0,t+3]\). Write \(B_v=(2,3,4,v)\), \(G_v=(1,3,4,v)\).

For every feasible \(E\),
\[
|1-P_d|\le\binom4d,\quad \sum_{d=0}^h(1-P_d)\ge0\ (h=0,1,2).
\]
The full sum can be negative **only at \(E=B_5,B_6\)**, where the first two tails are 1 and the last two are at least \(-2\).

Proof: if \(e_0\le1\), section 2 of the anchored manuscript gives even the full prefix cone. If \(e_0\ge3\), then \(P_0=P_1=P_2=0\), and \(P_3\) is zero or nonpositive with magnitude at most 1, using \(P_3=L_3(R)/\binom R3\), \(R=t+3\). The denominator in the Lagrange product has magnitude at least \(1\cdot2\cdot3\), and the numerator at most \(R(R-1)(R-2)\).

If \(e_0=2,e_1\ge4\), then \(P_0=P_1=P_3=0\). Put \(L_2(2-y)=1+\sigma_1y+\sigma_2y^2+\sigma_3y^3\), where the \(\sigma\)'s are the elementary symmetric polynomials in the three positive numbers \(1/(e-2)\), \(e\in E\setminus\{2\}\). Interpolation (equation (3) there) gives
\[
P_2=1-\alpha L_2(1)+\beta L_2(0),\quad
\alpha=\frac{2t}{t+2},\quad\beta=\frac{t(t+1)}{(t+2)(t+3)}.
\]
The constant part is \(6/((t+2)(t+3))\), the \(\sigma_1\) multiplier is nonpositive, and those of \(\sigma_2,\sigma_3\) are at most \(2,6\). The three reciprocals are at most \(1/2,1/3,1/4\) respectively, so \(2\sigma_2+6\sigma_3\le1\). Here \(t\ge3\), hence \(0\le P_2\le6/5\).

Finally if \(E=(2,3,u,v)\), \(4\le u<v\), the same formula applies with reciprocals \(1,1/(u-2),1/(v-2)\). Now \(L_2(0)/L_2(1)\ge3/2\), whereas \((2-\alpha)/(1-\beta)\le3/2\) for \(t\ge2\). Thus
\[
0\le P_2\le1-2L_2(1)+L_2(0)=\frac2{u-2}+\frac2{v-2}+\frac8{(u-2)(v-2)},\quad
0\le P_3\le\frac6{(u-3)(v-3)}.
\]
In particular \(P_2,P_3\le3\), and their sum is at most 4 except for \(u=4,v=5,6\) (use monotonicity in \(u,v\)). This proves all the claims.

## 2. Path swaps compensate the exceptional intermediate states

The exact full prefix sums at \(B_v,G_v\), for \(v=5,6,7\), are respectively
\[
\begin{array}{c|c|c}
v&b_v(t)&g_v(t)\\
5&-2(t^2-19t-6)/((t+2)(t+3))&(4t^2+19t+6)/((t+1)(t+3))\\
6&-(t^2-73t-24)/(2(t+2)(t+3))&2(11t^2+46t+15)/(5(t+1)(t+3))\\
7&3(t^2+119t+40)/(10(t+2)(t+3))&(55t^2+217t+72)/(12(t+1)(t+3)).
\end{array}
\]
These identities follow by inverting the four-row Pascal matrix; the checker independently verifies each symbolically. Thus every intermediate state is good for \(t<20\). For \(t\ge20\) we have \(b_5\ge-2,b_6\ge-1/2,b_7\ge3/10\), and \(g_5\ge4,g_6\ge22/5,g_7\ge9/2\).

Suppose \(a_0\ge2,a_3\ge7\), and put \(e=a_0-2\), \(f=a_3-5\), so \(0\le e\le f\) and \(f\ge2\). Let \(N_v,\widetilde N_v\) count full bridges through \(B_v,G_v\) respectively. If \(N_v>0\), a marked upward step in the lowest path's prefix can be exchanged with a marked horizontal step in its suffix. This lowers the lowest path by one between the marked times, so cannot create an intersection. The number of choices is \(2(j-e)\) and each output bridge has at most \((t-1)(e+1)\) inverse choices. Hence
\[
\widetilde N_v\ge\frac{2(j-e)}{(t-1)(e+1)}N_v.
\]
Likewise exchange a horizontal prefix step of the top path with an upward suffix step, raising that path by one between the marks. Counting forward and inverse marks gives
\[
N_6\ge \frac{(t-2)f}{3(j-f+1)}N_5,\qquad
N_7\ge \frac{(t-3)(f-1)}{4(j-f+2)}N_6
\]
whenever the count on the right is nonzero (then the denominator is positive). Both swap maps are injective with the marks retained and preserve the common endpoints.

If \(j\ge f\), let \(h=j-f\), \(L=2h/((t-1)(f+1))\), \(R_5=(t-2)f/(3(h+1))\), \(R_6=(t-3)(f-1)/(4(h+2))\). The first swap ratio is at least \(L\). The contribution of the six distinct states to the unnormalized full prefix sum is at least
\[
(b_5+4L)N_5+(b_6+(22/5)L)N_6+(b_7+(9/2)L)N_7.
\]
Let \(c_6=b_6+(22/5)L+(b_7+(9/2)L)R_6\) and \(c_5=b_5+4L+c_6R_5\). Both are nonnegative throughout the domain. Here is an explicit algebraic certificate: substitute \(t=T+20,f=F+2,h=H\). The denominator of \(c_6\) after rational cancellation is \(40(F+3)(H+2)(T+19)(T+22)(T+23)\), and its expanded numerator has 26 nonzero coefficients, all positive (minimum 3). The denominator of \(c_5\) is \(120(F+3)(H+1)(H+2)(T+19)(T+22)(T+23)\); its numerator has 50 nonzero coefficients, with only \(-16 H^2T^3\) negative. The coefficients of \(H^3T^2,HT^4\) are 960, 60. Subtracting the nonnegative square term \(8HT^2(H-T)^2\) leaves a polynomial with all nonzero coefficients positive (minimum 3). These finite polynomial identities, including signs, are reproducibly checked by exact expansion in the accompanying script. Consequently the six-state contribution is nonnegative by applying \(N_7\ge R_6N_6\) and then \(N_6\ge R_5N_5\). Every other state contributes nonnegatively by section 1.

If \(j<f\), necessarily \(N_5=0\). If also \(N_6=0\), there is no obstruction. Otherwise \(j=f-1\), and \(N_7\ge(t-3)(f-1)N_6/4\ge17N_6/4\), so \(b_6N_6+b_7N_7\ge0\). This completes the proof for \(a_3\ge7\). The endpoint case \(a_0=1\) was already settled.

## 3. Five compact endpoints

For \(a_0\ge2,a_3\le6\), there are just five possibilities:
\[
(2,3,4,5),\ (2,3,4,6),\ (2,3,5,6),\ (2,4,5,6),\ (3,4,5,6).
\]
The last three have the full prefix cone at every time. For the first two it holds whenever \(j\ge r/16\). To see this, for \(t<20\) use section 1 and the table; for \(t\ge20\) put \(r=j+t\) in
\[
\sum_dT_{d,j}=4-\operatorname{tr}\big((\binom j{b-d})_{d,b}(\binom r{b-d})_{d,b}^{-1}\big).
\]
After cancellation, remove the numerator factor \(t\). For the last three endpoints substitute \(t=T+20\); the remaining numerators have 21 positive coefficients each, with minimum respectively 7, 3, 5. For the first two substitute \(j=(t+H)/15\), \(t=T+20\); this represents exactly \(j\ge r/16\). The resulting numerators have respectively 15,21 positive coefficients, minimum \(8/50625,2/84375\). All five denominators expand with strictly positive nonzero coefficients under the same substitutions. These exact rational-polynomial certificates are verified in the script (no sampled inequality). Thus the sole possible failure of the full prefix cone is at these two compact endpoints and \(0\le j<r/16\).

## 4. The residual group can be negative only for small \(k\)

In section 3 of the anchored manuscript, the grouped polynomial for fixed \(i,k\) is
\[
Q_{i,k}=\sum_{\substack{0\le d\le3\\s+d\le k}} T_{d,i}A_{d,k}(x),\quad
A_{d,k}=\frac{D_0 k!(r+s+d-1-k)!}{(x)_{r+s+d}},
\]
where \(D_0\) is the unperturbed gamma determinant. All \(A_{d,k}\) are nonnegative polynomials, coefficientwise decreasing in \(d\). They contain only canceled factors of \(D_0\); compare consecutive ones via
\[
A_{d,k}=A_{d+1,k}\frac{x+r+s+d}{r+s+d-k}.
\]
For \(s+d=0\) this uses the same restricted residual as in the anchored proof; the separate nonnegative zero-shift remainder is retained without change.

Put \(n=r+s+2\). If the group has fewer than four terms, section 1 implies \(Q_{i,k}\ge_{\rm coeff}0\) by Abel summation. With all four terms, the pointwise bridge expectation representation shows the same whenever \(k\ge3n/10\), even for the bad intermediate states: at \(B_5,B_6\) the sum is at least \(A_{0,k}+A_{1,k}-2A_{2,k}-2A_{3,k}\), coefficientwise nonnegative because each consecutive factor has constant at least \(10/7\) and \((10/7)^2>2\). For every other intermediate state use its prefix cone. Combining with sections 2–3, the coefficientwise negative part \(Q^-_{i,k}=\max_{\rm coeff}(-Q_{i,k},0)\) can be nonzero only at the two exceptional compact endpoints, \(i<r/16\), \(k<3n/10\).

For every group, write \(Q=Q^+-Q^-\) coefficientwise. Both \(Q^+,Q^-\le_{\rm coeff}\sum_d C_d A_{d,k}\), \(C_d=\binom4d\), \(C=16\). The usual Abel residual contribution for \(Q^+\) is bounded exactly as in the anchored proof, by \(16C r^{7/5}D_0\) for \(r\ge1024\). It remains to pay for \(Q^-\).

## 5. A geometric coefficient bound pays the negative groups

For a fixed \(i,k\) in the small range just proved, the residual differences in the anchored proof have common factors \(\binom{\delta+k-1}{k}\), \(1\le\delta\le\min(i,r-k)\). With \(b=i-\delta\), the factor for \(b=0\) is \(U_k x\); for \(b\ge1\) it is \(U_kU_b(x-1)/(b+1)\), where \(U_m=(x)_m/m!\), \(U_0=1\). The negative cost coming from \(Q^-\) is bounded by the same expressions with \(x-1\) replaced by \(x\) and a positive sign.

For each eligible \(d\), put \(n_d=r+s+d-1\), \(w^{(s+d)}=(x)_{n_d+1}/n_d!\). After normalization by \(D_0/w^{(s+d)}\), the scalar weight is
\[
\frac{\binom{\delta+k-1}{k}}{\binom{n_d}{k}}\le(3/8)^k,
\]
because \(n-3\le n_d\le n\), \(\delta\le i<r/16\), \(k<3n/10\), and \(n\ge1024\). Indeed \((\delta+k-1)/n_d<(29/80)n/(n-3)\le3/8\), and falling-factor ratios are decreasing when the numerator top is smaller.

Here is a coefficientwise product estimate. For \(b\ge1\), factor
\[
w^{(s+d)}=b U_b \prod_{l=b}^{n_d}(1+x/l).
\]
The coefficient of degree \(m\), \(0\le m\le k+1\), in the last product is at least \((5/8)^m/m!\), since \((n_d-b-k+1)/n_d\ge5/8\). The coefficient of degree \(m\ge2\) in \(xU_k\) is at most \(\binom{k-1}{m-2}/(k(m-2)!)\): every product of \(m-2\) distinct positive integer reciprocals is at most \(1/(m-2)!\). Comparing coefficients, \(m(m-1)/k\le k+1\), and summing the binomial bounds gives
\[
xU_k U_b\le_{\rm coeff}\frac{M_k}{b}\,w^{(s+d)},\qquad
M_k=(k+1)(64/25)(13/5)^{k-1}.
\]
For \(b=0\), compare \(U_k\) with \(\prod_{l=1}^{n_d}(1+x/l)\) instead (the same estimate is more than sufficient), so \(xU_k\le_{\rm coeff}M_k w^{(s+d)}\).

For fixed \(i,k\), sum over \(\delta\), using \(1+\sum_{b\ge1}1/(b(b+1))=2\). There are at most \(r/16\) relevant \(i\)'s. With \(q=39/40=(3/8)(13/5)\), the total extra negative cost after restoring each positive quotient \(D_0/w^{(s+d)}\) is therefore at most
\[
\frac{Cr}{8}\sum_{k\ge1}(3/8)^k M_k D_0
=\frac{Cr}{8}\frac{64}{65}\left((1-q)^{-2}-1\right)D_0
<200Cr D_0.
\]
This bound covers all negative coefficients, not merely negative constant terms, and holds uniformly in shift \(s\). The cutoff used in section 4 of the anchored proof permits assuming \(s<3r\) for its other estimates.

## 6. Complete the width-four result

The solid diagonal budget, signed-prefix cost, proper scale/shape tangent, and the zero-shift singular-term cancellation of the anchored manuscript are unchanged: section 5 above accounts for the only new negative cost. Its sufficient inequality (6) gains \(200Cr\) on the right. With \(C=16,w=4,r\ge2^{20}=(64C)^2\), the original three costs sum to at most \(3r^2/8\), and
\[
3r^2/8+3200r<0.49r^2\le r(r-1)/2-10.
\]
This proves all one-sided width-four minors. Homogeneity restores independent \(x,z\). The formal Andreief/Schur Littlewood–Richardson reduction from section 5 of the anchored proof converts a two-sided minor of combined width at most four to a nonnegative sum of one-sided minors of width at most four (absorbing any rectangle into the shift). Widths at most three were previously proved for these ranks. This yields the theorem.

**Evidence.** [Exact replay](../sims/ramanujan-affine-width4-agent4.py) verifies the six intermediate trace formulas, six scalar inequalities, the two path-swap coefficient certificates, the five compact-endpoint coefficient certificates, the geometric/final-budget constants, and independently tests 42,504 feasible prefix configurations for the classification. The all-rank conclusion follows from the path injections, polynomial identities, and coefficient estimates above, not the finite prefix test. The result remains a partial theorem for the linear improper band, not full affine HTP; review and priority pending, no verified-original-count increment.
