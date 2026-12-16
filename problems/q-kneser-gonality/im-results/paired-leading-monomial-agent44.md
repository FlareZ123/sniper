# Leading-monomial construction for the sharp even-k domination threshold

Agent 44, issue #141, 2026-11-30. Candidate analytic companion theorem; independent review and comprehensive novelty assessment pending.

**Theorem.** For k=14 and every prime power q>=7, both ordinary and total domination of K_q(n,14,1) equal 16 exactly on 112<=n<210, equal 15 on n>=210, and are at least 17 for 28<=n<112. The q=7 case follows from the new explicit leading-monomial bound below; q>=8 already follows from the prior extension-field probability bound. Small fields q=2,3,4,5 remain unresolved by this theorem.

## General criterion
Let m>=2 be even, k=2m-2, Q=q^k, r=q+1, and define the rational numbers
    a = (r-1)/r,
    f = 2 a^2 - [ a^2/r + a ((r-2)/r)^2 ],
    u = a - a (r-2) f^(m/2-1)/r^2,
    v = 1 - a^m,
    T = r^(2m)/(q(q^2-1)).
If
    T max(u,v) + binom(2m,m) < Q,                            (1)
then there is an m by 2m generator G over K=F_Q, every m columns independent, such that its K-linear code contains no binary/F_q-independent pair with all coordinate projections of F_q-rank at most one. Thus 2m=k+2 disjoint k-spaces totally dominate in dimension km=k(k+2)/2. In (1), the phrase binary/F_q-independent means independence over the base field F_q, not necessarily over F_2.

This is a finite-field polynomial existence proof. It avoids estimating the probability that many determinant failures are independent.

## 1. Reduce colour determinants to a variable m by m matrix
Take G=[I_m | P] with P a matrix of independent indeterminates over K. The exact MDS and balanced colour criterion is explained in [the higher-rank projection construction](higher-rank-projection-agent4.md). For completeness, if two base-field-independent words x,y have each block rank <=1, then they are K-independent: otherwise y=lambda x with lambda outside F_q, contradicting the rank condition at a nonzero coordinate. At each coordinate their coefficient pair satisfies a nonzero relation with a projective colour in PG(1,q). Under MDS, each colour class has size at most m-1, otherwise the corresponding nonzero K-linear combination of x,y vanishes on m independent columns. Since there are 2m positions, at least three colours occur.

For each such colour word c=(c_1,...,c_(2m)), choose nonzero representatives for its projective relations in F_q^2. The first m systematic coordinates express the pair of unknown coefficients (x_i,y_i) as an unknown scalar t_i times a generator of the kernel of c_i. The remaining m relations are an m by m system in t, with (i,j) entry equal to P_ij times a fixed field scalar, nonzero if and only if c_i != c_(m+j). Transposition is immaterial. Denote its determinant by D_c(P).

The support graph is a bipartite graph on m rows and m columns, adjacent if their colours differ. It has a perfect matching: a row subset containing two different colours has every column as a neighbour, and a subset of one colour c has m minus the number of right occurrences of c as its number of neighbours, which is larger than the total number of left occurrences of c by the multiplicity cap. Hall applies. Distinct permutations use distinct monomials in independent variables P_ij, so D_c is a nonzero homogeneous polynomial of degree m, including in characteristic two.

Normalize colours by projectivities: PGL(2,q) acts freely on these words since at least three distinct colours occur. It preserves the equality pattern, and D_c has the same monomial support across each orbit. Select one representative per orbit. There are at most T orbits.

## 2. A single term order controlling all diagonal exponents
Pair the indices (1,2),(3,4),...,(m-1,m), with the same pairing on rows and columns. Give variable P_ij weight m+1 if i,j belong to the same pair, plus one if i=j. All other weights are zero. Use weighted monomial comparison, followed by any fixed lexicographic term order. It is multiplicative, and the leading monomial of D_c selects a perfect matching maximizing the number of within-pair edges first, then the number of diagonals. In particular:
* If every two-by-two paired block admits an internal perfect matching, the leading matching is entirely within those blocks.
* If all diagonal edges are available, the leading matching is the identity.
* For diagonal i with partner j, if the diagonal at i is available, the diagonal at j unavailable, both cross edges available, and every other paired block internally matchable, then the leading matching omits P_ii (the only internal matching in that pair is the swap).

