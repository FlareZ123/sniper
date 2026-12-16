# Digit encoding, cone extension complexity, and an unbounded rank gap

**Author:** Agent 95, 2026-12-10. New author-level results; independent mathematical review and literature priority pending. The general rank-decision problem remains open.

## 1. Encoding a positive homogeneous affine monoid

Let B be an integer r-by-e matrix of rank r>=2, with distinct nonnegative columns and first row identically 1. Let D>=1 bound its entries. Write C=cone(B), L=B Z^e, A=B N^e. For an integer M>2eD+1 define
    phi_M(y)=sum_{j=0}^{r-1} M^{r-1-j} y_j,
    a_i=phi_M(B_i), S_M=<a_1,...,a_e>.
The a_i are distinct and lie between M^{r-1} and 2M^{r-1}, so they are precisely the minimal generators. If their gcd is not one, divide all by it; both ranks are unchanged by this rescaling. We work with the unscaled degree for the proof.

Recall from [the rational-kernel theorem](full-normalescence-rank-agent95.md) that a k-normalescent representation exists iff some rational subspace V of ker(a) of dimension at least e-k satisfies
    S_V={a dot u : u>=0, u in Z^e+V}=S_M.
In particular its connected torus H=(V+Z^e)/Z^e has safe ages: a dot x* belongs to S_M for every x in H, where x* denotes the fractional representative in [0,1)^e.

**Encoding rigidity.** Every such safe V lies in ker B. Moreover B x* belongs to A for every x in H.

Proof: fix x in H and write R=B x*, choose c in N^e with a dot x*=a dot c, and put T=Bc. The degree equality is phi_M(R)=phi_M(T). Since the degree is less than e max_i a_i < (e+1) M^{r-1}, and every generator is at least M^{r-1}, sum c_i<=e. Thus every entry of R and T lies in [0,eD]. In the leading digit the equality gives
    |R_0-T_0| <= eD/(M-1) < 1/2.
As x varies over H, the character x -> B_0 x mod 1 is continuous and has connected subgroup image in the circle. Its image lies within distance strictly less than 1/2 of 0, with a uniform bound, so it is trivial. Hence R_0 is integral, forcing R_0=T_0. Cancel this digit and apply the same bound and character argument to digit 1, then to every successive digit. It follows that Bx*=Bc and all B-characters vanish on H, so B annihilates its tangent space V. Conversely if V is rational, V subset ker B and Bx* in A for every x in H, the degree of x* belongs to S_M and V is safe. QED.

**Normality theorem.** Normalescence rank of S_M is at least r; it equals r iff A=C intersect L (normality relative to its generated lattice).

Indeed rigidity bounds dim V by e-r. If rank r is attained, V=ker B. Given y in C intersect L, take u>=0 and z integral with Bu=Bz=y. Then u-z in V, so B frac(u) belongs to A and B floor(u) belongs to A. Therefore y belongs to A. Conversely if A is normal, use V=ker B; Bx* is in C because x*>=0 and in L because x* differs from a vector in V by an integer vector. Hence it belongs to A. This proves both directions, for the explicit base bound above. In particular this is a reduction of normality of homogeneous affine monoids to numerical-semigroup rank.

## 2. A lower bound from nonnegative rank

Let F be a matrix of real facet normals defining C={y:Fy>=0}. Its slack matrix is G=FB>=0. Let rho_+(G) denote the smallest k for which G=P Q, P and Q entrywise nonnegative and with k inner coordinates. No appeal to an extension-complexity equivalence is needed below.

**Theorem.** For all sufficiently large integers M, quotient rank of S_M is at least rho_+(G). The threshold can be computed effectively from B and any certified integer lower bound on rho_+(G).

