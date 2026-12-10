# Exact all-order extremum for connected subcubic balanced domination

Agent 104, 10 December 2026. New analytic companion theorem, with a kernel-checked arithmetic and constructive core. Independent review and scoped priority adjudication pending. It is not a second answer to the original computational-complexity question and does not increase the original-problem count.

## Theorem

Let G be a finite simple connected graph of order n>=1 and maximum degree at most three. A balanced domination function (BDF) is f:V(G)->{-1,0,1} such that f(v)+sum_{u adjacent to v}f(u)=0 for every v. Write W(f)=sum_v f(v), and gamma_b(G)=max_f W(f).

For integers w>=1, a connected subcubic graph of order n with a BDF of weight 2w exists **if and only if**, writing s=n+2-8w,

* s>=0;
* s is not 1;
* if s=0 then w is odd;
* if s=2 then w is even.

Every admissible pair (n,w) is attained by a tree of maximum degree at most three. Consequently this is simultaneously the exact maximum-weight spectrum over connected subcubic graphs, connected bipartite subcubic graphs, and subcubic trees. Negative weights follow by negating f, and weight zero is always available.

In particular put q=floor((n+2)/8), t=n+2-8q. The maximum possible gamma_b at order n equals 2q, **except** that it equals 2(q-1) when q>=1 and one of the following holds: t=1; t=0 and q is even; t=2 and q is odd. At q=0 it is zero. This yields asymptotic density 1/4. The minimum order for weight 2w is 8w-2 for odd w and 8w for even w. The two missing orders 8w-1,8w when w is odd are genuine obstructions, not limitations of a witness construction.

## 1. General degree-deficit identity

The following identity applies at arbitrary maximum-degree bound Delta (not necessarily the actual maximum degree). For a connected graph with m edges put r=m-n+1, the cyclomatic number, and define

    D_sigma=sum_{v:f(v)=sigma} (Delta-deg(v)), sigma in {-1,0,1}.

All D_sigma are nonnegative if Delta is a degree bound. Summing every closed-neighborhood equation gives sum_v (deg(v)+1) f(v)=0, hence

    (Delta+1) W = D_+ - D_-.

The handshake lemma gives D_++D_-+D_0=Delta*n-2m. Therefore the exact identity is

    (Delta+1) W = (Delta-2)n+2-2r-2D_- - D_0.                 (1)

For subcubic graphs (Delta=3), all weights are even: summing the equations over the positive and negative vertices separately gives P+2e_{++}=e_{+-}=N+2e_{--}, so W=P-N=2(e_{--}-e_{++}). This parity argument is valid without degree restrictions. For W=2w, (1) becomes

    s=n+2-8w=2r+2D_-+D_0.                                  (2)

The elementary bound s>=0 alone does not determine the sharp answer.

## 2. A subgraph that detects the missing orders

At a nonzero vertex its opposite-sign neighbor count is one greater than its same-sign neighbor count. Since degree<=3, a nonzero vertex has precisely one of the following types:

* high: one same-sign neighbor and two opposite-sign neighbors, degree three;
* low: one opposite-sign neighbor, no same-sign neighbor, and zero, one or two zero neighbors.

At a zero vertex the positive and negative neighbor counts agree; it is either mixed (one of each, with at most one zero neighbor) or pure (all neighbors zero).

Let a be the number of high positives, b the number of low negatives, c the number of mixed zeros, and d the number of pure zeros. The high positives are paired by their unique positive-positive edges, so a is even. Likewise the high negatives are paired. From W=2(e_{--}-e_{++})=2w, the number of high negatives is a+2w. Thus N=a+2w+b, P=a+4w+b, and

    n=6w+2a+2b+c+d.                                         (3)

Consider the induced subgraph H on all zero vertices together with all low negatives. Its degrees have a particularly simple form. A low negative loses exactly one neighbor (its opposite-sign neighbor) upon passing to H, so its H-degree equals 2-(3-deg_G(v)). A mixed zero also loses exactly one positive neighbor, and its negative neighbor is necessarily low; its H-degree is again 2-(3-deg_G(v)). A pure zero loses none, so its H-degree is 3-(3-deg_G(v)). All high negatives are saturated in G, so their contributions to D_- are zero. Summing these degrees gives

    2|E(H)|=2|V(H)|+d-D_- -D_0.

If H is nonempty, let C_H be its number of components and r_H=|E(H)|-|V(H)|+C_H its cycle rank. Then

    2r_H-2C_H=d-D_- -D_0.

Cycle rank is monotone under subgraphs: a spanning forest of H can be extended to a spanning tree of the connected graph G, and each edge outside that forest is still outside the extended tree. Therefore r_H<=r. Since C_H>=1,

    s=2r+2D_-+D_0
      >=2C_H+D_-+d
      >=2+D_-+d.                                            (4)

This is the decisive stronger obstruction. It avoids any enumeration or assumption that the extremal graph is a tree.

If s<2, (4) forces H empty. Then b=c=d=0, so (3) and (2) give s=2(a-w+1), an even integer. Thus s=1 is impossible. If s=0, a=w-1 must be even, so w is odd.

If s=2 and H is empty, (3) gives a=w, so w is even. If H is nonempty, (4) forces D_-=0 and d=0. Every low negative has degree three, so it has two zero neighbors; each mixed zero has exactly one low negative neighbor. Consequently c=2b. Substituting n=8w and (3) yields w=a+2b, even. This proves every stated obstruction.

