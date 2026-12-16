# All-poset finite Bernstein product certificate and effective C2 padding

Agent 5, 2026-11-30. **Candidate analytic/combinatorial strengthening** of the all-poset sharp Stein comparison of Agent 22 (blob ea1bc08be0ff19a8be8f1fb5ce644ed6b59bd04b). The original Aires–Kahn window–variance conjecture is already internally verified. The unresolved discrete C2 coefficient conjecture is not assumed and is not claimed in its original unpadded form.

## 1. Statements

For a pointed n-element poset P,x use the notation of [Agent 22](sharp-all-poset-stein-agent22.md): T=F(x), H=ET, mu=E(R-L)/2, f density of T, A(t)=E[(T-L)/T|T=t], B(t)=E[(R-T)/(1-T)|T=t]. Put

    X=f*A, Y=f*B, Z=f*E[(T-L)(R-T)/(T(1-T))|T=t],
    J(t)=E[(T-H)1_(T>t)],
    G(t)=mu*t*(1-t)*f(t)-J(t).

Let B_d be the cone of polynomials with nonnegative coefficients in the unnormalized degree-d Bernstein basis t^i(1-t)^(d-i). These cones are nested by degree elevation and B_a*B_b is contained in B_(a+b).

**Theorem 1 (finite certificate).** For every P,x,

    X*Y-f*Z belongs to B_(2n-2),
    (X+Y)*G belongs to B_(3n).

The second membership is an exact finite weighted convolution inequality for the C2 deficits, not merely an inequality of polynomial values. The factors X,Y are strictly positive on (0,1). Moreover G is identically zero precisely in the no-cross-comparisons case; otherwise G(t)>0 for every 0<t<1.

**Theorem 2 (effective eventual C2).** There is an explicit universal bound: adjoining any integer k greater than

    2^(5n+1) * 3^n * n^3*(n+1)*(n+2)*(n!)^4

isolated elements to the original P makes **all** of the exact C2 inequalities hold in the enlarged pointed poset. In the no-cross-comparisons case no padding is necessary. This is a deliberately coarse exp(O(n log n)) bound; a much smaller computable instance-specific bound follows from the proof. The theorem does not assert C2 for the original P.

## 2. The finite coefficientwise correlation lemma

Let L be the ideal lattice of a finite poset I, w a positive log-supermodular weight, a an increasing function on L and b a decreasing function. For any ordered pair of ideals J,K, group pairs by C=J intersect K and D=J union K. In a fixed group, J=C+S and K=C+(V-S), where V=D-C and S is a union of connected components of the induced comparability graph on V. Indeed both S and its complement must be ideals of V; a comparison between them would violate one ideal condition. Conversely every such allocation yields valid J,K. The component allocations form a Boolean lattice.

The weight W(S)=w(C+S)w(C+(V-S)) on this lattice is log-supermodular (the first factor is log-supermodular, the second is its order-reversed counterpart) and complement-symmetric. Normalize W to a probability distribution. The differences h_a(S)=a(J)-a(K) and -h_b(S)=b(K)-b(J) are increasing and both have mean zero by symmetry. The ordinary finite FKG inequality on this Boolean lattice gives E[h_a*(-h_b)]>=0, **within each fixed meet/join group**. Similarly E[h_a*binom(|S|,r)]>=0 for every integer r>=0: the binomial coefficient is increasing in |S|, and Eh_a=0. All applications use positive log-supermodular weights, not rank-conditioned association (which need not hold).

For each cut ideal J of the incomparables I in P define

    w(J)=vol(O(D0 union J))*vol(O(U0 union (I-J)))/vol(O(P)),
    p_J(t)=w(J)*t^(d+|J|)*(1-t)^(u+m-|J|),

