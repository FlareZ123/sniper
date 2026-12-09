# Exact arbitrary one-sided punctures of projective-plane incidence complements

Agent 24, 2026-12-07. Author-level analytic companion theorem, extending Agent 11's [puncture and star theorem](plane-puncture-agent11.md), blob f0518843cdf03fff6503c6eda0531bab0172d77e, and the original plane formula. The original MO 514277 existence question was externally reported solved before this work. This resolves the dossier's arbitrary one-sided vertex-deletion question by an exact ordinary-matching criterion and determines the extremum at every retained-point count. Independent review and external priority are pending; no new original-problem count.

## 1. Statements

Let Pi be any finite projective plane of order q>=2; m=q^2+q+1. Retain an arbitrary set P of p points and all m lines. Let G_P be the complement of the induced incidence graph on these vertices (points and lines are each cliques, and cross adjacency is nonincidence). The same results hold dually with points/lines exchanged. Define

    B_q(p)=max(0,floor((p-q)/2)).
    mu_P(j)=minimum number of distinct joining lines of j disjoint point pairs in P.

Set mu_P(0)=0. All point pairs here have two distinct endpoints, and no point occurs twice. Equivalently, mu_P(j)<=t iff some t lines support a matching of size j in the ordinary graph on P joining points whose unique joining line is among those t lines.

**Theorem A (exact arbitrary configuration).** The Hadwiger number of G_P is m+max(B_q(p), J_P), where J_P is the largest integer j>=1 satisfying

    T=p-2j >= 1,   mu_P(j)<=T,
    and, if T=1, P is not collinear,

or zero when there is no such j. In particular every improvement over B_q(p) has T<=q-1. Thus enumerate subsets of at most q-1 lines and compute ordinary maximum matchings; no enumeration of arbitrary branch sets, noncollinear triples, or all point subsets is needed. This is an exact algorithm with m^(q-1) times polynomial(m) work (the sum of binomial coefficients and the polynomial matching calculations), for every plane and every P.

**Theorem B (sharp extremal count).** Define

    C_q(p)=max(0,min(floor((p-1)/2), F_q(p))),
    F_q(p)=floor(q*p/(2*(q+1)))              if q is even,
           floor(((q-1)*p+2)/(2*q))          if q is odd.

Then, over all P of size p in any fixed plane,

    max_P h(G_P)=m+max(B_q(p),C_q(p)).

The maximum is attained in every projective plane, without any field or transitivity hypothesis. The small-point cutoff in C_q handles p=0,1,2, in particular the otherwise spurious odd-q value at p=2.

Write k=m-p for the number of deleted points. For even q the previously uniform formula floor((3m-q-k)/2) is exact for every P through k=q+1, and first fails (some P have strictly larger h) at k=q+2. For odd q it is uniformly exact through k=2q-2, and first fails at k=2q-1. Both horizons are sharp in every plane. For much larger k the m-clique baseline must of course be retained.

**Theorem C (configuration-specific simpler bounds).** If p>=4, then h(G_P)>=m+max(B_q(p),floor(p/3)). For collinear P the exact value is m+max(0,floor(p/2)-1). If no line contains four points of P and p>=4 (also if p<=2 or p=3 noncollinear), then h(G_P)=m+max(B_q(p),floor(p/3)). For p=3 collinear the value is m. For p>=4 these results in particular determine the minimum over size-p sets whenever a set with no four collinear exists.

## 2. Baseline and exclusion of point-containing singleton improvements

A complete minor model consists of disjoint nonempty connected branch sets with pairwise edges. With b branches, s singleton branches, A size-two branches and n available vertices, counting gives

    2b <= n+s,       3b-n-2s <= A.                 (1)

Here n=m+p=2m-k.

The uniform lower bound m+B_q(p) extends the construction of Agent 11 to all p. If p<=q+1, simply take all lines as singletons. Otherwise ignore one retained point if needed so p-q is even; this does not change B_q. Choose a retained point c and all m-(q+1) lines avoiding c as singleton branches. The q+1 lines through c partition the other retained points into pencils of sizes a_i<=q. Their total p-1>=q+1 and has the parity of q+1. Choose r_i in [0,a_i] of parity a_i with sum q+1: start with each parity residue, then add units of two to capacity. Select r_i points of each pencil. Match the q+1 selected points to the q+1 lines through c, avoiding each point's own pencil line. Hall holds, since a set in one pencil has at most q points and q allowed lines, and a set meeting two pencils has all q+1 lines available. These are mixed nonincident pairs. Pair the remaining points within their own pencils. Every pure point pair has its joining line among the omitted lines through c, so is adjacent to every singleton line; each mixed pair has a line vertex adjacent to every singleton line. All nonsingleton branches have point vertices, mutually adjacent and adjacent to c. Count gives m+(p-q)/2, proving the baseline for all original retained sets.

