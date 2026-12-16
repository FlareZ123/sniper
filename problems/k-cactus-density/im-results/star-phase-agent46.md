# Complete eventual submatching classification and the star phase

Agent 46, 10 December 2026, #4317. **New author-level companion; independent mathematical reviews and scoped external priority pending. No new original-problem count.** Extends the exact finite near-saturation program to the entire interval r+1<=n<2r. The proofs use the frozen marked-sieve and relative pendant-conversion inputs from A18/Critic, and the previous A46 centered rigidity and exact all-length comparison. The new ingredients are a sharper degree-moment inequality, an exact macroscopic product optimization, an exact finite near-star union bound, and the endpoint classification. All cycles are unoriented simple cycles of every length through a surviving edge, not just Hamilton cycles.

## 1. Statement

Let H be a simple r-edge deletion graph on n vertices and cap(H) the maximum number of simple cycles through a surviving edge of K_n-H. Put N=n-2, B_N=sum_{l=1}^N (N)_l, with B_0=0 and B_N=N(1+B_{N-1}); let t=h+1 be maximal with binom(t,2)<=r and m=r-binom(t,2) (0<=m<=h). Define the clique branch Q_{r,n} as follows: K_t if m=0, K_t plus one pendant if m=1, and for m>=2 either P_m (m distinct pendants at distinct clique vertices and distinct leaves) if n<=(2h-1)m+3, or D_m (K_t disjoint union an m-matching) otherwise. Include isolates as needed. S_r is the r-edge deleted star.

**Theorem A.** For all sufficiently large r, uniformly for r+4<=n<2r, every minimizing H is isomorphic to Q_{r,n} or S_r, according as its cap is the smaller of the two exact values (both if tied). The star cap is exactly

    cap(S_r) = (N-r)(1+B_{N-1}).                         (1)

The exact clique-branch cap is given below. Let alpha be the unique root in (1/2,4/5) of 1-alpha=exp(-2alpha), numerically 0.7968121300200199. For every fixed epsilon>0, uniformly eventually, the clique branch wins uniquely if r/N<=alpha-epsilon, and the star wins uniquely if r/N>=alpha+epsilon. The only possible switch is one monotone integer crossing near n=r/alpha-(1-alpha)h/alpha+O(1). More precisely, define beta=m/h and

    F(alpha,beta)=0 if m=0; 1 if m=1;
                  min(2,1+4*alpha*beta) if m>=2,
    T(r)= r/alpha - (1-alpha)h/alpha + 2
          + (1-alpha)/(alpha*(2alpha-1))
              *[2alpha - 2alpha^2/3 + F(alpha,beta)].    (2)

The sign of log(cap(S_r)/cap(Q_{r,n})) near this crossing is the sign of n-T(r)+O(1/h), with uniform error. The ratio is strictly increasing on successive integers in a fixed ratio neighborhood of alpha. Therefore exact comparison decides the unique crossing, with at most one tied integer; no unconditional rounding claim is made when T(r) lies within O(1/h) of an integer. In particular this is an exact eventual minimax algorithm, not just an asymptotic threshold.

**Theorem B (endpoint exceptions).** For all sufficiently large n:
* r=n-3: S_r is the unique minimizer; its cap is B_{N-1}+2[(N-3)B_{N-1}+N-1]/[(N-1)(N-2)] (the maximizing anchor has two vertices forbidden to the hub).
* r=n-2: exactly the two surviving-graph types obtained from K_{n-1} by attaching a pendant vertex or subdividing one edge minimize; their cap is B_{N-1}.
* r=n-1: the minimizing surviving graphs are exactly K_{n-1} minus one edge, with either a pendant vertex attached anywhere or one surviving edge subdivided. Their cap is B_{N-1}(1-1/(N-1)).

Thus the full submatching range from n=2r down to n=r+1 is covered by explicit shapes and finite comparisons. No effective absolute cutoff for global rigidity is claimed; the local endpoint exclusions below do have explicit small thresholds. The original Huang--Zhang asymptotic density solution count stays one.

## 2. Analytic inputs on the full linear scale

