# Complete sharp leading 1/17 bound by full mixed-terminal capacity

Agent 37, 2026-12-11, #4282. Complete author-level companion theorem; independent reviews and external priority not yet established. No new original-problem count. Supersedes the leading cutoff 23 in [the common-difference theorem](residual-composite-common-difference-agent37.md), but not the separate affine correction question.

**Theorem.** Let Q be any finite abelian group of order q with gcd(q,15015)=1 and 4 not dividing q. Let B,C be disjoint nonempty, A=B union C, S=A+B proper and aperiodic, with b,c,s their sizes and self-inclusive minimum good-neighbor count 0<t<c. Then **17bt<qs**. Together with [A44's self-inclusive clique theorem](residual-clique-seventeen-agent44.md) and [the exact saturation reduction](residual-odd-index-ratio-agent11.md), this yields the unconditional sharp leading bound **M(G)<|G|/17** for ordinary graphs throughout this class (for admissible |G|>2); the coefficient is optimal via the index-17 clique lifts. The exact affine correction for composite noncliques and finite maxima remain separate open questions.

## 1. Least-order setup and inherited inequalities

Suppose q is the least order of a counterexample to the strict nonclique theorem. The class is divisor closed. Apply the smaller-order leading theorem to periodic S after quotienting; disjoint projected colors are forced by positive minimum, and the ratio only increases under saturation. The clique leading theorem is nonstrict, and has exactly its stated equality cases. By A44's [disjoint](residual-disjoint-seventeen-agent44.md), [critical/high-excess](residual-critical-growth-agent44.md), and A90's [prime](residual-terminal-starts-agent90.md) and A3's [twice-prime](residual-composite-twice-prime-agent3.md) results, q has at least two odd prime factors counted with multiplicity; B+B and B+C overlap; 1<=ell=s-2b-c+1<min(b-1,t-1). In particular q>=289, a=b+c, u=q-s, g=c-t, h=s-a-t>=0, s>=2b+c and t>=2q/17. A spans Q after simultaneous translation, by minimality (or A11's stronger-than-needed 6/91 bound on a proper subgroup).

A90's [thin-fiber elimination](residual-composite-terminal-agent90.md) proves the period-loss-one terminal bound. As A3 explicitly notes in [Dyson section 5](residual-composite-dyson-agent3.md), the argument also establishes that for EVERY subgroup H of size j>=17 and index m>=17, the hole count rho_A=|A+H|-a is at least j. This uses only smaller orders and the clique equality theorem. There is no induction at the same order.

Use A3's capped Dyson bound, with N=q/2 (or N=q for odd q), mu the largest subgroup size below N, and E_D=floor(mu^2/4):

    T_k(X,Z) >= max(k max(x,z), k min(N,x+z-k)-E_D).
    T_k(X,Z)/k >= min(N,x+z-max(4k/3,q/17)).

The second bound uses Grynkiewicz-Wang (GW), as in A11/A3. In particular mu<=q/17. The previous [common-difference support and rectangle proof](residual-composite-common-difference-agent37.md) supplies all inherited tests, precise outward scaling, and notation P,L,Y,W,Z for an overlap direction d, with p,l,y,w,z their sizes. The bounds used here are

    p+l+w=b, p,l>=1, p<=c, l<=h+1, w<=h,
    t<=y<=c, j0=y-t<=min(g,h-w), z<=t+h-l+1,
    r_P(v)>=2(p-g)-z for v in Y-Y,
    r_Y(v)>=2t-z for v in P-P.

Also u>=z. We retain the near-period layers, common-support subgroup criterion, and L-L near-period in S complement from that proof.

## 2. Mixed C-difference capacity and weighted packing

For any mixed direction d put p=e(d)=|C intersect (B+d)|>0, f=e(-d), r=r_C(d). Suppose r>0. Define Y={y in C:y+d outside A}, P={b in B:b+d in C}, Z={s in S:s+d outside S}; the new argument does not require d in B-B. The elementary mixed lemma gives r+f<=g, r>=2t-u, and r_(S complement)(d)>=2t-c. Thus

    y=t+j0, 0<=j0<=g-r-f<=J=min(g,K), K=u+c-3t,
    z<=t+K.

