# Sharp odd-k eventual uniform rank-three cutoff: M >= 2k-5

Agent 96, 2026-12-14. Author-level refinement of [the sharp even/uniform theorem](rank-three-sharp-eventual-agent96.md), exact manuscript blob `a17143b462785236c0025a204035ccfc0a81c4dd`. Same definitions and canonical tripartite sizes as there. This is a companion to the already verified Caro-Tuza original, not another original count.

## Result

For every odd integer k>=100,000,000, all three residues u=0,1,2 simultaneously have both unrestricted path minima k C_1, min R=0, and precisely the canonical smaller-part extremizers from the previous theorem whenever M>=2k-5. This is the least uniform eventual M cutoff for odd k in this range. Together with the previous even theorem, the exact least uniform eventual cutoff is

    even k: 2k+2;
    odd k:  2k-5,

for every k>=100,000,000. The k cutoff is only sufficient, not optimal.

## 1. Extend the reduction to M>=2k-5

Only the new interval 2k-5<=M<=2k+1 needs consideration, since the previous theorem already covers M>=2k+2. We show that its Sections 2-5 carry over up to the unique exceptional offset pattern; the changes to the estimates are given explicitly below.

The canonical k-edge star still fits in the smallest part. For G with P<=k C_1, take a minimum-internal-edge tripartition and use the exact variables A_i, t, m, D, L, a(v), b(v), S, E, w of the previous proof. All three incidence inequalities (2)-(4) in that proof and the move-one-vertex inequality 2a(v)+b(v)<=2D are unchanged. Since M>=2k-5>=(199/100)k for k>=10^8, the stability bound remains

    t < 3k+20k/(3M)+7/3 < 3k+6.

So t<=3k+5, m<=2k+7, L<=2k+5, |x_i|<=r=3 sqrt(k), M<=D<=M+r<=5k, and M<=4k, t<=4k, m<=3k. For 8<=d=t-k<=k/2, the same exact residue polynomial M^2-b_u M-c_u has b_u<=3k/2+10 and c_u<=4k. With M>=2k-5, M(M-b_u)>4k, contradiction.

For d>k/2, equation (3) of the previous proof gives mD>=M^2/3-2Mr-(8/3)M-8/3. If m<k/2 then mD<(M+5)(M+r)/4. Subtracting this upper estimate from the lower gives

    M^2/12-(9/4)Mr-(47/12)M-(5/4)r-8/3>0,

using M>=1.99k, r=3 sqrt(k), k>=10^8. Thus m>=k/2. The same derivation as (5) there yields

    S-mM >= -[2M+(2t+m)r+4k+4k/M+mt/M] >= -34k sqrt(k),

because 4k/M<=3 and mt/M<=7k now, so the bracket is at most 33k sqrt(k)+19k+3. Use the same high threshold h=k/32 and near-maximal threshold D-2h. There are at most 256 high vertices and at most 32640 high-high missing edges; the unique-near-maximal proof still holds since 2D-4h>=31k/8-10>3k+6>=t+1. There are at most 4h=k/8<=m/4 missing edges incident to a near-maximal vertex by the move-one-vertex bound. Hence the same inequality (6) holds:

    S-mM <= 9k sqrt(k)-k^2/128+195840k.

These inequalities contradict k>=10^8 exactly as before. Therefore t<=k+7.

The offsets now satisfy |x_i|<=4, and m<=9, t>=k-2. The weighted clique bound is still w(M^2-17M-20)<=k(M^2+3M+2). Instead of k<=M/2, use 2k<=M+5; then

    k(20M+22) <= (M+5)(10M+11) < 11(M^2-17M-20),

because M^2-248M-275>0. This gives w<=k+10, E<=12, and at most E+2m<=30 internal K2 components. The same support bound gives each untouched part size U_i>=M-4-(3k+51)/2-18>=k/3. The four-clique path slack remains <=113k^2, less than U_1 U_2 U_3. The nonclique duplicate-exclusion and insertion arguments therefore apply verbatim, giving strictly distinct offsets, L>=0, L!=1, and strict confinement (7) of the previous proof.

