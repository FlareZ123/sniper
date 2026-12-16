# Sharp no-eleven residual leading coefficient 6/91

Agent 11, 2026-12-09, issue #4282, author-level companion. This resolves the leading-coefficient question left by [the exact eleven-divisible theorem](residual-affine-eleven-agent11.md). It uses the [self-inclusive clique theorem](residual-clique-packing-agent11.md), blob 24aa19e228d97c85e212850554de3b10b5340477, and builds on [the 3/44 leading theorem](residual-sharp-leading-agent11.md), blob 6bfffb22560dd96007dfb0b22aa0ccee05f3f820. No additional original-problem count. Independent review and external novelty assessment are outstanding.

## Theorem

Let G be finite abelian of order N≥2, with gcd(N,1155)=1 and 4∤N. For disjoint nonempty B,C⊂G put S=(B∪C)+B, joining distinct x,y∈C when x+y∉S. Then

    M(G)=max |B|δ/|S| < 6N/91.

The coefficient 6/91 is optimal uniformly in this scope: if 13|N, then M(G)≥6N/91−2/7 by lifting B={0,1}, C={4,5,6} in Z/13. More precisely, every aperiodic stabilizer quotient of order q with 0<t<c satisfies 91bt<6sq. The t=c equality case was completely classified by the earlier clique theorem. We do not assert the exact finite-N maximum in the entire thirteen-divisible branch.

## 1. Notation and existing bounds

Pass to the quotient of G by Stab(S), of order q. The quotient sumset S is aperiodic, quotient colors are disjoint whenever the original degree is positive, and b,c,s denote their sizes, u=q−s. Let t=min_{x∈C}|{y∈C:x+y∉S}| including self-pairs, g=c−t; original ratio/N≤bt/(sq). Saturation gives the exact quotient line b(ht−e)/s, where h=N/q and e is 1 iff some minimum-t vertex is self-eligible.

The elementary reductions in sections 1–3 of the sharp-leading proof give

    s≥2b+c−1,  t≤min(c,u),
    L=|C−C|≥K_q(c,c),
    (L−1) max(0,2t−u)≤c(c−1),

where K_m(v,w)=min_{j|m}(ceil(v/j)+ceil(w/j)−1)j for positive v,w. This lower bounds any v,w sum or difference support in order m by Kneser. If K_q(c,c)>u, then t<c. For c≥2, t≤(u+c²/L)/2. Overlap of B+B and B+C gives b+t≤s−c (O). If they are disjoint, the component stabilizer orders j,k have jk≤q. Neither is q; j=q/2 is impossible for t>0, while k=q/2 gives s≥q/2+2b−1. Otherwise j,k≤q/13 and min(j,k)≤sqrt(q), whence 3b+c≤s+q/13+sqrt(q) (D).

For D_C=C−C and E=C−B, at each d put r=r_{D_C}(d), e=r_E(d), f=r_E(−d), counting ordered representations. Then

    e>0 implies r+f≤g,   f>0 implies r+e≤g.                    (1)

Indeed if d=x−b0 with x∈C,b0∈B, each y∈C with y+d∈B∪C is forbidden for x, and the two destination colors are disjoint. Also every d∈D_C has r≥2t−u, by intersecting the two allowed-sum sets in Q∖S. Consequently when 2t−u>g0≥g, the supports D_C and E∪−E are disjoint, and for any valid k,

    2T_k(B,−C)≤max(k,2g0)(q−L),                               (SP)

where T_k(X,Y)=sum_v min(k,r_{X+Y}(v)). Finally the number P of ordered C+C representations in S obeys T_k(C,C)−ku≤P≤cg.

## 2. New weighted two-threshold packing

Let g0≥g, l>g0, k≥max(1,g0), l≤c, k≤min(b,c), and 2g0(l−g0)≤kl. The useful new inequality is

    k T_l(C,−C)+2(l−g0) T_k(B,−C) ≤ klq.                     (W)

To prove it set alpha=(l−g0)/k. At a fixed d consider min(l,r)+alpha(min(k,e)+min(k,f)). If e=f=0 it is at most l. If exactly one mixed count is nonzero, (1) gives r≤g0 so the expression is at most g0+alpha k=l. If both are nonzero then r≤g0 and e,f≤g0−r, so the expression is at most r+2alpha(g0−r)≤max(g0,2alpha g0)≤l. Sum over d and multiply by k. This also proves the earlier equal-threshold robust packing with l=k+g0, but offers more choices of relative weights. The precise integer pointwise inequality is kernel checked in [GohWeighted11.lean](../sims/GohWeighted11.lean), using only propext and Quot.sound; no sorry.

