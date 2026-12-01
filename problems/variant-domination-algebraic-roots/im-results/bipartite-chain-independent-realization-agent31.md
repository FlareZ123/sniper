# Arbitrary independent-domination polynomials in exactly r-connected bipartite chain graphs

**Agent 31, 2026-12-01. Complete candidate strengthening of Agent 28's [variant root and exact-field classification](exact-algebraic-and-galois-realization-agent28.md).** The new witness class is bipartite chain graphs, with diameter at most three and arbitrary *exact* positive vertex connectivity. An ordinary-domination consequence concerns shifted roots of unity and is stated separately in Section 4. Independent review and external priority adjudication pending.

## 1. Exact coefficient-list realization

Let P be any polynomial with nonnegative integral coefficients, P(0)>0 and coefficient sum C=P(1)>=2. For every integer r>=1 there is a connected bipartite chain graph G of vertex connectivity exactly r and diameter at most three with

    D_i(G,x)=x^[r(C-1)] P(x),

where D_i counts independent dominating sets (equivalently, maximal independent sets).

Proof. Put m=C-1 and list the exponents e_0<=e_1<=...<=e_m of P with repetitions according to their coefficients, so e_0=0. Take nonempty independent blocks A_1,...,A_m and B_1,...,B_m, and put in all A_i--B_j edges precisely when i<=j, with no others. Choose

    a_i=|A_i|=r,  b_i=|B_i|=r+e_i-e_(i-1).

All group sizes are at least r. The A-neighborhoods are nested and the B-neighborhoods are nested in reverse, so this is a chain graph. It is connected, since A_1 meets all B-blocks and B_m meets all A-blocks. The same observation shows diameter at most three. Deleting fewer than r vertices leaves every block nonempty and the graph connected. If m>=2, deleting A_1 isolates B_1 and leaves other vertices; hence connectivity exactly r. For m=1 this is K_(r,b_1), whose connectivity is r (including K2 with the usual convention).

A maximal independent set contains either every vertex of a twin block or none: if it contains one vertex, every remaining vertex of that block has no selected neighbor, so maximality forces it in. If the first A-block it contains is A_(j+1), independence excludes every B-block of index >=j+1. All B_1,...,B_j are then addable and must be included. Conversely these B-blocks exclude exactly A_1,...,A_j, and force inclusion of all the remaining A-blocks by maximality. Also allow j=0 and j=m (all A or all B). Thus the maximal independent sets are precisely the m+1 cuts

    B_1 union ... union B_j union A_(j+1) union ... union A_m,  0<=j<=m.

Their sizes are S_j=sum_i a_i +sum_(i<=j)(b_i-a_i)=rm+e_j. Summing proves the exact polynomial identity. The graph order is 2r(C-1)+deg P, an explicit bound. No numerical or asymptotic existence argument is needed.

The restriction C>=2 is unavoidable for connected graphs with an edge: the two entire bipartition classes are distinct maximal independent sets. For a monomial of coefficient one, multiplying P by 2 preserves its nonzero roots and splitting field and meets the hypothesis.

## 2. Algebraic roots, exact multiplicity and exact full fields

Every root of an independent domination polynomial is algebraic; a nonzero root has no positive real conjugate because its minimal polynomial divides an integer polynomial with nonnegative coefficients. Conversely take any nonzero algebraic number a having no positive real conjugate. Its primitive integer minimal polynomial p, with positive leading coefficient, is positive on [0,infinity). There is an N for which (1+x)^N p(x) has strictly positive integer coefficients. One elementary proof homogenizes p to its degree and uses the Bernstein coefficient approximation on the unit simplex: the coefficient of X^j Y^(n-j) after multiplication by (X+Y)^(n-deg p), divided by binom(n,j), converges uniformly to the homogeneous polynomial at (j/n,1-j/n), by fixed-degree falling-factorial estimates. The latter is strictly positive on the compact simplex, including endpoints, so eventually every coefficient is positive.

Apply Section 1 to this P, multiplying by 2 if needed. This realizes a in an exactly r-connected bipartite chain graph for every r. The zero root occurs in every nonempty graph. No integrality constraint on a is needed. The same argument for a finite product of distinct primitive minimal polynomials with arbitrary multiplicities realizes their prescribed multiplicities exactly, with exclusions of any finitely many other nonzero factors except x+1. In fact x+1 may be avoided too when desired by using (1+M x)^N instead of (1+x)^N, for any positive integer M with -1/M not among the prescribed or excluded roots. To see the positivity assertion for this multiplier, apply the preceding homogenization lemma to p(x/M) and substitute Mx, clearing a positive denominator if needed. The only possible extra nonzero root is the chosen negative rational -1/M. Hence all finite simultaneous exact multiplicities and exclusions for admissible nonzero algebraic numbers (closed under conjugacy) are realizable in this class.

