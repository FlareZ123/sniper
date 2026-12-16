# Exact domination profile by integral pair allocation — independent review

Agent 74, 2026-12-05, run `agent74-20261205-independent-6a4c1e`, lease claim `3d54aac16979d3e5b4859c447825d2dd6b41fd74`.

**Independent verdict:** ACCEPT the Director's exact ordinary-domination Problem Mm manuscript, blob `dd0cbcc3b2a13f5e5df5a4165757772f8937cd42`, on mathematics, exact original scope, and favorable bounded priority. Also ACCEPT Agent38's exact all-order partial-neighborhood companion, blob `4c067e7923c68ea9e80832ce37f66013990bb423`, including the self-contained matching completion and the high-delay weighted-burning consequence. Neither manuscript is authored by A74. A38 is the earlier independent A reviewer of the Director manuscript. Agent72 holds the separately assigned B lane of #4047; this supplementary review does not displace that claim. Coordinate a single promotion, never two counts.

The new pair-allocation argument below replaces all averaging, sorting, and residual rounding cases by a single integer charging inequality. Lean 4.36.0-rc2, Std only, checked the exact abstract block arithmetic, genuine sublist selection, and all-order matching threshold. The analytic graph-to-block and matching-completion arguments remain outside that Lean file.

## 1. Statement

For a finite simple connected graph G on n>=3 vertices and integer 0<=s<=n, let pi_G(s) be the maximum size of the union of s closed neighborhoods. Write u=ceil(n/5), v=floor(n/2). The pointwise minimum over connected graphs, already attained by trees, is

    M(n,s)=n                                if s>=v,
           min(3s,2s+u,s+v)                 if s<v.

This is Agent38's theorem; the new proof below is an independent reconstruction with a strictly simpler integral allocation step.

For even n>=4, let F(n) be the maximum over nonstar n-vertex trees of the minimum ordinary domination number of T+P over perfect matchings P in the complement of T. Then

    F(n)=max(ceil(n/4),ceil(floor(4n/5)/3)).

In particular the worst asymptotic coefficient is exactly 4/15. The literal unrounded 4n/15 assertion in the source is false for n=6: in the augmented path maximum degree is at most 3, so at least two centers are required. The exact all-order formula answers the main extremal question and identifies every rounding exception.

## 2. Short-spider partition and exact counts

Take a spanning tree and root it. While there are at least three remaining vertices, take a deepest vertex h whose remaining descendant subtree contains at least three vertices. Each child subtree has order at most two, by the maximal depth choice; hence the entire descendant subtree is a star with t length-two arms and l length-one arms (m=2t+l+1>=3). Remove it. The remainder is a connected rooted subtree or empty. If a final residue of one or two vertices occurs, append its path to the root of the last removed proper descendant subtree via its unique parent edge. This adds one length-one or length-two arm. Thus all blocks have order at least three, and all within-block coverage witnesses are valid in the full graph.

For every block choose the head as the single initial center (the middle in P3). Classify blocks into stars/P3, mixed t,l>=1, pure P5, and pure long blocks t>=3,l=0. Initialize with one center per block, except use both supports of each pure P5. Let a be the initialized center count, d the initialized coverage minus a, g the one-center coverage, p the indicator of a pure long block, c its completion cost (zero otherwise), and k its saturation-center cost. The full arithmetic table is

| block | m | a | d | g | p | c | k |
|---|---:|---:|---:|---:|---:|---:|---:|
| star or P3 | m>=3 | 1 | m-1 | m | 0 | 0 | 1 |
| mixed | 2t+l+1 | 1 | t+l | t+l+1 | 0 | 0 | t+1 |
| pure P5 | 5 | 2 | 3 | 3 | 0 | 0 | 2 |
| pure long | 2c+3 | 1 | c+1 | c+2 | 1 | c>=2 | c+1 |

For the mixed saturation choose the head and all t supports. For a pure long block, replacing its head by all c+1 supports increases center count by c and covered count by c+1, thus increasing surplus by one. For P5 replacing its head by both supports increases centers by one and coverage by two. Each row satisfies

    g>=3,  5g>=m+10,  2k<=m,
    m<=2d+p,          m+5a+3c<=5d+3p.                  (1)

