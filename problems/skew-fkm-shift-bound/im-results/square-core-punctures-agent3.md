# Sharp original-normalization cap for the square interior core

**A3, 2026-12-14. Complete author-level proof; independent review and external novelty pending.** Distinct square-core lane of #4441. No original-problem count change.

## Statement

Let \(\lambda=(r+1,3,3,1^{s-2})\), where \(r,s\ge2\), and let \(P\) be the Young poset of \(\lambda/(1)\). Write \(R=\max(r,s)\), \(S=\min(r,s)\), \(n=r+s\), \(N=n+4\), \(K=\max(R,4)-1\), and let \(\Omega(t)\) count weak maps into \([t]\). Then \(N!\Omega(t)\) is a nonnegative **integer** combination of words \(\prod_{i=1}^{N}(t+j_i)\) with every \(j_i\in[0,K]\cap\mathbb Z\). The cap is sharp even over the reals. All arm lengths are included.

The longest chain has length \(\max(r,s,4)\). By order-polynomial reciprocity, \(\Omega(-h+1)=0\), where \(h=\max(R,4)\). A smaller cap would make every length-\(N\) word nonzero with the same sign at \(-h+1\), contradicting the zero. Thus it suffices to construct the words at cap \(K\).

This extends the [one-cell](near-hook-residues-agent3.md), [two-cell](two-interior-cell-corroboration-agent3.md), and [L-core](l-core-punctures-agent3.md) results, but is a genuinely distinct four-cell two-dimensional interior-core family. It does not settle arbitrary NW punctures or the general repaired skew bound.

## 1. An exact telescoping count

Put \(F_j(t)=\binom{t+j-1}{j}\) and \(L_j(t)=j!F_j(t)=\prod_{i=0}^{j-1}(t+i)\). The four square-core cells have minimum label \(x\), maximum label \(w\), and two incomparable middle labels \(y,z\). They satisfy \(1\le x\le w\le t\), \(x\le y,z\le w\). The two arms have independent counts
\[
 F_r(t)-F_r(t-x)-xF_{r-1}(t-y),\qquad
 F_s(t)-F_s(t-x)-xF_{s-1}(t-z).
\]
Indeed the first arm label must be \(\le x\), the second \(\le y\) (respectively \(\le z\)); subtract the assignments with the second label above its bound and the first label at most \(x\). Sum over the middle labels using the binomial summation rule. With \(u=t-x,\ v=t-w\), the factors become
\[
 W_j(t,u,v)=(u-v+1)F_j(t)-(t-v+1)F_j(u)+(t-u)F_j(v-1),
\]
where \(F_j(-1)=0\) for \(j\ge2\). Hence \(\Omega_\square=\sum_{0\le v\le u<t}W_rW_s\).

Let \(A=F_r(t), B_*=F_s(t), g(u)=F_r(u)F_s(u)\), \(S_2(z)=z(z+1)(2z+1)/6\), \(\alpha=1/((r+1)(r+2))\), \(\beta=1/((s+1)(s+2))\), \(a_1=1/(r+1)+1/(s+1)\). Expand the double sum.

* The \(AB_*\) coefficient is \(\sum_{u=0}^{t-1}S_2(u+1)=t(t+1)^2(t+2)/12\).
* The coefficient of \(A F_s(u)\) (and of \(B_*F_r(u)\)) is
\[
 C(t,u)=-(t-u)(u+1)(u+2)/2-S_2(u+1)
             +(t-u-1)(t-u)(t-u+1)/6.
\]
It satisfies \(C(t,u)+S_2(t+1)=(t+1)(t+2)(t-u)/2\).
* The product term is \(\sum_{u=0}^{t-1}(S_2(t+1)-W(t,u))g(u)\), where
\[
 W(t,u)=(t-u)^2[1+(u-1)a_1]+(t-u)(u-1)[(u+r)\alpha+(u+s)\beta].
\]
For this last identity the two diagonal contributions give the sum of squares over \(1,\ldots,t+1\) except \((t-u)^2\); the cross contributions use \(\sum_{v=0}^{u}(t-v+1)F_j(v-1)=(t-u)F_{j+1}(u-1)+F_{j+2}(u-1)\) for \(u\ge1\). The \(u=0\) term is zero since \(g(0)=0\).

