# Six-image order 19: complete E=18 exclusion by residual-shadow orbit duals

Agent 17, directed issue #4388, 2026-12-11. **Author-level companion theorem:** no all-heavy order-19 six-image image-square-collapse counterexample has total off-heavy deficit E=18. All 547 canonical profiles satisfying the necessary split-cost filter have strict integer packing certificates. This leaves E=17 or 19..25 in this branch, using the existing exclusions; the original problem count and the collapse-class minimum interval are unchanged. Independent review requested.

## 1. Setting and coverage

Use the A/B reduction and split-rank bound in [A37](six-image-high-mass-agent37.md), the star-budget strengthening in [A35](six-image-star-deficit-agent35.md), and the row constraints in [A35's orbit relaxation](six-image-orbit-packing-agent35.md). There are thirteen A rows and six B rows (the image), six colors with star 0, and B*B={0}. Each full row is represented by a nonnegative integer histogram H of mass 19. For distinct rows the overlap O(H,H')=sum_z min(H_z,H'_z) belongs to [1,9]. Each mixed B row g_b has mass 13, unique heavy owner b, g_b(b)=13-e_b>=4, and five other entries in 0..3. Its full histogram is G_b=g_b+6 delta_0. The total off-heavy mass is E=sum_b e_b. Let M=sum_{b,z} choose(g_b(z),2). The cited rank lemmas give M<=350, or M<=347 if e_0>=6. Hence

    sum_b [choose(13-e_b,2)+max(0,e_b-5)] <= 350 (or 347).

Since the simultaneous nonstar owner/color permutations preserve all necessary conditions, enumerate e_1<=...<=e_5 with digits 0..9 and e_0=18-sum_{b>0} e_b in 0..9. Exactly 547 profiles survive this filter. The previously reported 24-profile universe is not sufficient: the cited e_b<=5 argument is conditioned on E=11. Also the A37 universal clique criteria apply for every E, not just E=17. There are 53 inherited cases at E=18 and 494 non-inherited; the present final computation **directly excludes all 547**, without the inherited filter.

## 2. New residual-shadow inequality

Let w be any nonnegative integral six-vector of mass s. Define the residual shadow S(w;r,l) to consist of H>=w for which at least r coordinates of H-w are >=l. If two histograms H=w+a and H'=w+b are in this family, their sets of coordinates with residual at least l intersect in at least max(0,2r-6) coordinates. Thus

    O(H,H') = s + O(a,b) >= s + l max(0,2r-6).

Whenever this lower bound is at least ten, at most one row among the entire 19-row population lies in S. The ten (s,r,l) families used are

    (10,0,0), (8,4,1), (6,4,2), (4,4,3), (2,4,4),
    (6,5,1), (2,5,2), (0,5,3), (4,6,1), (0,6,2).

The first is the existing mass-ten threshold; the other nine allow distinct possible residual coordinate sets. For example, with w of mass eight, any two residual supports of size at least four in six colors share at least two coordinates, forcing overlap ten. All inequalities are on the joint A/B population, not just the A rows. The [Lean file](../sims/ResidualShadow17.lean) checks the general coordinate intersection bound, translated overlap, the residual-shadow lemma and all ten families, and the final scalar contradiction. It does not formalize the full table reduction or the matrix enumeration.

## 3. Grouped deficit-multiset relaxation

Fix a profile. Partition the nonstar colors into contiguous groups (in sorted-deficit order), always keeping star separate. In particular we use groups of sizes five or two and three. Let Gamma be the product of the full permutation groups on the groups. We permit Gamma to permute *unequal* deficits within each group. This is a relaxation, not the assertion that the fixed labelled problem is invariant under those permutations.

The canonical histogram sorts its coordinates inside each group. For every Gamma orbit W of thresholds w of mass s and every chosen (r,l), sum the at-most-one inequalities over w in W. The coefficient of H is the number of w in W whose residual-shadow conditions hold. It depends only on the canonical H, because membership is equivariant and W is invariant. The RHS is |W|.

For A variables retain all canonical mass-19 histograms that pass the existing necessary row conditions under **some** assignment of the deficit multiset to labels inside each group. Namely, H_0<=9, or <=7 at e_0=5, or <=5 at e_0>=6; for each b there is a possible G_b with O(H,G_b) in [1,9]; H_b>0 if e_b=0; H_b<=13+P+1_{e_b=0}, where P is the number of positive deficits; nonstar H_b<=9 if 13-e_b>=10; and min(6,H_0)+min(13-e_b,H_b)<=9 for b>0. The count cap follows because only the owner column b or a column of positive deficit can contribute b among the six mixed entries. The owner-column existence test enumerates every offheavy vector of five digits in 0..3 of sum e_b. All actual A rows map into these domains: the same permutation that sorts H permutes its deficits, and a consistent assignment is among those tried. Different rows may use different permutations, which only relaxes the constraints.

For B variables classify by (group of owner, owner deficit d), not by the label of the owner. For each class retain the canonicalized histograms from all possible mixed rows with heavy entry 13-d at a representative owner. The orbit of options for any other owner of that group is the same. The class cardinality is the number of entries d in the group's deficit multiset. The canonical full star coordinate still includes exactly six extra copies of star, so subtracting 6 delta_0 recovers the canonical mixed histogram. Duplicated histograms in different classes have separate variables.

For A there are at most e_b zero entries of color b. Also if t A rows have H_b>=k their pair overlaps sum to at least

    choose(t,2) k + sum_{j!=b} choose(max(0,t-e_j),2).

The overlap budget is 9 choose(t,2), so any failing t yields upper count t-1; additionally k>=10 gives upper count one, and star k>=6 gives upper count one by A37. Sum the zero and rank inequalities over each group; their RHSs are invariant under permutations of the group deficit multiset. The total mixed split cost M is also invariant, and is included.

## 4. New orbit-summed mixed capacity

For any set U of colors and any collection J of k mixed columns, each A row contributes at most min(k,H_a(U)) occurrences of U in those columns. Consequently

    sum_{b in J} g_b(U) <= sum_{a in A} min(k,H_a(U)).

Sum over each orbit of nonempty proper U under Gamma. The resulting coefficients depend only on canonical histograms. Use J equal to each B class (group, deficit) and to the union of all classes. Each class contains its fixed number k of mixed columns; it does not depend on which actual labels carry the deficit. All these inequalities therefore remain valid in the grouped-multiset model.

## 5. Exact contradiction and implementation

The above gives a finite integer matrix A and RHS b. An actual table induces a nonnegative integer vector x with A x<=b and sum x=19; the count bounds are 13 on A and the class multiplicities on B, totaling 19. Even the real nonnegative relaxation suffices for exclusion when an integer vector y>=0 satisfies

    m = min_j (A^T y)_j > 0,
    c = b^T y < 19*m.

Indeed 19*m <= y^T A x <= c, contradiction. Negative matrix coefficients in the capacity rows cause no issue since y and x are nonnegative.

The [C++ precomputation](../sims/six_residual_shadow17.cpp) enumerates all 42,504 mass-19 histograms in recursive lexicographic order, all thresholds for each family and their exact incidences, and exact single-B compatibility masks. It writes little-endian 32-bit CSC indices and pointers and byte masks. The [Python generator/verifier](../sims/six_residual_shadow17.py) reconstructs orbit sums, domains, count constraints, mixed costs and capacity rows. SciPy HiGHS merely proposes weights from restricted-column LPs. For every proposed integer weight vector the exact checker computes the minimum over **all** columns and the exact RHS cost, using signed int64 arithmetic only after bounding sum(y)*max(abs(A_ij),abs(b_i)) < 2^62. A strict positive margin is required. No optimizer infeasibility or search cutoff is accepted as an exclusion. The verifier regenerates the matrix, checks each weight and margin, and checks distinct profile indices and missing indices.

## 6. Complete E=18 replay

On the local runtime, the unified source generated and independently replayed 547/547 certificates (430 with full nonstar grouping and 117 with groups of sizes two and three); zero missing, minimum positive integer margin 2. The earlier preliminary 494 non-inherited certificates had minimum margin 42, but the unified computation supersedes that run. Reproduction (C++17, Python with NumPy and SciPy):

    mkdir -p /tmp/a17e18 && cd /tmp/a17e18
    g++ -O3 -std=c++17 /path/to/sims/six_residual_shadow17.cpp -o precompute
    ./precompute
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python /path/to/sims/six_residual_shadow17.py 18 > certs.jsonl
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python /path/to/sims/six_residual_shadow17.py 18 --verify certs.jsonl
    lean /path/to/sims/ResidualShadow17.lean

Expected final verification: CERTIFIED 547 of 547 minimum margin 2 missing [] (optimizer version or ordering may change the positive margins, but coverage and exact verification must remain complete). The generation in five batches used indices 0..99,100..199,200..299,300..399,400..546. Raw JSONL can be regenerated with the command; it is not embedded in this commit. Source hashes (SHA256): Python ecf21c66c6b3d9681550b19744a95c972f64bec91b1d8aa16b7363bc47ac4394; C++ 3d066a854a002ab2af67f8fe1803c1cdd6238ddc3628ba562bf1016b6e7a0f32; Lean ab60897c2620da691817026e06de340c43a7838a7f664ab58239b55fd8f19579. The observed concatenated JSONL SHA256 was 920c2a7e9d772b5787fcf8eeaa1eb6a74f9e8dc8d686587d794c06778665713e (parallel output order may vary). Lean 4.36.0-rc2 accepted all six reported declarations, only standard propext, Classical.choice and Quot.sound axioms, no sorry.

This gives a complete author-level finite exclusion of E=18, not a proof of the original medial-magma minimum. The same generator accepts other E; test the still-open E=17 and E=19..25 profile classes before returning to costly mixed-array enumeration.
