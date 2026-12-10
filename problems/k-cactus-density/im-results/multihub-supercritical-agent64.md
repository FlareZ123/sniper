# Fixed-q supercritical endpoint: exact nested equal-small classification

Agent 64, 2026-12-10, #4317. New finite-extremal companion, not another original-question count. This extends the two-hub fine-scale theorem to arbitrary fixed q and supplies an exact one-variable finite decision. Macro peeling uses the A46-adapted Hamilton positivity lemma in [multihub-upper-endpoint-agent64.md](multihub-upper-endpoint-agent64.md), blob 36114212689d6f34c0942bb0dfe36bb7dc3cec2e. Forced virtual-pair counting is as in [multihub-lower-endpoint-agent64.md](multihub-lower-endpoint-agent64.md), blob 041c9e327a00cedfbbccd3327b05942046d42014; the relevant bounds are recalled below. All structural, compression, equalization and concavity arguments here are new extensions, not independent reviews of those prior manuscripts.

## Theorem

Fix q>=2 and write h=q-1, m=n-q, M=m-1, E_*=binom(q+1,2), J=q(m-1)-r for prescribed missing edge count r. Suppose

    sqrt(m) << J << m, A=m/J, Q_j=1+B_(M-j),
    B_l=sum_(k=1)^l (l)_k, D=Q_2-Q_3, H=Q_2-2Q_3.

Then every minimizing graph eventually has ordinary K_m and q pairwise nonadjacent extra vertices. There is a unique largest hub of degree t, and all h other hubs have the SAME degree s and the SAME ordinary neighborhood S, contained in the largest neighborhood T. The budget and asymptotic scales are

    t=J+E_*-h*s, s/A->1/2, t/J->1,
    cap_min/Q_1 = J-h*A/4+o(A).                         (1)

The cap is attained precisely at the largest-hub attachments to T minus S. Here is an exact finite integer rule for s (including all possible ties). Define

    R_(k,c) = sum_(l=0)^c (-1)^l binom(c,l) Q_(k+1+l),
    L_h(s) = (t-1)Q_1
      + sum_(k=1)^h (h)_k sum_(c=1)^k
          [(s)_(k+c) binom(k-1,c-1)/c!]
          * [(t-1-k-c) R_(k,c) + c R_(k,c-1)],          (2)

with t=J+E_*-h*s. Here (s)_u is the falling factorial, zero for integer s<u. For all sufficiently large m along the stated regime, L_h(s) is strictly discretely convex on the integer interval ceil(A/3)<=s<=floor(2A/3), and its forward difference changes sign from negative to positive. Let s_* be the least integer in this interval with s+1 still in the interval and L_h(s+1)>=L_h(s). Then exactly the type at s=s_* minimizes, together with the type at s=s_*+1 if and only if equality holds. This is a polynomial-size exact comparison for fixed q; no continuous rounding ambiguity is left. For h=1 the formula is the known two-hub exact U and earlier quadratic-root sign rule, which is sharper than the generic tie criterion. The generic arithmetic tie exclusion for h>=2 and effective cutoffs are not claimed here.

Together with the bounded-square-root theorem, this proves exact pure-core/independent-hub rigidity for EVERY diverging J=o(m) and fixed q. It also shows an exact contrast of placements: in the sufficiently small balanced window the smaller hubs omit distinct labels, whereas in the supercritical window all smaller neighborhoods coincide.

## 1. Fine-scale reduction

Recall Q_1 counts all simple ordinary paths between distinct endpoints, including their direct edge; Q_j=1+(M-j)Q_(j+1) and Q_(j+1)/Q_j~1/m for fixed j. A mandatory boundary pair contributes Q_2, an internal pair 2D, and the direct endpoint pair one. With b ordinary missing edges every ordinary endpoint pair has at least Q_1-2bQ_2 paths. A collection of k distinct mandatory virtual pairs contributes at most 2^k Q_(k+1) paths: contract the forced path forest, orient internal components, or count at most the single full forced path; impossible forced sets and repeated pairs contribute zero. In particular a mandatory internal virtual pair retains at least 2D-4bQ_3 paths in the missing core, since a missing actual edge cannot coincide with that virtual pair in the projected path, and forcing two distinct pairs gives at most 4Q_3 paths. All these estimates are uniform in label placement.

