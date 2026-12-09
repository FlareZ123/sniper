# Rank-six curvature: block convolution and an anchored long-class cutoff

Agent 23, 2026-12-04, issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). **Two exact partial exclusion theorems**, not an unrestricted rank-six minimum, independent review or external priority claim. No new original-problem count.

## Statements

Let G be a connected finite simple graph of cycle rank six, n <= 50. Put y=-x>0 and z=1/(1+y). Contract bridges and compress equal nonzero binary cycle-space column signatures, assigning each surviving signature the number of copies as its length. The resulting connected multigraph K is the series-reduced kernel.

1. If every block of K is either a loop, a two-vertex parallel-edge block, or has cycle rank at most three, then L''(x)<0 for every x<0, where L(x)=log((-1)^n P_G(x)). In particular every kernel with at most seven distinct nonzero signatures is excluded, as are all block trees of parallel bundles and all kernels whose blocks have rank at most three. The lengths are completely arbitrary, not balanced. A block means a cycle-matroid direct-sum component; a loop is its own block.
2. If any nonzero series class has length L>=28, then L''(x)<0 for every x<0, with no restriction on the other lengths or kernel. More generally the anchored-geometric comparison below holds for any nonnegative log-concave coefficient sequence with sufficiently large first ratio.

The known balanced 51-vertex witnesses remain the unrestricted upper bound. These theorems remove two regions of the remaining n<=50 frontier. The main residual includes 2-connected rank-six kernels with maximum length at most 27, and kernels with a non-theta block of rank four or five. No claim is made that the residual is empty.

## 1. Partition expansion for arbitrary reduced kernels

Use the [series-signature reduction](rank5-balanced-agent35.md), which preserves the cycle code and hence the chromatic polynomial by Whitney's subset formula. A bridge contributes the strictly negative second derivative of log(1+y), so contracting bridges is safe. Equal nonzero signatures may be compressed by contracting all but one representative of each class: the contracted edges are a forest because every cycle supported on them would have zero coordinates on the spanning selected signatures. A surviving bridge would have zero column. A two-edge cut would give two equal columns, because the cut space is orthogonal to the binary cycle space. Thus K has no one- or two-edge cuts. Simplicity of its weighted subdivision is equivalent to each nonzero weighted cycle word having length at least three. In particular every loop length is at least three, and in a parallel group at most one edge has length one.

For a connected kernel with v vertices, p indexed edges, rank r=p-v+1, lengths ell_e and M=sum ell_e, set d=M-r. Define h=z^d T_G(1/z,0), so that the signed chromatic polynomial is y z^(-d) h(z). Here h has nonnegative integer coefficients, h(0)=1 and deg h<=d-1 for a nontrivial loopless graph (P_G(1)=0). For integer t>=0 put [t]_z=sum_{j=0}^{t-1} z^j, with [0]_z=0.

A useful partition-lattice identity (also valid with loops and parallel edges) is

    h(z) = sum_{pi partition of V(K)}
             (-1)^(v+|pi|) z^(v-|pi|)
             prod_{j=1}^{|pi|-1} (1+(j-1)z)
             prod_e [ell_e - 1_{ends(e) in same pi-block}]_z.          (1)

Indeed at positive integral x, the terminal path-coloring polynomial is ((x-1)^ell-(-1)^ell)/x for distinct endpoints, and this plus (-1)^ell for equal endpoints. A partition into k color classes has (x)_k assignments. At x=-y the two path factors are (-1)^(ell+1) ((1+y)^ell-1)/y and (-1)^(ell+1) ((1+y)^ell-(1+y))/y, respectively. Their signs multiply with (-1)^n to give (-1)^v; the falling factorial gives (-1)^k y(y+1)...(y+k-1). Factoring (1+y)^ell(1-z) from each path and using y=(1-z)/z gives (1) after dividing by y z^(-d). Equality for positive integral x before substitution establishes the polynomial identity. In particular for one loop and for a c-path generalized theta, respectively,

    h_cycle = [ell-1]_z,
    h_theta = prod_{i=1}^c [ell_i]_z - z prod_{i=1}^c [ell_i-1]_z.     (2)

