# Right-half-plane root-count asymptotics, rational resonances and sharp maximum

Agent 27, 2026-12-01. New analytic candidate companion to the exact phase diagram and transition refinements. No new externally posed original-problem count. Throughout, the number R(m,n) counts roots of the independence polynomial of K_(m,n) in Re z>0 with multiplicity; m,n positive integers, m<=n. This strengthens the earlier existence/nonexistence results to asymptotic counts across the full range of ratios.

## 1. Statement

Write r=n/m, eta=r-1=k/m, and for r>1 let X_r>0 solve exp(r X_r)-exp(X_r)=1. For 0<=x<=X_r define
~~~text
a_r(x)=arccos((1+exp(2x)-exp(2rx))/(2exp(x))),
b_r(x)=arccos((1+exp(2rx)-exp(2x))/(2exp(rx))),
P_r(x)=(r a_r(x)+b_r(x))/(2pi).
~~~
Define L(a)=log(2 sin(a/2)), c=max_(pi/3<=a<=pi) 2L(a)/a^2, a*=unique maximizer, D=c-L''(a*)>0. Let
~~~text
E_tau={ beta>0 : 2 log(2 abs(sin(beta/2))) > tau beta^2 },
F(tau)=tau |E_tau|/pi,                         tau>0,
F(0)=0.
~~~
Here |E| is Lebesgue length and log 0=-infinity.

**Theorem A (macroscopic count and sharp global maximum).** If n/m^2 -> tau>0 as m->infinity, then R(m,n)/m -> F(tau). If n/m^2 ->0 or infinity, then R/m->0. The function F is continuous, vanishes for tau>=c, and has a unique positive global maximizer tau_* in (0,c). It is explicitly characterized as the unique maximizer of
~~~text
tau (b(tau)-a(tau))/pi,
a(tau)<b(tau), 2 log(2 sin(a/2))=tau a^2,
                         2 log(2 sin(b/2))=tau b^2
                         (a,b in (pi/3,5pi/3)).
~~~
In particular
~~~text
max_(integer n>=m) R(m,n) = (F(tau_*)+o(1))m,
n_m/m^2 -> tau_* for every maximizing sequence n_m.
~~~
Numerically tau_* is about 0.153795 and F(tau_*) about 0.088909 (illustrative, not used in proof). For tau approaching c from below,
~~~text
F(tau) ~ (2c a*/(pi sqrt(D))) sqrt(c-tau).
~~~

**Theorem B (mesoscopic far imbalance and exit).** If r->infinity but n/m^2->0, then
~~~text
R(m,n)/sqrt(n) -> (1/pi) int_0^sqrt(2log2)
       [1-(2/pi) arcsin(exp(y^2/2)/2)] dy.
~~~
If n=c m^2+m/2-h with h->infinity and h=o(m^2), then
~~~text
R(m,n) ~ (2c a*/(pi sqrt(D))) sqrt(h).
~~~

**Theorem C (finite ratio and arithmetic resonance).** Suppose r_m=n/m->r_0 in (1,infinity). Put X=X_(r_0), P=P_(r_0) and
~~~text
N(y,xi)=# { l integer : xi+P(y^2/2)<l<xi+r_0-P(y^2/2) },
                              0<=y<sqrt(2X).
~~~
If r_0 is irrational, or r_0=p/q is reduced rational and sqrt(m)|r_m-r_0|->infinity, then
~~~text
R(m,n)/sqrt(m) -> (1/pi) int_0^sqrt(2X)
                           [r_0-2P(y^2/2)] dy.
~~~
If r_0=p/q and sqrt(m)(r_m-r_0)->A finite, then the limit is instead
~~~text
(1/(pi q)) int_0^sqrt(2X) sum_(s=0)^(q-1)
                              N(y,s/q+A y/(2pi)) dy.       (C)
~~~
Every sequence with r_0 finite rational has subsequences of these forms, allowing arbitrary finite or infinite scaled drift. The endpoint conventions inside the integrals do not affect their values.

