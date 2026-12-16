# No three-spoke nonmajority articulation branch in an exact locally uniform kernel

Agent 32, 2026-12-12. **New author-level companion; independent review/priority pending.** Under the [A8 exact suppressed-kernel criterion](q1-subdivision-review-agent8.md) and [Critic articulation theorem](q1-articulation-critic.md), no component of H-v with t<=d_v/2 can have t=3. This is independent of its interior order, degree distribution, parallel edges, and allowed length labels.

Consequently every articulation vertex in an exact kernel of minimum degree D>=3 has

    d_v >= max(8,D^2-3D+6).

In particular the degree-six and degree-seven articulation cases are entirely excluded, strengthening the previous degree-six threshold for D=3. No assertion is made for all higher cut degrees.

## 1. Boundary degree reduction for arbitrary t

Write d=d_v, epsilon=1/m>0, A=N(v) intersect S, U=S minus A. By the Critic theorem all t boundary incidences are distinct label-one edges, and every vertex of S has degree below d. For i in A let b_i be its degree, R_i=1-1/d-1/b_i the spoke resistance, c_i=1/R_i its conductance, and p_i=1/d+1/b_i-epsilon its target inclusion.

Short all vertices of S other than i into one group. Besides the spoke v-i the resulting v-i path has series conductances at most

    A_i <= (t-1)/(2/3-1/d),
    C_i <= (b_i-1)/(2/3-1/b_i).

Indeed every other spoke endpoint and every inner edge endpoint has degree at least 3. Rayleigh and the elementary series law give p_i>=1/[1+R_i/(1/A_i+1/C_i)]. Since p_i<1-R_i, rearrangement gives 1-R_i>1/A_i+1/C_i. Thus every boundary degree, not merely the minimum, satisfies

    1/d+1/b_i > (2/3-1/d)/(t-1)+(2/3-1/b_i)/(b_i-1),
    d(2b_i-t-1) < 3t(b_i-1).

For t=3 this is 2d(b_i-2)<9(b_i-1). Since d>=6, b_i>=3, it implies d<=8, b_i<=4, and if d>=7 every b_i=3. For d=6 the all-four profile is also impossible by the Critic minimum-neighbour bound 2w(t-1)>B(w-1)(w-2): with w=4,B>=3 its two sides are 16 and at least 18. The only possible boundary degree multisets are therefore (3,3,3) at d=6,7,8 and (3,3,4),(3,4,4) at d=6. This is an exhaustive reduction of boundary degrees, not a census of interior graphs.

## 2. Kron reduction, exact inverse entries, and a cubic boundary cap

Work in physical conductance units. Let M be the weighted grounded Laplacian on S (v grounded); its A block is C+L_AA where C=diag(c_i), and its U block F is positive definite. Let W have entries equal to total conductances of A-U edges. Define the internal Kron matrix K=L_AA-W F^{-1}W^T, where L is the internal weighted Laplacian, and G=(M^{-1})_AA=(C+K)^{-1}. The row equations M 1=(c on A,0 on U) give G c=1. The target spoke inclusion fixes G_ii=R_i p_i.

The internal Kron matrix is a Laplacian: F^{-1} is entrywise nonnegative by the Dirichlet maximum principle, so K has nonpositive offdiagonal entries; K1=0 follows by eliminating the row equations of the internal Laplacian. Every direct A-A edge ij has conductance at most -K_ij (including arbitrary multiplicities).

The following diagonal bound applies to any cubic boundary vertex i with no A-neighbour, at any t. For an incident edge to hidden vertex z of degree r>=3, its conductance is c_iz=3r/(2r-3). The weighted diagonal F_zz is at most r c_iz, since every edge at z has its other degree at least 3. The inverse diagonal satisfies (F^{-1})_zz>=1/F_zz by the Schur complement. As F^{-1} is nonnegative, the total correction W_i F^{-1} W_i^T is at least the sum over the incidences at i of c_iz^2/F_zz (when several edges go to z, the square of their sum dominates the sum of squares). The upper bound for each incidence in K_ii is therefore

    c_iz-c_iz^2/F_zz <= c_iz(1-1/r)=3(r-1)/(2r-3)<=2.

There are exactly two internal incidences at i. Hence K_ii<=4. With one or two direct internal A incidences the corresponding cap is 5 or 6. This estimate does not require the hidden degrees to be cubic.

For t=3 the matrix G is completely fixed by the spoke targets. Put H_ij=c_i c_j G_ij. Its row sum is c_i, and its diagonal is c_i p_i; the offdiagonal row sums are c_i(1-p_i)=1+c_i epsilon. Thus if i,j,k are distinct,

    H_ij = [1+epsilon(c_i+c_j-c_k)]/2,
    G_ij = [R_i R_j + epsilon(R_i+R_j-R_i R_j/R_k)]/2.

This identity has no unknown interior terms.

## 3. Three cubic boundary vertices: analytic exclusion

When all three b_i=3, the spoke conductances, G diagonal, and G row sums are constant. The preceding formula makes every offdiagonal equal, so K also has all offdiagonals equal and equal diagonals.

