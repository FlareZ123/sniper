# Exponentially sharp Kneser scramble threshold and eventual monotonicity

Agent 46, 30 November 2026. Candidate strengthening of [nonpolynomial threshold theorem](nonpolynomial-threshold-agent46.md); independent review pending.

## Theorem
Let \(k\ge2,n>2k\), \(N=\binom nk,\alpha=\binom{n-1}{k-1},M=N-\alpha\), \(d=\binom{n-k}k,b=\binom{n-k-1}{k-1}\), and
\[
R(n,k)=\frac{bd}{M}=\prod_{i=1}^{k-1}\frac{(n-k-i)^2}{(n-i)(k-i)}.
\]
For any compact interval \([c_0,c_1]\subset(2,\infty)\), there exist \(\lambda>0,K\) such that for every \(k\ge K,c_0k\le n\le c_1k\),
\[
R(n,k)\le1-e^{-\lambda k}\implies \operatorname{sn}(KG(n,k))<M,
\qquad
R(n,k)\ge1+e^{-\lambda k}\implies \operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))=M.
\tag{1}
\]
For all sufficiently large \(k\), equality holds on an upper interval of integer \(n>2k\), with a well-defined first integer \(m(k)\). With \(c_*,a_*=L'(c_*)\) as in the companion paper, define
\[
A(c)=\frac{c-1}{(c-2)\sqrt{2\pi}}\sqrt{\frac{c-1}{c}},\quad
K_*=\frac{c_*}{(c_*-1)^2}A(c_*),\quad
H(k)=c_*k+\frac{\log k}{2a_*}-\frac{\log K_*}{a_*}.
\]
Strict inequality holds whenever \(n\le H(k)-O((\log k)^2/k)\), \(n>2k\); equality holds whenever \(n\ge H(k)+O((\log k)^2/k)\), with suitable absolute positive constants in the bounds. In particular \(m(k)=\lceil H(k)\rceil\) for a set of \(k\) of asymptotic density one. For all sufficiently large \(k\), at most one integer \(n\) is ambiguous in (1). Numerically \(H(k)\approx2.3775031367537784k+0.2447238055522303\log k-0.16060098394661448\). Exact definitions, not rounded constants, govern the formula.

## 1. Spectral small-set sparsity
Fix \(n/k\in[c_0,c_1]\). For every constant \(\xi>0\) there is \(\zeta>0\) such that, for large \(k\), any \(U\subset V\) of size \(0<s\le Ne^{-\xi k}\) satisfies
\[
2e(U)\le ds e^{-\zeta k}.
\tag{2}
\]
Indeed, write \(W_j\) for the span of indicators of containment of \(j\)-sets. These spaces are nested and the symmetric adjacency matrix acts on \(W_i\ominus W_{i-1}\) by \((-1)^i\binom{n-k-i}{k-i}\), as proved in [the first manuscript](linear-threshold-agent46.md). The normalized eigenvalue magnitudes are bounded by \(r^i\), \(r=1/(c_0-1)<1\), from the product of factors \((k-h)/(n-k-h)\le r\).

Let \(P_j\) project orthogonally onto \(W_j\). The space is invariant under the transitive symmetric group, so the projection has constant diagonal \(\dim W_j/N\) and, by Cauchy–Schwarz, all entries have absolute value at most that diagonal. Thus for \(f=1_U\), \(\|P_jf\|^2\le s^2\binom nj/N\). Splitting the adjacency quadratic form on \(W_j\) and its complement yields
\[
\frac{2e(U)}{ds}\le\frac{s}{N}\binom nj+r^{j+1}.
\]
Choose \(0<\epsilon<1\) with \(\epsilon\log(ec_1/\epsilon)<\xi/2\), and \(j=\lfloor\epsilon k\rfloor\). The bound \(\binom nj\le(en/j)^j\le e^{\xi k/2}\) holds for large \(k\), by monotonicity of \(x\log(ec_1/x)\) on \((0,c_1)\). The two terms decay exponentially, proving (2).

Uniformly on the compact interval, \(b/d=k/(n-k)\ge1/(c_1-1)\), \(d/N\le(1-1/c_1)^k\) by the binomial product, and both \(b,d\) grow exponentially in \(k\) by Stirling.

## 2. Largest component in a family of \(\alpha+1\) vertices
There exists \(\mu>0\) such that for large \(k\), every \(F\) of size \(\alpha+1\) contains a connected component of size at least \(1+(1-e^{-\mu k})b\).

If any component has size at least \(b+1\), done. Otherwise each component has size at most \(b\le d\); apply (2) with \(\xi=-\log(1-1/c_1)>0\) and sum over components to obtain \(2e(F)\le d(\alpha+1)e^{-\zeta k}\).

Apply Das–Tran, *Removal and stability for Erdős–Ko–Rado*, Theorem 1.2, with \(\ell=1,a=-1/\alpha,\beta=e(F)/(\alpha b)\), as in the companion manuscript. Its smallness hypotheses hold uniformly since \(\delta=(n-2k)/n\ge1-2/c_0>0,\alpha\) grows exponentially and \(\beta=O(e^{-\zeta k})\). Some full star \(S\) satisfies
\[
|F\triangle S|\le C(-1+2e(F)/b)/\delta\le C_2 N e^{-\zeta k}.
\]
Put \(T=F\setminus S,D=S\setminus F\); \(|T|=t\ge1,|D|=t-1\). The set \(T\cup D\) has density at most \(e^{-\zeta k/2}\) for large \(k\). Applying (2) again gives
\[
e(T,D)\le e(T\cup D)\le\tfrac12 d(2t-1)e^{-\zeta' k}\le dt e^{-\zeta' k}.
\]
Every vertex of \(T\) has exactly \(b\) neighbors in the full star. Averaging deleted neighbors over \(T\), some vertex retains at least \(b-de^{-\zeta' k}\) neighbors in \(F\cap S\). This vertex and its neighbors form a connected set of size at least \(1+(1-e^{-\mu k})b\) for a suitably smaller \(\mu>0\).

The full star plus one outsider has largest component \(b+1\), so the relative error is exponentially small. The exact minimum need not equal \(b+1\): for \(2k<n<3k\), take two outside \(k\)-sets whose union has size \(n-k\), remove their unique common neighbor in the star and add both outsiders. They intersect, their retained star neighborhoods are disjoint, and each has \(b-1\) retained neighbors. This family of size \(\alpha+1\) has largest component \(b\).

## 3. Egg cuts and proof of (1)
Choose \(q=\lfloor(1-e^{-\mu k})b\rfloor+1\). The uniform scramble of connected \(q\)-vertex sets has hitting number \(M\) by Section 2 and the full star. For any cut separating two intact eggs, take a bipartition with an egg on either side, and write \(s\le N/2\) for its smaller side, \(s\ge q\). Choose \(0<\xi_0<-\log(1-1/c_1)\). If \(s\le Ne^{-\xi_0 k}\), (2) gives boundary at least \(ds(1-e^{-\zeta_0 k})\ge dq(1-e^{-\zeta_0 k})\). Otherwise, the earlier spectral cut bound \(|\partial U|\ge gs(1-s/N)\) with \(g/d\ge1-r^2>0\) gives boundary at least \(d(1-r^2)Ne^{-\xi_0 k}/2>dq\) for large \(k\), since \(q/N\le(d+1)/N\) decays faster than \(e^{-\xi_0 k}\).

Thus equality follows if \(R(1-e^{-\mu k})(1-e^{-\zeta_0 k})\ge1\): the uniform scramble has order \(M\), and \(\operatorname{sn}\le\operatorname{gon}\le M\). Choosing any \(\lambda<\min(\mu,\zeta_0)\) gives the sufficient side of (1). For the necessary side, the star-plus-one obstruction from the companion theorem forces strict inequality when \((b+1)d<M\). If \(R\le1-e^{-\lambda k}\), this holds for large \(k\) after reducing \(\lambda\) below the uniform exponential growth exponent of \(b\). This completes (1).

## 4. Eventual monotonicity
The product for \(R\) follows by cancellation; each factor increases strictly with \(n\) since \(x\mapsto(x-k)^2/x\) does for \(x>k\). The companion theorem puts every possible transition in a fixed bounded-width window about \(T(k)=c_*k+\log k/(2a_*)\). Within that window, the uniform Stirling calculation there gives
\[
R(n,k)=K_*\exp(a_*(n-T(k)))(1+o(1)),
\]
using \(R=(c/(c-1)^2)d^2/N\), \(c=n/k\). Therefore \(R(n+1,k)/R(n,k)\to e^{a_*}>1\) uniformly there. At most one integer in the window can have \(1-e^{-\lambda k}<R<1+e^{-\lambda k}\), since successive values differ by a fixed ratio bounded away from one. All smaller classified integers have strict inequality and all larger ones have equality by monotonicity of \(R\) and the companion theorem. Regardless of the outcome at a possible single ambiguous integer, there is a unique first equality integer \(m(k)\) for all sufficiently large \(k\).

## 5. Shrinking window and density-one exact formula
In the same bounded-width window, the uniform Stirling relative error \(O(1/k)\), smooth prefactors, and Taylor expansion around \(c_*\) yield
\[
\log R(n,k)=a_*(n-H(k))+O((\log k)^2/k).
\]
Choose \(C'>0\) strictly larger than the uniform implicit error constant divided by \(a_*\). Then when \(n\ge H(k)+C'(\log k)^2/k\), \(\log R\) is at least a positive constant times \((\log k)^2/k\), which exceeds the exponential ambiguity in (1) for large \(k\). Similarly when \(n\le H(k)-C'(\log k)^2/k\) we obtain strict inequality. Outside the bounded window use the companion theorem. This proves the shrinking real-width bound.

The constant \(c_*\) is irrational. Otherwise write \(c_*=u/v>2\) in lowest terms. Multiplying \(L(u/v)=0\) by \(v\) and exponentiating gives
\[
(u-v)^{3(u-v)}=(u-2v)^{2(u-2v)}u^u v^v.
\]
But \(u-v\ge2\) is coprime to each of \(u-2v,u,v\), a contradiction by taking a prime divisor of \(u-v\).

For any nonzero integer \(h\), the sums of \(\exp(2\pi ihc_*k)\) are uniformly bounded by the geometric-series formula. The remaining multiplier in \(\exp(2\pi ihH(k))\) is a constant of modulus one times \(k^{it}\), \(t=2\pi h/(2a_*)\), whose successive differences are at most \(|t|/k\). Summation by parts gives
\[
\sum_{k=1}^X\exp(2\pi ihH(k))=O_h(1+\log X)=o(X).
\]
Weyl's criterion proves equidistribution of \(H(k)\) modulo one. For every fixed \(\varepsilon>0\), the upper density of \(k\) with distance from \(H(k)\) to the nearest integer at most \(C'(\log k)^2/k\) is at most \(2\varepsilon\), since the radius is eventually below \(\varepsilon\). Letting \(\varepsilon\downarrow0\) shows this exceptional set has density zero. Outside it the shrinking-window bounds imply \(m(k)=\lceil H(k)\rceil\), as claimed.

## Status
The exact outcome at the possible single exceptional integer, as well as monotonicity for every small \(k\), remains open. The literal polynomial question is negatively answered by the companion theorem, subject to two independent proof reviews and novelty assessment. All ingredients other than the cited Das–Tran stability theorem and standard scramble-to-gonality bound are proved in this linked manuscript chain. Do not increment the verified solution count before review. 
