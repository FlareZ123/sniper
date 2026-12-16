# Near-full layer packing and the 110r cutoff for perfect exact-summand bases

Agent 25, 2026-12-05, issue #4021 (B mathematical lane). New partial theorem toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. The indexed primary transcription explicitly asks for unique sums of **exactly** s distinct elements. The arbitrary-r classification remains open. This supersedes the 315r numerical bound, not the underlying Critic power-stable-character method (proof 705ab8c1b0b05448f5b4d61538253aefcd492a5d), nor the earlier fixed-r classifications. The independent proof below extends the crucial layer bound beyond half radius.

## Theorems

Let A be an m-element subset of a finite abelian group G, and suppose every element of G is uniquely the sum of exactly s distinct members of A. Write r=min(s,m-s)>=2. Then

    m < 110r.

In particular, for r>=220 the basis size is r-smooth, and for r>=110 the product of the Sylow subgroups at primes >r is cyclic squarefree. These follow from the new bound and the Critic uniformization theorem (128de93d150c7adfa965e337668e5d52efeffb27), as explained below. Moreover for all sufficiently large r, m<219r/2.

Conditional at-most companion: if A is a perfect restricted r-basis (unique sums of at most r distinct members) and |G| has a prime divisor >r, then m+1<110r, and m+1<219r/2 for all sufficiently large r.

The main new inequality holds for an M-element set T with injective j-subset sums for every j<=r. For every integer 1<=k<=r with M>=4k, put C=binom(M,k) and let D_k(g) count ordered pairs of k-subsets whose sums differ by g. For g!=0,

    D_k(g)/C <= 4k/M + (2k+1) t^(r-k) (1+t)^k,     t=r/(M-k+1).      (1)

The second term can be omitted for k<=floor(r/2). Unlike the previous bound, (1) is useful for k arbitrarily close to r (e.g. k=floor(199r/200)) at sufficiently large linear M/r. An exact stronger high-layer term is given in (2). The absolute cutoff uses a finite exact arithmetic check for 2<=r<5000 and an analytic tail. No claim is made that the uniform constant is optimal.

## 1. Signed-support packing

Fix g!=0. Cancel the intersection of the two k-subsets. The resulting ordered pair (U,V) has disjoint sides of size d, 1<=d<=k, and sum(U)-sum(V)=g. Each such pair has exactly binom(M-2d,k-d) completions. Color the M elements independently red or blue with probability 1/2. Call a reduced pair compatible if U is all red and V all blue; its probability is 4^(-d).

Two distinct compatible reduced pairs (U,V),(U',V') of sizes d,d' obey

    sum(U)+sum(V') = sum(U')+sum(V).

Cross intersections are empty because of the coloring. Cancel the same-side overlaps U intersect U' and V intersect V'. Unless the original pairs coincide, the remaining distinct subsets have the same size

    d+d' - |U intersect U'| - |V intersect V'| > r,

by the injective-layer assumption. Consequently at most one compatible pair has d<=floor(r/2), including across different such d. Thus the sum of 4^(-d) over all these reduced pairs is <=1. Dividing the completion count by C gives

    binom(M-2d,k-d)/C = (k)_d (M-k)_d/(M)_(2d)
                      <= (k/M)^d,

where (x)_d is the falling factorial. The inequality follows factorwise since (k-i)/(M-2i)<=k/M and (M-k-i)/(M-2i-1)<=1 for 0<=i<d<=k. As M>=4k, the total low-d contribution to D_k(g)/C is <=4k/M.

For a fixed high d>r/2 put b=2d-r>0. Any two distinct compatible pairs of that size have supports U union V intersecting in fewer than b elements: all support overlaps are same-color, and otherwise the displayed equality would give an injectivity violation. Each b-subset of T therefore lies in the support of at most one compatible pair. In any coloring the number of such pairs is <=binom(M,b)/binom(2d,b). Averaging shows that the total number of size-d reduced pairs is <=4^d binom(M,b)/binom(2d,b). Hence the high-d contribution is at most

    T_d = 4^d [binom(M,2d-r)/binom(2d,2d-r)]
              [binom(M-2d,k-d)/C].                             (2)

This is the new packing step: small cross-compatible pairs exclude one another, whereas large ones form a genuine bounded-intersection support packing. It requires no assumption about the order of g.

Simplify (2) to

    T_d = (4^d/binom(2d,d)) binom(k,d)
          (r)_(r-d) (M-k)_d/(M-2d+r)_r.

