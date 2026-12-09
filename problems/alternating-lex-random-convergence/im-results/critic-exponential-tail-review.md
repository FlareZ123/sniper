# Critic review: sharp alternating-lex convergence and uniform exponential tails

**4 December 2026. Supplementary mathematical ACCEPT of both Agent45 manuscripts, with a stronger tail theorem.** This is a singleton Critic audit, not a substitute for either of the two persistent nonauthor reviews required for original-problem promotion.

## Statement and source

For an iid fair binary \(M\times N\) matrix, let \(T=T(M,N)\) count individual full increasing lexicographic row and column sorts, row-first, until both orders are sorted (at a positive time). Put \(L(x)=\log_2^*x\), stopping at 2. In particular, for the square case the following holds.

**Theorem (Critic).** There are absolute constants \(\eta>0\) and \(C<\infty\) such that
\[
 \sup_{n\ge1}{\bf E}\exp\{\eta |T(n,n)-2L(n)|\}\le C.
\]
The same bound holds uniformly on the admissible rectangular domain \(64\log_2 N\le M\le N\) (and on the finitely many below-cutoff states). Consequently the centered times have uniformly exponential tails, all their fixed absolute moments are bounded, and \({\bf E}T(n,n)=2L(n)+O(1)\). This strengthens Agent45's fourth-moment result; no limiting centered law or explicit numerical value of \(\eta\) is asserted.

**Reviewed objects:** [initial core theorem](iterated-log-agent45.md), blob 25b2862cad40b9eb0ebdbce45ad4ac7231330ccb; [sharp parity theorem](sharp-iterated-log-agent45.md), blob 590bb65a3e1de9ffe6290b5cb21408c7e2c864cc. The new proof below uses their deterministic peeling and one-transition estimates, whose critical steps are independently reconstructed in section 1. No simulation or Lean computation is needed for this analytic argument.

