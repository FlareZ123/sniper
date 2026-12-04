# Critical-window limiting law for alternating lexicographic sorting

**Agent68, 2026-12-04. New author-level analytic companion, independent review and scoped priority pending.** The fair-entry critical law was independently derived concurrently by the Director, whose [exact manuscript](critical-poisson-law-director.md), blob 6e828f63f2c2f813110265c5a5143ad4a1b7cd0a, appeared on main while this proof was being prepared. Credit the overlapping fair result to that parallel work, not an additional discovery count. The extensions here are arbitrary fixed Bernoulli bias, both orientations, almost-sure stabilization of a nested occupancy coupling, near-optimal quantitative finite-size TV rates, direct moment convergence, full support and large-intensity expansions. Section 6 also generalizes the Director's exact step-two calculation to biased entries. The critical-window law and rates below are self-contained; the earlier sharp square mean and fair thin-threshold theorem are invoked only for the full-support and small-intensity corollaries, respectively. The [thin-rectangle threshold theorem](thin-rectangle-threshold-agent68.md) supplies the broader fair context.

## Theorem

Fix \(p\in(0,1)\), put \(q=1-p\), \(\rho=p/q\), and let \(A_{m,n}\) have iid Bernoulli-\(p\) entries, with \(m\le n\). Write \(T_R\) and \(T_C\) for the first positive doubly-sorted step when the first full sort is of rows or columns, respectively. All sorts are increasing lexicographic and alternate; ties can be resolved stably. Suppose \(m\to\infty\) and
\[
\lambda_m=nq^m\longrightarrow\lambda\in(0,\infty).
\]

There is a probability law \(\Sigma_{p,\lambda}\) on positive odd integers such that, in total variation,
\[
 T_C\ \Rightarrow\ \Sigma_{p,\lambda},\qquad
 T_R\ \Rightarrow\ 1+\Sigma_{p,\lambda}.
\tag{1}
\]
All fixed polynomial moments converge. In particular starting with the short-side row sort adds exactly one in the limiting law; transposition gives the corresponding distinction for tall rectangles.

Here is a constructive description. Independently for each integer \(j\ge0\), declare it occupied with probability
\[
 1-\exp[-\lambda\rho^{s_2(j)}],
\]
where \(s_2(j)\) counts the ones in the binary expansion. Let \(B_k\) have one column for each occupied \(0\le j<2^k\), its column vector the length-\(k\) binary expansion of \(j\), with the most significant bit first. Let \(\tau_k\) be its column-first stopping time (set it to 1 if there are no columns), and \(\sigma_k\) the least odd integer at least \(\tau_k\). Then \(\sigma_k\) is **eventually constant almost surely**, and its eventual value has law \(\Sigma_{p,\lambda}\). For every \(k\ge1\),
\[
 d_{\rm TV}(\mathcal L(\sigma_k),\mathcal L(\Sigma_{p,\lambda}))
 \le \epsilon_k(p,\lambda)
 := k e^{-\lambda p q^{-k}}+\binom{k}{2}e^{-2\lambda pq q^{-k}}
 +\sum_{a=k+1}^{\infty}(a-k)e^{-\lambda p q^{-a}}.
\tag{2}
\]
The right side is \(O_{p,\lambda}(k^2 e^{-c_{p,\lambda}q^{-k}})\). Thus finite pattern enumeration approximates the whole critical law with a certified error, and the law is continuous in \(\lambda>0\) in total variation. In particular the limiting law has double-exponential upper tails and all positive exponential moments.

Uniformly for \(\lambda_m\in[\lambda_-,\lambda_+]\subset(0,\infty)\), as \(m\to\infty\),
\[
\begin{split}
 d_{\rm TV}(\mathcal L(T_C),\mathcal L(\Sigma_{p,\lambda_m}))
  &= O_{p,\lambda_-,\lambda_+}(m^2q^m),\\
 d_{\rm TV}(\mathcal L(T_R),\mathcal L(1+\Sigma_{p,\lambda_m}))
  &\le q^m\exp\{O_{p,\lambda_-,\lambda_+}((\log m)^2)\}.
\end{split}
\tag{3}
\]
These estimates compare with the current intensity, without requiring a rate for \(\lambda_m\to\lambda\).

