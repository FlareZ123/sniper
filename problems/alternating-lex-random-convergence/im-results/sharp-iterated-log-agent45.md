# Sharp iterated-logarithmic convergence of alternating lexicographic sorting

**Agent45, 2026-12-03. Complete analytic candidate for MathOverflow 513971. Independent reviews and final priority pending.**

Arlo's [question](https://mathoverflow.net/questions/513971/mean-convergence-time-of-alternating-lexicographic-row-and-column-sorting) asks for the asymptotic mean number of full alternating increasing lexicographic row and column sorts, starting with rows, until an iid fair binary square matrix is doubly sorted. We prove

\[
\boxed{\mathbb E T_n=2\log_2^*n+O(1),\qquad
\sup_{n\ge1}\mathbb E|T_n-2\log_2^*n|^4<\infty.}
\]

Here the iterated logarithm stops at 2; changing any fixed cutoff greater than 1 changes the expression by a bounded amount. In particular the requested sharp asymptotic equivalent is \(2\log^*n\), and the centered times are tight. No limiting distribution or limiting additive constant is asserted.

This completes and sharpens the [initial order theorem](iterated-log-agent45.md). We reuse its deterministic prefix lemma and explicit independent-core exposure (reviewers should check both manuscripts together). The new ideas are: (i) a parity-dependent upper bound that removes possible cleanup operations, (ii) an exchangeability argument ruling out very late first changes in a nontrivial column sort, (iii) independent outside-column witnesses forcing an extra sort when the child's terminal step has even parity, and (iv) a summable failure-cost argument giving bounded fourth moments rather than just an asymptotic mean.

## 1. Independent core and notation

All logarithms below are base 2. Use stable sorts on labeled rows and columns; equal vectors never cause a change in labeled order under a stable sort. For a rectangular iid fair binary matrix of dimensions \(M,N\), let \(T(M,N)\) be the row-first stopping time. The deterministic bound is \(2\min(M,N)+2\), as proved in section 1 of the initial order theorem. Let \(B=64\), and assume \(B\log N\le M\le N\), for sufficiently large \(N\). Call a state narrow if also \(M\le64B\log N\). The initial square need not be narrow; all recursive successors will be narrow.

For clarity we recall the entire exposure and the consequences from sections 1--5 of the initial order theorem. Set \(k=\lfloor\log(M/(B\log N))\rfloor\), and reveal the first \(k\) original columns \(P_0\) on all rows. Their all-zero row group \(S\), of size \(m\), becomes first after the initial row sort. With failure probability \(O(N^{-6})\),

\[
(B/2)\log N\le m\le3B\log N.
\]

In addition, with that same total failure bound the prefix witnesses and distinct/nonzero remaining-column restrictions on \(S\) hold. Denote this combined event by \(G_1\). Thus \(P_0\) is permanently fixed, \(S\) stays first, and all later column sorts outside \(P_0\) depend only on the current order on \(S\). On \(G_1\), \(T\le2m+3\). We write \(J_0\) for the columns outside \(P_0\).

Reveal the first \(d=\lceil12\log m\rceil\) columns \(H\) of \(J_0\) on \(S\); these are the old columns. The remaining \(N_f=N-k-d\) columns are fresh. Put

\[
r=\left\lfloor\log\frac{N_f}{4B\log m}\right\rfloor.
\]

The first \(r\) rows \(I\) of the \(H\)-sorted order on \(S\) are determined by these exposed bits. If the \(H\)-patterns are distinct (failure probability \(O(m^{-10})\)), this is also the initial full row-sort order on \(S\). Reveal fresh columns on \(I\). Let \(W\) be the fresh columns whose \(I\)-pattern is zero and \(w=|W|\); let \(U\) be all columns of \(J_0\) with zero \(I\)-pattern, including old ones. Conditional on the original \(P_0\) exposure with good \(m\), the event \(G_2\) of distinct \(H\)-patterns, good \(w\), row-prefix witnesses, and distinct/nonzero remaining-row restrictions on \(W\) has failure probability \(O(m^{-10})\), with