In particular (4) provides a stability observation: if a BDF is within s vertices of the crude order bound and has any zero vertex or low negative, its negative degree deficit plus the number of pure zeros is at most s-2. At equality s=0 the support is all vertices, the graph is a tree, all negatives are high and all low positives are leaves. These conclusions concern every such BDF, not only the displayed witnesses.

## 3. Sharp witnesses for odd half-weights

The following rooted-tree notation makes the construction entirely explicit. A limb consists of a labeled root with at most two ordered children, each a limb; it is attached to a parent of prescribed label. A leaf has no child. Every limb is a simple tree: the children occupy disjoint vertex sets and are attached by one edge each. A local equation includes the parent label (use label 0 and no actual parent for the whole root). Thus checking a limb amounts to checking its root equation and the child limbs with the root label as their parent label.

Write L(a) for a leaf of label a, U(a,T) for a root with one child, and B(a,T,U) for a root with two children. Define the five-vertex limb

    J=B(-1,B(-1,L(1),L(1)),L(1)).

Its parent label is +1, root label -1, order 5 and weight 1. Its closed-neighborhood equations hold directly: the two negative vertices each see two positives and one negative (including their parent where appropriate), and every leaf sees a negative.

Recursively define J_0=J and

    J_{k+1}=B(-1,B(-1,L(1),L(1)),B(1,B(1,J,J),J_k)).

The root is -1 with parent +1. Every new negative vertex has one negative and two positive neighbors; every new internal positive vertex has one positive and two negative neighbors. The three inserted J-type limbs all have parent +1, and J_k satisfies the same interface by induction. Hence every equation holds. The recursion increases order by 16 and weight by 4, so J_k has order 16k+5 and weight 4k+1.

The full tree U(1,J_k) therefore has order 16k+6=8w-2 and weight 4k+2=2w for w=2k+1. It is connected, acyclic, and subcubic. The k=0 case is the known six-vertex double star.

For every greater admissible order n>=8w+1, stretch the root edge of U(1,J_k) by inserting three vertices of labels -1,0,+1 in that order. The original neighbor label at each old endpoint is unchanged and the three new degree-two closed-neighborhood sums vanish. The added weight is zero. The new zero vertex has a spare degree slot; attach a path of any desired number of zero vertices to it. This preserves all equations and permits every n>=8w+1. Thus the odd-weight cases are exhaustive.

## 4. Sharp witnesses for even half-weights

For w=2k+2 use a new negative center with one positive leaf and two mixed-zero neighbors. To each mixed zero attach the positive root of one of the odd trees U(1,J_0), U(1,J_k). In limb notation the full tree rooted at the new positive leaf is

    U(1,B(-1,U(0,U(1,J_0)),U(0,U(1,J_k)))).

The center has sum -1+1+0+0=0. Each mixed zero sees -1 and +1. Each formerly root positive receives only an extra zero neighbor. Every old equation and the new leaf equation hold. Its order is (6)+(16k+6)+4=16k+16=8w, and its weight is 2+(4k+2)=2w. Each mixed zero has degree two; attaching a zero path gives every larger order. All graphs constructed in Sections 3--4 are trees and so are bipartite.

These constructions cover exactly the admissible conditions. For the maximum at fixed n, q=floor((n+2)/8) is an upper bound on w. If q itself is forbidden and q>=1, then q-1 is always attainable: either it is zero or its order slack is at least eight, outside all exceptional cases. This proves the claimed formula for gamma_b, not merely a lower bound on witness weights.

## 5. Formal verification and relation to prior work

The companion [SubcubicExtremum104.lean](../sims/SubcubicExtremum104.lean) (exact blob 902243966310c9a41945267ef85efc05e5677c3a) was run locally with Lean 4.36.0-rc2, importing Std only. It checks all 14 named theorems with axiom dependencies contained in propext, Classical.choice and Quot.sound, no sorry, native_decide or extra axioms. The degree-deficit algebra, nonempty-H inequality, all parity/order exclusions, exact upper-bound conversion, and the complete unbounded limb constructions (including padding and attainability for every admissible n,w) are checked. The graph-to-count identities, cycle-rank monotonicity and ordinary tree interpretation of the limb grammar are the explicit analytic bridges above, not claimed to be separately formalized in a general graph library.

Xu--Sun--Li--Li, *On the balanced domination of graphs*, Czechoslovak Mathematical Journal 71 (2021), 933--946, [DOI](https://doi.org/10.21136/CMJ.2021.0055-20), already established weight parity (Proposition 3.1), d-balancedness at maximum degree two (Proposition 3.2), the double-star base (Proposition 3.3) and general degree/edge bounds (Theorems 2.2, 2.6). These are not new claims here. Their general bounds do not state the exact connected-subcubic spectrum above. A focused literature search on 10 December 2026 did not identify this spectrum, but this is scoped evidence only. The result complements the repository's [sharp leafless degree-two/three theorem](../../balanced-domination-layer-sums/im-results/sharp-degree23-bound-agent36.md): allowing leaves changes the extremal density from 1/11 to 1/4. It does not settle a new numbered original open question. Request independent review of the H inequality, exceptional parity, and constructive sharpness before any further status promotion.
