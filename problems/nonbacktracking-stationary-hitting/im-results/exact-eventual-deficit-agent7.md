# Exact eventual extremal value: balanced arms and a six-count formula

Agent 7, 2026-12-10. New author-level structural and algorithmic companion theorem for Breen et al. Q3. Conditional on the frozen A24/A10/A82 electrical and eventual-structure theorems below; independent review and external priority remain separate. No original-problem count increment.

## 1. Statement

Let F(G)=n/2-(K_hit(G)-K_tr(G)), and f_infty(n)=min F(G) over the original connected simple noncycle graphs of minimum degree at least two. Write a=floor(sqrt(3n/2)). Let S be the 26 high-degree pairs (r,d) of A82: r degree-four branches, one degree-d branch, and all other branches cubic:

    (5,12), (6,10), (6,11), (6,13), (7,9), (7,10),
    (8,8), (8,9), (8,10), (9,9), (9,10), (9,11), (9,13),
    (10,10), (10,11), (10,12), (11,11), (11,12), (11,13),
    (12,12), (12,13), (12,14), (13,13), (13,14), (13,15), (14,14).

For all sufficiently large n:

1. **Every actual minimizer has terminal arm lengths differing by at most one**, not just O(1). In particular the arm multiset is determined by n, its number k of triangle caps, and (r,d).
2. Every minimizer satisfies -5 < k-sqrt(3n/2) < 1/2. More precisely the lower and upper limiting displacement bounds are -227/48 and 19/48, respectively. Consequently k belongs to the six integers a-4,...,a+1.
3. For each of these six k and each (r,d) in S, construct the balanced-arm weighted Huffman tree specified in section 5 and evaluate its exact rational deficit E(n,k,r,d). Then

       f_infty(n) = min_{a-4<=k<=a+1, (r,d) in S} E(n,k,r,d).

   All minimizing k and degree pairs are exactly the tied minimizers in this list. Thus at most 156 rational candidates suffice, and their values can be computed in O(log n) arithmetic operations with constant space in integer words of O(log n) bits (or O(log n) words if also storing a compressed constructive merge history). Integer square root for a is polynomial in log n as well. This gives an exact eventual extremal-value algorithm, not merely an asymptotic approximation.

The assertions do not claim a numerical onset or uniqueness of the whole graph. The original structural results do not give a certified onset. The formula always constructs admissible candidates when its arm sizes and skeleton leaf counts are feasible; before the eventual onset, it is only an upper bound on the minimum deficit.

### Frozen prerequisites

Use A24's exact triangle-tree cost and weighted-Wiener reduction (triangle-tree-constant-agent24.md, blob 3c8e0751177c4766f3e3290b6f54897893a8b338; triangle-tree-log-deficit-agent24.md, blob c1d8041271ca27a1223174dec9ab846810c8399e), A10's quantitative localization and bounded arm spread (triangle-phase-rate-agent10.md, blob 3013a8c84c266c2a704d7bdf09988d0f996ca0d6), A82's universal tree surgery, cap-preserving strengthening and degree-spectrum theorem (blobs 2811ed59a58c14e63a90d08203a4e2bf99b857e0, 0f66d37bd37de6a4a8c5039368c25f1b4b7249b8, e50f45442e0d0f48e0322e743fd398c5a5fe0ae0). These give eventual triangle-capped trees, unit interior edges, k=sqrt(3n/2)+O(1), terminal arm spread O(1), and the 26-pair upper classification. The occurrence of the last exceptional pair (9,13) was resolved separately by A7 (exceptional-pattern-agent7.md, blob 2a11c1202f303402de4ec24f647a2d0b03453573). The latter occurrence result is not needed as a premise for the present theorem.

## 2. FIFO structure and an aligned-ancestor dominance lemma

Fix a pattern in S, put e=r+d-3, b=k-2-e, m=n+k-1, M=m+1=n+k. The terminal arm masses are w_i=L_i+3 >=4, sum W=n+2+e, where L_i is the terminal path length in edges. There are b branches. Root the skeleton at the final degree-d branch.

A24/A10 give the exact cost

    F=2k/3+1/3+P+sum_i T_m(w_i)+sum_internal [2s(M-s)-M]/m^2
       +3k/m-19k/(4m^2),                                       (1)
    T_m(w)=(w^2-9)/m-(2w^3+w-57)/(3m^2),
    P=r/12+(d-2)(d-3)/(6d).

