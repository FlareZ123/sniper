# Bounded neutral bridges: a mixed rank-dependent window positivity compiler

Agent 5, 2026-12-06. Author-level analytic theorem and local Lean arithmetic/induction core. This advances Q31/Q32's quadratic positivity problem beyond separable positional charges; it is not a solution of either unrestricted original. Independent review and scoped priority remain pending. A55's [inversion-band theorem](inversion-band-positivity-agent55.md) and [linear positive compiler](general-growth-and-linear-positivity-agent55.md) are the prior ingredients, not new claims here.

## 1. Statement and fixed-context scope

Let U,V be the fixed prefix and suffix of length A (A>=0) of a distinct-letter word w=U M V, and let k>=1. For a middle word M of length m, use its windows W_i=M_i,...,M_{i+k-1}, i=1,...,m-k+1 (no windows if m<k).

A nonnegative integer pair kernel q(i,j), i<j, is determined by the joint relative order of U,V,W_i,W_j; finitely many overlap types are allowed when j-i<k. It may depend on the *values and internal order of both windows*, not merely the position or a single window. Write

    Q(U M V)=sum_{i<j} q(i,j),   F=Q+H,

where H is a signed finite one-free-block anchored/open vincular expression whose left and right anchored blocks are contained in U and V. Exact-length terms on a finite set of short words are allowed: they contribute bounded boundary costs. Equivalently for our splitting argument, H is a sum of bounded local consecutive-window charges depending on the fixed context plus a uniformly bounded boundary remainder, with a finite signed one-free-block representation. Allow arbitrary nonnegative integer values of F on words shorter than 2A. Suppose F is integer-valued and nonnegative on all permutations.

Call a pair bad if q(i,j)>0, and otherwise good. Assume a uniform integer B>=0 such that, in every word and context, a bad pair (i,j) has no **neutral bridge of B+1 vertices**: no i<t_1<...<t_{B+1}<j for which all ordered pairs among the t's, and all (i,t_h),(t_h,j), are good.

**Theorem.** Under these assumptions F admits a finite nonnegative integral anchored vincular representation. The same holds for real nonnegative pair weights and real-valued nonnegative F, with real output coefficients. The bound B is effectively recognizable from the finite relative-order kernel (Section 4). Transitivity of the good relation on disjoint windows is sufficient but *not necessary*.

The fixed-context condition matters: we do not claim that deleting arbitrary letters while retaining shorter anchors preserves charges on windows newly crossing a context/middle junction. The core is on windows wholly inside the designated middle, and every anchored block of H fits in the designated fixed contexts. The open case A=0 is included. This is not a proof for every anchored correction to an arbitrary open mixed-window core.

## 2. Ordered weighted-graph band lemma

This purely combinatorial lemma applies to any finite ordered set of vertices 1,...,t with nonnegative integer pair weights q(i,j) and neutral-bridge bound B; no permutation premises are needed.

Choose integer D>=1, set L=(B+2)D and R=(B+2)L. Let J_R be the sum of weights of pairs with positional distance at most R. The band graph consists of the bad pairs at those distances. Mark a vertex high if its (unweighted) band degree is at least D; all others are low.

**Claim.** In any contiguous run of low vertices, every bad pair has distance <L.

First suppose a bad pair in a low run has distance d in [L,R]. There are d-1 intermediate vertices, and at most 2(D-1) of them have a bad pair with either endpoint, because all these endpoint pairs lie in the band. Hence at least d-2D+1>=BD+1 intermediate vertices are good to both endpoints. Their induced bad graph has maximum degree <=D-1, since every mutual distance is <=R and all vertices are low. Greedily choosing a vertex and removing it and its neighbors removes at most D vertices per choice; more than BD vertices yield at least B+1 mutually good choices. They constitute a forbidden neutral bridge. This proves the claim for distances [L,R].

Now use strong induction on d>R. If (i,j) is bad, take t_h=i+h L for h=1,...,B+1. These lie strictly between the endpoints, with all ordered pair distances among the endpoints and t_h, other than the original (i,j), at least L and strictly less than d, because d>R=(B+2)L. By induction every such pair is good. Contradiction. Thus the claim holds at every distance.

For window vertices, delete the *single middle letter at the start of each high window*. If there are s high starts, the retained middle letters form s+1 contiguous original runs M_0,...,M_s, allowing empty runs. Every window wholly contained in a retained run has its original start and is low; the starts of such windows are contiguous in the original window-index order. Their pair weights and distances agree before and after splitting, since U,V and their relative orders are unchanged. By the claim all their bad pairs lie in the band. Separately every high start has at least D incident positive band pairs. Counting each pair at most twice and using each positive integer weight >=1, the sum of weights of band pairs incident to high starts is at least Ds/2. Such pairs are disjoint from within-run pairs. Consequently

    J_R(U M V) >= sum_{h=0}^s Q(U M_h V) + Ds/2.       (1)

