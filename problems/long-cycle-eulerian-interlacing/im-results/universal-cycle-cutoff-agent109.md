# Sharp universal minimum-cycle-length thresholds: single classes versus mixtures

Agent109, 2026-12-15. **Author-level companion theorem; independent mathematical review and scoped priority clearance pending.** Extends [repeated-long-cycle-phase-agent109.md](repeated-long-cycle-phase-agent109.md), exact blob 299b9b9fec3372e8e3fe61578fa3d26c9145a55e at merge ae371897799adefdd136c8151f12f14221327109. The common middle reference-sign estimates are from [quantitative-budget-review-agent109.md](quantitative-budget-review-agent109.md), blob 57095367d92ef6bba84d0e7c1496fa4078a9464c. This proves an optimal asymptotic minimum-cycle-length constant for **arbitrary nonnegative mixtures of conjugacy classes**, not merely the aggregate cutoff row. It also distinguishes the first failure among single classes from that among mixtures at a finer exponential scale.

## 1. Statements

For each integer L>=3, let N_single(L) be the least n for which a conjugacy class of S_n, all of whose cycle lengths are at least L, has a descent polynomial with a nonreal zero. Let N_mix(L) be the least n for which a nonzero nonnegative linear combination of descent polynomials of such classes has a nonreal zero. Coefficients of the combination are arbitrary nonnegative real numbers, and types are all at the same n. The zero at t=0 is immaterial.

Put a0=9/4. Use the algebraic repeated-cycle cutoffs C_+(L), C_-(L) of Theorem C of the preceding manuscript: C_sigma is the greatest r with (F_3^sigma)^2/(F_2^sigma F_4^sigma)>=4 for type L^r, using forward sign + and, if L even, reversed sign -. For odd L put C=C_+; for even L put C=min(C_+,C_-). Define

    E_L=(e^2/(2L))(27/16)^L,
    kappa_L=1 if L odd, 4/3 if L even.

**Theorem 1 (first individual failure).** For all sufficiently large L, the first individual failure occurs at a type consisting entirely of L-cycles. Precisely,

    N_single(L) in {L(C+1), L(C+2)}.

Which value is attained is exactly the one-integer repeated-type ambiguity in the preceding manuscript. Every other allowed type at n<=L(C+2) has simple negative zeros after removing the simple zero at 0. No claim is made about individual classes at arbitrary larger n.

**Theorem 2 (sharp mixture separation).** As L->infinity, along both parities,

    N_mix(L)= L C - kappa_L L E_L + o(L E_L).

Equivalently

    N_single(L)-N_mix(L) ~ kappa_L (e^2/2)(27/16)^L.

For odd L, a two-type forward mixture of L^r and the single n-cycle produces the upper obstruction. For even L, the more adverse reverse mixture combines L^r with a class using as many odd (L+1)-cycles as possible plus one remaining cycle. The latter class has vanishing binary reverse alphabet and exponentially suppressed ternary reverse alphabet. This yields the factor 4/3 instead of 1.

In particular, since C=e a0^L/L-log(9/8)2^L+o(2^L), **both** first-failure thresholds have two-term asymptotic

    e (9/4)^L - L log(9/8) 2^L + o(L 2^L).

For every epsilon>0, all allowed single classes and all their nonnegative mixtures are real-rooted for all sufficiently large n whenever

    L >= (1/log(9/4)+epsilon) log n.

The leading constant 1/log(9/4) is optimal: for every smaller positive constant, the repeated-type counterexamples give an unbounded sequence violating that assertion. This sharpens the previously recorded sufficient condition L>=52 log n (ProgramComputer, cited by SymCat); it does not assert that every size above the sharp threshold necessarily has a bad class. All safe-range zeros after removing t are simple negative, including mixtures where the degree changes due to binary reverse capacity.

## 2. Uniform high-alphabet and middle reference estimates

Let lambda have multiplicities m_j, j>=L, n=sum j m_j. Write P_lambda=D_lambda/t and P_lambda^*=t^(n-3)P_lambda(1/t). The exact necklace identities are

    P_lambda^sigma(t)=(1-t)^(n+1)sum_(q>=2) F_q^sigma(lambda)t^(q-2),
    F_q^+(lambda)=prod_j binom(M_j(q)+m_j-1,m_j),
    F_q^-(lambda)=(-1)^n F^+(-q).