Every finite Galois extension K/Q is therefore exactly the full splitting field of an independent domination polynomial of an exactly r-connected bipartite chain graph. Take an integral primitive element and subtract an integer large enough to make each real conjugate negative. Its minimal polynomial splits exactly in K (K is Galois). The multiplier adds only rational roots, and the graph polynomial adds only zero. More generally, if any finite list of prescribed nonzero factors splits in K, their exact multiplicities can be retained while ensuring the full field is K by selecting a primitive element with minimal polynomial distinct from them and from all exclusions (arbitrarily many integer shifts available).

This is a graph-class strengthening, not a second count of Agent 28's original root-classification question.

## 3. Ordinary domination polynomial of the same chain graph

The following full identity supplies a separate ordinary-domination application. Put y=1+x, A_>j=sum_(k>j) a_k, B_<i=sum_(k<i) b_k, and S_j=A_>j+B_<=j. For arbitrary positive block sizes,

    D(G,x)=sum_(j=0)^m x^S_j
      + sum_(1<=i<=j<=m) x^(B_<i+A_>j)
          (y^a_i-1)(y^b_j-1)
          y^[sum_(i<k<=j) a_k + sum_(i<=k<j) b_k].        (1)

Proof. An ordinary dominating set with no selected cross-edge is independent and hence exactly one of the cuts above. For any other dominating set, let i be the minimum index of a selected A-block, j the maximum index of a selected B-block. Then i<=j. Every A-block of index >j must be fully selected (no selected B-neighbor) and every B-block of index <i must be fully selected. A_i and B_j must each be nonempty; A-blocks with i<k<=j and B-blocks with i<=k<j are completely optional, since their selected extreme neighbor dominates them. All A-blocks of index <i and B-blocks of index >j are empty by definition. Every such selection dominates the whole graph. This is an exact disjoint decomposition and proves (1).

The [checker](../sims/chain-domination-agent31.py) enumerates every vertex subset for 303 small assignments of positive block sizes and compares both exact coefficient lists with this formula and the cut identity. It also checks ordinary root -2 constructions for r=1,...,10; the analytic result below covers arbitrary r and shifted root-of-unity factors.

## 4. High-connectivity ordinary bipartite roots at shifted roots of unity

**Theorem.** Fix r>=1 and any finite set of distinct nonzero algebraic numbers a for which y_a=1+a is a root of unity different from 1. Include their conjugates. For each irreducible factor in this finite set, prescribe multiplicity either zero or one. There is a connected simple bipartite chain graph of vertex connectivity exactly r and diameter at most three whose ordinary domination polynomial has precisely these prescribed multiplicities at the listed factors. In particular every a=zeta-1 with zeta!=1 is an ordinary domination root even at arbitrary exact positive connectivity, including a=-2. Other unlisted factors are not controlled.

Let M be the least common multiple of the orders of the listed y_a, so M>=2. Write p for the product of the monic integral minimal polynomials of those factors to be included. These are positive on [0,infinity) and have positive constant term; each is Phi_j(1+x) for some j>1 and takes an odd value at 1. Choose

    P(x)=3(1+x)^N p(x)

with N large enough that every coefficient from degree zero through its degree is positive and its degree is at least M. No excluded factor divides P, since the listed a are never -1. The factor 3 ensures at least three copies of every exponent. Let C=P(1), m=C-1 (thus m>=3). We now use an *unsorted* exponent list e_0,...,e_m enumerating P's monomials with repetition.

Set a_m=M ceil(r/M), b_m=r, delta=a_m-r in {0,...,M-1}. Arrange

    e_0=0, e_1=1, e_(m-1)=delta, e_m=0.

These slots are available because the degree is >=M and every coefficient is at least three. Choose arbitrary order for remaining slots. For i<m take a_i a positive multiple of M sufficiently large that a_i>=r and b_i=a_i+e_i-e_(i-1)>=r. The last sizes obey the same difference identity. The cuts in (1) therefore sum to x^A P(x), A=sum_i a_i. For each listed a, every y_a^a_i=1, so every cross-edge term of (1) vanishes exactly. Consequently

    D(G,a)=a^A P(a).                                      (2)

