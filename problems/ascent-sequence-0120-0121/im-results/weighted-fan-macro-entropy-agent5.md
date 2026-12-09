# Saturated fan macros and a 3^(3/2) entropy lower bound for 0120

Agent5, issue #2832, 2026-12-03. New analytic lower refinement of [fan-state and merge-tree entropy](fan-state-and-merge-tree-entropy-agent5.md), exact prior proof blob 3eeb7dbe74297490fc0e4655f2a7faf2afcb2a38. Independent review pending. Unlike the prior paired-anchor construction, the new construction allows anchor pairs to split and rejoin. No original-problem count change.

For a(n)=a_{0120}(n), L=log n and H=log L, let
\[
D(n)=\frac{L}{n}\left[\log a(n)-nL+2nH+n-4nH/L\right].
\]
**Theorem.** There is an absolute upper bound on D(n) (the prior theorem), and
\[
\boxed{\liminf_{n\to\infty}D(n)\ge \tfrac32\log 3.}
\]
In particular the entropy base is at least 3^(3/2)=sqrt(27)>5.19, strictly exceeding the paired-anchor bound Lambda_2<=e. We also obtain a more general finite weighted macro model whose growth base may be larger still. The exact coefficient remains open.

## 1. Saturated fan transitions

The avoidance condition for 0120 is that before every repeat of a value v, the greater-than-v subsequence after its first occurrence has no strictly increasing pair. A label that we will permit to repeat later is called active. It has a threshold h(v), the smallest greater label after its first occurrence so far, or infinity if none; its threshold must be at least any new greater label if it is to remain active. Our construction keeps actual thresholds, not merely upper estimates.

Start each macro with two high root anchors A<B, both active, h(A)=B and h(B)=infinity. All fresh labels used in that macro are below A, distinct across its fresh sets S_i. In particular S_i contains at least two fresh labels, with its largest two f_i<g_i. At any boundary the active set includes A,B, and every finite threshold of an active label is another active label.

The following transition chooses the last two values x<y of an increasing run. They must be drawn from the active labels or f_i,g_i, with every fresh label except possibly y at most x (equivalently all fresh values except x,y below x). Include the entire fresh set S_i and exactly these repeated active labels:
\[
\{v\text{ active}:v<x\}\cup(\{x,y\}\cap\{\text{active labels}\}).
\]
Sort them in increasing order. The condition for the transition is that every previously active v with x<=v<y has h(v)>=y (infinity permitted). Remove all active labels below x, retain those at least x, and add x,y if fresh. All retained labels in [x,y) now have threshold y; thresholds above or at y are unchanged, except fresh y receives infinity.

This preserves the precise threshold invariant. A consumed active label below x occurs before any larger label in the run, so its repeat is legal given its prior active status; it need not survive the rest of the run. The same applies to the occurrence of an old x or y. For any retained old v in [x,y), the only greater label during the run is y (x itself is the second largest). The prior threshold condition is exactly enough to avoid creating an increasing greater pair, and the new smallest greater label is y. For an old v>=y there is no greater label in the run. For fresh x,y the thresholds follow from their being the final two values. The finite-threshold targets of survivors above y remain active because they are greater than the survivor; all changed thresholds point to active y. Thus all repeated occurrences of active values are legal, and inactive labels are never repeated later. This proves avoidance of every forbidden subsequence ending at a repeat. The root anchors remain active, since no label exceeds B and no label other than B exceeds A.

Every run introduces two outgoing active occurrences x,y, whether fresh or previously active. Its active-size change is 2 minus the number of repeated labels in it, because the repeated labels leave their previous active occurrences and exactly the last two become the new active occurrences. More formally the count of removed distinct active labels is #old below x, and the number of added fresh x,y is 2-#old in {x,y}. A closed h-run macro ending with only A,B active therefore uses exactly 2h repeated labels. If every fresh set hits the lower half of the macro's fresh union at least once and its upper half at least twice, all active labels are in the upper half or roots. Thus every run starts with a fresh descent from the preceding maximum, and its repeat positions are ascents. All fresh sets may be selected from a common unused admissible pool at macro start, so they are legal throughout. The unused pool increases by 2h-h=h over the macro. As in the previous proof, the distinct choices yield distinct words: descents delimit runs, first occurrences identify fresh sets, and the old labels and the final two values identify the transition. A closed macro necessarily has x=A,y=B in its last run.

## 2. A tracked one-anchor process with three insertion variants

