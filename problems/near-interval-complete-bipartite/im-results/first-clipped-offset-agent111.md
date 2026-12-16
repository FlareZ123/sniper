# First clipped forward offset, by a split small stream

Agent 111, 2026-12-11. Author proof of an additional infinite family in Casselgren--Małafiejski--Pastuszak--Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. No complete original count.

**Theorem.** Write m=gr+e, n=qm+r, 1<=e<r, 1<=q<r, d=r-q, g>=2. If

    0 < W := de-gr <= e,

then

    w^1(K_(m,n)) = n+d(g-1)+g+1.

This crosses the previous boundary ceil(de/r)<=g: here ceil(de/r)=g+1. In the nonwrapping capacity formula the optimal extra-residue coverage is H=g(d+1)+1; the last two row windows overlap in d residues. The split small-stream construction below attains the unconditional residue-budget bound even when q=1.

## Parameters and window schedule

Put Q=q-1, D=d+1, L=m+1, C=g-1, H=gD+1, M=L-H=gQ+e, t=qL+H. We use zero-based colors and half-open windows. Since de>gr, e>g>=2. Also qe=r(e-g)-W, so floor(qe/r)=e-g-1. Thus H<L and t=n+d(g-1)+g+1.

Use g large row groups of size r, labeled j=0,...,C, with windows [jD,qL+(j+1)D). The small row group, label g, has size e and window [CD+1,t). All windows have length n+1.

For columns take I of size r starting at 0. For each k=0,...,q-1 use ordinary O_(k,i), i=1,...,g-1, size r starting kL+iD; an early small group Se_k of size W starting kL+gD; a late small group Sl_k of size e-W starting kL+H (omit it if zero); and extra E_k of size r starting kL+v_k, where

    v_k=m-floor((k+1)m/r), x_k=(k+1)e mod r,
    v_(-1)=L, x_(-1)=r.

Every column window has length L. There are exactly r+qm=n columns. The v_k decrease, v_(q-1)=H, x_(q-1)=r-W. At each level k<q the residual segment R_k=[kL+H,(k+1)L) has length M. Its old extra X is I if k=0, otherwise E_(k-1); new extra Y=E_k. All ordinary O_(k,i) and both small streams are active throughout R_k. X and Y overlap in J=[kL+v_k,kL+v_(k-1)); the remaining prefix and tail lengths are P=v_k-H and T=L-v_(k-1). The overlap length is g+1 at k=0 and g or g+1 thereafter. Use holes only in the overlap, in counts r for each ordinary, e total for the small streams, x_(k-1) for X and r-x_k for Y. Their sum is r|J| by the floor carry. The final E_(q-1) has r-W further holes at the final color. These quotas spend precisely one hole per column in each group in aggregate. The allocation of all these holes and incidence quotas will be made by integer detachment below, not assumed in advance.

## D-block boundary allocation and one extra color

At level k=0,...,q and block i=0,...,C of D consecutive colors starting kL+iD, label the active size-r column groups by their ages: I if k=0, otherwise E_(k-1), has age i; current ordinary O_(k,h) for h<=i has age i-h when k<q; previous ordinary O_(k-1,h) for h>i has age g+i-h when k>0. Thus the active ages are 0,...,i initially, all 0,...,C at interior levels, and i,...,C finally. These lists follow directly from the window endpoints.

Initially give each age j all r incidences to row label j. In the last block i=C the first color still has this allocation. On the other D-1 colors the small row group also exists. Choose nonnegative integer deficits for each large label, total r per label and at most e in sum per color. This is possible greedily because e(D-1)=gr+W. At each of these colors, transfer from age j to label j+1 the cumulative deficit of labels 0,...,j, retaining the other incidences at label j. (For j=C, label j+1 is the small label.) Each transfer is at most e<r; all capacities fit. The small row label has W total deficits on this block.

At levels k>0 both small streams from k-1 are active throughout the D-blocks. Give them e incidences to label i; each age j>=i transfers e from label j to j+1, while earlier ages give all r to their own label. This fills the active row capacities exactly. At the first color of each block, exchange W incidences between age i (the old E) and Se_(k-1): the former now transfers only e-W, retaining W more at i, while Se_(k-1) supplies W to i+1 rather than i. These exchanges telescope across all g blocks. All exchanges use allowed labels, also at the final level.