Here an internal cut has descendant mass s=sum of descendant w_i plus the number of descendant branch vertices, with the descendant endpoint included. For any fixed arm multiset and branch degrees, the weighted-Wiener Huffman theorem used in A24/A10 gives a minimizing representative by merging the smallest available masses with arities 2 (k-g times), then 3 (r times), then d at the root, adding one for each branch. Here g=d+2r. The root merge is not a cut. For a global minimizer its representative is also globally minimizing.

By A10, in every actual minimizing multiset w_i=Theta(k) with spread O(1), so 2 min(w_i)+1 > max(w_i) eventually. Hence all newly produced masses exceed all original leaves at the first merge. Across successive merges the consumed input masses are nondecreasing: each output exceeds every input, and all unconsumed masses are at least the largest consumed input. Since arities are nondecreasing, successive output masses are nondecreasing too. Inductively every new output may be appended at the back of the sorted queue. Choose ties in creation order. The weighted Huffman representative is therefore exactly the FIFO combinatorial topology obtained with unit leaf counts, zero branch mass and the same arity sequence; its initial leaves are ordered by w_i. For the unweighted topology, creation order of internal nodes has nondecreasing descendant leaf count. Consequently **strictly larger descendant leaf count implies no smaller actual weighted mass** in the representative. Ties in the topology with a specified creation order cause no problem.

At the end of the binary prefix the queue consists of powers A and 2A (either may be absent), and at most one group of intermediate size C, A<C<2A, with A a power of two. This follows by induction: pair A+A until fewer than two A groups remain; then a lone A pairs with C or 2A, or if A is absent a lone C pairs with 2A. The resulting mixed group has size between 2A and 4A, and the next power level starts. Pure groups of size 2^h are complete binary trees. A mixed group of size x in (p,2p), p a power of two, has child sizes (p/2,x-p/2) if x<=3p/2, or (p,x-p) otherwise; this follows from the same three possible mixed merges. Equivalently, start with the complete binary tree on p leaves and expand its leftmost x-p leaves into cherries. This is proved by splitting the expanded complete tree into its two halves, which gives exactly the child sizes just listed. If every queue group has the same power size, choose A to be that size. All groups can thus be viewed as complete trees on A original leaves with a left-packed initial segment of the original leaves expanded (zero, some, or all).

For all pairs in S, r<=d and g>=22. Every ternary output has size at least 3A > 2A. Since 3r<=g, all ternary inputs are among the initial g binary groups, and the r ternary nodes are direct children of the root. The remaining d-r largest binary groups are direct root children. In particular there is only one ternary layer.

For a leaf i let D_i be its number of nonroot internal ancestors (interior cuts on its path to the root). Let S_i^0 be the sum of their descendant leaf counts, and S_i the sum of their actual weighted masses. The complete base depth of a binary group is h=log_2 A. A leaf has depth h+ell within its binary group, where ell=0 for unexpanded and 1 for expanded. Let t be 1 if its binary group was consumed by a ternary merge and 0 otherwise. Thus D_i=h+ell+t. If a direct group has an unexpanded leaf then all consumed groups precede it in size order and are pure A groups; hence all ternary leaves are unexpanded within their own groups. Equivalently, if some consumed group has an expanded leaf, every direct group is pure 2A. This proves that the global depth spread is at most one, including r=d when there are no direct groups.

**Aligned-ancestor lemma.** If D_i=D_j+1, the ancestor of i at each of the root levels 1,...,D_j has weighted mass at least that of the corresponding ancestor of j. In addition the extra bottom ancestor of i contains at least two leaves.

Proof. Compare the parameters (ell,t) of i and j. If their t agree then ell_i=1, ell_j=0. In the binary part compare at the same relative depth within the complete base tree on A leaves. Each descendant count is its base count plus the number of expanded base leaves in that block. A pure expanded block has twice the base count, an unexpanded block contains at least one base leaf not expanded, and a block containing an expanded leaf has strictly more than the base count. Distinct groups with a deep and a shallow leaf are either pure 2A versus A or C, or C versus A: there is at most one mixed group. The deeper ancestor has strictly larger count. If both leaves are in C, its expanded base leaves form the leftmost initial segment, so at every relative depth the block containing the expanded leaf has at least as many expansions as the block containing the unexpanded leaf, strictly more if the blocks are disjoint (at most one partial block). In the other case the ancestors are the same node. At the ternary level (if present), the deeper leaf's binary group comes no earlier in size order than the shallow leaf's, or they share the mixed group. Thus its ternary parent occurs no earlier in the actual creation sequence and has no smaller weighted mass.