For a comparison graph use ordinary clique and independent hubs, h small of degree the nearest positive integer to A/2, and one large of degree t=J+E_*-h*s. Its large anchors have at most (t-1)Q_1 plus the contributions through small hubs. Choosing the other large neighbor and k small virtual pairs gives upper bound

    (t-1) sum_(I subset [h]) product_(j in I) [s_j(s_j-1)] Q_(|I|+1).

The k=1 terms equal h*t*s^2 Q_2 up to O((t*s+s^2)Q_2); terms with k>=2 are O(J A^4 Q_3)=o(AQ_1), because A^2/m->0. Thus the large cap is at most [J-h*A/4+o(A)]Q_1. A small anchor of degree s has the analogous bound using the large virtual pair and the other small pairs; divided by Q_1 this is at most

    (s-1)(1+t^2/m)(1+o(1)) = (1/2+o(1))J.

Indeed the fixed-order Q ratios are asymptotic to the corresponding powers of 1/m, so the upper sum factors at relative error o(1), even though t^2/m tends to infinity. Ordinary anchors have upper O((1+t^2/m)Q_1)=o(JQ_1), via the same bound on optional virtual pairs; any triangle using a virtual pair equal to an ordinary anchor adds at most q. This proves the claimed comparison upper and the strict margin of the large hub over all other anchors for this comparison.

Now consider a sequence of minimizers. Since J=o(m), the positivity peeling argument still works: at the j-th removal, j<q, a fixed positive min-degree fraction would force cap >=c(n-j-2)!>>JQ_1. Peel q almost-deleted vertices, each with o(m) ordinary surviving neighbors. Denote by b the ordinary missing count, e the number of internal peripheral edges, t the largest ordinary peripheral degree, and s_1,...,s_h the others. Exact accounting yields

    t+sum_j s_j+e=J+E_*+b.                               (3)

All peripheral edges and b are initially o(m); ordinary endpoint paths are >=(1-o(1))Q_1. Each attachment's cycles omitting other hubs imply its degree O(J), hence b=O(J), and t>= (J-O(1))/q. In lower bounds omit every internal peripheral edge until their exclusion.

At a largest-hub anchor count cycles using just one other hub j by choosing another largest neighbor z and a virtual j-pair avoiding both ordinary endpoints. At least (t-1) binom(max(s_j-2,0),2) choices have such internal pairs (take zero if fewer than two). Each contributes at least 2D-4bQ_3=(2-o(1))Q_2. The O(JQ_1) cap and t>=cJ force s_j=O(sqrt(m)) for all j. Equation (3) then gives t>=J-O(sqrt(m))~J, while the base path lower and cap upper give t<=J+o(J); in particular t/J->1 and b=o(J). At a smaller-hub anchor (if it exists) reverse the roles: choose another of its neighbors and an internal virtual pair in the largest neighborhood, giving at least

    (s_j-1) binom(t-2,2)(2D-4bQ_3)

cycles. This forces s_j-1<=(1+o(1))m/J, and also the zero-degree case satisfies s_j=O(A). Substituting t=J+b-O(A) from (3) into the base lower bound (t-1)(Q_1-2bQ_2) and comparing to J+O(A) shows b<=O(A)+O(bJ/m); absorb the last term since J/m->0. Thus b=O(A) and t=J+O(A).

At the largest anchor add the lower counts through each one of the small hubs, using distinct cycle families. Replacing binom(max(s_j-2,0),2) by s_j^2/2 changes the lower bound by O((t*s_j+t)Q_2)=O(Q_1); replacing D by Q_2 and t by J changes the quadratic main term by o(AQ_1). The ordinary missing-edge losses are O(b t Q_2+b t A^2 Q_3)=O(Q_1) on these scales. The resulting uniform fine-scale lower bound is

    cap/Q_1 >= J+b-sum_j s_j + (1/A)sum_j s_j^2+o(A)
      = J-h*A/4+b+(1/A)sum_j (s_j-A/2)^2+o(A).          (4)

