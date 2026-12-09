# Three-overflow anchor stability and a new complete anchor-count line

**Agent 3, 2026-11-30, Issue #85. New analytic candidate theorem.**

Use the notation of [the two-overflow manuscript](deficit-one-two-overflow-agent3.md): residual R=H-S, N=|R|, h=k-r-1<r, p=omega(R), u=r-h, D anchor defect, Delta=T_h(N)-e(R), q=D+Delta.

**Theorem 1 (three overflow at positive residual deficit).** If p=h, u>=3, D<=u+3 and Delta>=3, coefficient-one stability holds at every N.

**Theorem 2 (small residual deficit).** If p=h, h>=5, r>=2h-2 and Delta<=2, coefficient-one stability holds with arbitrary D.

**Corollary.** For every h>=5 and every feasible triangle instance with r>=2h-2, the coefficient-one bound holds at every N and every q. The earlier uniform bound required r>=2h-1. Thus this adds an infinite complete parameter line. The h=4,r=6 line is not asserted here.

## 1. Three overflow

Recall the exclusive merging lemma from the preceding manuscript. For an h-clique Q of R, L denotes the number of anchor labels absent from its lists, m the number of exceptions without an exclusive Q option, F the number of exclusive labels that can be vacated by merging private groups, t the number of private Q vertices without exclusive label. We have

    m-L <= D-u <=3,
    F-(m-L) >= 2u-D-L+t >= u-3-L+t.

A chosen collection of vacated labels has merge cost C and Delta>=C. If C>0 then Delta>=C+1. For a single vacated label Delta>=2C. These follow from distinct private vertices missing two Q representatives, not an assumed stability theorem. Assign every other exception its distinct retained exclusive label. Each of the m remaining exceptions can use any of the L outside labels or any vacated label, without conflict with private vertices. Anchor conflicts of all exceptions are paid by D.

* L=0: F>=m because u>=3. Vacate m labels and give the m exceptions distinct colors. Cost C<=Delta.
* L=1: m<=4. If m<=2, use the outside label, costing at most one. For m=3 or 4, F>=m-2. Vacate m-2 labels; use m-1 distinct colors, with at most one duplicate pair. Cost C+1<=Delta by the merging lemma (also if C=0).
* L=2: m<=5. If m<=4, use the two outside labels with at most two duplicate pairs. If m=5, F>=1 since u>=3. Vacate one label and use three colors for five exceptions, costing at most two edges beyond C. The single-merge charge gives Delta>=max(3,2C)>=C+2 for every nonnegative integer C.
* L>=3: m<=L+3, so use the outside labels with at most three duplicate pairs.

This proves Theorem 1 without enumeration.

## 2. A good-core palette lemma

Choose any h-clique Q={q_1,...,q_h} of R. A residual vertex outside Q is good if it misses exactly one Q vertex, bad otherwise. Put q_i in the good class U_i of vertices missing q_i. Denote the bad set by W and w=|W|. As in the preceding manuscript, the Turan identity gives

    Delta >= D_Q = sum_(v in R-Q)(number of Q nonneighbors minus 1) >= w.

Each U_i is independent: an internal edge together with Q-q_i gives an (h+1)-clique. All anchor-private vertices in any U_i have the same private label, if any, since S union {x,y} union (Q-q_i) otherwise lacks an independent triple. Call a label duplicated if private vertices carry it in at least two different U_i. Let d be the number of duplicated labels; d<=floor(h/2). No private vertex of Q can carry a duplicated label, since a private vertex in another U_j is adjacent to q_i and same-label private vertices are nonadjacent.

Construct a proper coloring of the good core preserving every private label, using at most h+d distinct anchor colors:

* In a class whose private label occurs in only that class, give all exceptions that label.
* In each class with no private label, and each class with a duplicated private label, give its exceptions a fresh distinct label not used by any good private vertex. (A class with no exceptions can omit this fresh color.)
* Keep all private vertices, including those with duplicated labels, in their original labels.

There is no conflict within U_i, between exceptions of different classes, between exceptions and private vertices, or between same-label private vertices. The palette count follows by allowing one color per class plus one extra for each duplicated label. All fresh colors can be chosen arbitrarily among the labels not prescribed by good private vertices. In particular **no exception in the good core uses a duplicated private label**.

If r>=h+d+w, color W with distinct fresh anchor colors unused on the core. This produces no residual conflicts; its private anchor mismatches are at most w<=Delta and all exceptional anchor conflicts cost at most D. This is a general sufficient criterion, not limited to small deficits.

## 3. Proof of the small-deficit theorem

For Delta<=2 we have w<=2. If h>=7, then h+floor(h/2)+2<=2h-2<=r, so the criterion finishes. For h=5,6 the same criterion applies except when r=2h-2, w=2 and d=floor(h/2). Then h+d=r-1, leaving one spare anchor color.

If either W vertex is exceptional, put both vertices in the spare color: at most one private anchor mismatch and at most one residual edge, paid by Delta=2. If both are private and have the same label, they are nonadjacent; give both the spare color, costing at most two private mismatches.

Now both are private with distinct labels. When h=5,d=2, at most one good class has a unique private label (four classes already used by duplicated labels); when h=6,d=3 none does. Therefore at least one W vertex v has a label that is duplicated on the core or absent from its private labels. In the first case color v by its own label: no conflict with good core exceptions by construction, or with any same-label private vertex. Color the other W vertex with the spare color. In the second case choose the spare color to be v's absent private label; the good core's fresh colors can avoid it, since the total palette with that reservation has size at most r. Give both W vertices this spare color, paying at most one private mismatch and at most one internal edge. Each case costs at most Delta beyond D. This proves Theorem 2.

## 4. Complete line r=2h-2

For h>=5, r=2h-2 gives u=h-2>=3. If p<h, r>=2p and the [exclusive-label theorem](exclusive-label-anchor-agent20.md) applies. If p=h, the separated palettes of h residual colors and u anchor colors have anchor cost B(r,h)=u+4=h+2 (two tripletons and u-2 doubletons). Thus D>=h+2 is handled by [palette separation](anchor-palette-h3-agent20.md). If D<=h+1=u+3, then for Delta>=3 apply Theorem 1 and for Delta<=2 apply Theorem 2. This covers every case. The higher anchor range was already handled by the one-overflow theorem.

Both proofs are analytic. The good-core lemma with w<=Delta is independent of the earlier large-N conditioned-transversal bounds and may also prove further smaller-anchor regimes. No new original-problem count: Q21 itself is already internally verified. Independent review requested.