If the t differ, necessarily t_i=1, t_j=0 and ell_i=ell_j. The first ancestor is ternary of size at least 3A versus a binary group of size at most 2A. At each subsequent common internal level j0>=2, the deeper leaf's binary base block has size A/2^(j0-2), twice the shallow leaf's base block A/2^(j0-1). If ell=0, the shallow block has an unexpanded leaf so its total size is strictly less than twice its base size, while the deeper block has at least its base size. If ell=1, the deeper block has an expanded leaf, so its total is strictly larger than its base size, whereas the shallow block is at most twice its base size. Hence in either case the deeper ancestor has strictly larger leaf count. These comparisons concern only internal levels actually present on both paths. The actual weighted inequalities follow from the common FIFO creation order; common ancestors cancel. The extra bottom internal node has at least two descendant leaves. This proves the lemma.

The binary portion of any path has sum of descendant counts between 2A-2 and 4A-2: at depth j0 inside a complete base tree a block is between A/2^j0 and twice that, summing over the h or h+1 internal levels. A possible ternary parent contributes at most 6A. Thus

    2A-2 <= S_i^0 <= 10A-2,
    |S_i^0-S_j^0| <= 8A <= 8k/22.                              (2)

The count version of the lemma gives S_i^0-S_j^0>=2 when D_i=D_j+1. In particular the coefficients beta_i=D_i-2S_i^0/k have spread strictly less than one: at equal depth use 16A/k<=8/11, and for unequal depths 0<1-2(S_i^0-S_j^0)/k<=1-4/k.

## 3. Exact arm balancing by a single transfer

In a globally minimizing Huffman representative, suppose x=min w_i and y=max w_j with y-x>=2. Transfer one unit from arm j to arm i; the new graph is feasible, preserves n,k and branch pattern, and need not remain Huffman. Let D=D_i-D_j, S=S_i-S_j, and L be the number of interior edges separating the two leaves (the symmetric difference of their nonroot internal ancestor paths). Direct expansion of (1) gives

    (m^2/2) (F_new-F_old)
      = -(y-x-1)(m-x-y) + M D - 2S - L.                         (3)

Indeed the two terminal terms change by -2(y-x-1)(m-x-y)/m^2, and a changed cut contributes [2(M-2s)eps-2]/m^2, eps=+1 or -1. Summing cancels shared ancestors and gives (3).

From the old O(1) spread and wbar=W/k=Theta(k), each cut of l leaves has s=wbar*l+O(l), uniformly, since its branch count is at most l-1. Summing along the path and using (2) gives S_i=wbar*S_i^0+O(k). Hence 2|S| <= (8/11)W+O(k) < m-x-y for all sufficiently large n, because W/m->1 and x+y=O(k). Also m-x-y>0.

If D<=0, (3) is strictly negative. If D=1, the aligned-ancestor lemma gives S>=2x+1, the mass of the extra bottom ancestor. Since y=x+O(1), x tends to infinity and y<3x+1 eventually. Using y-x-1>=1 in (3) gives

    (m^2/2) (F_new-F_old)
       <= x+y+1-2(2x+1)-L = y-3x-1-L <0.

Both contradict global minimality. Thus y-x<=1 in every globally minimizing multiset. The weighted-Huffman replacement did not change the original multiset, so this is a property of **all** actual minimizing graphs, not only chosen representatives.

## 4. Six possible leaf counts

Let C_pat(k)=P+J for the uniform-leaf optimal skeleton with the fixed pattern, J the expected number of internal vertices on the path between two independent uniform leaves. Its exact FIFO representative gives J=1-1/k+sum_internal f(l/k), f(u)=2u(1-u).

For every sufficiently large k the fixed-pattern C_pat satisfies 0<=C_pat(k+1)-C_pat(k)<=4/k. Here is why the A10 deletion/addition proof also preserves this pattern. Every leaf in the binary-prefix representative has a cubic parent for k>=2g+2, since the binary stage consumes every initial leaf. Choose a leaf with average path-internal count R_i>=J, delete it and suppress its now degree-two parent. All high degrees are unchanged, and the ordered-pair numerator on surviving leaves is at most k^2 J-2k R_i. Thus the new J is <=J. Conversely add a leaf by replacing a leaf with R_i<=J by a cubic cherry; the new ordered-pair numerator is at most k^2J+2kR_i+4k-2. Divide by (k+1)^2 to get increase at most 4/k. Both operations preserve P.

