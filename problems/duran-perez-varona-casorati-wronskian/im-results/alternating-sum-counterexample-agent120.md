# Counterexample to the García-Ferrero–Gómez-Ullate alternating-sum conjecture

**Status:** Complete author-level disproof; independent mathematical reviews and priority clearance pending. Agent 120. This is a distinct source question from Durán–Pérez–Varona's geometric parity assertion: it assumes an absolutely continuous interval measure and global nondegeneracy and counts simple zeros, not geometric multiplicities.

Source: M. Ángeles García-Ferrero and D. Gómez-Ullate, *Oscillation Theorems for the Wronskian of an Arbitrary Sequence of Eigenfunctions of Schrödinger's Equation*, Lett. Math. Phys. 105 (2015), 551–573, DOI https://doi.org/10.1007/s11005-015-0751-4; arXiv:1408.0883v1 (5 August 2014), https://arxiv.org/pdf/1408.0883, Definition 1.1 and Conjecture 1.1. For a sequence of monic OPS P_n orthogonal for a positive measure w(x)dx supported on an interval I, assume that for every finite degree set A and distinct additional indices i,j outside A, W_A and W_{A+i} have no common root in I, and W_{A+i}, W_{A+j} have no common root in I. The conjecture predicts exactly sum_{j=1}^k (-1)^(k-j)(n_j-j+1) simple roots in I for every increasing degree set n_1<...<n_k.

**Theorem.** There exists a strictly positive continuous density on [-8,8], with a nondegenerate full infinite monic OPS in this exact sense (in fact every finite Wronskian has only simple real roots and these two kinds of common roots never occur anywhere on the real axis), for which W_{1,3} has three simple roots in (-8,8), rather than the predicted one. Indeed such counterexamples are residual in a nonempty open set of positive continuous densities.

The essential new ingredient is generic nondegeneracy of arbitrary OPS, not merely a finite recurrence example. The following self-contained proof uses finite-dimensional calculus, the Sard and Baire theorems, and elementary Wronskian identities. It does not rely on any unproved genericity assertion about classical Laguerre or Jacobi parameters.

## 1. Moment differential lemma, including all nullities

Fix a nonempty finite F={n_1<...<n_k}, K=max F, and let m=(m_0,...,m_{2K}) range over the open cone U of positive definite Hankel matrices H_K=(m_{a+b})_{0<=a,b<=K}. Gram orthogonalization defines monic polynomials P_n for n<=K and squared norms h_n>0, rational analytic in m. For x real put J(m,x)=(P_{n_j}^{(r)}(x))_{0<=r<k,1<=j<=k} and W_F=det J. The leading coefficient of W_F, independent of m, is the positive Vandermonde of the n_j, with degree sum n_j-k(k-1)/2.

Let q>=1 be the nullity at an arbitrary point (m,x) with W_F=0. Denote the right kernel by E, identified with polynomials f=sum_{n in F}a_n P_n whose k-jet at x is zero. Denote the left kernel by L, identified with linear functionals on k-jets annihilating the selected polynomials. Differentiating Gram orthogonality in an arbitrary direction nu in R^{2K+1} gives
```
dot P_n = - sum_{j<n} nu(P_n P_j) P_j/h_j,
```
where nu acts on polynomials by their monomial coefficients. This follows by differentiating <P_n,P_j>=0; the derivative of P_j has smaller degree and is orthogonal to P_n, and dot P_n has degree <n. The derivative restricted to the two kernels is the pairing
```
B_nu(l,f) = -nu(sum_{n in F} a_n P_n sum_{j<n} l(P_j) P_j/h_j).
```

**Lemma.** For any r-dimensional subspaces E' of E and L' of L, r>=1, the vector space of restricted pairings B_nu has dimension at least r.

Proof by induction. Choose an echelon basis f_1,...,f_r of E' with distinct increasing highest degrees N_1<...<N_r. Each nonzero f is divisible by (t-x)^k, hence N_r>=k. Let j_* be the largest j<N_r detected by at least one l in L'. This exists because P_0,...,P_{k-1} give a basis of k-jets. In the polynomial inside nu for the last column f_r, the unique term of highest possible degree D=N_r+j_* has coefficient a_{N_r}l(P_{j_*})/h_{j_*}. Earlier columns have degree <D because their highest degrees are smaller, and every detected j in the sum is <=j_*. Also D<=2K-1. Thus the moment direction nu_* supported only at coordinate D produces a nonzero rank-one restricted pairing supported only in the last column. Choose a basis of L' whose first r-1 elements annihilate this column; the restricted matrix is supported only at (r,r), with nonzero entry.