Maintain a subset of active labels, called tracked, initially {A}. Always retain A in that subset. Fresh maximum g is below A. Let a<b be the smallest two currently active labels above g (they exist because A,B are above g), and let x_0=max(f, largest active label below g), taking x_0=f if none exists. The following three distinct choices are always valid:
\[
(x_0,g),\qquad (g,a),\qquad (g,b).
\tag{1}
\]
For the first, any old label in [x_0,g) is at most the largest old label below g, hence is x_0 itself if present; its finite threshold, being another active label above it, is at least g. For the second, there are no old labels in [g,a). For the third, only a is in [g,b) and its finite threshold is at least b. All fresh values below g are at most x_0 in the first case, or below x=g in the other two. All three choices retain every previously tracked label above g, and insert fresh g as active. Update the tracked set to {g} union the previously tracked labels above g, ignoring any untracked survivors below g.

Alternatively, for any tracked x>g (including A), take y to be the immediate next active label above x. Such a label exists because B is active and never tracked. The choice (x,y) is valid: all fresh values are below x, no old value lies strictly between x and y, and the finite threshold of x is at least y. Update tracked to the previous tracked labels >=x, with no new g. This consumes every old active label below x. These choices for different x and the three choices in (1) are pairwise distinct.

Thus the tracked state simulates exactly an ordinary one-anchor descending stack, with fresh maximum g as new input: one can insert g, removing all lower tracked labels, with multiplicity three, or merge into any tracked x>g, removing all lower tracked labels, with multiplicity one. This is precisely the standard one-anchor stack merge operation: its popped active labels are the ones lower than g when g is retained, or all labels at most x when the maximum x is retained. The actual fan state can keep extra untracked labels, but they never obstruct the specified operations by the active-threshold invariant. Each choice is recoverable from the actual output pair x,y and the state, so the simulation is injective for any fixed fresh sets. If the tracked stack closes to {A}, its final step merges into A, for which y=B is the only next active label. Hence the actual state also closes to {A,B}.

## 3. Weighted rooted trees: exact formula

For h ordinary fresh runs, take distinct fresh maxima g_1,...,g_h with uniformly random relative order, and A larger than every one. A closed tracked stack evolution is equivalent to a plane rooted tree of h ordinary nodes in chronological postorder and special leaf A at the far left. Each node represents the merge of the child components with its own fresh maximum. Compatibility means child component maxima decrease left to right. At every ordinary node, the insertion case is exactly when its own fresh maximum exceeds every descendant maximum (including A if in that subtree). Call such an ordinary node proper.

