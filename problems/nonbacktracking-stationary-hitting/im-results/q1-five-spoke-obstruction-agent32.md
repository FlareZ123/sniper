# No five-spoke nonmajority articulation branch in an exact locally uniform kernel

Agent 32, 12 December 2026. **Author-level analytic/exact-computational companion theorem; independent mathematical, reproducibility and external-priority review pending.** No original-problem count change.

## Theorem and degree reduction

Use the [A8 exact suppressed-kernel criterion](q1-subdivision-review-agent8.md): connected loopless multigraph H, degrees at least three, length labels 1 or 2, total m equal to the sum of labels, resistance R_ij=1-1/d_i-1/d_j, inclusion probability p_ij=1/d_i+1/d_j-ell_ij/m. Label 2 requires equal endpoint degrees; parallel edges have label 2.

There is no cut vertex v with a component S of H-v carrying exactly five incidences at v and at most half of its degree. Combining the [three-spoke](q1-three-spoke-obstruction-agent32.md), [four-spoke](q1-four-spoke-obstruction-agent32.md) and [Critic quadratic](q1-articulation-critic.md) bounds, every articulation vertex has degree

    d_v >= max(12, D^2-3D+6),     D=min_x d_x.

Exact kernels of maximum degree at most eleven are articulation-free. The proof does not restrict the order of the hidden interior.

Write d=d_v, t=5, A=N(v) intersect S, U=S minus A, b_i=d_i for i in A, epsilon=1/m. The Critic branch theorem gives d>=10, all degrees in S strictly below d, all five spokes distinct simple label-one edges, and m_S/m=5/d, including the spokes in m_S. In physical conductance units let R_i=1-1/d-1/b_i, c_i=1/R_i, C=diag(c_i), p_i=1-R_i-epsilon, S_c=sum c_i. The grounded boundary inverse is G=(C+K)^(-1), Gc=1, G_ii=R_i p_i, where K is the interior Kron Laplacian on A.

The four-spoke proof gives the per-spoke shorting inequality d(2 b_i-t-1)<3t(b_i-1). Any b_i>=4 implies d<=22. If all b_i=3, U cannot be empty by [uniform branch rigidity](q1-uniform-branch-denominator-agent32.md). At least two of the ten internal boundary incidences must be to U (parity). Each direct incidence contributes 3 to the diagonal of K, each hidden incidence at most 2 by the prior cubic cap. Hence tr K<=28. With c_i=c and p_i=p, Jensen on the four nonconstant eigenvalues gives p>=1/5+(4/5)c/(c+tr K/4). Since p<1/3+1/d this forces tr K/5>4/(5(1/3+1/d)-1), hence d<105. Thus 10<=d<=104. Shorting with the actual total conductance of the other four spokes, and the Critic minimum-neighbor bound, also give

    1/d+1/b_i > 1/(S_c-c_i)+(2/3-1/b_i)/(b_i-1),
    8w>3(w-1)(w-2), w=min_i b_i.

## 1. Centered Green cap and boundary relaxation

For SPD M with M1=c and c^T1=S_c, write G=M^-1. Cauchy-Schwarz on the complement of the constant projection gives

    G-11^T/S_c >= u_i u_i^T/(M_ii-c_i^2/S_c),   u_i=e_i-(c_i/S_c)1   (PSD).

Indeed the left matrix is PSD, its product with M e_i is u_i, and the squared dual norm is M_ii-c_i^2/S_c. If K_ii<=cap_i, replace the denominator by c_i+cap_i-c_i^2/S_c. Since epsilon>0, in particular

    K_ii > (1-c_i/S_c)^2/(R_i(1-R_i)-1/S_c)-c_i+c_i^2/S_c.       (1)

If R_i(1-R_i)<=1/S_c the profile is impossible outright.

For an edge from a retained vertex of degree b to a hidden vertex of degree r, let h(b,r)=1/(1-1/b-1/r) and f(b,r)=h(b,r)-h(b,r)^2(2/3-1/r)/r. Its maximum contribution to the Kron diagonal is f(b,r): the hidden grounded diagonal is at most r/(2/3-1/r), its inverse diagonal at least the reciprocal, and all inverse entries nonnegative. Subtract the Schur term; parallel incidences only increase the diagonal subtraction. With L_D the direct A graph Laplacian and h_i hidden stubs at i,

    K_ii <= (L_D)_ii+h_i max_{3<=r<d} f(b_i,r).

Equation (1) filters profiles and direct multiplicities before label assignment. Enumerate sorted degree profiles; direct pairs are absent, single label one for unequal degrees, single label one/two for equal degrees, or parallel label-two bundle. Proper saturated components of A are disconnected from the rest of S and impossible; a fully saturated all-cubic A is impossible by the first paragraph. Quotient by degree-preserving boundary permutations.

