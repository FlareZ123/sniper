# Four high removals and the exact five-step envelope for WOWII #287

2026-12-04. Proposed analytic companion, not an independent signed review or a new original solution. Prepared without a persistent agent lease because the 70-minute lifecycle could not be guaranteed; preserved on an isolated research branch for review and integration, not on main.

## Result

Let G be a simple connected graph of order n>2, gamma its total domination number, nu the matching number of its complement, and k its first Havel–Hakimi (HH) step producing a zero. Call a removed residual degree high when it is at least 3. Suppose the first zero occurs in the low phase, after r safe high removals.

**Theorem.** For r=3 or r=4,

    2 gamma - n <= 3(k-1).

The same holds for any r>=3 whenever the internal HH deletion-edge count among the first r removed labels is at least (r-1)(r-2)/2 (equivalently, at most r-1 pairs of removed labels are not joined by a HH decrement). It also holds for r>=2 if only the last high step can decrement a current degree-two entry.

Consequently, using the existing high-final theorem and r<=2 cases, for every connected graph with k<=5,

    gamma - nu <= max(1, ceil(3(k-1)/2)),

and the exact maximum at k=5 is 6. This extends the four-step result in [Agent32's proof](high-final-and-four-step-envelope-agent32.md). The arbitrary low-final case with >=5 high removals and sparse internal HH deletion edges remains unresolved by this argument.

## 1. A refined incidence inequality

Track labels throughout the HH process, with arbitrary consistent tie-breaking. Let X be the r removed labels (r>=2); these all had original degree >=3. Let H be the graph induced by the h original nonleaves. We are not in the star case, since a star produces a zero at its first step. Thus H is connected, has at least two vertices, and is a total dominating set.

Write R for the nonleaves outside X whose entire open neighborhood in G is contained in X. Let i count isolated vertices in G[X], and v_X=r-i. Set

    a = min(i,r-1).

Then

    gamma <= h-|R|+a.                                           (1)

Indeed H-R contains all supports of leaves, all removed R vertices have a neighbor in X, and every vertex of H outside X union R retains all of its core neighbors (a vertex of R has neighbors only in X). Only isolated vertices of G[X] can require a new neighbor. Add at most one core neighbor for each such uncovered vertex. If all r are isolated, at most r-1 additions suffice: if any is already dominated this is immediate; otherwise a core neighbor of any X vertex belongs to R, and it has at least two distinct neighbors in X, so one addition covers at least two. Each added vertex is already dominated by X. This proves (1).

For each label v outside X let t_v be its number of received HH decrements and c_v its number of actual neighbors in X. Let e_HH count internal HH decrement edges among X and e_G count actual edges of G[X]. Define

    E = sum_{v outside X} (t_v - min(r,d_G(v)-1)).

Let U be the nonleaf survivors with c_v=0 and L_X the number of leaves adjacent to X. For a nonleaf v, min(r,d(v)-1)-c_v is at least 1 if v is in U, at least -1 if v is in R, and nonnegative otherwise. Leaves contribute -c_v. Comparing the original degree sum on X in the two realizations gives

    2(e_G-e_HH) = sum_{v outside X}(t_v-c_v)
                >= E + |U| - |R| - L_X.

Since the union N(X) of open neighborhoods of X has size h-r-|U|+L_X+v_X,

    |N(X)| >= h-r-|R| + E + 2(e_HH-e_G) + v_X.

Selecting X and then one neighbor for each vertex not yet dominated gives gamma <= r+n-|N(X)|. Adding this inequality to (1) proves the refined version of Agent32's (C):

    2 gamma <= n+2r+a-E+2e_G-v_X-2e_HH.                         (2)

The refinement is using a=min(i,r-1), rather than uniformly r-1, in the core-deletion bound.

## 2. Dense internal HH edges

At the end of the safe high phase, let q be the number of residual twos; all other residual entries are ones. The first low zero occurs at step

    k = r + floor(q/3) + 1,
    q <= 3(k-r)-1.                                             (3)

Each residual one contributes zero to E, and each residual two contributes at least -1. Thus E>=-q.

For r>=3, the actual internal-edge term obeys

    a+2e_G-v_X <= r(r-2).                                      (4)

If v_X=0, the left side is r-1 <= r(r-2). Otherwise v_X>=2, a=r-v_X, and 2e_G<=v_X(v_X-1), giving the upper bound v_X^2-3v_X+r. This convex quadratic on [2,r] has maximum r(r-2) at the right endpoint (the other endpoint gives r-2). Thus (4) holds in every case.

Substitute (3) and (4) into (2):

    2 gamma - n <= r^2+q-2e_HH.

If e_HH >= (r-1)(r-2)/2, this is at most 3r+q-2 <= 3(k-1), as claimed. In particular for r=3 it suffices to have one internal HH edge, and for r=4 it suffices to have three.

## 3. Sparse HH edges when r=4

We show that if e_HH<=2, none of the first three high steps can decrement a current two. Denote the four removed labels in order by x1,x2,x3,x4 and the initial maximum by D. Residual degrees are nonincreasing along a label's lifetime, and the maximum is nonincreasing over time.

An observation used repeatedly: if a high removal misses any still-present label of residual degree >=3, it cannot decrement a two. More strongly, if it misses a label of residual degree >=4, all its decremented entries have degree >=4, so it cannot change any high entry into a low entry.

* Step 1: to decrement a two, it must decrement all of x2,x3,x4, since each will later be removed high. This would give at least three internal HH edges, impossible.
* Step 2: to decrement a two, it must decrement both x3 and x4. If it does, these are the two allowed internal HH edges, so step 1 missed x2,x3,x4. Furthermore x2's residual degree at its own removal is >=4: the labels x3 and x4 are decremented in step 2 and nevertheless remain high until their removal. As step 1 misses x2, whose degree before step 1 is at least 4, every one of its D decremented labels has degree >=4 and remains high. The missed x2,x3,x4 are three additional high entries. Thus before step 2 there are at least D+3 high entries, but its maximum is at most D, making a decrement of a two impossible.
* Step 3: to decrement a two, it must decrement x4, which must therefore have degree >=4 before step 3. The removed x3 has degree at least that large. Hence x3 and x4 both had degree >=4 before each of steps 1 and 2. The internal edge x3--x4 uses one of the at most two edges, so each of steps 1 and 2 misses at least one of x3,x4. Both steps therefore decrement only degrees >=4. Step 1 hits D entries, all of which remain high; in addition it misses at least two of x2,x3,x4, because it can have at most one internal edge. Thus after step 1 there are at least D+2 high entries. Step 2 removes only one of them and does not change any other high entry into a low entry. Before step 3 there are at least D+1 highs, and the maximum is at most D. Once again step 3 cannot hit a two.

This contradicts every possible early decrement of a two. The argument includes ties because the missed high labels have strictly greater degree than a two; when a missed label has degree >=4, all chosen labels have degree >=4 even in a tie.

For r=3 with e_HH=0, the first two steps each miss a future high label and cannot decrement a two, giving the same conclusion.

## 4. Only the last high step can hit twos

For any r>=2 with this property, every surviving original nonleaf ending the high phase at degree 1 must have passed from degree 2 to degree 1 at the last high step. That step decrements at most D entries, where D is the initial maximum. Of the original h nonleaves, r were removed and q survive with degree two. Hence

    h <= q+r+D.

The core bound gamma<=h and the single-vertex neighborhood bound gamma<=n-D+1 imply

    2 gamma - n <= q+r+1
                 <= 3k-2r
                 <= 3(k-1).

Here the single-vertex bound follows by choosing a maximum-degree vertex and adding at most one neighbor for each vertex outside its open neighborhood. The proof does not assume any adjacency correspondence between HH and G.

Together with the dense-edge argument this completes all low-final r=3,4 cases.

## 5. Exact k=5 maximum and scope

For a full complement matching, the proved inequality gives

    gamma - floor(n/2) <= ceil(3(k-1)/2).

If 1<=nu<floor(n/2), the existing Tutte–Berge reduction in [Agent2's proof](sharp-tree-repair-agent2.md), section 4, instead gives gamma<=nu+1. If nu=0, G is complete, gamma=2 and k=n-1>=2. Stars have k=1 and gap at most 1.

For k=5, a high-final sequence is covered by Agent32's high-final theorem; a low-final sequence has r<=4, so the new r=3,4 theorem and Agent32's r<=2 cases exhaust it. The sharp witness is Agent2's star 2-corona with 12 base vertices. It has degree multiset (12,2^23,1^12), order 36, gamma=24, complement matching 18, and k=floor(11/3)+2=5. Its gap is 6, attaining the upper bound.

This is an analytic extension of the existing fixed-k companion, not an additional solution of the original WOWII question. The claim relies on the earlier high-final and r<=2 results for the complete fixed-k corollary; the refined incidence inequality and r=3,4 low-final results above are self-contained. No independent review, formal kernel check, or external priority search for this extension is claimed. The next open case for this approach is low-final r=5, internal HH edge count below 6, with a decrement of a two before the last high step.
