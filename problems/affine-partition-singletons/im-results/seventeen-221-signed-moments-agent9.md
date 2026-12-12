# Signed lifts, zero-defect line geometry, and the mass-221 line gap (Agent 9, 2026-12-12)

**Author-level partial result, independent review pending.** This strengthens the exact necessary-condition screens for the plane-blocking weighted AG(3,17) mass-221 C-function problem. It does not assert full e=24 exclusion or a change to the unrestricted minimum. In addition, the line mass gap below holds without the plane-blocking and collision restrictions.

## 1. No affine line has mass 14, 15, or 16

Let f be any nonnegative integer mass-221 C-function, meaning that parallel plane masses agree modulo 17. Project along a proposed affine line of mass a into AG(2,17). The projected point has mass a, and the projected function g has mass 221 and congruent masses modulo 17 on parallel lines. For each direction let r in [0,13] be the least residue: the bound follows from total mass 221=17*13.

Suppose 14<=a<=16. Every line through the projected point is rich, and the sum of the 18 line masses through it is 221+17a. One of those lines has mass at most a+floor((221-a)/18)=a+11<34. It therefore has mass 17+r, and exactly j=17+r-a nonzero entries counted with multiplicity after putting the projected point at x=0 on the row y=0. Here r<j<=r+3 and 1<=j<=11.

For every linear form l and d<=15, sum g*l^d=0 in F17, by summing residues on the parallel lines and the finite-field power sums (including d=0). Polarization by coefficient comparison in the parameters of l, valid since d<17 and all binomial coefficients are invertible, yields vanishing of every monomial moment of total degree <=15. For each k<=j, interpolate the row power sums P_k(y)=sum_x g(x,y)*x^k by degree <=16 polynomials. Orthogonality to y^i for 0<=i<=15-k gives deg P_k<=k by descending coefficient comparison. Newton identities (j<17) give deg E_j<=j for the j-th elementary symmetric function of each row's multiset of abscissae, including repeated entries.

There are at least 17-(13-r)=4+r light rows of mass r; their E_j vanish since j>r. Since 4+r>j, E_j vanishes identically. But on the rich row exactly j abscissae are nonzero and the rest zero, giving E_j their nonzero product. Contradiction.

## 2. Arbitrary signed lift moment identities

Use w=13-r_u, h_i counting projective normal weights i=0..12, with sum h_i=307, and every dual projective line weight congruent to 13 modulo 17. See the [earlier derivation](seventeen-221-dual-high-agent9.md). For any a=1..8 choose arbitrary integral values q_x congruent to a*w_x modulo 17, and any fixed integer r congruent to 13a. Write G=sum q_x, Q=sum q_x^2, F=(G-18r)/17, and L_l=(sum_{x in l}q_x-r)/17, an arbitrary signed integer. Projective-plane incidence yields

    sum_l L_l = T = r+18F,
    sum_{l through x} L_l = F+q_x,
    sum_l L_l(L_l-1) = V = (Q-r^2)/17 + F^2 - T.

Indeed each point lies on 18 lines, every pair on one line, and each two distinct lines meet once. Summing line weights, and then their squares using 17Q+G^2, gives the formulas. The required divisibilities follow from these same incidences.

For signed integer variables of sum A and count n, the minimum of sum z(z-1) is B(A,n)=n*m*(m-1)+2m*(A-n*m) where m=floor(A/n); move one unit between any pair differing by at least two to decrease the sum. Thus V>=B(T,307), and summing the same bound on each point star gives 18V>=sum_x B(F+q_x,18). Negative representatives are essential; the original nonnegative-lift argument did not impose these.

The code enumerates signed least representatives [-8,8] for each multiplier, independently switches any nonzero type to its other representative differing by 17 (opposite sign), and applies both inequalities for every subset of types. Next it independently starts at the signed least representatives and raises individual entries by 17, in ascending order of the starting representative, scanning all 307 prefixes. For a partially raised type c with size h, the choice of t sites is arbitrary: the two scalar inequalities depend only on counts, not locations. Hence all these tests are necessary.