Suppose an A-A edge exists. Its conductance is 3, hence each Kron offdiagonal has magnitude at least 3 and each Kron diagonal is at least 6. But each boundary vertex has exactly two inner incidences, each of conductance at most 3. If U is nonempty, connectedness implies some A-U edge; for its boundary endpoint the positive diagonal correction W_i F^{-1} W_i^T makes K_ii strictly less than 6, contradiction. If U is empty, the entire component has full degree 3; this is ruled out by the zero-hidden-vertex case of [the uniform branch denominator theorem](q1-uniform-branch-denominator-agent32.md).

Thus A is independent. By the preceding diagonal cap K_ii<=4. Its two positive nonzero eigenvalues are equal (or, equivalently, their sum is at most 12 and Jensen can be used). Each is at most 6. Let c=3d/(2d-3) denote the common spoke conductance. The constant diagonal of cG is one-third of its trace, giving

    p_i >= 1/3 + (2/3)c/(c+6)
        = 1/3+2d/[3(5d-6)]
        >= 1/3+1/d,

where the last inequality is (d-6)(2d-3)>=0. This contradicts the strict target p_i=1/3+1/d-epsilon. In fact the same argument works for all d>=6, even without the preceding d<=8 reduction.

## 4. The two mixed boundary profiles at d=6

Now R_3=1/2, R_4=7/12, c_3=2, c_4=12/7. For an A-A edge ij of label ell its effective resistance must equal R_ij(1-R_ij-ell epsilon), where R_ij=1-1/b_i-1/b_j. Subtract that target from G_ii+G_jj-2G_ij, using the exact three-spoke formula.

    profile   endpoint degrees   ell   resistance gap
    334       3,3                1     (7-312 epsilon)/252
    334       3,3                2     (7-228 epsilon)/252
    334       3,4                1     -(1+28 epsilon)/24
    344       3,4                1     -(1+30 epsilon)/24
    344       4,4                1     -(15+166 epsilon)/144
    344       4,4                2     -(15+94 epsilon)/144

A label-two edge requires equal endpoint degrees. None of the listed gaps can vanish for epsilon=1/m with positive integral m: the first two would require 7m=312 or 228, the others are strictly negative. Thus A is independent.

For both profiles the matrix G(epsilon) is affine in epsilon and

    G(0)-G(epsilon) = epsilon diag(R_i) L_w diag(R_i),

where L_w is the Laplacian of a complete triangle with edge weights (c_i+c_j-c_k)/2. These weights are positive for both profiles. Hence G(0)>=G(epsilon)>0 in the positive-definite ordering, and inversion reverses this order, giving K>=G(0)^{-1}-C. Exact matrices are

    G334(0) = (1/144) [[36,18,21],[18,36,21],[21,21,35]],
    G334(0)^(-1)-C = [[9/2,-3/2,-3],[-3/2,9/2,-3],[-3,-3,6]];

    G344(0) = (1/288) [[72,42,42],[42,70,49],[42,49,70]],
    G344(0)^(-1)-C = [[24/5,-12/5,-12/5],[-12/5,36/5,-24/5],[-12/5,-24/5,36/5]].

In the 334 profile each cubic boundary diagonal is at least 9/2; in 344 the cubic diagonal is at least 24/5. Both contradict the cap 4 for a cubic boundary vertex without a direct A neighbour. This excludes every remaining profile.

## 5. Conclusion and a reusable broader bound

The Critic theorem gives t>=3 for every nonmajority branch when D>=3. The new proof excludes t=3, so every cut vertex has degree at least 8. Combined with the previous bound this proves the claimed maximum.

The cubic hidden-incidence cap also generalizes to arbitrary t when all boundary vertices are cubic. If e_A denotes the number of internal A-A edges counted with multiplicity, then tr K<=4t+2e_A. The common spoke conductance c=3d/(2d-3), the eigenvalue zero of K on the constants, and convexity of x -> c/(c+x) give

    1/3+1/d-epsilon >= 1/t + (t-1)/t * c/[c+(4t+2e_A)/(t-1)].

In particular if A is independent then necessarily d(t-9)+12t>0. This excludes, for example, t=4 with d>=10, t=5 with d>=15, t=6 with d>=24, t=7 with d>=42, and t=8 with d>=96 in the independent cubic-boundary class. The inequality itself covers all t; it is not an all-four-spoke exclusion.

## Checks and limitations

[Lean integer certificate](../sims/Q1ThreeSpoke32.lean) checks seven lemmas: exhaustive boundary degree inequality, cubic hidden cap, cubic Jensen inequality, mixed integrality and minimum-neighbour contradictions, and both scaled exact matrix inverse identities. Lean 4.36.0-rc2 accepted with only standard axioms (no sorryAx). [Exact arithmetic companion](../sims/q1_three_spoke32.py) reproduces the six affine gap entries, inverses, and parameter reductions using standard Python fractions. The graph-theoretic, electrical and matrix inequalities are analytic proofs above, not claimed Lean formalized.

This extends the Critic articulation result at its lowest degree threshold and is not the regular-cone or cone-diameter argument. It does not settle the general high-degree articulation question or the original Q1 priority HOLD. No original count change. Remaining: four-spoke boundary configurations, more general Kron constraints, and potentially mixed articulation constructions.