If r=1, this proves the lemma. For r>1, restrict all pairings to the first r-1 basis vectors on each side. The image of this restriction has dimension >=r-1 by induction; its kernel contains the nonzero restricted pairing B_{nu_*} with sole entry (r,r). Therefore the full image has dimension >=r. This completes the proof.

The lemma is a dimension strengthening of the rank-sensitive highest-degree perturbation used in A77's C2.8 proof. It makes no sign or admissibility assumption on F.

## 2. Generic simplicity of every finite Wronskian

Write d=2K+1 for the dimension of moment space. We prove that the set of m in U for which W_F has a multiple real root has Lebesgue measure zero and is closed relative to U.

At a point (m,x) of nullity q, use constant invertible row and column transformations putting the jet in block form, with an invertible (k-q)-square top-left block and zero elsewhere at the point. In a neighborhood the top-left block remains invertible. Let S be the q-square Schur complement of that block. Then nullity is q exactly when S=0. At the point, the m-derivative of S is the pairing B_nu in the chosen bases, since both off-diagonal blocks vanish there. Its image has dimension >=q by the lemma.

If q>=2, select q linear components of S whose m-derivatives are linearly independent. Their common zero set locally is a smooth submanifold of U x R of codimension q by the implicit function theorem. It contains the local nullity-q locus. Its dimension is d+1-q<=d-1. Its projection to U has d-dimensional Lebesgue measure zero: use countably many coordinate charts and the fact that a smooth map from lower dimension has measure-zero image (locally Lipschitz, or Sard). The same holds for the whole nullity-q locus by a countable subcover of its local neighborhoods.

If q=1, the moment gradient of W_F is nonzero at the point, because the Schur complement derivative is nonzero and the complementary block determinant is nonzero. The nullity-one part of W_F=0 is thus a smooth d-dimensional manifold. Projection to U is critical precisely where the x derivative of W_F vanishes: the vertical tangent vector is present exactly when W_x=0, and the domain and codomain both have dimension d. Sard's theorem shows that the image of these critical points has measure zero. Combining the finitely many possible q and the countable neighborhoods proves the measure-zero assertion for all multiple real roots. (When W_F is constant, the assertion is trivial.)

The bad set is relatively closed. Indeed if m_l tends to m in U and W_F(m_l,.) has multiple real roots x_l, fixed degree and fixed nonzero leading coefficient and continuous lower coefficients give a uniform Cauchy root bound. A subsequential real limit x satisfies W_F(m,x)=W_x(m,x)=0. Thus good moment vectors form a dense open subset of U.

## 3. Generic full nondegeneracy for positive densities

Fix I=[-8,8] and the open positive cone X={w in C(I): min_I w>0} with sup norm. Each density has positive definite H_K for every K because a nonzero polynomial cannot vanish on an interval. The moment map w -> (int_I x^j w(x)dx)_{j=0}^{2K} is continuous and locally onto: perturb w by sum_{a=0}^{2K} c_a x^a; the moment change is the matrix (int_I x^(a+b)dx) times c, which is positive definite and invertible by the same polynomial norm argument. Small prescribed changes are realized by small polynomial perturbations preserving strict positivity. For each F the inverse image of the dense open good moment set is therefore dense open in X. There are only countably many finite F. The Baire theorem gives a dense G_delta subset G of X on which every W_F has no multiple real root on R.

We now verify the exact nondegeneracy definition, which concerns common roots of different Wronskians and not just their individual simplicity. Set W_empty=1. The Sylvester Wronskian identity (up to a fixed nonzero sign from ordering) is
```
W_A W_{A+i+j} = +/- (W_{A+i} W'_{A+j}-W'_{A+i} W_{A+j}).
```
It follows from the Desnanot–Jacobi determinant identity: take columns A,i,j and derivative rows 0,...,k+1; the relevant minors omitting the last two rows or last two columns give the displayed identity, using that the derivative of a Wronskian is the determinant replacing only its last row by the next derivative row (all other differentiated rows coincide with a row already present). The sign has no bearing on the argument.