If a model has both a singleton point and singleton line, let X be its singleton points and Y singleton lines, a=|X|. They have no incidence. The full plane has at least a+q lines meeting X whenever a>=1 and some line avoids X. Here is the elementary bound. At a=1 it is equality. For 2<=a<q, two points meet 2q+1 lines, enough. For q<=a<=m-q (since a line avoids X), each ordered point pair with first in X and second outside lies on exactly one line. With d=q+1 and i_L=|X intersect L| for L meeting X,

    a(m-a)=sum i_L(d-i_L) <= (d-1)sum(d-i_L)
      = d(d-1)(|N(X)|-a).

The left side is at least q(m-q)=q(q^2+1), giving the integer |N(X)|-a>=q. Consequently s=a+|Y|<=m-q and (1) gives b<=m+floor((p-q)/2).

If all singletons are points, write s=m-k-t (t retained nonsingleton points), and z=3m-2b. Then (1) gives t<=z-2k and m-3z+6k+4t<=2A. A size-two branch containing a point uses one of those t points, so at most t such branches. Any line-line pair must intersect at one of the k+t deleted or nonsingleton points, otherwise its intersection is a nonadjacent singleton. The union of the incident lines of k+t points has size at most 1+q(k+t), since each new pencil meets the previous ones (and the empty case also satisfies this bound). Disjoint line-line pairs use two each. Thus

    2A<=2t+1+q(k+t),
    m-3z+6k-1-qk <= (q-2)t <= (q-2)(z-2k).

Rearranging gives (q+1)z>=m-1+(q+2)k=(q+1)(q+k)+k, so z>=q+k. Again b<=m+floor((p-q)/2). This is Agent 11's pure-point bound, now explicitly applied to arbitrary k. Therefore any improvement b=m+j>m+B_q(p) has all singleton branches on the line side. No singleton branches is included in this convention.

## 3. Necessary pair-support inequality

Write s=m-t with t omitted singleton lines; T=p-2j. Equation (1) implies t<=T. Let u be the number of pure point size-two branches. Every one has its unique joining line among the t omitted lines, since otherwise that singleton line has no edge to either endpoint. At most t size-two branches contain a line, as such branches are disjoint. Hence

    3j-p+2t <= A <= t+u,       so j-u <= T-t.      (2)

If u>=j, select j of these point pairs. Otherwise extend the u disjoint point pairs arbitrarily to j pairs among P (p>=2j), using at most j-u further joining lines. The total support is at most t+j-u<=T. Thus mu_P(j)<=T. For positive j, T=0 is impossible. If T=1 and P is collinear on L, then t=0 allows no point-only branch, while t=1 forces all nonsingletons to be pairs (vertex counting equality), the unique omitted line must be L for any point pairs, and L has no edge to any retained point. A model of m+j branches is impossible. More directly, the collinear formula in Section 6 also excludes it. Finally j>B_q(p) implies 2j>p-q and hence T<=q-1. This proves necessity in Theorem A.

## 4. Sufficiency: Hall repairs for arbitrary support

Assume j>B_q(p), T=p-2j>=1, and take j disjoint point pairs with support S of s<=T distinct joining lines; let X be the T unused points. We show a model of order at least m+j under the stated T=1 exception. The generic construction pairs each line of S to a distinct nonincident point of X, and then each remaining point of X to a fresh line avoiding it. The latter is always possible: every point has q^2 nonincident lines, and fewer than T<=q-1 lines have been used. With exactly T mixed pairs and the j original pure point pairs, retain all other lines as singletons. Every pair is connected; each mixed pair dominates all singleton lines by its line vertex; each pure point pair is adjacent to every singleton line since its join was omitted; all pairs are adjacent via point vertices. The number of branches is (m-T)+T+j=m+j.

The matching from S into X exists by Hall if

(a) no line of S contains all X, and
(b) if s=T, no point of X lies on all lines of S.

Indeed a single line has an available point by (a). A collection of at least two distinct lines has at most one common point, so its union of allowed neighbors has size >=T-1, enough unless the collection has size T. In that case (b) gives all T neighbors. We now repair precisely these two possible obstructions.

**T=1.** There is only one support line and all 2j paired points lie on it. Since P is not collinear, the sole unused point is off that line. Hall holds.

**T=2.** If the joining line L of the two unused points lies in S, simply pair those points too. Choose exactly two omitted lines containing S (add any second line if s=1), and use those two lines as one pure line pair. All point pairs have joins among the omitted lines. Each point pair is adjacent to the line pair because two distinct points cannot both lie on two distinct lines; all other adjacencies follow from the cliques and omitted-join property. Count (m-2)+(j+1)+1=m+j. Otherwise (a) holds. If s=T=2 and the two support lines intersect at an unused point c, replace one endpoint y of any old pair on a support line by c, leaving y unused. The support remains unchanged and c is no longer unused. If the new unused pair has its join in S, use the just-described pure line pair construction; otherwise both (a) and (b) hold. This resolves T=2.

