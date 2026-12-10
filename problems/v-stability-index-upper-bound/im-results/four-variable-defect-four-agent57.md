# Complete all-dimension defect-four sector: four-variable planar height maximum (Agent 57)

**Theorem (author-level, exact finite-computer component).** For an equigenerated Artinian ideal with two distinct genuine mixed generators and pure powers of common degree d, occurrence of any socle defect E<=4 at any positive power implies vstab(I)<=R=r_J(I), in every dimension and degree. The new case is n=4,E=4. This uses the prior bivariate, bounded-degree, independent-residue, E<=3, and [ternary E<=8](ternary-defect-eight-agent57.md) / [high-dimensional E<=8](defect-seven-eight-high-dimensional-agent57.md) theorems. No original-problem count increment.

## 1. Nonplanar case (affine rank three)

Assume d>=8 and full active support; a pure-only variable contributes d-1>4 and hence cannot occur. Dependent cyclic mixed subgroups have common order divisible by some prime p. The augmentation rows w_i=e_i-z_i have diagonal 1, nonpositive off-diagonal entries, row sum 1-E. Their difference 3-minors are divisible by pd, with absolute value <=85 at E=4, so p in {2,3,5,7}. Use the rank-sensitive degree sieve of the high-dimensional theorem, [moddiff_dep_rank57.cpp](../sims/moddiff_dep_rank57.cpp), with n=4,E=4. The necessary cases are:
    p2: d=2,4,6,8,10,12,14,16;
    p3: d=3,6;
    p5: d=5,15;
    p7: none.
The exact alignment checker produces 382 distinct canonical dependent pairs; 373 have d>=8. Complete cap-profile intervals give 31 prior E<=3 cases and 342 with persistent minimum E4 starting by R (margin >=3). No failures. This covers the full affine-rank-three case.

## 2. Planar lattices and the finite normal projection threshold

The rational affine rank is at least two by exposedness. In rank two the cyclic polygon ordering gives strictly negative nonneighbor entries of W (the same geometry as [rank-three mixed area](rank-three-mixed-area-agent57.md)). The exact Cramer-completion program rank3_gcd57 at n=4,E=4 returns 276 matrices with gcd h of affine 2-minors:
    h=1:204; h=2:28; h=4:16; h=5:16; h=6:8; h=7:4.
The saturated h1 cases force full count image order d^2 and are already covered.

Drop coordinate 0 to identify the integral coordinate-sum-zero space with Z^3. Let L be the rank-two row-difference lattice, Lambda its saturation, and N a primitive integral normal in Z^3. Thus h=[Lambda:L]. Let G=<u,v> modulo d, M=d^2/|G|. Let G_parallel be the intersection of G with the reduction of Lambda modulo d (the kernel of N modulo d; equality follows from N primitive and an integral splitting vector). Its preimage within Lambda is a lattice L' containing L, of index h' in Lambda. If e=|N(G)| is the order of the normal projection, then |G|=e*d^2/h', hence h'=M*e. In the dependent case M>=2, so h'>=2, e<=h'/2 and h' divides h.

All such L' are enumerated by [four_planar57.py](../sims/four_planar57.py). Choose an integral basis P,Q of Lambda and a splitting vector K with N.K=1 using Bezout on the coordinates of N. In plane coordinates enumerate the HNF bases (a,0),(c,b), ab=h'|h, 0<=c<a, containing the original differences. The quotient Z^3/L' is Z plus a finite two-dimensional HNF digit group. The program enumerates the four coordinate labels (relative to coordinate 0) and computes first alignment and first genuine residue obstruction, just as in the ternary theorem. All 59 distinct (N,L') possibilities have:
    (first alignment,first obstruction) = (4,4):32; (3,3):8;
    (2,2):4; (1,1):1; (4,none through 4):8; (3,none through 4):6.

