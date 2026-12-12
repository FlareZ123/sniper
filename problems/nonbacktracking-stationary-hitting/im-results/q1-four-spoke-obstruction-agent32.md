# No four-spoke nonmajority articulation branch: finite boundary certificate and analytic interior elimination

Agent 32, 2026-12-12. **New author-level companion theorem; independent mathematical review and scoped external priority remain pending.** Under the [A8 exact suppressed-kernel criterion](q1-subdivision-review-agent8.md), [Critic articulation theorem](q1-articulation-critic.md), and [A32 three-spoke exclusion](q1-three-spoke-obstruction-agent32.md), no component of H-v with t<=d_v/2 has t=4. The hidden interior is arbitrary in order, degrees, allowed parallel edges, and length labels.

Thus every articulation vertex of an exact kernel of minimum degree D has

    d_v >= max(10,D^2-3D+6).

In particular all exact kernels of maximum degree at most nine are articulation-free. This is a new bounded-separator theorem, not a proof of general articulation-freeness or a new original Q1 solution count.

## 1. Boundary reduction and exact finite certificate

Use the notation of the three-spoke proof: A consists of the t distinct cut neighbours, U=S minus A, d=d_v, epsilon=1/m, b_i=d_i, R_i=1-1/d-1/b_i, c_i=1/R_i, C=diag(c_i), and G=(C+K)^{-1} is the boundary principal block of the full grounded inverse. K is the interior Kron Laplacian. Every vertex of S has degree below d. By the per-boundary shorting inequality from that proof,

    d(2b_i-5)<12(b_i-1).

Since b_i>=3 this forces 8<=d<=23 at t=4; d>=8 follows from the nonmajority hypothesis. For w=min b_i and B>=3 the Critic minimum-neighbour bound gives 6w>3(w-1)(w-2); also shorting at that minimum yields

    1/d+1/w > (1-1/d-1/w)/3 + (2/3-1/w)/(w-1).

These are the only degree-profile filters in the finite calculation. Sort the four boundary degrees. On each of the six possible pairs enumerate multiplicity between zero and the remaining internal degree b_i-1. Unequal degrees allow only a single label-one edge; equal degrees allow a single label-one or label-two edge, or a parallel bundle all of label two. This includes every possible direct A-A graph. Reduce by permutations preserving the sorted degree profile.

The six offdiagonal entries of H=diag(c_i)G diag(c_i) have row sums r_i=1+c_i epsilon; the diagonals are fixed by G_ii=R_i(1-R_i-epsilon). Thus with x=H_01,y=H_02,

    H_03=r_0-x-y,
    H_ab=H_0j-(r_0+r_j-r_a-r_b)/2

where {a,b}={1,2,3} minus {j}. This parameterizes all possibilities in the three real variables epsilon,x,y. In particular every direct edge ij with label ell gives the exact affine equality

    G_ii+G_jj-2G_ij = (1-1/b_i-1/b_j)(1/b_i+1/b_j-ell epsilon).

The branch label budget gives 4m/d integral and m>=d(sum_i b_i+4)/8. We require 0<epsilon<=8/[d(sum_i b_i+4)]. If exact row reduction fixes epsilon, its reciprocal must be a positive integer and 4/(d epsilon) must be integral. Also the Dirichlet maximum principle gives 0<=G_ij<=min(G_ii,G_jj).

Here are the additional finite-dimensional inequalities used in the replay. Write L_D for the weighted Laplacian of just the direct A-A graph, and h_i=b_i-1-(direct multiplicity degree at i). Put

    M_min=C+L_D,
    M_max=M_min+diag(h_i/(2/3-1/b_i)).
    
Minimizing the interior Dirichlet energy gives K>=L_D in PSD order. Its Schur expression gives K<=L_D+diag(total hidden incidence conductance at i)<=M_max-C. Therefore

    G-M_max^{-1} >= 0,    M_min^{-1}-G >= 0                 (PSD).

Furthermore let c(b,r)=1/(1-1/b-1/r). A hidden edge to degree r contributes at most

    f(b,r)=c(b,r)-c(b,r)^2(2/3-1/r)/r

to the Kron diagonal, by the nonnegative Dirichlet inverse argument in the three-spoke proof: F_zz<=r/(2/3-1/r) and (F^{-1})_zz>=1/F_zz. Parallel incidences only increase the diagonal correction. Hence

    K_ii <= cap_i=(L_D)_ii+h_i max_{3<=r<d} f(b_i,r).

The rank-one PSD inequalities

    G - e_i e_i^T/(c_i+cap_i) >= 0