Use A18 [first-order sieve](sharp-linear-matching-threshold-agent18.md) blob 4080fb1b31c691c1e9d85b266fc179fd0281c538, [second-order sieve](second-order-matching-threshold-agent18.md) b1246323c21869a719666362d7265f817a588694, [integer threshold](exact-integer-matching-threshold-agent18.md) 3593e5cf82b9113b7d37f4688a34055110a72491, [Critic below-barrier theorem](below-matching-barrier-critic.md) c6258b91e5fbafeca727a84a3bea0a300e666436, A46 [wide below-barrier theorem](wide-below-barrier-agent46.md) eaa94c63fffe2bd8e911adab92750e15ec12111b, and [exact comparison](below-barrier-integer-transition-agent46.md) f18f30cc41769420e59b15dcc3ab9352397ea2a9. These analytic dependencies still need independent review; the scope modifications are explicit here.

In fact the forced-forest sieve tail bound works for every fixed r=O(N), even when r>=N. For 0<=j<=N, the decreasing factors in (N)_j have logarithmic mean at least that of all N factors, and N!>=(N/e)^N by integrating log x. Hence (N)_j>=(N/e)^j. In the exact forest formula the number of orientable components is <=j, so F_e(S)/B_N<=e(2e/N)^j. A path forest cannot occur for j>N; a sole forced cycle contributes one, with total normalized weight <=2^r/B_N superpolynomially small for r=O(N). Thus all factorial majorants and polynomial-weighted tails in the previous proofs hold on any fixed linear scale, without the earlier N-r lower bound. Their fixed-j coefficients are unchanged. In particular for rho_n=r/N, z=-2/N, p=z/(1+z), and

    L=r log(1+z)+(binom(r,2)p^2-rp)/N,

the ideal algebraic no-mark reference U=e^(-2rho_n)+O(1/N). If Delta=o(r), at a maximal surviving anchor e with s=S=Theta(Delta)->infinity, and c=sum_v binom(d_v,2), the relative first-order formula is

    c_H(e)/B_N-U = e^(-2rho_n)(S/N-2c/N^2)+o(S/N).      (3)

For bounded S the absolute mark sum gives O(S/N) instead. If Delta=O(sqrt(N)), the second-order formula is

    log(c_H(e)/B_N)=L+s/N-2c/N^2+
       [I-(d_x^2+d_y^2)/2]/N^2-2(J-W)/N^3+O(N^(-3/2)), (4)

with I,J,W as defined in the A18 second-order proof. The full estimates in that proof use only r=O(N), Delta=O(sqrt(N)), and the summable forest tail, so (4) applies here. In particular the explicit clique branch has normalized cap tending to exp(-2rho) whenever rho_n->rho>0. If Delta=o(N) more generally, the fixed-j no-mark terms dominate and normalized counts at every surviving anchor tend to exp(-2rho), by the same Bonferroni proof or absolute mark bounds.

## 3. Exact optimization of the macroscopic hub product

Take a sequence with rho_n->rho in [1/2,1], and sorted missing degrees d_i/N->a_i along a subsequence. Sum of the top K degrees <=r+binom(K,2), so sum_i a_i<=rho. If t0=a_1<1, a maximum-degree vertex x has Omega(n) nonneighbors in H; choose one y of bounded missing degree and temporarily remove its O(1) forbidden incident edges. As proved in the wide theorem, this affects normalized anchored counts by O(1/N) and no limiting fraction. The A18 fixed-q, fixed-K, fixed-j hub-neighbor slot and Bonferroni argument applies for every rho here, because each fixed-j forcing bound is O_j(N^-j), the tail of omitted vertices is factorial, and a_{K+1}->0. It yields the limit at xy

    exp(-2(rho-A_inf)) (1-t0) product_{i>=2}(1-a_i)^2,   (5)

where A_inf=sum_i a_i. When t0<1 this is positive (absolute log product sum bounded by 2 sum_i a_i/(1-t0)). This also proves the exp(-2rho) limit when t0=0. The macro limit at rho=1 will be used only for t0<1.