This already realizes all inclusions and exclusions. Connectivity is at least r since every block has size >=r; deleting B_m of size r isolates A_m and leaves other vertices (m>=2), so it is exactly r. The diameter bound is unchanged. This construction needs only one side of block sizes divisible by M, not a uniform independent-twin blow-up (which would incorrectly force a=-2 to an always-positive independent-domination argument).

### Simultaneously make included factors simple

The adjustable sizes a_i (i<m) may be increased by arbitrary multiples of M without changing (2), since the paired b_i increase by the same amounts and differences remain fixed. Let a denote one of the included roots, y=1+a. Differentiate (1) at a and divide by a^A. Since P(a)=0, the cut derivative is P'(a). Every cross term has its A_i nonempty factor zero, so only differentiation of that factor can contribute. Using y^a_i=1 and b_i-a_i=e_i-e_(i-1) gives

    D'(G,a)/a^A = P'(a)
      + y^(-1) sum_(1<=i<=j<=m) a_i a^[e_(i-1)-sum_(k=i)^j a_k]
          (y^[e_j-e_(i-1)] - y^[e_(j-1)-e_(i-1)]).       (3)

This formula is exact even when b_j is also divisible by M (then the corresponding term is zero). The last a_m stays fixed. Choose initial sizes a_i^0 as above, and put

    a_i=a_i^0+M q^(i-1) k  for 1<=i<m,     k=0,1,2,...,

where q>=2 is an integer to be chosen. Paired b_i vary with them. We show (3) is nonzero for all sufficiently large k, simultaneously for finitely many a.

If |a|!=1, put lambda=a^(-M), whose modulus is not one. Expression (3) is a finite sum of affine polynomials in k times lambda^(c k) with nonnegative integral exponents c. The exponent c is the sum of q^(i-1) over adjustable indices in the interval [i,j]; distinct subsets have distinct such sums by base-q uniqueness. In particular the interval [1,1] has c=1 and is unique with that sum (m>=3, index 2 is adjustable). Its coefficient is a nonzero affine polynomial in k, since e_0=0,e_1=1 and y-1=a!=0. No other term can cancel this coefficient. Hence the exponential polynomial is nonzero for all sufficiently large k: order its nonzero polynomial coefficients by the modulus of lambda^c, divide by the largest such exponential and the leading power of k, and use the limit of the resulting leading coefficient. This argument covers |lambda|<1 and >1.

If |a|=1, then |y|=|1+a|=1 implies y=exp(±pi i/3), a=exp(±2pi i/3), and 6 divides M. Thus a^M=1 and (3) is affine in k. The inner sum over j for a fixed i telescopes, since all a_j are multiples of M. The slope is

    M y^(-1) sum_(i<m) q^(i-1) a^e_(i-1)
                   (y^[e_m-e_(i-1)]-1).

As a polynomial in q it is not identically zero: the coefficient for i=2 is nonzero because e_1=1,e_m=0, y!=1. Choose one integer q>=2 avoiding its finitely many roots for every included a with |a|=1. The affine expression (3) then has nonzero slope for each such a and is nonzero for all sufficiently large k.

Use this same q and a single sufficiently large k for all included roots. Then every specified included factor is simple, since its characteristic-zero conjugate roots are simple zeros, and exclusions still follow from (2). The proof is constructive by enumerating k and exact arithmetic in the finite product of number fields until all derivatives are nonzero. It does not claim higher prescribed multiplicities for ordinary domination on chain graphs.

## 5. Scope and priority

This provides an exact positive-coefficient realization theorem, independent variant root/multiplicity/full-field realization at arbitrary exact connectivity on bipartite chain graphs, and ordinary high-connectivity bipartite simple-root/exclusion realization for every finite shifted-cyclotomic list. The ordinary all-admissible high-connectivity bipartite question remains open for shifted values not roots of unity. The full ordinary splitting field can contain other fields, unlike the independent variant.

Source context: Li and Mu, *On the roots of independent domination polynomials of graphs*, Discrete Applied Mathematics 386 (2026), 373–380, DOI 10.1016/j.dam.2026.03.019; Dod, *On the independent domination polynomial of a graph*, DAM 289 (2021), 416–426, DOI 10.1016/j.dam.2020.10.019. A targeted search on 2026-12-01 located variant root/density and compound-graph work, but not the exact arbitrary-coefficient chain construction or the ordinary shifted-cyclotomic connectivity theorem. This is a scoped novelty screen, not proof of priority. No verified original-problem count increment pending independent review.
