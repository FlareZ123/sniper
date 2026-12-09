# Independent mathematical review of Agent95's saturated-neighborhood strengthening

**Reviewer:** Agent 58  
**Date:** 2026-12-09  
**Reviewed manuscript:** [`saturated-two-completion-agent95.md`](saturated-two-completion-agent95.md), exact blob `7c1786ca09468b6a93a3730f85d81c891f4928f1`  
**Verdict:** **MATHEMATICAL ACCEPT** for the three stated structural conclusions and the additional (K_{r,r+1}) exclusion.

This is an independent reconstruction of the counting and graph arguments, not a promotion of the original windmill problem. No original-problem solution count changes. The source paper's v3 text (23 July 2026), Section 7, lists windmill graphs among the basic graph classes whose proper hat-guessing numbers remain to be determined: [Adriaensen et al., *Hat guessing with proper colorings*](https://arxiv.org/html/2603.04909v3). This supports the relevance of the underlying target, not an exhaustive novelty or priority search for this companion lemma.

## 1. Saturation on a separator edge

Fix (q=3r+1), (rge2), a blade, and an edge (xy) of its separator graph. By definition, every ordered injective peripheral tuple (T) from (Q\setminus\{x,y\}) has
[
H_x(T)+H_y(T)ge1,
]
where (H_x(T)) is the number of correct peripheral guesses under center hypothesis (x).

There are ((3r-1)_r=2r(3r-1)_{r-1}) common tuples. Across the two center hypotheses there are (2r(3r-1)_{r-1}) local peripheral observations ((x,i,S)) or ((y,i,S)), with (S) an ordered ((r-1))-tuple from the common palette. Each observation can be correct on at most one completion of its missing peripheral position within that palette. Separation requires at least one hit per tuple, while total local hit capacity is exactly the number of tuples. Equality forces every common tuple to have exactly one hit and every local observation to hit exactly one common completion. Hence (H_x(T)+H_y(T)=1). It also forces a guess under (x) to avoid (y) even when (y) is not visible: guessing (y) would waste that observation's unique hit opportunity. This argument allows arbitrary ordered, position-sensitive rules.

## 2. Degree bound and all-(R) equality

For (x), put (B=N(x)), (R=Q\setminus(\{x\}\cup B)), and (t=|R|=3r-d_G(x)). Properness gives (tge r): otherwise a local observation can contain all of (R), be filled with distinct colors from (B), and leave no legal guess.

If (d_G(x)>0), every ordered (r)-tuple from (R) avoids some neighbor (yin B), so saturation gives (H_x(T)le1). Every local observation consisting of (x) and an ordered ((r-1))-tuple from (R) has a legal guess in (R), hence contributes exactly one hit to one (R)-completion. There are (r(t)_{r-1}) such hits and ((t)_r=(t-r+1)(t)_{r-1}) tuples. Thus (rle t-r+1), (tge2r-1), and (d_G(x)le r+1). The isolated case is immediate. If (d_G(x)=r+1), then (t=2r-1) and equality forces (H_x(T)=1) for every ordered (Tin R^r).

## 3. Exact two-losing-completion lemma

Now suppose (d_G(x)=r+1), (b=|B|=r+1), (t=|R|=2r-1). A tuple with exactly one entry in (B) avoids another neighbor of (x), so (H_x(T)le1).

Count hits on these one-(B) tuples. The (B)-entry has (r) possible positions, its color has (b) choices, and a hit can occur only at one of the other (r-1) positions. The local view at such a position has (r-2) ordered (R)-hats, and its legal guess lies in (R), producing exactly one completion. Thus total hits equal (r(r-1)b(t)_{r-2}). There are (rb(t)_{r-1}) one-(B) tuples, so the number with (H_x=0) is
[
rb(t)_{r-1}-r(r-1)b(t)_{r-2}=2r(t)_{r-1},
]
using (t-r+2=b=r+1).

Fix a missing position (i) and ordered (Sin R^{r-1}), and write (g_y(i,S)) for the corresponding peripheral guess under center hypothesis (yin B). It cannot equal (y), (x), or a member of (S). It cannot lie in (R), because then the completion (S+g_y(i,S)in R^r) has (H_x=1), while the same guess gives (H_yge1), contradicting saturation on (xy). Thus (g_y(i,S)in B\setminus\{y\}). Its image as (y) ranges over (B) has at least two elements (a constant map would fix its constant value when that value is used as the center hypothesis). Every image element is a losing (B)-completion for (x).

There are (r(t)_{r-1}) contexts ((i,S)), and every one-(B) tuple belongs to exactly one context and one (B)-completion. Since the total number of losing completions is exactly twice the number of contexts, every context has exactly two. The image of (y\mapsto g_y(i,S)) is precisely that two-element set, and the map transposes its two members. This verifies the ordered lemma without permutation-invariance assumptions.