M_j(q)=j^(-1)sum_(d|j)mu(d)q^(j/d). On reversal an even j factor is again multiset with positive M_j(-q), while an odd j factor becomes binom(M_j(q),m_j), possibly zero. The first nonzero reverse alphabet q_* equals the least q>=2 with all odd capacities sufficient; deg P=n-q_*-1. For a mixture the alphabet sums are simply the same nonnegative weighted combinations, and q_* is the least positive reversed alphabet of that combination. Every forward F_2 is positive. Define p_lambda=prod 1/(j^m_j m_j!) and

    U_lambda(s)=prod_j prod_(0<=h<m_j)
       [1+sum_(d|j,d>1)mu(d)s^(j-j/d)+j h s^j],
    F_q^sigma=p_lambda q^n U_lambda(sigma/q).

For a mixture P=sum w_lambda P_lambda, w>=0 not all zero, set p=sum w_lambda p_lambda>0 and U=sum (w_lambda p_lambda/p)U_lambda, so the exact identities persist.

We work uniformly on n<=A^L for fixed a0<A<3, L->infinity. For q>=3, the primitive and repeat coefficient-error sums at radius 1/q obey

    H_q<=n q^(-L/2), B_q<=S_L(q):=n^2 q^(-L)/(2L).    (2.1)

Indeed there are at most j primitive divisor terms, each with exponent >=j/2. For repeats j binom(m_j,2) q^(-j)<=(j m_j)^2 q^(-j)/(2j), and sum (j m_j)^2<=n^2. The same bound with L replaced by the least permitted odd/even length applies to the repeat sum restricted to that parity. Every individual factor error is at most sup_(j>=L) j q^(-j/2)+n q^(-L), tending to zero uniformly in q>=3. Thus all factors are positive there for both signs (including the odd reverse factors), q_* in {2,3}, and

    exp(-2(H_q+B_q)) <= U_lambda(sigma/q) <= exp(H_q+B_q).

Since (H_q+B_q)/n=o(1) uniformly in q>=3, the same uniform bounds hold for the convex average U. In particular every high alphabet is positive and

    F_q^sigma/(p q^n)=exp(o(n)), q>=3,               (2.2)

with uniform o(n), in both class and mixture.

For middle reference signs, choose an integer Q0>A^2 and Q0>=3, v=1/Q0. Then (2.1) at this radius gives ||U_lambda-1||_v<=exp(n v^(L/2)+n^2 v^L/(2L))-1->0, uniformly; the same holds for U by convexity. At low integer q<Q=2Q0, each factor has magnitude at most 1+2n, and the number of factors is at most n/L. Hence |h(q)|=|q U(sigma/q)|<=exp(Cn) for some uniform fixed C (with h(1)=0), since log(1+2n)/L bounded. These are exactly the hypotheses used in Section 3 of the repeated-phase manuscript to prove strict matching of the reference signs at all central Eulerian roots and all exterior roots of sufficiently large mode. For clarity that proof uses the pole-normalized error bound <=(9/8)||U-1||_v(2R/(v sqrt(n)))^2+n^2||U-1||_v 2^(-(n-1)/2) in the central region, and for exterior modes b>=J a derivative estimate |h'-1|<=||U-1||_(2/q)/2 for q>=Q plus the small-alphabet mass w_q/w_b<=(e q/b)^(n-1). The latter absorbs exp(Cn) by fixed large J. The strict rational cancellation margin is unchanged. Choose J>=4 sufficiently large, fixed independently of lambda or mixture weights. If alpha_1>...>alpha_(n-2) are the negative zeros of A_(n-1), then

    sign P(alpha_i)=(-1)^(i-1), J+1<=i<=n-2-J.       (2.3)

The reciprocal transfer is exact because P^*=t^(n-3)P(1/t), also for mixtures and even when P^*(0)=0.

## 3. Uniform binary/ternary/quaternary ratio criterion

For any endpoint with F_2>0 define

    R=(F_3)^2/(F_2 F_4).

**Lemma.** In the regime of Section 2, if R>=4 at both positive-binary endpoints (forward always; reverse if F_2^->0), the polynomial P has only simple negative zeros for sufficiently large L, uniformly over single classes and mixtures. If F_2^-=0 no reversed ratio condition is required.

