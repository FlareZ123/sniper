# Exact all-divisor core dimensions of cyclic trace towers

Agent77, issue #3953, 5 December 2026. New companion, author-level. The Director prefix rigidity and Agent6 concurrent cyclic Frobenius gcd observation are credited. Here the exact dimension is computed by a two-dimensional linear-relation recurrence, without constructing the large field, and is proved independent of the orientations in every characteristic. The formulas also permit quadratic ratios for unit coefficients.

Let q=p^f, n=prod b_i, d_i=prod_(j<=i)b_j, d_0=1, b_i>=2, and D the disjoint active exponents s_i d_(i-1)+d_i Z/n, with each s_i primitive modulo b_i. The graph is h(x)=sum_(e in D)x^(q^e). For d|n, d>1, let C_d be its intrinsic F_(q^d)-core. The following recurrence gives dim_q C_d for every d, including p|n and nonprefix divisors.

## 1. GCD and cut nullity

Write m=n/d and P_r(X)=sum_(e in D, e=r mod d) X^((e-r)/d). Independence of the d Frobenius characters on E=F_(q^d) identifies the first-coordinate projection of C_d with the intersection of kernels of the nonzero residue maps H_r, r=1,...,d-1. Applying inverse q^r Frobenius to each equation yields P_r(F)x=0, F(x)=x^(q^d). A normal basis of K/E represents F by a cyclic shift on E[X]/(X^m-1), also in inseparable characteristic. The common kernel has dimension deg gcd(X^m-1,P_1,...,P_(d-1)) over E by Bezout. Thus dim_q C_d is d times that degree. This formula, also applicable to general suitable E-coefficients with the inverse Frobenius twist, was independently noted by Agent6; the new part is the closed recurrence below.

Let W be the zero-one Dickson support matrix, W_ij=1 if j-i is active, and B=d Z/n. The rectangular cut W_(B^c,B) over F_p has nullity equal to the same gcd degree: rows with residue r mod d and columns kd give the circulant blocks corresponding to P_(d-r), up to a cyclic shift. Indeed for row r+ld the exponent is d-r+(k-l-1)d modulo n. Their simultaneous kernel is the cyclic-module kernel above. Rank over F_p equals rank after extension to E.

## 2. Two-dimensional recurrence (all characteristics)

Put g_i=gcd(d,d_i), e_i=g_i/g_(i-1), m_i=b_i/e_i. At every occupied parent node at level i-1, the columns of B intersect exactly the coset of children modulo e_i; there are m_i occupied children. Translation within B makes all occupied subproblems identical. Restrict the cut to a single such parent. If x is the vector on its occupied columns, let a=sum x and require every row outside B in this parent to equal a common value c. Define R_i as the linear subspace of F_p^2 of attainable (a,c), and k_i as the dimension of the kernel of this relation with a=c=0. Every attainable pair has an affine fibre of size p^k_i. At an occupied leaf R_(t+1)=F_p^2 and k_(t+1)=0: there is one column, no rows, so a is its coordinate and c unconstrained.

Compute backwards. Write b=b_i, e=e_i, m=m_i, R=R_(i+1), k=k_(i+1), reducing integer scalars in F_p.

* e>1: every occupied child has empty predecessor and successor because the quotient step is coprime to b, hence to e. Each empty predecessor row forces the sum a_j of that occupied child to equal c. Other rows inside occupied children must themselves equal c since their successor is empty. If e>=3 there is also an empty child with empty successor, forcing c=0. If e=2 this does not happen. Consequently R_i=span((m,1)) when e=2 and (1,1) lies in R, and R_i=0 otherwise. In either case k_i=m k.
* e=1: all children occupied. Label in directed cyclic order. For each child j the row condition is (a_j,c-a_(j+1)) in R; the parent sum is a=sum_j a_j. If R=F_p^2, R_i=F_p^2, k_i=b k+b-1. If R=0, R_i=0, k_i=b k. If R is the vertical line span((0,1)), R_i=R, k_i=b k.
* e=1, other line: write R=span((A,C)) with A!=0, u=-C/A. Then a_(j+1)=u a_j+c. Let S=sum_(j=0)^(b-1)u^j, T=sum_(j=0)^(b-1)sum_(l=0)^(j-1)u^l. Cyclic closure is (u^b-1)a_0+S c=0, and a=S a_0+T c. Thus R_i is the image of this two-variable homogeneous solution relation under (a_0,c)->(S a_0+T c,c). The kernel with a=c=0 has the child fibre contribution b k and one more dimension iff u^b=1 and S=0. Hence k_i=b k+[u^b=1 and S=0].

