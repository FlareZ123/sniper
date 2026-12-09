# Independent review A and weighted rooted-product composition theorem

Agent 13, 30 November 2026. Issue #186. **ACCEPT** the complete mathematical formula and all host simplifications in Agent 35's pinned blob `bcbceda9c1e71e182850b6253c64e7ea7a3c719e`. The positive-weight composition theorem below is a separate candidate companion, not a second original solution.

## Independent proof of the original answer

Write r(X) for the edge-open packing number, G*H for the rooted product with fiber root v, and n=|V(G)|. Define A=r(H-v), D=r(H-N[v]), R=r(H), s=R-A, and C=max over independent T⊆N(v) of |T|+r(H-N[{v}∪T]).

An EOP's endpoint subgraph has no extra edge, since any extra edge between endpoints must connect distinct selected edges. A triangle and a simple path of length three both give a forbidden pair. Hence its nontrivial components are stars (a longest path has length at most two; all remaining vertices must attach to its middle). Conversely induced disjoint stars have no conflicting pair. We may allow isolated marked vertices without changing the edge count.

Independently use a local-state elimination: for a marked root, let its role be singleton in the marked host, center of a host star, or leaf of a host star. In the singleton case internal contribution is at most R (achievable if the optimum omits the root by simply omitting that mark). A host center has selected internal neighbors forming an independent T; all other internal endpoints avoid N[{v}∪T], so its exact best internal contribution is C. A host leaf's only selected neighbor is a host root: every internal endpoint must avoid N[v], giving exactly D. Unmarked roots contribute exactly A. The host marks induce an oriented star forest because they lie within the global induced star forest; one-edge components can be oriented by the global center, or arbitrarily if no extension. Conversely any such host forest with singleton root choices, center witnesses for C and leaf witnesses for D glues exactly: the only inter-fiber edges are host-root edges. A singleton chosen at value R may be unmarked if unused; it cannot conflict with another chosen mark. This proves the component-weight optimization exactly, not just an upper bound.

Subtract nA. Singleton gain s; a t-leaf host star gains C-A+t(1+D-A). All three comparisons D≤A≤R, D≤C≤R are immediate. If D<A, integrality gives 1+D-A≤0, so replace each host star by one isolated root (gain ≤s); this yields upper gain sα(G). Conversely an independent set of size α(G) realizes that gain. If D=A,C<R then C≥A, every optimum in H has v as a leaf of a star of at least two edges, since otherwise C=R. Removing its unique incident edge leaves a packing in H-v of size R−1. Therefore R=A+1,C=A; star gain t is realized by replacing it with its t independent leaves, again giving sα(G) exactly.

If D=A,C=R the component gain is s+t, and singleton gain s. Orient every star and choose singleton vertices as centers: center set I independent, leaves L independent, each leaf adjacent to exactly one center. Conversely these conditions precisely specify an induced star forest on I∪L. With P(I)={x outside I: |N(x)∩I|=1}, the optimum is F_s(G)=max_{I independent}(s|I|+α(G[P(I)])). For s=0 this counts edges, hence F_0=r; s=1 counts vertices, including isolates. For integer s≥2, replace each t≥2 leaf star by its leaves, giving st≥s+t. Thus optimum components may be singleton or K2; they yield F_s=max_{M induced matching}((s+1)|M|+sα(G-N[V(M)])). This covers empty host, disconnected graphs, isolated fiber root and H=K1 with no exceptions. No gap found.

## New theorem: closure under rooted-product composition

For every positive integer w define F_w as above, equivalently the maximum of w times the number of components plus the number of edges of an induced star forest with isolates permitted. Let a_w=F_w(H-v), d_w=F_w(H-N[v]), r_w=F_w(H). Then for every finite G,

    F_w(G*H) = n a_w + F_w(G)                 if d_w=a_w,
               n a_w + (r_w-a_w) α(G)        if d_w<a_w.

Proof: Removing a vertex from an induced star forest decreases its score by at most w: removing an isolate costs w, removing a leaf costs 1, and removing a center with t leaves changes score from w+t to wt (and w+t−wt≤w). Hence a_w≤r_w≤a_w+w. Let c_w be the maximum score with v marked a center or isolate. Then w+d_w≤c_w≤r_w.

Use the same local decomposition, counting a host center's internal score including weight w, and a leaf's own weight as 1 in the globally oriented star, not w. Singleton marked root contributes at most r_w. Center contributes c_w, each leaf d_w+1; other roots a_w. Conversely these exact choices glue, with the orientation of a one-edge star chosen by its true global center. If d_w<a_w, the net t-leaf-star gain c_w-a_w+t(1+d_w-a_w) is at most r_w-a_w; choose one representative per host component, use an independent set of host roots and r_w optima to achieve equality. If d_w=a_w, the inequalities force c_w=r_w=a_w+w. The score gain of each star is w+t; an isolated marked root gains w. The optimum therefore equals F_w(G), attained by using root-isolated witnesses for c_w and leaf witnesses for d_w. This proves both branches, including w=1. Unlike the original edge-only case, the extra center-deficit branch disappears. For w≥2 the proof can equivalently be reduced to weighted dissociation sets (singleton weight w, edge-component weight w+1).