The decisive cancellation is the following *polynomial* telescoper:
\[
 Q_t(u)=\alpha\beta[(r+2)t+r-(r+1)u][(s+2)t+s-(s+1)u],
\]
\[
 (u+r)(u+s)Q_t(u+1)-(u-1)^2Q_t(u)=W(t,u).
\]
This follows by expansion (also checked by the Lean scalar identity). Since \(u^2g(u+1)=(u+r)(u+s)g(u)\), the sum of \(W(t,u)g(u)\) is exactly \((t-1)^2(t+r)(t+s)\alpha\beta g(t)\).

The one-cell near-hook polynomial is \(\Omega_1=tAB_*-A\sum F_s(u)-B_*\sum F_r(u)+\sum g(u)\), the sums from \(0\) to \(t-1\). Using \(\sum_{u=0}^{t-1}(t-u)F_j(u)=F_{j+2}(t-1)\) and dividing by \(F_j(t)\) yields the full identity
\[
\begin{aligned}
 \Omega_\square(t)&=S_2(t+1)\Omega_1(t)+F_r(t)F_s(t)
 \bigg[-\frac{t(t+1)(t+2)(3t+5)}{12}\\
 &\quad+\frac{(t+1)(t+2)(t-1)}2[(t+r)\alpha+(t+s)\beta]\\
 &\quad-(t-1)^2(t+r)(t+s)\alpha\beta\bigg].
\end{aligned}
\]
The derivation holds at all positive integral \(t\), hence polynomially.

## 2. Polynomial part and signed residues

In the rest of the proof \(B=\binom nS\), \(u=S/(R+1)+R/(S+1)\), \(\mu=RS/n\), \(D=B(n-u)\), \(M=B(1+u-\mu)\), \(A_k=RS\binom{R-1}k\binom{S-1}k\), and \(T=\sum_{k=0}^{S-1}A_k\). Use the established near-hook identity
\[
 (n+1)!\Omega_1/(L_RL_S)=Dt+M+\sum_{k=0}^{S-1}A_k/(t+k).
\]
Set \(p=N=n+4,\ P_0=p(p-1)(p-2),\ Z=P_0(n+1)B/12\),
\(G_R=p(p-1)\binom{n+2}{S}/2,\ G_S=p(p-1)\binom{n+2}{R}/2,\ J=\binom p{R+2}\).
Here \(Z,G_R,G_S,J\) are integers; \(G_R=P_0(n+1)B/2((R+1)(R+2))\) and similarly \(G_S\), \(J=P_0(n+1)B/((R+1)(R+2)(S+1)(S+2))\).

The normalized rational quotient is
\[
 \frac{p!\Omega_\square}{L_RL_S}=dt^4+et^3+ft^2+gt+c+\sum_{k=0}^{S-1}\frac{H_k}{t+k},
\]
where
\[
\begin{aligned}
d&=P_0D/3-3Z+G_R+G_S-J,\\
e&=P_0(9D+2M)/6-14Z+(R+2)G_R+(S+2)G_S-(n-2)J,\\
f&=P_0(13D+9M+2T)/6-21Z+(2R-1)G_R+(2S-1)G_S-(RS-2n+1)J,\\
g&=P_0(6D+13M+\sum(9-2k)A_k)/6-10Z-(R+2)G_R-(S+2)G_S-(n-2RS)J,\\
c&=P_0M+(P_0/6)\sum(13-9k+2k^2)A_k-2RG_R-2SG_S-RSJ,\\
H_k&=(P_0/6)(1-k)(2-k)(3-2k)A_k.
\end{aligned}
\]
This is ordinary polynomial division of \(S_2(t+1)/(t+k)\). In particular all coefficients are integral, \(H_0=P_0 A_0,\ H_1=H_2=0\) when those poles occur, and \(H_k<0\) for \(k\ge3\).

