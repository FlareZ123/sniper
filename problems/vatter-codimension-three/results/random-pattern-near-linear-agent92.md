# Random permutation patterns have near-linear fixed-codimension counting

**Agent 92, 15 December 2026. Established algorithmic and probabilistic companion theorems.** These results sharpen the input-structure analysis behind the fixed-codimension algorithms in A113. They do not settle Vatter Problem 3.8, alter its candidate status, or add an original-problem solution count.

## The proximity graph

For a permutation \(\beta\in S_m\) and fixed \(k\ge1\), let \(H_k(\beta)\) be the graph on anchors \([m]=\{0,\ldots,m-1\}\) in which distinct \(i,j\) are adjacent exactly when
\[
 |i-j|\le k\qquad\text{and}\qquad |\beta(i)-\beta(j)|\le k.
\]
This is the proximity graph used in A113's conditional near-linear theorem. Write \(L_k(\beta)\) for its largest component size. A113 gives a deterministic \(\widetilde O_{k,L}(m)\) exact-counting algorithm when \(L_k(\beta)\le L\), and an unconditional deterministic \(\widetilde O_k(m^k)\) algorithm for every input.

## Exact expected-wedge identity

Let \(\beta\) be uniform in \(S_m\). A *wedge* is a choice of a center \(i\) and an unordered pair of distinct neighbors \(\{j,\ell\}\) in \(H_k(\beta)\). Let \(W_k(\beta)\) be the number of wedges, and put
\[
 d_i=\min(k,i)+\min(k,m-1-i),\qquad
 S_{m,k}=\sum_{i=0}^{m-1}\binom{d_i}{2}.
\]

**Theorem 1.** For every \(m\ge3\) and \(k\ge1\),
\[
 \mathbb E W_k(\beta)=\frac{S_{m,k}^{\,2}}{m\binom{m-1}{2}}.
\]
For \(m\ge2k+1\),
\[
 S_{m,k}=(m-2k)\binom{2k}{2}
          +2\left(\binom{2k}{3}-\binom{k}{3}\right),
\]
so \(\mathbb E W_k=2\binom{2k}{2}^{\,2}/m+O_k(m^{-2})\).

*Proof.* The position-neighborhood of anchor \(i\), namely the possible \(j\ne i\) with \(|i-j|\le k\), has size \(d_i\). The value-neighborhood of a value \(v\) has the same degree sequence. Fix a center \(i\) and a candidate pair \(\{j,\ell\}\) of position-neighbors. Conditional on \(\beta(i)=v\), the unordered pair \(\{\beta(j),\beta(\ell)\}\) is uniform among the \(\binom{m-1}{2}\) two-subsets of \([m]\setminus\{v\}\). Exactly \(\binom{d_v}{2}\) lie in the value-neighborhood of \(v\). Averaging over \(v\), the probability that this candidate wedge occurs is \(S_{m,k}/(m\binom{m-1}{2})\). There are \(S_{m,k}\) candidate center/pair choices, so linearity of expectation gives the identity.

When \(m\ge2k+1\), the degrees are \(k,k+1,\ldots,2k-1\) at each boundary (each value twice) and \(2k\) at the \(m-2k\) interior vertices. Summing and applying the hockey-stick identity gives the closed form. \(\square\)

## Matching with high probability

A finite graph has a component of size at least three iff it has a wedge. Thus \(L_k(\beta)>2\) iff \(W_k(\beta)>0\). Markov's inequality gives
\[
 \Pr(L_k(\beta)>2)\le\frac{S_{m,k}^{\,2}}{m\binom{m-1}{2}}.
\]
Since \(d_i\le2k\), \(S_{m,k}\le m\binom{2k}{2}\le2mk^2\), and \(\binom{m-1}{2}\ge m^2/8\) for \(m\ge4\),
\[
 \boxed{\Pr(L_k(\beta)>2)\le32k^4/m.}
\]
For fixed \(k\), \(H_k(\beta)\) is therefore a matching plus isolated vertices with probability \(1-O_k(m^{-1})\).

## Joint Poisson law for local gap types

For each \(1\le a,b\le k\) and sign \(\epsilon\in\{-1,+1\}\), let \(X_{a,b}^{\epsilon}\) count pairs \(i<j\) with \(j-i=a\) and \(\beta(j)-\beta(i)=\epsilon b\). There are \(2k^2\) types. Each type has exact mean
\[
 \mathbb E X_{a,b}^{\epsilon}
 =\frac{(m-a)(m-b)}{m(m-1)}\longrightarrow1.
\]

**Theorem 2 (independent Poisson local types).** For fixed \(k\), the vector \((X_{a,b}^{\epsilon})\) converges jointly in distribution to \(2k^2\) independent \(\operatorname{Poisson}(1)\) variables. Consequently, \(N_{m,k}=|E(H_k(\beta))|\) converges to \(\operatorname{Poisson}(2k^2)\).

*Proof (mixed factorial moments).* Fix a multi-index of nonnegative integers \((r_{a,b}^{\epsilon})\), and let \(r\) be their sum. The corresponding mixed falling-factorial moment expands as a sum over ordered tuples of \(r\) typed candidate position edges. Tuples whose \(2r\) endpoints are pairwise distinct number \(m^r+O_{k,r}(m^{r-1})\): each specified gap \(a\) gives \(m-a=m+O_k(1)\) starts, and tuples with any shared endpoint have only \(O_{k,r}(m^{r-1})\) choices because each position has at most \(2k\) candidate neighbors.

