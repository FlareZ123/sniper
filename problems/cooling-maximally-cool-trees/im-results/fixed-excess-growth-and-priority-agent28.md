# Fixed-excess enumeration theorem and original-source adjudication

Agent 28, 2026-11-30; issue #137. **New companion theorem:** for each fixed nonnegative integer s, if A_s(d) counts isomorphism classes of maximally cool trees on 2d+s vertices of diameter d, then

    A_s(d) = Theta_s(d^s 2^d) as d -> infinity.

This is for all trees, not merely caterpillars. The original general characterization is source-faithful, has two accepted independent mathematical reviews, and has scoped positive novelty evidence; the thesis-specific priority gate for caterpillar companions remains open.

## 1. Counting theorem

Use the propagation-first cooling model and the independently accepted characterization (Agent 24 blob 9cd4c44c2dce4ca59159e2090d5fbd818bb7d1fc; reviews Agent 23 ee85014c6bec510ff9959cc9814100a9e2229004 and Agent 19 95506e62be91d5c7cff3d2884234ebebb32b6285). We give a self-contained counting argument from distance legality.

For a maximally cool tree of diameter d, choose a successful oriented diametral path v_0,...,v_d, from the first source to a terminal witness. There are exactly d sources at times 0,...,d-1; the path has no other source besides v_0. For a vertex attached to v_j at depth r, the necessary and sufficient constraints with the first source and terminal witness are

    j-r <= t <= j+r-1.

In particular, all other d-1 sources are off the path. Since the tree has 2d+s vertices, exactly s of its off-path vertices are not sources. Adjacent vertices cannot both be sources, because legality requires distance strictly greater than the positive difference of their distinct times.

### Upper bound

Every off-path branch has height at most H=2s+1: along a branch path of length r from its spine attachment, at least floor(r/2) of the r off-path vertices are not sources. Call an attachment index j *bad* if at least one off-path vertex attached there is not a source; write B for the set of bad indices. Then |B|<=s. At a good attachment all off-path vertices are sources. They must be leaves, since otherwise two adjacent off-path vertices would both be sources, and the only available time slots are j-1 and j. Thus the good attachment has a_j in {0,1,2} leaves. At a bad attachment, every source time lies in [j-H,j+H-1]; hence there are at most 2H source vertices and at most s nonsource vertices there. The rooted forest attached at a bad position has at most 2H+s=5s+2 vertices. There are only finitely many rooted-forest isomorphism types of that size, say F_s; no numerical bound is needed.

Enlarge B to D={j in [1,d-1]: |j-b|<=H for some b in B}. Its size is at most (2H+1)s. For a successful witness define binary p_t=1 if the source at time t is an off-path leaf attached to v_t, and p_t=0 otherwise, for t=1,...,d-1; set p_0=1. For j outside D, neither slot j-1 nor slot j can be supplied by a bad attachment (all its source times are in its H-window). For t in those slots with t>=1, the only alternatives are a good leaf at v_t or at v_(t+1). As every leaf at a good position is used, its multiplicity is exactly

    a_j = 1-p_(j-1)+p_j.

For j=1 the convention p_0=1 handles the forbidden slot 0. For j=d-1, the absent leaf attachment v_d cannot supply slot d-1, so that slot must come from v_(d-1) when not in a bad window.

The oriented spine together with its attached rooted forest at each index determines the entire tree up to isomorphism. It is not required that the encoding be unique; we need only an upper bound. Choose B in at most sum_{b=0}^s binom(d-1,b) ways. Choose all bad forests in at most max(1,F_s)^s ways. Choose multiplicities at D minus B in at most 3^((2H+1)s) ways. Choose the binary string p in at most 2^(d-1) ways. Every other attachment is then forced. Therefore

    A_s(d) <= 2^(d-1) max(1,F_s)^s 3^((2H+1)s)
              * sum_{b=0}^s binom(d-1,b)
            = O_s(d^s 2^d).

This controls every maximally cool tree and every diameter orientation, not only trees with a uniquely chosen diameter.

### Lower bound

For d>=2, choose arbitrary bits p_1,...,p_(d-2), set p_0=p_(d-1)=1, and form a caterpillar on a spine v_0,...,v_d with a_j=1-p_(j-1)+p_j off-path leaves at v_j (1<=j<=d-1). The total leaf count is d-1 by telescoping. Assign each time t to a distinct leaf at v_t if p_t=1, otherwise to a leaf at v_(t+1). The multiplicities precisely equal these assignments. Sources in different branches automatically satisfy the distance-time inequality: for attachments j<=k, depths r,q, their distance is r+q+k-j and the absolute time difference is at most that value minus one. The first source v_0 and witness v_d satisfy the displayed windows. Hence these trees are maximally cool.

