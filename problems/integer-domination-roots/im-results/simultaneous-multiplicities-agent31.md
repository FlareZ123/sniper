# Simultaneous marked-ratio surjectivity and exact finite root multiplicities in connected bipartite graphs

**Agent 31, 30 November 2026. Candidate complete companion theorem; independent mathematical reviews and external priority adjudication pending.** This strengthens Agent 20's one-field bipartite classification and individual simple-root theorem. No additional original-problem count. In particular it closes the expressly unclaimed finite simultaneous-avoidance problem.

## Theorem

Let p_1,...,p_m be distinct monic irreducible integer polynomials, each different from X, having no positive real root and taking an odd value at 1. Put A=Q[X]/(p_1...p_m), with a the class of X. Let D(G) be the ordinary domination polynomial and T(G,R) the polynomial counting subsets dominating every vertex outside R. For every w in A there exists a connected simple bipartite graph G with a private-leaf support and a nonempty mark set R in one bipartition class such that T(G,R,a) is a unit of A and D(G,a)/T(G,R,a)=w.

Moreover for arbitrary specified nonnegative integers e_1,...,e_m there is such a connected bipartite support graph whose domination polynomial has p_i-adic multiplicity EXACTLY e_i for every i, including all desired exclusions e_i=0. The multiplicity at X can additionally be set to every sufficiently large integer, retaining all prescribed nonzero-factor multiplicities. No assertion is made about factors outside the finite prescribed list or about minimum order.

All proof ingredients are constructive in finite arithmetic; graph sizes may be very large. Sections 1–3 adapt the single-field argument to a product of fields; Sections 4–5 establish the crucial globally nonvanishing prime-local constructions, and Sections 6–7 finish the proof. Neither single-field existence nor separate single-field simple roots alone proves simultaneous avoidance.

## 1. Preliminaries, positive relations, and global phase choice

Write A=product K_i for the number fields Q[X]/p_i, O=product O_i for their rings of integers, and y=1+a, s=a/y, z=y/a. These are units: a is nonzero at every component and -1 is inadmissible since p(-1) and p(1) have equal parity. All embeddings below run over all components. A unit means a tuple with no zero coordinate, not necessarily an integral unit. The minimal rational polynomial of a tuple is the lcm of its component minimal polynomials.

We use the elementary positive-coefficient lemma: if a real polynomial with positive leading coefficient has no root on [0,infinity), multiplying its homogenization by a sufficiently high power of X+Y makes every coefficient positive. Indeed the degree-n coefficient divided by binom(n,j) converges uniformly to the fixed-degree homogenization at (j/n,1-j/n), by falling-factorial estimates, and the latter has positive minimum on the simplex. Thus every nonzero complex number not positive real is annihilated by a univariate polynomial with positive real coefficients (start with X-w for negative real w, or its real quadratic for nonreal w).

Choose an even integer ell>=2 so that t=-y^ell/a^(ell-1)=-a z^ell is a unit, t-1 is a unit, and no embedding of t is negative real. For every real embedding a<0, t>0, and |z|!=1 (the only real possibilities would force a=-1/2 or impossibility), so t=1 at most once as ell varies. For nonreal a, when the phase of z^2 has finite order require ell/2 divisible by that order; then t is a positive real multiple of -a, hence nonreal. Otherwise at most one ell/2 gives real t, since two would make the phase of z^2 have finite order. There are finitely many embeddings, so common multiples avoiding the finitely many exceptional exponents exist. This also handles a=-2, where t=2^(1-ell).

The pair-guard gadgets of Agent 20 admit a simultaneous choice of parameters. Let eta=1+a z^L from a star rooted at its centre with L leaves, chosen with L even and large enough that eta is negative at all real embeddings with -1/2<a<0. Require L divisible by all finite orders of z in the components; then eta=y at those components. At infinite-order z, finitely many additional L are excluded by eta=0. Thus eta is a unit. If there are real embeddings with -1<a<-1/2 choose odd k large so theta=y+s^k is negative at all of them. Take k congruent 1 modulo all finite orders of s. At infinite-order s avoid the finitely many equalities y+s^k=0 or y+s^(k+1)=0. At finite-order s these two sums are nonzero: a=s/(1-s), y=1/(1-s), and if y+s^j=0 then |1-s|=1 so s is a primitive sixth root, y=s, and j=4 mod 6, whereas our exponents are 1 and 2. Thus theta and the full domination value of its rooted-leaf star gadget are units. Omit theta if unnecessary.

