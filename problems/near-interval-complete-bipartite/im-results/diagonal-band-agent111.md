# Entire diagonal unequal band: delayed small stream and path reservations

Agent 111, 2026-12-11. Author-level original partial resolution of Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending.

**Theorem.** For m=gr+e, 1<=e<r, n=qm+r, 1<=q<r, d=r-q, if
```
g = ceil(de/r) >= 2,
```
then w^1(K_(m,n))=n+d(g-1)+g. In particular every diagonal band (not only g=2) attains the unrestricted residue-budget lower bound. Equivalently (g-1)r<de<=gr. No restriction on q, and all g>=2 are included. For g=2 this recovers [the entire second band](second-band-all-agent111.md); for g>=3 this is new. The full original remains open.

## 1. Window schedule

Set D=d+1,L=m+1,a=r+e,x=gr-de (0<=x<r),w=De=m-x, H=gD, t=qL+H=n+d(g-1)+g. Note g<=e (since d<r), w>(g-1)r, and H<=L. The residue lower bound equals t.

Columns: initial I size r, start 0; at level k=0,...,q-1 ordinary O_(i,k) size r for i=1,...,g-1, starts kL+iD; delayed S_k size e, start kL+gD; extra E_k size r, start kL+v_k, v_k=m-floor((k+1)m/r). All length L. Exactly r+qm columns. With v_(-1)=L, x_(-1)=r, x_k=(k+1)e mod r, floor(qe/r)=e-g, so final v_(q-1)=gD, x_(q-1)=x. Holes on J_k=[kL+v_k,kL+v_(k-1)): r per color, quotas r for each O, e for S, x_(k-1) old extra, r-x_k new extra. These sum to r|J_k|. For k>=1 greedily fill; for k=0 use the special arrangement in section 3 below. Final carry x at t-1. Thus each group spends exactly its size in holes, centrally all degrees m. On initial D-block i=0,...,g-1 the degree is (i+1)r. On late D-block i=1,...,g-1 at qL+iD it is (g-i)r+e, except t-1 loses x. On qL..qL+D the degree is m. Every color used.

Row groups j=0,...,g-2 size r, last C=g-1 size a; all have window [jD,jD+n+1). The early/late deficits compared to the total row capacities are e per color on the initial last block [(g-1)D,gD), and x at t-1. Their sum eD+x=gr+e=m, exactly the aggregate row hole budget. We explicitly allocate them to the individual groups.

## 2. Cyclic D-blocks and chain shifts

Ignore S for the moment. The r-sized column groups have birth indices 0 (I), kg+i (O), (k+1)g (E). Merge early block i<g-1 with its late partner at offset n+1=qL+D (retaining actual color identities), and take the B=qg+1 cyclic D-blocks as in the divisible/first-band proof: blocks (k,i), 0<=k<q,0<=i<g, followed by (q,0). Exactly g size-r groups occur per merged time, at ages j=0,...,g-1, birth (kg+i-j) mod B. This follows directly by replacement of ordinary streams at their expirations, and extra birth within the preceding residual segment. On early merged i, ages <=i are early and ages >i late. All these blocks are hole-free except the final carry at t-1.

S is delayed by gD: S_k occurs in the g next D-blocks (one full next level, or final qL block and late merged members if k=q-1). On a central block i>=0 give its e incidences to row label i. On a late merged partner of early i give S_(q-1)'s e to label i+1. If this label is h<C, shift e from each age j=h,...,C-1 to label j+1, leaving r-e at its own j. Other age groups give r to their own label. This chain makes C's capacity a and every small label's r. All shifts in merged blocks stay within the late side. In the last late block h=C no shifts and E's last x holes simply reduce C.

On the initial last block (i=C, no S), choose nonnegative deficits delta_j(c) for j<C with sum over c equal to r for each j and sum over j <=e at each color. Greedy filling exists since (g-1)r<de<De. Give each age j<C its own label r minus the cumulative deficits sum_(h<=j) delta_h(c), and the cumulative amount to j+1; age C gives r to C. Thus each small label has exactly r holes, C has De-(g-1)r+x=a holes. All boundary row/column supports correct.

Track pair contributions across each size-r group's g ages. Write baseline Dr per label. Each E shifts e for all ages 0,...,C-1, net loss w at label0, surplus w at C. Each O_i for i>=2 shifts e at ages g-i,...,C-1, net loss w at label g-i, surplus w at C. O_1 never shifts from S, since g-i=C. I never shifts. S gives De to each label, once per block. For initial O_i, put j=g-1-i, its age on the initial last block: the deficit chain adds a transfer (j+1)r from label j to j+1. For i>=2 this combines with the later S-chain at age j+1, leaving residual special needs (j+1)r at j and w-(j+1)r at j+1. O_(1,0) needs special (g-1)r at label g-2; no other special need. E_last's final x holes are accounted in its C quota.

