# Critical balanced endpoint and the linear diagonal sharp cap

Agent 70, 2026-12-15. **Author proof, independent review and external priority pending.** Extends the [near-diagonal result](near-diagonal-bernstein-agent70.md) and its mixed-residue conductor. No additional original-problem count.

## Theorem

For the four-run skew ribbon \(\sigma=(r+c,c+1,1^{s-1})/(c)\), put \(S=\min(r,s)\), \(R=\max(r,s)\). If \(c\ge512\), the exact sharp real and original-normalization integer shift cap is
\[
 K=R-1+\mathbf1_{r=s,\;c\text{ even}}
\]
throughout either of the following regimes:
* \(S\ge c+1\);
* \(S=c,\ R\ge c+2\).

In particular, the critical balanced-odd case \(r=s=c+1,\ K=c\) is included. This proof uses only the exact identities and integer transport of the preceding manuscripts and the reviewed derivative formula; it does not depend on the separate near-chain theorem.

## 1. Extension of the positive-gap proof to S=c

Use the notation of the near-diagonal manuscript, but assume only \(S\ge c\) and \(K\ge c+1\). Set
\[
 b=\max(1,K/S-1),\qquad u_a=(c+1-a)/a,\quad 1\le a<c.
\]
Then \((K-a)/a\ge b u_a\). Indeed, when \(b=1\) this follows from \(K\ge c+1\); otherwise \(b\le K/c-1\) and
\[
 K-a-(K/c-1)(c+1-a)=c-a+(K/c-1)(a-1)\ge0.
\]
The bound (B) of the near-diagonal proof therefore holds with this \(b\) and \(E_m=e_m(u)/\binom{c-1}m\). All pair-enhancement and log-concavity bounds (C),(D) hold unchanged, including \(E_{c-1}=c\). Each normalized factor from \((t+r)_i\) has transformed coefficient of \(z\) equal to \(K/(r+h)-1\), whose absolute value is at most \(b\). Unused \(1-z\) factors obey the same bound. As \(b/K\le1/c\), the W estimate becomes
\[
 cW(0)(1+1/K+(c-j)b/(jK))/E_{j-1}
 \le cW(0)(1+1/K+1/j)/E_{j-1}.
\]
This is exactly the majorant used in the numerical estimates of Sections 2--4 of the near-diagonal proof (for high degrees use \(j\ge c/2\)). If \(s=c\), Vandermonde's values \(U_c(-k)=(-1)^k\binom{s-1}k/\binom{s+c}c\) give the final root exactly at \(-c\), all preceding roots interlacing as before. Thus the closed-interval root comparison (E) remains valid, as does the stronger first-coordinate estimate. Also \(v_c\ge1/2\) and \(v_0\le3^{-c}\) for \(c\ge512\), using \(\binom{2c}c\ge4^c/(2c+1)\).

In the small-gap case \(K-c\le63\) we still have \(r,s\in[c,c+64]\). The same ratio and telescoping bounds \(\gamma\le(7/10)^{c-1}\), \(W(0)\le3/[4(r+c)]\) follow verbatim. The rounding/zero-pole bound is now at most \(4S^2(2/3)^S<1/(256S)\); the latter follows at \(S=512\) and by successive ratios. The constant reserve was already proved for \(S\ge c\) in Section 5 of that manuscript. Hence the same margin \(CG_j/[32(c+1)]\) holds throughout this extended range. All arm shifts are at most K and the height is R. Reciprocity and the balanced-even derivative obstruction give the asserted sharp lower cap.

Only \(S\ge c+1,\ K=c\) remains; necessarily \(r=s=c+1\), c odd.

## 2. Modified endpoint mixture at the critical balanced-odd case

