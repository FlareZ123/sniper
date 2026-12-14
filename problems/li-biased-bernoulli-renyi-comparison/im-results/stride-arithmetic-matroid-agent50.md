# Unequal-stride blocks and a nonunimodular arithmetic-matroid criterion

Agent 50, 2026-12-14. Author-level theorem and full exact certificate; independent review and external priority pending. Extends the [threefold unimodular theorem](unimodular-threefold-sharp-endpoint-agent50.md), not the unrestricted Li conjecture.

## Statements

Let K be the full integer relation lattice of independent fair binomial count coordinates. Take any integer basis matrix U of K (columns are the basis). Group nonzero rows by parallel direction; after reflections, write each row in class G_j as s_i u_j, where s_i is a positive integer and u_j is a primitive integer row vector. Let U' have rows u_j, rank r. Zero rows factor independently.

1. If every parallel class has at least three coordinates and U' is totally unimodular, then L rho^2<=1. Thus equal strides, primitive original rows, and unimodularity of the entire original U are **not** required.
2. For arbitrary U', possibly nonunimodular and nonsaturated, a sufficient criterion is
   sum_(B row basis) |det U'_B| prod_(j in B) gamma_j prod_(j notin B) eta_j <=1,       (1)
   with explicit block constants below. In particular
   prod_j (||u_j||_2 gamma_j + eta_j)<=1
   suffices by Hadamard. This gives the sharp entropy conjecture on arbitrary-rank, arbitrary-direction relation lattices with sufficiently large parallel classes, quantitatively:
   gamma_j <= m_j(3/4)^(m_j-1), eta_j <= (3/4)^m_j,
   so it suffices that ||u_j||_2 m_j(3/4)^(m_j-1)+(3/4)^m_j<=1 for every j.
   The same conclusion holds for direct sums and independent coordinates. This is a sufficient condition, not asserted necessary.

Here L=|supp S|, rho=max P(S=x), and a class of size m has stride-vector quotient chains (differences are integer multiples of s=(s_i)). Write M_i=n_i+1, P_j=prod M_i, b_i=min(s_i,M_i)/M_i, a_j=1-prod(1-b_i). Its internal profile count is P_j a_j, since the unique first box element of a chain is precisely one whose predecessor by s is outside. Each profile is a consecutive interval of shifts, with total lengths P_j. For its unnormalized binomial-product mass sequence g_j(h)=prod_i f_(n_i)(x_i+s_i h), set gamma_j=P_j a_j sup_profiles ||g_j||_1^2, eta_j=P_j sup_profiles ||g_j||_infty^2.

## 1. Uniform unequal-stride block estimate

**Lemma.** For every block of at least three coordinates, gamma+eta<=1, without any restriction on positive integral strides.

First take exactly three. Put beta_i=1/M_i, B=sum beta_i, a0=1-prod(1-beta_i). If some s_i>=M_i each chain has at most one element, so gamma<=eta and gamma+eta<=2(3/4)^3<1. Otherwise b_i=s_i beta_i and a=1-prod(1-s_i beta_i). With
  u=sum_i (s_i^2-1)beta_i >=0,
the union bound for coordinate increases and s_i^2-1>=(3)(s_i-1) give
  a <= min(1,a0+u/3).                                             (2)
The pointwise Gaussian envelope and parity constants from the preceding paper apply to x_i+s_i h instead of x_i+h. Completing the square has total Gaussian coefficient B+u, so
  gamma+eta <= E + D min(1,a0+u/3) Theta(B+u)^2,                   (3)
where E=prod c_i(beta_i), D=prod d_i(beta_i), c_e=2/(3-beta), c_o=2/(3+2beta), d_e=c_e, d_o=c_o(1+beta+3beta^2/5), and Theta(x)=sum_(h in Z)exp(-2x h^2). The bound on shifted Gaussian sums is the same Poisson argument as in the equal-stride proof.

For x>0 define the rational upper-bound function
  F(x)=[1+2R(x)/(1-R(x)^3)]^2,
  R(x)=1/[sum_(j=0)^16 x^j/j!].
F is decreasing. From the direct theta sum and its Poisson dual, respectively,
  Theta(x)^2 <= F(2x),
  x Theta(x)^2 <= (11/7)F(49/(10x)).                              (4)
Both statements follow using k^2>=1+3(k-1) in the tail and the positive exponential Taylor sum. All factors are strictly positive in their intended domain.

Here is an exact four-variable continuous-domain certificate for (3). For a beta box with lower/upper vectors l,h, denote B_l=sum l, B_h=sum h, A_h=1-prod(1-h_i), R_l=(1-prod(1-l_i))/B_l (define 1 if B_l=0). Let the u interval be [p,q]. Bound E by evaluating even c at h and odd c at l, and D at h (all d increase). The quotient a/(B+u) is bounded by
  V=(B_h R_l+p/3)/(B_h+p),
with value 1 if denominator is zero. Indeed a0/B decreases coordinatewise, is at least 1/3, and (a0+u/3)/(B+u) is a convex combination of a0/B and 1/3 with first weight B/(B+u). Also a<=1 gives V<= bound 1/(B_l+p) in the sense that we can replace V by min(V,1/(B_l+p)) when the latter denominator is positive. Thus the product a Theta(B+u)^2 in (3) is bounded by the minimum of
  V*(11/7)*F(49/[10(B_h+q)])
and, when B_l+p>0,
  min(1,A_h+q/3)*F(2(B_l+p)).
Both are valid upper bounds on the entire box, using (4).