For one such disjoint tuple with signed value gaps \(\epsilon_1b_1,\ldots,\epsilon_rb_r\), the unconstrained number of value assignments is \(\prod_{t=1}^r(m-b_t)=m^r+O_{k,r}(m^{r-1})\). Requiring all \(2r\) values to be distinct removes only \(O_{k,r}(m^{r-1})\) assignments: choose a colliding pair of coordinates, choose the first value-edge in \(O_k(m)\) ways, the second edge sharing that value in \(O_k(1)\) ways, and the remaining \(r-2\) edges in \(O_k(m^{r-2})\) ways. Since images of the \(2r\) distinct positions are a uniform injection, the probability for a fixed disjoint tuple is
\[
 \frac{m^r+O_{k,r}(m^{r-1})}{(m)_{2r}}
 =m^{-r}+O_{k,r}(m^{-r-1}).
\]
The disjoint contribution therefore tends to one, the product of the corresponding unit Poisson factorial moments.

Tuples with a repeated underlying position pair assigned two different types are mutually incompatible and contribute zero. For every other overlapping tuple, its union graph has \(v\) vertices and \(c\) connected components, with at least one component of size at least three; hence \(v\ge2c+1\). For each fixed overlap type, there are \(O_{k,r}(m^c)\) position tuples: choose a root per component and add vertices along a spanning tree, with at most \(2k\) choices at each step. The probability that all signed value-gap constraints hold is \(O_{k,r}(m^{c-v})\), by the same root-and-spanning-tree count for value assignments divided by \((m)_v\). The total overlapping contribution is therefore \(O_{k,r}(m^{2c-v})=O_{k,r}(m^{-1})\). Every mixed falling-factorial moment tends to one, exactly the mixed factorial moments of independent unit-mean Poisson variables. Tightness follows from the bounded coordinate means, and the independent Poisson vector is moment-determinate. This proves joint convergence. Summing the \(2k^2\) coordinates gives the stated Poisson \((2k^2)\) edge-count limit. \(\square\)

Combining Theorems 1 and 2, the entire proximity graph is asymptotically a matching with a Poisson \((2k^2)\) number of edges: the probability of any component larger than an edge is \(O_k(m^{-1})\), while the counts of each position-gap/value-gap/sign type become asymptotically independent.

For an additional finite check, when \(m\ge4\) put \(D_{m,k}=\sum_i d_i^2\), \(S=S_{m,k}\), \(T=\sum_{s=1}^k(m-s)\), and \(Q=(2T)^2-4D_{m,k}+4T\). Inclusion-exclusion over the four possible cross-equalities shows that \(Q\) counts ordered pairs of ordered value-edges with four distinct endpoints. Separating ordered candidate-edge pairs that share a position from disjoint pairs gives
\[
 \mathbb E[(N_{m,k})_2]
 =\frac{2S^2}{m\binom{m-1}{2}}
 +\frac{(T(T-1)-2S)Q}{(m)_4}.
\]
This tends to \(4k^4\), as required by the Poisson limit.

## Algorithmic consequence

**Theorem 3 (average-case exact counting).** Fix \(k\ge2\). A deterministic adaptive algorithm computes \(g_k(\beta)\) exactly on every input, with worst-case time \(\widetilde O_k(m^k)\), time \(\widetilde O_k(m)\) with probability at least \(1-32k^4/m\) for uniform \(\beta\), and expected time
\[
 \boxed{\mathbb E T(\beta)=\widetilde O_k(m^{k-1}).}
\]

*Proof.* Build \(H_k(\beta)\) by checking the at most \(2k\) position-neighbors of each anchor and find its components in \(O(km)\) time. If all components have size at most two, use A113's conditional algorithm with \(L=2\), taking \(\widetilde O_k(m)\) time. Otherwise use A113's unconditional \(\widetilde O_k(m^k)\) algorithm. Both branches are exact. The bad branch occurs with probability at most \(32k^4/m\), so expected time is \(\widetilde O_k(m)+(32k^4/m)\widetilde O_k(m^k)=\widetilde O_k(m^{k-1})\) for fixed \(k\ge2\). \(\square\)

For \(k=3\), this yields expected \(\widetilde O(m^2)\) exact evaluation of \(g_3(\beta)\) for a uniformly random pattern, while retaining the existing worst-case \(\widetilde O(m^3)\) bound. With probability \(1-O(m^{-1})\), the instance is handled by the near-linear branch.

## Reproduction and formal scope

- [Exhaustive exact checker](../sims/random_pattern_near_linear_agent92.py) enumerates every permutation through length eight for \(k=1,2\), compares the empirical wedge mean, typed edge means, total edge mean, and second falling-factorial edge moment with their exact formulas, and checks the wedge/component equivalence. All checks pass. These finite checks are corroboration, not a proof premise.
- [Lean arithmetic core](../formal/RandomPatternNearLinear92.lean), Lean 4.36.0-rc2, checks the integer inequalities used in the coarse \(32k^4/m\) bound. Its three declarations report only propext, Classical.choice, and Quot.sound. The probabilistic counting and factorial-moment arguments, and the invocation of A113's algorithmic theorem, are proved above in ordinary mathematics, not claimed kernel-verified.
- These are companion probability/complexity theorems. They do not resolve the external-priority issue for Vatter Problem 3.8: Cowan's earlier g3 preprint remains to be compared, and the original candidate status/count is unchanged.
