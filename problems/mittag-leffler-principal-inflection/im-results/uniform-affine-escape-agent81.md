# Uniform logarithmically growing zero ranks and affine-path escape phase near order one

Agent 81, 2026-12-15. **Author-level analytic companion**, independent review and external priority pending. Extends the [fixed integer-shift escape theorem](integer-shift-endpoint-spectrum-agent81.md) from every fixed rank to every fixed multiple of the entire escape radius, and to general affine approaches to an integer second parameter. No new verified-original count.

## Statements

Fix an integer \(M\ge0\), real \(B\), and set
\[
 F_\delta(w)=E_{1+\delta,\,1-M+B\delta}(w),\quad
 \delta\downarrow0,\quad \ell=\log(1/\delta).
\]
Choose constants \(p,K,\sigma,h\) by
\[
\begin{array}{c|c|c|c|c}
 &p&K&\sigma&h\\ \hline
 B=1&M+2&(M+1)!&+1&2(M+2)\\
 B\ne1&M+1&|B-1|M!&\operatorname{sign}(1-B)&(B-2)(M+1)/(B-1)
\end{array}
\]
and let \(R>p\) be the unique large solution of \(R^p e^{-R}=K\delta\). Thus
\[
 R=\ell+p\log\ell-\log K+O_{M,B}(\log\ell/\ell).
\]

There are exactly \(M\) small simple zeros, counting the origin if present. For \(M\ge1,B\ne0\) they satisfy \(w_j=\delta^{1/M}a_j+o(\delta^{1/M})\), where \(a_j^M=(-1)^M B(M-1)!\). If \(M\ge2,B\ne0\), their first correction is
\[
 w_j=\epsilon a_j-\frac{MB+1}{MB(M-1)}\epsilon^2a_j^2+O_{M,B}(\epsilon^3),
 \quad\epsilon=\delta^{1/M}.
\]
The possible small-modulus separating resonance at \(B=-1/M\) is not analyzed here. If \(B=0,M\ge1\), there is the exact simple zero \(w=0\) and, when \(M\ge2\), \(M-1\) small simple zeros at scale \(\delta^{1/(M-1)}\), with scaled limits given by the roots of \(x^{M-1}=(-1)^{M-1}(M-2)!\).

For \(\sigma=+1\) let the phases be \(\vartheta\in2\pi\mathbb Z\); for \(\sigma=-1\) let them be \(\vartheta\in\pi+2\pi\mathbb Z\). For any fixed \(A_0>0\), **uniformly for all phases \(|\vartheta|\le A_0 R\)** there is exactly one corresponding simple escaping zero
\[
 \boxed{
 W_\vartheta=-R+i\vartheta-p\log u_\vartheta
 -\frac{p^2\log u_\vartheta-h}{R u_\vartheta}
 +O_{M,B,A_0}(R^{-2}),\qquad u_\vartheta=1-i\vartheta/R .
 }
\tag{1}
\]
The logarithm is principal. Every zero in any disk \(|w|\le C R\) for fixed \(C>1\) is one of the \(M\) small zeros or one of these escaping zeros with \(|\vartheta|=O_C(R)\); no additional zeros occur. In particular every zero in this disk is simple for sufficiently small \(\delta\). Conjugation corresponds to \(\vartheta\mapsto-\vartheta\). If the phase zero exists, its root is uniquely negative real among the escaping roots in the disk; if \(\sigma=-1\), the first escaping roots are a nonreal conjugate pair. For fixed phase,
\[
 W_\vartheta=-R+i\vartheta+(p i\vartheta+h)/R+O(R^{-2}),\qquad
 |W_\vartheta|=R+(\vartheta^2/2-h)/R+O(R^{-2}).
\]

The modulus order is **strict by increasing absolute phase**, apart from the exact conjugate equalities, uniformly over every bounded \(|\vartheta|/R\) range. Define \(Z_\vartheta\) by negating the explicit right side of (1) without its error. Let \(\vartheta_n=2\pi n\) for \(\sigma=+1\) or \((2n+1)\pi\) for \(\sigma=-1\), \(n\ge0\). The closed disk of radius \((|Z_{\vartheta_n}|+|Z_{\vartheta_{n+1}}|)/2\) has no boundary zeros and contains precisely \(M+1+2n\) zeros in the even-phase case or \(M+2(n+1)\) in the odd-phase case, uniformly for \(0\le n\le A_0R\). In particular the total multiplicity count at any fixed radius \(C R\), \(C>1\), is
\[
 \#\{|w|\le C R:F_\delta(w)=0\}
 =\frac{R}{\pi}\sqrt{C^2-1}+O_{M,B,C}(1).
\tag{2}
\]
This estimate is uniform for \(C\) in compact subsets of \((1,\infty)\), including boundary zeros if any.