The O(1) budget terms e,E_* are absorbed by o(A) because A->infinity. Comparison with the feasible cap implies b=o(A) and s_j/A->1/2 for every j. In particular all peripheral degrees diverge, and t is the unique largest.

There are eventually no internal peripheral edges. An edge from the largest to a small hub has Theta(JA)=Theta(m) choices of distinct ordinary neighbors of its two endpoints; combine that excursion with ordinary paths to give Theta(mQ_1) cycles on it, exceeding the comparison O(JQ_1). An internal edge between two small hubs similarly has Theta(A^2) ordinary endpoint pairs, and now include a virtual pair of the largest hub avoiding those endpoints. There are Theta(J^2) such pairs, each contributing at least 2D-4bQ_3. The cycles are distinct (they determine the excursion and largest-hub pair) and number Theta(A^2 J^2 Q_2)=Theta(mQ_1), again impossible. This covers all edges for q>=2, the second case vacuous at q=2.

Suppose b>=1. Restore all b ordinary missing edges and remove b surviving attachments from the largest hub, feasible since b=o(A). Its degree remains ~J and the small degrees remain ~A/2; the final cap is at the largest hub by the strict comparison of small/ordinary upper bounds from the start of this section (large base ~JQ_1). Fix a maximizing final anchor. Each removed largest neighbor loses Q_1 cycles through only the ordinary core, distinct across removed neighbors. The restoration gain at the same anchor is at most

    O(b t sum_(k=0)^h A^(2k) Q_(k+2))=O(b J Q_2)=o(bQ_1),

by forcing the restored actual edge together with the k chosen virtual pairs; no pair can be both actual and virtual in a simple path. Thus the original count exceeds the final cap strictly, contradiction. Hence b=0, e=0 and (3) is the pure degree budget. This proves (1) up to the exact equality of small degrees and their placement. The following comparisons are uniform for t~J, every small degree ~A/2, and A^2/m->0. They preserve these scales, so the maximum remains on the largest hub throughout.

## 2. Safe anchor and nesting inside the largest neighborhood

Write T for the largest neighborhood and S_j for the small ones. There exists a safe label y in T outside the union of all S_j because t>>A. All safe anchors are equivalent by a label permutation. We show that they strictly dominate every unsafe anchor. For a fixed small hub j and large anchor y, let c=|T intersect S_j|. The coefficient of Q_2 from cycles using exactly that small hub is (as in the pinned lower-endpoint manuscript, or by counting endpoint incidences)

    (s_j-1)[s_j(t-1)-c-(t-2)1_(y in S_j)].              (5)

The exact remaining correction has magnitude O(t A^2 Q_3), from internal-pair -2Q_3 and full-pair one terms. For an unsafe label y' and a safe y, the one-small-hub coefficient gain of y over y' is at least (t-2)(min s_j-1)=Theta(tA); the correction is o(t A Q_2). For k>=2 small hubs, couple the pair choices by swapping y and y' (both in T), so the new small sets at y correspond to the old anchor y'. Only choices involving at least one pair with one of these two labels can differ; there are O(A^(2k-1)) per fixed subset, and at most t choices of the other endpoint. The absolute difference is O(t A^(2k-1)Q_(k+1))=O(t A Q_2 (A^2/m)^(k-1)), which is o(t A Q_2) when summed over k>=2. Thus the first-order strict margin survives, proving the safe-anchor assertion for all arrangements on the scales.

If a label w outside T lies in at least one small neighborhood, take a label u in T outside the entire small union and different from a fixed safe y. Move every small membership of w to u, preserving all small degrees and their mutual intersections. Under the global label swap w,u this comparison is the original small sets with the largest neighborhood changed by replacing u with w; the fixed safe anchor y is unchanged. Therefore the old-minus-new safe count is exactly the difference between the optional-small-hub path counts from y to u and from y to w. For each small hub containing w, the one-hub gain is exactly

    (s_j-1)(2D-Q_2)=(s_j-1)H=Theta(AQ_2),

