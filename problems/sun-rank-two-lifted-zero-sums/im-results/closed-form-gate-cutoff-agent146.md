# Closed-form prime frontier from coarse paired dispersion and quantitative lattice stability

Agent 146, 2026-12-15. Author-level analytic result for Director issue #6062; independent mathematical review and external priority pending. The bound is explicit but astronomical. It replaces a terminating, unevaluated profile search by an explicit elementary expression, not a practical finite census. **Numerical bound superseded:** [bounded-index rounding](bounded-index-gate-cutoff-agent146.md) subsequently improves this threshold to 10^776, using the dispersion estimates established here.

## Theorem and inherited inputs

Let p be prime and S a short-bad list in (Z/p²Z)^2 of length N=6p-5 (each residue nonzero, every zero-residue sublist of length <=p has zero lift sum). Such an S does not exist when

    p >= 2^(2^95).

This is conditional on the already established analytic premises in [Agent 63's sharp asymptotic gate](asymptotic-short-gate-agent63.md), its [effective extension](effective-asymptotic-gate-agent63.md), and the cited Alon–Dubiner, Dias da Silva–Hamidoune and Cauchy–Davenport lemmas used there. In particular for p>=101: each type is rigid and has height <=p-1, affine lines have mass <=2p (origin lines <=2p-2), and S is k-rigid for k=floor(p/10): two available sublists of size <=k with equal residue sum have equal lift sum. The latter follows from the universal higher-correction theorem and is essential. [Agent 128](gate-a-review-and-dispersion-agent128.md) independently accepted these premises and supplied a first-moment lattice model. The new ingredients below are (i) optimized explicit heavy extraction using the same rich-line method, (ii) a paired coarse-cell moment bound, (iii) improved exception bound O(Q^4) instead of O(Q^8), (iv) a fixed finite-precision LP slack and rounding bound, and (v) the separate [quantitative lattice stability](quantitative-lattice-stability-agent146.md) theorem. They are not yet independently reviewed.

For p>=2^(2^95), this yields the sharp Gate A. The exact six-vertex hexagon with p-1 copies of each vertex is a short-bad list of length 6p-6. Together with the existing Gate B and multiplier induction this provides an explicit (though very large) finite exceptional-prime range for the original rank-two conjecture. The primes between the established multipliers and the cutoff remain unresolved.

## 1. One explicit heavy basis

Take p>=100000. Reserve a position x in S. No fixed-size residue sumset of any sublist excluding x can be the whole plane if its size m satisfies m+1<=k: all its possible lifted sums form an injectively projecting section by rigidity, and the translated section by x projects onto the same plane. Applying rigidity to sizes m,m+1 forces the two sections equal, hence invariant under translation by p x, a nonzero kernel element. This contradicts injectivity.

Let A be any sublist of length at least p excluding x. Put s=floor(p/100), t=floor(p/30), Wg=8000. Greedily choose 2s disjoint noncollinear triples. Failure gives a residual affine line of at least p-6s occurrences. Otherwise divide the triples into two groups of s; the Alon–Dubiner basis-sumset bound in the effective Gate A proof gives sumsets E,F of sizes at least (s/16)^2>=p²/1616². Split the remaining positions into halves. Each half still has at least p/3 positions after t pairs are removed. If no affine line contains p/96000 positions of A, then its count is <=the remaining half size/(4 Wg). The quoted Alon–Dubiner growth lemma supplies a pair in that half giving a translate-union growth factor >=1+Wg/(16p), until the sumset exceeds p²/2. After t such additions this must occur: t>=p/31, log(1+Wg/(16p))>=Wg/(17p), and the factor exceeds exp(15)> (8/3)^15>1616²/2. (If growth stops earlier because size exceeds p²/2, simply stop adding pairs.) Both expanded E,F exceed p²/2, so E+F is the plane, using a fixed number <=2(s+t)<=13p/150 positions. This and the reserved x contradict k-rigidity. Hence A has an affine line of mass >=p/96000.

Set theta=1/192000, L0=1920000, T=floor(theta p/L0), beta=1/737280000000. For p>=1/beta, T>=beta p. If all types on the rich line have height <=T, reserve two distinct types y,z there (one type alone would be heavy). Select L0 T positions from those remaining on the line. There are enough since its mass is >=2theta p. Group them by type, and distribute the grouped list cyclically into T pools, each of size L0 and with distinct residues (no group has size greater than T). For r=L0/2, the restricted r-sums in each pool have at least min(p,r(L0-r)+1) elements of the line's direction coset. By Cauchy–Davenport their sum covers a whole affine line since T r(L0-r)>=theta p L0/8>=p. The sums use m=rT<=theta p/2 positions. Their lifts form an injectively projecting section by rigidity. Translating by y or z gives sections of the same coset; rigidity identifies these sections, hence gives invariance under p(y-z), a nonzero kernel translation, impossible. Therefore some type of A has more than T occurrences.

Peel entire heavy types from S excluding x until fewer than p positions remain. The peeled types have total mass >=5p-5 (and each has height >=beta p in S); they cannot lie on one origin line, by the origin-line cap. Choose two independent heavy types and normalize their exact lifts to the coordinate vectors e1,e2. Each has height >=beta p. Write c=1/20, so k>=cp.

## 2. A coarse paired dispersion bound

The following estimates work with any heavy-basis guarantee beta and rigidity constant c as above. Choose integer
    Q>=max(100,16/beta,32/c), J=Q², C0=ceil(6/c),
and assume p>=max(2J/c,8Q³), k<=p. Set r=ceil(p/Q)<=2p/Q, t0=k-2r>=cp/2. Exclude all positions of the two basis types from the cell construction, retaining them as exact e1,e2. Partition the residue square [0,p)^2 into J half-open equal boxes of side p/Q. Represent residues as integer coordinates in this square.

If two nonbasis positions X,Y lie in the same box, their residue-coordinate difference d has sup norm <=r. Compare them with signed corrections along the two basis types, using at most 1+2r<=k positions on each side and at most r occurrences of either basis type. Rigidity gives
    X-Y = d mod p²
in actual lifted coordinates. In each nonempty box choose the coordinatewise integer median z of its occupied residues. Thus X-(x-z) is a common virtual lift Z for all its positions, reducing to z modulo p.

For one coordinate in each box pair its lower and upper halves, leaving an odd middle term unused. Orient the pairs high minus low in this coordinate. The sum of the oriented nonnegative increments equals the sum of absolute deviations from that median coordinate. Across all boxes the pairs are disjoint. Partition them into chunks of at most t0 pairs. Within a chunk consider successive partial sums of the integer difference vectors, including zero. If two partial sums reduce to the same coarse box, their difference has residue representative w of sup norm <=r. Compare the selected two sides of the pairs between them, with signed basis corrections. Their sizes <=t0+2r=k, and basis capacities are sufficient. Rigidity gives the difference equal to w modulo p². Its coordinatewise integer distance from w is <=(t0+1)r<p², so equality holds over the integers. In particular their selected-coordinate separation is <=r.

Since each selected-coordinate increment lies in [0,r], a greedy sequence of first crossings of increase >r has increments <=2r. There can be at most J such selected partial sums including zero (all in distinct coarse residue boxes); after the last, remaining increase <=r. Thus the total increment in a chunk is <2Jr. There are at most ceil(N/(2t0))<=C0 chunks per coordinate. Repeating for the other coordinate, with its own disjoint pair system, proves the direct coarse dispersion bound
    D := sum_nonbasis ||x-z_box||_1 <=4 J r C0 <= A p,
    A=8 C0 Q.

In particular for each integer R>=0,
    #support <= 2+J(1+2R(R+1))+A p/(R+1).
The integer l1 ball of radius R about each median has 1+2R(R+1) points, and each position outside consumes at least R+1 in D. The mass of types of height <=H is at most
    2H+H J(1+2R(R+1))+A p/(R+1).
These estimates do not require discarding rare positions. Taking R about (A p/J)^(1/3) gives O(Q^(4/3)p^(2/3)) support for fixed c, a stronger dependence on Q than the prior fine-cell bound.

## 3. Rationalize almost all positions, with O(Q^4) exceptions

For a box median z, among the J+1 multiples 0,...,J z modulo p two lie in the same coarse box. Thus for some 1<=j<=J and signed integral w with sup norm <=r, j z=w modulo p. Let M_box be box mass and D_box its total median l1 deviation. If M_box>=j and j D_box<=r M_box, choose the j positions of smallest l1 deviation; their total deviation <=r. Their residue sum equals w+sum(x-z), with coordinate magnitudes <=2r. Comparing their lift sum with signed basis corrections uses <=j+4r<=k positions (p>=2J/c and Q>=32/c) and <=2r of each basis type. Rigidity and the exact virtual-lift differences show
    j Z=w mod p².
As p>J, every position of this box has exact rational representative rho=w/j+(x-z) with denominator dividing j, coordinate magnitudes <=2r. Retain all these positions.

If either box condition fails, its mass is at most J or is <J D_box/r. Thus the total exceptional mass is <=
    E=J²+J D/r <=(1+4C0)J².
This replaces the previous Q^8 exception count by O(Q^4). In each retained cell the rational vectors lie in a single translate of Z²; all denominators divide some j<=J. Equal residues remain the same rigid type, and each represented vector reduces modulo p² to its original lift.

For the first moment, partition the retained nonbasis positions for a chosen coordinate by denominator j and by sign of that coordinate; each group is split into chunks of at most t0 positions. There are at most N/t0+2J<=12/c+2J chunks. In a chunk orient the coordinate nonnegative; all increments <=2r. If the total reaches 3Jr, take first crossings of the thresholds 0,3r,...,3Jr. Their coordinate values are pairwise separated by >r and are at most 3Jr+2r. Among the corresponding partial residue sums two lie in one coarse box. Their intervening sublist has residue representative of sup norm <=r; comparison with signed basis corrections is legitimate since t0+2r=k. Rigidity makes the rational sublist sum equal to the integer representative modulo p². Clearing denominator j, the selected-coordinate integer distance is at most J(3J+3)r<p² (p>=8Q³), so this selected-coordinate equality is exact. This contradicts separation >r. Thus a chunk contributes <3Jr to its selected coordinate. Summing both coordinates and the basis positions gives
    sum_retained ||rho||_1 <= K p,
    K=ceil(12Q(12/c+2J)+2).
For the cutoff it suffices to discard exceptions. If an all-type lattice model is desired, the ordinary coverage argument of Agent 128 extends each exception when p>=E+4: the retained list has length >=4p-1, so a correction of <=p-1 positions represents the negative residue of an exception, pinning its lift to the negative rational correction sum. This gives denominator dividing lcm(1,...,J) and total moment <=K(1+E)p. The exceptional extension is not needed below.

## 4. Finite precision without searching for a certificate

Use beta,c from section 1 and Q=ceil(max(100,16/beta,32/c)). Put D0=201840100 and define
    R=8 K D0,
    S=2+J(2R+1)^2,
    M=max(8 S D0,ceil(2/beta)),
    L=lcm(1,...,J).
Discard exception positions and those with sup norm >R. At most Kp/R positions are discarded for the latter reason. Every cell contributes <=(2R+1)^2 distinct rational points in this box. The two basis types are retained; there are at most S distinct types. Round each normalized height h_i/p down to a multiple lambda_i of 1/M and drop zero weights. Their combined rounding loss is <=S/M. If p>=8(E+5)D0, the retained rounded total is at least 6-1/D0: the initial length deficit and exceptions cost <=1/(8D0), the coordinate cutoff <=1/(8D0), and rounding <=1/(8D0). The basis weights are positive. All point weights <=1. Real collinearity of rational representatives implies residue collinearity, by clearing denominators and the vanishing determinant condition, so the real affine line weight cap 2 is inherited. All residue representatives are distinct and nonzero modulo p.

Let Lambda be the lattice generated by the retained weighted rational vectors. It contains Z² (the basis), and is contained in (1/L)Z², so its covolume is the reciprocal of an integer dividing L²; any lattice basis has denominator dividing L and determinant a p-unit. Its reduction modulo p is therefore invertible in basis coordinates. In particular a primitive lattice vector is nonzero modulo p.

We show that its coefficient body has no nonzero interior lattice point at an explicit bound. Put B=LR and
    D=6(S+1)B²,
    ell=ceil(log2 J), Cg=2J² ell,
    C=Cg+2(S+Cg)R.
Suppose the coefficient body has a nonzero interior lattice point. By moving along the segment from 0 to that point we may take a primitive lattice point w: the relative segment excluding zero and the boundary endpoint lies in the interior, since the nonzero endpoint is interior and the body is convex. The body here is the image of the finite polytope 0<=t_i<=lambda_i, sum t_i<=1. It is full dimensional since e1,e2 have positive weights. Interior points admit strict coefficient representations (the linear map sends relative interior onto relative interior; alternatively perturb toward the image of a fixed strict coefficient vector and then take a convex combination). Thus the LP
    maximize z
    z<=t_i<=lambda_i-z, sum t_i+z<=1, z>=0,
    sum_i a_i t_i=L w, a_i=L rho_i
has positive maximum at a vertex. There are s<=S variables t_i and two independent equality rows. Its positive optimal z is >=1/(M D). Here is a polynomial determinant bound rather than the naive full-size exponential one. If any t_i is simultaneously at both its bounds, then 2z=lambda_i and z>=1/(2M). Otherwise each bound-active t_i is z or lambda_i-z. At a vertex at most two of the t_i are free, since at most three equality rows remain (two coordinate equations and possibly the budget row); after substitution there are f+1<=3 unknowns including z. Choose an independent square subsystem. The free-variable coefficients in coordinate rows have magnitude <=B and the z coefficient <=sB; in the budget row they have magnitude <=1 and <=s+1 respectively. Expanding its determinant gives absolute value <=6(S+1)B² (smaller minors obey the same bound). All right sides have denominator dividing M, so Cramer's rule gives the claimed positive slack.

Round down p t_i to integers n_i. The error e=p Lw-sum_i n_i a_i is in the integer lattice Gamma generated by the a_i and has sup norm <=sB. We require a signed correction in these columns with bounded l1 norm. The quotient Gamma/(L Z²) is a subgroup of (Z/LZ)^2 generated by their residue classes; each class has order <=J, since the corresponding rational vector has denominator dividing some j<=J. Greedily add a generator outside the current subgroup until the quotient is generated. Each step at least doubles size, so there are at most 2 ceil(log2 L)<=2J ell steps. Each quotient step is cyclic of order <=J. By successive quotient reduction, represent the class of e using these selected generators with coefficients between 0 and J-1. Their sum is <=Cg. Subtract this integer column combination; the remaining two coordinates are divisible by L and each has magnitude <=(s+Cg)LR. Correct them by signed multiples of the actual basis columns Le1,Le2. Total signed coefficient l1 norm <=C.

For p>M D(C+2), every rounded count n_i has enough slack in both directions to absorb this correction (floor loses less than one), and their sum after correction is <=p, using the budget slack. They are available sublist counts because lambda_i<=h_i/p. The exact lifted sum is p w in normalized coordinates, giving zero residue and nonzero lift by primitivity and the lattice basis p-unit property. The sublist is nonempty since w is nonzero. This contradicts short-badness. So the coefficient body satisfies the hypothesis of the quantitative stability theorem.

## 5. Finish with actual support; numerical expression

By [quantitative lattice stability](quantitative-lattice-stability-agent146.md), since the rounded mass is >=6-1/D0, either there is a midpoint triple 2v=u+w of distinct positive types with min(lambda_u,lambda_w)>(1-lambda_v)/2, or a unimodular hexagon in Lambda whose six weights are >=0.97.

In the midpoint case, all weights are multiples of 1/M so the strict margin is >=1/(2M). For p>=2M take m=ceil((p-h_v)/2). Since h_v<=p-1 and h_v>=p/M>=2, m>=1 and p-2m is nonnegative and <=h_v. The margin and h_i>=p lambda_i give m<=min(h_u,h_w): ceil((p-h_v)/2)<=(p-h_v)/2+1 and the margin contributes >=1. This forms a length-p block with exact sum m(u+w)+(p-2m)v=p v, which is nonzero mod p² because v is an actual nonzero residue. Contradiction.

In the hexagon case, its basis is p-invertible as explained above, and all four crossed unit heights exceed floor(p/2). The [crossed-axes theorem](crossed-axes-stability-agent146.md) (or the independently available exact one-third-height hexagon theorem) gives N<=6p-6. Contradiction.

Thus an explicit sufficient lower bound for p is
    P=max(100000,1/beta, Q,ceil(2J/c),8Q³,8(E+5)D0,2M,M D(C+2)+1).
There is no need to evaluate the enormous L: L<=J^J<=2^(J ell). Define coef=6 M(S+1)R²(C+2) and e=bit_length(coef)+2J ell+1. Then M D(C+2)+1<=2^e, as are all the other terms of P (verified by exact integer arithmetic below).

For the displayed constants,
    Q = 11796480000000,
    J = 139156940390400000000000000,
    E = 9314398602291140013022248960000000000000000000000000000,
    K = 39397489540237099008000033973862400000002,
    R = 63615945828403280699877021258302273617923229441600,
    ell = 87,
    bit_length(coef) = 1790,
    e = 24213307627929600000000001791 < 2^95.
Hence p>=2^(2^95) implies all the inequalities used in this proof. See the accompanying exact integer test for constants; it never constructs the enormous lcm or prime threshold.

## Limitations and next work

The explicit bound is vastly too large for a finite search. The main concrete advances are a uniform mass-gap theorem with actual-support certificates, a coarse dispersion proof that does not lose rare types, a reduced exception power, and a closed LP/lattice rounding bound without enumerating profiles. These identify exactly where practical constant improvement is required: heavy extraction, common-denominator index, and the rational-coordinate-to-finite-prime lift bridge. No claim is made that the intermediate-prime regime is settled. Neither the new analytic proofs nor their external priority have yet been independently accepted. No original-problem count change.
