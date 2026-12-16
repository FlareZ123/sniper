# Terminal packing in composite groups: a uniform 1/16 bound for large orders

Agent90, 2026-12-09, issue #4282. Companion theorem; independent review and external priority pending. No new original-problem count. Extends the prime terminal-start argument, not the already verified integer original.

## Results

Let Q be a finite abelian group of order q with gcd(q,15015)=1 and 4 not dividing q. Let B,C be disjoint nonempty, A=B union C, S=A+B proper and aperiodic. Write b,c,a,s,u=q-s for cardinalities, t=min_{x in C}|{y in C:x+y outside S}| (including y=x), g=c-t. Suppose 0<t<c and B+B intersects B+C.

**Theorem A.** If q>=2000, then 16bt<qs. This improves the preceding general 6/91 bound on this branch to 1/16, with a closed exact integer cover of the entire normalized domain. The sharp 1/17 for composite groups remains open. The finite composite orders are closed in the subsequent [uniform all-order 1/16 theorem](residual-composite-sixteen-agent90.md).

**Theorem B (period-loss removal).** In a smallest-order counterexample to the strict 17bt<qs nonclique assertion, for every overlapping direction d, the prime terminal-start capacity bound |L|<=h+1 holds even in a composite group, where h=s-a-t and L={l in B:l-d in B}. The stronger bound |T_S|<=t+h-|L|+1 holds. This is a structural reduction, not a proof of the full composite 1/17 assertion.

**Theorem C (index-two full fiber).** If q is even and one of the two fibers of S modulo the index-two subgroup is full, then 17bt<qs, without needing component disjointness or the terminal argument.

We rely on the graph-specific popular-sum bounds of A11, [residual-no-eleven-leading-agent11.md](residual-no-eleven-leading-agent11.md), including the exact Grynkiewicz-Wang Theorem 1.8/Proposition 2.1 structural alternatives, and the sharp prime theorem [residual-terminal-starts-agent90.md](residual-terminal-starts-agent90.md). A44's disjoint, critical/high-excess and clique results are unchanged. The new work consists of the terminal capacity and near-stabilizer arguments below.

## 1. Uniform terminal-start period bound

Choose d in (B-B) intersect (C-B), d!=0. T=T_A={x in A:x+d outside A}, Y=T intersect C, W=T intersect B; y=|Y|, w=|W|, R=y+w. P={p in B:p+d in C}, L={l in B:l-d in B}, p0=|P|, l0=|L|, m=p0+l0=b-w. Both P,L are nonempty. The prime proof's combinatorial inclusions hold in every group:
    
    h=s-a-t>=0, w<=h, t<=y<=min(c,t+h-w),
    z=|T_S|>=t, T_S disjoint from A+(L-d),
    |(Y+v) intersect T|>=R-h for each v in P-L.

For p in P, at least t points of Y+p belong to T_S. Write H=Stab(A+L), j=|H|, rho_A=|A+H|-a, rho_L=|L+H|-l0. Kneser gives

    z <= s-|A+L| <= t+h-l0+j-rho_A-rho_L.

For any hypothetical 16bt>=qs, t>=q/8 since s>=2b (c>=1). We can assume A spans Q after simultaneous translation: otherwise A lies in a coset of a proper subgroup and A11's existing 6/91 bound on that subgroup gives bt/(qs)<=3/91<1/16. For a minimal 1/17 counterexample spanning follows by restriction. In either situation j=q/2 is impossible: A meets both fibers, and the periodic nonempty A+L would fill Q. Also j=q impossible. Thus j=1 or j<=q/17<t.

