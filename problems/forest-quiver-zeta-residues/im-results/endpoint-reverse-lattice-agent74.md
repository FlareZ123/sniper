# Reverse singleton endpoint ties: coarse-lattice exclusion and short-gap closure

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem for the weighted rank-two path in Lee--Maglione--Voll Conjecture 5.3. Uses [symmetric transfer](two-source-single-edge-outer-agent74.md), blob 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; [A53 hull theorem](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475; and the same weighted pruning and exact boundary reduction. Distinct from the previously completed R=1 opposite-singleton and P=1 reverse-singleton lanes. No original-count claim.

## Result

Let S=D<T in the four-run path minus^1 plus^P minus^Q plus^R, with P,Q,R>=2, arbitrary positive integer masses, q=p^f. Set a=a_1, b=b_1, v_j=b_j-b, g=v_2, v=v_R, A=A_P, B=B_Q, c=M-A-B>0. Put d=M/gcd(M,f), the reduced ramification degree. Then:

1. If all left inner cuts A_i and all right outer gaps v_j are multiples of a positive divisor delta of d satisfying 3M<=4f*delta, the tie is noncancelling. In particular delta=d always satisfies the mass requirement. This allows arbitrary right inner cuts, not necessarily aligned.
2. If all A_i are multiples of such a delta, right-gap alignment need not be assumed when v<M-B+b+g. Any zero would force it, hence is impossible.
3. For every prime-power field and arbitrary masses, the reverse singleton is noncancelling whenever v<A_1. In the only critical binary profile this condition forces consecutive gaps v_j=(j-1)g, A_1=R*g, M=f*g, and (if E>M) alignment of every A_i, so that part 1 applies.

The proofs do not restrict P,Q,R by an absolute bound. General reverse-singleton profiles with nonaligned cuts and v>=A_1 remain. Reflection applies to the opposite endpoint tie T=D<S with the singleton on its tied side.

## 1. Exact normalized expression and moments

We have S=sum A_i=a+b, T=sum B_k=S+E, and A_1>a, b>A since P>=2. Also b+v<B_1<=B, so E>2(b+v)-S=b-a+2v>2v, and S<M. Write x=q^(1/M), C_0=M-b, C_*=M-b-v>A, B_0=0, D_k=M-B_k+b for 0<=k<=Q, D_min=M-B+b=A+c+b. Set

    P_A=prod_i(1-x^A_i), Lnum=prod_i(1-x^(M+a-A_i)),
    R_j=F_R(x^(b+v_j))/F_R(x^b)
       =prod_(k=0..Q) (1-x^D_k)/(1-x^(D_k+v_j)),
    W'_j=prod_(h!=j)(1-x^(v_h-v_j))^(-1), s0=(-1)^P.

Divide the symmetric transfer by x^S(1-x^(2M))F_L(x^a)F_R(x^b), all nonzero. Its exact normalized expression is

    N = C -sum_j W'_j R_j [s0*Lnum/(P_A(1-x^(C_0-v_j)))
                           + x^v_j/(1-x^(S+v_j))],         (1)

where C is the full-right competitor of order E, with a unit leading coefficient. In detail C=R0/[x^S F_R(x^b)] times [U/(1-x^(2M))-1/(1-x^(M-a))], U=s0*x^S Lnum/P_A. Every series is integral; W'_1 has constant one, W'_2 has first term -x^g, all j>2 have order >g. R_1=1 exactly; R_j-1 begins at D_min for j>1.

The pure negative moment has the exact identity

    J_0=sum_j W'_j/(1-x^(C_0-v_j))
       =1+(-1)^(R-1)*x^K/prod_j(1-x^(C_0-v_j)),
    K=sum_j(C_0-v_j)=R*C_*+sum_j(v-v_j).                    (2)

Indeed with t_j=x^v_j,z=x^C_0, write the summand as t_j^R/[(t_j-z)prod_(h!=j)(t_j-t_h)] and divide t_j^R by t_j-z. Lagrange interpolation gives one for the leading monomial t_j^(R-1) and zero for the lower polynomial terms; the remainder is the partial fraction of 1/prod(z-t_j). In particular K>v because C_0>A+v and all other summands are positive.

Similarly the positive moment identity gives

    K_0=sum_j W'_j x^v_j/(1-x^(S+v_j))
       =x^(-S)[prod_j(1-x^(S+v_j))^(-1)-1]
       =sum_(n>=0) x^(n S) h_(n+1)(x^v_1,...,x^v_R),      (3)