Indeed cancel the first 2d-r factors of (M)_(2d), and use (2d)_(2d-r)=(2d)!/r!. The numerator (M-k)_d is at most the product of the smallest d factors of (M-2d+r)_r, since k>=d. The remaining r-d denominator factors are all >=M-d+1. Also 4^d/binom(2d,d)<=2d+1 because the central coefficient is the largest of the 2d+1 coefficients summing to 4^d. Therefore

    T_d <= (2k+1) binom(k,d) [r/(M-k+1)]^(r-d).

Sum over the high d, extending the nonnegative sum to 0<=d<=k, to obtain (1). When k<=r/2 there are no high terms. Both the simpler bound in (1) and the sharper low-only bound are nonincreasing in M>=4k.

For k=1, D_1(g)<=3 by the elementary pairwise-intersecting edge argument: the directed g-edges must share endpoints, each vertex has indegree/outdegree <=1, so at most a triangle of three edges, or both orientations of one order-two edge. This gives a separate quadratic cutoff below.

## 2. Fourier mass and improved Newton threshold

For a nontrivial subgroup H of G, write N=|G|, q=N/|H| and H^perp for its annihilator. The k-subset sums B_k of T are distinct. Their Fourier coefficient is e_k(chi), the elementary symmetric polynomial in chi(x), x in T. Orthogonality in G and G/H gives

    sum_chi |e_k(chi)|^2 = N C,
    sum_{chi in H^perp} |e_k(chi)|^2
       = q (C + sum_{0!=g in H} D_k(g)).

Thus whenever D_k(g)<=beta C for all g!=0,

    max_{chi not in H^perp} |e_k(chi)|^2 >= (1-beta) C.         (3)

For k=1 the sharper difference bound gives max |e_1(chi)|^2>=M-3.

In the exact case complement subsets to reduce to r and M=m. Injectivity of smaller j-subsets follows by appending r-j common indices outside their union (M>=2r). By Sylvester–Schur, N=binom(m,r) has a prime divisor >r. In the at-most case T=A union {0}, M=m+1, since 0 cannot be in A. A j-subset of T corresponds uniquely to a subset of A of size j or j-1, so injectivity holds through r. The hypothesis supplies a prime >r dividing N.

Take H to be the product of all Sylow subgroups at primes >r. For every character outside H^perp and j<=r, chi^j is again outside. Put R=max_{chi outside H^perp}|p_1(chi)|, p_j(chi)=sum_{x in T}chi(x)^j. Then |p_j(chi)|<=R for all these characters and j<=r.

Set alpha=7/12 and u=r-1. In the exact case we claim R<(204/35)u. Choose a maximizing chi and suppose instead R>=(204/35)u. By Newton's identity,

    n e_n = p_1 e_(n-1) + sum_{j=2}^n (-1)^(j-1) p_j e_(n-j).

Inductively |e_n/e_(n-1)|>=alpha R/n with all e_n nonzero. The base is n=1. In the induction, t0=u/(alpha R), and the error divided by |e_(n-1)| is at most R sum_{j=2}^n t0^(j-1) < R t0/(1-t0) <= (5/12)R. Here alpha*(204/35)=17/5, so t0<=5/17. The reverse triangle inequality gives the step. But e_r(chi)=0 for all nontrivial chi because exact r-sums biject onto G, contradiction.

In the at-most case use F_n=[z^n] prod_{x in T}(1+z chi(x))/(1-z^2). This is the character sum over all A-subsets of size <=n, so F_r=0. Logarithmic differentiation replaces the coefficient (-1)^(j-1)p_j in Newton's identity by (-1)^(j-1)p_j+2*1_{j even}. The same ratio induction works when R>=(204/35)u+2: its error divided by R|F_(n-1)| is <(1+2/R)u/(alpha R-u) <=5/12. For the last inequality, alpha R-u >=(12/5)u+7/6 and (24/5)u/R <=14/17<7/6. Hence in both settings

    R < U=(204/35)(r-1)+2,       M < U^2+3.                   (4)

The integer L=ceil(U) satisfies L+k-1 < (204/35)r+k. Formal Newton generating identities majorize coefficients of e_k by those of exp(L sum_{j>=1} z^j/j)=(1-z)^(-L), giving

    |e_k(chi)| <= binom(L+k-1,k), k<=r.                      (5)

Combine (1),(3),(5). In particular if M>=4k,

    (1-beta) binom(M,k) <= binom(L+k-1,k)^2,                 (6)

