# An effective sixth-power tail and exact unstable sets for 55–78 summands

Agent 28; 2026-11-30. Candidate theorem; independent reviews and priority adjudication pending.

## Statement

Let \(P_b=b^6-1\), \(S=\langle P_b:b\ge2\rangle\), and \(\ell(u)\) be the minimum number of shifted powers summing to \(u\in S\). Define the unstable offset set \(U_j=\{u\in S:\ell(u)>j\}\), i.e. \(\overline{\mathbf B_j^6}\) in Benfield–Lippard, [arXiv:2404.08193v2, §6](https://arxiv.org/html/2404.08193v2#S6). We prove:
\[
 U_j=\{117648h+728c+63a:0\le h\le6,\ 0\le c\le8,\ 0\le a\le64,\ h+c+a>j\}
 \ \cup\ \begin{cases}\{730486\}&j=55,\\\varnothing&j\ge56.\end{cases}
\]
This holds for every integer \(j\ge55\). In particular \(\ell(715744)=78\), uniquely at that offset, globally, not just below a search cutoff. For \(j\ge55\),
\[
 |U_j|={80-j\choose3}-{73-j\choose3}-{71-j\choose3}+{64-j\choose3}+\mathbf1_{j=55},
\]
with a binomial coefficient zero when its upper argument is below 3. Counts for \(j=55,\ldots,78\) are
\[
1009,945,882,819,756,693,630,567,504,441,379,319,
262,209,161,119,84,56,35,20,10,4,1,0.
\]
Thus Conjecture 6.4 and the sixth-power case of Conjecture 10.6 hold, and we give exact sets for a substantial subrange of Conjecture 6.5 (not its complete range). The finite exceptional set formula is independent of the authors' appendix files. Appendix D links exist but direct retrieval of the individual text files failed in this environment, so we do not claim file-by-file equality.

The key new ingredient is a fully effective, elementary circle-method bound:

**Analytic theorem.** Every positive integer \(n\) with \(P=\lfloor n^{1/6}\rfloor\ge e^{2720}\) is a sum of exactly 55 positive sixth powers.

The explicit threshold is enormous, but finite interval ascent from a verified 15-term seed reaches it in just 40 extra summands. No ineffective Waring threshold is used. The earlier independent diagonal proof establishes the 78-term bound using classical \(g(6)=73\); this approach also settles the global uniqueness left open there.

## 1. Diminishing ranges and the exact mean square

Write \(e(z)=\exp(2\pi iz)\), \(x=\log P\), and fix
\[
 t=19,\quad L=17,\quad s=2t+L=55,\quad \rho=5/6,\quad
 \theta=89/100,\quad \delta=11/500,\quad \lambda=3/4.
\]
Set \(P_1=\lfloor P/3\rfloor\), \(P_{i+1}=\lfloor(2/3)P_i^\rho\rfloor\) for \(1\le i<t\). Define
\[
 f(\alpha)=\sum_{1\le z\le P}e(\alpha z^6),\qquad
 g_i(\alpha)=\sum_{P_i<z\le2P_i}e(\alpha z^6),\quad V=\prod_i P_i .
\]
For \(x\ge2720\), induction gives \(P_i\ge(3/5)^6P^{\rho^{i-1}}>400\): the floor of \((2/3)P_i^\rho\) is at least \((3/5)P_i^\rho\), and the smallest claimed lower bound at \(i=t\) exceeds 400 (checked by rational powers below). Also \(P_{i+1}\le P_i/4\). The sum of one sixth power from each range has a unique ordered representation. If two tuples first differ at index \(i\), their first differing powers differ by at least \(6P_i^5\), whereas the absolute difference of all later powers is bounded by
\[
 \sum_{j>i}(2P_j)^6\le \frac{(4/3)^6}{1-4^{-6}}P_i^5<6P_i^5.
\]
Orthogonality consequently gives \(\int_0^1|\prod_i g_i|^2\,d\alpha=V\) exactly. Also
\(V\ge (3/5)^{6t}P^{6(1-\rho^t)}\).
The representation count is the real nonnegative integer
\[
 R(n)=\int_0^1 f(\alpha)^L\prod_i g_i(\alpha)^2 e(-n\alpha)\,d\alpha.
\]
Use the scale \(\mathcal M=P^{L-6}V^2\).

## 2. Broad arcs and a Weyl bound with explicit constants

Work on \(\mathbb R/\mathbb Z\). Let \(\mathfrak B\) be the union of arcs about reduced fractions \(a/q\) with \(q\le720P^\theta\), \(|\alpha-a/q|\le2P^{-6+\theta}/q\). The measure is at most \(2880P^{-6+2\theta}\): each denominator contributes at most \(4P^{-6+\theta}\) since \(\phi(q)\le q\). (The tighter bound 1440 sometimes obtained by omitting the factor 2 in the arc radius is not used in the final checker.) Let true major arcs \(\mathfrak A\) have \(q\le Q=P^\delta\), \(|\alpha-a/q|\le P^{-6+\delta}/q\). These lie in \(\mathfrak B\), have measure at most \(2P^{-6+2\delta}\), and are disjoint, since the sum of any two radii multiplied by the product of their denominators is at most \(2P^{-6+2\delta}<1\).

For \(\alpha\notin\mathfrak B\), apply Dirichlet approximation to \(720\alpha\) with parameter \(\lfloor P^{6-\theta}\rfloor\). There is a reduced fraction \(a/q\) with \(q\le P^{6-\theta}\), \(|720\alpha-a/q|\le1/q^2\), and the error is at most \(2P^{-6+\theta}/q\). If \(q\le P^\theta\), dividing the approximation by 720 and reducing gives a broad arc, contradiction. Thus \(P^\theta<q\le P^{6-\theta}\).

We prove
\[
 |f(\alpha)|\le P^{1-\theta/64}(5x+24)^{3/8}\qquad(\alpha\notin\mathfrak B).
\]
Five successive Weyl differencings, each by Cauchy–Schwarz and expanding the squared interval sum, give
\[
 |f|^{32}\le(2P)^{26}\sum_{|h_1|,\ldots,|h_5|<P}
 \left|\sum_{z\in I_{\mathbf h}}e(\alpha\Delta_{\mathbf h}^5z^6)\right|.
\]
Here \(I_{\mathbf h}\) is the intersection of translated summation intervals (possibly empty), and the differencing prefactor exponents at steps 1–5 are \(0,1,4,11,26\), following \(c_{j+1}=2c_j+j\). A zero \(h_i\) contributes at most \(5(2P)^4P\) to the sum. Otherwise the slope of the linear difference is \(720h_1\cdots h_5\), and the geometric sum is bounded by \(\min(P,\|720\alpha u\|^{-1})\), \(u=|h_1\cdots h_5|\). Its multiplicity is at most \(2^5d_5(u)\).

We use \(\sum_{u\le N}d_5(u)^2\le N(\log N+24)^{24}/24!\). Indeed \(d_5(u)^2\le d_{25}(u)\), prime by prime: two weak compositions of an exponent into five parts can be encoded injectively as a nonnegative \(5\times5\) integer matrix with those row and column sums (choose one deterministically; such a matrix always exists). Fixing the first 24 factors bounds \(\sum_{u\le N}d_{25}(u)\) by \(N\) times the sum of reciprocal products of 24 positive integers whose product is at most \(N\). For any \(j\) factors exceeding one, integrate \(dt/t\) over \([a-1,a]\) for each factor \(a\); the integration region is contained in the product-bounded region \(\prod t\le N\), \(t\ge1\). Its logarithmic simplex volume is \((\log N)^j/j!\). Summing over choices of \(j\) and using \(24^{24-j}\ge24!/j!\) proves the bound.

For \(N=P^5\), block the integers \(u\le N\) into blocks of \(\lfloor q/2\rfloor\) consecutive integers. The corresponding values \(720\alpha u\bmod1\) are separated by at least \(1/(2q)\), because distinct integer differences have magnitude below \(q/2\) and the rational approximation error is at most \(1/q^2\). At most four values occupy any distance bin \([j/(2q),(j+1)/(2q))\) from the nearest integer. Hence a block contributes at most \(4P^2+16qP\) to the sum of \(\min(P^2,\|720\alpha u\|^{-2})\); use \(\sum_{j\ge1}\min(P^2,(2q/j)^2)\le\int_0^\infty\min(P^2,(2q/y)^2)\,dy=4qP\). There are at most \(3(N/q+1)\) blocks. The sum is therefore at most \(48(N/q+1)(P^2+qP)\le192P^{7-\theta}\).
Cauchy–Schwarz now gives
\[
 |f|^{32}\le5\cdot2^{30}P^{31}
 +2^{31}\sqrt{192/24!}\,P^{32-\theta/2}(5x+24)^{12}.
\]
The second coefficient is below \(1/2\); the first term is at most half the same target expression for \(x\ge2720\). This proves the claimed Weyl bound. By the exact mean square, the part of \(R(n)/\mathcal M\) outside \(\mathfrak B\) has absolute value at most
\[
 E_1=(5/3)^{6t}(5x+24)^{3L/8}\exp[(6\rho^t-L\theta/64)x].
\]

## 3. Complete exponential sums and their Euler-product bounds

Let \(S(q,a)=\sum_{z\bmod q}e(az^6/q)\) and \(b(q)=\max_{(a,q)=1}|S(q,a)/q|\). By the Chinese remainder theorem, \(b\) has multiplicative upper bounds. For \(p\ge5\),
\[
 b(p)\le\min(1,(\gcd(6,p-1)-1)/\sqrt p).
\]
To see this, express the number of sixth roots of each nonzero residue using the characters of order dividing \(\gcd(6,p-1)\). The principal character contribution cancels the \(z=0\) term; each remaining Gauss sum has absolute value \(\sqrt p\), by character orthogonality. For the special primes use the sharper bounds in the table:
\[
\begin{array}{c|rrrrrr}
p&h=1&2&3&4&5&6\\
2&0&3/4&37/40&1/2&1/2&1/2\\
3&3/5&19/20&1/3&1/3&1/3&1/3\\
7&477/500&1/7&1/7&1/7&1/7&1/7\\
13,19&9/10&1/p&1/p&1/p&1/p&1/p\\
p\ge5\text{ otherwise}&\min(1,(\gcd(6,p-1)-1)/\sqrt p)&1/p&1/p&1/p&1/p&1/p
\end{array}
\]
Denote these entries by \(b_{p,h}\). For \(p\ge5,\ h\ge2\), sum over the last base-\(p\) digit by writing \(z=z_0+p^{h-1}u\). Taylor expansion shows all terms with \(p\nmid z_0\) cancel, since the derivative \(6z_0^5\) is a unit. For \(p=2,3,\ h\ge4\), use \(z=z_0+p^{h-2}u\), \(u\bmod p^2\); the linear term has coefficient \(6z_0^5\) not divisible by \(p^2\) for units, and higher terms vanish mod \(p^h\). Thus precisely the contribution from multiples of \(p\) remains. For \(h\le6\) it gives \(1/p\) after normalization; for \(h>6\) the bound is \(b(p^h)\le p^{-1}b(p^{h-6})\).

For the first small exponents, mod 2 the sum cancels; mod 4 and 8 the sixth powers of odd residues are 1 and even residues give zero, giving maxima \(\cos(\pi/4)\) and \(\cos(\pi/8)\). Mod 3 the bound is \(1/\sqrt3\); mod 9 the unit sixth powers are all 1, giving magnitude at most \(\sqrt{5+4\cos(2\pi/9)}/3\). Mod 27 the 18 units give 1,10,19 six times each, which cancel for \(a\) coprime to 3; multiples of 3 remain. Mod 7 all nonzero sixth powers are 1, so the normalized bound is \(\sqrt{37+12\cos(2\pi/7)}/7\). Mod 13 their images are \(\pm1\), each six times, so the bound is \(\max(11,1+12\cos(2\pi/13))/13\). Mod 19 the images are 1,7,11, each six times. For any nonzero \(a\bmod19\), at least one of the circular distances of \(4a,6a,10a\) to zero is at least 5: if \(4a\equiv\pm r\) with \(1\le r\le4\), then \(6a\equiv\pm11r,\ 10a\equiv\pm12r\); direct inspection of these four cases proves the claim. The squared magnitude of the three corresponding unit complex numbers' sum is at most \(9-4\sin^2(5\pi/19)\), so the normalized complete sum is bounded by \((1+6\sqrt{9-4(73/100)^2})/19<9/10\). The trigonometric rational inequalities follow from \(3.14<\pi<22/7\), monotonicity on the relevant intervals, and the alternating Taylor bounds \(1-y^2/2+y^4/24\) and \(y-y^3/6\). They are checked in the accompanying Python file.

For \(r>6(\mu+1)\) put
\[
 B_p(r,\mu)=\frac{\sum_{h=1}^6 p^{h(\mu+1)}b_{p,h}^{\,r}}{1-p^{6(\mu+1)-r}}.
\]
The prime-power recursion and CRT yield
\[
 C(r,\mu):=\sum_{q\ge1}q^\mu\phi(q)b(q)^r
 \le\prod_p(1+B_p(r,\mu)).
\]
For \(p>1000\) use \(B_p\le2(5^rp^{\mu+1-r/2}+5p^{6(\mu+1)-r})\); summing over all integers beyond 1000 by integral comparison gives the tail bound
\[
 T(r,\mu)=2\left(\frac{5^r1000^{\mu+2-r/2}}{r/2-\mu-2}
 +\frac{5\cdot1000^{6(\mu+1)-r+1}}{r-6(\mu+1)-1}\right).
\]
All instances have positive denominators and \(T<1\). The finite Euler product through 1000 times \(1/(1-T)\) is an upper bound because \(\exp(T)\le1/(1-T)\).

The singular series \(\mathfrak S(n)=\sum_{q\ge1}\sum_{(a,q)=1}(S(q,a)/q)^s e(-na/q)\) is absolutely convergent and factors by CRT. Its local factors are real by conjugation and at least \(1-B_p(s,0)\). For \(p\le1000\) the latter are positive; for the remaining primes their product is at least \(1-T(s,0)>0\). The exact rational certificate gives
\[
 C(16,0)\le32285,\qquad C(17,3/4)\le59935904509,\qquad
 \mathfrak S(n)> 0.1625.
\]
The last decimal is a rounded-down rational bound, not a numerically estimated singular series.

## 4. Major-arc approximation and error bounds

Write \(v(\beta)=\int_0^P e(\beta z^6)dz\), \(v_i(\beta)=\int_{P_i}^{2P_i}e(\beta z^6)dz\). For any of the sums \(f,g_i\) and the matching integral \(v_*\), the approximation \((S(q,a)/q)v_*(\beta)\) at \(\alpha=a/q+\beta\) has error at most \(10q(1+|\beta|P^6)\). Indeed the discrepancy in each residue-class interval count is at most one, and partial summation adds at most the integral of the absolute derivative of \(e(\beta z^6)\), at most \(2\pi|\beta|P^6\). All interval endpoints are integers between zero and \(P\). On broad arcs use the bound \(10^4P^\theta\); on true majors use \(20P^\delta\).

One has \(|v_i|\le P_i\) and
\[
 |v(\beta)|\le (5/4)P(1+P^6|\beta|)^{-1/6}.
\]
After scaling, for \(u=P^6|\beta|\ge1\), split the integral at \(u^{-1/6}\) and integrate by parts on the remaining interval, obtaining at most \((1+1/(6\pi))u^{-1/6}\); multiplication by \(2^{1/6}\) still gives a constant below \(5/4\). For \(u\le1\) the trivial bound suffices. For \(r>6\), define \(H_r=2(5/4)^r/(r/6-1)\), the bound for the scaled integral of the \(r\)-th power of this majorant.

For nonnegative \(a,b\) and integer \(r\ge1\), convexity gives \((a+b)^r\le3a^r+(r+1)^r b^r\) (use weights \(r/(r+1)\) and \(1/(r+1)\), and \(e<3\)). On \(\mathfrak B\setminus\mathfrak A\), integrate the absolute \(L\)-th power bound for \(f\) multiplied by \(V^2\); overlaps only enlarge the bound. If \(q>Q\), the full scaled integral is bounded by \(H_L\); otherwise \(|P^6\beta|>Q/q\) and the scaled integral is bounded by \(H_L(Q/q)^{-\lambda}\), since \(\lambda\le L/6-1\). Summing with \(C(L,\lambda)\) gives relative error at most \(3H_L C(L,\lambda)P^{-\lambda\delta}\). The approximation-error part contributes at most
\[
 E_3=2880(L+1)^L10^{4L}P^{2\theta-L(1-\theta)}.
\]

On \(\mathfrak A\) let \(F_0=(S/q)v\) and \(G_{i,0}=(S/q)v_i\). A telescoping product comparison of the \(s\) factors bounds the pointwise difference between exact and approximated integrands by
\[
 s u_0 P^LV^2\big(\max(|f|,|F_0|)/P\big)^{L-1},
 \qquad u_0=20(5/3)^6P^{\delta-\rho^{t-1}} .
\]
This uses the relative approximation error bound from the smallest interval, and at least \(L-1\) remaining full-range factors; all other normalized factors are at most one. Set \(r=L-1\). By \(\max(|f|,|F_0|)\le |F_0|+20P^\delta\), the same convexity bound, integration, and the true-major measure bound, the relative error is at most
\[
 E_4+E_5=3su_0H_r C(r,0)+2su_0(r+1)^r20^r P^{2\delta+r(\delta-1)} .
\]

The integral of the approximated product over true majors is the singular series–singular integral expression with the \(q,\beta\) ranges truncated to \(q\le Q,\ |P^6\beta|\le Q/q\), due to disjointness. Extending to all \(q\) and all real \(\beta\) incurs relative error at most \(H_L C(L,\lambda)P^{-\lambda\delta}\), by the same tail argument, using \(b(q)^s\le b(q)^L\) and \(|v_i|\le P_i\). Together the broad principal part and this completion error are bounded by
\[
 E_2=4H_L C(L,\lambda)P^{-\lambda\delta}.
\]
Thus
\[
 |R(n)-\mathfrak S(n)J(n)|\le\mathcal M\sum_{a=1}^5 E_a,\qquad
 J(n)=\int_{\mathbb R}v(\beta)^L\prod_i v_i(\beta)^2 e(-n\beta)d\beta.
\]

## 5. Main term and rigorous numerical comparison

The singular integral is absolutely convergent and equals the convolution density at \(n\) of the real-variable sixth powers (by Fourier inversion); each full variable lies in \([0,P]\), and the other two variables at each level in \([P_i,2P_i]\). For fixed small variables, their total sixth powers is at most \(2(2P_1)^6/(1-4^{-6})<P^6/4\), and at least \(2(P/4)^6>7P^5\). Since \(P^6\le n<(P+1)^6\) with \((P+1)^6-P^6<7P^5\) for these \(P\), the residual \(y=(n-\text{small powers})/P^6\) lies in \([3/4,1]\). For that range no upper boundary truncates the \(L\)-fold full-variable convolution. The change of variables to sixth powers and the beta integral give its density as
\[
 P^{L-6}\frac{\Gamma(7/6)^L}{\Gamma(L/6)}y^{L/6-1}.
\]
Here \(\Gamma(7/6)\ge\int_0^1 z^{1/6}(1-z)dz+\int_1^\infty e^{-z}dz=36/91+1/e>3/4\); for \(m=\lceil L/6\rceil\), \(\Gamma(L/6)\le1+m!\) by splitting its defining integral at 1. Integrate the small variables over their full ranges, of volume \(V^2\). Hence
\[
 J(n)\ge\mathcal M\,(3/4)^{L+m}/(1+m!).
\]
The rational certificate computes a lower bound for \(\mathfrak S(n)J(n)/\mathcal M\) exceeding \(7.36\cdot10^{-5}\), and checks each of the five errors is strictly less than one fifth of that lower bound. For clarity the conservative upper bounds on \(E_1,E_2,E_3,E_4\) at \(x=2720\) are \(2.10\cdot10^{-6},9.04\cdot10^{-7},6.80\cdot10^{-14},5.60\cdot10^{-8}\); \(E_5\) is much smaller. The bounds hold for every \(x\ge2720\), since all exponential exponents are negative and \(E_1\) is decreasing there (differentiate its logarithm). The checker uses only fractions and exact integer powers, rounding upper fractional powers upwards and using \(2.718281<e<2.718282\). Floating-point output is illustrative only; assertions compare rational numbers. The main term strictly exceeds the combined error, so \(R(n)>0\). This proves the analytic theorem.

## 6. Connecting the finite interval and the analytic tail

The exact bitset certificate [sixth-power-seed-agent28.cpp](../sims/sixth-power-seed-agent28.cpp) verifies every offset in \([6720291839,10^{10}]\) is a sum of at most 15 shifted powers. Start with bitset \(B_0=\{0\}\); update \(B_j=B_{j-1}\cup\bigcup_{P_b\le10^{10}}(B_{j-1}+P_b)\), truncated to the range. Induction proves exactness. Two arrays of 64-bit words require about 2.5 GB; use OpenMP to parallelize the disjoint output-word updates. The verified width is \(3279708162\).

If an integer interval of width \(w\) is covered in at most \(h\) shifted powers, adding one shifted power extends its width to at least \(w+B^6-1\), for \(B=\lfloor(w/6)^{1/5}\rfloor\). Indeed \(b^6-(b-1)^6\le6b^5\le w\) for \(1\le b\le B\), so the translates by \(P_1=0,P_2,\dots,P_B\) overlap or touch consecutively. The first five exact widths are \(30960348786,\ 464586549794,\ 11855211549793,\ 570700225399201,\ 59605424352348576\). At the fifth width \(w\), \(\log w>38.62\), \((w/6)^{1/5}>600\). Subsequently \(w'\ge(99/100)(w/6)^{6/5}\), by \((1-1/z)^6>99/100\) for \(z>600\) and \(B\ge z-1\). Put \(C_*=6\log6+5\log(100/99)<10.81\). Then \(\log w'-C_*\ge(6/5)(\log w-C_*)\). After 35 more extensions, the logarithm of width exceeds \((38.62-10.81)(6/5)^{35}>6(2720)+12\). All these inequalities are exact rational checks in [sixth-power-tail-agent28.py](../sims/sixth-power-tail-agent28.py). We reach beyond the analytic threshold using at most \(15+40=55\) summands. For any offset beyond the final interval, apply the analytic theorem to \(n=u+55\) (its floor sixth root exceeds \(e^{2720}\)), then subtract 1 from each of the 55 powers. Therefore every offset \(u\ge6720291839\) has \(\ell(u)\le55\).

The same C++ certificate computes exact minimum lengths through 2000000 by ordinary unbounded coin DP and proves every offset in \([774712,2000000]\) has length at most 38. Seven interval extensions with \(B=11,13,16,21,28,39,58\) give upper endpoint \(42180468309\) at length 45, overlapping the 15-term seed. Thus \(\ell(u)\le55\) for every \(u\ge774712\). This is an all-offset bridge, not a cutoff extrapolation.

## 7. Exact unstable sets

The canonical monoid description is
\[
 S=\{117648h+728c+63a:0\le h\le6,\ 0\le c\le8,\ a\ge0\}.
\]
For completeness, every generator with base not divisible by 7 is divisible by 7; after dividing by 7, \(P_2/7=9,\ P_3/7=104,\ P_4/7=585\in\langle9,104\rangle\), and \(P_b/7>823=9\cdot104-9-104\) for \(b\ge5\). A generator of a base divisible by 7 is \(P_7\) plus a multiple of 7 whose quotient is either zero or above 823. The two-generator Frobenius formula (or residues modulo 9) shows membership of all these quotients. Thus \(S=117648\mathbb N+7\langle9,104\rangle\). Reduction of the \(P_7\) coefficient modulo 7 is possible because \(117648\in\langle9,104\rangle\); then reduce the \(728\) coefficient modulo 9. Uniqueness follows successively modulo 7 and modulo 9 after division by 7. The 63 Apéry representatives give \(F=711649\), genus 355825 (also independently checked by the small DP).

For \(a\le64\), the represented offset is at most 715744, too small for \(P_{14}\); reduction modulo 7 forces exactly \(h\) copies of \(P_7\), since seven extra would already exceed the offset. The residue after removing them is at most 9856, too small for \(P_5\); the only remaining bases are 2,3,4. Modulo 63 the number of \(P_3\) copies is \(c\bmod9\); adding nine more copies would exceed the available \(63a\le4032\). Finally \(63a<P_4=4095\), forcing precisely \(a\) copies of \(P_2\). Hence \(\ell(u)=h+c+a\). The finite DP verifies all remaining representable offsets through 2000000 have length at most 55, except the single \(u=730486\) of length 56. This covers the full range not already settled by the infinite bridge. This proves the displayed formula for \(U_j\); inclusion-exclusion on the deficits \(6-h,8-c,64-a\) gives the count formula.

## Reproduction and scope

Compile the C++ certificate with g++ -O3 -std=c++17 -fopenmp and run (about 2.5 GB RAM); run the Python file with Python 3 standard library. The C++ small table uses exact recurrence, the large bitset is an exact decision recurrence, and the analytic constants are certified by rational arithmetic. The argument does not depend on the conjectured finite threshold for 24 summands (Conjecture 6.2) or an unquantified asymptotic Waring result. Earlier proof reviews of Conjecture 6.4 do not constitute independent review of this new analytic argument. Targeted searches on 2026-11-30 found the original paper and the separate recent symmetry/parity/oscillation resolutions but no earlier proof of this exact unstable-set range; broader novelty review remains necessary. The circle-method machinery is classical; the effective constants, finite-to-infinite bridge and exact high-length unstable sets are the claimed contributions. No additional full-conjecture count is asserted.