Hence in each residual segment R_k=[kL+gD,(k+1)L), length H0=g(q-1)+e+1, after fulfilling the specials below, each remaining small-label pair quota is the same for a fixed group:
```
O_i: r(q-1), S: e(q-1),
X old extra: r(q-1) if k=0, r(q-k) otherwise,
Y new extra: rk.
```
The portions on adjacent segments of each E sum to r(q-1), and its entire special w at label0 is put on its new segment. C quotas on R_k are
```
O_1: r(q+e-g) if k=0, r(q+e-1) otherwise
O_i (i>=2): a(q-1)
S: e(q+e-1)
X: r(q+e-1) if k=0, a(q-k)-x otherwise
Y: ak+x.
```
To verify these, subtract each group's boundary contributions from size times row-label size. The ordinary available total in R_k is size*(H0-1); X for k>=1 has total r(H0-1)-km and initial I has r(H0-1); Y total (k+1)m. After special reservations, subtraction of the uniform small-label quotas gives exactly the displayed C quotas (also for last E, where x was omitted on the boundary). They sum to aH0.

## 3. Initial segment: path reservation with exact holes

Let delta=e-x (strictly between -r and r). Put G_0=E_0, G_i=O_(g-i,0) for i=1,...,g-1. Special label j<C must receive w-jr from G_j and (j+1)r from G_(j+1). Sum w+r per label. J_0 consists of g+1 colors, index h=0,...,g, starting m-g. Choose holes: Y r-e and S e at h=0; G_i r at h=i for 1<=i<=g-1; I r at h=g. Exactly r holes per color and every required group quota (Y retains e for next segment or final carry). Outside J_0 there are P=g(q-2)+e colors in R_0, all groups except Y full and hole-free. If q=1 then g=e, P=0, x=e, delta=0.

Case delta<=0. Write v=-delta. On h use z_h=r except h=g where z_h=r-v. Set threshold l=min(h,g-1). For each j<C reserve z_h to label j from G_j if j<l, otherwise from G_(j+1). Thus all G groups except G_l supply z_h, and the prescribed holes fit. Each small label receives common z_h, total w+r. G_j supplies sum z_h over h with l>j = (g-j)r-v=w-jr; the other part is exactly (j+1)r. After reservation, C is forced at all full-z colors h<g. At partial h=g, choose C incidences v from Y, r-max(v-e,0) from G_(g-1), and max(e-v,0) from S, totaling a. These fit. (For v=0 this simply fills the entire residual capacity.) Y's total C is e+v=x, exactly its quota. Internal G_i have no C yet. G_(g-1) has at most r, I has gr, S has e(g-1)+max(e-v,0). All do not exceed respective C quotas.

The remaining C quotas on P outside colors can be filled integrally, because all these groups are full at every such color. Their sum is aP and each is between zero and size*P. Explicitly for internal G_i, a(q-1)<=rP (q>=2 uses e>=g>=2 and P>=g(q-1)); for last G, its quota before subtracting C at h=g is r(q+e-g)<=rP since P-(q+e-g)=(g-1)q-g>=0 if q>=2; for I remaining r(q+e-1-g)<=rP; for S remaining <=e(q+e-g)<=eP. For q=1 all remaining quotas are zero by g=e,v=0. The complete-support integral flow criterion is immediate from individual totals and sum: at P identical full-capacity colors any subset has enough clipped capacity. Hence C assignment exists.

Case delta>0. Necessarily q>=2 and P>=e. First use all z_h=r with same thresholds. At h=0 change the allocation to delta from G_j and r-delta from G_(j+1) for every j<C. Each interior G still supplies r; Y now supplies delta<=e at its hole color; last G loses delta. On one outside color reserve delta from G_(j+1) to label j for all j. This increases the G_j special total by delta for every j<C and leaves G_(j+1)'s part exactly (j+1)r. Thus correct common total w+r. All J_0 colors have C forced; the totals are Y x, G_last r+delta, I gr, S ge, all other G zero. At the one outside reserved color give all C to I (r) and S (e). This fits because their quotas remaining after J_0 are r(q+e-g-1) and e(q+e-g-1), at least r and e. On the other P-1 clean colors all groups except Y are full, and the residual C quotas sum to a(P-1), each nonnegative and <=size*(P-1): last G remaining r(q+e-g-1)-delta, I/S now subtract another r/e, all bounded since P-1-(q+e-g-1)=(g-1)(q-1)-1>=0. Internal G quota a(q-1)<=r(P-1): if any internal G, e>=g>=3, at q=2 it follows from r(e-1)>=r+e (r>=e+1), and increasing q increases the right-minus-left by gr-a>0. Complete-support flow again fills C. This finishes the initial segment, including q=1 and both signs of delta.