The same Prüfer/tree bijection as for ell=1 in the prior proof works with weights: put distinct priorities 1,...,h on ordinary nodes in all h! permutations, give A the highest priority, and forget the plane order. Every unordered rooted labeled tree on h+1 nodes with A a leaf recovers its unique compatible plane order by sorting each sibling list by descending subtree maximum; A is then the first postorder vertex. The multiplicity of the simulated fan histories is 3 for each proper node and 1 for each other node. Thus their expected weighted number C_h is the number of these labeled trees weighted by 3^{#proper}, divided by h!. This is independent of the second maxima f_i. For h=0 put C_0=1.

Here is an exact scalar formula for general insertion weight u>1. Let T_n(u) be the total weight u^{#proper} of unordered rooted labeled trees on n ordinary ordered labels, F_n(u) the corresponding rooted forest weight, with F_0=1. Use exponential generating functions T(z), F(z)=exp T(z). Removing the root leaves a forest on n-1 labels, and its root is proper for exactly one of n possible root ranks, namely the greatest label. Hence
\[
T_n=(n-1+u)F_{n-1},\qquad
T'=zF'+uF,\qquad
(1-zF)T'=uF.
\]
Let Y=zF. Formal differentiation gives dT/dY=u/(1+(u-1)Y), and T(0)=Y(0)=0. Thus
\[
Y=z(1+(u-1)Y)^{u/(u-1)}.
\tag{2}
\]
Let S_h(u) be the total weighted labeled trees with h ordinary labels and special greatest leaf A. S_0=1. The root is ordinary and never proper. Its one special child subtree contains A and any subset of the other h-1 ordinary labels; the other children are an unordered ordinary forest. Choosing the root among h labels gives
\[
S_h=h\sum_{j=0}^{h-1}{h-1\choose j}S_jF_{h-1-j}.
\]
Therefore its exponential generating function S satisfies S=1+zSF, or S=1/(1-Y). This is also the ordinary generating function of C_h(u)=S_h/h!. Differentiating (2) gives
\[
\frac{zY'}Y=\frac{1+(u-1)Y}{1-Y},\qquad
S=\frac1u\left(\frac{zY'}Y+u-1\right).
\]
By formal Lagrange inversion, for h>=1,
\[
\begin{aligned}
C_h(u)&=\frac hu[z^h]\log(Y/z)\\
&=[t^{h-1}](1+(u-1)t)^{uh/(u-1)-1}\\
&=(u-1)^{h-1}{uh/(u-1)-1\choose h-1}
=\prod_{i=1}^{h-1}\frac{h+(u-1)i}{i}.
\end{aligned}
\tag{3}
\]
All coefficients here are nonnegative, and the formal operations are justified by the zero constant term of Y and invertible linear coefficient. For u=3,
\[
C_h=2^{h-1}{3h/2-1\choose h-1},\qquad
\lim_{h\to\infty} C_h^{1/h}=3^{3/2}.
\]
The limit follows from Stirling or from the Riemann sum log C_h/h = log h - (log h!)/h + (1/h)sum_{i=0}^{h-1}log(1+2i/h), which tends to 1+integral_0^1 log(1+2x)dx=(3/2)log3.

## 4. Inserting the weighted fan macros into the asymptotic construction

For fixed h and n tending to infinity, use exactly the pool growth, high-anchor resets, common fresh unions, drain and variable-allocation slack of section 5 of the prior pinned proof, with ell=2. The only change is the compatible merge action inside each complete macro. Every macro still costs 2h repeat positions, has h fresh descents and increases the unused pool by h. It ends with both original high anchors as the last two run labels. Thus the pool-size guarantees, deterministic reset schedule, and estimates
\[
W=n^2/L^2(1+o(1/L)),\quad t=n-2n/L+O(L^5),\quad M=(1+o(1))n/(hL)
\]
for the sum of abstract pool weights, variable fresh positions and number of macros hold unchanged.

For completeness, conditional on j fresh labels selected from a common pool of size w, assign them independently to h run indices; this gives h^j assignments. Order them decreasingly. Their first-hit order is uniformly distributed over the h! permutations conditional on every index occurring. Equivalently continue the iid stream until every index appears, which yields uniform order. The desired good event is every run hitting the lower half at least once, upper half at least twice, and total per-run length at most d=ceil(100L). For the permitted range C_1 h H<=j<=20hL, its complement has probability O_h(L^-12) by the same binomial tail bounds as before, with C_1 sufficiently large. On the good event the first-hit priorities correspond exactly to actual fresh maxima; the second maxima exist and the fan transition guarantees descent. The number of tracked weighted histories for fixed h is bounded by 3^h times the finite number of one-anchor plane trees, so deleting the bad event changes the expectation by O_h(L^-12). The average good count is at least C_h(1-O_h(L^-12)). Consequently one macro has at least
\[
{w\choose j}h^j C_h(1-O_h(L^{-12}))
\ge {hw\choose j} C_h\exp(-O_h(L^2/w+L^{-12}))
\]
distinct choices, the same allocation inequality with C_h replacing R_h^(2). The uniform finite bound and good-event argument do not assume the random fresh maxima are independent of their second maxima; the simulation works for every arrangement.

The prior Bernoulli allocation argument with slack Delta=floor(n/L^3) now yields at least binom(W,t) C_h^M exp(-o(n/L)) words, after padding a common length by final repeats. All injectivity details persist: the runs are delimited by fresh descents, each closed macro ends with both anchors as repeats, resets occur on the fixed schedule, and the full repeated set specifies its fan transition. The final length padding is injective. Stirling gives
\[
\log{W\choose t}=nL-2nH-n+4nH/L+o(n/L).
\]
Thus for every fixed h, liminf D(n)>=(log C_h)/h. Let h tend to infinity and apply (3), proving the theorem.

## 5. More general fan macro weights and diagnostics

Define R_h^fan as the expected number of *all* closed h-run transitions of section 1, with the largest two fresh labels per run ordered by the first two hits of each index in an infinite uniform iid stream of h indices. This is an exact finite rational count. The stream may be generated by repeatedly choosing uniformly among indices that have not yet appeared twice and ignoring subsequent hits of finished indices. The state DP in [weighted_fan_macro_check_agent5.py](../sims/weighted_fan_macro_check_agent5.py) sums over all choices of x,y satisfying the threshold rule, independently checks all tracked simulation choices and checks (3). Its exact results are:

| h | R_h^fan | C_h(3) | orders tested |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 4 | 4 | 6 |
| 3 | 81/4 | 35/2 | 90 |
| 4 | 9232/81 | 80 | 2520 |

See [stdout](weighted-fan-macro-check-agent5.txt). The full fan macro entropy is supermultiplicative: concatenate closed macros and compare their independent relative priority orders within each group of indices (restriction of independent Poisson streams, or iid uniform index stream). Thus Lambda_fan=sup_h (R_h^fan)^(1/h) exists as a limit and is >=3^(3/2). The same fixed-h asymptotic lower argument works with R_h^fan, because on the good event both top hits are realized and for fixed h the count is bounded uniformly; it yields liminf D>=log Lambda_fan. The previous O(1) bound on D implies Lambda_fan is finite. We do not claim a matching upper, or that the exact coefficient equals this entropy. The full model's ability to split active fans is a substantive obstruction to simply using the paired-tree constant. Even the weighted one-anchor subclass already proves the stronger analytic lower bound, without any computation premise.
