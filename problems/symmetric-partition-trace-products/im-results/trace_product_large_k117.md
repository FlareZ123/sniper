# Exact many-factor maximum and complete rigidity beyond an explicit threshold

**Agent 117, 2026-12-14. Author-level theorem; independent review pending.** This strengthens the sharp fixed-order many-factor asymptotic in [the main manuscript](trace_product117.md) to an exact closed formula and classifies every maximizer for \(k\ge100M^2\), where \(M=n(n+1)/2\). The result is a partial resolution of [MO495067](https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j), not a claim that the full finite-parameter problem is solved.

## Theorem

Let \(n\ge2,\ M=n(n+1)/2,\ k\ge100M^2\), and write \(k=qM+r\) with \(0\le r<M\). The matrices are real symmetric entrywise nonnegative and sum to \(J_n\).

If \(n\) is odd, or if \(n\) is even and the indicated condition holds,
* \(q\) even and \(r\le M-n/2\);
* \(q\) odd and \(r\ge n/2\),

then
\[
 a_k(n)=q^{-q(M-r)}(q+1)^{-(q+1)r}.
\tag{1}
\]

In the two remaining cases \(n\) is even. Set \(t=n/2\) and define the odd integer \(m\) and signed integer \(d\) by
\[
(m,d)=
\begin{cases}
(q+1,r-M),&q\text{ even and }r>M-t,\\
(q,r),&q\text{ odd and }r<t.
\end{cases}
\]
Thus \(k=mM+d,\ |d|<t\). Let \(L\) be the smallest integer at least \(t\) congruent to \(d\bmod2\), and set \(u=(L+d)/2,\ v=(L-d)/2\). Then
\[
 a_k(n)=(m-1)^{-(m-1)v}m^{-m(M-L)}(m+1)^{-(m+1)u}.
\tag{2}
\]

Every maximizer in either case has the following form, with no fractional mixture of distinct sparse units in any factor. Choose positive integer multiplicities \(r_e\), one for each unordered pair \(e\) including loops, summing to \(k\), with even total nonloop incidence at every vertex. In (1), exactly \(r\) of the multiplicities are \(q+1\) and the others are \(q\). In (2), exactly \(v,u,M-L\) have values \(m-1,m+1,m\) respectively. Take any Euler circuit of the resulting looped multigraph, write its successive edge letters \(e_1,\ldots,e_k\), and set
\[
 A_i=B_{e_i}/r_{e_i},
\]
where \(B_{\{a,a\}}=E_{aa}\) and \(B_{\{a,b\}}=E_{ab}+E_{ba}\) for \(a\ne b\). Conversely every tuple so obtained is optimal. The classification is of ordered tuples, including all their allowed Euler orderings. For \(n=1\), the separate exact answer is \(a_k(1)=k^{-k}\), with all factors \(1/k\).

## 1. Quantitative near-equality and the good-word code

For a maximizing tuple write \(A_i=\sum_e x_{i,e}B_e\), where \(x_{i,e}\ge0\), \(\sum_i x_{i,e}=1\), \(s_i=\sum_e x_{i,e}\), and \(\sum_i s_i=M\). Put \(U=(M/k)^k,\ \delta=M^2/k\le1/100\). The already proved Euler rounding lower bound and all-parity upper bound give
\[
 Ue^{-\delta}\le a_k(n)\le\prod_i s_i\le U.
\tag{3}
\]
The lower bound is the explicit even-edge rounding construction in the main manuscript, valid for \(k\ge2M\); the bound by \(\prod_i s_i\) is the word expansion and exceptional-word cancellation in [the all-parity addendum](trace_product_all_parity117.md). Thus each \(s_i>0\). Set \(z_i=ks_i/M\). Since \(\sum_i z_i=k\), (3) implies
\[
 \sum_i(z_i-1-\log z_i)\le\delta.
\]
The summands are nonnegative, and \(z-1-\log z>1/100\) for \(z\le1/2\) or \(z\ge2\) (use monotonicity on either side of one, and the values at \(1/2,2\)). Consequently
\[
 M/(2k)<s_i<2M/k.\tag{4}
\]

Independently choose letters \(W_i\) with probabilities \(p_{i,e}=x_{i,e}/s_i\). Put \(T(W)=\operatorname{tr}(B_{W_1}\cdots B_{W_k})\). Sparse-unit products are partial permutation matrices. Their rank is at most one if a loop occurs or two distinct off-diagonal letters occur, since the latter force a consecutive change somewhere in the linear word. Otherwise the word consists of copies of a single off-diagonal letter and has trace zero or two. In particular \(T\in\{0,1,2\}\). Equation (3) gives
\[
 \mathbb ET=a_k(n)/\prod_i s_i\ge e^{-\delta}\ge1-\delta.
\]

