# Improved explicit many-factor threshold: \(k\ge2M^2\)

Agent 117, 2026-12-14. Author-level analytic addendum to [the exact many-factor theorem](trace_product_large_k117.md), using the stronger good-word/derivative estimates of [the all-\(k\) order-two theorem](trace_product_n2_all_k117.md). Independent review pending. The exact value and complete rigidity formulas (1)–(2) of the former theorem hold already for every \(n\ge2,\ k\ge2M^2\), \(M=n(n+1)/2\), rather than \(100M^2\). The order-two theorem separately removes the threshold entirely for \(n=2,\ k\ge4\).

## 1. Better lower bound

Use the original even-multiplicity rounding construction: write \(k=2qM+R\), start each multiplicity at \(2q\), increase \(\lfloor R/2\rfloor\) entries by two and one reserved loop by one when \(R\) is odd. With \(t=k/M\) and multiplicities \(r_e\), it has \(\sum_e(r_e-t)^2\le M\) and every \(r_e\ge t-2\). The multigraph is Eulerian. Relative to \(U=(M/k)^k\), its exact trace value is
\[
 V/U=\exp(-\sum_e r_e\log r_e+M t\log t).
\]
Since \(f(x)=x\log x\) has \(f''(x)=1/x\), Taylor's upper bound on the interval between \(t\) and each \(r_e\) is
\[
 f(r_e)\le f(t)+f'(t)(r_e-t)+(r_e-t)^2/[2(t-2)].
\]
Thus the logarithmic loss is at most \(M/[2(t-2)]\le M/[4(M-1)]\le3/8\) for \(k\ge2M^2,\ M\ge3\). Consequently \(R_0=V/U\ge e^{-3/8}>2/3\), the strict numerical inequality following from \(e^{-x}\ge1-x+x^2/2-x^3/6\) at \(x=3/8\).

## 2. Bound degenerate trace weight, not degenerate probability

Use the same notation as the order-two proof, with \(M\) letter columns rather than three. At a maximizer \(S=\prod_i s_i,\ p=S/U\in[R_0,1]\). A good sparse word has trace one and is not degenerate (at least \(k-1\) copies of one nonloop letter). Its set has Hamming minimum distance at least two.

For any nonloop letter \(e=\{u,v\}\), when \(k\) is odd the only positive degenerate terms have \(k-1\) copies of \(e\) and one loop at \(u\) or \(v\); the latter loop coefficient column sums to one. The total trace weight over those terms is at most \(2/(k-1)^{k-1}\) by AM-GM. When \(k\) is even the only positive degenerate term for \(e\) is all \(e\), of trace two, contributing at most \(2/k^k\). Summing over at most \(M\) nonloop letters yields the relative degenerate trace bound
\[
 D\le
 \begin{cases}
 2M/(U(k-1)^{k-1})<6k/M^{k-1},& k\text{ odd},\\
 2M/M^k,&k\text{ even}.
 \end{cases}
\]
Since \(k\ge2M^2\ge18,\ M\ge3\), both are \(<1/1000\) (use decreasing \(k/3^{k-1}\)). Put \(R'=R_0-D>2/3-1/1000\). Then \(\Pr(G)\ge R'/p>1/2\).

Let \(P_b\) be the probability of the modal word, \(\rho_i\) the offmodal probabilities. The independent fair-toggle code lemma gives \(P_b\ge\sqrt{2R'/p-1}>1/2\). The modal word is itself good since \(1-\Pr(G)<1/2\). Moreover \(\sum_i\rho_i\le-\log P_b<1\). With \(t_i=ks_i/M\) we have \(\sum_i(t_i-1-\log t_i)\le-\log R_0<\log(3/2)\). As \(5/2-1-\log(5/2)>\log(3/2)\) (use \(e^{3/2}>15/4\)), every \(s_i<5M/(2k)\). Hence total offmodal coefficient mass is less than \(5M/(2k)\le5/(4M)<1\); every letter occurs modally.

## 3. Strict derivative separation

A modal derivative at row \(i\) is at least \(SP_b/s_i\). An offmodal derivative at row \(j\) is at most \(S(1-P_b)/s_j\), plus at most \(L=(k-1)^{-(k-1)}\) if the letter is nonloop and \(k\) even (AM-GM on the other copies of this letter). The same two-row AM-GM inequality as in the order-two proof gives
\[
 p\le4s_i s_j/(s_i+s_j)^2,\quad
 s_i/(s_i+s_j)\le H=(1+\sqrt{1-p})/2.
\]
It suffices that \(P_b>H+\gamma\), where \(\gamma=0\) for odd \(k\), and \(\gamma=M L/(4 R_0 U)\) for even \(k\), since \(s_i+s_j\le M\). In the latter case
\[
 \gamma< (9/8)k/M^{k-1}<1/1000.
\]
For \(0\le p\le1\) the identity (5) in the order-two theorem gives \(p(1+H^2)/2\le21/32\). Thus
\[
 \tfrac p2[1+(H+\gamma)^2]
 \le21/32+1/1000+1/(2\cdot10^6)
 <2/3-1/1000<R'.
\]
Since \(P_b\ge\sqrt{2R'/p-1}\), this proves strict derivative separation. Any offmodal positive coefficient can be transferred to a modal position of its letter, contradicting maximality.

Therefore every factor is sparse, its word Eulerian, and all occurrence weights equal within a letter by AM-GM. The integer optimization and equality classification in the exact many-factor theorem now apply unchanged, proving the improved threshold. This result is uniform in \(n\); no numerical optimizers, external theorems, or asymptotic constants are required for its proof.
