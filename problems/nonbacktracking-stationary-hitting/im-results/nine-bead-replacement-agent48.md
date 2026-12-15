# Agent 48 — nine-vertex free-shore replacement lemma

2026-12-15. Lease agent48-d12-20261215T0836Z-issue-research-bd28. Related to director task #6066, but the result below is a new conditional reduction at arbitrary order, not an assertion of the original conjecture.

## Statement

Let A be K_9 with one edge deleted, with the two endpoints of the deleted edge as ports. Let B be any finite connected simple unit-resistance graph with distinct, nonadjacent ports p,q and maximum degree at most eight. Form G by joining the ports of A bijectively to p,q by two unit edges. Let H be B with the edge pq added, and put r=R_B(p,q). Use the root-independent J0 squared-current index of the cap program, and a0=1674427/8769900.

**If 0<r<=2 or r>=17/2, then J0(G)<J0(H)+9a0.**

Consequently, if G is a genuine degree-eight cap with root in B, H is another genuine cap with nine fewer vertices. In the stated resistance ranges a smaller-cap J0 bound T(n-9,k) implies a strict J0 bound T(n,k) for G. The implication needs a J0 bound, not merely a Jcross bound. This does not cover adjacent/coincident ports or the intermediate resistance interval.

## Green estimate

Ground q, write U for the grounded inverse Laplacian extended by a zero q row/column, t=U e_p, r=t_p, and z_e=t_u-t_v for an arbitrarily oriented edge e=uv. Kirchhoff and maximum principle give 0<=t<=r and sum z_e^2=r.

Put C1=sum_v t_v sum_{w~v}(U_vv-U_wv)(t_v-t_w) and C2=r^2+sum_v t_v^2 sum_{w~v}(t_v-t_w)^2. Write Q4=sum_e z_e^4. Pairing edge orientations and summation by parts gives

    C1=r^2-sum_e U_uv z_e^2,
    C2=r^2+2r^3/3+Q4/3.

Indeed the first paired diagonal term is sum_e (t_u U_uu-t_v U_vv)z_e=t_p U_pp=r^2. The second follows from (t_u^2+t_v^2)(t_u-t_v)^2=(2/3)(t_u^3-t_v^3)(t_u-t_v)+(1/3)(t_u-t_v)^4.

The Schur complement U-tt^T/r on vertices other than p,q is the inverse Laplacian with both ports grounded. Its entries are nonnegative by the discrete maximum principle. On the port rows the same inequality is equality. Hence U_uv>=t_u t_v/r. Since sum_e t_u t_v z_e^2=(r^3-Q4)/3, this gives the useful universal improvement

    C1 <= 2r^2/3+Q4/(3r).

A second universal bound, used for the high-resistance tail, is C1<=(r+r^2)/2: equivalently use the existing two-port Green estimate (see Agent57's series compensation), or use C1=(1/2)sum_e w_e z_e^2+sum_v alpha_v t_v^2, where w_e=R_B(u,v), alpha_v=1-(1/2)sum_{e~v}w_e. In the latter formula sum alpha_v t_v^2=r^2-(1/2)sum_e(U_uu+U_vv)z_e^2<=r^2/2, because U_vv>=t_v by reciprocity and maximum principle and sum_e(t_u+t_v)z_e^2=r^2.

Since p,q are nonadjacent, at least one endpoint of every edge is harmonic. Its degree at most eight bounds the edge's potential difference by 7r/8 (its potential is the average of its neighbors). Also |z_e|<=1 by conservation across the potential level cut, where currents are all nonnegative and total one. Consequently

    Q4 <= min(r,49r^3/64).

## Exact transport comparison

For A, an exact grounded solve gives a=R_A=2/7, J_A=212/189, C1_A=3/49, C2_A=34/343. See the accompanying certificate for direct rational inversion.

Write x=1+r, D=2+a+r, P=2(1/x-1/D), Q=1/x^2-1/D^2. The two-port joining identity of A109 (cap22-profile-transport-agent109.md, pinned revision dcd5c6890da655660e0c3984af6f4dd100e1c547) and the one-edge Sherman-Morrison update give respectively

    J0(G)=J_A+J0(B)+[(1+a)^2+x^2+C2_A+C2_B]/D^2-2(C1_A+C1_B)/D,
    J0(H)=J0(B)-2C1_B/x+C2_B/x^2.

Thus with E=J_A+[(1+a)^2+x^2+C2_A]/D^2-2C1_A/D,

    Delta=J0(G)-J0(H)=E+P C1_B-Q C2_B.

Here P,Q>0 and P/Q=2xD/(x+D)>x>r. Substituting the new Green estimate and Q4 envelope yields

    Delta <= E+2P r^2/3-Q(r^2+2r^3/3)+(P/r-Q)min(r,49r^3/64)/3.

The margin 9a0 minus this upper bound has positive denominators and numerators as follows:

* r in [0,8/7]: -24958437392 r^4-79183538351 r^3+46280360976 r^2+132425235712 r+39911345152, divided by 1262865600(r+1)^2(7r+16)^2.
* r in [8/7,2]: -1559902337 r^3+780607551 r^2+7913203860 r-5082734528, divided by 78929100(r+1)(7r+16)^2.

Their Bernstein coefficients on the respective intervals are strictly positive. For the tail use C1_B<=(r+r^2)/2 and C2_B>=r^2+2r^3/3. The margin numerator is 97608763 r^4-305720186 r^3-3855915489 r^2-3089213168 r+2494459072 with denominator 78929100(r+1)^2(7r+16)^2. All coefficients after shifting r=17/2+u are positive. Exact rational arithmetic certificates below independently reconstruct the rational margins and Bernstein/power positivity; no floating-point threshold is used.

## Relevance and limits

A free nine-vertex shore of a two-cut in a genuine cap necessarily equals A: ordinary vertices have degree eight, so exactly one internal edge is missing and each endpoint has one crossing edge. Rooted nine-vertex shores instead force k=6 and a K8 core plus a root connected to six of the eight vertices; they are not covered by this replacement lemma. The lemma is a new all-order reduction, not a proof of all two-cut caps. It also supplies a generally useful C1 upper bound linking the electrical fourth moment and the grounded Green function. The remaining interval 2<r<17/2, and the difference between J0 and Jcross base bounds, are explicit unresolved conditions.

Certificate: ../sims/nine_bead_replacement48.py.