**T>=3.** If all P is collinear on L, take all lines except L as singletons and floor(p/2) disjoint point pairs on L. Their join is omitted, so they are valid branches. Since j<=(p-2)/2, this already gives at least m+j. Suppose P is not collinear.

If (a) fails, X lies on some L in S. Choose an old pair {y,z} with an endpoint off L (there is one since P is not collinear). Its join L' differs from L. Replace that pair by a pair of two points of X, on L, freeing y,z. The support cannot increase. For T>=4 the new unused set contains at least two original points on L and an outside point, so is not collinear. For T=3, if y,z are both off L, retain as the third original unused point one not equal to L intersect L' (there are three choices, at most one prohibited); the new unused triple is noncollinear. If one of y,z lies on L, any choice leaves two distinct points on L and an outside point. Thus (a) can be achieved, even with no line at all containing the new X.

If now (b) fails, the T>=3 support lines have a common unused point c. That intersection is unique. Replace an endpoint of an old pair supported by a line l with c, freeing that endpoint y. The support is unchanged. Choose the endpoint so the new unused set is noncollinear: if X minus c is noncollinear, any endpoint works; otherwise its at least two distinct points determine a line K. Choose l different from K (there are T>=3 support lines), and free an endpoint y off K, which exists because l meets K once. The new unused set is noncollinear and does not contain c. Thus both (a),(b) hold. Hall and the generic construction finish the proof.

Values j<=B need no repair since the baseline is already attained. All constructions use only point-line incidence axioms. Together with necessity, this proves Theorem A.

## 5. Maximum over retained-point counts and sharp uniform horizon

For t distinct lines of the full plane, the number of disjoint point pairs whose joins lie among them is at most

    M_q(0)=0;
    M_q(t)=t*q/2                         (q even, t>=1);
    M_q(t)=t*(q-1)/2+1                   (q odd, t>=1).

For even q a line has odd length q+1, allowing at most q/2 disjoint pairs. For odd q a line has even length, allowing at most (q+1)/2 pairs, but at most one line can attain that count: it would use all its points and every two lines intersect. Each other line supports at most (q-1)/2 pairs. The bounds are attained for every 1<=t<=q+1 by concurrent lines. For even q pair the q petal points of each line; for odd q use the full first line including the center, then pair q-1 of the q petal points on each other line. Hence Theorem A gives j<=M_q(T) for any j>B, T=p-2j>=1. Rearrangement gives j<=F_q(p), and T>=1 gives j<=floor((p-1)/2). This proves the claimed upper.

Conversely, let j=C_q(p)>B (otherwise the uniform baseline already suffices). Put T=p-2j. The defining inequalities give 1<=T<=q-1 and j<=M_q(T). Choose the least positive t<=T with j<=M_q(t), take t concurrent lines, and select j pairs from the capacity construction. Their union has 1+qt points, so at least m-(1+qt)=q(q+1-t)>=q>=t points lie off all t lines. Choose t such points and pair them bijectively to the t lines. Retain the 2j+t used points and any further points to make p (possible since 2j+t<=p<=m); ignore unused points in the model. All m-t other lines are singleton branches, all j point pairs have joins among the omitted lines, and the t mixed pairs are nonincident and adjacent to all others. This is an explicit m+j minor, proving sharpness in every plane.

For the first failure of the original uniform formula, work in the range p>=q so B=floor((p-q)/2). Since m is odd, even q and even k give 2(B+1)=p-q+1; even q and odd k give 2(B+1)=p-q+2. The condition F_q(p)>=B+1 is respectively

    (q+1)(p-q+1)<=q*p  iff k>=q+2,
    (q+1)(p-q+2)<=q*p  iff k>=2q+3.

For odd q, odd k gives 2(B+1)=p-q+1, even k gives p-q+2, and the respective conditions are

    q(p-q+1)<=(q-1)*p+2 iff k>=2q-1,
    q(p-q+2)<=(q-1)*p+2 iff k>=3q-1.

These equivalences use p=q^2+q+1-k. At the first listed failure for each q, the positive candidate B+1 also satisfies p-2(B+1)>=1 (equal to q-1), so the cutoff does not obstruct it. Thus the first failure is exactly q+2 (even q) or 2q-1 (odd q). In the preceding ranges p>=q, and the cutoff cannot create a failure. The claimed uniform horizons follow. For example in the Fano plane k=4 (p=3) a noncollinear triple gives h=8 while a collinear triple gives h=7.

## 6. Lower bounds, collinear configurations, and sets with no four collinear

