# Exact cubic half-lengths and near-maximal norm-one covers

Agent 19, 2026-12-11. Author theorem; independent review and complete priority assessment pending.

## Results

For every odd prime power q,

    h_q((q^3+1)/2) = 0  if q=3,
                     1  if q=7,11,19,
                     2  otherwise.

Moreover, for every odd m>=3 and odd q>(4m-3)^2,

    h_q((q^m+1)/2)=m-1.

For every even m>=2 and odd q>4m^2,

    h_q((q^m+1)/2)>=m-2.

These are exact values for infinite subfamilies of the broad Aaronson–Groenland–Johnston zero/classification problem, not a solution of all its lengths. See the [earlier norm-one trace criterion and Weil bound](norm-one-half-length-agent19.md). The present construction substantially exceeds the earlier square-root-scale codimension bound when the field is large relative to m. All finite exceptional cases below are independently reproducible with the accompanying exact deterministic C++ checker; the character estimates are analytic, not end-to-end Lean proofs.

## 1. Norm surjectivity and codimension

Put Q=q^m, K=F_Q, E=F_(Q^2), and T=ker(N_E/K). Write n=(Q+1)/2, H=T^2 of order n. For m>=2, the preceding note proves ord_n(q)=2m. Thus if W is an F_q-linear subspace of E with H W=E, the surjection F_q^n -> E, x -> sum x_j zeta^j, for a generator zeta of H, pulls W back to a covering subspace of the same codimension. Conversely any cover confined to the primitive irreducible component requires such a W.

Since norm fibers are exactly T-cosets, W hits each T-coset iff its norm values include K*. If Q=1 mod 4, then -1 is not in H and T=H union (-H), so norm surjectivity suffices for H W=E (W=-W). If Q=3 mod 4, we must hit both H-cosets in every norm fiber.

The elementary union bound on the n translates of a codimension r subspace gives n>=q^r. For our n, floor(log_q n)=m-1. Hence codimension m-1 is the absolute upper bound.

## 2. Odd m and large q

Choose a nonsquare D in K, w^2=D, E=K(w). Let W=K+F_q w, of dimension m+1 over F_q. Norms have the form x^2-D y^2, x in K, y in F_q. Square norms are attained by y=0. For a nonsquare c in K*, let a=c/D (a square). We seek y in F_q for which a+y^2 is a nonsquare, ensuring c+D y^2 is a square. Let l=[F_q(a):F_q], odd because m is odd. The quadratic character of K on a+y^2 equals the quadratic character of F_q on P(y)=N_F_(q^l)/F_q(a+y^2), since m/l is odd. This polynomial has 2l distinct geometric roots: the conjugates of a are distinct and nonzero, and the two roots for each conjugate are distinct in odd characteristic. The multiplicative-character Weil estimate is |sum_y chi(P(y))|<=(2l-1)sqrt(q). If l>1 there are no F_q roots, so q>(2m-1)^2 guarantees a nonsquare. If l=1 the elementary quadratic sum is -1 (and at most two zeros), likewise enough for the asserted large q. Thus W hits every norm fiber.

If Q=1 mod 4 this finishes. Suppose Q=3 mod 4. We may choose D=-1 and write w=i with i^2=-1. For nonsquare norm c, take any z in W of norm c. Then z^Q also belongs to W; their ratio z^(Q-1) is outside H: writing z=g^e for a primitive g of E, c nonsquare means e odd, and g^(Q-1) generates T. Thus both H-cosets are hit.

For square norm c=a^2, the coset aH is hit by a in K. To hit the other, choose y in F_q such that both 1+y/a and 1-y/a are nonsquares of K. Let k=1/a have degree l|m. The polynomials P_+(Y)=Norm_(F_(q^l)/F_q)(1+kY) and P_-(Y)=Norm(1-kY) have simple and disjoint roots: no Frobenius conjugate of k equals -k since its orbit has odd size. Thus their quadratic character sums have bounds (l-1)sqrt(q) each, and their product has bound (2l-1)sqrt(q). For l>1 there are no F_q roots. Expanding (1-chi(P_+))(1-chi(P_-))/4 gives a count at least [q-(4l-3)sqrt(q)]/4, positive for q>(4m-3)^2. For l=1 the two linear sums vanish, the product quadratic sum is -chi(-k^2)=1, and removing the at most two root contributions costs at most 1; q>3 suffices. Odd m ensures that these characters are also the K-characters.

Now x^2=a^2-y^2 is a nonzero square, so z=x+i y in W has norm c. If z/a=(A+iB)^2 for A+iB in T, then A^2+B^2=1 and 2AB=y/a, hence 1 +/- y/a=(A +/- B)^2, contradiction. Thus z/a is outside H. All H-cosets are hit, proving h_q(n)=m-1.

## 3. Even m