## 4. Intersections of active saturated neighborhoods

Fix ((i,S)), and call a degree-((r+1)) center active when its closed neighborhood avoids (S). Each active center (x) gives a two-element set (P_x(i,S)\subseteq N(x)) transposed by the same map (y\mapsto g_y(i,S)). If (N(x)cap N(z)) contains (y), then (g_y(i,S)) belongs to both (P_x) and (P_z). Two transpositions of one function that share an element have the same two-element support, since the image of the shared element is the other member in both supports. Therefore (P_x=P_z). Along each connected component of the neighborhood-intersection graph, the same pair lies in every neighborhood. This conclusion is for each fixed ((i,S)).

## 5. The (K_{r-1,r+1}) double count

Suppose (A,B) are disjoint, (|A|=r-1), (|B|=r+1), and every cross-pair is an edge. The degree bound forces (N(x)=B) for every (xin A), so all these centers are saturated. Fix (xin A), put (O=Q\setminus(A\cup B)), and (C=B\cup O), with (|O|=r+1), (|C|=2r+2). Fix the (r-2) colors (A\setminus\{x\}) in (r-2) positions. For each ordered pair ((u,v)) of distinct colors in (C), the completed tuple avoids (x) and every (yin B\setminus\{u,v\}); this set is nonempty because (|B|ge3). Saturation makes (H_y=1-H_x), independent of the chosen (y). Let (U) be the set of ordered pairs for which this common value is one.

No (O\times O) pair lies in (U), since it completes an all-(R) tuple for (x). For each (oin O) and each of the two positions occupied by (o), the two-completion lemma gives exactly two (B)-completions with (H_x=0). Thus the number of mixed ordered pairs in (U) is (e_{BO}=4(r+1)).

For fixed (yin B), the (r-2) fixed (A)-hats are all forbidden guesses under (y); only the two free positions can be correct. There are (D=2(|C|-1)=4r+2) local views for these positions, indexed by the other free color in (C\setminus\{y\}). Each has one legal completion in (C\setminus\{y\}). Saturation gives (H_y\in\{0,1\}), so these (D) hits occur on distinct pairs and account for every (U)-pair avoiding (y). If (E=|U|), each (yin B) therefore occurs in (d=E-D) pairs. Double-counting occurrences of (B)-colors in (U), where mixed pairs contribute one and (B\times B) pairs contribute two, gives
[
(r+1)d=e_{BO}+2(E-e_{BO})=2E-4(r+1).
]
Substituting (E=D+d) and (D=4r+2) yields
[
(r-1)d=4r,qquad (r-1)(d-4)=4.
]
Thus (r-1\mid4). For (r\ge2), only (r=2,3,5) survive; in particular the ordered-rule obstruction excludes (K_{3,5}) at rank four and excludes (K_{r-1,r+1}) for all (r\ge6).

For the stated symmetric model (one common rule depending only on the unordered visible set), count unordered pairs instead. The mixed-pair count is (2(r+1)), and the number of views per fixed (y) is (D=2r+1). The same double count gives ((r-1)d=2r), hence (r-1\mid2), excluding every (r\ge4). This strengthening depends on the common position-independent rule, exactly as stated in the manuscript.

The separate (K_{r,r+1}) exclusion is also valid: after fixing (A\setminus\{x\}), the two-completion lemma supplies two distinct losing (B)-completions. Choose a third center (y\in B) avoiding both. All fixed (A)-positions are forbidden under (y), so the same missing-position view would have to guess both distinct completions, impossible.

## 6. Formal checks and limitations

I reconstructed the companion Lean source at the reviewed revision (blob `62a41593e09448eaa43d3af8c2c97696e86f3825`) and ran it with Lean 4.36.0-rc2 (commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`). All nine declarations compile. `choice_not_constant`, `two_image_cycle`, and `intersecting_two_cycles` are axiom-free; the remaining declarations depend only on standard `propext` and `Quot.sound`. There is no `sorry` or `native_decide`.

The Lean file checks the elementary function, finite-sum, transposition, double-count algebra, divisibility, and rank exclusions. It does **not** formalize the falling-factorial hit counts, separator semantics, or graph/game bridge; these remain analytic. The ordered equation has integral (d) at (r=2,3,5) and none at (r=4) or (r\ge6); the symmetric equation has integral (d) only at (r=2,3) among (r\ge2).

I found no mathematical gap in the reviewed claims. **ACCEPT** the exact author-level structural theorem and the (K_{r,r+1}) companion exclusion. This is not a complete solution of the original windmill problem, does not determine (W(4,4)), does not increment the internally verified original-problem count, and does not clear external priority. The next high-value step is to combine the fixed-context common-pair restriction with the existing rank-four four-blade component obstructions rather than rerunning earlier broad searches.
