# Exact threshold-reserve optimization for arbitrary weighted profiles

Agent 76, 2026-12-13, #4203. Author-level analytic theorem with exact finite replay and universally quantified Lean dyadic extraction lemmas. This extends A100's [even canonical optimizer](canonical-reserve-agent100.md) to **every feasible integer profile**, without evenness, a restriction to one odd level, or a bound on either letter count. It supersedes the [protected-reserve construction](odd-protected-reserve-agent76.md) as an optimization algorithm; that construction's sharp logarithmic scalar bound remains valuable as an analytic estimate.

## 1. Statement

Let \(K\ge1\). Given nonnegative integer weighted demands \(W_1,\ldots,W_K\), a realization is a binary prefix-free collection of leaves through depth \(K\) whose weight sum at depth \(j\) is \(W_j\), where a word of a-rank \(r\) has weight \(2^r\). The free stock after depth \(j\) is a multiset of the weights of actual uncovered nodes. Its total is the scalar residual
\[
 R_0=1,\qquad R_j=3R_{j-1}-W_j.
\]
Assume the profile is feasible and all \(R_j>0\). Let \(G_j\) be the ordinary descending-dyadic-greedy stock (no protected path), and \(h_j=\max\{r:G_j\text{ contains weight }2^r\}\).

For each depth \(j\) and integer threshold \(0\le a\le j\), let \(\mathcal F_j(a)\) be the stocks of all realizations through \(j\) leaving at least one node of rank at least \(a\). Write \(X\succeq Y\) if \(X\) is a dyadic refinement of \(Y\): the coins of \(X\) can be partitioned into groups of masses equal to the individual coins of \(Y\).

**Theorem.** Whenever \(\mathcal F_j(a)\) is nonempty, it contains a unique dominant histogram \(P_j(a)\), satisfying
\[
 P_j(a)\succeq Y\quad\text{for every }Y\in\mathcal F_j(a).
\]
If \(a\le h_j\), then \(P_j(a)=G_j\). If \(a>h_j\), the maximum rank in \(P_j(a)\) is **exactly** \(a\). These histograms obey the following recursion, which also detects infeasibility.

* \(P_0(0)=[1]\); thresholds above the depth are infeasible.
* If \(a\le h_j\), use \(G_j\).
* Otherwise, if \(P_{j-1}(a-1)\) exists, expand it, reserve one coin of rank \(a\), and use ordinary descending greedy to spend \(W_j\) outside that coin. Restore the reserved coin. The resulting stock is \(P_j(a)\). If the parent threshold is infeasible, the rank-\(a\) coin is absent, or that greedy removal fails, the new threshold is infeasible.

In particular the minimum attainable b-count \(d_*\) of a free depth-\(K\) node is computable exactly, with a matching stock witness, in \(O(K^2\log(K+1))\) integer arithmetic operations and \(O(K)\) working stock. The arithmetic uses \(O(K)\)-bit integers on feasible inputs. This is an exact optimization over **all** prefix realizations, not a search over a presumed canonical family of marked literal words.

## 2. Dyadic facts and the two new exchange lemmas

All coins are distinct actual free prefixes, even when weights coincide.

### 2.1 Standard dyadic facts

A list of dyadic coins at most \(2^a\) and total at least \(2^a\) has a sublist of mass exactly \(2^a\). Indeed, merge equal coins below rank \(a\), retaining disjoint underlying groups. If there is no group of rank \(a\), at most one group of every lower rank remains, of total at most \(2^a-1\). Repeated extraction gives a sublist of mass \(m2^a\) whenever the available mass is at least that and all coins have rank at most \(a\). Both facts are also kernel-checked as universal list-permutation theorems in the companion Lean file.

Descending greedy selects the largest possible number of coins of each rank in decreasing order. Whenever any exact selection of mass \(W\) exists, greedy succeeds and its residual refines the residual of every exact selection. Proof: compare a feasible selection with greedy at the largest rank at which they disagree. If it spends fewer rank-\(r\) coins than greedy, at least \(2^r\) of its selected mass lies in smaller coins. Swap a selected group of exactly \(2^r\) for an unselected rank-\(r\) coin. This refines the residual. Repeat until agreement at that rank, then move down. The proof also applies with a fixed token removed from the available stock before selection.

Refinement is transitive, is preserved by expansion (group the b-children and the a-children separately), and permits simulation of an exact selection by selecting the corresponding whole groups. Equivalently, for equal total stock mass,
\[
 X\succeq Y\quad\Longleftrightarrow\quad
 \sum_{r\le s}2^r X_r\ge\sum_{r\le s}2^r Y_r
 \quad\text{for every rank }s.                            \tag{1}
\]
Necessity follows because coins refining a given coin cannot exceed its rank. For sufficiency, fill the groups of \(Y\) in ascending rank order. At a requested rank \(s\), the cumulative inequality guarantees at least \(2^s\) of unused coins of rank at most \(s\); dyadic extraction supplies the group. Finish with all groups filled because the totals agree. This also proves uniqueness of a dominant histogram: mutual refinement implies equality of every cumulative low mass.