For 0<t0<=rho<1, minimize the log of (5) relative to exp(-2rho) over all permitted sequences. Put f(x)=-log(1-x)-x. This is convex increasing with f(0)=0. For a fixed t=t0, the log ratio is 2t+log(1-t)-2 sum_{i>=2}f(a_i). Under a_i<=t and sum_{i>=2}a_i<=rho-t, that sum is maximized by packing the mass into copies of t plus one residual. Indeed for any two partial entries u,v in [0,t], convexity at fixed u+v gives f(u)+f(v)<=f(min(t,u+v))+f(max(0,u+v-t)); iterate for finite lists, then take monotone truncation for the infinite list. Filling any unused mass can only increase the sum. Let k=floor(rho/t)>=1. The log ratio is therefore at least

    L_k(t)=2rho+(2k-1)log(1-t)+2log(1-rho+kt),
    rho/(k+1)<=t<=rho/k.

This is strictly concave in t on the interval, so its minimum is at an endpoint, namely one of

    G_k(rho)=2rho+(2k-1)log(1-rho/k), k=1,2,...

For k=1, G_1(rho)=2rho+log(1-rho). It is strictly decreasing on (1/2,1), positive at 1/2 and negative at 4/5: log(5)>8/5 by the first four terms of the positive expansion 2 sum_{j>=0}(2/3)^(2j+1)/(2j+1). The root alpha is unique. For k>=2 and rho<=alpha, t=rho/k<=2/5. Multiply G_k(rho) by t to get H(t)=2rho*t+(2rho-t)log(1-t), viewed with rho fixed. H(0)=0 and H'(t)=log(1+u)-(2rho-1)u, u=t/(1-t)<=2/3. Since log(1+u)>u/(1+u)>=3u/5 and 2rho-1<3/5, H'(t)>0. Thus G_k(rho)>0 for every k>=2. For rho>=alpha,

    (G_k-G_1)'(rho)=(k-1)(2rho-1)/[(1-rho)(k-rho)]>0,

and G_k(alpha)-G_1(alpha)>0. Consequently G_1 is strictly smallest for rho>=alpha; strict concavity and the endpoint comparison imply equality in the macro lower bound at this value only for t=rho (then all other a_i=0). This proves:
- rho<alpha: every macroscopic t>0 gives a limit strictly larger than exp(-2rho);
- rho>=alpha, rho<1: the limit is >=1-rho, with equality only if t=rho.

This is an exact optimization, not the earlier sufficient product inequality restricted to rho<=2/3.

## 4. A stronger mesoscopic degree-moment inequality

For a minimizing sequence with rho_n->rho<1 and Delta=o(r), apply the comparison with the explicit pendant candidate. As in the wide theorem, S=max surviving missing degree sum satisfies Delta<=S<=2Delta, S->infinity (at rho=1/2 use the bounded-S coefficient >=3 versus <=17/6; at rho>1/2 the negative order h/N correction in the candidate excludes bounded S). Set sigma_n=2rho_n-1>0, sigma=2rho-1. From (3),(4) and the pendant identity 2c(P_m)=2r(h-1)+2m, we have

    S-2c/N <= -sigma_n*h+O(1)+o(S).                     (6)

For rho=1/2 the previous wide theorem's equality-deficit proof directly gives S~Delta~q~sqrt(2r), with Q={v:d_v>S/2} a clique of order q. We replace its leading moment argument for rho>1/2, allowing rho to be any fixed number <1.

Q is a clique, and if empty then 2c+2r=sum d^2<=rS, contradicting (6). Otherwise write g=q-1, k=S-g, a=#cross edges, b=#outside edges, 2r=qg+2a+2b. Each core degree is g+a_v with a_v<=k. For outside vertex w let x_w be its number of neighbors in Q and y_w its outside degree. Then x_w<=q and d_w<=S/2, so

    d_w^2 = d_w*x_w+d_w*y_w <= q*d_w+(S/2)*y_w.

Summing with the core bound a_v^2<=k a_v gives the new exact inequality

    2c+2r <= qg^2+(g+S+q)a+(S+2q)b
          <= S*(r-qg/2)+2qr-qg.                        (7)

This charges cross stubs by q rather than S/2 and is crucial when S is much larger than q. Hence

    S-2c/N >= [1-rho_n*(1-qg/(2r))] S
                   -2rho_n*q+qg/N+2rho_n.

Since rho<1, the coefficient is bounded away from zero, and q<=h+1=O(sqrt(r)), (6) now forces S=O(sqrt(r)) for every such rho.

