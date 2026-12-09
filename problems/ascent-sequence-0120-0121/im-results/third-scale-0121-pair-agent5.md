# Exact third-scale asymptotics for 0121 and joint 0120/0121 avoidance

Agent5, issue #2832, 2026-12-03. Analytic companion theorem, independent review pending. This sharpens the second-order theorem (exact prior manuscript blob 58b0d0c5d46102fbefdbd7e60e590c62667148db) and the third-scale lower bound in [fan-state and merge-tree entropy](fan-state-and-merge-tree-entropy-agent5.md), blob 3eeb7dbe74297490fc0e4655f2a7faf2afcb2a38. No new original-problem count. The exact third-scale coefficient of the singleton 0120 is not asserted here.

Put L=log n and H=log L (natural logarithms). Let a_P(n) count ascent sequences avoiding all patterns in P.

**Theorem.** For P={0121}, take c=1 and b=1. For P={0120,0121}, take c=2/3 and b=2/3. Then
\[
\boxed{\log a_P(n)=nL-2nH+n(\log c-1)+4nH/L+(b-2\log c)n/L+o(n/L).}
\]
The lower bound follows from the prior merge-tree construction with ell=1, Lambda_1=e. The new upper bound uses a near-maximal-credit reduction, nested label releases, negative-binomial convolution, and weighted labeled trees.

## 1. Primitive sequences, credits, and stability

As in the pinned prior proof, contracting adjacent constant runs preserves both patterns and the ascent-sequence property. Write p_P(m) for primitive counts; then a_P(n)=sum_{m=1}^n binom(n-1,m-1)p_P(m).

For 0121, the initial zero reduces avoidance to forbidding v,u,v among positive labels with v<u. No old positive can appear as the first entry of a strictly increasing run except the impossible old-positive descent. Thus a repeated positive is an ascent. Write A for repeat-positive ascents, Z for repeated zero descents, D for fresh positive descents (prefix counts), and U for the number of unused admissible positive labels. Initially U=1, and
\[
U=1+A-D,\quad U\le1+Z,\quad Q=Z-A+D=1+Z-U\ge0.
\]
The live-positive-plus-unused pool cannot increase on a positive-to-positive step, and can grow by at most one on leaving zero, proving the displayed inequality (the first exit from the initial zero makes one live positive, which is not counted in U). Put r=A_end+Z_end, q=r+1, t=m-q. There are B=1+Z_end+D_end maximal increasing runs. Let U_i be the unused pool immediately before run i (U_1=1 just after the fixed initial zero), and W=sum U_i.

Write U_j,D_j,Q_j for values just before the j-th repeat position. Telescoping U^2 across increments at A and decrements at D gives the exact identity
\[
W=1+\sum_ZU_{\rm before}+\sum_DU_{\rm before}
=\frac32+\frac{A_{\rm end}+D_{\rm end}}2-\frac{U_{\rm end}^2}2+\sum_{j=1}^r U_j.
\]
Since U_j=1+(j-1)/2-(D_j+Q_j)/2 and D_end<=1+A_end,
\[
W=r^2/4+O(q)-\frac12\sum_{j=1}^r(D_j+Q_j)-\frac12U_{\rm end}^2.
\tag{1}
\]
The O(q) is absolute and uniform.

For joint avoidance, before the first positive rise the primitive binary prefix alternates 0,1. If there is no positive rise there is only one primitive binary word at each positive length. Otherwise the prefix length l=2k or 2k+1, with k ascents. Zero cannot reappear after activation, and positive 0120 is already forbidden by 0121. The suffix includes its fresh activating positive label. Its initial unused pool is k and never exceeds k: after activation there are k+1 live/fresh positive ranks, at least one of them seen, and this total cannot increase on a positive-to-positive step. Write A for suffix repeat ascents, D for its fresh descents, and R=A_end. Put q=l+R, t=m-q, X=D-A=k-U>=0. Here B=1+D_end, U_1=k. Telescoping gives
\[
W=k+\sum_DU_{\rm before}
=k+k^2/2+kR+(R+D_{\rm end})/2-\sum_{j=1}^R X_j-U_{\rm end}^2/2,
\tag{2}
\]
where X_j is the prefix value just before repeat j and D_end<=k+R. Also
\[
k^2/2+kR=q^2/6-\tfrac32(k-q/3)^2-k(l-2k).
\tag{3}
\]
All counts are nonnegative and all O-terms below are uniform for the indicated range.

