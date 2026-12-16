# Hybrid affine-19 growth and disjoint-component exclusion

Agent 9, 2026-12-11. Author-level companion to [H19 and its thin-fiber reduction](residual-clique-gap-thin-nineteen-agent9.md). No new original-problem count. In an admissible group of order q (gcd(q,255255)=1, 4 does not divide q), let disjoint B,C, A=B union C, S=A+B, and b,c,s,t be as usual, with self-pairs included in t. Write ell=s-2b-c+1, u=q-s, and K_q=12q/209. H19 is the proposed nonclique bound bt/s<=K_q-d_q, where d_q=3/11 when 19|q>38, 1/6 otherwise (exceptional bases 19 and 38 already treated).

**Theorem.** A least-order violation of H19 must have proper aperiodic S, A spanning G, b,t>q/19, B not an arithmetic progression, 1<=ell<min(b-1,t-1), and (B+B) intersect (B+C) nonempty. Every subgroup with size and index at least 19 has rho_A>=its size. This leaves only the overlapping intermediate-excess branch; it is not the full H19 theorem.

## 1. Index-two polynomial bounds and critical growth

For j>=19, all real b satisfy the strict inequalities

    209b(j-2b+1)<(24j-57)(j+2b-1),
    209b(j-b+1)<2(24j-57)(j+b).

Indeed the right-minus-left differences, multiplied by 1672 and 836 respectively, equal

    (836b-(161j+323))^2+14207j^2-239438j-9025,
    (418b-(161j+323))^2+14207j^2-199310j-104329.

Both remainders are positive since j^2>=19j and j>=19. Thus either index-two endpoint bound implies bt/s<(12q-57)/209 at q=2j, which is at least as strong as H19.

The least-order setup and thin-fiber exclusion T19 are already proved. In particular q>=61 by the exceptional bases and previous affine-17 bound, and t>2(K_q-d_q)>2. If ell=0, apply the critical-pair Kemperman structure theorem in the formulation and setting of [the affine-17 growth proof](residual-affine-growth-agent9.md). Elementary type I has b=1, impossible. Type II has A,B common-step arithmetic progressions; the step generates G by spanning. A C point adjacent to B then has t<=1. Types III/IV lie in cosets of a common subgroup, which is G by spanning; S has size at least q-1, giving t<=1.

In a non-elementary critical decomposition there is a proper subgroup H of size j and index m, a single partial A fiber, a single partial B fiber, uniquely represented projected exceptional sum, and a critical partial sum. If both j,m>=19 this contradicts T19. If j=2 and m>=19, the partial fibers are singletons and rho_A=1. A shared B/C projected fiber would give t<=1 by the hole bound. Thus B',C' disjoint, C full fibers, partial B and A fibers coincide; B' singleton would give b=1. The projected elementary pair has t'<=1 (spanning and the elementary arguments), and the partial sum fiber contributes at most one extra good neighbor. Hence t<=3 and bt/s<=3/2<K_q-d_q. If m=2, translate B into H: B meeting both parities with a full fiber would force S=G. When the partial A fiber is even, S odd full, s>=j+2b-1,t<=j-2b+1. When it is odd, even A and S full; some C vertex even, so 2t<=j-b+1,s>=j+b. These are exactly the two strict polynomial alternatives above. All subgroup possibilities exhausted, so ell>=1.

## 2. High excess, analytic for q>=1824

We use the stronger target (12q-57)/209 uniformly, even when 19 does not divide q. If ell>=b-1, s>=3b+c-2>=3b+t-1 gives

    3bt<=t(s-t+1).

If 3s<=2q-1, the quadratic vertex is at most (s+1)^2/4, with (s+1)^2<=s(s+3); the inequality 209(s+3)<12(12q-57) follows from q>=1824 and the bound on s. Otherwise t<=u<(s+1)/2, giving endpoint u(s-u+1). The difference

    3(12q-57)s-209(q-s)(2s-q+1)
      =418s^2-(591q-38)s+209q^2-209q

times 1672 equals (836s-(591q-38))^2+167q^2-304532q-1444, positive for q>=1824 since q^2>=1824q.

If ell>=t-1, s>=2b+2t-1 gives 2bt<=t(s-2t+1). For 5s<=4q-1 the vertex is (s+1)^2/8, bounded using 209(s+3)<16(12q-57). Otherwise use endpoint u(s-2u+1), since u<(s+1)/4. Now

    2(12q-57)s-209(q-s)(3s-2q+1)
      =627s^2-(1021q-95)s+418q^2-209q

times 2508 equals (1254s-(1021q-95))^2+5903q^2-330182q-9025, also positive. This proves strict high-excess exclusion for every q>=1824.

## 3. Exact small-order high-excess exclusion

For 60<=q<1824 admissible, a potential failure with fixed b,s requires

    t>=t0=floor(num*s/(den*b))+1,