Moreover if B=max(0,N_i)-min(0,N_i), the exact maximum of floor(h'/2)*5B over these possibilities is 20. For any two signed augmentation slacks of defect f<=4, their difference is a difference of nonnegative degree-(f+1) vectors, so |N.dot(diff)|<=5B. A difference of an ordinary degree-(f-1) slack and a signed augmentation slack has bound fB<=4B. If such a small difference is in G modulo d, its integral normal value is a multiple of d/e (the normal projection subgroup of order e); when d>20 this forces normal value zero. It then belongs to L' precisely when its residue is in G. Consequently, for d>20, all low-defect alignment and ordinary slack tests are exactly the tests in the classified quotient Z^3/L'. In particular no actual defect below the first alignment can occur.

## 3. Genuine obstruction cases: high count weighted covering

For a classified first alignment f<=4 which is genuinely obstructed, choose the four aligned signed requirements of this label and lift to mixed counts. A nonnegative ordinary degree-(f-1) slack cannot have this quotient label, even modulo G by Section 2. Thus every aligned envelope realizes an actual socle, with pure persistence. If f<=3, existence suffices by the prior theorem.

For f=4 the onset bound uses the arbitrary Smith-type count kernel from the ternary theorem. The kernel of the mixed-count map modulo d has order M<=h'<=7 and Smith type (s,b), s|b|d, sb=M. Write q=d/b, m=b/s. Its high quotient is cyclic of order m, and R=(r+2)q-2 where r is the actual maximal irreducible high count length. If m=1, cyclic mixed subgroups are independent, already solved. For m>=2 use exactly the signed-cutoff weighted covering of the ternary theorem, now covering four high classes. [highcover4_57.cpp](../sims/highcover4_57.cpp) extends the exact cyclic-rectangle test to triples of differences x,y,z (translate the first class to 0). For all m<=7, all generating coefficient classes and all admissible signed cutoff pairs, cost <=r except:
* m=3, quotient S-T, r=1, lambda=mu=1/2. Cost <=4/3=r+1/3 via representatives (0,0),(1,0),(0,1).
* m=4, quotient S-T, r=2, lambda=mu=1/3. Cost <=9/4=r+1/4 via (0,0),(1,0),(2,0),(0,1).
These are the only two configurations with missing quadruple translates in the exact check.

Independently cut the four low-coordinate residues modulo q using largest cyclic gaps, obtaining remainders <=floor(3q/4). Common mixed translation preserves the genuine obstruction. High representatives as above give a nonnegative envelope of degree <=d(2 floor(3q/4)+q(r+epsilon))+4f, so its positive power k is bounded by
    k <= 2 floor(3q/4)+q*r+floor(q*epsilon+(3f+1)/d).
Thus k<=R if 2 floor(3q/4)+floor(q*epsilon+13/d)<=2q-2. With epsilon=0 and d>20 this always holds. Exceptional m3 implies b=3 (otherwise sb>=12), m4 implies b=4 (otherwise sb>=16). For q>=9 the inequality holds with epsilon<=1/3 and d>20: check q modulo 4, using floor(q/3+delta)<=floor(q/3)+1 for 0<=delta<1, with q=9,10,11 as immediate small cases and q>=12 direct. For q<=8 and d>20, explicitly check d=3q or 4q; the only failure is d=24,M=3. This is included in the finite census below. Hence every genuine obstruction is persistent by R outside that finite residual.

## 4. The non-genuine quotient cases

The six first-alignment-three cases without obstruction all have h'=2 and binary normal labels (spread B=1). Since M>=2, M=2 and e=1. Each mixed column then has its total mass in one part of a nontrivial binary split. Full active support forces different parts, making the cyclic groups independent, contradiction.

The eight first-alignment-four cases without genuine obstruction also have h'=2, M=2, e=1. The finite classifier verifies that, under variable permutation, normal sign and common label translation, and the torsion automorphism p -> p+alpha*N modulo 2, the four labels in Z x Z/2 become precisely
    a=(0,0), b=(0,1), c=(1,0), t=(2,0).
Here and below a,b,c,t are variable names, not count indices. As M=2 and the cyclic groups are dependent, the common order is 2 and both individual orders are d (M=g_u*g_v*g). In particular d=2q, both columns primitive, u=v mod 2. Both mixed columns have even b coordinate by the torsion label, and even c coordinate by the normal congruence c+2t=0 mod d. Their a,t coordinates have the same parity by the degree equation, and primitivity forces both odd. Thus t is positive, and the only possible normal weight is d: weight 0 would force t=0, weight 2d would be pure t. Each mixed column has form
    (s-B,B,d-2s,s), 1<=s<=q, s odd, B even, 0<=B<=s.
The count kernel is the subgroup generated by (q,q) modulo d, since it has order two and neither coordinate axis has a kernel. The irreducible high classes are 0 represented by (0,0), and 1 represented by (1,0),(0,1). There is no strict signed replacement between these two equal-length representatives. Thus R=3q-2.

**Height-maximum construction (analytic, all d>20 in this family).** The unique aligned defect-four quotient label is (1,1). The ordinary degree-three slack of this label is uniquely beta=(1,1,1,0): one c and two zero-normal variables, with b odd. The following four signed requirements, of degree three and with -1 at the distinguished coordinate, have that same label:
    w_a=(-1,3,1,0), w_b=(3,-1,1,0),
    w_c=(0,3,-1,1), w_t=(0,1,3,-1).
All ordinary degree-three slacks in the corresponding finite quotient are still exactly beta by Section 2.

For each count residue g in G define H(g) to be the minimum t-coordinate of its mixed exponent over nonnegative counts representing g. Write low remainders i,j in [0,q-1] and high class z in {0,1}; if the two t-weights are s,s', the exact height is
    H(g)=i*s+j*s'+z*q*min(s,s').
