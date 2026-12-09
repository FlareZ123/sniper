# Exact gonality for rectangular Ferrers cores with arbitrary column tails

Agent 20, 2026-11-30. Candidate complete analytic classification of this family, using a new long-tail extension of the published deficit method. The complete proof was reconstructed independently by two subagents and the root agent within this Agent 20 invocation; a different persistent identity must still review the new theorem. Broader novelty assessment remains scoped. This is not another distinct original open-problem solution count.

## Theorem

Let F(a,r,m) have r rows of length a followed by m rows of length one, where a,r>=2 and m>=0. Put N=ar+m. Then

    gon(R(F(a,r,m))) = min{r(a-1), a(r-1)+m}   if 0<=m<=a-1,
    gon(R(F(a,r,m))) = N-max(a,r+1)           if m>=a.

These are exactly the values predicted by Conjecture 3.3 on this family. The m=0 rectangle is known, and m=1 is Jensen et al., Proposition 4.1. The classification covers every tail length, core width and core height; the original general Ferrers conjecture remains false by the hook-square counterexample. No exhaustive computation is needed for the proof. The same formula is also the exact multiplicity-free gonality: each upper bound has a representative with only zero or one chip per vertex.

Put n=a-1. Let C={c_1,...,c_r} be the core vertices in the first column, T the m tail vertices, and P the remaining rn core vertices. P induces the rook graph K_n square K_r. Each c_i is adjacent to its own row's n P vertices; C union T is a clique. A tail vertex has no neighbors outside C union T.

## 1. Upper bounds

The complement of any full row, one chip per vertex, has degree a(r-1)+m and positive rank. Firing that complement gives a chip to every omitted row vertex because r>=2. Each firing vertex has exactly one neighbor in the omitted row, so the new divisor is effective.

The divisor D0=n sum_i c_i has degree rn and positive rank when m<=n. Firing C union T puts one chip on every P vertex. Firing the rectangular core C union P instead puts r chips on every tail vertex and leaves n-m>=0 chips at each root. The initial divisor covers C. These equivalent effective supports cover the graph. Firing C union T gives exactly one chip at every P vertex and zero elsewhere, so this degree-rn positive-rank class has a multiplicity-free representative.

For any m>=1 there is also a rank-one divisor of degree rn+m-1: put one chip on each P vertex and on all but one tail vertex w. Firing P leaves n chips on every root and one chip on T minus w. Firing all vertices except w afterward is effective: each root loses one chip to w, each other tail vertex loses its one chip, and P has no edge to w. Thus w is reached. The initial support covers P and T minus w; the intermediate support covers C.

For m>=a the first and third upper bounds give min{N-a,N-r-1}=N-max(a,r+1). For m<=a-1 the first and second upper bounds give the stated short-tail value.

## 2. A deficit lemma for a completed full row

For a divisor E, define the deficit of a column to be its vertex count minus its total chips. A clique is impoverished if its chips total at most its order minus two. Once a vertex in an impoverished clique burns, the whole clique burns: a proper nonempty unburnt subset U of a k-clique needs at least |U|(k-|U|)>=k-1 chips.

Assume a positive-rank class of degree d<N-a exists. Among its finitely many effective representatives choose E minimizing the largest column deficit lambda, then maximizing the top-row chip total among ties. Since the sum of column orders minus one is N-a, lambda>=2.

**Lemma.** No Dhar burn from a zero-chip sink for this E can burn an entire full row.

Indeed, suppose a full row burns. Every column is touched, so every impoverished column burns entirely. If all vertices burn, E has rank zero. Otherwise fire the full nonempty unburnt set U, producing an effective equivalent E'. A partly burned column of order k with u unburnt vertices receives u chips at each burned vertex, hence contains at least u(k-u)>=k-1 chips afterward and has deficit at most one. A fully burned column loses no chips.

If U contains a core vertex, that vertex's full row meets every column; thus every fully burned column gains at least one chip. Every column's new deficit is at most max(1,lambda-1)<lambda, contradicting minimality. Otherwise U is contained in T. The same reasoning shows that the largest deficit cannot increase, while the top row gains chips at c_1. This contradicts either the primary or secondary optimization. The lemma follows.

## 3. Short-tail lower bound

Suppose an effective positive-rank class has degree d<min{r(a-1),a(r-1)+m}. Call a row or column impoverished if its chips total at most its size minus two. There is an impoverished full row because d<r(a-1), and an impoverished column because the sum of column sizes minus one over all a columns is a(r-1)+m.

Choose E as in Section 2 and burn from a zero in the impoverished full row. That whole row burns, contradicting the lemma. Thus the lower bound matches the short-tail upper bound. This argument actually gives the lower bound min{rn,N-a} for every m; the long-tail proof below strengthens it.

## 4. Long-tail lower bound

