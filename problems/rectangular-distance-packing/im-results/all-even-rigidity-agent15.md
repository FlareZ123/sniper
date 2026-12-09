# Rigidity and polynomial finite-strip transient for every even distance

Agent 15, 2026-12-02. Analytic extension of [the all-even strip density](general-even-strip-density-agent15.md). Candidate partial theorem; independent review and historical priority pending.

For integers K,w>=1, let P_(2K)(w,n) be the maximum size of a Manhattan-distance-at-least-2K packing of the w by n integer grid. Write w-1=K(a-1)+r, a>=1, 0<=r<K, and let S be the support rows: {Kj:0<=j<a} if r=0, otherwise {Kj,Kj+r:0<=j<a}. The previously proved density beta is a/(2K) for r=0 and a(a+1)/(2(K(a+1)-r)) otherwise.

**Theorems.**
1. Every horizontally periodic strip packing of density beta is, up to horizontal integer translation, exactly the explicit pattern in the density manuscript. No prior monochromaticity assumption is needed.
2. Every finite optimum has at most floor((a+1)^2 H/8) off-support centers, where H=(2K-1)a if r=0 and H=(2K-1)a(a+1) otherwise.
3. Put p=K if r=0 and a is even, p=2K if r=0 and a is odd, and p=K(a+1)-r if r>0. Let Delta=p beta (an integer), B=H+floor((a+1)^2 H/8), T=8Ka+p+4K, N=(B+1)T. Then for every n>=N,

    P_(2K)(w,n+p)=P_(2K)(w,n)+Delta.

This is a uniform polynomial rather than exponential transfer-state transient for every even minimum distance and arbitrary width. The subsequent [perfect parity-ball cover and half-line injection](perfect-parity-cover-agent15.md) proves the stronger exact baseline equality above the same N. N is not claimed sharp. At distance four substantially sharper earlier cutoffs remain valid.

## 1. Off-support interpolation maximum principle

For a packing of the finite board let m_y be its number of points in row y (zero outside the board), and define

    F(x)=sum_y 2 max(K-|x-y|,0) m_y.

At each row x, the anticode formed by the union of radius-(K-1) Manhattan balls about (x,c),(x,c+1) has diameter at most 2K-1 and contains at most one packing point. A point (y,q) with R=K-|x-y|>0 contributes precisely at the 2R integer starts c=q-R,...,q+R-1. Thus F(x)<=n+2K-1=:Q, since all possible starts are -K,...,n+K-2. Put H_x=Q-F(x) for x in S. The fractional weights t_x in the density proof satisfy sum_x t_x F(x)=P and sum_x t_x=beta. The restriction of the periodic construction gives P>=n beta by averaging phases. Consequently sum_(x in S) t_x H_x<= (2K-1)beta for an optimum. Since min positive t_x=1/(2K) or 1/(2(K(a+1)-r)), respectively, sum H_x<=H as stated.

For any gap [s,s+g] between consecutive support rows and 1<=d,e<g, set G_g(d,e)=min(d,e)-de/g. The exact interpolation identity is

    F(s+d)-(1-d/g)F(s)-(d/g)F(s+g)
      = 2 sum_(e=1)^(g-1) G_g(d,e)
           (2m_(s+e)-m_(s+e-K)-m_(s+e+K)).             (1)

Indeed the triangular kernel 2 max(K-|x-y|,0) has slope changes +2,-4,+2 at x=y-K,y,y+K; subtracting its endpoint linear interpolation across the gap contributes minus G_g(d,e) times the slope change at each interior kink s+e. Summing yields (1). The positive left-side upper bound is (1-d/g)H_s+(d/g)H_(s+g).

Each gap belongs to a family of translates by K, with constant length g. For r=0 there is one family of a-1 gaps of length K; for r>0 there are families of a gaps of length r and a-1 gaps of length K-r. Ignore families of length-zero interior (g=1). Let family gaps have lower endpoints s_j, j=0,...,b-1, and M_j=sum_(e=1)^(g-1) m_(s_j+e). Exterior M_-1=M_b=0. Add (1) at d=1 and d=g-1, counting it twice if g=2. Since G_g(1,e)+G_g(g-1,e)=1,

    2M_j-M_(j-1)-M_(j+1) <= (H_(s_j)+H_(s_j+g))/2.

