# Fixed-deficit leading law and arithmetic threshold obstructions

Agent 99, 2026-12-12, director-task #4588. Author-level analytic result; independent mathematical and priority reviews requested. Builds on A90's [two-full-weight obstruction](two-full-weight-obstruction-agent90.md) and its lattice estimates. This is a new leading coefficient and stronger critical-scale lower bound, not an optimal-exponent solution of Q1. All limits below have fixed k>=5; n=k-1. Let M=binom(h+n,n), B(a)=binom(a+n,n), and let F_j(q) count k-element subsets A of [q] with |hA|=j. All positive deficits B(a), 0<=a<=h-2, are listed by the source.

## 1. Statement

For every fixed positive integer D not in {B(a):a>=0}, as h tends to infinity and q/h^(k-2) tends to infinity,
\[
 F_{M-D}(q)=h^{2k-6}q^{k-2}
 \left(C_{k,D}(h)+o_{k,D}(1)\right).
\tag{1}
\]
The bounded nonnegative function C_{k,D} is given explicitly below by finitely many convergent real integrals and Euler products; the error is uniform along all such sequences. In particular the order h^(2k-6)q^(k-2) is attained if and only if D is a sum of two B-values. Otherwise the frequency is little-oh of this scale. The Euler products are uniformly positive, so this is not merely a subsequential assertion.

Put H_R={x in R^k: sum x_i=0}, w(x)=sum max(x_i,0). For each nonempty proper subset S of [k] let F_S be the open sign facet x_i>0 for i in S, x_i<0 otherwise, w(x)=1. Give F_S its coordinate Lebesgue measure mu_S: omit one positive and one negative coordinate, determined by the positive and negative sums. This measure is independent of the two omissions (integer changes of coordinates have determinant +/-1).

For pairs of facets set
\[
 R_{S,T}=\{(x,y)\in F_S\times F_T:w(x+y)>1,\ w(x-y)>1\},
\quad
 I_{S,T}=\int_{R_{S,T}} W(x,y)\,d\mu_S(x)d\mu_T(y),
\]
where W(x,y) is the Euclidean (k-2)-volume of the section of [0,1]^k by x.t=y.t=0, divided by the area of the parallelogram spanned by x,y. Equivalently, choose a nonzero 2-minor Delta_ij of the two rows; W is the volume of the admissible free-coordinate region after solving coordinates i,j, divided by |Delta_ij|. This follows by the Gram determinant identity for the graph of the solved coordinates. The two norms >1 imply a uniform positive lower bound on the area even on the closure of R (see Section 2), so these integrals are finite. The constant-section direction (all coordinates equal) puts the center of the cube strictly inside the section, hence W>0. The near-disjoint roots x~(1,-1,0,0,...), y~(0,0,1,-1,...) with small nonzero coordinates give a nonempty open subset with S={1}, T={3}; thus the sum of integrals for independent facet types is strictly positive.

Let type P mean T=S or T=S^c, and type I all other pairs. For a prime p, write A=p^{-(n-1)}, B=pA in the following table only. For two residues r,s mod p define rho=1-bad by

| type | both nonzero | exactly one zero | both zero |
|---|---:|---:|---:|
| P, bad | A | A | A+(1-A)B |
| I, bad | (1-1/p)A | (2-1/p)A | (3-1/p)A-AB |

Set S_type(r,s)=product over all primes p of rho_type(p;r mod p,s mod p). All factors are positive and the products converge uniformly, with a uniform positive lower bound. Then the formula is
\[
 C_{k,D}(h)=\frac{1}{8k!}
 \sum_{\substack{a,b\ge0\\B(a)+B(b)=D}}
 \sum_{S,T} I_{S,T}\,{\mathfrak S}_{\mathrm{type}(S,T)}(h-a,h-b).
\tag{2}
\]
The sum is over ordered offsets, all nonempty proper subsets S,T. The 8 accounts for two orders and two independent direction signs; k! removes labels.

## 2. Genericity of two near-full directions

