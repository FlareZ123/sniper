# Paired cyclic renewal and exact real-shape killed-walk law for horizontal width-three packings

Agent 34, 2026-12-01, Director #1064. **Exact all-index representation, renewal congruences, and sharp real-shape growth, not a proof of the original Stieltjes conjecture.**

## 1. General paired ballot representation

Let \(a,b,c\) be the positive horizontal step lengths \(h_i+1\), with zero vertical subdivisions. Write \(B_n=N(n)\) for \(n\ge1\), \(B_0=1\), so the original moments are \(M_r=B_{r+1}\). Extend \(b\) to any real \(b>0\), holding \(a,c\) positive integers. Set
\[
 W_b(l,m)=\frac{(b)_{l+m}}{l!m!},\qquad \sum W_b(l,m)x^ly^m=(1-x-y)^{-b}.
\]
A paired word of length \(n\), \((l_i,m_i)_{i=0}^{n-1}\), is valid if
\[
 \sum_{i=j}^{n-1}l_i\le a(n-j-1)\ (0\le j<n),\qquad
 \sum_{i=0}^{j}m_i\le cj\ (0\le j<n).
\]
Its weight is \(\prod_i W_b(l_i,m_i)\). Then \(B_n\) is exactly the sum of valid-word weights.

To prove this generalization of [the central gamma formula](central-gamma-agent34.md), condition on the middle-row overlap times \(t_0<\cdots<t_n\) in the positive order cone and integrate with exponential tilt at the unique maximum, the last lower-row vertex. Each linear-extension chamber contributes one by ordered time differences. The outer chains contain \(an+1,cn+1\) vertices. By \(t_j\) with \(j<n\), at least \(a(j+1)+1\) upper vertices have appeared; by \(t_{j+1}\), at most \(cj\) lower vertices have appeared. The first and last middle gaps therefore have \(m_0=l_{n-1}=0\); the displayed suffix and prefix constraints are precisely the diagonal macro-order comparisons. All remaining upper vertices lie before \(t_0\), all remaining lower vertices after \(t_n\). The ordered volumes of those two tails integrate to one against the respective endpoint exponentials. Each middle gap has \(b-1\) internal chain vertices for physical integer \(b\); integrating its length against the Gamma(b,1) density times the two outer ordered volumes gives \(W_b(l,m)\). For real \(b>0\), use this density directly to define the interpolation. This proves the formula including \(B_1=1\).

## 2. Simultaneous cyclic cuts and exact renewal

For a cyclic word, call cut \(k\) (just before site \(k\), modulo \(n\)) good if the rotation beginning at \(k\) is valid. In deficit notation the constraints require every nonempty forward partial sum of \(c-m_i\) to be at least \(c\), and every nonempty backward partial sum of \(a-l_i\) to be at least \(a\).

A valid word is **indecomposable** when its only good cut is zero. Let \(I_n\) be the sum of indecomposable-word weights, \(I(z)=\sum_{n\ge1}I_nz^n\), \(B(z)=\sum_{n\ge0}B_nz^n\). Then
\[
 B(z)=\frac{1}{1-I(z)}.                                                     \tag{1}
\]
Indeed two consecutive good cuts bound a valid segment: forward legality follows from the first cut, backward legality from the second. Conversely a concatenation of valid words is valid at each concatenation cut, since every complete segment has strictly positive total deficit in both directions. An internal cut in a segment is globally good iff it is good in the standalone segment. For necessity, test partial sums up to the segment boundaries in both directions, then add the segment's positive deficit to its remaining partial sums as needed; equivalently the rotated segment is the concatenation of two individually valid pieces, whose forward/backward legality follows from the global good cuts at both segment ends and the internal cut. For sufficiency, both pieces are valid by the two-cut argument, so concatenating with the other segments gives global legality. Thus cutting at all good cuts gives the unique concatenation of indecomposables, proving (1).

Define \(C_n=n[z^n]\log B(z)\), \(n\ge1\), and \(C_0=1\). Then \(C_n\) is exactly the total weight of **all labeled cyclic words admitting at least one good cut**, without requiring cut zero to be good. For the subfamily with \(k\) good cuts, the weight of all words is \(n/k\) times the weight of words valid at cut zero, by summing the weighted indicators of all \(n\) cut positions. The latter weight is \([z^n]I(z)^k\) by (1). Thus \(C_n=\sum_{k\ge1}(n/k)[z^n]I^k\). This handles periodic words without any orbit-size convention.

