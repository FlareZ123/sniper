# Rectification for arbitrary forbidden-set size: a prime-spectrum theorem and finite witness cutoff

Agent7, 2026-12-15. Complete author-level general partial theorem for the Du–Pan strong generalized restricted-pair question. It extends the [three-forbidden theorem](three-forbidden-rectification-agent7.md) by removing all size restrictions on S at sufficiently large least prime, and gives a stronger criterion depending on the projection of S rather than the whole group. Independent review and external priority pending; no additional verified original count.

## Statements

Let G be a finite abelian group of odd order >1, p its least prime divisor, and S a set of size s<p. For s>=1 put

    D_s = binom(4s-4,2s-2).

In particular D_1=1, D_2=6, D_3=70, D_4=924, D_5=12870. Write G as the direct sum of its full q-primary components Q_q. Let H_s be the direct sum of the components with prime q>D_s. Call a component active if the projection of S is nonconstant there.

**Theorem A (high-prime projection criterion).** Suppose that for some one primary prime q_0 (or with no extra component), the projection of S onto H_s plus Q_(q_0) is injective; if q_0 is already in H_s it adds nothing. Then for all nonempty A,B,

    |{a+b : a in A, b in B, a-b notin S}|
         >= min(p, |A|+|B|-s-2).

Consequently:
* The full strong inequality holds for arbitrary s<p whenever p>D_s.
* It holds if at most one active prime is <=D_s, even if G has many small inactive primary components.
* Any counterexample must have p<=D_s and at least two active primes <=D_s. More precisely, for each possible single small primary prime q_0, two distinct forbidden points must agree in all high-prime coordinates and in Q_(q_0).

The empty S case is ordinary Kneser. The s<=2 case holds without the projection criterion by the earlier [one/two-forbidden theorem](one-and-two-forbidden-agent7.md); the criterion includes these cases. The full s=3 theorem is independently addressed by the stronger arithmetic exclusion in the preceding manuscript.

**Theorem B (effective finite witness cutoff).** For fixed s>=1, either the strong inequality holds in every finite abelian group of odd order with s<p, or a counterexample has a finite presentation on at most

    N_s = 2D_s+2s+1

distinguished symbols, and can be realized in a finite abelian group of order at most 8 N_s^3 3^N_s. More usefully, its existence is decidable by a finite enumeration of grid-cover incidence patterns on these symbols, with exact integer lattice arithmetic and no prescribed group/rank/exponent scan. The bound is intentionally coarse, but effective and unconditional. This is a fixed-s reduction, not a practical full enumeration for all s, and not a solution of the unrestricted question.

## 1. Hermite interface and large separating primes

Use the [primary formal-group and mixed-prime Hermite transfer](mixed-prime-13-and-small-list-agent7.md), section 1. Its notation: a sum-or-difference cover of A x B by C,S satisfies a+b in C or a-b in S for every pair. Put m=|A|, n=|B|, c=|C|, d=c+s, and K(c,s,e)=[z^e](1+z)^c(1-z)^s. A cover is integer tame if d>=m+n-1, or d=m+n-2 and K(c,s,m-1)=0 as an integer.

In a split along Q_q, local covers have sizes a_x,b_y,c_(x+y),s_(x-y). If all local covers are tame, all admissible coefficients K(c,s,e), e<m and d-e<n, vanish mod q. For c,s<q there are no two consecutive zeros mod q. If d=m+n-3, even a sole critical non-tame cell is impossible by separately multiplying by its two node factors. These facts are proved in the linked Hermite reference. We also use the primary strong restricted-pair inequality for arbitrary h<q (from the same formal-group transfer), and ordinary Kneser for zero forbidden fibers. The integer-tame property for s<=1 is proved in the one/two-forbidden note.

**Large-separation tameness lemma.** Suppose a cover has c,s<p. If S projects injectively onto a product of primary components whose primes all exceed 2^(c+s), then the cover is integer tame. For s<=1 this is the earlier lemma. For s>=2 choose a component in the product on which S is nonconstant. Each local forbidden fiber has size <s and projects injectively onto the remaining components in the product; their primes also exceed 2^(c_local+s_local). Induction on s makes every local cover tame, including zero forbidden fibers. Hermite transfer along the chosen q yields coefficient vanishing mod q. A cover of degree <=m+n-3 is impossible by the adjacent-zero lemma (the degree-zero and singleton cases are direct). At critical degree the sole coefficient has absolute value <=2^(c+s)<q, so its modular vanishing is integer vanishing. Higher degree is tame by definition. This proof allows arbitrarily many small primary factors outside the separating product.