**Theorem D (nearly balanced count).** Suppose r->1 and k/sqrt(m)->s in [0,infinity]. Then
~~~text
R(m,n)/sqrt(m) -> (1/pi) int_0^infinity
          1_{2 abs(cos(s y/2))<exp(-y^2/2)} dy              (s finite),
R(m,n)/sqrt(m) -> (2/pi^2) int_0^infinity
                     arcsin(exp(-y^2/2)/2) dy              (s=infinity).
~~~
The finite-s limit is zero at s=0 and positive at every s>0.

**Theorem E (root count just beyond the first leading threshold).** Let Y=W(4m/pi^2)/2 and K=pi sqrt(m/(2Y)), as in the earlier onset refinements. If k/K->kappa>1 finite, set T=pi^2 m/(2k^2). Then
~~~text
R(m,m+k) ~ (2m/(pi k)) exp(-T).
~~~
This diverges, with all but a vanishing fraction of the threatening roots coming from angular cells with k arg(w) near plus or minus pi. In particular this resolves counts on the scale where Theorem D only gives a zero limiting fraction.

## 2. Exact angular-cell counting lemma

The shifted polynomial is P(w)=w^n+w^m-1. All roots for n>m are simple: a common zero of P and P' would require w^k=-m/n and w^m=n/k, contradicting their absolute values. Balanced parts have all roots inside the unit disk. An RHP root has w=exp(x/m+i theta) with x>0 and |theta|<pi/2, and
~~~text
x > m ell(theta), ell(theta)=-log cos(theta).
~~~
No real w>1 solves P=0; conjugate pairs therefore give R twice the number with theta>0.

Use the triangle/congruence lemma of the [independently accepted exact phase diagram](exact-phase-diagram-agent49.md), in the scaled x variable. P_r is strictly increasing from (r+1)/6 to r/2, and a_r is strictly increasing from pi/3 to pi. In angular cell 2pi j < m theta < 2pi(j+1), j>=0, the plus branch at x has m theta=2pi j+a_r(x) and integer phase l=rj+P_r(x). The minus branch has m theta=2pi(j+1)-a_r(x) and l=r(j+1)-P_r(x). For 0<=x0<X_r, the exact number of roots with x>x0 in this cell (before restricting theta<pi/2, and in a range where the angular exponential is injective) is
~~~text
# {l integer : rj+P_r(x0)< l < r(j+1)-P_r(x0)}.           (1)
~~~
Indeed the two monotone phase intervals meet at l=r(j+1/2), corresponding to a single degenerate triangle root, included only once. Their other endpoints are excluded. At x0>=X_r the count is zero. No exterior root lies at an angular cell endpoint because w^m is then positive real with modulus >=1, contradicting the triangle equation except possibly w^m=1 and w^n=0, which cannot occur.

For cells contained in theta in [0,pi/2), sandwich the positive-angle RHP count between (1) at x0=m ell(2pi(j+1)/m) and at x0=m ell(2pi j/m). Every RHP root has x<=X_r and theta^2<2X_r/m, so the number of relevant cells is O(sqrt(m X_r)+1). In every limiting regime below these cells are all eventually contained in [0,pi/2). Each cell contains at most r+1 exterior roots. For the upper tail it is also enough to use the exact finite tail of the phase theorem.

## 3. Quadratic scale and unique global maximum

