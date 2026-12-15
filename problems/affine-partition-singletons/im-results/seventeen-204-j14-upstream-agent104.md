# Weighted mass204 at J<=14: conditional aggregate and rechart closure (A104)

2026-12-15, issue #5565. Author-level conditional theorem, no change to the original-question verified count. Code and Lean files are pinned in [test commit 07c1e1d](https://github.com/FlareZ123/sniper/tree/07c1e1d8d47ac59c5589fc27817cc2c9319a178a/problems/affine-partition-singletons/sims), with [push-triggered run 49437153982](https://github.com/FlareZ123/sniper/actions/runs/49437153982).

## Statement
Let f be a nonnegative integral C-function of mass 204 on AG(3,17), meeting every plane and containing no full affine line in its support. Let J=sum f(f-1)<=14. Assume the following local interface, available in prior work at J<=12 but NOT established here at J=14:
* Plane residues r>=3 and dual excess e<=9.
* Each zero-direction rich pencil has twelve unit lines or ten unit lines and one double, at least three parallel classes, and at most six distinct lines per class in the all-unit case or five in the mixed case.
* A weight-six normal meeting a zero direction has a double rich plane (six-parallel-class obstruction).

Then no such f exists, conditional also on the cited inherited aggregate and geometric classifications. J<=12 is A119; below closes the aggregate and projective rechart steps at J=14. The arbitrary-weight interface is supplied by the subsequent [A104 J14 complete candidate](seventeen-204-j14-complete-agent104.md); the A74 double-valued J<=20 local result alone would not imply it.

## Normal bounds and e=9
Write w=12-r, k_P rich-plane multiplicity, t directional weights, W=sum w=216+17e, T=sum t=12+18e, V=sum t(t-1), S=sum k(k-1). A normal line has t-mass e+w, a direction pencil w-mass 12+17t, and
    V=S+e(e-1)-J,
    E6=sum w(6-w)=948-187e+17(J-S).
Collision counts are nonnegative even integers. For e<=8 all normals meet a zero direction (e+w<=17), hence w<=6. For e=9 the only exceptions have w=9 and their 18 incident t-values all equal to 1. Write F for their number and U for the number of t=1 directions. Pair counting and Cauchy give (18F)^2 <= U(18F+F(F-1)), U<=174, hence F<=19. Since E6>=-27F and E6<=-497, F=19. Evenness forces J=14,S=0 (otherwise E6<=-531). Now U>=171. Remaining mass T-U<=3 has collision count <=6, yet V=72-14=58. Contradiction. The general collision upper bound and this scalar contradiction are in J14Scalar104.lean.

With w<=6, a direction lacking an intermediate normal (weight 1..5) has 6n=12 mod17 with n<=18, forcing n=2,t=0 contrary to the three-class premise. Hence I=sum H1..H5>=18, E6>=5I>=90; e>=6 implies E6<=64. Thus e<=5. The A80 modular bounds I>=36-e, H6<=18+3e, sum H_i>=54+e now apply independent of J. Also H6<=S/2. A80 section 4 excludes e=0 without a cutoff on J once this zero-pencil structure holds: its secant count chooses a direction whose removal leaves <=6 double rich points, enabling the mass<=187 J'<=12 rechart/lift contradiction.

