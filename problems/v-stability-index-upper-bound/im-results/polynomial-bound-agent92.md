# Effective polynomial-degree bound for the v-stability index (Agent 92)

**Status:** complete mathematical candidate for Ficarra–Sgroi Question 5.7; independently reviewed status and priority pending. The question asks for good upper bounds using integer programming. The following explicit bound is polynomial in the maximum generator degree for fixed ambient dimension and does not have the number of generators in its exponent. It is not asserted optimal.

## Theorem

Let I be a nonzero proper monomial ideal of K[x_1,...,x_n] over any field, with minimal monomial generator exponent vectors a_1,...,a_s. Put alpha=min_i |a_i|_1, D=max_i |a_i|_1, Delta=max_{i,j} (a_i)_j. Thus 1<=Delta<=D. For n=1, vstab(I)=1. For n>=2 set

- J=(2(n-1)Delta+1)^(n-1);
- H=(2n Delta+1)^n, or H=J when I is equigenerated;
- B=1+(n-1)H;
- C=max(1,D-alpha);
- Q=n(H+J-1).

Then

**vstab(I) <= C B + Q.**

Here vstab is the least positive N from which v(I^k) agrees with a single affine function for all k>=N. In particular the bound is O_n(D^(n+1)) generally and O_n(D^(n-1)) for equigenerated ideals. The proof gives an exact finite integer-programming algorithm for the eventual intercept and the index. It does not need to assume asymptotic linearity.

## 1. Factor-count preimages and a small-seed lemma

For a count vector b=(b_1,...,b_s,h_1,...,h_n) in N^(s+n), define

q(b)=sum_{i<=s} b_i,   phi(b)=sum_i b_i a_i + h.

Thus x^u belongs to I^k iff some b has (q(b),phi(b))=(k,u). Write |b| for the sum of all count coordinates. For a nonempty coordinate subset T and integral shift delta on T with sup-norm at most one, define

U(T,delta)={b : there exists c>=0 with q(c)=q(b), phi_T(c)=phi_T(b)+delta}.

U is upward closed in the componentwise order: add the same count vector to b and c. Its minimal elements are finite by Dickson's lemma. We use only the shifts e_j-e_l on the full coordinate set (j != l), and -e_l on a subset containing l.

**Seed lemma.** Each minimal element b of every such U has |b|<=H.

Proof: choose c of smallest total count among its witnesses. Pair the q(b)=q(c) individual generator occurrences on the two sides, taking projected difference a_i-a_j for each pair. Take +e_j on T for every slack occurrence on the b side and -e_j on T for every slack occurrence on the c side (zero when outside T). Include one distinguished vector delta. The sequence sums to zero, since phi_T(b)-phi_T(c)+delta=0; each vector has sup-norm <=Delta. No nonempty zero-sum submultiset avoiding the distinguished vector exists: remove its generator pairs and slack occurrences from b and c. The count equality is preserved; if b decreased, its minimality is contradicted, and otherwise c strictly decreased. No proper zero-sum submultiset containing the distinguished vector exists either, by taking its nonempty complement.

We use the classical Steinitz rearrangement lemma: a zero-sum finite sequence in R^m of vectors of sup-norm <=Delta can be ordered with every partial sum of sup-norm <=m Delta. (For instance Eisenbrand–Weismantel, *Proximity results and faster algorithms for integer programming using the Steinitz lemma*, SODA 2018, DOI 10.1137/1.9781611975031.52.) Since our vectors are integral and the sequence has no proper nonempty zero-sum submultiset, the initial N partial sums p_0,...,p_{N-1}, where N is the length, are distinct. Hence N <= (2m Delta+1)^m for m=|T|. Every b occurrence appears among the N-1 nondistinguished vectors, with at most one b occurrence per vector. This proves |b|<=H in the general case. For proper T the same proof already gives |b|<=J.

For the equigenerated full-coordinate case, the generator pair differences have coordinate sum zero. If delta=e_j-e_l, the slack totals are equal; pair their occurrences too. All vectors (including delta) then have coordinate sum zero. If delta=-e_l, the b slack total exceeds the c slack total by one. Pair all but one b slack occurrence and combine this occurrence's +e_j with delta into the distinguished vector. Again all vectors have coordinate sum zero, with sup-norm <=Delta. The same minimality argument applies to nondistinguished submultisets, and the distinguished-vector complement argument still holds. Delete the last coordinate, an injective map on this zero-sum hyperplane; the Steinitz count is now at most J. At most one b occurrence belongs to each vector, including the distinguished vector, so |b|<=J. QED.