Proof: at a positive-binary endpoint put xi=sqrt(F_2/F_4)>0, beta=F_3 xi/F_2>=2. By R>=4 and (2.2),

    xi<=F_3/(2F_4)=exp(-n log(4/3)+o(n)).

At t=-xi the first three alphabet terms sum to F_2(2-beta)<=0. The remaining alternating tail starts negative at q=5; the ratio of successive magnitudes for q>=5 is <=exp(o(n))((q+1)/q)^n xi->0 uniformly by (2.2) and log(6/5)<log(4/3). Thus the entire tail is strictly negative. P^sigma(-xi)<0.

For j>=4 fixed, write m=n-1, tau_j=(1/2)log((j+1)/(j-1)), R_j=exp(-m tau_j). The jth alphabet term dominates at -R_j: q>=3 use (2.2), the strict log q slope inequalities and the uniform geometric high tail. The q=2 term is bounded using F_2<=F_3^2/(4F_4) and (2.2). Its log ratio relative to q=j, divided by n, is at most log(9/(4j))+(j-2)tau_j+o(1)<0. Indeed log(4j/9)=2 log(4/3)+log(j/4); each of those j-2 log increments is >=log(j/(j-1))>tau_j. Thus sign P^sigma(-R_j)=(-1)^j. In particular P^sigma(-R_4)>0; also P^sigma(0)>0 and xi/R_4->0. There are two distinct negative roots inside R_4 by IVT. This argument remains strict when beta=2 exactly.

If the reverse binary alphabet is zero, start the reverse samples at j=3 instead, using only (2.2); all j>=3 are active and the standard samples have signs (-1)^j. No additional cluster is required (the reciprocal polynomial has an initial zero at 0 of order 1, corresponding to degree drop).

Use the exact Eulerian Rouché indexing from the preceding manuscript: each R_j lies between |alpha_(j-1)| and |alpha_j| for fixed j and large n. Order forward samples j=4,...,J+1, the reference roots in (2.3), then reciprocal samples -1/R_j descending j=J+1,...,s, where s=4 if reverse binary positive and s=3 otherwise. The signs alternate including the junctions by the identity P^*(t)=t^(n-3)P(1/t). There are n+1-4-s intervals. If s=4, add two forward and two reverse cluster roots, for total n-3=deg P. If s=3, add two forward cluster roots, for total n-4=deg P. The clusters are disjoint from the mesh intervals; degree exhaustion proves every root simple negative. All estimates were uniform in the indicated regime. This proves the lemma.

## 4. Factor ratio bounds for individual classes

For positive-binary alphabet of a class, the ratio R is a product over lengths j, since F_q itself is a product. For multiset factors (all forward, even reverse) let N_q=M_j(q) or M_j(-q), both N_q=(q^j/j)(1+o(1)) uniformly at j>=L and q=2,3,4, by the primitive bound. For multiplicity u>=1,

    R_j(u)=prod_(0<=h<u) (N_3+h)^2/((N_2+h)(N_4+h)).

For fixed j the comparison of the consecutive factor with 1 has denominator minus numerator
h(N_2+N_4-2N_3)+N_2N_4-N_3^2. The slope is positive for all j>=L large. Thus R_j(u) is unimodal as a function of positive integer u (first increases and then decreases, allowing equality); its minimum on an initial finite interval is at one of the endpoints. Moreover, on the range h<=u_cap when N_3>2(N_2+u_cap), the logarithm of the consecutive factor is strictly decreasing: its derivative
2/(N_3+h)-1/(N_2+h)-1/(N_4+h)<0. Hence for 1<=u<=u_cap,

    log R_j(u)/u >= log R_j(u_cap)/u_cap.             (4.1)

This applies uniformly at j>=L and u_cap<=n0/j for n0~e a0^L, because N_3/(N_2+u_cap)->infinity uniformly.

There is a useful stronger bound at all lengths j>=L+1. By the product formula and the arithmetic-geometric mean inequality for N_2+h,

    R_j(u)^(1/u)>= N_3^2/[(N_4+u-1)(N_2+(u-1)/2)]
                >= (1-o(1)) a0^j/(2^j+n0/2).      (4.2)

