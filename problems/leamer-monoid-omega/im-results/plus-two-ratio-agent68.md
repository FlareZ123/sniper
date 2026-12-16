# Every odd denominator: exact interval-Leamer invariants for the ratio a+2/p

Agent 68, 2026-12-13. **Author-level exact theorem, independent mathematical and priority reviews requested.** Extends the [width-five theorem](plus-two-five-agent68.md) to all odd p>=5, including small deficits, both orientations and all steps/multi-wrap. It develops a new pair normalization of short modular records and a general minimum-infinite-quotient witness. This is substantial progress on Haarmann et al. [Problem 5.6](https://arxiv.org/abs/1309.7477), not a claim to close the broad original. No verified-original increment.

## 1. Statement

Let Gamma=<m,m+1,...,m+k>, 1<=k<m, s a positive gap, and S its positive-height Leamer monoid (zero and pairs (x,H), x,H>=1, x+i*s in Gamma for all 0<=i<=H). Write mu=sup min L(z) over nonzero z, G=max Delta(S), c for the max-residual-length catenary degree. Write w=m+k, s=u*m+b0=u*w+d where d=b0-ku>0. Choose the low-residue endpoint orientation with T>=2:

    forward: (M,W,beta,delta)=(m,w,b0,d);
    reverse: (M,W,beta,delta)=(w,m,w-d,m-b0);
    T=floor((M-1)/beta).

At most one orientation has T>=2; otherwise the prior all-infinite theorem gives (Delta,mu,c)=({1},2,3).

Suppose p=2b+1>=5 odd, k=pg, delta=(ap+2)g, D=ap+2, a>=0,g>=1. Put T=pr+t, 0<=t<p, E=M-1-T*beta, S0=W-delta*T-k. Define

    Z=(p-3)g, Zlow=(p-2)g, K1=(p-2)g,
    chi_mu = [S0+E<=Z] if a>=1, [S0<=g] if a=0;
    chi_G = [S0+E<=Z and beta>=(p-1)g+S0],
    chi_low = [S0+E<=Zlow and beta>=(p-2)g+S0].

Then Delta=[1,G] and in both regimes

    mu=r+2+[t>=b+1]-chi_mu*[t=b+1].

For **a>=1**:
* T<=p-2: G=1,c=3.
* T=p-1: G=2-chi_low,c=4.
* T>=p: G=max(2,r+[t>=b]-chi_G*[t=b]), c=max(4,r+2+[t>=b]).

For **a=0**:
* T<=b, or T=b+1 and chi_mu=1: G=1,c=3.
* Otherwise G=max(2,r+[t>=1]), c=G+2.

The separate beta thresholds are necessary at larger p: p=11,g=1,a=1,m=135,k=11,s=13 has T=10,E=4,S0=5 and S0+E=9=Zlow but beta=13<14=Zlow+S0, so G=2, whereas m=134 has the carry correction G=1. At p=5 they are automatic whenever the corresponding S0+E threshold holds. The small-deficit mu threshold is also different at p>=7: it is S0<=g, not S0+E<=(p-3)g. For example matching p=7,g=1,a=0,T=4,E=1 gives mu=3 although S0+E=3<4. These effects are not extrapolations from width five.

## 2. Endpoint budgets and infinite-ray shortening

Use x=qM+B forward or qM-B reverse, 0<=B<M, deficit A=kq-B. Positive membership is exactly A>=0 by the canonical interval-generator count, and every positive member has q>=1. A step spends delta without wrap and gains W-delta at a wrap. As in the preceding endpoint analysis, beta<M/2, delta<=beta, beta W-delta M=ks>0, W>delta*T+k, beta-delta is a nonnegative multiple of k (at least k in reverse), and S0>=E+1. In fact S0=T(beta-delta)+E+1 forward and T(beta-delta)-2k+E+1 reverse. A nonmatching small-deficit orientation (beta>delta) has S0>=k(T-2)+1.

Put L=M-beta, t_B=floor((M-1-B)/beta). A positive start has A>=0 and either A>=delta (heavy) or B>=L (light if A<delta). A sum with c0 carries has summand residue sum B+Mc0 and deficit sum A-Wc0. There are at most eps+2c0 lights, eps=[B>=L], since L>M/2. For n positive starts,

    A>=delta*(n-eps)+(W-2delta)*c0.                           (1)

Call an atom ordinary if its height is one or its deficit is at least delta times its height. An ordinary sum of total height H obeys

    A>=delta*(H-eps)+(W-2delta)*c0.                           (2)

If A<delta*t_B the column fails before its first wrap with height floor(A/delta).

For a>=1, the [plus-one theorem](plus-one-ratio-agent68.md) proves the multi-wrap ray mechanism, independent of numerator. The minimum unrounded infinite deficit f(B)=max_{j>=0}(j*delta-W floor((B+j*beta)/M)) is finite, nonincreasing, and f(0)<W-k: before wrap terms <=delta T<W-k, after wrap use j*s>=M and strict floor estimate <W-j*k*s/M<=W-k. At first-wrap residue B'=B+(t_B+1)beta-M,

    f(B)=max(delta*t_B,delta*(t_B+1)-W+f(B')).

Rounding gives F(B)=k ceil((B+f(B))/k)-B with delta*t_B<=F(B)<min(W,delta*(t_B+1)). The least infinite start p_B is atomic at heights >=max(2,t_B+1): no carry in a split; for B<L both split starts have deficit <delta*t_B and residue <=B, so they fail before wrap and total height <=t_B; for B>=L both would be light, impossible. Every nonordinary atom can shift to p_B at deficit cost <delta; with two other positive starts, (1) guarantees a positive-height-one remainder; put all remaining height on p_B. Thus any triple containing a nonordinary atom shortens to two, as does any longer sum containing one. An ordinary sum with H>=max(3,t_B+2) shortens to two via p_B at height H-1 and a residue-zero remainder. In particular H>=T+2 suffices.

For a=0, first-wrap survival suffices for infinity, since after the wrap W-delta>delta*T. Every nonordinary tall atom belongs to an infinite atomic tail, so any triple or longer sum containing one shortens to two by transferring height and merging the other starts. Now F(B)=delta*t_B+e_B with e_B=(-B-delta*t_B) mod k; when e_B<delta the same residue-sensitive ray conclusion applies. At B=0 put qI=ceil(2T/p), F0=k*qI. Every split of the least infinite column is carry-free (F0<W), at residue zero and smaller quotients, hence finite. For qI>=3, heights >=floor(p*qI/2)+1 are atomic. Equation (2) permits subtracting this residue-zero ray at height H-1, leaving a positive-height-one start whenever H>=floor(p*qI/2)+2. The corresponding universal ordinary shortening height is

    t=0: H0=pr+2;
    1<=t<=b: H0=pr+b+2;
    b+1<=t<=p-1: H0=p(r+1)+2.

If qI=2 (b+1<=T<=p), the only residue-zero split is 1+1 in quotient, each finite of height b, so the ray starts already at p=2b+1. Thus H>=p+1 suffices, with remaining deficit >=delta low, >=0 high. If qI=1 (T<=b), the residue-zero quotient-one column is infinite and all its heights atomic, and H>=b+2 suffices by (2).

## 3. Complete ordinary alphabet and normalization

For j=1,...,b the modular rounding error is K_j=(p-2j)g, strictly decreasing to g; for b+1<=j<p it is (2p-2j)g>=2g, so the only further strict record is p with error 0. Define

    P_{j,R}=(q,B,height)=(aj+1,R,j), 2<=j<=b, 0<=R<=K_j;
    C=(D,0,p).

For a>=1 each P is atomic whenever j<=T: its deficit delta*j+K_j-R<W, so no carry; split residues<=R<beta have prewrap budget at least T-1>=j-1; split positive heights force ordinary quotas at least a*h_i+1, exceeding aj+1 in sum. For a=0 every P is atomic whether or not j<=T: its deficit <=k<W precludes a carry in a split, and carry-free quotient one cannot split. For large T>=p-1 C is atomic: A=delta*p, A-W<delta, so any carried split would be two lights summing to M, impossible; a carry-free split at B0 has parts of height<=T, whose two ceiling quotas sum to ap+3>D. For small T>=b+1, C is atomic since its only possible split has both quotients 1, residue 0, each finite of height <=b, and A<W.

Conversely ordinary tall atoms of height <=b must have minimum quota aj+1: any excess permits a split into two short positive heights, distributing B across the two nonnegative capacities k*q_i-delta*h_i. At b+1<=j<p the minimum quota aj+2 already permits a split into two short heights <=b, with the same residue distribution. At p excess quota also permits splitting into 1,p-1 by their minimum quotas. At j>p subtract the height-p element C (membership suffices), leaving positive height with sufficient deficit. Thus where all P and C are atomic the complete ordinary alphabet is singles, P, C. At small T<=b C is reducible as two infinite residue-zero quotient-one starts; only short ordinary tall atoms remain.

**Pair normalization:** For two tall short atoms of heights i,j<b, replace by heights v=min(b,i+j-1), w=i+j-v. Their quotas a*v+1,a*w+1 sum to the original, and total residue capacity 2k-2g(i+j) is unchanged. Redistribute the raw residue sum between the capacities (each <k<M), retaining the actual horizontal sum even if it has a carry. One output is height b or the other height one. Repeating leaves at most one tall short atom of height <b. Each move distance <=2.

**Short triple:** An ordinary triple of total height H<=b+1 shortens to P_{j,R} plus a single, j=H-1, whenever that P range is atomic; in the large short-T case we only need H<=T+1. Put K=K_j. If B<L and B>=K use R=K, leaving a heavy single by (2). For B<L,B<K choose R=B provided q>=aH+2 (then residual residue-zero quota>=a+1). For small a we need q>=2: without carry all three starts have q>=1; with a carry at B<L, (2) gives A>=delta H+W-2delta>W>k, ruling out q=1 in either orientation. For large a, when H=b+1 it follows from A>=delta H. If H<=b and H<=T, q=aH+1 would make the target itself P_{H,B} by ordinary membership, impossible for a multiple factorization. The only other large case is H=T+1<=b: if B>E use the residue-sensitive ray; if B<=E and q=aH+1 the target again would be atomic, since A-W<delta forces two lights in a carried split (2L>M+B), and all carry-free split parts prewrap with total minimum quota>=aH+2. Thus q>=aH+2 or the required shortening already exists.

For B>=L+K remove P_{j,K}, leaving high residue with nonnegative deficit by (2). At L<=B<L+K, for large a remove P_{j,B-L} if a carry occurs or no light occurs: (2) then gives A>=delta*j+K because W-2delta>k and delta>k. For small a, L>K (if matching, M>k and L=M-2g>(p-2)g; if nonmatching, L>beta>=k+2g). Remove P_{j,K} if carry or no light, leaving positive remainder even if low, by A>=delta H (W-2delta>k>delta in the carry case). In either regime the remaining case is one light and a carry-free sum: the two heavy atoms have total height j and residue sum R0<=B-L<K, quota >=a*j+2. Replace them by P_{j,R0} and transfer surplus quota to the light, retaining its residue. This proves all short triple moves.

**Long local moves:** If C is atomic, three tall short atoms of height sum H>=p+1 can replace by C and a short atom of height H-p (between 1 and b-1). The total quota aH+3 is unchanged, as is total residue capacity 3k-2gH<k, so redistribution works. Two height-b P and two singles shorten to C plus single at height p+1 by (2). Three singles always shorten by the short triple. A short tall atom of height <b plus two singles shortens by that triple. Consequently after pair normalization and length decreases of distance <=4, any ordinary factorization with C available has c_p copies of C, at most two tall short atoms, at most two singles, at most three non-C atoms. If there are three non-C atoms they are either height-b P plus two singles (other height z=b+2), or two tall short atoms (one height b) plus one single (b+3<=z<=p). Always z<=p. Every triple shortening drops one, every four-atom shortening drops two.

**Short conductor cases:** For large T<=b every triple either contains a nonordinary atom, has total height>=T+2, or is an ordinary short triple, so shortens to two. For small T<=b the same holds using threshold b+2, with P atomic at every needed height. Hence mu<=2,G<=1,c<=3. For large b+1<=T<=p-2, any factorization longer than three can shorten by one after pair normalization. Any C (or nonordinary atom) plus two others permits the ray, as does any ordinary tall atom above T; otherwise use the short alphabet. At least three tall shorts after pair normalization include two height-b and a third, total height>=p+1>=T+2. Three singles or short tall <b plus two singles shorten. The only remaining four-atom configuration is two height-b and two singles, where two height-b plus one single have height p>=T+2. Thus all longer factorizations shorten within distance 3, giving G<=1,c<=3,mu<=3. Gap one always occurs: take a sufficiently tall least infinite atom and two copies of any height-one start, transferring height and merging starts to give lengths 3 and 2. This also gives c>=3 and mu>=2.

## 4. Exact mu

For the normalized ordinary factorization put N=c_p+n0, H=pc_p+z, n0<=3,z<=p, and if n0=3 then z>=b+2. For large deficits H<=T+1 below the ray threshold: if c_p<r, N<=r+2; if c_p=r and t<=b, z<=b+1 so n0<=2; if c_p>=r+1 no other height fits. Thus mu<=r+2 for t<=b, <=r+3 otherwise. For small deficits the delayed threshold gives H<=pr+b+1 for t in 1,...,b, or <=p(r+1)+1 for t>=b+1; in the latter c_p=r+1 leaves at most one other atom. Same count bounds, also for qI=2,H<=p. The short large-conductor cases use the preceding triple rules and the same normalization on their short atoms. At t=b+1 only c_p=r and n0=3 can attain r+3. Large regime forces H=T+1 and height-b P plus two singles; small regime allows b+2<=z<=p. This describes the only possible correction.

If t=b+1 and chi_mu=1, in the large regime any B>E shortens by the residue-sensitive ray. In small regime S0<=g implies matching beta=delta=2g (T>=b+1>=3) and S0=E+1, R=E+1<=g. At R the minimum infinite quotient is 2r+1, F(R)=delta*(T-1)+g-R<delta*T. At residue L its rounding remainder is g-R<delta because L=(T-1)beta+R. The rays p_R,p_L are atomic at heights >=T and >=2 respectively. For B>E,B<L subtract p_R at height H-1 and leave a positive start (A>=delta H). For B>=L subtract p_L at height H-1, leaving deficit >=delta(H-1)-g>=delta. Thus any B>E shortens to two.

If B<=E, normalized long sums have q>=q0=rD+a(b+2)+3 in the large regime and q>=q0=2r+3 in small. Without carry all large-regime singles heavy; with carry (2) gives extra deficit W-2delta>2k since T>=3 and delta>k, forcing the quota bound. In this small-regime correction we have already shown matching forward orientation, so the quota bound is immediate (all q>=1, C quota 2, carries increase the forward quotient). At q0 the carried deficit is A-W=delta+Z-S0-B in large regime and (p-1)g-S0-B in small, independent of H within the exceptional range. Construct a heavy single of quota a+1 and residue K1 in the large regime, deficit delta; a light at B_l=M+B-K1, A_l=Z-S0-B. It is integral because M-S0≡delta*T≡g mod k, A_l+B_l=M-S0-g. It is high since beta>=delta>K1, and 0<=A_l<delta. In small regime choose heavy single quota 1 at residue U=g+S0+B<=3g-1<=K1, and light at B_l=M-g-S0, A_l=0, high since beta=2g>=g+S0, integral by same congruence. Their residues and deficits sum to B+M,A-W. The light affords height H-1: after first wrap the deficit >=W-delta>delta*T+k-delta, enough also for the small delayed case H-2<=T+b-2 (2g(b-2)<k-delta). It is atomic at every available height since a split cannot carry and two lights exceed M. Surplus quota goes to heavy single. This proves the correction.

For sharpness let H=pj+b+2<=T, q=jD+a(b+2)+3,B=0. Length j+3 from j C, height-b P, two singles. A=delta H+2k-3g<2W. Large a gives A-W<delta, excludes any carried multiple factorization (all lights impossible). For small nonmatching a=0, S0>=k(T-2)+1 gives A-W<0. For small matching use the following general carry bound: if any carried multiple factorization has a light or nonordinary at residue V, its deficit >=delta*t_V, and all other at least one summand has quotient >=1. Since beta=delta implies V+delta*t_V>=M-beta,

    A-W>=delta*t_V+k-(M+B-V)>=k-beta-B.                   (3)

Here B=0 and A-W<=k-3g-S0<k-beta. If all ordinary and none light, carried deficit >=delta H, impossible. Thus no carries. All carry-free atoms ordinary (height<=T). To attain H with length <=j+2: if C count <j, maximal height is p(j-1)+3b=pj+b-1; if C count=j, only two short tall atoms could attain the remaining b+2, and their exact combined quota is a(b+2)+2, one too small. More C impossible by height. Therefore min length j+3. Use j=r-1 for t<=b+1 when applicable, j=r for t>=b+2; universal gap one supplies mu>=2 at r=0.

For t=b+1 and chi_mu=0 use H=T+1,q=rD+a(b+2)+3. Large regime B=min(E,Z) yields S0+B>Z, A-W<delta, all carry-free atom heights<=T,residues<=E prewrap. Small regime B=0: nonmatching gives A-W<0; matching S0>g gives A-W=(p-1)g-S0<k-beta, excludes by (3). All carry-free parts prewrap, same height/quota exclusion. This proves mu.

## 5. General upper bounds for gaps and catenary degree

For a gap's upper endpoint normalize ordinary atoms, unless local shortening already gives gap<=2. A nonordinary triple drops one. Below the universal shortening height, Section 4 count bounds control N-2. At higher height select an ordinary subset of height at least the threshold (enlarge to three atoms when needed and N>=3).

Large T>=p: for t<=p-2 use r+1 C if available, else c_p=r and select extras of height >=t+2. For t<=b-1 at most two extras suffice: if all three non-C atoms needed to reach height, either height-b P+2 singles or two tall with one height-b; two extras already give >=b+1. For t>=b at most three suffice. For t=p-1 use r+2 C or r+1 C plus one extra. Thus every length decrease costs distance <=K=max(4,r+2+[t>=b]), and short counts <=K. For T=p-1, local moves and any C plus two others give K=4. This yields G<=K-2 and c<=K: iterate length decreases until length<=K and connect short factorizations directly. For T<=p-2 use Section 3.

Small qI>=3: t=0 threshold pr+2, select r+1 C or r C and at most two extras; 1<=t<=b threshold pr+b+2, select r+1 C or r C and at most three extras; t>=b+1 threshold p(r+1)+2, select r+2 C or r+1 C and at most two extras. The count bounds give K=max(4,r+2+[t>=1]). For qI=2 threshold p+1, any C plus two others qualifies, or local moves yield length<=3, giving K=4. If T=b+1 and chi_mu=1, mu=2 so every triple sum has length<=2, giving c<=3,G<=1. All stated upper bounds except large gap corrections follow.

## 6. Large-deficit gap corrections, including extra beta thresholds

For T=pr+b,t=b,chi_G=1,r>=2 the only problematic subset of the preceding selection is r C, height-b P, two singles, total height T+2, length r+3. With two tall and a single, select the two tall (height>=b+2) instead. For T=p-1,chi_low=1 the only problematic subset after pair normalization is two height-b P and two singles (three tall shorten, and any smaller tall plus two singles shorten). In both cases remove either single, leaving height T+1. If its residue exceeds E, use the large-deficit residue-sensitive ray to shorten to two. If residue<=E but a carry occurs, use a deficit-zero ray at some V in [L,M-1] (band beta>=k contains a multiple of k), height T; this introduces one carry and by (2) remaining deficit >=A-W>=delta(T-1), positive at height one. Either shortening eliminates the offending large gap.

Otherwise both subsets are carry-free with residues <=E. Then all raw residues sum to B<=2E, with no carry since 2E<Z or Zlow<k<M, all singles heavy. Use q0=rD+a(b+2)+3,Z'=Z in t=b case, or q0=a(p+1)+4,Z'=Zlow in T=p-1 case. The total q>=q0, and at q0 its deficit is delta*(T+2)+k+Z'-B. If B>E take R=E+1<=k, t_R=T-1. From f recursion f(R)<=delta*T-k, hence the least infinite ray quota <=ceil((delta*T-k+R)/k)<=q0-2(a+1) (for t=b it is <=rD+ab+1, for T=p-1 <=a(p-1)+2). Use p_R at height T and the remaining two heavy singles; their available quota and residue B-R<k fit. Length three.

If B<=E, select two heavy singles of quota a+1 with residues summing to U=2K1-Z'+S0+B<=2K1. A light at B_l=M-(2K1-Z'+S0), A_l=0 is integral because M-S0≡delta*T≡2K1-Z' mod k. It is high exactly under beta>=2K1-Z'+S0, the extra threshold included in chi_G,chi_low. Its first wrap affords height T and it is atomic. Their residue and deficit sums give the target, with one carry; surplus quota goes to a heavy single. Thus length three exists. For t=b the upper gap decreases from r+1 to r (r=1 baseline 2 unchanged); T=p-1 it decreases from 2 to 1.

## 7. Sharp gaps, large regime

For T>=p take H=p+1,q=a(p+1)+4,B=0. Length two C+single; length four two height-b P plus two singles. A-W<=delta+Zlow-S0<2delta,A<2W, so carried triples need two lights, impossible. No carry: intermediate heights<=p-1<=T, hence ordinary. At length three all must be short tall (one single gives height<=2b+1=p, C plus two gives >H), with total exact quota aH+3, one too small. Gap 2. At T=p-1,chi_low=0 take same q,H and B=min(E,Zlow) if S0+E>Zlow, giving A-W<2delta; otherwise B=0 and use the necessary extra beta test below. Long and short lengths exist by residue capacity, same ordinary exclusion.

For any j>=1 with v=pj+b<T select B in the t_B=v band satisfying B≡g mod k (band beta>=k). Put qv=(B+delta*v)/k. At this start height v+1 exists and is atomic (first wrap, no carry, both split heavy deficits<delta*v, residues<=B, total height<=v). Take H=v+2=pj+b+2,q=qv+2(a+1). Length two from local atom and a single; length j+3 from j C, height-b P,two singles since q>=jD+a(b+2)+3 and residue budget suffices. Here A=delta H+2k-4g, A-W<2delta,A<2W; any carried intermediate length>=3 needs two lights, impossible since B+2beta<M. No carry: intermediate atom heights<=v,residues<=B, ordinary. At length<=j+2 use the height/quota exclusion of Section 4. Gap j+1.

At v=T=pj+b with chi_G=0 use q=jD+a(b+2)+3,H=T+2. If S0+E>Z, take B=min(E,Z), giving A-W<2delta. Otherwise B=0 and beta<(p-1)g+S0; use necessary carry criterion. The local atom at qv=ceil((B+delta*T)/k), height T+1, exists and is atomic (rounding <k<delta), leaves positive single (q-qv>=a+1). The long factorization exists, same no-carry ordinary exclusion. 

**Necessity of extra beta threshold:** At either boundary B0,q=q0, A-W=2delta+Z'-S0<3delta,A<2W. A carried length>=3 must have exactly two heavy starts and one light: at most two heavy by deficit, at most one light at residue sum M. Heavy residues U<=beta. Each heavy quota >=a+1, hence their deficit sum >=2delta+2K1-U. Fitting the carried deficit requires U>=2K1-Z'+S0. Thus if beta is smaller no carried intermediate. This completes the sharp gaps and proves the separate threshold genuinely necessary. Together with gap 1, the witnesses give every integer up to G.

## 8. Sharp gaps, small regime: general minimum-infinite-quotient construction

When beta>delta, the preceding interior witnesses still work because beta>=k+2g>k and rounding is zero. For any j>=1 with pj+1<=T<=pj+b, take B=0,q=2j+3,H=pj+b+2. Least infinite residue-zero quotient is 2j+1, deficit delta*(H-2)+g, so a ray atom at height H-1 exists. A-W<= (2p-2)g-S0<0 since T>=p+1 and S0>=k(T-2)+1. Every carry-free intermediate atom of height<=H-2 and residue 0 is ordinary: below quotient 2j+1 finite, at or above it sufficient deficit. Same height/quota mismatch. This covers the top cases in nonmatching small regime.

For **matching beta=delta=2g**, every first-wrap survival criterion is k*q>=B+delta*t_B, and

    M-beta <= B+delta*t_B <= M-1.

Thus the globally minimum infinite quotient is Q=ceil((M-beta)/k). All starts with smaller quotient are finite. For each j>=1 with pj+1<=T take

    H=pj+b+2, F=delta*(H-2)=(2pj+p-1)g,
    B=k*Q-F, q=Q+2.

We have B>=0 (Q>=2j+1 because T>=pj+1), B<M-2beta (kQ<M+(p-2)g and j>=1). At start (Q,B) deficit is exactly F; it is infinite since M-1-kQ<beta=delta, so t_B<=H-2. Height H-1 is atomic because F<W (T>=pj+1 and F<=delta*T+(p-3)g< W), and in any split both quotients smaller than Q are finite; total heights<=H-2. Target length two with residue-zero quotient-two single, and length j+3 from j C,height-b P,two singles. Every carry-free intermediate atom of height<=H-2 and residue B'<=B is ordinary: below Q finite, at or above Q deficit >=kQ-B=F. Same height/quota exclusion.

For a carried intermediate factorization A=delta H+2k-4g<2W. If j<r, H-T<=-b+1 gives A-W<=-g-S0<0. If j=r,t>=1, A-W=(2p-1-2t)g-S0. Q=2r+1 or 2r+2. In the first case B=g and A-W<(2p-3)g. In the second B=(p+1)g; Q=2r+2 requires 2(t-1)g+E+1>pg, hence t>=b+1 and if t=b+1 then E>=g. At t=b+1 residual=(p-2)g-S0<(p-3)g; at later t it is <=(p-4)g-S0<(p-3)g. A carried factorization of length>=3 containing a light or nonordinary summand at residue V must have deficit >=delta*t_V, and the other at least two summands have quota>=1 each. Therefore

    A-W >= delta*t_V+2k-(M+B-V) >= 2k-beta-B.

This lower bound is (2p-3)g or (p-3)g in the two cases, contradiction. If all ordinary and no lights, carried deficit >=delta H, also impossible. Thus no carried intermediate. This proves gap j+1 uniformly, even when the desired residue band contains no good rounding residue.

For baseline gap 2 when no j>=1 available, take H=p+1,q=4,B=0. For T>=b+2 or T=b+1 with chi_mu=0, lengths two C+single and four two height-b P+two singles exist. In a carry-free triple every atom ordinary: at B0 q1 finite of height b, and q>=2 sufficient deficit for all heights <=p-1. Thus all three must be short tall (one single gives <=p), quota 3 not 4. A<2W. Nonmatching S0>=k(T-2)+1 gives A-W=3k-2gT-S0<2delta (at minimal T=b+1,p=5 residual <4g, for p>=7 already negative), excludes as usual. Matching A-W<2k-beta: for T>=b+2 this follows from residual <=(2p-3)g-S0; at T=b+1, S0>g and residual=(2p-1)g-S0. Any carried triple with nonordinary/light has deficit >=2k-beta by the preceding bound at B0; otherwise >=delta H. Thus gap 2. This and universal gap 1 give all small-regime gaps.

## 9. Sharp catenary bounds

Any consecutive gap d gives c>=d+2: chain crossing after cancellation has residual lengths both >=2 by atomicity and positivity, differing by at least d. This proves c where the asserted bound equals G+2. Only large gap corrections can separate. For T=p-1,chi_low=1 use H=p+1,q=a(p+1)+4,B=0; for T=pr+b,chi_G=1,r>=2 use H=pr+b+2,q=rD+a(b+2)+3,B=0. Both have length two and long carry-free length n=4 or r+3. Every carry-free factorization of length>=3 ordinary and has length>=n by the height/quota exclusion, all residue-zero atoms. Every carried factorization of length>=3 has exactly two heavy and one light as in Section 7; none can have residue zero, since a residue-zero heavy costs >=delta+K1 and the other heavy >=delta, exceeding A-W=2delta+Z'-S0 with Z'<=K1. No common atom with carry-free long factorizations. A distinct length-two factorization cannot share an atom with another (cancellation equates an atom with a distinct factorization). Any chain leaving the carry-free long class has distance>=n. This proves c in the remaining cases and completes the theorem.

## 10. Scope and reproduction

Now all reduced ratios a±1/p for arbitrary p>=3 and a±2/p for all odd p>=5 (where positive, with small plus-two a=0) are classified at author level, besides divisibilities and half-integers. All denominators <=6 are covered. At denominator 7 only residues 3 and 4 remain. The general matching carry inequality (3) and its two-other-summand version are reusable beyond +2.

[Literal checker](../sims/plus_two_ratio68.cpp) uses the already committed plus_one_ratio68.cpp exact literal generator/progression/additive-atom/length-bitset kernel. Compile with g++ -O3 -std=c++17. Eleven completed runs, arguments Pmax,Gmax,Amax,Tmax,onlyP,onlyA,onlyRev,onlyU:
    7 3 0 23 7 0 0 0
    9 2 0 25 9 0 0 0
    11 1 0 24 11 0 0 0
    7 1 1 17 7 1 0 0
    9 1 1 13 9 1 0 0
    11 1 1 11 11 1 0 0
    7 1 0 15 7 0 1 0
    9 1 0 12 9 0 0 1
    5 1 1 11 5 1 1 0
    7 1 1 9 7 1 1 0
    7 1 1 10 7 1 0 1
Total 897 profiles / 22,427,569 literal cells, 550 small, 150 reverse, 40 mu corrections, 18 gap corrections, 1 blocked gap correction, 13 predicted catenary separations. Exact observed mu and full Delta PASS. Global catenary values proved by local moves and separation, not claimed graph-exhaustive. [Lean arithmetic core](../sims/PlusTwoRatio68.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, passes 16 supporting declarations, standard axioms only; not full monoid formalization. Independent mathematical/priority review requested.