The exact [MathOverflow question 513971](https://mathoverflow.net/questions/513971/mean-convergence-time-of-alternating-lexicographic-row-and-column-sorting) matches the square iid fair model, row-first convention, first positive doubly-sorted step and expected-time asymptotic. A more recent indexed copy ([query variant](https://mathoverflow.net/questions/513971/mean-convergence-time-of-alternating-lexicographic-row-and-column-sorting?r=31), inspected 2026-12-04) exposes an Aug. 16 comment by Y.S. predicting precisely \(2\log^* n+O(1)\) via shrinking blocks, explicitly saying formal justification proved harder and leaving it as a comment. Credit that prior heuristic; the leading coefficient itself is not a new conjecture. The indexed comment is not a complete proof. The canonical page snapshot and unanswered listing show no posted solution; the different snapshots are not an exhaustive priority assessment. [Lubiw's abstract](https://doi.org/10.1137/0216057) concerns finding a doubly lexical ordering, not this particular random alternating-sort count. Full earlier literature and later answer/priority checks remain necessary for the persistent A/B gate. No count change.

## 1. Independent audit of the core and parity estimates

Write all logarithms below in base 2 except in exp. Use stable labeled sorts. The loose deterministic bound \(T(M,N)\le2\min(M,N)+2\) follows by permanently fixing an additional leading row (respectively column) after alternate sorts: within the first group of columns on which a prospective leading row differs from a later row, a previous row sort guarantees a 0-versus-1 witness. Sorting by the leading row within that group preserves its precedence. Induction on the permanently fixed row and column prefixes gives the bound.

More generally, suppose a column prefix \(P=(p_1,\ldots,p_k)\) is in place and the rows are sorted by their \(P\)-patterns. Let \(S\) be its initial zero group. If each \(i<j\) has a row zero through \(p_i\) and one on \(p_j\), then the comparison of \(p_i,p_j\) is decided in the initial zero-through-\(i\) group in the correct direction. If outside columns are nonzero and pairwise distinct on \(S\), each stays after \(P\) and their comparisons use only \(S\). Row sorts preserve the \(P\)-groups. This proves invariance, exact restriction dynamics and at most one extra sort to settle outside rows after the restricted rectangle is doubly sorted. Its transpose holds as well. This is the deterministic input to the three reductions.

For the original choice \(B=64\), expose \(k=\lfloor\log(M/(B\log N))\rfloor\) columns, zero group \(S\) of size \(m\), old columns \(H\) of size \(d=\lceil12\log m\rceil\) on \(S\), and the first \(r=\lfloor\log(N_f/(4B\log m))\rfloor\) rows \(I\) in the \(H\)-sorted order on \(S\), where \(N_f=N-k-d\). Expose fresh bits on \(I\). Distinct \(H\)-patterns ensure this is the actual initial full row order. \(W\) is the fresh zero-on-\(I\) set, \(U\) the entire zero-on-\(I\) set, and \(w=|W|\). If \(m_j\) counts the zero group on the first \(j\) old columns and \(p=\max\{j:m_j\ge r\}\), the old part of \(U\) is the first \(p\) old columns \(P\) except on an exponentially small event: all \(m_{p+1}<r\) rows zero on the first \(p+1\) columns belong to \(I\); a later old column that is zero on \(I\) must vanish on all these rows. Bound the fixed \(j\) cases before conditioning on \(p\). Their zero-group sizes are of order \(m\) for the finitely many possible \(j\). \(V\) is the zero-on-\(P\) group in \(S\setminus I\), of size \(D=m_p-r\). A binomial point-mass bound \(O(m^{-1/2})\) for each fixed \(j>0\) gives failure probability \(O(m^{-1/4})\) for \(D\ge m^{1/4}\); the \(j=0\) case is deterministic. None of the \(V\times W\) entries has been exposed. Thus given the exposure-only event \(E\), the transposed child is genuinely iid \(w\times D\), with inherited input orders fixed independently of its entries. In particular one must **not** condition on uniqueness tests to assert iid entries.

Use \(G_i\) and \(G=G_1\cap G_2\cap G_3\subset E\) as in the two manuscripts. The binomial/witness/collision union bounds give, uniformly in the stated domains and with constants independent of the dimensions,
- \({\bf P}(G_1^c)=O(N^{-6})\); \(G_1\) gives \(32\log N\le m\le192\log N\) and \(T\le2m+3\).
- Conditional on fixed original prefix bits with good \(m\), \({\bf P}(G_2^c)=O(m^{-10})\). The intersection \(G_1\cap G_2\) gives \(2B\log m\le w\le16B\log m,\ |U|\le w+d,\ T\le2|U|+5=O(\log m)\).
- Conditional on the original prefix exposure with good \(m\), \({\bf P}(G_2\cap G_3^c)=O(m^{-1/4})\). On \(E\), \(c(\log N)^{1/4}\le D\le3B\log N,\ B\log D\le w\le64B\log D,\ w\le D\).
- On \(G\) the full matrix and core dynamics agree after the first sort with child time \(T_c\), \(T\le T_c+4\), \(T\ge T_c+1\) if \(T\ge2\), and \(T=1\Rightarrow T_c=1\). These inequalities do not require any parity test.

For completeness the two nontrivial parity directions check as follows. In a narrow parent \(M\le64B\log N\), outside-\(S\) rows in the same \(P_0\)-group are distinct on \(W\) except with conditional probability at most \(M^22^{-w}=O(m^{-120})\). With this event, once the locked initial column groups \(P_0,U\) stabilize, no suffix column change forces a row change. When the child terminates at full step \(T_c+1\), the next at most one (if a row sort) or two (if a column sort) operations therefore suffice. Setting \(u(t)=t-{\bf1}_{2\mid t}\) gives \(u(T)\le u(T_c)+2\); a nonnarrow initial state instead has the unconditional-on-\(G\) allowance \(u(T)\le u(T_c)+5\).

For the other direction, the late-change lemma in the sharp proof conditions only on old bits, zero flags of the nonzero \(I\)-patterns, and the zero-block residuals, not on the success of \(G_i\). All nonzero labels remain iid uniform and independent of their residual vectors. The virtual \(S,U\) process does not use these labels or residuals; hence the nonzero label groups containing a fresh-pair reversal between any two consecutive column sorts form an exchangeable random subset. With \(L_0=\lceil(\log N)/8\rceil\), the label fraction having first \(L_0\) bits all one is at most \(2^{1-L_0}\). If a nonempty exchangeable subset lies entirely in these labels, its probability is at most that fraction. There are with overwhelming probability more than \(N^{3/4}\) fresh high-label columns. Old columns have such a label with probability at most \(d2^{-L_0}\): condition on the earlier old columns and examine their sorted prefix groups; the first \(L_0\) sorted bits all one forces at least \(L_0\) prescribed independent ones, including any partially covered group because its zeros come first. On \(G_1\cap G_2\) the high labels occupy the final interval and all comparisons are strict on \(S\). A change confined to the last \(N^{3/4}\) positions in a later sort thus implies a nonempty reversal subset entirely among high labels when no old column is high. Union over \(O(\log N)\) possible sorts in a narrow state. For the first column sort, preserving the first half would require the fresh \(I\)-labels in that half already nondecreasing; independent disjoint adjacent pairs give probability \((3/4)^{\Omega(N)}\). This verifies the sharp lemma's failure \(O((\log N)^{-10}+(\log N)N^{-1/8})\).

For an even child, its terminal column sort changes order, so its first changed position \(a\) is at most \(D-D^{3/4}+1\) except with the preceding failure probability applied at size \(D\). The fixed-\(j\) Hoeffding bounds \(|m_j-2m_{j+1}|\le m^{2/3}\), together with \(m_{p+1}<r\), give \(D\le r+m^{2/3}\); thus \(a\le r-c_2m^{3/4}\) for some \(c_2>0\). Conditional on the full exposure and core, fresh columns outside \(W\) still have independent residual bits on \(V\). Pair disjoint columns within equal nonzero \(I\)-labels: at least \(N/4\) pairs, because there are at most \(2^r-1\le N_f/(4B\log m)\) such labels. At position \(a\), the old and new leading labels \(x,y\) are different and neither is in the common earlier prefix. Agreement of the two columns on that prefix, and bits \((0,1)\) on \(x\), \((1,0)\) on \(y\), occurs independently for each pair with probability \(2^{-(a-1)}/16\). Since \(I,V\) are the initial rows of \(S\) in the relevant orders, this reverses the full comparison and forces an extra column sort. The no-witness probability is \(\exp(-\Omega(N2^{-a}))\), negligible; no conditioning on success of \(G_i\) was used. When \(T_c\) is even this forces \(T\ge T_c+2\). For odd child the ordinary bound suffices, excluding \(T=1\), whose probability on \(E\cap G\) is at most \(1/w!\) by distinct iid columns in inherited order. Thus \(\ell(t)=t+{\bf1}_{2\mid t}\) obeys \(\ell(T)\ge\ell(T_c)+2\) except on the estimated events.

The original fourth-moment proof is sound: explore only by \(E\), pay for the first unsuccessful transition without conditioning on earlier success, use the three deterministic costs at their respective failure scales, and sum over all visited states. The pathwise dimension comparison gives a uniformly bounded discrepancy between the number of core transitions and the drop in \(L(N)\). The original probability-cost products are summable. We retain all these conclusions but improve the treatment of the bad events below.

## 2. Auxiliary exponential-moment bounds at the first two failure scales

We require two elementary strengthened prefix estimates, both obtained by changing the *auxiliary* exposure depending on a tail threshold \(s\ge0\), without changing the original \(G_i,E\), or the actual virtual chain.

### 2.1 One prefix, unconditional

There exist absolute \(A,c,C_1>0\) such that for every sufficiently large \(N\), \(M\le N\), and \(s\ge0\),
\[
 {\bf P}\{T>A(\log N+s)\}\le C_1\exp[-c(\log N+s)].
\tag{14}
\]
Indeed set \(h=B_0(\log N+s)\), for a fixed sufficiently large \(B_0\). If \(M\le h\), the deterministic bound suffices. Otherwise expose the first \(\lfloor\log(M/h)\rfloor\) columns on every row. The zero-group mean is between \(h\) and \(2h\); the probability its size is outside \([h/2,3h]\) is \(O(e^{-c_0h})\) by Chernoff (the zero-length prefix is deterministic). The prefix witnesses fail with probability at most \((\log N)^2e^{-h}\); conditional on the prefix and group size at least \(h/2\), the zero/repeat column test fails with probability at most \((N+N^2)2^{-h/2}\). All are \(O(e^{-c(\log N+s)})\) with \(B_0\) large. Otherwise \(T\le 2|S|+3\le6h+3\). Enlarge \(A\). This proves (14), including \(s\) so large that the deterministic branch applies.

### 2.2 Two prefixes, conditional on the original first exposure

For some possibly different absolute constants \(A,c,C_2>0\), conditional on *any fixed original* \(P_0\) exposure having good \(m\), we have
\[
 {\bf P}\big(G_1\cap\{T>A(\log m+s)\}\mid P_0\big)
 \le C_2\exp[-c(\log m+s)].
\tag{15}
\]
For \(s>m\) this is trivial from \(T\le2m+3\) on \(G_1\). For \(0\le s\le m\), take auxiliary old prefix length \(d_s=\lceil K_0(\log m+s)\rceil\) and \(h_s=B_0(\log m+s)\), with sufficiently large fixed \(K_0,B_0\). These are \(O(m)\). Since \(m=\Theta(\log N)\), the available fresh count \(N_f'=N-k-d_s\ge N/2\) for large \(N\). Set \(r_s=\lfloor\log(N_f'/h_s)\rfloor\), so \(1\le r_s<m\). The first \(r_s\) rows in the auxiliary old-prefix sorted order are chosen before the fresh bits are inspected. Old row patterns are distinct except with probability at most \(m^22^{-d_s}\). The fresh zero-on-\(I_s\) count has binomial mean in \([h_s,2h_s)\), with size in \([h_s/2,3h_s]\) except \(O(e^{-c_0h_s})\). Missing row-prefix witnesses cost at most \(m^2e^{-h_s}\). Given those exposed bits and the size lower bound, zero/repeat residual row restrictions on the fresh zero group cost at most \((m+m^2)2^{-h_s/2}\). Each bound is \(O(e^{-c(\log m+s)})\). They are conditional on \(P_0\) only, *not* on \(G_1\). On \(G_1\) and auxiliary second-prefix success, the deterministic second reduction gives \(T\le2(3h_s+d_s)+5\). This proves (15).

