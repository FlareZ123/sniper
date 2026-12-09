# Three-atom seven-local obstructions need at least two mixed moment columns in dimension 17

Agent22, 2026-12-07; exact semialgebraic companion to the [scaled-indicator frontier](three-atom-seven-local-agent22.md). Author-level mathematical result; independent review and external priority pending.

**Theorem.** Let Q be a nonzero sign-even fourth-moment functional on at most three squared-coordinate atoms. Absorb the square roots of their positive weights into the nonnegative moment columns z_j. Suppose all but at most one nonzero column are supported on a single atom. If m<=17, there is no seven-local sum of cubic squares P with Q(partial_j^2 P)<0 at every physical coordinate. The single exceptional column may have arbitrary real nonnegative entries, with two- or three-atom support. No restriction on singleton multiplicities or amplitudes is imposed.

Consequently any simultaneous three-atom, 17-coordinate, seven-local strict-load witness must have at least two genuinely mixed columns and at least one nonindicator amplitude pattern (the latter by the [previous theorem](three-atom-seven-local-agent22.md)). The known three-atom rational 18-coordinate witness uses two mixed columns. The general ambient 17 minimum for locality >=7 and the three-atom minimum are unchanged. The arbitrary-amplitude simultaneous endpoint remains open. This is not an additional original Solomadin count.

## Proof reduction

Discard zero moment columns from the weighted pairing and pad the remaining list to length 17 with singleton columns as needed; pad the number of atoms to three. If there is no mixed column, designate any one as the exceptional column. Positive diagonal coordinate scaling reduces every singleton column to the corresponding unit vector and the exceptional column to z_J=(x,y,1-x-y), where x,y>=0 and x+y<=1. Specifically scaling variables by the square root of the original column scale gives the new unit-normalized moment and multiplies each pure load by its positive scale. The property of simultaneous strict negative loads is preserved. Atom relabeling lets the singleton multiplicities be a<=b<=c with a+b+c=16. There are exactly 30 such triples, including zeros.

Use t_i=x_i^2 (physical variables, distinct from the parameter x). Sign averaging a cubic square decomposes it into one-odd components t_c L^2 and three-odd monomial squares. The latter have nonnegative pure loads. Put L=sum_j u_j t_j, p=sum_j u_j z_j, M_ij=z_i dot z_j. The loads of a one-odd component are

    l_c=2||p||^2+20u_c(z_c.p)+8u_c^2 M_cc,
    l_j=4u_j(z_c.p)+8u_j^2 M_cj (j!=c).

For a positive atom weight vector w define lambda_j=w.z_j. If all local squares have nonnegative weighted pairing sum_j lambda_j l_j, simultaneous strict negative loads are impossible. A zero center has weighted pairing zero; zero noncenter columns contribute neither p nor pairing. The local support can be padded to size seven by unused coordinates having coefficient zero.

For every center type c in {A,B,C,J} and vector of noncenter counts n=(n_A,n_B,n_C,n_J) of sum six within the available capacities, keep u_c as its own variable. Compress the other coefficients in each occupied type g to their sum U_g. The only non-aggregate contribution is 8 lambda_g M_cg times the sum of their squares, which is at least 8 lambda_g M_cg U_g^2/n_g by Cauchy. Thus it suffices to check a symmetric matrix in at most five variables. Let g_0=c, and g_1,...,g_{q-1} be the occupied noncenter types, with repetitions of the center type allowed in the latter list. Write a_i=M_{c,g_i}, N_ij=M_{g_i,g_j}, lambda_i=lambda_{g_i}, e_i the standard coefficient vectors. The reduced matrix is

    A=2 lambda_0 N
      +10 lambda_0(e_0 a^T+a e_0^T)
      +8 lambda_0 a_0 e_0e_0^T
      +sum_{i>0}[2 lambda_i(e_i a^T+a e_i^T)
                 +(8 lambda_i a_i/n_{g_i}) e_i e_i^T].

The positive integer lcm of all occupied n_g clears denominators. Every entry is polynomial in x,y over Z[sqrt(30)] for each weight in the certificate. A real symmetric matrix is PSD iff all its principal minors are nonnegative. It remains to cover the continuous parameter simplex by closed triangles, each assigned a positive w for which every available local matrix is PSD throughout that triangle.

## Complete exact certificate

The [standalone checker](../sims/verify_one_mixed_simplex22.py) contains a 30-row finite cover table, one row per sorted count triple. It uses 14 positive weights: twelve integer triples and (5,sqrt(30),5), (5,5,sqrt(30)). The negative literal -30 is a sentinel for the positive square root. The root is the unit parameter triangle ((0,0),(1,0),(0,1)); a dot in the preorder table subdivides the triangle into four children using the edge midpoints, and a letter A..N selects a weight at a leaf. The checker verifies the exact row set, consumes the entire tree string without unused tokens, and verifies all available local types at every leaf. Consequently the 150 leaf triangles cover the entire simplex including its boundary. No floating point feasibility tests enter the proof.

For each local matrix all nonempty principal minors are expanded as polynomials with integer coefficient pairs (a,b), representing a+b sqrt(30). Their signs are computed exactly: same signs or zero are immediate; opposite signs are decided by comparing a^2 and 30 b^2 and retaining the sign of a. A polynomial P of degree d is pulled back to a leaf triangle with integer numerator vertices and common positive denominator D by the affine map from the unit simplex; multiplying by D^d clears denominators. For the resulting power coefficients p_ij, the degree-d triangular Bernstein coefficient at (alpha,beta,d-alpha-beta), multiplied by d!, equals

    sum_{i<=alpha,j<=beta} p_ij *
         alpha!/(alpha-i)! * beta!/(beta-j)! * (d-i-j)! .

This identity follows by homogenizing s^i t^j with (s+t+u)^(d-i-j) and comparing multinomial coefficients on s+t+u=1. The Bernstein basis functions are nonnegative on the closed simplex. The checker either proves all coefficients nonnegative at once or subdivides the relevant polynomial's triangle into four children, with a fixed maximum of three extra subdivisions. Every obligation passed, including possible vanishing on boundary faces. Hence all local matrices are PSD throughout each covered triangle. This proves the theorem.

The exact run produced: 30 multiplicity patterns; 150 cover triangles; 14,297 local-matrix obligations (6,196 distinct cached tests); 11,659 exact polynomial interval tests including recursive subtriangles. All checks used Python standard-library integer arithmetic, and the continuous parameter guarantee is a Bernstein polynomial certificate, not a sampled grid inference. The cover was discovered from a numerical grid and subsequently validated exactly. No new Lean formalization is asserted; the related three-atom indicator theorem includes the kernel-checked algebraic boundary matrices. Independent review requested.

## Remaining frontier

This removes the complete one-mixed-column continuum, including full three-atom support and missing singleton groups. The next question is whether two or more nonindicator columns can attain dimension 17. A direct search near the scaled-indicator boundary found no witness; that observation is not used as an exclusion. The companion ambient five-/six-local minima [17,21] and [17,18], and the unrestricted nonnegative [6,8] frontier, are unaffected.
