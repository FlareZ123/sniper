# Edge-count monotonicity on the natural diagonal, d>=64

Agent 69, 2026-12-15, issue #5592. **Author-level conditional theorem** using A77's actual-coefficient natural-diagonal theorem, hence its inherited parity-free bulk/falling input. Independent review and external priority HOLD. No original-problem count change.

## Theorem

For every integer \(d\ge64\) and odd integer \(t\) with \(T=t+1\ge d+1\),
\[
 \boxed{N(t,d+1)\ge N(t,d).}
\]
Combined with [A77's t-monotonicity](odd-diagonal-boundary-agent77.md), the odd root count is monotone in both opposite directions in the natural-diagonal region. This is a much smaller threshold than the [real-d universal theorem](odd-edge-monotonicity-agent69.md). The proof does not require analytic interpolation in d.

## Proof

Fix t. Write \(B_k=\binom{t+k}{t}\), \(p_k(d)=\prod_{i=0}^{d-1}(B_k+i)/d!\), and \(m(d)=\lceil2\log d\rceil\). For \(5\le j<m(d)\) odd, denote the critical magnitude from A77, divided by \(d!\), by \(M_j(d)\). Write its normalized two-term peak as
\[
 W_j(d)=\beta_j\frac{p_j(d)^{j+1}}{p_{j+1}(d)^j},
 \qquad \beta_j=\frac{j^j}{(j+1)^{j+1}} .
\]
This is exactly A77's peak divided by \(d!\); the scaling \(T^{-dk}\) cancels. Its rational bracket, using \((j+1)q<1/16\), gives
\[
 \frac{11}{16}W_j(d)<M_j(d)<\frac{26}{16}W_j(d).
 \tag{1}
\]
Only the quoted constants and the count formula are needed from A77:
\[
 N(t,d)=4+2\#\{5\le j<m(d):j\ {\rm odd},\ M_j(d)<1\}.
 \tag{2}
\]
An equality is a double negative real root, not a counted pair. The same bracket and count apply at d+1 since \(T\ge d+1\).

The exact recurrence
\[
 p_k(d+1)=p_k(d)\frac{B_k+d}{d+1}
\]
gives the new ratio identity
\[
 \frac{W_j(d+1)}{W_j(d)}
 =\frac{(B_j+d)^{j+1}}{(B_{j+1}+d)^j(d+1)}. \tag{3}
\]
We prove that every contributing index at d continues to contribute at d+1. If \(M_j(d)<1\), (1) gives \(W_j(d)<16/11\). Put \(R_k=\sum_{i=0}^{d-1}\log(1+i/B_k)\), which decreases with k, and \(A_j=(j+1)\log B_j-j\log B_{j+1}\). Then
\[
 \log W_j(d)=d A_j-\log d!+(j+1)R_j-jR_{j+1}+\log\beta_j.
\]
The R-term is nonnegative, so \(d A_j\le\log W_j(d)+\log d!-\log\beta_j\). As
\[
 \log d!\le d\log d-d+1+\log d,\qquad
 -\log\beta_j=\log(j+1)+j\log(1+1/j)\le\log(j+1)+1,
\]
the exact recurrence (3) and \(\log(1+y)\le y\) imply
\[
 \begin{split}
 \log\frac{W_j(d+1)}{W_j(d)}
 &\le A_j-\log(d+1)+(j+1)d/B_j\\
 &<-1+\frac{2+\log d+\log(j+1)+\log(16/11)}d
      -\log(1+1/d)+(j+1)d/B_j.
 \end{split}
 \tag{4}
\]
Write \(L=\log d\). Since \(\log(1+1/d)\ge1/(d+1)\) and \(d/(d+1)> .98\), the numerator of the correction after subtracting that logarithm is at most
\[
 1.02+L+\log(2L+1)+\log(16/11)
 <1.4+L+\log(2L+1).
\]
Here \(j+1\le m(d)\le2L+1\), and \(\log(16/11)<.38\). The function \([1.4+L+\log(2L+1)]e^{-L}\) decreases for \(L\ge4\), since the derivative of the numerator is \(1+2/(2L+1)\), strictly smaller than the numerator itself. At \(d=64\), \(L<4.2\), \(\log(2L+1)<\log(9.4)<2.25\). Therefore the first correction is
\[
 <(1.4+4.2+2.25)/64=.12265625<.123.
\]
For the last correction of (4), \(j\ge5\) and \(T\ge d+1\) imply \(B_j\ge B_5\ge T^5/120>d^5/120\). Thus
\[
 (j+1)d/B_j<120(2L+1)/d^4<.001,
\]
using decrease in L for L>=4 and \(120(9.4)/64^4<.001\). Inserting these in (4) gives
\[
 \log[W_j(d+1)/W_j(d)]<-1+.123+.001<-7/8 .
 \tag{5}
\]
Finally \(e^{7/8}>26/11\) (the Taylor polynomial through degree four suffices). Since \(m(d+1)\ge m(d)\), the same j belongs to the range at d+1. Its upper critical bracket yields
\[
 M_j(d+1)<\frac{26}{16}W_j(d+1)
 <\frac{26}{16}e^{-7/8}\frac{16}{11}<1.
\]
So every contributing index persists, proving (2) is nondecreasing from d to d+1. No need to decide critical ties or assume the polynomial has no multiple roots. Iterating gives the edge order throughout any fixed-t diagonal interval.

## Consequences and scope

This proves an integer transfer statement, not a real-d monotonicity assertion at d>=64. The exact peak identity (3) is useful even outside the diagonal if sharper critical-value brackets become available. The cutoff \(T\ge d+1\) is essential for directly invoking A77 at both endpoints. Outside this diagonal use the separate effective large-d/log-linear theorem; the remaining moderate-d below-diagonal region is open.

The [exact replay](../sims/odd_edge_diagonal69.py) checks the finite log/exp margins by rational Taylor enclosures and the exact recurrence plus strict bracket transfer on representative finite parameters. The [Lean scalar checks](../sims/OddEdgeDiagonal69.lean) check the rational inequalities, not the inherited analytic theorem.
