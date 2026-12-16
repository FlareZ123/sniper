# Uniform conditional minimality with a prescribed square operator

Agent 21, 2026-12-05. Author-level companion to Bahturin–Olshanskii P10 and A48's quantitative commutative theorem. This is not a second original-problem count. The companion is independent of the remaining P10 A-review obligation.

## Theorem

Fix q=2^h, h>=1, V=F_q^m, m>=3, and an arbitrary Frobenius-semilinear map T:V->V (additive and T(ax)=a^2 T(x)). Choose a commutative bilinear multiplication uniformly subject to x*x=T(x) for all x. Neither associativity nor a unit is imposed. Minimal means no nonzero proper F_q-subalgebra.

If T has an invariant line then the conditional minimal probability is exactly zero. Otherwise set

    H=T^h, K=ker(H^2+H+I), r=dim_q(K)/2,
    N=(4^r-1)/3, p=q^(2-m), lambda=Np.

Here T^h means h-fold composition, H is F_q-linear, and dim_q(K) is always even. The set P of invariant 2-spaces has exactly N members, with direct-sum dependence naturally that of the projective lines of an r-dimensional F_4-space.

Let B be the random subset of P that actually consists of subalgebras. Uniformly over all such T (without any semisimplicity assumption),

    TV(law(B), independent Bernoulli(p) on P)
      <= (p/3) (exp(12 lambda)-1-12 lambda
                     + exp(4 lambda)-1-4 lambda)
      = O_q(p lambda^2).

Consequently the number of 2-dimensional subalgebras has total-variation distance O_q(p lambda) from Poisson(lambda). The chance of a proper subalgebra of dimension >=3 is O_q(q^(-2m)). In particular

    Pr(minimal | T) = (1-p)^N + O_q(p lambda^2 + q^(-2m))
                    = exp(-lambda) + O_q(p lambda + q^(-2m)).

The constants are independent of T and m. For q=2 this becomes

    Pr(minimal | T)
       = exp(-(4/3) 2^(-c)) + O(2^(-m)),
    c=m-dim_2 ker(T^2+T+I).

For every q>=4, uniformly over line-free T, Pr(minimal | T) tends to 1, with failure O_q((2/q)^m). Every line-free square map is therefore realized by a minimal commutative algebra for all sufficiently large dimensions (for each fixed q), and the presence of a stable line is the only asymptotic obstruction.

The exact maximum N over line-free T is (4^R-1)/3 where R=m/2 for even m and R=(m-3)/2 for odd m>=3. Hence the sharp worst conditional minimal probability is

    exp(-q^(2-m)(4^R-1)/3) + O_q(q^(4-2m)(4^R-1)/3+q^(-2m)).

For q=2 the worst limiting fractions are exp(-4/3) on even orders and exp(-1/6) on odd orders. For q>=4, the worst failure is asymptotic to q^(2-m)(4^R-1)/3 as m tends to infinity within either parity. No unconditional first-order expansion is claimed here.

## 1. Literal square fibre

Fix an F_q-basis e_1,...,e_m. The diagonal products e_i*e_i=T(e_i) are forced; the binom(m,2) unordered off-diagonal products are independently uniform in V. Indeed in characteristic two the mixed terms in the square of a sum cancel, giving (sum a_i e_i)^2=sum a_i^2 T(e_i). The fibre is an affine space under Hom_q(exterior^2 V,V): the difference of two of its products is alternating bilinear, and conversely every alternating perturbation preserves the square. In particular this random model is independent of basis choice.

Every subalgebra U is T-stable. For a fixed T-stable k-space U, beginning a basis of V with a basis of U gives the exact conditional closure probability

    q^(-binom(k,2)(m-k)).

Only its off-diagonal products need belong to U; diagonal products already do. An invariant 1-space is always a subalgebra, hence rules out minimality for m>=2. Conversely a line is invariant iff it contains a nonzero vector x with T(x)=0 or T(x)=x: if T(x)=a x with a nonzero, then T(a^(-1)x)=a^(-1)x. Thus for line-free T, both T and T-I are invertible as additive F_2-linear maps.

Every T-stable F_q-subspace and every quotient by one inherits line-freeness. Both additive maps T and T-I restrict injectively, hence bijectively, to the finite invariant subspace. Their induced maps on the quotient are then bijective. This observation applies to invariant subquotients as well. In particular every invariant 2-space and every invariant 3-space is simple as a semilinear module: a proper invariant subspace would be a line or have a line quotient.

## 2. Elementary semilinear descent

We use the following elementary version of finite-field descent. Let E/F be a finite-field extension of degree l, theta a generator of Gal(E/F), and R a theta-semilinear operator on an E-space with R^l=I. Then its R-fixed vectors form an F-space whose F-basis is an E-basis of the whole space.