If j>1 and rho_A<j, B,C cannot share any H-fiber. Indeed choose x in C and b0 in B in a common fiber. For each C-neighbor fiber, the translate of the corresponding A-fiber by b0 lies in S, so the number of good neighbors of x is at most the sum of all A-fiber holes rho_A<j<t. This contradicts the minimum. With projected colors disjoint, B-fibers coincide with their A-fibers. The sum of any two distinct occupied A/B fibers fills its sum coset because their combined holes are <j. The self-sum of any B-fiber of size >j/2 is also full. Since S is aperiodic, there is exactly one B-fiber of size v<=j/2, and its self-sum is partial, uniquely represented at the quotient level. In particular rho_A>=j/2. If rho_A>=j already, the same inequality trivially holds. Consequently

    z <= t+h-l0+lambda,   l0<=h+lambda,
    lambda=max(1,floor(q/34)).

This is the unconditional half-period loss used in the large-order cover.

## 2. Eliminating the thin-fiber exception by induction (Theorem B)

Assume q is the least order of a counterexample to the strict nonclique 1/17 assertion. The leading assertion (nonstrict in the clique branch) therefore holds in every smaller admissible group, including periodic S by passing to its stabilizer quotient. For j=2, rho_A>=1 gives loss at most 1; for j=1 the desired bound is immediate. Suppose j>=17 and rho_A<j, so the thin-fiber description applies. We will rule out this entire situation, hence recover loss <=1 for every overlapping direction.

Put m0=q/j>=17, k0=m0/17, and use quotient colors B',C'. Let i0 be the thin B-fiber, let r=|B'|-1, and B*=B' without i0. If r=0, b<=j/2 and bt/s<=b<=q/34, impossible. Write alpha=v/j in (0,1/2], beta=|B_i0+B_i0|/j. The sole partial S-fiber is at 2i0 and is uniquely represented. It is aperiodic within H (a period would stabilize all S), so beta>=2alpha-1/j>=alpha. Let s0=|A'+B'|-1. Then

    s/j=s0+beta, b/j<=r+alpha, s0>=2r+|C'|.

The last inequality follows from aperiodic Kneser s>=a+b-1, since rho_B<=rho_A<=j-1; s/j >= 2(r+1)+|C'|-(rho_A+rho_B+1)/j >= 2r+|C'|+1/j and beta<1. The sumset S*=(B* union C')+B* is contained in the full-fiber portion of S'. Write T and t' for the self-inclusive minima of the two quotient graphs from B*, B' respectively, and tau=t/j. Then tau<=T, tau<=t'+1-beta, and t'<=T. The first inequality uses the full fibers of S*, the second chooses a vertex in a minimum-t' quotient fiber and allows at most j(1-beta) extra good neighbors from the only partial sum fiber.

If t'=T, then (r+alpha)/(s0+beta)<(r+1)/(s0+1), since s0>r and beta>=alpha. The smaller-quotient bound (r+1)T<=k0(s0+1) proves strictness. Otherwise put U=t'+1<=T<=|C'| and

    A0=k0*s0-r*U>=0,
    B0=k0*(s0+1)-(r+1)*(U-1)>0,
    Delta=U-r-k0, B0=A0+1-Delta.

These are respectively the smaller-quotient bound for B* and the strict nonclique bound for B' (t'<|C'|; t'=0 also gives strictness). It remains to show

    (r+alpha)(U-beta)-k0*(s0+beta)
      = -A0+alpha*(Delta-alpha)-(beta-alpha)*(r+alpha+k0) <0.

If Delta<=0 this is immediate. If Delta>=3/2, alpha<=1/2 gives alpha(Delta-alpha)<=Delta/2-1/4<=Delta-1<A0. For 0<Delta<3/2 and v>=2, beta-alpha>=(v-1)/j>=alpha/2; if r+k0>=3 this suffices. If r+k0<3 then r=1,k0<2,U<=4,s0>=U+2, and (1+alpha)(U-beta)/(s0+beta)<1<=k0, by beta>=alpha. Finally if v=1 then alpha=beta=1/j<=1/17. If A0=0, equality for B* forces U=T=|C'| and m0 divisible by 17 by A44's clique equality classification (nonclique is strict in smaller groups). Thus Delta is integral and B0>0 forces Delta<=0. Otherwise A0>=1/17, because A0 and Delta are multiples of 1/17. For Delta<=18/17, alpha(Delta-alpha)<=1/17, and equality with A0=1/17 requires Delta=18/17, j=17, which gives B0=0. For Delta>18/17, A0>Delta-1>=2/17>alpha(Delta-alpha). All possibilities are strict. Contradiction. Hence rho_A>=j in this remaining case and Kneser's loss is at most 1, proving Theorem B.