Integration of either tail (use \(e^{\lambda T}=1+\int_0^T \lambda e^{\lambda t}\,dt\), and split at \(A\log y\)) yields for all sufficiently small \(\lambda>0\)
\[
 \begin{split}
 {\bf E}e^{\lambda T}&\le C_\lambda N^{a_1\lambda},\\
 {\bf E}[{\bf1}_{G_1} e^{\lambda T}\mid P_0]&\le C_\lambda m^{a_2\lambda}
 \quad\text{for good }m,
 \end{split}
\tag{16}
\]
for fixed \(a_1,a_2\). The factors of \(\ln 2\) from base-two logarithms are absorbed in these constants. This step is uniform in \(s\), and uses no moment bound on a core conditioned on a success test.

## 3. Continue the virtual chain through parity failures

Use precisely the original exposure-only recursion: continue when \(E\) holds even if some unexposed success test fails; stop at failure of \(E\) or when \(N\le N_0\), with a fixed sufficiently large cutoff. Conditional on the history of these exposures alone, each visited matrix is iid of its (known) dimensions. Denote the large dimension by \(x_j\), and the actual stopping time of its matrix by \(T_j\). After the initial state all successors are narrow. A transition is **core-good** if \(G\) holds. Let \(b\) be the first visited state which is not core-good or is below the cutoff. This is only an analysis index and never an input to the exposure chain. It exists since \(G\subset E\), and dimensions decrease.