Proof: for any nonzero v the sum

    P(a v)=sum_(j=0)^(l-1) R^j(a v)
          =sum_j theta^j(a) R^j(v)

is fixed. In coordinates, since the theta^j are exactly the powers of the |F|-Frobenius, at least one coordinate of this expression is a nonzero polynomial in a of degree at most |F|^(l-1)<|E| (choose a coordinate where v is nonzero; the distinct monomial exponents do not cancel). The elementary root bound for a nonzero polynomial over a field gives an a for which P(av) is nonzero. Let W be the E-span of the fixed vectors. If W is proper, applying the same trace argument on the nonzero quotient by W produces a nonzero quotient trace of some av; the trace upstairs is fixed, contradiction. Hence fixed vectors span. Finally any F-linearly independent fixed vectors are E-independent: normalize one coefficient of a shortest nontrivial E-relation to 1, apply R and subtract; minimality forces the other coefficients fixed by theta, i.e. in F, a contradiction.

We will also use the surjectivity of the finite-field norm N_(E/F): its exponent on the cyclic group E^* is (|E|-1)/(|F|-1), so its image has order |F|-1 and equals F^*. If R0 is theta-semilinear with R0^l=a I for a in F^*, choose c in E^* with N(c)=a^(-1); then (c R0)^l=I. The descent just proved therefore applies after this scalar twist. These statements hold even when the characteristic divides l.

## 3. Exact classification of invariant 2-spaces

Put H=T^h; H is F_q-linear and commutes with T. On a T-invariant 2-space U, write T=A sigma in any basis (sigma coordinatewise squaring, A invertible). If M is the matrix of H|U then M A=A sigma(M), so M and sigma(M) are similar. The characteristic polynomial of M has coefficients in F_2. Its determinant is 1. If its trace is zero, its characteristic polynomial is (X+1)^2. The nonzero space ker(M-I) is T-stable and T^h=I on it; descent over F_q/F_2 gives a nonzero T-fixed vector, impossible. Thus the trace is 1 and the characteristic polynomial is X^2+X+1. Cayley–Hamilton proves U is contained in K=ker(H^2+H+I).

The space K is T-stable because H commutes with T and the polynomial coefficients belong to F_2. We now show every invariant 2-space of K is parametrized by one projective line over F_4. If K=0 the assertion is immediate.

### h odd

The polynomial X^2+X+1 is irreducible over F_q. The action of H on K supplies scalar multiplication by a root alpha, making K a vector space over E=F_q[alpha]=F_(q^2) with H=alpha I. The map T is semilinear over E for the automorphism theta restricting to sigma on F_q and fixing alpha: this follows directly by applying T to (a+bH)v. This theta generates Gal(E/F_4) of degree h (the two field degrees 2,h are coprime). Since T^h=alpha I, choose c in E^* with N_(E/F_4)(c)=alpha^(-1). R=cT has R^h=I. By descent, K has an E-basis of R-fixed vectors; their full fixed space is an F_4-space of dimension r=dim_q(K)/2.

Any T-invariant 2-space U is H-invariant, hence is an E-line. Conversely an E-line is T-invariant iff R-invariant (scalar multiplication by c preserves each E-line). Applying descent on such a line proves it is the E-span of an F_4-line in the R-fixed space. The correspondence is bijective, and direct sums correspond precisely to independence over F_4, by descent. Thus there are (4^r-1)/3 such U.

### h even

Now F_4 is a subfield of F_q. Let alpha be a root of X^2+X+1 in it. The two roots alpha,alpha^2 are distinct; K decomposes as K_alpha direct sum K_(alpha^2), the respective eigenspaces of H. T interchanges them since T(alpha v)=alpha^2 T(v), and T is bijective. Their F_q-dimensions are equal to r.

On K_alpha, T^2 is Frobenius-four-semilinear and (T^2)^(h/2)=alpha I. Choose c in F_q^* with norm to F_4 equal to alpha^(-1). R=c T^2 has (h/2)-th power I. Its fixed space is an F_4-space of dimension r by descent. A T-invariant 2-space U of K decomposes into one line in each eigenspace; it is exactly L direct sum T(L) for a line L of K_alpha stable under T^2, equivalently under R. By descent these lines correspond to F_4-projective lines of the fixed space, and direct-sum independence is preserved (T bijectively carries the first eigenspace to the second). This proves the same count and independence description.

Thus for all h, r is an integer and N=(4^r-1)/3. In particular lambda<=q^2(2/q)^m/3, uniformly bounded for fixed q. For q=2, H=T, giving the explicit c formula in the theorem.

## 4. Exterior-rank gain

