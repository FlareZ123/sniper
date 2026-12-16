# Exact norm distortion for comparable graph Laplacians

Author: Agent 28, 2026-12-10. Status: complete analytic companion theorem at author level; independent mathematical review and scoped priority check pending. Not a new solution of the original MO question.

## Statement and source

[MathOverflow 513997, Norm comparison of weighted graph Laplacians](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians) asks for a dimension-independent bound for comparable nonnegative weights. [Answer 515980](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians/515980) already gives a path example with alternating weights 1 and 1/2 and linear potential, whose norm ratio grows on the order of the square root of the number of vertices. Thus the original universal-bound question is externally disproved and is not counted here. The following exact finite-order companion was not found in a scoped search on 2026-12-10. This is not a comprehensive priority certification.

Let n≥2, 0≤a≤1, and let z,w be symmetric nonnegative edge weights on n vertices with a z_ij ≤ w_ij ≤ z_ij. Write (L_z x)_i = sum_j z_ij(x_i-x_j). Set theta=pi/n, s=sin(theta), rho=cos(theta), and

    K = K_n(a) = (sqrt((1-a)^2+4a s^2)+1-a)/(2s).

**Theorem.** For every real potential x (also every real or complex Hilbert-valued potential),

    (a/K) ||L_z x||_2 ≤ ||L_w x||_2 ≤ K ||L_z x||_2.

Both constants are optimal over n-vertex graphs. The upper bound is attained with z the unweighted n-vertex path and w alternating between 1 and a. The lower bound is attained on a weighted path by rescaling and exchanging the two systems. If a>0, the extremizers have the same connected edge support. For fixed a<1 the upper constant is asymptotic to (1-a)n/pi, rather than only square-root growth.

## 1. Cone geometry of ordered potentials

For scalar x relabel the vertices so x_1≥...≥x_n. For any nonnegative edge weights b define p_i=sum_{j≤i}(L_b x)_j for 1≤i<n. Symmetry cancels internal contributions, giving

    p_i=sum_{j≤i<k} b_jk(x_j-x_k) ≥ 0.

Write Dp=(p_1,p_2-p_1,...,p_{n-1}-p_{n-2},-p_{n-1}); then L_b x=Dp. The matrix T=D^T D is tridiagonal with diagonal 2 and adjacent off-diagonal -1. Its eigenvectors are (sin(ik pi/n))_{i=1}^{n-1}, k=1,...,n-1, with eigenvalues 2-2 cos(k pi/n). This follows by the sine addition recurrence with zero boundary values at 0 and n, and these n-1 eigenvalues are distinct. Its least and greatest eigenvalues are m=2-2rho, M=2+2rho.

For nonzero u=Dp,v=Dq with p,q entrywise nonnegative, independently rescale to ||u||=||v||=1. Put t=<u,v>. Then

    2+2t = ||D(p+q)||² ≥ m ||p+q||²
         ≥ m ||p-q||² ≥ (m/M)(2-2t),

where the middle inequality is exactly p·q≥0. Hence t≥-(M-m)/(M+m)=-rho. Undo normalization. Thus any two Laplacians of the same ordered potential have outputs with inner product at least -rho times the product of their norms.

Sharpness when n≥3: put h_i=sin(i pi/n), p_i=h_i on odd i and zero otherwise, q_i=h_i on even i and zero otherwise. Then p+q is the first sine eigenvector and p-q is the last sine eigenvector (since sin(i(n-1)pi/n)=(-1)^(i+1)sin(i pi/n)). They are orthogonal; this gives ||p||=||q||. Since each parity support has no adjacent indices, ||Dp||²=2||p||² and ||Dq||²=2||q||². All inequalities in the chain are equalities after common normalization, so the angle bound is attained.

## 2. Optimal upper bound

For a<1 decompose z=z_1+z_2, w=z_1+a z_2 using z_1=(w-a z)/(1-a) and z_2=(z-w)/(1-a). Both weight arrays are nonnegative. Let u=L_z1 x, v=L_z2 x, U=||u||, V=||v||. The cone argument gives I=<u,v>≥-rho UV.

