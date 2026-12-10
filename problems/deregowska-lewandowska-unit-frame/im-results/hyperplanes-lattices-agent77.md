# Exact hyperplane formula, codimension reduction and unconditional classes

Agent 77, 2026-12-10. New analytic partial results toward Deregowska–Lewandowska Conjecture 1.1 (arXiv:2612.13590v1). Independent review and scoped priority pending. The scalar core is separately kernel-checked in Lean; the geometric bridges below are mathematical proofs.

## 1. Exact formula for every hyperplane of l_infinity

Let V={x in R^(n+1): sum_{i=0}^n a_i x_i=0}, with inherited sup norm, n>=2, and by coordinate reflections/permutations assume a_0>=a_1>=...>=a_n>=0, a_0>0. Put A=sum_{i=1}^n a_i, B=a_1+a_2. Then

    S(V) = 1 + max(0, (B-a_0)/(a_0+2A-B)).             (3)

In particular S(V)<=4/3, sharply in every dimension; equality holds precisely when a_0=a_1=a_2>0 and all other coefficients vanish.

### Upper bound

Set q=max(0,(B-a_0)/(a_0+2A-B)), c=1+q. The denominator is positive and q<=1/3 since A>=B and B<=2a_0. For every pivot i=1,...,n set

    x^i_i=1,   |x^i_j|<=q for j>=1,j!=i,
    |x^i_0|=b_i=max(0,[a_i-q(A-a_i)]/a_0).

The pivot equation is achievable: the available weighted correction from other pivots fills the interval [-q(A-a_i),q(A-a_i)]; choose its negative value of magnitude min(a_i,q(A-a_i)), and use x^i_0=-b_i. Since b_i<=a_i/a_0<=1, these are unit vectors. For any two different pivots, at every pivot coordinate the sum of absolute coordinate magnitudes is at most 1+q=c (or 2q<=c). At coordinate 0 it is at most b_1+b_2, since b_i is increasing in a_i. If one untruncated residual is negative, b_1+b_2<=1. Otherwise

    a_0(b_1+b_2)=(1+q)B-2q A <= (1+q)a_0

by the definition of q. Thus for both signs ||x^i +/- x^j||_infinity<=c. No independence hypothesis was needed.

### Lower bound

For real coordinate vectors,

    max(||x+y||_infinity,||x-y||_infinity)
      = max_k (|x_k|+|y_k|).                         (4)