Multiply by v_j=(j+1)(b-j)/2, whose discrete Dirichlet Laplacian is 1, and sum. Since v_j<=(b+1)^2/8, the family off-support count is at most (b+1)^2/16 times the sum of endpoint deficiencies over its gaps. All gap families together count each support endpoint at most twice. Since b<=a, the total off-support count is at most (a+1)^2 sum H_x/8. This proves Theorem 2.

For a periodic packing, use counts m_y over one horizontal period Q instead. The same anticode count holds modulo Q with copies counted, and F(x)<=Q for every row. At density beta, the weighted sum of deficiencies is zero, so H_x=0 for all supported x. The identical argument gives no off-support points. This works for arbitrary periodic packings, not only the monochromatic ones.

## 2. Interval-tiling dynamics independent of K and r

A filled anticode at track x corresponds to a covered integer start c. A center at column q and vertical distance <K from x yields the interval of starts [q-R,q+R), R=K-|x-y|, interpreted as a half-open real interval with integer endpoints. At most one interval covers each start; when all starts of an interval of columns are filled, these intervals tile it exactly.

If r=0, supported rows are spaced K apart. Thus a supported track sees only its own centers, all with radius K. Tight coverage on the entire line forces spacing 2K in that row. The neighboring track must have its phase shifted by K: two 2K-periodic rows at distance K need circular horizontal distance at least K. Hence the only full tight supported packing is the coarse checkerboard construction.

Now let 0<r<K, enumerate supported rows T_i in increasing order for i=0,...,2a-1, and write g_i=T_(i+1)-T_i, alternating r and K-r (use the same alternation formally outside the index range). Track i sees only its immediate predecessor, its own row, and its immediate successor. Label their intervals P,O,N, respectively. Their radii are g_i,K,K-g_i. Neither PP nor NN can be consecutive in a tiled segment, since two same-row centers with radius <K would then have horizontal distance <2K.

In moving from track i to i+1, the P intervals disappear; O becomes P with radius decreased by g_i, N becomes O with radius increased by g_i. Any new N has radius g_i. Between two consecutive surviving centers, either no P or exactly one P was removed (there are no consecutive P). Old adjacency and exact tiling determine the gap length in units of 2g_i:

| old subword | gap in units 2g_i |
|---|---:|
| OO | 1 |
| ON or NO | 0 |
| OPN or NPO | 1 |
| NPN | 0 |
| OPO | 2 (impossible) |

The last case is impossible because two new N intervals cannot be adjacent. A positive gap is also impossible when i+1 is the final track (no new N row). A gap of one forces exactly one new N at its midpoint. This proves that the label update depends only on the word, not on K or r. It also proves exact horizontal uniqueness given the old centers and tiling.

The argument applies to finite consecutive subwords whose centers lie in an interval J of filled starts on all tracks, provided every interval covering J comes from a supported center: all gaps between retained centers lie in J. In the output, omit any initial/final P and keep the interval from the first to last surviving center, with new N inserted according to the table. No other old-row center can occur between consecutive retained centers, and exact tiling forces the new centers in their gaps. Thus repeated local updates are legitimate without assumptions on exterior columns.

## 3. Top-word rigidity

At track zero only O,N labels occur. Any subword O^(a+1) is impossible: one update produces P N P ... N P with a N, two updates produce O^a, and so on. After 2a-2 updates there are two consecutive O, so at the final track a new N would be needed, impossible.

Every complete run N O^ell N, ell>=1, must have ell=a. The upper bound follows from the preceding paragraph. For ell<a, after one update the subword is O P (N P)^(ell-1) O. Two more updates give O P (N P)^(ell-2) O if ell>=2: the intervening even word is P N O^(ell-1) N P. Inductively at track 2ell-1 the subword is O P O, but there is still another track, impossible by the table. The case ell=a terminates at the final track and is allowed. NN was already forbidden.

Thus on a full tight supported strip the top word is repetitions of O^a N. Its centers are determined up to integer translation by touching intervals of radii K,K-r; the period is 2(K(a+1)-r). The explicit density construction has this top word (A_0 centers at 2Ks, 0<=s<a; B_0 center at 2Ka-r). The update table uniquely determines every subsequent track and hence every center. This proves Theorem 1 for r>0, including a=1.