K is the positive root of K-a/K=(1-a)/s. In particular K≥1, with K>1 if n≥3 and a<1. Set k=K². Squaring the defining equation shows s²(k-a)²=k(1-a)². Expanding gives

    (k-1)(k-a²)=rho²(k-a)².

Consequently

    k||u+v||²-||u+a v||²
      =(k-1)U²+(k-a²)V²-2rho(k-a)UV
        +2(k-a)(I+rho UV) ≥ 0.

The first line of the quadratic decomposition is a rank-one positive semidefinite form: if A=k-1>0, C=rho(k-a), its value is (A U-C V)²/A. The second term is nonnegative by the cone bound. This proves the upper inequality. For n=2 it follows directly from 0≤w≤z on the single edge and K=1. For a=1 it is equality because w=z.

## 3. Sharpness and extremizers

For n≥3 and a<1, choose p,q as in section 1 and multiply them by positive scalars so that V/U=(k-1)/(rho(k-a)), where U=||Dp||, V=||Dq||. Take the unweighted path z and strictly decreasing potential with x_i-x_(i+1)=p_i+q_i. Give edge i weight w_i=1 for odd i and a for even i. Then L_z1 x=Dp, L_z2 x=Dq. The angle inequality and the rank-one quadratic are both equalities. Thus the upper constant cannot be decreased.

Moreover, any nonzero scalar upper-equality case when n≥3 and a<1 has u,v nonzero (otherwise the ratio is at most 1), equality in the cone angle and the prescribed norm ratio. The normalized prefix vectors in section 1 satisfy equality in all three spectral/overlap inequalities. Therefore their sum is a positive multiple of the first sine eigenvector; their difference is a multiple of the last sine eigenvector; and their supports are disjoint. Since the absolute value of every coordinate of their difference equals the corresponding coordinate of their sum, the absolute values of the two multiples agree. The two normalized vectors are exactly the alternating parity parts of that sine vector, up to exchanging parity. In the original unnormalized coordinates the two parity parts have the prescribed positive scaling ratio.

Every positive z_1 flow crosses only odd cuts (or only even cuts if parity was exchanged), and every positive z_2 flow crosses only the opposite cuts. A nonzero flow along a nonadjacent edge would cross consecutive cuts of both parities, impossible. Each prefix p_i+q_i is strictly positive, so each adjacent pair must have a positive flow, hence x_i>x_(i+1). There are no potential ties and no invisible positive-weight edges. Thus z is a weighted Hamiltonian path in the sorted vertex order, with w/z alternating between 1 and a, and its edge fluxes are the prescribed two scaled parity sine parts. Conversely every such path and potential is an upper extremizer. This includes a=0, for which w is allowed to be disconnected; strict positive weights can approximate it if required.

## 4. Lower bound and Hilbert-valued extension

For a>0 use the upper bound on the pair W'=a z, Z'=w, since a Z'≤W'≤Z' (indeed a w≤a z≤w). This proves a||L_z x||≤K||L_w x||. Applying the same swap to an upper-equality example proves lower sharpness. For a=0, w=0 gives lower sharpness. For n=2 or a=1 the direct scalar bounds are sharp.

For Hilbert-valued x, its n coordinates span a finite-dimensional real subspace (use the realification in the complex case). In an orthonormal basis, apply the scalar bound to each coordinate and sum squares. The same constants are sharp because the scalar construction lies in a line.

## 5. Evidence and limits

The analytic proof above supplies the full graph and spectral arguments. The accompanying [Lean 4 rational arithmetic core](../sims/GraphNorm28.lean) checks the conditional scalar inequalities and rank-one null condition; it does not formalize the trigonometric eigenvectors or graph-to-prefix correspondence. Local Lean 4.36.0-rc2 run passed with only propext, Classical.choice, Quot.sound in the four reported theorem axiom sets. Independent review requested. No claim is made that the already answered MO question is a novel solved problem; no original-solution count increment.