with h_r the complete homogeneous polynomial. Its n=0 term is V=sum_j x^v_j. Equations (2),(3) are exact rational functions; all expansions are integral at x=0, valid in the p-adic embedding.

## 2. First nonaligned right outer gap

Let delta|d and suppose all A_i are delta-aligned. Thus S is aligned. The Lnum corrections have first degree M+a-A=B+c+a>S+v. By (2) J_0-1 begins beyond v. In (1), replacing R_j by one introduces no correction through v if v<D_min+g: the j=1 term is unchanged, and the remaining weights have order at least g. The competitor starts beyond 2v. Therefore through v the expression is exactly -s0/P_A-K_0. If e is the first nonaligned v_j, the n=0 term of (3) gives its unique coefficient -1; any n>=1 term containing that or a later nonaligned gap has order >e, and all other exponents are aligned. There is no lower exponent in its residue modulo delta.

For clarity the p-adic residue obstruction does not require f|M. Write alpha=f/gcd(M,f), so x^d=p^alpha and gcd(alpha,d)=1. In the normalized valuation nu(x)=1, monomial coefficients from distinct exponent residues modulo d have valuations in distinct classes after multiplying by alpha, because alpha e+d*v_p(c) is congruent to alpha e modulo d. Grouping a convergent integral series by full d-residues reduces each component to a p-adic scalar times x^r, and those components cannot cancel across residues. Since delta|d, a unique least unit exponent in a delta-residue also supplies one in its full d-residue. Thus the unit at e contradicts a zero. All gaps must align, proving the reduction in part 2.

## 3. Weighted residue charge for the remaining right inner cuts

Assume now all A_i,v_j aligned delta, with 3M<=4f*delta. In particular A>=2delta, b>A, and g>=delta. The aligned arm count gives delta*P<=A and delta*(R-1)<=v. Since M>A+b+v and b>delta, we get delta*(P+R)<M. If E<=M then T=S+E<2M and every B_k>b+v>A>=2delta gives delta*Q<M; the hull already excludes I=P+Q+R. Hence assume E>M.

Put tau=C_*-delta>0 and let r denote the residue of a modulo delta (not necessarily nonzero). We claim every D_k, k>=1, admits a nonnegative integer charge n with

    D_k == n*a (mod delta),    n*tau<=D_k.                (4)

The point of the cost tau is that one charge cannot be introduced without spending at least tau degrees. We will use the stronger padding by g for the first bad D_k.

Indeed M and S are aligned, so b=S-a implies C_0-v_j == a mod delta. Each has degree >=C_*=tau+delta. Each exponent in Lnum also has residue a, and its least degree M+a-A equals C_*+S+v-A>C_*+g. Thus assigning charge one to each such factor costs at most its degree, with a full g of spare degree on every nonconstant Lnum term. The pure J_0 term in (2) has leading correction of charge R at K; since sum(v-v_j)>=v>=g, we have K-R*tau=R*delta+sum(v-v_j)>g. Extra denominator factors in J_0 cost at most their degrees. Consequently every nonaligned monomial of -s0*Lnum*J_0/P_A (the pure part of (1)) admits a charge whose cost is at most its exponent minus g. The pure K_0 term is entirely aligned by (3). All W'_j and reciprocal P_A and S+v_j factors are supported on delta-multiples.

Suppose D_k is the smallest positive D_i not admitting (4). It is nonaligned. Separate the pure R_j=1 terms of (1), and expand the remaining R_j-1 terms. In those remaining terms j>=2 and the weight contributes at least g degrees. Every factor from an earlier D_i admits the charge (4); its numerator degree is D_i, denominator degree D_i+v_j, and both have the same residue. Products add charges and degrees. The geometric and Lnum factors also admit charge one at a cost <=degree as just proved. Thus every monomial involving only earlier D_i, at exponent e, admits a charge with cost <=e-g. The pure terms obey the same bound for any nonaligned exponent. None of these terms can have an exponent e<=D_k+g in the residue of D_k, for that would supply the missing charge in (4).

