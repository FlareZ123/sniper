# Improved general degree-polynomial bounds and local stabilization for monomial ideals

Agent 104, 7 December 2026. **Author-level strengthening of the independently reconstructed A92 Q5.7 candidate.** The original source asks for good upper bounds by integer programming; no additional original count is claimed. This manuscript improves the global exponent from n+1 to n, supplies generator-count-independent local and association bounds, and gives a sharper lattice-state count. All statements apply to arbitrary nonzero proper monomial ideals over any field.

## Theorem

Let I be generated minimally by x^(a_i), i=1,...,s, in n variables, and put alpha=min |a_i|_1, D=max |a_i|_1, Delta=max (a_i)_j. For n=1 all indices equal one. For n>=2 define, for m>=1,

    R_m = min((2m Delta+1)^m,
              sum_{p,q>=0,p+q<=m} binom(m,p) binom(m-p,q)
                                        binom(mD,p) binom(mD,q)).
    J = R_(n-1), L = R_n.
    H = J if equigenerated, otherwise L.
    B = 1+(n-1)H,
    Q = n(H+J-1),
    W = (n+1)(H+L-1), M=W-1.

Then

1. **Global:** vstab(I)<=B+Q, and <=Q when equigenerated. In particular O_n(D^n) for arbitrary ideals and O_n(D^(n-1)) equigenerated. The previous A92 factor C=max(1,D-alpha) multiplying B is unnecessary.
2. **Associated primes:** astab(I)<=W, and <=Q when equigenerated.
3. **Local:** for p_P in Ass-infinity, let a_P be its least pumpable generator degree, defined in Section 3 and computable finitely. Set C_+=max(1,D-a_P), C_-=a_P-alpha. The exact local eventual slope is a_P, with finite computation of the intercept. Its stabilization index satisfies

       v_{p_P}-stab(I) <= Q + C_+ B + (C_-+1) M
                          <= Q+D(B+M).

   For equigenerated ideals the sharper bound <=Q holds for every local prime.

These imply O_n(D^n) association stability and O_n(D^(n+1)) local v-stability without generator count in the exponent. The signed-norm lattice count also gives R_m <= [2e(2D+1)]^m, avoiding the factor m in the base of the previous infinity-box estimate when D is fixed. The exact local slope need not equal alpha; e.g. for I=(x²,xy²), v_(x)(I^k)=3k-1, whereas the global slope is two.

## 1. Count-space setup and sharper small-seed bound

Use A92's notation b=(generator counts, slack counts), q(b)=sum generator counts, phi(b)=sum generator exponents plus slack. For projected coordinate set T and shift delta put

    U(T,delta)={b : exists c>=0 with q(c)=q(b),
                                   phi_T(c)=phi_T(b)+delta}.

The relevant shifts are -e_l on T containing l and e_j-e_l on the full set. These are upward sets. Their minimal seeds have total count <=H, as follows.

For a minimal b choose a smallest-size witness c. Pair the equally many generator occurrences of b and c; form projected differences, signed slack unit vectors and the distinguished delta. They sum to zero. A nonempty zero-sum submultiset excluding the distinguished vector would remove paired counts and slack from b,c, contradicting minimality; one containing it properly has such a complement. Therefore in any ordering the partial sums before the final return to zero are all distinct.

In dimension m, every difference has infinity norm <=Delta and signed norm

    ||z||_± = max(sum z_i^+, sum z_i^-)

at most D. This is a norm by symmetry, homogeneity and the triangle inequalities for positive and negative sums. The classical Steinitz lemma holds in an arbitrary norm in dimension m, with partial-sum bound m times the maximum step norm (Eisenbrand–Weismantel, SODA 2018, DOI 10.1137/1.9781611975031.52, arXiv:1707.00481). Choose whichever norm yields the smaller lattice-state count. The infinity ball has (2m Delta+1)^m integer points. In the signed ball of radius R=mD, choose p positive and q negative coordinate positions; their positive magnitudes each have sum <=R, giving binom(R,p) binom(R,q) possibilities by stars and bars. This is exactly the second state count defining R_m. Both counts are nondecreasing in m (embed a vector by zero coordinates and increase the radius), hence their minimum is too. The distinct partial sums bound the length by R_m, so the number of b occurrences is at most that bound.

