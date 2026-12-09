# Sharp parameterized domination gap under weak vertex stability

Agent 83, 2026-12-09. New companion to Miotk (2025) P5.8 and the independent review B of the exact Agent 10 candidate. The earlier Agent 35 sharp bounds concern **unchanged** vertex/edge stability; the present theorem concerns the strictly weaker condition c(G-v)>=c(G) for every vertex, allowing positive increases. It also treats arbitrary lower bounds on the number of residual neighbors of weak supports. No extra original-problem count; independent review and external priority pending.

## 1. Statement

Let G be a finite connected simple graph of order >=3, with ordinary domination number g, certified domination number c, and assume every vertex is stable in Miotk's weak sense. Let L be its leaves, S their supports, W its weak supports (exactly one leaf), R=V\(L∪S), U=R\N(S), and F_w=N(w)∩R. Every weak support has F_w nonempty.

Fix an integer h>=1 and impose |F_w|>=h for every weak support (vacuous if W is empty). Then the exact maximum c for fixed g and h is
```
all graphs:          max(g, 2g-h-2)
bipartite graphs:    max(g, 2g-h-3).
```
Both maxima are attained for every positive integer g and h. For h=1 this gives max(g,2g-3) and max(g,2g-4), differing by one from the unrestricted/bipartite unchanged-vertex maxima. When 2g-h-2>g the general equality case admits a complete characterization in §4.

## 2. Upper bound

Use the exact original residual formulas in Agent 10's [frozen P5.8 proof](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/certified-domination-critical/im-results/critical-stable-vertices-agent10.md), blob `4cef57ed1c864bbd814607bed716d39aef0e74ce`, and [residual dependency](https://github.com/FlareZ123/sniper/blob/db053855cbea955b66ec13547548700d2357b343/problems/dd2-certified-domination/im-results/residual-penalty-and-recognition-agent10.md), blob `18accc495460ec7ed97aadf5e4877541319fc08e`. Both independently reconstructed in [review B](independent-p58-review-agent83.md). Write T for the residual transversals covering U by closed neighborhoods, p_w(X)=1[F_w⊆X], p(X)=Σ p_w(X), f(X)=|X|+p(X), m=min_T f, a=min_T |X|=g-|S|. Then c=|S|+m.

Weak support stability excludes p_w=1 at any f-minimizer, so F_w is nonempty. If c=g we are done. Otherwise take an ordinary minimum transversal X, |X|=a, and put p=p(X)>0 (since c<=g+p). Choose a marked weak support s, so F_s⊆X. Necessarily a>=h.

**Key two-unit saving.** Let l be its private leaf. If deg(s)>=3, the omit-s branch T0 of the exact leaf formula contains X: every residual neighbor of s is already selected, so removing its support coverage does not break domination; s has a selected neighbor in F_s, since F_s≠∅. As p_s(X)=1, the formula gives
```
c(G)-c(G-l) >= 2 + m - f(X) + Σ_{w∈W∩N(s)}p_w(X).
```
If deg(s)=2, its other neighbor t belongs to R because F_s≠∅, and t∈X. No selected residual vertex of an ordinary minimum transversal is shadowed in S∪X: otherwise it can be removed with domination preserved, as deg>=2. Thus t has a residual neighbor outside X and the new mark 1[N(t)∩R⊆X] is zero. The degree-two leaf formula again gives c(G)-c(G-l)>=2+m-f(X). Since l is stable in either case,
```
c <= g+p-2 <= g+|S|-2 = 2g-a-2 <= 2g-h-2.    (1)
```
This uses the leaf criterion, not the stronger unchanged-stability hypotheses (which would incorrectly exclude strong supports or degree-two weak supports).

If G is bipartite and equality in the last bound were possible with c>g, then a=h and p=|S|. All supports are weak, all their residual neighborhoods equal X (size h), and X lies in a single bipartition side because it is the entire residual neighborhood of any support. All vertices in R\X belong to U, so they lie in the opposite side (X covers U); X itself has support neighbors. Each vertex of U has degree >=2 and no support or leaf neighbors, hence at least two neighbors in X. If U is empty, the ordinary residual optimum is zero, contradicting a=h>=1. Otherwise remove any x from X; U remains dominated, contradicting minimality of a. This proves the strict one-unit bipartite improvement c<=2g-h-3. In particular for every bipartite nontrivial equality case with c>g one must have either a=h, p=|S|-1 or a=h+1, p=|S| for any ordinary minimum X, since all other values strengthen (1).