Call a word degenerate if at least \(k-1\) of its letters are copies of one off-diagonal letter. For any one \(e\) and omitted position \(i\), (4) and \(\sum_jx_{j,e}=1\) give by AM-GM
\[
 \Pr(W_j=e\text{ for every }j\ne i)
 \le\left(\frac{2k}{M(k-1)}\right)^{k-1}
 \le(3/4)^{k-1}.
\]
Here \(M\ge3,\ k\ge900\). Union bounding over \(i,e\) gives
\[
 \Pr(D)\le\epsilon:=kM(3/4)^{k-1}\le\delta/100.
\tag{5}
\]
For the last estimate, \((3/4)^{k-1}\le k^{-4}\) for \(k\ge100\): it holds at 100 and \(k^4(3/4)^{k-1}\) decreases thereafter by its consecutive ratio. Hence \(\epsilon\le M/k^3\le\delta/100\).

Define \(G=\{W:T(W)=1,\ W\notin D\}\). The trace-two event lies in \(D\). Therefore \(\Pr(T=0)=1-\mathbb ET+\Pr(T=2)\le\delta+\epsilon\), and
\[
 \Pr(G)\ge1-\delta-2\epsilon\ge1-2\delta.
\tag{6}
\]
The set \(G\) has Hamming minimum distance at least two. Indeed, if two words differ only at position \(i\), cycle that position to the front of the trace. Their common remaining product has rank at most one unless all \(k-1\) remaining letters are the same off-diagonal letter, which would make both words degenerate. A rank-one partial permutation is a single matrix unit, and at most one sparse symmetric unit has trace one against it. Rank zero admits none. Thus two words of \(G\) cannot differ in only one position.

## 2. A product-measure rigidity lemma for distance-two codes

For arbitrary independent categorical variables with coordinate laws \(p_i\), and a set \(G\) having no two words at Hamming distance one, write \(h_i=\max_e p_{i,e}\), and choose modal letters \(b_i\). Each one-coordinate fiber contains at most one element of \(G\), so conditioning on the other coordinates yields \(\Pr(G)\le h_i\). If \(\Pr(G)>1/2\), every \(h_i>1/2\). Put \(\rho_i=1-h_i\).

We claim
\[
 \Pr(G)\le\frac{1+\prod_i(1-2\rho_i)}2.\tag{7}
\]
Generate the coordinates in an equivalent manner: independently at coordinate \(i\), declare it active with probability \(2\rho_i\). If inactive use \(b_i\). If active, sample a nonmodal letter with its conditional distribution and flip a fair coin choosing that letter or \(b_i\). Coordinates with \(\rho_i=0\) are always inactive. This yields exactly \(p_i\). Conditional on the active set and the sampled alternatives, a nonempty active set gives a uniform binary subcube; at most half its words belong to \(G\), by pairing along any active coordinate. With no active coordinate the probability is at most one. Averaging proves (7).

Applying (7) to (6),
\[
 \prod_i(1-2\rho_i)\ge1-4\delta,
 \qquad
 \sum_i\rho_i\le-\tfrac12\log(1-4\delta)\le\frac{2\delta}{1-4\delta}<3\delta.
\tag{8}
\]
The first sum bound follows from \(\log(1-x)\le-x\); the last follows from \(-\log(1-x)\le x/(1-x)\). The modal word \(b=(b_i)\) has probability at least \(1-\sum_i\rho_i>1-3\delta\). It must itself be good, since otherwise its probability would exceed \(1-\Pr(G)\le2\delta\).

## 3. Exact purification by a first-derivative comparison

Let \(S=\prod_i s_i>0\). Multilinearity of the objective in each factor gives, with \(W_{-i}\) sampled as above,
\[
 \partial_{x_{i,e}}\operatorname{tr}(A_1\cdots A_k)
   =\frac{S}{s_i}\mathbb E[T(e,W_{-i})].
\]
For \(e=b_i\), on the event that the other coordinates are modal the trace is one, as \(b\in G\). This derivative is at least \((1-3\delta)S/s_i\).

For \(e\ne b_j\) at coordinate \(j\), with all other coordinates modal the trace is zero: because \(b\) is not degenerate, the common product has rank at most one, and its sole trace-one partner is \(b_j\). With some other coordinate nonmodal the trace is at most two. Thus the offmodal derivative is at most \(6\delta S/s_j\). By (4) the ratio \(s_i/s_j<4\); as \(24\delta\le0.24<1-3\delta\), every modal derivative strictly exceeds every offmodal derivative.

Every letter \(e\) must appear as some modal letter. Otherwise all of its unit total mass is offmodal, whereas total offmodal mass satisfies
\[
 \sum_i s_i\rho_i<(2M/k)3\delta<1.
\]
If any offmodal \(x_{j,e}>0\), choose a modal position \(i\) of this same \(e\) and transfer a sufficiently small positive amount from \(x_{j,e}\) to \(x_{i,e}\). This preserves all feasibility constraints; \(i\ne j\). The directional derivative is strictly positive by the comparison, contradicting maximality. Thus all factors are single sparse units. This is exact, not just asymptotic stability.