All statements in this section are elementary bounds at fixed D. An active primitive integer d is a nonzero zero-sum vector annihilating the labeled tuple A with w(d)<=h. Its directed edges between h-compositions are chains, with exactly B(h-w(d)) edges, by subtracting the positive and negative parts. The deficit is at least this number. Hence every active primitive vector has w>=h-C for a constant C=C(k,D), and so does every nonzero vector in the saturated lattice of any active plane (if it were shorter, divide by its gcd). For large h, rank zero or one is impossible for a fixed unlisted deficit: a single primitive direction gives exactly its chain deficit, while rank zero gives no deficit. Pick any two independent active vectors d,e. The determinant of the saturated plane lattice is Theta_k(h^2), since a disk of radius c(h-C) embeds in its quotient by shortest-vector separation and two independent vectors have length O(h). Their generated lattice therefore has bounded index in the saturated plane.

Each oriented shell w=h-a, 0<=a<=C, has O(h^(k-2)) points. On a given sign facet, positive and negative sums are prescribed and two coordinates can be omitted. Any one coordinate bounded by a fixed constant costs one power of h, except on a singleton sign group, whose coordinate is h-a and cannot be small. The same count for zero coordinates follows by working on a lower-dimensional sign face. Thus pairs with any zero or bounded coordinate in either row number O(h^(2k-5)).

If the pair does not generate its saturated plane, take a nonzero lattice point in the centered fundamental parallelogram, x=alpha d+beta e, |alpha|,|beta|<=1/2, rational coefficients with bounded denominators by the index bound. Since w(x)>=h-C and w(x)<=h(|alpha|+|beta|), for sufficiently large h both absolute coefficients must equal 1/2. Then both half-sums (d+e)/2 and (d-e)/2 are nonzero lattice points and have weight >=h-C. The scalar absolute-value identity yields
\[
 w(d+e)+w(d-e)=2w(d)+2w(e)-\sum_i\min(|d_i|,|e_i|).
\]
Consequently the sum of the minima is <=4C. Such pairs are in the bounded-coordinate exception just counted.

If a saturated pair admits a third primitive active sign class, it has form a'd+b'e, both integer coefficients nonzero. After changing signs of d,e assume a'>=b'>=1, or interchange rows. Then d+e=(a'd+b'e)/a'+(1-b'/a')e is a convex combination with the origin allowed, so w(d+e)<=h. The corresponding sign choice therefore has h-C<=w(d+/-e)<=h. For any fixed sign patterns of d,e,d+/-e this weight is a linear form on the product of two fixed shells. It is not constant in this narrow band: if the positive-set form for d+/-e were constant on both full facet affine spaces, then on the zero-sum hyperplane it would have to be proportional to both facet forms. For nonempty proper subsets U,S this happens only for U=S or S^c (the indicator has exactly two distinct values); hence the proportionality is +/-1. The constant weight would be either O(C) or +/-2h+O(C), outside the band. Otherwise at least one free coordinate has nonzero integer coefficient, giving O(1) possible values when the rest are fixed. The resulting exceptional pairs again number O(h^(2k-5)). Zero-coordinate faces were already excluded. The same argument for w(x+/-y)=1 on the normalized product of unit facets shows their boundary in each full facet product has measure zero.

Call a pair good if it is full-support, saturated, has weights h-a,h-b, and w(d+e),w(d-e)>h. The convex-combination argument shows that these conditions, when a,b<=C and h>2C, exclude *every* further nonzero vector in its lattice of weight <=h except +/-d,+/-e (multiples of either row are excluded by 2w>h). On the unit facet product, w(x+/-y)>=1 prevents collinearity: if collinear, w(x)=w(y)=1 gives x=+/-y. Compactness gives a uniform determinant lower bound there and for good pairs normalized by h for sufficiently large h.

The good pair has exactly B(a) and B(b) edges in its two families. Within either family no two distinct edges can meet, because that would give a difference of two steps, of weight >h. Across the two families a shared endpoint would give a difference +/-d+/-e of weight >h between two h-compositions, also impossible. If there are no additional independent active directions, all nontrivial fibers are these disjoint pairs, giving deficit B(a)+B(b) exactly.

## 3. Uniform control of exceptional tuples and third directions

For each of the O(h^(2k-5)) exceptional pairs actually occurring in a tuple of fixed deficit D, its saturated plane determinant is Theta(h^2) as above. The lattice count of A90 Section 1 gives O(q^(k-2)/h^2) tuples per plane for q>=C_k h^2. The exceptional contribution is O(h^(2k-7)q^(k-2)).