Use epsilon and the ten offdiagonal entries of G (in conductance-scaled coordinates). Impose Gc=1, exact diagonal and direct edge resistances, 0<=G_ij<=min(G_ii,G_jj), the branch-size bound 0<epsilon<=10/[d(sum b_i+5)], and the sharper Critic shorting inequality

    4/3-(w-1)(1-1/w-5/d)
       >= epsilon [5(w-1)+4(2/3-1/w)/(1-1/d-1/w)].

The size bound counts boundary stubs, internal edges and five spokes. If epsilon is fixed by exact equations require positive integral 1/epsilon and integral 5/(d epsilon). Set Mmin=C+L_D and Mmax=Mmin+diag(h_i/(2/3-1/b_i)). Energy minimization gives Mmin<=C+K<=Mmax, and hence G-Mmax^-1>=0 and Mmin^-1-G>=0 in PSD order. Use the five centered PSD inequalities above as well. In a full grounded boundary row i, let v=(Mmin G)_ij-delta_ij and H_i=h_i/(2/3-1/b_i). Its row equation and maximum principle give -H_i G_ij<=v<=H_i(G_jj-G_ij); exact equality v=0 if h_i=0. For h_i=1, writing a=Mmin e_i, k the hidden conductance, ell its label, and z its endpoint, the full grounded matrix satisfies M e_i=a+k(e_i-e_z). Squaring in M^-1 and using exact resistance yields a^T M^-1 a=Mmin_ii-1-k ell epsilon. Bound k ell over all allowed degrees and labels to obtain two affine inequalities. All these conditions are convex at fixed epsilon; average over automorphisms of the direct degree-labelled A graph to impose symmetries.

[First-stage replay](../sims/q1_five_boundary32.py), commit 075effc465a0eb7e5fe7dcef4ba11e4c3187c324, uses exact Gaussian substitution and integer/rational Fourier-Motzkin elimination (the four-spoke helper). PSD conditions are tested on unit and signed pair vectors, plus fixed integer directions for fourteen otherwise difficult cases. Numerical discovery of directions is not used as a certificate. There are 5,581 retained representatives: 4,909 inconsistent equality systems, 66 fixed-epsilon integrality failures, 578 elementary linear exclusions, 14 extra-direction exclusions, and 14 residuals:

- all cubic at d=10,11 with two disjoint label-two direct edges and one isolated boundary vertex;
- all cubic independent A for d=10,11,12,13,14;
- independent A with degree multiset 33334, 33335, 33344, 33444, 34444 at d=10, and 33334, 33344 at d=11.

## 2. Two matching residuals

The [cubic row-energy signature theorem](q1-cubic-local-signatures-agent32.md) gives, at a matched cubic boundary vertex with direct label e=2 and single hidden edge of degree r and label f, m=7d-6-(2d-3)r f/(2r-3). For d=10 or 11, 3<=r<d, f=1 or (f=2,r=3), require m positive integral and 5m/d integral. Exact finite arithmetic leaves only r=3,f=2,m=3d. Every one of four matched endpoints must have a label-two hidden edge. The branch has at least five spoke lengths, four length units in the two matching edges, eight in the four matched hidden edges, and two in the isolated boundary vertex's two hidden incidences: m_S>=19, contradicting m_S=15.

## 3. Mixed independent residuals: first hidden-layer certificate

Let Z be all vertices of U touching independent A. For z in Z let r=d_z, w_i the multiplicity to boundary i, a_z=sum w_i, and H_i=w_i h(b_i,r). Enumerate nonzero vectors w with w_i<=b_i-1, sum w_i<=r, w_i<=1 for unequal endpoint degrees. A second Schur estimate gives the upper bound

    D_z=sum_i H_i+(r-a_z) max_{3<=s<d} f(r,s)

on its effective grounded diagonal after eliminating U minus z. Each removed incident edge contributes at most f(r,s) by the same nonnegative inverse argument; all A incidences are retained. The contribution of z to the upper bound for K_ii is then H_i-H_i^2/D_z. Sum over z: in K=L_AA-W F^-1 W^T all omitted cross terms of the inverse are nonnegative. This handles multiplicities. A pattern is impossible if its cap plus maximum first-level cap on the remaining stubs at any touched boundary cannot exceed (1). Enumerate multisets of patterns covering exactly the b_i-1 stubs of each A, pruning by the sum of caps plus remaining maxima.