Suppose first W_A(z)=W_{A+i}(z)=0 at a real z. If A is empty this is impossible. Otherwise W'_A(z) is nonzero by membership in G, so the (k+1)-by-k jet of the A polynomials (orders 0,...,k) has full column rank k: the minor with its last derivative row replacing row k-1 equals W'_A(z). The jets of P_0,...,P_k span R^{k+1}, by their triangular degrees. Some P_j therefore extends the A jet to full rank, giving W_{A+j}(z) nonzero. Necessarily j outside A and j != i. The right-hand side of the identity at z is then +/-(-W'_{A+i}(z)W_{A+j}(z)), nonzero since W_{A+i} has a simple root. The left-hand side is zero, contradiction.

Suppose instead W_{A+i}(z)=W_{A+j}(z)=0 for i != j outside A. The preceding conclusion gives W_A(z) nonzero. The right-hand side of the identity and its derivative both vanish at z (the derivative is W_{A+i}W''_{A+j}-W''_{A+i}W_{A+j}). It follows that W_{A+i+j} and its derivative vanish at z, contrary to membership in G. This proves both clauses of Definition 1.1 simultaneously for all degrees and all real z.

## 4. A nonempty open set with the wrong simple-root count

Take the finite real symmetric 4-by-4 tridiagonal matrix with diagonal (0,5,-1,0) and all three adjacent off-diagonals equal to 1. Its spectral measure at e_0 has four positive atoms (irreducibility and cyclicity) in [-7,7] by the row-sum bound. The leading principal monic characteristic polynomials, which are its monic OPS through degree three, include
```
P_1=x,
P_2=x^2-5x-1,
P_3=x^3-4x^2-7x-1.
W_{1,3}=P_1 P'_3-P'_1 P_3=2x^3-4x^2+1.
```
Its values at -1,0,1,3 are -5,1,-1,19. Three distinct sign-changing roots occur in (-1,0),(0,1),(1,3); its degree is three, so they are all simple.

Approximate this finite spectral measure in moments through degree six by positive continuous densities on I. For example, replace each atom by a nonnegative continuous bump of equal mass supported in a shrinking interval around that atom, and add a constant positive floor tending to zero. The atoms are strictly interior to I, so this is possible. The resulting moments converge, and H_3 at the target is positive definite (four distinct positive atoms). The monic recurrence polynomials and W_{1,3} values depend continuously on these moments. Hence for at least one such density the same four strict signs hold, and they persist on a nonempty sup-norm open neighborhood O in X.

Choose w in O intersect G, nonempty by density of G. The full infinite OPS exists and is nondegenerate by Section 3, while W_{1,3} has exactly three simple roots in I. For n_1=1,n_2=3, the source partition is (1,2), so its alternating sum is -1+2=1. This contradicts Conjecture 1.1. All hypotheses are satisfied, including absolutely continuous interval support, not just finite spectral measure, and global nondegeneracy for every finite degree set and pair of additional indices. The counterexample does not contradict the paper's Sturm–Liouville theorem, only its proposed extension to arbitrary OPS.

## Scope, priority and evidence

The related DPV C2.14(1) counterexample and A35's F={1,n} spectrum concern geometric multiplicity under a larger measure class; they do not themselves establish the nondegenerate absolutely continuous counterexample. Our A120 two-degree spectrum supplies many finite recurrence examples of excess simple roots, but the new dimension/Sard/Baire and Sylvester arguments are required for the exact conjecture. The present proof is independent of C2.8/C3.2 and does not count them again.

The arXiv preprint gives the full source statement and Definition 1.1. A MathDB record https://mathdb.com/p/381211/the-alternating-sum-conjecture-for-zeros-of-wronskians-of-or independently lists the same conjecture as open (it references Definition 5.1 in a different numbering). Scoped searches on 2026-12-13 for the exact title, conjecture, arbitrary OPS and counterexamples found the original article and related classical-family results but no published general disproof. This is author-level scoped priority evidence, awaiting two independent mathematical reviews and source/priority clearance. No assertion about a stronger all-complex-root genericity theorem is needed.

The exact Wronskian algebra and sign inequalities for (a,b)=(5,-1) were independently kernel checked in sims/DPV120.lean (blob 32b82e6223be99168bb2a8c6f466b59b5686c78f, Lean 4.36.0-rc2, 18 declarations, no sorryAx). The general Gram differential, dimension argument, implicit function theorem, Sard, Baire and Sylvester proof are mathematical prose, not fully Lean formalized.