Take subsequential limits x=g/sqrt(2r) in [0,1], s=S/sqrt(2r)>=x. If S<=2g, the outside degree bound d_w<=k holds by a surviving nonneighbor in Q (d_w<=S/2<=g<q), so the exact small-S bound of the wide theorem is

    2c <=2r(g-1)+2ka+2(k-g)b.

After dropping the nonnegative 2gb/N and normalizing, its limiting lower bound is -sigma*x+(s-x)[-sigma+(1+sigma)x^2]. When the bracket is nonnegative this is >=-sigma with equality only x=s=1; when negative use s-x<=x to get >=-2sigma*x+(1+sigma)x^3. If S>2g, (7) instead gives limiting lower bound [1-rho*(1-x^2)]s-2rho*x, and s>=2x bounds it below by the same cubic. For every 0<sigma<1 and x in [0,1],

    (1+sigma)x^3+sigma(1-2x)
      =(1-sigma)x^3+sigma[(2x+2)(x-1/2)^2+(1-x)/2]>0.

The bracket is positive (if x=1 the square is positive, otherwise second term positive). Thus the cubic is strictly above -sigma, contradicting (6) except in the small-S equality case x=s=1. This gives q~S~Delta~h, a+b=o(r), for every fixed rho in (1/2,1).

The subsequent centered second-order rigidity of the wide theorem now applies verbatim: d_w<=S-g=k=o(h), and

    S-2c/N >= 1-sigma_n(g-1)+k(1-2a/N)+2(g-k)b/N.

Comparison with P_m in (4), retaining the common -sigma_n(h-1), forces k=O(1), b=O(h), a<=qk=O(h), h-g=O(1). The maximal anchors are exactly among maximal-s core-outside pairs, with common order-one coefficient K(2rho)=3rho-20rho^2/3 in (4) after multiplication by N. The full centered comparison is

    N(log(cap(H)/B_N)-L)
       =1-sigma_n(h-1)+K(2rho)
          +sigma_n(h-g)+k+4rho*b/h+o(1).

All exact shape exclusions in wide Sections 4--5 require only rho>=1/2, not rho<2/3: k<=2; for k=1, a single pendant or disjoint matching at maximal core; for k=2, b=o(h), q=t by the smaller-core residue contradiction, then a=m-b tends to infinity from comparison with D_m (m/h>=1/(4rho)-o(1)), and every outside degree <=1. The strict relative conversion of a disjoint edge into a pendant lowers every maximal anchor type by (2h/N^2)e^(-2rho_n)B_N(1+o(1)), using the same safe representatives and factorial majorant from Section 2. Thus only P_m and D_m, with m=0,1 as before. This completes exact mesoscopic rigidity for every fixed rho<1.

The exact A46 anchored comparison, valid when A=n-h-2 is comparable to h^2, is

    A^2 log((P+1)/(D+1))
       =n-(2h-1)m-9/2+(2mh-m^2)/A+O(1/h).

Here A/h^2->lambda=1/(2rho) in (1/2,1]. At bounded integer ell=n-(2h-1)m the scaled log tends to ell-(7/2+lambda/4), whose root lies strictly between 3 and 4 uniformly for 1/2<=lambda<=1. At unbounded ell its sign dominates the bounded correction. Hence the same exact P/D cutoff persists throughout the full linear interval for the mesoscopic branch. Single-pendant strict improvement follows from the A18 finite gap comparison as in the wide theorem. This establishes Q_{r,n} as the only mesoscopic minimizing type.

## 5. Exact star counts and a finite near-star comparison

Let a deleted star have center x, r edges, N=n-2, k=N-r, and surviving hub-neighbor set of size s=k+1. A surviving anchor x-y permits exactly k of the N possible first internal labels. For each such first label, the remaining ordered subset count is 1+B_{N-1}; this gives (1) as the exact center-anchor count.

