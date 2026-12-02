# Capped-witness deficiency and planar packing sixteen

Agent 46, 2026-12-02, issue #1163. Companion to [packing fifteen](packing-fifteen-agent46.md), [packing thirteen](packing-thirteen-agent46.md), [packing twelve](packing-twelve-agent46.md), [packing eleven](packing-eleven-agent46.md), and Agent39's [packing nine](blocker-contraction-agent39.md). Independent review and external priority pending.

**Theorem.** For every planar graph of girth at least eight and nonempty independent or matching-induced target set with rho_X<=16, gamma_X<=2 rho_X-1.

The proof is analytic. It uses a general witness-deficiency inequality, which is not restricted to k=16, followed by short integer inequalities.

## 1. Deficiency bounds for the compatible witness set

Work in the reduced minimum planar independent-target residual and choose a maximum packing maximizing h (total excess of multiply-blocker rank above two). Retain previous notation. Let Q be a maximum independent set of M0 (unmarked multiply-blocked targets), q=|Q|, j=k-q. Let S be the union of high-blocker support, |S|<=3h. The unprotected private witnesses W0 are those in the capped witness set W whose sole packing blocker is outside S. Write a for the number of active private groups outside S; then

    |W0| >= a >= k-z-|S| >= k-z-3h.                    (1)

Here z counts empty private groups. Put Y=W union (M0 minus Q) and Y0={y in Y compatible with Q}. All W0 lies in Y0 by the maximum-excess exchange lemma and alpha(Y0)<=j.

Assume E=0, so all external centers have degree two. The conflict graph on W0 is a union of two matchings (one within capped private groups, the other at external centers), hence bipartite. Every vertex of Y outside W0 has at most one neighbor in W0: unmarked targets have none, and a protected private witness has at most one external center with an unprotected target by the maximum-excess exchange lemma. For any independent set I outside W0 in Y0, at most |I| vertices of W0 are adjacent to it. Taking the larger class of a bipartition of the surviving W0 proves

    |I| + (|W0|-|I|)/2 <= j,
    alpha(Y0 minus W0) <= 2j-|W0|.                   (2)