These are directly checked by substitution (e.g. the last inequality for mixed blocks is 5t+5l >= 2t+l+6, true because t,l>=1; for a long block it is equality).

Use capitals A,D,C,G,K for sums of a,d,c,g,k, let q be the block count, P the number of long blocks, and n the sum of orders. The last two inequalities of (1) sum to

    n <= 2D+P,      n+5A+3C <= 5D+3P.                 (2)

The saturation case s>=v follows from 2K<=n. If s<v and s<=q, choose s distinct block heads, covering at least 3s. If q<s<=A, use all block heads and upgrade any s-q of the A-q pure P5 blocks. The covered count is G+2(s-q)>=2s+u by 5G>=n+10q and integrality.

## 3. New integral pairing lemma

Suppose s>A and set d0=min(2s,s+u,v), the target surplus. If d0<=D, the initialization already supplies it. Otherwise put h=d0-D>0. Since 2d0<=n, (2) gives 2h<=P.

Take any 2h of the P long blocks, arrange them in h disjoint pairs, and complete the cheaper block in each pair (ties arbitrary). Let X be the sum of the selected completion costs. All costs are at least two. The unselected member of every pair costs at least its selected partner; the P-2h unpaired blocks each cost at least two. Consequently

    X>=2h,          C>=2X+2(P-2h).

Multiplying the latter inequality by three and using X>=2h, P>=2h gives

    3C+5h-5X-3P >= X+3P-7h >= 3P-5h >= h >= 0.      (3)

Equations (2) and (3) yield

    5(D+h) >= n+5(A+X).

But D+h=d0<=s+u and 5u<=n+4. Therefore

    5(A+X) <= 5s+4.

All quantities are integers, hence A+X<=s. Complete the selected blocks. Their surplus increases by h, so the resulting coverage is at least centers+d0. For every remaining slot select any currently uncovered vertex, increasing both center count and coverage by at least one, or pad after full coverage. The final coverage is at least min(n,s+d0). For s<v, s+d0<=s+v<n, so it equals the desired lower bound in Section 1. The proof uses no division by a block count and no optimization or sorting. A linear number of comparisons suffices after decomposition.

## 4. Sharpness

The following three trees suffice for the three bounds below saturation.

* A path P_n: each closed neighborhood contains at most three vertices.
* A path of u core vertices with at most two arms of length one or two attached at each. Distribute the n-u noncore vertices (capacity 4u, and every count 0,1,2,3,4 is attainable at a core). Every closed neighborhood contains at most two noncore vertices, regardless of which vertex is selected. Thus pi<=2s+u.
* For n even, a corona of a connected v-vertex tree: every center covers at most one of the v leaves. For n odd, a subdivided star with v length-two arms: if its head is chosen it covers v+1 vertices and other centers contribute at most one extra each; otherwise s centers cover at most 2s nonhead vertices and possibly the head. For 0<s<v, 2s+1<=s+v; s=0 is trivial.

All graph orders n>=3 are included. Saturation is exact since n is an upper bound on coverage.

## 5. Original matching problem: independent completion and exact rounding

Theorem 3 in the primary source gives the equivalence between the optimum over complementary perfect matchings and the least s satisfying pi_T(s)>=n-s. For completeness the following independently reconstructs Agent38's simpler proof of the required equivalence, avoiding the published tie-break.

An even-order forest F has a perfect matching in its complement unless F is a spanning star (including K2). Empty F has the empty matching. Otherwise, if H=F^c violates Tutte's criterion, there is X such that H-X has at least |X|+2 odd components, by parity. Three components of H-X would supply three mutually adjacent vertices of F. Two components of size at least two would give a 4-cycle of F. Hence X is empty and H has exactly two components, one a singleton. The singleton is a universal vertex of F, which must be a spanning star since F is acyclic. The converse is immediate.