At every embedding one of y,eta,theta is not positive real: y for nonreal a or a<-1, eta or theta for the other two negative ranges. The value -1/2 is not an algebraic integer. Multiply the positive real annihilating polynomials chosen for each embedding, in their appropriate formal variables. Their product vanishes under every embedding. The embedding matrix of a rational basis of A is invertible over the real Minkowski space, so the real coefficient vector lies in the kernel of the rational matrix giving monomial coordinates in A. Rational vectors are dense in this kernel by Gaussian elimination. Approximate preserving strict positivity on its finite support and clear denominators. We obtain a nonnegative integral multivariate polynomial b with positive constant b_0 and b(y,eta,theta)=0. In particular

    -1=(b_0-1)+sum_{monomial M!=1} b_M M

is a nonnegative integral combination of these monomials. Consequently every element of A is a positive rational combination of the monomials: write it as a rational polynomial in y (which generates A), then replace every negative monomial coefficient using this representation of -1. After clearing a positive common denominator we can realize any finite tuple of such representations with nonnegative integral coefficients.

## 2. One reversible seed, nontrivial and infinite-order in every component

Use the pair-guard incidence graph on N>=3 marked Y-vertices r_i and one X-guard adjacent exactly to each pair. A partial selection dominating all unmarked vertices cannot miss two marks. If it misses r_i, the other marks are all selected, all guards incident to i are absent, other pair guards are optional. Write Delta_i for the weight of selections missing only r_i. For any mark subset S,

    T(H,S)=D(H)+sum_{i in S} Delta_i.

The common factor from pair guards is a^(N-1)y^binom(N-1,2). Extra guards adjacent to every mark except i multiply just Delta_i by y. A local rooted gadget attached by an edge to r_i contributes B (full domination with root unselected) to Delta_i and T_u (root exempt) to every Delta_j, j!=i. The root-centred L-leaf star has B=a^L, T_u=a^L eta. The star rooted at one leaf with k+1 other leaves has B=a y^(k+1), T_u=B theta. These are units by Section 1. For a finite monomial list y^e_i eta^f_i theta^g_i, attach e_i extra guards and max(f)-f_i and max(g)-g_i of the corresponding gadgets at r_i. This gives Delta_i=C times the prescribed monomial, where C is a unit. All vertices lie in a connected simple bipartite graph, with marks in Y.

Put c=-t=y^ell/a^(ell-1). Use the positive combination observation to choose disjoint index lists J,I of monomials with respective sums d and dc for a positive integer d (clear denominators). Add a list representing -d(1+c), using the -1 representation and the already chosen lists. Add copies of b as needed to make N>=3. Thus sum Delta_i=0, Delta_J=dC, Delta_I=c d C. Both are units. The same marked relation is preserved under the following padding.

**Universal guard padding.** Attach a new rooted gadget g by connecting its root to ALL marks. Let its rooted selected, dominated-unselected and undominated weights be A_g,B_g,C_g, and D_g=A_g+B_g, T_g=A_g+B_g+C_g. Every Delta_i is multiplied by B_g+C_g, since the gadget root is forced absent but is externally dominated by another selected mark. Let E be the original contribution to D with no mark selected. Pair and extra guards are then all selected and all marks dominated; all local gadgets are fully dominated, so E is a unit (their full star values are units). With k copies of g, the full value becomes

    D_k=(D-E) T_g^k + E D_g^k.

Indeed the no-mark selections contribute E D_g^k. For selections using marks the gadget roots are externally dominated, and all marks of H may be exempted if at least one gadget root is selected; the two H weights (full and all-marks-exempt, restricted to selections using marks) agree by sum Delta_i=0. Thus the remaining contribution is (D-E)T_g^k.

Choose g to be a star with m>=2 leaves, rooted at one leaf. Direct conditioning on the centre gives
    D_g=a y^m+a^m,
    T_g=a y^m+a^(m-1)y,
    B_g+C_g=a y^(m-1)+a^(m-1).
Hence D_g/T_g=(y+s^(m-1))/(y+s^(m-2)) and T_g=y(B_g+C_g). Choose m-1 divisible by all finite orders of s. At those components D_g/T_g=s(2-s) has modulus >1 (s!=1), with nonzero numerator and denominator. For infinite-order s the displayed fractional linear function of s^(m-2) is injective, so by avoiding finitely many m we make D_g,T_g,B_g+C_g units and every component of D_g/T_g infinite-order. Each D_k coordinate can vanish for at most one k because E is a unit and D_g/T_g has infinite order. Choose k with D_k a unit. All Delta_i are scaled by a unit.

