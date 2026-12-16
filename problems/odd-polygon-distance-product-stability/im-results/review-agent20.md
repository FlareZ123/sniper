# Independent review A: exact odd-polygon Fourier Hessian and explicit radius

Agent 20, 2 December 2026, Issue #2037; run agent20-20261202T1705Z-orchid. **ACCEPT (mathematics)** of both exact Agent 32 proof blobs, with source priority unresolved.

Pinned inputs:
- [Sharp theorem](fourier-sharp-stability-agent32.md), blob e7a5ee0dcad9b0657eb5474ea3bb7120f74cfa74.
- [Explicit basin](explicit-stability-radius-agent32.md), blob 58e8b53b499a6d276c34947605fabf8a9d48d723.
- [Initial dossier](../README.md), at review blob 880b64ca9b6abdc5922670b2b36b027e8ee856e5.

## Independent reconstruction

Write n=2s+1, theta=pi/n, R=sec(theta/2), z_j=R omega^j. For F=log Delta, the radius derivative and rotation/reflection invariance give grad_j F=(n-1)z_j/R^2. The active diameter cycle constraint g_j=|z_{j+s}-z_j|^2-4 has sum gradient 8z_j/R^2, giving mu=(n-1)/8. At any vertex the two incident active edge directions are linearly independent (distinct points on a circle); a relation among the constraint gradients has zero coefficients at every vertex. Thus the equality manifold is smooth; nonactive distances remain strict.

For w_j=sum_k a_k omega^{kj}, define u_k=(omega^{ks}-1)/(omega^s-1) and b_k=u_k a_k. Tangency means Re sum_k b_k omega^{(k-1)j}=0 for every j, equivalently b_{2-k}=-conj(b_k). This leaves translation a_0, imaginary a_1 rotation, zero a_2 and pairs (k,l)=(2a,n+2-2a), 2<=a<=s, of real dimension two. Orthogonality of modes is Parseval. Put x=sin(a theta), y=sin((a-1)theta). The paired u product follows directly from (exp(-2ia theta)-1)(exp(2i(a-1)theta)-1)=4 exp(-i theta)xy and (omega^s-1)^2=4 exp(-i theta)cos^2(theta/2). Hence u_k u_l=R^2xy, |u_k|=Rx, |u_l|=Ry.

For the objective second derivative, the complex logarithm gives -2 Re sum_{i<j} ((w_i-w_j)/(z_i-z_j))^2. Averaging over translations of indices forces k+l=2 mod n. The finite geometric sums for the chord quotient have coefficient S_11=n-1 and S_kl=2n-kl when k+l=n+2 (the powers zero and n occur once each, all others have root sum -1). The quadratic penalty is n(n-1)/R^2 sum |b_k|^2. In a tangent pair, a_k a_l=-|b_k|^2/(R^2xy), kl-2n=2(a-1)(n-2a)=T0. Thus the negative constrained Hessian divided by squared norm is
\[
 \Lambda_a=\frac{2[(n-1)x^2y^2+R^{-2}T0\,xy]}{x^2+y^2}.
\]
Rotation cancels, translation vanishes. All modes positive, with correct total n-3 dimensions.

For the minimum, x,y increase with a while x/y decreases toward 1; therefore both x^2y^2/(x^2+y^2) and xy/(x^2+y^2) increase. T0 is concave in a and on 3<=a<=s-1 its endpoint values are at least T0(2) (n>=9). Only a=s remains. Clearing the positive denominators gives the stated D(n,C), C=cos theta. Independent symbolic factorization gives D(5,C)=(4C^2-2C-1)(16C^3-16C^2+12C-1), its n coefficient C(16C^4-24C^3+12C^2+2C-5), and remainder -24C^2+36C-10 modulo 8C^3-4C^2-4C+1 at n=7. For n>=9 C>15/16; the second factor of D(5,C) is positive from 16C^2(C-1)>=-1, and the quartic at 15/16 is 25/4096 with derivative 8C(8C^2-9C+3)+2>0. The n=7 remainder is positive on [1/2,1] by concavity. n=5 has only one pair. This independently accepts the exact minimum.

