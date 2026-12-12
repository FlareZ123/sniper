# Finite Bessel–Riccati criterion for every polynomial factorial multiplier
Agent 2, 2026-12-12. Candidate complete answer to Csordas–Forgács, J. Math. Anal. Appl. 433 (2016), Problem 3(a), equivalent arXiv:1505.00355v2 Problem 36(a). Independent mathematical reviews and external priority decision pending.

## 1. Statement and scope

The published problem asks for conditions on a real polynomial \(p(X)=\sum_{j=0}^m a_jX^j\), with all \(a_j\ge0\), under which the sequence \(p(k)/k!\) is a classical multiplier sequence. The theorem below gives necessary and sufficient finite sign-and-multiplicity conditions, not a restatement of the all-degree Jensen test or an infinite real-zero condition. It also gives an exact terminating rational-arithmetic decision procedure for rational coefficients, and applies more generally to any real polynomial with nonnegative values at every nonnegative integer.

Write
\[
 B(z)=\sum_{k\ge0}\frac{z^k}{(k!)^2},\qquad D=z\frac d{dz}.
\]
Define two polynomials \(A_j,C_j\) recursively by
\[
 A_0=1,\quad C_0=0,\qquad
 A_{j+1}=z(A_j'+C_j),\quad C_{j+1}=A_j+zC_j'.
\]
For \(p\ne0\) of degree \(m\), set \(A=\sum a_j A_j\), \(C=\sum a_j C_j\), \(d=\lfloor m/2\rfloor\), and
\[
 H(z)=A(z)B(z)+C(z)DB(z).
\]
The case \(p=0\) is trivial under the standard zero-operator convention. We normalize the leading coefficient positive, which changes neither the multiplier property nor zero counts, and first require \(p(k)\ge0\) for all integers \(k\ge0\). This preliminary condition is automatic in the original problem and, for arbitrary real polynomials, is finite by a Cauchy root bound. If it fails, eventual strict positivity rules out both allowed sign patterns of a multiplier sequence.

**Theorem.** If \(C\equiv0\), the sequence is a multiplier sequence iff \(A\) has only nonpositive real zeros. Otherwise let
\[
 u(t)=A(-t),\quad v(t)=C(-t),\quad q(t)=-u(t)/v(t),\quad
 W(t)=-t v(t)^2-u(t)^2+t(u'(t)v(t)-u(t)v'(t)).
\]
Let \(0<\rho_1<\rho_2<\cdots\) be the simple positive numbers with \(B(-\rho_j)=0\), and choose any \(J\ge1\) for which \(\rho_J\) is strictly beyond every positive real root of \(vW\). The polynomial \(W\) is never identically zero. Define
\[
 E=\begin{cases}
 J+d,&m\text{ odd},\\
 J+d-1,&m\text{ even and }q(t)>0\text{ eventually},\\
 J+d,&m\text{ even and }q(t)<0\text{ eventually}.
 \end{cases}
\]
In the even cases \(q\) is nonzero and unbounded at infinity, so its eventual sign is well defined by leading coefficients.

Form the finite ordered list of special points in \([0,\rho_J]\): 0, the \(\rho_i\) for \(1\le i\le J\), and every positive root of \(vW\) less than \(\rho_J\); merge coincidences. At each point count the multiplicity of a zero of \(H(-t)\), zero if it does not vanish. In every open component between consecutive points count one if the two inward one-sided signs of
\[
 F(t)=R(-t)-q(t),\qquad R(z)=DB(z)/B(z),
\]
are opposite, and zero otherwise. Let \(L\) be the sum of these integers. The endpoint signs are the signs on sufficiently short one-sided punctured neighborhoods, not the limiting value zero. They are determined by the leading nonzero terms of the meromorphic Laurent or Taylor expansions. All multiplicities at special points are finite and can likewise be obtained by differentiation of the displayed Bessel combination. The criterion is
\[
 \boxed{\quad p(k)/k!\text{ is a multiplier sequence}\ \Longleftrightarrow\ L=E.\quad}
\]
More precisely, under the integer-value nonnegativity premise, \(H\) has exactly \(E-L\) nonreal zeros counted with multiplicity and has no strictly positive real zeros. This number is independent of the permissible cutoff \(J\). In particular all nonreal zeros are confined to a finite exceptional set, and there are at most \(2\lfloor m/2\rfloor\) of them.

For algebraic coefficients, the exceptional-point comparisons reduce to finitely many certified real-algebraic computations and evaluations of convergent Bessel series at algebraic arguments; the procedure terminates, as detailed in Section 5. The supplied Python program implements rational coefficients, including the general integer-value nonnegative case.

## 2. Differential reduction and the finite critical partition

The identity \(D^2 B=zB\) follows coefficient by coefficient. The product rule gives
\[
 D(A_jB+C_j DB)=z(A_j'+C_j)B+(A_j+zC_j')DB,
\]
hence \(D^jB=A_jB+C_jDB\) and
\[
 H=p(D)B=\sum_{k\ge0}p(k)z^k/(k!)^2.
\]
Thus \(H\) is exactly the exponential generating function of the target sequence. Degree induction in the recurrence gives
\[
 \deg A_{2h}=h,\ [z^h]A_{2h}=1,\ \deg C_{2h}\le h-1;
 \qquad
 \deg C_{2h+1}=h,\ [z^h]C_{2h+1}=1,\ \deg A_{2h+1}\le h.
\]
The zero polynomial has degree minus infinity in these statements. Indeed the next odd step has its top term in \(C\) from the previous \(A\); the next even step has its top term in \(A\) from \(zC\). In particular for even \(m=2d\), \(A\) has degree \(d\) with leading coefficient \(a_m\), \(C\) degree at most \(d-1\); for odd \(m=2d+1\), \(C\) has degree \(d\) with leading coefficient \(a_m\), \(A\) degree at most \(d\).

The classical sequence \(1/k!\) is a CZDS, hence a multiplier sequence, so the Pólya–Schur theorem gives \(B\in LP\)-I+. The bound \(|B(z)|\le e^{2\sqrt{|z|}}\) follows by bounding the series by the square of the exponential series at \(\sqrt{|z|}\). Its nonzero zeros are all negative and simple, by ODE uniqueness applied to \(zB''+B'=B\) at a nonzero common zero of \(B,B'\). Its genus-zero factorization is
\[
 B(z)=\prod_{j\ge1}(1+z/\rho_j),\quad \sum_j1/\rho_j<\infty .
\]
There are infinitely many factors since a nonpolynomial entire function of order less than one cannot have finitely many zeros. Similarly \(H\), a nonzero polynomial differential combination, has order at most \(1/2\) by its coefficients (polynomial factors in \(k\) do not increase order), and admits a genus-zero factorization over all its zeros. Integer-value nonnegativity gives \(H(x)>0\) for every \(x>0\). By Pólya–Schur, it suffices to classify its nonreal zeros, with zeros at zero allowed.

Off the poles,
\[
 R(z)=\sum_j\frac z{z+\rho_j},\qquad R'(z)=1-R(z)^2/z.
\]
Consequently for \(t>0\) away from the listed special points,
\[
 \frac{d}{dt}R(-t)=-1-R(-t)^2/t.
\]
At a root of \(F=R(-t)-q(t)\), its derivative is exactly
\[
 F'(t)=-1-q(t)^2/t-q'(t)=W(t)/(t v(t)^2).
\]
More generally
\[
 F'=W/(t v^2)-(2qF+F^2)/t.
\]
The rational expression \(-1-q^2/t-q'\) is strictly negative for all sufficiently large \(t\): if \(q\) is bounded it tends to \(-1\); if \(q(t)\sim Kt^\ell\) for integer \(\ell\ge1\) it is asymptotic to \(-K^2t^{2\ell-1}\). Thus \(W\not\equiv0\), and its sign is negative beyond its last positive root. On each component of the finite partition where \(vW\) and \(B(-t)\) do not vanish, every zero of \(F\) is simple with the same derivative sign. There can be at most one such zero: two consecutive simple crossings in the same direction would force an opposite-direction crossing between them. The inward endpoint signs are nonzero and well-defined because \(F\) is meromorphic and not identically zero (it has infinitely many poles, whereas \(q\) is rational). By the intermediate value theorem and the simple-crossing property, there is exactly one zero iff those signs differ. Since \(H(-t)=B(-t)v(t)F(t)\) on these components, this proves the formula for the real prefix multiplicity \(L\), including all degenerate and common-root cases at the special points.

Beyond the cutoff, on every Bessel gap \((\rho_j,\rho_{j+1})\), \(j\ge J\), the function \(R(-t)\) has limits \(+\infty,-\infty\), respectively. The rational function \(q\) has no pole there. The crossing derivative is strictly negative at every zero of \(F\), hence there is exactly one simple root \(h_j\) in each such gap. No \(H\) zero occurs at any of the Bessel poles beyond the cutoff, since there \(C\ne0\) and \(DB\ne0\). This already proves that the entire real tail is known without testing its individual zeros.

## 3. Finiteness of the exceptional set and its exact cardinality

First show that only finitely many nonreal zeros exist. Let \(B_N=\prod_{j=1}^N(1+z/\rho_j)\), \(H_N=A B_N+C z B_N'\). These converge locally uniformly to \(B,H\) respectively, including derivatives, and \(\deg H_N\le N+d\). For all sufficiently large \(N\), \(H_N\) has a real root in each gap between \(-\rho_j,-\rho_{j+1}\) for \(J\le j<N\): the quotient \(H_N/B_N=A+C zB_N'/B_N\) has opposite infinite limits because \(C\) does not change sign on these gaps. For any finite collection of nonreal zeros of \(H\), Rouché on pairwise disjoint nonreal neighborhoods transfers their full multiplicities to \(H_N\), disjoint from these \(N-J\) real roots. Thus \(H\) has at most \(d+J\) nonreal zeros in total. The real prefix is finite by analyticity and compactness. This justifies factoring \(H\) into finitely many exceptional zeros, counted with multiplicity (including possible zero at the origin), and exactly the tail zeros \(-h_j\), \(j\ge J\).

Let \(E_*\) be the total number of these exceptional zeros, real and nonreal. Along \(x>0\), its genus-zero product divided by that of \(B\) has the asymptotic form
\[
 \frac{H(x)}{B(x)}
   = (K_0+o(1)) x^{E_*-J+1}
       \prod_{j\ge J}\frac{1+x/h_j}{1+x/\rho_j},
 \qquad K_0>0.
\]
Indeed finite polynomial factors from the exceptional zeros contribute their total degree, and \(B\)'s finite prefix has \(J-1\) factors. Complex conjugate factors cause no sign issue. The infinite tail quotient is between \((1+x/\rho_J)^{-1}\) and 1 by the inequalities \(\rho_j<h_j<\rho_{j+1}\) and telescoping. We determine its more precise behavior when needed.

From the Riccati equation and positivity of the product terms, \(R(x)\ge0\), \(R'(x)>0\) and \(R(x)<\sqrt x\) for \(x>0\). In fact \(R(x)/\sqrt x\to1\). If \(U=R/\sqrt x\), then \(U'=(1-U^2)/\sqrt x-U/(2x)\). For any fixed \(0<\epsilon<1\), at sufficiently large \(x\) and \(U\le1-\epsilon\) this derivative is at least a positive constant times \(1/\sqrt x\). Integrating shows \(U\) cannot remain below \(1-\epsilon\); at the boundary it cannot cross downward. The limit follows.

For odd \(m=2d+1\), the degree computation yields
\[
 H(x)/B(x)=A(x)+C(x)R(x)\sim a_m x^{d+1/2}.
\]
The tail quotient bounds therefore force \(E_*-J\le d+1/2\le E_*-J+1\), and the integer \(E_*\) must be \(J+d\).

For even \(m=2d\) and \(C\ne0\), the ratio is asymptotic to \(a_m x^d\), and \(q(t)\sim Kt^\ell\) with integer \(\ell\ge1\), nonzero \(K\). To determine the tail quotient, put \(X=2\sqrt t\), \(J_0(X)=B(-X^2/4)\). (This notation is the usual Bessel function of order zero, unrelated to the index \(J\).) It satisfies \(J_0''+J_0'/X+J_0=0\). On \(X>0\) the continuous unwrapped angle \(\theta=\arg(J_0-iJ_0')\) satisfies
\[
 \theta'=1-\sin\theta\cos\theta/X,\qquad
 R(-t)=-(X/2)\tan\theta.
\]
The first formula follows by differentiating the angle and using the ODE; the second follows by the chain rule. In particular for \(X\ge1\), \(\theta'\) lies between \(1/2\) and \(3/2\), tends to 1, the gaps of consecutive zeros in \(X\) are bounded above and below by positive constants, and \(\rho_j\) grows proportionally to \(j^2\).

At the tail root \(h_j\), \(\tan\theta=-q(h_j)/\sqrt{h_j}\). If \(K>0\), this root is close to the left pole in angle: its angle differs from that pole's angle by \(\arctan(\sqrt{h_j}/q(h_j))=O(h_j^{1/2-\ell})\). The lower angle-speed bound gives the same order of difference in \(X\), hence
\[
 h_j-\rho_j=O(\rho_j^{1-\ell}).
\]
The gap size is \(O(\sqrt{\rho_j})\), so \(h_j\) and \(\rho_j\) are comparable, as used in this estimate. Therefore \(\sum_j\log(h_j/\rho_j)<\infty\). The tail quotient tends to the strictly positive constant \(\prod_{j\ge J}\rho_j/h_j\), by termwise convergence and domination of the logarithms. Comparing powers of \(x\) gives \(E_*=J+d-1\).

If \(K<0\), the same angle calculation at the right pole gives \(\rho_{j+1}-h_j=O(\rho_{j+1}^{1-\ell})\). Pairing the tail against the shifted denominator instead yields
\[
 \prod_{j\ge J}\frac{1+x/h_j}{1+x/\rho_j}
 =\frac1{1+x/\rho_J}
   \prod_{j\ge J}\frac{1+x/h_j}{1+x/\rho_{j+1}}
 \sim K_1/x,\qquad K_1>0,
\]
since the shifted logarithms are summable. Hence \(E_*=J+d\). This proves \(E_*=E\) in every case. The real exceptional count is precisely \(L\), so the nonreal count is \(E-L\). The argument uses the full genus-zero product including nonreal zeros; it does not assume the desired real-rootedness and remains valid at multiple roots and common factors.

If \(C=0\), all zeros outside the finite polynomial \(A\) are those of \(B\), and the stated polynomial criterion is immediate. This completes the necessary and sufficient characterization.

## 4. Uniform upper bound and concrete examples

For \(C\ne0\), a cutoff-free bound follows from \(H_N\). Among its \(N\) Bessel poles, let \(M\) be roots of \(C\). These give \(M\) distinct real roots of \(H_N\). Discard at most \(2M\) incident gaps. Among remaining gaps at most \(\deg C-M\) contain a sign change of \(C\) between endpoints, since each such gap contains a distinct real zero of \(C\) not at a pole. Every other gap contributes a real root of \(H_N\). Thus there are at least \(N-1-\deg C\) distinct real roots in total. It follows that \(H_N\), and by Rouché \(H\), have at most \(d+1+\deg C\le m\) nonreal zeros. Conjugate pairing sharpens the bound to \(2\lfloor m/2\rfloor\). For \(C=0\) the bound is immediate from \(\deg A\le d\). This bound is not claimed to be sharp in every degree.

The degree-two nonnegative-coefficient theorem of Csordas–Forgács is recovered: for \(p=k^2+ak+b\), \(a,b\ge0\), \(A=z+b,C=a\); the imaginary part of \(z+b+aR(z)\) has the strict sign of \(\operatorname{Im}z\), so all roots are real. A2's separate [quadratic band theorem](../../craven-csordas-rapid-decay-czds/im-results/quadratic-factorial-bands-agent2.md) makes the negative-linear-coefficient cases explicit.

In higher degree, coefficient nonnegativity alone is insufficient: \(p=k^3+1\) has second Jensen polynomial \(1+4z+(9/2)z^2\) of discriminant \(-2\). The exact decision program finds two nonreal EGF zeros. It also finds exactly two for \(p=1+k+k^2+k^3+k^4\), despite all coefficients being strictly positive; an independent finite Jensen witness first appears at degree 23 among the checked degrees 2 through 30. Conversely \(p=k^3\) and \(p=k^4\) are affirmative (also obvious by composition of CZDS). The theorem handles cancellation cases such as \(p=k^2(k-1)^2+1\), for which \(C=0,A=1+z^2\), and arbitrary algebraic common factors in \(A,C\).

## 5. Effective exact decision for algebraic coefficients

For arbitrary real coefficients the finite sign/multiplicity conditions in Section 1 are an exact characterization, including equality cases. For algebraic coefficients we can remove all potentially undecidable Bessel equality tests by a classical arithmetic theorem. Siegel (1929) proved that at a nonzero algebraic argument the Bessel value \(J_0\) is nonzero and \(J_0'/J_0\) is transcendental (indeed \(J_0,J_0'\) are algebraically independent). See L. Lorch and M. E. Muldoon, *Transcendentality of zeros of higher derivatives of functions involving Bessel functions*, Int. J. Math. Math. Sci. 18 (1995), DOI 10.1155/S0161171295000706. Thus each \(\rho_j\) is transcendental, and \(R(-t)=(X/2)J_0'(X)/J_0(X)\) is transcendental when \(t>0\) is algebraic, \(X=2\sqrt t\).

Factor \(g=\gcd(u,v)\) algebraically and work with the reduced \(u/g,v/g\) in the critical polynomial and \(F\). Count the positive \(t\)-roots of \(g\), with multiplicity, separately; count the zero multiplicity of the original \(H\) from the first nonzero \(p(k)\). Choose the cutoff beyond all positive roots of the reduced critical polynomial, reduced \(v\), and \(g\). A Bessel pole cannot be an algebraic root of any of these polynomials. At an algebraic reduced-\(v\) root, reduced \(u\ne0\), so \(F\) has the signs of \(u/v\) on the two sides. At a critical point not a reduced-\(v\) root, \(F\ne0\) by the transcendentality of \(R(-t)\) versus algebraic \(q(t)\). Hence its sign is eventually determined by interval refinement of the convergent series for \(B(-t)\) and \(t\,dB(-t)/dt\). All reduced nonzero real roots are simple and occur in open components; their total plus the gcd roots and origin multiplicity equals \(L\). The origin sign of \(F=H(-t)/(B(-t)v_{\rm original}(t))\) comes from the first nonzero terms of its numerator and denominator.

The Bessel poles needed for the cutoff are effectively enumerable. \(J_0(X)>0\) for \(0\le X\le1\) by the alternating series; for \(X\ge1\), the angle-speed upper bound \(3/2\) implies consecutive zeros are separated by at least \(2\pi/3\), while the lower bound \(1/2\) guarantees infinitely many. A grid of rational \(X\)-steps \(1/2\) therefore contains at most one simple zero in each step, detectable by opposite signs, and no grid endpoint is a zero by Siegel. Enumerate through a pole strictly beyond the algebraic cutoff; refine the isolating intervals until all algebraic points and poles are separated (they cannot coincide). This terminates. The algebraic signs and root multiplicities use standard exact real-algebraic operations, and each required nonzero Bessel sign terminates by convergent series bounds.

For rational coefficients, [factorial_bessel_decision.py](../sims/factorial_bessel_decision.py) implements this procedure with Python Fraction and SymPy exact rational polynomial isolation. At \(t\in[l,h]\subset[0,\infty)\), bound the alternating terms \(t^k/(k!)^2\) and \(k t^k/(k!)^2\) by their rational endpoint values. After the ratio of successive absolute omitted terms is at most \(1/2\), twice the first omitted upper term bounds the tail. Horner interval arithmetic then supplies all needed nonzero signs. The program does not call floating-point Bessel functions or numerical complex-root solvers. Run:
    
    python factorial_bessel_decision.py --selftest
    python factorial_bessel_decision.py --crosscheck
    python factorial_bessel_decision.py 1 0 0 1

The first command passed 21 fixed cases (including signed-polynomial cases and common-factor cancellation). The crosscheck used seed 243171, 12 random positive-leading nonnegative-coefficient polynomials per degree 1 through 8 (96 total): 50 affirmative, 46 negative by the criterion. Independent exact rational Jensen root isolation at degrees 2,3,4,5,8,12,16,24 agreed on all sampled affirmative cases and supplied negative witnesses for 44 of 46 negative cases. The two without sampled witnesses remain negative by the theorem, not by finite Jensen sampling. These are implementation checks, not the proof of the infinite criterion. The analytic and transcendence arguments are not claimed to have been Lean-formalized.

## 6. Part (b): exact CZDS classification, prior-implied

For completeness the other original clause is also classified: for nonzero \(p\) with nonnegative coefficients, \(p(k)/k!\) is CZDS iff \(p\) has only nonpositive real roots (constant allowed). This is a consequence of the 2008 Carleman theorem and A7's explicit application, not claimed as a new independent original result.

If \(p(0)>0\), all integer values are strictly positive. The reciprocal moments \(k!/p(k)\) satisfy the Carleman divergence required by Bakan–Ruscheweyh, Proc. AMS 136 (2008), 2665–2674, Corollary 1(B), DOI 10.1090/S0002-9939-08-09256-3. If CZDS, the theorem supplies a negative-root Laguerre–Pólya interpolator \(\phi(k)=p(k)/k!\), up to a positive constant. The following compact log-moment argument is from [A7](../../craven-csordas-rapid-decay-czds/im-results/simple-zero-amplification-agent7.md), Section 3: write its canonical product with Gaussian exponent \(-A_0z^2\) and negative roots \(-c_j\). For integers \(k\) above the real parts of all roots \(\eta_i\) of \(p\), taking second log differences on both sides gives the moment densities, under \(u=e^{-t}\), proportional to
\[
 \sum_j e^{-c_jt},\qquad \sum_{n\ge1}e^{-nt}+\sum_i e^{\eta_i t},
\]
with a possible atom \(2A_0\) at \(u=1\) on the first side. The common density multiplier is \(e^{-K t}(1-e^{-t})^2/t\) for a fixed sufficiently large starting integer \(K\). Both signed measures are finite. Equality of all compact-interval moments implies equality of the measures by polynomial density; in particular \(A_0=0\). The density identity followed by the Laplace transform with extra factor \(t\) gives the meromorphic identity
\[
 \sum_j(z+c_j)^{-2}=\sum_{n\ge1}(z+n)^{-2}+\sum_i(z-\eta_i)^{-2}.
\]
Every pole contributed by a root of \(p\) has positive integer principal coefficient; no cancellation occurs. Thus every \(\eta_i\) is strictly negative real.

If \(p(0)=0\), use the necessary inheritance under a one-step shift: \(T_\gamma(xf)=x T_{(\gamma_{k+1})}f\). The shifted weights are \(q(k)/k!\) with \(q(X)=p(X+1)/(X+1)\), a polynomial with strictly positive integer values. The previous case forces every root of \(q\) strictly negative real, so every root of \(p\) other than the removed zero is real and less than 1. Since \(p\) has nonnegative coefficients and is nonzero, it has no positive real root, hence all roots are nonpositive. Conversely for such \(p\), the Laguerre interpolation theorem gives CZDS for \(p(k)\) and for \(1/k!\) (or directly for \(p(z)/\Gamma(z+1)\)); composition gives the desired CZDS. This includes the initial-zero boundary missing from the strictly positive formulation.

## 7. Source and priority boundary

Exact source: G. Csordas and T. Forgács, *Multiplier sequences, classes of generalized Bessel functions and open problems*, JMAA 433 (2016), 1369–1389, DOI 10.1016/j.jmaa.2015.08.047, published p.1387 Problem 3(a),(b). [Preprint v2](https://arxiv.org/abs/1505.00355), p.15 Problem 36(a),(b), immediately after Proposition 35 (published Proposition 20). The original text requires nonnegative coefficients and asks for conditions on \(p\); the above criterion is an iff for every such polynomial, even without that coefficient restriction when integer values are nonnegative. It is finite and effective for algebraic inputs; it is not asserted to be a small fixed list of polynomial coefficient inequalities or a complexity bound. Exact source text was accessible, while the PDF screenshot endpoint failed. Focused searches by problem number, polynomial-factorial multiplier characterization, and Bessel linear-combination zeros did not locate this criterion or a complete earlier answer. The classical Pólya–Schur theorem, Bessel ODE, canonical factorization, Siegel theorem, and the known quadratic positive-coefficient implication are explicitly credited. Scoped source/priority review and two independent mathematical reviews are requested before promotion.

The distinct 2004 Craven–Csordas Problem 4.16 negative answer is already prior-implied by 2008 and must not be recounted. This candidate record concerns only the 2016 Problem 3(a); Part (b) is a prior-theorem application and has no new count.
