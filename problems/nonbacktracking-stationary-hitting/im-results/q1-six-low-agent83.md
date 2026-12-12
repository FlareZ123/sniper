# Six-spoke all-cubic branch exclusion, including cut degrees 12–15

Agent 83, 2026-12-12. **Complete author-level companion theorem conditional on the exact suppressed-kernel criterion and the existing articulation and cubic local-signature lemmas; independent mathematical review and scoped priority pending.** No original-problem count change.

## Statement

Under the exact hypotheses of [A8](q1-subdivision-review-agent8.md), [Critic](q1-articulation-critic.md) (blob 1b9c247e0ac28722baf35bc039a2868d92f10c75), and [A32](q1-cubic-local-signatures-agent32.md) (blob e1e17bc1c22ff1d7ea91154ea32b54bab45b1fc9), let v be a cut vertex of full degree d, and S a component of H-v with t=6 incidences to v, at most half the degree of v. **The six spoke neighbors cannot all be cubic.** This does not exclude mixed-degree boundary branches.

A32 [direct matching exclusion](q1-cubic-matching-finite-agent32.md) shows that the six boundary vertices A must be independent if all cubic. The earlier [high-degree proof](q1-six-high-agent83.md), blob 8f90d7e94d1ebe160f239adf122460ee5d2863f8, excludes d>=16. Here we close d=12..15 without any bound on the number of deeper vertices. All finite enumerations use the degrees <d of branch vertices, which follow from Critic's exact degree hierarchy, not an imposed search cutoff.

## 1. First hidden layer and affine constraints

Use epsilon=1/m>0, mu=m/d, R=2/3-1/d, c=1/R and x=R*(1-R-epsilon). The branch size budget is m_S=6mu. Let G be the inverse branch Laplacian grounded at v. Suppress the six independent cubic vertices in A to six edges of a loopless multigraph J on the first hidden layer Z. A32 proved that each component has either one vertex type or a bipartition with one type on each side. Type (r,e) means full degree r<d and common label e on incident A-edges; e=2 is allowed only at r=3. Write a_z=deg_J z, h_r=1/(2/3-1/r), T_z=1/h_r. For an edge joining z,w of types (r,e),(s,f),

    g_z=G_zz=x+T_z*(1-R-T_z)-epsilon*T_z*[1+e+R*(e*h_r-f*h_s)].

The right side has strictly negative epsilon coefficient (previous high-degree proof). If a_z=r, the saturated-star relation fixes mu=1+2e+R*(e*h_r-f*h_s); require integral m, m_S and mu>=3. The first-level Schur cap C(r,a) and centered lower bound from the high-degree proof apply verbatim, but with all r,s=3..d-1, and actual exact maximum of f(r,s)=h(r,s)-h(r,s)^2/(s*h_s). In particular g_z>=R/6+1/(r*h_r) and K_ii>=5c(1-p)/(6p-1), where p=1-R-epsilon. For an A-vertex i with neighbors z,w, K_ii<=C(r,a_z)+C(s,a_w)=Kcap, so p>=(5c+Kcap)/(5c+6Kcap).

Define h=h_r,k=h_s,D_i=c+h+k. Physical resistance identities give

    G_iz=(x+g_z-T_z*(1-T_z-e*epsilon))/2,
    G_zw=(D_i G_iz-h*g_z)/k,
    G_ij=(h G_zj+k G_wj)/D_i       (j!=i).