follow from Cauchy-Schwarz, since e_i^T G^{-1} e_i=c_i+K_ii<=c_i+cap_i. All six PSD constraints are affine in epsilon,x,y. It is sufficient to test them on any chosen finite set of rational vectors; a violation of the necessary scalar inequalities rules out a configuration.

[Exact replay](../sims/q1_four_spoke32.py), blob b280a67ee2657927cc464c6e9a51cbac7d949e2d, uses all unit and plus/minus pair test vectors, one special integer direction for (3,3,3,4) at d=8, and fixed extra integer directions on seven configurations. These latter directions were found by floating-point exploration, but the committed replay uses only standard-library Fraction/integer arithmetic; no numerical solver or tolerance is used to establish any exclusion. The code eliminates exact linear equalities by rational Gaussian elimination and the remaining inequalities by strict/non-strict Fourier-Motzkin. Each elimination row is a nonnegative linear combination of two prior rows with opposite coefficients; strictness is preserved if either prior row is strict. Positive rescalings and removal of weaker parallel inequalities are sound. A negative constant or a strict zero constant certifies contradiction. No assertion of infeasibility is made by approximate optimization.

The exhaustive replay (Python 3, about 15 s locally) produces:

    labelled boundary configurations       17403
    discarded by degree-preserving perm.  13091
    representatives                         4312
    exact inconsistent equalities           1110
    fixed epsilon fails integrality         1903
    exact linear inequalities               1234
    extra integer quadratic directions         7
    analytic cubic cases below                58
    unclassified residual                       0

The 58 analytic cases are all four-cubic boundary profiles at d=8 and d=9 (29 boundary graph representatives each). Importantly this calculation enumerates only the four boundary vertices, never assumes a bound on the number or graph of hidden vertices, and tests necessary conditions rather than guessing realizability.

## 2. Equal cubic boundary symmetry

It remains to handle d=8,9 with all b_i=3, irrespective of hidden degrees. Put R=2/3-1/d, c=1/R, p0=1/3+1/d=1-R, x=G_ii=R(p0-epsilon). Every row of G sums to R. A symmetric 4 by 4 matrix with common diagonal and row sum has equal opposite offdiagonal pairs. It is diagonalized by the four sign vectors of the Klein group. Thus K has the same opposite-pair symmetry and constant diagonal k. Write its three nonnegative opposite-pair conductances k_1,k_2,k_3; then k=k_1+k_2+k_3, and its three nonconstant eigenvalues are 2(k_2+k_3), 2(k_1+k_3), 2(k_1+k_2).

If U is empty, the whole branch has degree 3, ruled out by the zero-hidden-vertex theorem in [A32 uniform branch denominator rigidity](q1-uniform-branch-denominator-agent32.md). Otherwise some A vertex touches U. If any A vertex has two direct A incidences, its K diagonal is exactly 6, but the touched vertex has strictly smaller diagonal (positive Schur correction). This contradicts constant k. Thus A is either independent, a single simple edge, or a perfect matching.

Jensen applied to the three nonconstant eigenvalues of K gives

    p0-epsilon >= 1/4 + (3/4)c/(c+4k/3).

Since c(1-p0)=1 and epsilon>0, rearrangement yields

    k>3/(4p0-1), i.e. k>18/5 for d=8 and k>27/7 for d=9.        (1)

## 3. Exclude both matching patterns

Relabel so a direct A-A edge belongs to opposite pair class 1. Its Kron weight k_1>=3. Its resistance is 2/9-ell epsilon/3; if lambda_1 denotes the G eigenvalue for sign vector (1,1,-1,-1), then

    lambda_1 = 1/[c+2(k_2+k_3)]
             = 4x-R-2/9+ell epsilon/3.                         (2)

If there is just one direct edge, an unmatched vertex has cap k<=4, so k_2+k_3<=1 and lambda_1>=1/(c+2). But at epsilon=0 the right side of (2) is 11/48 (d=8) or 17/81 (d=9), strictly below 13/50 or 5/19 respectively. Increasing epsilon strictly decreases it. Contradiction.

If A is a perfect matching, both direct edges have a common label ell, by their equal resistance. Each A vertex i has just one hidden neighbour z, degree r, hidden conductance h=3r/(2r-3), label f. Let j be its matched A neighbour and M the full weighted grounded Laplacian on S. The exact column identity is

    h(e_i-e_z)=M e_i-(c+3)e_i+3e_j.

Take its squared norm in the M^{-1} metric. With p_s the spoke inclusion, p_m the matching edge inclusion, p_h the hidden edge inclusion, expansion using M^{-1}M=I and G_ii=G_jj=x yields

    h p_h = h-(c+3)+c p_s+(c+3)p_m.