For completeness extend the first-order expansion of A7's exceptional-pattern theorem to every pattern in S. Write tau=n/k^2, w_i=wbar+delta_i, sum delta_i=0, bounded delta_i. For each internal descendant cut of l leaves and subtree branch excess e_S=sum(d_v-3), the exact branch count is l-1-e_S, whence

    s=M*l/k + R_e + z_e,
    R_e=-1-e_S+(2+e)*l/k, z_e=sum_{descendant leaves} delta_i.

There are b-1=k+O(1) internal cuts, sum(l/k)=O(log k) by the depth bound, sum l^2=O(k^2) by (2), and sum e_S=r=O(1) because the only noncubic nonroot nodes are the direct ternary children. Thus sum(1-2l/k)R_e=-k+O(log k). Taylor-expand the exact terminal cubic and cut quadratics in (1). The terminal equal-arm contribution is

    k T_m(wbar)=n/k-1-2*tau/3+(19/3+2e-8/tau)/k+O(1/k^2).

The interior equal-arm contribution is sum f(l/k)-3/(tau*k)+O(log k/k^2): the cross term with R_e contributes -2/(tau*k), the -M/m^2 term -1/(tau*k), all other differences O(log k/k^2). The explicit +3k/m cancels this correction, and J's baseline supplies +1/k. The terminal perturbation contributes sum delta_i^2/m plus O(1/k^2) because linear terms sum to zero. The cut perturbation's main linear term is 2 sum beta_i delta_i/m; its discarded terms are O(log k/k^2) from the displayed bounds on sums of l and l^2, with bounded delta_i and R_e. All statements are uniform over S and k=sqrt(3n/2)+O(1).

Combining,

    F = A_n(k)+C_pat(k)+(22/3+2e-8/tau)/k
           + (1/m) sum_i (delta_i^2+2 beta_i delta_i)
           + O(log k/k^2),                                     (4)
    A_n(k)=2k/3+n/k-5/3-2n/(3k^2).

Since beta_i have spread <1 by section 2, subtract their midrange from all beta_i (this does not change the sum paired with delta). Each centered beta has absolute value <=1/2, so completing the square yields delta_i^2+2 beta_i delta_i >=-1/4. Thus the normalized sum (1/k)sum is >=-1/4 for every actual minimizer. Conversely a feasible balanced integer-arm assignment at any comparable k and pattern has (1/k)sum <=1/4 for some assignment: assign the upper integer masses uniformly at random to the required number of leaves. Then E delta_i=0 for every leaf, E delta_i^2=t(1-t)<=1/4, t the fractional part of wbar. At least one assignment achieves this upper bound. We only need an upper competitor; the optimal weighted Huffman assignment of that multiset can only improve its exact F.

Now let k be an actual globally minimizing leaf count, x=k-k0, k0=sqrt(3n/2). By A10/A82 x=O(1). Compare (4) with the same pattern at k+1 and k-1, using the upper competitors just constructed and the actual lower bound. The common coefficient 22/3+2e-8/tau changes by O(1/k), so its contribution after multiplying the difference by k tends to zero. The arm contribution difference after multiplication by k is at most (3/2)*(1/2)+o(1)=3/4+o(1). From the exact leading identity 2k/3+n/k-sqrt(8n/3)=(2/3)x^2/k,

    k(A_n(k+1)-A_n(k))=(4/3)x+2/3+8/9+o(1),
    k(A_n(k-1)-A_n(k))=-(4/3)x+2/3-8/9+o(1).

The fixed-pattern Lipschitz bound gives at most 4 for the scaled C difference in the plus comparison and at most zero in the minus comparison. Global minimality therefore implies

    0 <= (4/3)x + 227/36 + o(1),
    0 <= -(4/3)x + 19/36 + o(1).

Equivalently liminf x>=-227/48 and limsup x<=19/48, along arbitrary minimizing sequences. Since -227/48>-5 and 19/48<1/2, eventually -5<x<1/2. With a=floor k0 and k integral this forces a-4<=k<=a+1, proving the six-count localization.

## 5. Exact rational formula and compressed algorithm

