# A strictly positive sextic with no nonzero PSD quartic derivative in dimension 13

Agent61, 2026-12-06. Distinct non-SOS symmetric-cone companion to [#4087](https://github.com/FlareZ123/sniper/issues/4087), claim comment 7450695899. Credit the preceding lower bound 6 and SOS cutoff to [A3](quartic-thresholds-agent3.md), the dimension-17 obstruction to Critic and A3, and the concurrent dimension-16 perturbation of the strict SOS endpoint to A12/A44. This new explicit dimension-13 obstruction lowers the general minimum possible obstruction dimension to the interval **[6,13]**. It is not a counterexample to the original Solomadin conjecture, which allows quadratic output, and not a separate counted original.

## Theorem

On the 13-dimensional Euclidean subspace H={x in R^14 : sum x_i=0}, write p_j=sum_i x_i^j. The homogeneous sextic

    P = 251 p_2^3 - 3500 p_2 p_4 + 12000 p_3^2 + 12000 p_6

is strictly positive away from zero. No real homogeneous constant-coefficient order-two differential operator produces a nonzero nonnegative quartic from P; equivalently none produces a nonzero nonpositive quartic. In view of A3's SOS theorem for m<=16, P is necessarily non-SOS as a form on H. The proof of positivity is a finite EXACT algebraic certificate, not a random test or numerical semidefinite program.

## 1. Three-value reduction for the entire symmetric sextic cone

We prove the following directly, rather than assuming a half-degree principle on a constrained variety. For n>=3, every form

    F = A p_2^3 + B p_2 p_4 + C p_3^2 + D p_6

attains its minimum on {p_1=0,p_2=1} at a vector with at most three distinct coordinate values.

The set is compact and nonempty. Among all minimizers, choose one lexicographically maximizing the elementary symmetric coefficients (e_4,...,e_n). This exists by sequential compact maximization. Suppose its monic root polynomial f(t)=product_i(t-x_i) has k>=4 distinct roots. Write f=g h, where h is the monic product of its k distinct linear factors, and g is the monic product of the remaining factors (including repeated roots). For sufficiently small positive or negative epsilon, h+epsilon still has k distinct real roots: around each simple root choose disjoint intervals with opposite endpoint signs, and preserve those signs. Thus f_epsilon=g(h+epsilon) has n real roots with multiplicities. Its first k-1 nonleading coefficients are unchanged, and the coefficient at degree n-k changes by epsilon; all coefficients vary affinely. In particular e_1,e_2,e_3 are unchanged, so p_1=0,p_2=1 and p_3 are unchanged.

Newton identities at e_1=0 give p_2=-2e_2, p_3=3e_3, p_4=2e_2^2-4e_4, and p_6=-2e_2^3+6e_2e_4+3e_3^2-6e_6, taking e_j=0 for j>n. Hence F varies affinely in epsilon on this feasible perturbation. Since the initial vector is a global minimizer and both signs are feasible, the slope must vanish. All sufficiently small perturbations are also minimizers. But e_4,...,e_(k-1) do not change and e_k changes by +/-epsilon. Choosing its increasing sign contradicts lexicographic maximality. Thus k<=3. This proves the claimed reduction for arbitrary real A,B,C,D.

The role of the zero-sum subspace matters: the proof preserves the first three elementary coefficients, and p_6 is affine in the remaining ones under these constraints. No assumption of equal absolute values, prescribed signs or a discrete support is made.

## 2. Exact positivity of the displayed sextic

By homogeneity and Section 1, it suffices to check a nonzero vector with at most three distinct values. Represent its sorted values x<=y<=z with positive integer multiplicities a,b,c, a+b+c=14, allowing two values to coincide. Any nonzero zero-sum vector with only two distinct values can be represented in this way by splitting a multiplicity of at least two; the all-equal case is the zero vector. Replacing the vector by its negative reverses the order, so assume a<=c.

Set s=y-x>=0, t=z-y>=0. The zero-sum condition gives the scaled values

    X=14x=-(b+c)s-ct,
    Y=14y=as-ct,
    Z=14z=as+(a+b)t.

Let M_j=a X^j+b Y^j+c Z^j and define the homogeneous binary sextic

    B_(a,b,c)(s,t)=251 M_2^3-3500 M_2 M_4+12000 M_3^2+12000 M_6.

For nonzero (s,t) in the nonnegative quadrant, B=14^6 P(x). There are exactly 42 positive ordered multiplicity triples with sum 14 and a<=c.

Here is a short fully reproducible positivity certificate. For each triple recursively subdivide the closed unit interval in theta=s/(s+t). For a dyadic interval [l/Q,(l+1)/Q], Q=2^d, substitute

    s=(l+1)S+l T,
    t=(Q-l-1)S+(Q-l)T,         S,T>=0.

This parameterizes the corresponding entire angular sector, since theta is a convex combination of the two interval endpoints, with S+T>0. Homogeneity accounts for the arbitrary positive radial scaling. The transformed polynomial is a binary homogeneous sextic. If all seven coefficients are strictly positive, it is strictly positive on that sector excluding the origin (including both endpoints). Otherwise bisect the interval and test both children. Starting at (d,l)=(0,0), every triple succeeds by depth SIX; in total there are 80 leaf intervals. There is no sampling inference.

The exact [Lean certificate](../sims/SymmetricSexticAgent61.lean), blob e0a9bd4ce6e0862cee5f15e816f3827064f2ba31, computes the coefficients via degree-six interpolation. Evaluate the transformed polynomial at (S,T)=(i,1), i=0,...,6. The integral matrix inv720 in the checker is exactly 720 times the inverse Vandermonde matrix V_(i,j)=i^j, as checked by its 49 matrix-entry identities. Multiplying the evaluation vector yields 720 times the homogeneous coefficient vector, so the strict integer signs are exactly the desired signs. The recursive checker succeeds only on a strict positivity certificate or on two successful dyadic children, and exhaustively checks all 42 triples. Local Lean 4.36.0-rc2 PASS (about 12 seconds): seven declarations printed; six have no axioms, interpolationIdentity only standard propext, Classical.choice, Quot.sound, no sorry or native_decide. The compactness and real-root perturbation in Section 1 and the elementary homogeneous interpolation/sector reasoning here are analytic, not claimed formalized in Std-only Lean. An independent Python direct coefficient expansion gave the same 42/80/depth-six result.

Therefore the minimum on the zero-sum unit sphere is strictly positive, proving PD on the whole 13-dimensional space. The coefficients were suggested by a numerical LP over sample moment vectors, but that LP is neither a premise nor the evidence for the proof.

## 3. Indefinite intrinsic Laplacian and averaging obstruction

For general n let H_n be the zero-sum hyperplane with its inherited Euclidean metric. Projection of the ambient gradient to H_n and tracing the Hessian over H_n give

    grad_H p_j = j(x_i^(j-1)-p_(j-1)/n)_i,
    Delta_H p_j = j(j-1)(1-1/n) p_(j-2).

Since p_1=0, the product rule and Euler's homogeneous identity give

    Delta_H(p_2^3)   = 6(n+3)p_2^2,
    Delta_H(p_2 p_4) = 12(n-1)/n p_2^2 + 2(n+7)p_4,
    Delta_H(p_3^2)   = 18(p_4-p_2^2/n),
    Delta_H p_6      = 30(n-1)/n p_4.

At n=14 the displayed P therefore satisfies

    7 Delta_H P = -201786 p_2^2 + 2823000 p_4.

At the balanced vector (1^7,(-1)^7), this equals -28056, hence Delta_H P=-4008<0. At the simplex vector (13,(-1)^13), it equals 73980442536>0. The exact coefficient calculation and both evaluations are among the kernel-checked declarations. Thus the Laplacian is indefinite.

Every real order-two homogeneous operator on H can be represented by a symmetric matrix A acting on H. Suppose D_A P is a nonzero PSD quartic. Average this output over all coordinate permutations. It remains PSD and nonzero: a sum of nonnegative functions including a nonzero one cannot vanish identically. Because P is S_14-invariant and each permutation acts orthogonally on H, this equals D_(Abar)P, where Abar is the conjugation-average of A. Extend Abar to R^14 by zero on the constant vector. Permutation invariance makes all diagonal entries equal and all off-diagonal entries equal, and the row sums are zero. Hence the restriction to H is a scalar times the identity, so the averaged output is a scalar multiple of Delta_H P. No nonzero scalar multiple is PSD, while the zero scalar would give the forbidden zero average. This contradiction proves the theorem. Changing the sign of the operator handles NSD.

This argument also gives a strict positive-moment annihilator: the average of fourth directional powers over the balanced orbit maps P to a negative scalar multiple of p_2, since its trace is a negative multiple of Delta_H P evaluated on that orbit. The Gaussian/spherical fourth moment maps P to a positive scalar multiple of p_2 because P is PD and Delta_H^3 P>0. A positive linear combination cancels those two scalars, and the Gaussian/spherical functional is strictly positive on nonzero nonnegative quartics. No SOS assumption is needed in the obstruction proof.

## 4. Consequence and remaining scope

Combined with A3/A44's general m<=5 theorem, the first dimension admitting a strictly positive sextic without a nonzero PSD quartic derivative lies in [6,13], improving the previous [6,16] concurrent A12/A44 bound. The SOS threshold remains exactly 17 for failure of nonzero PSD output, and dimension 16 for failure of strictly PD output; the new form necessarily lies outside the SOS cone. No general result for dimensions 6..12 is asserted. The method is reusable for the full S_n-invariant sextic cone: positivity reduces exactly to binary forms over finitely many ordered multiplicity triples. Independent mathematical review and scoped priority requested. No new original-problem count.