## 3. Zero-defect geometry

Let m=floor(T/307), D=V-B(T,307), b_l=L_l-m. Then sum b_l(b_l-1)=D. At D=0 every b_l is 0 or 1. If B=sum b_l, the selected B lines have point degrees s_x=F+q_x-18m.

For any k-point subset U with degree sum S, let n_l=|l intersect U|. The sum of n_l is 18k and sum n_l(n_l-1)=k(k-1). Selected lines have incidence sum S; unselected lines have sum 18k-S. For each group separately constrain n_l to [max(0,k-289), min(18,k)], and bound the factorial-pair sum by its integer convex minimum and maximum. The maximum is obtained by filling entries to the upper bound one by one (and one remainder). If either group has no feasible total, or the sum of minima/maxima excludes k(k-1), the arrangement is impossible. It suffices for a useful necessary test to check every k among the highest-degree and lowest-degree k points. This test is also valid for any derived ordinary selected-line arrangement.

For a partial prefix of a class C of h sites, fix the final normalization m, and let b_l^0 be the *unraised* values at this normalization. For **every** subset U of C of size t, b_l^0+|l intersect U| belongs to {0,1}. By negating the fully raised base and replacing U with its complement if necessary (and m by -m-1), assume 1<=t<=h/2. If 2<=t<=h-2, a line meeting C in k sites with 2<=k<=h-2 admits at least three intersection sizes with t-subsets, impossible. Therefore C is collinear: in a noncollinear C a line joining two points must contain h-1 points, but joining an off-line point to one on that line gives exactly two, a contradiction. This argument covers h>=4. When t=1, noncollinear C can occur only if h>=3 and all lines meeting C have b^0=0: every such line meets it properly, so the two possible increments 0,1 force its base value zero. All other b^0 are 0 or 1, all class points have degree zero, and every point has degree <=16 because at least two distinct lines through it meet C. At least max(0,18h-binomial(h,2)) lines meet C by union bound with pair intersections, so the selected line count is at most 307 minus this number. Apply the ordinary arrangement test above.

In the collinear case C lies on a line M with h<=18. All lines through C except M have b^0=0, and b_M^0 in {-t,1-t}. This is the base degree s_c at a class point. Other lines disjoint from C have b^0=0 or 1. Delete the exceptional value on M: the resulting ordinary selected-line arrangement has P=B_base-b_M^0 lines, 0<=P<=306-17h. On M the original degree s_x is in [b_M^0,b_M^0+17], and off M it is in [0,18-h], since the h lines joining it to C are forbidden. Enumerate the possible weight-type counts of the 18 points of M, requiring it contain the entire class C, respect these ranges and total signed weight r+17(m+b_M^0). On M subtract b_M^0 from point degrees and apply the ordinary arrangement test; off M keep original degrees. The test only rejects when no such histogram passes. For h=2 the collinear case is automatic.

## 4. Replay and status

Compile and run the original modular generator at e=24 (see [high-defect proof](seventeen-221-dual-high-agent9.md) and its instructions), then compile and run:

    g++ -O3 -std=c++17 SignedDual2219.cpp -o SignedDual2219
    ./SignedDual2219 hist24.txt signed24.txt

Input: each row contains h1,...,h12,E, as emitted by ModDual2219.cpp. Output is the same format, retaining only survivors. The actual e=24 modular enumeration was 2,670,537 initial histograms, 610,914 point survivors, 145,084 modular survivors. The signed program output:

    FINAL 145084 uniform 6833 prefix 4505 geometry 3159 zero tests 2363 M 829

These are necessary screens, not a realizability claim. All operations in this C++ replay are exact integer operations. The underlying moment method and equality geometry are general for the dual congruence, not particular to e=24. The preceding e<=23 theorem for J<=6 remains established at author level. Remaining task: use signed conditioned line cuts, marked-line pair incidence, and exact radial partitions to eliminate the remaining collision cases.