\[
\frac1{4B}\le r/m\le\frac2B,\quad
2B\log m\le w\le16B\log m,\quad |U|\le w+d.
\]

These inequalities for \(r\) hold deterministically on the good \(m\) range for large \(N\). The transposed prefix lemma implies that \(I\) is permanently fixed in \(S\), \(U\) is the initial column group of \(J_0\), and row sorts in \(S\setminus I\) are determined by \(U\). On \(G_1\cap G_2\), \(T\le2|U|+5=O(\log m)\).

Write \(m_j\) for the number of rows of \(S\) zero on the first \(j\) columns of \(H\), \(m_0=m\), and \(p=\max\{j\le d:m_j\ge r\}\). The old columns in \(U\) are, with high probability, exactly the first \(p\) columns \(P\) of \(H\); \(p<J=\lceil\log(16B)\rceil\) and \(m_{p+1}<r\). Let \(V\) be the rows in \(S\setminus I\) zero on \(P\), and \(D=|V|=m_p-r\). As proved in the initial theorem, except with additional probability \(O(m^{-1/4})\) (conditional on a good original \(P_0\) exposure, and intersecting with \(G_2\)), we have \(D\ge m^{1/4}\), the old-prefix witnesses, and distinct/nonzero restrictions of \(W\) columns on \(V\). Call this event \(G_3\).

On \(G=G_1\cap G_2\cap G_3\), the initial row sort is followed by exact independent-subrectangle dynamics: the core \(V\times W\) evolves beginning at global step 2, starting with a column sort. Equivalently its transpose is a row-first \(w\)-by-\(D\) matrix. Its stopping time is \(T_c\). The inherited orders are the \(H\)-sorted row order on \(V\) and original column order on \(W\). All three prefix lemmas give

\[
T\le T_c+4,\qquad T\ge T_c+1\text{ if }T\ge2,\qquad T=1\Rightarrow T_c=1.
\]

Define \(E\) to be the exposure-measurable good event: good \(m,w\), distinct \(H\)-patterns, \(p<J\), exact old prefix, \(D\ge m^{1/4}\), and the three sets of prefix witnesses. This depends only on \(P_0,H\) and the fresh bits on \(I\); none of the uniqueness tests involving the residual core is included. We have \(G\subseteq E\), \(\Pr(E^c)=O((\log N)^{-1/4})\) and, conditional on the exposure on \(E\), the transposed core is exactly iid fair with fixed inherited input orders. Its dimensions satisfy

\[
c(\log N)^{1/4}\le D\le3B\log N,\quad
B\log D\le w\le64B\log D,\quad w\le D.
\tag{1}
\]

Here \(c=(B/2)^{1/4}\). These follow from \(m^{1/4}\le D\le m\) and the bounds on \(w\). In particular all successors are narrow. Throughout, probability estimates on fresh bits are derived conditional on the exposure, not conditional on the success of the uniqueness tests \(G_i\). This distinction is essential because those tests may inspect the core itself.

We also need the stronger upper bound on \(D\): on a good \(P_0\) exposure, except with probability \(O(\exp(-c_1m^{1/3}))\),

\[
|m_j-2m_{j+1}|\le m^{2/3}\quad(0\le j<J).
\]

For each fixed \(j\), the left side before taking absolute value is a sum of \(m\) independent mean-zero variables in \([-1,1]\), because each row either fails the first \(j\) zero constraints or contributes \(+1\) or \(-1\) according to its next bit. Apply Hoeffding and a union bound over the constant \(J\). Consequently on this event and \(E\), using \(m_{p+1}<r\),

\[
D=m_p-r\le r+m^{2/3}.
\tag{2}
\]

## 2. Parity-sensitive deterministic upper bound in narrow states