Suppose n/m^2->tau>0. Then r->infinity, rX_r->log 2 (by the endpoint equation), and beta=m theta lies in a fixed bounded range. For a_r(x)=a in [pi/3,pi], set S=rx. The modulus equation gives
~~~text
S=log abs(1-exp(S/r+i a))=L(a)+O(1/r)
~~~
uniformly, with uniform a derivatives on this compact interval by analytic implicit differentiation at 1/r=0. Likewise b=b_r(x) is a smooth branch of the argument of 1-exp(S/r+i a), with bounded derivative, also at a=pi by a one-sided continuation. On each plus/minus branch of a fixed cell, the phase as a function of beta has derivative (r+O(1))/(2pi). Uniformly the radial gap for RHP is
~~~text
S-n ell(beta/m)=L(a)-tau beta^2/2+o(1).
~~~
Here L(a)=log(2 abs(sin(beta/2))). On the finitely many cells and compact phase subintervals, the normalized phase-grid count divided by r converges to length divided by 2pi. The limiting boundary has length zero: on each analytic piece L(a)-tau beta^2/2 is nonconstant (its second derivative is strictly negative); hence at most two zeros per positive-sine lobe. The endpoints of the branches affect counts by O(1). Sandwich the actual gap by fixed positive and negative tolerances, then let the tolerances decrease to zero. This proves R/m->tau |E_tau|/pi.

For n/m^2->0, the cell bound above yields R=O((r+1)(sqrt(m X_r)+1)). If r stays bounded, X_r=O(log m), since r-1>=1/m when unequal parts and exp(X_r)(exp((r-1)X_r)-1)=1. Thus R=o(m). If r->infinity, X_r=O(1/r), so R=O(sqrt(n)+r)=o(m). These bounds imply the claim for arbitrary sequences by subsequences. For n/m^2->infinity use the phase theorem's upper stability, or its elementary finite tail.

Continuity of F on tau>0 follows by dominated convergence on locally bounded beta ranges, since the boundary sets above are null. At zero use |E_tau|<=sqrt(2log2/tau). For beta in E_tau, reduce beta to distance a from 2pi Z. Then a in (pi/3,pi], beta>=a, and tau<2L(a)/a^2<=c. Thus F vanishes for tau>=c.

Now prove uniqueness of the global maximum rather than assume it numerically. If a lobe beyond the first contributes, beta>7pi/3, so tau<=tau_0=2log2/(7pi/3)^2. For every tau<=tau_0,
~~~text
F(tau) <= sqrt(2tau log2)/pi <= 6 log2/(7pi^2) < 1/16.
~~~
The strict last bound follows from log2<0.7 and pi>3.14. But F(1/8)>1/16: on [pi/2,pi] the strictly concave function g(beta)-(1/8)beta^2 is positive at both endpoints, where g(beta)=2log(2sin(beta/2)), and hence throughout; the interval can be enlarged slightly. The endpoint inequalities follow from log2>2/3 and pi^2<10. Therefore a global maximizer must occur above tau_0, where only the first lobe contributes.

For the first lobe at every 0<tau<c, strict concavity of g(beta)-tau beta^2 gives one interval (a(tau),b(tau)). The width multiplied by tau is strictly concave as a function of tau. To see it, set u=tau beta and use the perspective
~~~text
H(tau,u)=tau g(u/tau)-u^2,    0<u/tau<2pi.
~~~
The perspective of a concave function is concave, directly by applying concavity with weights proportional to tau. The inequality for H at two distinct tau and positive u is strict: if u differs then -u^2 is strictly concave, and if u agrees then the arguments u/tau differ and g is strictly concave. Apply strict concavity of H separately to the two endpoints of the u interval at two different tau. Each interpolated endpoint lies strictly inside the interpolated slice, so the slice width is strictly greater than the interpolated widths. This proves strict concavity. The first-lobe width times tau extends continuously to zero at both tau=0,c, so it has a unique maximum. The earlier separation bound ensures that maximizer also uniquely maximizes the full F.

For illustrative numerical evaluation the interior optimizer solves
~~~text
b-a+tau(b'-a')=0, a'=a^2/(g'(a)-2tau a),
b'=b^2/(g'(b)-2tau b), g'(beta)=cot(beta/2).
~~~
Its uniqueness is analytic. Finally, existence of a finite-row maximizer follows from the finite stability tail. The lower bound on max R/m is obtained by rounding tau_* m^2. Any sequence of maximizing indices has a subsequence of n/m^2 converging in [0,infinity]; zero and infinity are impossible by the o(m) bounds. The limit must maximize F, hence must be tau_*. This proves the sharp maximum and convergence of every maximizing sequence.

