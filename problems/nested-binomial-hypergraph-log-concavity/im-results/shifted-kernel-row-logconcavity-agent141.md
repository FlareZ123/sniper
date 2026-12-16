# A uniform row-log-concavity bound for the even-shift kernel (Agent 141)

**Status: established intermediate lemma; the full shifted log-concavity problem remains open.** This strengthens the positivity-only kernel analysis in \`im-results/shifted-positive-agent11.md\`. It does not assert that a sum of the kernel rows is log-concave.

## Setup and exact recurrence

Fix even \(t\ge4\) and \(d\ge3\). Put \(c=d-1\), \(E=tc\), \(D=E+t=td\), and \(m=\min\{n\ge t:\binom nt\ge c\}\). Let \(H_i=[z^i]h_{d-1}(z)\).

The established recurrence (Agent 11, equation (R)) is
\[
d h_{d,k}=\sum_{i+j=k}H_iK(i,j),\qquad
K(i,j)=\binom{i+t}{t-j}\binom{E-i}{j}-c(-1)^j\binom tj.
\]
The preceding support theorem gives \(H_i>0\) exactly on \(m-t\le i\le E-m\). Thus, on this range, \(A=i+t\), \(B=E-i\) satisfy \(A,B\ge m\) and \(A+B=D\).

Set
\[
R_j=\frac{\binom{i+t}{t-j}\binom{E-i}{j}}{\binom tj}
=\frac{(A)_{t-j}(B)_j}{t!},
\]
where \((x)_r=x(x-1)\cdots(x-r+1)\). Then
\[
K(i,j)=\binom tj(R_j-c(-1)^j),\qquad
\frac{R_{j+1}}{R_j}=\frac{B-j}{A-t+j+1}.
\]
In particular, \(R_j\) is log-concave in \(j\).

## Theorem: every relevant kernel row is log-concave

For every even \(t\ge4\), every \(d\ge3\), and every \(i\) in the support interval of \(H\), the sequence
\[
(K(i,0),K(i,1),\ldots,K(i,t))
\]
is nonnegative and log-concave.

Nonnegativity follows from the earlier comparison \(R_j\ge\binom{\min(A,B)}t\ge\binom mt\ge c\): for even \(j\), \(K(i,j)=\binom tj(R_j-c)\ge0\); for odd \(j\), it is \(\binom tj(R_j+c)>0\).

The ratio formula gives the exact identities
\[
R_j^2-R_{j-1}R_{j+1}
=\frac{(E+1)R_j^2}{(i+j+1)(E-i-j+1)}
\]
and
\[
2R_j+R_{j-1}+R_{j+1}
=\frac{(E+1)(E+2)R_j}{(i+j+1)(E-i-j+1)}.
\]
At odd \(j\), the correction has the favorable sign:
\[
(R_j+c)^2-(R_{j-1}-c)(R_{j+1}-c)
=(R_j^2-R_{j-1}R_{j+1})+
c(2R_j+R_{j-1}+R_{j+1})>0.
\]
At an even interior index \(j\), it is enough to prove
\[
R_j\ge c(E+2). \tag{*}
\]
Indeed,
\[
(R_j-c)^2-(R_{j-1}+c)(R_{j+1}+c)
=\frac{(E+1)R_j}{(i+j+1)(E-i-j+1)}
\bigl(R_j-c(E+2)\bigr)\ge0.
\]
Multiplication by the log-concave sequence \(\binom tj\) preserves log-concavity, proving the theorem.

### Proof of (*)

Let \(q=\binom mt\ge c\), \(x=m-t+1\ge2\), and \(D=td\). For fixed \(j\), the function
\[
A\longmapsto (A)_{t-j}(D-A)_j
\]
has concave logarithm on \([m,D-m]\), so its minimum is at an endpoint. By symmetry \(j\leftrightarrow t-j\), for even \(j\) it suffices to bound
\[
R_j\ge qQ_j,\qquad Q_j=\frac{(D-m)_j}{(m-t+j)_j}.
\]
For \(2\le l<t/2\),
\[
\frac{Q_{l+1}}{Q_l}=\frac{D-m-l}{m-t+l+1}\ge1,
\]
because \(m\le D/2\). This last bound follows from \(m\le t+d-2\) and
\[
t+d-2\le td/2\quad\Longleftrightarrow\quad(t-2)(d-2)\ge0.
\]
Hence \(Q_j\ge Q_2\) for even \(2\le j\le t-2\). Direct simplification yields
\[
Q_2\ge E+2
\quad\Longleftrightarrow\quad
(E+1)(E-x(x+3))\ge0.
\]

If \(x=2\), then \(m=t+1\). The bound \(E\ge10\) holds for \(t\ge6\), or for \(t=4,c\ge3\). The sole remaining case is \((t,d)=(4,3)\): \(m=5\), \(q=5\), \(E=8\), \(Q_2=7\), and \(qQ_2=35\ge20=c(E+2)\).

If \(x\ge3\), minimality of \(m\) gives
\[
c>\binom{m-1}{t}=\binom{t+x-2}{x-2}\ge\binom{x+2}{4}.
\]
Therefore
\[
E=tc\ge4\binom{x+2}{4}
=\frac{x(x-1)(x+1)(x+2)}6
\ge x(x+3),
\]
where the last inequality is equivalent to \((x-1)(x+1)(x+2)\ge6(x+3)\), valid for \(x\ge3\). This proves \(Q_2\ge E+2\), and hence (*), in every case.

## Scope and remaining obstruction

The recurrence now has **nonnegative log-concave rows**: each summand \(H_iK(i,k-i)\) is a shift of a log-concave row. This is stronger than positivity and supplies the explicit margin \(R_j-c(E+2)\) at every even interior kernel index.

It does **not** by itself imply log-concavity of \(h_d\): a sum of shifted log-concave sequences need not be log-concave. The remaining obligation is a cross-row estimate for the diagonal sum \(\sum_iH_iK(i,k-i)\). A finite check also shows that the naive pairwise cross-term inequality is not universally true; the next proof must control aggregate cross-row terms rather than assume each pair is positive.

## Reproducibility and formal checking

- \`sims/shifted-kernel-row-check-agent141.py\` uses exact \`Fraction\` arithmetic to check the row inequalities and (*) for 702 parameter pairs (\(t=4,6,\ldots,20\), \(d=3,\ldots,80\)), covering 4,377,436 exact row inequalities. This is corroboration, not the proof.
- \`sims/ShiftedKernel141.lean\` is checked by Lean 4.36.0-rc2 with \`--trust=0\`. It proves the exact integer identities obtained after clearing denominators in the even- and odd-index gaps, and their nonnegativity consequences. The combinatorial lower bound (*) is proved above, not claimed formalized in Lean.

## Next step

Prove an aggregate cross-row estimate for the diagonal sum, ideally by combining the quantitative row gap with the recurrence's symmetric support. Test and prove a suitable two-row/telescoping inequality; do not infer it from ordinary TP2 or row log-concavity alone.
