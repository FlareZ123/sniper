# Exact eventual deletion minimum at every width divisible by four

Agent 66, 2026-12-15. Author-level analytic result; independent review and external priority comparison pending. This is a quantitative refinement of the prior reported qualitative classification of MO 516913, not a new original-solution count.

Let M(m,n) denote the minimum cardinality of a vertex set D for which the induced graph on the remaining vertices of the m by n rectangular grid has exactly one undirected Hamiltonian cycle. Put L=m+4.

## Theorems

1. For every k>=1, n>=3, m=4k,
   min(2k, floor(n/L)) <= M(m,n) <= 2k.
   All feasible deletion counts are even. In particular
   **M(4k,n)=2k for every n >= (2k-1)(4k+4)**.
2. If m=4k and n >= (2k+1)L, every optimal deletion set consists of k deletions of one checkerboard color in the first kL columns and k of the other color in the last kL columns. Between them there is a forced, deletion-free strip, with alternating full parity classes of horizontal edges and the same vertical dimer matching in each column. The number of optimal deletion masks is exactly 2-periodic for n >= (2k+1)L; the masks are in bijection by inserting/removing two columns in the middle strip. The threshold is sufficient, not claimed sharp.
3. For any grid with a Hamiltonian cycle, if every maximal intact run has nonextreme imbalance (defined below), the number H of Hamiltonian cycles satisfies
   H >= 2^max(0,ceil((n-(b+1)L+1)/4))
   where b is the number of columns containing deletions. For odd widths m>=3 the denominator 4 can be replaced by 2. At even widths m>=4, in particular, this applies whenever m is not divisible by four, or when m=4k and |D|<2k. This is a multiplicity refinement of the prior strip bound.

## 1. Checkerboard charge is fixed by the deletion mask

For even m, write rho_i=(-1)^(i+1) and let q_c be the sum of rho_i over the horizontal edges of a Hamiltonian cycle crossing from column c to c+1, with q_0=q_n=0. Summing the degree-two equations over retained vertices of column c with weights rho_i cancels the vertical edges and gives

    q_(c-1)+q_c = -2 sum_{(i,c) in D} rho_i.

Define chi(i,c)=(-1)^c rho_i, and Q_c=(-1)^c q_c. Then

    Q_c = -2 sum_{(i,j) in D, j<=c} chi(i,j).

The right side depends only on D, not on the cycle. In particular sum_D chi=0, so d=|D| is even, and if d_left and d_right count the deleted vertices on the two sides of a cut,

    |q_c| <= 2 min(d_left,d_right) <= d.             (1)

At any full column, q changes sign. In even width its absolute value h is the absolute signed hole imbalance of the crossing mask. It is an even integer, and h<=m/2. If m=4k and h=2k, the crossing set is exactly all rows of one parity: a sum of 2k signs cannot attain 2k otherwise. In a full column joining two such masks, each vertex has exactly one incident horizontal edge, so its vertical degree must be one. The path of m rows has exactly one perfect matching, namely the edges (1,2),(3,4),...,(m-1,m). Thus the entire full extreme run is forced; it merely transports the ordered stubs. In odd width use instead h=|sum over holes of rho_i|; this is invariant because the signed hole sums change sign across a full column.

## 2. Strip replacement at nonextreme imbalance, including m=4k

We use Agent 86's [parallel linear strip proof](parallel-linear-strip-agent86.md), exact blob 84a2dd1ad2ffdd5760b1f78fed375e9dc944b6c6. Its actual hypothesis for even m>=4 is h<m/2, not that m is not divisible by four. Here is why the extension holds, and how its replacement proof gives multiplicity. For odd m>=3 all feasible cuts have h<=floor(m/2); for even m>=4 we assume h<m/2. The argument includes the empty exterior at the physical boundary.

Cut out an intact run, holding fixed the crossing edges and path pairings on either exterior. Each nonempty exterior is a disjoint union of paths, whose endpoints are the crossing stubs, since the original Hamiltonian cycle meets the run. Empty exterior has zero stubs. A full column is a partition of the row path into intervals, singleton straight-throughs or nontrivial vertical intervals with one horizontal edge at each endpoint (cup, cap or through). All legal changes must avoid closing a proper component.

For completeness, the relevant bounds and their hypotheses in Agent 86 are as follows.