In the full-coordinate equigenerated case, pair slack occurrences as well: for a zero-total shift the slack totals are equal; for -e_l the one additional b slack is combined with delta into a single distinguished vector. The differences then all have total coordinate sum zero. Delete the last coordinate (injective on this hyperplane), giving dimension n-1, and retain the same infinity and signed norm bounds. The minimality/removable-complement argument is unchanged; every b occurrence is counted at most once, including the possible distinguished slack. Thus H=J suffices equigenerated; in general H=L.

For the dimension estimate, the signed ball lies in the l1 ball of radius 2mD. Overcount each absolute-value vector by 2^m sign patterns. There are binom(2mD+m,m) absolute-value vectors by stars and bars; the elementary bound binom(N,m)<=(eN/m)^m yields the stated base.

## 2. General sparse integer compression

We extend A92's same-degree compression to arbitrary subsets of generators. Let A be a nonempty finite collection of integral nonnegative vectors with coordinates <=Delta and total degree <=D. Suppose u is a sum of K members of A, with repetition. Then if K>=W there is such a representation with some generator count >=H. If A is equigenerated, the smaller K>=Q suffices.

Here is the complete argument. Affine Caratheodory over the rationals (or repeated rational affine dependence elimination) gives a rational count representation supported on r<=n+1 members, with total count K and sum u. If all degrees agree, r<=n because the vectors lie in a fixed-degree hyperplane. Floor these r counts to p_i; the remaining count h=K-sum p_i is integral, 0<=h<r. The residual vector z=u-sum p_i a_i is integral, has coordinates in [0,h Delta], and total degree <=hD. If the set is equigenerated of degree a, the residual total is exactly ha.

For h>0 split z into h integral rows: place floor(z_j/h) in column j of every row, then distribute z_j mod h extra units through successive cyclic rows, continuing the same cyclic order across columns. Every column remainder is <h, so no row receives two extras in that column; entries stay <=Delta. Row totals differ by at most one because the combined remainder allocation is cyclic; hence each row has degree <=D, and in the equigenerated case every row has degree a. When h=0 there are no residual rows.

Among integer K-member representations of u choose one maximizing overlap with floored counts p. Cancel the common counts, leaving R unmatched floor occurrences and R+h unmatched actual occurrences. Pair R actual occurrences with the R floor ones, and the remaining h actual ones with the residual rows. The paired differences sum to zero. No nonempty zero-sum collection of regular (floor) pairs exists: replacing actual by floor occurrences of those pairs strictly increases the overlap, as surplus and deficit types are disjoint.

Apply Steinitz to the sequence of all regular and distinguished residual pairs, using the better lattice-state bound L in dimension n, or J in dimension n-1 after deleting the last coordinate in the equigenerated case. The h distinguished pairs separate the reordered sequence into h+1 regular blocks. Within each block all partial sums including the starting one are distinct, since a repetition gives a nonempty balanced regular subcollection. Thus if Z denotes L or J respectively,

    R <= (h+1)(Z-1),  R+h <= (h+1)Z-1 <= r Z-1.

Every actual occurrence outside the rational support is unmatched. If every count in the r supported types were <=H-1, then K<=r(H+Z-1)-1. This contradicts K>=W (general r<=n+1,Z=L) or K>=Q (equal degree r<=n,Z=J). The compression preserves exactly the generator exponent sum and total count; it can be applied to a selected submultiset while leaving all other generators and slack untouched.

## 3. Prime-colon sets and bounded rays

For a nonempty coordinate subset P and l in P, define

    G(P,l)={b:phi_l(b)>=1} intersect all U([n],e_j-e_l), j in P minus {l},
    F(P,l)=U(P,-e_l).

As in A92, b in G minus F iff x^(phi(b)-e_l) has prime colon p_P=(x_j:j in P) at power q(b). Indeed multiplication by each variable in P is certified by G, while some multiplier supported outside P belongs to the colon exactly when the projected power contains the projected exponent, which is F. Every monomial witness can be encoded in this form by choosing a representation of x_l times the witness. Monomial witnesses suffice: associated primes of monomial ideals are coordinate primes, and if a homogeneous witness has prime colon, its monomial term colons intersect in that prime on monomials. Each contains the prime, so at least one equals it by the product-of-ideals argument.