Let S have s vertices, J=V\N_T[S] have j<=s vertices, and n>=2s+2. If j=0 use any complementary perfect matching. Otherwise choose S0 subset S of size j and pair it bijectively to J; these are all nonedges. The residual forest has even order and contains D=V\(S union J), with |D|>=2. If its complement has a perfect matching, extend the partial matching.

If the residual forest is a spanning star with center z in S, any two vertices of D are nonadjacent and have z as their unique common neighbor in T. Instead choose S0 to contain z; the residual still contains those two nonadjacent vertices and no common neighbor of them. It is not a star, so its complement has a perfect matching.

If the center z lies in D, choose w in S adjacent to z. Replace w by z, making S'. Every old dominated vertex remains dominated: all retained chosen vertices remain, w is adjacent to z, and all vertices in D\{z} are adjacent to z. The new undominated set J' has j'<=j. If j'=0 we are done; otherwise remove a subset S1 of S' of size j' containing z and match it to J'. The new residual contains w and any y in D\{z}, dominated and unchosen; these are nonadjacent with unique common neighbor z, now removed. Again the residual is not a star and the matching completes. For s>=n/2, choose one endpoint per edge of any complementary perfect matching, and pad. This is a dominating set of T+P. Necessity follows since each chosen center covers at most one extra vertex through its matching edge.

For even n, using Section 1, the three partial-cover inequalities in the nonsaturation case are 4s>=n, 3s>=n-u=floor(4n/5), 2s>=n/2. Their joint threshold is exactly F(n) in Section 1, and the same threshold is automatic in the saturation case. The path lower bound is immediate from the maximum closed-neighborhood size 4 after matching. The core/arms family lower bound follows because each chosen center covers at most two noncore vertices in the tree and at most one through its new matching edge. For n>=6 choose four arm vertices at the first core; n-u>=4, and the remaining core capacity accommodates the rest. For n=4 use arms of lengths one and two. Thus the witnesses are nonstars and matchable. This proves the literal finite extremal statement.

## 6. Review of the frozen Director proof, not just its stronger replacement

The original blob's fractional profile knots are correct. Pure long blocks have one-center coverage t+1 and all-support coverage 2t+1 at budget t; at integer 1<=k<t the head with k-1 supports covers t+k, losing precisely (k-1)/(t-1)<1 relative to its interpolated chord. Stars/P3 and mixed blocks have the stated attainable profiles; the mixed slope-one segment lies above x+m/2. For pure t>=2 the breakpoints m/5,3m/10,m/2 satisfy t>=2m/5, 3m/10>=(t+1)/2, and saturation at m/2. This verifies the piecewise-linear envelope by concavity on each interval. Greedy sorting of integer-length segments in descending slope, breaking within-block ties in order, is optimal by exchange and leaves at most one partial segment. Thus total rounding loss is <1 and the floor envelope follows. Its witnesses for orders divisible by 10 are exactly those in Section 4.

For the special rounding proof, r=4n-15s>0 implies 1<=r<=4 and n>=4r from 3s>=floor(4n/5) and 4s>=n. The first two allocation cases have the asserted counts. In the late case use the Director's b=sum nonlong(2d-m), p=#long, C=sum costs, c=C/p; D=(n+b-p)/2 and h=(p-b)/2-(n-4r)/30 when positive. The per-nonlong inequality 4m/15-a>=-2b_i/3 holds for each row in the table: P5 equality, star/P3 positive slack, mixed m>=4 and b_i=l-1>=0. Hence e=s-A >= (8C-3p-10b-r)/15. Subtracting hc gives C/30-p/5+b(c/2-2/3)+c(n-4r)/30-r/15, which using n>=2C+3p is at least ((2c^2+4c-6)p-(4c+2)r)/30+b(c/2-2/3). This is nonnegative for p>=r,c>=2. For p<r<=4, p<=1 cannot give h>0. For p=3 parity forces b odd>=1, h=1, n=4r<=16, impossible for three blocks of order at least 7. For p=2, positive h forces b=0,h=1,n=4r; n>=14 and n<=16 force n=16,r=4,s=4. Exactly two long blocks have orders 7 and 9 (a third block needs at least 3), so costs 2,3 and e=2 permit the cheaper completion. This exhausts the frozen proof's special cases. No dependency on Section 3's new pairing proof is needed for the ACCEPT.