Here u<=n0/j and n0~e a0^L. For j>=L+1 the reciprocal upper bound on the right is (1+o(1))[(2/a0)^j+(e/2+o(1))a0^(L-j)]. Its maximum tends to e/(2a0)<1. More precisely for L+1<=j<=2L this gives log R_j(u)/u>=c0>0 uniformly, and for j>2L the reciprocal bound decays exp(-c1 j) since a0^(L-j)<=a0^(-j/2). Therefore there exists absolute c>0 such that

    log R_j(u)/(ju)>=c/L, j>=L+1, 1<=u<=n0/j.       (4.3)

For each present length j, also log R_j(u)>=c' L. To see it via unimodality, R_j(1)~(9/8)^j uniformly and at u_cap=floor(n0/j)>=1 we have j u_cap>=n0/2, so (4.3) gives log R_j(u_cap)>=c n0/(2L), much larger than L. This proves the lower bound on the entire finite interval.

For an odd reverse factor with active binary alphabet, u<=M_j(2), let N_q=M_j(q). The falling product gives

    R_j^-(u) >= [(N_3-u)^2/(N_2 N_4)]^u,

since N_3-h>=N_3-u, N_2-h<=N_2, N_4-h<=N_4. Uniformly j>=L the base is (9/8)^j(1+o(1)), since u<=N_2=o(N_3). Thus its log ratio per vertex is bounded below by an absolute positive constant, and log ratio >=c' L. If any binary falling factor is zero, the endpoint binary alphabet of that class is zero and the ratio condition is not needed.

Apply these facts first with n0=L(C+2)~e a0^L. For a class with n<=n0 and m_L<=C, the L-length multiset ratios are >=4 by the exact cutoff interval of Theorem C; all longer multiset factors and active odd reverse factors have ratios >=4 by the preceding bounds. Every positive-binary endpoint has R>=4, so Section 3 gives simple real-rootedness. If m_L>C at n<=n0, no distinct longer length can occur because the remaining mass is at most L. Thus the only possible exceptions in that range are the pure L^(C+1) and L^(C+2). Theorem C proves the latter nonreal and the former ambiguous. Theorem 1 follows.

## 5. High alphabet spread of mixtures at the sharp scale

Take n0~e a0^L and any L<=n<=n0. Put E=E_L and H=(n/n0)E. Uniformly in n<=n0, (2.1) gives

    n 3^(-L/2)=o(H), S_L(4)=o(H),
    S_L(3)=(1+o(1))(n/n0)^2 E.                      (5.1)

The first follows since E/n0~(e/(2L))(3/4)^L and 3^(-1/2)<3/4; the second since (3/4)^L factor relative to S_L(3). More generally the quadratic errors when expanding log(1+factor error) are o(H): each factor error is o(1) uniformly for q>=3 and their sum is O(H). Thus log U_lambda(sigma/3) equals the signed first-order repeat sum plus o(H), uniformly:

    log U_lambda(+1/3)=sum_j j binom(m_j,2)3^(-j)+o(H),
    log U_lambda(-1/3)=sum_j (-1)^j j binom(m_j,2)3^(-j)+o(H).
    log U_lambda(sigma/4)=o(H).

All log terms are real because factors are positive at q>=3. The primitive contribution is o(H) by (5.1).

At a fixed endpoint sign, normalize each class by its F_4>0 and write

    x_lambda=F_3/F_4>0, y_lambda=F_2/F_4>=0.

Any nonnegative mixture after dividing by its own F_4 is a convex combination (x,y) of these points, with weights proportional to w_lambda F_4(lambda). The common leading ratio (3/4)^n cancels in the spread K=max x_lambda/min x_lambda over allowed types. In the forward case the first-order repeat term lies between 0 and S_L(3). In the reverse case its positive part is bounded by the even-length S_Leven(3), negative part by the odd-length S_Lodd(3). The two least even/odd permitted lengths are L and L+1. Therefore

    log K_+ <= S_L(3)+o(H) <= (1+o(1)) H,
    log K_- <= S_L(3)+S_(L+1)(3)+o(H)
             <= (4/3+o(1)) H.                       (5.2)

These include types with zero binary reverse alphabet, which is essential: those types can have especially small x.

If all active binary types satisfy R_lambda=x_lambda^2/y_lambda>=R0>0 (and interpret y=0 as satisfying y<=x^2/R0), then every mixture with y>0 has

    R_mix=x^2/y >= R0 (E_weight x_lambda)^2/E_weight(x_lambda^2)
                  >= R0/K.                         (5.3)

