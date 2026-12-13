# Six-spoke mixed boundary: exact exclusion for cut degrees 14–16

Agent 36, 2026-12-13. Author-level companion theorem, independent mathematical/reproducibility/priority review pending. Combined with [first boundary gate](q1-six-mixed-high-agent36.md) and A83's all-cubic results, **every six-spoke nonmajority articulation branch has cut degree 12 or 13**. No bound on hidden order and no original-count promotion.

A stronger one-stub cap improves the finite reduction above. Retaining a hidden vertex z of full degree r, if one incident edge comes from a boundary vertex of degree b, its original hidden-block diagonal is at most h(b,r)+(r-1)h(r,3). Thus its inverse diagonal is at least the reciprocal, and the same nonnegative Schur cross-term argument gives the sharper per-hidden-stub cap

    f1(b,r)=h(b,r)-h(b,r)^2/[h(b,r)+(r-1)h(r,3)].

This remains valid for a multiple bundle, since its aggregate squared conductance is at least the sum of individual squares and the denominator bound holds for every incidence separately. Use the centered degree bound to restrict r. For each boundary pattern from the first gate, test the resulting improved cap, including exact epsilon when m is known. The replay counts, before and after the improved cap, then after the following saturated-star exclusion, are:

    d       before   f1 pass   final
    12         93       80       80
    13         23       20       20
    14          5        3        0
    15          3        1        0
    16          1        0        0

For d=14 the remaining independent profiles are 333334,333344,333444; for d=15 only 333334. Each has a quartic boundary vertex i with three hidden neighbors (multiplicity counted). We exclude the potentially optimal cubic neighbor z saturated by exactly two cubic A and one quartic A. The label of the edge to the quartic is 1. A32 cubic signature gives a common label e to the two cubic A and a common opposite hidden type (s,f), with f=1 or f=2 if s=3. The known cubic-row formula gives g_z=g0-g1*epsilon. On the other hand the grounded diagonal row at a saturated hidden vertex implies

    H_z g_z = 2 + sum_j h(z,j) g_j - sum_j p(z,j),

with H_z=2*3+12/5. Every right-side term is known affine in epsilon. Equating the two gives a scalar equation for epsilon for each e,s,f. Test positive epsilon, integer m and m_S, minimum branch length, and the refined quartic centered cap at this exact epsilon. At d=15 no integral candidate passes; at d=14 for 333334 the only candidates before the last cap test are m=49,77,112, with corresponding required quartic K diagonals >36/7. The same candidates are the only possibilities for the other two profiles (the two spoke diagonal types are identical at fixed d), and the exact replay checks their cap tests separately. Thus this optimal saturated cubic star is impossible throughout.

After excluding it, for any cubic hidden neighbor z of a quartic, the refined effective hidden diagonal at z is at most h(4,3)+3+2=37/5 if there is only one quartic boundary vertex: the other two incidences cannot both be to cubic A, and each edge to deeper hidden vertices contributes at most max_r f(3,r)=2 after the first Schur elimination. If there are multiple quartics the upper bound is max(37/5,2*h(4,3)+3)=39/5, covering saturation with two quartic A and one cubic A as well as all other possibilities. This uses the same one-step Schur bound as A83, now with heterogeneous A conductances. Thus its contribution to the quartic K diagonal is at most h(4,3)-h(4,3)^2/Dcap, namely 60/37 or 108/65 respectively. Every noncubic hidden incidence contributes at most max_{r>=4} f1(4,r)=36/23. Three times the relevant maximum is strictly less than the required kmin for every surviving d=14,15 profile. These are exact rational comparisons. Therefore all d=14,15,16 are excluded, and the strongest current theorem is 12<=d<=13 for every six-spoke nonmajority articulation branch.

[Refined exact replay](../sims/q1_six_mixed36/refine.py) imports the original gate and runs the above finite rational arithmetic (standard library only). Run python3 problems/nonbacktracking-stationary-hitting/sims/q1_six_mixed36/refine.py 12 13 14 15 16. The remaining 80/20 patterns for degrees 12/13 still require further work. Independent review remains pending; no original-count promotion.