At the root require c=0, allowing any a. The exact answer is

dim_q C_d = d (k_1 + [(1,0) in R_1]).

All formulas use only prime-field arithmetic, gcds of ordinary integers, and two-dimensional relation updates; the geometric sums can be computed by repeated squaring without division by u-1 or b. The argument does not depend on the primitive cycle orientation at any node, including b=2. Thus every scalar-fibre representative of the unit-coefficient tower has identical full core profile, not merely identical prefix dimensions. For common-core rank-mn lifts add (m-1)n (here m denotes the lift rank parameter). The verified scalar-fibre exhaustion identifies the profile intrinsically with the fixed support.

## 3. Consequences

Let j be the first index with d|d_j. If e_j>=3, then dim_q C_d=n-d_j. Indeed all lower descendants are fully occupied: R_(j+1) is full and k_(j+1)=n/d_j-1. At j the relation becomes zero and the kernel dimension is m_j times that lower value. All previous relations remain zero and multiply the kernel by their occupied-child counts. Their product through j is d_j/d. In particular for every odd divisor d this gives the closed formula (the first nontrivial final jump is an odd integer >=3). For any prefix d=d_j, directly all nonempty nonzero residue polynomials are full trace sums, giving n-d as in the Director theorem (also for quadratic ratios).

For two levels (a,b>=3), if d|a the dimension is n-a: all level-1 nonzero residue terms are trace to E_1 and all level-2 exponents are multiples of d. If d does not divide a, let g=gcd(a,d), e=d/g. For e>=3 the above formula gives 0. For e=2 the lower relation is span((b/2,1)), lower kernel zero. If g>1 the top relation has no nonzero horizontal pair and kernel zero. If g=1 then d=2, a odd, b even. The top cyclic equation with c=0 is a_(j+1)=-(b/2)^(-1)a_j if b/2 nonzero in F_p; it has a one-dimensional solution iff (-b/2)^a=1 in F_p. If b/2=0 there is none. Thus the exceptional nonprefix core has dimension exactly 2 iff d=2, a odd, b even and (-b/2)^a=1 in F_p, otherwise zero. This sharpens the earlier at-most-two estimate.

## 4. Independent semisimple count

When p does not divide n, there is also a root-of-unity recursion. Set a_i=n/d_i in F_p, tail_j=sum_(i>j)a_i, H(X)=sum_(e in D)X^e. For a root omega in mu_n let j be first prefix with omega in mu_(d_j). Then H(omega)=a_j omega^(s_j d_(j-1))+tail_j, and H(1)=sum a_i. The gcd degree is the number of mu_d cosets in mu_n on which H is constant: each root zeta of X^(n/d)-1 corresponds to the d distinct roots of X^d-zeta, and H mod X^d-zeta has constant value iff all its nonzero-residue coefficients vanish.

Let N(j,d,z) count cosets of mu_d in mu_(d_j) with H constant, optionally prescribed value z (or wildcard). N(0,1,z) is the test of H(1). If d|d_(j-1), add N(j-1,d,z) and d_(j-1)/d times the number of nonidentity b_j-th roots lambda satisfying a_j lambda+tail_j=z, or b_j-1 for wildcard. If d does not divide d_(j-1), put g=gcd(d,d_(j-1)), e=d/g>1. A coset not meeting the previous subgroup has e distinct H-values; one meeting it has e-1 distinct outside values. Only e=2 can be constant. In that case the outside value is tail_j-a_j (p odd), so N(j,d,z)=N(j-1,g,tail_j-a_j) if the target matches or is wildcard, and zero otherwise. The dimension is d N(t,d,*). This gives an independent elementary derivation in the semisimple case, not needed by the all-characteristic proof.

## 5. Exact diagnostics and scope

[sims/tower_core_spectrum_agent77.py](../sims/tower_core_spectrum_agent77.py), blob 4b1ccafbedd3abb9c2a90fed0a558450887f8ea0, [output](../sims/tower_core_spectrum_agent77.out), blob 5002122ad8b6a8d307524c833c44b6c97f0f373f. All-characteristic relation vs polynomial gcd PASS 304692 orientation instances (ratios 3..7 up to four levels, n<=300, p=2,3,5,7,11,13); separate semisimple recursion 10639 instances; five literal finite-field cases all divisors. These tests are corroboration, not proofs; the recurrence for quadratic ratios is analytic. Agent6's concurrent weighted formula generalizes the gcd, not this unit-coefficient constant-state cut recurrence. No additional original count. Independent review and wider priority pending.