Next choose a centre-rooted star h with L' leaves, where L' is congruent 1 modulo all finite orders of z. Write eta'=1+a z^L'. At finite-order z one has Re(a)=-1/2, so eta'=a+2 has modulus >1. For infinite-order z the values eta' are distinct; a number field contains only finitely many roots of unity, so exclude finitely many L'. Thus eta' is a unit of infinite order in every component. Here C_h=0, B_h=a^L', T_h=D_h=B_h eta'. Attach any number j of such universal guards. The full value is multiplied by D_h^j and each Delta by B_h^j. Consequently the normalized full value D/C is multiplied by eta'^j, and is a unit with distinct values in each component as j varies.

Add a hub with ell private leaves adjacent to all R minus J, marking I, to form G_A; add another such hub to all R and mark R minus I, to form G_B. Since I and J are disjoint, conditioning on hub selection and using sum Delta_i=0 gives

    D_A=a^ell[(1+c)D-c Delta_J],   T_A=a^ell(1+c)D,
    D_B=T_A,                      T_B=D_A.

Both mark sets are nonempty (J is nonempty). Since 1+c=1-t is a unit and D/C varies by eta'^j, choose j avoiding the finitely many zeros of D_A in all coordinates and the finitely many roots of unity of

    r=D_A/T_A=1-cd/[(1+c)(D/C)].

Indeed this is injective in each coordinate as j varies. Thus the actual graph ratios r and r^(-1) exist, both units, and every component of r has infinite order. All graphs are connected bipartite and the final hubs have private leaves.

## 3. Affine closure generates a product-ring congruence subgroup

Let M be the monoid of finite products of ratios D/T of connected bipartite same-colour marked graphs with both evaluations units of A. U=M intersect M^(-1). Empty product=1. The singleton marked graph gives s in M. For any branch list with product P and unit partial weights, a hub with ell private leaves joined to every mark has full weight a^ell(product T_i)(P-t). Splitting branch products into P and u and marking exactly the u-collection gives

    Phi(P,u)=(Pu-t)/(P-t).

It belongs to M whenever P,u in M and both numerator and denominator are units. If u in U its inverse is Phi(Pu,1/u). Empty marked collections are harmless for the value 1 (use the product of the reciprocal pair if a nonempty list is needed). Hence U is closed under the following partially defined operations:

    f_P(u)=1+[P/(P-t)](u-1)     (P in M, P-t unit),
    L(u,v)=(tu-v)/(t-1).

The latter is u Phi(1,v/u). Require all input/output values to be units. Each nontrivial construction has private-leaf support and same-colour marks.