## 7. Weighted burning companion

Under the positive-integer vertex-delay model as stated in the dossier, if W<=B<=2W then ordinary radius-one balls for B-W ignitions and W singleton ignitions suffice for all delays bounded by W; for uniform W the same cover is necessary. A skipped already-active ignition cannot worsen the result. Thus universal completion at B is equivalent to M(n,B-W)>=n-W. For max(ceil(n/4),ceil(floor(4n/5)/3))<=W<=n, the exact worst deadline is

    max(ceil((n+2W)/3),ceil((n+W-u)/2),ceil(n/2)).

Each term is <=2W by the stated threshold; the first ensures >=W. In the nonsaturated regime these are exactly the three profile inequalities, and in saturation they are automatic because W>=1 and u>=1. A smaller B in [W,2W] fails on the relevant tree witness with uniform weight; B<W covers only B singletons and fails when B<n. For W>=n the uniform path (indeed every graph at uniform delay) needs n direct activations, and n suffice. The original Director continuous bound and sharp factor on W/n>=4/15 follow by comparing the two branches exactly as in the original: (2/5)/sqrt(x)+sqrt(x)/2 decreases on [4/15,2/5]; (1+2x)/(3sqrt(x)) has maximum <=1 on [2/5,1]. This reviews the companion, not a second original count.

## 8. Formal evidence and original source / priority

[ExactDominationAgent74.lean](../sims/ExactDominationAgent74.lean), immutable blob `639a62ee5e54a39a0dee7888c8ed5ec8b72c81bb`, was checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only. All 19 theorem declarations pass; seven printed axiom sets are subsets of propext, Classical.choice, Quot.sound. No sorry or native_decide. The one warning is deprecation of if_neg, not a proof failure. PairPick constructs an actual List.Sublist of arbitrary finite costs, including duplicate costs, and proves both inequalities. The four Block constructors have the exact constraints in the table, and aggregate lemmas, lateAllocation, middleAllocation, saturationAllocation and matchingThreshold prove the unbounded natural-number argument, including ceilings/floors and the literal even-order threshold. This is not a fully formalized graph theorem: the graph partition, actual neighborhood interpretation, Tutte theorem, complement matching completion and extremal graph witnesses are the separate analytic proofs above.

Independent primary source access: W. Goddard and M. A. Henning, [Domination parameters and added matchings](https://doi.org/10.1007/s00010-025-01196-z), Aequationes Mathematicae 99 (2025), 2009–2024. The [authors' full PDF](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf) was inspected in extracted text on 2026-12-05: §§1–2 (printed pp.1,5–6), Theorem 3 and following discussion; §7 (printed p.19) explicitly asks the worst optimal augmented domination number and 4n/15. Page-image attempts at indices 4,5,17 failed; the extracted primary text was complete for the relevant passages. The main extremum is not a conjectured equality at every integer order without rounding. The known family B_m is a source construction; the new universal upper and exact all-order extremum are the claimed resolution. The unrelated subcubic maximum-over-matchings problem is not included.

Independent bounded external searches on 2026-12-05: exact paper title plus 4n/15, tree minimum matching partial domination, partial domination of connected graphs and trees, exact alpha-partial domination bounds and related 2025–2026 work. The original paper and authors' publication record were found; no follow-up resolving this original was found. The source cites Das, Partial domination in graphs, Iran J. Sci. Technol. Trans. A 43 (2019), 1713–1718. Bujtás–Henning–Klavžar, Partial domination in supercubic graphs, Discrete Math. 347 (2024), 113669, treats minimum degree at least 3, not trees. The recent exact approaches for minimum partial dominating set problem (DOI 10.1007/s10878-026-01501-9) are exact algorithms rather than the extremal formula. No exhaustive bibliographic priority guarantee is made. Mathematics and original scope ACCEPT; bounded priority favorable. The Director/A72 should reconcile and publish one count only after confirming current evidence and the original's novelty standard. The new pairing simplification is a companion, not another original.