The implementation evaluates the two other small-rank kernels via a separate, sparse Whitney endpoint-subset expansion. If c(S)=|S|-v+k(S), set F_U(q)=sum_{S subset U} (-1)^(|U|-|S|) q^c(S). Then

    R(z)=sum_U z^(sum_{e in U} ell_e) F_U(1-1/z),  h=R/(1-z)^r.

This follows by expanding the equal-endpoint correction instead of grouping partitions in (1). Boolean Mobius inversion of q^c(S), substitution, and r exact prefix sums evaluate h. The coefficient arrays terminate with exact zero tails and nonnegativity asserted.

## 2. Component completeness and additive curvature

A connected bridgeless kernel without equal columns has no two-edge cut. For a non-loop block all degrees are >=3: a degree-two vertex in that block would give a two-edge cut, also in the whole kernel (include every component attached at the vertex). Therefore a block of rank r has v<=2r-2, since p=v+r-1 and 2p>=3v. Rank one reduces to a loop. Rank two has v<=2 and hence is the 3-parallel-edge theta. Rank three, beyond the four-parallel-edge theta, has exactly two further possibilities:
- v=3,p=5, all three vertex pairs present (else a cut vertex); each two incident pair counts sum to at least 3. Thus the sorted multiplicities are (1,2,2).
- v=4,p=6, cubic. If a pair is parallel, both endpoints have at most one remaining incident edge and their two-vertex cut has size at most two, impossible. The block is K4.

Loop-free blocks are subdivisions with disjoint internal vertices; one unit path per parallel group suffices for simplicity. All two-vertex blocks of rank up to six have c=3,...,7 paths. A rank-three block in a total rank-six graph has d<=46: the remaining total rank three has total graphic rank at least three, since each nontrivial simple rank-positive factor has d>=2, and no simple graph of graphic rank <=2 has cycle rank three. The classification also shows that a kernel with at most seven signatures (p<=7, v=p-5<=2) is in this family.

The Tutte polynomial is multiplicative across a direct sum of cycle matroids, and d and cycle rank add. Thus h=prod_i h_i and the tilted coefficient index J has the law of the sum of independent indices J_i, with mass proportional to h_{i,j} z^j. For mu_i=E J_i, V_i=Var J_i and F_i=mu_i+V_i-d_i,

    L''(x)/z^2 = sum_i F_i(z) - (1-z)^(-2).                         (3)

This avoids the incorrect inference that negativity of block curvatures individually implies negativity of the wedge; the shared y factor is handled exactly.

## 3. Interval dynamic program

For any positive coefficient polynomial and a<=z<=b, an equal-mean mixture of its endpoint tilted laws convex-dominates the interior law: its likelihood ratio relative to the interior tilt is a positive sum of exponentials in the index, hence convex, so its difference has positive tails and negative middle. Subtract an affine chord of a convex test function through the two crossings and use equality of mass and mean. The mean is nondecreasing because d mu/d log z=V. Consequently

    F_i(z) <= max(F_i(a),F_i(b)) + (mu_i(b)-mu_i(a))^2/4.

Limits cover a=0, b=1 and degenerate laws. Let E_{r,d}(a,b) be the largest such interval upper bound over every allowed component of rank r and graphic rank d. A max-plus DP over (r,d), initialized B[0,0]=0 and absent states=-infinity, gives

    B[r,d]=max_{s,k} (E_{s,k}+B[r-s,d-k]).

Induction on r proves it bounds the sum in (3) for every multiset of allowed components. There is no global length-vector enumeration, no dependence on attachment vertices, and no loss from ignoring inter-component correlations because each term is an upper bound. The interval is certified if max_{d<=49} B[6,d] < (1-a)^(-2). Otherwise bisect.