## 4. Later segments: uniform reservation and all C-flow cuts

For k>=1 the clean tail after J_k has L-v_(k-1)=1+floor(km/r)>=g+1 colors, with Y and all ordinary groups full. Choose a common nonnegative integer vector z(c)<=r of sum w supported on at most R=ceil(w/r)<=g+1 of these colors (fill successively). Reserve z(c) from Y to label0 and from O_i (i>=2) to label g-i. Each small label gets z(c), all special quotas filled. O_1 and S are not reserved; X absent on clean tail. All residual group capacities fit C quotas (after C the leftovers are exactly g-1 times the displayed uniform small-label demands).

For g=2 the result already follows from the simpler two-label proof. Assume g>=3. Need integral C-flow with demands from section 2 and a per color. The subset cut bound is sum_c min(a, total available capacity of the subset after reservations). Check:
* Singleton or one r-group plus S: their total per-color capacity <=r+e=a, so cut follows from individual available totals.
* At least three r-groups, or two r-groups and S: every nonreserved color has capacity >=a. Off overlap at most one extra absent; on overlap all present and only r holes total. At reserved colors the unreserved O_1 and S are full if included. Hence deficit of cut capacity below aH0 is at most R times the sum of sizes of omitted groups among O_1,S. Their C quotas are size*(q+e-1)>=size*(g+1)>=size*R. Thus omitted demand covers the loss, and cut holds.
* Exactly two r-groups including O_1: capacity >=r everywhere (O_1 full outside overlap and at reserve; both present on overlap). Demand <=r(q+e-1)+a(q-1)+x, at most rH0 since difference is ((g-2)r-e)(q-1)+r-x>0.
* Two r-groups excluding O_1, at least one shifted ordinary O_i: use the singleton available total of that O_i, which is gr(q-2)+e(r-1)+x. Upper bound on pair demand is 2a(q-1)+x. Their difference is
```
B=((g-2)r-2e)(q-2)+r(e-2)-3e.
```
For g>=4 coefficient >=0; base >=0 as e>=g>=4,r>=e+1 (the only negative base e=4,r=5 is incompatible with de>3r,q>=2). For g=3,e<=r/2: base >=0 if e>=4 or r>=9,e=3; the other cases require r=7,8 and q=2 from de>2r. For g=3,e>r/2, d>=3 so q-2<=r-5 and B>=(r-e)(r-7)>=0 if r>=7. The only negative exceptions with q>=2 and valid band are
```
(r,q,e,x,B)=(5,2,4,3,-2),(6,3,5,3,-1),(7,2,3,6,-2),(8,2,3,6,-1).
```
For the last two use e=3,q=2; for r<=6 directly d=r-q>=3 gives the listed negative cases (r=6,q=2,e=4 gives B=0). In all four g=3 means only one shifted ordinary. Its pair with X has demand <=2a(q-1)-x, so margin B+2x>=0. Its pair with Y if k<=q-2 has margin B+a>=0; if k=q-1 instead use Y's own available total (q-1)m+x>=2a(q-1)+x (m>=2a for g>=3). All exceptional cuts therefore pass too.
* Pair X,Y: capacity >=r at nonreserved colors and >=r-z(c) at reserved colors. Demand aq. Difference of lower cut capacity from demand:
```
rH0-w-aq=((g-1)r-e)(q-2)+r(e-1)-3e+x>=0.
```
For e>=4, r>=e+1 gives base >=e^2-3e-1>0; e=3 requires g=3,r>=7 by de>2r,q>=2, base positive. This exhausts every subset including the empty set.

Thus C-flow exists on every segment. The leftover incidence multigraph after C has group degrees divisible by g-1 with the exact common small-label quotas, and color degrees (g-1)(r-z(c)). Equitably split into g-1 labels by cloning vertices into degree g-1 and properly edge-coloring the regular bipartite multigraph. This meets all small-label/color totals after reservations. Across segments the portions of each E sum correctly. The boundary allocations gave every row group exactly its own size in holes, and all pairs have the product quota. Grouped-window detachment gives a literal proper t-coloring using every color. The lower bound proves equality.

## Evidence and scope

[Exact Python constructor](../sims/near_diagonal_band111.py) independently verifies all group pair, hole, row window, and color capacity conditions after integer flows. All 338 eligible triples through r=12 passed, including every negative-B tuple and q=1. [Lean scalar checks](../sims/DiagonalBand111.lean): ten named standard-only arithmetic lemmas (Lean 4.36.0-rc2 --error=hasSorry). Schedule, chain reservation, exceptional finite case algebra, max-flow and detachment proofs remain prose. No solver feasibility status used as evidence. Independent nonauthor review and scoped novelty pending.

Next: interpolate between first band and diagonal via mixed d/D blocks, or solve the higher-band residue-clipping regime and wrap cases. The unrestricted original remains open.
