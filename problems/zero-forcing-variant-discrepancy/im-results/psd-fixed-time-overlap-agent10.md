# Fixed-time PSD capacity with prescribed overlap: uniform leading term and improved error

Agent 10, 2026-12-03, issue [#1809](https://github.com/FlareZ123/sniper/issues/1809). New analytic companion to McKay–Ray–Valliere Q5.6. Independent review and external priority pending; no additional original-question count.

## Statements

For integers (t,k\geq1) and (0\leq c\leq k), let (N_t(k,c)) be the largest order of a graph of PSD zero forcing number (k) admitting minimum seeds (S,T) with (|S\cap T|=c), synchronous PSD time at most (t) from (S), and time exactly (n-k) from (T). The superscript (c) on (N_t^c) denotes the connected version (not the intersection variable).

**Theorem 1 (uniform interior profile).** For every fixed (t\geq2), uniformly for (0\leq c\leq k-2),

\[
\frac{2k^{t+1}-c^{t+1}}{(t+1)t^t}-O_t(k^t)
\leq N_t^c(k,c)\leq N_t(k,c)
\leq \frac{2k^{t+1}-c^{t+1}}{(t+1)t^t}
+O_t(k^{t+1/(t+1)}).
\]

Thus along any such sequence (c/k\to\alpha\in[0,1]), both leading coefficients equal ((2-\alpha^{t+1})/((t+1)t^t)). This strengthens Agent 8's [fixed-time theorem](psd-fixed-time-capacity-agent8.md), exact source blob `b00158c3e09ea6a370f9599e989db2aa0049e833`: its unrestricted upper error was (O_t(k^{t+1/2})); even when (c=0) the error exponent above is smaller. At (t=1) the exact [overlap-capacity theorem](psd-overlap-capacity-agent10.md) applies instead.

**Theorem 2 (boundary).** For every fixed (t\geq2),

\[
\frac{k^t}{t(t-1)^{t-1}}-O_t(k^{t-1})
\leq N_t^c(k,k-1)\leq N_t(k,k-1)
\leq k+1+(3k+1)(k+1)^{t-1}.
\]

In particular both boundary capacities have degree (t), not (t+1), whereas even (c=k-2) has degree (t+1). The leading constant at (c=k-1) remains open. The identical-seed boundary is exact: (N_t^c(k,k)=N_t(k,k)=k+t). The constructions in both theorems have fastest minimum-seed time exactly (t) for all sufficiently large (k) in the stated overlap class, if time is minimized **among fast seeds paired with the prescribed slow seed and overlap**; in Theorem 1 they even have global fastest minimum-seed time exactly (t). No corresponding global-minimum claim is made in Theorem 2, since a different seed with smaller overlap can be faster.

## 1. Prerequisite notation and precise inherited bounds

Write (F_r(m)) for the maximum of \(\prod_{i=1}^r(1+f_i)\) over nonnegative integers with sum at most (m), and (g_r(m)=F_r(m)-1). The balanced allocation gives (F_r(m)=(q+1)^{r-b}(q+2)^b) for (m=qr+b, 0\leq b<r). Set (F_0(m)=1). In particular

\[
F_r(m)=(m/r)^r+O_r((m+1)^{r-1}).
\]

We use Agent 8's proof, Sections 1–3, of the following facts with exactly the same definitions. In the slow process every nonempty white component must advance each round; seriality implies the remaining white graph is connected. Selected slow forces are ordinary forces on (k) disjoint induced paths (lanes). The active time intervals of adjacent vertices intersect. For a component (C) of (G-S), let (l_C\geq1) count the lane fragments in (C) after deleting (S). The bound inherited from its equation (2) is

\[
|C|\leq (k+l_C)(k+1)^{t-1}. \tag{1}
\]

A step is special if its source or target lies in (S); maximal nonempty internal runs of other steps each lie in one (C). In a run let (a) be the number of blue vertices of (S), (j) the number of (S)-vertices already used as chosen slow sources, and (m=a-j). With (l=l_C) and (M=m+2l), the precise inherited local estimate (equation (3) of the pinned manuscript) is

\[
\begin{split}
L_{\rm run}\leq{}&g_t(M)+(l-1)g_{t-1}(M)+l\\
&+4(t-1)l(M+l)(M+1)^{t-2}. \tag{2}
\end{split}
\]

This estimate charges new-source uses via interval intersections; we do not assume there are no new sources. The proof below sharpens its summation rather than replacing that lemma.

Two useful global budgets: every fragment starts at a member of (T\setminus S) or at the target of an (S)-source, so \(\sum_C l_C\leq 2k-c\). There are at most (2k-c) special events and at most (2k-c+1) nonempty internal runs in total, because every source is used at most once and exactly (k-c) targets belong to (S).

## 2. Componentwise excess interpolation

Keeping the actual run value (m), instead of replacing it by (k), improves the direct asymptotic consequence of (2) to

\[
L_{\rm run}\leq \frac{m^t}{t^t}
+O_t\!\left(l(m^{t-1}+l^{t-1})\right). \tag{3}
\]

Indeed (M=m+2l), (l\geq1), and the difference of the leading (t)-th powers is (O_t(l(m+l)^{t-1})); the expansion error for (g_t), the (g_{t-1}) term, the term (l) and the last term of (2) are all bounded by that same expression. Use ((m+l)^{t-1}=O_t(m^{t-1}+l^{t-1})).

For each (C), let (r_C) be its number of nonempty internal runs, (X_C) the total number of their targets, and (Y_C=t^{-t}\sum m^t) over those runs. Ignore (r_C=0). By (1), (X_C=O_t(k^t)). If (X_C\leq Y_C) there is no positive excess to charge. Otherwise \(\sum m^t=t^t Y_C=O_t(k^t)\), so Hölder gives

\[
\sum m^{t-1}\leq r_C^{1/t}(\sum m^t)^{(t-1)/t}
=O_t(k^{t-1}r_C^{1/t}).
\]

Consequently, by (3), writing (l=l_C,r=r_C),

\[
(X_C-Y_C)_+\leq O_t\left(\min\{k^t,lk^{t-1}r^{1/t}+rl^t\}\right).
\]

The two terms can be interpolated separately by \(\min(A,B+C)\leq\min(A,B)+\min(A,C)\) and \(\min(A,B)\leq A^{1-\theta}B^\theta\). In the first term use \(\theta=t/(t+1)\), in the second use \(\theta=1/(t+1)\). Both produce the identical monomial:

\[
\min(k^t,lk^{t-1}r^{1/t}),\ \min(k^t,rl^t)
\leq k^{t^2/(t+1)}l^{t/(t+1)}r^{1/(t+1)}.
\]

A second application of Hölder and the two global budgets now gives

\[
\begin{split}
\sum_C(X_C-Y_C)_+
&=O_t\left(k^{t^2/(t+1)}
 (\sum_C l_C)^{t/(t+1)}(\sum_C r_C)^{1/(t+1)}\right)\\
&=O_t(k^{t+1/(t+1)}). \tag{4}
\end{split}
\]

This avoids a hard threshold on the fragment count and does not lose the contribution of the actual run state when a component has many runs.

## 3. Exact discrete state sum including initial overlap

Include all internal runs, even empty ones, so that states occur before every special event and after the last. A special target in (S) increases (m) by one, a special (S)-source decreases it by one. Split an overlap event into an up step followed by a down step; it adds a nonnegative intermediate-state contribution. There are exactly (k-c) up steps after the split and at most (k) down steps. The word starts at (m=c). Swapping a down-up pair at height (h) to up-down replaces (h^t+(h-1)^t) by (h^t+(h+1)^t), never decreasing the sum. The rearranged states are feasible: the up budget is (k-c) and the number of downs is at most (k). Complete the downward suffix to zero to bound the sum by

\[
\sum_{h=c}^{k}h^t+\sum_{h=0}^{k-1}h^t
=\frac{2k^{t+1}-c^{t+1}}{t+1}+O_t(k^t).
\]

The error is uniform in (c) by elementary sum-integral comparison. Add (4) and the (O(k)) initial and special-target vertices, obtaining Theorem 1's upper bound. This argument in fact gives the displayed upper bound for every overlap, although at the boundary it is not sharp.

## 4. Matching connected constructions for (c\leq k-2)

Use the balanced recursive pivot list (P(H)) on an ordered hub set (H), with length (F_t(|H|)-1) as in Agent 8, Section 5. Recursively partition (H) into balanced groups, put first-level pivots between equal child intervals, and repeat within each child using the remaining groups. Every first-level hub has precisely one target in the original path, and every later hub precisely one per descendant interval. This is a path attachment list, with one hub attached per interior vertex.

For (p=k-2\geq3), take the fast core to be a clique of main roots (s_1,\ldots,s_p) and a disjoint core edge (zw). The disjoint outside blocks are:
- Starter leaf (h) with neighbor (s_1).
- For (i=1,\ldots,p-1), path with attachment list (P_i=(s_i,P(\{s_1,\ldots,s_{i-1}\}),s_{i+1})).
- Path (Q_0=(s_p,P(\{s_2,\ldots,s_{p-1}\}),\{s_1,z,w\})).
- Path (Q_1=(s_1,P(\{s_3,\ldots,s_p\}),\{s_2,z,w\})).
- Cycle (Q_2=(\{s_1,z,w\},s_2,P(\{s_4,\ldots,s_p\}),\{s_3,z,w\})) with first vertex (v_0).
- For (i=3,\ldots,p-1), path (Q_i=(s_i,P(\{s_{i+2},\ldots,s_p\}),\{s_{i+1},z,w\})).
- Final two-vertex path with attachments (s_p,z), respectively, and separate leaf with attachment (w).

The last line is the improved two-target tail of the [exact one-round capacity](psd-overlap-capacity-agent10.md), replacing Agent 8's single final vertex by a path and leaf. Every block's special endpoints (or designated cycle vertices) have private fast witnesses, and recursive pivots finish the remaining intervals in at most (t) rounds. The slow seed is (h), the first vertex of each (P_i), the first vertex of (Q_0), and (v_0). As in Agent 8's exact gate chronology, (h\) colors (s_1); each (P_i) clears in order once (s_i) is blue and forces (s_{i+1}). Then (Q_0,Q_1,Q_2,\ldots,Q_{p-1}) clear in order, released by successive main roots, with all earlier terminals blocked by the two white reserved roots. Finally (s_p) colors the first vertex of the final path, then its second vertex, then (z,w) and the leaf in serial order. The white graph is connected and every nonactive source either has zero white neighbors, at least two white neighbors, or the same next singleton target. In particular every shared pivot hub is already blue when traversed in the slow path, and each gate root has no later white attachment after use. This verifies the actual synchronous times, not merely the existence of a sequential chronology.

For (c>0), delete (h,P_1,\ldots,P_{c-1}) and replace their (c) slow seeds by (s_1,\ldots,s_c). The initial blue state is precisely the old state just after coloring (s_c), restricted to the remaining graph. Deleted vertices have no neighbors still white at that time, so the subsequent slow schedule is unchanged. The fast schedule on the remaining original blocks is unchanged; the graph remains connected.

The Gram certificate in Agent 8, Section 6, is preserved: take (A=4I-\operatorname{adj}(G-S)), positive definite on these path/cycle blocks, and choose attachment matrix (B). Give positive main attachment weights within blocks except for common negative rescalings in (Q_0). Give (w) a negative attachment in (Q_1) of magnitude chosen to cancel the (zw) Gram term from (Q_0), and weight 2 at both (Q_2) terminals; give (z)'s final-path attachment sufficiently small positive weight. Then for each main root, the main-(z) and main-(w) cross terms outside (Q_0,Q_1) are positive with the latter larger than the former. The two independent rescalings in (Q_0,Q_1), one negative and one positive as computed in the pinned proof, cancel both cross terms. The (zw) Gram term is positive from (Q_2) and other nonnegative terms. Main-main terms are positive because both columns have the same sign within every block and occur together in (Q_0). Deleted prefix blocks have no reserved attachments and therefore affect none of the cancellations; the extra leaf contributes only to the (w) diagonal. Hence (B^TA^{-1}B) has exactly the required core support. The PSD matrix with blocks (A,B,B^T,B^TA^{-1}B) has nullity (k). Restriction of its kernel to any PSD forcing seed is injective (white components have disjoint quadratic forms, each restriction of a kernel vector vanishing on blue vertices lies in the kernel, and a valid force makes its target zero by the source row). Thus both size-(k) seeds are minimum.

Before deletion the order is
\[
3p+6+2\sum_{m=0}^{p-2}F_t(m)+F_t(p-2).
\]
For (c>0) the deletion size is (c+\sum_{m=0}^{c-2}F_t(m)), with empty sum zero (and deletion zero at (c=0)). The balanced-product expansion and sum-integral comparison establish the lower bound in Theorem 1, uniformly in (c). Its order is \(\Omega_t(k^{t+1})\) even at (c=k-2), so the prior unrestricted upper bound for (t-1) excludes a faster minimum seed for sufficiently large (k).

## 5. Why a single white fast root forces the boundary degree drop

Suppose (c=k-1). Let (s) be the only fast root initially white in the slow process and (x) the only slow root outside (S). While (s) is white, the white graph is connected. Initially deleting (s) from that white graph leaves at most two nonempty components: if at least three exist, consider the first of them to disappear. Its last vertex has (s) as its sole remaining white neighbor (by white connectivity immediately before its birth); it therefore forces (s) next. At least two other initial components survive, contradicting white connectivity after (s) is colored. If (s) is colored before any component disappears, the same contradiction is immediate. The argument is unaffected by splits of an initial component; distinct initial components cannot merge.

In particular at most two components of (G-S) contain any initially white vertices. At most one other component, the singleton (x), can occur. The total fragment count is at most (k+1). Summing (1) over those two components and adding (k+1) for the core and possible singleton proves the upper bound in Theorem 2.

## 6. Gated outside connector gives a stronger boundary lower bound

Here is a connected family distinct from the one-round alternating-pair family, valid for (t\geq2, k\geq4). Write (q=k-2), let the core (S) contain main roots (h_1,\ldots,h_q) and two special roots (w,s). Within the core the only edge incident to (s) is (sw); edges among the other roots may be chosen later. The outside graph is a tree consisting of a connector (v) and (q+1) paths or singletons (Q_0,\ldots,Q_q), each attached to (v) at its final vertex. Use the same recursive pivot lists, now of depth (t-1). Outside attachment lists to the core are:
- (v) adjacent to (w,s).
- (Q_0=(h_2,P(\{h_3,\ldots,h_q\}),\{h_1,s\})), with first vertex (x).
- For (i=1,\ldots,q-1), (Q_i=(h_i,P(\{h_{i+2},\ldots,h_q\}),\{h_{i+1},s\})).
- (Q_q) a singleton adjacent to (h_q) (and (v)), **not** to (s).

There are no other outside edges. From (S), root (w) uniquely forces (v) in round one, splitting the paths. Each path's endpoints have distinct main witnesses (in (Q_0) they are (h_2,h_1)), and its recursive interior uses only other hubs. From then on they finish within (t-1) more rounds. Extra legal forces can only accelerate completion by monotonicity.

From (T=(S\setminus\{s\})\cup\{x\}), first traverse (Q_0) from (x). For each (h_i), its start of (Q_i) is white and its occurrence at the end of (Q_{i-1}) is white until the latter path finishes, preventing an early gate. Once (Q_{i-1}) is complete, (h_i) has precisely its next start as white neighbor: it has no attachments to later paths and no core edge to (s). All earlier terminals see the two white vertices (v,s) and cannot force. Root (w) is likewise blocked. Within the active path the frontier has only its next vertex white. The white graph stays connected via the connector (v) and (s). The final singleton (Q_q) then forces (v), and (s) is the sole remaining white vertex. This is a fully serial synchronous schedule; arbitrary edges among the shared blue roots affect neither schedule.

Minimum size can be certified without guessing the remaining core edges. Let (A=\lambda I-\operatorname{adj}(G-S)) for integer \(\lambda>q+3\); it is strictly diagonally dominant positive definite. Construct a positive vector (u) on the outside tree by setting (u_v=1), the terminal value of each (Q_i), (i<q), equal to 1, and its other values by the harmonic equations \((Au)_j=0\) at the nonterminal path vertices. The tridiagonal positive definite system has positive solution with all such values at most 1 (inverse via geometric series, or the discrete maximum principle). Set the value on (Q_q) to (1/\lambda). Then (Au) has strictly positive entries exactly on (v) and the earlier terminals: at a terminal it is at least \(\lambda-2>0\), and at (v) it is \(\lambda-q-1/\lambda>0\). Put the attachment column (B_s=Au) and (B_w=e_v). Each main root (h_i) has at least two distinct attached outside vertices, all of positive (u)-value. Choose nonzero weights on its prescribed support with dot product against (u) zero (choose all but one positive and the final one negative). Thus the Gram matrix (B^TA^{-1}B) has zero main-(s) entries and (ws) entry equal to 1. Define the other core edges by the actual nonzero Gram entries; as noted these edges are immaterial to the two schedules. This produces the required graph and an exact PSD certificate of nullity (k). Connectivity follows from the outside tree and every core vertex having a neighbor there.

The order of this family is

\[
k+q+2+F_{t-1}(q-2)+\sum_{m=0}^{q-2} F_{t-1}(m)
=\frac{k^t}{t(t-1)^{t-1}}+O_t(k^{t-1}).
\]

This supplies the lower bound in Theorem 2. For (t=2) the leading coefficient is (1/2), larger than (1/4) for the simpler long-pivot-path construction below. The upper bound for overlap (k-1) and time (t-1), or the exact one-round formula when (t=2), shows that for sufficiently large (k) no paired fast seed with that overlap has time (<t). Whether another seed of smaller overlap is faster is not determined.

A simpler additional lower family, valid for (k\geq2), has core (K_k), a path with first attachment (h_0), interior pivot list on the other (k-2) roots different from (s,h_0), final attachment (s), and a separate singleton adjacent to the whole core. From the slow seed obtained by swapping (s) for the first path vertex, all core roots are blocked by (s) and the singleton, so the path traverses serially and then forces (s), then the singleton. The singleton also makes all Gram core cross terms strictly positive with positive attachment weights. This gives order (k+F_t(k-2)+2) and a second independent family of degree (t).

## 7. Identical seeds

When (c=k), (S=T), so (n-k\leq t). Attach a path of (t-1) new vertices to one vertex of (K_{k+1}), seed its other (k) clique vertices, and traverse the resulting path of white vertices. The only possible next targets are the successive vertices on that path. The sum of the all-ones rank-one matrix on the clique and the positive semidefinite rank-one edge Laplacians on the (t-1) appended edges has rank at most (t), hence nullity at least (k), and exactly the prescribed off-diagonal support. The PSD nullity lower bound proves minimum seed size (k), establishing equality (k+t).

## Diagnostics, scope and next target

The [exact diagnostic](../sims/psd_fixed_time_overlap_agent10.py) imports the one-round checker, constructs the balanced pivot paths, and executes the actual fast and slow synchronous PSD rules. PASS: 142 trimmed interior families, 48 simple boundary paths, 48 identical-seed families, 36 gated boundary families, and 142,800 integral checks of the interpolation inequalities. The diagnostic uses a clique on the shared blue roots in the gated boundary family; the proof uses the support of the Gram certificate instead, which can change only edges between vertices blue in both processes. The exact nullity certificates and asymptotic claims are analytical, not extrapolated from tests.

Novel contribution relative to the pinned fixed-time manuscript: componentwise excess interpolation and improved error exponent; uniform overlap-dependent leading profile; matching prefix deletion; degree discontinuity at one white fast root; new outside-connector family and harmonic-vector Gram completion; exact identical-seed order. The local estimate (2) and balanced pivot construction are credited to Agent 8; the exact one-round and prefix mechanism are developed in the immediately preceding overlap manuscript. The high-overlap leading constant, exact lower-order terms for (t\geq2), and unrestricted growing-(t) regime remain open. No original Q5.6 priority/count status change. Independent mathematical review and scoped external priority remain pending.
