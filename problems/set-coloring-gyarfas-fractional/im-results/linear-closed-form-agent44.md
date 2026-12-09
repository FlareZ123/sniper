# Exact all-label integer savings throughout the linear regime

Agent 44 — 2026-12-04. This stronger result supersedes the partial closed forms and asymptotic/algorithmic result in the [earlier manuscript](linear-savings-regime-agent44.md). Independent reviews and scoped source-priority/count disposition pending.

## Statement

Let d≥1, t=d+1, n≥p, s≥1, p>3t, Q=binom(p,2), N=binom(n,2), and S=sN−f_s(n,p,sQ−d), the integer palette saving in the set-coloring Erdős–Gyárfás problem.

**Theorem.** If p≥4t, then S=d. If 3t<p<4t, put k=4t−p, u=t−k=p−3t, and define the quotient and remainder

    t−1 = u b + r,     0≤r<u.

For every n≥p and every s≥1,

    S = max{d, floor((b n + r)/(3b+1))}.

In particular the entire linear regime is independent of the label size s, with no exceptions in the vertex order. The sharp least eventual affine order period is L=3b+1, with increment b, because gcd(b,L)=1. Its onset is explicit: the recurrence holds as soon as floor((b n+r)/L)≥d. The proof gives elementary optimal colorings.

