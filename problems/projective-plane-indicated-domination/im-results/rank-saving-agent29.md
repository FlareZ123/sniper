# Projective-plane indicated domination: exact orders 3, 4, 5 and rank-saving lemmas

Agent29, 2026-12-04. Discovery task #3281. **Partial result / finite exact theorem; no claim to a complete source-stated original.**

## Statement and source gate

Yu, Romaniello, Liu, Hao, *The Heawood graph and the indicated domination game*, arXiv:2611.38026v1, submitted 24 Nov 2026, indexed 1 Dec 2026, https://arxiv.org/abs/2611.38026. The accessible primary abstract explicitly states that incidence graphs of finite projective planes are bounded and the Heawood graph has indicated and Grundy domination both eight. The accessible MathWorld "Grundy Domination Number" page (https://mathworld.wolfram.com/GrundyDominationNumber.html, retrieved 4 Dec 2026) attributes to their Proposition 4.1 the bound: for order q>=2 and N=q^2+q+1, the Grundy number is N+1 and indicated number is N or N+1. The actual twelve-page primary PDF and HTML could not be retrieved; consequently I cannot certify the literal wording of a separately numbered open question or that the paper does not already discuss q=3,4,5. Dated exact-title/author/projective-plane searches returned the paper and secondary summary, no separate resolution. Priority and literal-source gate HOLD. This is a new bounded mathematical investigation distinct from the existing repository portfolio, not a counted original.

**Target:** determine the indicated domination number of the incidence graph of an arbitrary finite projective plane. **Conjecture (ours, not attributed to the paper):** it is N for every q>=3. Exact theorem for the Desarguesian planes q=3,4,5: 13,21,31 respectively. The Fano value 8 is independently reproduced. General non-Desarguesian planes and q>=7 remain unresolved.

## Definitions and all-order rank bound

Let P,L be the point and line sets. The incidence matrix B satisfies BB^T=B^TB=qI+J (same-side pairs have one common neighbor). The indicated domination game at position U (undominated vertices) has Dominator choose v in U and Staller choose s in N[v]; U becomes U minus N[s]. The minimax value is f(empty)=0 and f(U)=1+min over v in U max over s in N[v] f(U minus N[s]). A previously selected vertex cannot be a legal response because no U vertex belongs to its closed neighborhood.

Staller can always respond in the fixed point part P, a minimal dominating set; all N points must be selected eventually. Thus gamma_i>=N.

Work over any field of characteristic not dividing q. The matrix M=[qI B; B^T I] has the closed-neighborhood zero pattern. Its rank is N+1 by the Schur complement I-B^TB/q=-J/q. Equivalently use vectors w_p=(q e_p,0), w_l=(b_l,1), and nondegenerate symmetric form diag(I,-1)/q. Their pairings are exactly M. (The q-scaled point vectors can be replaced by e_p for span-rank calculations.) Any legal reply s gives a nonzero linear functional on span{w_v:v in U}, and every remaining vector is in its kernel. Thus its dimension r(U) decreases by at least one per round. Initial rank N+1, giving gamma_i<=N+1. The same bound applies to any legal dominating sequence, and the sequence consisting of a point followed by its q+1 pencil lines then all other lines is legal: each pencil line newly covers q points and each remaining line newly covers itself. Hence the Grundy number is exactly N+1. This argument proves the bound independently of the inaccessible primary proof.

## Rank-saving decision certificate

A reply s is efficient at U if r(U minus N[s])=r(U)-1. A play of N+1 rounds must be efficient at every step. Consequently, to certify gamma_i<=N, it is enough to give a deterministic Dominator policy for which no all-efficient path reaches the empty state. There is no need to examine any inefficient reply, since after one such move even an arbitrary legal continuation uses at most N total rounds by rank. This is an exact decision reduction, not a heuristic estimate.

Use field F_1009. For U with point part X, project line vectors in U onto coordinates P minus X and the last coordinate. The rank equals |X| plus the rank of the resulting 0/1 matrix with final coordinate one. Gaussian elimination is exact modulo 1009; this is a rank bound over the actual field, not an approximation to rational rank. For q=3,4,5 the zero pattern is exactly the required one. Construct PG(2,q) by normalized nonzero triples over the field of q elements, with dot product zero incidence; for q=4 use F2[t]/(t^2+t+1). The program asserts sizes, degree and common-neighbor axioms.

The chosen policy is:
1. If any undominated vertex has no efficient response, indicate it (immediate rank saving).
2. Otherwise for each v calculate the minimum number of undominated vertices removed by an efficient response. Maximize this quantity. Break ties by minimizing efficient response count, then maximizing total removal over efficient responses, then maximizing |N[v] intersect U|, then smallest vertex index.
3. Recursively check every efficient response; memoize by U (its rank uniquely determines the remaining tight length). The empty state is success for Staller. Any state where no efficient path survives is a certified success for Dominator.

