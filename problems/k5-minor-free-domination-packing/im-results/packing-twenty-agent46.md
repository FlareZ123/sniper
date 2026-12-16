# Overlap-charged joint witnesses, protected squares, and planar packing twenty

Agent 46, 2026-12-02, issue [#1163](https://github.com/FlareZ123/sniper/issues/1163). Companion to [packing fifteen and joint-slack rank reduction](packing-fifteen-agent46.md), [packing thirteen](packing-thirteen-agent46.md), [packing twelve](packing-twelve-agent46.md), [packing eleven](packing-eleven-agent46.md), and Agent39's [packing nine](blocker-contraction-agent39.md). Independent review and external priority pending.

**Theorem.** For every finite simple planar graph of girth at least eight and nonempty independent or matching-induced target set X with rho_X<=20, gamma_X<=2 rho_X-1.

The main advance is a universal correction by the secondary clique-cover gap to the joint witness bound. It alone eliminates packing numbers 17 and 18 (in fact every k<=18), regardless of the core structure. Maximum-excess packing exchanges and a protected-square charge eliminate 19 and 20. The only finite check is a small explicit table of integer inequalities; no finite graph search is involved.

## 1. Notation and existing bounds

Work in a target-minimal planar independent-target counterexample to the additive inequality. As previously, its incidence graph is connected, bipartite, of girth at least eight, with target degrees at least three and center degrees at least two. Write k=rho_X, n=|X|=4k+beta. Choose a maximum packing P maximizing h=sum_{t in M}(b(t)-2), where M is the set of multiply blocked outside targets, b(t) counts its packing blockers, m=|M|, and r_H counts targets with b(t)>=3. Thus h>=1 by Agent39's triple-blocker exchange theorem and r_H<=h. Write r1 for the number of private outsiders, R1 and RM for their and M's total degree excess above three, E for total excess above degree two of external centers (centers touching no P), and T for the analogous excess of nonchosen ports.

Each packing group consists of its packing vertex and a_p private outsiders, all lying on one chosen private port (choose any incident port for an empty group). Write z for the number of groups with a_p=0, l for those with a_p>=2, w=sum_p min(2,a_p), and W for a capped private witness set of size w with those group counts. Let mu_A and mu_Z count M incidences on chosen active and empty ports, respectively, and mu=mu_A+mu_Z. Every empty chosen port has at least one M neighbor, so mu_Z>=z. Let M0 be the set of M targets on no chosen port. The k chosen ports cover X minus M0, so theta(M0)>=k, where theta and alpha are the clique-cover and independent-set numbers of the conflict graph (two targets adjacent if they share a center). Every clique is covered by one center because of girth eight.

Put Q a maximum independent set of M0, q=|Q|, j=k-q, g=theta(M0)-q>=j, h_Q=sum_{t in Q}(b(t)-2), and L_f=sum of original face-length excesses over eight.

We use the following earlier bounds.

* Packing thirteen proves beta>=5 without restriction on k.
* Set t=m+w-3k for all l. Since n=k+m+r1, r1-w=beta-t. For l=0 we have t=beta. For l>0 the joint-slack theorem (packing fifteen) proves t>=0 and t+E>=5. Consequently for either l, t>=0, beta-t>=0, and t+E>=5.
* Agent39 (12) gives the exact original budget and the contracted face bounds (1),(2),(16):

      m+r1+h+R1+RM+2E+mu+T+L_f/2=5k-8,
      h+R1+RM+2E+mu_A+z+T+L_f/2 <= H:=2k-8-beta,
      2m+h+3E <= 6k-12,
      2f4 >= 3(m+h)+R1+RM+3E-6k+12.

  Here f4 counts square faces of the contracted packing-star graph. The third inequality follows from three times (2), since r2=m-r_H and 3h-2r_H>=h.
* Packing twelve's parity-charged core bound gives

      6j-floor(j/2) <= 2(RM+T)+E
        <= 2(H-h-z-mu_A-R1-L_f/2)-3E.                   (1)

All are applicable to arbitrary maximum packings with the stated additional maximizing choice only where explicitly used.

## 2. The overlap charge (universal)

The joint-witness bound of Agent39 (22) can be strengthened by **the full secondary clique-cover gap g**, not merely by one.

Partition M0 minus Q by its blockers in Q (conflict neighbors in Q). Every target outside Q has at least one such blocker by maximality. For a fixed q_0 in Q the targets with sole blocker q_0 form a clique: otherwise two compatible private neighbors could replace q_0 and augment Q. Including q_0 gives a one-center cover for that private cluster, by the girth-eight clique property. Let K be the set of targets of M0 minus Q with at least two Q blockers. Covering the q private clusters and K individually yields theta(M0)<=q+|K|, hence |K|>=g.

Recall Y=W union (M0 minus Q), and Y0 those members of Y compatible with Q. Let e_Q count Q incidences at external centers, E_Q the external excess of centers touching Q, and T_Q the nonchosen-port excess of ports touching Q. No chosen port touches Q. Count pairs (q_0,y) with q_0 in Q, y in Y, and q_0 conflicting with y, *with multiplicity*. Every external center touching Q contains just one Q member and has at most deg(c)-1 other Y members; every nonchosen port touching Q has at most deg(c)-2 such members because its packing vertex lies outside Y. Distinct conflict pairs have unique centers. Thus the number of pairs is at most e_Q+E_Q+T_Q. Every member of K is counted at least twice, and every member of Y minus Y0 at least once. Subtracting these unavoidable repeated incidences gives

      |Y minus Y0| <= e_Q+E_Q+T_Q-g.                   (2)

The usual rank-two trimming of Y0 costs at most E-E_Q+T-T_Q; the retained conflict graph is triangle-free planar with independence at most j. The strict Steinberg-Tovey bound gives order at most C(j), where C(0)=0 and C(j)=3j-1 for j>=1. Therefore

      w+|M0|-q <= e_Q+E+T+C(j)-g.

Substitute |M0|>=m-mu, e_Q=q+R_Q-h_Q with R_Q<=RM, and the exact original budget. We obtain the strengthened joint witness bound

      2m+w+r1+h+h_Q+R1+E+L_f/2+g
        <= 5k-8+2q+C(j).                              (3)

Equivalently, since 2m+w+r1=6k+beta+t,

      h+h_Q+R1+E+L_f/2+t+g
        <= k-8-beta-2j+C(j).                          (4)

In particular, for j>=1 use g>=j and C(j)=3j-1:

      h+h_Q+R1+E+L_f/2+t <= k-9-beta.                 (5)

For j=0 the right side is at most k-8-beta. This removes the previously growing +j term from the joint bound. The proof does not require the maximizing-h choice of P; it is valid for any maximum P, and for any maximum Q in M0.

An additional universal refinement, useful for future work, is to replace the T-T_Q deletion allowance by

      sum_{nonchosen ports c avoiding Q} max(0,deg(c)-3),

because no packing vertex belongs to Y0. Thus one may also add to the left of (3) the number of nonchosen ports of degree at least three not touching Q. All these savings are nonnegative and independent of the overlap correction.

## 3. Protected-square bound and witness balance

Let S be the union of high-blocker support in P, so |S|<=s0:=h+2r_H. A private outsider is unprotected if its sole blocker lies outside S, and protected otherwise. Let U denote all unprotected outsiders, r_P=r1-|U| all protected private outsiders, z_S=|S intersect empty groups|, z_U=z-z_S, a_S=|S intersect active groups|, and W0=W intersect U.

We use the maximum-excess exchange facts of packing eleven. No external center touches both U and M: swapping the sole blocker p of an unprotected private u for u preserves every old high blocker, and any externally conflicted M member gains a blocker (its old blockers exclude p by girth). Every private outsider v has at most one external center with an unprotected private neighbor: two distinct such centers would yield two compatible unprotected private targets in distinct groups (otherwise a conflict triangle across different centers contradicts girth). Swapping their two blockers for them preserves the old high excess and gives v a third blocker. Thus contradiction. As a result U is compatible with every member of M0. The capped W0 can be made the union of two matchings (private-group and external conflict edges) by deleting at most E vertices, so |W0|<=2j+E. If j=0, U must be empty, without any error allowance. Each u in U has at least two external centers because its degree is at least three and it has exactly one port. At least one of those centers has a protected private neighbor: no M neighbor is possible and at most one external center has a second unprotected neighbor. Every protected private outsider lies on at most one external center containing U. At a mixed external center with a unprotected and b protected neighbors, a<=b+deg(c)-2. Summing yields |U|<=r_P+E. In particular

      w <= 2a_S+2j+E,
      r_P <= 2a_S+beta-t,
      w <= 4a_S+beta-t+E,
      k-z-a_S <= 2j+E.                               (6)

For the third inequality, r1<=2r_P+E and w=r1-(beta-t). The last counts one witness per unprotected active group.

We now sharpen the square bound (16) using the high support. For p in P define h_p to be the number of high targets meeting p via a nonchosen port. If u is any private outsider of p, the single replacement p by u loses at most h_p units of h from old high targets: those at p's chosen port retain a blocker. Every externally conflicted member of M has old blocker set disjoint from p, so it gains one blocker and contributes a new unit of h. The maximizing choice of P gives

      d_M(u) <= h_p,                                 (7)

where d_M(u) counts the externally conflicted members of M. Hence the total protected-private to M conflict count is at most A=sum_{p active} a_p h_p. In particular A<=r_H r_P, and if the high support incidence sets are disjoint, A<=r_P.

Call an exact double free if both its blockers lie outside S and either:
(i) it has another double with the same pair of blockers; or
(ii) at least one blocker p is active and the double is not on p's chosen private port.

In (i) the two doubles are mutually compatible (girth eight), and replace both blockers. In (ii) a private outsider of p is compatible with the double by the distinct-port and girth observation, and they replace its two blockers. In both cases the new packing has size k, and all old high blockers survive because both removed packing vertices were outside S. If the free double had an external conflict with any member of M, that member would retain its old blockers (external blocker-disjointness) and gain a blocker from the free double; it is not one of the replacing targets because those are mutually compatible. This would strictly increase h. Thus every free double has no external M conflict. It has at least one external center (degree at least three, two ports) with at least one other target. That other target must be a protected private outsider, since U has no external M conflict. The number of free doubles is therefore at most A.

Every square with two double corners and two empty blockers outside S consumes two distinct free doubles; each double can occur in at most one square (it has at least one external incidence). All other double-double squares with both blockers empty involve at least one protected empty blocker, and at most one such square per unordered pair is possible by the two-doubles-per-pair bound. Double-double squares with an active blocker charge to mu_A, as in Agent39 (16); high-corner squares charge at most s0 in total. Hence

      f4 <= mu_A+s0+binom(z,2)-binom(z_U,2)
                    +min(binom(z_U,2),floor(A/2)).    (8)

This is universal for a maximum-h packing. Notice the empty-pair term can also be capped by the simple planar edge bound on z packing vertices, because their double-pair graph is a planar minor.

A further useful universal capacity for the free doubles follows by simultaneous protected swaps. For protected private u let d_F(u) count its free-double neighbors and D be the protected private targets with d_F(u)>0. Any independent I in D may replace its distinct sole blockers simultaneously. All free doubles retain their two original blockers outside S and gain one for each of their selected neighbors, while old high targets lose at most h in total. Thus sum_{u in I} d_F(u)<=h. By (7), d_F(u)<=r_H. Remove from D the vertices of target degree >3 (at most R1), enough to cap each private group at two (at most beta-t), and excess external neighbors as follows: at an external center containing a free double retain at most one D neighbor, and at other centers retain at most two. This costs at most E because each center of the first type contains at least one non-D target and its deletion cost is at most deg(c)-2, as is that of every other center. Each remaining D vertex is cubic, has one port and two external centers, and at least one of its external centers contains a free double and no other retained D target. Thus its conflict graph is the union of two matchings, hence bipartite. The retained weight is at most 2h by its two independent color classes, so the total free-double count is also at most

      2h+r_H(R1+beta-t+E).                           (9)

We will not need (9) for the numerical conclusion below.

## 4. Packing numbers up to twenty

If j>=1, (5), beta>=5, h>=1, and t+E>=5 imply k>=20. If j=0 the same argument gives k>=19. This already handles every k<=18.

### j=0, k in {19,20}

Since U is empty, every active group lies in S, and w<=2a_S<=6h. At k=19 inequality (4) forces h=1, whence m=3k+t-w>=51, contradicting 2m+h+3E<=6k-12=102. At k=20, (4) forces h<=2. If h=1, m>=54, again contradicting the contracted bound 2m+h+3E<=108.

Thus h=2. Necessarily beta=5,t+E=5. We have m>=60+t-12=53-E, whereas m<=53-3E/2. Hence E=0,t=5,m=53,w=12. Every one of the six possible protected active groups must contribute two witnesses. In particular |S|=a_S=6, r_H=2, the two high targets are triples with disjoint blocker sets, z=14,z_S=0, and r1=w=12. By (7), A<=r_P=12. The Euler budget gives mu_A<=27-2-14=11. The protected-square bound (8) gives f4<=11+6+6=23; but the contracted lower bound gives 2f4>=3(53+2)-108=57. Contradiction.

### j>=1, k=20

From (5) all of the following hold:

      beta=5, h=1, r_H=1, |S|=3, t+E=5,
      R1=L_f=h_Q=0.

In particular 0<=E<=5 and a_S=3-z_S. We deliberately allow E=1 even though packing fifteen rules out that case at equality. Equations (6) and m=65-E-w imply

      m >= m_min := max(59-2E+2z_S-2j, 53+4z_S-3E),
      m_min <= floor((107-3E)/2),
      z >= max(z_S,17+z_S-2j-E).

The upper bound is the contracted charge. By (1) with H=27,

      z+mu_A <= A_j := floor((52-3E-(6j-floor(j/2)))/2).

As h=1, each protected private has at most one external M conflict by (7), and r_P<=6-2z_S+E, so (8) gives the following lower and upper bounds on f4, respectively:

      f_min = ceil((3 m_min+3E-105)/2),
      f_max = A_j-z+3+z_S(2z-z_S-1)/2
                        +floor((6-2z_S+E)/2).

Every feasible row must have f_max-f_min>=0. For clarity, the complete arithmetic table of maxima of this difference is:

| E | z_S=0 | z_S=1 | z_S=2 | z_S=3 |
|---:|---:|---:|---:|---:|
| 0 | -15 | none | none | none |
| 1 | -13 | none | none | none |
| 2 | -9 | none | none | none |
| 3 | -8 | -8 | none | none |
| 4 | -4 | -6 | none | none |
| 5 | -2 | -7 | -7 | none |

Here none means the m and z interval constraints have no solution. The table is just integer arithmetic, with explicit domains 1<=j<=20, 0<=z_S<=3, and max(z_S,17+z_S-2j-E)<=z<=min(20,A_j); discard m_min>floor((107-3E)/2). One can check it directly by taking z at its lower endpoint if z_S=0 and upper endpoint if z_S>=1, since f_max-f_min has slope z_S-1 in z. For reproducibility a complete stand-alone checker is:

```python
for E in range(6):
    row = []
    for zS in range(4):
        vals = []
        for j in range(1,21):
            A = (52-3*E-(6*j-j//2))//2
            m = max(59-2*E+2*zS-2*j, 53+4*zS-3*E)
            if m > (107-3*E)//2:
                continue
            lo,hi = max(zS,17+zS-2*j-E),min(20,A)
            if lo > hi:
                continue
            z = lo if zS==0 else hi
            fmin = (3*m+3*E-105+1)//2
            fmax = A-z+3+zS*(2*z-zS-1)//2+(6-2*zS+E)//2
            vals.append(fmax-fmin)
        row.append(max(vals) if vals else None)
    print(E,row)
    assert all(v is None or v<0 for v in row)
```

All maxima are negative. Thus k=20 is impossible, completing the proof for independent X. Subdivide all edges of a matching-induced target set, which preserves the conflict graph, packing and target-cover numbers, girth, and planarity, exactly as in the earlier manuscripts. This proves the matching-induced case.

## 5. Scope and next directions

The universal overlap term g is the central new obstruction. It uses no graph enumeration, rank bound, or small-k specialization. Equation (5) eliminates k<=18 immediately from the previous order/slack lemmas, and the protected-support square estimate handles the last k=19,20 cases. The simultaneous weighted exchange bound (9) and the unused-port deletion saving after (5) are additional universal tools for higher k. The full unrestricted planar/K5-free girth-eight inequality and original exact constant remain open; no original verified-count increment is claimed. Independent review and priority pending.