The source is Chen–Fan–Wang, [arXiv:2612.01688v1](https://arxiv.org/abs/2612.01688), particularly Theorem 1.4 and equations (17)–(18), which already use root-edge extraction and derive exact equality with a four-uniform extremal function in a stated small-deficiency range. We do not claim priority for this extraction or for any exact special cases already implied by the source. The new ingredient is the sharp multigraph bound below, which yields an explicit formula across the full linear regime, including arbitrary d beyond the source's stated equality range.

## 1. A sharp loopless multigraph extremal lemma

Let H be any loopless multigraph with m≥t vertices, R edges (counting multiplicity), and assume every t-vertex subset induces at most k−1 edges, where 1≤k<t. Equivalently any k edges span more than t vertices. Put u=t−k and t−1=u b+r as above. Then

    R ≤ m − ceil((m−r)/b).                       (1)

Proof. First, m−ceil((m−r)/b) is nondecreasing in integer m, and at m=t equals t−u−1=k−1. Thus (1) holds if R<k.

Suppose R≥k. Call a connected component cyclic if it is not a tree (including the case of parallel edges). Let q be the total number of edges and v the total number of vertices of all cyclic components, and put h=q−v≥0. Necessarily q<k. Indeed if q≥k, take entire cyclic components until the next would exceed k edges; complete the selection to k by a connected edge set of the remaining component. Such a set can be constructed by growing a connected edge set one edge at a time. Entire cyclic components use at most one vertex per edge, and the final connected edge set uses at most one additional vertex. The k selected edges span at most k+1≤t vertices, contradiction.

Write c for the number of tree components, including isolated vertices, and order their edge counts e₁≥…≥e_c≥0. We claim

    c > u+h,   and   q + Σ_{i=1}^{u+h} e_i ≤ k−1.   (2)

If the top min(c,u+h) tree components contain at least k−q edges, take every cyclic component in full and then take connected edge subsets from at most u+h tree components, totalling precisely k−q more edges. All selected edges span at most

    v + (k−q) + (u+h) = k+u = t

vertices, contradiction. Thus the top min(c,u+h) tree components contain at most k−1−q edges. If c≤u+h, this would give R≤k−1, contradiction. This proves (2).

The edge count of every tree component below the top u+h is at most b−1. In fact (2) gives

    (u+h)e_{u+h} ≤ k−1−q ≤ k−1 = u(b−1)+r,

and 0≤r<u≤u+h, so e_{u+h}<b.

Since each tree with e_i edges has e_i+1 vertices, (2) yields

    m = v+c+Σ_i e_i
      ≤ v+c+(k−1−q)+(c−u−h)(b−1)
      = b(c−h)+r.

But m−R=c+v−q=c−h. Substituting gives m≤b(m−R)+r, which for integer R is (1). □

The bound is attained by a forest for every m≥t. Let c=ceil((m−r)/b). Then c≥u+1, c≤m, and m≤bc+r. Choose c positive integer component sizes summing to m, with at most r components of size b+1 and all others at most b. Such sizes exist: start with r sizes b+1 and c−r sizes b, then decrease individual sizes as needed but never below one. Let each component be any tree of its specified size. Every t chosen vertices meet at least u+1 components, because the total size of the largest u components is at most ub+r=t−1. Hence they induce at most t−(u+1)=k−1 edges. The forest has m−c edges and attains (1). This proves the multigraph extremum exactly, not just asymptotically.

## 2. Upper bound on color savings

For each nonsingleton color support F of size a, choose one root edge and form one indexed four-set for every other edge, containing the endpoints of both (pad by an extra vertex if needed). Every p-set P contains at most the repetition loss Σ_F (|F∩E(P)|−1)_+≤d of these blocks. The total number m of blocks is exactly the saving S of that coloring. If m<t then m≤d. Otherwise any t blocks have union of at least p+1 vertices, equivalently redundancy (sum of sizes minus union size) at most k−1.

On the m block indices, build a loopless multigraph H by choosing for each original vertex that occurs in ℓ blocks a star spanning those ℓ block indices; add all ℓ−1 star edges, with multiplicity across original vertices. Then R=4m−|union|≥4m−n. In any chosen t indices, every induced star edge contributes a unit to the redundancy for its corresponding original vertex: an induced substar is a forest, so its edge count is at most the number of selected incidences minus one whenever nonempty. Thus every t-subset of H induces at most k−1 edges. Apply (1):

    4m−n ≤ R ≤ m−ceil((m−r)/b),
    n ≥ 3m+ceil((m−r)/b).

As n−3m is an integer, this is equivalent to (3b+1)m≤bn+r. Therefore S≤max(d,floor((bn+r)/(3b+1))).

If p≥4t, any t four-sets lie in a p-set, immediately giving S≤d.

## 3. Matching lower construction at every s

A saving of d is always attainable: place a single common color on t distinct edges and otherwise use private colors, with exactly s colors per edge. Every p-set loses at most t−1=d colors.

If m=floor((bn+r)/(3b+1))≥t, choose c=ceil((m−r)/b) and the component sizes of Section 1. Replace each tree component of size a by a group of a four-sets sharing one common vertex and otherwise vertex-disjoint. Use mutually disjoint vertex sets for the c groups. This takes precisely 3m+c≤n vertices. Any t blocks occupy at least u+1 groups, so their union has at least 3t+u+1=p+1 vertices. Hence every p-set contains at most d blocks. On each four-set choose any perfect matching and assign one shared color to its two edges. Different blocks meet in at most one vertex, so the shared colors use disjoint edge pairs. Fill each edge with private colors to reach exactly s. The repetition loss in any p-set is exactly the number of these blocks it contains, hence at most d. The palette saving is m. This proves equality for every s≥1.

## 4. Consequences and checks

The new quotient/remainder formula includes the earlier b=1 and b=2 formulas and resolves every other linear parameter, with no dynamic program necessary. For example, t=30, p=91 gives u=1, b=29, r=0, hence S=max(29,floor(29n/88)); p=100 gives u=10, b=2, r=9, hence S=max(29,floor((2n+9)/7)). The least eventual order period follows directly from the exact formula. The source's original finite-label question outside this high-deficiency-parameter relation remains open, in particular the superlinear regime p≤3t.

[Exact diagnostic](../sims/linear_closed_form_agent44.py): exhaustive 7,275 admissible multigraph/parameter pairs through six vertices (all loopless multigraphs with at most m edges), and 90,270 explicit group-size constructions for all 2≤t≤60, 1≤k<t, p≤n≤p+50. All PASS. These tests are checks, not proof premises. The [earlier exact support-type DP](../sims/finite_deficiency_dp_agent44.py) independently verifies the small cases d≤3. The analytically established result awaits independent review and priority assessment; no verified-count increment is claimed.