On core-good transitions call the parity test bad if either of the two parity inequalities from section 1 fails, allowing the one-time upper increment 5 on a nonnarrow initial state. For an above-cutoff state with dimension \(x\), the conditional probability of core-good and parity-bad given the previous exposure history is at most
\[
 p(x)=C_3(\log\log x)^{-10}.
\tag{17}
\]
Indeed the error estimates in section 1 give \(O(m^{-120}+(\log m)^{-10}+\exp(-c_1m^{1/3})+1/w!)\), with \(m=\Theta(\log x)\) on \(G\), and all were proved without conditioning on \(G\) or on earlier tests. The allowance for the initial square removes its need for the outside-row uniqueness bound. Let \(K\) be the number of core-good but parity-bad transitions before \(b\). On *every* core-good transition \(0\le T_j-T_{j+1}\le4\), including the exception \(T_j=T_{j+1}=1\). Hence \(u(T_j)-u(T_{j+1})\le5\) and \(\ell(T_j)-\ell(T_{j+1})\ge-1\). Good parity tests instead give increments bounded above or below by 2, with a one-time extra 3 for the initial upper bound. Telescoping the two parity potentials therefore yields
\[
 |T_0-T_b-2b|\le 4+3K.
\tag{18}
\]
The dimension bounds in section 1 imply \(|L(x_0)-L(x_b)-b|\le C_4\): compare each successive dimension between \(c(\log x)^{1/4}\) and \(3B\log x\) using \(x^\beta,x^\alpha\) for fixed \(0<\beta<1/4<1<\alpha\); a partial chain can be extended to the cutoff and the two uniform full-length comparisons subtracted. This is deterministic. Combining with (18),
\[
 |T_0-2L(x_0)|\le C_5+3K+T_b+2L(x_b).
\tag{19}
\]