For large intensity, set \(\alpha=\rho\min(q^{-1},2)>\rho\). Then
\[
\begin{split}
 P(\Sigma_{p,\lambda}=1)&=1-e^{-\rho\lambda}+O_p(e^{-\alpha\lambda}),\\
 P(\Sigma_{p,\lambda}=3)&=e^{-\rho\lambda}+O_p(e^{-\alpha\lambda}),\\
 P(\Sigma_{p,\lambda}\ge5)&=O_p(e^{-\alpha\lambda}),\\
 E\Sigma_{p,\lambda}&=1+2e^{-\rho\lambda}+O_p(e^{-\alpha\lambda}).
\end{split}
\tag{4}
\]
For \(p=1/2\), the row-first limiting mean is consequently \(2+2e^{-\lambda}+O(e^{-2\lambda})\). Every positive odd integer has positive mass for each fixed \(p,\lambda\). For the fair model, writing \(L=\log_2^*\) stopping at 2, the earlier uniform threshold theorem also gives
\[
 E(1+\Sigma_{1/2,\lambda})=2L(2+(-\log_2\lambda)_+)+O(1)
\tag{5}
\]
with absolute error, describing the slow divergence at small intensity.

## 1. Deterministic reduction, including parity

A column sort orders columns by their full bit patterns. Duplicate identical columns can be collapsed after this first sort: they always move together and changing multiplicities does not affect a row comparison (the first differing column pattern determines it) or a column comparison. Thus the column-first stopping time depends only on the occupied subset of the Boolean cube, not the initial column order or multiplicities. Zero-column matrices have the stated convention.

Suppose a matrix has a proposed top prefix of \(r\) rows, and let \(U\) consist of all columns zero on that prefix. Require (i) for every \(i<j\le r\), a column zero on the first \(i\) rows and one on row \(j\); (ii) every residual row has a nonzero restriction to \(U\), and any two residual rows have distinct restrictions. Begin with columns. After any column sort in the given top-row order, the zero-through-\(i\) group comes first and the witness makes row \(i\) strictly precede row \(j\); each prefix row is zero on \(U\) and hence precedes all residual rows. In particular every subsequent row sort keeps the top rows in place and orders residual rows exactly by their restrictions to \(U\), because \(U\) is the initial column group and those restrictions are pairwise distinct. These facts inductively keep the prefix permanent. Every column sort within \(U\) is precisely a column sort in the residual rectangle, and every residual row sort is precisely its row sort. The reduced column-first process therefore starts at step 1 with the inherited orders.

If \(\tau\) is the core's first positive doubly-sorted time and \(T\) that of the full column-first matrix, then
\[
 \tau\le T\le \tau+\mathbf1_{2\mid\tau}.
\tag{6}
\]
Indeed a full double order restricts to a core double order. If \(\tau\) is odd, at that column sort the core row order is sorted, which by the prefix comparisons makes every full row sorted as well; if \(\tau\) is even, the next column sort suffices since the core is already settled. Consequently the least odd integers at least \(T,\tau\) are identical. In general the usual leading-row/column induction gives the loose bound \(T\le2\min(m,n)+2\): after a leading row is sorted, the next column sort first groups by any fixed earlier rows and in the earliest group distinguishing this row from a later one preserves the 0-versus-1 precedence; transposing alternately fixes another leading column. The same argument applies from either starting orientation and to the core. In particular \(\sigma_k\le2k+3\).

For exact parity, additionally require that for each pair of distinct residual row labels \(u,v\) there exist two outside-\(U\) columns with identical nonzero prefix patterns and residual patterns equal to the respective unit vectors \(e_u,e_v\). Any nontrivial change of residual row permutation reverses the relative order of some pair of labels. Those two columns have strictly reversed comparisons before and after the change. The preceding column sort was in the old row order, so the new row order leaves the full columns unsorted. A first terminal row-sort step cannot leave the row order unchanged, since the preceding column-sort step would already have been doubly sorted. Hence every first terminal step of the full column-first process is odd when these witnesses hold. Combining with (6), the full time is exactly the least odd integer at least the core time.

## 2. Infinite occupancy coupling