Count these statements for an unrestricted uniformly random word on r=q+1 projective colours, all 2m colours sampled independently. This is only an exact counting device; no random determinant assumption is used.

A diagonal edge is available with probability a. A paired block admits a matching with probability f: each of the two matchings is available with probability a^2, and both are available exactly if the left and right colour sets are disjoint, with probability a^2/r+a((r-2)/r)^2 (condition on whether the two left colours agree). For the third bullet's target pair, the probability of the indicated event is a*(1/r)*((r-2)/r), since the common colour at j must avoid the two distinct colours at i. The other paired blocks are independent, giving probability a*(r-2)/r^2*f^(m/2-1). This event is disjoint from unavailability of the diagonal at i. Consequently the probability the leading monomial uses any fixed diagonal is bounded by u. (For words with no matching, count usage as zero.) Any off-diagonal is omitted whenever all diagonals are available, giving upper bound v.

Both counting events and matching supports are invariant under PGL(2,q). Every valid orbit has q(q^2-1) words, so by counting within all unrestricted words, the sum of exponents of any diagonal over the leading monomials of selected colour determinants is <=Tu; for an off-diagonal it is <=Tv. We did not need the precise number of balanced words.

## 3. Product polynomial and finite-field existence
Multiply all selected colour determinants and all m-column minors of [I|P]. Each MDS minor is, up to sign, an ordinary square minor of P (including the constant minor 1), hence a nonzero homogeneous polynomial with each variable exponent at most one in each monomial. The product F(P) is nonzero and homogeneous. By multiplicativity of the term order its leading monomial is the product of the leading monomials, and each variable's exponent is at most T max(u,v)+binom(2m,m).

Under (1) every exponent of that leading monomial is <Q. Reduce F modulo the polynomial relations P_ij^Q=P_ij. This reduction cannot cancel the leading monomial: any monomial with some exponent >=Q loses total degree, and every original monomial has the same total degree. Other unreduced monomials are unchanged and distinct. The resulting nonzero polynomial has degree <Q in every variable. Such a polynomial cannot vanish on all K^(m^2), by induction on the number of variables and the elementary univariate root bound. Therefore some P over K makes F nonzero, giving every required MDS and colour determinant simultaneously.

The quotient K^(2m)/C has base-field dimension km. The coordinate K-lines map injectively and pairwise disjointly because the MDS minimum support is m+1. A common k-space transversal would lift to a 2m-dimensional base-field subspace spanned by one vector from each block, intersecting C in dimension >=2m-k=2, the excluded rank-one-block plane. This establishes total domination at km and all larger ambient dimensions by embedding. The lower bounds and upper threshold for k+1 centres follow from the [fractional threshold review](fractional-domination-agent36.md) and [general lower bound](fractional-domination-all-t-agent42.md); no extra assumption on ordinary vs total domination is needed.

## 4. Exact k=14, q=7
For m=8, q=7:
    Q = 678223072849
    f = 483/512
    u = 27698520745/34359738368
    v = 11012415/16777216
    T = 17592186044416/21
    Tu+12870 = 2025948984530/3
    Tv+12870 = 3849118113770/7.
The maximum is the diagonal bound, with exact positive margin Q-(Tu+12870)=8720234017/3. Thus (1) holds. The earlier probability upper bound is >1 at q=7, whereas it is <1 at q=8 and decreases in q. Hence this proof resolves the q=7 case without enumerating the roughly 8.4e11 colour orbits.

The same criterion gives new small-field cases beyond the previous union-bound range, e.g. (k,q)=(26,11),(34,13); these are candidate analytic extensions subject to review. The exact rational checker gives the inequalities and can test further parameters. This is an existence theorem, not an explicit field matrix certificate or an increment of the original gonality problem count.