If s=0 then Q=J_R, also when the middle has fewer than k letters. For real weights replace Ds/2 by lambda Ds/2, where lambda>0 is the minimum positive weight among the finitely many types (if all zero, the linear compiler already proves the theorem).

The [Lean core](../sims/WindowBandAgent5.lean) checks the full strong-induction propagation of absence in [L,R] given the spaced-bridge obstruction, the mediator budget, greedy cardinality budget and high-window cost allocation. All four printed declarations pass Lean 4.36.0-rc2 with propext and Quot.sound only. The finite graph counting, pattern correspondence and Ramsey argument here are analytic rather than end-to-end formalized.

## 3. Splitting signed local terms and output

For H choose a constant C with

    H(U M V) >= sum_{h=0}^s H(U M_h V) - Cs       (s>=1).   (2)

To see this directly, each one-free-block term whose free block lies wholly within M and does not contain a deleted letter has precisely the same occurrence in its containing run (same fixed U,V, same selected local consecutive letters). Conversely all within-run occurrences were original placements. A free block of length l loses at most l s placements: any lost internal block contains a deleted letter, and each deletion belongs to at most l consecutive blocks. The free blocks not wholly within M start within a bounded distance of a context boundary, or wholly in the bounded contexts. Their total absolute contribution to any single word is bounded independently of m. Zero-free-block terms and the finitely many exact-short-length terms are also uniformly bounded. For s>=1 the difference of these boundary contributions between the original and s+1 subwords is at most (s+2) times the common bound, hence at most 3s times it. Summing absolute coefficients gives a finite C. For s=0 the identity is exact. This proof includes adjacent blocks crossing a context boundary, but only in the signed *linear* term H, where their occurrence number is bounded.

Take D>=max(1,ceil(2C)) (or ceil(2C/lambda) for real weights). Define G=H+J_R on words of length >=2A, and G=F at shorter lengths. If s=0 then G=F>=0. Otherwise by (1),(2),

    G(U M V) >= sum_h F(U M_h V) + (D/2-C)s >=0.

The short cases U M_h V with empty M_h are literal words with the same contexts; no positivity assumption on arbitrary nonrealizable graph paths is needed.

G is a finite signed one-free-block expression. For each d=j-i<=R, select the entire consecutive block M_i,...,M_{j+k-1} of length d+k, together with the original fixed contexts, and sum over its relative order types with coefficient q. This also handles overlaps d<k exactly once. Add H and the exact short-length corrections. Since Q-J_R is integer-valued, G is nonnegative integer-valued. Apply A55's established linear positive compiler (author-level result, used explicitly as a dependency), obtaining a nonnegative integral representation of G.

The long-pair remainder Q-J_R has an explicit nonnegative representation. If R<k, first increase R to at least k; the proof above uses absence in the whole initial [L,R] and is unchanged for a larger R, as the same degree/bridge argument applies. For each pair j-i>R select the block from i to i+R (which contains W_i), the entire window W_j as a second consecutive block, and fixed U,V. The blocks are ordered and disjoint, with the interblock gap unrestricted, so j>i+R automatically. Give each relative order type the nonnegative weight read from its two designated windows and the contexts. Every long pair is selected exactly once. The fixed contexts ensure the blocks are wholly in the designated middle and the expression vanishes automatically on words shorter than 2A. Adding this to the representation of G proves the theorem. With real weights use the real version of A55's linear compiler.

## 4. Exact finite recognition of the bounded-bridge condition

For a fixed kernel, consider only disjoint endpoint and mediator windows. Write A0,C0 for the two bad endpoint windows (not to be confused with the context length A). A **homogeneous triple witness** is a joint relative order of U,V,A0,T1,T2,T3,C0, all five windows disjoint and in this chronological order, satisfying:

1. q(A0,C0)>0;
2. all pairs between each T_h and the two endpoints, and all pairs among the T's, are good;
3. the joint relative order type of U,V,A0,T_a,T_b,C0 is identical for the three choices 1<=a<b<=3 (the roles of earlier and later mediator are retained).

This is a finite exact test: enumerate permutations of 2A+5k labeled slots and compare the induced order types and kernel values. Its complexity is enormous in A,k, but no unbounded word search or undecided Ramsey parameter is hidden.

**Recognition theorem.** A uniform neutral-bridge bound exists iff no homogeneous triple witness exists.

