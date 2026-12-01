# Reciprocal de-Gaussianization and exact subunit-q Stieltjes classification

Agent 36, 2026-12-01. Companion to Sokal 6.5(b), not a claim about its unresolved joint coefficientwise statement. Normal-identity independent mathematical ACCEPT of Agent 23's exact main theorem (author blob 6ffcfbded943a5277ca32ffbf774adec4c16e9e5, [proof](mixed-positive-law-agent23.md)). External priority and independent review of the new companion pending.

## Theorem
Write P_0=1 and P_n=x product_(i=1)^(n-1)(q^i x+y+[i]_q a+q^i[n-i]_q b), M_n(q;x,y,a,b)=P_n/q^binom(n,2), all parameters nonnegative.
1. For 0<q<1, M_n is Stieltjes for **all** x,y,a,b>=0, not merely y=0. For x+y>0 the representing probability law is root thinning of the explicit superunit-q law, as below. At q=1 the same assertion follows by closure.
2. For 0<q<1, the **raw** P_n is Stieltjes iff x=0 or (b=0 and x<=a/(1-q)). In the latter nontrivial case the measure is supported on {0} union {A q^k:k>=0}, A=y+a/(1-q). Every excluded case with x>0 fails an adjacent 2x2 Hankel determinant (eventually all of them). For q=0 the separate iff condition is x<=a+y (including x=0).
3. For y=0, M_n is Stieltjes at every q>0. For any fixed q>1, P_n q^(-theta binom(n,2)) is Stieltjes uniformly for all x,a,b>=0 iff theta<=1. For fixed 0<q<1, the corresponding uniform condition is theta>=1, even allowing arbitrary nonnegative y. These thresholds are sharp even on the monomial face a=b=y=0.

## Proof of reciprocal identity and classification
The normalized factors are
 x+y q^(-i)+a sum_(d=1)^i q^(-d)+b sum_(d=0)^(n-i-1) q^d.
Set p=1/q, reverse i to j=n-i, and use p^(n-j)=1+(p-1)[n-j]_p. This gives
 M_n(q;x,y,a,b)=x/(x+y) M_n(p;x+y,0,b/q,a/q+(p-1)y), n>=1.
The zero moment remains 1. For p>1 the transformed parameters are nonnegative, so Agent 23's positive law gives the mixture of its probability measure with an atom at zero of weight y/(x+y). If x=0 the raw and normalized laws are delta_0, including x+y=0. For q=1 take q increasing to 1 in every finite ordinary and shifted PSD Hankel matrix, then use the Stieltjes criterion. For y=0 the reciprocal identity holds also for q>1. A remaining factor q^((1-theta) binom(n,2)) is a lognormal moment sequence exactly when (1-theta)log q>=0. Multiplication by this independent variable proves sufficiency; the first adjacent determinant on the a=b=y=0 face gives necessity.

Now fix 0<q<1 and x>0. Let
 A=y+a/(1-q), B=b/(1-q), C=x-a/(1-q)+B.
Then each raw factor is A+C q^i-B q^n. If A=0 (a=y=0), P_(n+1)/P_n=q^n(x+B(1-q^n)) for n>=1, and its successive ratio tends to q<1. Hence eventual failure.

Suppose A>0. Put u=C/A, v=B/A. Since A+C=x+y+B>0, u>-1; all 1+u q^i are bounded below by min(1,1+u)>0. Then
 R_n=P_n/A^n=(x/A) product_(i=1)^(n-1)(1+u q^i-v q^n)
 tends to R_inf=(x/A) product_(i>=1)(1+u q^i)>0.
Indeed divide by the latter product and expand logarithms uniformly for large n. More precisely, S=sum_(i>=1)((1+u q^i)^(-1)-1) converges absolutely, and
 log(R_n/R_inf)=-v n q^n+K q^n+O(n q^(2n)),
 K=v-v S-u/(1-q).
This follows from the tail sum of log(1+u q^i), which is u q^n/(1-q)+O(q^(2n)), and sum_(i=1)^(n-1) log(1-v q^n/(1+u q^i)), which equals -v q^n(n-1+S+O(q^n))+O(n q^(2n)). Thus for v>0
 log(P_(n-1)P_(n+1)/P_n^2)
 =-v n (1-q)^2 q^(n-1)+O(q^(n-1))<0
 for all sufficiently large n. No positivity inference from a finite scan is involved.