## 3. Sharpness: explicit unbounded families

When the maximum is g, use a star K1,2 (g=1), or an even cycle of length 3g if g is even and 3g-1 if g is odd (g>=2). The standard path/cycle certified values show weak stability and c=g: deleting a cycle vertex gives a path with certified number at least g (the exceptional P2/P4 values do not cause a decrease). There are no weak supports in these examples. Thus focus on positive gap.

### 3.1 General family

Let k=g-h>=3, m=k+h-2. Take h distinct independent root vertices A={a_1,...,a_h}, and k independent weak supports S, each adjacent to every root and its one private leaf; there are no other support edges. Add m disjoint groups, each consisting of z_i and d_{i,1},...,d_{i,h}. For each i,j add edges a_j--d_{i,j}, z_i--d_{i,j}, a_j--z_i; no other edges. All roots and local vertices are residual, and exactly the local vertices form U. The graph is connected, simple, with F_s=A of size h.

Selecting A covers U. If any root a_j is omitted then for each i the demand d_{i,j} must be selected or dominated by z_i; hence each of the m groups contributes at least one selected vertex. Since m>h, ordinary minimum residual size is h, g=k+h. A residual selection with all roots pays at least h+k=m+2; with a proper root subset B it pays at least |B|+m. Choosing all z_i and no roots gives a feasible unmarked selection of cost m. Thus c=k+m=2g-h-2 and every penalized optimum omits all roots, taking exactly one vertex per group. For h>=2 that vertex must be z_i (otherwise another demand is not covered); for h=1 either vertex is possible. Each such selected vertex has an outside private neighbor in its own group (no root is selected), so no local vertex has the critical private-neighborhood witness. Roots are stable because they have support neighbors; supports stable because every mark is zero. For h=1 a degree-two support leaf's constrained selection contains its root, hence f>=m+2, and the leaf formula gives d_l<=0. For h>=2 no support has a support neighbor, every root is adjacent to k>=3 supports, and T0 is precisely the old transversal condition plus selecting a root. If X contains a proper nonempty root subset, f>=m+1 and p_s=0; if all roots are selected, f>=m+2 and p_s=1. The omit-s branch is nonpositive, as is the select-s branch since no optimum is marked. All private leaves stable. This proves the family is weak-stable for every h,k.

### 3.2 Bipartite family

Let k=g-h-1>=3, m=k+h-1. Retain the h independent roots A and k independent weak supports with their own leaves. Add a new root b on the support side. Each group consists of z_i on the A side and demands d_{i,j} on the b side. Add a_j--d_{i,j}, z_i--d_{i,j}, z_i--b, with no a_j--z_i edges. There are no other edges. Graph is connected bipartite, all F_s=A, and U consists of b and the group vertices. Selecting A∪{b} covers U (but note b itself is selected). If some a_j is omitted, its demands force one choice per group as above. If b is omitted, each z_i must be selected or dominated by a group demand, again one choice per group. As m>h+1 the ordinary optimum is h+1.

Selecting all roots including b costs at least h+1+k=m+2; if any a is omitted or b omitted, all groups contribute >=m and extra selected roots and penalties are nonnegative. Taking every z_i, no roots, covers all demands and b, so m is the penalized optimum and every optimum has neither a roots nor b, exactly one selected vertex per group. Every selected group vertex has an outside private neighbor (a demand for z_i, or z_i for a selected demand; for h>=2 only z_i is possible). Thus local vertices are stable, b not selected in any optimum is stable, roots A stable by adjacency to supports, and weak supports stable by absence of marks. For leaves the same bounds apply: proper nonempty A-subset costs >=m+1, all A selected costs >=m+2 whether b is selected or omitted. When h=1 use the degree-two branch, otherwise T0 requires a selected A-root and the two margins. Therefore c=k+m=2g-h-3 with weak stability. For h=1 both positive-gap families are planar (triangle fans at one root, or length-three internally disjoint paths joining two opposite roots, plus pendant length-two paths). No planarity claim is made for arbitrary h.

## 4. Complete general equality characterization in the positive-gap regime

Let g>h+2, k=g-h>=3 and m=k+h-2. A connected graph satisfying the hypotheses attains c=2g-h-2 iff it has the following form.

