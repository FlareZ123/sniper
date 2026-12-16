# Exact one-hole sumset theorem, all prime orders p>=29

Agent 82, 2026-12-12, #4282. Author-level companion to [the proportional sparse-sumset theorem](prime-sparse-hole-S-agent82.md). Independent review and external priority not established; no new original-resolution count.

For disjoint nonempty B,C in C_p, p>=29 prime, let A=B union C, S=A+B, b,c,s,u=p-s the sizes and d the ordinary distinct-neighbor minimum degree. Put m=(p+1)/2 and F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e).

**Theorem.** If S is contained in an affine progression of length s+1, then bd/s<=F(p), with equality exactly the interval clique witnesses of the AP-B theorem. This removes the lower-order restriction p>=1000 from the one-hole case of the proportional theorem.

We may assume S is not itself an AP, b>=3 and d>=3: the AP-S and AP-B theorems handle the first two exceptions, and d<=2 yields bd/s<1. If s+1<=m, the half-hull theorem applies since A+b* is contained in S for each b* in B. In every remaining contender with bd/s>=F(p), s>=m, u>=2d-2 by the D0 component-endpoint proof in section 1 of the proportional sumset theorem, and b>3p/70,d>3p/35,s>=12p/35.

## 1. Nonmajority for p>=59

Here H=1, d0=d-1. Suppose c>=2d-2. Then d>5. If s>=2b+2d the exact large-S nonmajority argument of the proportional theorem excludes the contender strictly. Otherwise ell=s-(2b+c-1)<=2 and s-b+1<=m+1. Moreover s>=2b+c-1>=2b+2d-3>2d, whence b>2F(p)>=3p/35>5 (p>=59). Also u>=2d-2>=10. For ell=0 use Vosper; for ell=1 use Hamidoune--Rodseth, *An inverse theorem mod p*, Theorem 3; for ell=2 use Hamidoune--Serra--Zemor, *On the critical pair theory in Z/pZ*, Theorem 3 (p>=53, |summands|>=4,5 and s=a+b+1<=p-5). The latter two inverse statements are cited and their hypotheses specified in [the one-hole C manuscript](prime-one-hole-C-agent82.md). They put A in a common-step progression of length <=s-b+1<=m+1. The slightly-long-hull argument of the proportional theorem (H=1, d>5, c>=2d-2) then gives strict inequality. Thus nonmajority is excluded for all p>=59 without any search.

## 2. Majority for p>=59

Suppose c<2d-2, so the majority geometry in sections 3--5 of the proportional theorem applies. In particular C has an affine interval hull of length L<=u-1, endpoints occupied, and u>=2d-1. The exact geometric pool bounds with d0=d-1 give

    one pool:  b<=m+3-2d-ceil((L-d+1)/2),
    two pools: b<=m+5-3d-ceil((L-d+1)/2).

If L<=c+1, the [exact one-hole C theorem](prime-one-hole-C-agent82.md) proves the result. If C is a clique and c>=2(L-c)+3, the [dense imperfect clique theorem](dense-imperfect-clique-agent82.md) does likewise. We therefore assume L>=c+2 and, in the clique branch, c<2(L-c)+3.

**One pool.** The integer sumset rectifies exactly and A106 yields s>=2b+c-1+min(b-1,d-1). If b>=d, the original one-pool argument applies without modification, with exact equality classification from integer rigidity. If b<d and C is a clique, the general clique packing bound b+2d<=m (A41's half-hull/AP-clique theorem, derived from A9's Pollard threshold 2) and s>=3b+d-1 suffice for the strict short-B comparison. If b<d and C is not a clique, L>=c+2>=d+4, so the geometric cap gives b+2d<=m; the same strict comparison applies. Thus all one-pool cases are covered.

**Two pools, nonclique.** Here c>=d+2 and c<2d-2 imply d>=5. Since L>=d+4, the geometric cap gives b+3d<=m+2, and CD gives s>=2b+d+1. For p>=281 use 95bd<=4(2b+6d)(2b+d) from the proportional theorem, hence 95bd<=4(p+5)s and bd/s<3p/70. For odd 29<=p<=279, put bcap=m+2-3d. The ratio bd/(2b+d+1) increases with b for d fixed, so only b=bcap>=2 need be tested. The four finite Lean declarations in [GohOneHoleS82.lean](GohOneHoleS82.lean) check every odd p in this range, all d>=5 with bcap>=2, against a maximizing witness index e, obtaining strict bd/(2b+d+1)<F(p). They are kernel reductions without axioms. No set enumeration is used.