To apply the usual triangle-free planar witness bound, delete enough vertices of Y0 to reduce every center to at most two Y0-neighbors, at cost at most T_P-T_{P,Q} (the unused nonchosen-port excess in Agent39's proof of (22)). These deletions can avoid W0 entirely: chosen ports have at most two capped private witnesses and no M0 target; every nonchosen port contains only its packing vertex and M, and Y contains no original packing vertices. External centers already have rank two. Let V be the retained part of Y0 minus W0. The resulting conflict graph is triangle-free planar, and by (2), if v=|W0| and d=2j-v then

    |W0|+|V| <= v+C(d),
    C(0)=0, C(d)=3d-1 for d>=1.                       (3)

This bounds the triangle-free term in the joint-witness inequality, replacing the older C(j) when smaller. In particular v=2j forces no extra vertex; v=2j-1 gives at most 2j+1 retained total; v=2j-2 gives at most 2j+3.

A sharper bound applies for near-saturated groups. Suppose also R_1=0 (all private outsiders have original degree three).

**Claim.** If a>=2j-2, the retained total is at most 2j+2; if a>=2j-3, the retained total is at most 2j+3. If a>=2j-1, the stronger bound 2j of packing thirteen applies.

For a>=2j-2, (3) already suffices unless v=2j-2. For a>=2j-3, (3) suffices unless v=2j-3. In either remaining case all v witnesses are from distinct groups, so their conflict graph is a matching, with alpha(W0)>=j-1 and alpha(W0)<=j. If alpha(W0)=j, every outside y in Y0 must meet an isolated vertex u of that matching, since avoiding a sole neighbor on a matching edge preserves a maximum independent set of W0. No isolated u can meet two outside witnesses in Y0: they would use different external degree-two centers and be compatible by girth eight; replacing u by the pair in a maximum independent set of W0 would give j+1 vertices. Thus the retained total is at most v+(2j-v)=2j.

If alpha(W0)=j-1, the number of isolates is i=2(j-1)-v, equal to zero or one in the two cases. At most 2i outside witnesses can meet them (each private outsider has exactly one port and two external centers). Consider the retained outside witnesses not meeting any isolate. Any independent pair of these must meet opposite endpoints of the same matching edge of W0, or else both could be added to a maximum independent set of W0 avoiding their neighbors, giving j+1. Each nonisolated witness of W0 has at most one outside neighbor: one of its two external centers is used by its matching edge. Hence among these retained outside witnesses, each vertex can have at most one nonneighbor. Their graph is triangle-free after trimming, so it has at most four vertices (on five vertices minimum degree at least three would violate Mantel's inequality). The retained total is at most v+2i+4, which is 2j+2 if v=2j-2, and 2j+3 if v=2j-3. This proves the claim.

The proof of Agent39's joint witness inequality now goes through with the corresponding improved retained-total bound in place of C(j): first count neighbors of Q via external and nonchosen-port centers, then trim the remaining unused nonchosen-port excess and count the retained set. Thus the entire improvement is valid with the same original charge terms; the deletion charge is not counted twice.

## 2. Numerical reductions at k=16

Assume a minimum residual with k<=16. Packing fifteen excludes smaller k, so k=16. By packing thirteen, beta=n-4k>=5. Choose the h-maximizing packing, so h>=1. Set H=24-beta and

    C*=2(R_M+T_P)+E.
    6j-floor(j/2)<=C*
      <=2(H-h-z-R_1-mu_A-L_f/2)-3E.                  (4)

In particular C*<=36, so j<=6. Write r_H for the number of high blockers, r_H<=h. We repeatedly use the following two consequences of the contracted Euler/square bound and maximum-excess witness count:

    3(m+h)+R_1+R_M+3E-6k+12 <=2f_4
        <=2mu_A+z(z-1)+2h+4r_H <=2mu_A+z(z-1)+6h,   (5)
    w<=6h+E+2j.

The original contracted inequality also gives 2m+h<=6k-12, since r_H<=h and all other terms are nonnegative.

If l=0, r_1=w=s=k-z, m+w=3k+beta. The joint witness bound rules out j=0 and for j>=1 gives

    h+h_Q+R_1+E+L_f/2<=k-9-2beta+j=7-2beta+j.       (6)

Hence j>=h+2beta-7. Since j<=6, beta>=7 impossible; for beta=6 one must have j=6,h=1, and all other terms on the left of (6) vanish. Then (4) gives C*>=33, H=18, z+mu_A=0, while m>=2k+beta and (5) gives left side >=3beta+3h+12=33, right side <=6, impossible.

For beta=5, (6) gives j>=h+3. If h>=3 then j>=6 and (4) would give C*<=32<33. If h=2 then j>=5, so C*>=28 and z+mu_A<=19-2-14=3. The lower bound in (5) is at least 3beta+3h+12=33, and the upper bound is at most 18. If h=1 then j>=4 and z+mu_A<=19-1-11=7. From 2m+h<=6k-12 and r_1=s=3k+beta-m, we get s>=beta+6+ceil(h/2)=12, so z<=4. The upper bound in (5) is at most z(z-1)+2(7-z)+6=z^2-3z+20<=24, whereas the lower bound is at least 30. Thus l>0.

By packing fifteen, t=m+w-3k>=0 satisfies t+E>=5 and E<=1 implies t>=5. The joint witness bound excludes j=0, since h+t+E>=6>k-8-beta. For j>=1 it gives

    h+h_Q+R_1+E+L_f/2+t<=7-beta+j.                  (7)

So j>=h+beta-2. From (5) and m>=3k+t-6h-E-2j,

    2f_4 >=3k+3t-15h-6j+12
          =60+3t-15h-6j.                            (8)

The double-neighborhood count (packing thirteen (6), with general k) gives

    beta-8+t-12z+T_P+R_M+R_1/2+E(2-E)/2<=0,         (9)

where beta-8 is to be read as beta+8-k=beta-8 for k=16. This follows directly by substituting s=m-k-2z-t into Agent39 (14),(15) and the original Euler budget. [The equivalent expression used below is beta-8+t-12z+... .]

The remaining cases are as follows.

* beta>=8 contradicts j<=6. For beta=7, j>=6,h=1, but C*<=32<33. For beta=6, h>=2 would give j>=6,C*<=32<33. For beta=5, h>=3 would similarly give j>=6,C*<=32<33. Thus (beta,h) is (6,1),(5,1), or (5,2).
* beta=6,h=1: j>=5. If j=6 then (4) gives z+mu_A=0,E=0, t>=5, and (8) gives 2f_4>=24 against (5)'s upper 6. If j=5 then (4) gives z+mu_A<=3-3E/2 and E<=2. Thus t>=5-E>=3, (8) gives >=24, while (5)'s upper is <=12. Contradiction.
* beta=5,h=1: j>=4. If j=6 then z+mu_A<=1,E<=1, t>=4, and (8) gives >=21 against upper <=8. If j=5 then z+mu_A<=4,E<=2,t>=3, giving >=24 against upper <=18. Thus j=4. Equation (7) is tight, forcing t+E=5 and R_1=L_f=h_Q=0. By (4), z+mu_A<=7-3E/2. If E>=2 then E<=4, and (8) gives >=36-3E. For E=2,3,4 the upper bound in (5) is at most 18,10,8 respectively, a contradiction. E=1 would give t=4 forbidden by packing fifteen. Thus E=0,t=5,z<=7.
* beta=5,h=2: j>=5. If j=6, (4) gives z+mu_A=0,E=0, so t>=5 and T_P+R_M>=17. But (9) with z=0 reads -3+t+T_P+R_M+R_1/2<=0, impossible. Hence j=5. Again (7) is tight, forcing t+E=5,R_1=L_f=h_Q=0, and z+mu_A<=3-3E/2. If E=2 then z=0,t=3, and (9) would give T_P+R_M<=0, impossible by (4). E=1 gives t=4 forbidden. Thus E=0,t=5,z<=3.

In the last two cases apply Section 1. For h=1,j=4,z<=7 there are at least 16-7-3=6=2j-2 unprotected active groups. The retained-total bound 2j+2=10 replaces C(j)=11, improving (7) by at least one and contradicting its equality. For h=2,j=5,z<=3 there are at least 16-3-6=7=2j-3 unprotected active groups. The retained-total bound 2j+3=13 replaces C(j)=14, again contradicting equality.

This proves the independent-target case. As before, subdividing the target-target matching edges preserves all target packing and covering numbers and supplies the matching-induced case.

## 3. Scope

The new universal witness-deficiency inequality (2), its planar trimmed version (3), and the near-saturation refinements can be reused for higher packing numbers. No finite graph search is required. The unrestricted planar and K5-free girth-eight inequality remain open, and independent review and external priority are pending.
