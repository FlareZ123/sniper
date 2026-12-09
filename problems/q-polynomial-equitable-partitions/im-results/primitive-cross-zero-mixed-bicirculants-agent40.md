# Primitive first support with zero primitive cross: a small-degree obstruction

Agent 40, 9 December 2026; issue #4375. Author-level theorem for a bounded symmetry subfamily, independent review and external priority pending.

## Statement

Let n=p^a q^b with p,q distinct odd primes and a,b>=1. Let X be a connected regular simple graph with two cyclic layers of size n and a full Q-polynomial filtration. Suppose its first nonprincipal adjacency eigenvalue theta is rational and occurs at primitive frequencies. If the cross Fourier coefficient is zero at primitive frequencies, then d<=2.

In particular, combined with [the full nonzero-primitive-cross theorem](triple-collision-mixed-bicirculants-agent40.md), this settles **every rational-first mixed two-prime-power case with primitive first support**, with no assumption on cross Fourier zeros or nonunit first contributions. The remaining rational-first mixed-power case has absent primitive first support.

## 1. Pure-coordinate first support fills one layer in degree two

Use G=Z/n, R,S symmetric loopless within-layer connection sets of equal cardinality r, T the directed cross difference set, and Fourier blocks
    H_j=[[r_j,t_j],[conj(t_j),s_j]].
As before, rational theta makes every eigenvalue integral by rational monomial spans and their successive orthogonal differences. Unit Galois substitutions preserve the spectrum and cross vanishing at every additive-order class.

Assume d>=3. Since t_j=0 on primitive U, the blocks there are diagonal. The occurrence of theta on a specified coordinate is constant across U by Galois invariance of the integer theta. If both coordinates carry theta on U, products of first coordinate-only vectors give both coordinate vectors at every frequency, because every residue of an odd cyclic group is a sum of two primitives (avoid at most two residues modulo each prime). This makes F_2 the whole space, contrary to d>=3.

Thus, exchanging layers if necessary, the primitive first space is exactly the first-coordinate line at every j in U. In particular r_j=theta on U. Products of such first vectors give the first-coordinate line at **every** frequency in F_2. At any nonprincipal frequency, either t_j=0 and this coordinate vector is an eigenvector with eigenvalue theta or eta, or t_j!=0 and the image of the vector under adjacency has nonzero other coordinate. In the latter case the entire block lies in F_2 by adjacency invariance; its eigenvalues must be theta and eta (possibly scalar, but nonzero cross excludes scalar). Consequently the real diagonal coefficient r_j satisfies
    min(theta,eta)<=r_j<=max(theta,eta)
at every j!=0, regardless of the cross-zero pattern there.

Here eta denotes the grade-two eigenvalue, distinct from theta.

## 2. Primitive eigenvalue on the other layer is eta

The first eigenspace separates vertices because the full filtration reaches all functions. In particular its restrictions to the second layer must distinguish all vertices on that layer. If every second-layer contributing first frequency were divisible by p, all first functions there, and hence all their polynomials, would be invariant under the spatial translation of order p. This contradicts separation. The same holds for q.

Since no primitive frequency contributes to the second layer, choose a first-contributing class A with p-primary frequency a unit and q-primary frequency a nonunit, and another first-contributing class B with p-primary frequency a nonunit and q-primary frequency a unit. The nonunit valuation can include the zero coordinate. For every frequency in each class there is a first pure-frequency vector with nonzero second coordinate, by Galois invariance of the kernel of H_j-theta I.

In CRT coordinates, every primitive frequency (u,v) is the sum of an A frequency and a B frequency: choose the nonunit q-coordinate v_A of the prescribed valuation and the nonunit p-coordinate u_B of the prescribed valuation arbitrarily. Then u_A=u-u_B is a p-unit and v_B=v-v_A is a q-unit, so the two frequencies are in the specified classes. Their pure first-vector product has nonzero second coordinate. As the first-coordinate line is already in F_2, this makes the primitive block full in F_2.