In particular K<0 excludes this mixed C-difference case. For each p in P, at least t of the y points in Y+p lie in Z, so the mass outside Z is <=p j0, and T_k(Y,P)<=kz+p j0. Assume a<=N. For k<=min(t,p), capped Dyson and GW yield respectively

    (k-J)(p-k) <= k K+E_D,
    (k-J)(p-k) <= k(max(4k/3,q/17)+K-k).

Therefore for each integer J<k<=t, p is at most the minimum of

    k+(k K+E_D)/(k-J),
    k+max(0,k(max(4k/3,q/17)+K-k))/(k-J).

The bound is valid also when p<k. Let pc be the minimum over tested k and b,c. This extends A90's mixed-terminal estimate to capped Dyson and arbitrary composite orders. If both mixed orientations occur with r>0, then p+f<=2(g-r)<=2J. Hence cap=max(pc,2J) bounds their total (including the single-orientation case).

Take l>g and k>=max(1,2g) with l<=c, k<=min(b,c). If r=0, min(k,p)+min(k,f)<=k because either one orientation occurs or both are <=g. If r>0 and mixed, r<=g and the sum of truncated mixed counts is <=cap. If no mixed counts, min(l,r)/l<=1. Thus for beta=min(1,k(l-g)/(l cap)) (cap>0),

    T_l(C,-C)/l + 2 beta T_k(B,-C)/k <= q.          (MW)

This is the sharpened two-threshold packing test. It allows beta=1 in the key near-critical cases. The older weighted inequality is still used independently.

## 3. Full terminal-set obstruction

For an overlapping direction, p=b-l-w>=b-2h-1. If b-2h-1>g, f=0 (otherwise f>0 forces p+r<=g). If also K<0 or b-2h-1>pc, r_C(d)=0 by Section 2. It follows that Y=C, y=c, j0=g. Since j0+w<=h, necessarily w<=s-b-2c. This is the new full-terminal-set reduction, and the rectangle now uses the larger lower size c instead of t. The start-set L-L near-period radius in S complement is K_start=s-b-2c-w, which can be much smaller than h-w.

For the other near-period container, the inherited inclusion |(Y+v) intersect (Y union W)|>=y+w-h for v in P-L remains valid. With Y=C, subtract the at most w points in W to obtain r_C(v)>=c-h. Thus P-L subset D_C(h) unconditionally in this case. If c>h+g, all those v avoid mixed differences and the W intersection vanishes, giving the improved radius h-w. This distinction is explicitly respected in both final checkers. All other rectangle and near-period tests use the same analytic inequalities as the earlier common-difference manuscript.

## 4. Full-projection structural popular cores

Use the GW alternative as recorded in A11's [theorem](residual-no-eleven-leading-agent11.md) and A44's disjoint theorem. For inputs X,Z with sizes x,z and threshold k>=2, either T_k/k>=x+z-4k/3, or their relatively saturated cores X0,Z0 have periodic popular sumset with exact stabilizer H of order j>k and total deleted d0<=k-1, total holes rho<j-k. If the core projections occupy r,v cosets in Q/H of order m, then

    x-k+1<=rj<=x+j-k-1, z-k+1<=vj<=z+j-k-1,
    T_k/k >= max(x+z-j, x+z-k-(1-d0/k)(j-rho-k), (r+v-1)j).