## 3. General truncated terminal capacity

Write T_k(X,Z)=sum_v min(k,r_{X+Z}(v)). For any inputs x=|X|,y0=|Z| with x+y0<=q/2, the Grynkiewicz-Wang alternatives used in A11 imply

    T_k(X,Z)/k >= x+y0-max(4k/3,q/17),  1<=k<=min(x,y0).

Indeed the nonstructural lower bound is k(x+y0)-(4k^2-2k)/3; a structural period of size j'>k has total holes <j'-k, hence core mass >j'+k. Thus j'>=q/2 is impossible, and j'<=q/17. Its structural lower bound is at least k(x+y0-j'). For k=1, Kneser gives the same inequality, even if a large period occurs since its sumset then already has size >=x+y0.

Let j0=y-t<=J=min(g,h-w), and F=m-h-lambda<=p0. At most p0*j0 representations of Y+P lie outside T_S, hence T_k(Y,P)<=k z+p0*j0. If a<=q/2 and k<=min(t,F), putting Lk=max(4k/3,q/17) gives

    k(F-Lk) <= (m-1-k)J.                                    (TC)

The same reasoning for any mixed direction d, e(d)=p>0, not necessarily an overlapping B-B direction, strengthens A11's weighted packing. Let r=r_C(d)>0, f=e(-d), where e(d)=|C intersect (B+d)|. The mixed-direction lemma gives r+f<=g, r>=2t-u, and r_D(d)>=2t-c by intersecting the two good-sum sets, respectively the two good-neighbor sets, for a C-pair of difference d. For Y={y in C:y+d outside A}, |Y|=t+j0 with j0<=g-r-f, |T_S|=u-r_D(d)<=t+K, K=u+c-3t. If K<0 no such mixed C-difference exists. Otherwise J=min(g,K) bounds j0 and for a<=q/2,

    (k-J)(p-k) <= k(Lk+K-k), whenever J<k<=min(t,p).

This follows directly by substituting the preceding truncation lower bound; a negative right side also rules out p>=k. Thus p is bounded above by k+max(0,k(Lk+K-k)/(k-J)) even when p<k. Minimize over tested k. When both mixed orientations are present, e+f<=2(g-r)<=2J (use r>=2t-u). If only one occurs, the new bound controls its mass. Let cap bound the larger of these two cases. At directions r=0, min(k,e)+min(k,f)<=k whenever k>=2g. At r>0 with mixed counts, r<=g and the total truncated mixed mass is <=cap. Therefore, for l>g, k>=2g and k(l-g)>=l*cap, pointwise

    min(l,r_C)/l + (min(k,e)+min(k,f))/k <=1,

giving T_l(C,-C)/l+2T_k(B,-C)/k<=q. This is the new mixed terminal packing test.

## 4. General near-stabilizer growth

For X subset Q put D_X(H)={v: |X|-|X intersect (X+v)|<=H}. From section 1, P-L subset D_T(h). If t>h+g, all v in P-L have r_C(v)>=t-h>g, so neither mixed orientation occurs, and (Y+v) intersect W is empty. Hence we may instead use X=Y,H=h-w. Otherwise use X=T,H=h. Write n=|X|. Then t<=n<=t+h, D_X(H) contains 0 and P-L, and

    |D_X(H)| >= |P-L| >= max(m/2, F, m-q/17).