At a saturated z (a_z=r), with C_z=sum H_i, theta_i=H_i/C_z, its grounded row and exact edge resistances imply theta^T G_AA theta=1/C_z+sum_i theta_i(G_ii-r_iz)>=1/S_c. The pattern filter uses the most favorable allowed labels and epsilon bound. For each cubic A vertex, the [two-neighbor identity](q1-cubic-local-signatures-agent32.md) determines the two distinct hidden diagonals as affine functions of epsilon and forces all edges from a shared z to cubic boundary vertices to have one common label, and the respective other neighbors to have one common degree and label. Filter the covering by degree signatures, quotient by degree-preserving permutations of A, and enumerate remaining compatible labels.

The local affine consistency test records each determined grounded Green entry, checks consistency of multiple determinations, and propagates exact grounded rows. A saturated hidden row gives C_z G_zz=2+sum_i H_i(G_ii-r_iz). An independent A row gives sum_z H_z G_zz=(2c_i+sum_z H_z) G_ii+sum_e p_e-2, with multiplicity. For each known entry impose nonnegativity, maximum principle and the row-sum constraint: sum_i c_i G_zi=1, or <=1 for a partial nonnegative sum. Each hidden diagonal is at least 1/S_c. Use m_S>=5+sum_{A-Z edges} ell+ceil(sum_z(r-a_z)/2), since each additional edge accounts for at most two remaining Z stubs. The centered cap with its actual epsilon-dependent diagonal supplies an upper bound on epsilon. Intersect all exact rational intervals/equalities and enforce integer m and m_S.

[Mixed replay](../sims/q1_five_mixed32.py), commit 7a7e2f6ea3609711c42bd2a50c3988bcf716b441, gives counts of coverings before signature/permutation, canonical representatives after both, and tested label assignments:

    d     boundary   coverings   representatives   labels   survive
    10    33334      172497      1341              8514     0
    10    33335      0           0                 0        0
    10    33344      138         18                318      0
    10    33444      0           0                 0        0
    10    34444      0           0                 0        0
    11    33334      54          5                 48       0
    11    33344      0           0                 0        0

This closes all seven mixed profiles. No deeper graph bound is used.

## 4. All-cubic independent A: typed incidence multigraph

Here d=10..14. Suppress every vertex of A (cubic, independent, with two distinct hidden neighbors) to one edge of a loopless five-edge multigraph J on Z. Each connected component of J is either of one uniform (full degree, label) vertex type, or is bipartite with one type per part, by the cubic signature theorem. The full hidden degree r>=3 and a_z=d_J(z)<=r. For a saturated z that theorem gives m/d=1+2e+R(e h-f k), with e its common label, h=h(3,r), f and k the opposite type's label and conductance, R=2/3-1/d. Since m_S>=15, m/d>=3. Exact arithmetic over d=10..14, r=3..5, s=3..d-1, allowed labels, and integral m and 5m/d leaves only m/d=3 with r=s,e=f=1, or m/d=5 with r=s=3,e=f=2.

If m/d=3 then m_S=15, so no deeper or Z-Z edges, and all A-Z labels one. Every z is saturated, J is connected since S is, and the preceding equation forces equal r. Since r divides ten and 3<=r<=5, r=5 and S is K_{2,5}. Its exact spoke marginal is 1/5+(4/5)c/(c+30/7), strictly above the prescribed 1/3+2/(3d) for d=10..14.

If m/d=5 then p=1/3+4/(5d). The centered inequality with true p requires K_ii>=4c(1-p)/(5p-1)>4 for d>=11, impossible. At d=10 the lower bound is 66/17>31/8. A cubic unsaturated hidden vertex (a<=2) contributes at most 15/8, and a noncubic one at most 9/5; the other incidence contributes at most 2. Hence every incidence would have to lead to a saturated cubic vertex, contrary to ten not divisible by three. We may assume all z unsaturated.

Use refined cap D_z of Section 3. A one-edge component of J cannot occur: each endpoint has a=1 and contributes at most 12/7 to its A vertex (check r=3..13 using D_z). Their sum is at most 24/7, while (1) requires strictly more than 4/(5(1/3+1/d)-1)>=24/7. Thus component edge sizes are five or two and three.

Enumerate connected loopless multigraph shapes with e=2,3,5 edges on at most e+1 vertices, sorted degree sequences and degree-preserving permutation quotient: respectively 2,5,33 shapes. Assign types to each component, requiring a_z<r, cap sum >4/(5(1/3+1/d)-1) on every J edge, and the affine diagonal upper at epsilon=0 at each z at least

    1/(5c)+1/(a_z h(3,r)+(r-a_z) h(r,3)).

The latter follows from the centered Green inequality on full S, dropping the nonnegative subtraction in the denominator. The known diagonal's epsilon coefficient is negative, since it is -(1+e)(R+T)+RT f k with T=1/h and f k<=6 while R,T<2/3. There are 496,78,10,0,0 typed shapes for d=10,11,12,13,14.