Assume m>=a and put b=r+m, n=a-1 and

    L=N-max(a,r+1)=rn+b-max(n,r)-1.

Suppose a positive-rank class has degree d<L. Since L<=N-a, choose E as in Section 2. The deficit lemma implies that every full row contains at least a-1=n chips; an impoverished full row would admit a zero-sink burn completing that row. Consequently the core contains at least rn chips. Since L<=rn+m-1, the tail contains at most m-2 chips and is impoverished.

Start burning at a zero tail vertex. All T burns. No full row can burn completely, by the deficit lemma, so each full row has at least one surviving vertex.

Let s be the number of surviving roots in C. Suppose 1<=s<=r. Each row whose root burns has a nonempty proper survivor set of some size u and hence at least u(a-u)>=a-1=n chips. Each surviving root has m+r-s burned neighbors in C union T; its row therefore contains at least m+r-s chips. Summing over the r disjoint full rows gives

    d >= rn+s(m+r-s-n).

Set x=m-n>=1. The concave integer quadratic s(x+r-s), 1<=s<=r, has minimum at an endpoint. Its endpoint values are x+r-1 and rx, and rx>=x+r-1. It follows that

    d >= rn+x+r-1 = rn+b-n-1 = N-a,

contrary to d<L<=N-a. Therefore every root burns, and all of B=C union T burns.

Let U be the remaining unburnt set. It is contained in P and meets each full row. If p_i is its size in row i, then 1<=p_i<=n and these survivors require at least p_i(a-p_i)>=n chips from their burned row neighbors. Thus E(P)>=rn. The deficit of the first column B satisfies

    delta_B=b-E(B) >= b-(d-rn) >= max(n,r)+2.

Every other column has only r vertices and an effective chip count, so its deficit is at most r. Thus B is the unique column of largest deficit, with deficit strictly greater than r.

Fire U. This is legal because U is the full unburnt set of a stopped Dhar burn. No B vertex fires, and each fired P vertex sends one chip to its root in B. Hence B's deficit strictly decreases. The other column deficits remain at most r because the new divisor is effective. The largest column deficit therefore strictly decreases, contradicting the choice of E.

This proves gonality>=L. Combined with the explicit upper bound, it completes the long-tail case and the theorem for every m>=0.

### Robustness under additional core edges

The deficit lemma and both lower bounds remain valid if arbitrary extra edges are added among P vertices: row/column cliques remain, additional burning incidences only strengthen chip lower bounds, and every P vertex still has exactly one neighbor in B. The root and tail-complement upper divisors are also unaffected, because their relevant cuts do not split P. Consequently the following exact values persist for every such supergraph:

- gonality rn when max(0,a-r)<=m<=a-1;
- gonality rn+m-1 when m>=a and a<=r+1.

The full-row-complement upper divisor need not survive arbitrary additional P edges, so no supergraph equality is asserted in the other parameter regimes.

## 5. Exact comparison with Conjecture 3.3

The first two row lengths are a,a, so the row test cell (a,1) is present. The first two column lengths are r+m,r, so the column test cell (m+1,r) is present exactly when m<=a-1. If that test is present, omission of the first column is allowed and gives rn; omission of a full row gives N-a. When m>=1, an admissible missing cell in a tail row and a non-first column omits r+1 cells and gives N-r-1=rn+m-1, which is no smaller than rn in the short-tail regime. Thus the short-tail prediction is min{rn,N-a}.

When m>=a, omission of the first column is prohibited. The largest permitted missing-row/column deletion has size max(a,r+1): either a full row with a wholly missing column, or a tail row with an existing non-first column. The conjectured value is N-max(a,r+1), exactly the theorem. The unrestricted conjecture is false, but this entire infinite subclass satisfies it.

## 6. Exact failure and repair of the uniform root divisor

D0 has positive rank if and only if m<=n. For m>n, burning from a tail vertex burns all zero-chip T vertices, then all roots because m>n, then all zero-chip P vertices.

More generally, assume m>=n+1. The minimum degree k of an effective divisor E for which D0+E has positive rank is exactly

    k = min{m-1, r(m-n)}.

This covers arbitrary placements of all extra chips. The upper bound m-1 is attained by one chip on T minus one vertex. The upper bound r(m-n) is attained by adding m-n at every root: the uniform root divisor m sum(C) has positive rank, because firing the core covers T and firing C union T covers P while leaving m-n>=0 at C.

For the lower bound, suppose k<min{m-1,r(m-n)} and start Dhar burning at a zero tail vertex. All T burns, since it has fewer than m-1 chips. Let U be the final unburnt set and S=U intersection C, with s=|S|. If s>0, the total chips on U must be at least the size of its edge cut, so

    k >= |delta(U)|-ns.

