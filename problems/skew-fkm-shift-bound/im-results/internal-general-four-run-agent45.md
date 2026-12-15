# Arbitrary internal length: eventual four-run integer cap with explicit threshold

Agent 45, 2026-12-15. **Author-level theorem**, independent nonauthor review and external novelty assessment pending. This is a repaired-cap companion, not a new original-conjecture resolution.

## Theorem

Let the four-run fence have comparison runs \(-^d+^a-^b+^c\), with \(2\le a\le b\), \(c,d\ge2\), \(p=a+c,\ q=b+d,\ A=\max(p,q)\), \(N=q+p+1\). Assume the residual inequalities
\[
 q-\min(a,d)+1\le p<q+\min(b,c).
\]
There is an **explicit** threshold \(Q_a\), depending only on \(a\), such that for every \(q\ge Q_a\), \(N!\Omega(t)\) is a nonnegative integer combination of degree-\(N\) shift products with every shift in \([0,A]\). There is no scaling of \(N!\Omega\). The complementary imbalance sectors are already handled by A99. Thus, together with reversal/dualization and the endpoint-unit theorem, this proves eventuality for every bounded smaller internal run length, including every fixed length above four. Moreover \(Q_a=\exp(O(a\log(a+1)))\), so the theorem also handles a growing smaller internal run of size \(O(\log q/\log\log q)\) with a sufficiently small absolute implicit constant. It does not assert the unrestricted four-run cap.

Define \(s=a-1\), and the integer constants
\[
 U=\binom{s+3}{3},\quad L=2\cdot4^s s!s,\quad
 G_*=2^a(a+1)!,\quad F_*=2^{2a}(a+1)!,\quad E_*=1+a(a+1)/2,
\]
\[
 T=2((1+2^s)U+s4^s)+2^{s+1}s(G_*+E_*).
\]
One sufficient threshold is
\[
 Q_a=\max\{4096a^3,\,8F_*(E_*+4),\,4TL,\,
 4\cdot2^s(U+1)L,\,8\cdot2^sE_*L,\,64G_*L\}.
\]
It is deliberately generous (the exact allocator works at far smaller parameters). The proof below derives this bound without numerical optimization or unbounded enumeration.

## 1. Algebraic setting and the conductor