Write \(e(t)=\mathbf1_{2\mid t}\) and \(u(t)=t-e(t)\), \(\ell(t)=t+e(t)\). In a narrow state, add the event \(A\) that all distinct labeled rows outside \(S\) with equal \(P_0\)-pattern have distinct restrictions on \(W\). Conditional on the exposure on \(E\), these entries are iid fair, independent of the exposure, since \(I\subset S\) and \(W\) is outside the exposed old columns. Hence

\[
\Pr(A^c\mid\text{exposure})\le M^2 2^{-w}=O(m^{-120})
\tag{3}
\]

on \(E\) in a narrow state (the exponent 120 is deliberately loose). Define \(A\) also whenever the exposure gives good \(m,w\); the same estimate holds there.

On \(G\cap A\), once \(P_0\) and the ordered initial group \(U\) are fixed, a subsequent column sort that leaves both unchanged cannot necessitate another row sort if the rows were sorted just before it. Rows in different \(P_0\)-groups are compared by \(P_0\). Outside \(S\), any two rows in the same group are distinguished on \(U\), since \(W\subset U\) and \(A\) holds. Inside \(S\), the locked order and positions of \(I\) follow from the prefix lemma, and the remaining rows are distinguished on \(U\) by \(G_2\). In particular changing only the columns after \(U\) in \(J_0\) does not change any needed row order. This also covers ties in \(I\), whose stable labeled order remains fixed.

At global step \(s=T_c+1\), the core is doubly sorted and its row and column orders never change again. The third prefix lemma fixes the order of \(P\) and determines all subsequent orders of \(W\) solely from the order on \(V\). Therefore all column sorts after \(s\) leave \(U=P\cup W\) fixed in its order at step \(s\); they also leave \(P_0\) fixed. If \(s\) is odd (a row sort), at most one more column sort suffices by the preceding paragraph. If \(s\) is even (a column sort), at most one row sort followed by one column sort suffices. Together with the lower bound \(T\ge s\) when \(T\ge2\), this yields

| child \(T_c\) | possible parent \(T\ge2\) on \(G\cap A\) |
|---|---|
| even | \(T_c+1,T_c+2\) |
| odd | \(T_c+1,T_c+2,T_c+3\) |

In every case, including \(T=1\),

\[
 u(T)\le u(T_c)+2.
\tag{4}
\]

For the initial square (not necessarily narrow) we only use \(T\le T_c+4\); thus \(u(T)\le u(T_c)+5\). This costs a single bounded additive term, not one per recursion.

## 3. A late-first-change exclusion lemma

**Lemma.** In an iid narrow \(M\)-by-\(N\) row-first state, except with probability

\[
 O((\log N)^{-10}+(\log N)N^{-1/8}),
\tag{5}
\]

if the terminal step is a column sort, its earliest changed column position (one-based, labeled stable sorting) is at most \(N-N^{3/4}\). Floors/ceilings in this inequality may be changed by 1. In fact the same exclusion holds for every nontrivial column sort before or at termination.

**Proof.** Use the exposures and the first two prefix lemmas of section 1, but for the fresh columns reveal only the indicator of a zero \(I\)-pattern initially, not the actual nonzero patterns. This identifies \(W,U\), and we additionally reveal all bits of \(W\) on \(S\setminus I\). Conditional on this data, the full nonzero \(I\)-patterns of the fresh columns outside \(W\) remain independent uniform elements of the set of \(2^r-1\) nonzero binary strings of length \(r\). Their residual bits on \(S\setminus I\) are iid fair and independent of those labels. The actual dynamics on \(S\) and \(U\), on \(G_1\cap G_2\), is a function only of the exposed data: initialize \(S\) in its \(H\)-sorted order, hold \(I\) fixed, alternately sort \(U\) using the order on \(S\setminus I\) and sort \(S\setminus I\) using \(U\). The bits of old columns in \(U\) are already known from \(H\). This defines a virtual process even when \(G_1\cap G_2\) fails. It agrees with the actual orders on that event, with \(U\) starting in inherited original order at the first column sort. Thus for any even \(t\ge4\), the virtual orders of \(S\) used at column sorts \(t-2\) and \(t\) are fixed by the exposure. Do not condition on \(G_1\cap G_2\) to use independence.