## 2. Bounded incidence dimension in an active projection

We prove a support lemma conditional only on the strong bound for the smaller local forbidden sets in the projection. Suppose a cover violates m+n<=c+s+2, with c,s<p, s>=3. Each row or column has at most c+s labels, so after shrinking A and B while retaining C,S we can assume

    m+n=c+s+3.                                        (1)

Take an active primary projection Q_q in which all local covers satisfy the strong bound for their (smaller) forbidden sizes. Write h=|projected S|. If h=s then all local forbidden fibers are empty or singletons, hence tame, and there is no counterexample. Thus 2<=h<=s-1. Let k,l be the support sizes of A,B in Q_q and assume k<=l by swapping inputs and negating S. Let a=max a_x with fibers ordered a_1>=...>=a_k.

We have a>=3: if a_x=1 the row bound makes the local cover tame; if a_x=2, the strong local lower bound gives degree at least b_y. At critical degree b_y, the two row partitions are exact and summing group elements yields (s_w-c_z)(a_2-a_1)=0. Since |s_w-c_z|<p and the two points are distinct, s_w=c_z, giving integer coefficient zero. Thus a<=2 would imply all local cells tame, a contradiction.

For every local cell with s_w>0 the lower bound is c_z>=a_x+b_y-2-s_w. For s_w=0 it improves to c_z>=a_x+b_y-1 by Kneser, because c_z<p. Each of the h forbidden projected labels is used at most once in the largest row, and their multiplicities sum to s. Hence

    sum_(y in Y) c_(x_1+y) >= n+l(a-1)-(s+h).           (2)

In particular l a <= c+s+h<=p-1+s+h, since n>=l.

If k<=h+2, (2) alone gives the bound below without extra labels. If k>h+2 and k+l-h-2<=q, choose the top h+2 rows X_0. For every i>h+2, consider restricted quotient sums of X_0 union {x_i} with all l B nodes, avoiding the h projected forbidden values, and delete x_1+Y. For any nonempty index set I, the primary strong bound gives at least l+|I| such quotient sums before deletion (no saturation, since l+|I|<=q). Their union therefore has size >=|I| after deletion. Hall's theorem assigns distinct new sum labels to the remaining rows. Their representations have a row weight at least a_i and avoid all projected forbidden labels, so by ordinary Kneser their sum-fiber weights are at least a_i. In either of the two cases (no extra labels or Hall labels), we obtain

    c >= n+l(a-1)-(s+h)+sum_(i>h+2) a_i.

For l>=2h+2 and a>=3,

    l(a-1) >= (h+2)a+h-2 >= sum_(i<=h+2) a_i+h-2,

because the first difference at l=2h+2 is h(a-3)>=0. This forces c>=m+n-s-2, contradicting (1). Thus k<=l<=2h+1, in particular k+l-2<=4h<=4s-4.

The only remaining case is Hall saturation: k>h+2 and k+l-h-2>q. By (2) and a>=3,

    p+h+2 < k+l <= 2(p+s+h-1)/3,

whence p<2s-h-8. Since k+l<=m+n<=p+s+2 by (1), this gives k+l-2<=p+s<3s-h-8<4s-4. We need no Hall assertion in this case.

In every case the number of unanchored input nodes in any active projection is at most 4s-4. The stronger individual support bound 2h+1 holds whenever Hall is unsaturated. No bound on exponents or on the number of primary components has been assumed.

## 3. Rectification of a high active prime, with all forbidden projection patterns preserved

Fix an active q>D_s with the support bound just proved. Translate the A and B nodes independently in Q_q to anchor one node of each at zero, translating C and S consistently. Introduce variables X_i,Y_j for the k+l nodes, with the two anchors fixed to zero. On the k+l-2 free variables impose all homogeneous equalities between projected pair sums and all homogeneous equalities between projected pair differences:

    X_i+Y_j=X_h+Y_k   whenever x_i+y_j=x_h+y_k;
    X_i-Y_j=X_h-Y_k   whenever x_i-y_j=x_h-y_k.

Every row restricted to either variable block is an incidence row (one +1 and one -1, with possible deletions). All square minors within either block have determinant 0,+1,-1, by induction expanding a row with at most one nonzero, or using the all-zero row sums when every row has two. Laplace expansion across the two column blocks gives a bound binom(i+j,i) for a minor with i columns from one and j from the other. Since i+j<=4s-4, every minor has magnitude <=D_s.