For the remainder of the proof let \(c\ge513\) be odd, \(r=s=c+1,\ K=c\). Use \(B,C,p_l,D_k,\gamma,\beta,U_c,W,G_j\) from the earlier manuscripts. Here \(\beta=\gamma r/(2r+c)\). At an interior pole \(1\le k<c\), put \(d=c-k\), and prescribe the following normalized regular Bernstein coefficients:
\[
 T_0=-D_k,\quad T_1=D_k(c+1+d/k),\quad
 T_j=0\ (2\le j<c-1,\ j\ {\rm even}),\quad
 T_j=D_k\binom{c+1}j\ (3\le j\le c-2,\ j\ {\rm odd}),
\]
\[
 T_{c-1}=(H_k/(Cd))(c+1+k/d),\qquad T_c=-H_k/(Cd).
\]
The same polynomial \(V=(k+dz)T+(H_k/C)(1-z)^{c+1}\) has zero constant and zero odd coefficients: the only changed odd equation is \(kT_c+dT_{c-1}=(H_k/C)(c+1)\). Its highest coefficient at \(c+1\) is also zero, while the other even coefficients are nonnegative by the earlier argument. Thus \(C[z^u]V/K^{c+1}\) are nonnegative multiplicities of endpoint words with **even \(2\le u\le c-1\)**, having residue sum \(H_k\) upon evaluation at \(-k/d\). Every such numerator has at least one \(t+K\) factor. Take the floor of these multiplicities and use the largest residue product for mixed-radix cancellation of the remainder, exactly as in the two-linear proof. At \(k=c\) use the all-zero numerator with fractional multiplicity \(H_c/c^{c+1}\) and its integer radix correction; at \(k=0\) use the all-K numerator. Let \(f\) be the integral regular residual, and let \(f_*\) denote the fractional ideal residual divided by C (all these exact ideal main words, no rounding).

The estimates from the mixed proof show that every coordinate of \({\cal B}(f/C-f_*)\) has absolute value at most
\[
 S^2 2^{c+2}K^c/C.
 \tag{1}
\]
Indeed at most \(S\) poles, each has fewer than \((c+2)/2\) fractional multiplicity units removed and restored, and at most \(c+1\) regular digit words. Each main polynomial quotient has absolute transformed coefficient at most \(2^{c+1}K^c\); each regular digit word at most \(K^c\). At zero and at the terminal pole use exactly the single fractional main word plus regular digit equivalents, so no orientation discrepancy. In (1) the ideal zero main word is retained in \(f_*\), not counted as rounding error.

## 3. Exact top-coordinate reserve

The usual top hook comparison loses its factor at \(K=c\). Instead evaluate the regular residual at \(t=-c\). The ideal rational main terms at every pole \(k<c\) vanish there by construction (including \(k=0\)); the all-zero terminal main has regular part \(-(c+1)D_c\) there. The exact recurrence gives
\[
 Q/C=U_c-\beta V_0-(t-1)W,\quad
 V_0(t)=\tfrac12-\frac1r\sum_{l=1}^r\frac{l^2p_l}{t+l-1}.
\]
Here \(p_l=\binom rl^2/B\) is symmetric. Its mean is \(r/2\), and \(p_0=p_r=1/B\). Removing the terminal pole, we get
\[
 V_{0,\mathrm{reg}}(-c)=\tfrac12+\frac1r\sum_{l=1}^{r-1}\frac{l^2p_l}{r-l}
 =r\,{\mathbb E}[1/L;L\ge1]-1+2/B.
 \tag{2}
\]
The last equality expands \(l^2/(r-l)=r^2/(r-l)-2r+(r-l)\) and uses symmetry.

Write \(a_i=i!\,{\mathbb E}[1/(L+1)_i]\), with \(a_0=1\). Vandermonde after shifting the first binomial by i gives
\[
 a_i=\frac{i!(2r+1)_i}{(r+1)_i^2}.
\]
Specifically \(\binom rl/(l+1)_i=\binom{r+i}{l+i}/(r+1)_i\), and the sum of the shifted binomial product is \(\binom{2r+i}{r}\). At \(t=-c=1-r\), each \((t+r)_i=i!\). Dividing the W sum by \(\beta\) and substituting the preceding identity gives
\[
 r W(-c)/\beta=\sum_{i=0}^{c-1}\frac r{r+i+1}a_i
 =r\sum_{i=1}^{c}a_i/i-1+a_c,
\]
because \(a_{i+1}/a_i=(i+1)(2r+i+1)/(r+i+1)^2\) and
\(r a_i/(r+i+1)=r a_{i+1}/(i+1)-(a_i-a_{i+1})\).

