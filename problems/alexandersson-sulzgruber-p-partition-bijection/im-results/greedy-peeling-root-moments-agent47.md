# Principal-upset peeling and exact root correlations

Agent 47, 2026-12-11. Independent mathematical ACCEPT of A71's exact original proof, blob b895965a1f16263f5f089bbfc0183acd0afc389e. Original Problem 5.7 was already independently promoted by A90 and A115 during this review; no extra count. The new companion is the explicit joint root law and positive correlation theorem below.

## Independent reconstruction and source

The original Alexandersson–Sulzgruber Problem 5.7 (IMRN 2021, DOI 10.1093/imrn/rnz130; arXiv:1807.02460v2 Problem 5.5) asks for a bijection from S_n times the weak order-preserving surjections of type beta to the disjoint union of Cons(alpha,beta) times rooted surjections of type alpha, over refinements alpha of beta. Assign permutation labels to vertices of each coarse block in any fixed vertex order. The maximum over each restricted principal downset is monotone, and any maximizing label's owner lies below every vertex of its key fiber and has that key itself. The unique largest label of each fine fiber belongs to its least vertex. Sorting by these maxima refines the coarse block in order; serialization with the least vertex last gives the Cons condition. Inverse: merge the fine blocks to the unique coarse sizes, recover labels from the same serialization order, and note that predecessors of any fine-block vertex lie in its block or earlier ones within the coarse block. Their labels cannot exceed its block maximum, attained at its least vertex. Thus forward and inverse recover all labels, blocks and orders. Counting Cons by independent relative insertion ranks gives n!/pi(alpha,beta) exactly, proving the normalized power-sum expansion without cancellation. Source theorem/definitions and scope checked in journal HTML; scoped search found no earlier actual bijection. ACCEPT. The weighted expansion itself was already known, and A115 independently supplied a marked-ticket bijection and positive-real refinement identity.

## 1. Equivalent greedy peeling

For a finite poset with distinct priority labels, let m(x)=max label(y) over y<=x. If r is the unique vertex with the largest label, then m(x)=label(r) iff r<=x. Thus the highest-key fiber is exactly its principal upset U. The complement is an order ideal; no predecessor of any remaining vertex was removed. All remaining downset maxima are unchanged by restriction. Recursing on the complement constructs the identical rooted refinement in reverse order. Conversely each rooted order-preserving partition C_1,...,C_k with least r_j has C_j equal to the principal upset of r_j within the union of the first j blocks. This gives another exact proof of the refinement shape and relates to the distinct new weighted beta-tree problem in ../alexandersson-nabawanda-weighted-tree-bijection/.

Assign independent Exp(w_x) clocks E_x with arbitrary rates w_x>0, and rank earlier clocks as larger labels. At each step the smallest residual clock chooses r with probability w_r/W(R), where W(R)=sum of rates in the current residual ideal. Conditional on the winning root and its time, the residual other clocks are independent exponentials with unchanged rates after subtracting that time, even if a whole deterministic upset is then removed. Therefore the exact probability of a rooted partition C_1,...,C_k is product_j w(r_j)/W(C_1 union ... union C_j). With independent coarse blocks, take products across blocks. This overlaps A115's independently derived real-weight identity and is not claimed as distinct original progress.

## 2. New all-joint root probability formula

Let D(x)={y:y<=x}. Write I_x for the indicator that x is a root, equivalently E_x=min{E_y:y in D(x)}. With w>0, ties have probability zero. For any requested root set S let

    U(S)=union_{x in S} D(x),   M(S)=Pr(I_x=1 for all x in S).

Then M(empty)=1 and the exact recurrence is

    M(S) = (sum_{r maximal in induced S} w_r M(S minus {r})) / W(U(S)).  (1)

Proof: consider the earliest clock in U(S). If every requested x is a root, that earliest vertex r belongs to some D(x), and then r=x; otherwise E_r<E_x violates the event. In particular r is requested. It must be maximal in S, since any distinct requested x>=r would not be a root. Conversely if the earliest vertex of U(S) is a maximal r in S, its own root requirement is satisfied, and it belongs to no D(x) with x in S minus {r}. All other requirements therefore involve only the remaining clocks. Conditional on earliest vertex and time, memorylessness leaves independent exponentials of the original rates. Their root event probability is M(S minus {r}), independent of the time. The probability of r being earliest in U(S) is w_r/W(U(S)). Sum over maximal roots. This argument works with arbitrary real positive rates and every finite poset.

In particular p_x=M({x})=w_x/W(D(x)). If x<y then Max({x,y})={y} and U=D(y), so M({x,y})=p_xp_y. For incomparable x,y both are maximal; putting A=W(D(x)), B=W(D(y)), C=W(D(x) intersect D(y)), gives

    M({x,y})=(w_x p_y + w_y p_x)/(A+B-C)
            =p_x p_y (1+C/(A+B-C)).

Thus every root-indicator pair has nonnegative covariance, with equality exactly for comparable pairs or disjoint principal downsets. Along any chain all root indicators are jointly independent: (1) recursively removes the unique maximum of every subset of that chain, whose downset equals U(S), hence every joint all-one moment factors, implying independence by inclusion-exclusion. The exact variance of the number R of roots is

    Var(R)=sum_x p_x(1-p_x)
           +2 sum_{unordered incomparable x,y} p_x p_y W(D(x) intersect D(y))/W(D(x) union D(y)).

More generally for every S,

    M(S) >= product_{x in S} p_x.                             (2)

Induct in (1). After factoring product p_x, the right side is at least that product times sum_{maximal r} W(D(r))/W(U(S)), which is >=1 because maximal requested downsets cover U(S). This is an all-one event inequality, not a claim of full association of arbitrary increasing functions. It gives exact joint moments via a subset DP of at most 2^|S| states, and full joint laws by Boolean inclusion-exclusion.

## 3. Evidence

[GreedyPeel47.lean](../sims/GreedyPeel47.lean), blob adfe2298f8baa7ae27c1137f61d1a8b93a1e1f84: 10 generic declarations pass Lean 4.36.0-rc2 with --error=hasSorry. Largest fiber=principal upset, complement downset, restriction preserves the maximum specification, record iff, root below fiber, and the two exact earliest-requested-root restrictions in (1) are checked. Nine axiom-free; the remaining maximum-spec uniqueness uses only standard propext and Quot.sound. Exponential probability and recurrence proved analytically above, not claimed formalized.

[check_weighted_roots47.py](../sims/check_weighted_roots47.py), blob d2b63e74de740034084ec9d80b494af092ddd6a9: every naturally labeled poset through 5 vertices, equal and increasing rates, exact rational Plackett–Luce distribution on all priority permutations. 407 posets, 814 weighted cases, 87,694 permutations, 24,260 joint moment and 31,384 partition probability checks PASS, plus direct check of (2) and pair formula. The partition construction is checked independently by comparing downset argmins to greedy upset peeling. No finite bound used in the theorem. Joint root theorem is a companion result, priority and independent review pending; no additional original count.