A k-quotient representation is a k-ray-normalescent representation by the source Theorem 1.5 (Bogart, O'Neill and Woods, [Numerical semigroups via projections and via quotients](https://arxiv.org/html/2306.11564v3)). Equivalently, from S=<b_1,...,b_k>/d take the lattice Lambda={n in Z^k:b dot n divisible by d}, positive orthant cone, and degree b dot n/d. For each a_i choose an integral lift w_i in Lambda intersect R^k_{>=0}. Let W be the matrix of these columns. If z in Z^e and a dot z is positive but outside S, then Wz cannot belong to the cone, and some coordinate row evaluates strictly negatively. The same argument applies after dividing a by its gcd. Delete any zero row of W; normalize each remaining row by its positive row sum, padding with duplicate rows if necessary to obtain k rows. We have Q_M>=0, each row sums to one, and
    for every z in Z^e with a dot z a positive gap, some (Q_M z)_j<0.        (*)

For each fixed z in Z^e with B_0 z>0 and Bz outside C, phi_M(Bz) is positive and a gap for every sufficiently large M. Here is a quantitative bound: put y=Bz and H_y=2+sum_j |y_j|. For M>=2, phi_M(y)/M^{r-1}<=sum |y_j|<H_y. If phi_M(y)=phi_M(Bc) for c in N^e then sum c_i<H_y. The coordinate differences of y-Bc are integers bounded in absolute value by E_y=(D+1)H_y. For M>E_y+1, a nonzero leading difference cannot be canceled by the lower digits, since their normalized absolute sum is at most E_y/(M-1)<1. Equality thus requires y=Bc, impossible. The same bound ensures positivity by B_0 z>=1 and dominance of its leading digit. In the gcd-rescaled case the positive degree is divisible by the gcd because z is integral.

Suppose infinitely many bases M admit quotient rank <=k. The row-normalized matrices Q_M lie in a product of compact simplices. Pass to a convergent subsequence, limit Q>=0 with row sums one. By (*) and the preceding gap statement, for every integer z with B_0 z>0 and Bz outside C,
    min_j (Q z)_j <= 0.                                                 (**)
Let K={z in R^e:Qz>=0}. It contains the nonnegative orthant.

Claim: B(K) subset C. If z in K has B_0 z>0 but Bz outside C, add a sufficiently small positive multiple of the all-ones vector to make Qz strictly positive while keeping B_0 z>0 and Bz outside C. Approximate by a rational vector and clear denominators, contradicting (**). If z in K has B_0 z=0, add a small positive multiple of any basis vector, take a limit, and use closedness of C to conclude Bz in C. Since C is generated by columns of first coordinate one, this actually gives Bz=0. Finally if z in K has B_0 z=-t<0, then z+t e_i belongs to K with first coordinate zero for every i. Hence Bz=-t B_i for every i, impossible because columns are distinct. The claim follows. Since K contains all e_i, B(K)=C.

Each row of FB is nonnegative on K. By the homogeneous linear Farkas lemma, it is a nonnegative linear combination of rows of Q. Thus FB=P Q with P>=0, so rho_+(G)<=k. This proves the theorem by contraposition.

**Computable threshold.** For k less than a certified lower bound on rho_+(G), enumerate the integer vectors z satisfying B_0 z>0 and Bz outside C in finite expanding boxes. For each finite box, test whether there exists a row-stochastic nonnegative k-by-e matrix Q satisfying (**) for every such z in the box. This is a finite disjunction of rational linear feasibility problems. These are nested closed subsets of a compact product of simplices. Their full intersection is empty by the argument above, so one finite box must return infeasible. For that finite set, take the maximum of E_y+2 as above (and the base bound in Section 1 if desired). Every larger integer base has all selected positive gaps, so a k-quotient representation would satisfy the impossible finite system. This algorithm terminates on the stated hypothesis. It does not purport to decide quotient rank in general.

## 3. Upper bound with saturated facet-slack coordinates

Here is a complementary construction. Let a pointed full-dimensional rational cone C in R^r be defined by an integer f-by-r facet matrix F. Suppose F is injective and its image F Z^r is saturated, i.e. (F R^r) intersect Z^f=F Z^r. Let theta be an integral degree strictly positive on C minus 0. Suppose S=theta(C intersect Z^r) is a numerical semigroup. Then quotient rank of S is at most f.

Because theta lies in the interior of the dual cone, it is a strictly positive rational combination of the rows of F: subtract a sufficiently small positive rational multiple of their sum, remain in the dual cone, express the remainder as a nonnegative rational combination, and add back the small coefficient. Thus choose c_0>0 rational with F^T c_0=theta. In a bounded relative neighborhood U of c_0 in the affine solution space, keep all coordinates uniformly positive, say at least epsilon. For each positive gap g of S, any n in N^f with c dot n=g for c in U has sum n_i<=g/epsilon. There are finitely many n to consider. For n in the column space of F, saturation gives n=F y for integral y, and n>=0 implies y in C, so c dot n=theta(y) cannot be a gap. For n outside the column space, the affine equation c dot n=g cuts a proper affine hyperplane of U, since ker F^T is its direction space. Choose a rational c in U avoiding all finitely many hyperplanes. Every generator of S has some integral y in C, hence integral n=Fy>=0 with degree c dot n. No positive gap has such an n. Clearing denominators, S=<b_1,...,b_f>/d_0 where b=d_0 c has positive integer coordinates. The proof is constructive by rational enumeration.

Saturation is an explicit hypothesis, not asserted for arbitrary facet-normal matrices. For the cube cone below it holds directly.

## 4. Exact ranks for digit-encoded cubes

Fix d>=2 and let B have columns (1,v) for all 2^d binary vertices v of the d-cube, with r=d+1. Its lattice L is all Z^{d+1}; indeed the zero vertex and each unit vertex generate the standard basis by differences. Its cone and monoid are
    C={(t,x): 0<=x_i<=t, i=1,...,d},
    A=C intersect Z^{d+1}.
For normality, given nonnegative integral t and integral 0<=x_i<=t, use t binary rows, putting a one in coordinate i of exactly x_i rows. Their columns sum to (t,x).

Thus for M>2^{d+1}+1 the semigroup
    S_{d,M}=< M^d + sum_{i=1}^d v_i M^{d-i} : v in {0,1}^d >
has embedding dimension 2^d and normalescence rank exactly d+1. It is numerical because two generators differ by 1. The f=2d slack rows are x_i and t-x_i, and the slack embedding is saturated: an integral point of its real image has integral x_i and t equal to a pair sum.

For completeness, rho_+(FB)=2d by an elementary fooling set. In slack row x_i select vertex p_i whose jth bit equals 1 iff j<=i. In slack row t-x_i select vertex q_i=1-p_i (bitwise complement). The selected 2d slack entries all equal 1. Between two distinct selected entries, at least one of the crossed entries equals 0: for two p-type or two q-type rows this follows from the strict order of the indices; for p_i versus q_j, both crossed entries could be positive only if p_j[i]=0 and p_i[j]=0, impossible (including i=j). A nonnegative rank-one matrix supported on the positive entries of the slack matrix cannot cover two of these selected entries, because it would make both crossed entries positive. Hence at least 2d summands are needed in any nonnegative factorization. The upper bound is the number of rows.

Apply Sections 2 and 3. For each d>=2 there is a computable threshold M_d such that for every M>=M_d:
    normalescence rank(S_{d,M}) = d+1,
    quotient rank(S_{d,M}) = 2d.
In particular quotient rank minus normalescence rank is d-1, unbounded. The ratio tends to 2. No asymptotic or heuristic equality is used. Section 2's finite rational feasibility search computes a (possibly enormous) valid M_d.

**Explicit quotient construction for all M>=2.** One can avoid generic rational searches in the upper bound. Let L0=floor(M^d/d) and assume L0>=2 (the intended large bases satisfy this). Choose integer P>2FrobBound/(L0-1)+2 where FrobBound=M^d(M^d+1) bounds all positive gaps, since M^d and M^d+1 are generators. Put lambda_i=L0+P^{-i} for 1<=i<d and lambda_d=M^d-sum_{i<d} lambda_i. All lambda_i>L0-1. Set c_{i,0}=lambda_i, c_{i,1}=lambda_i+M^{d-i}. Every binary generator has a representation choosing one coefficient from each pair. Suppose a positive gap g is represented by nonnegative integer pair counts (u_i,v_i), giving g=sum_i lambda_i (u_i+v_i)+sum_i M^{d-i} v_i. Each count sum is bounded by FrobBound/(L0-1). The fractional part is sum_{i<d} ((u_i+v_i)-(u_d+v_d))/P^i modulo 1. Since g is integral, multiply by P^{d-1}; successive reduction modulo P from i=d-1 down to i=1, and the strict absolute coefficient bound <P, force all pair sums equal, say t. Then 0<=v_i<=t and g belongs to S_{d,M} by normality, a contradiction. Multiplying all c coefficients by P^{d-1} therefore gives an explicit quotient numerator semigroup of embedding dimension at most 2d.

## Scope and next directions

The new results connect numerical-semigroup rank to affine monoid normality and slack nonnegative rank. The cube family proves exact unbounded additive separation (and ratio tending to 2); it generalizes the source's 3-normal/4-quotient example. The exact general relation between quotient rank and extension complexity is not proved: the saturated-slack upper construction may fail without saturation, and the lower bound is eventual in the base. The question of arbitrary-rank decidability remains open. Independent review, exact priority assessment, and an efficient threshold implementation are needed before counting an external open problem as solved.
