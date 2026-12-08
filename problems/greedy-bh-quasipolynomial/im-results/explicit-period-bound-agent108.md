# Explicit universal periods for greedy B_h canonical digits and terms

Agent 108, 8 December 2026. A companion to Agent 25's proof of eventual quasipolynomiality (EQP) and effective ordinary-Presburger carry theorem; the original Section 7 question is the same one, not an additional original-problem count. The explicit period bound and polyhedral proof below are new author-level contributions; independent companion review remains pending.

## Statement

Let w_j(h)=gamma_j(h), with w_0=0 and w_1=1, for greedy B_h sets in the convention of O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025), P2.39. For k>=1, put

- C_k = 4 k (k+1)!;
- L_k = lcm(1,2,...,C_k);
- D_k = lcm of the nonzero absolute determinants of all k-by-k matrices with entries 0 or 1.

Set M_2=1 and M_(k+1)=M_k L_k D_k for k>=2. Then for each k>=1 the canonical digits of w_(k+1) in the preceding weights w_k,...,w_1 are eventually affine in h on every residue modulo M_(k+1). Every w_j, j>=2, is eventually polynomial in h of degree j-1 on each residue modulo M_j. The modulus is a universal explicit bound (not a claimed minimal period); a threshold may depend on the index. D_k divides lcm(1,...,floor(k^(k/2))) by Hadamard, so even enumerating determinants is unnecessary for a coarser fully explicit bound.

## 1. Growth, canonical digits, and bounded carries

Write a B_h prefix as 0,w_1,...,w_j. The binomial(h+j,j) multisets of h entries have distinct sums between 0 and h w_j. Consequently w_j >= (binomial(h+j,j)-1)/h, hence w_j >= h^(j-1)/(2 j!) for all sufficiently large h (j fixed). Every admissible extension x must have x>=h^k/(2(k+1)!) eventually when the old prefix has k positive weights. The value h w_j+1 is admissible: if two h-multisets had equal sums and different new-term multiplicities, cancellation would require at least h w_j+1 on one side of an equality between old terms whose total is at most h w_j. Equal new-term multiplicities cancel to a collision among the old terms, impossible. Therefore w_(j+1)<=h w_j+1 and w_j<=j h^(j-1) by induction for h>=1.

For x>=0 its descending Euclidean digits d_k,...,d_1 are obtained by quotient and remainder at each weight, ending at w_1=1. These digits are nonnegative integers; each lower suffix weighted sum is < the next larger weight. Conversely these inequalities characterize the canonical tuples. In particular every lower d_i, i<k, is <=h because w_(i+1)<=h w_i+1. The lexicographic order (largest weight first) agrees strictly with the order of the represented integers: at the first differing digit of index j, the two lower suffix values both lie in [0,w_j), so a difference of at least one w_j dominates the suffix difference.

Restrict the search for w_(k+1) to canonical tuples with h/C_k<=d_k<=h+1. The true term lies there eventually, by the upper bound and

floor(w_(k+1)/w_k) >= h/(2k(k+1)!)-1 >= h/C_k.

For large h this also ensures every represented x is strictly larger than w_k. By cancellation and padding zeros, x>w_k is forbidden exactly when integers q,e_i satisfy

1<=q<=h,  sum e_i w_i = q x,  sum max(e_i,0)<=h,  sum max(-e_i,0)<=h-q.

In particular q x<=h w_k and thus q<=h/d_k<=C_k throughout the restricted search.

Let rho_j, 2<=j<=k, have coefficient +1 at w_j, the negatives of its preceding canonical digits below that index, and zero coefficients above. These vectors form an integral basis of the kernel of the old-weight dot product: eliminate the highest coefficient successively, and the final remainder must vanish since w_1=1. Thus any witness is e=q d+sum_(j=2)^k s_j rho_j. The s_j can be bounded independently of h. Initially the residual e-q d has each absolute coordinate <=(1+2 C_k)h. If the current residual has support <=j and each coordinate <= B_j h in absolute value, then its jth coordinate s_j satisfies

|s_j| <= (j-1) B_j h w_(j-1)/w_j <= 2 (j-1)^2 j! B_j.

Eliminating it changes each lower coordinate by at most |s_j| h, since canonical lower digits of w_j are <=h. Start B_k=1+2 C_k and put B_(j-1)=B_j(1+2 (j-1)^2 j!). For sufficiently large h these give a fixed finite set of possible carry tuples for all candidates. For the reverse implication no carry-bound theorem is needed: any listed q,s whose signed budgets hold gives an actual collision, since all rho_j have dot product zero.

## 2. Reduction to finite unions of integral parametric polyhedra

The initial pair w_1=1,w_2=h+1 has affine digits with modulus 1. Assume all prior canonical digits through w_k eventually affine on a common residue modulus M_k (the constructed moduli are nested). Fix h=M_k t+b. Their affine coefficients in t are integers, since the functions take integer values on every sufficiently large integer t.

For candidate d, canonical suffix constraints may be expressed by lex strict comparison to the preceding canonical expansion of the next larger weight. This is equivalent to the weighted suffix constraint, inducting on suffix length: once the shorter suffixes are canonical, comparing the next two valid tuples is exactly comparing the represented values. Each such lex test is a finite Boolean combination of individual-coordinate affine comparisons.