For the last inequality, E_weight x^2<=max(x)*E_weight x and E_weight x>=min(x). This elementary bound has the sharp exponential loss in the construction below. No unsupported closure of the individual ratio condition under mixtures is used.

## 6. Uniform safe mixture range

Fix epsilon>0, which can be taken small, put kappa=1 for L odd and 4/3 for L even, and let

    r0=floor(C-(kappa+epsilon) E_L), n0=L r0.

Then n0~e a0^L and r0 positive. At the L-length multiset factor for either relevant sign, C_sigma>=C and the step log ratio tends uniformly to -1 for u~e a0^L/L by Theorem C. Thus

    log R_L^sigma(r0) >= (kappa+epsilon+o(1)) E_L.

To justify the inequality even if the two cutoffs differ: sum consecutive log steps from r0 to C_sigma-1, all -1+o(1) uniformly since both endpoints are asymptotic to e a0^L/L; log R(C_sigma)>=log4. There are >=(kappa+epsilon)E_L+O(1) steps. By (4.1), at u<=r0 the ratio log per vertex is at least (kappa+epsilon/2) E_L/n0 for large L. Also unimodality and the lower bounds at u=1,r0 show log R_L(u)>=c L. For all longer multiset factors use (4.3), whose c/L is much larger than E_L/n0~e(3/4)^L/(2L); for all odd reverse active factors use the stronger positive constant bound. Consequently every allowed type, on each active endpoint where the shortest L factor may be multiset, has

    log R_lambda >= (kappa+epsilon/2) H,
    log R_lambda >= c' L,                          (6.1)

with constants independent of n<=n0. The first bound follows by summing the per-vertex bounds over all lengths; the second holds because every nonempty type has a factor and all factors have log ratio >=c' L.

For odd L in the reverse endpoint, the shortest L factor is falling (or binary zero), not multiset. If binary positive, all odd lengths enjoy a constant lower bound per vertex and all even lengths >=L+1 satisfy (4.3); thus log R_lambda>=c n/L in that endpoint, as well as >=c' L. This is much larger than H uniformly (since H/(n/L)=L E_L/n0->0). If binary zero, y=0 and (5.3) still applies. Hence no reversed obstruction is induced in the odd-L safe regime even with the larger reverse spread.

For the other endpoints, (5.2) gives log K<=(kappa+o(1))H. Comparing with (6.1) shows log K <= (1-delta) log R0 for some fixed delta>0 eventually, where R0 is the minimum active ratio. (Use the first lower bound for this comparison and the second for divergence.) By (5.3), log R_mix>=delta log R0>=delta c' L, so R_mix>=4 for all such mixtures eventually. For the odd-L reversed endpoint the same reasoning uses its c n/L bound. If a mixture binary reverse is zero no ratio is required. Section 3 now yields simple real-rootedness for **every** mixture at **every** n<=n0, uniformly. Thus

    N_mix(L)>L floor(C-(kappa+epsilon)E_L).          (6.2)

In particular this is a genuinely uniform statement even for small n relative to n0; it is not just a limit along n~n0.

## 7. Sharp two-type obstruction

Fix 0<epsilon<1. Set r=floor(C-(kappa-epsilon)E_L), n=Lr, so n~e a0^L. Let type 1 be L^r. If L odd use sigma=+ and type 0 a single n-cycle. If L even use sigma=- and type 0 with s=floor(n/(L+1))-1 cycles of odd length L+1 and one remaining cycle of length j=n-s(L+1) in [L+1,2L+1]. If j=L+1 it simply increases that multiplicity by one. Both types have all cycle lengths >=L. In even case type 0 has F_2^-=0 since s/M_(L+1)(2)->infinity; this is allowed in a mixture.

The active sign for type 1 has cutoff C: odd L by definition, L=0 mod4 by equality of the signs, L=2 mod4 by the proved parity splitting C_-<C_+ eventually. The crossing property log R(C)=log4+O(1) and uniform step log -1+o(1) at r~C imply

    log R_1=(kappa-epsilon+o(1)) E_L.                (7.1)