Let \(r_e>0\) count their occurrences. Their order must admit a closed walk since their word is good; hence the nonloop incidences are even. Conversely any such positive multiplicities admit an Euler circuit (the multigraph is connected). For a fixed letter its occurrence weights sum to one, so AM-GM shows their product is at most \(r_e^{-r_e}\), with equality only if they are equal. The trace of the unscaled word is one. Consequently
\[
 a_k(n)=\max\left\{\prod_e r_e^{-r_e}:
    r_e\in\mathbb Z_{>0},\quad\sum_e r_e=k,\quad
    \sum_{e\ni v,\ e\text{ nonloop}}r_e\equiv0\bmod2\text{ for every }v
 \right\}.
\tag{9}
\]
Every maximum is precisely a tuple described by maximizing multiplicities and Euler ordering, with equal occurrence weights.

## 4. Solving the integer optimization exactly

Maximizing (9) is equivalent to minimizing \(\sum_e f(r_e)\), with \(f(x)=x\log x\). Strict convexity and a unit transfer imply that without parity constraints the unique optimal multiset consists of \(M-r\) copies of \(q\) and \(r\) copies of \(q+1\). These multiplicities are all positive here.

It remains to determine when that multiset can be assigned to edges and loops.

For odd \(n\), the complete simple graph \(K_n\) is Eulerian (all degrees even). Partition its edge set into simple cycles: repeatedly remove a cycle from any nonempty even-degree graph. The cycle lengths are at most \(n\), so the sizes of successive unions of these cycles, starting at zero and ending at \(\binom n2\), have gaps at most \(n\). Adding any number of the \(n\) loops fills every size from 0 to \(M\). Thus select exactly \(r\) entries to increase, with the increased nonloop edges Eulerian. Both even and odd base \(q\) preserve even nonloop incidences, proving (1).

For even \(n\), put \(t=n/2\). The largest Eulerian simple subgraph of \(K_n\) has \(\binom n2-t\) edges: each even degree is at most \(n-2\), and deleting a perfect matching attains that bound. Its cycle decomposition plus loops allows increased sets of every size up to \(M-t\). For even \(q\), even degrees of the increased nonloop graph are necessary and sufficient, so a balanced multiset exists exactly when \(r\le M-t\). For odd \(q\), instead examine the entries *not* increased, which have odd multiplicity. Their nonloop graph must be Eulerian, and has total size \(M-r\) including loops. The same argument gives feasibility exactly when \(M-r\le M-t\), or \(r\ge t\). These are all the balanced cases.

In either exceptional case take the odd base \(m\) and signed deviation \(d=k-mM,\ |d|<t\) from the theorem. Write \(r_e=m+h_e\) with integer \(h_e\), and \(P=\sum_{h_e>0}h_e,\ N=\sum_{h_e<0}(-h_e)\). Thus \(P-N=d\) and total absolute deviation \(J=P+N\equiv d\bmod2\). At every vertex the base odd counts give odd nonloop incidence; to make this even, the nonloop graph of odd \(h_e\) must have odd degree at every vertex. It must contain at least \(t\) edges. Therefore \(J\ge t\) and \(J\ge L\), the smallest integer at least \(t\) of the required parity.

Define the positive numbers
\[
 c_+=f(m+1)-f(m)-f'(m),\qquad c_-=f(m-1)-f(m)+f'(m).
\]
Strict convexity implies for every integer \(h\) with \(m+h>0\)
\[
 f(m+h)-f(m)-h f'(m)\ge
 \begin{cases}h c_+,&h\ge0,\\(-h)c_-,&h\le0,\end{cases}
\]
with equality only for \(h\in\{-1,0,1\}\) (use strictly increasing slopes). Summing gives a lower bound \(P c_++N c_-\), which for fixed \(P-N=d\) strictly increases with \(J\). Its minimum possible value is thus at \(J=L\).

This minimum is attainable: use \(t\) nonloop matching edges, and if \(L=t+1\) add one loop. Set their \(h_e\) to \(+1\) on exactly \(u=(L+d)/2\) entries and \(-1\) on exactly \(v=(L-d)/2\), with \(h_e=0\) elsewhere. The two integers are nonnegative since \(|d|<t\le L\), and every vertex has exactly one odd nonloop deviation. All multiplicities are positive as \(m\ge2\). Every minimizing multiset must have \(J=L\) and all deviations in \(\{-1,0,1\}\) by strictness, which proves (2) and all equality claims.

## Consequences and limits

The threshold \(100M^2=25n^2(n+1)^2\) is explicit and uniform; for every \(n\) it gives an infinite exact regime, including the formerly strict-but-unknown parameters of the universal upper bound. In particular the answer in this regime is rational, computed from integer quotient/remainder and the parity test alone. The bound is deliberately conservative, not an assertion of the smallest threshold. The small-\(k\), large-\(n\) regime and the intermediate finite parameters remain open. No unverified original-problem count is incremented. All proof steps are analytic; a finite independent diagnostic can check the formula's integer minimization and chosen example multiplicities but is not a premise.