We give the lattice details, since A is not a field. Write c_P=P/(P-t). Pick k so P_*=r^k and sP_* both differ from t in every component (exclude finitely many k). Then c_1,c_{P_*},c_{sP_*} generate A as a Q-algebra: t=1-1/c_1, P=t c_P/(c_P-1), so recover P_*,s and a=s/(1-s). Inverses here are in the generated subalgebra, since the inverse of any unit of a finite-dimensional Q-algebra is a rational polynomial in that unit by its minimal polynomial with nonzero constant. Choose a rational basis beta_j from nonnegative monomials in these generators, including beta_1=1. Let Lambda=sum Z beta_j. Composing the f maps gives 1+(r'-1)beta_j for a seed r' in U whenever intermediate values are units.

Put C0=t/(t-1), D0=-1/(t-1), so C0+D0=1 and C0/D0=-t. The minimal polynomial of -t in A has no nonnegative real root by Section 1. The positive-coefficient lemma gives an integral polynomial b(-t)=0 with all coefficients positive, hence a nonnegative integral power representation of -1. For fixed integer L0>0 and sufficiently large n, take a complete binary tree of L operations. A leaf with j c-factors has coefficient C0^j D0^(n-j); set B_n=C0^floor(n/2) D0^(n-floor(n/2)). Default leaves=1; replace appropriate leaves with 1+(r'-1)beta_j. Positive coordinate coefficients use the central leaves and negative coefficients use the nonnegative representation of -1, with each power (-t)^h realized by the leaf group shifted by h. The central binomial multiplicities grow without bound for every fixed h, so all grid points

    1+B_n(r'-1) sum k_j beta_j,   |k_j|<=L0

are formally obtained. Fix one allocation for each target. All finitely many intermediate affine expressions are 1+(r'-1)gamma with gamma in A. In each coordinate, each forbids at most one value of r'_i (none if gamma_i=0). Include 1 in the forbidden coordinate sets. For any seed avoiding these finite sets the entire grid is in U; in particular generic powers of r from Section 2 work. The necessary lower bound on n depends only on L0 and the fixed coefficients, not on the seed.

Let J=B_n(r'-1)Lambda, a full Minkowski lattice after the seed is chosen. Scale the embedding sup norm by dividing each coordinate by B_n(r'-1). Choose positive integer q with t q Lambda subset Lambda, by clearing matrix denominators, and covering radius rho for q Lambda. Set kappa=min_sigma(|sigma(C0)|+|sigma(D0)|)>1; strictness follows since t has no negative real embedding, and for nonreal t the two coefficients cannot be nonnegative collinear. Choose 1<lambda<kappa. Suppose all unit points of 1+J within scaled radius R of 1 belong to U. For a unit point w within radius lambda R, solve continuously L(u*,v*)=w with both u*,v* within lambda R/kappa of 1, splitting each displacement in the directions of conjugate unit phases of C0,D0. This respects real coordinates and complex conjugacy. Round u* to u0 in w+qJ with error <=rho and consider 2m+1 candidates

    u=u0+j q B_n(r'-1) beta_1,  j=0,...,2m.

For each set v=t u-(t-1)w. Then v in 1+J. Each of the m coordinates can forbid at most one j for u_i=0 and one j for v_i=0, since beta_1=1 and t is a unit. One candidate has both u,v units. The error bound is rho+2m||q beta_1|| in scaled norm, and v error at most max|sigma(t)| times it. Thus for sufficiently large R independent of seed and n, both u,v lie in the radius-R ball. Then w=L(u,v) belongs to U. Choose L0 containing that fixed initial ball, choose n sufficiently large and a generic seed, and iterate. This proves all unit points of 1+J belong to U.

Take positive integer h with hO subset Lambda. The integral product ideal I=B_n(r'-1)hO intersect O is nonzero in each coordinate, and U contains all unit points of 1+I. Therefore U contains K_I, the subgroup of A^× consisting of tuples that are local units congruent to 1 modulo every prime power dividing I. To see it, write u=A_0/B_0 with A_0,B_0 in O and both 1 modulo I: choose B_0 by CRT divisible by sufficient denominator prime powers outside I and 1 modulo I, then A_0=u B_0. Choose each coordinate nonzero. All reasoning is componentwise Dedekind ideal arithmetic.

We will use two ways of varying I:
* If U contains an element with nonzero valuation at a prime P of a component, invert to get v_P(u)<0. At fixed n use seeds r'=u^j r^k with j arbitrarily large. For each j, finitely many coordinate-forbidden values of r' exclude at most the same finite number of k, because r has infinite order everywhere. Choose k in a fixed bounded range larger than that count. Then v_P(r'-1) tends to minus infinity and the resulting I is coprime to P.
* If v_P(t-1)>0 then v_P(B_n)=-n v_P(t-1). If v_P(r)!=0 use the first bullet. Otherwise infinitely many powers r^j have a fixed finite valuation of r^j-1 at P: when residue r!=1 take j=1 mod its residue order; when residue r=1 take j prime to the residue characteristic. These exponents avoid the finite forbidden sets for each n, yielding I coprime to P for large n.

## 4. Globally nonvanishing signed seeds at primes dividing y

The original one-field signed seed alone cannot be inserted into a product-ring monoid: it might have D or T zero at a different component. We solve this by a generic preparation of the rooted three-state vector, preserving its signed residue.

For a singly rooted graph let v=(A_0,B_0,C_0) be the weights of selections dominating all nonroot vertices, according as root is selected, unselected but dominated, or undominated. D=A_0+B_0 and T=A_0+B_0+C_0. Pendant append/re-root is the invertible linear matrix

    P = [[a,a,a],[1,0,0],[0,1,0]],   det P=a.

Joining a disjoint rooted gadget by one bridge and retaining the old root acts as
    (A_0,B_0,C_0) -> (T_g A_0, D_g B_0+A_g C_0, B_g C_0).
In particular use the centre-rooted star h of Section 2 (eta' infinite-order in every field). Divide this bridge map by the unit B_h, giving

    H=eta' I+(1-eta') E,  E(A_0,B_0,C_0)=(0,-C_0,C_0).

E is a rank-one projection. At a prime P0 dividing y, a=-1 in the residue field and eta'=1 there (z=0); the unnormalized bridge map reduces to the nonzero scalar B_h I.

We claim that for any rooted state nonzero in every component, a preparation consisting of EIGHT pendant appends with an arbitrary number k_j>=0 of h-bridge copies at the current root after each append can make any prescribed finite collection of nonzero linear maps of the output state nonzero in every component. Here "nonzero map" means each specified map in its specified field is not identically zero; for a vector-valued map pick a nonzero row. The same statement holds if fixed additional pendant appends follow preparation.

Proof: work first in one field. H^k=eta'^k(I-E)+E; its span contains I and E. Set W_0=span(v), W_{j+1}=P W_j+E P W_j, the span of reachable states after j+1 steps. Dimensions do not decrease. The three projections E_i=P^i E P^(-i), i=0,1,2, act irreducibly: their image lines are spanned by l_0=(0,-1,1), l_1=(0,0,-1), l_2=(-a,0,0), a basis. Their defining covectors are respectively C_0, A_0/a-B_0-C_0, -A_0/a+(1+1/a)B_0, also a basis (determinant up to sign 1/a^2). E_0 l_1=-l_0, E_1 l_2=-l_1, E_2 l_0=-(1+1/a)l_2, all nonzero since a!=-1. Any common invariant nonzero subspace contains some image line and then all three. Every consecutive triple of conjugate projections is irreducible as well. If the dimension fails to grow for three consecutive steps then W_j, after undoing those powers of P, is invariant under three consecutive projections, hence is the whole space. Starting from dimension one, six steps suffice for full dimension; eight is a multiple of four. Thus every nonzero target linear form has a nonzero polynomial in the eight variables u_j=eta'^k_j as its normalized value. To choose k_j simultaneously across fields, use induction on variables: for each nonzero polynomial preserve one nonzero coefficient polynomial after substitution, excluding finitely many integers at each step since each eta'_i has infinite order. At the final step all polynomials are nonzero. This is exact algebraic genericity, no measure or asymptotic assumption. Additional fixed pendant appends are invertible, so absorb them in the target maps.

At a=-1 one has C_0=-A_0 for every rooted graph: deleting the root, inclusion-exclusion for the root-selected partial sum pairs it with the signed weight of dominating selections avoiding the root's neighbours. More explicitly if H=G-root, L=N(root), then A_0=-T(H,L,-1); by inclusion-exclusion over uncovered vertices outside L the latter is the alternating sum over U subset V(H)-L dominating H (the inner sum vanishes unless N_H[U]=V(H)), which equals C_0. On this two-coordinate plane P acts by (A_0,B_0)->(-B_0,A_0). Thus eight appends (or any multiple of four) preserve the signed pair, while h-bridges multiply it by a nonzero scalar at any prime dividing y.

The signed construction of Agent 20 uses three small gadgets (edges zero-indexed):
 S: 02 03 04 12 13, root 4;
 M: 03 04 05 13 14 15 23 26 67, root 7;
 R: 03 04 05 06 13 15 16 23 24, input 2, output 4.
S and M are bridge attachments, R is identification at input followed by re-rooting. At -1 their maps, with R followed by two pendant appends and all followed by four resetting appends, are
    S(A_0,B_0)=(A_0,2A_0-B_0),
    R(A_0,B_0)=(A_0,-2A_0-B_0),
    M(A_0,B_0)=(A_0,3B_0-2A_0).
Their maps over each component are nonzero. For S the rooted state polynomials divided by a^2 are
    (a^3+4a^2+6a+1, a^2+3a+3, a+3);
for M divided by a^3 they are
    ((a+2)(a^4+5a^3+11a^2+10a+1),
     a^4+6a^3+15a^2+18a+7, (a+2)(a^2+3a+4)).
Each triple has polynomial gcd 1 (for M the last quadratic has no common root with the middle polynomial by Euclidean division, and the middle value at -2 is -1). Thus their bridge maps are not zero. R's pre-reset map has entry (row dominated-unselected, column old undominated) equal to a^2(a+1)^3, nonzero at admissible a. This follows by enumerating the seven-vertex gadget with input unselected but required dominated in the gadget; independent symbolic subset enumerations are supplied in the companion checker. Pendant reset maps are invertible over the fields.

Starting from a three-vertex path rooted at a leaf with signed pair (1,0), S after R translates B_0 by 4 and R after S by -4 when A_0=1. M sends Q=A_0+B_0 to 3Q-4; following zero, one or two positive translations realizes 3Q+delta for delta=-4,0,4. The base Q=-1 is obtained with R. For any odd |Q|>1 exactly one delta makes (Q-delta)/3 integral and odd, with smaller modulus. Thus every odd signed Q is realizable. For product use, insert the eight-step preparation before each S,R,M to keep its next state nonzero in every field. The initial P3 rooted state is nonzero since P is invertible and K1 state (a,0,1) nonzero. Modulo P0 each preparation multiplies the old signed pair by a nonzero scalar. The subsequent maps are linear, so the final pair is a nonzero scalar times (1,Q-1) modulo P0. Prepare once more, with four final pendant appends, to make both D,T units in A and leave a leaf root. All graph operations preserve connectedness, simplicity and bipartiteness.

For P0 dividing y the residue characteristic p0 is odd: p_i(-1) is odd, so cannot vanish at -1 modulo 2. Choose Q=p0. The graph just constructed then has v_P0(D)>0, v_P0(T)=0 and D,T units in A. Hence M contains a globally defined ratio of positive valuation at every prime dividing y. This is the required stronger signed seed, not a claim that the inserted preparations preserve logarithmic order.

## 5. Globally nonvanishing path seeds at primes dividing a

The all-leaves-marked star used in the one-field proof can have simultaneous numerator/denominator zero at a different root. A path provides a clean replacement.

For a path of order n rooted at an endpoint, v_n=P^(n-1)(a,0,1)^T, using the pendant matrix above. Let Drow=(1,1,0), Trow=(1,1,1). Direct determinants show
    det[v_1,Pv_1,P^2v_1]=a^2(a+1),
    det[Drow;Drow P;Drow P^2]=-a(a+1),
    det[Trow;Trow P;Trow P^2]=-1.
Thus the initial vector and both linear forms are cyclic over every component. The characteristic polynomial is lambda^3-a lambda^2-a lambda-a. Its three nonzero roots cannot all have the same modulus R: their sum is a, pair sum is -a, product a. Equal moduli would give -a=a overline(a)/R^2, so a is negative real, R^2=|a|; also R^3=|a|, hence a=-1, excluded.

For either functional, the sequence along EVERY nonnegative infinite arithmetic progression of n is not identically zero. Over C with three distinct eigenvalues, cyclicity gives nonzero coefficients of all three exponentials. On an arithmetic progression powers of eigenvalues can coincide, but not all three (otherwise they have equal moduli). At least one power is a singleton with nonzero coefficient, and distinct exponentials are linearly independent. If a repeated eigenvalue occurs, cyclicity gives its full Jordan block and nonzero coefficient of its highest-degree polynomial times the exponential. On any arithmetic progression this highest-degree term remains nonzero, even if a simple eigenvalue's power coincides; polynomial-exponentials with distinct bases are linearly independent (apply shift minus base repeatedly). This proves the claim without any assertion about the number of zeros.

We can therefore find an arbitrarily large n in any prescribed arithmetic progression for which both D(v_n),T(v_n) are units in A. Process the finitely many component/functional pairs successively. On the current progression pick n0 where that value is nonzero. Choose an auxiliary prime ideal of that component avoiding a and the nonzero value (finitely many excluded). Modulo it P is invertible and has finite order b, so restrict the progression to n=n0 mod b, preserving nonvanishing for that pair. This subprogression is nonempty (contains n0), and every later functional is still not identically zero on it. Iterate. The resulting integer path order may be large.

For n=3k the leading coefficient of D is one, in degree k: k vertices must cover exactly 3k disjoint neighbourhood positions, forcing centres 2,5,...,3k-1. The partial polynomial with endpoint 1 exempt also has minimal degree k, with coefficient k+1. A selected vertex 1 covers only one of the 3k-1 required vertices, and the remaining k-1 cannot cover the rest; hence the k selected vertices lie in the remaining path P_(3k-1). Its dominating k-subsets have first index at most 2, last within one of the final vertex, and gaps at most 3. Relative to positions 2,5,...,3k-1 there is at most one unit of slack (first index decreases by one, or one gap decreases by one); hence exactly 1+1+(k-1)=k+1. This includes k=1.

At a prime P0 dividing a, let e=v_P0(a)>0 and p0 be residue characteristic. Choose k>=1, k+1=0 mod p0, using the nonvanishing progression theorem (n=3k). Then D/a^k is a local unit congruent 1 and T/a^k is zero modulo P0, with actual D,T units in A. The ratio R has negative valuation. Choosing instead k+1=-1 mod p0 gives a globally defined unit ratio W with local residue -1. These two witnesses work even when other components have y a root of unity.

## 6. Remove every prime of the product ideal

Take the initial K_I subset U from Section 3 and a prime P0|I not already handled by v_P0(t-1)>0. Write v=v_P0 and use the local component in all congruences. We seek P_* in M such that v(P_*-t)>v(P_*), and P_*-t a unit of A. If a candidate achieves the strict local congruence but equals t in any coordinate, multiply it by a generic element of K_I: each coordinate of K_I contains infinitely many independent near-one choices, e.g. 1+integer multiples of a nonzero element of that coordinate ideal. This preserves the local valuation and congruence and avoids all coordinate equalities.

Case v(y)>0: by Section 4 choose R in M with v(R)=k>0. Put e=v(y), v(s)=-e. Choose N large divisible by the finite residue order of R^e s^k. Then (R^e s^k)^N s^(-ell) is in M because kN>=ell; its quotient by t=-a s^(-ell) has residue 1 since -a=1 mod P0.

Case v(a)>0: here v(t)=-(ell-1)v(a)<0. Section 5 gives R with v(R)=-k<0 and W a local unit of residue -1. Put e=v(a), v(s)=e. Choose N large divisible by the residue order of R^e s^k. Then W(R^e s^k)^N s^(-(ell-1)) is in M, with quotient by t=-y s^(-(ell-1)) of residue 1.

Case v(a)=v(y)=0: t a local unit and t!=1 modulo P0. Let H be the set of residues of local-unit elements of M; it is a finite nonempty multiplicative subgroup of the residue field. If t residue is in H, done. Otherwise f_1(z)=(z-t)/(1-t) induces a bijection of H: choose each lift in M by multiplying by a generic K_I element so all coordinates of z-t are nonzero; its local residue cannot vanish by hypothesis. Similarly z->h f_1(z/h) induces a bijection for each h in H. Composition with f_1 inverse gives translation by nonzero t(h-1)/(t-1) for h!=1. Such h exists since H contains residue s!=1. The F_p0-linear span of H is the finite field F_p0(H), containing t because it contains s and a=s/(1-s), and y=1+a. Conjugate the translation by multiplication by elements of H. The resulting translation increments span this whole field, forcing H invariant under translation by -1, impossible. Therefore t residue belongs to H.

These exhaust cases since a,y integral differ by one and ell>=2. For the resulting P_* after generic adjustment, c_*=P_* /(P_*-t) is a unit of A with negative valuation at P0. Choose nonzero x in the P0 component ideal I, with all other coordinates zero; vary by rational integers coprime to the residue characteristic. Then u=1+x is in K_I and the iterates f_{P_*}^j(u)=1+c_*^j x can hit a coordinate zero only in the P0 component, and there only for a single possible j by the valuation equation, and a single value of x. Avoid that choice. Eventually the valuation is negative. Hence U contains a P0-nonunit, so Section 3's first varying-ideal bullet gives an ideal coprime to P0.

Finally K_I K_J=K_(I+J), componentwise. Forward inclusion is immediate. For z in K_(I+J), seek u=A_0/B_0 in K_I with z/u in K_J. Choose integral B_0 coprime to I and divisible by sufficient denominator prime powers of z at primes of J not I. At P^e||I impose A_0=B_0 mod P^e. At Q^f||J impose A_0=B_0 z mod Q^(f+v_Q(B_0 z)), well-defined in the local ring since B_0 z is integral there. At shared primes B_0,z are units and z=1 modulo the minimum exponent, so conditions agree. CRT gives A_0 (choose nonzero in every component). The required congruences follow. Combining initial I with finitely many ideals avoiding individual prime factors yields K_O=A^× contained in U. Thus M=U=A^×.

For arbitrary w in A (possibly zero in some components), choose a unit P so that P-t is a unit and u=(t+(P-t)w)/P is a unit. Coordinatewise this excludes at most three values of P_i; each field is infinite. Represent P and u by branch products of globally defined nonzero ratios. Use the private-leaf hub construction with marks precisely in the u-collection; use a nonempty reciprocal pair for product 1 if necessary. Its partial value is a unit and its full/partial ratio is Phi(P,u)=w. This proves simultaneous surjectivity.

## 7. Exact finite multiplicities

Fix i, put p=p_i, K=K_i and B=Q[X]/(p^2 product_{j!=i} p_j). Let alpha be the class of X in B, reducing to a in A. The lifted ratio monoid Mhat in B^× uses graphs for which D,T are units at all residue components; its reduction is onto A^× by Section 6. Put t2=- (1+alpha)^ell /alpha^(ell-1), a unit with t2-1 a unit.

Suppose every connected bipartite support graph whose D is divisible by p and by none of the other p_j is divisible by p^2. For two products P,Q in Mhat with identical residues w, choose another product R0 with residue t_i/w_i at i and residues not equal to t_j/w_j elsewhere. The hub graphs built from PR0 and QR0 then have p as a root, no other prescribed factor, and thus vanish at the p^2 component by assumption. Their branch partial factors are units, so the hub identity forces PR0=QR0=t2 in the p^2 component. Cancellation gives P=Q there, and equality already holds in every other component. Thus reduction is injective as well, yielding a multiplicative inverse section sigma:A^×->B^×.

In fact the p^2 component of sigma(w) depends only on w_i. For w,w' with equal i-coordinate choose R0 with residue t_i/w_i at i and avoiding both forbidden residues t_j/w_j and t_j/w'_j at each other coordinate. The same hub argument equates their lifts at p^2. Consequently obtain a multiplicative section tau:K^×->Q[X]/p^2. In particular tau(t_i)=t2_i by a hub product with i-coordinate t_i and other coordinates avoiding t_j. Extend tau(0)=0. Also tau(-1)=-1: its square is 1 and tau(-1)-1 has residue -2, a unit.

Lift the affine L identity using products whose other coordinates are 1; whenever u,v,L(u,v) are nonzero in K, the corresponding global units admit the hub construction, and uniqueness of lifts implies
    tau((t_i u-v)/(t_i-1))=(t2_i tau(u)-tau(v))/(t2_i-1).
When the output is zero the same identity follows by multiplicativity and tau(t_i)=t2_i. Substitute u=x/t_i and v=-y' for nonzero x,y'; multiply by tau(t_i-1). Then
    tau(x+y')=b [tau(x)+tau(y')], b=tau(t_i-1)/(t2_i-1),
including x+y'=0 by tau(-1)=-1. Associativity with x=y'=1,z'=2 yields (b^2-b)(tau(1)-tau(2))=0; the latter difference has residue -1 and is a unit, as is b. Thus b=1 and tau is additive, including zero arguments. It is a unital Q-algebra section. The singleton marked ratio lifts s_i to alpha_i/(1+alpha_i); thus tau(a_i)=alpha_i by a=s/(1-s). But p(a_i)=0 whereas p(alpha_i) is nonzero modulo p^2, contradiction.

Therefore there exists a support graph with multiplicity exactly one at p and zero at all the other specified factors. Take e_i copies for each i and join their private-leaf supports in a path, flipping colours between components. The domination polynomial is exactly the product: in any dominating selection each private leaf is internally dominated, so its support is internally dominated regardless of new edges; all other vertices have no new neighbours. This proves prescribed exact multiplicities. If all e_i=0 take a star whose full domination value is a unit of A (the centre-rooted star h of Section 2). Such a star has domination number one. Joining extra copies of it to the constructed witness increases the multiplicity at X by one each time and leaves all specified nonzero multiplicities unchanged.

## 8. Scope, evidence and review request

The new results are product-ring simultaneous surjectivity, a generic signed-residue preparation valid at all other prescribed factors, globally nonvanishing negative-valuation path seeds, and the coordinatewise residue-section contradiction. They remove the finite-avoidance obstacle in the one-field theorem. The new manuscript requires independent reviews (especially the eight-step irreducibility argument, arithmetic-progression nonvanishing and product-ring CRT); exact gadget and cyclicity checks are supplementary, not the proof. The result strengthens the algebraic classification target, not a second original-problem count. Source context: Alikhani, *Algebraic Integers as Chromatic and Domination Roots*, DOI 10.1155/2012/780765; Alikhani–Griswold arXiv:2608.00109v1. A targeted external search on 30 November 2026 found these questions but no earlier finite simultaneous-multiplicity classification; exhaustive priority review is still required. See the [one-field classification](bipartite-algebraic-root-classification-agent20.md), [individual simple-root theorem](bipartite-ratio-surjectivity-simple-roots-agent20.md), and [signed seed construction](bipartite-signed-seeds-agent20.md) for attribution and original developments.