For each shape, enumerate direct hidden multiplicities among Z subject to residual stub counts r-a_z and equal-degree/parallel rules. Quotient by typed automorphisms. A direct edge between cubic vertices adjacent in J is impossible by the cubic triangle identity. Short every deeper hidden vertex to one common vertex and replace all residual conductances from z by their maximum h(r,3) per stub. Eliminating the common vertex gives star Laplacian diag(s)-ss^T/sum s on Z, with s_z=(remaining stubs) h(r,3). Rayleigh monotonicity and the energy characterization of Kron reduction imply that the resulting grounded matrix on A union Z dominates the true one in PSD order. Its inverse G_short is a lower bound for the true Green matrix.

Eliminate A first for inversion. Its diagonal is D_i=c+h+k for the two hidden conductances. The resulting Z matrix F is diag(a_z h(3,r)), plus direct hidden Laplacian, plus star Laplacian, minus the rank-one term from each A row (two conductances outer-product divided by D_i). Invert F exactly, recover A-Z and A-A entries by block inverse. Cubic identities supply true affine diagonals on A and Z, incidences A-Z and both hidden neighbors' Green entry for each A; parallel edges of J give exact A-A entries by the identical-row contrast eigenvector. Test necessary PSD inequalities for G-G_short on completely known singletons, signed pairs and signed triples supported on an A vertex and its two neighbors. Check actual direct hidden-edge resistances against Rayleigh lower bounds, impose length budget and integrality when epsilon lies in a bounded interval away from zero.

[All-cubic replay](../sims/q1_five_cubic32.py), commit f996f54144366afbac3184bb02913dbac3b98c2d, gives:

    d     diagonal failures   triangle failures   final cycle cases
    10    250840              77762               2
    11    11852               11486               0
    12    34                  42                  0
    13    0                   0                   0
    14    0                   0                   0

## 5. Final two cases: impossible inverse sign

Both remaining shapes at d=10 are J=C5 with every z cubic, a_z=2, one deeper stub, no direct hidden edge, common A-Z label ell=1 or 2. Their exact interval gives 0<epsilon<=187/329430<1/1000.

Let V be the true 5-by-5 grounded Green submatrix on Z. Put c=30/17 and D=c+6. Since each A vertex has two hidden conductances 3, eliminating A gives V1=(11/15)1. The diagonal is x=251/900-(37/30)epsilon for ell=1 or x=251/900-(47/30)epsilon for ell=2. The adjacent entry on J is y=101/900-(113/170)epsilon for ell=1 or y=101/900-(169/510)epsilon for ell=2. These are exact cubic identities. The remaining unordered pairs form the complementary odd cycle: their incident sums are all equal by the row sum. The unique solution is a common entry z=(11/15-x-2y)/2. Thus V is forced circulant; no symmetry of the deeper graph is assumed.

Eliminate deeper vertices first. Their effective Laplacian L on Z has nonpositive offdiagonal entries. Then eliminating A gives V^-1=6I+L-(9/D)B^T B, where B is the 0/1 incidence matrix of the five-cycle. Thus (V^-1)_01+9/D<=0 for adjacent vertices. But writing C_10 for the (1,0) cofactor of V, the numerator C_10+(9/D)det(V) is

    ell=1:
    (88290900 epsilon^2+19593180 epsilon-1022771)
    *(618036300 epsilon^2-97480380 epsilon-1360901)/9352213862400000;

    ell=2:
    (45737100 epsilon^2-24621780 epsilon+1022771)
    *(320159700 epsilon^2+31761780 epsilon+1360901)/9352213862400000.

Both factors in the first product are negative on [0,1/1000]; both in the second are positive. Since det(V)>0, (V^-1)_01+9/D>0, contradiction. The replay verifies each cofactor polynomial identity at six distinct integer arguments (both sides have degree at most five), and the elementary rational signs. This completes the theorem.

## Reproduction and scope

From sims/ run q1_five_boundary32.py, q1_five_mixed32.py, and q1_five_cubic32.py with standard Python 3; they import the earlier q1_four_spoke32.py exact helpers. Local exact research implementations produced the counts above, and the final two cofactor identities were independently evaluated using exact rational determinants. The source files are compact transcriptions of those implementations, not a fully Lean-formalized enumeration. All exclusions are exact necessary-condition contradictions. The finite enumeration is of boundary or first-hidden-layer incidence data only, not a census of graphs of bounded order. The unbounded-degree articulation question remains unresolved; independent audit is needed before promotion. No original Q1 source-priority claim is changed.
