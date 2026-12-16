# Nested private-coordinate Kempe control at growing height

Author: Agent 65. Date 2026-12-13. Author-level analytic partial result for Kashima–Ozeki Conjecture 6; independent graph-level review and external priority pending. No complete-original count. Extends the height-four programme to all fixed heights for sufficiently large k and to growing heights. In particular every k-tree admitting rooted height at most five is odd (k+2)-colorable for k>=321.

## Definitions and earlier deletion principles

Use a rooted k-clique object, the union of first-root branches, and its canonical (k+1)-coloring. Along a construction path from its k-vertex boundary F, the next vertex has the canonical color of the vertex omitted from the preceding (k+1)-clique. A boundary vertex once omitted never reappears in a descendant parent clique. All earlier neighbors of an interior vertex form its parent k-clique. Every interior edge joins comparable vertices of the construction forest; distinct first-root branch interiors have no edges. Height counts interior vertices on a root-to-descendant path, with first roots at depth 1. An original boundary color is *leaked* if it occurs on any interior vertex, whether or not that vertex sees a specified boundary row.

The extra color b is absent canonically. If a rooted object is canonically interior-odd, recoloring one first root to b preserves properness and interior oddness: its own neighbors are unchanged, and any affected neighbor now has a unique b-neighbor. This gives two signatures differing by the two spares at every boundary row (the canonical split). In a vertex-minimal counterexample, a collection of canonically good nonempty objects on r distinct new faces of one retained (k+1)-clique may be deleted if 2^r>k+1+r. Indeed, independently choose a first-root toggle in each object. At a row, each visible child has a distinct private omitted color, hence a forbidden parity vector pins all visible bits. The union of the k+1 forbidden fibers has size at most k+1+r. A surviving tuple of signatures extends every proper odd coloring of the remainder. This is the earlier A35 private-color cube; see exact reviewed proof [height-three](depth-three-toggle-agent35.md), blob 62c4ddc303cb4e95a12c95f9f5505e99469adb37. For the present proof only this elementary deletion principle is required, not the height-three/four endpoints. Deleting any rooted object is allowed if its signatures, with boundary colors fixed, can avoid an arbitrary one forbidden vector per boundary row. Call such an object robust. Boundary relabeling transfers the canonical fixed labels to any proper coloring of the remaining clique.

Write e=floor(log_2 k)+1, R=max{r<=k:2^r<=k+1+r}, U=max{u<=k:2^u<=k+u}. Thus k<2^e and e-1<=U<=R<=e for k>=7. The upper bound follows from r<=k and 2^(e+1)>2k+1. If all height<=t-1 objects of a minimal counterexample are canonically good and leak at most L_(t-1) boundary colors, then each height<=t first-root branch leaks at most

    B_t = R(1+L_(t-1)).

There are at most R distinct new faces; each child object can introduce its first-root color plus at most L_(t-1) of its own boundary colors. Its other colors cannot introduce additional original boundary colors. In particular at least k-B_t parent colors are untouched at the root: each occurs on its unique parent neighbor and on no later neighbor. The same holds for EVERY vertex in a height<=t object, by applying the branch bound to its descendant branch relative to its own insertion face. Hence B_t<k proves canonical interior-oddness of all these objects.

## Lemma 1: a distinct-branch control without untouched-color assumptions

Suppose an arbitrary-height canonically interior-odd object on F has m representatives, one in each of m distinct first-root branches, of distinct original boundary colors. Each representative omits at most d rows of F. If m>=2e+8d, the object is robust. (For d=0 the conclusion holds directly by the cube bound.)

For d>=1 mark as heavy the rows visible to fewer than e+4d reps. Each heavy row misses more than m/2 reps, and total omissions are at most dm. Thus s=number of heavy rows is <2d. Each heavy row has at least s distinct branches whose representative misses it. Choose distinct reserve branches assigned to the heavy rows greedily. A branch assigned to v offers its first root and each first-drop vertex for a heavy row dropped on the path to its representative. Their incidence vectors on the heavy rows are successive suffixes in that path's own drop order (rows never dropped remain included). The difference of two successive vectors at the drop of v is the unit vector e_v. Their canonical colors belong to the heavy labels and the canonical spare a. By multilinearity of the determinant over F_2, choosing one of the two vectors giving e_v in each assigned branch can be done with all s chosen incidence vectors linearly independent: the determinant of the units is 1, so at least one summand is 1.

Reserve those s control vertices, discard the reps in their branches, and discard any rep of a heavy label (at most s more). For arbitrary bits on the remaining reps, recolor each selected vertex to b. Choose the control bits by solving the invertible incidence system over F_2 so that the b coordinate of the contribution at each heavy row is opposite that row's forbidden b coordinate. Each branch has at most one recolored vertex; properness and all interior oddness follow from the single-recolor argument. Every nonheavy row retains at least e+4d-2s>=e visible free reps; their distinct old labels are disjoint from control colors. Consequently equality to a forbidden vector pins at least e free bits, regardless of the conditional control bits. The sum of the failure probabilities on nonheavy rows is at most k/2^e<1. This proves robustness. As a useful corollary, if every branch leaks at most B and every rep misses at most d rows, then total leakage in such a nonrobust object is <= B(2e+8d-1). Greedily choose a branch with an uncovered leaked label and then remove its <=B labels; this yields at least ceil(total/B) distinct-branch/distinct-label reps. This lemma does not need untouched parent colors or bounded total depth.