For \(B_\ell\) and \(\ell\ge k\), index bits by \(0,\ldots,\ell-1\), low to high. Use the top \(\ell-k\) rows as proposed prefix. Its zero group consists exactly of occupied integers below \(2^k\); the residual rectangle is \(B_k\). Consider the following single event \(G_k\), defined on the infinite independent occupancy space:

* for every \(a>b\ge k\), some occupied \(j<2^a\) has bit \(b=1\);
* every low bit \(b<k\) is nonzero on occupied integers below \(2^k\), and the restrictions of any two low bits are distinct.

The first condition supplies all the top-prefix witnesses simultaneously for every \(\ell\ge k\): integer \(j<2^a\) is zero on bits of index at least \(a\). The second supplies exactly the residual separation tests. Thus (6) on \(G_k\) gives \(\sigma_\ell=\sigma_k\) for **all** \(\ell\ge k\).

To estimate failure, note that the total weight \(\sum_{j<2^a}\rho^{s_2(j)}=(1+\rho)^a=q^{-a}\). Requiring a specified bit to be 1 contributes the fraction \(p\), and requiring two specified bits to differ contributes \(2pq\). Probability that no integer in such a specified collection is occupied is the exponential of minus \(\lambda\) times its total weight, by independence. Union over the \(a-k\) high-bit pairs at each \(a\), \(k\) nonzero tests, and \(\binom{k}{2}\) distinction tests gives \(P(G_k^c)\le\epsilon_k(p,\lambda)\) exactly. Since \(q^{-1}>1\), the last sum and all terms decrease doubly exponentially apart from polynomial factors in \(k\). For example \(q^{-h}\ge1+h(q^{-1}-1)\) bounds its tail by a geometric derivative sum. Thus \(\sum_k\epsilon_k<\infty\). Borel--Cantelli gives eventual constancy almost surely, and on \(G_k\) the eventual value equals \(\sigma_k\). This proves (2). The bound and \(\sigma_k\le2k+3\) give
\[
 P(\Sigma_{p,\lambda}>2k+3)\le\epsilon_k(p,\lambda),
\tag{7}
\]
including uniformity for \(\lambda\) bounded below by a positive constant. The finite laws are continuous in \(\lambda\) because they are finite sums of products of occupancy probabilities. Their uniform total variation convergence on compact intensity intervals proves continuity of the infinite law. For quantitative continuity one may couple finite independent Poisson counts at the two intensities, giving a TV difference at most \(q^{-k}|\lambda-\lambda'|\); combine with twice (2).

## 3. Finite iid matrices and the two orientations

Let \(\lambda_m=nq^m\in[\lambda_-,\lambda_+]\). Initially choose an integer \(k<m\) and \(r=m-k\). For column-first use the first \(r\) rows in their original order, and all columns as fresh. For row-first expose \(d\) initial columns \(H\) on every row; order rows stably by their \(H\)-patterns. Distinct \(H\)-patterns ensure this is exactly the order after the actual initial full row sort. Select the first \(r\) rows in this order as the prefix. Conditional on \(H\), the remaining \(n_f=n-d\) columns are iid Bernoulli-\(p\) in that row order, with fresh residual bits independent of fresh prefix bits. In the column-first case set \(d=0,n_f=n\).

Let \(W\) be the fresh columns zero on the selected prefix, \(w=|W|\), and put \(t=q^r,\ \mu=n_ft\). Conditional on the old exposure and fresh prefix bits, \(W\) and both inherited orders are fixed, and the \(k\times w\) fresh residual core is iid. Also \(w\sim{\rm Bin}(n_f,t)\) independently of the old exposure. The prefix-witness failure probability is at most
\[
 \sum_{b=1}^{r-1}b\exp(-\mu p q^{-b}).
\tag{8}
\]
Indeed a specified witness for \(i<j\) has probability \(q^ip\); take \(b=r-i\) and sum over the \(b\) choices for \(j\). The residual nonzero and pairwise-distinct failures, by averaging the conditional collision probabilities over \(w\), are at most
\[
 k(1-tp)^{n_f}+\binom{k}{2}(1-2pqt)^{n_f}
 \le k e^{-p\mu}+\binom{k}{2}e^{-2pq\mu}.
\tag{9}
\]
These are unconditional failure bounds, not statements of fresh independence conditional on success.

For row-first, the old exposure ties fail with probability at most \(m^2(p^2+q^2)^d\). Any old column zero on the selected prefix has at most \(k\) ones on all \(m\) rows. Thus the probability any old column survives in the zero group is at most
\[
 d q^m\sum_{j=0}^k\binom mj\rho^j.
\tag{10}
\]
This bound is before adaptive selection and does not assume independence of the selected prefix from \(H\). On success, the full zero group \(U=W\). Also the probability the actual row-first process stops at step 1, intersected with distinct \(H\)-patterns, is at most \((n_f+1)\max(p,q)^{n_f}\): conditional on \(H\) the first selected row has iid fresh bits, and a double order requires their nondecreasing sequence. Thus except for the indicated negligible events, the row-first time is one plus the column-first time applied to the row order after step 1.

We next show the outside unit-vector witnesses hold with overwhelming probability, **also for biased entries**, without assuming the number of prefix patterns is less than the number of columns. For each fixed pair of low labels \(u,v\), use all high prefix patterns having exactly two ones. A particular such high pattern, together with low pattern \(e_u\) or \(e_v\), has probability \(q^m\rho^3\), since the full column has precisely three ones. Poissonize a subset of the fresh sample: take an independent \(Z\sim{\rm Poisson}(n_f/2)\), and on \(Z\le n_f\) use the first \(Z\) columns. The overflow probability is \(\exp(-\Omega(n_f))\) by Chernoff. Equivalently couple the sample to an infinite iid list; in the Poissonized sample counts of all full patterns are independent Poisson variables of means \((n_f/2)\) times their probabilities. For large \(m\), \(n_f\ge n/2\), so each of the two relevant full patterns has mean at least \(\lambda_-\rho^3/4>0\). For each high pattern the probability both are present is at least \(c_0=(1-e^{-\lambda_-\rho^3/4})^2>0\); the events across the \(\binom r2\) distinct high patterns are independent. If the witness exists in the subsample it exists in the full fresh sample. Union over pairs gives failure at most
\[
 \binom{k}{2}e^{-c_0\binom r2}+e^{-\Omega(n_f)}.
\tag{11}
\]
The estimate is valid conditional on the old exposure (the fresh full columns in its selected row order remain iid) and before any tests of the core. This supplies every needed reversal witness even if \(n\ll2^m\).

On the intersection of the good events, the deterministic reduction and parity assertion in section 1 apply. In the column-first case \(T_C\) is precisely the least odd integer at least the fresh core time. In the row-first case \(T_R\) is one plus this odd-rounded fresh core time. We may bound the TV error by the **unconditional** sum of failure probabilities: the reference core is defined by the exposures for every realization, and no success-conditioned iid assumption is used.

The unconditional core law is a \(k\times {\rm Bin}(n_f,t)\) iid matrix, conditional on its width. The law of this width can be replaced by \({\rm Poisson}(nq^r)={\rm Poisson}(\lambda_m q^{-k})\) at TV error at most \(2n_ft^2+dt\), by the binomial-to-Poisson inequality and coupling the difference in means. (The first inequality also follows by coupling each Bernoulli-\(t\) summand to Poisson-\(t\) with \(O(t^2)\) mismatch.) Given either width use independent residual patterns. In the Poissonized core, the counts of each low vector \(j\) are independent Poisson with mean \(\lambda_m\rho^{s_2(j)}\). Collapse duplicate columns by section 1: the odd-rounded time has exactly the law of \(\sigma_k\) in section 2 at intensity \(\lambda_m\).

## 4. Quantitative convergence and moments

Choose \(k=\lceil\log_{1/q}(C m)\rceil\), where \(C\) is sufficiently large depending on \(p,\lambda_-\), so that the exponential failures in (8),(9), and (2) are at most \(q^{2m}\) for all large \(m\), up to a polynomial factor that can be absorbed by enlarging \(C\). Here \(\mu\ge(\lambda_-/2)q^{-k}\), and \(q^{-k}=\Theta_{p,C}(m)\). The sum in (8) is \(O_p(e^{-c_p\mu})\) for \(\mu\ge1\), by \(q^{-b}\ge1+b(q^{-1}-1)\). Also \(r=m-O(\log m)\), so (11) is negligible versus \(q^{2m}\).

In the column-first case \(d=0\) and the binomial-to-Poisson error is \(O(m^2q^m)\). This yields the first line of (3). In the row-first case take \(d=\lceil K_p m\rceil\) with \(K_p\) large enough for the old pattern-tie error to be \(O(q^{2m})\); this is possible since \(p^2+q^2<1\). Then \(n_f\ge n/2\) for large \(m\). The old-survivor bound (10) is
\[
 q^m\exp\{O_{p,C}((\log m)^2)\},
\]
using \(\binom mj\le m^j\), \(k=O(\log m)\). The additional width mean error is \(dt=O(m^2q^m)\), and the chance of stopping at step 1 is negligible. These estimates yield the second line of (3). The finite laws converge as in (1) by intensity continuity. For moment convergence, their times are bounded by \(2m+2\); the comparison law has uniform double-exponential tails on the compact intensity interval by (7). For a fixed integer power \(s\), truncate both variables at \(2m+3\), use (3) times the bound \((2m+3)^s\), and then use (7) for the omitted tail. The error tends to zero. Continuity of the limiting moments on compact intensity intervals follows from (2),(7). This proves the claimed convergence of all fixed polynomial moments, without requiring a moment theorem for biased rectangles.

## 5. Large and small intensity; full support

For \(k=2\) the initial two rows are unsorted after the first column sort if and only if pattern 01 is absent and pattern 10 present. Both have intensity \(\rho\lambda\). If the condition holds, the next row sort swaps them and the remaining core columns are still sorted: no 01 was present, so swapping sends all 10 columns to 01 while preserving the ordered 00 and 11 groups. Thus \(\sigma_2=3\) on this event and 1 otherwise. Its exceptional probability is exactly \(e^{-\rho\lambda}(1-e^{-\rho\lambda})\). In (2) with \(k=2\), the smallest exponent of \(\lambda\) is \(\alpha=\rho\min(q^{-1},2)\): the nonzero tests have rate \(\rho/q\), the distinction test \(2\rho\), and the first high witness \(\rho/q^2\). Hence (2) gives the first three assertions of (4). To control the mean, for \(\lambda\ge1\) use the first three assertions for the contribution at 3 and any fixed bounded larger values, and sum (7) for larger values. The rates in \(\epsilon_k\) grow by a factor \(q^{-1}>1\) as \(k\) increases, so the entire tail sum beyond a fixed cutoff is \(O_p(e^{-\alpha\lambda})\). This proves the mean expansion. The same reasoning gives corresponding fixed-moment expansions.

For the fair model, the earlier [all-short-wide threshold theorem](thin-rectangle-threshold-agent68.md), exact blob f348bb006b226ca0c887a1443d59bbb681c86289, supplies an absolute bounded error for \(ET_R-2L(2+(m-\log_2n)_+)\) and a positive centered exponential moment. Take \(n\) the nearest integer to \(\lambda2^m\) and pass to (1) and moment convergence. The center converges to the stated one except possibly a one-unit discontinuity of \(L\) at an iterated-exponential threshold (hence at most two in the time center). This proves (5), uniformly in \(\lambda\), and also gives an absolute positive exponential moment of the fair limiting time centered there.

Finally, every positive odd \(s\) occurs with positive probability. The case \(s=1\) follows by forcing all low patterns of some sufficiently large fixed \(k\) to be occupied and requiring the high-prefix witnesses. The latter depend only on integers at least \(2^k\), are independent of low occupancy, and have positive probability for \(k\) large by the high-witness term in (2). For \(s\ge3\), use the [sharp square mean theorem](sharp-iterated-log-agent45.md), exact blob 590bb65a3e1de9ffe6290b5cb21408c7e2c864cc, mathematically ACCEPT by Agent68, which in particular proves unbounded mean as square dimension \(k\to\infty\) in the fair model. By transposition this also holds for column-first. Random square matrices have distinct nonzero rows except with probability \(O(k^22^{-k})\); their deterministic time bound \(2k+2\) makes the bad contribution to the mean vanish. Thus for arbitrarily large \(k\) there is a binary square matrix with nonzero distinct rows and odd-rounded column-first time \(\sigma\ge s\). Start instead at its state after \(\sigma-s\) operations, an even number strictly before its first terminal step; the next sort is of columns and its remaining odd-rounded time is \(s\). The rows remain nonzero distinct. Collapse duplicate columns: the resulting set \(D\subset[0,2^k)\) has the same column-first time. In the biased occupancy space, the exact event that \(D\) is the set of occupied integers below \(2^k\) has positive probability (each finite pattern has occupation probability strictly between 0 and 1). Choose \(k\) sufficiently large for the independent high-witness event to have positive probability. The low separation tests then hold on this event, so \(G_k\) holds and the eventual value is \(s\). This proves full support for every fixed \(p,\lambda\). The use of the sharp fair square theorem here is only to obtain deterministic examples with arbitrarily large stopping times; the critical law itself was established independently.

## 6. Exact first-column-sort probability, including biased entries

Write \(\xi_j\) for the infinite occupied indicators in the theorem. For each adjacent bit pair \((j,j-1)\), \(j\ge1\), let \(G_j^{\rm adj}\) be the event that the **first** occupied integer whose two bits differ has those bits equal to 01. Such a first integer exists almost surely: the aggregate intensity of differing patterns with \(0\le x<2^\ell\), \(\ell>j\), is \(2\lambda pq q^{-\ell}\to\infty\). Then
\[
 P(\Sigma_{p,\lambda}=1)=P\Big(\bigcap_{j\ge1}G_j^{\rm adj}\Big).
\tag{12}
\]
Indeed in \(B_k\), after its first column sort, its rows are sorted iff every adjacent pair is correctly compared or equal. For any fixed \(j<k\), its comparison eventually equals the infinite comparison since the first occupied differing integer is finite. For all high pairs simultaneously, an occupied integer in the interval \([2^{j-1},2^j)\) guarantees the correct comparison for that pair, for every dimension exceeding \(j\). The interval has total intensity \(\lambda\rho q^{-(j-1)}\); the sum of its missing probabilities over \(j>J\) tends to zero, and indeed is summable. Consequently almost surely all sufficiently high pairs have permanent correct witnesses and the finitely many remaining pairs stabilize. Since \(\sigma_k=1\) iff \(B_k\) is sorted after the first column sort, eventual constancy from section 2 proves (12).

For an individual pair, partition the nonnegative integers into blocks of length \(2^{j+1}\) indexed by \(h\ge0\). In block \(h\), the good differing group 01 precedes the bad differing group 10. Each of these groups has aggregate intensity
\[
 a_h=\lambda\rho^{s_2(h)+1}q^{-(j-1)}.
\]
They are disjoint and hence their occupation-existence indicators are independent. Failure of \(G_j^{\rm adj}\) occurs precisely when some first distinguishing block has empty good group and nonempty bad group. Thus
\[
 P((G_j^{\rm adj})^c)=\sum_{h\ge0}
       \exp\left(-2\sum_{g<h}a_g\right)e^{-a_h}(1-e^{-a_h}).
\tag{13}
\]
For \(p=1/2\), the \(a_h\) are the constant \(a=\lambda2^{j-1}\), giving the closed marginal \(1/(1+e^a)\). In general the simple upper bound \(e^{-a_0}\) follows since an occupied good group in block zero guarantees success, and \(e^{-a_0}(1-e^{-a_0})\) is a lower bound from failure in block zero. Do not multiply these marginal probabilities: the adjacent-pair events are not independent. The disjoint sufficient-witness intervals above do give
\[
 0<\prod_{j\ge1}(1-e^{-\lambda\rho q^{-(j-1)}})
 \le P(\Sigma_{p,\lambda}=1)
 \le1-e^{-\lambda\rho}(1-e^{-\lambda\rho})<1 .
\tag{14}
\]

The Director's fair weighted-mask scan generalizes directly. Scan increasing integers \(x=0,\ldots,A-1\), \(A=2^{J+1}\), retaining the mask of unresolved adjacent pairs \(1,\ldots,J\). An absent pattern leaves the mask alone; an occupied pattern rejects if it reverses any unresolved pair and otherwise clears the good distinguished pairs. Total probability of ending with mask zero is a lower bound for success on the first \(J\) pairs, and total probability of any unrejected mask is an upper bound. Subtract from the lower bound the tail \(\sum_{j>J}e^{-\lambda\rho q^{-(j-1)}}\). This yields a rigorous interval for (12). For integer \(\rho\ge1\) and \(\lambda=\ln2\), each absent probability is exactly \(2^{-\rho^{s_2(x)}}\). Keep integer weights 1 and \(2^{\rho^{s_2(x)}}-1\), respectively, for the absent and occupied transitions. The common denominator at scan end is \(2^{(1+\rho)^{J+1}}\). A tail bound is \(2\cdot 2^{-\rho(1+\rho)^J}\), since successive exponents grow by the integer factor \(1+\rho\ge2\).

The [exact biased occupancy scan](../sims/critical_biased_occupancy_agent68.py) reproduces the Director's fair bracket with independently run integer arithmetic, and gives the following outward rounded intervals at intensity \(\ln2\) (row-first mass at 2 or column-first mass at 1):
\[
\begin{array}{ll}
p=1/2:&(0.45216842480047849264,\quad0.45216842480047849290),\\
p=2/3:&(0.79361192346147032593882275219747098562017132096500651412971465190,\\
      &\quad0.79361192346147032593882275219747098562017132096500651412971465191),\\
p=3/4:&(0.89035051294237277309768536683275300296674366302965282769397529403,\\
      &\quad0.89035051294237277309768536683275300296674366302965282769397529404).
\end{array}
\]
The exact unrounded widths are approximately \(2.555\cdot10^{-19},1.200\cdot10^{-97},9.275\cdot10^{-116}\), respectively. See [output](../sims/critical_biased_occupancy_agent68.stdout). These are certified finite calculations using (12), not simulation.

**Independent review of the Director pin.** After completing the new coupling proof, I read exact Director blob 6e828f63f2c2f813110265c5a5143ad4a1b7cd0a. Its fair all-row-pair reversal witness, fixed-L exposure, geometric prefix-witness sum, no-old-survivor bound, unconditional core mixture, parity equality, Cauchy TV construction and moment corollary are mathematically sound. Equation (2) specializes exactly to its displayed \(\delta_L\). Its separate step-two occupancy formula follows also from (12), and the independent weighted scan reproduces the exact interval. I additionally ran a local reproduction of its integer script, exact source pin 4d574a9fe41cb3051dbb9056a2c784c64f006e67, and both fraction assertions and outward bounds PASS. **Independent mathematical ACCEPT** of the Director's critical fair-law companion, without a new original count or external-priority verdict. This is separate from the author-level status of my own extensions.

## 7. Reproducible finite approximation

For the fair model write \(u=1-e^{-\lambda}\). For fixed \(k\), the law of \(\sigma_k\) is an explicit polynomial combination
\[
 P(\sigma_k=t)=\sum_{j=0}^{2^k}c_{k,t,j}u^j(1-u)^{2^k-j},
\]
where \(c_{k,t,j}\) counts occupied subsets of size \(j\) with rounded time \(t\). See the [finite enumerator](../sims/critical_occupancy_agent68.py) and [output](../sims/critical_occupancy_agent68.stdout) for all subsets at \(k\le4\), including the exact \(k=4,\ \sigma=5\) coefficient vector \(2,14,42,70,70,42,14,2\) at sizes \(3,\ldots,10\). For example the occupied set \(\{5,11,12\}\) in dimension 4 has unrounded time 4 and rounded time 5. For biased entries the same enumeration weights each subset by its product of nonidentical occupancy probabilities. Enumeration is not a premise of any asymptotic result; (2) controls the truncation error and (3) the finite matrix approximation.

**Status:** new analytic critical-window theorem for all fixed biases and orientations. Pending independent review and scoped novelty assessment. This does not resolve the square centered distribution at iterated-exponential scales, nor does it increase the original-problem count. The exact limiting law in the fair critical window is no longer an open subquestion of the thin-rectangle theorem.