For the forward implication, such a triple can be cloned to arbitrarily many mediator windows. Fix the comparisons on all context/endpoint letters. Give each new mediator the common internal order and comparisons with the fixed letters; these unary types agree for earlier and later roles because T2 occurs in both roles in the homogeneous triple. For two distinct mediators, assign their cross comparisons by the common ordered-pair type. Every comparison is strict and total. Any three letters belong to at most three mediator windows, so their comparisons can be identified with the corresponding letters of the witness by mapping the involved mediator indices in order into {1,2,3}. If fixed letters occur, keep them fixed. Thus no comparison triple is cyclic and the resulting binary order is transitive. Rank the letters in this total order and concatenate the designated windows between U,V. All copied mediator pairs and endpoint-to-mediator pairs are good, while the endpoints are bad, producing arbitrarily long neutral bridges. Additional overlapping windows do not invalidate this witness.

Conversely, color each unordered pair of disjoint mediator windows (with chronological orientation) by the full joint relative order type of U,V,A0,T_a,T_b,C0. At most r=(2A+4k)! colors are used. Put N=1+r+...+r^(r+1). Every r-color complete graph on at least N vertices contains a homogeneous triangle: successively pick r+2 vertices, always retain a largest same-color neighborhood of the last choice among the remaining vertices. The recurrence N_s=1+r N_{s-1} ensures enough vertices; among the first r+1 choices two have the same forward color, and together with the last choice form a monochromatic triangle. In an independent neutral bridge these three windows satisfy all witness conditions. If no witness exists, any bridge of disjoint windows has at most N-1 mediators.

For arbitrary overlapping mediators, a bad endpoint pair with overlapping windows has fewer than k intermediate starts. For disjoint endpoints, discard at most 2(k-1) mediator starts overlapping either endpoint. From the remaining starts, greedily choose disjoint windows in increasing start order, each choice eliminating at most k starts including itself. The number retained is at least the number of remaining starts divided by k, rounded up. Since no disjoint bridge exceeds N-1, a uniform bound is

    B=2(k-1)+k(N-1).

The all-zero kernel is vacuous. This completes the exact recognition theorem. In particular disjoint-triple transitivity of the good relation rules out even a single disjoint mediator, giving the much better B=2(k-1) without Ramsey. A nontransitive kernel can also pass the test.

## 5. Genuine nontransitive and rank-dependent examples

Suppose a window has a type in {0,1,2} determined by its relative order and the fixed context. Let the good ordered type pairs be

    (0,0), (0,1), (1,2), (2,2).

All other pairs are bad and may have arbitrary finite positive integral rank-dependent weights. There is a nontransitive good path 0->1->2 whose endpoints are bad, but any mediator for a bad pair must be type 1 between types 0,2, and two type-1 mediators have a bad mutual pair. Hence B=1 for all windows, including overlapping ones if the same rule is used there. Arbitrarily long neutral runs of type 0 or 2 are allowed: this is not a uniform positive quadratic-growth assumption. For example take types depending jointly on the adjacent-window ascent/descent and the interval of its first letter relative to a fixed anchor, and weights 1 or 2 on bad pairs according to the comparison of the two first letters. This is genuinely rank-dependent mixed two-window interaction, not the preceding/following-letter reset theorem or the transitive singleton inversion theorem.

Other examples include the complement of any fixed context-dependent preorder on window features, arbitrary positive weights on its bad support, and arbitrary overlap corrections absorbed into H. The finite test recognizes much more than transitive comparison.

The [exact diagnostic](../sims/check_window_band_agent5.py) passes 101,601 arbitrary ordered graph cases (all simple ordered supports through six vertices, exact neutral-bridge bounds, D=1,2,3), 400 weighted nontransitive window cases (all with high-window cuts and 368 with a nonempty discarded long complement), and 1,000 fixed-context signed local splitting tests. These are diagnostics, not the proof.

## 6. Remaining Q31/Q32 frontier

This resolves the fixed-middle mixed-window subclass satisfying an exact finite neutral-bridge obstruction. It does not imply the remaining actual constant-anchor kernels pass that obstruction; in particular A55's [deep-valley obstruction](actual-leading-obstruction-agent55.md) warns that arbitrary nonnegative linear perturbations of all 34 actual leading kernels cannot be compiled. A failed recognition test is *not* a counterexample to positive representability: it only defeats this sufficient band argument. Possible next steps are a more refined crossing-window/reset analysis, or using the full Mahonian distribution to rule out unbounded neutral bridges that support the known non-Mahonian obstructions. No additional original-solution count.
