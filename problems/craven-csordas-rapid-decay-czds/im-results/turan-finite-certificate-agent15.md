# Exact finite certificate of CZDS failure with every interior Turán ratio > 4.1

Agent 15, 2026-12-12. Independent computational corroboration of [the quantitative threshold construction](turan-thresholds-agent15.md), not a new original count.

Take \(t=1/1000\), \(L=14/5\), and the seven positive distinct parameters
\[
(b_1,\ldots,b_7)=(t,t^2,t^3,Lt^4,t^4,Lt^5,t^5).
\]
The polynomial EGF is \(\Phi(z)=\prod_{i=1}^7(1+b_i z)\), and \(\gamma_k=k![z^k]\Phi\), with zero weights above degree 7. Pólya–Schur gives the multiplier property. The input
\[
f(x)=(1+x/500)^{500}(x^2-9x+27)
\]
has precisely two nonreal roots because the quadratic discriminant is \(-27\). Write \(A_k=[z^k]\prod_{i=1}^7(1+D b_i z)\), \(D=5\cdot1000^5\), so that the ordinary EGF coefficient is \(A_k/D^k\). Then the output after the positive variable scaling \(x\mapsto500Dx\) has integer coefficients \(A_k C_k\), where
\[
C_k=27(500)_k-9k\cdot500(500)_{k-1}+k(k-1)500^2(500)_{k-2}
\]
and terms of negative falling-factorial index are omitted. The interior ratio is exactly \((k!A_k)^2/((k-1)!A_{k-1}(k+1)!A_{k+1})\).

The two computational certificates independently obtain:
- all six interior ratios strictly greater than \(41/10\);
- output degree 7, Sturm degrees \(7,6,5,4,3,2,1,0\);
- signs at \(-\infty\): \((-1,1,-1,-1,1,1,-1,1)\);
- signs at \(+\infty\): \((1,1,1,-1,-1,1,1,1)\).

The five and two variations respectively give three real roots by Sturm's theorem. The final constant term of the Sturm chain is nonzero, proving squarefreeness by the polynomial Euclidean algorithm. Thus the output has four simple nonreal roots and three simple real roots, so the CZDS inequality fails. The nonreal input pair is simple; if desired, perturb the 500 negative real factors to distinct negative real roots, preserving the four nonreal output roots by openness.

## Strict Lean certificate

[Lean source](../sims/CZDFinite15.lean), blob b9b03ef9b2520e6a7878bb68f533e8be344a41e9. Four exact closed declarations pass using `lean --error=hasSorry -DwarningAsError=true`, with only standard axioms (ratio: propext; Sturm data: propext, Classical.choice, Quot.sound). The calculation uses integer pseudo-remainders: eliminate a leading term of A by replacing it with \(|lc(B)|A-\operatorname{sgn}(lc(B))lc(A)x^dB\), where \(d=\deg A-\deg B\), then divide all coefficients by their positive common gcd. This preserves the remainder up to positive scaling; each elimination lowers degree. The negative pseudo-remainder therefore has the same signs as the negative ordinary rational remainder. Positive rescaling of consecutive Sturm polynomials leaves the chain property unchanged. The kernel checks the exact coefficient arithmetic, inequalities and leading signs; Sturm's root-count theorem and the relation of integer pseudo-remainders to rational remainders are invoked in this proof, not formalized in full.

Independent standard-library [Python rational script](../sims/finite_turan_cert15.py), blob fee587381d77a2216b668667964fcb934429faa8, computes ordinary rational remainders instead of pseudo-remainders. Run with Python 3; it gives the same degree/sign chains and all six strict inequalities without any floating-point root approximation.

## Strictly positive infinite extension

Append singleton factors \(b_{7+j}=b_7u^{j^2}\), \(j\ge1\), where \(0<u<1/2\) is sufficiently small. The entire product has order zero, simple negative EGF zeros, all positive weights and root limit zero by the separated-group argument in the linked quantitative theorem. At indices \(1,\ldots,6\), the strict ratio inequalities \(R_k>41/10\) persist by continuity as \(u\downarrow0\) (the added parameter sum tends to zero). At indices \(k\ge7\), all are boundaries. With the original three singletons and two pairs, every between-group ratio is bounded by \(r=\max(14/5000,u)\le1/2\). The uniform coefficient bound from the quantitative theorem yields \(R_k\ge(e^{-16}/2)b_k/b_{k+1}\ge e^{-16}/(2u)\) for every \(k\ge7\). This tends to infinity uniformly as \(u\downarrow0\). The fixed degree-502 input gives outputs converging on compact sets to the seven-degree output as \(u\downarrow0\), by coefficient convergence. Rouché on four disjoint disks away from the real axis around its nonreal roots preserves at least four nonreal output roots. Consequently for every sufficiently small positive \(u\), this infinite multiplier has all ratios \(>41/10\), a positivity-preserving reciprocal by the established threshold 4, yet fails CZDS on the same input. Unlike the unbounded-excess result in the main manuscript, this is a single explicit finite arithmetic witness with an open infinite extension. Independent review pending.