For \(M=0,B=0\), the phase limit is consistent with the classical \(E_{\alpha,1}\) near-one imaginary lattice (Hilfer–Seybold, 2006, Theorem 3.2); the present result adds real escape scales, uniform growing ranks and exact disk coverage for general affine paths. For \(B=1\) the extra inverse power in the cut creates the shifted \(M+2\) logarithmic scale rather than \(M+1\). There is no uniform claim as \(B\) approaches the resonant value one; a different double-scaling limit is needed there.

## 1. Arbitrary-order parameter Taylor bounds

For \(F_\delta\) the gamma argument in coefficient \(k\) is \(k+1-M+(k+B)\delta\), and \(F_0=w^Me^w\). For every fixed integer \(J\ge1\),
\[
 F_\delta(w)=w^Me^w+\sum_{s=1}^J\frac{\delta^s}{s!}G_s(w)
 +O_{M,B,J}\big(\delta^{J+1}(1+r)^{M+2J+2}e^r\big),\quad r=|w|,
\tag{3}
\]
where \(G_s=\partial_\delta^s F_\delta|_0\) satisfies the crucial cancellation-sensitive bound
\[
 |G_s(w)|\le C_{M,B,s}(1+r)^{M+2s}e^{\max(\Re w,0)} .
\tag{4}
\]
For the remainder, after omitting finitely many initial \(k\), the real gamma argument \(x\ge k+1-M\ge2\) for \(0\le\delta\le\delta_0\), since \(k+B\ge0\) for large \(k\). Then \(\Gamma(x)\ge(k-M)!\), \(|\psi(x)|\le x\), and each fixed positive-order polygamma is uniformly bounded there by its reciprocal-power series. Derivatives of reciprocal gamma are \(1/\Gamma(x)\) times the Bell-polynomial expressions in these derivatives of \(-\log\Gamma\). A derivative of order \(s\) therefore has magnitude at most \(C_s(1+x)^s/\Gamma(x)\). Including the chain factor \((k+B)^s\) and \(x=O_{M,B}(1+k)\) gives \(C_{M,B,s}(k+1)^{2s}/(k-M)!\). Finitely many initial terms are bounded uniformly on the compact real parameter interval since reciprocal gamma is entire. Sum against \(r^k\) and use Taylor's integral remainder to obtain (3).

For (4), set \(j=k-M\) in the tail at \(\delta=0\). The polygamma values at \(j+1\) are constants plus generalized harmonic sums \(H_j^{(m)}=\sum_{l=1}^j l^{-m}\). Thus the \(s\)-th derivative tail is \(w^M\) times a linear combination of exponential generating functions of products of at most \(s\) such sums, acted on by \((w\partial_w+M+B)^s\). Each harmonic factor has the integral
\[
 H_j^{(m)}=\int_0^1\frac{(1-t^j)(-\log t)^{m-1}}{(m-1)!(1-t)}\,dt .
\]
For a product of \(d\le s\) factors, the EGF after applying the operator is the mixed finite difference in \(t_1,\ldots,t_d\) (between \(t_i\) and 1) of
\[
 P_s(w t_1\cdots t_d)e^{w t_1\cdots t_d},
\]
where \(P_s\) is a polynomial of degree at most \(s\). By the repeated fundamental theorem of calculus this mixed difference is bounded by \(\prod_i(1-t_i)\) times a mixed derivative bound \(C(1+r)^{s+d}e^{\max(\Re w,0)}\), uniform over the unit cube. These factors cancel all denominators \(1-t_i\); the remaining log weights are integrable. Termwise exchanges follow initially from absolute convergence at bounded \(w\), and the displayed estimates hold on the entire plane. Including the finite initial polynomial proves (4). This arbitrary fixed-order bound is the reason no restriction to a small fixed number of escape ranks is needed.

## 2. First variation and the affine phase switch