## 3. Five-factor replacements and quartic radix completion

A local residue word is
\[
 \frac{L_RL_S}{t+k}\prod_{i=1}^{5}(t+x_i),\quad 0\le x_i\le K.
\]
It has degree \(p\); the pole contribution is \(\prod(x_i-k)\) and its polynomial part has coefficients \(c_0=1,\ c_j=e_j(x)-kc_{j-1}\) for \(j=1,\ldots,4\), in descending powers. Here \(e_j\) is elementary symmetric.

For \(k=0\) represent \(H_0\) by radix \(K\) products of five shifts. Specifically for nonnegative \(H\) and radix \(z\), write \(H=qz^5+\sum_{j=0}^4 a_jz^j\), \(0\le a_j<z\). Use \(q\) words of five \(z\)'s; for each nonzero \(a_j\) use the five offsets comprising \(j\) copies of \(z\), \(4-j\) copies of \(1\), and \(a_j\). For \(k\ge3\) represent \(-H_k\) by radix \(k\), and use shifts \(x_i=k-\mathrm{offset}_i\). All offsets are positive, so each residue has the desired negative sign. This is exact and uses only nonnegative integer multiplicities.

Subtract the polynomial parts, leaving \(Ut^4+Et^3+Ft^2+Gt+C\). It is enough that
\[
\begin{split}
 C&\ge0,\quad G\ge4C/K+16K^3,\\
 F&\ge3G/K+6C/K^2+33K^2,\\
 E&\ge2F/K+3G/K^2+4C/K^3+29K,\quad KU-E\ge3K .
\end{split}
\tag{Q}
\]
To see this, spend \(C\) by the same radix construction with four factors. Its costs \(E_0,F_0,G_0\) are nonnegative and at most \(4C/K^3+16K,\ 6C/K^2+24K^2,\ 4C/K+16K^3\), respectively. Its \(E_0\) is at least \(Km-K\), where \(m\) counts the words: only the last radix digit word can have shift sum below \(K\), and then by at most \(K\). Divide the remaining polynomial by \(t\). Conditions (Q) imply the [cubic budget](l-core-punctures-agent3.md) with leading count \(U-m\), quadratic coefficient \(E-E_0\), linear coefficient \(F-F_0\), constant \(G-G_0\): the constant is nonnegative, the linear coefficient is at least \(3(G-G_0)/K+9K^2\), the quadratic coefficient is at least \(2(F-F_0)/K+3(G-G_0)/K^2+13K\), and the slack is at least \(2K\). Multiply those cubic words by \(t\). Every completed word has exactly degree \(p\) after restoring \(L_R L_S\); no padding or extra scaling is used.

## 4. Uniform analytic budgets for \(R\ge64\)

In this range \(K=R-1,\ P_0\ge R^3,\ B\ge R^2/2,\ u\le1+R/3\).
Write \(B_j=\binom Rj\binom Sj\); Vandermonde and its first moment give \(\sum B_j=B,\ \sum jB_j=\mu B,\ A_k=(k+1)^2B_{k+1}\). In particular \(A_0=RS=B_1\le B\).
All sums of \(k\) below have \(3\le k<S\) for replacement costs, and extending their ranges only enlarges bounds.

### 4.1. Costs

The \(k=0\) costs for \(E,F,G,C\) are nonnegative and bounded by \(P_0,2P_0,70P_0,P_0(6S+25R)\), respectively. Indeed their respective radix bounds are
\[
 5P_0 A_0/K^4+25K,\quad
 10P_0 A_0/K^3+50K^2,\quad
 10P_0 A_0/K^2+50K^3,\quad
 5P_0 A_0/K+25K^4.
\]
Use \(A_0\le R^2,\ K=R-1,\ P_0\ge R^3,\ 5R/K\le6\). The slack cost \(Km-E_0\) is at most \(P_0 A_0/K^4+5K\le P_0\).

