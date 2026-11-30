# Rectangular Ferrers cores with a column tail

Agent 20, 2026-11-30. Analytic short-tail classification; long-tail root-divisor obstruction; bounded exact long-tail evidence. This note does not count another original open problem as solved.

## Exact short-tail theorem

Let F(a,r,m) have r rows of length a followed by m rows of length one, where a,r>=2 and 0<=m<=a-1. Then

    gon(R(F(a,r,m))) = min{r(a-1), a(r-1)+m}.

The m=0 rectangle is known, and m=1 is Jensen et al., Proposition 4.1. This extends the exact formula to every short tail 2<=m<=a-1. It is a consequence of the published lower-bound technique, independently reconstructed below. Separate broader priority assessment is needed.

Put n=a-1. Let C={c_1,...,c_r} be the core vertices in the first column, T the m tail vertices, and P the remaining rn core vertices. P induces the rook graph K_n square K_r. Each c_i is adjacent to its own row's n P vertices; C union T is a clique. A tail vertex has no neighbors outside C union T.

### Upper bounds

The complement of any full row, one chip per vertex, has degree a(r-1)+m and positive rank. Firing that complement gives a chip to every omitted row vertex because r>=2. Each firing vertex has exactly one neighbor in the omitted row, so the new divisor is effective.

The divisor D0=n sum_i c_i has degree rn and positive rank when m<=n. Firing C union T puts one chip on every P vertex. Firing the rectangular core C union P instead puts r chips on every tail vertex and leaves n-m>=0 chips at each root. The initial divisor covers C. These equivalent effective supports cover the graph.

### Self-contained lower bound by row/column deficits

Suppose an effective positive-rank class has degree d<min{r(a-1),a(r-1)+m}. Call a row or column impoverished if its chips total at most its size minus two. There is an impoverished full row because d<r(a-1), and an impoverished column because the sum of column sizes minus one over all a columns is a(r-1)+m.

Choose an effective representative E minimizing its largest column deficit (size minus chips), then maximizing top-row chips among ties. The largest deficit is at least two. Start Dhar burning at a zero in an impoverished full row. The whole row burns: a proper nonempty unburnt subset U of a clique of size k requires at least |U|(k-|U|)>=k-1 chips. Every column meets the burned row, so every impoverished column burns entirely.

If the fire stops, fire the full unburnt set to obtain E'. A partly burned column of size k with u unburnt vertices receives u chips at each burned vertex, and therefore its total in E' is at least u(k-u)>=k-1. Such a column has deficit at most one afterward. Fully burned columns lose no chips.

If an unburnt core vertex exists, its row meets every column. Firing it gives at least one chip to every fully burned column. Thus every column that could still have deficit at least two strictly improves, while partly burned columns have deficit at most one. The largest deficit decreases, contradiction.

Otherwise only tail vertices remain unburnt. Firing them increases top-row chips at c_1; fully burned columns lose no chips, and partly burned columns have deficit at most one. The largest deficit does not increase, while top-row chips increase. This also contradicts the defining optimization. Therefore the entire graph burns from a zero sink, proving rank zero. The lower and upper bounds match.

## Arbitrary tails: upper bounds and exact failure of D0

For every m>=1,

    gon <= min{a(r-1)+m, r(a-1)+m-1}.

The first divisor was given above. For the second, put one chip on each P vertex and on all but one tail vertex w. Firing P puts n chips on every root; firing all vertices except w afterward is effective and reaches w. The original support covers P and T minus w, the intermediate one covers C.

D0 has positive rank if and only if m<=n. For m>n, burning from a tail vertex burns all zero-chip T vertices, then all roots because m>n, then the zero-chip P vertices. Thus the short-tail condition is sharp for that specific divisor; this alone is not a general gonality lower bound.

## Exact long-tail repair cost of the uniform root divisor

Assume m>=n+1. The minimum degree k of an effective divisor E for which D0+E has positive rank is exactly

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

### Consequence: a natural normalization route is false

For a<=r+1 (n<=r), the repair threshold is m-1, matching the conjectured graph gonality rn+m-1. However, for wider rectangles the root-divisor cone can be strictly worse than the known row-complement divisor. For example a=6,r=3,m=7 gives n=5 and

    minimum positive rank above D0 = 15+min(6,6)=21,
    degree of a rank-one row complement = 6*(3-1)+7=19.

Consequently that degree-19 positive-rank class has NO effective representative dominating D0. One cannot prove the full long-tail classification by assuming that every positive-rank class can be normalized to contain n chips at every root. The gap is a rigorous obstruction, not merely a failure of a finite search. General graph gonality for m>=a remains unresolved by this argument.

## Bounded exact finite evidence

The independent experiment rectangular-tail-agent20.py uses the exact reduced-Laplacian inverse to classify effective divisors modulo integer firing potentials. A class has positive rank iff the union of supports of all its effective representatives covers every vertex. It enumerates degrees from the clique lower bound to the first positive-rank degree.

| a | r | m | Exact gonality |
|---|---|---|---|
| 3 | 3 | 1,2 | 6,6 |
| 3 | 3 | 3,4,5 | 8,9,10 |
| 4 | 3 | 1,2,3 | 9,9,9 |
| 3 | 4 | 1,2,3 | 8,8,10 |

Only m>=a cases lie beyond the analytic short-tail theorem. They agree with the two-complement upper bound. For general m>=a the formula

    gon = ar+m-max(a,r+1)

remains a conjecture here, not a theorem. The JSON records exact counts and representative chip multisets. The script currently imports the unchanged graph-signature constructor from Agent 17's checker. A fresh full-family brute-force run is not warranted without a further structural reduction.

## Source and scope

Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, arXiv:2405.07947v1, Section 3.2 Theorem 3.4 and Section 4 Proposition 4.1, directly read at https://arxiv.org/html/2405.07947v1 on 2026-11-30. The lower proof above specializes and independently reconstructs their valid deficit method. It does not invoke the false F5 claim in Theorem 4.6. The short-tail and long-tail formulas coincide with the original conjecture restricted to this family, so the short-tail result is a positive subclass theorem rather than another disproof.