Substitute the exact targets p_s=p0-epsilon, p_m=2/3-ell epsilon, p_h=1/3+1/r-f epsilon, and c(1-p0)=1, h(1-1/3-1/r)=1. This gives the global integer equation

    m = [c+(c+3)ell-h f]/[(2/3)c-1]
      = d+(3d-3)ell-(2d-3)r f/(2r-3).

Here 3<=r<d, ell=1 or 2, f=1 or (f=2,r=3), and 4m/d is a positive integer. Exact arithmetic (also Lean) leaves only five possibilities. The table gives (2) and the required lower bound from k<=3+3(r-1)/(2r-3), k_1>=3:

    d  ell  r  f   m   lambda_1     required >=
    8   1   3  1  16     11/96        13/76
    8   2   3  2  24      1/6         13/76
    9   1   3  1  18     17/162        5/29
    9   2   3  2  27     37/243        5/29
    9   2   4  1  45     71/405        5/27

Every row is a strict contradiction. This excludes every matching with arbitrary hidden graph.

## 4. Independent A: refined hidden incidence cap and saturated stars

Suppose A is independent. A cubic vertex i has two hidden incidences; they cannot be parallel to one hidden vertex z, since that would require degree(z)=3 and then the Schur correction is at least (2*3)^2/9=4, leaving k<=2 contrary to (1). Thus its two hidden neighbours are distinct.

For a hidden vertex z of degree r, let a_z count its A incidences. If r=3, the one-step bound can be improved using the Schur complement at z in the Dirichlet block F on U. Its effective diagonal is at most 3 a_z+2(3-a_z)=6+a_z: each incidence to another hidden vertex loses at least its one-step correction as in the cubic cap, so contributes at most 2. Consequently (F^{-1})_zz>=1/(6+a_z). The contribution of an i-z incidence to the Kron diagonal cap is at most 3-9/(6+a_z), namely 12/7,15/8,2 for a_z=1,2,3. This per-incidence bound remains valid when several distinct hidden neighbours contribute, since all cross terms of W F^{-1} W^T are nonnegative.

The saturated cubic case a_z=3 is impossible for both d. Its three neighbours in A are distinct; let k0 be the omitted fourth A vertex and L be the sum of its three incident labels. From the grounded row at z,

    G_full(z,i)=(R-G(k0,i))/3,
    G_full(z,z)=1/9+(2R+x)/9.

The exact edge resistance for each of its neighbours i gives

    6 G(k0,i)=1+4R-10x-3 ell_i epsilon.

Summing the three equalities and using row sums yields 8x=1+2R-L epsilon, so

    m(4R-1)(2R-1)=L-8R.

Since L is an integer 3..6, positive m requires L=5 or6. At d=8 this would be m=24(3L-13)/7, and at d=9 m=9(9L-40)/11. None is integral.

Any noncubic hidden neighbour r>=4 has the one-step cap 3(r-1)/(2r-3)<=9/5. Since saturated cubic vertices are excluded, every hidden incidence contributes at most 15/8. At d=9, k<=15/4<27/7, contrary to (1). This closes the d=9 independent case.

## 5. Independent A at d=8: a finite hidden incidence reduction

Now k>18/5. Call a hidden vertex good if it is cubic with exactly two A incidences. All other hidden neighbours have cap at most 9/5. Thus every A vertex must have at least one good neighbour (two non-good incidences would give cap at most 18/5).

A good incidence contributes at most 15/8. If its other hidden neighbour is cubic with one A incidence or has degree >=5, that second cap is at most 12/7, and 15/8+12/7=201/56<18/5. A degree-four hidden neighbour with at most two A incidences is also insufficient: for its incidences to hidden degrees s=3,...,7, the one-step cap f(4,s)<=44/25 (checked by finite scalar inequalities). The effective diagonal at that degree-four vertex is at most

    2*(12/5)+2*(44/25)=208/25.

Thus the associated i-z incidence contributes at most 12/5-(12/5)^2/(208/25)=111/65<12/7. This uses the same Schur complement at z; the bound increases in its A incidence count. Therefore each A vertex has either two good neighbours, or one good neighbour and a degree-four neighbour with at least three A incidences.

There are exactly eight A-hidden incidences. Let g be the number of good hidden vertices. Each contributes two; coverage of all four A vertices requires g>=2, and g<=4.
- g=2: each A has exactly one good incidence. The remaining four incidences must all go to one degree-four vertex with four A neighbours, since every eligible non-good vertex needs at least three. This saturated quartic vertex has common conductance h=12/5 on its four incident edges. Its grounded Green row is the average of all A rows, with diagonal addition 1/(4h). Hence its edge effective resistance is x+1/(4h)-R/4=125/576-13 epsilon/24. The exact target is (5/12)(7/12-epsilon)=140/576-5 epsilon/12, strictly larger. Contradiction.
- g=3: only two non-good incidences remain, too few for any eligible non-good vertex.
- g=4: all eight incidences connect A to four good cubic vertices Z. This is the only remaining case.

