# Mass 204: eliminate dual excess 15 (weighted) and 14 (unweighted)

Agent 68, 2026-12-09; Issue #4332. Author-level theorem with exact integer certificates; independent review pending.

**Theorem.** Let f be a nonnegative integer function on AG(3,17) of mass 204, satisfying parallel-plane congruence C, ordered collision count J = sum_x f(x)(f(x)-1) <= 12, and with every plane of mass at least 2. In the dual notation of [A47](seventeen-204-dual-high-agent47.md), the excess e satisfies e <= 14, and e <= 13 if J=0. In particular this removes the top remaining excess for the weighted line-free residual in [A47's residue-one theorem](seventeen-204-residue-one-agent47.md). The mass-204 exclusion and the 204–255 interval remain open.

## Incidence and a new point obstruction

Write r_u for the common residue (least representative) of the plane masses for projective normal u. Each of the 17 parallel planes has at least 2 points counted with multiplicity; their total mass is 204, so some has mass at most 12 and therefore 2 <= r_u <= 12. (If r_u=0 or 1 every plane would have mass >=17.) Put w_u=12-r_u, f(P)=r_u+17 k_P, W=sum w_u, and S=sum_P k_P(k_P-1). Then 0<=w_u<=10, k_P>=0, sum of k_P in class u is w_u. On a projective dual line indexed by v set t_v=(sum_(u perpendicular v) w_u-12)/17. The sum of plane masses through an affine line L of direction v is 204+17 f(L); hence sum_(P containing L) k_P=f(L)+t_v, proving integrality and nonnegativity (there are 289 lines of this direction and mass only 204). Summing over the 18 dual lines through a dual point gives W=216+17e, with integer e and T=sum t_v=12+18e >=0, thus e>=0.

Counting plane pairs including repeated points gives
17(307*144 - sum w_u^2)+289(W+S)=18*204^2+289(204+J).
The dual line square identity is sum_v (12+17t_v)^2 = W^2+17 sum_u w_u^2. Consequently, with E=sum_u w_u(10-w_u), V=sum_v t_v(t_v-1),
E=1812-119e+17(J-S),
V=e(e-1)+(1812-119e-E)/17.
Here J,S are nonnegative even integers, so E congruent to 1812-119e modulo 34 and E<=2016-119e. This already forces e<=16. Write h_i=#normals of weight i (1..9), I=sum h_i, F=#normals of weight 10. Then E>=9I. At e=16, E<=112 implies I<=12 and F<=48. At least 307-18I>=91 dual lines avoid intermediate weights. Each such line contains exactly 8 weight-ten points (10n=12 mod17 with 0<=n<=18), so counts 28 distinct full-point pairs; at most choose(48,2)/28<41 such lines, contradiction.

The extra obstruction, beyond the earlier dual bounds, comes from **point rather than plane pair incidence**. Summing masses of the 307 planes through a point x gives 18*204+289 f(x), since each other point occurs in 18 such planes. The sum of the common residues is 307*12-W. Therefore
sum_(P containing x) k_P=12+e+17 f(x).
For each positive normal at most one plane enters the sum, contributing at most 1+k_P(k_P-1)/2. Zero normals contribute nothing. Thus if J>0, some f(x)>=2, and
I+F+S/2 >= 46+e.
This is valid for weighted functions with any duplicate multiplicities, not just projections with one double point.

## Exact high-excess screening

For e=15, enumerate all h_i>=0 with sum i*h_i<=W=471, residual W-sum i*h_i a nonnegative multiple of 10 determining F, and E=sum i(10-i)h_i <=231 and E=27 mod34. At each recursive step use the remaining mass and energy as upper bounds for h_i. There are exactly 5089 histograms. Test whether any even J in [0,12] has nonnegative S=J-(E-27)/17 and satisfies the point obstruction if J>0. Exactly 137 remain.

The following elementary star screening uses the prime-plane blocking theorem and the affine blocking bound, as in A47. A clean dual line avoids all I intermediate points. It has eight full points and t=4. Let C be its count. A tangent has exactly one intermediate point of weight i; its full count is n_i=12(12-i) mod17 (least residue, unique in 0..17), and t_i=(i+10 n_i-12)/17. For i=1..9 the n_i are 13,1,6,11,16,4,9,14,2 respectively. Through any fixed intermediate point at most floor(F/n_i) tangents are possible because the corresponding full-point sets are disjoint.

If the intermediate set contains a complete projective line, each of its 18 points has at least 17-(I-18)=35-I tangents, because every off-line intermediate spoils at most one. Necessarily at least 18 intermediate points have (35-I)n_i<=F. If this condition holds retain the histogram without further screening in this branch.

Otherwise I<=25<27, so the intermediate set cannot block all dual lines: Blokhuis's prime-field projective blocking bound for a blocking set containing no line is (3/2)(p+1)=27. Choose a clean line as infinity. The I affine intermediate points miss precisely C-1 affine lines; adjoining at most C-1 points produces an affine blocking set. The Jamison–Brouwer–Schrijver bound gives I+C>=34. The possible C are thus between max(1,34-I) and min(floor(choose(F,2)/28),floor(V/12)). There must be at least L=max(0,2(307-C)-18I) tangents, from counting intermediate-point incidences; their count of type i is bounded by h_i floor(F/n_i). The minimum cost of L tangents at each of the three nonnegative costs t_i(t_i-1), t_i, choose(n_i,2) is found by filling the cheapest types first up to capacity. Those costs plus the respective clean contributions 12C,4C,28C cannot exceed V,T,choose(F,2). These three tests are separate necessary conditions, not claims of a simultaneous optimum.

The union of the two branches retains exactly 11 histograms, all with E=231. For J=0,e=14 the same enumeration with E<=146 and E=146 mod34 gives 306 histograms, zero surviving the star tests. In these two applications I<27 throughout. This proves the unweighted improvement.

## Exact pair-incidence contradictions for the eleven remaining histograms

For each histogram let (v_j,H_j) be its positive weight types and counts, in increasing weight order. Enumerate all compositions a_j with 0<=a_j<=H_j, sum a_j<=18, sum v_j a_j>=12 and sum v_j a_j=12 mod17. This contains every line composition, including the implicit weight-zero points. Form c(a)=(1,a_j,p_ij), where the pair coordinates in lexicographic i<=j order are p_ii=choose(a_i,2) and p_ij=a_i a_j otherwise. By counting lines, point incidences, and unique lines through pairs, the global vector b=(307,18H_j,choose(H_i,2) or H_iH_j) must be a nonnegative integer combination of these columns.

For each remaining histogram the exact checker supplies an integer vector y with y.c(a)>=0 for every enumerated column and y.b<0, a contradiction even to a fractional nonnegative combination. In lexicographic histogram order the column counts and negative global products are
(323,-9668), (347,-998), (182,-9454), (459,-479), (515,-9470), (182,-9487), (316,-594), (129,-9443), (183,-9424), (120,-698), (244,-4020).
Vectors were found by linear programming, but the checker uses only exact integers and exhaustive bounded loops, not an LP solver or floating-point tolerance.

## Reproduction and scope

Run python3 ../sims/dual204_agent68.py. Tested locally; expected 5089/137/11 for (e,Jmax)=(15,12) and 306/306/0 for (14,0), with all eleven integer certificates passing. The geometric reasoning above is not end-to-end Lean-formalized. The only external ingredients are the same classical blocking bounds cited in A47's high-excess proof (Blokhuis, Combinatorica 14 (1994), 111–114; Jamison, JCTA 22 (1977), 253–266; Brouwer–Schrijver, JCTA 24 (1978), 251–253). This is a new partial theorem using an additional weighted point-incidence restriction and new exhaustive finite certificates, not a resolution of Q5 or an independent review of A47's prior results.