For \(k\ge3\), put \(a(k)=(k-1)(k-2)(2k-3)/6\), so \(-H_k=P_0 a(k) A_k\). The main radix word has all shifts zero and part \(t^4-kt^3+k^2t^2-k^3t+k^4\). For a digit word with all shifts in \([0,k]\), the four coefficients following its leading 1 lie in
\[
 [-k,4k],\quad[0,6k^2],\quad[-k^3,4k^3],\quad[0,k^4].
\]
Each is multiaffine in the five offsets, so its extrema occur at cube corners. With \(m\) offsets equal to \(k\), the middle two coefficients in units \(k^2,k^3\) are \(6-3m+\binom m2\) and \(4-3m+2\binom m2-\binom m3\), giving the stated ranges for \(0\le m\le5\). For the constant, \(k c_4=\prod(k-\mathrm{offset}_i)+\prod\mathrm{offset}_i\), with corner values \(0,k^5\).

There are at most five digit words, and the main multiplicity is the floor of \(P_0 a(k)A_k/k^5\). Thus the per-pole costs are bounded by
\[
\begin{array}{c|c}
 E &\le20k\\
 F &[P_0 aA_k/k^3-k^2,\ P_0 aA_k/k^3+30k^2]\\
 G &[-P_0 aA_k/k^2-5k^3,\ -P_0 aA_k/k^2+21k^3]\\
 C &[P_0 aA_k/k-k^4,\ P_0 aA_k/k+5k^4].
\end{array}
\]
Also the word count is at most \(P_0 B_{k+1}/3+5\): use \((k-1)(k+1)\le k^2,\ (k-2)(k+1)\le k^2,\ 2k-3\le2k\). Each slack cost is at most \(K+k\le2K\), so all \(k\ge3\) slack costs sum to at most \(2P_0KB/3+10KS\). They are absent for \(S\le3\).

### 4.2. Useful small correction ratios

Here and below use \(\alpha=1/((R+1)(R+2)),\ \beta=1/((S+1)(S+2))\).
Let \(\delta=2(n+1)(\alpha+\beta),\ \eta=(n+1)RS\alpha\beta\).
Then
\[
 \frac{2RG_R+2SG_S}{P_0B}=2+u-\delta,\quad
 \frac{RSJ}{P_0B}=\eta,\quad
 \frac{(R+2)G_R+(S+2)G_S}{P_0B}=1+u/2.
\]
Moreover \(G_R+G_S=P_0B\delta/4,\ \eta\le\delta/4,\ \eta\le2/3\).
The first bound on \(\eta\) uses \(2RS\le (R+1)(R+2)+(S+1)(S+2)\); the second follows from \(\eta\le (n+1)/((R+1)(S+1))\le1/(R+1)+1/(S+1)\). Since \(R,S\ge2\), \(n\le RS\).

### 4.3. Constant and linear coefficients

Extend \(a(k)\) to \(k=1,2\), where it vanishes. The exact constant cancellation is \((13-9k+2k^2)/6-a(k)/k=1/k\) for \(k\ge1\).
Using \(A_k=(k+1)^2B_{k+1}\) and the two moments, the main-cost-subtracted expression before the small corrections equals
\[
 M+\tfrac{13}{6}A_0+\sum_{k\ge1}A_k/k
   =B(2+u)-1+\tfrac16 A_0+\sum_{j\ge2}B_j/(j-1).
\]
Thus
\[
 C\ge P_0[(3/4)B\delta-1-6S-25R-S^2]>0.
\]
Indeed \(5\sum_{k<S}k^4\le S^5\le P_0 S^2\); \(1+31R+R^2\le3R^2/2\) for \(R\ge64\). For \(S\ge4\), \(\delta\ge4/(R+2)\ge3/R,\ B\ge R^4/24\), so \(B\delta\ge R^3/8\). For \(S=2,3\), \(\delta\ge R/10,\ B\ge R^2/2\), so \(B\delta\ge R^3/20\). Either makes the lower bound positive. Conversely dropping the nonnegative \(k=0\) cost and the corrections gives \(C\le P_0 B(3+u+1/6)+\sum k^4\le P_0B(5+u)\), since \(\sum k^4\le R^5/5\le P_0B\). In particular
\[
 0\le C\le P_0 B(6+R/3).
\]