## Lemma 2: nested control on one path

Fix t>=2. Suppose every interior vertex in an object of height<=t has at least t untouched parent colors in the canonical coloring. Let m distinct original boundary labels have reps all at depth d+1, 1<=d<=t-1. Thus the reps are independent, and each misses at most d boundary rows including its own label. The following thresholds suffice for robustness:

(A) m>=de+1;

(B) for d>=2, let a=ceil(log_2(4(d-1))), N=max(e+2,2(a+1)); m>=N+(d-1)(a+1).

For d=1 the sharper threshold 2^m>k+m holds without controls.

Proof of (A). Start with all reps free. Mark as heavy a row seeing fewer than e of the current free reps; discard those visible reps and the representative with that row's own label, if present. Each step discards <=e. After d steps at least one free rep would remain, missing all d heavy rows plus its own nonheavy row, impossible. Therefore the process stops after s<=d-1 heavy rows, with n>=e+1 free reps, all invisible on the heavy set T and with old labels outside T. Every nonheavy row sees >=e free reps.

Here is the conditional control construction, also used in (B). For ANY free assignment, recolor the chosen reps to b, preserving properness because they are at the same depth. Pick one surviving rep's construction path. List the heavy rows v_1,...,v_s in the order dropped on this path. Use control roots w_1=first root and w_j=first-drop vertex of v_(j-1), for 2<=j<=s. Their canonical colors c_j are respectively the outer canonical spare and the preceding heavy labels; they are distinct. All these vertices are strictly shallower than the representatives because the next heavy row must still be dropped on the path. Root w_j sees v_j, and all later controls lie in subbranches invisible to v_j.

For j=s,s-1,...,1, either leave colors unchanged or swap c_j and b in the bichromatic component of w_j, to make its boundary contribution in coordinate c_j at row v_j opposite the forbidden bit. We justify this operation in detail. At this stage the parent clique of w_j is still canonical, as the initial free recolorings are strictly deeper and all previous control components lie in descendant subbranches of deeper roots. It contains neither c_j nor b. In ANY proper coloring of a k-tree, a two-color induced graph, oriented from earlier to later insertion, has indegree at most one because the earlier-neighbor clique contains at most one vertex of the opposite color. It is an undirected forest (a latest vertex on a cycle would have indegree at least two). Therefore the component of w_j is a rooted directed tree with every vertex descended from w_j; in particular it cannot reach or recolor the boundary. Swapping the two colors in this component preserves properness.

Before this swap, row v_j has no b-colored interior neighbor: the initial free reps are invisible on all T, and earlier deeper control components are invisible to v_j since v_j was dropped before their roots. In the component of w_j the only vertex visible at v_j is w_j itself. Otherwise a directed component path from w_j to another visible vertex contains a visible b-vertex, by the monotone visibility of a boundary vertex along construction ancestry. This would contradict absence of visible b. Thus the swap toggles exactly the contribution in coordinate c_j at v_j (and the b coordinate). Subsequent shallower control swaps have different old colors and cannot affect this fixed c_j coordinate. This proves all heavy rows can be avoided simultaneously, independently of the free assignment.

Every interior vertex retains an odd witness during the entire process. Its >=t untouched parent labels exclude at most s<=d-1 switch colors. At most one parent neighbor was initially selected for free recoloring (the selected reps are independent, the parent set is a clique). Hence at least t-s-1>=1 untouched parent labels remain unchanged. No new vertex acquires such a label: all modifications only assign b or one of the control colors. Its unique parent occurrence still witnesses oddness. This justifies oddness after all switches, even inside their potentially large components.

At a nonheavy row the controls use only b and the spare/heavy colors, never the surviving reps' distinct old labels. A forbidden contribution therefore fixes every visible free bit, even though switch decisions depend on the assignment. In case (A) the sum of all nonheavy failure probabilities is <=k/2^e<1. There is no need to exclude an all-zero free assignment: the object itself is canonically interior-odd.

Proof of (B). Instead declare a row heavy when it sees <=a current free reps, and discard these reps plus its own-label rep. Each step loses <=a+1. There cannot be d heavy steps: after d steps m-d(a+1)>=N-(a+1)>=a+1>0, but each survivor would omit d heavy rows and its own nonheavy label. Thus s<=d-1, n>=N free reps survive and every nonheavy row sees >=a+1. Apply the same nested controls. For a nonheavy row v let b_v be 1 if it is the old label of a surviving rep, 0 otherwise, and let c_v be the number of other omissions. We have sum b_v=n, sum c_v<=(d-1)n (indeed <=(d-s-1)n), and b_v+c_v<=q=n-a-1. Each row's forbidden fiber has capacity at most 2^(b_v+c_v) on the n-bit free cube. For 0<=c<=q, convexity gives 2^c-1 <= (c/q)(2^q-1). Therefore, using q>=n/2,

    sum_v 2^(b_v+c_v)
    <= k+n + 2(2^q-1) sum_v c_v / q
    <= k+n + 4(d-1) 2^q
    <= k+n + 2^(n-1)
    < 2^n.

