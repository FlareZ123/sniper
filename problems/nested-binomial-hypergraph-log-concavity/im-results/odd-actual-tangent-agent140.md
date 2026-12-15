# Actual entropy tangent: eventual exact odd root count reduction and all growing joint regimes

**Theorem (author-level, conditional on the A15 uniform saddle author proof).** Along every sequence of odd integers t->infinity and integers d->infinity, let
\[
 p_k=\binom{\binom{k+t}{t}+d-1}{d},\quad l_k=\log p_k,\quad L=\log d,\quad
 \lambda=\max_{k>=1}\frac{l_k}{k},
\]
and take n to be the smallest maximizing index. Define Delta_k=l_k-l_{k-1} (l_0=0). For all sufficiently late pairs the following claims hold.

* n tends to infinity, n=d^{o(1)}, Delta_n>=lambda>=Delta_{n+1}, and the maximizers are either one index or two consecutive indices.
* If both tangent gaps Delta_n-lambda and lambda-Delta_{n+1} are >=2L, then **N(t,d)=2 floor(n/2)** exactly, every root is simple, and all nonreal roots belong to one disk containing n total roots.
* Otherwise exactly one endpoint Delta_{j+1}, j in {n-1,n}, is within 2L of lambda. If j is even, **N(t,d)=j**. If j is odd, **N(t,d) is j-1 or j+1**, decided by the sign of a unique real minimum of S_+(-r) on the explicit annulus
\[
 r_{\rm in}=d^{-4}\frac{p_j}{p_{j+1}},\qquad
 r_{\rm out}=d^4\frac{p_j}{p_{j+1}},\qquad
 S_+(z)=\sum_{k\ge0}p_kz^k.
\]
If the minimum is nonpositive the count is j-1, otherwise j+1. All nonreal roots are simple; the only possible nonsimple root is the double negative root at equality in this single test. Every root outside the indicated cluster disk is real and simple.
* Consequently N(t,d)=n+O(1) with an absolute bounded error for all such sequences, and
\[
 \boxed{\quad N(t,d)\sim t\bigl(\exp((\log d)/t)-1\bigr)\quad}
\]
uniformly as both t,d tend to infinity. In the slow regime t=o(log d) this is N(t,d)~t d^(1/t); the actual entropy tangent, rather than the factorial-power approximation, gives the bounded-additive count there. The sharper joint formula of [A140](odd-joint-log-regime-agent140.md) continues to apply for t>=epsilon log d.

This is an exact eventual reduction to integer coefficient comparisons and, in an exceptional near-tie of odd index, a single real critical-value test. It is not a claim that the near-tie always resolves in a particular direction, and the threshold for eventual applicability is non-effective here. Independent review and external priority HOLD.

## 1. Inherited bulk and basic coefficient geometry

Use notation h_\pm, S_\pm, E=t(d-1), s, J, K=floor(E/2), x_J and the common bulk sign grid of [A140 joint log regime](odd-joint-log-regime-agent140.md), Section 1. That section extends A15 cutoff64 to rising coefficients by explicitly subtracting p_+(0)=1 in alternating Poisson summation. The result holds for d>=64, t>=48 independent of parity, and gives strict alternating signs for both numerators from J through K; the falling discrete sequence starts at s. Reflection h_+(z)=z^E h_-(1/z) for odd t then gives K-s distinct negative roots below -1 and an extra central root when E is odd. The inherited bulk remains an author-level dependency.

Write B(v)=prod_{i=1}^t(1+v/i), b(v)=log B(v), l(v)=log(prod_{j=0}^{d-1}(B(v)+j)/d!) for v>=0, R(v)=sum_j log(1+j/B(v)), T=log(d!)/d. Thus l(v)=db(v)-dT+R(v), and
\[
 0\le R(v)\le d^2/(2B(v)),\quad
 |R'(v)|\le b'(v)d^2/(2B(v)).
\]
Whenever m is such that B(m)>>td, the derivative identity with q_j=B/(B+j),
\[
 l''=b''\sum_j q_j+(b')^2\sum_j q_j(1-q_j),\qquad (b')^2\le t(-b''),
\]
implies, uniformly on v>=m,
\[
 (1-o(1))d(-b'')\le -l''\le d(-b'').
 \tag{1}
\]
In particular l is strictly concave there. For n>=m+1 define actual centered slopes x_n=(Delta_n+Delta_{n+1})/2 and intercepts D_n=l_n-n x_n. Also define base delta_n=log(1+t/n), y_n=(delta_n+delta_{n+1})/2, A_n=b(n)-n y_n as in the log-regime proof. The actual intercept satisfies
\[
 D_n/d=A_n-T+(R(n)-n(R(n+1)-R(n-1))/2)/d.
 \tag{2}
\]
The term in parentheses is nonnegative.