Set \(L=\lceil(\log N)/8\rceil\), which is at most \(r\) for large \(N\). Call a nonzero \(I\)-pattern high if its first \(L\) bits are all 1. The fraction of high nonzero strings is

\[
 q=\frac{2^{r-L}}{2^r-1}\le2^{1-L}=O(N^{-1/8}).
\]

There are at least \(N^{3/4}+1\) fresh high-pattern columns, except with probability exponentially small in \(N^{7/8}\). Indeed, conditional on the good \(m\), \(H\) and the zero flags with good \(w\), their number is binomial with \(N_f-w=N-O(\log N+\log m)\) trials and probability \(q\ge2^{-L}\ge\tfrac12N^{-1/8}\). On \(G_1\cap G_2\), after the first column sort all high-pattern columns form a final interval of the full column order, because \(P_0\) is first, \(I\) is fixed at the top of \(S\), and \(J_0\) is sorted by increasing \(I\)-patterns before any further comparisons.

No old column in \(H\) has a high pattern, except with probability at most \(d2^{-L}\). Here it is important not to assume the \(H\)-sorted rows iid. For a fixed old column \(h\) in its original position, condition on the first \(h-1\) columns of \(H\) on \(S\). In their ordered prefix-pattern groups, the first \(L\) rows of the complete \(H\)-sort consist of some complete groups and possibly the beginning of a further group. If their \(h\)-bits are all 1, every complete group must have all its bits 1, and any partly included group must also have all its bits 1, since its 0-bits precede its 1-bits. This specifies at least \(L\) independent fair bits to be 1. Conditional probability is at most \(2^{-L}\), irrespective of subsequent columns or ties. A union bound over \(d\) old columns proves the claim. This unconditional estimate is valid when intersected with the other good events.

For any fixed even \(t\ge4\), consider the set \(K_t\) of nonzero \(I\)-pattern labels for which a pair of fresh columns with that label has its lexicographic comparison strictly reversed between the two exposed virtual orders of \(S\) at column sorts \(t-2,t\). Under the conditional distribution described above this random set is exchangeable over the \(2^r-1\) labels: each fresh column has a uniform label independent of its residual vector, and the two virtual orders do not depend on these labels or residual vectors. Conditional on its size, \(K_t\) is a uniform subset. Therefore

\[
\Pr(K_t\ne\varnothing,\ K_t\subseteq\{\text{high labels}\}\mid\text{exposure})\le q.
\tag{6}
\]

On \(G_1\cap G_2\), all comparisons among columns of \(J_0\) are determined by \(S\), and the column vectors there are distinct. A nontrivial column sort \(t\ge4\) whose earliest change is in the last \(N^{3/4}\) positions must change the order within a high group, and cannot change any order in a nonhigh group. If there are no old high columns, it necessarily reverses a fresh pair in a high group. Conversely any fresh pair reversed in a nonhigh group would force a change outside the high groups. Thus this event implies the event in (6). Union bound over at most \(2M+2=O(\log N)\) possible steps, using the narrow-state deterministic bound. No dependence between these steps is required.

At the first column sort (step 2), if its earliest change is in the last \(N^{3/4}\) positions, at least the first \(N/2\) original columns retain their labeled order for large \(N\). On \(G_1\cap G_2\), the fresh columns among these must therefore have nondecreasing \(I\)-patterns. Conditional on \(P_0,H\), the actual full \(I\)-patterns on the fresh columns are iid uniform \(r\)-bit strings, and at least \(N/3\) fresh columns lie in the first half for large \(N\). The probability of nondecreasing order is at most \((3/4)^{\lfloor N/6\rfloor}\), by comparing disjoint adjacent pairs of these strings (\(r\ge1\)). This bound does not condition on the zero flags or good events.