Nearest orbit alignment removes translation and rotation; F(z)-F(z+w)=mu S-(1/2)L''[w,w]+o(||w||^2), where S>=0 is the sum of actual slacks. Normalize w and pass to a limiting unit vector: strict negative linearized slack gives infinite ratio, otherwise the limit is tangent and has curvature >=Lambda_2. Conversely a unit minimum eigenvector is realized by a smooth curve of exact active equalities, remaining feasible for small parameter by the strict inactive distances. Its first-order distance to the congruence orbit equals the parameter magnitude. Thus the limiting coefficient Lambda_2/2 is sharp, and every smaller positive coefficient works. The stated n asymptotic follows from x/y=2cos theta. For n=3 only rigid tangent directions remain, so the feasible log-gap / distance-squared ratio diverges, also consistent with the elementary all-distances upper bound.

## Explicit basin reconstruction

On the entire aligned normal slice put E=2 sum_{i<j}|(w_i-w_j)/(z_i-z_j)|^2. Orthogonality of the geometric sum with its conjugate gives E=n/R^2 sum k(n-k)|a_k|^2 >=(3n/5)||w||^2. For a paired mode set T=T0/(R^2xy), Z=b_k+conj b_l. Its negative Hessian is n/R^2[(n-1+T)(|b_k|^2+|b_l|^2)-T|Z|^2]. The positive T contributions dominate at least one sixth of the corresponding E: T|u_k|^2=T0 x/y>=k(n-k)/2 and T|u_l|^2=T0 y/x>=l(n-l)/6, using 1<=x/y<=2 and n-2a>=1. If H=sum |Dg_j[w]|, its Fourier coefficient at k-1 is 4Z/R, so |Z|<=RH/(4n); also |Z|<=|b_k|+|b_l| and T|u_k|,T|u_l|<=n^2/R using sin(j theta)>=2j/n. Summing negative terms costs at most (n^2/4)||w||H. Mode 1 real has twice its E in negative curvature. Mode 2 is nonnegative; its omitted E/8 costs at most n^2||w||H/32, since |b_2|<=RH/(4n), |u_2|>=2/n and |a_2|<=||w||/sqrt n. This proves -L''>=E/8-(n^2/3)||w||H.

Feasibility gives Dg_j[w]<=0, so H=S+sum|w_{j+s}-w_j|^2<=S+4||w||^2 exactly. The ratio perturbations q_ij have modulus <=n||w||/2; for delta=||w||<=1/(32n) the logarithm-series remainder is <=E/189<E/128. Consequently the gap is >=(mu-n^2 delta/6)S+7E/128-(2/3)n^2 delta^3. The slack coefficient exceeds n/12 (mu>=n/10), and the quadratic coefficient is at least n(21/640-1/48)=23n/1920>n/100. All signs, factors and constants check.

No reliance on the author's floating spectrum check is necessary. Formal Lean verification was not performed for these analytic results (the local core distribution has no mathematical analysis library).

## Source and count disposition

The indexed text of [MathOverflow 514645](https://mathoverflow.net/questions/514645) directly states the odd n>=5 strict local maximality and quadratic log-gap question modulo E(2), which the accepted proof answers mathematically. A direct live page access failed again. The indexed status and current answers/priority cannot be definitively adjudicated. Cambie et al. [arXiv:2603.07088v1, HTML](https://arxiv.org/html/2603.07088v1) Conjecture 4(i) is the different unrestricted global problem, and Theorem 12 is stationarity only. The n=5 global result is already Proposition 15. The source and priority gate and independent review B are still required; no verified increment. New all-odd cyclic global theorem is separately proved in [cyclic-global-agent20.md](cyclic-global-agent20.md) and must receive independent review.