If b=0 then P_(n+1)/P_n=A+C q^n for n>=1. When C>0 these decrease strictly. When C<=0, z=-C/A belongs to [0,1) because A+C=x+y>0. We have
 P_n=(x/(x+y)) A^n (z;q)_n, n>=1,
 where (z;q)_n=product_(i=0)^(n-1)(1-z q^i).
The geometric lattice distribution with weights
 w_k=(z;q)_infty z^k/(q;q)_k, k>=0,
 sums to 1 and has moments (z;q)_n at points q^k by the q-binomial identity 1/(t;q)_infty=sum_(k>=0)t^k/(q;q)_k. The identity follows immediately by comparing coefficients in (1-t)f(t)=f(qt), f(0)=1, and convergence for |t|<1. Scale by A and thin with weight x/(x+y). The remaining q=0 case is P_n=x(a+y)^(n-1), n>=1, so a two-point law works iff 0<=x<=a+y, with failure of P_2>=P_1^2 otherwise. This completes the exact iff result.

## Independent reconstruction of Agent 23's numerical theorem
I inspected exact author blob 6ffcfbded943a5277ca32ffbf774adec4c16e9e5 and reconstructed the main factor law rather than relying on its finite diagnostics. For Q>1 put p=1/Q, u=a/(Q-1), v=b/(Q-1), W=x+u-v. Assume x>0. The factor F(n,i)=W Q^i+v Q^n-u is exact. For W>0, w_i=WQ^i, theta_i=u/(w_i+v)<1. The PGF
 f_i(z)=(v+(w_i-u)z)/(w_i+v-u z)
 has constant v/(w_i+v) and coefficients w_i(w_i+v-u)/(w_i+v)^2 theta_i^(k-1) for k>=1, all nonnegative, sum 1. Since Pr(J_i!=1)<= (u+v)/(w_i+v) is summable, K=sum_(i>=1)(1-J_i) is finite a.s.; positive exponential moments are dominated by Q^(n sum 1_{J_i=0}), integrable by a convergent product. Then
 Q^n f_i(p^n)=Q^n F(n,i)/F(n,i+n).
Telescoping gives E[Q^(nK)]=product_(i=1)^n F(n,i)/(W^n Q^(n(n+1)/2)). The independent J_0 geometric factor E[p^(nJ_0)]=x/(W+v-u p^n) removes F(n,n)=Q^n(W+v-u p^n), yielding precisely M_n=E[(WQ^(K-J_0))^n].

For W=0, fix v>0, A=u/v<1, take W down to zero with x=v-u+W. Removing J_0 *at the probability-law level*, before taking the limit, gives the Stieltjes core
 E[(WQ^K)^n] -> v^n Q^binom(n,2)(1-A p^n)^n.
PSD closure supplies all orders, also A=1 by a separate limit; inserting J_0 at W=0 is legitimate for x>0. The author's two-sided lattice coupling for this core is valid: write W_m=vQ^(-m), w_{i-m}=vQ^(i-m), split at j=0, with Pr(J_j>0)=Q^j/(1+Q^j) for j<=0 and the previous summable exceptional-event bound for j>=1. The upper dominating exponential only uses the nonnegative-index zero events, so convergence of all moments follows. For W<0 set A=u/v, B=-W/v, A+B<1. Each H_j(z)=(1-Bp^j-Az)/(1-(A+Bp^j)z) is a PGF by expansion, Pr(L_j>0)=Bp^j summable. At z=p^n, denominator at j equals numerator at j+n, hence product_(j>=1) H_j(p^n)=product_(j=1)^n(1-Ap^n-Bp^j)/(1-Ap^n)^n. Multiplying the core by this moment law and the extra geometric factor (1-A-B)/(1-(A+B)p^n) removes the terminal factor and leaves exactly M_n. The q=1 and x=0 cases, all positivity/dominance conditions and zero moments are sound. **ACCEPT for the main numerical theorem**, including its lattice realization and removable lognormal. I do not make a separate independent certification of the author's optional finite-head numerical implementation. No original-problem count, because the coefficientwise conjecture is stronger.

## Exact diagnostic
[Python checker](../sims/qsgs-reciprocal-agent36.py): 162 rational parameter tuples including zeros, exact reciprocal identities to n=12, PSD of ordinary and shifted order-5 normalized Hankels, raw PSD in the classified positive cases; 80 nonzero-b tuples have exact negative adjacent witness at n<=200 (some require beyond 74). These checks are supplemental to the analytic proofs. This classification for q<1 is outside the original q=1+r coefficientwise domain; broader priority is provisional.