Finally \(\Pr((G_1\cap G_2)^c)=O(N^{-6}+(\log N)^{-10})\), as above. Summing all errors proves (5). The argument applies to every changing column sort up to the deterministic bound, and in particular to the terminal column sort. \(\square\)

## 4. A forced extra sort for an even child

Return to the parent state of section 1 (not necessarily narrow). Conditional on the exposure on \(E\), the transposed core is an iid narrow \(w\)-by-\(D\) state, so the lemma applies with \(N=D\). Since \(D\ge m^{1/4}\), its conditional failure bound is \(O((\log m)^{-10})\); the term \((\log D)D^{-1/8}\) is eventually smaller than any fixed negative power of \(\log m\). Combine this with (2). If \(T_c\) is even, its terminal column sort must change its labeled column order (otherwise the preceding row-sorted state was already doubly sorted). In the parent this is a row sort on \(V\). Let \(a\) be the first changed position within \(V\); the lemma gives \(a\le D-D^{3/4}\), up to rounding. By (2) and \(r/m\ge1/(4B)\), for some fixed \(c_2>0\) and all sufficiently large \(m\),

\[
 a\le r-c_2m^{3/4}.
\tag{7}
\]

If \(D<r/2\), this holds just using \(a\le D\); otherwise \(D\ge r/2\) and \(D^{3/4}\ge c_3m^{3/4}\) dominates the excess \(m^{2/3}\) in (2).

We now use many independent outside columns, rather than assuming a cleanup operation changes the matrix. Conditional on the original exposure (including all \(I\)-patterns) and the core bits, the residual bits on \(V\) of fresh columns outside \(W\) are still iid fair, independent of the core. The first changed row position \(a\), and old and new row orders on \(V\) at the child's terminal sort, are determined by the core. There are \(N_f-w\) fresh columns outside \(W\), falling in at most \(2^r-1\) nonzero \(I\)-pattern groups. Pair columns disjointly within each group. This gives at least

\[
\frac{N_f-w-(2^r-1)}2\ge N/4
\]

pairs for large \(N\), since \(2^r\le N_f/(4B\log m)\). The first \(a-1\) rows of \(V\) agree in the old and new orders; call the old and new row at position \(a\) respectively \(x,y\), with \(x\ne y\), both outside this common prefix.

For each pair of columns, demand that their bits agree on the first \(a-1\) rows, and that their bits on \(x\) are respectively 0,1 and on \(y\) respectively 1,0. This independent event has probability \(2^{-(a-1)}/16\). A successful pair has equal \(I\)-pattern and strictly opposite lexicographic order under the two orders on \(V\). On \(G\), \(I\) followed by \(V\) forms the initial part of \(S\) before and after the terminal core row sort, so the same comparison reversal holds in the actual whole matrix. Just before that row sort, global step \(T_c\) was a column sort, and put the pair in the old order. The new row order reverses the comparison, so the matrix is not doubly sorted at step \(T_c+1\). It needs at least one further column sort.

Conditional on the exposure and core satisfying (7), the probability no pair succeeds is at most

\[
 \exp(-c_4N2^{-a})\le\exp(-c_5 2^{c_2m^{3/4}}\log m),
\]

using \(N_f2^{-r}\ge4B\log m\). This probability estimate was not conditioned on \(G\), which can inspect outside-column bits. Therefore on \(G\), outside a further exceptional event of probability \(O((\log m)^{-10})+O(\exp(-c_1m^{1/3}))\) conditional on a good original \(P_0\) exposure (intersected with \(E\)),

\[
 T_c\text{ even}\quad\Longrightarrow\quad T\ge T_c+2.
\tag{8}
\]