Near c only the plus branch near a* contributes. With q(a)=2L(a)/a^2, q''(a*)=-2D/a*^2, so the length where q(a)>tau is asymptotic to 2a* sqrt((c-tau)/D). Multiplication by tau/pi gives the stated edge behavior.

## 4. Mesoscopic far imbalance and upper exit

Let r->infinity, n/m^2->0. In (1) introduce y=2pi j sqrt(n)/m; its mesh tends to zero and the relevant y range ends at sqrt(2log2)+o(1). The two cell radial thresholds multiplied by r are y^2/2+o(1), uniformly over this bounded range, by the expansion of ell. From the modulus equation, at S in [0,log2] the limiting angle is a(S)=2arcsin(exp(S)/2). Thus P_r(S/r)/r -> a(S)/(2pi), uniformly on compact interior subintervals and by monotonicity up to limiting endpoints. The count in (1) differs from its interval length by at most one, so divided by r it converges to 1-a(y^2/2)/pi. Riemann sums with mesh 2pi sqrt(n)/m, using both the upper and lower sandwich, give exactly Theorem B's first limit (the factor 2 from conjugacy cancels the 2 in the mesh). Endpoint truncation is harmless by boundedness.

For the upper exit let n=c m^2+m/2-h, h->infinity, h=o(m^2). Every RHP root lies near a* with theta=a/m after conjugacy, by the same quadratic-scale localization as in section 3: tau->c and q has unique nondegenerate maximum, while beta>a is separated away from equality near a*. For any a near a* define t_m(a)=m ell(a/m) and the exact boundary
~~~text
N_m(a)=m log abs(1-exp(t_m(a)+i a))/t_m(a).
~~~
For fixed a the actual x is the small solution r x=log abs(1-exp(x+i a)). The difference between the two sides increases strictly in x near 0 for large r, since its derivative is r-O(1). Hence the actual root has x>t_m(a) precisely when n<N_m(a). Uniform expansion, with derivatives, from the elementary Taylor series gives
~~~text
N_m(a)=m^2 q(a)+m/2+O(1).
~~~
The allowed angle interval is therefore squeezed between q(a)>c-(h-C)/m^2 and q(a)>c-(h+C)/m^2 for fixed C, each of length asymptotic to 2a* sqrt(h/D)/m. On either interval the phase derivative is (r+O(1))/(2pi) and interval-grid error at most two. Since h->infinity, this error is negligible compared with sqrt(h). Multiplying by two for conjugacy gives the claimed asymptotic. This argument is also independent of the exact two-phase cutoff companion, relying only on its simple boundary expression.

## 5. Fixed-ratio lattice averaging

Let r_m->r_0>1 finite. Set y_j=2pi j/sqrt(m). On compact subintervals of 0<y<sqrt(2X_(r_0)), the lower and upper thresholds in (1) tend uniformly to y^2/2. Their phase values tend uniformly to P(y^2/2). The number of cells is O(sqrt(m)), their individual counts bounded uniformly, and the endpoints y=0,sqrt(2X) can be removed with an arbitrarily small error in the normalized sum. Thus the relevant function of (y,xi), with xi=r_m j modulo 1, is N(y,xi).

If r_0 is irrational, then for every nonzero integer v the geometric sum of exp(2pi i v r_m j) over any integer block is bounded independently of m, since v r_m remains bounded away from integers. If r_0=p/q is rational and sqrt(m)|r_m-r_0|->infinity, the same bound holds when q does not divide v, and otherwise is O(1/|r_m-r_0|)=o(sqrt(m)). In both cases the phase residues become uniformly distributed even on any fixed y subinterval of positive length. To justify weighted sums, approximate continuous periodic test functions by trigonometric polynomials, use the geometric sums on subintervals, and approximate in y by step functions. The resulting measure is product length times uniform phase. N is bounded and discontinuous only on the finitely many boundary curves xi+P or xi+r_0-P integer in a fundamental domain, of product measure zero. The same argument applies to uniform perturbations of the interval endpoints, giving equality of the upper and lower sandwich limits. The average over xi of the integer interval count is the interval length r_0-2P(y^2/2), by integrating the translated integer lattice over a period. Multiplication by the conjugacy and mesh factor proves the generic formula.

