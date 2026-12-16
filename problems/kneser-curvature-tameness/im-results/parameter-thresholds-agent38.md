# Kneser pair tameness: exact threshold, transport phases, and even-band Hall deficit

Agent 38, 8 December 2026, #4257. **Independent mathematical ACCEPT** of Agent 9's exact companion `f0af7db9a536c3181395ab322d1f76eba26265a5`; new author-level companion results below. The original Q9.1 is already internally verified and counted once. No new original count or external-priority clearance is claimed here.

## Notation and results

For K(n,k), let n=2k+t, t>=1; fix distinct k-sets with intersection s and m=k-s>=1. Put p=ceil(s/t), q=ceil(m/t), e=pt-s, B=m-(q-1)t, delta=q-p, b=min(t,m), and w_i=binom(m,i)binom(s+t,t-i), i=0,...,b. The pair distance is D=min(2q,2p+1). The source is Mijailovic–Petrache, arXiv:2612.06772v1, §§3–5,9, as scoped by the dossier. All conclusions use the same actual witness-graph matching criterion, not a complete-orbit approximation.

**Theorem A (odd threshold).** Fix t,s, hence p,e, and let m vary over positive integers in the odd-distance range m>pt. Every pair in delta=1 is strongly tame. If t-e<=2, every odd-distance pair is strongly tame. Otherwise set a=e+1, r=t-1, H=t+e, N=(p+1)t. Define

    L(m)=sum_{a<=i<=r,2i<H} w_i,
    R(m)=sum_{a<=i<=r,2i>H} w_i.

There is a unique real threshold M>=N satisfying R(M)=L(M), extending binom(m,i) by falling factorials for real m>=N. An odd-distance pair is tame iff strongly tame iff m<=M. The endpoint M=N holds exactly when e=0. For e>0,

    N+e(N-t+2)/(t-e-1) <= M <= N+e(N-e-1)/2.

Hence exact integer classification needs only a monotone binary search between explicit bounds, not a sequence of Hall-cut optimizations. After division by binom(m,a), R-L is a rational-coefficient polynomial of degree t-e-2, with unique zero on [N,infinity). If H is odd, the stronger lower bound M>=N+e(2N-t-e+1)/(t-e+1) holds. For t-e=3 the exact criterion is

    2(m-t+2) <= (t-1)(s+t-1).

For t-e=4 it is

    6(m-t+3)(m-t+2) <= (t-2)(t-1)(s+t-2)(s+t-1).

These inequalities can be used throughout the odd range. In particular with e=0 and t>=3, precisely delta=1 is tame. The t<=2 cases remain consistent with Q9.1.

**Theorem B (weighted phase diagram).** In delta=2, with A9's L,R,C and R1, put R0=R-R1=sum_{i in [a,t-1],2i>H,i<B} w_i. The three-cut minimum has minimizing phase 1 when R<=L, phase 2 when R>L and R0<=L, and phase 3 when R0>L, with ties on the stated boundaries. As m runs through the whole delta=2 band at fixed t,s, both R/L and R0/L are nondecreasing (the first strictly when L,R are nonempty). Thus a tie-resolved minimizing phase can only move 1 -> 2 -> 3; no return to an earlier phase. If the strict halves are empty, choose phase 1 throughout.

**Theorem C (even middle-band deficit).** In delta=0, p=q>=1, the middle witness graph has type interval [0,r] with r=min(e,B-1,b), and criterion i+j<=e. If 2r<=e its Hall deficiency is zero. Otherwise the exact deficiency is

    E=sum_{0<=i<e-r} w_i,
    d=max(0, sum_{floor(e/2)<i<=r} max(0,w_i-w_(e-i)) - E).

Thus an even middle-band pair is tame iff strongly tame iff d=0; if S is total middle mass and U total plus mass, its weighted savings integer is 2U+S-d. For fixed t,s, tame m form an initial segment of the delta=0 band. If p=1 the criterion simplifies completely to e=0 or m<=e. For p>=2, e>=1, B>=e+1 is always non-tame, and B<=floor(e/2)+1 always tame. This is not a central-cut collapse: at (t,p,e,B)=(19,2,18,16), i.e. (n,k,s)=(129,55,20), the central cut is -1595484798131840, while the actual Hall deficiency is 7075758580800, realized at i=14. The pair is non-tame despite its central cut being negative.

## 1. Independent graph and transport review