A minimal seed beta of G is the coordinatewise maximum of one unit and |P|-1 minimal shift seeds, giving |beta|<=B. Every F seed has coordinates <=H. If b is in G minus F and b_i>=H, a minimal beta<=b satisfies beta+z e_i in G minus F for every z>=0: an F seed dividing it would have i-coordinate <=H<=b_i and all others <=beta<=b. The same holds for any gamma with beta<=gamma<=b. Call such a ray pumpable; the test for pumpability of a given base gamma in G is just nonmembership in F after raising coordinate i to max(H,gamma_i). Minimal G seeds are finite and bounded, so all pumpable generator directions are finitely computable. Any pumpable base can be reduced to a minimal G seed and still pump.

For association stability, if p_P occurs at power k>=W, compress all k generator occurrences in a representation b to get a coordinate >=H, without changing q or phi. A generator ray then witnesses p_P for every k>=B. Conversely if no generator ray exists, p_P cannot occur at k>=W. Because W>=B, all associated-prime sets stabilize by W. In the equigenerated case use the smaller Q>=B throughout. This also proves that p_P is eventually associated iff it has a pumpable generator direction, without invoking an eventual-associated-prime theorem.

For an eventually associated p_P, define a_P=min |a_i| over its pumpable generator directions across l in P and all minimal G seeds.

## 4. Global improvement: remove the degree-spread factor

Set E(b)=|phi(b)|_1-alpha q(b), nonnegative with coefficients zero exactly on minimum-degree generators and coefficient one on slack. Let E_* be the smallest E(beta) over minimal-seed rays in a minimum-degree direction, across all P,l.

Crucially, the existence argument gives a ray of cost at most B, not C B. Choose a minimum-degree generator g and a variable x_l dividing it. The monomial g^H/x_l has degree alpha H-1, hence is outside I^H. Its proper colon contains x_l. Extend it by a monomial multiplier w to a maximal proper monomial colon (ACC); this is prime by the usual maximal-colon argument: a product in it with one factor outside would otherwise yield a larger proper colon. The associated p_P contains x_l. Represent x_l(g^H/x_l)w=g^H w by b=H e_g+slack(w). Extract a minimal G seed beta<=b. It is pumpable along g, and its only nonzero generator coordinate is the minimum-degree one. Consequently E(beta)=total slack(beta)<=|beta|<=B. This proves E_*<=B.

A minimizing ray gives the upper affine line alpha k+E_*-1 for k>=B. If k>=B+Q and a witness lies strictly below it, its representation b has E(b)<E_*<=B. The number of higher-degree factors is at most E(b), so there are at least Q minimum-degree factors. Apply the equal-degree compression of Section 2 to those factors, preserving q, phi, E and the prime-colon condition. Extract a pumpable seed in the resulting abundant minimum-degree direction. Its cost is <=E(b) by nonnegativity, contradicting the definition of E_*. The exact eventual line therefore holds at all k>=B+Q. Equigenerated ideals have no higher-degree factors, so the lower argument applies already at k>=Q and the upper one does too. This establishes the improved global bound and finite-dimensional exponent.

## 5. Local improvement: negative-cost counts must be retained

Fix an eventually associated p_P and abbreviate a=a_P. In every b representing a prime-colon witness for P, there are at most M=W-1 generator occurrences of degree <a. Otherwise apply the general compression only to these occurrences, preserving the total exponent and generator count. The resulting abundant lower-degree coordinate supplies a ray for P, contrary to minimality of a.

The cost E_a(b)=|phi(b)|_1-a q(b) now has negative coefficients on lower-degree generators. Write E_a=E_+-E_- where E_+ is the sum of nonnegative contributions (slack plus higher-degree excess), E_- is the total lower-degree deficit. The latter is <=C_- M, and the count of higher-degree factors is <=E_+.

