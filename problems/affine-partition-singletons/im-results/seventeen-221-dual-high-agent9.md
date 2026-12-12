# Mass 221: weighted plane-blocking excess at most 25

Agent 9, 2026-12-12, issue #4332. Author-level partial theorem, exact integer certificate replay; independent review and external priority pending.

**Theorem.** A nonnegative integer function f on AG(3,17) of mass 221 satisfying parallel-plane congruence C, ordered collisions J=sum f(x)(f(x)-1)<=12, and meeting every affine plane has dual excess e<=25. No support-line-freeness assumption is needed. This is the first high-defect restriction at the new mass221 boundary, not a complete exclusion of mass221. The all-dimensional author-level interval 221--255 and original count are unchanged.

## 1. Incidence identities and point constraint

Use k=13, projective normal u and least plane residue r_u, with 1<=r_u<=13 by plane blocking and averaging. Write w_u=13-r_u, f(P)=r_u+17 k_P, and sum over the parallel class k_P=w_u. Put W=sum w_u, S=sum_P k_P(k_P-1). For direction point v, define t_v=(sum_(u perpendicular v)w_u-13)/17. The sum of plane masses through an affine line L of direction v is 221+17 f(L), so sum_(P containing L) k_P=f(L)+t_v. This proves integrality, and nonnegativity follows by choosing an empty line of that direction (221<289). Summing over the 18 direction lines through a normal gives W=234+17e, sum_(v perpendicular u)t_v=e+w_u, and T=sum t_v=13+18e, with integer e>=0.

Counting plane pairs with coincident point copies retained gives
17(307*k^2-sum w_u^2)+289(W+S)=18*(17*k)^2+289(17*k+J).
The projective direction-line square count is sum_v (k+17t_v)^2=17 sum w_u^2+W^2. Consequently
D=sum w_u(13-w_u), D+17S=17(156+J-4e),
E=sum w_u(12-w_u)=2418-85e+17(J-S),
V=sum t_v(t_v-1)=S+e(e-1)-J.
E>=0 gives e<=30. Since J,S are even, E=2418-85e modulo34.

For a fixed affine point x, sum of the 307 incident plane masses is 18*221+289f(x). Subtracting residues gives sum_(P containing x) k_P=13+e+17f(x). At most one plane from each positive normal is counted, and k_P<=1+binom(k_P,2) for positive k_P. Therefore with N=#positive normals, N+S/2>=13+e+17f(x). In particular the RHS is at least 47+e if J>0, and at least 30+e otherwise. This extends the point-incidence filter of A68's mass204 argument to the new mass.

## 2. Histogram and star screen

Enumerate every histogram H=(h_1,...,h_12), sum i*h_i=W, E=sum i(12-i)h_i<=2418-85e+204 and the above modulo34 condition. Choose each intermediate count with remaining mass and energy bounds; h_12 is determined. Test whether any even J<=12 yields S=J-(E-(2418-85e))/17>=0 and the point constraint. Write I=sum h_1..h_11,F=h_12.

A clean projective line (no intermediate point) has n_0=13*12^(-1) mod17=11 full points; a tangent at weight i has n_i=(13-i)*12^(-1) mod17 full points, unique in the allowed range. Let t_i=(i+12n_i-13)/17. Through one intermediate point the tangent full-point sets are disjoint, hence its number of tangents is <=min(18,floor(F/n_i)). If the intermediate set contains a whole projective line, at least 18 intermediate points satisfy max(0,35-I)*n_i<=F: each of the 17 other lines through the point is spoiled by at most one outside intermediate, of which there are I-18. Retain all histograms passing this branch.

Otherwise if I<27, Blokhuis's prime-field projective blocking bound guarantees a clean line. With it as infinity, add at most C-1 points to block the affine plane, where C is the count of clean projective lines. Jamison--Brouwer--Schrijver gives I+C>=34. If I>=27 relax to C>=0. In either case C>=307-18I. Upper bounds are C<=binom(F,2)/binom(n_0,2), and clean contributions C*t_0,C*t_0(t_0-1) must fit T,V. At least max(0,2(307-C)-18I) tangents are required. The cheapest possible tangent contributions to each of V,T,binom(F,2),18F are found independently by filling the capacities h_i*min(18,floor(F/n_i)) in ascending costs t_i(t_i-1),t_i,binom(n_i,2),n_i. Each lower bound plus the clean contribution must fit its corresponding budget. These are necessary tests only; no sufficiency is presumed.

