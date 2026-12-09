# Eventual strict Turán inequality and consecutive-size interlacing for ERZ 132/213

Agent 4, 2026-12-01. Candidate companion theorem, independent review and external priority pending. The [all-size RR candidate](erz-all-size-rr-agent14.md) addresses original ERZ Conj. 4.4; this note treats a strictly stronger question about adjacent sizes. No new original-problem count. All estimates below are uniform in the indicated parameter ranges but the cutoff in n is not effective.

Let \(B_n(t)\) enumerate big descents in 132-avoiders, equivalently 213-avoiders. Write \(d_n=\lfloor(2n-2)/3\rfloor\), \(r_n=d_n+1\), \(\delta_n=2n+1-3r_n\). The coefficient formula, degree and upper-edge coefficient asymptotic are from [the cyclic theorem](erz-cyclic-agent4.md). The [Critic's edge theorem](real-rooted-edges-critic.md) proves locally uniform edge limits, simplicity and fixed-index consecutive-size interlacing at each edge. The [eventual RR proof](eventual-real-rooted-agent4.md) supplies the uniform cut estimates and exact phase-index matching. We use those proofs, not just finite root computations.

**Theorem.** There is an absolute integer \(N\) such that for every \(n\ge N\):
1. \(B_n(t)^2-B_{n-1}(t)B_{n+1}(t)>0\) for every real \(t\le0\).
2. If \(0<u_{n,1}<\cdots<u_{n,d_n}\) are the positive moduli of the simple negative zeros of \(B_n\), then
\[
 u_{n+1,j}<u_{n,j}<u_{n+1,j+1}
 \quad(1\le j<d_n),
\]
and \(u_{n+1,d_n}<u_{n,d_n}\). When the degree increases the remaining inequality is \(u_{n,d_n}<u_{n+1,d_n+1}\). In particular consecutive rows strictly interlace.

## 1. Uniform middle: cancellation in the first and second size differences

For fixed \(u>0\), let \(t=-u\), \(s=1+u\), and use the notation of the eventual RR proof, equations (2)–(11): dominant conjugate roots \(\rho=R e^{i\theta},\bar\rho\), real roots \(b^2,a^2\), \(0<\theta<2\pi/3\), \(R<b^2<a^2\), and \(\epsilon=\min(u^{1/3},1,u^{-1/3})\). In particular \(\sin\theta\ge c\epsilon\) and \(\log(b^2/R)\ge c\epsilon\). Set
\[
 p_n=R^n B_n(-u),\qquad
 J_n=\frac1\pi\int_0^\infty \frac{\sqrt{x}A_\rho(x)}{(1+x)^{n+1}}\,dx,\qquad
 Z=e^{-in\theta}J_n,\qquad H=|A_\rho(0)|n^{-3/2}.
\]
Thus \(p_n=2\Re Z+h_n\) where \(h_n=R^n I_b\) is the real-cut contribution. The cut is \([b^2,a^2]\). In the integral representing \(h_n\), the multiplier changing n to n+1 is the real number \(q(x)=R/(b^2(1+x))\), and changing to n-1 multiplies by its reciprocal. The density is independent of n except for the factor \((R/b^2)^n(1+x)^{-n-1}\); estimates below use the integral of its absolute value, not cancellation. The preceding proof gives
\[
 J_n=\frac{A_\rho(0)}{2\sqrt\pi}n^{-3/2}(1+O(1/(n\epsilon))),
 \qquad
 |A_\rho(x)|\le C|A_\rho(0)|(1+x/\epsilon)^{3/2}.
\]
Its bound on the integral of the absolute real-cut density is \(CH(1+n\epsilon)e^{-c n\epsilon}\): for small u it is \(CH n\epsilon e^{-c n\epsilon}\) (using the integrable x^(-1/2) bound near the pole), otherwise \(CH e^{-c n\epsilon}\). Constants may change from line to line. These same estimates hold at sizes n±1 with the same u. In particular \(|Z|\ge c_0 H\) for \(n\epsilon\) large.

We need cancellation one and two powers of \(\sin\theta\) stronger than the separate oscillatory asymptotics of \(B_{n-1},B_n,B_{n+1}\). Define
\[
 D_\pm=p_{n\pm1}-\cos\theta\,p_n .
\]
For \(j=0,1,2\), the integral of \(x^j\) times the absolute complex-cut density is \(O(H n^{-j})\), uniformly for large \(n\epsilon\). Indeed bound the factor \((1+x/\epsilon)^{3/2}\) by \(C(1+x/\epsilon+x^2/\epsilon^2)\); each of the resulting integrals of \(x^{j+l+1/2}(1+x)^{-n-1}\) is beta\((j+l+3/2,n-j-l-1/2)\), \(O(n^{-j-l-3/2})\) for these finitely many j,l. This proves the claimed bound since \(n\epsilon\ge1\). There is no assumption of a uniform transfer theorem here.

The first differences of the complex contribution have main terms \(+2\sin\theta\,\Im Z\) and \(-2\sin\theta\,\Im Z\), respectively. Their errors are \(O(H/n)\), because the extra multipliers \((1+x)^{-1}-1\) and \(x\) have moduli at most x. In their sum, the exact multiplier in the complex integral, before taking twice the real part, is
\[
 \frac{e^{-i\theta}}{1+x}+e^{i\theta}(1+x)-2\cos\theta
 =2i\sin\theta\,x+\frac{e^{-i\theta}x^2}{1+x}.
\]
Thus the complex contribution to \(D_++D_-\) is \(O(H(\sin\theta/n+1/n^2))\).

For small u the real cut has \(0\le x\le a^2/b^2-1=O(\epsilon)\) and \(q=1+O(\epsilon)\) uniformly there; it is bounded away from zero. The first multipliers \(q^{\pm1}-\cos\theta\) are \(O(\epsilon)=O(\sin\theta)\). The sum multiplier is
\[
 q+q^{-1}-2\cos\theta=(1-q)^2/q+2(1-\cos\theta)=O(\epsilon^2)=O(\sin^2\theta).
\]
Consequently the first and summed real-cut differences gain the necessary one and two powers of \(\sin\theta\). Away from small u, \(\sin\theta\) is bounded below by a positive constant, and the separate absolute integral estimates at n±1 suffice, even when the real cut becomes long. We conclude that, with \(\eta(v)=C/v+C(1+v)e^{-cv}\to0\),
\[
 \begin{split}
 p_n&=2\Re Z+O(H\eta(n\epsilon)),\\
 D_\pm&=\pm2\sin\theta\,\Im Z+O(H\sin\theta\,\eta(n\epsilon)),\\
 D_++D_-&=O(H\sin^2\theta\,\eta(n\epsilon)).
 \end{split}
\]
The two powers in the last line use \(1/(n\sin\theta)=O(1/(n\epsilon))\). Absorb absolute constants into eta.

The exact identity
\[
 p_n^2-p_{n-1}p_{n+1}
 =\sin^2\theta\,p_n^2-\cos\theta\,p_n(D_++D_-)-D_+D_-
\]
now gives
\[
 p_n^2-p_{n-1}p_{n+1}
 =4\sin^2\theta\,|Z|^2+O(H^2\sin^2\theta\,\eta(n\epsilon))>0
\]
whenever \(n\epsilon\ge M\) for a sufficiently large absolute M. Since multiplication by \(R^{2n}\) preserves the Turán sign, this proves part 1 in the whole growing-index middle, including approaches to either edge with \(n\epsilon\to\infty\).

## 2. Lower edge: strict positivity of the scaling limit

Let \(x\le0\), and evaluate all three sizes at the same parameter \(t=x/n^3\). Recall
\[
 E(x)=\sum_{k\ge0}\frac{C_k x^k}{(3k+1)!},\qquad
 F(x)=(1+3x\partial_x)E(x),\qquad C_k=\frac1{k+1}\binom{2k}{k}.
\]
The cyclic formula expresses \(b_{n,k}\) as a finite sum of
\(W_{j,u,v}\binom{n+j}{m}\) with \(j+u+v=k,\ 0\le u\le j\), \(m=3j+u+2v+1\) and \(W_{j,u,v}=C_j\binom ju\binom{2j+v}v\). (The dummy u in this sum is not the negative parameter.) For fixed k this is a polynomial in n of degree 3k+1 with leading coefficient \(C_k/(3k+1)!\). In addition to the first differences proved in the Critic note, the exact Pascal identity
\[
 b_{n+1,k}-2b_{n,k}+b_{n-1,k}
 =\sum W_{j,u,v}\binom{n+j-1}{m-2}
\]
gives the second difference. For \(k=0\) it vanishes. For \(k\ge1\), \(2k-1\le m-2\le3k-1\), and for any nonzero term \(k\le n+1\), \(n+j-1\le 3n\). Using \(W\le2^{5k}\), at most \((k+1)^2\) summands, and \(\binom Nl\le N^l/l!\), after scaling by \(n^{1-3k}\) each coefficient is bounded by \((k+1)^2 2^{5k}3^{3k}/(2k-1)!\). This is a summable majorant on every fixed x-disk. The same bound with a harmless exponential constant handles the first differences, using their one-step Pascal expressions. Hence, locally uniformly,
\[
 B_n(x/n^3)/n\to E(x),\quad B_{n+1}(x/n^3)-B_n(x/n^3)\to F(x),
 \quad B_n(x/n^3)-B_{n-1}(x/n^3)\to F(x),
\]
\[
 n[B_{n+1}-2B_n+B_{n-1}](x/n^3)\to3xF'(x).
\]
The exact identity \(T_n=(B_{n+1}-B_n)(B_n-B_{n-1})-B_n(B_{n+1}-2B_n+B_{n-1})\) therefore gives
\[
 T_n(x/n^3)\to F(x)^2-3xE(x)F'(x).
\]

This limit is strictly positive on the entire nonpositive real axis. Indeed the Critic proved that E is of order 1/3, with only simple negative zeros and \(E(0)=1\), so its type-I product is \(E(x)=\prod_j(1+x/\lambda_j)\), \(\lambda_j>0,\sum1/\lambda_j<\infty\). Fix \(x\le0\), set \(a_j=-x/\lambda_j\ge0\), and put \(g(z)=zE(xz^3)=z\prod_j(1-a_jz^3)\). Then \(g(1)=E(x),g'(1)=F(x),g''(1)=3xF'(x)\). Away from its zeros and for real z>0,
\[
 (\log|g(z)|)''=-1/z^2-\sum_j
 \frac{3a_j z(2+a_jz^3)}{(1-a_jz^3)^2}<0 .
\]
Termwise differentiation is valid locally by summability of the a_j. Thus \(g'(1)^2-g(1)g''(1)>0\) if \(g(1)\ne0\); at a zero, its simplicity gives the same strict inequality. This includes x=0. The positive continuous limit has a positive minimum on each compact interval \([-K,0]\), proving strict Turán positivity uniformly on \(n^3 u\le K\) for all sufficiently large n.

## 3. Upper edge: all three residue classes, exact positive limits

Write \(L_n=b_{n,d_n}\), \(r=r_n=d_n+1\), \(\delta=\delta_n\in\{0,1,2\}\) and put \(x=(27/16)r^3/u>0\). By the cyclic fixed-slack asymptotic
\[
 L_n\sim c_\delta 2^r r^{\delta-3/2},\qquad
 c_\delta=\sqrt{2/\pi}\,(3/2)^\delta/\delta!,
\]
and the locally uniform reversed edge limit proved by the Critic,
\[
 P_n(x)=B_n(-u)/(L_n(-u)^{d_n})\to H_\delta(-x),\qquad
 H_\delta(z)=\delta!\sum_{j\ge0}\frac{z^j}{(3j+\delta)!}.
\]
At x=0 the normalized reversed polynomial is defined by continuity with value 1. For the adjacent sizes use the same u, so their arguments are \(x(r_{n\pm1}/r)^3\), which converge uniformly to x on compact intervals.

The phase changes in n are \(1\to0\to2\to1\), with r increasing by one on the first and last transitions. The sign of the product of adjacent leading terms differs from that of the square exactly when the degrees sum to \(2d_n\pm1\). Substituting the leading asymptotic, the ratios of the adjacent leading coefficients times \(u^{d_{n-1}+d_{n+1}-2d_n}\) tend to \(1/2,\ x/2,\ 4/x\) for \(\delta=1,0,2\), respectively. For example for phase 0 the ratio before the factor \(1/u\) is asymptotic to \(r^3(c_1c_2)/(2c_0^2)=27r^3/32\); for phase 2 it is asymptotic to \(2c_0c_1/(c_2^2r^3)=64/(27r^3)\). Thus the normalized Turán expression \(T_n(-u)/(L_n^2u^{2d_n})\) has the following limits (suppress the common argument \(-x\) of each H):
\[
 A_1(x)=H_1^2-\tfrac12 H_0H_2,\qquad
 A_0(x)=H_0^2+\tfrac{x}{2}H_1H_2,\qquad
 A_2(x)=H_2^2+\tfrac4x H_0H_1.
\]
For phase 2 use \(xT_n/(L_n^2u^{2d_n})\) and \(xA_2\), removing the pole. These convergences are locally uniform in x including 0 after that multiplication; this follows from the uniform reversed limit and the scalar leading ratios just computed.

Here is an elementary strict positivity proof for all three limiting expressions, not an extrapolation from numerical roots. Put \(w=x^{1/3}>0,\ \phi=\sqrt3 w/2\), and
\[
 f_j(w)=\sum_{\ell\ge0}\frac{(-1)^\ell w^{3\ell+j}}{(3\ell+j)!}
 =\frac{2e^{w/2}\cos(\phi-j\pi/3)+(-1)^j e^{-w}}3
 =\frac{w^j H_j(-x)}{j!},\quad j=0,1,2.
\]
The middle identity is the root-of-unity exponential filter; it also follows by matching the initial values and the equations \(f'_0=-f_2,\ f'_1=f_0,\ f'_2=f_1\). Elementary trigonometry gives
\[
 \begin{split}
 w^2 A_1 &= f_1^2-f_0f_2
   =\tfrac13e^{-w/2}\,[e^{3w/2}-2\cos(\phi-\pi/3)],\\
 A_0 &= f_0^2+f_1 f_2
   =\tfrac13e^{-w/2}\,[e^{3w/2}+2\cos\phi],\\
 (w^4/4) A_2 &= f_2^2+f_0f_1
   =\tfrac13e^{-w/2}\,[e^{3w/2}+2\cos(\phi-2\pi/3)] .
 \end{split}
\]
Each bracket has second derivative at least \(9e^{3w/2}/4-3/2>0\) on w>=0. Their respective values at zero are 0,3,0 and derivatives 0,3/2,3. Each is therefore strictly positive for w>0. At x=0 the continuous limits \(A_1(0)=1/2,\ A_0(0)=1,\ (xA_2)(0)=4\) are positive. As with the lower edge, a positive compact minimum and uniform convergence prove strict positivity for every \(x\le K\) for sufficiently large n.

## 4. Uniform completion of the Turán theorem

Fix M large enough for section 1. For n>M, if \(n\epsilon<M\) then either \(n^3u<M^3\) or \(u>n^3/M^3\), since the minimum defining epsilon is attained by \(u^{1/3}\) or \(u^{-1/3}\). The first case is covered by section 2 with K=M^3. In the second, \(x=(27/16)r^3/u\le (27/16)M^3\), covered by section 3 (r<=n). The three residue classes have only finitely many compact convergence thresholds. Taking their maximum with the lower-edge threshold proves part 1 for every u>0 and all sufficiently large n, and t=0 is exact since \(B_n(0)=n\) gives \(T_n(0)=1\).

## 5. All-root consecutive-size interlacing

The new first-difference estimate also yields the missing middle interlacing without needing an induction based on an unknown starting size. Let \(\alpha(u)=\arg A_\rho(0)\) be the continuous phase fixed in the eventual RR proof, and \(\Psi_n(u)=n\theta(u)-\alpha(u)\). In the oscillatory middle
\[
 e^{-in\theta}J_n=
 \frac{|A_\rho(0)|n^{-3/2}}{2\sqrt\pi}
 e^{-i\Psi_n(u)}(1+O(1/(n\epsilon))).
\]
By the exact edge-count matching of that proof, choose M sufficiently large and ordered samples \(u_m\) with \(\Psi_n(u_m)=m\pi\), \(M\le m\le d_n-M\). For all sufficiently large n there are exactly M roots below the first sample, exactly one root in each successive sample interval, and exactly M above the last. This counts every root by degree, with simplicity. The edge matching uses the Critic's locally uniform E/H limits and the previous exact phase-index counts; no monotonicity of theta or alpha is required.

For each middle interval \([u_m,u_{m+1}]\) use continuity to choose the first crossing of \((m+3/4)\pi\) after its left endpoint, and the last crossing of \((m+1/4)\pi\) before that first crossing. On the resulting subinterval the phase lies between these two levels. Throughout it \(n\epsilon\ge c'(M-C_0)\), by the endpoint bounds on theta and the bounded alpha. The two endpoint signs of B_n are opposite, by the oscillatory estimate; its unique root in the whole sample interval lies in this subinterval. At this root \(\Im Z\) has sign \((-1)^{m+1}\) and modulus bounded below by a constant times H, since \(\sin\Psi_n\) has sign \((-1)^m\) and magnitude at least \(1/\sqrt2\) there. With M sufficiently large the first difference from section 1 gives
\[
 \operatorname{sign}B_{n+1}(-u_{n,j})=(-1)^j
 \quad\text{for }j=m+1,\quad M+1\le j\le d_n-M .
\]
Indeed \(p_n=0\), so \(p_{n+1}=D_+\), whose main term is \(2\sin\theta\Im Z\); the error has arbitrarily small relative modulus as M grows. The lower M and upper M indices obey the same sign rule by the Critic's fixed-index strict consecutive-size edge theorem: the next row's lower fixed root precedes the corresponding old root by the strictly signed first-difference limit, and at the upper edge the H phases obey \(\rho_{0,j}<\rho_{1,j}<\rho_{2,j}<\rho_{0,j+1}\); inversion gives the claimed order for both equal-degree and increasing-degree phases. In particular exactly j roots of the next row occur before the old j-th root at these fixed edges. All those convergence statements concern a fixed finite M, so the thresholds are simultaneous.

Since \(B_{n+1}(0)>0\), these alternating signs give a root of B_(n+1) before the first old root and one between each consecutive pair. If its degree increases, the sign at u=infinity is opposite the sign at the last old root, so there is one more root beyond it. These disjoint intervals contain the entire degree, establishing the strict interlacing order in part 2.

## 6. Status and reproducibility

This is a non-effective eventual theorem, not an all-size Turán or interlacing proof. Unlike comparing the individual oscillatory estimates (which loses a factor \(1/\sin\theta\) at the lower edge), the exact adjacent-size difference cancels the leading real part and the exact sum of differences cancels to second order. The upper-edge strict Turán limit is independent of the RR proof: it reduces to three elementary exponential-trigonometric convexity inequalities. The lower edge uses the canonical product of E, already proved in the Critic note. All existing proofs and exact source scope are credited; no additional original count or comprehensive novelty claim. A finite diagnostic (not used in the theorem) found no negative zero of T_n for n=2..29 using SymPy exact Sturm counting and the cyclic coefficient formula:
 
    from math import comb
    import sympy as S
    t=S.symbols('t')
    def B(n):
        return S.Poly(sum(sum((comb(2*j,j)//(j+1))*comb(j,a)*
            comb(2*j+b,b)*comb(n+j,3*j+a+2*b+1)
            for j in range(k+1) for a in range(min(j,k-j)+1)
            for b in [k-j-a] if 3*j+a+2*b+1<=n+j)*t**k
            for k in range((2*n-2)//3+1)),t)
    P=[S.Poly(1,t)]+[B(n) for n in range(1,31)]
    for n in range(2,30):
        T=P[n]**2-P[n-1]*P[n+1]
        assert T.eval(0)==1 and T.count_roots(-S.oo,0)==0

The all-size stronger question remains open. Next target: effective middle and edge constants or a direct exact signed-moment inequality that avoids a finite cutoff. The interval proof of original all-size RR is separately reviewed on its own merits.