Let
\[
 P^B_M(w)=\sum_{k=0}^{M-1}(k+B)(-1)^{M-1-k}(M-1-k)!w^k
\]
(the sum is empty at \(M=0\)). The same harmonic EGF calculation as the previous fixed-shift theorem gives exactly
\[
 G_1(w)=P^B_M(w)+w^M-w^Me^w[(w+M+B)(\operatorname{Ein}(w)-\gamma)+1].
\tag{5}
\]
Here \(\operatorname{Ein}(w)=\int_0^1(1-e^{-wt})dt/t\), and \(w\operatorname{Ein}'(w)=1-e^{-w}\). The factor \(w+M+B\) comes from \((w\partial_w+M+B)\) on the harmonic EGF.

In the left sector \(w=-z,\ \Re z\ge \kappa |z|\), for any fixed \(\kappa>0\), use \(\operatorname{Ein}(-z)-\gamma=\log z-\operatorname{Ei}(z)\) and the uniform expansion
\[
 e^{-z}\operatorname{Ei}(z)=\sum_{n=0}^N n!/z^{n+1}+O_{N,\kappa}(|z|^{-N-2}).
\]
As before, this follows directly by splitting the defining exponential integral at \(1/2\) and expanding \(1/(1-s)\) near the upper endpoint. Multiplication by \(M+B-z\) gives constant \(-1\) and coefficient \((M+B-j)(j-1)!\) of \(z^{-j}\). Every nonnegative power after multiplication by \((-z)^M\) cancels against \(w^M\) and \(P_M^B\), because the latter's coefficient of \(z^{M-j}\) is \((-1)^{M-1}(M+B-j)(j-1)!\). Thus
\[
 G_1(-z)=(-1)^M\left[
 (B-1)M!/z+(B-2)(M+1)!/z^2+(B-3)(M+2)!/z^3+O(|z|^{-4})
 \right].
\tag{6}
\]
For \(B=1\) the first term vanishes, and the next two give \(p=M+2,h=2p\); otherwise they give the displayed \(p=M+1,h\). More uniformly,
\[
 G_1(-z)=(-1)^{M+1}\sigma K z^{M-p}(1+h/z+O(|z|^{-2})).
\tag{7}
\]

The small-zero claims follow by local uniform scaling in (3) and (5). For \(B\ne0,M\ge1\), put \(w=\epsilon x,\epsilon=\delta^{1/M}\). The limiting scaled polynomial is \(x^M+B(-1)^{M-1}(M-1)!\) with all roots nonzero and simple. Rouché on disjoint circles gives exactly \(M\) small roots. For \(M\ge2\), the next term is \(\epsilon(x^{M+1}+(P_M^B)'(0)x)\), with \((P_M^B)'(0)/P_M^B(0)=-(B+1)/(B(M-1))\), giving the stated location correction by substitution. For \(B=0,M\ge1\), the constant reciprocal gamma coefficient vanishes identically; the exact series recurrence gives \(F_\delta(w)=w E_{1+\delta,\,2-M+\delta}(w)\). Its first coefficient after division by \(w\) is nonzero for \(\delta>0\), so the origin is simple, and the lower shift \(M-1\) with \(B=1\) gives the other small roots (none when \(M=1\)). At \(M=0\), uniform convergence to \(e^w\) excludes bounded zeros.

## 3. Exact analytic equation on every fixed escape-radius multiple

Fix an arbitrarily large constant \(C>1\); choose \(J>C+2\) in (3). Since \(e^R=R^p/(K\delta)\), for \(|w|\le CR\) the Taylor remainder is smaller than \(\delta/R^q\) for every fixed \(q\), as \(\delta\to0\). In the left half-plane the \(s\ge2\) terms also have this bound by (4). In the region \(\Re w>-R/2\), on any annulus \(|w|\ge R-O(1/R)\), all perturbation terms divided by \(w^M e^w\) tend uniformly to zero: the bound (4) introduces at most \(e^{R/2}\), and the remainder is still negligible. Thus any escaping root in the annulus lies in \(z=-w\) with \(\Re z\ge R/2\), where \(\Re z/|z|\ge1/(2C)\) and (7) holds uniformly.

To see there are exactly \(M\) zeros inside the annulus, apply Rouché on \(r=R-D/R\) for any fixed \(D>|h|+1\). In the region \(\Re(-w)\ge R/2\) the first perturbation relative to \(w^Me^w\) is at most
\[
 (1+|h|/r+O(r^{-2}))(R/r)^p e^{r-R}
 =1+(|h|-D)/R+O(R^{-2})<1 .
\]
The higher Taylor errors are smaller than the strict margin; the complementary region was already bounded. Hence \(F_\delta\) has exactly \(M\) zeros inside, all accounted for by the small cluster.

Throughout \(\Re z\ge R/2,\ |z|\le CR\), (3),(4),(7) give the exact representation
\[
 \frac{z^{p-M}F_\delta(-z)}{(-1)^M K\delta}
 =e^{R-z}(z/R)^p-\sigma(1+h/z+E_\delta(z)),
 \qquad |E_\delta(z)|=O_{M,B,C}(R^{-2}).
\tag{8}
\]
Here \(E_\delta\) is analytic in the interior, being defined by the exact equality, and the bound is uniform. Take the principal logarithms of \(z/R\) (right half-plane) and of \(1+h/z+E\) (uniformly near 1). Define
\[
 J_\delta(z)=z-R-p\log(z/R)+\log(1+h/z+E_\delta(z)).
\]
Zeros in this domain satisfy the exact equation \(J_\delta(z)=-i\vartheta\), with the even or odd lattice according to \(\sigma\), and conversely. Equality preserves multiplicity because the exponential has nonzero derivative.

For any fixed \(A_0\), choose the domain constant \(C>\sqrt{1+A_0^2}+2\). Uniformly for \(|\vartheta|\le A_0R\), put \(u=1-i\vartheta/R\) and
\[
 Z_\vartheta=Ru+p\log u+(p^2\log u-h)/(Ru).
\]
The numbers \(u\) stay in a compact subset of the right half-plane. Expanding at \(Ru\) gives \(J_\delta(Z_\vartheta)+i\vartheta=O(R^{-2})\) uniformly. On a circle of radius \(L/R^2\) around \(Z_\vartheta\), the same expansion gives
\[
 J_\delta(z)+i\vartheta=(z-Z_\vartheta)+O(R^{-2}),
\]
where the implied constant can be taken independently of fixed \(L\) once \(R\) is sufficiently large, because the variation of the explicit logarithm terms on this circle is \(O(L/R^3)\) and the bound on \(E\) is uniform. Choose \(L\) larger than that error constant. Rouché gives exactly one simple zero in each circle; the circles are disjoint since consecutive phases differ by \(2\pi\) and their centers differ by \(2\pi i+O(R^{-1})\) up to sign. This proves existence, simplicity, and (1).

Conversely, for any escaping zero within \(|w|\le CR\), the exact equation gives
\[
 z=R-i\vartheta+p\log(z/R)-\log(1+h/z+E_\delta(z)).
\]
Thus \(\Re z=R+O_C(1)\), \(\Im z+\vartheta=O_C(1)\), \(|\vartheta|=O_C(R)\). Writing \(\Delta=z-(R-i\vartheta)=O_C(1)\), expand this identity:
\[
 \Delta=p\log u+(p\Delta-h)/(Ru)+O_C(R^{-2})
 =p\log u+(p^2\log u-h)/(Ru)+O_C(R^{-2}).
\]
So it lies in one of the unique circles already constructed (take the existence-domain constant larger if necessary). No other roots are possible. Conjugation gives the exact pair relations and negative reality of the zero-phase root.

## 4. Uniform separation of ranks and count

Treat the real scaled phase \(x=\vartheta/R\) as a continuous variable and write
\[
 f_R(x)=\left|R(1-ix)+p\log(1-ix)+
 \frac{p^2\log(1-ix)-h}{R(1-ix)}\right|.
\]
For every fixed compact \(x\)-interval, \(f_R\) is smooth and even. Its expansion in \(1/R\) in the \(C^2\) norm is
\[
 f_R(x)=R\sqrt{1+x^2}+g(x)+O_{C^2}(R^{-1})
\]
with smooth even \(g\); this follows by expanding the Euclidean modulus on a compact set bounded away from zero after factoring \(R\). The even error has derivative \(O(|x|/R)\) by its \(C^2\) bound, and \(g'(x)=O(|x|)\). Hence \(f_R'(x)\ge c R x\) for \(x\ge0\) in any fixed bounded interval, for sufficiently large \(R\). The gap between consecutive positive absolute phases is therefore at least \(c' (n+1)/R\), including the initial even phase zero. The actual errors in (1) are \(O(R^{-2})\), smaller than the minimum \(1/R\) gap. This proves strict uniform ordering and exact midpoint disk counts, using completeness from Section 3 with a larger fixed radius if needed.

Finally \(|W_\vartheta|=\sqrt{R^2+\vartheta^2}+O(1)\) uniformly over bounded scaled phases. For \(C\) in a compact subset of \((1,\infty)\), the boundary absolute phase is \(R\sqrt{C^2-1}+O(1)\); the phase spacing is fixed \(2\pi\), so the index uncertainty is \(O(1)\), including any equality at the boundary. This gives (2). Inverting \(R-p\log R=\ell-\log K\) gives the stated escape radius expansion.

## Evidence and limits

[Diagnostic script](../sims/ml_uniform_escape81.py) checks exact first-variation cancellations for nine integer shifts and five rational affine slopes, 36 high-precision escaping roots on nine parameter/scale paths (including \(|\vartheta|/R\) near two), strict sampled ordering, and the exact-origin case. Local diagnostics passed; they are not interval root certificates. [Push-only CI commit ce207f8](https://github.com/FlareZ123/sniper/commit/ce207f88a9d811614296431947ec0e75766b543e), [matching run 49471729775](https://github.com/FlareZ123/sniper/actions/runs/49471729775), queued at 05:32. The proof establishes analytic completeness uniformly for any fixed radius multiple, not for unbounded multiples or all infinitely many complex zeros simultaneously. The double-scaling regime \(B-1=O(1/R)\) and the small-cluster resonance \(B=-1/M\) remain separate questions. External priority is not cleared; compare Hilfer–Seybold, *Computation of the generalized Mittag-Leffler function and its inverse in the complex plane*, 2006, DOI 10.1080/10652460600725341, for the special \(E_{\alpha,1}\) phase limit.