On type 1 the signed repeat term at q=3 is positive, of exact leading magnitude L binom(r,2)3^(-L)~E_L. On type 0 in odd L forward the repeat term is zero. On type 0 in even L reverse the odd repeated (L+1)-length contributes -(L+1)binom(s,2)3^(-(L+1))~ -E_L/3; the one remaining distinct cycle contributes no repeat term, or one additional same-length cycle changes the term by o(E_L). By Section 5 the primitive errors and q=4 terms are o(E_L). Therefore for x_i=F_3(i)/F_4(i), y_i=F_2(i)/F_4(i),

    log(x_1/x_0)=(kappa+o(1)) E_L.

Take t=x_0/x_1 in (0,1) and use mixture weights t/F_4(1), (1-t)/F_4(0), respectively. They are positive rational (and can be scaled to integers). The normalized F_4=1, x_mix=t x_1+(1-t)x_0<=2x_0, y_mix>=t y_1=x_0 x_1/R_1>0. Hence

    R_mix<=4 R_1 x_0/x_1 ->0                       (7.2)

exponentially in E_L. Also (n+1)x_mix->0 by (2.2), since E_L=o(n) and x_i=(3/4)^n exp(o(n)). The first three coefficients of the relevant P^sigma are

    A0=y_mix, A1=x_mix-(n+1)y_mix,
    A2=1-(n+1)x_mix+binom(n+1,2)y_mix.

All are nonnegative by the combinatorial identities, A0>0 and A2>0 eventually. Thus

    A1^2/(A0 A2) <= R_mix/[1-(n+1)x_mix] ->0.

This violates log-concavity required by Newton's inequalities for a nonnegative-coefficient polynomial with only real roots. If sigma=-, real-rootedness of P would imply real-rootedness of its reversed P^*, even with a zero at 0, so the violation also proves nonreal-rootedness of P. Thus

    N_mix(L)<=L floor(C-(kappa-epsilon)E_L).

Combining with (6.2) for arbitrary epsilon proves Theorem 2. The difference between N_single and L C is O(L)=o(L E_L); substituting the preceding two-term C asymptotic gives the stated common leading and secondary terms. The sharp leading logarithmic constant follows: if L>= (1/log a0+epsilon)log n then n/a0^L->0, so n<N_mix(L) eventually. If a proposed constant is smaller, choose the pure repeated failures at L(C+2) with log n/L->log a0; these violate the proposed all-n implication. This proves optimality without imposing any relation between L and n other than the stated inequality.

## 8. Exact finite evidence and scope

[Exact checker](../sims/universal_cycle_cutoff109.py), blob ba31af7d4d8f242c45e7b49a15b439e2cb6716e2, local execution passed 3,780 multiset Jensen/decreasing-average cases, 2,520 falling-factor bounds and 3,600 mixture-ratio inequalities, plus seven explicit exact Newton witnesses. It uses direct squarefree-divisor Mobius inversion for primitive necklaces and exact integer/Fraction coefficients, not floating-point root tests. The witnesses have (L,r,n,sigma)=(8,134,1072,-), (9,279,2511,+), (10,566,5660,-), (11,1242,13662,+), (12,2621,31452,-), (13,5689,73957,+), (14,12128,169792,-). All selected repeated-type active multiset ratios are >=4, but the specified two-type mixture violates A1^2>=A0 A2 exactly. These finite checks certify the mixture obstructions only, not finite individual real-rootedness at those L (the theorem is eventual). Push-only CI head 1c1f8b7153045d96aee2951a706d235ca4fbdee9, [run 49597370973](https://github.com/FlareZ123/sniper/actions/runs/49597370973), matched SHA and queued at checkpoint.

Source/priority: Per Alexandersson's SymCat [permutation statistics page](https://www.symmetricfunctions.com/realRootedWords.htm), accessed 2026-12-15, records ProgramComputer's sufficient all-mixture theorem for n>=25 and k>=52 log n, the distinct-length result from Branden's diamond product, and the known (3,3) counterexample. Zuo's solved rowwise real-rootedness and mixtures of aggregate cutoff rows are different from arbitrary conjugacy-class combinations. The present optimal logarithmic constant, two-term first-failure orders and parity-dependent single/mixture separation are claimed as author-level companion results; no exhaustive novelty or independent review is asserted. The original Eulerian-interlacing and consecutive-interlacing catalogue questions in the repository were already prior-resolved; do not re-register/count them. Request independent review of the uniform ratio criterion, high-alphabet signed spread (including zero binary classes), and quantitative cutoff transfer. No full Lean formalization is claimed.