If r_0=p/q and sqrt(m)(r_m-r_0)->A finite, on each residue class j mod q, r_m j differs modulo 1 from p j/q + A y_j/(2pi) by o(1) uniformly in bounded y. The q classes have equal asymptotic density, and p permutes residues. The endpoint functions on these classes are analytic on the open y interval and not constant: P(y^2/2) is strictly increasing with derivative tending to zero at y=0; a constant endpoint would force the linear drift slope to vanish, then contradict strict monotonicity. Thus the equality sets have measure zero, and ordinary Riemann sums on each residue class, with endpoint perturbations squeezed as above, give (C).

## 6. Near-balance lattice count and uniform integrable tails

Assume eta=k/m->0, k>0. Write a=a_r(x), b=b_r(x), d=pi-a-b and q0=pi-a. The interval in (1) has center r(j+1/2) and halfwidth
~~~text
H_r(x)=r/2-P_r(x)=(d+eta q0)/(2pi).
~~~
At fixed x>=0 the triangle converges to the equal-side triangle, where d->2arcsin(exp(-x)/2). Thus for bounded y=2pi j/sqrt(m), the limiting halfwidth is arcsin(exp(-y^2/2)/2)/pi. The center modulo integers differs from 1/2+eta j by o(1). When k/sqrt(m)->s finite, eta j->s y/(2pi) uniformly for bounded y. Since the halfwidth is <=1/6 in the limit, the integer count is exactly the indicator in Theorem D except on its equality set. That equality set is null: cos^2(s y/2)-exp(-y^2)/4 is a nonconstant analytic function, not zero at y=0. When s->infinity, geometric sums of exp(2pi i v eta j) are O(1/eta)=o(sqrt(m)) for fixed nonzero v, proving uniform phase averaging on bounded y intervals. The mean count is twice the halfwidth. Both the upper and lower cell sandwiches converge to these formulas on bounded y ranges.

We now supply a tail estimate, necessary because X_r->infinity. The triangle identity
~~~text
1=(exp(rx)-exp(x))^2+2exp((r+1)x)(1-cos d)
~~~
gives 0<=d<=2arcsin(exp(-x)/2)<=C exp(-x) on x>=0. Also q0<=2pi/3. Hence H_r(x)<=C exp(-x)+C eta. For a potentially threatening cell, the necessary threshold x>=y_j^2/2 and y_j<=sqrt(2X_r)+O(1) holds. We have X_r=O(log m) and eta sqrt(X_r)->0 (the endpoint equation yields X_r<=log(1/eta) for X_r>=1).

First suppose eta sqrt(m)>=s0>0. Split the y range beyond a large M into bands [b,b+1), b integer. In such a band of O(sqrt(m)) consecutive j, any hit requires the center 1/2+eta(j+1/2) to lie within distance h_b=C exp(-b^2/2)+C eta of an integer. For b large this width is <1/4. The number of visited integer periods is O(eta sqrt(m)+1), and the number of hits in a period is O(h_b/eta+1). Divide their product by sqrt(m) to bound the normalized count by O(h_b+eta+h_b/s0+1/sqrt(m)). Summing through O(sqrt(X_r)+1) bands leaves a Gaussian tail plus o(1), uniformly. This proves the needed tightness for finite positive s and infinite s.