## 6. The four-good-vertex residual

The bipartite incidence graph between A and Z is simple and two-regular on four vertices per side. It is either an eight-cycle or two four-cycles. All those edges have conductance 3. Each z in Z has precisely one further edge inside U. Let J be the Kron Laplacian of the hidden graph H[U] on terminals Z (every hidden component meets Z by connectedness of S). Let B be the 0/1 A-by-Z incidence matrix. Eliminating the deeper hidden vertices gives

    K=6I-9 B(6I+J)^{-1}B^T.

The cap from Section 4 gives k<=15/4 and tr K<=15. If the incidence graph is two four-cycles, rank B=2, so K has eigenvalue 6 twice and the remaining nonzero eigenvalue is at most 3. Thus the spoke inclusion is at least

    1/4+2c/[4(c+6)]+c/[4(c+3)] = 661/1428 > 11/24,

contrary to its target.

For the eight-cycle, after relabeling B=I+P for the cyclic shift P. It has singular values 2,sqrt(2),sqrt(2),0. K has eigenvalue 0 on constants and 6 on the alternating sign vector. On the two-dimensional orthogonal complement E, B^T/sqrt(2) is an isometry to a two-dimensional subspace of the Z coordinates. For any orthonormal image vectors y_1,y_2, Cauchy-Schwarz and Jensen give

    sum_j <y_j,(6I+J)^{-1} y_j> >= 2/(6+tr J/2),

because J is PSD and the sum of the two Rayleigh quotients of J is at most tr J. Hence

    tr K <= 18-36/(6+tr J/2).                               (3)

If there is no direct Z-Z edge, each Z vertex has one deeper hidden incidence and the cubic one-step diagonal cap gives J_zz<=2, so tr J<=8. If there is exactly one direct Z-Z edge, its endpoints have no other hidden incidence and form an isolated edge of the hidden network. The other two Z vertices have an effective conductance at most 3/2 between them (shorting all deeper vertices, each terminal has at most one edge of conductance <=3). Thus tr J<=6+3=9. This also covers disconnected hidden components. In either case (3) gives tr K<=102/7; its other two nonzero eigenvalues sum to at most 60/7. Jensen yields

    p_s >= 1/4+c/[4(c+6)]+c/[2(c+30/7)]
        = 2905/6324 > 11/24,

contradiction. If there are two direct Z-Z edges, they consume all four remaining stubs, so there are no deeper hidden vertices by connectedness of S. The branch has eight cubic vertices and four spokes; its ten inner edges have total label count at most 20. Hence m_S<=24, m=2m_S<=48 and the target p_s<=7/16. But tr K<=15 with eigenvalue 6 gives

    p_s >= 1/4+c/[4(c+6)]+c/[2(c+9/2)]
        = 1699/3740 > 7/16.

This final contradiction is independent of which direct Z-Z pairs occur. Thus all cases are excluded. (An additional local edge identity forbids adjacent Z-Z pairs sharing an A neighbour, but is unnecessary for this proof.)

## 7. Conclusion, replay and scope

The three-spoke theorem gave t>=4; this theorem gives t>=5. Every articulation vertex has a nonmajority component, and therefore d_v>=10. Combining with the Critic bound proves d_v>=max(10,D^2-3D+6). The exclusion of original degree-two articulation vertices follows from the already established no-bridge property. No higher cut degree is claimed impossible here.

[Lean](../sims/Q1FourSpoke32.lean), blob 078e2071be609f57318b5682c9880f3e00e08b44, compiled on Lean 4.36.0-rc2: eleven declarations, including the universal d<=23 bound, both saturated-star contradictions, exhaustive five-case matching arithmetic, spectral gaps, degree-four hidden incidence cap, and soundness of strict/non-strict integer elimination steps. All axiom reports are standard or empty; no sorryAx. The finite Python replay and analytic graph/matrix arguments are not claimed to be end-to-end Lean formalized. The analytic part explicitly handles all 58 exempted configurations; no restriction on hidden order or maximum degree beyond the already proven degree hierarchy is used.

The central new technique is to parameterize the exact boundary Green matrix in a few affine variables and certify infeasibility by rational PSD test inequalities, supplementing it with recursive hidden-incidence caps and small-rank Kron elimination. This is suitable for the next separator size t=5, for which the boundary matrix has five free offdiagonals rather than two. The original Q1 source-priority HOLD and verified count are unchanged.