Since D_k<M-v, the exponent D_k+g is strictly below M and E. Later D_i (including D_0=M+b>M) cannot contribute there. The first possible term using D_k comes only from j=2, with W'_2 leading -x^g, the factor R_2 contributing -x^D_k, and the bracket's first summand having constant s0. Its coefficient in N is therefore -s0, a p-unit. No term containing D_k twice or together with another positive factor can attain that degree; the second bracket summand has positive degree v_2. The preceding argument excludes all earlier terms in its residue. By the residue obstruction in section 2, this is impossible at a zero. Thus every D_k admits (4). This proof controls arbitrary numbers of earlier factors by additive charge cost; it does not merely count a first isolated nonaligned cut.

## 4. Counting cuts using the charge budget

Every D_k<M, so (4) gives at most floor((M-1)/tau)+1 possible charges, hence at most that many B_k residue classes (B_k=M+b-D_k). In one such class with n_k cuts the strict interval b+v<B_k<=B gives

    n_k*delta <= B-b-v+delta-1
               = tau+2delta-A-c-1 < tau,

using A>=2delta, c>0. Therefore

    delta*Q < (floor((M-1)/tau)+1)*tau < 2M.

Together with delta*(P+R)<M this gives delta*I<3M<=4f*delta, hence I<4f. A53's rank-two hull theorem excludes cancellation at this internal count for every prime-power field, including its exceptional cases. This proves part 1 (and part 2 by section 2). The reduced d itself is eligible since M/d=gcd(M,f)<=f.

## 5. Unrestricted short-gap reverse singleton

Assume v<A_1. The low window of (1) through v is N=-s0-V+O(x^(v+1)): P_A has no correction before A_1, J and F corrections start beyond A, and E>2v. If P is odd, the constant cancels and the first gap coefficient -1 is a unit. If P is even, the constant -2 is a unit for odd p. Only binary P even remains; comparing the constant -2 and the first unit at g forces M=f*g and x^g=2 exactly. Every gap must then be v_j=(j-1)g by the exact positive carry induction: combine 2+x^g=x^(2g), and at each new gap a mismatch with the carried exponent would leave a unique least unit inside v. The remaining carry is x^(R*g). The first inner correction is -x^A_1, and all other corrections begin strictly above min(A_1,R*g): E>2v>=R*g, S>A>=A_1, C_*>A, Lnum starts beyond S+v. Hence A_1=R*g is necessary.

If E<=M, then S>=P*R*g, b=S-a>(P-1)R*g, and M>A+b>P*R*g. Thus P+R<=P*R<f. Also T<2M and B_1>b>A>=R*g>=2g imply Q<f. Hull contradiction. If E>M, the exact low window through A is N=-V-1/P_A+O(x^(A+1)) (all other corrections begin beyond A). Since V is g-aligned, the first nonaligned A_i would contribute a unique unit from 1/P_A in its residue: earlier factors use only aligned exponents, later factors have larger degrees. Thus all A_i align to g. Apply part 1 with delta=d=g and M=f*g, obtaining the contradiction. This proves the all-field statement without a mass or length bound.

## Scope correction and formal evidence

The earlier [short-fork extension](all-field-short-fork-extension-agent74.md), blob 970e37659c6931a650e29e1f0a0b933dfc5fd931, Theorem 3 stated the odd-characteristic S=D<T,P,Q>=2 conclusion for arbitrary outer arms. Its first-gap proof establishes that conclusion for L>=2, or even P, but overlooked the reverse-singleton L=1,R>=2, odd P and g=A_1: the reciprocal inner-cut coefficient +1 can cancel the first right outer-gap coefficient -1. For odd P,L=1 and g!=A_1 the first coefficient is a unit. The missing g=A_1 profiles are not declared closed by that old proof. The present theorem covers the short-gap and coarse-lattice portions of the reverse singleton; it does not resolve every nonaligned g=A_1 profile. This is a scope correction, not a counterexample to 5.3. Preserve the pinned historical blob and use the qualified statement in the live dossier.

[Lean scalar certificate](../sims/ForestReverseLattice74.lean), locally kernel-checked under Lean 4.36.0-rc2 b35cb10: ten named declarations, all standard-only axiom reports. Checks geometry, moment-charge padding, charge additivity, strict cut visibility, residue capacity, class count, short-competitor and aligned-arm budgets, final coarse-lattice hull, and low carry arithmetic. Exact transfer, rational moments, p-adic residue and combinatorial charge induction remain analytic proof premises. Independent review sought; no original-count increment.