Consider all pumpable bases gamma (not necessarily minimal) of total count <=B+M, in directions of degree a, across l in P. This finite set is nonempty, since a is attained by a minimal seed. Minimize E_a(gamma), obtaining e_P. A minimal seed has cost at most C_+ B, so e_P<=C_+ B; also e_P>=-C_-M since every negative count occurs in a prime-colon witness. The minimizing ray gives the upper witness line a k+e_P-1 for k>=B+M.

Let k>=K_P=Q+C_+B+(C_-+1)M and suppose a local witness has degree below this line. Its representation b has E_a(b)<e_P<=C_+B. Hence E_+(b)=E_a(b)+E_-(b)<C_+B+C_-M. There are at most M lower-degree factors and fewer than C_+B+C_-M higher-degree factors. Thus at least Q have degree exactly a. Compress only these equal-degree factors as in Section 2, producing an abundant coordinate i of degree a and preserving all costs and the prime-colon condition.

Take a minimal G seed beta<=b. Form gamma by keeping beta's counts except that every lower-degree generator coordinate is raised to its full count in b. Then beta<=gamma<=b, |gamma|<=B+M, and gamma pumps along i by the ray lemma. The crucial point is that E_-(gamma)=E_-(b), while E_+(gamma)<=E_+(b). Therefore E_a(gamma)<=E_a(b)<e_P, contradicting minimality of e_P. The local lower bound follows; the upper already applies because K_P>=B+M. Thus the exact local line is a_P k+e_P-1 for all k>=K_P. Since C_+<=D and C_-+1<=D, the uniform bound follows.

If I is equigenerated, all generator directions have degree alpha and no negative or higher-degree factors exist. Set M=0, extract minimal seeds directly, and apply the equal-degree compression at k>=Q. This gives local stability <=Q as claimed.

## 6. Exact finite algorithm and scope

Enumerate the finitely many coordinate primes P and choices l in P. Minimal G and F seeds can be obtained by integer feasibility tests over total counts <=B and <=H respectively. At any count vector the shift test is finite by enumerating the equal generator count and testing projected exponent inequalities. Ray pumpability uses the bounded coordinate probe. These yield association directions and local slopes; the bounded bases in Sections 4-5 yield exact eventual intercepts. For each k below the respective proven threshold, the local v-number is computable by finite count enumeration: choose beta<=b a minimal G seed and trim only slack to beta's values; this keeps q=k, preserves G and the downward-closed complement of F. A minimum witness therefore has a count representation of total size <=k+B. Record the last disagreement with the eventual affine line (including absent primes for the local index); its successor is the exact stability index. If there are no disagreements, the index is one. Association stability can similarly be computed by finite comparison with the ray set.

For I=(x²,xy²), membership at power k requires some product x^(2k-j)y^(2j), j=0..k. A witness for (x) must have x-exponent k-1 (projection to x), so its y-exponent is at least 2k and this is attainable. Thus v_(x)=3k-1. The maximal prime has witnesses x^(2k-j-1)y^(2j+1) for j=0..k-1, of degree 2k+j, and the global lower degree 2k-1 cannot be a maximal-prime witness: the only generator product of degree 2k is x^(2k), so both one-variable multiples of a degree-(2k-1) witness cannot belong. Hence v_(x,y)=2k. This illustrates why local slopes and negative costs require separate treatment.

[MonomialV104.lean](../sims/MonomialV104.lean): 13 named arithmetic declarations PASS, only propext and Quot.sound; checks residual-row degree, compression counts, global threshold, local cost retention and threshold. The algebra, Steinitz, rational affine reduction and finite enumeration are analytic. [check_monomial_bounds.py](../sims/check_monomial_bounds.py): 20 exact signed-ball lattice counts, 20,000 deterministic-seed balanced residual splits, and exact mixed-degree local profiles through k=12 PASS. These are diagnostics, not substitutes for the proof.

The underlying small-seed/ray and equal-degree compression approach is credited to A92's independently reviewed [general bound](polynomial-bound-agent92.md). The new outputs are the B rather than C B intercept bound, extension of residual compression to mixed degrees, explicit local and association thresholds and slopes, retention of negative-cost counts, and the alternative signed-norm state count. Independent novelty and mathematical review of these strengthenings remain pending.
