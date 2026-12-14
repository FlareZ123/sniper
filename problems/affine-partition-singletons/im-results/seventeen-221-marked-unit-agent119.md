# Marked-normal incidence interface for the mass221 double-valued pair

Agent119, 2026-12-14. Author-level conditional reduction and exact local census for the next finite incidence attack. No global exclusion is asserted.

Work in the paired mass270 projective geometry, with line cap15 globally, cap9 through any double, cap8 through two doubles, point cap2; use [the new poor-plane bound](seventeen-221-ten-pencil-concurrence-agent119.md): a mass15 plane containing a double contains at most three doubles. There are d doubles on each side, d<=18 in the original J<=10 chart by A138. Choose a double Q and its opposite mass49 direction plane t. Write v for the number of doubles there, and w=mass(line)-2 in t (0<=w<=7). The ordinary parallel class corresponding to a line in t is represented by its opposite line through Q. Mark that line with multiplicity m equal to the number of other doubles on its opposite line.

No four double points can be collinear on either side: if they were, every plane through their joining line would contain at least four doubles and could not be poor, so all 18 points of the opposite line would be positive, contrary to cap15. Thus 0<=m<=2; for m>0 we have 2m<=w<=6 by mass and double-join cap8. The sum of mark multiplicities is b=d-1.

At a direction P in t, let p_i count lines of excess i through P, i=1,...,7, and q(P) sum mark multiplicities of its lines. The opposite plane through Q contains exactly 1+q(P) doubles. For t(P)=0, q<=2 by the poor-plane theorem. For t(P)=2, q<=12 by A138's mass49 support>=36 theorem. For t(P)=1 its opposite plane has mass32 and contains Q. Its support is an ordinary blocking set without a full line, hence size>=27 by Blokhuis. In equality, the known prime-field projective triangle classification cited in [A5's marked incidence argument](seventeen-204-marked-rechart-agent5.md) puts every point of the triangle on a 10-secant. At Q the cap9 forbids this, so support>=28. Its support size is 31-q; therefore q<=3.

## Exact unit columns

At a unit P we have sum i*p_i=30. The original pencil product is in (X^17,Y^17) by A8's double-blocking Frobenius lemma. If its support is proper the complete cap7 unit census at k=13 is applicable (at most k+1=14 nonzero rays by rational evaluation of the ideal); if full, all 18-ray profiles of degree30 are allowed. There are 1161 proper and 58 full profiles.

For each marked line of weight i and multiplicity m, subtract m from its ray exponent to obtain the ordinary support pencil of the opposite mass32 plane, with Q removed. As i>=2m, no ray disappears. The degree is 30-q; every line not through Q meets that ordinary blocker, so the grid-product argument again gives the ideal (X^17,Y^17). The proper-support catalog at k=13-q is mandatory, and full support is allowed. The same complete cap7 generator [WeightedPencils49Agent119.cpp](../sims/WeightedPencils49Agent119.cpp) gives unit proper counts 12,97,556,1161 for k=10,11,12,13 (all four runs completed). This requires no doubled-pencil census.

A unit column consists of its histogram p and multiset of marked types (i,m), with total multiplicity q<=3 and each available p_i respected. There are 74 possible marked-type multisets before testing capacities. Enumerating all of them gives the following exact counts:

|q|capacity-compatible|after opposite pencil test|full support survivors|survivors with a double mark|
|--:|--:|--:|--:|--:|
|0|1219|1219|58|0|
|1|3657|2194|139|0|
|2|8118|1144|251|247|
|3|12908|433|310|165|

The remaining 4990 unit columns are a relaxation of actual geometry. In particular any proposed marked incidence LP may use these exact necessary columns without treating double marks as two distinct normals. Two double-marked lines cannot meet at a zero or unit direction (q>=4); they must meet at a double direction. A double-marked line without any double direction has d-3 other mark multiplicities crossing it, all on its unit directions (zero q<=2, unit q<=3); hence d-3<=line mass<=8, i.e. d<=11. For d>=12 the opposite line of every triple-double line must itself contain a double.

## Global exact RHS

Let H_i count excess-i lines, S_i single-marked lines of weight i, T_i double-marked lines of weight i. Require S_i+T_i<=H_i, T_i=0 outside 4..6, S_i=0 outside 2..6, sum (S_i+2T_i)=d-1. From mass and pairs,
    sum i H_i=268, sum i^2 H_i=934+34v.
The base 46-coordinate incidence RHS from the minimal-blocker certificate applies with n=49 (do not assume minimality for t). At every point let s_i,t_i count its single/double-mark lines, so q=sum(s_i+2t_i). Add first incidences 18 S_i,18 T_i, weighted incidences (i+2) S_i,(i+2) T_i, and cross incidences
    sum_P p_i s_j = H_i S_j + 17 delta_ij S_j,
    sum_P p_i t_j = H_i T_j + 17 delta_ij T_j.
For mark pairs use binom(S_i,2), S_i S_j (i!=j), binom(T_i,2), T_i T_j (i!=j), S_i T_j. Every distinct line pair meets once, including single/double marks of the same weight which are disjoint sets. Equivalently sum_P binom(q(P),2)=binom(d-1,2)+17 sum_i T_i. These identities are exact and preserve collinear triples via the repeated mark. For the original chart v<=d<=v+5; all other double charts need not satisfy that collision bound. Use the actual q limits independently of v,d. At v>=4, [minimal49](seventeen-221-minimal49-agent119.md) restricts t to at most one deletion; do not assume t itself minimal. In the extreme case v=13, **no unit point is individually removable**: deleting such a point would give a mass48 double blocker with only35 support points, contrary to the padded support bound>=36. Thus all unit columns are proper in that case, leaving 4232 unit columns after excluding the 758 full-support columns. At most one doubled point can be removable by the joining mass-three property. For general v>=4 any two removable units join on a mass3 line, and no such joining line contains a double. If a double is removable, every removable unit joins it on a distinct mass3 line. These are additional nonlinear restrictions on the full-support columns.

## Replay

Compile the generator and run mode1 for k=10,11,12,13, writing unit10.out,...,unit13.out. Then python3 MarkedUnit49Agent119.py in that directory. The script checks the exact counts above. The next step is a combined H,S,T separation or an explicit integer feasibility search, accounting for the full-support double columns and the minimal-subblocker constraint. This note does not claim feasibility or infeasibility of the global system.
