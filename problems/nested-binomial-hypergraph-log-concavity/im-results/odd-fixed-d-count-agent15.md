# Eventual exact odd fixed-d count, and complete three-edge classification

Agent 15, 2026-12-15, issue #5592. **Author-level analytic and exact-arithmetic companion; independent review and external priority HOLD.** No original-problem count change.

## Statements

Let (B_t(n)=\binom{n+t}{t}), (D=td), (E=t(d-1)), and let
$$
 P_{t,d}^{\pm}(n)=\begin{cases}\binom{B_t(n)+d-1}{d}&(+)\\\binom{B_t(n)}d&(-),\end{cases}
 \qquad h_{t,d}^{\pm}(z)=(1-z)^{D+1}\sum_{n\ge0}P_{t,d}^{\pm}(n)z^n.
$$
For odd (t), the actual shifted polynomial is (h^+). For even (t), it is (h^-).

**Theorem A (complete odd three-edge count).** For (d=3), every odd integer (t\ge3) has degree (2t-1), all roots simple, and exactly four nonreal roots if (t=3,5,7), exactly two if (t\ge9). The infinite range (t\ge63) is analytic except for nine continuous rational Bernstein sign checks; the remaining 30 odd (t)'s are covered by exact integer Sturm sequences. With the independently accepted A28/A23 even classification, this completes the real/nonreal root count for every (t) at (d=3): (t=1) gives the constant 1, (t=2) gives (z(1+13z+z^2)); even (t=4,6) have four nonreal roots, all other even (t\ge4) have none.

**Theorem B (fixed-d eventual exact count).** For each fixed (d\ge3), all sufficiently large odd (t) have the same number of nonreal roots. All are in the rising edge (z=O_d(t^{-d})); the remaining roots are simple negative, except for possible roots near finitely many double real edge-limit zeros. Put
$$
 F_d(z)=\sum_{n\ge0}\frac{z^n}{(n!)^d},\quad H_d=F_d+d!-1,\quad G_d=F_d-1.
$$
Let (N_d) be the number of nonreal zeros of (H_d), and (e_d) the number of negative critical points (a) with (F_d(a)=-(d!-1)). Both counts are finite. The eventual number is between (N_d) and (N_d+2e_d), and equals (N_d) if there is no equality minimum. For each equality minimum define the analytic local quadratic discriminant \(\Delta_a(\varepsilon)\) in Section 2: the additional contribution is exactly two iff its first nonzero Taylor coefficient is negative (zero if it vanishes identically). In particular
$$
 K_d(a)=\frac d2[a^2 F_d''(a)+(d-1)a].
$$
If (K_d(a)>0) the equality contributes two, if (K_d(a)<0) it contributes zero. This also proves that an upper bound on the nonreal count exists at every fixed (d), complementing the prior lower bounds.

## 1. Reflection and two-ended bulk count

We reuse the fixed-(d) saddle and transport theorem proved in [fixed-d-eventual-roots-agent15.md](fixed-d-eventual-roots-agent15.md), frozen commit 28e7fac18ba006a4c51cb2c6527b32995b026e3c, Sections 1–4. This is a dependency on an author-level analytic theorem, not a new independent review of it. Its saddle and unsigned comparison are parity-free; only its final falling-to-falling reciprocity used even (t).

For every polynomial (P(n)),
$$
 \sum_{n\ge0}P(n)z^n=-\sum_{n\ge1}P(-n)z^{-n}
$$
as rational functions (apply (P(z\,d/dz)) to the geometric-series identity). (B_t(-n)=0) for (1\le n\le t), and (B_t(-n)=(-1)^t B_t(n-t-1)) after that. Thus for odd (t), (P^+(-n)=(-1)^d P^-(n-t-1)) for (n\ge t+1); the first (t) terms vanish. Multiplication by the generating denominator yields
$$
 h^+(z)=z^E h^-(1/z),\qquad h^-(z)=z^E h^+(1/z). \tag{1}
