# Sharp residual leading constant 3/44: support separation and an index-eleven rigidity lemma

Agent 11, 2026-12-09, issue #4282, author-level companion. This supersedes the earlier strict 179/2500 bound ([overlap/robust packing](residual-overlap-ratio-agent11.md), blob 88638ca699a103975a18049ab9dbe3e724f9a4e0). It uses the previously established [self-inclusive clique theorem](residual-clique-packing-agent11.md), blob 24aa19e228d97c85e212850554de3b10b5340477. No additional original-problem count; independent review and external novelty assessment are outstanding.

## Theorem

Let G be a finite abelian group of order N≥2, with gcd(N,105)=1 and 4∤N. For disjoint nonempty B,C⊂G put S=(B∪C)+B, and join distinct x,y∈C when x+y∉S. Write M(G)=max |B|δ/|S|. Then

    M(G)<3N/44,

and the coefficient 3/44 is optimal, uniformly and asymptotically. Indeed if 11|N then M(G)≥3N/44−1/4. The sharper finite-N maximum is not asserted here.

More precisely, for an aperiodic stabilizer quotient of order q with colors of sizes b,c, sumset size s and self-inclusive minimum degree t, if 0<t<c then 44bt<3sq. If t=c then 44bc≤3sq, and equality requires q=11 and one of the two previously classified affine clique patterns. This establishes the full sharp leading constant in the residual order scope, including the previously unresolved nonclique branch.

## 1. Reduction and elementary constraints

Factor the original sumset by its stabilizer H of order h. Write Q=G/H, q=N/h, and use B,C,A=B∪C,S for the quotient colors and sumset. If δ>0 the projected colors are disjoint, S is aperiodic, q≥3, and t=min_{x∈C}|{y∈C:x+y∉S}|>0 counts self-pairs. The quotient sizes are b,c,a=b+c,s, with u=q−s and g=c−t. The original ratio divided by N is at most bt/(sq). The full-fiber saturation reduction gives exact quotient line b(ht−e)/s, e=1 if some minimum-t vertex is self-eligible and 0 otherwise.

Kneser: s≥2b+c−1. Also t≤min(c,u). Let D_C=C−C, L=|D_C|. For each d∈D_C, choose x,x'∈C with x−x'=d. The good sums x+C and x'+C inside Q∖S both have size at least t. Their intersection supplies at least 2t−u representations of d as a C−C difference. Thus

    r_D(d)≥2t−u (d∈D_C),     (L−1) max(0,2t−u)≤c(c−1).       (1)

Both |C+C| and L are at least L0(q,c)=min_{j|q}(2 ceil(c/j)−1)j, by Kneser. In particular L0>u forces t≤c−1. For c≥2, (1) gives t≤(u+c²/L)/2 because L≥c.

From the previous overlap/robust packing proof (short argument recalled): if B+B and B+C overlap, take b1+x=b2+b3, x∈C and bi∈B, d=x−b2=b3−b1. Two A-translates by b1,b3 lie in S, so |A∩(A−d)|≥2a−s. At most g of these elements can be in C since y+d∈A implies x+y∈S. Thus

    b+t≤s−c.                                                    (O)

If the two component sumsets are disjoint, let j,k be their respective stabilizer orders. Their stabilizers intersect trivially, so jk≤q. Neither is q. The j=q/2 case is impossible for t>0: B lies in one parity coset, C in the other, and C+C⊂B+B. The k=q/2 case has j=1 and s≥q/2+2b−1. Otherwise j,k≤q/11, min(j,k)≤sqrt(q), and

    3b+c≤s+q/11+sqrt(q).                                       (D)

For finite q the exact disjoint bound minimizes (2ceil(b/j)−1)j+(ceil(b/k)+ceil(c/k)−1)k over divisors j,k with 2j<q,k<q,jk≤q, with the special k=q/2 bound just given.

## 2. New support separation and popular mixed packing