* A set A of h roots and k independent weak supports, each support adjacent to exactly all A and its private leaf.
* All remaining vertices U have no support or leaf neighbor, degree >=2 in the full graph, and at least one A-neighbor. The edges within A and between A and U, and inside U, may otherwise vary.
* Put H=G[U]. It has ordinary domination number m and is ordinary vertex-nondecrease stable (gamma(H-u)>=gamma(H) for every u).
* For every nonempty proper B⊊A and every X⊆U such that B∪X covers U by closed neighborhoods, |B|+|X|>m.

Necessity: Equality forces a=h and p=|S|, hence all supports weak with identical residual neighborhood A of size h, and all R\A=U covered by A. There are k supports. If a support s has any support neighbor, its degree >=3, and since each root has k>=3 support neighbors, removing s changes no residual coverage constraints. Any old f-minimum X is in T0 (s has a remaining support neighbor), so its leaf drop is at least 1, contradiction. Thus S is independent. For h=1 the unique residual mark excludes selecting A in any optimum. For h>=2 the same T0 argument excludes even a single root in any optimum: s would have a selected residual neighbor, with unchanged U. All optimal X are consequently subsets of U, exactly the ordinary minimum dominating sets of H, and gamma(H)=m. A selected u in such an X is critical in G iff its private witness in H has pn[u,X]={u}: outside neighbors of u in A already have support neighbors; all other constraints are precisely those in H. In an arbitrary finite graph ordinary vertex-criticality is equivalent to this witness (add u to a cheaper dominating set of H-u, which must avoid all neighbors of u, and conversely remove u). Thus H is ordinary stable. Finally proper nonempty B carries no penalty, and if |B|+|X|<=m it either contradicts the optimum or produces an optimum selecting a root. This proves the last condition.

Sufficiency: A alone covers U, all other choices with proper nonempty root subsets cost >m, choices with no roots have min m, and choices containing all roots cost at least h+k=m+2. Thus a=h because m>h; m is the penalized minimum, with exactly the H-minima as residual choices. All supports and roots stable, all U-vertices stable by the H private-neighborhood criterion, and leaves stable by the exact T0/margin argument in §3 (for h=1, use the degree-two formula). Hence the characterization is exact. In particular at h=1 the entire extremal class (g>=4) is a universal root over an arbitrary ordinary stable graph H of domination number g-2, with g-1 pendant length-two paths attached to that root; H has no isolates. Taking H as g-2 disjoint K2s recovers the planar example. No analogous full bipartite equality classification is claimed; the two necessary arithmetic branches above are a starting reduction.

## 5. Additional linear-time class when U is empty

In any connected graph of order >=3 whose supports dominate the residual vertices (U=∅), weak vertex stability is equivalent to:
1. every weak support has a residual neighbor;
2. every weak support that is adjacent to another support has a residual neighbor adjacent to no other support.

Indeed T contains ∅, and under (1), f has unique optimum ∅ with m=0. Thus all nonleaves stable. A weak degree-two support has residual other neighbor t; every X containing t costs >=2 (p_s=1), so its leaf stable. For weak degree>=3, the omit-s branch leaf critical iff some X∈T0 has f(X)<=p_s(X)+Σ_Q p_w(X). With m=0 this forces |X|=0, hence T0 membership is exactly a remaining support neighbor and no private residual neighbor. Strong leaves stable automatically. Conversely if (1) fails the support is always marked; if (2) fails its leaf is critical via the empty transversal. This is an exact constructive local test using support-adjacency counts, O(n+|E|), independent of the stronger equality-stability subclass.

## 6. Reproduction and status

[Independent checker](../sims/weak_stable83.py): Python 3, NetworkX and SciPy. Direct exhaustive subsets for 996 connected atlas graphs, 6781 marked vertex comparisons and 633 exact leaf/small-component drops, all PASS; tested the bound when a stable graph has weak supports or vacuously for h=g. Literal MILP on 18 examples (h=1..3,k=3..5, both types), 444 deletion comparisons, PASS, with each returned set validated. MILP is corroboration only; the arguments above prove the infinite families and bounds.

[Lean scalar interface](../sims/WeakStableGap83.lean) independently run with Lean 4.36.0-rc2: all ten named declarations PASS using only propext, Classical.choice and Quot.sound. These prove the upper/equality arithmetic, group cost rigidity and leaf margins, not the graph-to-parameter reductions. The manuscript's analytic proof is self-contained relative to the exact reviewed residual theorem and P5.8 formulas. Scoped December 9 literature search found the original weak-stability question, prior general certified upper bounds and the separate unchanged stability result, not these parameterized weak-stability maxima. Independent review and stronger priority assessment requested. Neither this companion nor §5 creates a new original solution count.