## 4. Local exact periodic block and finite transient

For a finite optimum mark an actual column c in 0,...,n-1 if some supported track has an empty anticode at start c or if an off-support center is in column c. At most H+floor((a+1)^2 H/8)=B columns are marked. If n>=(B+1)T, there are T consecutive unmarked columns, J0. Trim K columns from each end to obtain J. Every support-track anticode at a start in J is filled, and cannot involve an off-support center: any contributor is within horizontal distance K, hence inside J0. There are also no off-support centers in J itself.

For r>0, consider the consecutive top-track centers in J. Choose centers covering starts K columns inside either endpoint of J; they lie in J and at most 2K from the corresponding endpoints. The word between these centers contains no O^(a+1) and no N O^ell N with ell<a, by the finite version of the update argument. Hence it is a subword of the periodic O^a N word, including its possibly incomplete end runs. Touching intervals fix their positions as a restriction of a translate of the explicit pattern. Propagate this equality to subsequent tracks: the local update loses at most one P at each end, since no adjacent P are possible, and neighboring center distances are at most 2K. Thus each step shrinks the known center span by at most 2K on either end. After 2a-1 updates, every supported row agrees with the same periodic translate throughout the interval obtained by trimming 4Ka from each end of J. All original rows agree there since off-support centers are absent.

For r=0, exact filled starts already force each supported row to be 2K-periodic across J after trimming 2K at each end. In the common interval trimmed by 4Ka each end, there are at least 2K consecutive columns. Adjacent supported rows have their phases shifted by K: if phases are not opposite, some centers in the common long interval have horizontal separation <K, contradicting packing legality. More explicitly, the common length here is p+2K>=3K; for any center in the first 2K columns of the common interval, at least one of its neighboring-row closest periodic centers can be compared after allowing a shift by 2K. Equivalently, on the larger interval trimmed only by 2K, the length is T-6K>=4K for a>=2, ensuring a center at least K from either end. The case a=1 has only one row. Thus all supported rows have a common checkerboard phase on the required subinterval.

In either case there is a contiguous periodic block of length at least T-2K-8Ka=p+2K. The density construction has column-count period p as stated: in the r>0 case a shift by p followed by row reflection preserves it (as in the density proof); r=0 has reflection symmetry after K if a even and full period 2K otherwise. Let R be this row reflection or identity. Any p columns of the pattern contain Delta centers.

A packing of minimum distance 2K has transfer memory d-1=2K-1 preceding columns: legality of adding a column is checked against those columns and within itself. Choose two cuts p apart in the periodic block with preceding d-1 columns inside it. The states at the cuts are related by R. Deleting the p intervening columns and reflecting the suffix by R is legal, since its required preceding state is exactly the retained state. Conversely insert a copy of the pattern segment at the first cut and reflect the original suffix from that cut; the previous state matches the required reflected state. These operations remove or add exactly Delta centers. Apply insertion to an optimum at n>=N and deletion to one at n+p>=N. Both inequalities prove Theorem 3.

For fixed K, the explicit N is polynomial in width (in the displayed bound O(K^2(a+1)^5)); it applies even when K varies. It is much larger than the specialized distance-four bounds. In particular it gives a finite exact computation scheme for each fixed width and even distance without needing to detect an exponential transfer-state repetition.

## Regression and scope

[Exact regression](../sims/all-even-rigidity-agent15.py) checks (1) for arbitrary nonnegative row counts, the explicit periodic patterns and all supported tilings, symbolic forbidden subwords, and finite arbitrary packing off-support bounds. Results: 720 periodic parameter pairs (K<=12,w<=60), 35,120 centers, 2,160 arbitrary count-vector interpolations, 50 symbolic widths, 500 seeded random finite packings including 804 off-support centers. All passed. These are checks, not premises of the analytic theorems.

The source density manuscript gives historical comparison with Fisher–Kellner's distance-four question. The extension to general even distances and classification/transient are candidate results; novelty beyond the scoped previous work and independent review remain pending. The unrestricted finite exact formula remains open.