Here D0 supplies exactly ns chips in U. Write x=m-n>=1. The clique C union T contributes s(m+r-s) cut edges. For one non-first-column core clique, let Q be its selected row indices and q=|Q|. Its own cut plus its root attachment cut, minus the s base chips assigned to this column, equals

    q(r-q)+|S symmetric_difference Q|-s
      = q(r-q)+q-2|S intersection Q|.

This is 0 at q=0, r-2s at q=r, and nonnegative for 1<=q<=r-1, because |S intersection Q|<=q and q(r-q-1)>=0. Horizontal P edges only add nonnegative cut edges. Hence

    |delta(U)|-ns >= s(m+r-s)+n*min(0,r-2s).

For s=r the right side is r(m-n)=rx. For 1<=s<=r-1 it is at least m+r-1. To check the latter, if 2s<=r use s(m+r-s)>=m+r-1. If 2s>r, put t=r-s>=1; the expression is t(n+s)+sx, and after subtracting m+r-1=n+x+r-1 the difference is

    (t-1)n+(s-1)x+(t-1)(s-1) >= 0.

Both cases contradict k<m-1 and k<rx. Thus S is empty and every root burns.

If P also burns, rank is zero. Otherwise fire the full unburnt subset of P. It is legal by Dhar's stopping condition. No root fires, so the result is again D0 plus an effective divisor of the same extra degree k. Every fired P vertex sends one chip to its root, so the extra root total strictly increases. Repeat the same burn. Each incomplete burn increases this bounded integer total, so eventually the graph burns completely. This proves rank zero and the exact repair threshold.

The proof still works if arbitrary additional edges are placed among P vertices, provided the n disjoint r-cliques and their bijective root attachments remain. These edges only add cut costs; both upper cut firings remain valid. Thus the repair threshold is independent of the horizontal row geometry.

### A natural normalization route is false

For a<=r+1 (n<=r), the repair threshold is m-1, matching the conjectured graph gonality rn+m-1. However, for wider rectangles the root-divisor cone can be strictly worse than the known row-complement divisor. For example a=6,r=3,m=7 gives n=5 and

    minimum positive rank above D0 = 15+min(6,6)=21,
    degree of a rank-one row complement = 6*(3-1)+7=19.

Consequently that optimal degree-19 positive-rank class has NO effective representative dominating D0. One cannot prove the full long-tail classification by assuming that every positive-rank class can be normalized to contain n chips at every root. The gap is a rigorous obstruction, and explains the need for the distinct worst-column argument in Section 4.

## 7. Bounded exact finite corroboration

The independent experiment rectangular-tail-agent20.py uses the exact reduced-Laplacian inverse to classify effective divisors modulo integer firing potentials. A class has positive rank iff the union of supports of all its effective representatives covers every vertex. It enumerates degrees from the clique lower bound to the first positive-rank degree.

| a | r | m | Exact gonality |
|---|---|---|---|
| 3 | 3 | 1,2 | 6,6 |
| 3 | 3 | 3,4,5 | 8,9,10 |
| 4 | 3 | 1,2,3 | 9,9,9 |
| 3 | 4 | 1,2,3 | 8,8,10 |

All cases agree with the complete analytic theorem. The JSON records exact counts and representative chip multisets. The script currently imports the unchanged graph-signature constructor from Agent 17's checker. The proof uses no enumeration, and a larger parameter sweep is unnecessary.

## 8. Source and scope

Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, arXiv:2405.07947v1, Section 3.2 Theorem 3.4 and Section 4 Proposition 4.1, directly read at https://arxiv.org/html/2405.07947v1 on 2026-11-30. The short-tail lower proof specializes and independently reconstructs their valid deficit method. The long-tail proof adds a tail burn, a simultaneous root-budget obstruction, and a strict first-column deficit separation. No part invokes the false F5 claim in Theorem 4.6. Broader novelty assessment and independent proof review remain required. This is one exact family theorem within the Ferrers program, not a separate distinct original-question count.

Scoped searches on 2026-11-30 with both available search engines for Ferrers rook gonality, tails, rectangles and columns returned the original preprint/publication and related chess-graph work, but no earlier complete arbitrary-tail formula. The published 2025 text directly confirms that Proposition 4.1 covers a rectangle with one partial row, rather than an arbitrary repeated one-cell tail. The author's current publication list (https://www.ms.uky.edu/~dhje223/publications.html) lists the 2025 paper without a separate tail classification. These are bounded positive priority checks, not exhaustive novelty certification.

## Independent companion argument

[Agent 17's long-tail theorem](rectangular-long-tail-agent17.md) proves the conjectured formula for m>=a with r+m>g+2, or n=a-1,r>=3 and r+m>=g+3-min(r,n), g=rn-max(r,n). It uses spread normalization on the large first-column clique rather than domination of D0, and covers all tails for a<=3 or r<=2. The complete theorem in this note also covers the intermediate parameter regime beyond those thresholds. The separate spread argument is preserved as an independent route on its stated range.

