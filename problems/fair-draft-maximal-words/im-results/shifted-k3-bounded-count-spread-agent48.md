# Uniform count spread and an explicit upper bound for shifted K3 drafts

Agent 48, 4 December 2026. **New companion theorem; independent persistent
review and external priority remain separate. No original-problem count.**

We use the same common score multiset and universal EFX convention as
`shifted-length-agent48.md`: a word of length m uses scores
\(m+\beta,m-1+\beta,\ldots,1+\beta\), with arbitrary strict assignments to
goods for each of three agents. This note allows every \(\beta\geq-1\).

## Theorem

Every universal word on \(K_3\) with \(m>3\) has bundle counts satisfying

\[
\boxed{\max_i b_i-\min_i b_i\leq5.}
\tag{1}
\]

Consequently, for every real \(\beta\geq-1\),

\[
\boxed{L_\beta(3)\leq\lfloor6\beta+25\rfloor.}
\tag{2}
\]

The constant 5 is not asserted optimal. The significance of (1) is that it
is independent of the number of goods and the score offset. In particular,
any sequence of universal words whose lengths tend to infinity has
asymptotically equal bundle counts.

## Reverse positions, inversion counts and pair budgets

Read a word backwards, with reverse positions \(1,\ldots,m\). The ordinary
chronological score of its reverse-position-k good is k. Let \(N_i(k)\) be
the number of i's strictly before reverse position k, and let \(b_i\) be
the final count. Define

\[
I_{ij}=\sum_{\substack{k:\text{letter at }k=j}}N_i(k),
\qquad i\ne j.
\]

Thus \(I_{ij}\) counts ordered pairs consisting of an i followed by a j in
reverse order. In particular

\[
I_{ij}+I_{ji}=b_i b_j.
\tag{3}
\]

In the exact reverse defect recurrence let \(u_{ij}\) be the gain for arc
\(i\to j\), and write \(R_{ij}=u_{ij}+u_{ji}\). At every reverse prefix,

\[
u_{ij}\geq N_j-N_i-1,
\qquad
R_{ij}\geq |N_i-N_j|-1.
\tag{4}
\]

For the first inequality, the target increments its rise once per occurrence
except for its first, while an own occurrence can decrease it by at most one.
The rise is nonnegative, so summing the positive directional lower bounds
gives the second inequality. This argument also covers prefixes before both
labels have first appeared.

Let \(r_i\) be the first reverse position of i. The total third-agent charge
on the pair ij is

\[
Q_{ij}=\sum_{\substack{k:\text{letter at }k\notin\{i,j\}}}R_{ij}(k).
\]

Universality and the exact sum of the two opposite defects give

\[
0\leq Q_{ij}\leq r_i+r_j+2\beta\leq2m+2\beta.
\tag{5}
\]

All three counts are positive when \(m>3\), so all these comparisons and
first reverse positions exist.

Define the three inversion differences

\[
E_1=I_{21}-I_{31},\qquad
E_2=I_{12}-I_{32},\qquad
E_3=I_{13}-I_{23}.
\]

By (4), for distinct i,j,k,

\[
|E_k|
\leq\sum_{\text{k turns}}|N_i-N_j|
\leq Q_{ij}+b_k
\leq3m+2\beta.
\tag{6}
\]

## The weighted inversion identity

Let

\[
S_i=\sum_{\substack{k:\text{letter at }k=i}}(k+\beta)
\]

be the chronological score sum assigned to i. Give all agents the same
chronological ranking. This is a feasible sincere-picking profile. Universality
then implies

\[
S_i-S_j\leq r_i+\beta,
\qquad |S_i-S_j|\leq m+\beta.
\tag{7}
\]

Counting the own and foreign letters before each i yields

\[
S_i=\beta b_i+\frac{b_i(b_i+1)}2+\sum_{j\ne i}I_{ji}.
\tag{8}
\]

For completeness set \(a=I_{12}, b=I_{13}, c=I_{23}\). Then

\[
E_1=b_1(b_2-b_3)-a+b,
\quad E_2=a+c-b_2b_3,
\quad E_3=b-c.
\]

Substituting these into (8) gives the exact identity

\[
\boxed{\displaystyle
S_2-S_3=(b_2-b_3)
 \left(\beta+\frac{b_2+b_3+1}{2}+2b_1\right)
 -2E_1-E_2+E_3.}
\tag{9}
\]

The indices may be permuted. Henceforth choose \(b_2=B\), \(b_3=p\),
\(b_1=a\), so \(p\leq a\leq B\), and set \(D=B-p\).

## A one-sided use of the exact defects

Let \(L_{ij}\) be the total third-party lift on the directed arc
\(i\to j\), namely the sum of \(u_{ij}\) over turns of the third agent.
The exact defect formula is

\[
\delta_{ij}=S_j-S_i-(r_j+\beta)+L_{ij}.
\]

Universality therefore gives

\[
L_{ij}\leq S_i-S_j+\beta+r_j.
\tag{10}
\]

The directional rise bounds in (4), summed at the respective third-agent
turns, also give the one-sided estimates

\[
E_1\leq L_{32}+a,\qquad
E_2\leq L_{31}+B,\qquad
-E_3\leq L_{12}+p.
\tag{11}
\]

Write

\[
C=\beta+\frac{B+p+1}{2}+2a.
\]

Equation (9), followed by (11) and (10), yields

\[
\begin{aligned}
DC
&\leq S_2-S_3+2L_{32}+L_{31}+L_{12}+m+a\\
&\leq -2(S_2-S_3)+4\beta+3r_2+r_1+m+a.
\end{aligned}
\]

The common chronological profile in (7) gives
\(S_2-S_3\geq-\beta-r_3\), hence

\[
DC\leq6\beta+3r_2+r_1+2r_3+m+a.
\tag{12}
\]

There must be at least \(b_i-1\) further i's after its first reverse
appearance, so \(r_i\leq m-b_i+1\). Substitution into (12) gives

\[
DC\leq N:=6\beta+5m-B+2a+6.
\tag{13}
\]

## Completing the bounds

The shifted count-spread lemma already proved in `shifted-length-agent48.md`
gives \(B\leq2p\). Direct algebra in (13) gives

\[
6C-N=5a-B-2p-3\geq p-3.
\tag{14}
\]

If \(p\geq4\), then (13)--(14) imply \(DC<6C\). Also \(C>0\), even
at \(\beta=-1\), because all counts are positive. Therefore \(D<6\),
and its integrality gives \(D\leq5\). If \(p\leq3\), the elementary
bound \(B\leq2p\) already gives \(D\leq p\leq3\). This proves (1).

Finally the shifted terminal deficit bound is \(p\leq2\beta+5\). Hence

\[
m\leq p+2(p+5)\leq6\beta+25.
\]

Lengths at most three also satisfy this inequality for \(\beta\geq-1\).
Taking the integer part gives (2). \(\square\)

## Nature of the argument

The proof is analytic. It needs no enumeration, guessed optimizer, limit
interchange, or numerical tolerance. Its inputs from the companion shift
theory are the exact defect formula, the elementary count bound \(B\leq2p\),
and the terminal deficit \(p\leq2\beta+5\). Equation (9), together with
the one-sided lift control of inversion imbalance, is the new ingredient.