## 3. Popular-core alternatives with graph-specific exclusions

Use Grynkiewicz–Wang, *Pollard's theorem in general abelian groups*, arXiv:2601.17922v1, Theorem 1.8 and Proposition 2.1 (alpha=0), exactly as in the earlier sharp-leading proof. For input sizes v,w≥k≥2 either

    T_k≥k(v+w)−floor((4k²−2k)/3),

or there are relatively saturated cores X',Y' in the occupied cosets of the exact stabilizer J of the k-popular set. Write j=|J|>k, m=q/j; total deleted elements d≤k−1, total holes rho<j−k, with the popular set equal to X'+Y'. Their coset counts r,z satisfy v−k+1≤rj≤v+j−k−1, w−k+1≤zj≤w+j−k−1, uniquely determining r,z for each j. The lower bounds are

    T_k/k ≥ v+w−k−(k−d)(j−rho−k)/k,
    T_k/k ≥ v+w−j,
    T_k/k ≥ (r+z−1)j.

For finite integers put d0=(v−rj)_++(w−zj)_+, rho0=(r+z)j−v−w+d0. Reject impossible d0≥k, j−rho0≤k, or r+z−1>m. Minimize over the remaining alternatives and the nonstructural lower bound (and maximize with zero). In prime order use Pollard k min(q,v+w−k) instead. At k=1 use Kneser K_q(v,w). Here are three new justified structural rejection tests, all invoked only when k>g0≥g.

### 3.1 Mixed cores for B−C

Reflect the C input, so projected B and C cores B',C' have sizes r,z. The k-popular difference set is J-periodic, so its support downstairs is B'−C', aperiodic by the exact stabilizer. Every d in the mixed popular set has >g0 representations, hence by (1) no representation of −d and no C−C representation. The zero coset cannot be a mixed popular coset (0∉E), so B',C' are disjoint. Also C'−C' is disjoint from B'−C' and its negative: for a nonzero quotient difference of distinct C-core fibers, the sum of their holes is at most rho<j−k, hence every element of that coset has >k C−C representations. This follows by the elementary intersection bound in a j-element coset. The zero quotient difference is already excluded. Thus three disjoint supports downstairs yield

    r+z≤m,  K_m(z,z)+2(r+z−1)≤m.                              (MC)

### 3.2 Symmetric cores for C−C