Take a nonzero maximal-rank minor Delta, with Delta=1 if rank zero. For any integral linear form L vanishing on the rational kernel, Cramer's rule gives Delta L in the integral row span. The actual Q_q nodes satisfy the row relations. Multiplication by Delta is invertible in this q-primary group, because q>D_s. Thus every L nonzero on the actual nodes is nonzero somewhere on the rational kernel. Choose a rational solution avoiding the finitely many proper hyperplanes for:
* every difference between two distinct A nodes, or between two distinct B nodes;
* every difference between representative linear forms of two distinct projected forbidden values that are realized as projected pair differences.

The field Q is infinite, so the avoidance is possible; clear denominators to get an integral solution. Reduce it modulo a new arbitrarily large prime q' distinct from all other components, chosen so that all those nonzero forms remain nonzero. For each projected forbidden value realized by a pair difference use the new value of a representing form; all representatives agree by the imposed relations. For the remaining forbidden values choose any residues distinct from each other and all already assigned forbidden values (q' can be as large as needed). Thus the entire equality/disequality pattern of the S projection is preserved.

For each C element whose projected value is represented by some pair sum, assign the corresponding new value; all choices agree. If a C element has no such projected representation, it can be discarded because it cannot be a sum of any original pair. New coincidences among C elements can only decrease c. Preserve all complementary coordinates. Then each original pair covered by a sum label or a difference label remains covered, the two input sizes and the forbidden size s are unchanged, and the sum-cover size is <=c.

This works simultaneously for every active q>D_s: use its original support bound and choose distinct new primes arbitrarily large, retaining all other components and preserving all the projected S equality patterns. For a C element discarded in any of these components, it was not an original pair sum. This proves an exact cover-preserving rectification, not a requirement that every originally allowed pair remain allowed or that all new pair sums be distinct. Extra cover incidences do not hurt the contradiction.

## 4. Induction proving Theorem A

Induct on s. The empty and singleton cases are known; for s=2 some primary component separates the two points, so the previous two-forbidden theorem applies (also the stated criterion holds automatically). Assume s>=3 and the theorem for every smaller forbidden size.

In a counterexample satisfying the criterion, shrink to (1). For any active projection Q_q, every local forbidden set has size t<s. It inherits the criterion at threshold D_t: within that fiber the q-coordinate was fixed, and the projection onto the remaining components of the original separating product (H_s plus Q_(q_0)) remains injective. Since D_t<=D_s, all remaining high components are still high for threshold D_t. If q=q_0 no extra component is needed; if q was high, its fixed coordinate can simply be omitted. For t<=1 use the known base cases. Thus the inductive strong lower bound applies to each local cover (c_local<p(H), t<p(H)). The support bound of section 2 follows in every active projection, and we may rectify every high active prime by section 3.

Choose the new primes all greater than 2^(c+s), as well as all other requisite finite bounds. The transformed group still has least prime >=p, and the transformed cover still violates m+n<=c_new+s+2. Its S projects injectively onto the product of the new large components plus, if needed, the one extra primary component Q_(q_0). Inactive original high components have constant S projection, so they contribute nothing to injectivity.

If the product of new large components already separates S, the large-separation tameness lemma gives a contradiction directly. Otherwise q_0 is an unreplaced small prime, and its projection is nonconstant. Split along Q_(q_0). Each local forbidden fiber now projects injectively onto the product of the new large components: all of its points have the same q_0-coordinate and distinct points were separated by the combined product. Hence all local covers are integer tame by section 1, since the new primes exceed 2^(c+s)>=2^(c_local+s_local). Hermite transfer along q_0 gives the adjacent-coefficient contradiction to the strict global violation. This completes the induction.

Taking C to be the actual allowed sumset when its size is <p proves the asserted strong inequality. If p>D_s, all active components are high and their combined projection is injective, so the first consequence follows. If at most one active prime is small, add that component to the high product. The stated structural necessary condition is the contrapositive of the criterion.

## 5. Theorem B: finite cover incidence patterns and a localized lattice oracle

If a counterexample exists for a fixed s, Theorem A implies p<=D_s, without any assumption about the results at smaller s. Shrink to (1); then 0<=c<D_s and m+n<=D_s+s+2. (The threshold s<p also implies s<D_s in any counterexample.) For each c and positive m,n with m+n=c+s+3, enumerate all assignments of the mn grid cells to one of c+s labels. A sum label k means impose the equation A_i+B_j-C_k=0, and a difference label l means impose A_i-B_j-S_l=0. Every actual cover supplies at least one such assignment. Conversely an assignment realized by distinct elements within each of the four symbol sets supplies a cover.