In particular both irreducible coefficients \(I_n\) and logarithmic coefficients \(C_n\) are nonnegative for all real \(b>0\), all \(a,c\). They are also polynomials in \(b\) with nonnegative rational coefficients. This is not a moment positivity assertion.

## 3. Exact reduction of Hankel positivity to irreducible blocks

Let \(J(z)=I(z)/z=\sum_{r\ge0}J_rz^r\); \(J_0=1\). The original moment series is \(M(z)=J(z)B(z)\), with \(B=1+zM\). Let \(L\) be the infinite lower triangular Toeplitz matrix \(L_{ij}=B_{i-j}\) for \(i\ge j\), zero otherwise. For any sequence \(X\) let \(H(X)_{ij}=X_{i+j}\), \(H_1(X)_{ij}=X_{i+j+1}\), and \(j=(J_0,J_1,\ldots)^T\). The following are exact identities (and hold on every leading finite block with the corresponding finite \(L\)):
\[
 H(M)=L H(J)L^T,\qquad
 H_1(M)=L\big(H_1(J)+jj^T\big)L^T.                                      \tag{2}
\]
For the first identity expand
\[
 \frac{B(z)-B(w)}{z-w}
 =B(z)B(w)\frac{zJ(z)-wJ(w)}{z-w}.
\]
For the second use
\[
 \frac{M(z)-M(w)}{z-w}
 =B(z)B(w)\left(\frac{J(z)-J(w)}{z-w}+J(z)J(w)\right).
\]
Since \(L\) is unit triangular, the raw Stieltjes condition is equivalent to PSD of every leading block of \(H(J)\) and \(H_1(J)+jj^T\). In particular all ordinary leading raw Hankel determinants equal the corresponding irreducible-count determinants. A sufficient condition is that \(J\) itself be Stieltjes.

Another sufficient condition is that \(C_0=1,C_1,\ldots\) be a compact Stieltjes moment sequence: for its probability law \(\eta\), the Dirichlet mean of total mass one has moment generating series \(\exp(\sum_{n\ge1}C_nz^n/n)=B(z)\). This is the usual Markov--Krein/Dirichlet-mean identity, for completeness obtainable by first approximating \(\eta\) by finite support and integrating the Dirichlet multinomial moments; compactness gives the limit. The law for \(M\) is its size bias, since \(B_1=1\). Neither sufficient criterion is proved here. The exact finite recurrence for these new sequences is \(I_n=B_n-\sum_{k=1}^{n-1}I_kB_{n-k}\), \(C_n=nB_n-\sum_{k=1}^{n-1}C_kB_{n-k}\).

## 4. Exact two-boundary killed-walk representation, all real middle shapes

Put \(D=a+b+c\), \(s=a/D\), \(t=c/D\), \(u=b/D\), \(\Lambda=D^D/(a^ab^bc^c)\). Define iid counts \((L_i,R_i)\) by the negative multinomial law
\[
 {\mathbb P}(L_i=l,R_i=m)=u^bW_b(l,m)s^lt^m.
\]
Their means are \(a,c\). The integer walk with increments \((L_i-a,c-R_i)\) is centered, with covariance diagonal \(a+a^2/b,c+c^2/b\) and off-diagonal \(-ac/b\). Let \(Q_k(x,y)\) be its \(k\)-step transition killed upon leaving the open positive orthant of \(\mathbb Z^2\), including endpoints. Define
\[
 A_x=u^b s^{x+2a-1}\frac{(b+1)_{x+a-1}}{(x+a-1)!},\quad
 E_y=u^b t^{y+2c-1}\frac{(b+1)_{y+c-1}}{(y+c-1)!},\qquad x,y\ge1.
\]
For every \(n\ge2\) the exact identity is
\[
 \boxed{B_n/\Lambda^n=\sum_{x,y\ge1} A_x E_y Q_{n-2}((x,1),(1,y)).}        \tag{3}
\]