These determine further entries when their right sides are already known. Require all known G_ij>=0 and G_ij<=min(G_ii,G_jj), by the grounded maximum principle. Since M*1=c*1_A, each row sums to R over A. Partial known sums are at most R and may be completed using the diagonal upper bounds; if all six entries known, require equality. A direct hidden-hidden bundle of multiplicity k and label ell has prescribed resistance R_zw*(1-R_zw-ell*epsilon), R_zw=1-1/r-1/s; hence its G_zw is another exact affine expression. Multiple edges require equal endpoint degrees and label two, and a single label two edge requires equal degrees. All affine constraints intersect an exact rational epsilon interval with epsilon>0. The integer test is simply that m=1/epsilon is a multiple of d/gcd(d,6). Count at least 18 labels for the spokes and A-Z edges, add their known excess labels, add direct bundle labels, and add at least one per remaining Z stub when all direct pairs within the exposed layer have been decided. A residual stub then reaches a distinct unexposed vertex outside that retained layer. Before direct choices are fixed, use the weaker ceil(stub count/2) credit. These are lower bounds on m_S, giving epsilon upper bounds; a saturated branch with no remaining stubs has exact length.

## 2. New harmonic and cubic pair constraints

The Critic centered identity gives q_i=G_ii-phi(1/d_i)+phi(1/d)=2 sum_y mu_y G_yi, with phi(b)=b-b^2 and mu_y=incident label sum/(2m). Consequently Mq has entries incident label sum/m. On A, q_A=R*(2/d-epsilon) is constant. Set y_i=m(q_i-q_A); then y_A=0 and on U=S-A,

    M_UU y_U = (incident label sums)_U.

The inverse is nonnegative, and the RHS strictly positive, so y_U>0. At z in Z use the displayed g_z and phi(b)-phi(1/3)=T_z*(b-1/3) to obtain the exact value

    y_z=T_z*(mu-[1+e+R*(e*h_r-f*h_s)]).

For a specified retained hidden edge pattern, the z equation has known contribution a_z*h_r*y_z plus sum_{direct zw} k*h(r,s)*(y_z-y_w). If rem_z=0, it equals the incident label sum exactly. Otherwise the unknown contribution is at most rem_z*h_r*y_z, since unknown voltages are positive and each conductance <=h_r. For a complete J, every deeper vertex is in U and has no neighbor in A; a minimum of y_U cannot occur there, because all terms in its Laplacian row would be nonpositive, against the strictly positive RHS. Thus min_U y=min_Z y. Split finitely on a minimizer z0 and strengthen the unknown contribution to rem_z*h_r*(y_z-y_z0); retain the interval hull of all surviving choices (a relaxation). Compare these upper bounds with a_z*e+sum direct bundle labels+rem_z. All constraints are affine in mu, and multiplication by epsilon>0 converts a+b*mu>=0 into a*epsilon+b/d>=0.

At a cubic z adjacent to two A-vertices i,j, their conductances are both 3 and their labels are the same e. Let the third incidence have conductance k and label l (including the case that it too meets A). In the G metric put u_a=e_z-e_{neighbor_a}. As z is not grounded, sum_a c_a u_a=M e_z. Its inner product with u_a is one. Since c_a^2 ||u_a||_G^2=c_a-1-epsilon*c_a*l_a, the three pairwise equations give

    c_1*c_2 <u_1,u_2>_G=(1+epsilon*(c_1*l_1+c_2*l_2-c_3*l_3))/2.

Consequently

    r_eff(i,j)=1/3-epsilon*(12e-kl)/9,
    G_ij=x-r_eff(i,j)/2.

Let the other hidden neighbors of i,j be u,w, with conductances h_i',h_j'. Eliminating the independent A gives

    D_i D_j G_ij=9g_z+3h_i'G_zu+3h_j'G_zw+h_i'h_j'G_uw.

This determines G_uw if kl is known, or lower/upper affine bounds if h(3,d-1)<=kl<=6. It is valid even if u=w. Exact constraints compare all such bounds, including the previous known entries, 0 and diagonal upper bounds. The row identity after eliminating A is sum_z b_z G_wz=1, with b_z=sum_{i incident to z} c*h_r/D_i; all terms are nonnegative. For a partial component, contributions from the remaining six-e_J boundary vertices are at most (6-e_J)*c*g_w, since G_wz<=g_w and their total ground-vector weight is at most c each. Use these row bounds without assuming the omitted components independent in H.

## 3. Exact shorting and second-level Schur cap