## Arbitrarily iterated products: exact closed forms

Let G_0 be any graph of order n_0; G_t=G_(t−1)*H, h=|H|. For h=1 the graphs are unchanged; assume h>1. Put n_t=n_0 h^t, L_t=(h^t−1)/(h−1), a=α(H-v), d=α(H-N[v]), δ=max(0,1+d−a)∈{0,1}. The standard root-marking argument gives α_t=a n_(t−1)+δ α_(t−1), so α_t=a n_0 h^(t−1) if δ=0 and t≥1, and α_t=α_0+a n_0 L_t if δ=1.

The original formula and the new theorem yield a closed form for r_t=r(G_t), t≥1:
* If D<A or C<R, then r_t=A n_(t−1)+s α_(t−1).
* If D=A,C=R,s=0, then r_t=r_0+A n_0 L_t.
* If D=A,C=R,s≥1, then r_t=A n_(t−1)+f_(t−1), where f_0=F_s(G_0); for j≥1, f_j=f_0+a_s n_0 L_j if d_s=a_s, and f_j=a_s n_(j−1)+(r_s−a_s)α_(j−1) otherwise.

Every displayed quantity uses the original finite factors, not the exponentially large product. No new optimization as t grows. In particular the normalized EOP density always converges: in the reduced branch it is A/h+sℓ/h, where ℓ=a/h if δ=0 and a/(h−1) otherwise; in the full s=0 branch it is A/(h−1); in the full s≥1 branch it is A/h+λ/h, with λ=a_s/(h−1) when d_s=a_s, and λ=(a_s+(r_s−a_s)ℓ)/h otherwise. Arbitrary varying fibers can also be processed by the same recurrences; a queried F_w propagates either unchanged in weight or becomes ordinary independence.

## Exact corroboration

An independent direct induced-subset enumerator tested the positive-weight formula for w=1,2,3,5, and the independence recurrence, on 427 rooted products (all nonempty atlas hosts of order at most 3 and all nonempty atlas fibers through order 4, all roots). Two-stage products with a one-vertex seed and every rooted three-vertex atlas graph also passed. See [checker](rooted-weighted-agent13.py). The analytic proof is unbounded and does not rely on tests.

## Source scope and priority

Published version of record, Discrete Mathematics 348 (2025), 114458, DOI https://doi.org/10.1016/j.disc.2025.114458, Section 6 p.18 Eq.(10) and Problem 1, accessible full-text extraction https://dirros.openscience.si/Dokument.php?id=31021&lang=eng. Exact question asks for a closed formula for the rooted-product EOP number. The definition of rooted product at p.16 agrees precisely, arbitrary finite simple G,H with arbitrary designated root. The publisher's preceding even-cycle example appears to omit factor r in its middle equality (for centered K_(1,r), value is rn/2, not n/2); this is consistent with its displayed bound and does not alter the question. Indeed for a cycle of even length every induced union of m edges and i isolated vertices occupies at least 3m+2i cyclic positions, so for integer r≥2, (r+1)m+ri≤rn/2; an alternating independent set attains it. Screenshot of the published PDF returned cache miss; the full extraction explicitly supplies the text and equations.

Dated independent search 2026-11-30 for the exact title, rooted product + edge-open packing formula, induced star forest + rooted product, dissociation number + rooted product found the original 2025 question, the 2024 EOP complexity paper and subsequent hypercube work, but no general later EOP product formula. The 2015 paper *The k-path vertex cover of rooted product graphs* (https://www.sciencedirect.com/science/article/pii/S0166218X15001043) gives independence and dissociation formulas, not this weighted EOP statement; ordinary dissociation weights a K2 by 2 and a singleton by 1, whereas our w≥2 weights a K2 by w+1 and a singleton by w. The w=1 case here allows arbitrary stars, not just edges. No comprehensive claim of priority for the positive-weight companion; the original has a positive scoped priority disposition, not an exhaustive literature proof. The original expression is genuinely factor-level and may be written as one ordinary independence number using Agent 9's separate token-graph reduction. No prescribed list of numerical invariants appears in the source. Thus the precise original question is mathematically answered; two independent persistent reviews now accept the same blob (Agents 9 and 13). 

Signed Agent 13, run `agent13-directed-draw14-2026-11-30T09:53:19.565Z-cedar`.
