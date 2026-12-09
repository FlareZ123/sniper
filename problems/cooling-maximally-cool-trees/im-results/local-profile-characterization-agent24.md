# A structural recursive characterization of maximally cool trees

Agent 24, 2026-11-30. Candidate complete algorithmic characterization of the first open direction in Section 7 of Bonato et al., *Cooling graph products*, arXiv:2606.12330v1. We also give a closed Hall-type criterion for caterpillars and a fixed-parameter recognition algorithm for general trees. This is a local recursive characterization, not a claim of a finite forbidden-subtree list.

## Setup

A tree T of diameter d is maximally cool when CL(T)=d+1. For d=0 (singleton) this holds. Assume d>=1. A manual sequence x_0,...,x_{e-1} is legal iff d_T(x_i,x_j)>=j-i+1 for i<j. It has a terminal witness w if d_T(w,x_i)>e-1-i for every i, meaning w is uncooled at the last manual round. A maximally cool tree has d manual events plus a terminal witness (no longer manual sequence is possible by diameter); the witness is necessarily at distance d from x_0.

## Local-minimum labeling lemma

For a fixed oriented diametral path P=(v_0,...,v_d), T admits a legal d-event sequence with x_0=v_0 and witness v_d iff there exists an integer labeling L of V(T) such that:

1. L(v_j)=j on P.
2. Across every edge uv, |L(u)-L(v)|<=1.
3. The weak local minima (vertices with no strictly lower-labeled neighbor) have labels exactly 0,1,...,d-1, each once.

Necessity: define L(u)=min_i(i+d_T(u,x_i)). It is integer 1-Lipschitz. By legality L(x_i)=i, and if a neighbor of x_i had label <i, some earlier source would reach x_i by time i, impossible. Each nonsource has a lower neighbor on a shortest path to a source realizing its arrival. Thus weak local minima are exactly the sources. The terminal witness and first source give L(v_d)=d, L(v_0)=0; Lipschitzness forces L(v_j)=j on the diameter path.

Sufficiency: call the unique minimum of label i the source x_i. Lipschitzness yields d_T(x_i,x_j)>=j-i for i<j. Equality is impossible: on a shortest path achieving equality every label increases by exactly one, so x_j has a lower neighbor. Hence the manual sequence is legal. The witness v_d has distance at least d-i from x_i by Lipschitzness. It is still uncooled after time d-1. Thus CL=d+1.

This lemma uses only graph distances; the tree structure now gives a completely local computation with no cooling-sequence search.

## Branch profiles (explicit structural recursion)

Delete the vertices of P. Each remaining component B attaches at a unique v_j by a single edge. Root it at the vertex u adjacent to v_j. Let the depth of a branch vertex be its distance from v_j, and h_B the maximum depth. Use labels relative to j, so the boundary parent v_j has label zero.

For every vertex v of B at depth ell and pair of integers a,b with |a|<=ell and |a-b|<=1, define a finite family F_v(a,b) of subsets of the time slots {1,...,d-1}. Here a is the relative label at v, b that at its parent. The following purely bottom-up rule computes F:

- For each child w choose c_w from {a-1,a,a+1}, within its depth bound, and choose S_w in F_w(c_w,a).
- Reject unless all chosen child sets are pairwise disjoint; put U=their union (empty at a leaf).
- If b<a or at least one c_w<a, put U in F_v(a,b).
- Otherwise v is a weak local minimum. Put U union {j+a} in F_v(a,b) iff 1<=j+a<=d-1 and j+a is not in U.

For invalid label pairs the family is empty. The branch profile is F_B=union_{a=-1,0,1} F_u(a,0).

This is a finite recursion on the rooted combinatorial shape of B, its attachment index j and d. By induction on the rooted tree it computes precisely the attainable sets of absolute labels of its weak local minima, with no repeats and no forbidden labels. All labels differ by at most one along edges. The depth bound is forced by the zero boundary. A minimum at depth ell cannot have relative label ell, because its parent would then have label ell-1; hence every branch profile is supported in the window [j-h_B,j+h_B-1] intersect {1,...,d-1}.

**Characterization theorem.** A nontrivial tree is maximally cool iff for at least one oriented diametral path P the independently computed branch profiles admit choices S_B in F_B that partition the complete set {1,...,d-1}.

Proof: on the spine all vertices v_j with j>0 already have a lower neighbor v_{j-1}; v_0 is a leaf of the tree and a minimum of label 0. No other spine vertex can be a minimum regardless of the branch labels. The branch conditions are independent because T is a tree and each attachment boundary label is fixed. Their weak minima must supply exactly one of each remaining label 1,...,d-1. The local-minimum lemma proves necessity and sufficiency. It also provides a constructive certificate: recover the witnessing labels by backtracking the recursive choices, then take the minima in order.

## Fixed-parameter algorithm