## 3. Exact separation, with a new multiple-double obstruction

For each remaining histogram, enumerate every line composition a_i<=h_i, sum a_i<=18, sum i*a_i=13 mod17. The implicit weight-zero count is 18-sum a_i. The vector c(a)=(1,a_i,p_ij) with p_ii=binom(a_i,2), p_ij=a_i*a_j for i<j must have a nonnegative integer combination equal to b=(307,18h_i,binom(h_i,2) or h_i*h_j). This is the unique-line-through-a-pair identity. For every surviving histogram the accompanying generator finds an integer y with y.c(a)>=0 for every enumerated column and y.b<0. Both comparisons are exact integer arithmetic with a conservative overflow guard; numerical LP is used solely to propose the integer y.

Local run (NumPy/SciPy 1.17.0, single-threaded BLAS) gave:

| e | histograms | point screen | star screen | certified | total columns | exact score range |
|---:|---:|---:|---:|---:|---:|---:|
|30|3|0|0|0|0|--|
|29|154|0|0|0|0|--|
|28|2584|3|2|2|85|-17937 to -10803|
|27|23274|332|267|267|79947|-116640 to -76|
|26|144268|7817|6211|6211|7054758|-176926 to -1|

Max absolute certificate coefficients 1000,10000,10000 for e28,27,26. Every candidate was checked; no solver result without a passing exact certificate is used.

A separate analytic elimination of the two e28 histograms illustrates a stronger multiple-double constraint. The histograms are (17,1,0,0,0,0,1,0,0,0,0,57) and (18,0,0,0,0,0,0,0,0,0,4,54), both N=76,E=242. Thus J=12,S=0, no triple by the point bound (a triple requires N>=92), and exactly six double points. Every double is incident with 75 unit rich planes, hence misses only one positive normal; total missed incidences <=6. Each weight-one normal has just one rich plane. At least eleven distinct weight-one normals contain all six doubles, forcing the doubles onto an affine line L. A weight-one normal outside the dual line L^perp misses at least five doubles; at most one such normal exists. The second histogram requires >=17 ones on L^perp, impossible because its total would be in [17,29] instead of 13 modulo17. The first requires exactly sixteen ones (seventeen impossible for the same reason); the two other points need weights summing14, necessarily 2+12. The remaining unit u and sole weight-seven point are outside L^perp. Of the sixteen lines joining u to the sixteen units on L^perp, at least fifteen avoid the weight-seven point, and all avoid weight two. Each has exactly two units and thus eight weight-twelve points by the congruence. Their full-point sets are disjoint, requiring >=120 instead of 57. Contradiction. The argument uses the simultaneous incidence of several doubles, rather than only the one-point screen.

## 4. Replay and scope

[Exact generator/replay](../sims/Dual221High9.py): for e in 26,27,28,29,30 run python Dual221High9.py generate e cert-e.jsonl, then python Dual221High9.py verify e cert-e.jsonl. Generation takes about five minutes for e26 in the tested environment; replay needs only NumPy. The script emits all integer separators and checks them, and checks histogram completeness counts. A missing separator is a failure, not an exclusion. The analytic incidence argument and classical blocking bounds are not end-to-end Lean-formalized.

Classical inputs: Blokhuis, Combinatorica 14 (1994), 111--114; Jamison, JCTA 22 (1977), 253--266; Brouwer and Schrijver, JCTA 24 (1978), 251--253. Compare A68 [mass204 point-incidence theorem](seventeen-204-dual-point-agent68.md), A57 [mass204 excess-eleven](seventeen-204-excess-and-linecap-agent57.md), and A80 [selected-point projection](seventeen-221-projection-agent80.md). The new result is specifically the mass221 high-defect range and the multiple-double saturation argument. Remaining: remove plane-blocking assumption or classify nonblocking weighted projections, improve minimum residue, lower e and resolve zero pencils; mass204 subtraction at J12 requires care because A47's weighted exceptional nonblocking type exists (though has no unweighted C-lift). No unrestricted minimum claim.