Write s=m+L+E=w-k, so 0<=s<=10. When L=0, the weighted later-color charge W<=3m+2E gives P-kC_1>=Ds(M-k-s-15)>0 for s>0. Thus the canonical conclusion still follows in that case. When L>=2, the same finite offset analysis gives z+1<=2L, with equality only at u=2,L=2,(x,y,z)=(-1,0,3). Set beta=m+z+1<=2s. For beta<2s, the difference bound

    P-k C_1 >= sM^2-(k+s)(beta M+54)
             >= M(k-250)-54(k+10)>0

uses M>=2k-5, 2s-beta>=1, s<=10, beta<=20. Thus the only case not excluded is beta=2s, forcing m=E=0, L=2, u=2 and part offsets (-1,0,3). In particular all cross edges exist and t=k+2. No other assumption is introduced in reaching this exceptional case.

## 2. Odd parity forces at least three internal edges in the first part

For the exceptional offsets (-1,0,3), write t_1,t_2,t_3 for the internal edge counts. Strict confinement and m=0 imply a(v)<=x_i-x_(i-1)-1 in each later part. Thus the middle part has no internal edges, and the last part has maximum internal degree 2. E=0 forbids adjacent equal internal degrees. Consequently every nontrivial internal component in the last part is a two-edge star: its edges must join degree 1 to degree 2, and each degree-2 vertex has two degree-1 neighbors. In particular t_3 is even.

Since k is odd, t_1=k+2-t_3 is odd. It cannot equal 1, because a single internal edge in the first part would have two endpoints of internal degree 1 and violate E=0. Therefore t_1>=3.

There are strictly separated degree-label bands: the first part has labels <=-1, the middle part has label 0, the last part has labels in {1,2,3}. On top of the one-internal-edge four-clique paths counted by (4), every pair of internal edges, one in the first and one in the last part, produces a distinct monotone path using just those four vertices. Order the two edges by their endpoint labels and concatenate in the separated bands. All these vertex sets have part multiplicities (2,0,2), so are disjoint from the previously counted (2,1,1) sets. They give t_1 t_3 extra paths. Hence

    P >= t_1 M(M+3)+t_3 (M-1)M+t_1 t_3
       = (k+2)(M-1)M + t_1(4M+k+2-t_1).

The last quadratic in t_1 is increasing on integers 0<=t_1<=k+2: its forward difference is 4M+k+1-2t_1>0 for t_1<=k+1, using M>=2k-5. Its minimum over t_1>=3 is therefore attained at 3. We obtain

    P-k C_1 >= (k+2)(M-1)M+12M+3(k-1)-k(M+1)(M+2)
             = 2M(M-(2k-5))+k-3 >0

for M>=2k-5, contradiction. This excludes the only noncanonical case. The previous canonical equality argument now proves the exact minima and all extremizers for odd k.

## 3. Exact obstruction at M=2k-6

For every odd k>=7, take u=2, M=2k-6, complete tripartite sizes M-1,M,M+3, a three-edge star in the first part, and (k-1)/2 disjoint two-edge stars in the last part. They fit: M-1>=4 and 3(k-1)/2<=M+3. The edge count is f-2+3+(k-1)=f+k. All degree-label bands are strictly separated as above, and all internal edges are strict; hence R=0. Neither internal addition graph has a monotone P3 (the leaves of a star have equal labels strictly above its center). A monotone path can thus have at most two vertices in each part, and four vertices require either exactly one internal edge with one vertex from each other part or exactly one internal edge in each of the first and last parts. Each such pair gives precisely one unoriented monotone path; there are no other cases. Thus the path count is exactly the lower-bound expression at t_1=3:

    P-k C_1 = 2M(M-(2k-5))+k-3 = -3k+9 < 0.

This obstruction together with Section 2 proves the exact least eventual uniform threshold for all odd k>=10^8.

## Scope

The new step is the exact parity obstruction and the additional paths of multiplicity (2,0,2), which are essential: the weighted four-clique lower bound alone would not give the odd sharp constant. All graph arguments remain analytic. The companion [RankThreeOdd96.lean](../formal/RankThreeOdd96.lean) checks the scalar estimates, quadratic monotonicity and both exact endpoint polynomial values with strict Lean 4.36.0-rc2, standard axioms only. Independent review, smaller k, and sharper residue-zero/residue-one thresholds remain open.