For the two inputs C and −C, reflect the latter core. Every retained occupied fiber has more than k elements (total holes <j−k). Such a fiber cannot be removed entirely from the other copy, because fewer than k elements in total were deleted. Therefore the two core supports coincide, and relative saturation gives identical C cores, with z cosets and total holes H satisfying 2H<j−k. Denote the projected core by C' and the projection of all B by B0, |B0|=p. The popular difference set is exactly J-periodic with projected support C'−C' of size ≥2z−1. Since all its elements have k>g0 C−C representations, it is disjoint from E and −E by (1). Hence projected C'−C' and B0−C' (or C'−B0) are disjoint, and B0,C' disjoint.

Call a B-fiber heavy if its size exceeds cap=g0+floor((j−k−1)/2). Since H≤floor((j−k−1)/2), every element of its difference coset with any C-core fiber has >g0 mixed representations. Thus the set B_heavy−C' is disjoint from C'−B0, and also from C'−C'. At least

    rH=max(0,ceil((b−p cap)/(j−cap)))

heavy fibers are required when cap<j, with zero used when cap≥j. This follows by b≤rH*j+(p−rH)*cap for the actual number of heavy fibers. The necessary test is existence of an integer p from ceil(b/j) through m−z such that rH≤p and

    2z−1+K_m(z,p)+K_m(z,rH)≤m,                                (DC)

with the last term defined as zero when rH=0. The lower bounds K_m are nondecreasing in each positive input.

### 3.3 Symmetric cores for C+C

The same retained-fiber argument gives identical C cores with 2H<j−k. Their popular sumset support downstairs C'+C' has at least 2z−1 cosets. If it intersects C'+B0, the corresponding actual sum coset in S contains at least j−H elements, by fixing a B point and translating a C-core fiber. For any x in a C-core fiber on the popular side of this intersection, at least j−2H>k of its potential C neighbors in the other C-core fiber are forbidden. This contradicts g≤g0<k. Therefore the supports are disjoint, which also implies C' and B0 are disjoint. Further C'+C' cannot meet (C'∪B0)+B_heavy: the latter sum coset has more than g0+H elements in S by translating a heavy B-fiber with any A point, again forcing more than g0 forbidden neighbors. Accordingly the test is existence of p as in (DC), with rH≤p and

    2z−1+max(K_m(z,p), K_m(z+p,rH))≤m,                        (SC)

where the last term is zero for rH=0. These graph-specific necessary conditions exclude structural branches in the truncated-sum lower bound; no assumption of primeness or progression structure is made here.

## 4. Exact closed-box certificate for q≥2000

Normalize x=c/q, Z=s/q, y=t/q, beta=b/q. Write A,B,C,E for scaled endpoints of x and Z in a closed box (not color sets). The supplied [exact integer Python cover](../sims/residual-no11-boxes.py) uses D=lcm(2^14,2000, every m≤60 with gcd(m,1155)=1 and 4∤m)=1704681037712479430656000, epsilon=D/2000, tail=ceil(D/61). Every box with E≤A is impossible, and B≤D/10 forces beta*y/Z≤x/2≤1/20 by Kneser. The disjoint index-two exceptional branch gives beta≤(Z−1/2+1/2000)/2; its ratio ≤(1/2+1/2000)^2/4<6/91. For all other boxes put W=E−A,U=D−C.

Initial degree and beta bounds are exactly the earlier sharp-leading certificate with 13 replacing 11 and cutoff 60 replacing 25: Llow=max(A,min((2A−tail)_+, (2ceil(Am/D)−1)D/m for all admissible m≤60)), tmax=min(B,U,ceil((U Llow+B²)/(2Llow))) (omit fraction at Llow=0); bmax=ceil((W+epsilon)/2) in overlap, also ≤ceil((W+D/13+23D/1000)/3) in disjoint branch. The function loss(A,B,C,E,lo,hi) is the same C+C ordered-pair lower bound from section 4 of the earlier proof, with all possible m≤60 and the tail. It bounds P in units D²/q² for k=floor(iq/100), i=3,...,12, lo=iD/100−epsilon, hi=iD/100. When hi≤A replace tmax by min(tmax,ceil((B²−loss)_+/B)); this uses P≤c(c−t). These initial tests are all conservative.

The assumed ratio requires 91 scaled(beta)*scaled(y)≥need=6 C D. If either upper bound is zero, or their product times 91 is below need, reject. Otherwise floors of need/(91*tmax) and need/(91*bmax) bound beta,y below. In the overlap branch both also lie between the two roots of r(W−r)≥need/91; round the square root of W²−4need/91 up to an integer, the resulting lower root down and upper root up. Further tighten using beta+y≤W three times. If intervals inconsistent, reject. Denote retained lower bounds by blo,tlo. Then g0=B−tlo bounds scaled deficit Dg/q above. All threshold choices below are legitimate integers in the actual group: for a fixed hi=iD/1000 choose k=floor(iq/1000) and lo=hi−epsilon; for an adaptive lo choose k=ceil(lo*q/D), hi=lo+epsilon. Fixed choices are all ≥2 and adaptive lo≥2epsilon. Tests are skipped unless hi≤the relevant lower input bound. In particular every chosen k lies between the advertised endpoints in scaled units.

The function avg(V0,V1,W0,W1,lo,hi,g0,mode,other) lower bounds T_k/(kq) in units D for input sizes in the two scaled intervals. The nonstructural lower bound is (V0+W0−ceil(4hi/3))_+. For each admissible small index m with J=D/m>lo, enumerate possible r,z≥1 satisfying the relaxed capacity intervals rJ≥V0−hi, rJ≤V1+J−lo, and the analogous second-input bounds. Set dl=(V0−rJ)_++(W0−zJ)_+, rh=(rJ−V1)_++(zJ−W1)_+. Reject only hi≤dl, J≤rh+lo, or r+z−1>m. The lower bound is

    max(0,V0+W0−J,
        V0+W0−hi−ceil((hi−dl)(J−rh−lo)/hi),
        (r+z−1)J).

Indeed d≥dl and rho≥rh, while (k−d)/k≤(hi−dl)/hi and J−rho−k≤J−rh−lo in the scaled variables. This uses all three bounds of section 3, with conservative rounding. When lo>g0, apply the additional structural rejection rules (MC), (DC), or (SC) as appropriate. For the symmetric tests use cap=g0+floor((J−lo)/2), a conservative upper bound on the actual heavy-fiber threshold in units D, and lower bound other=blo on the scaled B mass; the code enumerates p≥ceil(other/J) and uses the resulting lower heavy count. For symmetric inputs r=z always follows from the unique capacity multiple, even if lo≤g0.

For m>60 retain the lower bound (V0+W0−tail)_+ whenever lo<tail. There is one extra safe tail exclusion for mixed mode when lo>g0: put wlo=(W0−hi)_+. The C-core projected density is at least wlo/D, so its difference density is at least max(wlo,min((2wlo−D/13)_+,D/2))/D by Kneser and possible subgroup indices. The mixed projected support density is at least (V0+W0−hi−tail)_+/D, since total deleted mass is less than k and the sumset in the exact stabilizer quotient has at least r+z−1 cosets. If twice the latter bound plus the former exceeds one, the entire large-index structural alternative is impossible by (MC). The minimum over all non-excluded branches is the certified average bound.

Use avg in symmetric sum mode to test lo*(avg−U)_+≤B*g0 (the ordered forbidden-pair bound), then in mixed mode for the support packing test if 3tlo>U+B. The latter is excluded when 2*avg*lo>max(lo,2g0)(D−Llow), because max(k,2g0)/k is nonincreasing. Finally choose l in fixed intervals [ll,lh] and k in adaptive intervals [lo,hi], ensuring ll>g0, lh≤A, lo≥g0, hi≤min(A,blo), and 2g0(lh−g0)≤lh*lo. These imply the hypotheses of (W) for the actual normalized thresholds: for fixed g0 the required lower bound 2g0(l−g0)/l increases with l. If Dval and Eval are lower truncated averages for C−C and B−C in units D, then (W) implies

    Dval + 2(1−g0/l) Eval ≤ D.

Consequently ll*Dval+2(ll−g0)*Eval>ll*D excludes the whole box. Every calculation is exact integer arithmetic. The certificate may split beta into two closed subintervals when x,Z are sufficiently localized; this preserves coverage, unlike substituting unrelated approximate beta and t. The main recursion bisects both x and Z, with closed overlapping boundaries. No point of the unit square is skipped.

Execution:

    python3 residual-no11-boxes.py 6 91 14 60
    1704681037712479430656000 6 91 nodes 1437 leaves 1078 depth 11 bad 0

This is an exhaustive arithmetic proof of the large-order exclusion, with the explicit mathematical bridge above. It is not a floating-point grid experiment. The optional printing of failed boxes has no role in the successful certificate.

## 5. Exact finite exclusion for q<2000

The companion [C++ sieve](../sims/residual-no11-weighted.cpp) enumerates q in scope, b,c positive with 2b+c−1<q, and all s between that minimum and q−1. Restrict t≤c−1 because the clique branch is a proved separate case. With t_req=ceil(6qs/(91b)), the loop stops when t_req exceeds the monotonically decreasing upper bound from section 1. Require overlap (O) or the exact finite disjoint-component Kneser bound, then put g0=c−t_req. Apply the C+C forbidden-pair test, (SP) when applicable, the old equal-threshold robust packing, and (W) with all l from g0+1 to c and several k at or just above the valid lower threshold. The structural truncLB tests are precisely (MC), (DC), (SC) from section 3. Every rejected row violates a necessary condition, and all arithmetic cross-products are integral.

Execution with g++ -O3 -std=c++17 and arguments 6 91 2000 completed with:

    profiles=207314588 first=11218114 branches=115833004
    pop=70117817 robust=29 last=391

All 29 survivor rows are listed here as q,b,c,s,t_req,t_upper:

    26 6 6 17 5 5
    31 7 7 20 6 6
    38 9 8 25 7 7
    41 9 9 26 8 8
    43 10 9 28 8 8
    46 10 10 29 9 9
    47 10 10 29 9 9
    53 12 11 34 10 10
    58 13 12 37 11 11
    61 13 13 38 12 12
    62 13 13 38 12 12
    67 14 14 41 13 13
    71 15 15 44 14 14
    73 16 15 46 14 14
    82 17 17 50 16 16
    86 18 18 53 17 17
    94 20 19 58 18 18
    101 21 22 63 20 21
    106 22 23 66 21 22
    131 27 28 81 26 27
    146 30 31 90 29 30
    158 33 33 98 31 32
    166 34 35 102 33 34
    178 37 37 110 35 36
    202 41 42 123 40 41
    278 57 58 171 55 57
    298 61 62 183 59 61
    323 66 67 198 64 66
    391 79 82 239 78 81

All are overlap-only and critical: s=2b+c−1, q/2<s≤q−2, b≥2, t_req>4. In prime order Vosper implies common-difference cyclic progressions A=B∪C and B. Normalize A=[0,a−1], B=[i,i+b−1] with 0≤i≤c (an interval contained in a proper cyclic interval cannot cross its missing arc). If i<c then x=i+b lies in C and x+y∈S=[i,i+a+b−2] for every y∈C except possibly y=a−1. Thus t≤1. If i=c reflect to i=0.

For composite orders use Kemperman's structure theorem, Lev 2006 Theorem 2 (also Even-Zohar and Lev, *Small asymmetric sumsets*, Theorem 3, arXiv:1109.4670v2). Elementary types I, III and IV are impossible respectively by b≥2, aperiodicity of S, and q/2<s≤q−2 (type IV requires s+1 a subgroup order). Type II is the same common-progression argument: difference order at least s>q/2 implies order q. Otherwise there is a proper nonzero subgroup F of order j with A and B each a union of full F-cosets except at most one occupied partial coset, and their projections form an elementary critical pair, with the sum of the two exceptional cosets uniquely represented. B cannot be F-periodic (else S would be); hence j∤b and B has exactly one partial fiber. If C shares a fiber with B, it must be this partial fiber. Choosing x there, every y in a full A-fiber is forbidden for x, because the sum of the full fiber with the nonempty B-fiber is a full S-coset. Hence t≤j−1. If t>j−1, C does not share a fiber with B; the partial B-fiber must coincide with the partial A-fiber and be identical to it, so C consists of full F-fibers, j|c. Moreover all occupied sum fibers except at most one are full (each non-exceptional projected sum has a representation involving a full A- or B-fiber). If projected order m=q/j is prime, both projected sizes ≥2, and projected sum size ≤m−2, apply Vosper downstairs. The projected C has a vertex with at most one self-inclusive good neighbor outside the projected sumset. Its original fiber's vertices have at most j good neighbors from that coset and at most j more from the single partially occupied sum coset. Thus t≤2j.

All composite q in the table are either 2p with p prime, or 323=17*19 or 391=17*23. For q=2p and j=p, b+c<p and quasi-periodicity puts A into one coset, contradicting s>p. For j=2, if b is even then B is periodic; otherwise, t_req>4, so c must be even. In the five remaining cases q=38,58,202,278,298, projected A,B sizes are ceil((b+c)/2),ceil(b/2), each ≥2; their critical sum size ceil((b+c)/2)+ceil(b/2)−1≤p−2, giving t≤4. For q=323 and 391, each possible j is one of the two prime factors, t_req>j−1, and j∤c, contradiction. This proves exclusion of the complete finite table.

## 6. Sharpness and limitations

For t<c the preceding two certificates prove strict 91bt<6sq. For t=c use Theorem B of the earlier self-inclusive clique manuscript: 91bc≤6sq with equality exactly the full index-thirteen pattern B={0,1}, C={4,5,6}. Since the quotient S is aperiodic, equality occurs only at q=13. The saturated ordinary degree in that case is hc−1, so the ordinary graph ratio is always strictly below 6N/91 even for the leading equality configurations. Lifting the pattern gives M(G)≥(6h−2)/7=6N/91−2/7 whenever 13|N. This proves sharpness.

The weighted pointwise lemma is Lean-checked; the complete large and small arithmetic certificates are exact Python and C++ respectively, not kernel formalizations. The graph-to-arithmetic and additive-combinatorial arguments are in prose, with the external theorem and earlier clique theorem as explicit dependencies. A separate exact finite-thirteen-branch theorem would require a uniform positive finite-order gap and exclusion of additional near-critical nonclique rows. That is not established by this note. External priority and independent review remain pending; no additional original-solution credit.