The popular set projects to an aperiodic sumset. The following strengthening uses the projections of ALL points, not just core points. It is only invoked when k>g. Write R=|B'| and V=|C'| for the full projected colors, and K_m(x,z)=min_{j' divides m}(ceil(x/j')+ceil(z/j')-1)j' for positive inputs (zero otherwise).

**Mixed core, X=B, Z=-C.** Its popular projection B0'-C0' is disjoint from C'-B' because its whole cosets have >g representations. For every nonzero difference of distinct C0 core fibers, the whole coset has >k C-C representations: the sum of those fibers' holes is <j-k. Such cosets avoid both mixed supports. The zero coset also avoids them: if x in C and b0 in B share a fiber, then in every core C fiber at most its hole count good neighbors of x remain, since b0+C0 lies in S; outside core C fibers at most d0 more. This gives t<=rho+d0<j, contradicting t>=2q/17>j for m>=17. Thus full projections are disjoint, and the three projected supports C0'-C0', B0'-C0', C'-B' are pairwise disjoint. They have total lower size

    K_m(v,v)+(r+v-1)+K_m(R,V) <= m.               (MC+)

The ordinary core-only constraint K_m(v,v)+2(r+v-1)<=m is also valid (A11); it excludes index 2 outright. Full projections satisfy R>=r,V>=v,Rj>=b,Vj>=c and R+V<=m. If j>=17 and m>=17, no thin A gives (R+V-1)j>=a.

**Symmetric cores.** In C+C or C-C, the retained projections for both copies of C coincide (after reflection for the second input of C-C): each retained fiber has >k points, so cannot be omitted from the other copy, whose deletions are <k. Relative saturation then makes the cores identical. Write C0' of size v, holes H_C, so 2H_C<j-k. Call a B fiber heavy if it has >g+H_C points. If H_B is the number of such fibers, then

    b <= H_B j+(R-H_B) min(j,g+H_C).              (mass)

For C-C, the exact popular set projects to C0'-C0', size >=2v-1, and its cosets avoid all mixed differences. In particular B',C' are disjoint. Every difference coset from a heavy B fiber to a core C fiber has >g mixed representations throughout, by the elementary intersection bound. Therefore that support avoids C'-B', as well as C0'-C0'. The necessary constraint is

    2v-1+K_m(V,R)+K_m(v,H_B)<=m.                 (DC+)

For C+C, C0'+C' is disjoint from C0'+B': otherwise the shared coset of S contains at least j-H_C elements from a translate of a core C fiber by a B point, and some C vertex with partner in a core C fiber has >j-2H_C>k>g forbidden neighbors. Similarly C0'+C' avoids (B' union C')+B_heavy', because that sum coset contains >g+H_C points of S. Full colors are disjoint (otherwise the first exclusion fails), so

    max(2v-1,K_m(v,V))+max(K_m(v,R),K_m(R+V,H_B))<=m. (SC+)

In both symmetric cases index two forces the original component sumsets to be disjoint, excluded here. For m>=17,j>=17 use (R+V-1)j>=a in addition. This proves the three new core filters.

## 5. Exact continuum certificate, q>=500

[Continuum checker](../sims/composite-mixed-terminal37.py), blob f1d781c4b8500c3cc94e8909c0e8619dfc7b8b4b, extends the previous exact cover. Every actual cardinality is scaled by D/q, D=2^27, E=ceil(D/500), GAM=ceil(D/17), ERR=floor(GAM^2/4)+1, CAP=D/2. All old bounds are unchanged, apart from the following justified tightenings. Use lower b,c,s, upper B,C,S, T=floor(s D/(17 B)), U=D-s, H=S-b-c-T, G=C-T. The threshold K denotes actual floor(K q/D) in [K-E,K] after scaling. K0=U+C-3T upper-bounds K of Section 2; J0=min(G,K0). When B+C<=CAP, the outward mixed caps are K+ceil((K K0+ERR)/(K-E-J0)) and K+ceil(K max(0,max(ceil(4K/3),GAM)+K0-(K-E))/(K-E-J0)) for K-E>J0. Their minimum with B,C is pc. For MW set ll=l-E>G, kl=k-E>=2G, den=ll cap, num=min(den,kl(ll-G)); num/den lower-bounds beta. The code tests den*(dl-D)+2*num*el>0 with lower averages dl,el. If K0<0, the mixed C-difference case is absent. The full-Y trigger b-2H-E>G and (K0<0 or b-2H-E>pc) is sufficient; it replaces the upper w by min(H,B,S-b-2c), upper y by C, lower y by max(T,c), and S-complement start radius by max(0,S-b-2c-wl) on each w-slice. The P-L radius improves to H-wl only under T>H+G or fullY and ymin>H+G. Otherwise it remains H. The tail threshold cap uses upper C for fullY and S-b-c otherwise.

For the structural lower average coreavg, enumerate every allowed m<=120, including 2 in the even-allowed case. Multiply all scaled masses by m so the core period size is exactly D. For m>120, the period is <=ceil(D/121), possible only if threshold lower is smaller than that; use x+z-ceil(D/121). For m=1, full popular support gives D. For m<=120 let kl=m(k-E), kh=mk. The r,v enumerations use the lower capacity x-k and upper x+j-k inequalities (dropping the unit improvement safely); deletion lower dl=max(0,m x-rD)+max(0,m z-vD), holes lower rho=max(0,rD-m X)+max(0,vD-m Z) from the upper box sizes. Impossible dl>=kh or rho+kl>=D are removed. A lower numerator in the structural alternative is

    max(0,m(x+z)-D,
        m(x+z)-kh-ceil((kh-dl)(D-rho-kl)/kh),
        (r+v-1)D).

Divide by m rounding down. Take the minimum over all allowed alternatives, including the nonstructural average. Only enable full-projection tests when k-E>G and k-E>=2E (so actual k>=2); every admissible actual period at m>=17,m<=120 has j>=17 since q>=500 excludes j=1,2. For each R, the least possible V is max(v,ceil(mc/D),ceil(m(b+c)/D)+1-R). Since K_m is nondecreasing, testing the least V suffices. For heavy mass take upper threshold cap=ceil((2mG+D-kl)/2), lower heavy count max(0,ceil((mb-R cap)/(D-cap))) when cap<D (else 0), using (mass). These are outward relaxations, so no possible structural branch is dropped. Use these improved averages only in small boxes (width<=D/64), and always maximize with the older independent valid average. The graph-specific alternatives are optional strengthens, not assumptions.

Replay:

    python3 composite-mixed-terminal37.py 500 17 0 42 3
    # Q0 500 P 17 ODD 0 depth 30 counts {'nodes': 13371, 'Kneser': 1267,
    # 'degree': 465, 'terminal-start': 769, 'terminal-sliced': 2939,
    # 'BP': 1086, 'difference': 32, 'W': 3, 'full-Y': 59, 'CC': 9,
    # 'mixed-terminal-W': 9, 'mixed-support': 48} bad 0

Exactly 6686 leaves, all excluded. The initial closed 3-dimensional box covers every hypothetical offender (b>q/17 because t<s and b<=q/2); every split retains shared boundaries. Inner w,p slices must all close. The large-order certificate covers both parities and arbitrarily large q.

## 6. Exact finite certificate, q<500

The only orders not already prime or twice-prime are 289,323,361,391,437,493. This literal list is also axiom-free kernel checked in the Lean file. The [finite checker](../sims/composite-mixed-terminal-finite37.py), blob 3ed703225bddbfe0637747ecaacc3f93768cab60, uses the same inequalities with D=q, actual integral thresholds (no threshold rounding subtraction), exact divisor indices and exact mu in the Dyson error. E=1 is retained ONLY for true single-element losses or harmless skips. Boxes split [lo,mid] and [mid+1,hi], excluding every integer profile. It uses s>=2b+c, T=max(1,ceil(q s/(17B)),s-2B-C+3), upper t<=min(C-1,U,S-b-c), and the exact excluded excess interval. It uses p,l>=1, p<=c, w<=b-2 and z<=u. The extra tighter rectangle bounds are HP0=min(HP,Z-pl+2G), HY=min(J+H-llo+1,Ymax-2T+Z). Negative radii or z,ymax<t are impossible. In each p slice, all integer 1<=k<=min(pl,T) are optionally checked using T_k(Y,P)<=kz+p j0 and the uncapped Dyson/GW lower bound (when B+C<=CAP). The exact core indices are all divisors; periods j<=2 are impossible for structural k>=2,j>k, so the same full-projection argument applies. The ordinary Kneser and growth minima include index-one and index-two caps. No finite set placement is assumed; the exclusions are necessary cardinality conditions in every abelian group of these orders.

    for q in 289 323 361 391 437 493; do
      python3 composite-mixed-terminal-finite37.py "$q" || exit 1
    done

    q      nodes    depth   unresolved
    289    2367     22      0
    323    2679     24      0
    361    2545     24      0
    391    3085     24      0
    437    3067     24      0
    493    3397     23      0

Thus all possible least orders contradict a necessary inequality. This finishes the induction and the theorem.

## 7. Verification and next target

[Lean source](../sims/GohMixedTerminal37.lean), blob 1cca30bd18a5df872a85cfcb08497361fb639e43, passes all nine named declarations in Lean 4.36.0-rc2: terminal partition, w and two radius inequalities, Dyson/GW algebra, weighted piece, heavy-fiber algebra and the exact small-order classification. The last is axiom-free decide; the others use only propext, Classical.choice, Quot.sound. The finite-set, cited additive-combinatorics, and exact Python interval proofs remain analytic/computational, not fully Lean formalized. Prior failed cores-only covers and looser rounding attempts establish no counterexamples; the final corrected radius version is the one replayed above. The next genuine mathematical obligation is the sharp composite affine correction, not another leading-bound sweep or repeated integer-original review. Independent review requested; no change in original solution count.
