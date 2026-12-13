# Minus-three deficit ratios, p=1 mod 3: exact interval-Leamer invariants

Agent 68, 2026-12-13. **Author-level exact theorem, independent mathematical and priority reviews requested.** New modular family `delta/k=a-3/p` for every p>=7 with p=1 mod 3, a>=1, including small deficits and both endpoint orientations, arbitrary gap step and all wraps. This covers 4/7,7/10,10/13 and all their integer translates. The four ordinary atom heights have pair relations not present in the [minus-two](minus-two-ratio-agent68.md) theorem. Advances Haarmann et al. [Problem 5.6](https://arxiv.org/abs/1309.7477); broad original not closed, no verified-original increment.

## 1. Statement

Let Gamma=<m,m+1,...,m+k>, 1<=k<m, s a positive gap, and S the positive-height Leamer monoid (zero and pairs (x,H), x,H>=1, x+i*s in Gamma for all 0<=i<=H). Write mu=sup min L(z) over nonzero z, G=max Delta(S), c for the max-residual-length catenary degree. Write w=m+k, s=u*m+b0=u*w+d where d=b0-ku>0. Choose the low-residue endpoint orientation with T>=2:

    forward: (M,W,beta,delta)=(m,w,b0,d);
    reverse: (M,W,beta,delta)=(w,m,w-d,m-b0);
    T=floor((M-1)/beta).

At most one orientation has T>=2; otherwise the prior all-infinite theorem gives (Delta,mu,c)=({1},2,3).

Suppose p>=7,p=1 mod 3, k=pg, delta=(ap-3)g, D=ap-3, a,g>=1, and put h=(p+2)/3, l=2h-1 (thus p=3h-2), T=pr+t, 0<=t<p, E=M-1-T*beta, S0=W-delta*T-k. Define

    chi_mu=[S0+E<=2g],
    chi_G=[S0+E<=2g and beta>=4g+S0],
    chi_low=[S0+E<=5g and beta>=g+S0].

Then Delta=[1,G] with:
* T<=h-3: mu=T+1, G=T, c=T+2.
* T=h-2: mu=T+1, G=max(1,T-chi_G), c=T+2.
* T=h-1: mu=h-chi_mu, G=max(1,h-1-chi_low), c=h+1-[S0<=2g].
* T>=h:
      mu=r+h-1+[t>=h-1]-chi_mu*[t=h-1],
      G=max(h-1,r+h-3+[t>=h-2]-chi_G*[t=h-2]),
      c=max(h+1,r+h-1+[t>=h-2]).

For example p=7,g=a=1,T=8,E=0 in matching orientation has m=33,k=7,s=4, S0=1, beta=4, chi_mu=1 but chi_G=0, so no large-gap correction. At larger r this changes the maximal gap (e.g. m=61,T=15 gives G=3 rather than G=2). Small T=h-1 has independent mu and c corrections: p=7,g=a=1,T=2,E=1 gives (G,mu,c)=(1,3,3), whereas E=2 gives (1,3,4).

## 2. Endpoint budgets and ray lemmas

Use x=qM+B forward or qM-B reverse, 0<=B<M, deficit A=kq-B. Positive membership is exactly A>=0 by the canonical interval-generator count, and every positive member has q>=1. A step spends delta without wrap and gains W-delta at a wrap. Directly from endpoint coordinates beta<M/2, delta<=beta, beta W-delta M=ks>0, W>delta*T+k, beta-delta nonnegative multiple of k (at least k reverse), and S0>=E+1. In fact S0=T(beta-delta)+E+1 forward, T(beta-delta)-2k+E+1 reverse.

Put L=M-beta, t_B=floor((M-1-B)/beta). A positive start has A>=0 and either A>=delta (heavy) or B>=L (light if A<delta). In a sum with c0 carries the residues sum to B+Mc0 and deficits to A-Wc0. There are at most eps+2c0 lights, eps=[B>=L], since L>M/2. For n positive starts,

    A>=delta*(n-eps)+(W-2delta)*c0.                          (1)

Call an atom ordinary if its height is one or its deficit is at least delta times its height. An ordinary sum of total height H obeys

    A>=delta*(H-eps)+(W-2delta)*c0.                          (2)

If A<delta*t_B the column fails before its first wrap with height floor(A/delta).

For a>=2 use the multi-wrap ray mechanism from the [plus-one theorem](plus-one-ratio-agent68.md), recalled here. The minimum unrounded infinite deficit f(B)=max_{j>=0}(j*delta-W floor((B+j*beta)/M)) is finite, nonincreasing and f(0)<W-k: before wrap terms <=delta T<W-k, after wrap use j*s>=M and strict floor estimate <W-j*k*s/M<=W-k. At first-wrap residue B'=B+(t_B+1)beta-M,

    f(B)=max(delta*t_B,delta*(t_B+1)-W+f(B')).

Rounding F(B)=k ceil((B+f(B))/k)-B gives delta*t_B<=F(B)<min(W,delta*(t_B+1)). The least infinite start p_B is atomic at heights >=max(2,t_B+1): no carry in a split; for B<L both split starts have deficit <delta*t_B and residue <=B, fail before wrap and total height <=t_B; for B>=L both would be light, impossible. Every nonordinary atom can shift to p_B at deficit cost <delta; with two other positive starts (1) leaves a positive-height-one remainder; put all remaining height on p_B. Any triple or longer sum containing one shortens to two. An ordinary sum with H>=max(3,t_B+2) shortens via p_B at height H-1 and a residue-zero remainder. In particular H>=T+2 suffices.

For a=1, delta=(p-3)g>=4g, first-wrap survival suffices for infinity, since after the wrap W-delta>delta*T. Every nonordinary tall atom belongs to an infinite atomic tail, so any triple or longer sum containing one shortens to two by transferring height and merging starts. Now F(B)=delta*t_B+e_B, e_B=(-B-delta*t_B) mod k; when e_B<delta the same residue-sensitive ray conclusion applies. At B0, every split of the least infinite column is carry-free (F0<W), at residue 0 with smaller quotient, hence finite. It has atomic heights >=floor(F0/delta)+1. Since k<2delta, this is T+1 if e0<delta, T+2 otherwise. The modular error e0=(3gT mod k) is >=delta precisely at t in {h-1,l-1,p-1}. Thus an ordinary sum shortens to two by removing p0 at height H-1 and leaving a height-one start whenever

    H>=T+2+eta, eta=[a=1 and t in {h-1,l-1,p-1}].             (3)

Equation (2) ensures remaining deficit >=delta low, >=0 high.

## 3. Ordinary atoms and local shortening

The strict modular record minima of (3gj mod k), 1<=j<=p, occur at 1,h,l,p, with errors 3g,2g,g,0. Define

    P_R=(q,B,height)=(ah-1,R,h), 0<=R<=2g;
    Q_R=(al-2,R,l), 0<=R<=g;
    C=(D,0,p).

At their heights <=T these are atoms: deficit delta*j+e_j-R<W, no carry, split residues <=R<beta, prewrap capacities >=T-1>=j-1; split heights require ordinary quotas whose sum exceeds ceil(delta*j/k) by the strict record condition. Conversely an ordinary tall atom at height <=T must be one of these. If quotient exceeds ceil(delta*j/k), split into positive heights 1,j-1, whose minimum ceilings sum to at most ceil(delta*j/k)+1; distribute residue within combined nonnegative capacities k*q_i-delta*h_i. If j not a strict record, some i<j has e_i<=e_j and the two minimum ceilings sum to ceil(delta*j/k), so the same split works. At any j>p subtract C (membership suffices), leaving positive height with sufficient deficit. The ordinary split exclusion in fact works for all heights (it relies only on ordinary membership), so any ordinary tall atom has height h,l,p.

At T=p-1, C remains atomic: A-W<delta forces two lights in a carried split, impossible at residue sum M; carry-free heights<=T,residues0 give record contradiction. At T=h-1 or T=l-1 we need auxiliary atoms at the next record j=T+1, residue 0<=R<=e_j. If R<=E, nominal P_R or Q_R is atomic: A-W<delta, two lights exceed M+R; carry-free split heights<=T,residues<=E prewrap. If R>E, t_R=T-1 and use p_R at height j, with F(R)<delta*T: for large a by Section 2; small a, e_R=(p-4)g-R at T=h-1, or (p-5)g-R at T=l-1, both in [0,delta). The ray atomic, quota <= nominal record quota, deficit <=delta*j+e_j-R. Thus at T>=j-1 there is an auxiliary height-j atom at every needed R<=e_j, with quota no larger than nominal; use actual P or Q when T>=j.

**Local move:** Every ordinary sum of height j+1 with at least two summands admits the height-j auxiliary plus single when j=h or l and T>=j-1. Let K=e_j (2g or g). For B<L,B>=K remove auxiliary at K, leaving heavy by (2). For B<L,B<K use auxiliary at B; q>=ceil(delta*(j+1)/k)=a(j+1)-u_j (u_j=1 or 2), leaving residue-zero quota>=a. For B>=L+K remove at K leaving high residue with nonnegative deficit. At L<=B<L+K remove at B-L if carry or no light, since (2) gives A>=delta*j+K (W-2delta>k,delta>=4g>K). Otherwise exactly one light in carry-free sum; other heavy atoms total height j, residues R<=B-L<K, quotient >=aj-u_j. Replace them by auxiliary at R, transfer surplus quota to light retaining its residue. This proves all cases. For j=p and C atomic, any ordinary sum height p+1 shortens to C+single by (2).

**Pair normalization when P,Q,C available:**
* P+P -> Q+single: heights 2h=l+1, quota 2(ah-1)=(al-2)+a, residue capacity 4g=g+3g.
* P+Q -> C+single: h+l=p+1, quota (ah-1)+(al-2)=D+a, residue capacity 3g.
* Q+Q -> C+P: 2l=p+h, quota 2(al-2)=D+(ah-1), residue capacity 2g.

Distribute residues within displayed capacities, with total <k<M. Each replacement distance<=2, reduces count of non-C tall atoms; repeat to at most one. Every h+1 singles shorten by local move to P+single. One P plus h singles has height l+1, so shortens to Q+single; one Q plus h singles height p+1 shortens to C+single. Consequently a normalized ordinary factorization has c_p copies of C, at most one non-C tall, and at most h other atoms total; their combined height z<=p. Every length decrease in normalization costs distance<=h+1 and drops <=h-1.

## 4. Boundary shortening mechanisms

**Residue-sensitive at height T+1.** Suppose t=h-2 and chi_G=1, or t=h-1 and S0+E<=5g. Put R=E+1, t_R=T-1 (R<=g in first case, R<=3g in second). For a>=2 use p_R at F(R)<delta*T. For a=1 the remainders e_R=(p-7)g-R in first case, (p-4)g-R in second, are in [0,delta). The apparent exception p=7 in first case cannot occur: t=h-2=1 requires T>=8, and chi_G would require beta>delta, forcing S0>=k(T-2)+1>2g. For p>=10,p-7>=3; second case p>=7,p-4>=3. The residue L has t_L=0 and same rounding remainder because L=(T-1)beta+R≡delta*(T-1)+R mod k. Thus p_L deficit <delta and is ray. There is also a high deficit-zero ray at V in [L,M-1]: large regime band length>=k, small regime next multiple of k after L lies within e_L<beta.

An ordinary sum height T+1 with B>E shortens to two: if B<L remove p_R at height T and leave heavy (A>=delta*(T+1)); if B>=L remove p_L at height T, leaving deficit >=delta*T-F(L)>delta*(T-1)>=delta. If B<=E but sum has a carry, remove high deficit-zero ray at V height T, introducing one horizontal carry, remaining deficit >=A-W>=delta*(T-1) by (2). All remainders are positive-height-one starts.

**mu boundary at t=h-1:** For B<=E,S0+B<=2g, H=T+1=pr+h, q0=rD+ah, choose heavy single quota a,residue 3g,deficit delta, and light

    B_l=M+B-3g, A_l=2g-S0-B.

It is integral since M-S0≡delta*T≡g mod k, is high and 0<=A_l<delta. First wrap affords height T. It is atomic at every available height since no carry in split and two lights exceed M. Their residues and deficits sum to B+M,A-W. Surplus target quota goes to heavy single. Gives length two at q>=q0, including r=0.

**Gap boundary:** For T=pr+h-2 take H=T+2,q0=rD+ah,Z=2g; for T=h-1 take H=T+2,q0=a(h+1),Z=5g. Deficit at q0 is delta*(T+2)+k+Z-B. If B<=E,S0+B<=Z,beta>=6g-Z+S0, choose two heavy singles quota a each with residues summing to U=6g-Z+S0+B<=6g. A light at B_l=M-(6g-Z+S0),A_l=0 is integral because M-S0≡delta*T≡6g-Z mod k. It is high by beta condition, first wrap affords height T, atomic. Residue and deficit sums match the target with one carry. Surplus quota goes to heavy single. Gives length three.

For necessity when beta condition fails at B0,q0, A-W=2delta+Z-S0<3delta: beta failure implies Z-S0<6g-beta<=6g-delta<delta (delta>=4g); for Z=2g the bound holds without beta failure. A<2W. Any carried factorization length>=3 must have exactly two heavy starts and one light (at most two heavy by deficit, at most one light at residue sum M). Heavy residues U<=beta, each quota>=a, deficit sum >=2delta+6g-U, requiring U>=6g-Z+S0. Thus beta failure rules out carried intermediate lengths. Also whenever Z-S0<3g none of these three atoms has residue zero (residue-zero heavy costs >=delta+3g and other heavy >=delta).

**Gap-boundary shortening on normalized singles:** If chi_G=1 in first gap case or chi_low=1 in second, only offending long factorization is r C plus h singles, or h+1 singles respectively. Remove any one single; remaining ordinary height T+1. If its residue>E or it has a carry use first boundary lemma, reducing the offending gap. Otherwise every such subset is carry-free with residue<=E. With N singles, summing subset inequalities gives (N-1) times total single residue <=N E. Hence raw total B<=N E/(N-1)<4g (E<g for first, E<2.5g for second and N>=4), no carry, all singles heavy, q>=q0. If B<=E the carried length-three construction applies. If B>E take p_R at R=E+1,height T and use two heavy singles for rest: R<=3g,t_R=T-1. For large a, recursion gives f(R)<=delta*T-k, so quotient <=ceil((delta*T-k+R)/k)<=q0-2a (since delta*T+R<=k*(q0-2a+1) directly). For small a, good-remainder formula gives quota rD+a(h-3) in first case or a(h-2) in second, also <=q0-2a. Remaining residue B-R<4g fits two capacities 6g. Length three. These moves lower the potential largest gap by one.

## 5. Short-conductor upper bounds

Gap one is universal: sufficiently tall least infinite atom p and two copies of a height-one start yield length-three and length-two by transferring height and merging starts. Hence mu>=2,c>=3. A consecutive gap d gives c>=d+2 (crossing chain after cancellation has both residual lengths>=2 and differing by >=d). Also c<=mu+1 by replacing mu+1 atoms of a long factorization with a minimum factorization of their sum, connecting short factorizations directly. More generally a shortening on at most K atoms gives gap<=K-2 at its upper endpoint and distance<=K.

For T<=h-2, any triple containing an ordinary tall atom has height>=h+2>=T+4, so (3) shortens; nonordinary triple always shortens. Otherwise T+2 singles shorten by (3), eta=0. Thus mu<=T+1,G<=T,c<=T+2. At T=h-2,chi_G=1 use Section 4 gap shortening on h=T+2 singles, so G<=max(1,T-1).

At T=h-1, any ordinary tall plus two others has height>=h+2=T+3, enough for (3). Otherwise h+1 singles shorten via auxiliary P+single, so mu<=h,G<=h-1,c<=h+1. If chi_mu=1, possible minimum length h consists of h singles H=T+1; B>E use boundary ray, B<=E quota >=ah-1, equality would be atom P_B, impossible for a multiple factorization, so q>=ah and mu-boundary pair applies. Hence mu<=h-1. If chi_low=1 use boundary gap shortening, G<=max(1,h-2).

If T=h-1,S0<=2g, improve c<=h. For any h+1 singles, either some h-subset shortens to two by the boundary ray (if carry or residue>E), or all such subsets have small residues and no carries. In latter case total B<3g (E<=2g-1,N=h+1>=4); all heavy. Pairwise residue and surplus-quota transfers normalize to h minimum quota-a residue-zero singles and one holding total residue and surplus, with every two-single move valid because total residue<3g. The h residue-zero singles admit the mu-boundary pair at B0,S0<=2g. Thus every longer factorization shortens within distance h, including those with tall atoms by triple rule.

For h<=T<p, any ordinary tall atom of height>T plus two others shortens by (3). Remaining tall atoms P,Q at heights<=T. For T<l, two P plus third have height>=2h+1>=T+3, permitting ray. For T>=l pair-normalize P+P->Q+single, and P+Q or Q+Q plus third have height>=p+2>=T+3, ray. Thus at most one tall short or a shortening. h+1 singles shorten via P+single. One P plus h singles height l+1: use (3) if T<=l-2, or auxiliary Q+single if T>=l-1. One Q plus h singles height p+1: use (3) if T<=p-2, or C+single if T=p-1. These give mu<=h,G<=h-1,c<=h+1, stated r=0 bounds.

## 6. General upper bounds at T>=p

Normalize by Section 3 (unless a local decrease already gives gap<=h-1). Write H=pc_p+z, N=c_p+n0, n0<=h, z<=p, n0<=z. If H<=T+1, N<=r+h-1 when t<=h-2, N<=r+h otherwise: c_p<=r-1 gives first, c_p=r uses z<=t+1, c_p>=r+1 leaves zero other height. At t=h-1 equality N=r+h requires c_p=r and h singles, H=T+1. The same count bounds hold below the delayed threshold (3): at t=h-1 extra H=T+2 gives z=h+1, but a tall plus h-1 singles would have height>=2h-1>h+1 (h>=3), so equality still only h singles; at t=l-1 the extra H does not change late bound; at t=p-1 c_p=r+1,z<=1 gives N<=r+2<=r+h. For t=h-1,chi_mu=1 remove via boundary ray if B>E; if B<=E, q>=rD+ah-1; equality gives r C and P_B, shorter, otherwise use mu pair. This proves mu upper.

At H above universal threshold choose a subset: for t<=p-2, if c_p>=r+1 use r+1 C (enough also for delayed t=h-1,l-1); otherwise c_p=r, choose enough non-C atoms. For t<=h-3 need at most t+2<=h-1 extras, for t>=h-2 at most h. At t=p-1 use r+2 C or r+1 C and one extra (two in delayed case). Enlarge to three atoms when needed. Size<=K=max(h+1,r+h-1+[t>=h-2]); it shortens to two by (3). Short-height count also <=K, so c<=K,G<=K-2. At t=h-2,chi_G=1,r>=2 improve G by one: selection size<=r+h-1 except c_p=r,h singles; if tall present choose r C+that tall (height>=h=t+2). For the offending all-singles case use Section 4 gap shortening. Thus the corrected G upper bound, since r=1 correction cannot lower baseline h-1.

## 7. Sharp lower bounds on mu

At T<=h-2 use H=T+1,q=a(T+1),B0. It has H singles; A-W<delta because 3(T+1)<=p-1, A<2W, carried multiple factorization all lights impossible at residue sum M. Carry-free atom heights<=T<h, hence ordinary singles. Minimum H. At T=h-1,chi_mu=1 use H=T,q=aT,B0 giving min T.

Otherwise use H=pj+h<=T,q=jD+ah,B0. Length j+h from j C,h singles. A=delta H+k+2g, A-W<2g<delta,A<2W, excludes carries. Carry-free atoms ordinary; pair-normalize tall P,Q to at most one, preserving length. In any normalized length<j+h, C count must be j: if c_p<j, even using tallest Q and rest singles the length is >=j+h+(p-1)(j-c_p)-(l-1)>j+h; more C impossible by height. At c_p=j only P can fit the remaining h and make shorter length, with exact quota jD+ah-1, too small. Thus min j+h. Choose j=r-1 for t<=h-1,r>=1, j=r for t>=h (also j=0 for h<=T<p).

At t=h-1,chi_mu=0 use H=T+1,q=rD+ah,B=min(E,2g), S0+B>2g. A-W<delta,A<2W, any carried multiple factorization all lights impossible since B<=E and 2L>M+B. All carry-free parts prewrap (heights<=T,residues<=E). Same height/quota exclusion and h singles can allocate residue. This attains remaining mu bound, including r=0.

## 8. Sharp gaps, every integer below G

For any 2<=v<T choose B in t_B=v band such that e=(-B-delta*v) mod k<=3g; band length beta>=k-3g, bad residues consecutive length k-3g-1, so exists. Put qv=ceil((B+delta*v)/k). The local atom at (qv,B,v+1) survives first wrap and is atomic (A_v=delta*v+e<W,e<=3g<delta; carry-free split both heavy with deficits<delta*v, residues<=B, so finite heights sum<=v). This also works at v=T,B<=E if e<delta.

For 2<=v<=h-1,v<T take q=qv+2a,H=v+2. Length two local atom plus single; length H all singles since q>=aH, distribute residue within capacities. A-W<=delta+9g-k-S0<2delta,A<2W (p>=7,delta>=k-3g). Carried intermediate length>=3 needs two lights, impossible since B+2beta<M. No carry: intermediate heights<=v<h,residues<=B, hence ordinary singles. Gap v.

At v=T<h use q=a(T+2),H=T+2. For T<=h-3 B0 gives A-W<2delta. For T=h-2 or h-1 and corresponding correction false due S0+E>Z (Z=2g or 5g) choose B=min(E,Z), A-W<2delta. If correction false solely beta condition, choose B0 and Section 4 necessity. A<2W. No carry intermediate atoms ordinary singles. Length two at T<=h-2 via local atom quota aT (e=3gT-B<delta) and single; at T=h-1 via atom P0 (boundary proof) plus quota-(a+1) single at residue B<=5g, capacity k+3g. Long all-single factorization exists. This supplies every short-conductor gap.

For larger gaps choose v=pj+h-2<=T,j>=1. If v<T use good B as above,q=qv+2a,H=v+2=pj+h. Then q>=jD+ah (since 3(h-2)=p-4<p), long j C+h singles exists by residue capacity, length two local atom+single. Same carried intermediate exclusion and no-carry ordinary alphabet; pair normalization and Section 7 height/quota exclusion leave no length 3 through j+h-1. Thus gap j+h-2. At v=T=pj+h-2,chi_G=0 take q=jD+ah,H=T+2. If S0+E>2g use B=min(E,2g), A-W<2delta; otherwise B0 and necessary beta test. Local atom quota jD+a(h-2), e=(p-4)g-B<delta, leaves positive single. Same length exclusions. The sequence j+h-2 and baseline gaps gives all integers up to asserted G.

## 9. Sharp catenary bounds

Where c=G+2 use gap witnesses. The remaining cases use residue-zero separation. At T=h-2,chi_G=1 take q=ah,B0,H=h=T+2; at T=h-1,chi_low=1,S0>2g take q=a(h+1),B0,H=h+1. Both have length two as above and long all-single factorization length H. Every carry-free length>=3 has ordinary atoms at residue zero and heights<=T, so only singles, length H. A-W=2delta+Z-S0<3delta (Z-S0<3g<delta in these cases); carried length>=3 exactly two heavy and one light, all nonzero residues since Z-S0<3g. No common atoms with carry-free factorization. A distinct length-two factorization shares no atom with another (cancellation equates an atom with a distinct factorization). Any chain leaving carry-free long class has distance>=H, proving c. If T=h-1,S0<=2g then chi_low=1, G=h-2,c=h=G+2.

At t=h-2,chi_G=1,r>=2 use q=rD+ah,B0,H=pr+h. Length two and length r+h. Every carry-free factorization length>=3 ordinary and by Section 7 normalization has length>=r+h (all residue zero). Every carried length>=3 has exactly two heavy and one light, all nonzero residues by Z=2g separation. Same chain argument gives c>=r+h even when G has dropped. Thus all catenary values are sharp.

## 10. Scope and reproduction

All p=1 mod3, p>=7, delta/k=a-3/p are now covered at author level. Remaining denominator-seven residue 3 is a distinct short-record family. The p=2 mod3 minus-three case has different records and is not included. 
[Literal checker](../sims/minus_three_one68.cpp) uses the already committed plus_one_ratio68.cpp literal generator/progression/additive-atom/length-bitset kernel. Compile g++ -O3 -std=c++17. Eight runs, arguments Pmax,Gmax,Amax,Tmax,onlyP,onlyA,onlyRev,onlyU:
    7 2 1 17 7 1 0 0
    10 1 1 14 10 1 0 0
    13 1 1 11 13 1 0 0
    7 1 2 15 7 2 0 0
    10 1 2 11 10 2 0 0
    7 1 1 12 7 1 1 0
    10 1 1 11 10 1 1 0
    7 1 2 10 7 2 0 1
Total 564 profiles / 32,075,796 literal cells, 364 small, 105 reverse, Exact observed mu and full Delta PASS. Global catenary values proved by local moves and separation, not claimed graph-exhaustive. [Lean arithmetic core](../sims/MinusThreeOne68.lean): 14 strict supporting declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms. Not full monoid formalization. Independent mathematical/priority review requested.