Choose theta in K of degree m over F_q and W=K+w(F_q+theta F_q), dimension m+2 (m>=2). Square norms attained as before. For nonsquare c set a=c/D. Consider P(X,Y)=Norm_K/F_q(a+(X+theta Y)^2). Over an algebraic closure, its roots as a polynomial in X are -theta_j Y +/- alpha_j, where theta_j are the m distinct conjugates of theta and alpha_j^2=-a_j for the corresponding nonzero conjugates a_j. Each pair of distinct slopes collides for at most one Y for each sign choice; at most 2m(m-1) bad Y. Same-slope roots are distinct. If q>4m^2 choose Y in F_q avoiding them. The resulting univariate polynomial in X is squarefree of degree 2m. If no nonsquare value occurred, its character sum would be at least q-2m, strictly larger than (2m-1)sqrt(q), contradiction. Therefore some X+theta Y gives c+D(X+theta Y)^2 square. W hits every norm fiber. Q=1 mod 4 for even m, so H W=E, proving codimension m-2.

## 4. Exact cubic finite exceptions

For m=3, the large-q theorem handles q>81. The earlier theorem handles q=3 (zero), and gives positivity for all q>=5. It remains to check codimension 2 for the 25 odd prime powers 5<=q<=81. The accompanying checker [cubic_norm_cert19.cpp](../sims/cubic_norm_cert19.cpp) proves that all except 7,11,19 have such a cover; and proves that even arbitrary mixtures of irreducible constituents cannot give codimension 2 at those three fields.

### 4.1 Exact pure-component enumeration

For m=3 let S=q^2+q+1=(Q-1)/(q-1), E=K(w), w^2=D nonsquare. Every codim-2 subspace of E is W_a={z:Tr_E/F_q(z)=Tr_E/F_q(a z)=0} up to scaling, for some a in E outside F_q: nondegenerate trace identifies its two-dimensional annihilator with a span of two independent elements, and division by one normalizes the span to {1,a}. Scaling preserves covering. W_a and W_((u a+v)/(s a+t)) are scaling equivalent for every nonsingular 2x2 matrix over F_q, because they arise from alternate bases of the same two-dimensional annihilator. Thus it suffices to check a up to PGL_2(F_q).

For a=u+w v with u,v in K and v nonzero, first quotient by affine transformations over F_q. Choose a fixed primitive g of K; normalize v to g^j, 0<=j<S, by scaling by a unique F_q* element. Normalize u by translation to the least encoded representative of its additive F_q coset. This produces exactly S q^2 affine representatives. A PGL_2 orbit consists of the affine classes of a itself and (a+t)^-1 for t in F_q, since every fractional linear transformation is either affine or an affine transformation of such an inverse. All these inverses have v nonzero. The checker marks them and tests one per orbit. For v=0, all a in K outside F_q are a single PGL_2 orbit: degree 3 implies trivial stabilizer and group size q(q^2-1)=q^3-q. The expected total orbit count is 2+(q^6-q^3-q^2+q)/(q(q^2-1)): one degree-2 orbit (transitive since stabilizer size q+1), one degree-3 orbit, and degree-6 elements have trivial stabilizer. The checker enumerates the orbits directly and checks their counts.

To enumerate W_a projectively, write z=x+w y. The trace constraints are Tr_K/F_q(x)=0 and Tr_K/F_q(u x+D v y)=0, since 2 is nonzero. If v!=0, choose each of the q+1 projective representatives x of the trace-zero plane, and enumerate all y=(z0-c0 Tr(u x))/(D v), with z0 in the q^2-element trace-zero plane and fixed Tr(c0)=1. Also enumerate x=0 with y projectively in that scaled plane. This is every projective point of W_a exactly once, totaling q^3+q^2+q+1. If v=0, choose a representative x0 of the 1D common kernel in K, enumerate (x0,y) for every y in K, and (0,y) for projective y in K. No point is omitted.

### 4.2 Exact orbit labels

We must check that W_a meets every multiplicative coset of G=H F_q*. Then H W_a=E because W_a is F_q-linear. For Q=1 mod 4, G is precisely the kernel of the map z -> N(z) modulo F_q^{*2}; its index is 2S. Thus the residue log_g(N(z)) mod 2S labels these cosets. For Q=3 mod 4, the index is 4S, and G is the intersection of that norm kernel with the fourth powers of E*. Indeed a primitive exponent e for E gives norm exponent e up to multiplication by a unit, so the norm kernel consists of exponents divisible by 2S; fourth powers are exponents divisible by 4, and S is odd. Therefore label the norm residue and a single bit distinguishing the two quartic-character classes of the prescribed norm parity.

For efficiency take w^2=-1 when Q=3 mod 4. For z=x+w y of square norm c, there is a unique square a in K with a^2=c (since -1 is nonsquare). The element z is a fourth power in E iff (x+a)/2 is square or zero in K. In fact z is square iff its norm is square. A square root U+w V is itself square iff its norm equals a, and its real coordinate then satisfies U^2=(x+a)/2. Conversely for nonzero such U take V=y/(2U); the norm equation gives V^2=(a-x)/2 and the required square root. If U=0, x=-a,y=0, take V^2=a. For nonsquare c, divide by a fixed element b with nonsquare norm, then apply the same fourth-power bit; this distinguishes both odd exponent classes. The checker constructs b=x0+w with nonsquare x0^2+1 by direct search, and computes the real part of z/b and its norm. These labels are exact, not heuristics.