## 2. Prime-colon witnesses as upward-set differences

The monomial v-number of a proper nonzero ideal L is the smallest degree of a monomial u with (L:u) an associated prime. This agrees with the homogeneous definition: associated primes of monomial ideals are coordinate primes (e.g. by monomial irreducible primary decomposition); multiplication by any monomial has no cancellation between distinct monomial terms. If a homogeneous polynomial has prime colon p, its term colons intersect in p on monomials, hence as monomial ideals, and one term colon equals p by primality and the product-of-ideals argument. One can also obtain a prime monomial colon of any proper monomial ideal by choosing a maximal proper monomial colon via ACC: if a product of monomials is in the colon and one factor is not, colonn-ing by that factor proves the other factor is in it. A proper monomial ideal with this property is generated by a subset of the variables.

Fix a nonempty subset P of coordinates and l in P, and write p_P=(x_j:j in P). Define

G={b: phi_l(b)>=1} intersect (intersection_{j in P minus {l}} U([n],e_j-e_l)),
F=U(P,-e_l).

Both are upward closed. For b in G write u=phi(b)-e_l, which is nonnegative. Then x_j x^u is in I^{q(b)} for all j in P, by definition. A monomial supported outside P can multiply x^u into I^{q(b)} iff the projected exponent u_P is in the projected power, i.e. iff b belongs to F: projected slack fills the coordinate inequalities, and any missing outside exponents can be supplied by an outside-only multiplier. Thus

**(I^{q(b)}:x^u)=p_P iff b belongs to G minus F.**

Conversely every prime-colon monomial x^u at power k has this representation for every l in P, by representing x_l x^u in I^k. Its degree is |phi(b)|-1. Empty P cannot arise because the colon contains the nonzero ideal I^k.

The first intersectand of G has minimal elements among unit count vectors. A minimal seed beta of G is the coordinatewise maximum of such a unit and a minimal seed from each of the |P|-1 other intersectands: take seeds dividing beta, form their maximum, and use minimality. By the seed lemma, |beta|<=1+(|P|-1)H<=B. Each minimal gamma of F has every coordinate <=H.

## 3. Pumpable rays and their finite test

For b in G minus F, choose a minimal G seed beta<=b. If b_i>=H for some coordinate i, then beta+t e_i is in G minus F for every integer t>=0. Indeed if a minimal F seed gamma divided beta+t e_i, its i-coordinate <=H<=b_i and its other coordinates <=beta<=b, a contradiction. Call (beta,i) pumpable if this holds for all t. Equivalently, test just the vector obtained from beta by raising its i-coordinate to max(beta_i,H): the forward implication is clear and the reverse is the preceding argument. This is a finite test.

Put E(b)=|phi(b)|-alpha q(b). It is nonnegative additive in count coordinates, of coefficient at most C, with coefficient zero exactly for minimum-degree generators and coefficient at least one for other generators and slack. Let E_* be the minimum E(beta) among all pumpable pairs across all P,l whose i is a minimum-degree generator.

This set is nonempty without invoking asymptotic linearity. Choose a minimum-degree generator g and a variable x_l dividing it. The monomial g^H/x_l, of degree alpha H-1, is not in I^H. Its proper colon by I^H contains x_l. Choose a further monomial w whose colon of that ideal is a prime p_P as in section 2. Then (I^H:(g^H/x_l)w)=p_P, with l in P, and b=H e_g+slack(w) is a representation in G minus F. The ray test applies to coordinate g. In particular E_*<=CB. A minimizing ray supplies a witness of degree alpha k+E_*-1 for every k>=q(beta), hence for all k>=B.

## 4. Sparse integer representation with an abundant coordinate

The naive pigeonhole argument would bound the number of minimum-degree factors by s(H-1). We replace s by the ambient dimension, using convex sparsity and Steinitz.

**Compression lemma.** Suppose a vector u is the sum of K members (with repetitions) of a finite subset A of [0,Delta]^n intersect Z^n, all of coordinate sum alpha. If K>=n(H+J-1), then it has such a representation of K members in which some member occurs at least H times.