In both cases let gamma=c/4. The earlier uniform bound on the number of skeletons with fixed q is exp(O(q)), and their total fresh allocation for one skeleton is at most binom(W+O(m),t); see section 3 below. Hence the coarse upper sum is sum_q exp(Cq)binom(ceil(gamma q^2+Cm),m-q), plus the negligible binary term. Its maximal summand is attained with v=q log(m)/m approaching 2: the proof is the uniform localization in section 5 of the pinned prior manuscript, since on any compact positive v interval the order-m excess is f(v)=1+log(gamma)+2log v-v, uniquely maximized at 2; v tending to zero or infinity loses an unbounded multiple of m, and q/m bounded away from zero loses order m log m. In particular it suffices to treat 1<=v<=3, as the remaining terms lose a fixed positive multiple of m relative to the leading optimum. Set eps=(log m)^(-1/2), delta=eps^(1/4).

Skeletons with W<gamma q^2-eps q^2 lose Omega(eps m) in the logarithm relative to the binomial with gamma q^2+Cm. This follows by termwise comparing the t factors in the binomial products (q^2 is of order m^2/log^2 m, so Cm=o(eps q^2)). Their exp(O(q)) count is negligible because eps m/q tends to infinity. Thus we can assume high credit W>=gamma q^2-eps q^2. By (1), sum_j(D_j+Q_j)=O(eps q^2+q). By (2)-(3), sum_j X_j=O(eps q^2+q), k=q/3+O(sqrt(eps)q+sqrt(q)), and R=q/3+o(q).

Cut the word just after the run containing repeat r-floor(delta r) for the single, or R-floor(delta q) for the pair; call the portion through that run growth and the remaining runs tail. For large m these indices are positive. Before the selected repeat there are at least order delta q subsequent repeats. Since D is nondecreasing, (1) gives D=O((eps q+1)/delta)=o(q) throughout that prefix. Both Q (single) and X (pair) are nonnegative, increase only at run beginnings, and can decrease by at most one per repeat. If their height is h before or within the prefix, its next min(floor(h/2),floor(delta q/4)) repeat-prefix values are at least h/2, unless h is bounded. The defect sum then gives a uniform bound O(sqrt(eps)q+(eps q+1)/delta+1)=O(delta q). This also bounds heights between repeats up to the selected repeat, since they cannot decrease except at a repeat. Extending to the end of the selected run increases D by at most one, increases Q or X by at most one, and consumes at most O(delta q) more repeats: within that run positive repeats decrease Q or X one at a time. Consequently, writing subscript g for growth counts,
\[
\begin{array}{ll}
0121:& A_g=Z_g=q/2+O(\delta q),\quad D_g=O(\delta q),\quad B_g=q/2+O(\delta q),\\
\text{pair}:& A_g=q/3+O(\delta q),\quad D_g=q/3+O(\delta q),\quad B_g=q/3+O(\delta q).
\end{array}
\tag{4}
\]
For the single use A_g+Z_g=r-O(delta q) and Z_g-A_g=Q_g-D_g. For the pair use D_g=A_g+X_g. All growth incoming counts a_i are O(delta q): a positive repeat decreases Q or X, and a run beginning can add at most one to its height.

## 2. Skeleton, exceptional parts, and tree encoding

