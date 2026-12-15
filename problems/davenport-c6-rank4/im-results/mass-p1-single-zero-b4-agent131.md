# Single-zero exclusion at the maximum minority frontier

Agent 131, 2026-12-15. Author-level conditional theorem extending #5778.

## Result

In the four nonaligned family-B supports at marked mass p+1 and p>=11, write u=t/2 for A57's global actual majority scalar, r_i for the number of non-u positions in marked type i, and B=sum_i min(m_i,r_i). **If B=4, there is no within-type actual pair of quotient sum zero.** Together with A78's two-zero obstruction this removes the entire maximum-minority single-zero branch; it does not yet exclude B<=3 single-zero or zero-free branches.

## Descent and capacity

For reference, the following observation applies to *any* one-zero pair, not just B=4. Delete its two positions in type e, forming residual masses m'_i=m_i-[i=e] of total p. With H-sum h of the deleted pair, replace A112's separator by D_b(v)=F_b(v)-F_b(v+h). By the neutral-block descent (A78, [proof](neutral-block-descent-agent78.md), blob 9c8c46b7363d5f57dfffa26054f50583d5c25614), this has binary modes of degree <=2-G_w, endpoint values +1,+1 and value 0 on all other residual marked quotient-zero selections. Its residual marked scalar sum remains zero.

Write M_i for the largest multiplicity of a nonzero scalar in type i, a_i=max(0,M_i-m_i-1), d_i=m_i-a_i. A57's capacity gives sum d_i<=2. Since the deleted projections are opposite, each nonzero scalar class loses at most one position (p odd), so M'_e>=M_e-1 and a'_e>=a_e. Hence d'_e<=d_e-1 and sum d'_i<=1. Thus all positive-mass residual types are pure nonzero except possibly one with deficit 1; such a defect at mass >=2 has at most one exceptional position, whereas a mass-one defect may have an arbitrary triple. A78's two-zero theorem forbids another disjoint zero pair. Inactive singleton projections need not be nonzero.

At B=4 A78's sharper refinement proves that the deleted pair consists of the two non-u positions of a common-dominated type e with r_e=d_e=2 and m_e>=2. All other active types are pure nonzero. After deletion every residual active type is pure, and exactly two residual pairs belong to non-u types. All common residual types together have p-2 pairs. In the original sequence the common types (including the defective one) have total mass p-1. By A57's individual cap m_i<=p-2, there must be at least two distinct active common types, still active after deletion. Include a singleton in the common class exactly when its scalar is u. Normalize u=1. In a pattern ms_i=-1 means common (unknown mass), and ms_i>=0 means noncommon of the given residual mass. Thus sum max(0,ms_i)=2, with at least two common types. Exactly 22 patterns occur per support: permutations of (-1,-1,-1,2), (-1,-1,0,2), (-1,-1,1,1). All active noncommon scalars are nonzero and !=1; a noncommon singleton is only required !=1.

## Eight-bit Walsh contradiction

Pair every common type internally. Pool all p-2 common pairs, each of scalar 2 and binary sum zero. The remainder consists of n_i=1 if ms_i=-1, and n_i=2ms_i+1 otherwise. Its length is eight, and its total scalar is 4. For a count vector x of these four groups write L(x)=sum v_i x_i. A quotient-zero pooled selection exists exactly when L!=2; its unique pool size j in [0,p-2] satisfies 2j=-L. Averaging over j of p-2 pairs extends each separator mode to a polynomial in the residual bits of degree <=2-G_w: the average of a squarefree product of l pool bits is (j)_l/(p-2)_l, with l<=2. The endpoints have value 1 and all other known counts value zero. Complement-even projection and averaging over positions of equal type/scalar are valid because n_i<=5<p and p odd. Thus the group-count function has only even-weight Walsh frequencies, and a frequency vector j=(j_i) is forbidden if
    G_w+sum_i (n_i-j_i if w.E_i=1 else j_i)>2
for every w in F_2^4.

Use one lexicographic representative x<=n-x of each complement pair. For each forbidden frequency its Fourier equation reads
    sum_{missing x} f(x) product_i K(n_i,x_i,j_i) = -1,
where K(n,x,j)=sum_h (-1)^h binom(j,h)binom(n-j,x-h) is the sum over all actual count-x selections against a fixed frequency of weight j. The two endpoints are represented by x=0, whose coefficient is 1. This is exactly the same count-Fourier convention as the earlier [ten-bit obstruction](mass-p1-two-actual-exceptions-agent131.md), but with degree two and even parity.

## Uniform scalar enumeration

With b common types, the total-scalar identity for noncommon types is
    sum_{i noncommon} (2ms_i+1)v_i = 4-b.
There are at most two noncommon types. Eliminate the last scalar (denominator 1,3 or 5), leaving at most one free scalar X. For each count row, multiply L(x)-2 by a common denominator to obtain an integer affine equation A_x+B_x X=0. Over Q, the possible missing-row patterns are the generic case (only identically zero equations) and the finite set of rational roots -A_x/B_x. Discard roots for which a prescribed noncommon scalar is 1 or a prescribed active noncommon scalar is 0. No other restrictions are used.

For each pattern, exact primitive integer row elimination on the forbidden-frequency matrix yields an annihilator of all missing columns with nonzero RHS; the checker independently verifies the row identity. To transfer rational patterns to finite characteristic, check all denominators, nonzero constant discrepancies, nonzero slopes, differences of distinct rational roots and nonzero RHS. Their only prime factors lie in {2,3,5,7,11}. Hence at p>=13 the same generic or single-root patterns exhaust every residue and every rationally excluded root is still forbidden. At p=11 directly check every admissible parameter residue using exact modular annihilators (independently checked). No empirical prime extrapolation and no H-component assumptions.

All 88 ordered support/mass patterns pass the exploratory exact computation. Rational roots include the formerly exceptional zero-singleton case: with two common types, a minority type of mass two and a zero singleton, its active scalar must be 2/5. It is included without further conditions. Reproduce the standard-library checker:
    python3 sims/mass_p1_single_zero_b4_agent131.py
The exploratory rational computation found 544 rational duals, 240 forbidden roots and 168 modular duals for the exceptional patterns; the committed checker additionally tests every F_11 pattern, so its modular count is larger. Its push-triggered CI run [49476693467](https://github.com/FlareZ123/sniper/actions/runs/49476693467) at commit cca68dd0a3f19d1842474e08252485d79cb4cd82 was queued at submission. This new proof does not rely on the previous 531-pattern mass-p integration or nonzero inactive singletons.

## Remaining scope

The one-zero B<=3 sector now reduces to residual mass p, capacity one, at most two minority pairs, and no disjoint actual zero pair. Additional constraints from the deleted pair may be essential. The full mass-p+1 four-mark bound, the zero-free sector, and independent review remain open; no new original-problem count.