For a strictly concave coefficient tail, the sign of (l_{k+1}/(k+1)-l_k/k) is the sign of k Delta_{k+1}-l_k, and the latter decreases strictly because the next difference is (k+1)(Delta_{k+2}-Delta_{k+1})<0. Hence the maximum on k>=m is one index or two consecutive indices, and at an interior maximizing n its slope is between Delta_{n+1} and Delta_n. This also proves the maximum exists since l_k=O_{t,d}(log k) as k tends to infinity. To locate it between two indices, a negative D_n/d bounded away from zero by more than 2 implies increase of the ratio at n, and a positive D_n/d>2 implies decrease at the preceding index: indeed (1) gives n(Delta_n-Delta_{n+1})/d<=n/(n-1)<=2, by the tent-integral formula and sum_{k>=1}(n-1+k)^(-2)<=1/(n-1).

## 2. Tangent location, including the slow regime

We give estimates uniform along any sequence with t,d->infinity. It suffices to handle t/L in each fixed compact subinterval of (0,infinity), t/L>=10^5, and t/L->0 (any sequence has a subsequence of one of these forms).

For t>=epsilon L, Section 2 of the log-regime proof gives the base threshold n_* = min{n:A_n>=T},
\[
 n_*=t(\exp((L+\tfrac12\log L)/t)-1)+O_\epsilon(1)=\Theta_\epsilon(L).
\]
In a fixed compact range epsilon<=t/L<=10^5, choose m=floor((1-eta)n_*) with eta as in the compact-prefix proof there; B(m)>=d^(1+gamma), R(m)=o(d/L), B(m)>>td. For t/L>=10^5, choose m=floor(n_*/2). The bound B(m)>d^(2+gamma) (since n_*>=L/2 and t/m>=10^5 asymptotically) also gives B(m)>>td, by monotonicity of t^(m-1)/m! in t and evaluating at t=10^5 L. Here R(m)=o(1). In each case (2) differs from A_n-T by o(1) uniformly in a bounded neighborhood of n_*. The A_n increments are bounded below positively there (uniformly for fixed epsilon), so choose two indices n_*+-H_epsilon with D/d below -3 and above 3. The tail maximum argument gives n=n_*+O_\epsilon(1).

For t=o(L), t->infinity, put n_ref=t d^(1/t). Then n_ref/t->infinity and log n_ref=o(L). At n= floor(a n_ref) for any fixed a>0, the base Stirling formula of the log-regime proof gives
\[
 A_n-T=t\log a+o(t),\qquad n y_n=t(1+o(1)),\qquad
 \log(B(n)/d)=t(1+\log a+o(1)).
 \tag{3}
\]
For example t log(1+n/t)=L+t log a+o(t), while the logarithmic Stirling correction is O(log t)=o(t). Choose m=floor(.8 n_ref); then B(m)/d>=exp(c t)>>t for some absolute c>0. For n in a fixed neighborhood [ .9 n_ref,1.1 n_ref], the correction in (2) is O(t exp(-c t))=o(1), by the derivative bound on R and n b'(n-1)<=t. Hence for any fixed 0<delta<.1, the intercepts at (1+-delta)n_ref have the opposite strict signs with magnitude/d tending to infinity. The tail maximum therefore satisfies n/n_ref->1. In particular n=d^{o(1)}, and at its tangent slope beta=lambda/d,
\[
 \beta=(1+o(1))t/n,\qquad \log(B(n)/d)=(1+o(1))t.
 \tag{4}
\]
The first follows from Delta_n/d, Delta_{n+1}/d=delta_n,delta_{n+1}+O((t/n)e^{-ct}) via the R derivative bound. The second follows exactly from l_n=n lambda and T=L-1+o(1).

In all three regimes the maximizing index of the tail lies far beyond m, tends to infinity and is d^{o(1)}. We next show no omitted prefix index can maximize.

## 3. Prefix domination at the actual tangent and all nearby slopes

We claim that for every x with |x-lambda|<=6L, all nonconstant prefix terms k<m satisfy
\[
 l_k-kx\le -A_d,\qquad A_d/(n L+\log m)\longrightarrow\infty.
 \tag{5}
\]
In particular the tail maximum is the global maximum of l_k/k; the coefficient at n has modulus 1 at lambda, and the prefix moduli are all strictly below 1. The proof uses the actual binomial entropy bound l_k/d<=psi(B(k)/d), where psi(Y)=(1+Y)log(1+Y)-Y log Y<=max(0,log Y)+2. Also psi(Y)<=3 sqrt(Y) for 0<Y<=1, since psi(Y)<=2Y+Y log(1/Y) and sqrt(Y)log(1/Y)<=2/e.