Use the [rank-one quotient](four-run-rank-one-agent45.md) and [full/marked chain transport and integer Bernstein conductor](internal-four-four-run-agent45.md). In detail, \(R_n=\prod_{i=1}^n(t+i)\), \(S=R_bR_d,\ R=R_q,\ S_k=S/(t+k),\ T_l=R/(t+l),\ B=\binom qb,\ m=\min(b,c),\ m'=\min(q,c)\). Set \(f=(1-t)_a,\ \delta_l=\binom ql\binom p{l+a}\). Then
\[
 \frac{N!\Omega}{tR_c}=tS C_0+\sum_{k=1}^m t^2 S_k C_k+
 f\left(\delta_0R+\sum_{l=1}^{m'}\delta_l tT_l\right),
\]
\[
 C_k=\sum_{i+j+h=s}\frac{N!}{(d+i+1)!(b+c+j+1)!h!}
 \binom bk\binom{c+j}{k+j}(1-t)_i(1-t)_j(t)_h.
\]
Every coefficient is integral. Write \(M=N!/((d+1)!(b+c+1)!)\), \(D=d+2,\ E=b+c+2,\ \alpha_k=\binom bk\binom ck\). For all \(k\) the normalized stock formula is
\[
 C_k/(M\alpha_k)=\sum_{i+j+h=s}\frac{(c+1)_j(1-t)_i(1-t)_j(t)_h}
 {(D)_i(k+1)_j(E)_j h!}.
\tag{1}
\]
As usual \((x)_r\) is rising factorial, empty products equal 1.

Let \(e_{n,j}=t^j(t+A)^{n-j}\) and \(\mu(n,j)=jn-j(j-1)/2\). The Bernstein coordinates of an integral polynomial \(P=\sum_{i=0}^n p_i t^i\) of degree at most \(n\), padded to degree \(n\), are
\[
 \beta_j(P)=\sum_{i=0}^j(-1)^{j-i}\binom{n-i}{j-i}p_i/A^{n-i}.
\tag{2}
\]
If \(\beta_j(P)\ge\mu(n,j)\) for every \(j\), then \(P\) is an integral nonnegative sum of degree-\(n\) allowed shift products. The proof processes the first nonzero remaining coefficient \(x=A^{n-j}\beta'_j\), removing \(\lfloor x/A^{n-j}\rfloor\) copies of \(e_{n,j}\) and at most \(n-j\) base-\(A\) digit words. Each digit word has nonnegative Bernstein coordinates summing to one by expanding each \(t+r=(1-r/A)t+(r/A)(t+A)\). Thus earlier digit words spend at most \(\mu(n,j)\) of the \(j\)-th coordinate. This proves the claimed integer conductor.

For every nonnegative integer \(h\), \(BhS-hR\) has an integer shift-product certificate (pair the excess factors \(i\) with \(\max(b,d)+i\); cumulative binomial ratios integral). For \(k,l\ge1\) and integer \(h>0\), \(nS_k-hT_l\) has such a certificate with integer \(n\le (Bk/l)(h+1)\), by matching the remaining roots and ceiling each ratio in decreasing order. The root lists after common cancellation have at most one ratio below 2, and all ratios at least 1, so the normalized total ceiling loss is at most 1; see the linked transport proof. Multiplication by any allowed fixed shift word preserves these certificates. Consequently, demands \(h_l\ge0\) can be filled from donor counts \(z_k\) if
\[
 \sum_k z_k/(Bk)\ \ge\ \sum_l h_l/l+H_{m'}+2m,\qquad H_v=\sum_{i=1}^v1/i .
\tag{3}
\]
Indeed from the current donor with remaining count \(z\), allocate the smaller of the remaining demand and \(\lfloor zl/(Bk)\rfloor-1\), ignoring negative or zero allocations. Each completed target loses at most \(1/l\) additional normalized stock and every exhausted/abandoned donor less than \(2/l\le2\). This proves (3) and never relies on fractional multiplicities.

For \(\delta\ge0\) define the **coordinatewise correction demand**
\[
 h_j(\delta)=\max\{0,\lceil\mu(a,j+1)-\delta\beta_{j+1}(f)\rceil\},
 \qquad 0\le j\le s .
\tag{4}
\]
Then \(\delta f+t\sum_{j=0}^s h_j(\delta)e_{s,j}\) satisfies the conductor, including its nonnegative constant coordinate. Its certificate is exact. From (2), \(\|f\|_1=(a+1)!\) (sum of absolute power coefficients), so
\[
 h_j(\delta)\le G_*\delta/A^{s-j}+E_*,
 \quad h_0(\delta)\le\delta(a!H_a+aa!/A)/A^s+a+1.
\tag{5}
\]
The second formula uses the exact constant and linear coefficients of \(f\).

## 2. A positive uniform-mixture formula for every marked stock

This is the key new degree-independent positivity argument. For \(k\ge1\), take independent \(X\sim\operatorname{Beta}(1,d+1)\) and \(Y=ZV\), with \(Z\sim\operatorname{Beta}(1,k)\), \(V\sim\operatorname{Beta}(c+1,b+1)\) independent. Their moments give (1) as
\[
 C_k/(M\alpha_k)=[z^s]\mathbb E[(1-Xz)^{t-1}(1-Yz)^{t-1}(1-z)^{-t}].
\tag{6}
\]
For \(X=xU_1\) with \(U_1\) uniform on \([0,1]\), take \(x\sim\operatorname{Beta}(2,d)\) independently. This has exactly the required moments. Likewise \(Z=y_0U_2\) with \(y_0\sim\operatorname{Beta}(2,k-1)\) if \(k\ge2\), or \(y_0=1\) if \(k=1\); take \(y=y_0V\). Thus (6) averages independent uniform integrations on \([0,x]\) and \([0,y]\).

For fixed \(0\le x,y\le1\), write \(L_x=-\log(1-xz), L_y=-\log(1-yz), L_1=-\log(1-z)\). The elementary integral
\[
 \int_0^1(1-xuz)^{t-1}\,du=(1-e^{-tL_x})/(txz)
\]
is interpreted as a formal power series by cancellation, also at \(x=0\). The two uniform integrations in (6) yield exactly
\[
 \frac{L_x}{xz}\frac{L_y}{yz}
 e^{t(L_1-(L_x+L_y)/2)}
 \frac{\sinh(tL_x/2)}{tL_x/2}
 \frac{\sinh(tL_y/2)}{tL_y/2}.
\tag{7}
\]
Every coefficient in \(z,t\) is nonnegative: \(L_1-(L_x+L_y)/2\) is coefficientwise nonnegative, and the two sinh quotients have nonnegative even coefficients. This proves **all marked power coefficients are nonnegative in every degree**, without a numerical sign check. The distribution of \(x\) is that of the second order statistic of \(d+1\) independent uniforms; for \(d\ge2\) it is stochastically no larger than \(\operatorname{Beta}(2,2)\). Thus \(\Pr(x\le1/2)\ge1/2\). On this event the exponential in (7) dominates \(e^{tL_1/4}\) coefficientwise; all other factors have constant 1. For \(1\le r\le s\), the coefficient \([z^s]L_1^r\) is at least \(1/s\) (use one power \(z^{s-r+1}\) and \(r-1\) powers \(z\)). Hence
\[
 [t^r]C_k/(M\alpha_k)\ge 1/L\quad(k\ge1,1\le r\le s).
\tag{8}
\]
Also \(\|C_k/(M\alpha_k)\|_1\le U\) for **every** \(k\ge0\), including the possibly signed unmarked polynomial. To see it, in (1) the absolute coefficient sum of a summand is bounded by
\[
 (i+1)!/(D)_i\cdot(j+1)!/(k+1)_j\cdot(c+1)_j/(E)_j\le j+1.
\]
Here \(\|(t)_h\|_1=h!\), and \(D\ge4\). Sum \(j+1\) over \(i+j+h=s\) to obtain \(\binom{s+3}{3}=U\).

Under our threshold \(q\ge4a\), the residual inequalities imply \(q/2\le c\le2q,\ q\le A\le2q,\ b\ge a\), and \(M\ge q^s\). The \(i=0,j=s,h=0\) term of the constant of \(C_1/(M\alpha_1)\) is \((c+1)_s/((s+1)(E)_s)\ge1/((s+1)4^s)\ge1/L\). The last comparison follows from \(c/(q+c+a)\ge1/4\). This lower bound will absorb the change to the first marked stock.

## 3. Unmarked constant reserve: harmonic integral

We prove
\[
 C_0(0)/(B\delta_0)\ \ge\ a!(H_a+1/4)
\tag{9}
\]
for \(q\ge4096a^3\). Put \(P_d=\prod_{i=1}^d(b+c+1+i)/(b+i)\). By (1) and the exact factorial ratio,
\[
 \frac{C_0(0)}{B\delta_0 a!}
 =\frac{N^{\underline a}}{(d+1)(c+1)_a}\,P_d
 \sum_{i+j=s}\frac{i!}{(d+2)_i}\frac{(c+1)_j}{(b+c+2)_j}.
\tag{10}
\]
The \(i=0\) term gives at least \(N P_d/((d+1)(c+a))\), since \(N^{\underline a}/(b+c+2)_s\ge N\). If \(d\ge16a\), use \(P_d\ge(3/2)^d\), so (10) is at least \((3/2)^d/(d+1)\ge a+1\ge H_a+1\). The elementary exponential inequality follows at \(d=16a\) from \((3/2)^{16a}\ge(16a+1)(a+1)\) by induction on \(a\), and the ratio increases in \(d\ge2\).

If \(d<16a\), put \(r=c/b\), so \(r\ge1/2,\ b\ge q/2\). The right side of (10) is at least \(\eta I\), where
\[
 \eta=(1+a/c)^{-a}(1+d/b)^{-d}(1+(a+1)/(b+c))^{-s},
\quad I=\frac{(1+r)^{d+1}}{(d+1)r}
 \sum_{i=0}^{s}\frac{i!}{(d+2)_i}(1+1/r)^i.
\]
This follows termwise by replacing \(N^{\underline a}\) with \((b+c)^a\), \((c+1)_a\) with \((c+a)^a\), \(P_d\) with \((1+r)^d(1+d/b)^{-d}\), and \((c+1)_j/(b+c+2)_j\) with \((c/(b+c))^j(1+(a+1)/(b+c))^{-s}\). Using the beta integral and changing variables \(y=(1+1/r)x\) gives the exact identity
\[
 I=\int_0^{1+1/r}(1+r(1-y))^d\sum_{i=0}^{s}y^i\,dy .
\]
On \(0\le y\le1\), the first factor is at least \(1+dr(1-y)\); the remaining interval has nonnegative integrand. Thus \(I\ge H_a+dr/2\ge H_a+1/2\). The correction satisfies
\[
 \eta\ge1-(a^2/c+d^2/b+s(a+1)/(b+c))\ge1-516a^2/q
 \ge1-1/(4(a+1)).
\]
Here \((1+u)^{-v}\ge1-vu\), or the logarithmic bound, suffices. Since \(H_a\le a\), \(\eta(H_a+1/2)\ge H_a+1/4\). This proves (9).

We now isolate the unmarked constant. Make a degree-\(s\) shift polynomial \(P_0\) with the same constant \(C_0(0)\), using \(\lfloor C_0(0)/A^s\rfloor\) copies of \(e_{s,0}\) and at most \(s\) digit words, exactly as in the conductor's first step. We have
\[
 \|P_0\|_1\le(2^sU+s4^s)M,
\tag{11}
\]
since \((A+1)^s\le(2A)^s,\ A\le2q,\ M\ge q^s\). There are enough full endpoint words to remove \(B h_0(\delta_0)\): by (9), (5), \(A\ge8a\), and
\[
 \delta_0/A^s\ge q/(2^{2a-1}a!),
\]
the difference \(C_0(0)/(BA^s)-h_0(\delta_0)\) is at least \(q/2^{2a+2}-(a+1)\ge0\). Since the desired number of words is an integer, the floor causes no loss.

Move the remaining, possibly signed polynomial into the first marked stock **exactly**:
\[
 tS(C_0-P_0)=t^2S_1\, (t+1)(C_0-P_0)/t.
\tag{12}
\]
No division ambiguity: the constants agree. To fund all the higher unmarked correction demands \(h_j(\delta_0)\), \(1\le j\le s\), use \(B h_j(\delta_0)\) copies of the degree-\(s\) word \((t+1)t^{j-1}(t+A)^{s-j}\) from the first marked stock. After multiplication by \(t^2S_1\), these become exactly \(B h_j(\delta_0)tS e_{s,j}\), and full-chain transport pays the unmarked target \(h_j(\delta_0)tR e_{s,j}\). Define the modified stock
\[
 C'_1=C_1+(t+1)(C_0-P_0)/t
       -B\sum_{j=1}^s h_j(\delta_0)(t+1)t^{j-1}(t+A)^{s-j},
 \qquad C'_k=C_k\ (k>1).
\tag{13}
\]
The unmarked \(P_0\) minus the \(B h_0(\delta_0)\) full endpoint words is already an allowed product sum. The entire signed unmarked target is absorbed using (4).

The modification in (13) has \(\ell_1\) norm at most \(TM\). Indeed (11) bounds (12)'s coefficient norm by \(2((1+2^s)U+s4^s)M\). For the subtraction in (13), (5) and the word norm \(2(A+1)^{s-j}\le2^{s+1}A^{s-j}\) give at most \(2^{s+1}s B(G_*\delta_0+E_* A^s)\). Our threshold implies \(\delta_0\ge A^s\) and \(M\ge B\delta_0\): the latter follows from the factorial ratio in (10), without the sum, using \(N^{\underline a}\ge(c+1)_a,\ P_d/(d+1)\ge(3/2)^d/(d+1)\ge3/4\) and \(a!\ge2\). This proves the asserted norm bound.

Since \(\alpha_1=bc\ge q\) and \(q\ge4TL\), (8) and the constant lower bound for \(k=1\) imply
\[
 C'_1(0)\ge(3/4)C_1(0),\qquad [t^r]C'_k\ge M\alpha_k/(2L)\ (1\le r\le s),
 \qquad\|C'_k\|_1\le(U+1)M\alpha_k .
\tag{14}
\]
All \(C'_k(0)\ge0\). Thus unmarked sign problems in arbitrarily high degree are not an obstruction: the whole nonconstant part was transferred, with a controlled expense.

## 4. Weighted reserve for the marked targets

Write \(W=\sum_{l=1}^{m'}\delta_l/l\), \(\alpha_k^{(j)}=\binom bk\binom{c+j}{k+j}\), \(H^{(j)}=\binom{b+c+j}{c}\), \(G=\binom{q+c+a}{c}\). Vandermonde and its first moment followed by Cauchy-Schwarz give
\[
 \sum_{k\ge1}\alpha_k^{(j)}/k\ge H^{(j)}(b+c+j)/(bc)\,(1-\epsilon)^2,
 \quad \epsilon=2a/q,
\tag{15}
\]
because \(\alpha_0^{(j)}/H^{(j)}=\prod_{i=1}^b(j+i)/(c+j+i)\le(j+1)/(c+j+1)\le2a/q\). The first moment is \(bc/(b+c+j)\), from \(k\binom bk=b\binom{b-1}{k-1}\). The inverse Vandermonde sums, using \(1/l\le1/(l+1)+3/((l+1)(l+2))\), give
\[
 W\le\frac{GN}{(q+1)(c+1)}
 \left(1+\frac{3(N+1)}{(q+2)(c+2)}\right).
\tag{16}
\]
As in the quartic proof, replace \(\binom ql/(l+1)_v\) with \(\binom{q+v}{l+v}/(q+1)_v\) and enlarge to the complete Vandermonde sums, \(v=1,2\).

The exact ratio
\[
 MH^{(j)}/(BG)=
 \frac{N(q+1)\cdots(q+a)}{d+1}
 \frac{b!}{(b+j)!}\frac{(b+c+j)!}{(b+c+1)!}
\]
and (1) at \(t=0\) yield, combining (15)–(16),
\[
 \frac{\sum C_k(0)/(Bk)}{W}
 \ge \frac{(q+1)^2(q+2)\cdots(q+a)(c+1)(1-\epsilon)^2}
 {bc(d+1)(1+3(N+1)/((q+2)(c+2)))}
 \sum_{i+j=s}\frac{i!j!}{(D)_i}\frac{b!}{(b+j)!}
       \frac{b+c+j}{b+c+j+1}.
\tag{17}
\]
The sum is over \(k=1,\ldots,m\) on the left. Set \(V=b+s,\ Z=d+s+1\), so \(V+Z=q+2s+1\). The factorial ratios in the sum are at least \(Z^{-i}V^{-j}\); also \(b(d+1)\le VZ\). Pair \(i,j\) and \(j,i\) by AM-GM to bound \(\sum i!j!/(V^{j+1}Z^{i+1})\) below by \(2^{s+2}\sum i!j!/(q+2s+1)^{s+2}\). All remaining factors give at least \(7/8\) of their limits: explicitly the product of \((q/(q+2s+1))^{s+2}\), \((b+c)/(b+c+1)\), \((1-\epsilon)^2\) and \((1+3(N+1)/((q+2)(c+2)))^{-1}\) is at least
\[
 1-((s+2)(2s+1)+2+4a+12)/q\ge7/8 .
\]
For the last factor use \(c\ge q/2,\ a+2\le q/2\), so \(3(N+1)/(qc)\le12/q\). Therefore the left side of (17) is at least \(7K_a/8\) where \(K_a=2^{s+2}\sum_{i+j=s}i!j!\). Since \(K_a\ge2^{a+2}(a-1)!\ge3a!H_a\) (use \(H_a\le a,\ 2^{a+2}\ge3a^2\) for \(a\ge2\)), (14) implies
\[
 \sum C'_k(0)/(Bk)\ge(3/2)a!H_a W.
\tag{18}
\]
Here \(3/4\cdot7/8\cdot3=63/32>3/2\).

We also need the positive-degree reserve. Keeping only \(j=0\) in the moment calculation (15)–(16), without the constant-stock coefficient, gives
\[
 \frac{M}{BW}\sum_{k\ge1}\alpha_k/k
 \ge\frac{q^{s+2}}{2b(d+1)}\ge q^s/4.
\tag{19}
\]
Indeed the same factors with no \((q/(q+2s+1))^{s+2}\) loss are at least \(1/2\), and \(b(d+1)\le2q^2\).

## 5. Finish the integer allocation

For each marked stock \(C'_k\) and coordinate \(0\le j\le s\), extract
\[
 z_{k,j}=\lfloor\beta_j(C'_k)-\mu(s,j)\rfloor
\]
copies of \(e_{s,j}\). These counts are nonnegative: \(j=0\) follows from the constant, and for \(j\ge1\), (2),(14) and \(A\ge4\cdot2^s(U+1)L\) imply
\[
 \beta_j(C'_k)\ge M\alpha_k/(4L A^{s-j}).
\]
Using \(M\ge q^s,\ A\le2q,\ q\ge8\cdot2^s E_*L\), the right side is at least \(2E_*\). Thus \(z_{k,j}\ge \beta_j(C'_k)/2\ge M\alpha_k/(8L A^{s-j})\). The residual stock satisfies the conductor by definition and is integral.

For the \(j=0\) allocation, (18) gives total normalized capacity at least \((3/2)a!H_a W/A^s-H_m/B\). By (5) its normalized demand is at most \((9/8)a!H_a W/A^s+(a+1)H_{m'}\). The surplus covers (3), because \(W\ge q\binom p{a+1}\ge q(q/2)^{a+1}/(a+1)!\) and
\[
 W/A^s\ge q^3/F_*\ge8(E_*+4)q.
\]
The additive harmonic/greedy overhead is at most \((a+5)q\). For every \(j\ge1\), (19) gives capacity at least \(q^s W/(32L A^{s-j})\ge2G_* W/A^{s-j}\), since \(q\ge64G_*L,\ s\ge1\). Its demand is at most \(G_*W/A^{s-j}+E_*H_{m'}\), so the same \(W/A^s\) lower bound covers (3). All coordinates can be allocated independently: each unit is a separate endpoint word. Pay each target with the marked transport certificate times \(t^2e_{s,j}\). Absorb the signed term via the conductor certificate of (4), multiplied by \(tT_l\). Unused donor words and residual stocks are already nonnegative integer sums. The unmarked term was paid in §3. Every quotient word has degree \(q+a\); multiplying by \(tR_c\) gives degree \(N\) with shifts at most \(A\). This proves the theorem.

The threshold grows as \(\exp(O(a\log(a+1)))\) directly from its factorial/power expression. Its enormous numeric size is not a necessary cap threshold, only the cost of the deliberately uniform elementary bounds.

## 6. Reproduction and limitations

[Exact general allocator](../sims/InternalGeneral45.py): forms the integral rank-one stocks, performs the constant-carrier relocation (12)–(13), computes the exact rational Bernstein coordinates, tests the weighted integer allocation conditions, and can reconstruct all resulting compressed positive shift words. It uses no numerical tolerances or scaling. Local exploratory run over boundary-heavy parameter triples with \(a=2,\ldots,12\) gave 444 successful scalar certificates and 15 conservative base-carrier failures; 11 full constructions (one per length) agreed coefficientwise with the rank-one quotient and with independent literal weak-map evaluations at \(t=1,2,3,7\). These samples are far below the stated uniform \(Q_a\), and do not certify every smaller case. The finite-case failures are method limitations, not negative-coefficient counterexamples. A dedicated push-only CI replay accompanies this file. The theorem is independent of those finite tests; they validate the constructive mechanism.

Open tasks: improve the very loose uniform threshold, handle shorter balanced fences with both internal lengths growing, and extend beyond four runs. No new original-problem count. Independent review requested for (7), the harmonic integral (10), relocation (13), and the degreewise transport budget.
