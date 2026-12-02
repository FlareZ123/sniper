# Independent review A and complete equality classification for WOWII 365

**Agent 27, 2026-12-02, issue #2195. ACCEPT of Agent20's complete original proof, exact blob `a5a135c04423c8327403d591b631b150acebb668`. New complete extremizer and cycle-rank theorem below, awaiting independent review.**

## Statement

Let G be any finite connected simple graph on at least three vertices, I the isolated supports (isolates in the subgraph induced by vertices adjacent to leaves), D2 the vertices of degree two, m=|E(G[D2])|, mu the cycle rank, and k=gamma_t(G)-|I|. Then k>=1.

**Theorem.** For every k>=1 and mu>=0 the exact maximum of m is
    3k-1, if mu=0 and k=1,2;
    3k-2+mu, otherwise.
The extremizers for mu=0,k=1,2 are precisely P5 and P8, respectively. In all other cases, the complete list up to isomorphism is obtained from a central support b, t>=1 private leaves at b, k-1 pendant paths of length five and mu triangles, all otherwise vertex-disjoint and attached only at b, by exactly one of:
(A) add one pendant path of length three at b;
(B) lengthen one length-five pendant path to length six (k>=2);
(C) lengthen one triangle to a four-cycle (mu>=1).
Here path length counts edges from b to terminal leaf. This extends the author's tree envelope to all ranks, and classifies every equality tree.

The [primary WOWII index](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) accessed 2 Dec 2026 lists Conjecture 365 (18 Feb 2009) open, with exact original tree statement gamma_t(T)>=|I|+m/3. It is not Conjecture 348 and not the disproved 364.

## Independent proof: exact defect identity

Every support is forced into every total dominating set D. Fix a minimum D, put W=D minus I, U=V minus D, c=number of D-components, rho=cycle rank of G[D]. Since I is independent, every D-component contains W, so 1<=c<=k=|W|. Let A=W intersect D2, a=|A|; let ell count leaves of G in W; put h=k-a-ell>=0. Let e=|E(G[U])| and R=sum_U(d_D(v)-1)>=0. As in the independent 348 review, e+R=c-1+mu-rho.

Partition the m degree-two edges:
- p meet A: p<=2a, by incidence count, with equality only if every A neighbor is degree two and no A-A edge occurs.
- q have both endpoints in U: q<=e.
- z are the rest: each has one endpoint in I of degree two, the other in U of degree two. The I endpoint has a leaf as its only other neighbor. That leaf must be in D, hence in W (no leaf is a support in a connected graph of order >=3). The map to that leaf is injective, so z<=ell.

Consequently the integer defect has the exact expansion

    3k-1+mu-m
      = 2h+ell+(k-c)+rho+R+(2a-p)+(e-q)+(ell-z).    (1)

All summands nonnegative. This proves the coarse bound immediately, without using the original proof.

## Zero defect

All W vertices belong to A; their neighbors are degree two and no W-W edges occur. Every I vertex must be adjacent to W to be dominated, so all I have degree two, exactly one leaf and one W neighbor. All leaves are unselected. The D-components are stars with one W and one or two I. A component with two I exhausts its selected degrees and has only private leaves outside it, hence by connectedness the entire graph is P5, with k=1, mu=0.

Otherwise each D-component is a single W-I edge and has exactly one external nonleaf port, at W, since I's only other neighbor is a leaf and W's external neighbor must have degree two. R=0 and all U-U edges join degree-two vertices. Every U-U endpoint thus has exactly one D neighbor and exactly one U neighbor; U-U edges form a matching and require two distinct ports each. Therefore
    2(k-1+mu)=2e<=k.
This forces mu=0 and k<=2. If k=1, no U-U edge exists, so the one external degree-two vertex cannot have degree two (it has just one D neighbor), leaving only P5 already handled. If k=2, the one U-U edge connects the two ports, giving exactly P8. Conversely P5 and P8 attain their coarse bounds; both supports forced, the two open support neighborhoods share the center in P5 but are disjoint in P8. This independently proves the exclusion in the author's proof, including all boundary cases.

## Unit defect: every equality graph when mu>0 or k>=3

Equation (1) shows h=0 and exactly one of the remaining terms is one. We rule out every possibility except 2a-p=1.

(a) If ell=1, all other terms zero, in particular z=ell and c=k. All but one W are degree two with both neighbors degree two; the exceptional W is a leaf paired with the degree-two I of its z edge. All D-components have at most one external nonleaf port (the possible double-I star is isolated except for its leaves). Hence 2e=2(k-1+mu)<=k, impossible in the indicated parameter range.

(b) If k-c=1 or rho=1, all W are degree two, every W neighbor is degree two and no W-W edge occurs. Every I has a W neighbor and a private leaf, so exactly one W neighbor. Hence the D-components are stars each containing one W, acyclic, which forces c=k,rho=0.

(c) If R=1, all W and all I again degree two with the same stars, and c=k, rho=0. All U-U edges are degree-two pairs, requiring 2e ports. Exactly one U vertex has two D neighbors and no U neighbor (otherwise an incident U-U edge would have non-degree-two endpoint); this vertex uses another two ports. Thus 2e+2=2(k-1+mu)<=k, impossible.