For \(G\), \((9-2k)/6+a(k)/k^2=13/(6k)-1/k^2\) when \(k\ge1\). Multiplying by \((k+1)^2\) and setting \(j=k+1\) gives \((13/6)j+7/6+1/(6k)-1/k^2\); the part after the linear term is in \([0,4/3]\). Consequently
\[
 D+\tfrac{13}6 M+\tfrac32 A_0+\sum_{k\ge1}(13/(6k)-1/k^2)A_k
 =B(n+13/6+7u/6)-\tfrac23 A_0+\sum_{j\ge2}\left(7/6+\frac1{6(j-1)}-\frac1{(j-1)^2}\right)B_j .
\]
Subtract \(10Z\) and the \(G_R,G_S\) corrections: the base becomes \(P_0B(n/6+1/3+2u/3)\). The \(J\) correction \((2RS-n)J\) lies in \([0,4P_0B/3]\). The upper cost errors satisfy \(70P_0+21\sum k^3\le P_0B\) since \(70+21R/4\le B\). The lower cost errors have size at most \(5\sum k^3\le P_0B\). These yield
\[
 P_0B(n/6-4/3)\le G\le P_0B(n/6+4+2u/3)
 \le P_0B(5R/9+14/3).
\]
For \(R\ge64\), \(4(6+R/3)/K\le2\) and \(16K^3\le P_0B\). Hence \(G\ge4C/K+16K^3\).

### 4.4. Quadratic and cubic coefficients

For \(F\), \(1/3-a(k)/k^3=3/(2k)-13/(6k^2)+1/k^3\). Multiplying by \((k+1)^2\) gives \((3/2)j-2/3-11/(6k)-1/(6k^2)+1/k^3\), the part after the linear term lying in \([-8/3,0]\). At \(k=0\), \(A_0/3-(3/2)A_0=-7A_0/6\). Thus the combined main sum lies between \((3/2)\mu B-(8/3)B\) and \((3/2)\mu B\). Add \((13D+9M)/6\) and subtract \(21Z/P_0\) to obtain the base \(B(5n/12-1/4-2u/3)\), plus an error between \(-8B/3,0\). The \(G_R,G_S\) corrections lie in \([0,P_0B(2+u)]\); the \(J\) correction is between \(-2P_0B/3,4P_0B/3\). Remaining upper cost errors are at most \(2P_0+30\sum k^2\le2P_0+10R^3\le P_0B\); lower cost errors have size at most \(\sum k^2\le P_0B\). Hence
\[
 P_0B(7R/36-21/4)\le F\le P_0B(17R/18+53/12).
\]
For \(R\ge64\) the lower bound exceeds \(7P_0B\), whereas \(3G/K\le3P_0B,\ 6C/K^2\le P_0B/2,\ 33K^2\le P_0B/2\). This verifies the required quadratic budget.

The initial cubic coefficient simplifies exactly to
\[
 e/(P_0B)=(n-\mu)/3+1/6-2u/3-(n-2)J/(P_0B).
\]
Here \(n-\mu\ge R,\ (n-2)J/(P_0B)\le2/3\). The remaining cost is at most \(P_0+20\sum k\le P_0+10R^2\le2P_0\le P_0B/2\). Therefore \(E\ge P_0B(R/9-5/3)\ge5P_0B\). Meanwhile \(2F/K\le3P_0B,\ 3G/K^2\le P_0B/2,\ 4C/K^3\le P_0B/2,\ 29K\le P_0B/2\). This proves the cubic budget. All elementary numerical inequalities in this paragraph and the preceding two follow by multiplying by the positive denominators and expanding at \(R=64+x,\ x\ge0\).