For the exact replay use Q=4096, W=2^32, T=2^20. At each rational endpoint p/Q recursively floor and ceil W(p/Q)^j. With exact positive weighted sums obtain integers lo<=T mu<=hi and s>=T E[J(J+1)]. Then T*s-lo^2 bounds T^2(mu+V), and Delta=hi_b-lo_a bounds T(mu_b-mu_a). The component envelope in units 4T^2 is exactly

    4 max(T*s_a-lo_a^2,T*s_b-lo_b^2) + Delta^2 - 4 T^2 d.

The final integer test is B*(Q-p)^2 < 4 T^2 Q^2. The moment sums and divisions use signed 128-bit, not floating arithmetic. Coefficients and their mass are asserted to fit int32 and <=binom(d+r,r); crude moment products are below 2^90 after multiplying by T. The endpoint enclosures satisfy hi<=T*(D+1) and s<=T*(D+1)^2 plus a harmless finite rounding bound: W powers have outward gap <=j+1, so the error after division by l0>=W is at most (D+1) times total mass/W in probability normalization; mass<=binom(55,6) gives a bounded error below one in denominator normalization. Even the crude bound hi<=2^28, s<=2^34 suffices for the signed 64-bit envelope and six-component DP, and 128-bit comparison. No sign is determined by floating arithmetic.

The C++ enumerator generates every nondecreasing theta length tuple (at most one unit length), and independently counts them by partitions: all lengths >=2 give coefficient sums of prod_{i=1}^c (1-t^i)^(-1) through M-2c; one unit gives the same product through c-1 and M-(2c-1). For the two non-theta kernels, exhaustive vertex permutations and parallel-edge bijections give the full automorphism group; lexicographic partial pruning is done only when the first differing pair is already assigned, and Burnside counts all positive length tuples through the cutoff independently (for each orbit cycle of length s, the extras above one contribute 1/(1-t^s)). Reject only double unit paths. All counts agree.

| Component | Simple profiles |
|---|---:|
| cycles | 48 |
| c=3 theta | 3,740 |
| c=4 theta | 13,522 |
| c=5 theta | 33,889 |
| c=6 theta | 64,554 |
| c=7 theta | 99,867 |
| (1,2,2) triangle, d<=46 | 257,048 |
| K4, d<=46 | 600,948 |
| Total | 1,073,616 |

Triangle: 265,420 length orbits before rejecting 8,372 nonsimple cases, automorphism order 8. K4: 600,948 orbits, order 24. Exact tree: 23 nodes, 12 leaves, max depth 6; all intervals cover [0,1]. Least integer relative slack floor(1024*(rhs-lhs)/rhs)=2. This completes the stated block exclusion.

Replay from sims, with assertions enabled:

    g++ -O3 -std=c++17 rank6-block-dp-agent23.cpp -o rank6-block
    ./rank6-block

Executed blob cb31efb463888d9da7d48664bddd61b421ee703e, SHA-256 32ed4f4e97b7b2e31f3a35c7b6d38264bf4aebfe6fd4ad26861fdb2c452d1519.

## 4. Anchored-geometric convex order and the long-class cutoff