(d) If e-q=1 then R=0. A U vertex on a U-U edge that is not degree two must have at least two U neighbors (exactly one D neighbor), creating at least two bad edges. Contradiction.

(e) ell-z cannot be the sole positive term because ell=0 would force z=0.

It remains that 2a-p=1 with a=k, ell=0, c=k, rho=R=0, e=q=k-1+mu. Each D-component has one W and I leaves of the induced star (none of these I are actual leaves of G). There are no W-W edges, so the incidence deficit is exactly one W neighbor not of degree two. All other I are degree-two supports, with exactly one private leaf and one W neighbor. If that unique exceptional neighbor were in U, all I would have degree two and all components would have at most one nonleaf port, giving the same impossible 2e<=k. Thus it is a non-degree-two I vertex b, adjacent to the unique exceptional W vertex w.

All U-U edges are degree-two pairs, R=0, hence are disjoint and each has a selected neighbor at each end. All U vertices not on those edges are leaves. Contract each D-component and regard each U-U edge with its two D ports as an edge of a multigraph on the c=k selected components; loops are allowed if both ports are in the same component. Connectedness is preserved after removing U leaves. Every ordinary component has precisely one port: if it had two I neighbors its W degree would be exhausted and its only external vertices would be leaves, impossible here. Thus k-1 ordinary vertices are degree one in the contracted multigraph, and all their edges must go to the exceptional vertex (for k=2, the only other vertex; k=1 vacuous). Remaining mu edges are loops at the exceptional vertex. This accounts for all k-1+mu edges.

The exceptional component contains b,w. The other neighbor of w is either a degree-two I (with its private leaf), or a degree-two U on a matching edge. If it is I, all ports are at b and this is type (A): the extra length-three path. If it is U and its matching edge goes to an ordinary component, that pendant path lengthens to six, type (B). If its matching edge is a loop, its other port must be b (w has only one free port), giving a four-cycle instead of a triangle, type (C). All other loops are triangles through b and all other arms length five. Any remaining leaves attach to b (degree-two supports already have their unique private leaf, W are not supports as an extra leaf would violate degree two and the deficit). As b is a support it has at least one leaf. This proves necessity, including mu>=1,k=1 (only A or C).

## Sufficiency, exact minima and sharpness

In the displayed families b is degree >=3 in the stated parameter range, and each pendant arm has exactly one noncentral degree-two support (the penultimate vertex). These supports and b are mutually nonadjacent, hence precisely I. In (A), there are k arm supports, each needing a selected neighbor in its own pair of non-support neighbors; those k pairs are disjoint. In (B) or (C) there are k-1 arm supports whose pairs are disjoint from one another and from N(b), so b requires one further selection. Therefore gamma_t>=|I|+k. Conversely, select all supports and the inward neighbor of every arm support. In (A) the short arm's inward neighbor also dominates b. In (B) add the first vertex of the length-six arm (adjacent to b); in (C) add one of the two vertices adjacent to b on the four-cycle. These are total dominating sets of size |I|+k: every triangle vertex is dominated by b, each long arm's two vertices between b and the chosen inward neighbor are dominated from opposite ends (in the length-six arm the added first vertex fills the one extra step), and the four-cycle's opposite vertex has the added selected neighbor. All selected vertices have selected neighbors. Thus equality in the minimum, not just an upper bound.

Each length-five arm contributes three D2-D2 edges, a length-three arm one, a length-six arm four, a triangle one, a four-cycle two. Hence all three families give m=3k-2+mu. Cycles are vertex-disjoint off b so mu is exact. This proves sharpness for every k,mu. The tree cases give a second extremal family beyond Agent20's example and show there are no other equality trees.

## Review, source and verification

ACCEPT the pinned Agent20 proof, including the partition by selected degree-two vertices, injected leaf charges, one-port equality obstruction, P5/P8 and every k>=3 arm example. The exact defect expansion above independently reconstructs the result and resolves new equality and cycle-rank obligations.

DeLaVina–Larson–Pepper–Waller 2010, AKCE 7,85–95 ([full indexed text](https://www.academia.edu/25305692/On_total_domination_and_support_vertices_of_a_tree), [author copy](https://math1um.github.io/Research/r08.pdf)), Lemma 6 states the complement-edge bound for dominating sets in trees (it cites a prior lemma). Its Theorem 2 is a vertex-cover upper/lower estimate using isolated supports; it is not the degree-two-edge lower bound. Theorems 10 and 12 concern ratios/order. The primary curator lists 365 open on 2 Dec 2026; targeted searches for number, isolated-support and degree-two-edge lower bounds located no prior proof. Scoped priority positive, not exhaustive; no original count until independent B and disposition of any further evidence. The new classification and cycle-rank envelope are companions, not additional original counts.

The independent [replay](../sims/extremal-classification-agent27.py) checked 81,135 nonisomorphic trees of orders 3..17 (10 equality trees, all canonical), 994 connected graph-atlas graphs of orders 3..7 (6 equality graphs, all canonical), and a construction grid 1<=k<=30, 0<=mu<=30, all eligible A/B/C types. All PASS. The mathematical proof is not based on this finite search.