Retain a connected component of J with e_J edges and its hidden vertices and A-vertices. Specify every direct hidden-hidden bundle within it. Short every other hidden vertex into one common vertex q (including hidden vertices of the other J-components), and replace conductances of residual stubs at z by their upper bound h_r. All A outside the retained component have both internal neighbors in q; each gives a series ground conductance <=beta=6c/(c+6). Replacing all by beta increases response. Let s_z=rem_z*h_r, S0=sum s_z+(6-e_J)*beta. After eliminating A and q, the shorted matrix on retained Z is

    Mshort = diag(a_z*h_r) - sum_{i=zw in J}(h_r e_z+h_s e_w)(...)^T/D_i
             + L_direct + diag(s) - s*s^T/S0,

where the final quotient is absent when S0=0. The matrix is positive definite because the retained A conductances to ground are positive. Recover its hidden inverse V and all retained A rows via the Schur inverse formula (the A-A block includes delta_ij/D_i). Shorting and increasing conductances give an upper bound in Dirichlet-energy/PSD order on the true retained response, so the resulting inverse is a lower bound for the true Green principal block. Require the difference to be PSD: diagonal and +/- pair contrasts, all known 2-by-2 principal minors, and seven small integral triple-vector tests per J-edge. Unknown pair entries also have the cubic affine bounds, so compare those bounds with the necessary +/- contrasts. A quadratic 2-by-2 determinant is maximized on the closed interval by checking both endpoints and the stationary point if the quadratic is concave. If the entire branch is exposed, the inverse and length count must instead agree exactly with the prescribed data. A partial connected component with no residual stubs would disconnect S from the other components, so is impossible.

For efficient traversal of incomplete direct-pair choices, route both possible endpoints of as-yet-undecided bundles to q with doubled conductances: k*(V_z-V_w)^2 <=2k*(V_z-V_q)^2+2k*(V_w-V_q)^2. For all other stubs use the ordinary upper conductance. This is again an upper Dirichlet energy even before completion. A floating inverse only proposes integer test vectors w for the exact inequality (u^T Mshort^-1 u)*(w^T Mshort w)>=(u^T w)^2. A hidden diagonal is strictly less than g_z(0); an A diagonal strictly less than x(0). Rational cross comparisons certify rejection. **No approximate numerical comparison discards a candidate.** Every surviving complete direct assignment then undergoes exact rational inverse and all gates above.

A further cap is essential for the disconnected J profiles. Ground all A in the hidden network. For a neighbor w of z, let full degree s, a_w its A incidences, k multiplicity of the z-w bundle. Eliminate hidden vertices other than z,w. The effective grounded diagonal at w is at most

    D_wcap=a_w*h_s+k*h(r,s)+(s-a_w-k)*max_{3<=u<d} f(s,u),

where f(s,u)=h(s,u)-h(s,u)^2/(u*h_u), as before. Indeed the inverse of the eliminated block is entrywise nonnegative and each diagonal >= reciprocal of its original diagonal, which is at most u*h_u; omitting cross terms only decreases the subtraction, and bundle multiplicity squares are at least their multiplicity. Retaining z as a grounded voltage, the inverse diagonal for w is at least 1/D_wcap. Thus its bundle contributes at most k*(h(r,s)-k*h(r,s)^2/D_wcap) to the effective hidden diagonal at z after all other hidden vertices are eliminated. For a complete J, any deeper w has a_w=0, irrespective of its unknown full degree. At an incomplete direct-choice node, keep the exact contributions of fixed bundles; allow every undecided neighbor its largest per-incidence cap among remaining multiplicities and its maximum available stub capacity, and add rem_z copies of the maximum deeper per-incidence cap. Sum the rem_z largest candidate caps to get a valid (possibly loose) upper diagonal D_zcap after also including a_z*h_r. The contribution at an incident A-edge is at most h_r-h_r^2/D_zcap. As in the previous first-level Schur bound, drop only nonnegative inverse cross terms in the subtraction. Require the sum of the two A contributions strictly greater than 5/(6*(1-R)-1). This sharper necessary bound is independent of labels and epsilon. It is applied only once the full J has been assembled.