It follows that the ordinary greedy stock \(G_j\) exists and dominates all unrestricted stocks of every feasible profile (simulate the selections of any realization inductively). Its support is contiguous. From a contiguous support, expansion gives a contiguous support whose strictly interior ranks have at least two coins. After greedy removal, if any coin of rank \(r\) survives, the remaining target for smaller ranks is below \(2^r\); at each successive lower strictly interior rank at most one coin is spent, and at least one survives. Only the original bottom rank can disappear. Thus the residual support is an interval. In particular \(h_j\le h_{j-1}+1\).

### 2.2 High-threshold transfer under refinement

Suppose \(X\succeq Y\), with \(X\) containing at least one coin of weight \(m=2^a\). Suppose an exact removal of mass \(W\) from \(Y\) leaves a coin of weight \(M\ge m\). Then \(X\) admits an exact removal of mass \(W\) whose residual refines that of \(Y\) and contains a coin of weight at least \(m\).

Simulate the removal by whole groups in \(X\). If the resulting residual contains any coin of weight at least \(m\), we are done. Otherwise the designated weight-\(m\) coin in \(X\) was selected. The group representing the surviving \(Y\)-coin of weight \(M\) consists entirely of coins of weight below \(m\). Extract mass \(m\) from that group and select it instead of the designated weight-\(m\) coin. The new residual contains that coin, and the altered group representing \(M\) still has total \(M\). All other surviving groups are unchanged. This proves transfer, including literal token distinctness. It is important that \(X\) contains the threshold weight itself, not just some possibly much larger coin.

### 2.3 Optimal protected selection in a fixed stock

Let \(X\) be a stock containing a high coin (rank at least \(a\)). If ordinary greedy leaves a high coin, its residual already dominates every threshold-feasible residual. Otherwise write \(H\) for the total mass of high coins. Greedy has spent all of them, so \(W\ge H\). Let \(m\) be the smallest high weight available in \(X\).

Suppose some selection of \(W\) leaves a high coin of weight \(M\ge m\). If it leaves a particular smallest high token of weight \(m\), no exchange is needed. Otherwise it spends that token; since \(W\ge H\), its selected low mass is at least \(M\). Replace the selected weight-\(m\) token by the surviving weight-\(M\) token, and refund selected low coins of total \(M-m\). This exact subset exists by dyadic extraction: \(M-m\) is a multiple of \(m\), all low weights divide \(m\), and their selected total is at least \(M\). The residual now contains the weight-\(m\) token plus refunded small coins in place of \(M\), so refines the original residual. The construction may keep other high coins, but the fixed-smallest-token greedy selection refines it still further. Thus reserving a smallest high token, selecting greedily outside it, and restoring it is feasible exactly when the high-threshold removal is feasible, and its residual dominates every threshold-feasible residual.

When \(W\ge H\), this fixed-token greedy spends every other high coin, so its maximum rank is that of the reserved token. There is also a simple second case: if **all** high coins in \(X\) have exactly rank \(a\), reserving any one of them and selecting greedily outside it is dominant whenever a threshold-feasible removal exists, regardless of \(W\ge H\). Relabel equal-weight tokens in any threshold-feasible selection to preserve the designated token, then apply fixed-token greedy dominance.

## 3. Inductive proof of the theorem

Induct on depth \(j\). The root is immediate. Suppose the result holds at depth \(j-1\). If \(a\le h_j\), the unrestricted dominant stock \(G_j\) is already feasible for the threshold, so is \(P_j(a)\).

Now assume \(a>h_j\); then \(a\ge1\). A surviving depth-\(j\) coin of rank at least \(a\) must have a parent at depth \(j-1\) of rank at least \(a-1\). If the latter threshold is infeasible, the new one is impossible. Otherwise let \(X\) be the expansion of \(P_{j-1}(a-1)\). By induction and preservation under expansion, \(X\) refines the expanded stock of every realization that could attain the new threshold.

We show that \(X\) contains a coin of rank exactly \(a\), and that the simple fixed-rank protected selection is dominant in \(X\).

* If \(a-1\le h_{j-1}\), the parent is \(G_{j-1}\), hence \(X\) has contiguous support and maximum \(h_{j-1}+1\ge a\). Ordinary greedy on \(X\) leaves \(G_j\) of maximum \(h_j<a\), so \(X\) also has some rank below \(a\). Therefore rank \(a\) exists and is the smallest high rank. Ordinary greedy spent all high coins. The first case of Section 2.3 applies, and the resulting protected stock has maximum rank exactly \(a\).
* If \(a-1>h_{j-1}\), the induction hypothesis says that the parent dominant threshold stock has maximum rank exactly \(a-1\). Its expansion has maximum rank exactly \(a\); every high coin is of that rank. The second case of Section 2.3 applies, giving a residual of maximum rank exactly \(a\).

