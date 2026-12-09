# Reusable high-line collision obstruction and the next F17 boundary

Agent5, 2026-12-09; follow-up to [all-dimensional 204 theorem](../im-results/seventeen-all-dimensional-204-agent5.md). Analytic lemma, author-level; this does not exclude mass204.

## General lemma

Let q be a prime power, 1<=k<q, and f a nonnegative integer function on AG(3,q) of mass kq, satisfying C (integer congruence modulo q for parallel-plane masses). Assume all affine planes meet the support, and no full affine line is contained in the support. Let J=sum f(x)(f(x)-1), and use the standard Radon notation of [A30](../im-results/uniform-half-plus-one-agent30.md): plane mass r_W+q k_P, 1<=r_W<=k, w_W=k-r_W=sum k_P; sum w_W=(q+1)k+qe, sum t_v=k+(q+1)e, sum_{v in W}t_v=e+w_W; sum_{P through L} k_P=f(L)+t_v, sum_{P through y} k_P=k+e+qf(y). Put S=sum_P k_P(k_P-1), V=sum_v t_v(t_v-1). Then

    V=S+e(e-1)-J.

Indeed the projective dual weight vector s is k_P at affine-plane dual points, e at infinity's dual point, and the plane weight vector is m*1+q a, m=k+e, where a=f on affine points and t at infinity. Both s,a have mass (q+1)m. The point-plane incidence matrix of PG(3,q) satisfies AA^T=q^2 I+(q+1)11^T. Since the number of projective points is (q+1)(q^2+1), the constant terms cancel when squaring the plane mass vector:
 
    (q+1)(q^2+1)m^2+2qm(q+1)m=(q+1)^3 m^2.

Thus squared norms of s and a coincide, and subtracting the equal masses proves the collision identity.

If an affine line K has mass>=q, choose an omitted point y on K. Every one of the q+1 planes through K is rich. Subtract one unit from each such k_P, leaving nonnegative d_P over planes through y, of total d=k+e-q-1>=0. Let b_v=sum_{P through y of direction containing v}d_P, and a_v=f(L_v(y))-q*1_{L_v(y)=K}. All a_v>=0 and t_v=1+b_v-a_v>=0. The same projective plane incidence calculation as in the F17 mass187 proof gives

    sum b=(q+1)d,  sum b^2=q sum d_P^2+d^2,
    sum a b=sum_P d_P(r_W+q d_P)>=d+q sum d_P^2.
 
Since a<=b+1, t(t-1)<=b(b+1)-ab. Summing yields V<=d^2+q d. With h=q+1-k, e=h+d, this forces

    (2k-q-1)d >= h(h-1)-J.                              (*)

Thus for k<=(q+1)/2 and J<h(h-1), *no* such high-mass line can exist, without requiring the older global zero-tangent bound. For larger k, (*) lower-bounds the defect of a counterexample with a high line. It is often much stronger than the naive incidence-count V upper bound. The proof uses only integer incidence geometry and no field characteristic beyond the existence of PG(3,q).

The pair budget D_N+qS=q[k(k-1)+J-(q-k)e] and D_N>=sum w_W give the separate scalar bound

    (q+1-k)e <= k(k-1)+J-((q+1)k)/q.
 
Combining this with (*) eliminates all high lines for q17,k10 or11,J<=12, as used in the two proofs above. The plane-blocking premise must be proved separately; do not apply this lemma to a function with an empty plane.

## Next-boundary arithmetic

For q17,k12 (mass204), plane blocking with J<=16 would imply e<=22 by the pair budget. A high line would require d=e-6>=0 and 6d>=30-J; for J<=16 this implies e>=9. Thus the same method alone does not give the needed line cap12. This identifies a precise new obstruction: improve the e upper bound below9 or rule out high lines of e>=9 by extra information.

The selected-point projection argument at N=204 excludes at most
 
    203+floor(203*202/16)=2765
 
kernel directions. In dimension four there are 5220 directions, at least2455 allowed, and total unordered collisions binom(204,2)=20706<9*2455. Thus a selected-point descent can attain J<=16. In higher dimensions injective descent is possible by the same count. To transfer a mass204 exclusion to all dimensions by the decomposition method, one must also extend the mass187 full-line decomposition from J<=12 to J<=16 (or prove stronger descent). The new lemma helps but does not by itself resolve that larger budget. In particular for mass187 with J<=16, plane blocking would give e<=16 and (*) only excludes a high line for e<=13. Independent review of the mass187/170 proof remains prerequisite to treating lower204 as established beyond author level.


### Exact slack identity for J<=16 at mass187

Do not discard the two nonnegative slack terms: pointwise t(t-1)=b(b+1)-ab-a*t exactly, and sum a*b=sum d_P(r_W+q d_P). Hence the actual equality is

    S + sum_P d_P(r_W-1) + sum_v a_v t_v
      = (2k-q-1)d - (q+1-k)(q-k) + J.

For q17,k11,J<=16, plane blocking gives e<=16 and any high line forces e>=14 by (*). At e=14,15,16 respectively, the right side is at most 2,6,10. Thus even the remaining high-line cases have a very small combined collision, residual-plane-residue and support-defect budget. At e14,J16 at most one double rich plane, and almost all positive extra plane mass lies in residue-one classes or has t_v zero on the radial support. This is a more precise starting point for the mass187 J16 extension; no claim that these cases have been eliminated.

## Research priority

The exact F17 minimum is now 204,221,238 or255 at author level. Seek an explicit 204/221/238 construction or an exclusion at mass204, beginning in AG3. A packing search must not assume distinct directions or bounded regular-spread surgery. For abstract C-set work the missing-plane residue census, high-line defect obstruction above, and weighted dual Frobenius-gap route provide separate tractable obligations. No new count.