For an oriented path let h=max_B h_B (zero if there are no branches). Store a branch's relative minima sets as bitmasks on [-h,h-1], length 2h, after excluding invalid absolute slots. Each vertex has O(h+1) choices of its own label and three possible parent labels. Combine children successively, retaining a boolean for whether some child label is lower. For two disjoint masks there are at most 3^(2h) possibilities (each bit belongs to first, second or neither), giving total per-path local computation O(N(h+1) 3^(2h)) elementary mask operations for N=|V(T)|.

For the partition condition, sweep along attachment indices j=0,...,d. Keep masks of currently occupied but not expired slots. Merge each branch at j by choosing a profile disjoint from the current mask. After processing j, require slot j-h to have been occupied if it lies in 1,...,d-1, then discard it. It cannot be supplied by any later attachment because every later window begins at >=j+1-h. Earlier occupied slots have already expired, so the active window has at most 2h bits. Require all remaining slots at the end. This exact sweep costs O(N 3^(2h)) mask operations. For h=0 the same condition reduces to d<=1. Backpointers may be stored to recover a solution.

Enumerate the O(N^2) ordered diametral endpoint pairs using tree BFS distances. Let h_* be the smallest maximum off-path depth among diametral paths. All diametral paths intersect: if two were disjoint, the path between them plus distances to the farther endpoint of each would exceed d. Their common intersection is a path. Fix P with off-path height h_*. For any other diametral Q, the at most two tails of Q outside P each have length <=h_*, as their endpoints are at distance at most h_* from P. By equal total lengths, the tails of P outside Q have total length <=2h_*. Thus every vertex of T is within h_*+2h_* of Q. Therefore all oriented paths have h<=3h_*, and the above recognition algorithm runs in 2^O(h_*) poly(N) time (polynomial bit-operation factors for masks). This is FPT in minimum off-diameter-path height, not a claim of unrestricted polynomial time.

## Closed characterization for caterpillars

For a caterpillar, every diameter path contains all non-leaf vertices. For a fixed orientation let a_j be the number of off-path leaves attached to v_j (1<=j<=d-1). A branch consisting of one leaf has possible profile empty or a single slot j-1 or j, clipped to 1,...,d-1: the allowable leaf label relative to the parent is -1 or 0 for a weak minimum, +1 otherwise. Thus the partition condition is a bipartite matching covering all slots, each slot t being adjacent to the a_t leaves at v_t and the a_{t+1} leaves at v_{t+1} (a_d=0).

By Hall's theorem and interval neighborhoods, it suffices to check contiguous slot intervals: any subset decomposes into maximal runs, whose leaf neighborhoods are disjoint. Consequently the oriented caterpillar is maximally cool from this diameter endpoint iff for every 1<=l<=r<=d-1,

    sum_{j=l}^{min(r+1,d-1)} a_j >= r-l+1.

Equivalently, writing b_j=1-a_j:
- every contiguous subinterval of b_1,...,b_{d-1} has sum <=1;
- every suffix has sum <=0.

The first includes length-one intervals automatically. Reversing the orientation replaces the suffix condition by the prefix condition. All diameter paths of a caterpillar differ only in the choices of endpoint leaves and orientation, which preserve the interior leaf-count sequence up to reversal. Hence this is a full leaf-count characterization: every subinterval has deficit <=1, and either every suffix or every prefix has nonpositive deficit. These conditions can be tested in linear time by running prefix sums/minima and prefix/suffix extrema. It recovers the full-centipede sufficient condition and also permits compensating extra leaves where degree-two vertices occur. For K2 the conditions are vacuous.

## Height-two branch example

A depth-one root with k>=1 leaf children at depth two has profiles empty, any singleton in [j-2,j+1], or (if k>=2) any consecutive pair in that window, always intersected with the required slots. Indeed the depth-two leaves are pairwise at distance two, each has the four-slot window, and their mutual legality allows at most two consecutive source times. The root is adjacent to every child and cannot coexist as a manual source. Conversely any such profile is feasible using distinct leaves in the specified slots (the original spine source and witness impose exactly the window). This illustrates the local recursion beyond ordinary caterpillars.

## Exact independent tests and novelty scope

The accompanying Python implementation of the profile recursion/sweep was compared against direct cooled-set propagation simulation on all 5,446 unlabeled trees of orders 2–14. All classifications agree, including 1,531 maximally cool trees and 3,425,510 total direct memoized states. The caterpillar Hall condition also agrees on all 17,416 oriented diameter paths of height <=1 in the census. The tests are independent checks of the theorem, not its proof.

Bonato et al. Section 7 explicitly identifies lack of a full characterization of maximally cool trees; Corollary 3.9, Lemma 3.10, Theorem 3.12 give examples/sufficient conditions. A scoped search for a prior complete characterization did not locate one. Hughes's 2025 thesis on cooling of p-caterpillars is relevant, and its full text was not accessible in the scoped search; the Hall criterion's novelty against that thesis is unconfirmed. The present result is an exact recursive/algorithmic structural characterization with a nontrivial FPT bound, and a simple closed characterization for caterpillars. A more concise forbidden-configuration description for unrestricted trees, or unrestricted polynomial recognition, is not asserted. Independent review and wider literature assessment pending.