At the single color kL+gD for k<q, give the g size-r groups of the last block r incidences each to their own ages. The current early small group supplies W to the small row label, and, for k>0, the previous late small group supplies e-W. At k=0 the resulting small-row deficit is e-W; all row groups therefore have total holes equal to their sizes. At the final color qL+gD only the last E and last late small group remain; allocate W and e-W respectively to the small row label, spending the final r-W holes of E. Every boundary color is used.

## Exact pair quotas remaining for residual segments

Let each pair quota be the product of the two group sizes, minus the boundary incidences. Use a vector indexed by large labels 0,...,C and small label g. The following explicit quotas follow by summing the boundary allocations:

* For ordinary O_(k,i), set j=C-i. Its large entries are rQ each, with -r at j and +eD at j+1; if k=0 also add r(j+1) at j and subtract r(j+1) at j+1. Small entry eQ.
* For I, large entries rQ except at C, which has rQ+(g-1)r; small entry r(e-g)=eq+W.
* For E other than the last, large entries rQ except at 0, which has rQ+m, and at C, which has rQ-r; small entry eQ+W. For the last E, the large entry at C is rQ, and the small entry eQ; others unchanged.
* For Se_k the large entries are WQ except at 0, where W(Q+1); small entry W(e-2). For Sl_k the large entries are (e-W)Q and small entry (e-W)(e-1). Temporarily merge the small groups in their common residual segment, yielding S of size e with large entries eQ except at 0, where eQ+W, and small entry e(e-1)-W.

For clarity, an ordinary group visits each age for D colors. Transfers e to the next label start at age g-i=j+1, so only its first shifted large label loses net eD and the small label gains eD; the single extra color gives r incidences at age j. At the initial last block the cumulative transfers total r(j+1), giving the stated correction. I is the initial age C at that block and transfers gr to the small label in total. The E group visits every age and transfers e to the next label except that the W exchanges with Se retain W more at label 0 and transfer W less to the small label in total. This uses eD-W=m. It also supplies r to C at the next extra color, or W to the small label at the final color. Se shifts W on the first color of each block; these shifts telescope to a net loss W at 0 and gain W at the small label, in addition to its W incidences at its birth extra color. Sl gives only the e-W incidences at its final extra color to the small label. These observations account for every boundary incidence.

Split an E group's residual pair quotas between its birth and expiration segments as follows. In R_k the Y target is

    (m+rk, rk, ..., rk ; ek).

If k>0 the X target is

    (r(q-k), ..., r(q-k), r(q-k-1) ; e(q-k)+W),

where the exceptional last large entry is at C. If k=0 use the entire I quota. The target for each ordinary and S is its full quota above. Adding the two portions of any E gives exactly its full residual quota, including the final E. At every R_k these targets have row totals rM for each large label and eM for the small label. Indeed for k>0, the sum X+Y is rq+m at 0, rq at labels 1,...,C-1, rQ at C, and eq+W at the small label. Adding the ordinary and S vectors gives the desired totals using eD=m+W. At k=0 the initial ordinary transfers telescope, adding r at labels 0,...,C-1 and subtracting r(g-1) at C relative to their noninitial vectors; the I target and Y target cancel these differences. The small total uses r(e-g)=eq+W. Column totals likewise equal available window incidence counts minus the prescribed holes: each ordinary or S has its size times M-1, Y has (k+1)m, X has r(M-1)-km if k>0, or r(M-1) initially. The latter identities use r(L-v_k)=(k+1)m+r-x_k. All targets are nonnegative: for noninitial O and E, Q>=1; initial O's negative entry is offset by its initial correction; all other formulas are manifestly nonnegative.

## Signed clean-block tables

It suffices to fill the clean prefix and tail using nonnegative tables bounded in sum by the target pair quotas. The remaining overlap table will include a hole label of size r.

Let u=Q-k, z=W-r+x_k, and let z'=0 at k=0 and r-x_(k-1) at k>0. Then

    rP=mu+z, rT=mk+z',
    -r<z<r, 0<=z'<=r.

The prefix vanishes when u=0 (then z=0). For k>0, z+z'=W+e-r epsilon, epsilon in {0,1}. In the prefix, give every active column group of size A a baseline A*u at each large label. For O_(k,i), add z at label C-i+1. For k>0 add z to X at label 0. For k=0 put f=max(0,z), add f to S at label 0 and z-f to I at label 0. Set each group's small entry to the difference between A*P and its large entries.

For the tail at k>0, start with A*k at each large label. From O_(k,i) subtract r at j=C-i, add r+z' at j+1; from Y subtract r at C and add r+z' at 0. Set small entries by the group totals A*T. The initial tail is empty.