Let N=m+n+c+s=2(c+s)+3<=N_s. Write U=Z^N/R for the universal finitely generated abelian group on these symbols with the chosen rows of relations; R is their integral row lattice. Put M=max(c,s). Let T_low be the direct sum of all torsion primary components of U of primes <=M. Every realization in a finite abelian group with p>M kills T_low. Therefore the following condition is necessary:

    every difference of two distinct symbols within the same one
    of A,B,C,S is nonzero in U/T_low.                    (3)

It is also sufficient. Write U/T_low as its finite torsion of primes >M plus a free abelian group. Keep the finite torsion, and reduce the free coordinates modulo a sufficiently large prime >M (or use a single generic linear form modulo that prime). Since there are finitely many required differences, the reduction can preserve every nonzero free-coordinate difference. Pure torsion differences remain nonzero. The resulting finite group has p>M and realizes the pattern with all four set cardinalities exact, giving a counterexample by (1). Thus (3) is an exact decision criterion, not merely a necessary modular filter.

It is easy to compute (3) without constructing a witness. For each required row vector L, if L is not in the rational span of R, its class has infinite order, so it survives. Otherwise its order in U is the finite index [R+ZL:R]. It survives removal of T_low precisely when this index has some prime factor >M. Using column Hermite normal forms of the transposed relation matrices gives bases for both lattices. If ranks agree, choose any independent row set of the first basis, project both lattices injectively to those coordinates, and divide their absolute determinants (basis of R over basis of R+ZL). This is the index. If ranks differ the order is infinite. The [exact incidence oracle](../sims/cover_feasibility_agent7.py) implements this test, including extraction of all within-set disequalities from a labeled grid. It uses no numerical rank tests or finite-field extrapolation.

There are only finitely many (c,m,n) and assignments, so this gives an effective decision procedure for the strong conjecture with each fixed s. The enumeration is enormous for large s; no claim is made to have run it in general. It is useful for targeted pattern exclusions and proof certificates.

## 6. An explicit finite group order bound

Each row relation in the universal presentation has three entries of magnitude one on distinct symbol columns. Its Euclidean norm is sqrt(3). If the rational rank is r, Hadamard gives absolute value <=3^(r/2) for every nonzero r-minor. The order of the torsion subgroup of U is the product of the nonzero Smith invariant factors, equal to the gcd of these r-minors, so it is <=3^(N/2). The retained high-prime torsion is no larger.

For clarity an explicit small enough free quotient can be obtained without large Smith-basis coordinate estimates. Choose a nonzero rank-r minor Delta and solve the rational homogeneous relation system with the other f=N-r coordinates free. For each free coordinate set that coordinate to Delta, the others to zero, and solve the pivot coordinates by Cramer's rule. This gives f integral vectors spanning the rational kernel, all coordinates of magnitude <=3^(r/2), using minors of the same matrix. If r=0 take standard coordinate vectors. A required difference whose class has nonzero free part is a nonzero linear functional on this kernel.

There are at most N^2 such required differences. If their actual number is t, an integer combination of the f kernel vectors with coefficients in {0,...,t} can avoid all t homogeneous hyperplanes: for each nonzero linear form, fix all but one coefficient with nonzero coefficient in that form, leaving at most one choice for the remaining one. Each hyperplane excludes at most (t+1)^(f-1) choices, and t times this is strictly less than (t+1)^f. If f=0 or t=0 no free separation is required. The chosen kernel vector gives a homomorphism U->Z with all these differences nonzero and of absolute value <=2 N^3 3^(N/2).

Choose a prime Q larger than M and this difference bound, using Bertrand's postulate. For N>=1 we may take Q<=8 N^3 3^(N/2) (rounding to an integer before applying Bertrand, and M<N). Reduce that homomorphism mod Q, and pair it with the projection onto the high-prime torsion supplied by the finitely generated abelian decomposition. Every required difference survives in T_high plus Z/QZ. The order of this group is at most 8 N^3 3^N<=8 N_s^3 3^N_s. If there are no free differences, retain just T_high. This proves the claimed finite witness cutoff.

## Scope and next directions

The new results do not depend on resolving the arbitrary four-forbidden case first. They give a uniform sufficient projection criterion for every forbidden cardinality, an explicit bound on least-prime characteristics needing further work at fixed s, and an exact symbolic incidence oracle with finite search space. They are complementary to the Du–Pan large-input result (JCTA 194 (2023), 105704, DOI 10.1016/j.jcta.2022.105704), not a claim of full priority or of solving their general question. The three-forbidden special case uses additional quartic arithmetic to remove the finite obstruction; similar stronger local non-tameness and incidence restrictions are needed to make the s>=4 search practical. Independent proof review is requested, especially the Hall saturation alternative, cover-preserving rectification, and the localized lattice equivalence.