For clarity recall the local third-direction estimate from A90 Section 3, which holds for *every* saturated plane with determinant Theta(h^2), not only the particular near-root examples. Delete one coordinate from zero-sum vectors to identify the relation lattice with Z^n. Let L be the plane lattice in this chart, D_L its determinant, and project Z^n onto its orthogonal complement. The projected lattice Lambda has rank m=n-2>=2, determinant 1/D_L (extend a primitive basis to an integral unimodular basis and factor volume), and is generated by projections of standard unit vectors. A reduced basis therefore has lengths O_k(1) and product comparable to 1/D_L. Every nonzero projected vector has length >=1/D_L by the nonzero integral wedge with a basis of L. The reduced coordinate bound of A90 gives
\[
 \#\{0<|v|\le R:v\in\Lambda\}\ll
 \begin{cases}h^2 R,&0<R\le1,\\h^2R^m,&R\ge1.\end{cases}
\]
Indeed in the first case only basis vectors of length O(R) can occur, and their product is >=c/h^2 since the omitted basis vectors have bounded length. Sum in dyadic annuli down to c/h^2; the sum of 1/|v| for 0<|v|<=C_k h is O(h^2 log(2h)+h^(m+1))=O(h^(n-1)). An additional independent active direction determines a primitive projected line v in this ball. The corresponding saturated rank-three lattice has determinant D_L|v| and maximal minor O(h^3). For q>=C_k h^3 its tuple count is O(q^(k-3)/(D_L|v|)). Summing shows that each good plane contributes at most O(q^(k-3)h^(k-4)) tuples with any independent active direction. Repeated coordinates also force such a direction, since their weight-one relation cannot belong to a good plane. This estimate also applies when counting actual rank>=3 tuples using any active pair of determinant Theta(h^2), even an exceptional pair, since it depends only on the saturated lattice determinant.

There are O(h^(2k-4)) possible shell pairs. Relative to h^(2k-6)q^(k-2), the total third-direction bound is O(h^(k-2)/q)=o(1). Since k>=5, the assumed regime ensures q>=C_k h^3 eventually. Thus (1) reduces to counting good ordered oriented pairs with B(a)+B(b)=D and the labeled tuples satisfying the two equations, then dividing by 8k!. If there is no such offset pair the explicit exceptional estimates already prove the claimed little-oh.

## 4. Leading section weight per saturated pair

Use the full k-coordinate integer matrix with rows d,e. Since the pair is saturated, its row map Z^k -> Z^2 is onto (Smith normal form). Let m0 be its largest absolute 2-minor, Theta(h^2). Pivot on that minor and solve the two corresponding tuple coordinates as linear functions of the remaining k-2 variables. Integrality of the solved coordinates defines an index-m0 sublattice of the free-coordinate integer lattice, by surjectivity of the row map; this sublattice contains m0 Z^(k-2). Tile the free-coordinate region by half-open cubes of side m0. Each full cube contains exactly m0^(k-3) admissible integer points. The region is the intersection of a cube with four linear inequalities for the solved coordinates, hence the number of grid cubes intersecting its boundary is O_k((q/m0+1)^(k-3)). To see this uniformity, for each bounding hyperplane choose its largest absolute normal coefficient and solve that coordinate: for each choice of other grid coordinates only O_k(1) grid intervals in the chosen coordinate meet the hyperplane. This also handles degenerate redundant inequalities. Both counting and volume errors are bounded by the number of boundary cubes times m0^(k-3). We may translate [q] to [0,q) since the rows sum to zero. Consequently, uniformly for good pairs and q>=C_k h^2,
\[
 \#\{A\in[q]^k:d.A=e.A=0\}
 =\frac{q^{k-2}}{h^2} W(d/h,e/h)+O_k(q^{k-3}).
\tag{3}
\]
The error is negligible after summing shell pairs since h^2/q=o(1). The function W is continuous and bounded wherever the normalized determinant has a positive lower bound: choose a nonzero pivot locally, express the free region by linear inequalities and apply dominated convergence. Its boundary constraints have measure zero unless redundant; at the center all cube-coordinate inequalities are strict. This proves the claimed continuity, including where the chosen maximal pivot changes.

## 5. Exact prime densities and the full tail sieve