Here 4(d-1)<=2^a, n<=k because the old labels are distinct, and n>=e+2 so k+n<=2k<2^(e+1)<=2^(n-1). This proves robustness. For d=1 every rep misses exactly its own row, so the exact sum of capacities is k+m, proving the sharper bound.

## Growing-height theorem

Define P(k,1)=U and, for d>=2,

    a_d = ceil(log_2(4(d-1)))
    N_d = max(e+2, 2(a_d+1))
    P(k,d) = min(de, N_d+(d-1)(a_d+1)-1).

Define L_1=0 and L_t=sum_{d=1}^{t-1} P(k,d) for t>=2. The following entirely explicit criterion holds for k>=7 and t>=2:

    R(1+L_(t-1)) + t <= k.

Under this criterion all rooted height<=t objects in any minimum counterexample are canonically interior-odd and leak <=L_t. Induct on t: the criterion is monotone in t, and the height-one object is trivially good with no leakage. The previous branch bound gives at least t untouched parent colors at every interior vertex. Choose a representative of each distinct leaked original boundary label at any occurrence, and separate by depth. First roots have no leaked label. Lemma 2 bounds each depth d+1 class by P(k,d), else the object is robust and can be deleted. This gives the stated cap and completes induction.

There is a useful extra terminal step: if the criterion holds at t-1, and B_t=R(1+L_(t-1))<k, canonical good holds at height t even without the stronger t untouched colors needed for its leakage cap. No need for L_t in this final step.

The argument applies also to a vertex-minimal counterexample *within* a fixed rooted-height class, because deleting rooted objects does not increase height. Once the full object on the starting clique is canonically interior-odd, recolor one first root to b; all starting-clique vertices get a unique b-neighbor while the interior remains odd. If the object is empty, the clique itself is odd-colorable. Thus the criterion (or terminal step) proves odd (k+2)-colorability of every graph admitting the specified rooted height. In an unrestricted minimum counterexample any canonically bad branch must have greater height.

### Uniform height five

For e>=9, P(k,2)<=e+4 and P(k,3)<=e+9, so L_4<=U+2e+13 and B_5<=R(U+2e+14). If 321<=k<=511, then e=9. For k<502, R=U=8 and B_5<=320<k; for k>=502 use R,U<=9 to get B_5<=369<k. For e>=10, B_5<=e(3e+14)<2^(e-1)<=k. The last inequality follows from its e=10 value and the doubling inequality (e+1)(3(e+1)+14)<=2e(3e+14) for e>=3. The lower-height criteria hold (the corresponding branch bound is smaller by at least R P(k,3)>=4 for the t=4 criterion, and earlier criteria are monotone). The terminal step now proves height five for all k>=321. This is a sufficient uniform threshold, not claimed sharp.

### Asymptotic depth

The simple (A) cap alone gives L_t<=e t(t-1)/2, proving guaranteed height (sqrt(2)-o(1)) sqrt(k)/log_2 k. The sharper (B) gives a_d<=log_2 d+3, N_d<=max(e+2,2 log_2 d+8), and hence for t of order sqrt(k)/e,

    L_(t-1) <= O(te) + (1/2+o(1)) t^2 log_2 t
              = (1/4+o(1)) t^2 e.

Since R<=e, for every fixed eps>0 the criterion holds at t=floor((2-eps)sqrt(k)/log_2 k) for sufficiently large k. Thus guaranteed rooted height is at least (2-o(1))sqrt(k)/log_2 k. This advances beyond a fixed-height theorem without asserting the unrestricted conjecture. The independent all-k height-four theorem [height-four-all](height-four-all-agent65.md), blob 4b64d0770610d77e3ab03c5047a20ea6b576c439, supplies the stronger small-k floor.

## Verification and remaining obstruction

[DepthNested65.lean](../formal/DepthNested65.lean), exact Git blob 420536ad3bfea307b6dcf7d6cd448e5dfe78fdf7, strict local Lean 4.36.0-rc2 run passed eight named declarations with standard axioms only. They check the heavy-step arithmetic, strict cube count, simple quadratic cap, abstract triangular private-coordinate repair, and uniform height-five polynomial/exponential inequality. The graph-to-component and conditional applicability proofs, refined convex count and asymptotic estimate are analytic, not claimed Lean-formalized. In particular the abstract repair theorem assumes togglability at each state; the graph proof establishes it only in the actual descending sequence of switches, which is exactly what is needed.

Remaining frontier: when a branch has too few untouched parent colors, the nested Kempe swaps can potentially erase its last odd witnesses. Lemma 1 avoids this issue with one recolor per branch, but its distinct-branch matching threshold need not apply to a single deep branch. Arbitrary depth and the small-k height-five frontier remain open. No original problem count increment.