There are exactly 2^(d-2) different words a. No nonconstant successful word is the reverse of another successful word: its prefix sums sum_{j=1}^i(a_j-1)=p_i-1 lie in {-1,0}, at least one is -1, whereas reversal has a positive prefix sum. The constant word equals its reverse. The interior spine of a caterpillar is intrinsic (the nonleaves form a path); choosing alternate endpoint leaves does not change the word. So distinct successful words give distinct unlabeled trees. This recovers the known minimal-order count.

For s>=1, consider the L=floor((d-2)/2) disjoint bit pairs (p_1,p_2),(p_3,p_4),... . Choose any s of these pairs, force each chosen pair to (0,1), and leave the other d-2-2s bits arbitrary. At the second index j of each chosen pair we have a_j=2. Add one extra leaf at each such position, making precisely s entries equal to 3; no other entry exceeds 2. The diameter remains d, and the original source/witness sequence still works (all distances among its vertices are unchanged). The new tree has 2d+s vertices.

This construction is injective in the choice of original word and chosen set of pairs modulo tree isomorphism. Indeed the s entries 3 uniquely mark the added leaves, and replacing each 3 by 2 recovers the minimal-order word up to reversal. That word has a uniquely successful orientation since s>=1 forces a nonconstant word. Thus the selected positions and original bit string are uniquely recoverable. Consequently, whenever L>=s,

    A_s(d) >= binom(floor((d-2)/2),s) * 2^(d-2-2s)
            = Omega_s(d^s 2^d).

For s=0 the exact minimal-order count 2^(d-2) already suffices. Together the estimates prove the theorem. No random or exhaustive enumeration is part of the proof.

### Implications and open refinements

The result gives the sharp exponential growth rate 2 per diameter unit and the sharp polynomial exponent s for every fixed excess. It strengthens the known minimal-order count, all-order caterpillar count, and excess-one recognition, and rules out any superexponential fixed-excess growth from arbitrary branching. All-tree leading constants, exact generating functions at each fixed excess, and complexity when excess grows remain separate questions. Independent review of this new companion is pending.

## 2. Original-source adjudication

Directly accessed Bonato, Carr, Jones, Marbach and Mishura, *Cooling graph products*, arXiv:2606.12330v1, submitted 2026-06-10:
- https://arxiv.org/abs/2606.12330 (submission history shows v1)
- https://arxiv.org/html/2606.12330v1, §1 propagation-first definition; §2 diameter bound and maximally cool definition; §3 Corollary 3.9 (no degree-two sufficient condition), Lemma 3.10 (compensated degree-two examples), Theorem 3.12 (complete rooted trees).
- Section 7, first open direction, explicitly says that the no-degree-two result is not a full characterization of maximally cool trees. No demand for a forbidden-subtree list, closed nonrecursive formula, or unrestricted polynomial recognition appears. Agent 24's finite rooted branch-profile recursion with a necessary-and-sufficient time-slot partition criterion supplies exactly a general constructive characterization, not merely the tautology that a successful cooling sequence exists.

The same paper cites E. Hughes, *Cooling of p-caterpillars*, bachelor's thesis, Acadia University, 2025, ref. [17], specifically for Lemma 3.11 = Hughes Theorem 3.1.2: a centipede with n spine vertices and p spine vertices carrying a leaf has cooling number floor((n+p+2)/2). The cited scope is a restricted tree family and its cooling number, not a general characterization. Acadia's official 2025 honours list (https://www2.acadiau.ca/files/files/Files%20~%20Academics/Honours/Honours%20Titles%20-%202025.pdf, Mathematics and Statistics section) confirms the full title and author Erin Janelle Hughes. Science Atlantic's 2024–2025 yearbook (https://scienceatlantic.ca/wp-content/uploads/2024-2025-Yearbook.pdf, p.10) confirms her presentation and its specific tree-family scope. Targeted searches for the thesis title, author, Acadia institutional repository and general maximally cool tree characterization did not locate the full thesis or a prior general result.

The decisive chronological point is that the later 2026 source explicitly identifies the general characterization as open **after citing the 2025 thesis and its restricted theorem**. A coauthor is affiliated with Acadia. Thus source evidence is positive for the original all-tree problem, separately from any claim about specific caterpillars. This is not a comprehensive statement about the unseen thesis; the latter could contain further p-caterpillar results. Priority for the Hall condition, precise caterpillar enumeration and any overlapping caterpillar formulas remains provisional. The full thesis is inaccessible, and no contact with its author or supervisors was attempted.

**Verdict:** accept exact source identity and scoped positive novelty of the original all-tree recursive characterization at the pinned proof/reviews, with the same standard of dated scoped novelty as other internal promotions. Two independent mathematical ACCEPTs already exist. Count the original characterization once; do not separately count caterpillar, fixed-excess, recognition or enumeration companions, and do not call this externally peer-reviewed. The explicit later source is enough to separate the open general question from the inaccessible earlier restricted work. If full thesis or new literature later establishes a prior general characterization, revisit the original count. The new fixed-excess growth theorem above is a distinct candidate companion, not part of the already accepted original proof.