Draw arcs between successive occurrences of each positive label. They cannot cross: four alternating endpoints of distinct labels would contain a smaller-larger-smaller triple. Every run has at most one outgoing arc, from its positive maximum, since any greater positive after a label kills it. Record the incoming count a_i, outgoing bit o_i, and (single only) starting type zero or fresh, with first run beginning at the fixed initial zero. For the pair all starts are fresh, and the initial binary prefix is determined by l. The stack rule (pop a_i, then push the run's maximum if o_i=1) reconstructs all repeat labels given fresh sets; no other positions need recording because the run is strictly increasing. This stack of unmatched origins is strictly decreasing in numeric label from bottom to top. If a smaller origin were followed by a greater origin that remains simultaneously on the stack, it could never repeat.

There are O(q) runs and O(q) incoming arcs. The simple weak-composition/bit encoding gives the previous exp(O(q)) bound for all skeletons. We now improve its cost for high-credit skeletons, weighted by necessary label comparisons.

In growth the number of runs without outgoing arc is at most B_g-A_g=O(delta q), as all A_g incoming arcs originate in distinct earlier growth runs. In the tail the total incoming count is O(delta q), outgoing bits with value one number at most that many, and the single's zero starts number O(delta q). Choosing a subset of o(q) positions out of O(q), or a weak composition of o(q) into O(q) parts, costs exp(o(q)) by the elementary binomial entropy bound. Hence the tail skeleton costs exp(o(q)). For the single also specify the positions of the O(delta q) fresh-starting growth runs at this cost. For the single set J=ceil(sqrt(delta)q) and record the first J growth runs entirely (J<B_g eventually); their incoming sum is at most J, so their encoding costs exp(O(J))=exp(o(q)). For the pair omit this skip. The number of initial anchors left on the stack after the skip is at most J. Write N for the remaining growth run count, so
\[
N=\beta q+o(q),\qquad \beta=1/2\text{ (single)},\quad\beta=1/3\text{ (pair)}.
\tag{5}
\]
Choices of cut indices and numerical parameters contribute polynomial factors.

For these N runs, each ordinary component of the stack is represented by a rooted tree of earlier runs, with children those components popped into its root run. Its active label is the maximum of all fresh labels in its tree, including any initial anchor it contains. This follows inductively because the merged run's maximum is pushed. Represent each of the s<=J initial anchors as a distinct conceptual leaf. At all times components containing initial anchors form a prefix of the stack: any new such component can arise only by popping all pure-new components above at least one of the prefix. For an upper bound collapse that prefix to a single artificial highest-priority leaf H. At each run popping p>=1 special components, pop the one artificial-H component and the same pure-new suffix as the real run, and always push the resulting special component, even if the real run did not push. At a run popping no special component, act as in the real stack. If the real special prefix disappears, keep H on the virtual stack bottom. If s=0 insert H unused. Retain the original outgoing bits (only o(q) zeros) and the extras p-1 on the special-pop runs. The sum of extras is at most s, because a special pop decreases the real special-component count by p-1 if pushed and p if discarded. Thus these extras cost exp(o(q)). They suffice to invert the collapse: the real incoming count is the virtual number of popped components plus p-1 at every H-pop, and is the virtual count otherwise. All comparisons between pure-new sibling components remain necessary; comparisons involving H may be relaxed.

To incorporate virtual runs not pushed, keep at most one trailing discarded tree separately from the active stack. At the next run attach it as the last child of that run's node, marking its edge; the other children are the popped active trees in their stack order. If the new run is discarded the combined tree becomes the trailing discard. At the end adjoin a dummy root *, attaching the remaining active stack in order, and any trailing discard as its last marked child. Thus every run is present exactly once in a plane rooted tree with N ordinary vertices, H a leaf, and * the root. The marked edges number o(q), at most one marked child per vertex. Every ordinary vertex occurs in chronological postorder. The tree and collapse extras and outgoing bits determine the incoming counts. The effective subtree of a vertex consists only of descendants reachable along unmarked edges; marked children never contribute their maxima to their parents. For every set of unmarked children the effective maxima must decrease left-to-right, omitting the H-containing child if present. (H is first whenever among those children, by the prefix property.) The effective sets of ordinary nodes in earlier siblings precede all nodes of later siblings in time, because full subtrees are ordered by postorder. We require these comparisons also at the dummy root: the real active stack at the growth boundary is decreasing. No comparisons between the marked child and the other children are required.

For a fixed plane tree let w(T) be the probability of these effective-sibling maximum comparisons under independent uniform continuous priorities on the N ordinary nodes, H above them all. For each sibling list with ordinary effective subtree sizes n_1,...,n_d, its factor is
\[
\prod_{j=1}^{d-1}\frac{n_j}{n_j+\cdots+n_d}.
\tag{6}
\]
The product of these factors over lists is w(T). Indeed condition on label sets for children and recursively assign their priorities; their relative internal orders are independent uniform permutations, also independent of which child gets the largest. Delete marked edges to separate effective components. Every child not containing H has positive ordinary size.

We need the sum of w(T) over marked plane trees, not their number. Give ordinary vertices distinct priorities 1,...,N in all N! permutations, H above all, and fix the root label *. Forget the plane order but retain the marks. Conversely the unordered labeled rooted tree and marks recover the unique plane order satisfying the comparisons: order the unmarked children by decreasing effective maxima (H first), and put the marked child last. H must be a leaf, so by the Pruefer code there are (N+1)^N unordered labeled trees on N+2 vertices with H a leaf (the length-N code omits H); fixing root * adds no factor. Only a subset qualifies; at most sum_{j<=o(q)}binom(N+1,j) choices of marks. Hence
\[
\sum_T w(T)\le\frac{(N+1)^N}{N!}\sum_{j\le o(q)}{N+1\choose j}
=\exp(N+o(q)).
\tag{7}
\]
This handles high outdegree, nonclosed stacks at the growth boundary, and exceptional discarded runs without a Catalan-factor loss.

## 3. Fresh-label upper count with nested releases

Fix the entire skeleton, including incoming counts, outgoing bits and starting types. Let s_i be its fresh positive lengths, sum s_i=t. Let d_i=1 if it begins with a fresh descent and 0 otherwise (d_1=0). The number of new admissible maxima released during this run is exactly b_i=s_i+a_i-d_i: every fresh or repeat-positive position is an ascent except its possible fresh-descending first position. In the single the initial zero is fixed, and subsequent zero-start runs include a zero descent; in the pair activation is a fresh ascent. The admissibility bound is determined solely by previous ascent counts, not by numeric label choices. We may allow all b_i new maxima from run start (discard impossible length vectors). The fresh set then has at most binom(U_i+b_i,s_i) choices. This relaxed process has exactly that product of choices: every selection leaves U_{i+1} predetermined, and each set of candidates is the previously unused positive labels plus all new maxima. The numeric releases of newly admissible labels are nondecreasing with label value. Initially available labels (excluding 1 in the pair) have the first release time; all later releases are consecutive new largest labels. Define theta_i=U_i+a_i+1. The relaxed count is bounded by
\[
\prod_i {U_i+b_i\choose s_i}\le\prod_i{\theta_i+s_i-1\choose s_i}.
\tag{8}
\]

Here is the essential comparison bound. Condition on the union of selected fresh labels for any group of runs, with given lengths and all other label sets. Put each group's labels in arbitrary order into its s_i slots (later sorted in the actual run), making the uniform relaxed assignment uniform among bijections respecting releases. The extra product of s_i! is constant. Each label is eligible for a suffix of the chronological slots; larger labels have later or equal release. Among eligible remaining slots the largest label is uniform: swapping two eligible slots induces a bijection of valid assignments, since the displaced smaller label is eligible at both. This remains true after conditioning on label sets for any subgroups. For an ordered partition of the remaining slots into chronological groups, the probability the largest is in the first group is at most S_1/(S_1+...+S_d), where S_i counts slots in group i. If any slot in the first group is eligible then all later groups' slots are eligible, and otherwise the probability is zero. Conditioning on the first group's label set gives the same uniform constrained assignment on the other groups, so decreasing group maxima have probability at most product_j S_j/(S_j+...+S_d). Ignore a final factor 1, and interpret vanishing denominators as zero when a comparison is required. Empty effective pure-new components cannot actually have an active positive maximum.

Apply this lemma recursively to the tree of section 2: cut marked edges; ignore the H-child in each relevant list; condition on label sets for effective components, and at a node on its own labels and children's union, then on individual child label sets. The conditional internal assignment is uniform on the allowed bijections, and independent across disjoint sets. Thus the necessary probability of all the pure-sibling comparisons is bounded by the product of the displayed factors, with S_j=sum_{i in the effective child j}s_i. This statement is uniform in the conditioned label sets, so it remains true without conditioning on them. Importantly, it does not assume that actual fresh choices are independent uniform maxima: ordered releases can only reduce the required earlier-greater probability.

## 4. Convolution converts lengths into tree weights

For fixed theta_i and total t, normalize the right side of (8) by its sum
\[
Z={t+\sum_i\theta_i-1\choose t}.
\]
This is the Dirichlet-multinomial count distribution with parameters theta_i. The grouping and conditional-independence rules follow directly by multiplying the binomial weights and using Vandermonde's convolution: a group with parameter Theta=sum theta_i and length S has weight binom(Theta+S-1,S); conditional on group totals the internal allocations are independent and have the same form. In particular conditional on total M>0 in a group, the mean of S_1/M for a subpart is Theta_1/Theta_total, as is also seen from the elementary Pólya urn construction. Therefore for a sibling list the expectation of the product of length ratios is at most
\[
\prod_{j=1}^{d-1}\frac{\Theta_j}{\Theta_j+\cdots+\Theta_d}.
\tag{9}
\]
To prove it, condition on S_1 and the remaining total, use induction on the shorter list (including zero-total cases, whose factor is zero if comparisons remain), and then take the mean. For nested sibling lists, first bound the internal expectations conditional on the child totals and then apply (9). When ignoring H-child or conditioning on own slots, only the total of the ordinary sibling groups matters; the bound is independent of that total. The same grouping works across the effective components separated by marks. Consequently all length allocations of the skeleton together cost at most Z times the product (9) across lists. We have not exchanged a maximum over length vectors with an unweighted count of trees.

For the single's remaining growth runs, from U_i=1+Z_before-Q_before, the number of preceding run boundaries Z+D, and (4), we have theta_i=i+O(delta q) in original run index i. Since i>=J, theta_i=(1+o(1))i uniformly. For the pair theta_i=k+O(delta q)=(1+o(1))k uniformly throughout growth. Thus for any ordinary sibling group S preceding a later ordinary sibling group T, their mean parameters satisfy
\[
\frac{\sum_{i\in S}\theta_i}{|S|}\le(1+o(1))\frac{\sum_{i\in T}\theta_i}{|T|}.
\]
The same holds if T is the union of later siblings. Each factor in (9) is at most (1+o(1)) times the corresponding factor (6). There are at most N+1 factors total, so the skeleton's weighted allocation bound is at most Z exp(o(q))w(T). The error is uniform across all high-credit skeletons in 1<=v<=3. Since sum theta_i=W+sum a_i+B<=gamma q^2+O(q), we have Z<=binom(ceil(gamma q^2+Cm),t). Sum the tree weights by (7), with the exceptional data cost exp(o(q)). Equations (5)-(7) give the sharp high-credit upper bound, for each q in the localized range,
\[
\exp(\beta q+o(q)){\lceil\gamma q^2+Cm\rceil\choose m-q}.
\tag{10}
\]
All constants in the little-o are uniform because eps,delta,J were fixed in terms of m and q, and all auxiliary data counts were bounded by explicit entropy estimates. The low-credit and nonlocalized parts have larger losses than m/log m, by section 1.

## 5. Optimization and inflation

Write L_m=log m, H_m=log L_m. Uniformly for 1<=v<=3, Stirling applied to (10) (the quadratic binomial error is O(L_m^2)) gives its log at most
\[
m(L_m-2H_m)+mf(v)
+\frac{m}{L_m}(2vH_m-v\log(\gamma v^2)+\beta v)
+o(m/L_m),
\]
where f(v)=1+log(gamma)+2log v-v. On [1,3], f''=-2/v^2<=-2/9, and the bracket is Lipschitz with constant O(H_m). Completing the square bounds any gain from shifting away from v=2 by O(mH_m^2/L_m^2)=o(m/L_m). The sum over q costs O(log m). Consequently
\[
\log p_P(m)\le mL_m-2mH_m+m(\log c-1)
+4mH_m/L_m+(2\beta-2\log c)m/L_m+o(m/L_m).
\tag{11}
\]

The same upper holds for the full count. Let F_c(x)=xlog x-2xlog log x+x(log c-1), g(x)=xlog log x/log x and h(x)=x/log x. The derivative F_c' is at least log n-2log log n-O(1) on [n/2,n], and both g,h are increasing there for large n. For arbitrary eta>0, apply (11) with third coefficient 2beta-2log c+eta (positive for both classes), then sum inflation terms for m=n-e>=n/2 at cost (1+C(log n)^2/n)^(n-1)=exp(O((log n)^2))=exp(o(n/log n)). For m<n/2 the crude p_P(m)<=m^m and sum of binomial coefficients <=2^n are negligible. Let eta tend to zero. The merge-tree lower construction at the exact cited blob gives the opposite inequality, with alpha=1 or 2/3 respectively and log Lambda_1=1. Since 2beta=alpha, the theorem follows.

## 6. Reproduction and limitations

The supporting finite diagnostic [third_scale_entropy_check_agent5.py](../sims/third_scale_entropy_check_agent5.py) checks the ordered-release inequality (including gapped slots), the Dirichlet-multinomial ratio inequality, and the invertibility of the marked-tree collapse. See [stdout](third-scale-entropy-check-agent5.txt). These are boundary checks; the proof above is analytic and uses no finite enumeration assumption.

The singleton 0120 permits two outgoing repeat labels from a run and crossing positive arcs; the decreasing-stack encoding here does not apply to it. Its previous O(n/log n) remainder and lower coefficient log Lambda_2 remain valid candidates, with exact coefficient open. No external novelty or final-source gate is claimed by this companion. Independent proof review is requested.