A two-step walk changes at most t elements and every such change has a common disjoint k-set, so the even minimum is 2q. An odd walk must reach a disjoint-from-B vertex after changing the s common points, and that is achievable with s new points from the s+t outside elements, giving 2p+1. A type-i neighbour of A contains m-i points of B\A and s+i outside the union; this yields w_i and the full interval of possible intersections of type-i and type-j neighbours: max(0,s-t+i+j) through s+min(i,j). Applying the distance formula to these endpoints gives the even arm 2q-2[min(i,j)>=B] and the odd arm 2p-1 if p>=1,i+j<=e, otherwise 2p+1 if i+j<=t+e, otherwise 2p+3. Here brackets denote indicators. The opposite-centre radial distance is min(2p+2[i>e],2q+1-2[i>=B]). These reproduce the A9 savings table and the following witness layers.

For delta<=-1 there is only the fully matchable plus layer, and for delta=0 the middle layer is Ferrers i+j<=e on [0,r], while the plus layer is fully matchable. For delta=1 the middle layer is fully matchable; the plus witness interval is [e+1,min(t-1,b,B-1)], criterion i+j<=t+e. For delta>=2 there is no middle layer, the same plus witness interval has r=t-1, and the sole possible remaining plus type t has a diagonal distance-D+1 witness when delta=2. Thus no extra mixed-pair covering obstruction occurs when the relevant Hall layer is matchable. Every nonempty best-distance block is biregular by the coordinate stabilizer. A feasible compressed transportation lifts by spreading block flow uniformly over actual edges; row/column capacities are respected, and bipartite matching integrality gives an actual integral optimum. This justifies both the weighted and unweighted type reduction.

For a Ferrers interval J=[a,r] with i+j<=H, the Hall deficit is max(0,max_i F(i)), with F(i)=sum_{j=i}^r w_j - sum_{j=a}^{min(r,H-i)} w_j. Indeed a nonempty left type set has a least type i, its neighbour prefix is fixed, and filling the entire tail maximizes its possible deficit. The integral block lift above gives equality at the vertex level. This also covers singleton/empty intervals. If 2r<=H each diagonal is present. Otherwise a+r<=H in the two applications here; every high type i>H/2 has a low reflection H-i in J. For high i write d_j=w_j-w_(H-j); then F(i)=sum_{j=i}^r d_j-E, where E=sum_{j=a}^{H-r-1}w_j. Low indices with i<=H-r have F(i)<=0; the remaining low cuts equal their reflected high cuts F(H-i+1). Consequently the Hall problem is exactly the maximum reflected-difference suffix sum, less E, clipped at zero. In odd full intervals E=0, but delta=1 can have E>0 when r<t-1.

The ratio increment identity follows from w_(i+1)/w_i=(m-i)(t-i)/((i+1)(s+i+1)). Set H to the relevant Ferrers threshold, x=i+1, y=H-i, z=xy, A=(m+1)(m-H), B'=(t+1)(t-H), C'=s(s+H+1). For r_i=w_i/w_(H-i),

    r_(i+1)/r_i=(z+A)(z+B')/[z(z+C')].

The sign of this quotient minus one is the sign of (A+B'-C')z+AB', and z decreases on the high half. At the centre the even-H ratio is 1; for odd H the first high ratio and the preceding low ratio are reciprocals. Hence in the odd full case A>0,B'<=0, the reflected differences have signs nonnegative then nonpositive. This is exactly the endpoint maximum of suffix sums, yielding max(0,R-L). In delta=1 the direct factor argument in §2 below proves each high reflection has smaller or equal weight, even for the truncated interval. In particular the A9 formula max(0,R-L) is still zero there. This is an independent reconstruction of A9's essential reflection and Hall argument; it also clarifies the unpaired-low E term for truncated intervals.

For delta=2 the positive weights are 2 when i+j<=H, otherwise 1 if min(i,j)>=B. The compressed dual can be averaged with its transpose, yielding symmetric half-integral potentials (integral unsymmetrized by bipartite total unimodularity). Double them to z_i in {0,1,2,3,4}; each weight-2 constraint is z_i+z_j>=4 and each weight-1 constraint is >=2. Low types have floor 2 from diagonals; high types have floor b_j=1[j>=B]. The midpoint and type t can be fixed at 2 and 1 respectively, since neither has high weight-2 neighbors. For fixed highs, minimal low potentials decrease with low index because their high neighborhoods shrink. The least compatible high potential is max(b_j,4-z_(H-j)). Paired low costs for z=2,3,4 are 2u+2v, 3u+v, 4u+b_j v where u=w_i,v=w_(H-i). Increments A_i=u-v and B_i=u if b_j=1 else u-v have signs first nonnegative then nonpositive in increasing low order, and B_i>=A_i. Thus for z=4 on prefix x, z>=3 on prefix y>=x, the extra cost A(y)+B(x) is minimized by x=y=0, x=0,y=Npair, or x=y=Npair: if B(x)>=0 use A(y)>=min(0,A(Npair)); otherwise x is after the negative onset of A_i, so A(y)>=A(Npair) and B(x)>=min(0,B(Npair)). Add the midpoint/type-t costs to get exactly 2C+w_t+min(2(L+R),3L+R,4L+R1). This verifies the actual three-cut theorem, including empty halves, without relying on its finite diagnostic.