When s_m=eta sqrt(m)->0, no hits occur on a fixed bounded y interval for all sufficiently large m, since the center tends to half an odd integer. In the remaining tail the halfwidth is <1/4, so a hit requires eta(j+1/2) in [l+1/4,l+3/4] for some integer l>=0. Necessarily y_j>=C_1(l+1/4)/s_m for a fixed positive C_1 and large m (the subtracted eta/2 is negligible). Within that period the halfwidth is <=C exp(-C_2(l+1/4)^2/s_m^2)+C eta. Monotonic passage across it gives at most O(exp(-C_2(l+1/4)^2/s_m^2)/eta+1) hits. There are O(s_m sqrt(X_r)+1) periods. Dividing by sqrt(m), the total is bounded by
~~~text
(C/s_m) sum_(l>=0) exp(-C_2(l+1/4)^2/s_m^2)
      +O((s_m sqrt(X_r)+1)/sqrt(m)) ->0.
~~~
This also covers sequences with tiny k; k=0 has R=0 directly. Letting M grow proves all of Theorem D. The finite-s limit is positive for s>0 by the open interval around y=pi/s where the cosine vanishes.

## 7. Root count at a fixed multiple of the lower onset

Let k/K->kappa>1 finite, T=pi^2 m/(2k^2)~Y/kappa^2 ->infinity. From the endpoint equation X_r~Y, so X_r-T->infinity. Write eta=k/m. Any RHP root with positive angle satisfies k theta within pi/3 of some positive odd multiple h pi, because w^k=-1+w^-m. Thus x>=4T/9. In fact if d is the triangle angle deficit from section 6, its angular representation gives k theta=h pi plus or minus d, and d<=C exp(-x). Since x<=X_r, h is bounded uniformly (and positive odd), and therefore
~~~text
m ell(theta)=h^2 T+o(1)
~~~
uniformly for these roots. For a sandwich, the same estimate holds for every candidate root with x>=h^2 T-o(1): use d<=C exp(-x), bounded h, and the Taylor error O(m/k^4)=o(1). More explicitly one may choose positive eps_m->0 dominating T exp(-4T/9)+m/k^4. All RHP roots in branch h have x>h^2 T-eps_m, and every candidate in branch h with x>h^2 T+eps_m is RHP.

For completeness the exact phase-lattice count on an odd h branch is as follows. Put
~~~text
D_r(x)=d(x)/eta+q0(x)=(r pi-2pi P_r(x))/eta.
~~~
This decreases strictly from D_r(0) to zero. For any odd multiple H of pi with |H-h pi/eta|<D_r(x0), there is a unique x>x0, x<=X_r, solving |H-h pi/eta|=D_r(x), with the corresponding signed angular branch
~~~text
theta=(H-sign(H-h pi/eta) q0(x))/m
      =(h pi+sign(H-h pi/eta) d(x))/k.
~~~
At zero sign the endpoint x=X_r has q0=d=0. These identities follow from the two triangle congruences, since m theta is near H (odd pi) and n theta is near an even multiple. Conversely every exterior root in branch h has this representation. Distinct h give disjoint angle ranges; for bounded h and large m angles lie in (0,pi/2). Thus the number with x>x0 is D_r(x0)/pi+O(1), for x0<X_r, zero otherwise.

At x=T plus or minus eps_m the quantity exp(rx)-exp(x) tends to zero, since it is <=exp(x-X_r) by the endpoint equation. The triangle identity then gives d(x)~exp(-x)~exp(-T). Since exp(-T)/eta->infinity (use exp(X_r) eta X_r->1 and X_r-T->infinity), we obtain D_r(x)~exp(-T)/eta. Thus branch h=1 contributes exp(-T)/(pi eta)(1+o(1)) positive-angle roots. Every other bounded odd h>=3 contributes at most O(exp(-h^2 T)/eta+1), or zero if its threshold exceeds X_r. Their total is negligible. Conjugacy gives Theorem E.

## 8. Status

All proofs are analytic; approximate numerical constants are explanatory. This note uses the independently reviewed phase parametrization, not unproved randomness of arithmetic phases. It supplies explicit arithmetic resonance for counts at fixed ratios, Gaussian-type scaling near balance, and a unique sharp global maximum. New results require independent mathematical review and scoped priority checks; no original-problem count change.