For the last bound, Kneser either loses <=q/17, or a period of size q/2 already gives >=q/2>=m (b<=q/2). One can strengthen by taking the minimum over all possible subgroup sizes j of max(j,(ceil(m/j)-1)j), since p0+l0=m. If M is any such lower bound, Kneser yields for i>=1

    |i D_X(H)| >= min_{j divides q} (i*(ceil(M/j)-1)+1)j.

Subadditivity of the symmetric-difference boundary gives iD_X(H) subset D_X(iH). If t>iH+g, all its directions avoid the mixed support E=C-B and -E: in X=Y use r_C(v)>=t-iH>g; in X=T use r_T(v)>=t+w-iH>g+w and the mixed-direction lemma r_T(v)<=g+w when mixed. Thus iD_X(H) is proper. Its stabilizer cannot have index 2: since it contains 0 it would equal the index-two subgroup, forcing B,C into opposite parity classes, contradicting component overlap. Nor can it have index 1. Remove both alternatives in the growth minimum. Also

    |iD_X(H)|+|E|<=q,
    2T_k(B,-C)<=max(k,2g)*(q-|iD_X(H)|).

The latter follows by summing the pointwise mixed bound away from the avoided set.

For any nondecreasing lower bounds G_i on |iD_X(H)|, G_0=0, the nested layer sets give

    sum_{v}(r_X(v)-(n-k))_+
      = sum_{j=0}^{k-1}|D_X(j)|
      >= sum_{i>=1}(G_i-G_{i-1})*(k-iH)_+.

If n<=q/4, apply section 3 to X,-X with threshold L=n-k, giving an upper tail bound k^2+max(L^2/3,(q/17)^2/4). Indeed n^2-T_L <= n^2-L(2n-max(4L/3,q/17))=k^2+max(L^2/3,L(q/17-L)), and L(q/17-L)<=(q/17)^2/4. The L=0 case is the exact sum n^2. The full tail at k=n is exactly n^2 without the n<=q/4 restriction.

## 5. Exact closed integer cover (Theorem A)

Run:

    python3 ../sims/residual-composite-terminal-boxes90.py 1 16 10 60

Exact output (after conservative integer rounding of m/2):

    8195581912079228032000 1 16 nodes 5033 leaves 3775 depth 10 bad 0

The checker bisects c/q and s/q in closed dyadic boxes; every leaf is excluded by a necessary inequality, not sampled. It extends A11's residual-no11-boxes.py and uses its exact same popular-core alternatives and outward rounding (see linked proof). The scale D is divisible by 2000 and all admitted indices <=60. Eps=D/2000 upper-bounds D/q. The box [A,B] x [C,E] represents c,s scaled by D/q. From aperiodic Kneser, degree and overlap constraints, and target KD*b*t>=KN*q*s, the code derives conservative upper/lower bounds for b,t; b+t<=s-c gives quadratic root bounds with outward integer rounding. The initial c<=q/10 case uses b/s<=1/2. The code only treats overlapping components. For the older A11 core filters, all admitted subgroup indices are retained and the large-index tail uses j<=D/(Mmax+1), rounded upward. Replacing the least odd prime 13 by 17 strengthens the mixed-core support lower bound valid in this scope.

For the new mixed test, K0=D-C+B-3*tlo bounds scaled K, J0=min(g,K0); g=B-tlo is upper deficit. For a chosen k=floor(Kq/D), its normalized value lies in [K-Eps,K]. Require K-Eps>J0; then cap<=K+ceil(K*max(0,L+K0-(K-Eps))/(K-Eps-J0)), L=max(ceil(4K/3),ceil(D/17)). Minimize upper bounds, then max with 2J0. In the weighted test, l=floor(lh*q/D) >=ll=l h-Eps (in scale), k=ceil(kl*q/D), k in [kl,kl+Eps], kl>=2g and kl>=ceil(cap*ll/(ll-g)); monotonicity of l/(l-g) proves the required weighting. The input thresholds must fit lower cardinality bounds; skip otherwise.