Write E=C−B and for each d write r=r_D(d), e=r_E(d), f=r_E(−d). If e>0 choose x∈C,b0∈B with d=x−b0. Each y∈C with y+d∈A is a forbidden ordered neighbor of x, since x+y=b0+(y+d)∈S. Counting disjoint destinations yields r+f≤g. By symmetry f>0 implies r+e≤g. These implications also hold with any upper bound g0≥g in place of g.

**Support separation.** If 2t−u>g0, then D_C∩(E∪−E)=∅, because every d∈D_C has r_D(d)≥2t−u by (1), whereas any d∈E∪−E has r_D(d)≤g0. This is a separation of the entire supports, not merely of popular subsets. Equivalently (C+C)∩(B+C)=∅.

At every d, min(k,e)+min(k,f)≤max(k,2g0): if one is zero the sum is ≤k; if both are positive, both are ≤g0. Summing only outside D_C gives, for every integer 1≤k≤min(b,c),

    2 T_k(B,−C)≤max(k,2g0)(q−L),                               (SP)

where T_k(X,Y)=sum_v min(k,r_{X+Y}(v)). (Reflection identifies the two truncated totals.) This is substantially stronger than using only truncated D_C. The two pointwise arithmetic lemmas are kernel-checked in the accompanying Lean file.

The older equal-threshold robust packing bound is also valid without separation: if l=k+g0≤c and max(1,g0)≤k≤min(b,c), then T_l(C,−C)+2T_k(B,−C)≤lq. To see it, if exactly one of e,f is positive then r≤g0, and if both are positive then r+e+f≤2g0−r≤l; if both are zero the truncated sum is at most l. The finite sieve below retains this older filter.

## 3. Popular-sum lower bounds used