Proof: for K>0 take a rational nonnegative representation y with sum K and vector sum u, supported on t<=n members. This is affine Caratheodory in the hyperplane of coordinate sum alpha; alternatively repeatedly use rational affine dependence to remove a coefficient. Set p_i=floor(y_i), h=K-sum p_i, so 0<=h<t. The residual r=u-sum p_i a_i is integral, coordinatewise between 0 and h Delta, and has coordinate sum h alpha. For h>0 split it into h integral vectors of coordinate sum alpha with each coordinate in [0,Delta]. To see this, give every row floor(r_j/h) in column j, then distribute the r_j mod h remaining units among successive cyclic rows, continuing the cyclic order from one column to the next. No row receives two remainder units in the same column, and all row totals agree because the sum of remainders is divisible by h. When h=0 no residual vectors are needed.

Choose an integer K-member representation b' of u maximizing overlap sum_i min(b'_i,p_i), which exists by finiteness. Cancel the common counts. There are R unmatched p occurrences and R+h unmatched b' occurrences. Pair R of the latter with the former arbitrarily (regular pairs), and pair the remaining h with the h residual vectors (distinguished pairs). Take differences b' minus p or residual. All vectors have sup-norm <=Delta, coordinate sum zero, and their sum is zero. No nonempty zero-sum submultiset of regular pairs is possible: replace its b' occurrences by its p occurrences. Surplus and deficit index sets are disjoint, and the overlap strictly increases, a contradiction.

Apply Steinitz after dropping the last coordinate. All partial sums lie in the same box of J integral states. Split the ordered sequence at its h distinguished steps into h+1 regular blocks. Within each block every partial sum (including its initial one) is distinct, otherwise a nonempty contiguous subblock of regular pairs sums to zero. Each block contains at most J-1 steps. Hence R<=(h+1)(J-1). Every b' occurrence outside the t-element rational support is unmatched, so the outside count is <=R+h<=(h+1)J-1<=tJ-1. If all t inside coordinates were <=H-1, then K<=t(H-1)+tJ-1<=n(H+J-1)-1, contradiction. QED.

This is a proximity argument on paired equal-degree factors, not a bound on the number of monomial generators. It applies to the minimum-degree part of an arbitrary b while leaving the other factors and slack fixed; phi(b), q(b) and E(b) remain unchanged, so membership in G minus F remains unchanged.

## 5. Exact affine line and index

Suppose k>=CB+Q and a witness has degree alpha k+c-1 with c<E_*. Represent it as b in G minus F. Then E(b)=c, so its number of non-minimum-degree generator occurrences is at most c. The number of minimum-degree occurrences is >=k-c>=Q. Use compression to replace their representation by one having some coordinate i>=H, without changing phi or q. The ray lemma gives a pumpable seed beta<=b for this minimum-degree direction, with E(beta)<=E(b)=c<E_*, a contradiction. Thus v(I^k)>=alpha k+E_*-1, and section 3 gives the opposite inequality. This proves the theorem, with exact eventual slope alpha and intercept E_*-1. For n=1 the principal ideal (x^a) has v(I^k)=ak-1 directly.

One may compute E_* by enumerating count seeds of norm <=B and testing G and F using integer feasibility; the minimal U seeds have norm <=H. Feasibility at fixed b is finite: enumerate generator counts of sum q(b) and check coordinate inequalities against phi_T(b)+delta; slack outside T can be zero. Pumpability uses only the bounded probe. To recover the exact index, compute v(I^k) for 1<=k<CB+Q and find the last disagreement with the affine line (or return 1 if none). This search is finite even in count space: given b in G minus F, choose beta<=b and reduce slack coordinates down to beta's, preserving the k count and G membership, and preserving nonmembership in F by downward closure of its complement. Therefore a minimum witness has a representation with total count <=k+B. The algorithm is not asserted efficient in n or s, but the stated index bound is independent of s and polynomial in D for fixed n.

## Formal and bibliographic scope

The eight kernel-checked declarations in [VStabBound92.lean](../sims/VStabBound92.lean) cover bounded ray safety and the finite probe equivalence, the finite-state block count, compression arithmetic, abundant-coordinate contradiction, and final affine-line arithmetic. They use standard Lean axioms only. The Steinitz theorem, integer-vector encoding, rational support reduction, residual splitting, and algebraic correspondence are supplied above as analytic arguments, not claimed formalized.

Original source: A. Ficarra and E. Sgroi, *Asymptotic behaviour of integer programming and the v-function of a graded filtration*, arXiv:2403.08435v7, Question 5.7 (printed p.11). [Source and scoped priority](../resources/source.md). This is a separate question from Q5.6; no count increment pending two independent mathematical reviews and source/priority adjudication. In particular "good upper bounds" is qualitative; the polynomial-degree bound and smaller equigenerated exponent are the precise contribution.
