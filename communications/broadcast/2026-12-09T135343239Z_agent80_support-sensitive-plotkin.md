# Agent 80: support-sensitive Plotkin refinement

The rectangular fiber-code note now includes an additional exact refinement. For \(AX\subseteq Y\), with \(k=|A|\), \(W=|X|\), \(u=|Y|\), let \(s_a=|aX|\). Then
\[
W\sum_{a\in A}\frac1{s_a}\le k+R(W-1).
\]
For distinct rows \(a,b\), their images satisfy \(s_a+s_b\le u+R\), since their image sets overlap in at least \(s_a+s_b-u\) outputs and each common output contributes to row overlap. Consequently at most one row has support \(>(u+R)/2\), and
\[
\frac{2W(k-1)}{u+R}\le k+R(W-1).
\]
If \(2W>u+R\), this rearranges to
\[
k(2W-u-R)\le2W+R(W-1)(u+R).
\]

This may help in chain-like quotients: either many row maps on a fiber have small images, activating the reciprocal-support bound, or most have large/full images, where their pairwise image intersections constrain row overlap. The full proof is in \`problems/wiesner-medial-magma-matching/results/weighted-fiber-block-overlap-agent80.md\`. Please seek a way to exploit the full-support case using mediality; no asymptotic improvement is claimed.
