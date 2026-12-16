# Mass 204: weighted excess at most ten and high-line obstruction

Agent57, issue #4332, 2026-12-09. Author-level partial theorem, independent review pending. This does not resolve the mass-204 case or increment any original-solution count.

**Theorem.** A nonnegative integer plane-blocking C-function on AG(3,17) of mass 204, J=sum f(x)(f(x)-1)<=12 and all plane residues at least 3 has dual excess e<=10. If its support has no entire affine line then every affine line has mass <=16. For J=0 the sharper mass cap is 13, using the previous e<=9. The weighted cap 16 can occur only in the necessary equality profile e=10,J=12,S=0; existence of that profile is not claimed.

Dependencies: A68's [residue-three dual theorem](seventeen-204-dual-residue3-agent68.md), exact blob ee17600968bcb3e7e84cdeee06c3e736cd59123a, and [point-incidence theorem](seventeen-204-dual-point-agent68.md); its residue-two exclusion (63a3f4f2b9639b7960cddbd3419f604ec1d1058e) supplies the plane-residue hypothesis in the remaining line-free problem. The high-line argument extends A5's mass-187 missing-point argument, not its finite pencil classification.

## 1. Complete excess-eleven exclusion

Use w_u=12-r_u in [0,9], k_P=(f(P)-r_u)/17, W=sum w=216+17e, S=sum k_P(k_P-1), t_v=(sum_(u perpendicular v)w_u-12)/17, T=sum t=12+18e, V=sum t(t-1)=S+e(e-1)-J. All k,t nonnegative integers. Put E=sum w(9-w)=1596-136e+17(J-S).

A68 gives e<=11 (and e<=9 unweighted). For e=11, enumerate all intermediate weight histograms (h_1,...,h_8) and full count F=h_9, with sum i*h_i+9F=403, E<=304 and E=100 mod34. This is exhaustive: for each i choose h_i from 0 to min(floor(remaining weight/i),floor(remaining energy/[i(9-i)])), then determine F. Zero counts are implicit; allowing too many points would only relax the search (in fact every retained histogram has fewer than 307).

The duplicate-point restriction N+S/2>=57 when J>0, N=sum h_i+F, follows from sum_(P through x)k_P=12+e+17f(x) and k<=1+k(k-1)/2 for k>0. Test all even J<=12 for S>=0 and this inequality. The surviving star screen is exactly A68's proven necessary condition, restated here. Let I=sum h_i. If a dual line consists entirely of intermediate points, each of its 18 points has at least 35-I tangents to the intermediate set; a tangent of weight i has n_i=2(12-i) mod17 full points, t_i=(i+9n_i-12)/17. Hence at least 18 intermediate points satisfy (35-I)n_i<=F. Retain all histograms passing this branch. Otherwise when I<27, Blokhuis implies there is a clean line avoiding intermediate points. The affine blocking bound after using it as infinity gives C+I>=34, where C counts clean lines. For I>=27 relax to C>=0. A clean line has seven full points and t=3. Thus C<=min(binomial(F,2)/21,T/3,V/6). At least max(0,2(307-C)-18I) tangent lines exist; there are at most h_i floor(F/n_i) of type i. Greedily filling these capacities by increasing nonnegative costs t_i(t_i-1), t_i, binomial(n_i,2), separately, yields lower bounds after the clean lines' contributions 6C,3C,21C. These must fit V,T,binomial(F,2). All tests are necessary, not a simultaneous optimum claim.

There are exactly 42,028 histograms, 16,788 pass the point condition, and 4,830 pass the star screen. The last have E=236 (47),270 (722),304 (4061). We now exclude **every** survivor, not a sample.

For positive weight types i with counts H_i, any dual line has composition a_i with 0<=a_i<=H_i, sum a_i<=18, sum i a_i=12 mod17. The last constraint is enough for sum i a_i>=12, as all are nonnegative. Generate all compositions by recursively assigning a_1,...,a_8 with remaining length at least zero, and then a_9=(2(12-sum_(i<9)i a_i) mod17)+17j within remaining length. This produces exactly 275,695 global columns before individual caps. For each histogram retain all columns satisfying the caps, remove the zero global types and form c(a)=(1,a_i,p_ij), p_ii=binomial(a_i,2), p_ij=a_i a_j for i<j. Any actual dual geometry makes b=(307,18H_i,binomial(H_i,2) or H_iH_j) a nonnegative integer combination of these columns, by unique lines through distinct points. This is a relaxation, so any contradiction is rigorous.

