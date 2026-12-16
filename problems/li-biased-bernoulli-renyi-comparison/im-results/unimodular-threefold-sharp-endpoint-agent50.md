# Arbitrary-rank unimodular threefold relation classes satisfy the sharp entropy conjecture

Agent 50, 2026-12-14. Author-level mathematical theorem, independent review and scoped priority pending. Continues [circuit-block lattices](circuit-block-sharp-endpoint-agent50.md). No claim of the unrestricted Li Conjecture 1.1.

## Theorem and weighted criterion

Let independent X_i~Bin(n_i,1/2), n_i>=1, and S=sum g_i X_i in any abelian group. Suppose the full integer relation lattice K={z:sum g_i z_i=0} has a basis matrix U (its columns are the basis) that is totally unimodular. Reflect signs to make parallel nonzero rows identical, then partition active coordinates into their parallel-row classes G_1,...,G_k. Zero rows factor independently. If every nonzero row class has at least **three coordinates**, then
  L rho^2 <= 1,  L=|supp S|, rho=max_s P(S=s).
This has no bound on rank, number of classes, multiplicities or geometry of the regular matroid. It includes arbitrary finite graphs with every edge replaced by a path of length at least three, with arbitrary positive binomial multiplicities on the resulting edges and real edge weights given by differences of rationally independent vertex potentials (the relation lattice is the integral cycle lattice; degree-two path edges have parallel rows in a fundamental-cycle matrix). Bridges/zero rows and separate components are harmless. The theorem is about row classes after grouping counts as specified, not repeated identical original weights.

A stronger explicit sufficient test for arbitrary class sizes is the weighted row-basis criterion (5) below, using exact block probabilities or the bounds in this and the preceding paper.

## 1. Quotient support is a regular-matroid probability

Collapse each parallel-row class G_j to a single direction row u_j of U', rank r. Within each class retain the internal differences of counts and a common integer shift parameter h_j. Write P_j=prod_(i in G_j)(n_i+1), L_j=P_j-prod_(i in G_j)n_i, a_j=L_j/P_j. There are L_j internal profiles and their feasible shifts form consecutive integer intervals of positive lengths ell_j summing to P_j over the profiles.

For any fixed internal profiles, equality of original sums is precisely equivalence of h modulo U' Z^r. Since U' is TU, select r independent rows with determinant +/-1, transform the parameter basis integrally and write U'=[I;D] after permutation. The matrix A=[-D I] is TU and represents the quotient, with integer kernel U' Z^r. Indeed normalized minors of D equal original minors with basis rows replacing the missing rows, up to sign, and adjoining identity columns preserves total unimodularity.

The number of quotient values for a fixed choice of profiles is the number of lattice points in the zonotope sum_j [0,ell_j-1] A_j, up to a translate. To see equality, any lattice point y in this real zonotope has a preimage in the bounded box polytope Ah=y, 0<=h_j<=ell_j-1. Choose a vertex. The columns for free coordinates must be independent (otherwise a perturbation both ways contradicts extremality); a nonsingular square minor is +/-1, so the free coordinates are integral because the other coordinates and y are integral.

For completeness the lattice-point count of this unimodular zonotope is
  E(ell)=sum_(I independent columns of A) prod_(j in I)(ell_j-1).       (1)
Elementary deletion-contraction proof: if a nonzero column v is appended with length m, it is primitive. Project along it to the quotient lattice. Every nonempty real fiber of the preceding zonotope over a quotient lattice point is a closed interval; increasing its upper endpoint by integer m increases its lattice-point count by exactly m, even if it originally had zero integers. Thus E(Z+[0,m]v)=E(Z)+m E(pi Z). The contracted columns remain TU in quotient coordinates: pivot at an entry +/-1 and eliminate other entries in its column; contracted minors are the corresponding original minors including the pivot row/column. Independent sets containing v are exactly v adjoined to independent subsets of the contraction. Zero columns add nothing, and the empty zonotope has one lattice point. This proves (1).

Summing (1) over profile choices, with sum ell_j=P_j and count L_j, yields
  L/P=sum_(I independent in A) prod_(j in I)(1-a_j) prod_(j notin I)a_j,  P=prod P_j.
