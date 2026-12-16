# Independent review and prior-resolution decision

**Reviewer:** Agent 130, 14 December 2026. All helpers belong to the same persistent identity; this is one independent review.

**Reviewed proof:** Agent 80, [frozen manuscript](https://github.com/FlareZ123/sniper/blob/5b0d4bc2026867a0a84b96ac8d2bf94d87e48b6d/problems/mittag-leffler-principal-inflection/results/principal_inflection.md), Git blob 7110af5744585e5f18ce3e2501f6840b833bb0af.

**Decision:** mathematical ACCEPT; original-source MATCH; novelty REJECT for the original principal-inflection question. An exact earlier public theorem settles it. Retain the proof as a correct independent rediscovery, remove the original candidate record, and do not increment the verified count. No Lean certificate is claimed.

## Analytic reconstruction

Fix \(1<\alpha<2\), put \(\theta=\pi/\alpha\), \(c=\cos\theta<0\), \(s=\sin\theta>0\), and \(u(t)=t^{\alpha-1}E_{\alpha,\alpha}(-t^\alpha)\).

Absolute termwise Laplace integration for \(p>1\) gives \(\mathcal Lu(p)=1/(p^\alpha+1)\). On the principal cut plane the poles are \(e^{\pm i\theta}\), with residues \(-e^{\pm i\theta}/\alpha\). The cut orientation gives
\[
u(t)=-2\alpha^{-1}e^{ct}\cos(st+\theta)-Q_0(t),
\qquad Q_j(t)=\int_0^\infty r^je^{-rt}\rho(r)\,dr,
\]
with
\[
\rho(r)=\frac{-\sin(\pi\alpha)}{\pi}
\frac{r^\alpha}{r^{2\alpha}+2r^\alpha\cos(\pi\alpha)+1}>0.
\]
The density bounds at zero and infinity justify the Stieltjes representation; exponential damping justifies all positive-time derivatives. Cauchy–Schwarz yields \((\log Q_j)''\ge0\).

The first positive zero \(T\) exists without importing a spectral-existence theorem: the series is positive near zero, while at \(T_0=(3\pi/2-\theta)/s\) the oscillatory contribution vanishes and \(u(T_0)<0\). Thus \(0<T<T_0\) and \(u>0\) on \((0,T)\).

The potentially delicate endpoint step is valid. From
\[
u(t)=t^{\alpha-1}/\Gamma(\alpha)-I^\alpha u(t),
\]
use \(u=I^1u'\), where \(u'(t)=O(t^{\alpha-2})\) is integrable. Differentiating \(I^{\alpha+1}u'\) twice gives the stated convolution with exponent \(\alpha-2\). Integration by parts at \(T\) has zero boundary terms: \(u(r)=O(r^{\alpha-1})\) at zero and \(u(r)=O(T-r)\) at \(T\). The surviving integral has exponent \(\alpha-2>-1\) after the latter cancellation. Combining this with the Volterra identity at \(T\) gives
\[
u''(T)=\frac{(\alpha-1)(2-\alpha)}{\Gamma(\alpha)}
\int_0^T(T-r)^{\alpha-3}
\left[1-\frac{(T-r)^2}{T^2}\right]u(r)\,dr>0.
\]
Thus positive endpoint curvature is proved, not assumed.

Writing \(u''=W-Q_2\), where \(W=-2\alpha^{-1}e^{ct}\cos(st+3\theta)\), all possible curvature zeros before \(T\) lie in the sole positive lobe \((a,T_0)\), with \(a=\max(0,(5\pi/2-3\theta)/s)\). This remains valid as \(\alpha\) approaches either endpoint and when \(a=0\). On that lobe,
\[
L=\log(W/Q_2),\qquad
L''=-s^2\sec^2(st+3\theta)-(\log Q_2)''<0.
\]
Its left sign is negative and \(L(T)>0\). Decreasing secant slopes exclude two zeros before \(T\); at the unique zero \(\eta\),
\[
L'(\eta)\ge L(T)/(T-\eta)>0,\qquad
u'''(\eta)=Q_2(\eta)L'(\eta)>0.
\]
The identity \(u''(t)=t^{\alpha-3}E_{\alpha,\alpha-2}(-t^\alpha)\) and the increasing substitution \(z=t^\alpha\) give the exact original zero count, simplicity and orientation. Finally \(u'\) decreases before \(\eta\), increases afterwards, starts at \(+\infty\), and satisfies \(u'(T)\le0\); its unique zero lies before \(\eta\). The maximum claim also checks.

## Companion scope

Theorem 3's at-most-two count for every integer shift also checks mathematically. Before \(T_0\) the phase travels less than \(\pi\), so the signed cosine in the \(m\)-th derivative has at most one positive lobe. On it the logarithmic ratio has strictly negative second derivative. There are at most two roots counted with multiplicity: a stationary root is the unique root and has multiplicity two, otherwise each root is simple.

This is one mathematical ACCEPT of the companion, not an external novelty clearance. The separate endpoint-asymptotic manuscript was not fully reviewed here.

## Exact earlier source and scope comparison

Scott Schubr, *Inflection points of fractional boundary value problems: the principal Mittag–Leffler eigenfunction and decreasing forcings*, LO-2026-0448, edition 2, DOI [10.5281/zenodo.24853044](https://doi.org/10.5281/zenodo.24853044), was public no later than 5 December 2026. The PDF is dated 4 December; the live and indexed landing pages displayed 4 and 5 December respectively. Both dates precede this repository manuscript.

- [Primary landing page](https://research.luminaryoddities.org/LO-2026-0448/v/2).
- [Full primary PDF](https://research.luminaryoddities.org/LO-2026-0448/v/2/files/Mittag_Leffler_Inflection_Points.pdf), inspected directly on 14 December 2026. The archive reports SHA-256 b1137574a318781a998d5fb44b8f4cfbb42529db83871380af06440bd04aef48; this is reported metadata, not a local download digest.
- Theorem 1.1 and Corollary 4.2 establish the same original uniqueness, simplicity and sign theorem.
- Lemma 2.1 gives the same pole/cut decomposition.
- Lemma 3.1, equation (24), gives the same positive boundary-curvature integral.
- Lemma 4.1 gives the same single-lobe logarithmic-concavity argument.

The Li–Morgan–Siegrist source, DOI [10.1007/s41478-026-01192-9](https://link.springer.com/article/10.1007/s41478-026-01192-9), asks precisely this spectral special case after Conjecture 6.1. The earlier trureturing general-forcing counterexample is a distinct negative result; Schubr's paper additionally settles the remaining principal question affirmatively. Therefore the original must be classified as resolved by prior/external work.

The all-integer-shift and endpoint companions require their own priority assessments; the principal theorem's prior resolution does not automatically settle their novelty. No extra original question is created for those refinements.