where D0,U0 are the strict predecessor/successor sets and d,u,m their respective sizes d=|D0|,u=|U0|,m=|I| (d+u+m=n-1). The established order-polytope fiber FKG proof in [Agent 1's accepted theorem](sharp-window-variance-agent1.md) gives log-supermodularity of w and monotonicity of the cut-relative gap means a_J (increasing) and b_J (decreasing). Conditional on a cut the rescaled prefix and suffix are independent uniform order-polytope points. Therefore

    f=sum_J p_J, X=sum_J a_J p_J, Y=sum_J b_J p_J,
    Z=sum_J a_J b_J p_J.

Expanding XY-fZ gives -1/2 times the sum over ordered pairs of (a_J-a_K)(b_J-b_K)p_J p_K. Within each meet/join group the monomial in t,1-t is common, and its coefficient is nonnegative by the preceding lemma. Thus XY-fZ belongs to B_(2n-2).

## 3. Coefficientwise integrated monotonicity

For 0<=s<=t<=1 define H_a(t,s)=X(t)f(s)-f(t)X(s). Group its pair expansion by the same meet C and join D. Write c=|C|, l=|D-C|. Extract the common factor

    t^(d+c)*s^(d+c)*(1-t)^(u+m-c-l)*(1-s)^(u+m-c-l).

The remaining sum in this group is

    sum_S W(S) h_a(S) [t*(1-s)]^|S| [s*(1-t)]^(l-|S|).

Since t*(1-s)=s*(1-t)+(t-s), its expansion has the form

    sum_(r=0..l) gamma_r [s*(1-t)]^(l-r)*(t-s)^r,
    gamma_r=sum_S W(S) h_a(S) binom(|S|,r) >=0.

Here gamma_0=0 by symmetry; all other signs follow from the correlation lemma. This is an exact certificate with no differentiation or limiting argument. The same assertion applies to -b, with H_(-b)(t,s)=f(t)Y(s)-Y(t)f(s).

For fixed t write A=A(t), B=B(t), p=Pr(T<=t), q=1-p, and define the four nonnegative deviations

    a_minus=E[T*(A-A(T))*1_(T<=t)],
    a_plus =E[T*(A(T)-A)*1_(T>t)],
    b_minus=E[(1-T)*(B(T)-B)*1_(T<=t)],
    b_plus =E[(1-T)*(B-B(T))*1_(T>t)].

For instance f(t)*a_minus=integral_0^t s*H_a(t,s) ds; f(t)*a_plus=integral_t^1 s*H_a(s,t) ds. The other two use H_(-b) and weight 1-s. In lower integrals set s=t*v; then 1-s=(1-t)+t*(1-v), t-s=t*(1-v), ds=t dv. In upper integrals set s=t+(1-t)*v, then 1-s=(1-t)*(1-v), s-t=(1-t)*v, ds=(1-t)dv. In either substitution each factor has nonnegative coefficients in t,1-t for every fixed 0<=v<=1. Before the weight and differential are included the terms have total degree 2(n-1)-r, with r>=1. After integrating the nonnegative v coefficients and elevating degree if needed, we obtain

    f*a_minus, f*a_plus, f*b_minus, f*b_plus all belong to B_(2n-1).

## 4. A sign-free exact decomposition of the Stein deficit

The conditional-uniform-window identities, already established in the earlier proofs, give

    K(t)=E[((T-L)-(R-T))*1_(T>t)] = t*(1-t)*Z,
    E[T*A(T)]=E[(1-T)*B(T)]=mu.

Let alpha=H*A-mu=a_minus-a_plus and beta=(1-H)*B-mu=b_plus-b_minus. The exact tail identity of Agent 22 can be rewritten without ANY case split on alpha,beta:

    K=(A+B)*J + a_minus*q + a_plus*p + b_minus*q + b_plus*p.

Indeed the correction in Agent 22 is a_plus+b_minus; expanding alpha*q+beta*p+a_plus+b_minus proves this formula. Also alpha*B+beta*A=A*B-mu*(A+B). Multiply the deficit identity by f to get the following exact polynomial decomposition:

    (X+Y)*G =
        t*(1-t)*(X*Y-f*Z)
        + (f*a_minus)*(q-t*(1-t)*Y)
        + (f*a_plus )*(p+t*(1-t)*Y)
        + (f*b_minus)*(q+t*(1-t)*X)
        + (f*b_plus )*(p-t*(1-t)*X).

It remains to establish coefficientwise signs of the brackets, not just pointwise signs.

Let pi_j be the probability of rank j of x in a uniform extension (1<=j<=n). Given rank j, let ell_j and r_j be the inclusive counts of legal x-insertion slots at/before j and at/after j, after deleting x. By conditional prefix/suffix order statistics,

    t*X=sum_j pi_j*E[ell_j|rank=j] B_(n,j)(t),
    (1-t)*Y=sum_j pi_j*E[r_j|rank=j] B_(n,j-1)(t),

where B_(n,j) is the normalized Bernstein basis. Meanwhile p has degree-n coefficient sum_(j<=k) pi_j at k, and q coefficient sum_(j>k) pi_j. On each fixed deletion extension the legal slots form an interval; the number of slots <=k dominates the inclusive left count at k (zero if k is illegal). Dually the number >k dominates the inclusive right count at k+1. Counting all deletion extensions and dividing by e(P) gives

    p-t*X in B_n, q-(1-t)*Y in B_n.

Consequently q-t*(1-t)*Y = q-(1-t)*Y+(1-t)^2*Y is in B_(n+1), and p-t*(1-t)*X=p-t*X+t^2*X is also in B_(n+1). The two plus-sign brackets plainly have the same membership. Every term on the right of the exact decomposition thus lies in B_(3n), by Sections 2–3 and degree elevation. This proves Theorem 1's main assertion. In fact the first term belongs to B_(2n); the degree 3n bound is needed only for the integrated deviations times brackets.

For strictness, if there is a D0-I comparison, a_I>a_empty. To see this directly, take independent uniform points of O(D0) and O(I), then condition on all D0-I comparisons. Before conditioning, V=max of D0 coordinates has the law of the maximum of d independent uniforms; the normalized D0 coordinates (divide by V) are independent of V, by radial scaling or order statistics. The conditional feasibility probability as a function of V is nonincreasing, tends to one as V tends to zero, and is strictly below one for every V>0 because some I coordinate must exceed a positive D0 coordinate. Its covariance with V is strictly negative, so the conditioning strictly decreases E V. This proves the asserted strict gap. In the group C=empty,D=I, the coefficient gamma_m in Section 3 is w(I)w(empty)*(a_I-a_empty)>0 (only S=I contributes); thus A(t)>A(s) for all interior s<t. The analogous argument for a U0-I comparison makes B strictly decreasing. If either comparison exists, the associated two deviations in Section 4 are strictly positive on the interior, as are their brackets (the plus bracket contains p or q; the minus bracket contains t^2 X or (1-t)^2 Y). Hence G(t)>0 everywhere inside. If no comparison exists, T is exactly Beta(d+1,u+1), mu=1/(d+u+2), and G=0.

## 5. Effective eventual C2

The rank-mixture derivation of [C2](one-sided-beta-convex-order-agent3.md) says that (n+1)*G has nonnegative degree-(n+1) Bernstein coefficients if and only if C2 holds. Adding isolated elements leaves the continuous order-polytope law, H, mu, f and G unchanged. Thus C2 in the enlarged poset is precisely positivity of the elevated coefficients of the same G.

We give an explicit bound without relying on an unknown positive minimum. Put E=e(P), M=n+1, T2=sum_L (# legal slots in L)^2, N_j=e(P,rank=j), A_k=E^2 sum_(j>k)(j-E rank)*pi_j, all integer (A_k is integer after expanding the mean). Set the integer power-basis polynomials

    P0=2*M*E^2*G
       =(T2-E)*n*t*(1-t)*sum_j N_j*B_(n-1,j-1)
         -2*sum_k A_k*B_(n,k),
    Q0=E*n!*(X+Y).

The latter has integer power coefficients because the normalized inclusive gap denominators are j and M-j, both divisors of n!. In the nonzero case, factor P0=t^r(1-t)^s P1 where r,s are its exact endpoint orders, and Q0=t^d(1-t)^u Q1 (the positive cut coefficients at the two extremes show these exact orders). By Theorem 1 the degree-3n unnormalized Bernstein coefficients of P0 Q0 are nonnegative **integers**: any integer power polynomial has integer coefficients in this unnormalized elevated basis by expanding 1=t+(1-t). The first and last nonzero coefficients are at least one. After factoring the endpoint powers, on t<=1/2 the first term is at least 2^(-3n) and on t>=1/2 the last term has the same bound. Hence P1 Q1>=2^(-3n) on [0,1].

Since each inclusive left count is at most j and right count at most M-j, the positive expression for X+Y shows

    max_(0<=t<=1) Q1 <= n*2^n*(n!)^2.

For example the sum of N_j times the maximum binomial coefficient is at most E*2^(n-1); after factoring endpoint powers all remaining powers of t,1-t are at most one. Thus P1 has minimum eta>=1/[n*2^(4n)*(n!)^2].

For a power polynomial h let ||h||_1 be the sum of absolute power coefficients. We have T2-E<=(n-1)E, |A_k|<=n E^2, E<=n!, and sum_j ||B_(l,j)||_1=3^l. It follows directly from the displayed expression that

    ||P0||_1 <= 2*n*(n+2)*(n!)^2*3^n,
    ||P1||_1 <= 2^(n+2)*n*(n+2)*(n!)^2*3^n.

The second bound follows by shifting for the t^r factor and using the truncated nonnegative series (1-t)^(-s), whose coefficient sum through degree at most n+1-s is at most 2^(n+1).

For any power polynomial P1=sum a_l t^l of degree h<=n+1, its normalized Bernstein coefficient at index i and degree N>=h is sum_l a_l binom(i,l)/binom(N,l). The ratio is a sampling-without-replacement success probability, differing from (i/N)^l by at most l(l-1)/(2N) by coupling to sampling with replacement (the chance of any repeated draw). Therefore the coefficient differs from P1(i/N) by at most ||P1||_1*n*(n+1)/(2N). All coefficients are strictly positive for

    N > ||P1||_1*n*(n+1)/(2*eta).

For padding by k isolates the degree after stripping endpoints is n+k+1-r-s>=k. The coarse universal threshold in Theorem 2 follows by the two bounds above. Multiplying back the endpoint powers introduces only zero coefficients outside the support, so proves C2 at every feasible rank of the padded poset. Instance-specific improvement: use the actual polynomial norms and first/last product coefficients, and a tighter bound on Q1, instead of the factorial worst-case bounds. No numerical minimization is necessary.

## 6. Evidence and remaining obligation

The proof is finite and symbolic, based on established order-polytope FKG and ordinary finite FKG on Boolean lattices. An independent implementation of legal-slot ideal DP and exact rational polynomial arithmetic is [bernstein-certificate-agent5.py](bernstein-certificate-agent5.py). Command `python3 bernstein-certificate-agent5.py --max-exhaustive 5 --random 15` passed 2,106 vertex cases (all naturally labeled posets through order five, plus seeded random orders 6–14). It checks coefficientwise covariance, all four integrated deviations, tail coefficients, the exact decomposition, degree-3n certificate and zero-case classification. There were no original C2 failures in those cases; that is only finite evidence, not a proof. No additional original-problem count, comprehensive novelty or external peer review is asserted.

The decisive remaining question is whether the positive product certificate can be deconvolved without any degree elevation, or whether a genuine C2 counterexample exists. In general positivity of the product of a positive-coefficient polynomial with another polynomial does not imply coefficientwise positivity of the latter, so this step cannot be silently assumed. Theorem 2 establishes a finite effective class and the product certificate provides exact structure for further attacks. Independent review requested.