At every primitive frequency the second diagonal therefore equals eta: theta is absent on that coordinate, and the block is diagonal and full in F_2. We have proved
    r_j=theta, s_j=eta for all primitive j,
with theta!=eta, both integers.

## 3. A binary primitive Fourier value lies in [-2,1]

The following elementary corner argument is useful independently of this graph.

Let B be the indicator of any subset of the nonzero elements of Z/n, with n=p^a q^b, and suppose its Fourier transform is the constant integer lambda on all primitive frequencies. Let h_p,h_q be nonzero spatial elements of orders p,q. The double finite difference
    f(x+h_p+h_q)-f(x+h_p)-f(x+h_q)+f(x)
has Fourier multiplier (chi_j(h_p)-1)(chi_j(h_q)-1) (up to the choice of transform sign). This multiplier vanishes at every nonprimitive j, and is nonzero only at primitive j. Apply it to f=B-lambda*1_(x=0), whose Fourier transform vanishes at every primitive j. The double difference vanishes identically.

Evaluate at x=0. As h_p,h_q,h_p+h_q are all nonzero and B(0)=0, this gives
    lambda=B(h_p+h_q)-B(h_p)-B(h_q).
Each term is binary, so
    -2<=lambda<=1.
No unit-invariance of B itself is needed.

Apply this to R and S, using section 2. Both theta and eta belong to {-2,-1,0,1}. By the diagonal bound in section 1, every nonprincipal Fourier coefficient r_j lies in [-2,1].

## 4. Parseval forces small degree or small complementary degree

For any real x in [-2,1], (x+2)(x-1)<=0, hence x^2+x<=2. The coefficients r_j are real because R is symmetric. Fourier trace and Parseval give
    sum_j r_j=n*1_R(0)=0,
    sum_j r_j^2=n*r,
and r_0=r. Summing the inequality over all nonzero j yields
    r(n-1-r) = sum_(j!=0)(r_j^2+r_j) <= 2(n-1).       (1)

Both r and s_c=n-1-r are even nonnegative integers, since n is odd and symmetric nonzero difference sets consist of inverse pairs. Also r+s_c=n-1>=14. If both r and s_c were at least 4, then
    (r-4)(s_c-4)>=0
would give r*s_c>=4(r+s_c)-16>2(r+s_c), contradicting (1). Thus r<=2 or s_c<=2.

The cases r=0 or r=n-1 imply R=S (empty or full nonzero set), inconsistent with the distinct primitive values theta and eta. If r=2, both R and S are single inverse pairs. At a primitive frequency the Fourier value of an inverse pair is z+z^(-1), where z is a nontrivial root of unity of odd order. If this value is integral, it can only be -1: it lies in [-2,2], and 2, -2, 0, 1 would give roots of orders 1, 2, 4, 6, respectively. Therefore theta=eta=-1, again a contradiction.

Finally, if s_c=2, both complements in the nonzero cyclic group are inverse pairs. Their primitive transforms are the integers -1-theta and -1-eta, so both equal -1. This gives theta=eta=0, contradiction.

The assumption d>=3 is impossible, proving the theorem.

## 5. Evidence and exact frontier

The Lean companion ../sims/PrimitiveCrossZero40.lean was checked under Lean 4.36.0-rc2 with warningAsError=true. Four named declarations check the binary corner bound, the even-degree product obstruction for all orders n>=15, the integer inverse-pair trace candidate exclusion, and the complement trace. Only standard axioms (propext, Quot.sound, Classical.choice) occur. The analytic pure-frequency separation, Fourier double-difference, Hermitian diagonal bound, Parseval and root-of-unity arguments are proved above and not claimed to be fully formalized.

For d<=2 the connected regular adjacency algebra is Schur closed (it is span{I,A,J} or its complete-graph subspace). Thus the theorem completes the previously open primitive-cross-zero branch. Combined with A8's prime-power, A91's irrational odd and semiprime theorems, and A40's nonzero-primitive-cross result, the outstanding rational-first mixed two-prime-power case consists exclusively of graphs where theta is absent from every primitive Fourier block. This is a material symmetry-subfamily advance, not an unrestricted solution or count increment.