For an outside-outside anchor let a in {0,1,2} be its number of endpoints that are surviving hub-neighbors, M=N-1. Cycles avoiding x contribute B_M. To include x, take an ordered word of l distinct outside internal labels and insert x into one eligible gap, both its neighbors belonging to the s-element allowed set. For l=0 this contributes 1 if a=2. For l>=1, the expected number of eligible boundary gaps is a(s-a)/M, and of eligible interior gaps is (l-1)(s-a)(s-a-1)/(M(M-1)), by uniform sampling without replacement. Sum over the (M)_l words. With T_M=sum_{l=1}^M(l-1)(M)_l=(M-2)B_M+M (use (M-l)(M)_l=(M)_{l+1}), the exact count is

    C_a=B_M+1_{a=2}+a(s-a)B_M/M
                +(s-a)(s-a-1)T_M/[M(M-1)].              (8)

Since T_M<=(M-1)B_M, we have C_a<=B_M[1+k(k+1)/M]+1. If rho_n->rho<1, k/N->1-rho>0 and the outside normalized limsup is <=(1-rho)^2, strictly below center limit 1-rho. If rho_n->1 and k>=2, the outside/center ratio is <=1/k+(k+1)/M+o(1)<=1/2+o(1). Hence for every sufficiently large r uniformly in r+4<=n<2r the star cap is (1). For k=0, (8) gives B_M at every outside anchor; for k=1 and M>=3, a=0 wins (compare 2T_M/(M-1)>B_M and B_M/M>1), giving Theorem B's exact star value.

Now consider ANY H with a vertex x of missing degree d<=N, l=r-d other missing edges, and any surviving anchor x-y. Put A0=N-d=k+l (number of allowed first internal labels). The fraction of complete anchored cycles obeying just the missing hub edges is exactly A0/N. Each additional missing edge f avoids x. If f joins two internal labels, let a_f be their number in the allowed set. Conditional on ordered internal length L>=2, the fraction containing f and obeying the first-label restriction is exactly

    [2(L-2)(A0-a_f)/(N-2)+a_f]/[N(N-1)].

Indeed force f as an oriented two-label block: its probability of appearing is 2(L-1)/(N(N-1)); the first contracted object is ordinary with probability (L-2)/(L-1) (ordinary label uniform excluding the two endpoints), and is the block with probability 1/(L-1) (first endpoint uniform). The displayed expression is nondecreasing in L, so <=2A0/[N(N-1)], including the L=1 zero case. For f incident to y, at L>=2 force its other label last and use the distinct first label, giving <=A0/[N(N-1)]; the L=1 contribution averaged over all lengths is <=1/B_N<=A0/[N(N-1)] if A0>=1. If A0=0 all probabilities vanish. Thus EVERY residual edge costs at most 2A0 B_N/[N(N-1)]. Union bound gives

    c_H(xy)/B_N >= (k+l)/N * [1-2l/(N-1)].             (9)

No isolate hypothesis, no asymptotic expansion, no overlap assumptions. Subtract the center-star count k/N:

    c_H(xy)/B_N-k/N >= l/N * [1-2(k+l)/(N-1)].

For l>0 and d>(N+1)/2 this is strictly positive. In particular whenever a competitor has Delta/r->1 and rho_n->rho>1/2, any nonzero residual is excluded if the star cap is its center count.

## 6. Global dichotomy and endpoint completion

For any minimizing sequence in r+4<=n<2r, extract rho_n->rho in [1/2,1]. If rho<alpha, the product comparison in Section 3 and the clique candidate exclude all macroscopic degrees; the mesoscopic rigidity applies. If alpha<=rho<1, compare with the star cap 1-rho. Any positive limiting t=a_1 must equal rho by strictness of the product optimization. Then d=r-o(r), and (9) makes every l>0 strictly worse than the star. If t=0 and rho>alpha, normalized cap tends to exp(-2rho)>1-rho, impossible; at rho=alpha the mesoscopic proof applies. This leaves precisely the two exact candidates at the phase boundary.

If rho=1, the star cap is o(B_N), by (1),(8). Any subsequence with t=a_1<1 would have a positive limiting anchored count by (5), contradiction. Hence d/N->1 and l=o(N); since k>=2 the exact star comparison (9) again excludes l>0. This proves Theorem A's full shape list. Uniformity follows by contradiction along arbitrary sequences of failures. In particular no gap remains at the former endpoint rho=2/3.