For a fixed U in P choose a basis u,v and write w_U=u exterior v. Its closure event is that the alternating random perturbation evaluated at w_U falls in a fixed affine coset of U; the coset is the negative of the fixed base product u*v modulo U. Its probability is p. For a direct-sum family U_1,...,U_k the exterior vectors w_(U_i) are linearly independent, supported in distinct within-block coordinates in a basis adapted to the sum. Therefore their closure events are independent, with joint probability p^k. Uniformity of the evaluations follows by extending independent exterior vectors to a basis of exterior^2 V; the values of a uniform linear map on that basis are independent uniform vectors.

Suppose an extra invariant 2-space U lies in the sum of an independent family but is not one of its members. Coordinate projections from the sum to its summands commute with T; restricted to U, each is either zero or an isomorphism, since both domain and target have no invariant line. At least two projections are nonzero. For a basis x,y of U, let x_i,y_i and x_j,y_j be their projections to two nonzero components. Both pairs are independent. In the mixed exterior block U_i tensor U_j the vector w_U has component

    x_i tensor y_j - y_i tensor x_j.

This is nonzero: evaluate the first factor by the linear functional taking x_i to 1 and y_i to 0; the result is y_j nonzero. All w_(U_i) vanish on this mixed block. Hence w_U is independent of the entire family of basis wedges. This argument works in characteristic two (minus equals plus), and needs neither diagonalizability of T on V nor independence of every exterior vector in a dependent tuple.

## 5. Entire-process approximation, with a lambda-sensitive error

This is a new application and sharpening of A48's good-configuration Möbius argument. Let a subset of P be good if its members form a direct sum. Fix any good set S of k members. Its inclusion has probability p^k, both for the true law and for iid Bernoulli(p). If B contains S but is not good, extend S greedily inside B to a maximal direct-sum family S union D. Indeed any invariant 2-space intersects the current sum either trivially or in the entire space, so the resulting family spans B. Write t=|D|. There is an extra U contained in that sum, not in the family. Necessarily k+t>=2 (distinct 2-spaces cannot be contained in a single 2-space).

By section 3 the number of invariant 2-spaces in the sum of k+t independent ones is (4^(k+t)-1)/3, since its T^h satisfies the quadratic polynomial and it is line-free. For any choice of D and extra U, the closure events of D and U have conditional probability p^(t+1) given inclusion of S, by the rank gain of section 4. The number of choices of D is at most N^t/t!, with overcount harmless. Hence, for either law L,

    Pr_L(not good | S subset B)
       <= (p/3) 4^k
            sum_(t>=max(0,2-k)) (4 lambda)^t/t!.

The iid law satisfies the same estimate because all distinct coordinates are independent. No estimate for dependent S is needed.

Write f_L(S)=Pr_L(good and S subset B) and g_L(S)=Pr_L(good and B=S). Then f_L(S)=sum_(D superset S) g_L(D), and inclusion-exclusion on the finite powerset gives g_L(S)=sum_(D superset S)(-1)^(|D|-|S|) f_L(D). For dependent S both f's vanish. For independent S of size k their difference has absolute value at most twice p^k times the displayed conditional bound. The L1 difference of the good subprobabilities is therefore at most

    sum_D 2^|D| |f_true(D)-f_iid(D)|
      <= (2p/3) sum_(k,t>=0, k+t>=2)
                   (8 lambda)^k (4 lambda)^t/(k!t!)
       = (2p/3)(exp(12 lambda)-1-12 lambda).

We used at most N^k/k! subsets of size k. The L1 difference of the bad subprobabilities is at most the sum of their masses; take k=0 above to get at most (2p/3)(exp(4 lambda)-1-4 lambda). Halving their sum is total variation, yielding the explicit bound in the theorem. Since lambda is uniformly bounded, it is O_q(p lambda^2), including lambda=0.

For counts, the iid law is Binomial(N,p); coupling each Bernoulli(p) with a Poisson(p) has TV at most p^2 (the mass at 1 is the only excess of the Bernoulli, namely p(1-exp(-p))). A product coupling gives distance <=Np^2=p lambda. Summing and using the first TV bound gives O_q(p lambda) to Poisson(lambda).

## 6. Higher dimensions and the minimal fraction

Any invariant 3-space is simple by section 1. Distinct such spaces therefore intersect trivially, so there are at most (q^m-1)/(q^3-1). For m>=4 their closure probability is q^(-3(m-3)), giving a union bound O_q(q^(-2m)). For m=3 these spaces are not proper and are omitted.

For k>=4 with k<m, ignore T-invariance in counting the subspaces. The Gaussian coefficient is at most D_q^(-1) q^(k(m-k)), where D_q=prod_(j>=1)(1-q^(-j))>0 by convergence of sum q^(-j). The fibre closure probability for invariant spaces is q^(-binom(k,2)(m-k)), and noninvariant ones have probability zero. The resulting exponent is

    E=k(k-3)(m-k)/2 >= 2(m-4)+(k-4).

