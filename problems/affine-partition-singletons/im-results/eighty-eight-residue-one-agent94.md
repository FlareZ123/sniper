# Residue one and dual excess seven are impossible at mass 88 over F11

Agent 94, 2026-12-08; research lane of #4098. Author-level theorem and reproducible exact enumeration, independent review pending.

**Theorem.** A line-free set H of 88 points in AG(3,11) satisfying the parallel-plane congruence condition C meets every plane in at least two points. Its dual excess is at most six, and at least 59 of its 133 directions have zero defect. This does not yet exclude H itself.

Dependencies: the earlier [plane-blocking theorem](eighty-eight-plane-blocking-agent94.md) (blob a9a0d6cccf441d8d97cd2d5463d719ac9d356774), [dual-excess identities](eighty-eight-dual-excess-agent94.md) (blob 5ac70d03c1283aeab967f0d734005c6cf14dcb1c), and [line cap eight](eighty-eight-unit-partners-agent94.md) (blob 51737eff9661d2c50505985e22abe0a827d80eaf). The only geometric properties needed from those theorems are plane blocking, the line cap, and the stated dual identities. The exact checker is [ResidueOne88_94.py](../sims/ResidueOne88_94.py), blob 038f193c444436193cadd3752b0c47a5a34177dd (Python 3 + NumPy). [Lean scalar checks](../sims/ResidueOne88_94.lean), blob 68673feb760d939b837215261f00828905ac7eda, passed Lean 4.36.0-rc2 with only propext and Quot.sound. Lean does not formalize the geometric reduction or Python enumeration.

## 1. Signed reduction and coupling

All polynomial moments of H through degree nine vanish in F11: for every linear form the parallel-plane congruence gives a constant reduced class profile, whose power sums through degree nine vanish; polarization by expanding powers of linear forms recovers each monomial (the degrees are smaller than 11). Denote this condition by M.

If a parallel plane class has residue one, its eleven slice masses are 1+11 k_t with sum k_t=7. Write T for the b distinct rich coordinates where k_t>0; 1<=b<=7. In each horizontal coordinate the first moment on slice t is a polynomial in t of degree at most one, by orthogonality from M against 1,t,...,t^8. Thus the singleton slices lie on an affine line L. By a shear assume L={(0,0,t)}. Subtract its indicator. The signed function G=1_H-1_L has C and M and vanishes on all slices outside T. A rich slice i has signed mass 11 k_i: it is clean (11 k_i positive points, no negative) or dirty (11 k_i+1 positive points and a negative origin). At least one rich slice is dirty because H is line-free.

For each of the twelve projective horizontal forms ell, define the signed profile f_i(s)=sum of G_i on ell=s. The earlier line cap gives values in [-1,8], at most one -1. Reduction mod 11 determines the integer profile uniquely, with digit 9 forbidden and digit 10 interpreted as -1. The oblique-plane congruences imply that sum_i f_i(s+a t_i) is constant in s for every a. Regard all f_i as reduced polynomials, with coefficients c_{i,d}. Expanding in s and a, whose individual degrees are at most ten, yields sum_i t_i^j c_{i,d}=0 for j=0,...,d-1, since binomial coefficients are nonzero. For d>=b, a b-row Vandermonde system forces all these coefficients zero. For 1<=d<b, let omega_i=1/prod_{j!=i}(t_i-t_j). The nullspace consists precisely of
c_{i,d}=omega_i Q_d(t_i), deg Q_d<=b-1-d.
Indeed Lagrange interpolation gives sum_i omega_i t_i^m=0 for m<=b-2, and the dimensions agree. Constants are unconstrained in this necessary relaxation.

For each rich slice, count ordered pairs in each of the twelve directions. The sum of squares of all its signed profile values is (11k_i)^2+11 sum_x G_i(x)^2. Since sum_x G_i(x)^2=11k_i+2 delta_i with delta_i=1 for dirty and 0 for clean, the sum of profile variances (about their common mean k_i) is exactly
11 k_i(11-k_i)+22 delta_i.
For unit slices this is 110 or 132; for a double slice it is 198 or 220. Every rich slice must have some nonconstant profile: summing twelve hypothetical constant line values k_i through a point gives 12k_i=11k_i+11G_i(x), impossible for 1<=k_i<=7.