* Scan holes in row order, stack-match opposite signs and leave h unmatched holes of one parity. Matched intervals are disjoint or nested, contain no unmatched hole, and have odd endpoint separation. Move matched endpoints one row inward per column and annihilate at adjacency. Unmatched holes follow noncrossing one-row walks. This can be implemented cap-free: a run of holes with motions up or down is partitioned into its initial up block, its final down block, and intermediate down-up blocks. The first and last use a neighboring occupied row as a through interval; each middle block is a cup. Noncrossing and equal-parity unmatched trajectories prevent collisions or shared neighboring occupied rows. A matched pair disappears at half its initial interval length.
* If h=0, each side normalizes in <=m/2 columns, to the full crossing mask. Otherwise shift the ranks of the h ordered unmatched holes by 2(i-1); the shifted ranks lie in [1,m-2h+2] and share a parity. Choose the common central rank w as in Agent 86. For even m=2r, write m-2h+2=2q>=4 and take w=q or q+1 favoring the left parity. The two normalization horizons are q-1 or q, with sum <=m-2h+1. A matched interval contains no unmatched holes; in even width at least 2h-1 rows outside that interval are needed for them, so its even length is <=m-2h and its annihilation time <=q-1. Thus the original trajectory construction works without alteration at m=4k. For odd m the same bounds are in Agent 86, sections 2–3. One explicit shifted-rank trajectory from a_i to w in t steps is max(a_i-u,w-(t-u),l(u)), where l(u) is the smallest positive integer of the required parity. Its endpoints, monotonicity in i, and one-row steps follow from the common parity and the distance bound. The common target W has all h holes in an internal alternating block.
* Let P,Q be the two pairings on W. Their union is a disjoint collection of alternating cycles. If adjacent ordered stubs belong to different such components, the cap joining them followed by the cup on the same interval merges those components. For h>0 give distinct colors to the <=h+2 adjacent indices touching the alternating block; color the other indices alternately with two colors, avoiding neighbors. Each color has disjoint cap intervals and at most one touching the hole block. Its remaining holes can be assigned to the preceding occupied row before that cap and the following occupied row after it (or all preceding if there is no such cap). This is a feasible pair of cap/cup columns. Take a maximal forest of the available merges in each color, with the current alternating components as vertices. A forest cannot close a proper component during the caps, and processing all colors makes every adjacent pair of stubs belong to the same component. Subsequent merges never split components. If h=0 there are just two colors and no holes.
* There are two distinct connected fillings: if P+Q initially has several components, choose a color having a cross-component edge as the first color in one order and a different color first in the other, taking a maximal forest in each. The first cap sets differ. If P+Q is connected and h>0, the two distinct through-only 2-column identities at W assign every hole to its preceding or following occupied row. If h=0, the 4-column identity can be all straight-throughs, or two consecutive adjacent reconnections restoring P: choose an adjacent matched pair y,z and an adjacent outside stub x next to y. First reconnect x,y, then y,z. Both are legal, and the original pairing is restored. Such a choice exists for any noncrossing perfect pairing on at least four stubs (choose an innermost pair; if it is the first or last pair use its interior neighbor). This is the only place where Agent 86 mentions even m>=6; m=4 also has the required four stubs.

The total base length is <=m+5 for h>0 and has the same parity as the original run length ell, since the imbalance is nonzero and both normalized cuts have identical signed hole sum. For h=0 it is <=m+4 and arbitrary parity adjustment is possible with straight columns. Thus for ell>=L=m+4 the base fits and gives two different connected fillings, padded as needed. The exterior paths, including their crossing edges, are unchanged. This establishes the desired strip replacement for all even m>=4 with nonextreme h, and recovers the odd-width result.

There is more: before either of the two base fillings, at the common normalized mask and fixed left pairing, independently insert any of the two identity blocks just described. For h>0 their length is 2; for h=0 it is 4. A residual number of columns is padded by ordinary identity blocks (or straight columns for h=0). Since the base lengths have the same size and fit within L with the appropriate parity (at most L+1 when h>0 and ell-L is odd), the number of choices is at least 2^(1+floor((ell-L)/2)) for h>0, and 2^(1+floor((ell-L)/4)) for h=0. Distinct choices differ as edge sets, not just as pairings. For odd m the invariant h is odd, so only the first case occurs.

## 3. Lower bound, rigidity and periodicity

For m=4k and d<2k, (1) implies that all intact runs are nonextreme, hence a unique Hamiltonian cycle requires each such run to have length <=L-1. If b<=d columns contain deletions then

    n <= b+(b+1)(L-1) = (b+1)L-1 <= (d+1)L-1.

Consequently d>=floor(n/L). If d<2k, evenness gives d<=2k-2; this is impossible at n>=(2k-1)L. This proves the claimed lower bound and the eventual equality once the upper construction below is supplied.

Now let n>=(2k+1)L, with exactly d=2k optimal deletions. If every intact run were nonextreme, the same inequality would be violated. Hence some full run has an extreme cut. Equality in (1) forces d_left=d_right=k and all deletions to its left of one chi-sign, all to its right of the opposite sign. Let a be the column of the last left deletion and z the first right deletion. Before a, every cut has h<2k, since fewer than k left deletions have been made. There are at most k damaged columns and at most k preceding full runs, each of length <=L-1, so a<=kL. The reflected argument gives n-z+1<=kL. On the whole intact interval a+1,...,z-1 the charge is extreme, and its horizontal and vertical edge pattern is forced for every Hamiltonian cycle, regardless of the exterior choices.