**Two pools, clique.** Here c=d+1 and failure of the dense-clique condition, with L>=c+2, gives

    L>=Lmin=d+1+max(2,floor((d-2)/2)+1).

If L>=d+6, the geometric cap improves to b+3d<=m+1, so A41's split comparison is strict (its two exceptional relaxed equalities occur only at p29 and p31). For d>=10 the displayed Lmin is already >=d+6. Therefore only d<=9 remains, and d>3p/35 gives p<105. Use s>=m, s>=2b+d, and s<=smax=p-max(2d-1,Lmin+1). The latter follows from u>=2d-1,L<=u-1. Also the general clique packing bound b+2d<=m holds. Thus

    b<=bcap=min(m+5-3d-ceil((Lmin-d+1)/2),m-2d,floor((smax-d)/2)).

Only smax>=m and bcap>=2 require testing. The ratio bd/max(2b+d,m) is increasing in b for fixed d. The axiom-free Lean declaration cliqueSplit59to105 checks every odd p in [59,105] and every d from 4 to 9, proving strict bcap*d/max(2bcap+d,m)<F(p). This completes the majority branch.

## 3. Small orders and equality-only complement-first certificate

For p=41,43,47,53, reuse A41's exact all-configuration prime theorems and equality classification. For p=29,31,37, A11's [exact ambient theorem](residual-popular-sum-ratio-agent11.md), section giving the five extra exact orders, already establishes the unrestricted values 4/3,10/7,42/25 respectively. Here only equality must be excluded for genuinely one-hole S; no prior full census is rerun.

The new [complement-first C++ certificate](../sims/prime-one-hole-S-agent82.cpp) is much smaller than a color-pair census. For each of these three p enumerate b,d>=3 up to m and s=m,...,p-2d+2 with s>=2b+d and bd/s=F(p). The caps follow from the opening reductions. For each triple, u=p-s. Translate the sumset so that its complement consists of D0=[0,u-2] and an extra point h in [u,p-2]. Such a sumset translation is induced by simultaneous color translation because 2 is invertible modulo p. An outlier immediately adjacent to D0 would make S an AP and was handled already. The original common step is normalized to 1.

Fix this target S. Any valid B satisfies 2B subset S (all doubles) and B+B subset S. Enumerate these B of the prescribed size by increasing-residue DFS. At each prefix B' maintain P=intersection of S-x over x in B' (initially the whole group). The next point must lie in P and have its double in S. Adding it updates P by intersection with its translate S-x. Prune if |P|<b+d+1 since every completion requires B and >=d+1 C vertices inside P, or if too few eligible B candidates remain. This is exhaustive: every admissible B follows its unique increasing path and satisfies every pruning condition. At a full B, every possible C is contained in P minus B. Form the ordinary graph on P minus B with edges xy when x!=y and x+y belongs to the prescribed complement D. Delete all vertices of degree <d iteratively. Every C of minimum degree >=d lies in the resulting d-core, by induction over deletions. Thus a nonempty core is necessary for an equality configuration, and an empty core excludes all C at once. There is no need to test individual C subsets or actual coverage of S. (If a core existed, it would itself give ratio >=F(p) with actual sumset contained in the prescribed S.)

Exact replay with g++ -O3 -std=c++17:
    
    29 profiles 5 shapes 82 nodes 22313 leaves 2142 cores 0
    31 profiles 2 shapes 40 nodes 30539 leaves 5276 cores 0
    37 profiles 2 shapes 48 nodes 108110 leaves 20428 cores 0

Every possible equality configuration with a genuine one-hole S in these three orders is excluded. The known interval examples attain F(p) and have S an AP. This completes the exact one-hole theorem at every prime p>=29.

## 4. Evidence and remaining scope

The five finite scalar Lean declarations are axiom-free; the two supporting analytic scalar declarations depend only on standard axioms (Lean 4.36.0-rc2, exact source linked above). The small-order certificate is deterministic and uses exact integer and bitset operations, not a fully kernel-checked set enumeration. Analytic group-geometric and published inverse theorem bridges remain prose. Independent review is outstanding. No new original-problem count. A strict competitor to the unrestricted formula must now have at least two holes in every affine hull of S (and likewise C), in addition to the stronger proportional bounds for large p.