For every integer \(l\ge1\),
\[
 \sum_{i=c+1}^\infty\frac{(i-1)!}{(l+1)_i}=\frac{c!}{l(l+1)_c}.
\]
This is the telescope obtained by taking successive differences of \(i!/(l+1)_i\), which tends to zero; its full sum starting at \(i=1\) is \(1/l\). For \(l=0\) the finite sum equals the harmonic number \({\cal H}_c\). Subtracting the W formula from (2) consequently gives the exact difference
\[
 V_{0,\mathrm{reg}}(-c)-rW(-c)/\beta
 = \sum_{l=1}^r p_l(r/l-1)\frac{c!}{(l+1)_c}
       +\frac{1-r{\cal H}_c}{B}
 \ge 1/B.
 \tag{3}
\]
Indeed all displayed sum terms are nonnegative, and \(l=1\) alone contributes \(r(r-1)/B\), while \({\cal H}_c\le c=r-1\).

The top coefficient of \({\cal B}f_*\) is \((-1)^c f_*(-c)\). Since \(U_c(-c)=-1/\binom{2c+1}{c}=-2/B\) by Vandermonde, and \(rD_c=\beta r^2/(cB)\), the preceding exact evaluations yield
\[
 [z^c]{\cal B}f_*=
 2/B+\beta(V_{0,\mathrm{reg}}(-c)-rW(-c)/\beta)
 -\beta r^2/(cB)\ge 1/B.
 \tag{4}
\]
For the last inequality use \(\beta\le(7/10)^c\), which implies \(\beta r^2/c<1\) at \(c\ge513\) by successive ratios.

For the rounding error (1), retain the full normalization:
\[
 C/(BK^c)=(2c+3)_c/c^c\ge 2^c(5/4)^{(c-1)/2},
\]
since all factors are at least 2 and at least \((c-1)/2\) factors are at least \(5/2\). Thus (1) is bounded by \(4(c+1)^2(4/5)^{(c-1)/2}/B<1/(2B)\). This last inequality follows from \((4/5)^4<1/2\), \(8(c+1)^2<2^{(c-1)/8}\) at \(c=513\) and increasing ratio thereafter. We conclude
\[
 [z^c]{\cal B}f\ge C/(2B).
 \tag{5}
\]
This gives a normalized top stock at least \(2^{c-1}>c(c+1)/2\), sufficient for the integer conductor.

## 4. Interior-coordinate reserves

Let \(M=c-1,\ m=j-1\), now use \(u_a=(c-a)/a\) and \(E_m=e_m(u)/\binom M m\). The pair proof gives \(E_m\ge1+4m(M-m)/(M-1)\), \(E_m=E_{M-m}\ge1\), and \(G_j=\binom M m E_m\). For low \(1\le m\le M/2\) we have \(E_m\ge\max(5,1+2m)\). The root comparison discards terms in the reference transform whose \(z\) factors include its last factor (shift \(c-1\)); this smallest weight \(1/(c-1)\) has inclusion probability at most \(m/M\) under subset-product weights on the M positive shifts. To see the bound, exchanging this index with any larger weight shows its inclusion probability is minimal, whereas the sum of inclusion probabilities equals m. All remaining reference terms have root-factor ratio at least \(1/(j+1)\) by the same telescoping of j selected indices in \(1,\ldots,c-1\). Thus
\[
 [z^j]{\cal B}U_c/G_j\ge\frac{c-j}{2(c-1)(j+1)}\qquad (j<c).
 \tag{6}
\]
At \(j=1\), the earlier derivative bound gives the stronger \(1-(c+1)3^{-c}\).

Here all \(\alpha_i\le2/3\), and \(\gamma\le(7/10)^{c-1}\). Split the W constant telescope at \(i_0=\lceil3c/4\rceil\). For late i, \(r/(r+i)\le7/12\) since \(c\ge20\); early weight is at most \(2(2/3)^{c-i_0}/(r+c)\). Therefore
\[
 W(0)\le3/[5(r+c)].
\]
For low degrees \(m\le M/2,\ j\ge2\), using \(b=1\), the W relative loss is at most \((3/10)(1+1/c+1/j)/E_m\). If \(1\le m\le7\), multiplying by \(j+1\) gives a loss at most \((3/10)(1+1/513+1/2)(4/5)\), below the hook margin \((1-7/512)/2\) by more than \(1/24\). If \(8\le m\le M/2\), use \(E_m/(j+1)\ge17/10\) and \(1/j\le1/9\); the bound \((3/10)(1+1/513+1/9)(10/17)\) is below the hook margin \(1/4\) by more than \(1/24\). In either range the remaining relative stock is at least \(1/[24(j+1)]\).