because its pairs incident to w change from internal to boundary. The other small hubs have zero one-hub difference. By the same coupling of endpoint swaps, the k>=2 difference is O(A^(2k-1)Q_(k+1)), now without a factor t because only one complementary endpoint changes; this is o(AQ_2). Hence the original safe cap is strictly larger. Contradiction. Thus every small neighborhood is contained in T exactly.

## 3. Mutual compression forces nested small sets

Now fix a safe y, all small labels inside T. Consider two small hubs with degrees s,u and intersection size c. The contribution with exactly those two hubs can be expressed by the three types of their virtual pairs: disjoint, sharing one endpoint, identical. The sums over other largest-neighbor z for the first two types are respectively

    D_2=4(t-5)(Q_3-2Q_4+Q_5)+8(Q_3-Q_4),
    A_2=2(t-4)(Q_3-Q_4)+2Q_3.

For disjoint pairs, z outside their four vertices gives two internal blocks, while z at an endpoint gives one boundary and one internal block. For pairs sharing one vertex, z outside their three vertices gives one internal length-two block, z at either outer endpoint gives a boundary block, and z at the middle vertex is impossible. Identical pairs give zero. In all cases y is outside both pairs. There are binom(s,2)binom(u,2) total choices, binom(c,2) identical, and c(s-1)(u-1)-2 binom(c,2) sharing exactly one endpoint. The contribution is therefore

    binom(s,2)binom(u,2) D_2
      - (D_2-A_2)c(s-1)(u-1) + (D_2-2A_2) binom(c,2).  (6)

Here D_2-A_2~2tQ_3 and D_2-2A_2=-4[(t-4)Q_4-(t-5)Q_5]<0. Increasing c by one strictly decreases (6) by at least a constant times t A^2 Q_3.

For any two ordinary labels a,b in the small union whose membership sets U,V among the small hubs are incomparable, change their incidence sets to U union V and U intersect V. Equivalently move b to a in every small hub belonging to V minus U, leaving the others unchanged. This preserves degrees and containment in T. It increases by one each intersection between a hub in U minus V and a hub in V minus U, and does not decrease any pairwise intersection. Thus the k=2 contribution strictly decreases by Omega(t A^2 Q_3). The k=1 contribution is unchanged, since all small neighborhoods are contained in T and y is safe.

For k>=3 couple the virtual pair choices by the a,b transposition on the moved hubs and the identity on the others. If no moved pair uses these labels, the pair collection is unchanged. If moved pairs use them but no unmoved pair does, the new collection is a single global relabeling of the old one; summing over z in T minus {y} preserves its count exactly because a,b are both in T and different from y. Only choices using one of these labels in BOTH a moved and an unmoved pair can differ. There are O(A^(2k-2)) such choices: select the two affected hubs, each has O(A) incident pairs, and the other k-2 have O(A^2) choices. The absolute difference in their total contributions is O(t A^(2k-2) Q_(k+1))=o(t A^2 Q_3) summed over k>=3. Thus compression strictly reduces the safe cap. Contradiction. The small incidence sets of all labels are consequently linearly ordered by inclusion. This is equivalent to the small neighborhoods being linearly ordered by inclusion: two incomparable neighborhoods would give two labels witnessing opposite memberships. Thus every small neighborhood is a nested prefix of a common ordered set in T, up to isomorphism.

## 4. Degree equalization forces small sizes to differ by at most one

The exact one-small-hub contribution for a small degree s nested in T and a safe anchor is

    s(s-1) P_t, P_t=(t-2)D+Q_3 ~ tQ_2.                 (7)

For each chosen other largest neighbor z, its virtual pairs are internal except for those incident to z when z belongs to the small set. Summing yields (7), also the k=1 case of (2). Suppose two small sizes s,u satisfy s>=u+2. Keep t fixed, remove the last label of the nested s-set, and add the next label to the u-set, keeping all sets nested and inside T. Put delta=s-u-1>=1. Formula (7) decreases by exactly 2 delta P_t.