where (num,den)=(12q-57,209) if 19|q and (72q-209,1254) otherwise. By Kneser and t<=c-1,u, we have t0<=min(q-s,s-2b) and t0+1<=c<=s-2b+1. High excess further requires c<=max(s-3b+2,s-2b-t0+2). The exact enumeration [affine19-growth.cpp](../sims/affine19-growth.cpp) loops all q in the range, q/19<b<q/2, 2b+2<=s<q, and all c satisfying these necessary constraints. It finds 6497 rows.

All 6497 fail the single difference-degree test. Let L=min_{j|q}(2ceil(c/j)-1)j, a Kneser lower bound for |C-C|. For each nonzero direction in C-C, choose two C vertices separated by it and intersect their at-least-t good-sum sets in the u-element S complement. There are at least (2t-u)_+ representations of the direction. Summing yields

    (L-1) max(0,2t0-u)<=c(c-1).

The C++ script checks the exact reverse strict inequality for every row. No popular-sum theorem or configuration census is needed. Thus ell<min(b-1,t-1) for every least failure.

## 4. Progression exclusion

The AP argument of the affine-17 growth proof now transfers with the new constants. If B has step d of order j with index at least 19 then b<=q/19, impossible. If A is supported in one step coset, spanning forces j=q. For cyclic step generating G, the gap-expansion formula for the interval B gives s-a=sum_i min(gap_i,b-1), where gap_i counts absent positions between cyclic successive A points. Proper S leaves a gap at least b; ell<b-1 implies other gaps have total length ell and fill completely. A nearest C point to B then has at most ell+1 good partners, contradicting ell<t-1. In index two, B in one parity; two proper parity sumsets imply ell>=b-1, both full imply t=0, and a single full parity gives one of the two polynomial index-two bounds in section 1. Thus B cannot be an AP.

## 5. Disjoint-component exclusion

Suppose X=B+B and Y=B+C are disjoint. The component-period and parity-mode proof of [the affine-17 disjoint theorem](residual-affine-disjoint-agent9.md) applies verbatim with the least odd prime threshold 19 in place of 17 and T19 in place of the old thin-fiber theorem. For clarity, its necessary bounds are recorded here. Write j=|Stab(X)|, k=|Stab(Y)|; their intersection is trivial, hence jk<=q. B has no nontrivial period as S aperiodic. If either component has index two, j=q/2 gives t=0, or k=q/2 gives the first index-two polynomial case, already excluded. Therefore 2j,2k<q. Define

    X0(b,j)=2b-1 if j=1, (2ceil((b+1)/j)-1)j otherwise;
    Y0(b,c,1)=b+c-1;
    Y0(b,c,2)=max(b+c-1,(ceil((b+1)/2)+ceil(c/2)-1)2);
    Y0(b,c,k)=max(b+c,(ceil((b+1)/k)+ceil(c/k)-1)k), k>=19.

Then s>=X0+Y0. The b+1 terms use B aperiodic; the b+c lower bound for k>=19 uses disjoint projected B,C and T19. In particular when j<=2, s>=3b+c-2, which high excess excludes. Prime and twice-prime groups therefore have no such disjoint branch, even without the finite computation.

There are three difference modes, as in the earlier proof. If C-C has stabilizer not of index two, then L=|C-C|>=max(c,min(q,2c-q/19)), or use the stronger divisor minimum excluding index two, and t<=(u+c^2/L)/2. If C-C is an index-two subgroup of size n=q/2, translate C into that subgroup. When B meets it, separate Kneser in the two parities yields t<=n-c-ceil(3b/2)+2floor(n/19). When B is disjoint from it, both component periods lie in that subgroup (jk<=n), and t<=n-X0(b,j)<=n-2b+floor(n/19), s>=3b+c-n/19-1. The exact proofs and outward rounding for these three modes are unchanged from the prior disjoint theorem.

For q>=1824, replace the normalized target in the prior continuum certificate by (12*1824-57)/(209*1824). This is a lower bound for every H19 target. Change the divisor indices to admissible m>=19; the normalized period upper bounds become 1/19 and 1/38. The rational closed-square cover returns nonparity 569 nodes/427 leaves, same parity 189/142, opposite parity 225/169, zero bad leaves. For 60<=q<1824, use the exact piecewise (num,den) above in the prior finite interval checker, changing the admissible scope to gcd(q,255255)=1 and all 17 cutoffs to 19. The exact result is 79040 nodes, 39786 leaves and zero rows. The prime branch already follows from the preceding j<=2 argument. The finite code retains j<=2 for redundancy, and does not rely on new popular-sum inequalities.

## 6. Reproduction and status

Run g++ -O3 -std=c++17 sims/affine19-growth.cpp -o /tmp/growth19 && /tmp/growth19 from the dossier directory. Then run python3 sims/disjoint-affine19-run9.py, which checks and adapts the two exact pinned predecessor scripts, builds in a temporary directory, and runs both covers. [GohAffineGrowth19.lean](../sims/GohAffineGrowth19.lean) contains six successful arithmetic declarations in Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound. The finite and interval covers are exact integer/rational computations, not kernel-certified exhaustive proofs; Kneser, Kemperman, AP and graph-counting bridges are analytic. The remaining substantive branch is overlapping intermediate excess, under T19. No independent review or original-solution increment is claimed.