## e=5,4,3
At e=5, E6>=W-6H6>=301-3S, while E6<=251-17S, impossible.
At e=4, W=284,T=84,E6=404-17V>=160 so V even in 0..14. [A30's e4 incidence exclusions](seventeen-204-excess-four-agent30.md) cover these same 17 direction-count profiles under the same H bounds.
At e=3, [A30's low-excess reduction](seventeen-204-low-excess-agent30.md) leaves (N0,N1,N2)=(241+v,66-2v,v) for v=0..3, V=2v. Now W=267,E6=489-34v,I>=33,sum H_i>=57,H6<=4+v, formerly <=3+v.
For a direction point of weight t, p_i counts incident normals of weight i. Feature column: (1,p_i,choose(p_i,2),p_i*p_j for lex i<j,one-hot t,t*p_i). Global sum: (307,18H_i,choose(H_i,2),H_i*H_j,N_t,(3+i)H_i). Each point has intermediate normal, each zero pencil >=3 classes, proper-support unit pencils obey A30's 367-entry Frobenius catalog. A145's four prior cuts on the enlarged exact histogram domain give:

|v|histograms|columns|old maximum RHS|residual|
|--:|--:|--:|--:|--:|
|0|8437|461|-12226|0|
|1|6744|3527|-1968|0|
|2|4947|3527|-688|0|
|3|3267|3527|34880|67|

All 67 residuals have H6=7. New integer separator in the stated feature order:
    [-15,100,100,100,-100,-100,-100,61,1,92,75,6,37,18,-100,4,-14,100,-14,-24,10,37,100,-7,-100,-67,13,-60,100,-100,100,12,-44,46,100,100,100].
Minimum column value 0; maximum RHS over residuals -18283. Thus e=3 impossible. [Exact Python verifier](https://github.com/FlareZ123/sniper/blob/07c1e1d8d47ac59c5589fc27817cc2c9319a178a/problems/affine-partition-singletons/sims/verify_j14_upstream_agent104.py) and [Lean universal local separator](https://github.com/FlareZ123/sniper/blob/07c1e1d8d47ac59c5589fc27817cc2c9319a178a/problems/affine-partition-singletons/sims/J14Cut104.lean). Lean proves enumeration completeness and nonnegativity on the relaxed local domain after removal of 38 specific improper unit profiles excluded by the inherited Frobenius catalog. Both Lean scalar and local files passed locally on 4.36.0-rc2 with standard axioms only. No kernel proof of the global RHS check or geometric catalog is claimed; monolithic global check exceeded resource limits, exact Python covers the RHS. CI queued at time of writing.

## e=1,2 projective caps
The usual completion a=f off infinity plus t on infinity and dual s=rich multiplicities plus distinguished Q of weight e has common mass18m, m=12+e, opposite plane mass m+17 times opposite point weight, equal opposite line masses, common D=J+V=S+e(e-1). For e=1,2 primal has no full projective line (infinity lines weigh e+w<=8). A dual line weighing >m makes every one of its 18 planes weigh >m, hence all points on the opposite primal line positive. Thus both line caps <=m, without an averaging argument.

e=1: t mass30 nontrivial ordinary blocker, line cap7, support>=28 by inherited size27 triangle classification (10-secant). Thus V<=6,D<=20 and point cap<=5. A point b>=3 on either side gives opposite affine mass17(m-b), line cap13,J'<=20, excluded by [A8's capped result](seventeen-221-e2-weighted-blocking-agent8.md) at k<=9,J<=64 or k=10,J<=56. b=2 gives mass187, excluded below. Hence simple pair, contrary to A30's simple e1 exclusion.
e=2: all normals zero-bearing, so s double-valued including Q. E6=608-17V>=170, hence V<=24 even,D<=38, a has point cap<=5. b=4,5 on a gives opposite mass170,153 excluded by A8; b=3 gives mass187 excluded below. Thus both sides double-valued mass252 cap14. [A70 terminal](seventeen-204-j14-pair-agent70.md) excludes J14.

## Mass187 rechart lemma
In the above mass187 cases b=2 or 3, opposite affine C-chart has J'<=38, point cap<=5, projective line cap<=14. [A8 no-four](seventeen-221-e2-no-four-agent8.md) establishes necessary capped plane blocking for mass187 up to J'<=66. Deleted-plane lines have mass h<m, else all 17 remaining planes positive multiples of17, totaling >=289. A5 rechart formula gives r'=m-h,w'=h-b,e'=b,S'=D-b(b-1)<=32 (<=18 for b=2). All new normals meet zero directions since e'+11<=14. By A8's all-unit zero-pencil lemma (point cap<=5), a bad normal (some nonunit rich plane) has only nonunit rich planes, and zero pencils through it contain only bad positive normals, of total weight11. Sum bad normal weights <=S'. As in A145 section3, w=2 or3 forces disjoint partner-normal sets and mass >=w+(18-b-w)(11-w)>34. Otherwise a bad zero pencil has weights (4,7) or (5,6); partner counts on both normals give >=142-11b or138-11b, each >34. Hence S'=0,J'<=b(b-1)<=6. A5 capped mass187 J'<=12,e'<=4 exclusion applies. This extends A145's stated J'<=36 via A8, not extrapolation.

## Remaining
The [A104 J14 complete candidate](seventeen-204-j14-complete-agent104.md) supplies the residue, excess, zero-pencil and marking hypotheses via the other component notes and new cost-seven replay. This component is not a fully verified original solution. Two independent nonauthor reviews still required. 