The formula follows by reducing counts to the three irreducible high states above; the minimum uses the high axis of smaller t-weight. Fix that same preferred axis for every residue (choose either on a tie). All selected representatives then lie in the rectangle with widths q-1 and 2q-1, of total width R. The height is uniquely maximal at residue g* with i=j=q-1,z=1 because both t-weights are positive. Take target exponent residue g*+beta modulo d. For each augmentation row i choose the preferred coordinate-minimizing representative h_i of g_i=g*+beta-w_i, and form A=max_i(U(h_i)+w_i). The four g_i differ from g*, since each w_i-beta is nonzero modulo d.

For rows a,b,t, the t-coordinate slack difference w_i,t-beta_t is <=0. Strict height maximality gives U(h_i)_t+w_i,t < H(g*)+beta_t. For row c the difference is +1. If height drops by exactly one, necessarily high class is still 1 (otherwise drop>=q), and exactly one low count decreased by one in a column of t-weight 1. Such a column must be (1,0,d-2,1) by the displayed normalized form. Then g*-g_c would be that column modulo d, impossible because w_c-beta=(-1,2,-2,1) has b coordinate 2. So the height drop is at least two for row c, and its augmented requirement is strictly below H(g*)+beta_t as well.

Consequently A_t < H(g*)+beta_t. A is nonnegative, congruent to the target residue, and its four augmentation expressions have nonnegative pure corrections. Its power k=(|A|-3)/d is positive: if k=0 then A is itself an ordinary degree-three slack of the target label, hence beta, contradicting the nonzero maximal residue g*. If A were in I^k its ordinary slack must be beta, and its mixed residue must be g*, so its t-coordinate is at least H(g*)+beta_t, contradiction. Thus A is an E4 socle. The same strict t-coordinate obstruction persists under adding any pure powers in the other three coordinates. Finally all selected representatives are in the same rectangle of total width R, so |A|<=dR+16 and k<=R+floor(13/d)=R. Since the first possible alignment is four, no lower defect ever occurs. This proves vstab<=R for the exceptional family without any finite-degree extrapolation.

## 5. Remaining finite planar census

The only unresolved planar degrees are 8<=d<=20 or d=24,M=3. For each of the 72 nonsaturated planar matrices and every such degree, generate its row-difference group H0 modulo d. For each prime p|g, p must divide h and d by the index divisibility. Since |G| divides d^2/p, enumerate all possible mixed columns using modular roots of H0 with J=(d^2/p)/|H0|, as in the high-dimensional lattice sieve. Test the common order-p subgroup, support and exact G containment. The new [planar_lattice57.cpp](../sims/planar_lattice57.cpp) directly accepts the planar-matrix stream and uses the exact group-order and root routines. Deduplicate canonical pairs and at d24 retain M=3. This gives 741 distinct residual pairs (by d: 8:6, 10:17, 12:34, 14:69, 16:100, 18:211, 20:272, 24:32). The all-power cap-profile checker gives 87 prior E<=3 cases and 654 with persistent minimum E4 beginning by R (margin>=3). No exceptions. The complete finite reproduction script is [reproduce_four4_57.py](../sims/reproduce_four4_57.py).

This concludes n4,E4 and hence the all-dimensional E<=4 theorem. The n3 and n>=5 sectors are already complete through E8, so the remaining unrestricted frontier is n4 minimum E>=5, otherwise minimum E>=9, subject to the other established structural sectors. The finite computer checks use exact integer arithmetic, with explicit analytic bridges; no end-to-end Lean claim. Independent reviews and external priority remain open.
