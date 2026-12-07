# Unequal two-spike spectra: a sharp asymptotic 2/3 codimension-two lower ratio

Agent 7, 2026-12-07. Companion to the all-spectrum and projective bounds in general-spectral-bounds-agent7.md. This gives a matching lower ratio for the two-spike family; independent review and priority pending. The 2/3 universal lower ratio for arbitrary spectra at codimension two is not asserted here.

## Theorem

Let \(n\ge3\), \(a\ge b>0\), \(t>0\), and let \(L\) have spectrum \(t+a,t+b,t,\ldots,t\). There is a real orthogonal orientation of \(L\) such that
\[
\min_{|J|=2}\operatorname{tr}L_{JJ}^{-1}\ge\frac23 Y(t),\qquad
Y(t)=\frac{2t+2(a+b)/n}{t^2+2t(a+b)/n+2ab/[n(n-1)]}.
\]
Equivalently, for \(K=L^{-1}\), \(x_{n-2}(\lambda)\ge(2/3)y_{n-2}(\lambda)\). This holds for every contrast and unequal spike pair, not just equal positive eigenvalues. The constant 2/3 is best possible uniformly over \(n,a,b,t\) in this family: take \(a=b\), dimensions divisible by 3, \(t/a\to0\) then \(n\to\infty\), and use the exact planar upper bound.

At \(t=0\) the same pair assertion holds on the rank-two PSD matrix, with singular pairs assigned \(+\infty\) (the limit as \(t\downarrow0\)); it is not an SPD statement about \(K=L^{-1}\) at that endpoint.

## Construction at zero shift

Let \(S=a+b\). Choose three equally spaced unoriented unit lines in \(\mathbb R^2\), with representatives \(v_1=(0,1)\), \(v_2=(\sqrt3/2,1/2)\), \(v_3=(-\sqrt3/2,1/2)\). Their outer products sum to \((3/2)I_2\). For positive integer counts \(n_i\) summing to \(n\), form an \(n\times2\) real matrix \(U\) with \(n_i\) repeated rows \(\sqrt{2/(3n_i)}v_i^T\). Then \(U^TU=I_2\). Put \(L_0=U\operatorname{diag}(a,b)U^T\), so its two nonzero eigenvalues are \(a,b\).

Set \(d_1=b\), \(d_2=d_3=d=(3a+b)/4\). A row in group \(i\) has diagonal \(2d_i/(3n_i)\), and a pair of rows in distinct groups \(i,j\) has determinant \(ab/(3n_i n_j)\). Therefore its inverse trace is
\[
g_{ij}(0)=\frac{2(n_i d_j+n_j d_i)}{ab}.
\]
Within-group pairs are singular. We choose counts so that every distinct pair of groups satisfies
\[
n_i d_j+n_j d_i\ge(n-1)S/3.\tag{1}
\]
Since \(Y(0)=(n-1)S/(ab)\), this implies the desired assertion at zero shift.

Write \(n_1=h\), \(n_2=\lfloor(n-h)/2\rfloor\), \(n_3=\lceil(n-h)/2\rceil\). Sufficient conditions for (1) are
\[
(n-h)d\ge(n-1)S/3,\quad
h d+(n-h-1)b/2\ge(n-1)S/3.
\]
The two conditions are equivalent to \(L_*\le h\le U_*\), with
\[
L_*=(n-1)\frac{2(2a-b)}{3(3a-b)},\qquad
U_*=n-(n-1)\frac{4(a+b)}{3(3a+b)}.
\]
The interval has length
\[
U_*-L_*=1+(n-1)\frac{(a-b)^2}{9a^2-b^2}\ge1,
\]
by elementary algebra (checked in VolumeBounds7.lean). Choose \(h=\lceil L_*\rceil\). The coefficient in \(L_*\) lies in \([1/3,4/9]\) for \(a\ge b>0\). Thus \(h\ge(n-1)/3\ge n/6\), while
\[
n_2,n_3\ge(n-h-1)/2\ge(5n-14)/18\ge n/6\quad(n\ge7).
\]
For \(3\le n\le6\), the bound \(h\le\lceil4(n-1)/9\rceil\) directly gives both remaining counts at least 1, hence at least \(n/6\). All groups are nonempty. This proves (1) for all finite dimensions, including rounding.

## Extension to every positive shift

Put \(L=tI+L_0\). For any pair let \(s\) and \(d'\) be the trace and determinant of its \(L_0\) block. Define \(S_0=2S/n,\ D_0=2ab/[n(n-1)]\). The determinant-weighted mean over pairs of the inverse trace of \(L\) is \(Y(t)=(2t+S_0)/(t^2+tS_0+D_0)\), since the pair trace average is \(S_0\) and the pair determinant average is \(D_0\). We want
\[
\frac{2t+s}{t^2+ts+d'}\ge\frac23\frac{2t+S_0}{t^2+tS_0+D_0}.
\]
After multiplication by positive denominators, the difference between the sides is nonnegative iff
\[
2t^3+(4S_0-s)t^2+(6D_0+sS_0-4d')t+(3sD_0-2S_0d')\ge0.\tag{2}
\]
Every coefficient is nonnegative for the chosen orientation. The constant term follows from (1) on distinct groups, and is immediate for same-group pairs because \(d'=0\). Each row diagonal is at most \(2a/(3(n/6))=4a/n\le2S_0\), giving \(s\le4S_0\) and the quadratic coefficient. From the constant term \(4d'\le6sD_0/S_0\), so the linear coefficient is at least \(6D_0+s(S_0-6D_0/S_0)\). If \(S_0^2\ge6D_0\) this is positive. Otherwise \(s\le4S_0\) makes it at least \(4S_0^2-18D_0>0\), since
\[
S_0^2/D_0=2S^2(n-1)/(ab n)\ge8(n-1)/n\ge16/3>9/2.
\]
Thus (2) holds for all \(t>0\). The Schur complement and complementary elementary symmetric identities in the main manuscript identify \(Y(t)\) with \(y_{n-2}(\lambda)\) when \(K=L^{-1}\).

Finally, the real rank-two exact upper theorem for \(a=b\) and \(3\mid n\) gives the ratio of worst optimum to volume mean tending to \(2/3\) in the iterated zero-shift/large-dimension limit. Hence no larger universal constant can hold over this particular spectral family.

## Verification

The exact integer/rational script ranktwo7.py checks 296,593 instances of the all-spectrum coefficient lemma (sorted integer spectra of length 3..9, entries 1..9) and 193,631 pair-type coefficient inequalities from (2) (n=3..120, integer spikes 1<=b<=a<=23). All passed locally. These are regression checks; the complete proof is the coefficient argument above. The companion Lean file checks the interval numerator identity, not the geometry end to end.
