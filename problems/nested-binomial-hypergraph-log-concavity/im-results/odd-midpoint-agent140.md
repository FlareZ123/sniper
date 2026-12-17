# Complete middle-d unbounded odd root counts and entire limit: d=11,...,63

**Theorem (author-level, conditional on A15 midpoint-quadrature saddle author proof).** For the 53 fixed dimensions 11<=d<=63, the odd shifted polynomial has exactly two nonreal roots when d<=23, exactly four when d>=24, and all roots simple, for every odd t with t+1>=N_0(d) in the following table. In particular the entire-limit count is **N_d=2 for 11<=d<=23, N_d=4 for 24<=d<=63**, with multiplicity. Combined with earlier d=3,...,10 results, this locates the first transition at d=24 in the entire family. The finite complements are now fully classified: [complete odd middle-d table](odd-midpoint-finite-agent140.md), all 2367 cases exact local PASS.

| d | N0=t+1 |
|---|---:|
|11|193|
|12|101|
|13|91|
|14|81|
|15|79|
|16|51|
|17|39|
|18|34|
|19|36|
|20|43|
|21|60|
|22|97|
|23|237|
|24,...,59|2d-2|
|60|134|
|61|169|
|62|228|
|63|345|

The exact rational scalar checker [odd_midpoint_edge140.py](../sims/odd_midpoint_edge140.py), blob 4b06b077fa2476c4c31ee22a1d23702fe38df679, passes all 53 rows locally, using only integer and rational arithmetic. The monotone bounds certify the entire continuous parameter tail, not sampled integer t. Push-triggered hosted replay [run 49540729345](https://github.com/FlareZ123/sniper/actions/runs/49540729345), head d312d80cd1531e969126e4c54ffb349efe379144, queued at first check. All 2367 finite odd parameter pairs below these cutoffs have since been certified; see the linked complete finite theorem. Independent review and external priority HOLD; no original-problem count change.

## 1. Parity-free midpoint bulk with the rising constant

Use notation N=t+1, B(n)=binom(N+n-1,n), p_\pm(n)=prod_{j=0}^{d-1}(B(n)+-j)/d!, S_\pm(z)=sum p_\pm(n)z^n, h_\pm(z)=(1-z)^(td+1)S_\pm(z), E=t(d-1), K=floor(E/2), s=min{n:B(n)>=d}. Odd reflection gives h_+(z)=z^E h_-(1/z), degree E-s. For our cutoffs N>=d, s=1.

[A15 midpoint saddle](midpoint-saddle-agent15.md), blob 3da42106e95ddcc59f445b32f20aaa21c57fba85, gives row thresholds T(d), X(v)=d sum_{k=1}^t(v+k)^(-1), C(v)=d sum(v+k)^(-2), J=ceil(v_*) where C(v_*)=7/5. Its exact row checks (blob 59d23898f2aac8467888c2b6557b111a26e788bf) ensure the uniform midpoint branch and leading phase for 0<=x<=X(J), normalized error <=.417 and both endpoint cosines >=.589. All saddle, entropy, endpoint and falling discrete signs are parity-free: only the old final self-reflection used even t. The rising product has the same absolute error bounds, since the proof uses |j/B| and the AM-GM bound |B|+j.

The nonzero constant p_+(0)=1 requires subtraction in alternating Poisson, exactly as in [A140 joint log regime](odd-joint-log-regime-agent140.md), Section 1. Its correction to S_+(-e^-x) is 1/(1+e^-x)-2 Re integral_C e^(-wv)K(v)dv, with absolute value <5 by deformation to the fixed ray angle -pi/4. The A15 midpoint entropy E0=Re H(1)/d>=log d+log(r)/(2d)+g_D, g_D>0, and A<=3dr, r>3, give
\[
 |u|e^{d E_0}\sqrt{2\pi/A}
 \ge d^d r\sqrt{2\pi/(3d)}>d^d/2
\]
since d<=63. Also d!/d^d<=exp(-(d-1)/2)<=e^-5<.007 by multiplying j/d<=exp(-(d-j)/d). Thus the extra relative error after multiplying by d! is <.035, and the rising total <.452<.589. Hence both signs have the ordered bulk signs (-1)^j for J<=j<=K: start at x=X(J), choose successive integer-phase crossings; if E even use the Abel endpoint x=0, if E odd the last crossing -K pi precedes zero since the endpoint phase lies within pi/2 of -E pi/2. Falling discrete signs s,...,J-1 join as in A15.

## 2. Uniform rational edge bounds and rising tail concavity

Write p_n=p_+(n)=B(n)^d P_n/d!, P_n=prod_{j=0}^{d-1}(1+j/B(n)), R_n=log P_n. Both P_n and R_n decrease with n or N; 1<=P_n, R_n<=d(d-1)/(2B(n)). For N>=N0 the code checks B_{N0}(2)>d(N0-1); B_N(2)/(N-1) increases for N>=3, so B_N(2)>dt. The real coefficient derivative identity of the actual-tangent proof then gives strict log concavity on v>=2. At integer n=2 check the extra discrete ratio using the bound
\[
 U_n=\left(\frac{n(N_0+n)}{(n+1)(N_0+n-1)}\right)^d P_{N_0,n-1}
 \ \ge\ p_{n-1}p_{n+1}/p_n^2,\quad n\ge2.
\]
Indeed the base ratio decreases with N and P_{n+1}/P_n<=1, P_n>=1. The check U_2<1/4 thus establishes strict discrete log concavity of the *whole nonconstant sequence* k>=1.

For the centered radius rho_n=(p_{n-1}/p_{n+1})^(1/2), adjacent ratios equal sqrt(p_{n-1}p_{n+1}/p_n^2). The code proves for 3<=n<J
\[
 2\log p_n-\log p_{n-1}-\log p_{n+1}>139/100.
\]
The base curvature is >=C_N(n)>7/5, and the R correction is >=-R_{n-1} because R decreases. For n=3,...,6 check max(7/5,C_{N0}(n))-d(d-1)/(2B_{N0}(n-1))>139/100; for n>=7 use B_{N0}(6). Thus both outward alternating sums across k>=1 leave a central margin >1/1000: exp(139/200)>2000/999 by its Taylor terms of degrees 0,...,4. The centered signs for even n are positive since the constant reinforces. For odd n>=5 the constant is negligible: at n=5 the squared central amplitude has lower bound
\[
 (B_{N0}(5)^2(B_{N0}(4)/B_{N0}(6))^5)^d/(d!)^2>10^6 .
\]
The bound increases with N: rewrite the base factor as the constant 30^5/(5!)^2 times the two products of (N+i)/(N+4) and (N+i)/(N+5), i=0,...,4. The P correction is >=1. At all later centered slopes the central amplitude increases, since for strictly concave l_n=log p_n, D_n=l_n-n(l_{n+1}-l_{n-1})/2 has positive differences n(Delta_n-Delta_{n+2})/2+(Delta_{n+1}-Delta_{n+2})/2. Hence signs (-1)^n for n>=4 up to J-1, and also even n=2 by U_2<1/4.

The code checks C_{N0}(5)>7/5, so J>=6. Because C(J-1)>7/5, C(J)>(7/5)(J/(J+1))^2>=36/35. The centered slope x_{J-1}=(log p_J-log p_{J-2})/2 exceeds X(J) by at least C(J)-R_{J-2}/2, positive since R_{J-2}<=d(d-1)/(2B_{N0}(4))<1 checked. Thus the rising centered signs join the bulk in order.

For early non-centered radii use rho=c p_n/p_{n+1}, c>0. The central amplitude M_n(c)=p_n rho^n satisfies
\[
 M_n^{lo}(c)=\frac{c^n}{d!}\left(B_{N0}(n)\frac{(n+1)^n}{(N_0+n)^n}\right)^d
 \le M_n(c)\le
 \frac{c^n}{d!}\left(\frac{(n+1)^n}{n!}\right)^d P_{N0,n}^{n+1}=M_n^{hi}(c).
\]
The base factor B_N(n)/(N+n)^n increases with N to 1/n!, and P_n^(n+1)/P_{n+1}^n>=1, <=P_{N0,n}^{n+1}. These correlated bounds avoid the loss from independently bounding the two large coefficients.

## 3. d=11,...,23: exactly two nonreal roots

The rising even n=2 centered sign is positive. For n=3 use rho=(3/4)p_3/p_4. The p_4 term has ratio c=3/4 to the p_3 term, p_2 term ratio <=L_3=U_3/c. By strict log concavity the subsequent alternating right tail contributes no more than p_4's positive term, and the left p_2-p_1 contribution is at most p_2. Therefore
\[
 S_+(-rho)\le1-(1-c-L_3)M_3(c)<0
\]
by the code's rational check L_3<1-c and (1-c-L_3)M_3^lo>1. The node lies strictly after the centered n=2 radius because L_3<1, and before centered n=4 because c<1. Then signs n=4,...,J-1 and bulk J,...,K follow in order. The falling reflected sequence starts at s=1. As in d6,7, there are E-3 distinct negative roots, including the central interval root when E odd, and degree E-1. A21's strict odd Newton gap (independent A87 ACCEPT) forces at least two nonreal roots. All roots are simple and exactly two nonreal.

## 4. d=24,...,63: four nonreal roots, all simple

Use the inner radius rho_i=a p_3/p_4, a=1/3; the outer rho_o=b p_4/p_5, b=3/4. The left ratios at these respective centers are <=L_3=U_3/a, L_4=U_4/b. On the inner right all outward ratios <=a; on the outer right the first is b and all later are <=R_5=b U_5. Tail log concavity gives the following exact bounds, checked by the code:

* Inner total nonconstant absolute sum <=M_3^hi(a)[1+L_3/(1-L_3)+a/(1-a)]<1. The derivative-weighted remainder relative to the 3rd term is <=L_3/(1-L_3)+a/(1-a)+a/[3(1-a)^2]<1.
* Outer noncentral remainder including the constant relative to the 4th term is <=L_4/(1-L_4)+b/(1-R_5)+1/M_4^lo(b)<1. The derivative-weighted remainder, constant excluded, is <=L_4/(1-L_4)+b/(1-R_5)+b/[4(1-R_5)^2]<1.

Thus Rouche gives zero S_+ roots inside rho_i, four inside rho_o, and derivative counts two and three respectively. The unique derivative root in the annulus is real negative (conjugation and positive coefficients), and simple. We must exclude two real roots in the cluster; the third minimum is shallow. For rho=c p_3/p_4, c in [7/10,4/5], the omitted left terms relative to the 3rd are bounded by L/(1-L), L=U_3/(7/10). The omitted right k>=5 terms by (4/5)R/(1-R), R=(4/5)U_4. The derivative-weighted omitted sum is bounded by
\[
 L/(1-L)+(4/5)\{(4/3)R/(1-R)+R/[3(1-R)^2]\}<1/15.
\]
The two central derivative terms normalized by -3 p_3 rho^3 give 1-4c/3, equal to +1/15 and -1/15 at the two endpoints. Hence the derivative root lies in this bracket, itself inside the annulus since (4/5)U_4<b and a<7/10. The three-term minimum 1-p_3 rho^3+p_4 rho^4 is >=1-(1/4)M_3(3/4) for all rho. The absolute omitted sum at the actual critical radius is bounded by
\[
 M_3^{hi}(4/5)\{L/(1-L)+(4/5)R/(1-R)\}.
\]
The code checks that this plus (1/4)M_3^hi(3/4) is strictly <1. The actual minimum is positive. Thus no real zeros in the cluster: all four are nonreal simple. At rho_o the sign is positive and the radius precedes the centered n=5 node, since b<1 and p_4/p_5<rho_5 by strict concavity. The subsequent signs 5,...,K, falling reflected 1,...,K, plus central parity root give E-5 distinct exterior negative roots. Degree E-1 is exhausted together with four cluster roots. This proves simplicity everywhere.

## 5. Entire limit

For d fixed the local uniform rescaling limit of h_+ is H_d/d!, H_d=d!+sum_{n>=1} z^n/(n!)^d. The finite exact upper count implies the same upper count on nonreal zeros in the limit by local Rouche. For 11<=d<=23, the order<1 Hadamard/Newton obstruction of A140 d6,7 gives >=2. For d>=24, the Section 4 circle, derivative and shallow-minimum bounds apply also to the limit: rescale rho by N^d, p_n/N^(dn)->1/(d!(n!)^d), and all rational ratio/amplitude bounds include this limiting coefficient sequence. It is strictly log concave for n>=1, so the exact same geometric tail estimates and Rouche/minimum proof give four nonreal zeros in the limiting disk. Therefore N_d=4, not merely <=4. No inference of lower bound from convergence alone is made.

All finite cutoffs were checked on the actual local Python source; monotonicity of the ingredients makes each passing row a proof for every larger N. No hosted completion is claimed. Independent review/priority HOLD; the 2367 finite complements are now all solved by the linked exact finite theorem.