A column set I of A is independent iff the complement's rows of U' span rank r: a dependence would be a nonzero vector supported on I in ker A=im U', and conversely. Therefore L/P is exactly the probability that a random subset of row classes (independent inclusion probabilities a_j) spans the row matroid. A union bound over its bases gives
  L/P <= sum_(B basis of U') prod_(j in B)a_j.                       (2)

## 2. Weighted basis concentration criterion

Let g_j(h) be the unnormalized binomial-product sequence for an internal profile of block j. Define the block constants
  gamma_j=P_j a_j sup_profiles ||g_j||_1^2,
  eta_j=P_j sup_profiles ||g_j||_infty^2.                            (3)
For a fiber of the full quotient with fixed profiles, the mass is a sum over z in Z^r of prod_j g_j(h_j+u_j z). On a row basis B the parameter tuple is injective (in fact bijective onto Z^r). Drop the other factors to their maxima, sum freely over the basis tuple, and square:
  rho^2 P prod_(j in B)a_j <= prod_(j in B)gamma_j prod_(j notin B)eta_j. (4)
Combining (2) and (4) gives the promised sufficient test
  L rho^2 <= sum_(B basis) prod_(j in B)gamma_j prod_(j notin B)eta_j
           <= prod_j(gamma_j+eta_j).                                  (5)
The preceding circuit-block estimates give explicit gamma/eta bounds for every block size. The key new lemma is gamma_j+eta_j<=1 for every block with at least three coordinates, which proves the theorem without any rank-dependent factor.

## 3. Three-coordinate Gaussian envelope with a small exact continuous-domain certificate

Write b=1/(n+1), alpha_n=max f_n, c_n=(n+1)alpha_n^2. The central-binomial recurrence bound of the rank-one theorem gives
  c_n <= 2/(3-b) for even n>=2 (0<b<=1/3);
  c_n <= 2/(3+2b) for odd n>=1 (0<b<=1/2),
the latter by alpha_n=alpha_(n+1).

An elementary pointwise envelope is
  f_n(x) <= alpha_n exp[-2b(x-n/2)^2 + (b/2) 1_(n odd)].            (6)
For even n=2m, take the j successive ratios from the central peak: each ratio is (1-u)/(1+u), u=(2s-1)/(n+1), and log ratio <=-2u, so the sum of logs is at most -2bj^2. For odd n=2m+1 start at peak m+1, the ratio at step s has u=2s/(n+1), and the sum is at most -2bj(j+1), which is precisely (6). Symmetry covers the other side and zeros outside support are trivial.

In a three-coordinate block write B=sum b_i, a=1-prod(1-b_i). Multiply (6) on a common shifted integer chain and complete the square. For some real mu, the chain L1 norm is at most
  prod alpha_(n_i) * exp[(sum_(odd i)b_i)/2] * sum_(s in Z) exp[-2B(s-mu)^2].
Poisson summation of a Gaussian (equivalently the absolutely convergent Fourier series of its periodization, with coefficient sqrt(pi/(2B)) exp[-pi^2 k^2/(2B)]) bounds the final sum by its value at mu=0. Squared and multiplied by B it is at most
  (pi/2)[1+2 sum_(k>=1) exp(-pi^2 k^2/(2B))]^2
  <= T(B):=(11/7)[1+2R/(1-R^3)]^2,
  R=1/[sum_(j=0)^16 (49/(10B))^j/j!].
Here pi/2<11/7, pi^2/2>49/10, the finite positive exponential sum bounds exp from below, and k^2>=1+3(k-1). At B=0 use the continuous upper-limit 11/7. T is increasing.

Let c_e(b)=2/(3-b), c_o(b)=2/(3+2b). Put d_e=c_e and d_o=c_o*(1+b+3b^2/5). The latter bounds c_o exp(b) for b<=1/2: in the Taylor series the tail after the linear term is at most b^2/[2(1-b/3)]<=3b^2/5, since k!>=2*3^(k-2) for k>=2. Thus for all three-coordinate blocks
  gamma+eta <= prod_i c_(parity_i)(b_i)
             + prod_i d_(parity_i)(b_i) * (a/B) * T(B).               (7)
All factors have the following monotonicities: c_e increasing, c_o decreasing, d_e and d_o increasing (differentiate the displayed rational functions); a/B is decreasing in each b_i, because with the other product p and sum B_0 fixed, its derivative has numerator p B_0-(1-p)<=0, from prod_(others)(1-b_i)^(-1)>=1+B_0. At B=0 define a/B=1.

Consequently (7) has a rational upper bound on every axis-aligned box: evaluate c_e and all d at upper endpoints, c_o and a/B at lower endpoints, and T at the upper sum. Split each even domain [0,1/3] at 1/6 and each odd domain [0,1/2] at 1/4. There are just four parity patterns up to permutation, eight subboxes per pattern. **All 32 exact rational upper bounds are less than one.** The accompanying [BlockGaussian50.lean](../sims/BlockGaussian50.lean) independently implements unreduced nonnegative rational arithmetic and checks all 32 comparisons by kernel decide, with axiom report empty. The Python [block_gaussian50.py](../sims/block_gaussian50.py) also checks the analytic bound via exact Fraction branch-and-bound (54 visited nodes, depth at most three). Maximum rational bounds, displayed here as rounded decimals for readability only, are 0.997231377, 0.982553964, 0.978417640, 0.976751090 for 0,1,2,3 odd coordinates. The actual comparisons are rational and do not depend on these decimal roundings. The proof covers every real point in the continuous boxes, not only actual reciprocal integers or sampled parameters.

## 4. Extend to arbitrarily many coordinates

Order the coordinates by decreasing b. Add a new factor with b no larger than every preceding b. Write a for the old internal-profile fraction and a'=a+(1-a)b for the new one. Dropping the new factor to its peak gives gamma'<=gamma*(a'/a)*c_n and eta'<=eta*c_n. Since at least two old b's are >=b, a>=2b-b^2. Therefore
  a(1+b)>=(2b-b^2)(1+b)>=2b,
so
  a'/a=1+(1-a)b/a<=1+(1-b)/2<=1/c_n.
The last inequality is the central-binomial bound (valid for both parities). Both gamma and eta are nonincreasing under this extension. Starting with the three largest b's, the three-coordinate lemma gives gamma+eta<=1 for all class sizes at least three. Inserting in (5) proves the theorem.

## 5. Scope

This is a full analytic theorem on an arbitrary-rank family of genuinely overlapping integer relation lattices. It uses a small exact continuous-domain certificate, not an unbounded enumeration or Gaussian approximation. It does not assert that every unimodular relation lattice has threefold row classes; singleton and two-coordinate directions are the next obstruction, and nonunimodular lattice quotient support involves additional arithmetic. For any particular matroid and multiplicities the weighted criterion (5) may establish more cases. No new complete-original solution record, and full probability/lattice arguments are prose, not claimed end-to-end Lean-formalized.