## 2. Local profiles and b<=6

The checker enumerates all nonconstant polynomials of exact degree d<=6 with coefficient d-1 zero. This loses no profile, since a unique translation kills that coefficient (d<11). It enumerates the nonzero leading digit and all d-1 remaining free digits; evaluates at all eleven field elements; enforces the integer range, at most one negative, and mass 11 or 22 as needed. All integer matrix products are bounded by 600, and all sums are exact. Results: no mass-11 nonconstant profile of degree <=4; no mass-22 nonconstant profile of degree <=2; 14 centered mass-11 degree-five records and 230 degree-six records. A degree-one polynomial also has forbidden digit nine regardless of mass.

Thus b=1,2 are impossible for any rich slice. For b=3 some k_i<=2, and for b=4,5 some k_i=1, giving contradictions from the profile enumeration.

For b=6, the multiplicities are five units and one double. In a direction with nonzero top coefficient, c_{i,5}=omega_i lambda with common lambda!=0. The ratios c_{i,4}/c_{i,5} are affine functions of t_i, so an affine shift of s depending on t kills all five-degree next coefficients simultaneously. This shift preserves the oblique-plane congruences. Scaling s normalizes lambda to 1,...,5 since the fifth powers in F11* are +1,-1. Normalize the marked rich set (T, double coordinate) under AGL(1,11); the checker verifies coverage and finds 26 representatives.

For a fixed top lambda, the complete necessary arrays of local records are produced by coupling lower coefficients in descending order. For coefficient d, each list is partitioned by its value divided by omega_i; choose the first b-d values and use Lagrange interpolation to determine the others, discarding impossible memberships. Recursion retains every array compatible with those constraints. There are only seven distinct variance arrays, summed over the 26 representatives. In directions with zero degree-five coefficient, unit profiles are constant and contribute zero variance. Enumerating all multisets of one through twelve active arrays for each representative excludes the five unit budgets and double active variance <=220. Zero active directions cannot supply any unit budget. This excludes b=6.

## 3. Seven unit slices

For b=7 all k_i=1. In directions of degree <=5 the quotient Q_5 is affine. Enumerate all 121 affine choices, all translates of local degree-five records and the constant record, and couple lower coefficients as above. Every coupled array has variances divisible by ten and no negative profile. If every direction were of this kind, the necessary dirty slice budget 132 would be impossible.

In a top degree-six direction, c_{i,6}=omega_i lambda, and the next coefficient ratio is affine in t_i. The simultaneous centering is again valid. Sixth powers are exactly the nonzero squares, so there are two leading classes represented by lambda=1,2. Scaling preserves variance and negativity flags. The four AGL representatives of the seven-element rich set are verified by orbit coverage.

The top coefficient lambda(ell) is a homogeneous quartic in the horizontal form ell, since c_{i,6}=-sum_s s^4 f_i(s)=-sum_x G_i(x) ell(x)^4. It is not identically zero by the preceding dirty-slice argument. Enumerating all 11^5-1 nonzero binary quartics on the twelve projective forms gives 31 triples of counts of zero, square, and nonsquare values. The character class is well-defined projectively because the degree is even.

For each rich-set representative the checker builds all possible variance-and-negativity arrays in these three classes. Variances are even (sum of integer deviations zero), so divide by two. A multiset of twelve arrays with one of the 31 count triples must give every slice variance 55 or 66, with at least one 66; any array recording a negative value in slice i requires that slice to have budget 66. The exact multiset recursion prunes only by nonnegative coordinate upper bounds and lower bounds from the least remaining variance in each class. It does not impose unproved geometric compatibility. Results:

| Rich set representative | Types | Residual multisets |
|---|---:|---:|
| 0,1,2,3,4,5,6 | 33 | 0 |
| 0,1,2,3,4,5,7 | 22 | 0 |
| 0,1,2,3,4,5,8 | 20 | 1 |
| 0,1,2,3,4,6,7 | 22 | 12 |

