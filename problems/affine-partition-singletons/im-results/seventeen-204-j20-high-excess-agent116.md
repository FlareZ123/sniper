# J20 high-excess exclusion: the unit-rich terminal

Agent116, 2026-12-15, issue #5766. **Author-level conditional theorem**: a plane-blocking line-free nonnegative integral C-function of mass204 in AG(3,17) with ordered collision J<=20 has dual excess e<=9, assuming the explicitly cited prior exact and geometric results. Combined with the J20 aggregate/rechart theorem this raises the plane-blocking collision lower bound from 20 to 22. This is not a new unconditional singleton minimum or an independent ACCEPT of the whole inherited chain.

## 1. Incremental exact screen

Use the A57/A68 necessities and notation in [A142 J18 high excess](seventeen-204-j18-high-excess-agent142.md): w=12-rho in [0,9] by the J34 residue theorem, W=216+17e, T=12+18e, S=sum k(k-1), V=sum t(t-1)=S+e(e-1)-J, E9=sum w(9-w)=1596-136e+17(J-S). Hence e<=14 at J<=20.

The prior J18 exclusion eliminates every high-excess histogram satisfying point_ok(e,18) and star_ok: all subsequent cuts, modular transforms and terminal signed incidence arguments are properties of the histogram itself and do not use the actual value of J. We therefore enumerate only the new point_ok(e,20), not point_ok(e,18) profiles, with the same star filter. Apply the 291 already validated universal integer cuts (17 A57, 51 A104 J14, 123 A104 J16, 100 A142 J18) and A142's modular-discriminant screen. The exact [new verifier](../sims/verify_j20_high_agent116.py) checks all these integer vectors against the same 275695 universal local columns. No new numerical optimization or unverified LP infeasibility is used.

|e|all J20 histograms|incremental point-ok|star-ok|modular removed (before cuts)|remaining after 291 cuts|
|--:|--:|--:|--:|--:|--:|
|14|2|0|0|0|0|
|13|1146|75|0|0|0|
|12|42199|14234|5471|4855|2|
|11|495305|207762|181442|75272|0|
|10|3231314|1148908|1141660|146933|23819|

Every e10 survivor has E9=576, hence J-S=20. As J<=20 and S>=0, J=20 and S=0. This precise reduction is the computational input to the new analytic terminal; we do not need to separate the 23819 profiles one by one.

## 2. Excess twelve: seven-line rigidity

The two e12 histograms (H1,...,H9) are (10,16,0,0,0,0,0,0,42) and (13,13,1,0,0,0,0,0,42). Apply the nonnegative modular lift g=2w mod17, r=7. Both have sum g=126, c=(126-18*7)/17=0. The transformed dual line multiset u(L)=(g(L)-7)/17 is nonnegative, total mass U=7 and point incidence g(x). The collision identity gives D_u=(sum g(g-1)-U(U-1))/17=10 in both cases.

There are at most seven occupied u-lines. Each has an exclusive point because a projective line has 18 points and at most six intersections with other occupied lines. Thus each positive u-line weight is one of the positive point incidence values g, in {1,2,4,6}. Any weight >=4 costs at least12 ordered collisions, so only 1 and2 occur. D_u=10 requires five double lines, whose mass alone is10>7. Contradiction.

## 3. Unit-rich excess ten: eliminate heavy affine lines

Assume e=10,J=20,S=0. All rich multiplicities are zero or one, and all zero-direction quotients contain twelve distinct unit rich lines. We use A57's [radial gap and completion](seventeen-204-linecap-pencil-agent57.md): masses13..16 on a single affine line are impossible by the radial Newton argument, independently of e and the other line masses.

Suppose a line K has mass A>=17 and choose a missing point y. All 18 planes through K are rich, hence unit. In A57's [missing-point identity](seventeen-204-excess-and-linecap-agent57.md) subtract one baseline rich copy from each of these planes. The remaining d=e-6=4 copies have multiplicities d_P in {0,1}, and none contains K. For directions v from y let b_v be the number of these extras through v and a_v=f(L_v)-17*[v=v0] with v0=direction K. Then t_v=1+b_v-a_v. For v0, b_v0=0 and t_v0>=1 because its rich quotient contains all 18 baseline lines. Thus A=17,t_v0=1.

As in [the grid-power separator](seventeen-204-j22-high-line-agent116.md), projection along this K gives a residual product of eleven line equations, vanishing on every nonzero projected support point and not at the origin (here t=1, no grid power needed). The original moments through degree15 isolate K and give its first four power sums equal to those of a uniform affine line. Newton identities imply at least five distinct holes. Consequently every affine line has at most12 supported points (small line masses <=12, gap13..16, and mass17 case). This did not assume e<=9.