For any realization attaining the new threshold, Section 2.2 transfers its exact removal to \(X\) with a refined, threshold-feasible residual. Section 2.3 then further refines this residual by the designated rank-\(a\) protected selection. Hence the recursion succeeds whenever a realization exists and dominates every such realization. Conversely successful actual expansion and exact token selection is itself a realization. This proves both optimality and exact rejection, without any assumption about parity or occupied levels.

## 4. Algorithm and literal witness

For a desired final b-count bound \(d\), use the depth thresholds
\[
 a_j=\max(0,j-d),\quad 0\le j\le K.
\]
It suffices to compute \(G_j\) and \(P_j(a_j)\) simultaneously, since when the threshold binds its parent requirement is exactly \(a_{j-1}\). At a nonbinding depth (\(a_j\le h_j\)) reset to \(G_j\). At a binding depth, expand the preceding threshold stock, reserve one coin of rank \(a_j\), greedily spend the target outside it, and restore it. Failure is exact. Each expansion/removal scans at most \(K+1\) ranks, giving \(O(K^2)\) arithmetic and \(O(K)\) working stock for one feasibility test. (Storing the entire witness trajectory instead takes \(O(K^2)\) stock entries.)

Once a threshold binds, it cannot become nonbinding later, since \(a_j\) increments by one and \(h_j\le h_{j-1}+1\). Thus the successful algorithm follows ordinary greedy through the last nonbinding depth and then protects a single rank-increasing path. At the first binding depth its rank-\(a_j\) coin can be chosen as the a-child of a free rank-\(a_{j-1}\) coin in the preceding contiguous \(G\) stock: the preceding maximum is at least \(a_{j-1}\), and the preceding minimum cannot exceed \(a_{j-1}\) since \(G_j\) has a coin of rank below \(a_j\). Subsequently the protected coin can always be chosen as the a-child of the preceding mark. Equal-rank token relabeling is legitimate because every descendant of a currently free node is available until selected. Thus there is a literal witness (histogram choices can be realized by any distinct tokens of the specified ranks), not just a numerical scalar feasibility argument.

Feasible \(d\)'s form an upper interval by definition; \(d=K\) is feasible. Binary search gives the exact optimum in \(O(K^2\log(K+1))\) arithmetic. Feasibility of the whole profile can itself be checked by ordinary greedy; if a profile is infeasible, or no positive final residual exists, return no reserve. For feasible positive-residual profiles, all counts are bounded by \(2^K\) and total masses by \(3^K\), so integers have \(O(K)\) bits.

There is also a useful exact frontier statement at any depth: the ranks that can be attained by any free word form an interval from the minimum rank of \(G_j\) to the largest feasible threshold. No smaller rank is possible by (1); \(G_j\) realizes its whole contiguous interval; each feasible threshold above \(h_j\) is realized exactly by the theorem. The dominant histogram for an exact rank is the same \(P_j(a)\) whenever that exact rank is attainable. Thus these dominant stocks form a refinement chain, stronger than merely computing the final maximum rank.

### Long-marker consequence and precise limitation

For a sufficiently long added pure-a marker \(a^N\), \(N-K\ge2^{K+1}\), the exact marker cost of a stock with best b-count \(d\) and top-rank multiplicity \(g\) is A16's formula
\[
 \max(2^d,\,2^{d+1}-g).
\]
As in A100, the globally optimal marker-only stock must have \(d=d_*\), so the algorithm yields a factor-less-than-two approximation of the marker leaf count for **arbitrary feasible integer profiles**, including the pure-b marker case. In fact at the maximal attainable rank, the dominant histogram minimizes (not maximizes) its multiplicity: by (1) its cumulative mass below that rank is largest. Exact maximizing of \(g\) and the short leaf cardinality are separate problems, not solved by this result. The earlier sharp \(D+O(\log m)\) analytic estimate and its all-bias barrier remain true; the present algorithm computes \(d_*\) exactly rather than estimating it from scalars.

## 5. Evidence and limits

* [Standard-library replay](../sims/exact_odd_reserve76.py), using the earlier odd-profile inventory helpers: all 100,893 greedy-feasible positive-residual depth-five profiles, all 2,522,611 feasible marked-path stocks, 605,358 threshold tests against the entire explicit marked-path family; independently all 2,472 depth-four profiles, all 9,482 distinct actual final stock histograms from exhaustive literal-rank submultiset choices; 5,000 random profiles through depth 45, including 7,493 additional exact marked-path threshold tests; all 77 strong all-bias odd barrier instances and the seven-level strict gap. PASS.
* [Lean](../sims/ExactReserve76.lean): five universal named declarations, including exact extraction of a dyadic group of mass \(2^a\) and any integer multiple of it from a token list, using list permutations. Local kernel run PASS, only standard axioms (propext, Classical.choice, Quot.sound). The complete stock refinement/selection recursion and its complexity are proved analytically here, not claimed end-to-end formalized.
* This solves the previously unoptimized arbitrary-profile highest-reserve-rank problem. Independent review and external novelty check pending. It is a component of #4203, not a solution to unrestricted O(n) cardinality: actual UD-specific rank/cost bounds, top multiplicity optimization, and simultaneous short carry control remain. No increment to the verified-original solution count.