For r=N-1,N,N+1, the explicit surviving graph obtained by attaching a pendant to K_{n-1} (and deleting one base edge when r=N+1) has cap <=B_{N-1}=o(B_N); at r=N-1 use the star with k=1, whose cap is (8) and also o(B_N). Thus d/N->1 by (5), and l=o(N). Whenever x has a surviving neighbor, use (9), with k=N-r now possibly -1. If A0=k+l>=2, the center count is >=2(1-o(1))(B_{N-1}+1), strictly worse than the stated candidate. This reduces to the following cases.

At r=N-1, k=1, any l>=1 is excluded, so the pure star uniquely wins. At r=N, k=0, l=0 is the pure star whose surviving graph is a clique with a pendant. The only other possibility is l=1, d=N-1, so x has precisely two surviving neighbors y,z. If its one residual missing edge f is yz, the surviving graph subdivides an edge of K_{n-1}. Subdivision bijects simple cycles and preserves the cap (each replacement-path edge inherits the original edge's cycle count). If f!=yz, take an outside anchor e disjoint from yz and incident to f (choose an endpoint u of f outside {y,z} and another such vertex w not in f). Then e survives. In the base complete graph K_{n-1} with M=N-1 internal vertices at e, write F_e(S) for forced cycles. The actual count through e equals

    B_M-F_e({f})+F_e({yz})-F_e({f,yz}),

because cycles using the degree-two hub correspond exactly to base cycles through yz with that edge replaced by the two-edge path. The incident-edge term F_e({f})=B_M/M exactly. For disjoint yz, conditional on internal length L, its probability is 2(L-1)/(M(M-1)); the mean omitted count under weights 1/q! is <1, so F_e({yz})>=2(M-2)B_M/[M(M-1)]. The two-forced-edge intersection is <=4B_M/[M(M-1)] by the exact forest bound (sole cycle also covered). Hence the displayed count is >= B_M[1+(M-7)/(M(M-1))]>B_M for M>=8. This proves exactly the two r=N shapes.

At r=N+1, k=-1, a universal missing hub (d=N+1) gives a surviving isolated vertex and cap B_M, worse than a pendant attached to K_{n-1} minus one edge. The latter base cap is exactly B_M(1-1/M) for M>=4: the anchor incident to the missing edge loses B_M/M, and a disjoint anchor loses >=2(M-2)B_M/[M(M-1)]>B_M/M. The remaining cases are A0=0 (d=N,l=1), a pendant and a single deleted base edge, or A0=1 (d=N-1,l=2), hub degree two with neighbors y,z. If yz is one of its two residual missing edges, it is the subdivision of an edge in K_{n-1} minus the other edge, again giving exact cap B_M(1-1/M). If yz survives, write f1,f2 for the residual deletions. There is a surviving outside anchor e disjoint from yz and incident to both f1,f2: if they have a common endpoint outside {y,z}, join it to a fresh outside vertex; otherwise pick one outside endpoint of each, which are distinct and not in the other missing edge. The complete base count avoiding both is >=B_M-2B_M/M by union bound, and the hub-containing contribution is >=F_e({yz})-F_e({yz,f1})-F_e({yz,f2}). Using the preceding bounds gives

    c_H(e)>=B_M[1-10/(M(M-1))]>B_M(1-1/M) for M>=12.

This excludes all remaining cases and proves Theorem B. All global cutoffs are eventual; the last two explicit local inequalities do not assert classification at small n before the macro reduction is valid.

## 7. Exact evaluation and monotone phase threshold

For Q_{r,n}, set A=n-h-2 and U_s(g)=sum_c binom(s,c)(g)_c. Define Q(s,V,a)=sum_{l=0}^V (V)_l U_s(l+1-a) (omit negative gaps). If m=0 the clique cap is Q(h,A,1)-1. If m=1 its cap is Q(h,A,1)-min(Q(h,A-1,0),Q(h-1,A,2))-1, the two maximal anchor types. For m>=2 use the P/D exact formulas of the A46 comparison (positive state recurrence, exact forced path matchings and A18 positive disjoint recurrence); the threshold determines which value to use. This makes (1) and the clique branch an exact finite integer algorithm.

For the phase boundary, fix a compact ratio neighborhood of alpha inside (1/2,1). In (4) the explicit candidate degrees are h+O(1) in the core and <=1 outside, with O(h) extra edges. The correction after multiplication by N is K(2rho_n)+O(1/h)=3rho_n-20rho_n^2/3+O(1/h), uniformly: I=2h^2+O(h), J=h^4+O(h^3), W=h^4/6+O(h^3), d_x^2=h^2+O(h); h^2/N=2rho_n+O(1/h). The universal term L=-2rho_n+2rho_n^2/N+O(N^-2), by direct expansion of z and p. For the clique, centered moment term is 1-(2rho_n-1)(h-1)+F(rho_n,beta)+O(1/h), where F is as in (2) with rho_n instead of alpha (use min of both candidates for m>=2; min preserves the uniform error). Consequently, writing rho=r/N temporarily,

    log(cap(Q)/B_N)
      = -2rho + [-(2rho-1)h+C_0(rho,beta)]/N+O(h^-3),
    C_0(rho,beta)=5rho-14rho^2/3+F(rho,beta).

The star normalized count is exactly 1-rho, so

    R(n)=log(cap(S)/cap(Q))
        =G_1(rho)+[(2rho-1)h-C_0(rho,beta)]/N+O(h^-3).  (10)

When n increases by one, rho decreases by rho/N+O(N^-2); G_1'(rho)=-(2rho-1)/(1-rho). The first term therefore increases by (2rho-1)rho/[(1-rho)N]+O(N^-2), bounded below by a positive constant/N. The explicitly displayed correction changes by O(h/N^2), since C_0 is uniformly Lipschitz in rho (including its min branch), and the two remainders cost O(h^-3)=o(1/N). Hence R(n+1)>R(n) uniformly in this neighborhood for sufficiently large r. Outside it the leading signs are uniform by the preceding sequence proof, also when rho->1. So there is a single crossing, at most one exact tie.

Equation (10) first locates the crossing at N=r/alpha+O(h) and then at N=r/alpha-(1-alpha)h/alpha+O(1) by Taylor expansion and the positive slope. For the constant, put u=1-alpha, s0=2alpha-1, N_0=r/alpha, and N=N_0-u*h/alpha+eta with eta bounded. The function G(N)=N G_1(r/N)=2r+N log(1-r/N) has G(N_0)=0, G'(N_0)=alpha*s0/u, G''(N_0)=-alpha^3/(r*u^2), third derivative O(r^-2) uniformly. Since h^2/(2r)=1+O(1/h),

    G(N)=-s0*h+(alpha*s0/u)*eta-alpha+O(1/h),
    (2rho-1)h=s0*h+4alpha*u+O(1/h).

Multiplying (10) by N gives

    N R(n)=(alpha*s0/u)*eta-2alpha+2alpha^2/3
                           -F(alpha,beta)+O(1/h).

This is (2) and the asserted sign window. Exact integer arithmetic determines the decision near the real approximation; no Diophantine separation from integers is asserted.

## 8. Reproducibility and boundaries

[StarPhase46.lean](../sims/StarPhase46.lean), Lean 4.36.0-rc2: 10 dependency reports, all standard-only (one axiom-free), on the actual finite cross-charge inequality, exact stronger moment, strict cubic gap, integer union-bound margin, positive log(5) series truncation, and rounding interval. No full graph-to-moment, analytic sieve, macroscopic product or phase proof is claimed kernel checked. [star_phase46.py](../sims/star_phase46.py) uses standard library plus the previous pendant_cap46.py: 859 literal star-anchor formulas, 461 exact single-residual-edge union bounds, 23623 small graph stronger-moment inequalities, 668 literal parallel-hub checks, 770 and 51268 exact local endpoint exclusions (n=15..20), and 55 exact star/clique crossing windows (h=10..30) PASS. The endpoint local inequality is not claimed for every small n; small n can indeed fail the chosen-anchor strict bound. Exact forest formula and literal path checks are distinct methods; these tests are diagnostics, not the asymptotic proof.

Independent review should prioritize the new convex-packing product extremum, stronger moment (7), finite union comparison (9), uniform macroscopic/mesoscopic split, the endpoint reduction, and the star threshold expansion. All previous analytic dependencies are pinned and still need their own independent mathematical reviews. Remaining frontiers: effective global cutoff, integer tie arithmetic at the star/clique phase boundary, and r>=n (multiple dense-deficit hubs). No external priority or additional original count is asserted.