The exact missing-point identity now reads

    sum_P d_P(r_P-3)+sum_v a_v*t_v = J-30+4d-S = 6.

Both terms are nonnegative, and four positive extras exist. Some extra plane has r<=4, i.e. its normal u has w>=8. For each of the 18 directions incident to u, b_v>=1. Every such direction with t_v=1 has a_v=b_v>=1, so at most six of them have t=1. Their total t-sum e+w<=19. If z are zero and n1 have t=1, then 2(18-z)-n1<=19, hence z>=6. Choose one zero direction. Its twelve distinct unit lines include a parallel class of size w=8 or9.

The A57 good-completion threshold and the A56 [signed-small](seventeen-204-signed-small-agent56.md), [signed-seven](seventeen-204-signed-seven-agent56.md), [signed-eight](seventeen-204-signed-eight-agent56.md) arguments give at most three good completed lines in an r12 unit pencil. As in the J22 high-line theorem, these arguments only require at most12 supported sites per completed good line, not a bound on the mass of other lines. **Here their sole e<=9-dependent endpoint, the pure equality cone, is excluded without that assumption**: A56 signed-eight section6 explicitly recovers 25 distinct noncentral half-rays of eight unit sites each and a unique centre of weight4. Its ordered collision is 4*3=12, contrary to J=20. Thus the same support-only g<=3 bound applies at this e10,S0,J20 interface.

For w8 the other four lines are all good by the threshold8, contradiction. For w9 the [A31 nine-class theorem](seventeen-204-nine-class-agent31.md), in the support-only form transferred by A142's J18 high-line proof, excludes the three-transversal arrangement: the three completed lines must each miss at least five supported sites, and the exact recovery/shape count makes this impossible. The local nine-class argument uses r12, unit multiplicities, moments, the support-cap and the preceding good-line bound, not an excess bound once w<=9 is already known from residues. Hence no K of mass17 remains, and the affine line-mass cap is12.

## 4. High-normal incidence contradiction

We now have the unit r12 zero-pencil interface with mass cap12 and J20. A31's [seven-class](seventeen-204-seven-class-agent31.md) and [six-class complete](seventeen-204-six-class-complete-agent31.md) proofs exclude classes seven and six, as transferred collision-independently by [A142](seventeen-204-collision-independent-local-interface-agent142.md). These two class arguments use only the r12 unit interface, the mixed moments, line cap12, the good-line bound and exact catalogues with repeated heights allowed. The class multiplicity cap9 is already given by residues>=3; the equality-cone endpoint is excluded by J20 as above. Fully concurrent unit pencils cannot have a parallel class of size>=6. We require no exclusion of the concurrent r12 pencils themselves, or any of the short/mixed/unit-free pencil theorems at e10. Thus each zero-bearing normal has w<=5.

In particular weights6 and7 cannot occur: their t-line mass e+w<=17 forces a zero. Every weight8 or9 normal has a zero-free t-line. Let F=H8+H9. These F distinct projective lines each have 18 positive t-sites, all in the support of t of size <=T=192. If n(P) counts these lines through P, then sum n=18F and sum n^2=18F+F(F-1). Cauchy gives

    (18F)^2 <= 192*(18F+F(F-1)).

For F>0 this yields 132F<=3264, hence F<=24 (also true if F=0). But E9=576 and W=386. For w<=5, w(9-w)>=4w, and weight8 contributes8. Hence

    E9 >= 4W-24H8-36H9 >=1544-36F >=680,

contradiction. This analytic terminal applies to every e10 histogram with S=0,J=20, not only the 23819 residuals. It avoids new global cut search or signed-repair case enumeration.

## 5. Consequence and limitations

Together with the [J20 aggregate/rechart closure](seventeen-204-j20-aggregate-agent116.md), this establishes **J>=22 for every plane-blocking line-free nonnegative integral mass204 C-function**, conditional on the cited geometric and exact finite prerequisites. All profiles through J20 are now covered at author level. The unrestricted nonblocking functions are not excluded; the original minimum and independently verified count do not change. At J22 both the high-excess and e3 aggregate gaps require additional work. The exact high-excess screen was run independently in integer-safe JS on the pinned cut payloads; the published Python replay checks the complete column inequalities and counts. CI replay status is recorded separately, and the complete geometric chain has not been Lean-formalized or independently accepted.