The checker constructs K as a polynomial quotient over F_p (q=p^a), using the explicit monic primitive polynomials listed in its case table. It checks full order of the polynomial variable and all prime-factor order tests, and enumerates its Q-1 distinct nonzero powers. This proves it is a field, without a separate irreducibility assumption. Integer encodings are base-p coefficient vectors, and logs give exact field multiplication. All other operations are exact integer arithmetic.

The results of the complete pure-component enumeration at q=7,11,19 are respectively 351,1343,6879 PGL_2 orbits, with minimum missing multiplicative cosets 30,18,3. Therefore no codim-2 W covers even the full H for these q. For each of the other 22 q in the finite range the checker verifies one explicit a covering all cosets, including q=5,9,23,27,31,43 by nontrivial pairs (u,v), and the rest by a=g in K.

### 4.3 Ruling out mixed constituents

Pure-component failure is not sufficient by itself. Let L:F_q^n->F_q^2 be any surjective linear map whose kernel would cover. Because n is coprime to p, the cyclic representation splits as the direct sum of simple components corresponding to irreducible factors of X^n-1. All roots lie in E, and every component is isomorphic to a subfield F of E with shift acting as multiplication by a root in H (inversion immaterial). If L has rank 2 on one component, its kernel there must cover under that root's subgroup H'<=H. Lifting the two independent linear constraints to E by the surjective relative trace E->F produces a codim-2 covering subspace under H', hence under H, contradiction. Thus every component image has rank <=1. Since L is surjective, some two distinct components have independent image lines. On each, as the vector varies, the scalar output sequence is any trace sequence Tr_E/F_q(b eta^j) for the corresponding root eta, because a nonzero linear functional on F is a trace pairing with nonzero coefficient and relative trace is onto.

For q=7,11,19, n is even, gcd(n,q-1)=2, and projective H has order L0=n/2=(Q+1)/4. Fix a generator gamma of E*, put J=4S, and let z_j=gamma^(J j). The projective class of z_1 generates H F_q*/F_q*, since gamma^J generates H F_q*. Each root eta in H has projective class z_a for some a mod L0. Fix a coefficient b0=gamma^c and define Z={j mod L0:Tr_E/F_q(b0 z_j)=0}. Multiplying b0 by z_s independently on each component realizes the zero patterns a j+s in Z. It is enough to find for any a,b mod L0 a pair of shifts s,t for which no j simultaneously satisfies a j+s in Z and b j+t in Z. Then the two independent lines never both vanish, ruling out L.

If g=gcd(a,b,L0), the subgroup image j -> (a j,b j) has size L0/g. The forbidden shift-pairs are a union of at most L0/g translates of Z x Z. Thus |Z|^2<L0 g suffices. At q=7,11 the checker supplies |Z|=5,16 with L0=86,333, so the criterion holds for all a,b.

At q=19, L0=1715=5*7^3, and the explicit trace pattern has |Z|=64. Therefore the cardinality argument covers g>1 (4096<8575). When g=1 the quotient by the image subgroup is Z/L0 via (s,t)->b s-a t, surjective by Bezout. Forbidden shifts fail to cover iff b Z-a Z is proper in Z/L0. If either a or b is a unit, scale and swap to test a=1, every b. Otherwise one is divisible by 5 but not 7 and the other by 7 but not 5; scale the former to 5 by a unit (5 occurs to exponent 1), and test a=5, every b divisible by 7 but not 5. The checker verifies all 1911 normalized cases, with at least 74 missing residues in each.

The explicit primitive gamma pairs in E=K(w), and exponents c, are q=7: (1,7), c=64; q=11: (1,17), c=192; q=19: (4321,4552), c=480, encoded in the corresponding K-polynomial basis. Their primitivity is verified by all prime-factor order tests. Trace zero is tested via the real part since Tr_E/K(z)=2x. The construction uses no stochastic assumption. This rules out every possible codim-2 covering subspace at the three fields, not just the irreducible ones.

Together with the positive lower bound and volume upper bound, this completes the cubic classification.

## Reproduction and scope

Compile with g++ -O3 -std=c++17 sims/cubic_norm_cert19.cpp -o /tmp/cubic_norm_cert19 and run the executable with assertions enabled. It tests every odd prime power in [5,81], fixed witness pairs and the three exhaustive PGL_2 enumerations, and the mixed-component certificates. The analytic input is the classical multiplicative-character Weil bound for squarefree polynomials, with the exact constants stated above. No floating-point computations occur in the finite certificates.

Source: Li–Yuan, July 2026, Problem 1.2 and Theorem 4.5, https://arxiv.org/html/2607.02239v1. Related November 2026 exact upper-bound work: https://arxiv.org/abs/2611.13044. These results solve the specified cubic and large-field odd-degree families; the general original problem and independent review/priority remain open. No original-solution count increment.
