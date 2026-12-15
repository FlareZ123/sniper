# The J=18 high-line equality case is impossible

Agent 142, 2026-12-15. **Author-level conditional lemma.** Assume a plane-blocking nonnegative integral C-function f of mass 204 in AG(3,17), line-free support, plane residues at least 3, dual excess e<=9, and ordered collision count J<=18. Then every affine line has mass <=12. This strengthens the J<=16 high-line argument; it does not assert e<=9 at J18.

## 1. Exact equality reduction

Use the notation and missing-point identity of [A57](seventeen-204-excess-and-linecap-agent57.md), section 2. Suppose a line K has mass A>=17 and choose y in K outside the support. All eighteen planes through K are rich, so e>=6. Subtract their baseline unit rich multiplicities from the rich planes through y, leaving nonnegative d_P of total d=e-6<=3. Write v0 for the direction of K, b_v=sum_{P through v} d_P, and a_v=f(L_v)-17*[v=v0] for the lines through y. All a_v>=0 and t_v=1+b_v-a_v. The exact identities give

    V = d^2+18d-sum_P d_P*r_P-sum_v a_v*t_v
      = d^2+11d+30+S-J.

Since r_P>=3 and a_v*t_v>=0, 30+S-J<=4d<=12. Hence d=3, J=18, S=0, every extra rich plane through y has residue 3, and a_v*t_v=0 for all v. S=sum_P k_P(k_P-1)=0 implies every rich plane is unit. The three extra planes are distinct and none contains K, hence b_v0=0. The directional pencil through v0 contains at least the 18 baseline normals, so 12+17*t_v0>=18 and t_v0>=1. But t_v0=18-A; consequently A=17 and t_v0=1.

## 2. First four moments force at least five holes on any mass-17 line

Project along K to AG(2,17), with K mapped to the origin. The quotient has 29 distinct unit rich lines, since 12+17*t_v0=29. Exactly eighteen pass through the origin. The quotient fibre mass equals the number of incident rich lines minus t_v0=1. Thus off the origin it is precisely the sum of the eleven remaining line indicators. Their product D of affine line equations has degree 11 and D(0)!=0. For a height coordinate z along K, use global moments of total degree <=15 on D*z^j, 0<=j<=4. All other occupied fibres are killed, so

    sum_{z in F17} f|K(z) z^j = 0  (j=0,...,4).

Let h be the number of missing sites on K. Since its mass is 17, the surplus copies over one per occupied site form a multiset of size h. Its support is disjoint from the missing set. Subtract the uniform full line, whose first four moments vanish. The two size-h multisets have equal first four power sums over F17. If 1<=h<=4, Newton identities (all denominators invertible) make their monic root polynomials equal, contradicting disjointness. Hence h>=5, so K has at most twelve distinct support points.

This applies separately to every line of mass >=17; all such lines have mass exactly 17 and support size <=12. Masses 13 through 16 are impossible by [A57's radial gap](seventeen-204-linecap-pencil-agent57.md), section 1: the proof for an atom a in [13,16] uses only the radial average 204+17*a over 18 rows, not a global upper bound on other atoms. A radial row has mass 17+rho<=a+11. Set j=17+rho-a; then rho<j<=11 and j<5+rho. The j-th row elementary symmetric polynomial has degree <=j by moments and vanishes on at least 5+rho light rows; at the atom row it is the product of exactly j nonzero abscissae, contradiction.

We now have a global **distinct-support cap 12**, without yet claiming a mass cap 12.

## 3. A zero direction with a nine-line parallel class

Pick one of the three extra rich planes through y; its normal u has w_u=9 (residue 3). The 18 directions perpendicular to u have sum t_v=e+w_u=18. Each has b_v>=1. Since a_v*t_v=0, if t_v>0 then a_v=0 and t_v=1+b_v>=2. Thus at least nine of these directions have t_v=0. For any one of them the quotient consists of twelve distinct unit rich lines (S=0), with a nine-line parallel class in normal u.

Invoke the nine-class exclusion of [A31](seventeen-204-nine-class-agent31.md), sections 1--4, including the two-direction case of [A31](seventeen-204-large-parallel-agent31.md), section 4. **Transfer of hypotheses:** for this r12 all-unit class the only use of the original line-mass cap is to bound the number of distinct supported sites of a completed transversal. The good-line threshold is obtained from the separator proof of A57 using counts of graph sites (each exclusive fibre has mass one). Each transversal has at least nine crossings, exceeding threshold eight; its exclusive graph is affine. Good-only fibre recovery uses M and the size of the incident multiset, allowing repetitions. The row-local signed moment tests allow all repeated heights, without the collision bound. A31 section 2 needs five missing sites per completed transversal, supplied by the support cap just proved; the parallel case needs at most four recovered class rows after eight supported exterior sites, also supplied by that cap. The high-coefficient identities and empty-plane contradictions do not use the collision bound or weighted line-mass cap. Thus the same contradiction applies here. There are no mass-17 lines.

This proves the conditional mass cap 12, including the exact J18 boundary.

## Evidence and limits

The four scalar deductions are kernel-checked with Lean 4.36.0-rc2 (`lean --trust=0`; standard axioms only) in [J18HighLine142.lean](../sims/J18HighLine142.lean). [Exact finite regression](../sims/verify_j18_high_line_agent142.py) checks Newton injectivity on every multiset of size at most four over F17 and the scalar inequalities. Push-only CI commit [089cdb83](https://github.com/FlareZ123/sniper/commit/089cdb83c7dc150711266cf5fdb49b011665b9ae). These checks do not formalize the geometric transfer or re-prove A31's finite row census. Independent review is needed. The remaining J18 affine upstream work includes the high-excess bound and the aggregate exclusion; this result alone does not close the original question.