Every large row sum in each clean table equals its required rP or rT. In the tail, the ordinary shifts telescope and the Y correction closes the cycle. Every ordinary small entry equals e*u or e*k respectively, and so does X or Y, except for initial I whose prefix small entry is eQ+f. All large entries are nonnegative (negative prefix z occurs only when u>=1; the tail shift r is allowed because k>=1). The S small entry in a clean block of length ell, baseline A*u' with A=e, is e(e*u'+z'')/r, minus f only in the initial prefix, with z'' the corresponding correction. In the prefix

    eu+z = r(e-g-1-floor((k+1)e/r)) >= 0.

For k=0 the expression equals r(e-g-1); if f>0 then e>g+1 (when e=g+1, z=e(1-q)<=0). Hence subtracting f<=W<=e leaves a nonnegative entry. The tail small entry is nonnegative. The small row margin follows by subtracting the large margins from m*ell.

We check that the sum of the two tables is bounded by the target, entrywise. For noninitial ordinary groups the -r at j is used exactly and the total correction at j+1 is z+z'+r<=W+e+r<=eD. Initially the correction z is at most W and hence at most eD-r(j+1); all other baseline entries fit. The ordinary small entries sum to eQ. The old X prefix correction z at 0 is less than r, and the C baseline is precisely r(q-k-1); its small entry e*u fits. Initially I's only large correction is nonpositive at 0, and its small entry eQ+f<=eq+W. The new Y correction r+z' at 0 is at most 2r<=m, the -r at C fits, and its small entry is exactly ek. S's large correction f, if any, is at most W. Its total small clean entry is bounded by e(eQ+W+e)/r, because z+z'<=W+e and the initial correction only decreases that value. This fits its target by the exact identity

    r*(e(e-1)-W)-e*(eQ+W+e) = r*((g-1)e-W) >= 0.

Thus no entry becomes negative upon subtraction. This includes q=1: u=k=0, z=0, and both clean tables are empty; the entire residual is the overlap.

## Detach overlap and split the small stream

Subtract the clean tables from the targets. Adjoin a hole row group of size r, with the overlap hole counts already specified. Every remaining entry is a nonnegative integer; the row margins are exactly |J| times row-group sizes (including the hole group), and column margins are |J| times column-group sizes. On this overlap all these groups are active. For either clean block or the overlap, clone each endpoint group into as many vertices as its size, distributing edges of the aggregate bipartite multigraph in batches of degree equal to block length. The resulting regular bipartite multigraph decomposes into perfect matchings by Konig's theorem. Interpret matching indices as the individual colors of that block. Discard hole-label incidences.

The temporarily merged S has at most e incidences at each residual color. Its total quota to large label 0 is eQ+W, to every other large label eQ, and to the small label e(e-1)-W. To split S into the prescribed early and late groups, form a bipartite graph between row-label clones and residual colors. Split the incidence multiset of label 0 into Q degree-e clones and a remainder of W; each other large label has Q degree-e clones. Split the small label into e-2 degree-e clones and a remainder of e-W. Combine the two remainders into one degree-e clone, keeping the labels of its edges. A proper e-edge-coloring exists because all degrees are <=e. Every degree-e clone uses all e labels exactly once. Exactly W edge-color labels occur on the label-0 edges of the joined clone; group those columns into Se, the others into Sl. The resulting pair quotas are exactly W(Q+1), WQ, W(e-2) for Se and (e-W)Q, (e-W)(e-1) for Sl. Per-color capacities and allowed windows are preserved. In particular every small column has exactly one residual hole when combined with its boundary incidences.

All group pair totals are now their size products and color capacities are respected. Apply the general grouped-window detachment theorem (two further bipartite edge-colorings, first fixing actual row labels and then actual column labels). This produces the full proper matrix; each row/column window is one longer than its degree and every color occurs (central capacities are full, boundary colors positive). The lower bound n+ceil(d(m-r)/r) equals t because 0<W<=e<r. Thus the coloring is optimal.

## Exact evidence and scope

[sims/near_clip_one111.py](../sims/near_clip_one111.py) implements the integer tables and optional regular matching decompositions, including splitting the exceptional small-stream clone. 969 admissible quadruples through r<=20, g<=20 passed; 35 through r<=8 with individual-color expansion passed. No solver infeasibility or floating-point calculation is used. A larger r<=28 aggregate run reached its time limit and is not reported as a completed test. The proof is analytic, no complete Lean formalization is claimed. This extends the previously proven mixed/diagonal families across the first clipped offset. The larger clipping offsets, reverse regime and wrapped compatibility remain open.