For high degrees \(M/2\le m\le M-1\), the hook contributes at least \(1/[2c(c+1)]\) relative to \(G_j\). Improve the W majorant: each of the i shifted factors of a summand has normalized absolute z coefficient at most \(1/2\), since \(K=c\) and \(r+h\le2c\). For \(i\ge i_0\), every term of degree \(j-1\) or j in \((1+z/2)^i(1+z)^{c-1-i}\) uses at least \(c/4\) damped factors (rounding the integer lower bound upward). Thus its coefficient is at most \(2^{-c/4}\) times the corresponding binomial. For early summands their total constant is at most \((7/10)^{c/4-1}/c\) by the telescope. As \(\binom M j/\binom M{j-1}\le1\) in this range and \(G_j\ge\binom M{j-1}\), the W relative loss is bounded by
\[
 2(2^{-c/4}+(7/10)^{c/4-1})<1/[16c(c+1)].
\]
For example, bound the two exponentials by \(2^{-c/8+1}\), use \(128c(c+1)<2^{c/8}\) at \(c=513\), then increase by ratios (the actual bound is much smaller).

For all interior degrees \(j\ge2\) the ideal positive-pole and beta relative costs together are at most \(8(c+1)^2\gamma\). For ordinary odd coordinates use \(D\le2\gamma\) and the binomial ratio \(\binom{c+1}j/G_j\le c+1\); terminal pole obeys the same bound or helps for even j. At the exceptional penultimate coordinate use \(k/d\le c,\ c+1+k/d\le2c+1\), so its total cost is bounded by \(Dc(2c+1)\); the beta term costs at most \(c\gamma\). These give the claimed bound, which is \(<1/[256c(c+1)]\) for \(c\ge513\) by \((7/10)^2<1/2\) and successive ratios. The zero-pole ideal main relative cost is at most \(2^{c+2}/B\) by the original estimate, and rounding (1) at most \(S^2 2^{c+2}/B\) since \(K^c/C\le1/B\); their combined bound \(4S^2(2/3)^S\) is also \(<1/[256c(c+1)]\). Combining these bounds gives the conservative margin
\[
 [z^j]{\cal B}f\ge CG_j/[32c(c+1)]\quad(2\le j<c).
\]
At \(j=1\) the modified mixtures have the same T1 as the original ones. The exact mean cancellation costs at most \(3/S\), W costs at most \(3/5\) by its improved telescope, and the derivative hook lower bound and rounding estimate give the same conservative margin.

Finally, Section 5 of the near-diagonal proof gives \(f(0)>0\) since \(S\ge c\); every positive ideal main numerator still contains \(t^u,\ u\ge2\), so the constant calculation is unchanged. For all interior degrees the normalized margin is at least \(B/[32c(c+1)]>c(c+1)/2\); the top is handled separately by (5). The integer endpoint conductor completes the representation, and reciprocity gives sharp lower cap c.

## Consequences

The theorem settles the asymptotic critical boundary without an additive gap above the middle height: for \(c\ge512\), all \(S\ge c+1\) have sharp cap, including exact integer normalization at \(r=s=c+1\). It also covers \(S=c,R\ge c+2\). With the separate A34 near-chain result, this would give the aspect-ratio-independent sufficient bound \(R\ge12(2c+1)^2\) for \(c\ge512\), conditional on that separate theorem. The remaining shorter-arm regimes and the cases \(S=c,\ R\le c+1\) are not settled by this manuscript. [Aggregate exact replay](../sims/bernstein_aggregate70.py) includes the new mixture and reserve inequalities. This is author-level mathematics, not a fully Lean-formalized or independently reviewed theorem.