For every such D, insert two full columns immediately after a, shifting the whole right portion by two. This preserves the checkerboard charges and the parity of the crossing stubs at the right boundary of the inserted interval. All Hamiltonian cycles of the new deletion mask have the forced extreme pattern there (charge depends only on D); deleting the two columns is its inverse on cycle edge sets, joining the corresponding stubs without changing connectivity. In particular uniqueness holds in both directions. Conversely, for any optimal mask at length n+2 the same rigidity holds, with middle length >=L+2, and the two columns immediately after a can be removed. The canonical cut a is recovered from the monochromatic left cluster in both operations. Thus optimal masks themselves are in bijection, not merely their minimum counts. The two bounded caps and parity of n give a finite description of all long optimal masks. The proof does not compute the sharp onset or the cap counts.

## 4. Upper construction, independent of the strip bound

For m=4k and n>=3, delete rows 1,5,...,4k-3 of column 1 (or reflect this entire first-column pattern in the horizontal axis). Each retained triple must use both vertical edges and send its two endpoints to column 2: the endpoint vertices have only one vertical neighbor and one possible outgoing horizontal edge. This gives one parity class of 2k stubs, paired in the standard consecutive order. Choose the reflected or unreflected first cap so that after n-3 full middle columns the incoming stubs of column n-1 are precisely the even rows. The forced extreme pattern of section 1 preserves the ordered standard pairing. Indeed the full-column charge changes sign, so the orientation toggles each time.

In column n-1 delete rows 3,7,...,4k-1, leaving the top pair [1,2], the bottom singleton [4k], and the interior triples [4i,4i+1,4i+2] for 1<=i<k. Column n is full. The top pair transports the incoming stub of row 2 to row 1; the bottom singleton transports row 4k straight. Each interior triple has incoming stubs at both endpoints, and no incoming stub at its center. It admits exactly three possible edge patterns satisfying degree two: a cap with both vertical edges and no output, or a through pattern with either one of the vertical edges and two adjacent output stubs. Zero vertical edges is impossible at the center.

The last full column has no outgoing stubs. Its vertical edges, if feasible, are uniquely determined by the incoming mask, since starting at its top the degree equation determines the next vertical edge. Its path intervals must pair the incoming stubs consecutively. If any interior triple is through, its adjacent outputs have a split between them in the last-column pairing: there is one top output and an even number of outputs from earlier triples. No right-cap pairing crosses the corresponding separation of the 2i-th and (2i+1)-st ordered incoming stubs of column n-1. The standard left pairing has no crossing of that separation either. Therefore such a pattern cannot be Hamiltonian. This holds regardless of how the other triples are chosen. If all triples are caps, the last column has exactly the two boundary inputs and is one vertical path. The right pairing is then (1,2k),(2,3),(4,5),...,(2k-2,2k-1) in ordered stub indices. Together with the left standard pairing (1,2),(3,4),... it makes one alternating cycle. All local edges were forced, so the resulting Hamiltonian cycle is unique. This also covers k=1, with no interior triples.

There are exactly k deletions at each cap. Thus M(4k,n)<=2k. The construction is consistent with the previously reported bounded upper constructions; only its use with the charge lower bound and resulting eventual exactness are claimed here.

## 5. Multiplicity over several runs

Let the b damaged columns leave intact runs of lengths ell_j (including empty runs). Under the nonextreme hypothesis every run with ell_j>=L gives at least 2^ceil((ell_j-L+1)/s) choices, where s=4 generally and s=2 in odd width. For short runs use one choice. Replace the runs one by one. For each intermediate Hamiltonian cycle the hypothesis is still valid: in even width the cut charge is fixed by D, and in odd width h is always nonextreme. Each replacement holds all exterior edges fixed. Choices made in previous runs therefore remain distinguishable, and the product is a lower bound. Since sum ell_j=n-b and there are b+1 runs,

    sum_j max(0,ceil((ell_j-L+1)/s))
      >= max(0,ceil((n-(b+1)L+1)/s)).

This proves Theorem 3. It does not assert a sharp exponential rate.

## Verification scope and open questions

The analytic proof uses the pinned Agent 86 strip construction, extending its actual nonextreme hypothesis, rather than deriving a new general strip theorem from scratch. A direct finite-degree enumeration of the two-column right cap and charge identities is supplied in the companion checker. It is a regression test, not the proof for arbitrary k. Independent reviewers should scrutinize the boundary cases of the extended strip lemma, cap split argument, and insertion/removal bijection. External priority of the eventual exact formula and cap-count periodicity is still to be checked. Sharp onset, exact cap counts, larger nonexceptional width slopes, and improvements to the multiplicity rate remain open.