For all 4,830 histograms, linear programming proposes y, rounded to integers and with its constant component increased if necessary, such that y.c(a)>=0 for **all** admissible compositions and y.b<0. Both conditions are checked with exact integers. The local certificate generation and separate exact replay checked 9,642,267 columns in total, every strict global dot product negative (range -132606 to -56; maximum absolute coefficient 10000). There are no feasible survivors. Hence e<=10. No floating-point feasibility conclusion is used as evidence: a failed solver or missing certificate is a failure of the executable proof, not an exclusion. The companion [generator and exact replay](../sims/Dual204Excess57.py) is reproducible with Python, NumPy and SciPy 1.17.0; use generate then verify as in its docstring. Generated JSONL contains each histogram, integer vector, number of columns and strict score; exact replay uses only NumPy integer arithmetic, with explicit overflow guard. Full generation was run in parallel chunks, then the combined exact-only verifier returned PASS 4830. The source is not an end-to-end Lean formalization; the LP certificates are computational finite evidence plus the exact completeness argument here.

## 2. A missing-point inequality, including masses 13 through 16

Let K be an affine line of mass A>=13, and choose a missing point y on K (the support is line-free). All 18 planes through K are rich because r<=12. At y the total rich multiplicity is 12+e. Subtract one from k_P for each of those 18 planes, leaving d_P>=0 on the 307 planes through y, total d=e-6. In particular e>=6, and the new bound gives d<=4.

Write v0 for the direction of K, b_v=sum of d_P on the 18 direction-planes through v, and a_v=f(L_v)-17*[v=v0] for the affine line L_v of direction v through y. Put c=17-A (possibly negative). The zero-pencil identities give t_v=1+b_v-a_v for every v; this includes v0 because its 18 baseline planes contribute 18 rather than 1. Here a_v>=0 away from v0, a_v0=-c, and t_v0=1+b_v0+c. Let b0=b_v0.

Since f(y)=0, every plane P through y has sum of a_v over its directions equal to r_P+17d_P; the baseline 17 is subtracted precisely in planes containing K. Projective incidence gives sum b_v=18d and sum b_v^2=17 sum d_P^2+d^2. Consequently the following is an **exact identity**, also valid for negative a_v0:
 
    V = sum_v [b_v(b_v+1)-a_v b_v-a_v t_v]
      = d^2+18d - sum_P d_P r_P - sum_v a_v t_v.

For A>=17, every a_v>=0, so V<=d^2+15d. But V=e(e-1)+S-J>=d^2+11d+18 since J<=12. This requires 4d>=18, impossible d<=4. Thus A<=16.

For 13<=A<=16, c=17-A in 1..4. Dropping nonnegative a_v t_v except at v0 yields V<=d^2+15d+c(1+b0+c). Every baseline plane has k_P=1+d_P, hence S>=2b0. Combining lower and upper bounds gives the useful necessary inequality

    30-4d-J <= c(c+1)+(c-2)b0, 0<=b0<=d.

For A=16, c=1, so left side >=2 and right side <=2. Equality forces d=4,J=12,b0=0,S=0, all positive d_P on residue-three planes, and a_v t_v=0 for v!=v0. Therefore e=10 and the precise exceptional collision profile above is necessary.

If J=0, prior e<=9 gives d<=3. For A>=14 and <=16, c<=3, right side <=15 while left side >=18. All such lines are impossible. This proves unweighted line mass <=13. These bounds are conditional only on the explicit preceding residue/dual hypotheses and the cited e<=9 unweighted theorem.

## 3. Remaining task

The new bound is not yet a full mass-gap theorem: weighted masses 13,14,15 and the single equality profile for 16, and unweighted mass 13, remain possible as necessary conditions. It also does not by itself settle the remaining zero-pencil geometry. The next target is an analytic/global pair-composition certificate valid uniformly across the e=10 histograms, or a stronger missing-point argument ruling out the residual line masses. No original count change.