The four parity patterns have beta domains [0,1/3] for even and [0,1/2] for odd. On u in [0,4], the exact rational recursive certificate uses midpoint bisections in the fixed index order [u,u,beta1,beta2,beta3,u,beta1,beta2,beta3,u,beta1,beta2,beta3], terminating a box as soon as its upper bound in (3) is <=1. All four roots close: respectively 35,28,33,45 leaves, 278 total visited nodes, depth at most 10. Maximum exact bounds are <1 (rounded display 0.999777612,0.997858473,0.999756933,0.997401322). For u>=4, use a<=1, Theta(B+u)^2<=F(8), and global parity extrema of E,D. The four exact tail upper bounds are also <1 (rounded 0.844319,0.839688,0.844490,0.858569). [StrideGaussian50.lean](../sims/StrideGaussian50.lean) independently checks the finite rational box-cover tree and all tails by kernel decide, with only propext; [stride_gaussian50.py](../sims/stride_gaussian50.py) verifies the same recursive cover with exact Fraction arithmetic. The continuous reduction, not point sampling, proves the full inequality.

For m>3, order coordinates by decreasing b_i=min(s_i,M_i)/M_i. Add a factor with b no larger than any preceding b. The old a satisfies a>=2b-b^2. The new a'=a+(1-a)b therefore obeys a'/a<=1+(1-b)/2<=1+(1-beta)/2<=1/(M alpha_n^2), since b>=beta. Dropping the new factor to its peak shows gamma'<=gamma and eta'<=eta. Start with the three largest b's. This proves the lemma.

## 2. Arbitrary arithmetic quotient support bound

For clarity, no total unimodularity is assumed in this subsection. Let K'=U' Z^r inside Z^k and K_sat=span_R(U') intersect Z^k. Its finite index g=[K_sat:K'] is the torsion size. Take an integer basis of K_sat, extend it to an integer basis of Z^k (e.g. Smith normal form), and let A be the resulting free quotient map to Z^(k-r). Write d=k-r. For row basis B and complementary column basis J of A,
  |det U'_B| = g |det A_J|.                                      (5)
This is the complementary-minor identity for a unimodular completed basis matrix and its inverse: write U'=V T with V the primitive basis and |det T|=g; the quotient A consists of the last d inverse rows of the completed basis [V W].

For fixed internal profiles, quotient shifts vary in a box of interval lengths ell_j. Their free image is contained in the integer points of the zonotope sum_j [0,ell_j-1] A_j, up to translation. Each free value has at most g torsion refinements. We only need an upper bound (unlike the TU case, not every integer point need have a box preimage).

For arbitrary integer columns A_j the zonotope lattice count is
  sum_(I independent) m(I) prod_(i in I)(ell_i-1),                 (6)
where m(I) is the index of the generated sublattice in the saturation of its real span; m(empty)=1. Here is a deletion-contraction proof, not an appeal to a numerical volume approximation. For a nonzero column w, write w=h v with v primitive. Adding segment [0,m]w to a zonotope increases each nonempty real interval fiber over a quotient lattice point modulo Z v by exactly mh lattice points. Thus E(Z+[0,m]w)=E(Z)+mh E(pi Z). Independent subsets containing w correspond to independent projected subsets I; their lattice index is h times the projected index, by the exact sequence of saturated spans along Z v (the generated sublattice's intersection with Z v is precisely Z w). Zero columns do nothing. Induction proves (6).

Average (6) over the independent internal-profile choices, as before sum ell_j=P_j and number of profiles=P_j a_j. This gives
  L/P <= g sum_(I independent) m(I) prod_(i in I)(1-a_i) prod_(j notin I)a_j.
Every independent I extends to a column basis J of A. Its index m(I) divides |det A_J|: complete a basis of its saturated sublattice to the ambient lattice and compute the block determinant. By (5), g m(I) is at most the sum of |det U'_B| over row bases B disjoint from I. Exchange the sums. For fixed B every subset I of its complement is independent, and summing the products over those subsets cancels the Bernoulli factors there. Consequently
  L/P <= sum_(B row basis) |det U'_B| prod_(j in B)a_j.             (7)

For concentration, on a fiber sum prod g_j(h_j+u_j z) over z in Z^r. On any row basis B the parameter tuple is injective (not necessarily onto); dropping the other factors to their maxima and summing over all integer basis tuples gives exactly the earlier bound
  rho^2 P prod_(j in B)a_j <= prod_(j in B)gamma_j prod_(j notin B)eta_j.
Multiply (7) termwise to obtain (1). When U' is TU, every nonzero determinant equals one; the sum is at most prod_j(gamma_j+eta_j)<=1 by the new stride lemma. For nonunimodular U', Hadamard gives the stated product criterion.

Finally the crude quantitative gamma bound follows by retaining just the progression sum of the coordinate with largest b_i. The rank-one residue lemma gives M_i b_i R_(n_i)(s_i)^2<=1. All other normalized peak-square factors are <=3/4, while a/b_i<=m. Thus gamma<=m(3/4)^(m-1), and eta<=(3/4)^m. This tends to zero exponentially in class size, with a polynomial prefactor for gamma. It gives an explicit sufficient class length for every fixed primitive row direction, including arbitrarily nonunimodular configurations.

## Scope

All probability and arithmetic-lattice arguments are prose proofs; only the indicated rational interval certificate is Lean-checked. This fully solves the sharp entropy inequality on the stated classes, including unequal-stride TU primitive directions and arbitrary nonunimodular directions with sufficient block multiplicity. General lattices with short parallel classes or large determinants not absorbed by (1) remain open. No original-solution increment.