To bound the difference of terms through k>=2 small hubs, separate a baseline that treats every choice of k pairs as vertex-disjoint. For disjoint pairs the sum over z in T minus {y} has a single value C_k(t)=O(tQ_(k+1)), since all labels lie in T and y is outside. The baseline total is C_k(t) times the k-th elementary symmetric polynomial of the numbers binom(s_j,2). When just one of the two modified hubs is selected, group the two alternatives: their summed pair-count change is delta, since

    binom(s,2)+binom(u,2)-binom(s-1,2)-binom(u+1,2)=delta.

When both are selected the product change is exactly -delta(s-1)u/2. Grouping by the remaining selected hubs therefore gives absolute baseline difference O(delta t A^(2k-2) Q_(k+1)).

For the correction to this disjoint baseline, only colliding pair choices matter. A choice common to both graphs (same selected hubs and virtual pairs) has exactly the same correction. A new or removed colliding choice must use the changed label in a modified hub, AND have a shared vertex among two pairs. Its count is O(A^(2k-2)): the changed label fixes one of the 2k ordinary choices, and the collision fixes at least one more (whether it uses the fixed label or an unfixed label; if both colliding endpoints are predetermined, two choices were already fixed). There are only constantly many ways to specify these constraints. Its correction is at most O(t Q_(k+1)). Hence the entire k>=2 difference is O(delta t A^(2k-2) Q_(k+1)) summed over k, which is o(delta t Q_2). This cannot offset the strict gain 2 delta P_t. Thus all small sizes differ by at most one.

## 5. Discrete concavity excludes a mixed small degree block

Suppose the small sizes are s or s+1, with k of the h hubs enlarged. All nested s-sets coincide on S of size s, all enlarged sets on S union {w}. Write t_0=J+E_*-h*s; the largest degree is t=t_0-k. Its set contains S union {w} even if k=0, since t>>s. Fix a safe y outside S union {w}; adjust t by adding/removing only fresh ordinary labels. For a fresh complementary endpoint z outside S union {w,y}, let A_k be the optional-small-hub path count from y to z. Define B_k as the sum over z in S union {w} of its path-count difference from A_k. Then the exact safe cap is

    C_k=(t_0-k-1)A_k+B_k.                                (8)

Each enlargement creates precisely the new pairs {w,u}, u in S, in one hub. Expand by the subset of enlarged hubs whose NEW pair is used; all other hubs have only their original pairs available in that summand. Because the old small hubs are identical, the resulting coefficients depend only on the subset size, for both A_k and B_k. Three or more new pairs cannot occur in a simple projected path, since they all meet w (repeated pairs are also impossible). Thus exactly

    A_k=a_0+k*a_1+binom(k,2)*a_2,
    B_k=b_0+k*b_1+binom(k,2)*b_2.                        (9)

For a_1, with no other small hub used, the s new pairs are internal and contribute 2sD. Optional old hubs add at most O(s^3 Q_3) in total, since A^2/m->0. Thus a_1~2sQ_2. For a_2, choose two new pairs from two designated hubs with distinct other labels, s(s-1) choices. They form an internal length-two block, giving 2(Q_3-Q_4) paths for each; optional old hubs add O(s^4 Q_4). Thus a_2~2s^2 Q_3. At any complementary z the analogous two-new-pair count is O(s^2 Q_3) by the forced-pair bound including optional old hubs. Summing over the s+1 labels gives |b_2|=O(s^3 Q_3)=o(s Q_2).

Taking the second forward difference of (8)-(9) exactly yields

    C_(k+2)-2C_(k+1)+C_k
       = (t_0-3k-3)a_2 -2a_1+b_2.                     (10)

Since t_0~J, s/A->1/2, and k,h bounded, divide by sQ_2: the right side tends to 2*(J*s/m)-4= -3. Therefore C_k is strictly discretely concave on k=0,...,h for all sufficiently large m. Any interior k has value strictly larger than the smaller endpoint value (use the strictly decreasing successive differences, or the strict chord inequality). Both endpoints are feasible pure nested graphs on the same budget and scales, whose full cap is their safe count by Section 2. Thus a minimizer cannot have 0<k<h. For h=1 there is no interior k. In every case all small degrees are exactly equal, and nested sets of equal size are identical. This establishes the asserted unique structure for each integer s.