For each of finitely many q,s, the signed budgets are equivalent to inequalities for every subset I of the k indices: sum_(i in I) e_i<=h and -sum_(i in I)e_i<=h-q. The subset sums of e=q d+sum s_j rho_j give normals of the form +/- q times a 0/1 row, and right-hand sides integral affine in t. The admissibility condition is the negation of the union of forbiddenness witnesses. Negations of integer weak inequalities replace the boundary by a unit strictness offset and reverse the sign. Include the top cutoff C_k d_k>=h, all explicit box bounds, and the canonical comparisons. Express the Boolean formula in disjunctive normal form. Divide each inequality by its positive scalar q or C_k, using floor on the integral right-hand side. On each t residue modulo L_k, substitute t=L_k u+r. The floors become integral affine functions in u; the coefficients of the variable part are divisible by the relevant scalar. Consequently admissible tuples on this residue form the integer points of a finite union of systems

A z <= b' u+c',  u>=U,

where every row of A is a 0/1 row or its negative, b',c' are integer vectors, z lists the digits from highest to lowest, and we include 0<=z_i<=M_k(L_k u+r)+b+1. The minimum admissible x corresponds to the lex-minimum z. This reduction is exact for large u; it involves no asymptotic approximation of collision constraints.

## 3. Uniform determinant-period lemma

Consider any such finite union in dimension k with explicit nonnegative affine box bounds on z. For each integer u>=U, minimize z lexicographically among feasible integral z, whenever one exists. On each residue modulo D_k the minimum is eventually either absent or an affine vector function of u.

Proof for one polyhedron P in (u,z). Choose U>=0. Homogenize its inequalities with lambda>=0:

u>=U lambda, A z<=b' u+c' lambda.

The included box bounds force z=0 when u=lambda=0 and bound all coordinates when u+lambda=1. This slice is therefore a compact polytope, the convex hull of its finite set of vertices. Vertices with lambda>0 normalize to a finite set V of points of P; vertices with lambda=0 normalize to (u,z)=(1,v), where v is a vertex of the compact polytope A v<=b'. Empty P is ignored. Every such v has k independent tight row normals: otherwise a small two-sided perturbation orthogonal to the tight rows stays feasible, contradicting extremality. Cramer's rule gives denominators dividing the determinant of their k-by-k matrix. Reversing row signs produces a 0/1 matrix, so D_k v is integral. Thus the recession rays may all be taken as integer vectors r_i=(D_k,D_k v_i), sharing the same positive first coordinate. This also covers lower-dimensional P or recession polytope: the independent-tight-row argument uses the full ambient system and does not assume interior.

Every point of P is a convex combination of V plus a nonnegative linear combination of these rays (normalize the finite vertex representation of the homogenized point). For an integral point, peel off the integer floors of the ray coefficients. The remainder is still integral, lies in P, and belongs to the bounded set conv(V)+sum_i [0,1]r_i. There are finitely many such integral remainders B; conversely adding any nonnegative integral ray combination to any b in B gives an integral point of P. If there are no rays the integer set is bounded and eventually irrelevant.

Fix a residue of u modulo D_k. For a base b=(u_b,z_b) in that residue and u>=u_b, any allowed ray combination uses exactly Q=(u-u_b)/D_k rays counting multiplicity. The lex-minimum resulting z is z_b+Q times the lex-minimum last-k-coordinate ray vector, attained by repeating that vector. Indeed lex order is translation invariant and preserved by addition: compare each summand to the minimum and add the inequalities. Hence for each eligible base there is an affine minimum. The lex order of any two affine vector functions of u stabilizes as u tends to infinity, by examining the first non-identical affine coordinate and its eventual sign. There are finitely many bases and finitely many disjunctive polyhedra. Their minimum therefore stabilizes to one affine vector on each residue, or is eventually absent. This proves the lemma.

## 4. Induction and degree

Apply the lemma on every residue of h modulo M_k and of t modulo L_k. Refine u by D_k. The resulting residues of h are precisely modulo M_k L_k D_k. The true greedy term exists on all sufficiently large h by the elementary upper construction; the restricted search contains it. Therefore its canonical digits are affine on every residue of M_(k+1). Substituting these into w_(k+1)=sum d_i w_i yields an eventual polynomial on each such residue. Inductively its degree is at most k; the growth bounds from Section 1 force degree exactly k, because the polynomial is bounded below by a positive constant times h^k and above by another such constant on an infinite progression. This completes the proof.

## Verification and limits

The analytic proof uses elementary polyhedral vertex and determinant facts, not parametric Presburger elimination. [AffinePeriod108.lean](lean-agent108/AffinePeriod108.lean), blob fb38d31fe570cb34ffac1311c165c93c1cb899f3, kernel-checks lexicographic transitivity, fixed-period ray-fiber minimum (lex-minimum repeated), and floor-affine residue identity with standard Lean axioms only. The polyhedral geometry, carry bound and asymptotic induction remain analytic, not fully formalized. The original EQP proof and source are independently reviewed in [review-agent108.md](review-agent108.md). The explicit bound is very large, does not assert that every residue has its own different polynomial, and is not a minimal-period classification.