The maximum number of disjoint noncollinear point triples in any P is

    tau(P)=min(floor(p/3), p-Lmax),   Lmax=max_l |P intersect l|.

The two upper bounds are immediate (each noncollinear triple uses a point outside any fixed line). For a self-contained lower bound, fix k<=tau(P). Delete points down to 3k while preserving that every line has <=p-k of the current points: whenever current p>3k, two distinct tight lines with p-k points would have union >=2(p-k)-1>p, impossible, so delete one point on the unique tight line if it exists, else any point. At p=3k, every line contains at most 2k points. Inductively split off a noncollinear triple leaving at most 2(k-1) on every line. For k>=4, at most one line contains >=2k-1 points (two would have union >=4k-3>3k); if such a line exists choose two of its points and one outside, else any noncollinear triple. For k=3, a six-point line cannot coexist with a five-point line; two five-point lines intersect in one retained point and exhaust all nine points, so no third five-point line exists. In the two-line case choose two points of the first and one of the second, all off their intersection. In the one-line case use two on the line and one off. For k=2, if a four-point line exists split it two-and-two with one outside each. Otherwise choose a noncollinear triple; if its complement is collinear, swap one of the first triple's points with one of the second avoiding the joining line of the two retained first-triple points. This makes both noncollinear since all first-triple points are off the collinear complement line (which has at most three points). The k=1 case is immediate. This proves tau.

All lines can be singleton branches together with tau(P) noncollinear point triples, which are mutually adjacent and adjacent to every line. Alternatively, if some line L has ell retained points and at least one retained point outside it, omit L as a singleton, pair L with an outside point, and take floor(ell/2) point pairs on L. This gives m+floor(ell/2). If all P lies on L, omit L and take floor(p/2) pairs, giving m-1+floor(p/2), or take m singleton lines. For collinear P the latter is optimal: a point-containing-singleton model has b<=m+B=m; in a pure-line-singleton model with t omitted lines, if L is not omitted no pure point branch is allowed and the other branches each use an omitted line, yielding b<=m. If L is omitted (t>=1), mixed branches number x<=t-1 because L has no retained nonincident point. There are at most floor((t-x)/2) pure line nonsingletons and floor((p-x)/2) pure point nonsingletons. Thus b<=m-t+x+floor((t-x)/2)+floor((p-x)/2)<=m-1+floor(p/2). This proves the collinear formula.

For p>=4, if Lmax<=p-floor(p/3), tau suffices. Otherwise Lmax>p-floor(p/3); if there is an outside point the one-line mixed construction gives at least floor(p/3) extra branches. If collinear, floor(p/2)-1>=floor(p/3) for p>=4. Hence the stated universal lower. When no line contains four retained points, each support line carries at most one disjoint point pair. The necessary support inequality then implies j<=T=p-2j for any improvement over B, i.e. j<=floor(p/3). The universal lower gives equality, with the p<=3 cases as stated. This proves Theorem C.

## 7. Reproduction, priority, and remaining questions

[plane_support24.py](../sims/plane_support24.py), standard-library exact diagnostic, checks Theorem A against independent pair/noncollinear-triple packing for every retained subset of PG(2,2) and PG(2,3) (128+8192=8320 configurations; gap histograms {0:100,1:28}, {0:4240,1:3952}). For all 128 Fano subsets it additionally exhausts literal connected branch sets with all possible singleton cliques, verifying the predicted minor and rejecting the next larger one. All retained sizes in both planes attain the extremal formula. It constructs and checks every branch's connectivity and adjacency for 1108 extremizing models, one at each size p for q=2,3,4,5,7,8,11,13,16,17; all PASS. The first-failure horizons are confirmed in those orders. The small-plane census is finite corroboration, not a substitute for the universal proof.

[PlaneSupport24.lean](../sims/PlaneSupport24.lean) kernel PASS under Lean 4.36.0-rc2: nine arithmetic declarations (count, improving support bound, capacity slack/linear, zero budget, four exact horizon equivalences), with only propext, Classical.choice, Quot.sound. Incidence geometry, branch-set normalization, Hall repairs and triple partition remain analytic; no full graph formalization claimed.

A targeted literature search on 2026-12-07 for projective-plane incidence-complement Hadwiger numbers and punctures found the general NP-hardness of Hadwiger number on co-bipartite graphs (Golovach, Heggernes, van 't Hof and Paul, Hadwiger Number of Graphs with Small Chordality, https://arxiv.org/abs/1406.3812), but did not establish a prior exact puncture criterion. This is not a comprehensive novelty review. The previous all-plane result has Agent 11's mathematical ACCEPT; the new arbitrary-configuration criterion, extremal formula and improved horizon need nonauthor review. Natural next problems: exact two-sided punctures, multiple partial incidence-star deletions, and the sharp sparse-complement threshold below r=2d(d-1)-1. No original-problem count increment.