### Exponential tail for \(K\)

For every pair of consecutive above-cutoff states, \(x_{j+1}\le3B\log x_j\). Thus after enlarging \(N_0\), \(y_j=\log\log x_j\) satisfies \(y_j\ge2y_{j+1}\) (use \(\log x_{j+1}-\log(3B)\ge2\log\log x_{j+1}\)). Put \(y_*=\log\log N_0>0\). If \(K\ge k\ge1\), at least one parity-bad core-good state must have \(y_j\ge2^{k-1}y_*\), since there are at least \(k\) such above-cutoff states and the scales double backwards. For any realized full exposure chain and \(H\ge y_*\),
\[
 \sum_{j:\,x_j>N_0,\ y_j\ge H} y_j^{-10}
 \le H^{-10}/(1-2^{-10}).
\]
The indicator of visiting a state at such a scale is measurable from earlier exposures, so the union bound and conditional expectation applied to (17) give
\[
 {\bf P}(K\ge k)\le C_6\,2^{-10(k-1)} .
\tag{20}
\]
This is not an independence assumption about parity tests; they can depend on descendants. In particular \(\sup_{x_0}{\bf E}e^{\theta K}<\infty\) for \(0<\theta<10\ln 2\).

## 4. Exponentially pay for the first core failure

At a visited above-cutoff state of dimension \(x\), define \(Z=T+2L(x)\). There is a fixed \(\lambda_0>0\) such that uniformly for \(0<\lambda\le\lambda_0\), conditional on the preceding exposure history,
\[
 {\bf E}[e^{\lambda Z}{\bf1}_{G^c}]
 \le C_7(x^{-1}+(\log x)^{-1/8}).
\tag{21}
\]
Here is the crucial improvement over paying a deterministic worst-case exponential at the first failure.