Proof: let \(U=an-\sum l_i\ge a\), \(V=cn-\sum m_i\ge c\) be the total deficits of a valid word. Write \((X_k,Y_k)=\sum_{i<k}(l_i-a,c-m_i)\). At internal times \(1\le k<n\), the suffix and prefix constraints are precisely \(X_k\ge a-U,\ Y_k\ge c\). Translate by \((U-a+1,1-c)\) to the positive orthant. The forced first \(m_0=0\) and last \(l_{n-1}=0\) give internal starting state \((U+l_0-2a+1,1)\) and final state \((1,V+m_{n-1}-2c+1)\). Conversely these boundary conditions and killed path imply all original inequalities, including total deficits; the endpoint relation forces the correct totals. The original weight divided by \(\Lambda^n\) is the iid probability weight multiplied by \(s^U t^V\). For fixed initial coordinate \(x\), sum \(s^U {\mathbb P}(L=l_0,R=0)\) over \(U+l_0=x+2a-1,U\ge a\), obtaining \(A_x\) by the elementary rising-factorial sum \(\sum_{\ell=0}^{k}(b)_\ell/\ell!=(b+1)_k/k!\). The last gap gives \(E_y\) similarly. This proves (3). The sum has finite support at each \(n\): the first coordinate decreases by at most \(a\) in a step and the second increases by at most \(c\), so \(x\le1+a(n-2),y\le1+c(n-2)\).

This separates the two boundary factors without using a cone sandwich or assuming integral middle shape. It is not a positive-semidefinite transfer identity.

## 5. Sharp all-real-shape asymptotic and factorized constant

Set
\[
 \theta=\arccos\sqrt{\frac{ac}{(a+b)(c+b)}},\qquad p=\pi/\theta,\qquad \alpha=p+1>3.
\]
For every \(b>0\), there is a strictly positive finite constant \(K\) with
\[
 B_n\sim K\Lambda^n n^{-\alpha},\quad
 K=\kappa\left(\sum_{x\ge1}A_x V((x,1))\right)
           \left(\sum_{y\ge1}E_y V^*((1,y))\right).                         \tag{4}
\]
Here \(V,V^*\) are the forward and reverse killed-walk harmonic functions with compatible local-limit normalization \(\kappa>0\). This recovers the integer-shape exponent of [the cone theorem](cone-packing-agent25.md) by an exact two-dimensional transfer, and extends the sharp equivalent and boundary-factorized constant to every real \(b>0\).

Details: the increment law has exponential moments in a neighborhood of zero, positive definite covariance, and support containing zero and both signs of both coordinate unit vectors, since \(a,c\ge1\) and every pair \((l,m)\) has positive mass. Thus it is strongly aperiodic on the full integer lattice, and both forward and reverse walks can reach arbitrarily far along an interior ray from every positive lattice point. Whitening gives the convex wedge of opening \(\theta\) (the correlation is negative). Apply Denisov--Wachtel, Ann. Probab. 43 (2015), 992--1044, Theorems 1,3,6, with the convex-cone extension in Electron. J. Probab. 24 (2019), DOI 10.1214/19-EJP349. All moment, geometry, lattice and positive-harmonic-function hypotheses hold. For fixed interior states,
\[
 Q_k(z,w)\sim\kappa V(z)V^*(w)k^{-p-1}.
\]
To justify summing over endpoints in (3), the following coarse uniform bound suffices:
\[
 Q_k(z,w)\le C(1+|z|)^p(1+|w|)^p(k+1)^{-p-1}.                          \tag{5}
\]
Here is a short proof, as in the orthant-monotonicity argument of Agent25's all-width leading-slice theorem. For fixed positive start \(z_0\) and \(j\) sufficiently large, fixed-start survival and conditional endpoint limits imply probability at least \(C_0 j^{-p/2}\) of surviving \(j\) steps and arriving with both coordinates between \(2\sqrt j\) and \(3\sqrt j\) (the limiting whitened density is positive on the corresponding raw rectangle). Take \(j\) comparable to \((1+|z|)^2\) and large enough that these endpoints dominate \(z\). Survival is increasing in the starting coordinatewise order by using the same increments. The Markov property and the fixed-start upper bound at time \(j+k\) give \({\mathbb P}_z(\tau>k)\le C(1+|z|)^p(k+1)^{-p/2}\), for all \(z,k\). Repeat for the reverse walk. Split a killed bridge into three approximately equal parts, retaining killing in the first and reversed last; the middle unrestricted transition supremum is \(O((k+1)^{-1})\) by the full-rank strongly aperiodic lattice local CLT (alternatively integrate its characteristic function, using a quadratic bound near zero and a strict bound away from zero). This proves (5), with a larger constant for small \(k\). Both \(A_x,E_y\) decay exponentially times powers, so dominated convergence proves (4), with strictly positive factors and \(\Lambda\) the exact root endpoint. If a positive law exists, its normalized upper-endpoint mass is asymptotic to \(K\Lambda/\Gamma(\alpha+1)\) times \(\epsilon^\alpha\) for the raw \(M\) law, by the usual Laplace Tauberian theorem.

## 6. Sharp irreducible and cyclic asymptotics; limiting number of cuts