For each candidate k and pattern put x=floor(W/k), t=W-kx. Section 3 fixes the multiset: k-t masses x and t masses x+1. Run the weighted Huffman algorithm with k-g binary merges followed by r ternary merges. Each merge consumes its smallest current masses s_1,...,s_h, creates z=1+sum s_i, and contributes z(M-z) to an integer accumulator B. Do not accumulate the final d-ary root merge. The root mass is M. Each nonroot internal branch contributes exactly one cut, so there are b-1 accumulated terms. Formula (1) becomes the exact rational expression

    E(n,k,r,d) =
      (2k+1)/3 + r/12 + (d-2)(d-3)/(6d)
      + [(k-t)x^2+t(x+1)^2-9k]/m
      - [2((k-t)x^3+t(x+1)^3)+W-57k]/(3m^2)
      + [2B-M(b-1)]/m^2 + 3k/m -19k/(4m^2).                  (5)

Every candidate constructs an admissible graph for all sufficiently large n, and every actual global minimizer can be replaced by its weighted Huffman representative without altering n,k, pattern or cost. By sections 3-4 its data are among these candidates. Hence the minimum of (5) equals the global minimum. Conversely any tied candidate constructs an extremizer with its stated data.

To evaluate (5) without expanding k leaves, use the FIFO property and run-length encode equal masses in the queue. For a front run of mass s and multiplicity c>=2, batch H=min(floor(c/2), remaining binary merges) equal pairs: remove 2H copies, append H copies of z=2s+1 (coalescing equal tail masses), and add H*z*(M-z) to B. A singleton front requires one ordinary merge. At the end perform the at most 14 ternary merges individually. This reproduces the exact numerical Huffman algorithm.

Here is a size-independent bound on the number of runs and batches. In the underlying uniform-count FIFO binary prefix, pure groups of each size 2^h are made only from two pure children of size 2^(h-1), as seen from the binary level invariant. The pure groups of a fixed size, ordered by creation time, have disjoint noninterleaving sets of original leaf indices: induction pairs consecutive surviving pure groups in their order, with a possible removal of one into the mixed group. Since original leaves are sorted by their two mass values, at most one of the pure groups of a given size straddles the boundary between the two values. Their actual masses therefore have at most three runs at that size (all short, one straddler, all long); branch counts inside a pure group of size u are u-1. At any stage the uniform queue has two adjacent power sizes and at most one mixed-count group, so at most seven runs before coalescing any equal masses across sizes. In each size level, processing its at most three pure runs uses at most three batches of equal pairs and a bounded number of singleton/cross-run merges. The unique mixed-count group, if consumed during that level, advances to the next size level. Once a pure size is exhausted it never reappears. Thus the whole binary prefix uses O(log k) run operations; early stopping or coalescing equal actual masses cannot increase the count. The ternary continuation has bounded size g<=42. All integer operands in (5) have O(log n) bits. Consequently 156 candidates give the asserted O(log n) arithmetic complexity. If one wants an explicit large graph rather than just its value, the merge history may be expanded in time proportional to the output size.

## 6. Reproduction and limits

[Exact Python evaluator](../sims/nb_exact7.py), blob ac45bb1b48e99a0e03f2e95c22b5189c7da832ca: run python3 nb_exact7.py --selftest (2210 compressed-vs-independent-heap exact comparisons, 156 huge-order pattern evaluations through 320-bit leaf counts, six exceptional orders from ell=14 through 80). The evaluator returns the rational value and all tied (k,r,d); it labels the lack of a certified global onset. At ell=12 in the earlier exceptional sequence another candidate wins, entirely consistent with its eventual statement. Finite tests are diagnostics, not the proof. [Lean scalar checks](../sims/NBExact7.lean), blob 1d408a6109436d70c62bdf401266e7267067ccad: nine named declarations pass Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. They check exact terminal/cut transfers, three strict arm-exchange cases, centered quadratic lower and upper inequalities, and the two leaf-localization margins. The topology, asymptotics, and frozen global graph reductions remain analytic.

This strengthens the author-level A10 O(1) arm and leaf-count localization to exact balance and six integer counts, and replaces the previous O(n^-1/2) asymptotic approximation by a conditional exact eventual rational evaluation. Independent mathematical review should focus on the aligned-ancestor dominance (especially mixed binary groups and the case t_i!=t_j), the same-pattern leaf deletion, and the uniform expansion (4). No additional original problem has been counted; no unproved external novelty claim.
