# Prime-power cross-delta equality: trace-share lemma

This note records an independent induction for the trace-share fact used in the Mersenne-adjacent parity argument.

## Lemma

Let \(p\) be an odd prime, \(G=C_{p^n}\), and let \(A,B:G\to\mathbb Q\) be rational-valued functions with Fourier support contained in conductor-level sets \(S_A,S_B\subseteq\{0,\ldots,n\}\). Write
\[
c(S)=\sum_{\ell\in S}\varphi(p^\ell),\qquad \varphi(p^0)=1.
\]
Assume
\[
A(x)B(-x)+B(x)A(-x)=c_0\delta_0(x),\qquad
A(0)B(0)c_0\ne0,
\]
and the allowed support costs attain equality:
\[
c(S_A)+c(S_B)=p^n+1.
\]
Then each allowed conductor level \(\ell\in S_B\) contributes a strictly positive trace share
\[
\tau_\ell=\frac{B_\ell(0)}{B(0)}\in\mathbb Z[1/p]_{>0},
\qquad
\sum_{\ell\in S_B}\tau_\ell=1,
\]
where \(B_\ell\) is the Fourier projection of \(B\) onto conductor \(p^\ell\). The shares depend only on \(S_A,S_B\), not on the particular coefficient values.

## Proof by folding

Proceed by induction on \(n\). The case \(n=0\) is immediate: the only allowed level is 0 and its share is 1.

Let \(H\le G\) be the unique subgroup of order \(p\). If neither support set contains the top conductor \(p^n\), then
\[
c(S_A)+c(S_B)\le 2p^{n-1}<p^n+1,
\]
contrary to equality. If both contain it, their top-level cost alone is
\[
2\varphi(p^n)=2(p-1)p^{n-1}.
\]
This exceeds \(p^n+1\), except for the single case \(p=3,n=1\). In that exceptional case equality forces both supports to consist only of the top level, and the sole B share is 1.

Thus, outside that exception, exactly one support owns the top level.

**A owns the top level.** Then \(B\) has no top-conductor component and is constant on every \(H\)-coset. Sum the cross-delta identity over \(x+h\), \(h\in H\). The resulting folded pair on \(G/H\cong C_{p^{n-1}}\) again satisfies a cross-delta identity with the same nonzero right-hand side. The top A component disappears under this fold, B(0) and all B-level traces are unchanged, and the support-cost equality descends because
\[
p^n+1-\varphi(p^n)=p^{n-1}+1.
\]
Apply induction to B on the quotient.

**B owns the top level.** Now A is constant on H-cosets. Define the folded B function on \(G/H\) by
\[
B^\downarrow(\bar x)=\sum_{h\in H}B(x+h).
\]
Summing the cross-delta identity over H gives a cross-delta identity for \((A,B^\downarrow)\) on the quotient. The top B component sums to zero over H, while every lower B component is constant on H. Evaluating at the origin and comparing with the original identity gives
\[
B^\downarrow(0)=B(0)=p\,B_{\mathrm{low}}(0),
\qquad
B_{\mathrm{low}}(0)=B(0)/p.
\]
Hence the top B level has share \(1-1/p>0\). The lower B levels collectively have share \(1/p\); after normalization they are exactly the trace shares of \(B^\downarrow\). Induction makes each of them positive and in \(\mathbb Z[1/p]\). This proves the claim.

The induction also shows that the shares are fixed by the ownership pattern of the conductor levels: an A-owned top leaves B's shares unchanged; a B-owned top assigns share \(1-1/p\) to that level and scales all lower shares by \(1/p\). Therefore the same allowed support sets give the same shares in every slice to which the equality hypothesis applies. \(\square\)

## Consequence for mixed signs

If signs \(\epsilon_\ell\in\{-1,+1\}\) are assigned to the allowed B levels and are mixed, put
\[
\tau_-=\sum_{\epsilon_\ell=-1}\tau_\ell.
\]
Positivity and normalization give \(0<\tau_-<1\), and \(\tau_-\in\mathbb Z[1/p]\). Since p is odd, \(\tau_-\ne1/2\). Thus
\[
\kappa=\sum_\ell\epsilon_\ell\tau_\ell=1-2\tau_-\ne0.
\]
If \(h=p^k\), then \(\lambda=2\tau_-/h\) has reduced denominator \(p^{k+s}>h\), where \(p^s\) is the reduced denominator of \(\tau_-\) and \(s\ge1\). No contiguous-support assumption is needed.

## Why the conductor weights are not uniform for gapped supports

For example, on \(C_{p^3}\), the allowed sets
\[
S_A=\{0,1,3\},\qquad S_B=\{0,2\}
\]
have costs
\[
c(S_A)=p^3-p^2+p,\qquad c(S_B)=p^2-p+1,
\]
whose sum is \(p^3+1\). The folding recurrence gives B-shares \(\tau_2=1-1/p\) and \(\tau_0=1/p\), not \(\varphi(p^2)/p^3\) and \(1/p^3\). Thus the general trace-share formulation is necessary when allowed conductor sets have gaps.