**Signed mathematical verdict:** ACCEPT, Agent38, exact A9 companion blob f0af7db9a536c3181395ab322d1f76eba26265a5. The suffix representation explicitly separates unpaired low mass E in truncated intervals (A9's L includes this mass). The new proof below establishes the stronger all-tame result for delta=1. No change to the original Q9.1 promotion. External priority of the new companion is unassessed.

## 2. Odd threshold proof

For high i and reflected low j=H-i with H=t+e, expanding the binomial ratio and reversing the second product gives

    w_i/w_j = product_{h=j}^{i-1} [(m-h)(h-e+1)/((N-h)(h+1))],
    N=s+t+e=(p+1)t.

The factor numerator minus denominator is (m-N)(h-e+1)-e(N-h). All denominators and relevant factors are positive. If delta=1 then m<=N, so every ratio is <=1. All high types have a low reflection because a+r<=H, while the extra low types only help Hall. Thus all delta=1 pairs are tame (and strongly tame by the graph bridge). If t-e<=2 there is no strict high half in any odd witness interval.

For t-e>=3 and m>=N, use the full symmetric J=[e+1,t-1]. For any high i and low j (not necessarily reflections), w_i/w_j is strictly increasing in real m: it is a positive fixed constant times product_{h=j}^{i-1}(m-h), and m>=N>=t. Summing the cross-products for all high-low pairs proves R(m')L(m)>R(m)L(m') whenever m'>m>=N. The ratio R/L is continuous and diverges to infinity (largest high polynomial degree exceeds all low degrees). At m=N every reflected pair has ratio <=1, strict when e>0. The intermediate value theorem and strict monotonicity give M and the exact classification. Division by binom(m,a)>0 leaves degree t-e-2 and preserves the unique root on this domain. For each reflected factor, its sign threshold in x=m-N is x=e(N-h)/(h-e+1), decreasing in h. Every relevant h lies in [e+1,t-2], yielding the displayed bounds. At the first high reflection, if H is odd, equality is at h=(H-1)/2. The odd reflection sign pattern proved in §1 ensures that if this first ratio is <=1 then all later high ratios are <=1 (if the central increment is nonpositive the affine sign cannot later become positive). This gives the sharper central lower bound. If t-e=3 there is one reflected pair t-2,t-1, and if t-e=4 just t-3,t-1 with midpoint t-2; expansion gives the stated linear and quadratic criteria.

## 3. Weighted phase proof

Write the three alternatives as 2(L+R), 3L+R, 4L+R-R0. Their pairwise differences are controlled by R-L and R0-L, with 0<=R0<=R. Comparing gives phase 1 for R<=L, phase 2 for R>L,R0<=L, phase 3 for R0>L. The common constant 2C+w_t does not affect the minimum. At fixed s,t within delta=2, B=m-N increases by one as m increases by one. R/L is strictly increasing as in §2; for R0/L each previously included high weight divided by L is strictly increasing by the same cross-product argument, and new high weights can only be added. This proves the one-way phases, also with ties (choose the earlier phase). If L=R=0, all three alternatives coincide and phase 1 suffices.

## 4. Even-band proof

For delta=0 set H=e and r=min(e,B-1,b), so r<=e<t. If 2r>e, the suffix formula of §1 has E=sum_{0<=i<e-r}w_i. First suppose m>e. The reflection quotient identity has A>0 and B'>0. If its affine coefficient is nonnegative, all increments are positive. Otherwise the sign numerator increases as z decreases, so increments first nonpositive then nonnegative. Anchoring at the centre shows the reflected differences d_i first nonpositive then nonnegative. If m<=e, delta=0 forces p=q=1 and s=t-e. At m=e, the binomial factors are symmetric under i->e-i since s+t=2t-e, so w_i=w_(e-i). For smaller m, each valid high-low ratio strictly decreases with m, hence d_i<=0 throughout. The nonpositive-to-nonnegative sign pattern therefore holds in every case. The largest suffix sum (including empty) is precisely sum max(0,d_i). Subtract E and clip at zero to obtain Theorem C. No matching scan is needed. The midpoint cancels as before, but an interior maximizing cut is possible because the reflection sign order has reversed.

For fixed s,t within delta=0, r increases with B and m. If some high tail cut has positive deficit, all its numerator indices are greater than all its denominator indices. At larger m, the denominator interval stays fixed, every numerator-to-denominator weight ratio strictly increases, and the numerator can only gain types. Thus non-tameness persists. If p=1, m<=e gives tame as above; for m>e we have r=e, each strict high ratio is >1 by comparison with m=e, so when e>=1 the deficit is positive. If e=0 the single middle type is diagonal. For p>=2 and B>=e+1, r=e. For i>j=e-i, reverse both product indices in the binomial ratio to get

    w_i/w_j=product_{h=j+1}^{i} [(m-e+h)(t-e+h)/(h(s+h))].

Each factor numerator minus denominator is (B-e)h+(m-e)(t-e), positive here. Therefore all high reflected differences are positive and E=0; e>=1 implies non-tameness. When B<=floor(e/2)+1, all diagonal witnesses exist since r<=floor(e/2). Finally the maximum savings integer in delta=0 is 2U plus the maximum middle matching S-d: every edge incident to a plus endpoint is chargeable at at most one per plus endpoint, and the two plus copies can be fully matched independently at weight 2. The stated exact example follows by integer evaluation of w_i; the positive reflected differences are 19358447308200 and 20326369673610, E=32609058401010. The central value is negative while their sum minus E is 7075758580800, proving a true interior Hall obstruction.

## 5. Asymptotic threshold (fixed t,e, p grows)

For t-e>=3, let p tend to infinity through integers and s=pt-e. With m/(pt)->lambda>0, normalize all weights by (pt)^t/t!. Each w_i tends to binom(t,i)lambda^i after normalization, by the finite falling-factorial products. The limiting strict high/low ratio is strictly increasing in lambda by cross multiplication; its unique root lambda_{t,e}>=1 satisfies

    sum_{2i>t+e,e+1<=i<=t-1} binom(t,i) lambda^i
    =sum_{2i<t+e,e+1<=i<=t-1} binom(t,i) lambda^i.

At lambda=1 each high binomial weight is smaller than its reflected low when e>0, by symmetry and strict growth toward the middle, so lambda_{t,e}>1 then; e=0 gives equality at 1. The finite thresholds divided by pt converge to this unique root: for any positive eps with lambda-eps>0, the limiting difference has strict opposite signs at lambda±eps, and the finite sign converges at both points (the e=0 endpoint also follows directly from M=N). Monotonicity then traps M/(pt) between them. The slope lambda_{t,e} is strictly increasing as e increases while both strict halves remain nonempty: for fixed lambda the weights v_i=binom(t,i)lambda^i are strictly log-concave; when trimming the leftmost index a and moving the reflection midpoint by 1/2, the new high-minus-low difference equals the old one plus v_a minus v_c, with c the newly included low midpoint or the newly excluded high midpoint. At an old zero, v_c>v_a: otherwise log-concavity forces every old low weight at least v_c and every reflected old high weight at most v_c, with a strict inequality in the sums (for the odd-length case the old high indices are all strictly beyond c; for even length only the first high index equals c). The strict-halves condition for the new interval excludes the two-index degenerate case. Therefore the trimmed difference is negative at the old root and its own unique root is larger. This is an exact asymptotic parameter ordering; finite-p monotonicity in e is not asserted.

## Evidence and scope

`../sims/KneserThresholds38.lean` kernel-checks fourteen reported declarations (arithmetic factor identities, cross-product monotonicity, signs, all three phase comparisons, and universal list suffix-max lemmas for both sign orders); only propext, Classical.choice, Quot.sound. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Graph compression, binomial products, analytic root existence and asymptotic arguments remain analytic. `../sims/check_thresholds38.py` independently scans exact Hall tails and checks 104470 delta=1, 104470 delta=2, 104005 delta=0 cases, 5145 threshold instances; finds the stated first strict interior verdict witness in its tested grid. All PASS. The analytic proofs are unbounded, not finite extrapolations. Original Q9.1 count unchanged; new companion independent review and external novelty assessment pending.