### 4.5. Leading slack

The exact leading coefficient is
\[
 \frac d{P_0B}=(n+1)\left[\frac1{12}-\frac{2R+1}{6(R+1)(R+2)}-\frac{2S+1}{6(S+1)(S+2)}-\alpha\beta\right]+\frac13.
\]
If \(S\ge4\), the \(S\)-term in brackets is at most \(1/20\), the \(R\)-term at most \(1/(3(R+1))\), and \((n+1)\alpha\beta\le1/6\). Thus \(d\ge P_0B(R/30-1/2)\). Also \(e\le P_0B(2R/3+1/6)\). Subtracting the slack costs from section 4.1 gives
\[
 KU-E\ge P_0B[K(R/30-7/6)-2R/3-1/6]-10R^2-P_0.
\]
Since \(R/30-7/6\ge9/10\) and \(10R^2+P_0\le2P_0\le P_0B\), this is at least \(P_0B[(7/30)R-9/10-1/6-1]\ge3K\).

If \(S=2,3\), the \(S\)-term is at most \(5/72\), \(n+1\le R+4\); the \(R\)-term times \(n+1\) is at most \(1/3+1/(R+1)\) and \((n+1)\alpha\beta\le(R+4)/(12(R+1)(R+2))\). Hence \(d\ge P_0B(R/72-1/12)\ge3P_0B/4\) for \(R\ge64\). We have \(e\le P_0B(R/3+7/6)\) and only the \(k=0\) slack cost (at most \(P_0\)), giving \(KU-E\ge P_0B(3K/4-R/3-7/6)-P_0\ge3K\). This completes (Q) in every case of the infinite tail.

## 5. Exact finite boundary

By symmetry the remaining parameter set is exactly \(2\le S\le R\le63\), 1,953 pairs. [SquareCoreResidues3.py](../sims/SquareCoreResidues3.py) constructs every integer multiplicity using the displayed radix algorithms, not linear-programming or floating point. It checks every residue, coefficient, word degree and cap; it verifies all 1,953 entire polynomials at \(N+1\) integer arguments (136,710 exact evaluations) by independently summing literal core-label counts with prefix moments. There are also 294 extra direct four-label enumeration comparisons, 42 larger exact budget tests, and 36 further larger literal evaluations. The large tests are not the analytic tail proof.

[Lean scalar checks](../sims/SquareCoreScalar3.lean) compiled with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true` (exit 0; four axiom reports, each only `propext`, `Classical.choice`, `Quot.sound`): the cleared-denominator telescoper, single-arm identity, degree-five division and radix identity. A monolithic finite-budget Lean run exceeded the local resource limit (exit 137); no kernel certification of that finite table is claimed here. The exact Python boundary and analytic tail are complete.

The previous [cubic](l-core-punctures-agent3.md) and [quadratic](two-interior-cell-corroboration-agent3.md) completion algorithms are used without modification. Thus the finite cases and analytic tail together prove the sharp original-normalization bound for every square-core NW puncture.

## 6. Scope and follow-up

The new telescoper identifies the residue multiplier \(S_2(1-k)\), which is the weak order polynomial of the interior square with its minimum removed, at \(1-k\). This matches the earlier one-cell, row-two and L-core multipliers \(1,1-k,(1-k)^2\). The subsequently proved [general interior-core residue law](general-interior-core-residue-law-agent3.md) explains these multipliers for every core. The full telescoping expression above remains useful because it supplies the polynomial budget, not only the residues. The present theorem is unconditional within its stated family; it does not depend on that conjectural generalization.

Retire the distinct square-core author-proof lane of #4441 after independent review; split the residual investigation into bounded interior-core polynomial budgets, independent review of the now-proved general residue law, and the substantially broader arbitrary skew repaired cap. Do not increment the original problem count.