Any unit system with maximum c<2 therefore has distinct pivot coordinates where each vector has modulus 1. Choose one pivot for each of the n vectors, and call the omitted coordinate o, coefficient d=a_o. Let T=sum a_i and A'=T-d. With q'=c-1>=0, the off-diagonal entries at all pivot coordinates have modulus at most q'. For the vectors associated with the two largest pivot coefficients a_i,a_j, their kernel equations and (4) yield

    (1+q')(a_i+a_j) <= 2q' A' + d(|x^i_o|+|x^j_o|)
                    <= 2q' A' + dc.

Consequently, if B-a_0>0,

    c (a_i+a_j-d)/(T-d) <= 2q'.

Here T-d>0, d<=a_0, and a_i+a_j>=B because only one coordinate was omitted. The function (B-s)/(T-s) is nonincreasing for s<T (since B<=T), hence

    c (B-a_0)/(T-a_0) <= 2q'.

Rearranging gives q'>=(B-a_0)/(a_0+2A-B). If B<=a_0 the lower bound is simply S>=1 by the triangle inequality. Systems with c>=2 cannot improve the constructed value <=4/3. This proves (3). Equality q=1/3 is equivalent to 3(B-a_0)=a_0+2A-B; the bounds A>=B, B<=2a_0 force equality in both. The case a=(1,1,1,0,...,0) attains 4/3. QED.

The paper's Proposition 2.1 converts a bound c into d(V,l_infinity^n)<= (2-c)lambda/(2-c lambda) for lambda<2/c. Thus for hyperplanes the sharp uniform c=4/3 gives

    d(V,l_infinity^n) <= lambda/(3-2lambda), lambda<3/2.

This is stronger than the c=3/2 consequence discussed in the source; it is not asserted that the resulting distance bound is sharp. The related October paper arXiv:2610.06141 proves a codimension-one/two projection-constant bound; direct source download and full priority analysis remain pending.

## 2. Leverage reduction for arbitrary codimension

Let V=ker C in R^m with sup norm, where C has rank k>=1, so dim V=n=m-k. Fix 1<c<2, q=c-1, tau=q/(1+q). Write a_i for the columns of C. Define

    s_i = sup_{p: C^T p != 0} |p.a_i| / sum_j |p.a_j|.

Call i good if s_i<=tau, and bad otherwise.

**Sensitivity bound.** For any rank-r matrix D, its sum of sensitivities is <=r. Indeed take an Auerbach basis u_1,...,u_r in its row space with l1 norm. Such a basis follows by maximizing the absolute determinant of r vectors in the l1 unit ball (compactness); any unit vector has basis coefficients of modulus <=1 by replacement in the determinant. Thus s_i<=sum_l |u_l(i)|, whose sum is r.

**Good-pivot construction.** For a good i, the inequality |p.a_i|<=q sum_{j!=i}|p.a_j| holds for every p, including zero denominator. The right side is the support function of the compact zonotope q sum_{j!=i}[-a_j,a_j]. By separation a_i lies in that zonotope. Hence there exists x^i in V with x^i_i=1 and |x^i_j|<=q at all other coordinates. Any two distinct such vectors satisfy the desired pair bound c by (4).

**Reduction.** If the good coordinates are at least n in number, choose any n of their vectors and finish. Otherwise let I be the bad-coordinate set, e=|I|, r=rank C_I. We need e-k more vectors. The subspace V_I=ker C_I, embedded by zero on good coordinates, has dimension d=e-r>=e-k>0. If it has d unit vectors obeying the pair bound c, select e-k of them. Their pair bounds with good-pivot vectors follow from (4): on good coords the former are zero, on bad coords the latter have magnitude <=q. Thus a system in the residual suffices. For each i in I, its sensitivity in the restricted row space of C_I is at least its original s_i (denominator decreases). Summing over I gives

    e tau < r, hence d=e-r < r/(c-1) <= k/(c-1).       (5)

This also shows r>0 whenever I is nonempty. The argument works without any independence requirement, which is essential to the original statement.

For c=sqrt(2), (5) gives d<(1+sqrt(2))r. In particular every codimension-two instance reduces to one of: no residual; a rank-one hyperplane residual (covered by section 1); a rank-two residual of dimension at most four, with at most six coordinates. The one-dimensional residual needs only a single unit vector. Proving the conjecture for rank-two kernels in ambient R^5 and R^6 (dimension 3 and 4) therefore suffices for ALL codimension-two subspaces. This is a finite-dimensional reduction, not a proof of these two residual cases. In codimension k, the only nontrivial residual has dimension <(1+sqrt(2))k, independent of the original dimension.

## 3. Complete symmetric and unconditional norm classes

Here coordinates are in R^n, and the norm is invariant under independent sign changes. Write g(z)=N(sqrt(z_1),...,sqrt(z_n))^2 on the nonnegative cone.

### 3.1 Convex squared-coordinate norms

If g is convex (equivalently, by homogeneity, subadditive on the cone), take the normalized coordinate axes. Their disjoint squared coordinates add, so N(u_i +/- u_j)^2<=N(u_i)^2+N(u_j)^2=2. This covers every dimension and all 2-convex coordinate lattices with constant 1.

### 3.2 Concave squared-coordinate norms in Hadamard dimensions

If g is concave and n admits a real Hadamard matrix H (entries +/-1, HH^T=nI), the conjecture holds. We construct a positive vector z minimizing g(z) over product_i z_i=1. Existence follows since g(z)>=c_0 max_i z_i for some c_0>0 by norm equivalence, so sublevel sets on the product surface are compact and bounded away from zero.

At this interior point choose any supergradient p of the finite concave g, which exists on the open positive orthant. The minimum along every smooth curve on the product surface implies p.v=0 for each tangent v with sum_i v_i/z_i=0: indeed g(z(t))<=g(z)+p.(z(t)-z), and g(z(t))>=g(z) for both signs of t. Thus p_i z_i is constant. Positive homogeneity and the supergradient inequality at scaled copies of z give p.z=g(z), so p_i z_i=g(z)/n. By continuity the global upper tangent inequality extends to the closed cone; for a coordinate subset I we have

    g(z restricted to I) <= sum_{i in I} p_i z_i = |I|g(z)/n.

Set a_i=sqrt(z_i)/sqrt(g(z)), and take n vectors whose coordinate signs are the rows of H and magnitudes a_i. They are unit by unconditionality. Distinct rows agree on n/2 coordinates and disagree on n/2; their sum and difference each have magnitudes 2a_i on one half and zero elsewhere. The preceding inequality gives their squared norms <=4*(1/2)=2. This includes every 2-concave coordinate lattice with constant 1 in Hadamard orders, without requiring permutation symmetry.

### 3.3 Arbitrary symmetric norms in dyadic dimensions

If N is both sign- and permutation-invariant, define phi(j)=N(1^j,0^(n-j)). Suppose n=2^m. Choose k among 1,2,4,...,n maximizing phi(k)/sqrt(k). Partition the n coordinates into n/k blocks of size k. In each block use the k rows of a Sylvester Hadamard matrix of order k, with magnitudes 1/phi(k), and zero outside that block. For k=1 just use the coordinate vector. All n vectors are unit. Within a block (k>=2), each pair sum/difference has norm

    2 phi(k/2)/phi(k) <= sqrt(2)

by maximality of phi(k)/sqrt(k). Across different blocks (2k<=n), either sign has norm

    phi(2k)/phi(k) <= sqrt(2).

This proves the full inequality in every dyadic dimension for all symmetric norms, no convexity/concavity of g required. More generally the same argument works in any dimension n if there is a divisor k admitting a Hadamard matrix and the two displayed inequalities hold whenever the corresponding pair types exist.

The statements in this section are exact subcases, not a solution for general norms. Related literature on the two-vector *positive* lattice Schäffer constant (Rincón Villamizar–Oikhberg, arXiv:2505.16775) has different hypotheses and conclusions; no priority clearance is claimed.

## Lean scope

[Frame77.lean](../sims/Frame77.lean) checks six scalar declarations: sharp hyperplane threshold inequality and equality, truncation, algebraic threshold identity, rank-two count and residual dimension. Lean 4.36.0-rc2, ordinary kernel, all six use only propext, Classical.choice and/or Quot.sound. It does NOT formalize the real norm geometry, determinant-basis argument, separation, or concave supergradient theorem.