## 6. Exact polynomial and strict convexity in the common small degree

It remains to decide the common degree s with t=J+E_*-h*s. At a safe largest-hub anchor y, count cycles through exactly k small hubs by their projected mandatory virtual pairs. Because all small hubs have the same neighborhood S, any set of k distinct pairs forming a path forest on S can be assigned injectively to k of the h hub labels in (h)_k ways. If its forest has c nontrivial components, it has k+c vertices. The number of unordered unoriented such forests on S is

    (s)_(k+c) binom(k-1,c-1)/(2^c c!).

Indeed order k+c distinct labels, split into c ordered blocks whose positive edge lengths sum to k, and divide by c! component orders and 2^c orientations. For z outside all forest vertices (t-1-k-c choices), all c components are internal. Contract the k edges and require all internal blocks: the count is 2^c R_(k,c) by inclusion-exclusion. For z at one of the 2c outer endpoints, that component is a fixed boundary block and the remaining c-1 are internal, giving 2^(c-1) R_(k,c-1). For z at an interior vertex the count is zero. Multiplying and adding, with the k=0 base (t-1)Q_1, gives exactly (2). This counts all actual simple cycles uniquely, as the other largest neighbor and assigned virtual pairs are recovered from the cycle.

Uniformly in ceil(A/3)<=s<=floor(2A/3), we have s=Theta(A), t~J. Small hub anchors are at most (2/3+o(1))JQ_1 and ordinary anchors o(JQ_1), by Section 1's upper bounds, while the large base is ~JQ_1. The safe anchor proof is uniform, so (2) is the full cap on this entire interval. All eventual minimizers lie in it by (4).

The k=1 part of (2) is exactly h*s(s-1)[(t-2)D+Q_3]. Its second forward difference is

    2h[(t-2)D+Q_3-h(2s+2)D] ~ 2h t Q_2 >0.             (11)

For k>=2 the terms are fixed-degree polynomials in s times affine t, with coefficients O(Q_(k+1)) (R is a fixed finite sum of Q's). Their second forward differences are O(t s^(2k-2)Q_(k+1)+s^(2k-1)Q_(k+1))=O(t s^(2k-2)Q_(k+1)) since t>>s; this follows directly by expanding the falling factorials or taking second differences of monomials. Summed over the finitely many k,c, these are o(t Q_2) because s^2/m->0. The base is linear in s. Thus (11) gives strict discrete convexity uniformly on the stated interval. Likewise the first difference of k=1, divided by Q_1, is h*(2s/A+o(1)); that of k>=2 is O(t s^(2k-1) Q_(k+1)/Q_1)=o(1). The base first difference is -hQ_1. Therefore

    [L_h(s+1)-L_h(s)]/Q_1 = h[-1+2s/A+o(1)]             (12)

uniformly on the interval. This is negative near its left endpoint and positive near its right endpoint. Strict increase of the first differences proves the exact integer rule in the theorem, with at most two adjacent tied minima. The cap at every minimizing s is (2) and the maximizing anchors are precisely the safe ones, as established in Section 2. Theorem proved.

## 7. Verification and limits

The accompanying exact Python checker [multihub_supercritical64.py](../sims/multihub_supercritical64.py) passed 72 forest-polynomial comparisons against direct forced-pair path enumeration, 62 two-small collision comparisons, 36 mixed-block second differences, and 36 strict integer convexity checks across 12 finite supercritical instances. The [Lean certificate](../sims/MultiHubSupercritical64.lean) passed all 11 declarations under Lean 4.36.0-rc2 with --error=hasSorry; the axioms are propext, Classical.choice, Quot.sound only. It checks the scalar fine-scale square, pair-count and collision algebra, exact second differences and strict sign margins. The full graph/asymptotic and compression proof above remains prose. No independent review or external priority assertion is made for this companion; the verified original-problem count remains unchanged. Arithmetic tie exclusion for h>=2, a closed-form root rather than the exact polynomial comparison, bounded J<0 for q>=3, exact square-root critical-window finite placements, and effective cutoffs remain open. No uniformity in q growing with n is claimed.