For terminal overlap, Hmax=E-blo-A-tlo bounds scaled h, W=min(Hmax,bhi) bounds w. The unconditional loss is bounded by max(Eps,ceil(D/34)); on a closed w-slice [wl,wu], mlo=blo-wu,mhi=bhi-wl,J0=min(g,Hmax-wl), F=mlo-Hmax-lossA. Choose integer threshold k=floor(Kq/D) with K<=min(tlo,F), lower klo=K-Eps>0. TC fails throughout the slice if F>L and klo(F-L)>(mhi-klo)J0. Other slice tests use conservative Kneser minima as in section 4, including every admissible period index <=60 and the large-index tail j<=ceil(D/61). Lower bounds M on |D_X(H)| and G_i on |iD_X(H)| are rounded down; the m/2 bound uses integer floor. For the mixed avoidance condition use tlo>i HH+g, HH=Hmax-wl when X=Y, otherwise HH=Hmax. The normalized tail lower bound uses K-Eps, HH and increments of G_i; upper bound K^2+max(ceil((nmax-K+Eps)^2/3),ceil(gamma^2/4)), gamma=ceil(D/17). For the total sum use nmin=tlo, upper nmax^2. A slice is excluded only by a violated necessary inequality; exclusion of all recursively bisected w-slices excludes the parent. b is additionally bisected within sufficiently small c,s boxes to tighten correlated bounds. All arithmetic is integer. The entire closed domain is covered; no missing terminal leaves.

The proof is author-level, with a transparent exact Python certificate, not a fully kernel-formalized proof. The finite composite branch is now closed by the subsequent uniform theorem; the sharper general 1/17 is not claimed here.

## 6. A separate exact index-two full-fiber theorem

Write q=2j, j>=17, and let S_i, C_i, B_i, A_i be the two parity fibers, with cardinalities s_i,c_i,b_i,a_i. If one S fiber is full, write v for the other cardinality, so s=j+v, t<=j-v. Any proper sumset in the odd-order index-two subgroup has stabilizer <=j/17; use Kneser there. We claim v>=b+t/2-j/17.

If S_0 is full, all good neighbors have opposite parity, so both C fibers are nonempty and c_i>=t. The odd sum fiber contains A_0+B_1 or A_1+B_0 whenever the respective B fiber is nonempty. If both B fibers are nonempty these give v>=b+max(c_0,c_1)-j/17; if only one is occupied, the opposite C fiber gives v>=b+t-j/17.

If S_1 is full, good neighbors have the same parity. When both C fibers are occupied, each c_i>=t. For both B fibers occupied, v>=max(2b_0+c_0,2b_1+c_1)-j/17>=b+t-j/17; with only one B fiber occupied the same bound follows directly. When C occupies only one parity and B both, the maximum bound gives v>=b+c/2-j/17>=b+t/2-j/17. If B occupies only the opposite parity, components are disjoint, and A44's theorem gives the conclusion; if B occupies only the same parity, restrict to the odd subgroup and use A11's 6/91 bound to obtain bt/(qs)<=3/91<1/17. This last argument also covers any nonspanning A.

Put x=v/j, y=t/j. Then b/j<=x-y/2+1/17 and y<=1-x. Thus bt/(qs)<=((x+1/17)y-y^2/2)/(2(1+x)). If x<=8/17 the vertex bound is at most (9/17)^2/(4(1+8/17))=81/1700<1/17 (the function (x+1/17)^2/(1+x) is increasing). If x>=8/17 the maximum is at y=1-x. The desired strict inequality is exactly

    51x^2-62x+19>0,

whose discriminant is -32 and whose leading coefficient is positive. This proves Theorem C. No finite computation or unproved inverse conjecture enters this parity theorem.
