# P4 companion: exact lattice-point formula and growth exponent

For fixed k>=9, the source H(k,N) counts affine classes of MSTD k-sets contained in [0,N]. There is an effective finite rational-polytope formula, giving a polynomial-order asymptotic with a rational coefficient times a reciprocal zeta value. This does not yet evaluate the exponent or volume constants for general k; record as a structural P4 advance, not another completed original count.

Let x=(x_1,...,x_(k-1)), x_0=0, 0<x_1<...<x_(k-1). Enumerate all partitions pi of the unordered pair-sum index set (including doubles). For each, let V_pi be the real linear subspace defined by its within-class equalities, and Lambda_pi=V_pi intersect Z^(k-1). Discard partitions for which the strict-order cone in V_pi minus the cross-class equality hyperplanes is empty, or whose sum and ordered-difference counts (the latter determined by rearrangement of the partition) fail MSTD. Feasibility is exact and finite: test rational linear strict inequalities in the order cone, and test that no forbidden hyperplane contains V_pi. A nonempty open subset of V_pi cannot be covered by finitely many proper hyperplanes. Let d_pi=dim V_pi; it is positive for surviving partitions.

Let L_pi(N) count lattice points of Lambda_pi with exact partition pi, strict order and last coordinate <=N. This equals the lattice count in the closed rational polytope cut out by weak order and last coordinate <=N, minus all forbidden order-boundary and cross-class hyperplanes, by finite inclusion-exclusion. Each intersection is again a rational polytope dilated by N. Thus L_pi is an effectively computable Ehrhart quasipolynomial (for positive integer N), with leading term c_pi N^d_pi and error O_pi(N^(d_pi-1)), where c_pi>0 is the rational volume of the unit polytope normalized by its lattice. The polytope is bounded and full-dimensional in V_pi: strict order gives an open cone, whose truncation has interior, and removed hyperplanes have measure zero.

Every affine class has precisely two primitive, strictly ordered, min-zero integer representatives, A and max(A)-A. Indeed rational slope between primitive sets must be +/-1 by clearing the denominator and using gcd one in both directions. The two representatives cannot agree for MSTD, since symmetry would give A+A a translate of A-A. Normalization of any class represented in [0,N] gives diameter <=N; conversely its primitive representative lies in that interval.

Dilation by an integer j preserves order and partition, and x has all coordinates divisible by j precisely when x/j belongs to the saturated lattice Lambda_pi. Mobius inversion therefore gives the exact formula

H(k,N) = (1/2) sum_pi sum_(j=1)^N mu(j) L_pi(floor(N/j)).

All ingredients are finite and algorithmically exact, including the dimension and rational volumes (integer nullspaces, triangulation or inclusion-exclusion). This avoids a cutoff in possible affine shapes, and treats reflection without overcounting.

For d>=2, the primitive lattice count is c_pi N^d/zeta(d)+O_pi(N log N) at d=2, or O_pi(N^(d-1)) at d>=3: sum the Ehrhart error over j, replace floor(N/j)^d by (N/j)^d with error O((N/j)^(d-1)), and bound the tail of sum mu(j)/j^d absolutely by O(N^(1-d)). For d=1 the unique positive primitive lattice vector on the allowed ray contributes exactly one once N reaches its diameter (strict-order cone has one orientation). If no partitions survive, H=0. If max d=1, H stabilizes at half the number of surviving ordered partitions. If d_k=max_pi d_pi>=2, summing all patterns yields

H(k,N) = C_k N^d_k / (2 zeta(d_k)) + O_k(N log N) (d_k=2),
H(k,N) = C_k N^d_k / (2 zeta(d_k)) + O_k(N^(d_k-1)) (d_k>=3),

where C_k=sum_(d_pi=d_k) c_pi is a positive computable rational number. d_k is precisely the maximum Freiman dimension among k-point MSTD patterns. The verified P6 threshold and P7 constructions imply d_k>=2 for every k>=11, so in particular H(k,N)=Omega_k(N^2), strengthening the previous one-parameter family lower bound. At k=9,10, all patterns have dimension at most one by the exact census, so H(k,N) is eventually constant.

This is a finite effective exact counting and asymptotic reduction. The open concrete computation of d_k and C_k for general k (including d_11) and the stabilized H(9), H(10) remains. Do not count as a separate original solution without evaluating the requested scope. Source P4 p.132, https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf. Independent review requested.