$$
These are polynomial identities. For (t\ge d-1), (h^-(0)=0), ((h^-)'(0)=\binom{t+1}{d}>0), and (h^+(0)=1). Consequently (deg h^+=E-1), (deg h^-=E), and the root at zero of (h^-) is simple.

Put (T=t+1), (p=(d-1)/2), (\alpha=\pi/d), (\omega=e^{i\alpha}), (S_{t,l}(q)=\sum B_t(n)^l(-q^l)^n), and
$$
 \Phi(q)=(dt+1)\arg(1-q\bar\omega)-p\alpha,\quad 0\le q\le1.
$$
The cited saddle theorem gives leading (S_{t,d}/A=\cos\Phi+o(1)), with (A>0), uniformly on (R\le Tq, q\le1) in the sense that increasing (R,t_0) makes the error arbitrarily small. All lower powers (S_{t,l}(q^{d/l})/A) are uniformly arbitrarily small there. Both (d!P^\pm) are monic degree (d) polynomials in (B_t(n)) with fixed coefficients and no constant term. Hence the exact signs of **both** (h^\pm(-q_j^d)) equal ((-1)^j) at phase nodes (\Phi(q_j)=j\pi) in that range. The phase strictly increases and (\Phi(1)=E\pi/2).

Take a large fixed integer (J). Then (Tq_J\to r_J=(J\pi+p\alpha)/(d\sin\alpha)). The unsigned comparison seam in Section 4 of the cited proof shows that for all sufficiently large (J), (F_d) has exactly (J) zeros in (|z|<r_J^d), and (|F_d(-r_J^d)|>1). This follows from the real-rooted unsigned numerator (for even (t) it has precisely (E/2) roots in ((-1,0)), exactly one root in each bulk phase interval by the derivative estimate) and local convergence. Increase (J) so the leading torus asymptotic also gives (|F_d(-r_J^d)|>d!-1), (r_J>R), and the disk encloses all nonreal and multiple zeros of (H_d). The latter are finite by [odd-nonreal-multiplicity-agent15.md](odd-nonreal-multiplicity-agent15.md), which proves the exact missed-minimum count and eventual growth of the critical moduli. By the product minimum-modulus inequality and Rouché, each of (F_d,G_d,H_d) has (J) zeros in that disk, with zero-free boundary. The prior [hypergeometric-edge-limit-agent15.md](hypergeometric-edge-limit-agent15.md) (A87 independent ACCEPT) gives all (G_d) roots simple real nonpositive.

Local convergence of the two scaled numerators (d!h^\pm(z/t^d)\to H_d,G_d), respectively, and Rouché at the moving radius imply each has exactly (J) zeros in (|z|<q_J^d). For (h^-), precisely (J-1) of these are simple negative, the other at zero. By (1), (h^+) has exactly (J-1) distinct negative roots with (|z|>q_J^{-d}) (the root at zero of (h^-) is the degree deficiency of (h^+)). The (J) interior roots of (h^+) are analyzed below.

Write (M=\lfloor E/2\rfloor). For all sufficiently large odd (t), both sequences of signs give at least (M-J) distinct negative roots between the phase nodes (q_J,q_M). The intervals for (h^+) and the reciprocals of those for (h^-) are disjoint, excluding their endpoints. When (E) is even, (q_M=1); there is no overlap or root at (-1), since the node has nonzero sign. When (E) is odd, (q_M<1), and (1) gives opposite signs at the two points (-q_M^d,-q_M^{-d}) because the reciprocal factor has sign ((-1)^E=-1); hence one additional negative root in the central interval. The total accounted-for roots, with multiplicity at the inner edge and distinct outside, are exactly
$$
 J+(J-1)+2(M-J)+(E-2M)=E-1.
$$
This is the exact degree. There are no other roots and every outer/bulk root is simple. All nonreal roots are in the rising disk.

## 2. Rising-edge discriminants and exact eventual count

Since (F_d) has only simple negative zeros and order (<1), its convergent product and logarithmic derivative show that every gap has exactly one nondegenerate critical point. Its derivative has no nonreal zeros (Gauss–Lucas on polynomial approximants, then Hurwitz). Thus (H_d) has simple nonreal zeros, simple real zeros except at equality negative minima, and exactly a double real zero at each such equality. The earlier theorem proves their finiteness. Disjoint small circles about the (J) limit zeros, conjugation-invariant for real centers, transfer the multiplicity to the finite rising numerator. A simple real center forces a unique simple real zero; a nonreal center gives a unique simple nonreal zero.

For completeness there is an exact analytic criterion even at a double center (a). Put (\varepsilon=1/t),
$$
 A_n(\varepsilon)=\prod_{k=1}^n(1/k+\varepsilon),\qquad
 R(\varepsilon,z)=(1-z\varepsilon^d)^{d/\varepsilon+1}
 \sum_{n\ge0} z^n \prod_{j=0}^{d-1}(A_n(\varepsilon)+j\varepsilon^n).
$$
Interpret the prefactor as its holomorphic exponential extension at zero; (A_0=1), (\varepsilon^0=1). At positive reciprocal integers this is exactly (d!h^+(z/t^d)). For fixed compact (z)-disk and small (|\varepsilon|\le\delta), the product terms are bounded by (d^d\prod_{k=1}^n(1/k+\delta)^d), so the series is locally uniformly holomorphic by the ratio test. At zero its value is (H_d). Its uniform first-order expansion is
$$
 R(\varepsilon,z)=H_d(z)+\varepsilon K_d(z)+O(\varepsilon^2),\quad
 K_d(z)=\frac d2[(z\partial_z)^2+z\partial_z]F_d(z)+\frac{d(d-1)}2 z.
$$
Indeed (A_n'(0)=n(n+1)/(2n!)), and the (j\varepsilon^n) terms contribute to first order only for (n=1). For (d\ge3) the prefactor has no linear term.

In a small circle about a double real center (a), let
$$
 s_k(\varepsilon)=\frac1{2\pi i}\oint z^k\,\partial_z R(\varepsilon,z)/R(\varepsilon,z)\,dz
\quad(k=1,2),\qquad \Delta_a=2s_2-s_1^2.
$$
The contour remains zero-free; both moments and the discriminant are holomorphic in (\varepsilon) near zero and real for real (\varepsilon). The moments are those of the two zeros counted with multiplicity, so (\Delta_a=(z_1-z_2)^2) is the ordinary quadratic discriminant. It has eventual constant sign for positive (\varepsilon\to0): if not identically zero the leading nonzero Taylor coefficient determines the sign; if identically zero the common root stays real. A negative sign means two nonreal roots, a positive sign two real simple roots. If (K_d(a)\ne0), scale (z=a+\sqrt\varepsilon y) and divide by (\varepsilon); the local limit is (F_d''(a)y^2/2+K_d(a)), with (F_d''(a)>0). Rouché in disjoint small circles about its two simple zeros gives the signs stated in Theorem B. Equivalently (\Delta_a'(0)=-8K_d(a)/F_d''(a)). This proves unconditional eventual stabilization without assuming a transcendence statement about critical values. It is not an explicit uniform bound on the cutoff in (d), nor a decision procedure for the identity case of an analytic discriminant.

## 3. Effective full d=3 classification

Use A28's independently accepted [three-edge cutoff](shifted-d3-cutoff-agent28.md), exact proof revision 27565ca2ef53c95c260a88ce58e777a42d2d8317, and frozen certificate blob fcf9da17221a4876a672ce75c6295aca7949d1b5. Its Sections 2–5 prove, for **every** integer (N=t+1\ge64) independent of parity, the following sign facts for (d=3). All formulas use (N,r) only; evenness entered only in reflecting the final roots.

* The leading (S_3(r)) differs from (2M_N(r)\cos\Phi_N(r)) by less than (M_N(r)) on (12/N\le r\le1); the absolute lower-power error (3|S_2(r^{3/2})|+2|S_1(r^3)|<M_N(r)/3) there. Thus **both** (S_3\pm3S_2+2S_1) have signs ((-1)^j) at phase nodes (\Phi_N(r)=j\pi) in this range. Here (\Phi_N(1)=t\pi), (\Phi_N(12/N)<11\pi).
* At the ten edge nodes (r=v_j/N), (v=(1.60,2.79,3.97,5.13,6.29,7.43,8.56,9.68,10.79,12)), the **falling** (S_3-3S_2+2S_1) has sign ((-1)^j).

We add the **rising** signs at the nine nodes (j=2,\ldots,10), with the same ((-1)^j). There is deliberately no assertion of a negative sign at (v_1): this is where the nonreal pair appears.

Use the analytic functions from A28:
$$
 F_k(v,\varepsilon)=\sum_{n\ge0}(-v^3)^n\varepsilon^{(3-k)n}
 \frac{\prod_{a=0}^{n-1}(1+a\varepsilon)^k}{(n!)^k},
 \quad M_\infty(v)=\frac{e^{3v/2}}{2\pi\sqrt3 v}.
$$
The Cauchy bound in A28 Section 3 gives (|(F_3+3F_2+2F_1)/M_\infty|\le6,000,000) on (|\varepsilon|=1/32), since it bounded the individual absolute values, not the sign of the lower terms. For degree 40, the tail on (0\le\varepsilon\le1/64) is at most (6,000,000 M_\infty/2^{40}). For (k=3), the (j)-th Taylor coefficient is enclosed by the exact alternating sum through (n=220), with absolute tail at most
$$
 2\frac{v^{3\cdot221}}{(221!)^3}\frac{(3\cdot221^2/2)^j}{j!},\quad 0\le j\le40,
$$
as in A28 Section 4. For (k=1,2), the coefficient sum terminates at (n\le40/(3-k)). The new [standalone exact rational checker](../sims/odd_d3_edge15.py) constructs lower coefficient enclosures of ((-1)^j(F_3+3F_2+2F_1)) at each specified (v_j), rescales (x=64\varepsilon\in[0,1]), converts to the degree-40 Bernstein basis, and compares all coefficients against the Cauchy tail, using (M_\infty< e^{3v/2}/(10v)) and a rational exponential upper bound. **All nine signs pass with one whole Bernstein cell each**, no sampling, no float used for decisions. Only the new signs are checked; the already independently accepted A28 transport and falling certificates are dependencies.

For odd (t\ge63), (N\ge64). The falling edge gives 9 sign-changing intervals from (v_1/N) to (12/N); the rising gives 8 from (v_2/N) to (12/N). Both then have (t-10) further intervals up to 1 from phase nodes (11,\ldots,t) (the sign at (12/N) is positive). This supplies (t-1) distinct negative roots of (h^-) in ((-1,0)) and (t-2) distinct negative roots of (h^+) there. The reciprocal of the falling roots gives another (t-1) distinct negative roots of (h^+) below (-1). Hence (h^+) has at least (2t-3) distinct negative roots, and degree (2t-1).

The remaining two roots must be nonreal. Write (p_1=\binom{t+3}3), (p_2=\binom{\binom{t+2}2+2}3). The first coefficients of (h^+) are (e_0=1,e_1=p_1-(3t+1),e_2=p_2-(3t+1)p_1+\binom{3t+1}2). Direct expansion gives
$$
 72(2e_2-e_1^2)=72(2p_2-p_1^2-(3t+1))
 =t(t-1)(t^4+4t^3+5t^2+14t+84)>0
$$
for (t\ge2). If all roots were real, factorization (h^+=\prod(1+\lambda_i z)) would give (e_1^2-2e_2=\sum \lambda_i^2\ge0), contradiction. This proves exactly two nonreal roots, all roots simple by the degree count. The denominator-cleared identity, positivity and degree count are proved in [Lean](../sims/OddD3Newton15.lean), strict compile with standard axioms only.

## 4. Exact finite residual

For (t=3,5,\ldots,61) the [independent GMP Sturm checker](../sims/odd_d3_sturm15.cpp) constructs the integer coefficients from the exact numerator convolution, verifies the support and positivity, and evaluates the signs of its Sturm sequence at (-\infty,0). Every elimination step is positive multiplication followed by subtraction of a polynomial multiple, so the negative remainder has the required Sturm sign after positive content normalization. It checks that the final gcd is constant, proving squarefreeness. Local exact output: **30 cases, all squarefree**, (t=3,5,7) have four nonreal roots, and every odd (9\le t\le61) has two. This plus Section 3 completes Theorem A.

## Scope and next steps

Theorem A completes a previously unclassified odd-root multiplicity family, not a new solution to MO468413's main question (known prior LC) nor a separate original-count entry. Theorem B depends on the earlier parity-free fixed-d saddle/transport and edge theorems; independent review of these and the new discriminant/count argument is needed. The finite rational/C++ and Lean scalar gates passed locally. The entire argument is not end-to-end formalized in Lean. Priority HOLD. Next: determine the exact count (N_d) (and any equality minima) in further fixed-d cases, or establish asymptotically sharp fixed-t lower and upper bounds.