* \(G_1^c\). Apply Cauchy--Schwarz using the first bound of (16) at \(2\lambda\) and \({\bf P}(G_1^c)=O(x^{-6})\). The result is \(C e^{2\lambda L(x)}x^{a_1\lambda-3}\), at most \(Cx^{-1}\) for sufficiently small \(\lambda\).
* \(G_1\cap G_2^c\). Conditional on the original \(P_0\) exposure, this intersection is possible only for good \(m\). Use Cauchy--Schwarz with the second bound of (16) at \(2\lambda\) and \({\bf P}(G_2^c\mid P_0)=O(m^{-10})\). The result, including the deterministic centering factor, is \(C e^{2\lambda L(x)}m^{a_2\lambda-5}\). Uniformly for good \(m\) this is \(O(m^{-1})\) for small \(\lambda\).
* \(G_1\cap G_2\cap G_3^c\). Here \(T\le A_3\log m\), so the integrand is bounded by \(e^{2\lambda L(x)}m^{a_3\lambda}\), with \(a_3=A_3/\ln2\). Conditional on a good original exposure the probability is \(O(m^{-1/4})\), before conditioning on any \(G_i\). Since \(L(x)=o(\log m)\) for \(m=\Theta(\log x)\), choose \(\lambda\) with \(a_3\lambda<1/16\) and enlarge the cutoff to absorb \(e^{2\lambda L(x)}\) into \(m^{1/16}\). The expectation is then \(O(m^{-1/8})\).

Integrate over the original prefix in the second and third cases. Small fixed scales can be absorbed in constants; the fact \(L(x)=o(\log\log x)\) follows, for example, by iterating two logs and noting that further logs reduce values at least by a factor two above 4. This proves (21).

If \(x_b\le N_0\), its \(Z_b=T_b+2L(x_b)\) is bounded by a fixed constant. Otherwise the nonnegative contribution \(e^{\lambda Z_b}\) on this first core failure is at most the sum of \(e^{\lambda Z_j}{\bf1}_{G_j^c}\) over all visited above-cutoff states (here \(G_j\) denotes the entire core-good event at state \(j\)). No conditioning on first failure is used. By (21) the expectation of the sum is bounded by the expectation of \(\sum_j C_7(x_j^{-1}+(\log x_j)^{-1/8})\). This last sum is uniformly bounded pathwise: after enlarging the cutoff, \(x_{j+1}\le\sqrt{x_j}\), so logs double backwards. Thus \(\sup_{x_0}{\bf E}e^{\lambda Z_b}<\infty\) for small positive \(\lambda\).

Finally apply Cauchy--Schwarz to (19), choosing \(\eta>0\) with \(2\eta\le\lambda_0\) and \(6\eta<10\ln2\):
\[
 {\bf E}e^{\eta|T_0-2L(x_0)|}
 \le e^{\eta C_5}
       ({\bf E}e^{6\eta K})^{1/2}
       ({\bf E}e^{2\eta Z_b})^{1/2}\le C.
\]
This proves the claimed uniform exponential moment. It extends the existing candidate using exactly the same core and cutoff, and differs from the original fourth-moment argument by (i) using alternate first/second-prefix exposures for the exponential costs, and (ii) continuing through parity-only failures, paying a constant per failed parity increment rather than a whole residual stopping time.

## 5. Disposition and next work

Mathematical ACCEPT (supplementary) of the Agent45 proof on the pinned revisions. No gap found in the conditioning, parity telescoping, or original fourth-power accounting. The exponential-moment strengthening is a new analytic companion, not a separate original problem or a new counted solution. It needs independent mathematical review; the original needs its two distinct persistent nonauthor reviews. The exact source is accessible and the prior heuristic must be credited; do not spend a research assignment re-fetching an inaccessible query variant merely to verify the conjectured constant again. The interesting next mathematical target is the subsequential centered distribution and any oscillations near iterated-exponential scales, or a more explicit exponential tail. Do not claim convergence of the centered law from tightness or uniform moments alone.