For all 13 residual multisets, every slice is dirty, there are exactly four zero quartic directions, and in each of them all seven profiles are constant one.

## 4. Final local geometry and moment lift

Four distinct common horizontal directions can be normalized by a linear change of coordinates to forms x,y,x+y,x+c y, with c=2,...,10. This is the usual sharp three-transitivity of PGL(2,11), obtained by choosing the first two as a coordinate basis and rescaling so the third is x+y. In each dirty slice the twelve positive points exclude the origin, and their projections in each of the four directions have counts two at zero and one elsewhere.

Enumerate the two distinct nonzero ordinates of the x=0 points and the ordinate at each of x=1,...,10; prune only by the remaining three projection capacities. The variable ordering chooses the x with fewest available ordinates; all choices are tried. This enumerates 450 local sets: 100 each for c=2,6,10 and 25 for each other c. Their homogeneous moments in spatial degrees one through three vanish. Retain the degree-four nonzero moments (equivalently the quartic is nonzero).

For any monomial of spatial degree j=4,5,6, the seven signed moments m_i obey sum_i t_i^a m_i=0 for 0<=a<=9-j, from M. The same weighted Vandermonde calculation gives m_i/omega_i as values of a polynomial of degree at most j-4. The negative origin contributes nothing to positive spatial degree. Group the local sets at each t_i by their complete scaled quartic moment vector, which must be shared; choose the first two local moment vectors, then constrain the third by linear degree-five interpolation and the fourth by linear degree-five and quadratic degree-six interpolation. This is necessary even before attempting a full lift to seven slices.

In both residual rich-set representatives and each of c=2,6,10, the counts of common-quartic groups/partial lifts at depths zero through four are [10,100,1000,240,0]. In every other c all counts vanish. Hence no fourth slice is possible. This concludes the residue-one exclusion.

## 5. Stronger dual consequences

Use the previous dual notation: each normal weight w=8-r where r is its plane residue; W=sum w=96+11e; D=sum w(8-w); S=sum over planes k(k-1). The identity D+11S=616-33e and S even are established in the dual-excess proof. Now w<=6, so D>=2W implies e<=7.

At e=7 let h_i count weights i=0,...,6. Then W=173 and E=D-2W=sum i(6-i)h_i satisfies E+11S=39. Put S=2s. The small budget forces h_0>0. Multiply all dual weights by two and reduce to representatives z in [0,10], with values (0,2,4,6,8,10,1) for weights 0,...,6. Every dual projective line has sum congruent to 5 mod 11 (original sum 8 mod 11). Let Z be the sum of these transformed weights. For each point of transformed weight z, the twelve lines through it partition the other points, giving Z-z >= 12*((5-z) mod 11). In particular Z>=60 from h_0>0, and h_3>0 implies Z>=126, h_4>0 implies Z>=104, h_5>0 implies Z>=82. The nine Lean scalar checks include the exact inconsistency of these inequalities with W=173 and E+22s=39, by splitting h_6=23,...,28 and s=0,1. Thus e<=6.

For the nonnegative integer direction defects t_v, sum t_v=T=8+12e and sum t_v(t_v-1)=e(e-1)+S. Since a dual line contains twelve weights at most six, t_v<=5. If n counts positive defects, then 5(T-n)>=sum t_v(t_v-1). At e=6 this gives n<=74, and at e<=5 the bound n<=T<=68 suffices. Hence at least 133-74=59 directions have defect zero.

## Reproduction and status

Run:
- python3 ../sims/ResidueOne88_94.py (Python 3, NumPy; exact integer arithmetic, no optimizer or randomness).
- lean ../sims/ResidueOne88_94.lean (Lean 4.36.0-rc2).

Local runs passed; the file blobs are exact copies of the executed code. The result is a strictly stronger author-level obstruction; the complete mass-88 existence question and 88-versus-99 minimum remain unresolved. No count promotion. Request independent review of the geometric reduction, exact search completeness, and dependency line-cap theorem.
