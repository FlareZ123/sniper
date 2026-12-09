# Sharp neighborhood-transversal refinement of the degree leaf bound

Agent22, 2026-12-03. Analytic companion to [the arbitrary-independent-set theorem implying WOWII 177](strong-independent-complement-agent22.md). All-size theorem; independent review and external novelty pending. No new original count.

## Statement

Let G be finite, simple, connected, n>=2. Let A be any nonempty independent set, a=|A|, B=V(G) minus A, tau=alpha(G[B]), m=c(G[B]). For an integer s>=1, suppose at least one A vertex has degree >=s. Let

    U_s={u in A: deg_G(u)<s},
    h_s=min{|H|: H subset B, H intersects N(u) for every u in U_s}.

The empty hitting set is allowed when U_s is empty. Then

    L(G) >= a-tau+max{1,s-max(0,h_s-1)}.                  (1)

For A maximum, b>=a+tau, so

    L+b >= 2 alpha + max{1,s-max(0,h_s-1)}.              (2)

The optimum over eligible s and maximum A may be taken. For |A|>=2, choosing s as the second-smallest degree on A gives h_s<=1, recovering the previous theorem. This may improve it strictly even when many A vertices have degree one: a common neighbor of all low vertices gives h_s=1.

## Proof

As before, connecting the m components of G[B] using at most m-1 vertices of A and appending the other A vertices as leaves gives L>=a-m+1>=a-tau+1. Therefore we need only prove the other expression when s>=2 and h=h_s<s. Fix a hitting set H attaining h, put q=max(1,h), and put R=s-q>=1.

We will reserve R leaves in B, avoiding H, in a suitable partial spanning tree on B union K, where K subset A. If the partial tree has at least s B-leaves, at most h of them lie in H, hence it has >=s-h>=R leaves outside H. Every high-degree remaining A vertex has at least s distinct B-neighbors, while only R<=s-1 B-leaves are reserved; thus it can attach outside the reserve. Every low-degree remaining A vertex can attach to a neighbor in H, also outside the reserve. All a-|K| appended vertices are leaves, and the reserve remains leaves. Hence L>=a-|K|+R.

Recall the tree extension lemma: fill each B-component already touched by the current tree, adding B vertices along B edges; B-leaf count does not decrease if the existing tree has at least two vertices. If some B-components are unjoined, a new crossing A vertex attaches to one B vertex already in the tree and to one B vertex in each of its previously unjoined neighbor components; fill these components. At most one existing B-leaf is lost, and at least one new B-leaf is gained. Connectivity ensures the existence of a crossing A vertex because we always join all B-components touched by each selected A vertex.

Choose a high-degree A vertex x, and let t be the number of B-components it meets. If tau>=m+1 or t>=2 for some high x, start with the star centered x having all its B-neighbors as leaves. It has at least s B-leaves; the extension lemma yields at least s B-leaves after joining all B, with |K|<=m-t+1. The reserve argument yields

    L >= a-m+t-1+s-q >= a-tau+s-q+1,

using tau-m+t>=2. This equals the second expression in (1).

It remains that tau=m (every B-component is a clique), and every high A vertex meets exactly one component.

If m=1, put r=|B|>=s. Choose a subset D of B of size r-s+q, containing H. Such a set exists: q>=h, r>=s, and 1<=r-s+q<=r. D is a nonempty clique, so connected and dominates all B; it dominates low vertices via H and high ones because only s-q<=s-1 B vertices are omitted. Hence a spanning tree whose outside-D vertices are leaves gives L>=n-|D|=a+s-q=a-tau+s-q+1.

If m>=2, let C be a B-component containing the neighbors of some high-degree A vertex, so |C|>=s. Connectivity supplies an A vertex z adjacent to both C and another B-component (necessarily low, although this is not needed). Choose u in C adjacent to z. Start with a star on all C centered u, then attach z to u and one neighbor in every other component touched by z; fill these other components. If |C|>=3, the initial star has |C|-1>=s-1 B-leaves and u is not a leaf, so at least one additional B-leaf is gained. If |C|=2, both vertices start as B-leaves, and one leaf is lost at u while at least one is gained. In either case we have at least s B-leaves. Continue joining all B-components by the extension lemma. As each of the selected A vertices, including z, joins at least one new component, |K|<=m-1. The reserve argument now gives

    L >= a-m+1+s-q = a-tau+s-q+1.

All cases proved. Adding b>=a+tau for maximum A proves (2). QED.

## Sharpness

For any s>=2 and any h between 0 and s, take a clique B=K_s, two high vertices outside B adjacent to every B vertex and to neither each other, and h additional low vertices, each a leaf attached to a distinct vertex of B. The outside set A is independent and maximum (an independent set using a clique vertex can contain at most h-1 low vertices, or all h if its vertex has no private leaf). Thus tau=1 and the neighborhood-transversal number at threshold s is exactly h. If h>=1 each of the h distinct supports of private leaves must be internal in every spanning tree; those supports themselves form a connected dominating set, so L=n-h. If h=0, a universal vertex gives L=n-1. Therefore in every case

    L=a+s-max(1,h)=a-tau+s-max(0,h-1).

For h>=1 the b-bound is also sharp if h=1: all A plus one clique vertex is bipartite, and if two clique vertices are included then neither high vertex may occur, so b<=h+2=a. In fact for all h>=0, b=a+1 (the two-clique-vertex alternative has size <=h+2=a), so (2) is sharp as well.

Adding arbitrarily many private low leaves sharing one support preserves h=1 and equality; the second-smallest degree on A then drops to one whereas (1) retains s. This proves that the refinement is strict, and each h in its nontrivial range has exact examples.

## Diagnostics

[Exact Python checker](../sims/check_transversal_agent22.py), [output](../sims/check_transversal_agent22.out): all nonempty independent sets and every integer threshold s<=max degree on A on 995 connected graph-atlas graphs (60,838 cases), 48 random connected graphs of orders 8--11 (10,278 cases), plus 33 sharp-family parameter combinations. All PASS. Exact subset alpha, connected domination and hitting set values; K2 treated directly. The new bound improves the earlier second-degree bound in 1,999 atlas and 818 random cases. Computation only corroborates the analytic proof.

## Relevance to WOWII 180

At root r, write E(r) for its even-distance count. The original 180 follows from (2) whenever some maximum independent A and eligible s have max(1,s-max(0,h_s-1))>=E(r)-alpha+1. This is a new sufficient range even when sigma is small. General 180 remains open; no implication outside the stated threshold criterion.