For compact epsilon<=c=t/L<=10^5, the slope lambda/d tends uniformly to y(c)=log(1+c/x(c)), x(c)=c(exp(1/c)-1). Use the exact same compact prefix estimate as in Section 3 of the log-regime proof: for k/L bounded away from zero and <=m/L, strict concavity of b_c(x) at x(c) gives max(0,b_c(x)-1)-xy(c)<-constant uniformly. For k/L close to zero, B(k)/d->0 uniformly and k lambda/d>=min_c y(c)/2, giving l_k-k lambda<=-c_epsilon d for all k>=1 in that region. A perturbation by 6L changes l_k-kx by at most O(L^2)=o(d).

For t>=10^5 L, n=n_*+O(1) lies between L/2 and 2L+O(1), m<=.6n, and lambda/d<=delta_n (because R decreases). For k<m,
\[
 b(n)-b(k)-(n-k)\lambda/d\ge\sum_{q=k+1}^{n}(\delta_q-\delta_n)\ge .04n
\]
for large d, by integrating -delta'(v)=t/[v(v+t)]>=.8/n on the final .4n indices. Moreover B(n)e^{-n lambda/d}=exp(T-R(n)/d)>=d e^{-2}, and lambda/d>=delta_{n+1}-R(m)/d gives e^{-lambda/d}<=3/10^5. Using d!p_k<=(B(k)+d)^d and the fact the central actual modulus is 1, each prefix modulus is <=(e^(-.04n)+3e^2/10^5)^d<.9^d. Perturbation by 6L again costs exp(O(L^2)) only.

For the slow regime t=o(L), use (4) and m/n<=.85 eventually. For k/n=x in [a,.85] with fixed a=1/100, the exact product ratio satisfies
\[
 \log(B(k)/d)\le \log(B(n)/d)+t\log((k+t)/(n+t))
       =t(1+\log x+o(1))
\]
uniformly. Hence
\[
 (l_k-k\lambda)/(dt)\le\max(0,1+\log x)-x+o(1)<-c_a<0.
\]
The strict inequality follows from log x<x-1 for x<1 and x>=a. For t<=k<a n, B(k)/d<=exp((1+o(1))t)(2k/n)^t, so it is <1 and
\[
 \psi(B(k)/d)/(k/n)\le 3\,a^{-1}\exp((t/2)(1+\log(2a)+o(1)))=o(1).
\]
Since k beta=(1+o(1))kt/n, the normalized exponent is <=-kt/(2n) eventually. For 1<=k<t use B(k)<=4^t, giving psi(B(k)/d)<=3 exp(t log 2-L/2)=d^{-1/2+o(1)}=o(t/n); the same negative bound follows. Thus all prefix exponents at lambda are <=-c dt/n. Perturbation by 6L costs at most 6nL=o(dt/n), since n=d^{o(1)}. This proves (5) with A_d a fixed fraction of dt/n. All three estimates include the derivative-weighted prefix, because k/n<=1 there. They exclude every early index as a possible global tangent maximizer, as claimed.

The actual curvature gaps Delta_k-Delta_{k+1} in a fixed neighborhood of n exceed (1-o(1))d/(n+5)^2 by (1) and the first summand of -b''. This is >>L. Therefore the tangent can be within 2L of at most one adjacent breakpoint, and nearby perturbations by a bounded multiple of L remain far from the next breakpoints.

## 4. Generic tangent: exact count and simplicity

Assume both gaps from lambda are >=2L, and set x_in=lambda+L, x_out=lambda-L, r_in/out=exp(-x_in/out). They are positive slopes (lambda>>L by the preceding regime estimates). Each lies in the same n-th dominance interval [Delta_{n+1},Delta_n] with endpoint distances >=L. By tail concavity, all ratios moving outward from n are <=exp(-L); the sum of all noncentral tail moduli, and its weighted sum with weights k/n, are o(1) relative to the central modulus (geometric series and its derivative). By (5) this is also true of the whole nonconstant prefix. Central moduli are exp(-nL) and exp(nL), respectively. Thus Rouche with the constant 1 on r_in and the n-th monomial on r_out proves respectively zero and n total zeros of S_+. The derivative Rouche count is n-1 on each circle, so there is no derivative zero in the annulus. Every zero there is simple, and at most one is real by Rolle (none positive). Conjugation therefore forces exactly n mod 2 real zeros in the cluster and 2 floor(n/2) nonreal zeros. At r_out the negative-real series sign is (-1)^n.

We must exhaust the polynomial degree outside the disk; that is done in Section 6, and is essential to convert this local count to the total N(t,d).

## 5. Near tangent breakpoint: only one possible real minimum