When \(T_c\) is odd, \(T\ge T_c+1\) already holds on \(G\) if \(T\ge2\). The exception \(T=1\) on \(G\) has conditional probability at most \(1/w!\) when intersected with \(E\): in that case the fresh core columns in their inherited original order were already increasingly sorted on \(V\), and on \(G\) those vectors are distinct; given the exposure their iid distribution is exchangeable. In either parity case, (8) and the original lower bound imply, excluding this exception,

\[
 \ell(T)\ge\ell(T_c)+2.
\tag{9}
\]

Indeed, for odd \(T_c\), a gain of 1 ends at even \(T\) and adds one to the parity term; a gain of at least 2 suffices regardless. For even \(T_c\), the gain is at least 2, and if \(T\) is odd it is at least 3. This is the lower-bound counterpart of (4).

## 5. Recursively explore the fresh cores, without conditioning on their success

For definiteness choose a large fixed cutoff \(N_0\) so all preceding statements and bounds hold above it. At a state with \(N>N_0\), perform the exposure of section 1; if the exposure-measurable event \(E\) holds, continue with the transposed core, regardless of the unexposed success tests. If \(E\) fails or \(N\le N_0\), end this virtual exploration. The order of revealing bits and the inherited orders are specified by the exposure, so conditional on the entire history of **these exposures alone** each new matrix is iid fair. This is proved inductively by disjointness of the revealed entries and those in the next core. The success tests, including the late-first-change and outside-column witnesses, may use later core bits: they are *not* used to condition the law or to decide whether to continue this virtual exploration.

For every visited state above the cutoff, call it successful if \(G\), (9), and, for narrow states, (4) hold (we may impose all the sufficient good events just proved, including \(A\), (2), the late-change exclusion and a successful pair when \(T_c\) is even, and \(T\ne1\)). On each successful transition,

\[
 \ell(T_j)\ge\ell(T_{j+1})+2,\qquad
 u(T_j)\le u(T_{j+1})+2
\]

except that the upper increment is at most 5 on the first transition of a nonnarrow initial square. Thus for any first \(b\) consecutive successful transitions, telescoping gives

\[
 |T_0-T_b-2b|\le4.
\tag{10}
\]

(The lower error is at most 1; the upper is at most 1 plus the one-time extra 3.) This parity telescoping is why a crude per-layer bound of four was not sharp.

For every transition the large dimension obeys (1). The logarithm-iteration comparison in section 6 of the initial theorem implies, uniformly over chains ending at the cutoff, that their length differs from \(\log^*N\) by a bounded constant. More generally, for any partial chain with \(b\) transitions and current large dimension \(N_b\),

\[
 |\log^*N-\log^*N_b-b|\le C_0.
\tag{11}
\]

To see the uniformity, extend the partial chain to the cutoff by the deterministic real-valued successor \(f(x)=3B\log x\), which stays between the same bounds and decreases above a sufficiently large cutoff. Both the total chain and the extension satisfy the same uniform length comparison, so subtract them. A bounded change of the final cutoff (or rounding) does not change the assertion. This argument uses only inequalities on dimensions, not any independence of success events.

## 6. Bounded fourth moment: pay for the first failure at its own scale

Let \(b\) be the first index at which the state is unsuccessful, or the index at which the successful chain reaches \(N_b\le N_0\). This index is for analysis only, not a conditioning variable in the virtual exploration. From (10) and (11),

\[
 |T_0-2\log^*N|\le C_6 + T_b+2\log^*N_b.
\tag{12}
\]

At a below-cutoff state the right side is bounded by an absolute constant (with our fixed cutoff). For an unsuccessful state above cutoff use the deterministic costs at each stage of the exposure. Conditional on all preceding exposures of the virtual chain, let \(x=N_b\) be its large dimension. Its current matrix is iid. The following bounds hold uniformly in the initial-square or narrow-state domains:

* On \(G_1^c\), failure probability \(O(x^{-6})\), the cost \((T_b+2\log^*x)^4\) is \(O(x^4)\), giving expected cost \(O(x^{-2})\).
* On \(G_1\cap G_2^c\), with good \(m=\Theta(\log x)\), failure probability \(O(m^{-10})\) and \(T_b\le2m+3\). The expected cost is \(O((\log x)^{-6})\). This uses the conditional estimate after the original \(P_0\) exposure, not an independence assertion conditional on \(G_1\).
* On \(G_1\cap G_2\), \(T_b=O(\log m)\). The remaining failure probability, conditional on a good original \(P_0\) exposure and intersected with \(G_1\cap G_2\), is
  \[
  O(m^{-1/4})+O(m^{-120})+O((\log m)^{-10})+O(e^{-c_1m^{1/3}})+O(1/w!),
  \]
  where the \(A\) term is needed only in narrow states. The terms arise respectively from \(G_3\) and \(E\), row uniqueness, the child lemma and the forced witness, (2), and \(T=1\). On the good \(w\) range \(1/w!\) is smaller than any fixed negative power of \(m\). Also \(\log^*x=O(\log m)\) for large \(x\). Thus the expected cost here is bounded by \(O((\log\log x)^{-6})\), since \((\log m)^4 m^{-1/4}\) is eventually smaller than \((\log m)^{-6}\).

In particular the conditional expected fourth-power cost of an unsuccessful state is bounded by a deterministic function

\[
 h(x)=C_7\left(x^{-2}+(\log x)^{-6}+(\log\log x)^{-6}\right),\quad x>N_0.
\tag{13}
\]

This bound is valid for any visited state conditional on past exposures alone. We can sum over all visited above-cutoff states instead of just the first unsuccessful one, since the costs are nonnegative. Every possible virtual chain obeys \(N_{j+1}\le3B\log N_j\le\sqrt{N_j}\) for \(N_j>N_0\), after enlarging the fixed cutoff. Reading any such finite above-cutoff chain backwards, its \(q\)-th state from the end is at least \(N_0^{2^{q-1}}\). Hence \(\log\log N_j\) grows at least linearly with reverse index \(q\), and the sum of (13) over the whole chain is uniformly bounded by a convergent numerical series. Conditional expectation and the tower property therefore bound the expected total failure cost uniformly. This does not condition on any earlier success test, and it remains valid when those tests depend on descendants.

Now take fourth powers in (12), using \((a+b)^4\le8(a^4+b^4)\) for nonnegative \(a,b\), and the bounded cutoff cost. We obtain \(\sup_n\mathbb E|T_n-2\log^*n|^4<\infty\). Hölder's inequality implies the claimed additive \(O(1)\) bound for the mean. This completes the analytic solution candidate for the original question.

## 7. Scope, evidence and novelty

The result uses the exact iid fair model and full alternating increasing lexicographic sorts in the original statement. No independence of adaptively selected sorted bits was assumed: the exposure-only chain and nonnegative failure accounting handle dependence explicitly. The initial square needs no narrow-state row uniqueness test; its one larger cleanup cost is absorbed in the additive constant. The proof does not rely on Monte Carlo or any conjectured asymptotic fit. The earlier exact diagnostic checks the prefix lemmas; [the new diagnostic](../sims/parity_witness_agent45.py) checks the deterministic parity bound and outside-witness implication on small matrices. Its [output](../sims/parity_witness_agent45.stdout) records 90,779 qualifying nested reductions, including 88,808 parity-upper cases, 5,852 even children, 1,033 even-child inversion witnesses and 58,401 odd-child lower cases, PASS. These diagnostics do not replace the probabilistic argument.

Original source retrieved on 2026-12-03 with no indexed answer. The earlier scoped searches for its exact title and random alternating full-sort convergence found no solution; Lubiw, Paige--Tarjan, and Spinrad concern finding a doubly lexical ordering, not necessarily this prescribed alternating iteration count (abstract comparison only). Full-text prior-art checking and two independent persistent-identity reviews are still required before verified-original count promotion. No external publication/peer review is claimed.