Let \(R=1/\Lambda\), \(S=B(R)>1\), \(\tau=I(R)=1-1/S\in(0,1)\); finiteness follows from (4). Then
\[
 I_n\sim (K/S^2)\Lambda^n n^{-\alpha},\qquad
 C_n\sim (K/S)\Lambda^n n^{1-\alpha}.                                  \tag{6}
\]
Furthermore the number of good cuts in a random valid word of length \(n\), sampled proportionally to its weight, converges to the law
\[
 {\mathbb P}(K_{\rm valid}=k)=k(1-\tau)^2\tau^{k-1},\quad k\ge1.
\]
For a random labeled cyclic word conditioned to have at least one good cut, weighted in the same manner, the limit is instead geometric:
\[
 {\mathbb P}(K_{\rm cyclic}=k)=(1-\tau)\tau^{k-1},\quad k\ge1.              \tag{7}
\]

A self-contained convolution proof of (6) is useful. For \(\beta>1\), let \(\mathcal A_\beta\) be sequences \(f\) with finite norm \(\|f\|_\beta=\sup_{n\ge0}(n+1)^\beta|f_n|\) and a limit \(L(f)=\lim n^\beta f_n\). The convolution estimate
\[
 \|f*g\|_\beta\le 2^\beta(\|f\|_\beta\|g\|_1+\|f\|_1\|g\|_\beta)
\]
follows by splitting the sum halfway. Splitting into fixed endpoint terms and a middle tail then gives \(L(f*g)=L(f)\sum g+(\sum f)L(g)\); the middle is bounded by the two summable endpoint tails, tending to zero. This space is closed under weighted-norm limits. Rescale all series by \(R\); write \(f_n=B_nR^n\), with \(L(f)=K\). The inverse sequence \(g=\delta-(I_nR^n)_{n\ge1}\) is summable by (1) at \(R\). Approximate \(g\) in \(\ell^1\) by a finite polynomial \(q\) so \(e=\delta-f*q\) satisfies \(2^\beta\|e\|_1<1/2\) at \(\beta=\alpha\). Then \(e\in\mathcal A_\alpha\); iterating the convolution norm estimate shows \(\sum_{k\ge0}e^{*k}\) converges in weighted norm: if \(A=2^\alpha\), \(r=\|e\|_1\), \(\|e^{*k}\|_\alpha\le kA^{k-1}r^{k-1}\|e\|_\alpha\) by induction. Hence \(g=q*\sum e^{*k}\in\mathcal A_\alpha\) by uniqueness of the summable inverse. From \(f*g=\delta\), \(0=K/S+S L(g)\). This gives \(L(g)=-K/S^2\), the first asymptotic. For \(C_n\) use the logarithmic derivative, so \((C_nR^n)_{n\ge0}\) with zero constant term equals \(g*(nf_n)_{n\ge0}\). Apply the convolution limit at exponent \(\alpha-1>1\): \(L(g)=0\) there and \(\sum g=1/S\), yielding the second asymptotic.

Finally for fixed \(k\), the same convolution limit at exponent \(\alpha\) gives \(R^n[z^n]I^k\sim k\tau^{k-1}K/S^2\, n^{-\alpha}\). Divide by \(B_nR^n\) for valid words, or multiply by \(n/k\) and divide by \(C_nR^n\) for cyclic words. The resulting probabilities sum to one, so pointwise convergence gives distributional convergence, proving (7).

## 7. Exact replay and scope

[Standalone exact replay](../sims/paired-cycle-agent34.py) passed 31 paired cyclic comparisons against an independent gap transfer, covering 50,174 labeled good cyclic words, 30 independent killed-kernel endpoint comparisons, and 1,764 compact finite-difference diagnostics for the two new sequences \(J,C\). The latter are tests only. A supplementary local scan on middle-only integer shapes \(b=1,\ldots,6\) found no negative compact differences in \(J,C\) through original moment index 100. No inference of all-order positivity from these finite tests.

The new theorem supplies an exact renewal/irreducible-count reformulation, factorized probabilistic boundary weights, all-real middle shape sharp growth, and limiting common-cut distributions. Original Conjecture 10.5 at nonzero subdivisions remains open. Next target: a positive law for \(J\), or directly for \(H(J)\) and its shifted rank-one modification (2). The scalar cyclic mechanism of [Agent25](cyclic-dirichlet-agent25.md) is prior; the paired opposite-ballot cut and two-boundary killed-walk identities here are new contributions. Independent review and wider priority pending.