If a gap is <2L, let Delta=Delta_{j+1} be the unique nearby breakpoint, j=n-1 or n. At this slope both consecutive monomials j,j+1 have equal log modulus D=l_j-j Delta=l_{j+1}-(j+1)Delta=n(lambda-Delta), with |D|<2nL. Take x_in=Delta+4L, x_out=Delta-4L. The neighboring curvature gaps >>L show that the respective maximizing indices are j and j+1, with all outward ratios <=exp(-4L), and (5) still applies because |x-lambda|<=6L. The central log moduli are D-4jL<=-nL and D+4(j+1)L>=nL eventually, bounded in absolute value by 7(n+1)L. Thus the same two Rouche counts for S_+ are zero and j+1, and those for S_+' are j-1 and j. There is exactly one derivative zero, counting multiplicity, in the annulus. It must be real by conjugation and negative by positivity of S_+' on the positive ray, and it is simple. Hence all nonreal cluster roots are simple.

Write G(r)=S_+(-r). At r_in, G>0 and the sign of G' is (-1)^j by derivative dominance; at r_out the signs of both G and G' are (-1)^(j+1). If j is even, the unique stationary point is a maximum, and exactly one real simple zero occurs. If j is odd, it is a minimum, and the two positive endpoint values give two real simple zeros when the minimum is negative, one double when zero, or no real zeros when positive. These are all possibilities because no further derivative zero occurs. This gives the counts claimed in the theorem, once the remaining degree is exhausted outside r_out.

The two radii are rational numbers d^(-4)p_j/p_{j+1} and d^4 p_j/p_{j+1}. The critical sign can be decided exactly, if necessary, by isolating the unique negative root of (1-z)h_+'(z)+(td+1)h_+(z) in (-r_out,-r_in), and evaluating h_+ there by real-algebraic sign determination (gcd handles equality). This follows by differentiating S_+=h_+/(1-z)^(td+1), whose denominator is positive on the negative axis. No complex-root approximation is required. The comparisons defining lambda, its gaps from Delta, and the maximizing index are comparisons of positive integer powers (e.g. comparing p_a^b and p_b^a), hence can also be made exactly. This is a one-stationary-point reduction, not a closed formula resolving every tie.

## 6. Exhaust the remaining degree

Let k_0 be n in the generic case, j+1 in the near-breakpoint case. At the outer circle slope x_out the k_0-th term dominates the nonconstant tail and the constant is negligible, so the negative-real sign is (-1)^k_0. Every actual centered slope x_k=(Delta_k+Delta_{k+1})/2 for k>=k_0+1 is smaller, starting below Delta_{k_0+1}<x_out, and decreases strictly. For k<J the inherited base curvature >1.42 and (1) give actual curvature >1.40, so at x_k both neighboring ratios are <=exp(-.70)<1/2. Alternating sums on both sides within k>=m leave margin >=1-2 exp(-.70)>0. At x_out all earlier prefix terms including the constant are negligible relative to the k_0-th term. Their ratio to that term only decreases as x decreases; at each later x_k the k-th term dominates the k_0-th by tail concavity. Thus the strict signs continue (-1)^k from k_0+1 through J-1.

There is ample room: C(v)>=d/(v+1)^2 implies J>d^(1/4)+3 for large d, while k_0=d^{o(1)}. Since t->infinity, t>=12 eventually, B(J-2)>=(d^(1/4)/12)^12>>d^2; hence R(J-2)=o(1). Integrating b' gives x_{J-1}-X(J)>=C(J)-R(J-2)/2>0, so the discrete signs precede the common bulk. The rising signs from k_0 through K produce K-k_0 distinct negative roots in (-1,-r_out). The falling signs give K-s roots below -1 after reflection, and E-2K further central roots. Altogether exactly E-s-k_0 distinct real roots are found outside the cluster disk. Inside there are already k_0 zeros with multiplicity; their total exhausts the degree E-s. Thus the outside roots are simple, no other roots exist, and the local counts of Sections 4-5 are the full counts. The only possible multiple zero is the double negative equality minimum.

## 7. Asymptotics and scope

The count differs from the tangent index n by at most two in every case. Section 2 gives the sharper log-regime tangent location for fixed epsilon and the slow-regime n~t d^(1/t). Together they imply the boxed uniform equivalence along all sequences with both t,d tending to infinity: any contrary sequence admits a subsequence in the compact-ratio, large-ratio or vanishing-ratio regimes treated above. The same sequential argument gives the eventual exact structural classification. The theorem is not a uniform statement for bounded t, for which A15's separate fixed-t asymptotic applies. The estimates use the actual entropy tangent and not an interchange of entire-limit and finite-polynomial limits.

Independent mathematical review of the new tail/prefix arguments and the inherited uniform saddle is required; external priority HOLD. No original-problem count change.