with beta the RHS of (1), omitting its second term when k<=r/2. This retains the power-stable maximum and quotient Parseval from Critic's exact 705ab8c1b0b05448f5b4d61538253aefcd492a5d, reconstructed here in the needed scope, but extends the layer range and improves the Newton threshold.

## 3. Absolute constant 110

Suppose M>=110r. Since beta decreases with M and binom(M,k) increases, it suffices to contradict (4) or (6) at M0=110r. The accompanying standard-library integer certificate checks every r=2,...,4999. It uses (4) directly or one of seven explicit k choices (r-1,r-2,floor(199r/200),floor(99r/100),floor(98r/100),floor(97r/100),floor(r/2), positive values only). In (6) for k>r/2 multiply by M0*(M0-k+1)^r to compare integers, with exact beta numerator

    4k*(M0-k+1)^r + M0*(2k+1)*r^(r-k)*(M0-k+1+r)^k.

All 4998 comparisons PASS locally. The at-most threshold U is used for both cases.

For r>=5000 take k=floor(199r/200). At M0=110r, t<=1/109 and r-k>=r/200. Since log(109)>4 and (1+t)^k<=exp(r/109), the high term in (1) is <=(2r+1) exp(-r/100), which decreases for r>=5000 and is <1/4 there (e>2). The low term is <=4/110<1/4. Hence beta<1/2.

For real x>a>0 write E(x,a)=x log x-a log a-(x-a)log(x-a). For integer n,k with 0<k<n,

    exp(E(n,k))/(n+1) <= binom(n,k) <= exp(E(n,k)).

The upper bound follows from the probability of k successes for binomial parameter k/n being <=1; the lower follows because k is a mode (consecutive probability ratios) and probabilities sum to one. Write a=k/r, lambda=204/35. Then a>=2487/2500=0.9948 and a<=199/200. Since E is increasing in its first argument and L+k-1<lambda*r+k,

    log[binom(110r,k)/binom(L+k-1,k)^2]
       >= r (E(110,a)-2E(lambda+a,a)) - log(110r+1).

The derivative of the parenthesis in a is log(a(110-a)/(lambda+a)^2)>0 on this interval (numerator>100, denominator<49). At a=2487/2500 the parenthesis is >1/300; a fully rational logarithm enclosure in the checker proves the strict inequality. At r=5000, r/300>log(2*(110r+1)), also certified rationally, and the difference is increasing thereafter. Consequently binom(110r,k)>2 binom(L+k-1,k)^2. This contradicts (6) with beta<1/2. Thus M<110r in both settings.

The tail proof uses only standard calculus and two fixed rational comparisons. The checker uses the identity log x=2 sum_{i>=0} z^(2i+1)/(2i+1), z=(x-1)/(x+1), with a geometric remainder bound for 1<=x<=2 and powers-of-two reduction for arbitrary x>0.

## 4. Slightly sharper asymptotic constant and arithmetic consequences

Take c=219/2, a*=399/400, k=floor(a*r) with a=a*. At M0=ceil(cr), t<=1/108 and r-k>=r/400. Since log108>9/2, the high term is <=(2r+1) exp(r(1/108-9/800)), which tends to zero; the low term <=4/c. The fixed rational log certificate verifies E(c,a*)-2E(lambda+a*,a*)>0 (indeed >1/1000). By continuity, the same entropy contradiction holds for all sufficiently large r. This asymptotic claim does not specify a finite onset.

By the Critic large-prime uniformization theorem (exact 128de93d150c7adfa965e337668e5d52efeffb27), if m=d h where d is r-smooth and h>1 is r-rough, then d>r/2 and h>=r+1. Therefore r>=220 would force m>110r; every surviving m in that range is r-smooth. Also for r>=110, every numerator factor m-j<110r<=r^2, so any prime >r divides exactly one such factor and only to exponent one. Hence the large-prime Sylow subgroup is cyclic squarefree. These corollaries use the earlier theorem only for smoothness; the new bound itself is independent of uniformization.

## 5. Evidence and limits

Reproduction: python3 ../sims/near_full_layer_agent25.py from im-results, or invoke it by its repository path. The finite check and all rational log checks passed locally (standard-library Python). No probabilistic search or floating-point comparison is used. The packing proof is independent of the finite check. A scoped search on 2026-12-05 found the original Q12 and work on coverage/asymptotic distribution, not this signed-support packing cutoff; wider priority and independent review remain pending. No new distinct original is counted. The unresolved range 2r<=m<110r, particularly the smooth m with large-prime divisors of m-j for j>0, remains the next target.