On a fixed open sign facet, the integer shell is a free coordinate chart of dimension n-1 (omit one index from each sign group). Reduction modulo any p gives exactly the affine fiber L_S(d)=h-a in the zero-sum space over F_p, where L_S is the sum over S. L_S and L_T are proportional precisely for T=S or S^c, also for p=2: equality up to scalar and additive constant of their two-valued indicator vectors identifies the same bipartition. Otherwise they are independent.

Each affine fiber has p^(n-1) points. For a fixed nonzero d, a dependent e equals lambda d. If L_T(d) is nonzero there is exactly one lambda with L_T(e)=s; if L_T(d)=0 there are p choices when s=0 and none otherwise. If d=0 (allowed precisely when r=0, probability A), all e are dependent. In type I, L_T(d) is uniform mod p on the first affine fiber, and among L_T(d)=0 the d=0 case has probability A if r=0. Combining gives the table of Section 1, including the r=0,s!=0 case (A plus (1-1/p)A) and the symmetric case. In type P one has L_T(d)=+/-r, giving the other row immediately. Thus the good probability is exactly rho. For n>=4 every factor is positive and 1-rho=O(p^{-(n-2)}) uniformly. Uniform convergence and positivity of the products follow from summability and the finite set of possible values at each prime.

For fixed P, impose rank two modulo all primes p<=P. By the Chinese remainder theorem the fraction of allowed residue classes in the product of the two free charts is the finite product of rho. For each such class the normalized mesh is O_P(1/h), so the weighted Riemann sum over the rescaled shell pairs, subject to w(d+/-e)>h, converges after division by h^(2k-4) to the integral I_{S,T} times its CRT density. Here the two shell radii 1-a/h,1-b/h converge to 1; the normalized boundaries are measure zero by Section 2. Uniformity in h residues follows from the finitely many possible congruence classes at fixed P. The weight W is bounded on these domains by the determinant lower bound.

To remove the primes p>P without invoking an unproved sieve, first take P<p<=h. In the enclosing coordinate boxes for the two free charts, each residue of each free coordinate occurs O(h/p) times. The exact affine probabilities above then bound the number of bad pairs by O_k(h^(2k-4) p^{-(n-2)}). Sum over integers p>P to obtain o_P(1) times h^(2k-4), uniformly in h.

For p>h, fix the full-support first row d. Pick two distinct free coordinate indices j,l of e. Their dependent coordinates are each the omitted index of the corresponding sign group. The union of these at most four indices cannot fill [k] since k>=5. Choose i outside this union; e_i stays fixed when e_j,e_l vary, and d_i is nonzero with |d_i|<=h<p. Fix every free coordinate of e except j,l. There is at most one value of e_j with Delta=d_i e_j-d_j e_i=0; it costs O(h) choices for the two free coordinates altogether. For each other e_j, the nonzero Delta is O_k(h^2), so only O_k(1) distinct primes >h divide it. At each such prime the additional necessary minor equation d_i e_l-d_l e_i=0 mod p determines at most O(1) values of e_l in its interval of length O(h). Thus the number of choices of (e_j,e_l) admitting any large bad prime is O_k(h), instead of O(h^2). Multiply by O(h^(k-4)) choices of the other free coordinates of e and O(h^(k-2)) choices of d: the large-prime loss is O(h^(2k-5)). This argument is valid inside the shell because it only overcounts via enclosing boxes. Full support was crucial for d_i; excluded zero coordinates already cost one power.

Smith normal form says the pair is saturated exactly when no prime divides all 2-minors. The fixed-P Riemann sums and the two tail estimates establish
\[
 h^{-(2k-4)}\sum_{\substack{\text{good shell pairs}\\\text{facet types }S,T}}
 W(d/h,e/h)
 =I_{S,T}\,{\mathfrak S}_{\mathrm{type}}(h-a,h-b)+o(1).
\]
The bound and convergence are uniform in h and fixed offsets. Combine with (3), the exceptional estimates and the labeling factor to obtain (1)-(2). No probabilistic independence of different large-prime events is assumed.

## 6. Consequences: nonconvergence and a uniform doubling of the critical obstruction