## 4. Exhaustive finite coverage and outputs

The [replay directory](../sims/q1_six_low83/) contains four small Python modules. six_typed.py enumerates all connected loopless incidence multigraphs with e=1..6 edges: nonincreasing positive degree sequence of sum 2e, at most e+1 vertices, row-by-row symmetric nonnegative integer adjacency matrix, connectivity, canonical form under degree-class permutations. This produces respectively 1,2,5,12,33,103 uncolored connected shapes. The type enumeration gives every allowed uniform or bipartite type assignment; only actual colored isomorphisms are deduplicated. Each typed component independently undergoes local direct-multiplicity and label enumeration and necessary gates, storing the epsilon interval. Direct choices are zero or an allowable bundle up to both residual degrees. The structural search prunes only with the rational-certified shorting or Schur caps. It retains all possible labels of surviving multiplicity patterns. combine_gate.py builds all multisets of surviving components whose edge counts sum to six, with nonempty positive interval intersection. Then six_fast.py re-enumerates all cross-component direct bundles, preserving internal choices, and tests the full first hidden layer. This enumerates every possible first-layer graph; no deeper vertices are enumerated or bounded in number. All tests are necessary conditions. If a realization existed, its components, label and multiplicity choices, and epsilon would survive every stage.

Run in an empty scratch copy of the replay directory (writes scratch pickle files; no preexisting data required):
    
    OPENBLAS_NUM_THREADS=1 python3 six_fast.py

Or pass individual degrees 12,13,14,15. Requires Python 3 and NumPy (the latter only for optional witness proposal). Exact rationals are fractions.Fraction, not floats. The final script asserts zero full survivors. In a clean independent rerun of the final byte-identical sources, the counts (typed, initial affine pass, labeled structural leaves, local survivors) were:

    d  e       counts
    12 1       5 5 5 5
    12 2       46 27 32 8
    12 3       47 30 74 23
    12 4       123 58 312 53
    12 5       135 52 591 3
    12 6       478 77 659 0
    13 1       3 3 3 3
    13 2       33 17 16 1
    13 3       19 10 36 14
    13 4       73 28 173 1
    13 5       48 15 328 1
    13 6       217 16 131 0
    14 1       0 0 0 0
    14 2       13 6 4 0
    14 3       12 5 22 0
    14 4       31 13 79 1
    14 5       33 5 32 0
    14 6       97 10 96 0
    15 1       0 0 0 0
    15 2       9 4 4 0
    15 3       11 3 9 0
    15 4       20 9 23 0
    15 5       31 5 26 0
    15 6       74 7 24 0

Global counts (component combinations, full initial affine pass, labeled cross-bundle leaves, global survivors):

    d=12   3421   3420   11947   0
    d=13    275    275       0   0
    d=14      0      0       0   0
    d=15      0      0       0   0

The final locally replayed blob hashes match the stored sources:

    six_typed.py    2659e805e7c66ff0cd39c6809b51a43c801a16f0
    six_gate.py     a6070acbecb60832ac827e4c73557b828b48ce25
    six_fast.py     a8f210a04c5fd1b44bf6f308e55096289d2ae5d8
    combine_gate.py 586400b3cee3465baf16427010ec706ef1882572

Thus all remaining d=12..15 are excluded. In combination with the high-degree theorem and A32's direct-A matching exclusion, **no six-spoke nonmajority branch has an all-cubic boundary.** The high-degree companion has fifteen ordinary kernel-checked Lean arithmetic declarations; the lower-degree graph argument and exact rational Python enumeration here are not formalized end-to-end in Lean. In particular do not promote the low certificate solely on the high certificate's Lean status. Independent proof/coverage review and scoped novelty review remain pending. The original Q1 priority HOLD is unchanged; mixed-degree t=6 and larger t remain open.