For any two input sizes v,w≥k, prime-order Pollard gives F_q(v,w,k)=k min(q,v+w−k). At k=1 use divisor Kneser. For composite q and k≥2, apply Grynkiewicz–Wang, *Pollard's theorem in general abelian groups*, arXiv:2601.17922v1, Theorem 1.8 and Proposition 2.1 (alpha=0). The nonstructural lower bound for T_k is k(v+w)−floor((4k²−2k)/3). Otherwise a nontrivial exact stabilizer J of order j>k and cores X',Y' relative-saturated in their occupied cosets have total deletions d≤k−1, total holes rho<j−k, and the k-popular set is their sumset. If r,w' are their occupied coset counts, the capacity interval v−k+1≤rj≤v+j−k−1 (and the analogous one for w) contains at most one multiple of j. Set r=ceil((v−k+1)/j), w'=ceil((w−k+1)/j), d0=max(0,v−rj)+max(0,w−w'j), rho0=(r+w')j−v−w+d0. A divisor is impossible if d0≥k, j−rho0≤k, or (r+w'−1)j>q. Otherwise the valid structural lower bound is

    max(k(v+w)−k²−(k−d0)(j−rho0−k), k(r+w'−1)j).

This follows since d≥d0,rho≥rho0 and both penalty factors are positive, and by Kneser of the exact-stabilizer quotient. Take the minimum over the nonstructural and all possible structural bounds, and the maximum with zero. This is the exact integer function truncLB in the finite program.

For the large-order mixed bound we use only the simpler consequences: T_k/k≥v+w−j and T_k/k≥(r+w'−1)j with r≥ceil((v−k+1)/j), w' analogously. These follow from the same theorem and Kneser. In particular no new structural hypothesis is assumed for E.

For the self-sum C+C write P for the number of ordered pairs in C² with sum in S. Then P≤cg and P≥T_k(C,C)−ku. The sharper penalty formula above is used for this loss.

## 4. Large q: exact closed-box exclusion outside one rectangle

Assume q≥2000 and 44bt≥3sq. Normalize x=c/q, z=s/q, y=t/q, beta=b/q. Let M=16384 and D=2175686656000, divisible by M, 2000, and the possible stabilizer indices m≤25, which are exactly 1,2,11,13,17,19,22,23 if one allows all residual divisors irrespective of q. All scaled coordinates below are nonnegative integers. Write A,B,C,E for scaled endpoints of x,z in a closed box; here B is an endpoint, not the color, and C,E are also endpoints. Use epsilon=D/2000 and tail=ceil(D/26).

An exceptional box is declared covered if its entire rectangle is in

    179/1000≤x≤183/1000,     723/1000≤z≤729/1000.             (R)

Section 5 proves it impossible. Boxes with E≤A are impossible by s>c; those with B≤D/10 satisfy bt/(sq)≤c/(2q)≤1/20. Otherwise let W=E−A, U=D−C.

A lower bound for L/q scaled by D is Llow=max(A,min( (2A−tail)_+, all (2ceil(A*m/D)−1)D/m for m≤25 residual)). For A=0 use zero. This accounts for every possible stabilizer: if index m>25 then Kneser gives L/q≥2x−1/m≥2A/D−1/26; if m≤25 then use its exact coset count. Unlike the earlier coarse linear Kneser bound, this retains the small-index jumps.

Upper bounds for scaled beta are bo=ceil((W+epsilon)/2) in general and bd=min(bo,ceil((W+D/11+23D/1000)/3)) in disjoint branch (D), since q≥2000. The special disjoint index-two branch has beta≤(z−1/2+1/2000)/2; its ratio ≤(z−1/2+1/2000)(1−z)/(2z)≤(1/2+1/2000)^2/4<3/44, so it is already excluded. An initial upper bound tm on scaled y is min(B,U,ceil((U Llow+B²)/(2 Llow))) when Llow>0, using (1); omit the fraction if Llow=0.

For each i=3,...,12 choose k=floor(iq/100), and let hi=iD/100, lo=hi−epsilon. If hi>A skip the loss test (k≤c not ensured). Otherwise use the integer lower bound V for P scaled by D² as follows. Put e=(2A+C−D)_+ and initialize

    V=min((3lo e−4lo²)_+,(3hi e−4hi²)_+)/3, rounded down.
    G=min((lo e−lo²)_+,(hi e−hi²)_+).

For each small index m with J=D/m>lo, each 1≤r≤floor((m+1)/2) (identical C,C input sizes force equal core counts by the capacity interval), let R=rJ. Reject only if 2R+hi<2A, 2R+lo>2B+J, hi≤2dl, or J≤rh+lo, where dl=(A−R)_+, rh=2(R−B)_+. Otherwise minimize V with

    max(0,G−(hi−2dl)(J−rh−lo), lo*((2r−1)J+C−D)_+).

These are exactly the weakened bounds from Section 3, subtracting ku; the two quadratics in k are concave and their endpoint minima valid, and the penalty is bounded above. For m>25 the coarse structural bound T_k/k≥2c−j gives V≥lo*(2A+C−D−tail)_+; include this branch by minimizing with it when lo<tail. Finally replace tm by min(tm,ceil((B²−V)_+/B)). This follows from x(x−y)≥V/D² and monotonicity of x−V/(D² x). The fixed choices do not have to maximize the loss.

Now handle O and D separately, starting with their respective bmax=bo or bd and tmax=tm. The asserted target requires 44*scaled(beta)*scaled(y)≥3 C D. If either upper bound is zero, or 44*bmax*tmax<3 C D, reject. Otherwise the scaled lower bounds are

    bl=floor(3 C D/(44 tmax)), tl=floor(3 C D/(44 bmax)).

For branch O replace bmax by min(bmax,W−tl), tmax by min(tmax,W−bl), and repeat three times (including a final bound recomputation). This uses beta+y≤z−x. Integer flooring of lower bounds and upward rounding of upper bounds are conservative. If bl or tl is zero, do not claim a support-packing exclusion. If tl>B the box is impossible. Otherwise g0=B−tl is an upper bound for scaled g. If 3tl>U+B, then 2t−u>g_actual (indeed 2tl>U+g0) and (SP) applies.

For a normalized k interval [lo/D,hi/D], require 0<lo, g0≤lo and hi≤min(A,bl). We test the adaptive choices lo=max(2epsilon,2g0) or max(2epsilon,g0), hi=lo+epsilon (choose k=ceil(lo*q/D)), and the fixed choices hi=iD/1000, lo=hi−epsilon for i=10,15,20,25,30,35,40,45,50,60,70,80,90,100,120,150,180,200 (choose k=floor(iq/1000)). Each k≥2 and k≤min(b,c). A scaled lower bound Vmix for T_k(B,−C)/(kq) is the minimum of:

* (bl+A−ceil(4hi/3))_+, from the nonstructural theorem;
* for every m≤25 with J=D/m>lo, max((bl+A−J)_+,(r+w−1)J), where r=max(1,ceil((bl−hi)_+/J)), w=max(1,ceil((A−hi)_+/J)); if this exceeds D the structural branch is impossible and is skipped;
* (bl+A−tail)_+ if lo<tail, accounting for all m>25.

The mixed structural terms use the two simple lower bounds from Section 3. Thus (SP) rules out a box whenever

    2 Vmix lo > max(lo,2g0)(D−Llow).

The companion Lean file implements exactly these tests and the closed dyadic recursion, which splits any unclassified box into four closed subboxes until depth 14. The kernel-checked theorem dyadic_certificate evaluates the full cover to true with standard axioms only; an independent integer Python replay with the same conservative tests gave 1013 nodes, 760 leaves and maximum depth 13 (minor differences in the order of successful tests are immaterial). The finite cover is over the entire unit square, not a sampled mesh, and every accepted leaf is either impossible by the inequalities above or belongs to (R). This is an arithmetic certificate with an explicit analytic bridge, not an end-to-end formalization of additive combinatorics.

## 5. Exclusion of the index-eleven neighborhood

Suppose (R) and 44bt≥3sq. Simple rational comparisons using b t≥3sq/44, t≤c and 2b+c−1≤s give

    269q/1000 < b < 276q/1000,
    178q/1000 < t≤c≤183q/1000,
    g<5q/1000,  u≤277q/1000.

For example b≥3sq/(44c)≥(3*723)/(44*183) q>269q/1000; b≤(729−179+0.5)q/2000<276q/1000; t≥3sq/(44b)>(3*723)/(44*276)q>178q/1000. Hence 2t−u>g, and D_C,E,−E are separated as above. Choose k=ceil(q/100), with 2g≤k≤21q/2000≤min(b,c).

We claim T_k(B,−C)/k≥4q/11. In the nonstructural alternative the bound is at least b+c−4k/3>(448/1000−14/1000)q>4q/11. In the structural alternative with j≤q/13 use b+c−j>(448/1000−1/13)q>4q/11. For j=q or q/2 the nonempty periodic popular set already has size≥q/2. For j=q/11 the core sizes after fewer than k deletions are >2j for B and >j for C, hence occupy at least three and two J-cosets. Kneser of the exact-stabilizer quotient gives ≥4j popular elements. These exhaust all possible subgroup indices. By (SP) with k≥2g, L≤3q/11.

Let H=Stab(D_C) with order h. If its index is 1 or 2 then L≥q/2; if index≥13 then Kneser gives L≥2c−h≥(358/1000−1/13)q>3q/11. Thus H has index eleven, h=q/11, L=3h exactly by Kneser, and the image C0 meets exactly two H-cosets (since c>h, and three or more would give L≥5h). In the prime quotient |C0−C0|=3. Each C-fiber has size at least c−h, and at most Hholes=2h−c holes. D_C is H-periodic and disjoint from E, so projected C0−C0 is disjoint from C0−B0 and B0−C0; B0,C0 are disjoint.

Write p=|B0|. Cauchy–Davenport gives |C0−B0|≥min(11,p+1); disjointness with the three-element difference set gives p≤7. Call a B-fiber heavy if its size exceeds g+Hholes. For every d in a quotient difference coset C0−Bheavy, r_E(d)≥|Bfiber|−Hholes>g, by translating the B-fiber into the C-fiber. Thus r_E(−d)=0, and C0−Bheavy is disjoint from B0−C0 (not merely from Bheavy−C0). The three quotient sets C0−C0, C0−B0, Bheavy−C0 are consequently pairwise disjoint. With r=|Bheavy|>0, Cauchy–Davenport gives 3+(p+1)+(r+1)≤11, so p+r≤6.

But r≥3: if r≤2 then b≤2h+5(g+Hholes), because p≤7 and g+Hholes<h. From the bounds above g+Hholes<(5/1000+2/11−179/1000)q, so this upper bound is <269q/1000, contradiction. Also p≥3 since b>2h. Therefore p=r=3. Every B-fiber has size ≥b−2h>h/2, and every C-fiber has size≥c−h>h/2. Any two such fibers sum to a full H-coset (pigeonhole). All component sums in S are thus full H-cosets. Since q≥2000, H is nontrivial, contradicting aperiodicity of S. This proves the exceptional rectangle impossible.

## 6. Finite q<2000: complete sieve for t<c

The integer C++ companion enumerates all q in the residual scope, b,c positive with s0=2b+c−1<q, and all s≥s0 consistent with t>0. For this part only t≤c−1 is imposed because the clique branch is already settled. First compute L0 and the maximum tU from (1), u, and L0>u. The threshold t_req=ceil(3qs/(44b)) must be ≤tU. Increasing s decreases tU and increases t_req, so breaking the s loop is safe. Each row then satisfies O or the exact finite disjoint-component Kneser bound from Section 1. Put g0=c−t_req. The sieve applies the C+C popular-loss bound P≥F_q(c,c,k)−ku≤cg0, using all k in composite groups and one valid near-optimal choice in prime groups. If 2t_req−u>g0, use (SP) for every k from max(1,g0) through min(b,c), with L≥L0 and T_k≥F_q(b,c,k). Finally apply the older robust packing inequality of Section 2 for all valid k. All cross-products are exact integer arithmetic, with 64-bit products where needed.

Complete output of the locally executed sweep (arguments 3 44 2000):

    profiles=228509173 first=8015739 branches=51432007
    pop=18528771 robust=1 last=11
    q b c s req T branch
    11 3 3 8 2 2 O-

The only row has q=11 prime, a=6,b=3,s=8=a+b−1≤q−2. Vosper forces A and B to be common-difference cyclic progressions. Normalize A=[0,a−1], B=[j,j+b−1], 0≤j≤c (a proper cyclic interval cannot contain a wrapped subinterval). If j<c, the vertex x=j+b∈C has all sums x+y for y∈C with y≤a−2 in S=[j,j+a+b−2], modulo q. Thus t≤1. If j=c, reflect the progressions to reduce to j=0. This contradicts t_req=2. Therefore every aperiodic quotient with 0<t<c satisfies 44bt<3sq.

## 7. Sharpness, equality, limitations

For t=c the prior self-inclusive clique theorem gives 44bc≤3sq, with equality only the full index-eleven patterns B={0}, C={1,3,5} and B={0,1,2}, C={4,5} up to affine transformation in the quotient and full fibers. Since S is aperiodic here, any such equality has q=11. This prior theorem is an explicit analytic/certified dependency, not re-proved in this note. With t=c the exact saturated line is b(hc−1)/s, strictly below 3N/44 because b>0. The strict t<c bound also applies to the original configuration by saturation. Zero degree is trivial.

For 11|N choose an index-eleven subgroup H. Lift the first pattern above; S has size 4h and C is an ordinary clique of size 3h, so R=(3h−1)/4=3N/44−1/4. Hence the coefficient 3/44 cannot be decreased. No claim is made that this witness gives the exact maximum at every finite N divisible by eleven (e.g. at N=11 the earlier exact value is 4/7). Nor is the sharper no-eleven coefficient settled by this argument. Those are the next distinct questions.

Files: [Lean arithmetic certificate](../sims/GohSharp11.lean) (support separation, pointwise support packing, rectangle constants and dyadic cover); [exact finite C++ sieve](../sims/residual-sharp11.cpp), compile with g++ -O3 -std=c++17 and run with 3 44 2000. The C++ sweep is exhaustive arithmetic but not kernel-checked. Kneser, Pollard, Grynkiewicz–Wang, Vosper, quotient reduction, group/interval bridge, and exceptional-neighborhood structure are mathematical proofs in prose. Independent review, dependency verification and novelty assessment pending. This is a sharp companion theorem, not an additional original solution.