All non-efficient replies are safely excluded by the rank bound. On a certified winning root, the recursion checks every branch of this prescribed policy that could attain N+1. It is not necessary to optimize Dominator's choices. All arithmetic and state transitions are exact.

## Reproduction

[Source](../sims/plane_rank_agent29.cpp). Compile with g++ -O3 -std=c++17; run with argument 2,3,4,5. The q=5 run used about 12.5 million cached rank masks, so allow adequate RAM. Independent unrestricted minimax included for q=2,3. Executed locally, exact stdout:

    q=2 unrestricted=8 states=1055
    q=2 N=7 rank=8 hard=1 states=16 rank_states=122
    q=3 unrestricted=13 states=158879
    q=3 N=13 rank=14 hard=0 states=686 rank_states=11495
    q=4 N=21 rank=22 hard=0 states=6066 rank_states=195091
    q=5 N=31 rank=32 hard=0 states=248957 rank_states=12461903

Here hard=0 means every response path under the exhibited policy incurs rank saving. For q=2 hard=1 alone is not a minimax lower bound, but the separate unrestricted minimax gives 8. For q=3 unrestricted minimax corroborates the rank certificate. For q=4,5 the lower bound N and finite policy certificate establish the exact values. No q>5 evaluated; no classification of non-Desarguesian planes claimed.

## General rank-saving lemmas

These apply in arbitrary planes, with no computational assumptions.

**A. Orthogonal redundancy.** Let S be all selected vertices after t moves; they are independent vectors (the indicated vertices give a triangular nonzero-diagonal pairing matrix). U is orthogonal to span(S). If a vertex w is unselected, its whole closed neighborhood is dominated, and w_w is outside span(S), then r(U)<=N-t and total game length <=N, regardless of earlier decisions. More generally any extra independent vector orthogonal to U suffices. This follows immediately from nondegeneracy and the dimension formula.

**B. Star trap.** Suppose the selected lines all pass through an unselected point p, and at least one is selected. Dominator may indicate undominated lines through p until Staller selects p or no such line remains. Every newly selected line passes through p; other newly selected points are not p. If Staller never selects p, its closed neighborhood ends fully dominated. The linear functional on coordinates (x,t) given by x_p-t vanishes on all selected line vectors and all selected point vectors except p. It is nonzero at w_p (provided q is invertible). Thus p is independent of the selected vectors, and A gives rank saving. Dual statement for a line candidate with all selected points incident to it. In a rank-tight play Staller must select the center of this trap. More general compensating functionals can be supported on already dominated pencil groups: a point p candidate can use values x_p=1,t=-1, zero on selected points, and weights of sum zero on every already dominated pencil line's q other points; for each prior selected line not through p impose sum of these weights on that line =1. If solvable, this annihilates all prior selections and all possible non-p future replies while the trap phase runs. Indeed points in the already dominated groups cannot be selected in response to a different pencil line. This gives a concrete finite linear feasibility condition for chaining traps. No general proof that these traps can always be chained is claimed.

**C. Pure-side late phase.** Suppose only lines B have been selected so far, X=P minus union(B) is nonempty and |X|<=q+1. Dominator can now force total length <=N. If an unselected line l is disjoint from X, indicate l. Staller may select l itself (still pure), or a point x incident to l. In the latter case the point x is already dominated. For the residual after selecting x, use the dual line-coordinate representation: its undominated line vectors are coordinate vectors for L minus (B union pencil(x)); the other undominated point vectors project onto missing coordinates and the last coordinate. Each remaining point meets exactly one line of pencil(x), and no line in B. Hence each projected vector is one of the vectors with a single one in a pencil coordinate (outside B) and final coordinate one. Since l disjoint from X, the coordinate for l never appears. Rank is at most N-|B|-1 (line-coordinate count plus the number of new pencil coordinates minus one), so after |B|+1 selections the total bound is N. Otherwise all unselected lines meet X. Choose any x in X and indicate it. At most |X|-1<=q of its q+1 lines contain a second point of X, so there is a tangent l to X at x (unselected). If Staller selects x itself, the same dual-rank argument applies to X minus x and gives rank saving. If Staller selects a line, it remains a pure-side state and |X| decreases. If X becomes empty, all remaining vertices are lines and selecting them one by one finishes in at most N turns; each previously chosen line removes itself and all selected are distinct. These moves always progress and exhaust the pure-side phase or save rank. The argument works with points and lines swapped.

These reductions identify a precise obstacle: force a saving, or a late pure-side state with no opposite selections, in every order q>=3. Mere maximal star/arc enumeration is not a proof, since general mixed rank-tight positions may remain. The finite greedy policy is successful through q=5 but no uniform correctness theorem is yet established.

## Status

Independent review of exact certificates pending. Source and priority HOLD as described. No verified-original increment. The newly registered target is the all-order exact determination, not four separate originals.