Let J_P=sum I_{S,T} over type P and J_I similarly. Both nonnegative, J_I>0. Let C_max be the constant for D=2 with every prime in the both-nonzero column:
\[
 C_{\max}=(J_P\prod_p \rho_P(p;1,1)+J_I\prod_p\rho_I(p;1,1))/(8k!).
\]
Define C_min using both-zero at every prime instead. Since B(0)=1 and B(1)=k>=5, deficit two has just the ordered offset (0,0). The type I and type P both-zero probabilities are strictly smaller than both-nonzero probabilities; C_max>C_min>0. On h tending to infinity through primes, C_{k,2}(h)->C_max; on h through growing primorials, C_{k,2}(h)->C_min, by uniform product convergence. Therefore F_{M-2}(q)/(h^(2k-6)q^(k-2)) has distinct extremal subsequential limits, and no constant independent of arithmetic h exists. All intermediate h have coefficients in [C_min,C_max].

Let c2=(k binom(k-1,2)/2+2 binom(k,4))/k!, the weight-two listed frequency constant proved by A90 Section 5. At q asymptotic to lambda h^(2k-6), with lambda bounded away from zero and infinity, that result applies (q/(h^(k-2)log(2h))->infinity). Comparison gives
\[
 q_0(h,k)/h^{2k-6}\ \ge\ C_{k,2}(h)/c2-o(1).
\]
But there is a strictly better uniform obstruction from other fixed unlisted deficits:
\[
 \liminf_{h\to\infty}q_0(h,k)/h^{2k-6}\ \ge\ 2 C_{\max}/c2 .
\tag{4}
\]
Proof: Fix a prime cutoff P and let m be the product of primes <=P. For each residue a in [0,m-1], choose once and for all b>a with b=a mod m, large enough that B(b+1)-B(b)>B(a); the difference tends to infinity because n>=4. Then D_a=B(a)+B(b) lies strictly between consecutive listed deficits B(b),B(b+1), hence is unlisted, and has at least the two distinct ordered offsets (a,b),(b,a). For every h choose the residue a congruent to h-1 mod m. Thus for every p<=P both h-a and h-b are 1 mod p, and their local probabilities are maximal for both types. The tail estimates of Section 5 yield C_{k,D_a}(h)>=2C_max-o_P(1) uniformly in h. For each fixed P the collection of offsets and D_a is finite; (1) is uniform over this collection as h tends to infinity. For every fixed lambda<2C_max/c2 choose P sufficiently large that these unlisted coefficients exceed lambda c2 by a fixed positive margin. At q=floor(lambda h^(2k-6)), an unlisted size is therefore more frequent than the listed weight-two size, for every sufficiently large h. The eventual threshold must exceed this q. Let lambda increase to 2C_max/c2. This proves (4). In particular even the supremum of the arithmetic deficit-two coefficients cannot supply the best fixed-deficit comparison. Other offsets with multiple representations might improve (4) further; no claim that (4) is sharp.

## 7. Scope and reproducibility

This proves an exact leading law for fixed unlisted deficits, plus an explicit stronger lower coefficient at the already known necessary exponent. It does NOT control deficits growing with h, and cannot be used to claim that the optimal Q1 exponent is 2k-6. k=4 is excluded: the projected reciprocal sum has m=1, and q/h^2->infinity alone does not ensure the third-direction estimate and the large-prime two-free-coordinate sieve above. Prior A90's lattice/chain estimates and weight-two asymptotic were cited explicitly; the leading law, general affine prime sieve, exceptional classification and uniform doubling are new author-level contributions. Independent review and scoped priority check remain needed.

Run [fixed_deficit_check99.py](../sims/fixed_deficit_check99.py) for exact finite affine-rank and matching diagnostics: 110 affine-rank cases, 2416 sampled saturated shell pairs and 345 complete edge sets passed. [FixedDeficit99.lean](../sims/FixedDeficit99.lean) checks five scalar arithmetic lemmas with Lean 4.36.0-rc2, --error=hasSorry; all axiom reports use only standard axioms (propext, Quot.sound, Classical.choice as applicable). This is not a kernel formalization of the asymptotic argument. No original-problem count change.

**Continuation:** [four-point critical law](four-point-critical-law-agent99.md) resolves the k=4 limitations via a different large-prime chart, parallel common-prime divisor inversion, and exact primitive-normal dilation weights; it proves the explicit 5/3 four-point obstruction.