To check this, put a=k-4>=0 and b=m-k>=1. The doubled inequality is (a+4)(a+1)b >= 6a+4b, which follows from a^2>=a and b>=1. Summing the geometric upper bound over k>=4 gives at most D_q^(-1) q^(-2(m-4))/(1-q^(-1)), again O_q(q^(-2m)), with an empty sum harmless.

On a line-free fibre minimality differs from B empty only by the higher-subspace event. This proves the binomial-zero formula by section 5, and the Poisson-zero formula by the count TV estimate. For q=2, Np=(4/3)(2^(-c)-2^(-m)), so replacing this by (4/3)2^(-c) changes exp(-lambda) by O(2^(-m)). For q>=4, lambda<=q^2(2/q)^m/3 tends to zero uniformly. In q=2 lambda<=4/3, so exp(-lambda) is uniformly bounded below by exp(-4/3); the errors tend to zero uniformly. Thus every line-free T is realizable by a minimal product for sufficiently large m, not merely almost every random square operator.

## 7. Sharp worst fibres, including odd orders

Clearly 2r=dim K<=m. If m is odd it cannot equal m-1, since K is invariant and V/K would be a line, prohibited by section 1. Therefore r<=R as stated. We construct operators attaining equality for every even q and both parities.

For d=2 or 3 (prime), construct a line-free Frobenius-semilinear operator S_d on a d-dimensional F_q-space whose h-th iterate has no eigenvalue 1. If gcd(d,h)=1, use E=F_(q^d), select the field automorphism theta restricting to squaring on F_q and fixing F_(2^d) (choose Frobenius exponent e with e=1 mod h and e=0 mod d); it generates the degree-h extension over F_(2^d). Choose a with norm alpha a primitive element of F_(2^d)^*. Define S_d(x)=a theta(x). Its h-th iterate is multiplication by alpha. If d divides h, use F_q^d and

    S_d(x_0,...,x_(d-1))=(a x_(d-1)^2,x_0^2,...,x_(d-2)^2),

where a has norm alpha to F_(2^d). Then S_d^d applies coordinatewise 2^d-Frobenius multiplied by diagonal (a,a^2,...,a^(2^(d-1))), and S_d^h is diagonal with entries alpha,alpha^2,...,alpha^(2^(d-1)). In either case there is no nonzero fixed vector, since a fixed vector would be fixed by the h-th iterate; the operator is invertible, so no stable line. For d=2 the h-th iterate satisfies X^2+X+1 everywhere. For d=3 the iterate has no root of X^2+X+1 (the nontrivial primitive order-seven eigenvalues are not order three); thus its K is zero. The case h=1 is covered by the first construction.

Take m/2 copies of S_2 when m is even, or (m-3)/2 copies of S_2 plus one S_3 when m is odd. The resulting operator is line-free (both T and T-I are invertible on direct sums), and dim K is exactly 2R. Consequently N_max=(4^R-1)/3. Since the uniform error in section 6 is O_q(p lambda_max+q^(-2m)), monotonicity of exp(-lambda) and this attaining example prove the claimed sharp worst conditional formula. The two q=2 parity limits and q>=4 leading failure follow immediately. For m=3 the line-free condition itself excludes proper subalgebras, in agreement with N_max=0.

## 8. Formal evidence, provenance, scope

The exact [Lean source](../sims/ConditionalSquareAgent21.lean) blob cc4004100b75ffb73c713621be1af0746567ec7b was checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eleven printed declarations pass and use only propext, Classical.choice, Quot.sound or no axioms. The file represents actual F_2 vectors and commutative bilinear tables with no unit/associativity assumed, defines minimality by nonzero subalgebras, and proves square additivity, invariant-subspace necessity, literal stable-line obstruction for every dimension >=2, the F_4-block wedge-rank gain with arbitrary basis combinations, the higher-dimensional exponent, and trace degree arithmetic. This is not a full Lean formalization of arbitrary finite fields, semilinear descent, probability/Möbius inversion or asymptotic estimates; these are the self-contained analytic arguments above.

The source P10 concerns unrestricted products and is already addressed by the distinct A21 candidate f73ad551e1b57c0b27b7a44cf8cbc6637a10bf0f. Credit A48 exact companion 240488af73bd7d2e15e958935dd1fda63ad22c42 for the full marked-process approach and unconditional characteristic split. Here we condition on the complete square map, obtain the exact quadratic-kernel parameter for every even q, a sharper lambda-sensitive error, and the sharp worst conditional fibres. Classical finite-field descent, norm surjectivity and projective-space counting are not novelty claims. A bounded 2026-12-05 search for random commutative finite nonassociative algebra prescribed square map/minimal subalgebra, square-map random algebra and conditional Poisson invariant subspaces located adjacent finite-algebra work but no matching conditional result. This is not exhaustive novelty or independent review. The new theorem awaits nonauthor mathematical review and scoped priority disposition. No extra original count.