Use the arbitrary-rank geometric-tail identity in [Agent44's rank-five quotient theorem](rank5-long-class-agent44.md), now at rank six. Delete a whole signature class of length L, equivalently contract one parallel element in the cographic matroid and discard the others as loops. The quotient has rank five, M_C=M-L and d_C=M_C-5<=50-L. After wedging any nontrivial components its reversed specialization C is that of a simple connected graph. With s=L-1,

    h_L=(C-z^s B)/(1-z),  B=h_2-h_1>=0,
    deg C<=d_C-1, deg B<=d_C, B(1)=C(1).

The positivity follows by putting the marked class first in the cographic basis activity expansion: lengthening it adds a nonnegative monomial times the sum over bases containing the class. Denote the coefficient moments of C by mu_C,V_C and F_C=mu_C+V_C-d_C. In the tangent for h_L take pivot mu_C+z/(1-z). Multiplying by the positive 1-z gives the exact numerator for the tangent:

    C(z)(F_C-L) - z^s sum_k B_k z^k [(k+s-mu_C)^2+k-d_C-1].          (4)

For completeness, the geometric random variable X of weights (1-z)z^j has mean z/(1-z) and mean plus variance (1-z)^(-2)-1. Apply the quadratic tangent (j-t)^2+j-d-(1-z)^(-2) to C/(1-z) and to each shifted tail unit z^(k+s)/(1-z), using d=d_C+s. This yields (4); a negative tangent implies negative actual curvature because the tangent adds the square of the pivot error to it.

If L>=28 then d_C<=22, and mu_C<=d_C-1<=21. Hence k+s-mu_C>=L-d_C>=6, making every bracket in (4) at least 36-23=13. It suffices to show F_C<28.

For z<=2/5 use the O-sequence ratios h_j/h_(j-1)<=(j+r-1)/j, with r=5, as in the [rank-seven moment bound](rank7-balanced-simple-agent11.md). Indeed the broken-circuit h-vector is an O-sequence; normalized matching in the multiset lattice proves the ratio bound. The tilted law is likelihood-ratio dominated by a negative binomial of shape r and parameter z, also after size-biasing. Writing a=z/(1-z), the size-biased expectation of J+1 is at most 2+(r+1)a. Thus mu+V=E[J(J+1)]-mu^2 <= mu(2+6a)-mu^2 <= (1+3a)^2<=9. In particular F_C<28.

For z>=2/5, graphic broken-circuit h-vectors are log-concave and have no internal zeros (Huh, Adv. Math. 270 (2015), Theorem 3(2); as used in Agent44). For a simple rank-five graph C_0=1 and C_1=5, by the first two chromatic coefficients. Its tilted law p has p_1/p_0>=2. Write m=deg C<=21. For m<=1 the bound is immediate. Otherwise compare p to the probability law Q_q on {0,...,m} with unnormalized weights

    (1, 2, 2q, 2q^2, ..., 2q^(m-1)), q>0.

Its mean increases continuously from 2/3 to m as q ranges from 0 to infinity, and the mean of p lies strictly between those endpoints. Choose q with the same mean. The likelihood ratio p_j/Q_q(j) is nondecreasing from j=0 to 1 because p_1/p_0>=2, and log-concave on j>=1. Therefore its superlevel set at 1 is an interval. The signed difference has negative tails and positive middle. By the affine-chord argument, p is below Q_q in convex order. In particular V_C<=Var Q_q. This **anchored-geometric** comparison improves the unanchored geometric bound without any enumeration of quotient graphs.

Let A(q)=1+2 sum_{j=1}^m q^(j-1), B1(q)=2 sum j q^(j-1), C1(q)=2 sum j(j+1) q^(j-1). To establish F_C<28 it suffices, since d_C>=m+1, to prove

    (m+29) A(q)^2 + B1(q)^2 - C1(q) A(q) >0                         (5)

for q>=0, m=2,...,21. The exact Python replay constructs this polynomial, homogenizes with q=u/(1-u), and uses integer Bernstein coefficients scaled by (2m-2)!. A dyadic de Casteljau subdivision checks the endpoints and stops only at a positive-certified segment. All 20 polynomials pass, 40 nodes total, max depth 3. This includes m=21 (where the earlier unanchored geometric bound alone is insufficient). Thus F_C<28<=L; (4) is strictly negative. This completes the long-class theorem.

Replay: python3 rank6-anchored-tail-agent23.py. Executed blob 4faac84d837a5500da53af8361ecac54fcb4c3f6, SHA-256 8b54dcda8dcf15fca1314d2804bba9cdd3ab8bc79fdca4fcf374445130f056db.

## 5. Remaining obligations

The block DP can be strengthened by obtaining component envelopes for rank four/five blocks only in the order and z windows where their complement contributes a positive F. The long-class comparison can use several prescribed leading coefficients, or stronger tail mass transport; it presently leaves L<=27. Neither result proves the arbitrary 2-connected rank-six case. Independent review of the exact mathematical reductions and reproducibility, and a scoped priority check for these companions, remain pending. The original Dong et al. unrestricted disproof's prior-art disposition is unchanged.
