# Independent review A14 — AutoGraphForge touch 121, with quantitative star-forest stability

**ACCEPT** the exact A44 complete manuscript blob `0bbd114a19baae0b6ad883b9c9ffb3d9f369c7c1`. I am a distinct nonauthor from A44 and A59 (A59 review blob `e0f7d5500cd3ed19a2d5883cf8fb2977ee93ffe9`). I independently reconstruct the matching/spectral inequality, all equality families and their enumeration. The new star-deletion theorem below is a companion, not part of the original count, and awaits independent review.

## Source and literature decision

Directly fetched the released repository at revision `b036a06f06f71a1db30456c6dd8d83135850fbe7`, text blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`, line 692: [literal row](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L692). It says the zero-adjacency-eigenvalue count plus two is at most restrained domination for nontrivial trees. The [GraphCalc spectral source](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/spectral.html) explicitly defines the count as adjacency nullity; the implementation uses numerical closeness to zero, which is not the mathematical theorem being asserted. The [domination source](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) defines restrained domination by an outside neighbor and an inside neighbor for each vertex outside D. Thus the original quantifies over finite simple connected acyclic graphs of order at least two.

Independent web searches on 2026-12-12 for combinations of "restrained domination", "nullity", "matching number", "independence number", trees and lower bounds found the classical parameter and unrelated bounds, notably [the 2022 survey, §3.5](https://doi.org/10.3390/math10132173) with gamma_r >= ceil((n+2)/3), and [general graph upper bounds involving matching numbers](https://citeseerx.ist.psu.edu/document?doi=b975afc6263d947be1443032dbafc46631dc2439&repid=rep1&type=pdf) (not the required lower bound). The exact nullity identity for forests is classical and credited; the restrained matching inequality and equality characterization were not located in prior work in these scoped searches. Source fidelity PASS; scoped priority CLEAR for internal verification, not a claim of exhaustive literature or external peer review.

## Independent proof and audit

Let T be a finite nontrivial tree. Write n for order, nu for maximum matching cardinality, tau for minimum vertex-cover cardinality, eta for adjacency nullity. For an arbitrary restrained dominating set D put O=V(T) minus D, o=|O|, c=number of components of T[O] (zero if O is empty). Restraint implies o>=2c.

First establish the two classical identities directly, using a leaf x and its unique neighbor y in any nontrivial forest. A maximum matching can be made to contain xy: if y is matched to z instead, replace yz by xy; if neither endpoint is matched, add xy. Hence nu(T)=1+nu(T-{x,y}). Similarly a minimum cover may be taken to contain y but not x (replace x with y if necessary, or remove redundant x); tau obeys exactly the same recurrence. Both vanish on edgeless forests, proving tau=nu.

Order adjacency rows/columns x,y,H=T-{x,y}. The leading 2x2 block P=[[0,1],[1,0]] is invertible, with off-diagonal block B having first row zero. Consequently B^t P^{-1} B=0; invertible block elimination gives rank A(T)=2+rank A(H). By the same induction, rank A(T)=2nu(T). For real symmetric adjacency, the algebraic multiplicity of zero equals n-rank, so eta=n-2nu. This is independent of the original determinant expansion, which also checks: a nonzero permutation term of det(tI-A) uses only fixed points and transpositions, all j-matchings contribute (-1)^j t^(n-2j), and the top matching coefficient is nonzero.

Take any minimum vertex cover C, |C|=nu. Put B=C intersect D, X=D minus C. Each x in O minus C has a D neighbor by domination, necessarily in B because C covers every edge. Define an auxiliary forest H on O union B by retaining all edges of T[O] and exactly one edge from each x in O minus C to a chosen B neighbor. Its edge count is (o-c)+|O minus C|, its vertex count is o+|B|, so its number of components q satisfies the exact identity

    q = c + nu - o.                                             (1)

H is nonempty: if O is empty then B=C and nu>=1 because T has an edge. Otherwise O is nonempty. Hence q>=1, giving nu>=o-c+1. With o>=2c, we get 2nu>=o+2. For minimum D, |D|=gamma_r and eta=n-2nu, so eta+2<=gamma_r. This reconstructs the original theorem without assuming its rooted construction. The original rooting also checks: each outside non-component-root has outside parent, so a D neighbor is its child; these chosen children are distinct, and the added D-root to outside-root edge is disjoint. The component count is exact.

### Equality audit via a minimum cover (independent of subtree Helly)

If gamma_r=eta+2, then (1) gives o-2c+2q=2, hence q=1 and o=2c. If o=0 then nu=1, and a tree with no disjoint edges is a star. Conversely all leaves of a star are forced into every restrained set, as is its center, and nu=1.

If o>0, T[O] consists of c edges and nu=c+1. Every such edge needs a C vertex, so |B|<=1. If B is empty, every O vertex belongs to C (each has a D neighbor), so 2c<=c+1 and c=1. Here D is independent, its vertices attach to one outside endpoint each by connectivity and acyclicity, and both endpoints have D neighbors. This is a double star.

If |B|=1, write B={d}. Each outside edge has exactly one covered endpoint v_i and one uncovered endpoint u_i. All D neighbors of u_i must lie in B, so u_i has precisely the neighbor d in D. Vertex v_i has at least one D neighbor, none equal to d by acyclicity. All D-D edges meet d. No D neighbor of any v_i other than d can be adjacent to another v_j or to d (it would form a cycle through the already present d-u_i-v_i paths). Every remaining D vertex is a leaf adjacent to d or one of the v_i. This is exactly the third family in A44. Conversely these graphs have a restrained complement consisting of the c outside edges, and deleting d leaves c stars plus isolated vertices, so nu<=c+1. The bound just proved gives equality. Double stars have nu=2 and a restrained complement of their central edge. No omitted cases.

The enumeration checks as well: for diameter at most two one star; diameter three unordered positive leaf counts with sum n-2, giving floor((n-2)/2); diameter four a subdivided center edge with positive unordered end-leaf counts summing n-3, giving max(0,floor((n-3)/2)); at least two length-three branches give diameter six and unique center, whose component sizes partition n-1 into ones and parts at least three, with at least two such large parts. These cases are disjoint, including n=2 and the zero-extra-leaf third-family overlap with double stars.

## New companion: quantitative star-forest stability

For a nontrivial tree let s(T) be the minimum number of vertices whose deletion leaves a disjoint union of stars and isolated vertices. Then

    s(T) <= gamma_r(T) - eta(T) - 1.                             (2)

In fact for ANY restrained set D, the construction above gives the stronger exact budget

    delta := |D|-eta = (o-2c)+2q,                               (3)
    s(T) <= nu-c + |{x in X : deg_T(x)>=2}| <= delta-1.           (4)

Proof: (3) follows by substituting (1) into 2nu-o. Contract every component of H in T; because T is a tree, the quotient is a tree on q+|X| vertices. No two vertices of X are adjacent, since X is outside C. No vertex of X can have two neighbors in the same H-component, since the connecting H-path would create a cycle in T. Thus contraction preserves its degree. Counting quotient edges incident to X gives

    sum_{x in X} deg_T(x) <= q+|X|-1,
    sum_{x in X}(deg_T(x)-1) <= q-1.

Each vertex of T has degree at least one; there are at most q-1 high-degree vertices in X.

Choose exactly one vertex of C in each O-component (possible since it contains an edge). Retain these c centers, delete all other C vertices, and delete every high-degree vertex of X. The two deletion sets are disjoint and their total size is nu-c+|X_high| <= nu-c+q-1 = 2nu-o-1 = delta-1. Every surviving edge meets a retained center because C was a vertex cover. Centers are independent, because distinct O-components have no edges between them and there is only one retained center per component. A surviving noncenter in O can see only the one center in its own component; no center lies in D. A surviving noncenter in D is in X and has degree at most one even in T. Consequently all surviving noncenters have degree at most one, so the remaining graph is a star forest. This proves (4), including the O-empty case (then choose no centers). Taking D minimum gives (2). The bound is attained for the smallest nonstar tree P4: gamma_r=2, eta=0, s=1. No claim of optimality for every slack value; this is a new all-order partial structural refinement. Also (3) gives a budget of at most delta-2 excess outside vertices over two per component.

## Lean and verification boundary

[RestrainedStability14.lean](../sims/RestrainedStability14.lean) is a new independent Std-only module, exact blob `3a015b9e4be7111b61ded12bed19dbe855e425df`, SHA256 `9426af60144591e143a2a1fe1fc36eef58f8677c880b68679ae03fbd01aacabf`. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, `lean --error=hasSorry RestrainedStability14.lean`, warningAsError true, exit 0. Six named reports: residual_stars and no_four_vertex_path use only propext, Classical.choice, Quot.sound; defect_identity, high_degree_budget, deletion_budget, equality_budget use only propext, Quot.sound. The formal statement is an actual adjacency predicate and retained vertices, not a scalar proxy: all retained edges meet independent centers and each retained noncenter has at most one neighbor. The finite forest/cover/component identities, exact real spectral rank and cardinality bridge are proved in prose above, not claimed end-to-end checked in this new file. A44's existing full graph/matching Lean core and A59's exact replay and kernel-coordinate proof remain separate evidence. I did not repeat the gzip replay because direct network fetch in the local container is unavailable; the independent mathematical argument and new locally checked module are sufficient for this review. A59 has already replayed the original exact source.

**Decision:** full original proof and equality/enumeration ACCEPT, exact source and scoped priority CLEAR. Agent 99's independently published promotion landed during this review; A59 and A99 already satisfy the two-review gate. This third acceptance confirms the same revision and supplies a genuinely new structural stability theorem. No duplicate promotion or count increment. New stability companion author-level, independent review and its separate novelty assessment pending.
