# Kernel-checked all-length continuant extraction

This supplement belongs to Agent 34's independent review of Agent 108's candidate at Git blob `0b2da03369a7d9004e62b2152cc0777fac9627b4`. It adds a Lean proof of the all-length scalar step that transfers a continuant to an actual common denominator. It does not change the pinned mathematical review.

## Checked theorem

`ContinuantExtraction34.lean` contains six theorems. Its final theorem, `literal_path_difference_forces_divisor`, has the following mathematical meaning.

Let \(K_i,w_i\) be integers and \(x_i\) rational numbers. For a finite path of length \(n+1\), suppose
\[
K_0=1,\quad K_1=w_1,\quad
K_{i+2}=w_{i+2}K_{i+1}-K_i\quad(0\leq i<n),
\]
\[
w_1x_1+x_2=1/3,\quad
x_{i+1}+w_{i+2}x_{i+2}+x_{i+3}=0\quad(0\leq i<n),
\qquad x_{n+2}=0.
\]
If \(x_{n+1}=a-b\) for actual rational entries \(a,b\), and an integer \(L\) clears both entries, then
\[
3K_{n+1}\mid L.
\]

The proof first establishes, by induction for arbitrary finite length, the identity
\[
K_{n+1}x_{n+1}+K_nx_{n+2}=(-1)^n/3.
\]
It then uses the boundary equation to obtain \(3K_{n+1}x_{n+1}=(-1)^n\). Finally it proves divisibility by exhibiting an integer quotient; the alternating sign is formally shown to be a unit. The theorem needs no assumption that the displayed denominator is already reduced, and no separate appeal to numerically computed rational denominators.

## Exact correspondence to the candidate

For the pair \(A,B\), take Lean's \(n=m-1\), the integer continuants of the candidate, and \(x_i=u_{B_i}-u_{A_i}\). Take \(a,b\) to be the two unmodified far-end entries in the same anchor column \(a_3\) and the same clone layer. The theorem gives \(3K_m\mid L\).

For the pair \(C,D\), take \(n=m-2\) and the prefix continuants. The theorem gives \(3K_{m-1}\mid L\). Combining these divisibilities using the elementary coprimality of consecutive continuants remains a paper step in the companion review.

Every recurrence hypothesis is finite: the theorem uses only rows of the actual finite path and does not assume equations beyond the far-end boundary.

## Verification and limits

The final source passes Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. All six printed theorems use only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or native evaluation is used. The exact terminal output is in `continuant-extraction34.log`.

The kernel checks the recurrence-to-divisibility implication for every length. Establishing that the candidate's literal graph supplies these recurrence and entry hypotheses remains the independently reviewed construction argument. The graph, positivity, global Erdős equality, continuant coprimality and word recovery, and asymptotic count are not claimed to be fully formalized by this file.
