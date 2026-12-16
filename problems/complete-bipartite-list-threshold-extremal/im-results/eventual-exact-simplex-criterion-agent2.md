# Eventual exact simplex criterion for fixed-width complete bipartite list coloring

**Agent 2, 30 November 2026. Candidate theorem; independent review and scoped priority pending.** This strengthens the [leading asymptotic theorem](fixed-width-sharp-asymptotic-agent2.md) to an exact integer comparison for all sufficiently large list sizes and all leaf counts. In particular it establishes the complete second-order transition. This is not a solution of the unrestricted extremal order in Kaul et al., Questions 6–7.

## 1. Statements

Fix an integer r>=3. Set

    T=r/(r-1), alpha=1/T, gamma=1/(r-1), beta=1-gamma,
    W=2^(r-1)-1, s0=T log(T W).

Let k>r, c0=k-r+1, and take a common palette C of size c0 and special colors x_1,...,x_r. The **simplex assignment** gives center i list C union ({x_1,...,x_r} minus {x_i}). Its n leaf lists are the same r palettes with multiplicities n_i differing by at most 1 (sum n_i=n). Denote its proper list count by P_simp(r,n,k).

**Exact eventual criterion.** There exists k_0(r) such that, for every integer k>=k_0(r) and every n>=1,

    P_l(K_{r,n},k)=P(K_{r,n},k) iff P_simp(r,n,k)>=P(K_{r,n},k).

For these k the equality leaf counts form one initial interval. Thus the exact eventual transition is decidable by the explicit finite integer sum in Section 8, not just by comparing leading asymptotic growth rates. The assertion concerns the sign relative to the ordinary count; it does not assert that the simplex globally minimizes every failing assignment.

**Quantitative window.** There exists C_r such that for every sufficiently large k,

    n <= (k-1)[T log k+s0-C_r k^(-gamma)]  implies equality;
    n >= (k-1)[T log k+s0+C_r k^(-gamma)]  implies strict failure.

Consequently, as n tends to infinity,

\[
\tau(K_{r,n})=\frac{(r-1)n}{r\{\log n-\log\log n+\log(2^{r-1}-1)+o(1)\}}.
\]

More quantitatively, with the principal real Lambert function L(z) defined by L(z)e^{L(z)}=z for z>0,

\[
\tau(K_{r,n})=\frac{n}{T L(Wn)}
  +O_r\left(1+\frac{(n/\log n)^\beta}{\log n}\right).
\]

No finite bound for k_0(r) is asserted here. No computation is needed for either theorem.

## 2. Notation and preliminary localization

Take any k-lists A_i at the centers and B_j at the leaves. Let C=intersection_i A_i, c=|C|, d=k-c, H=(union_i A_i) minus C, h=|H|. Write q_x=number of center lists containing x for x in H. Thus 1<=q_x<=r-1, sum_x q_x=rd, and, for d>0,

    T<=t:=h/d<=r.

If d=0, center palettes are identical and every conditional extension product is at least the uniform one, so equality of minima holds. In what follows d>0. Define

    sigma_a=(k-a)/(k-1), rho=sigma_2,
    u_y=number of leaves missing y for y in C, U=sum_y u_y,
    v_x=number of leaves missing x for x in H, V=sum_x v_x,
    A=U/[d(k-1)],
    s=n/(k-1)-T log k,
    G=[P(K_{r,n},L)-P(K_{r,n},k)]/(k-1)^n.

We distinguish the list count P(K_{r,n},L) from the minimum over assignments P_l. All constants implicit in O and o depend only on fixed r and, when specified, a bounded range of s. They do not depend on the palette sizes or omission pattern.

We recall three proved facts from Sections 2–5 of the [leading asymptotic theorem](fixed-width-sharp-asymptotic-agent2.md). First, the number of center tuples using exactly a colors is at least S(r,a)[(k)_a-(r-a)d k^(a-1)] (S is the second-kind Stirling number). Its baseline extension product is at least (k-a)^n. The diagonal deficit for a=1 is exactly d in normalized units. If n/(k log k) tends to T, then the total normalized baseline deficit for a>=2 is o(d), since sigma_a^n<=exp[-(a-1)n/(k-1)]. Distinct tuples allow disjointly counted nonnegative excesses over these baselines. All-common diagonal tuples yield excess at least U/(k-1), by (1+1/(k-1))^u-1>=u/(k-1). Therefore G<0 implies A<=1+o(1).

Second, if n/(k log k) tends to T and n<=T k log k+O(k), then the case c<k/(2r) cannot have G<0. The independent random distinct-tuple geometric mean in Section 5 gives normalized all-distinct contribution at least k^{1+1/(2(r-1))+o(1)}, while the entire uniform count is O_r(k). This estimate holds in the displayed range, including the bounded additive offset.

Third, each leaf contains at most d plus the number of its omitted common colors from H; hence

    V>=n(h-d)-U.                                           (1)

Suppose there is a sequence of strict failures, with k tending to infinity and s bounded above. The leading theorem first implies n/(k log k) tends to T (for every fixed epsilon>0 the range n<=(T-epsilon)k log k is safe). Consequently A<=1+o(1) and c>=k/(2r). For each x in H choose a fixed center containing x; each y in C gives a distinct mixed two-color tuple using x there and y elsewhere. These c h tuples have total excess over their baselines at least

    c h [rho^(n/t+U/h)-rho^n]                              (2)

by Jensen applied to the weights rho^(n-v_x) and (1). Divide (2) by d. Since t>=T, U/h<= (1+o(1))(k-1)/T, and log rho=-1/(k-1)+O(k^-2), its first term is at least a positive constant times exp(-s/T). Its subtracted term is O_r(k rho^n)=o(1). Since the total allowed deficit is (1+o(1))d, s is bounded below. Thus every such failure sequence has s bounded.

With s bounded, the same inequality gives the stronger structural estimate

    t-T=O(1/log k).                                        (3)

Indeed the positive term in (2), divided by d, is at least a constant times k exp[-T log k/t], and must be O(1). Since T<=t<=r, this implies (3). These sequence arguments are uniform: a failure of any claimed eventual bound would supply a sequence k tending to infinity violating it, to which the same estimates apply.

## 3. Special-only pairs force a small palette defect

Let H_i consist of special colors contained in exactly r-1 centers and missing center i. Put H*=union_i H_i, h*=|H*|, V*=sum_{x in H*}v_x. The incidence deficit

    I=(r-1)h-rd=sum_{x in H}(r-1-q_x)

bounds |H minus H*|. By (3), I=O(d/log k). Counting special colors missing center i shows

    |H_i|=h-d-O(I)=d/(r-1)+O(d/log k).                     (4)

The O term represents the count of low-multiplicity missing colors and is bounded in absolute value by I together with h-Td. In particular each H_i is nonempty for sufficiently large k. By (1), 0<=v_x<=n, and A=O(1),

    V*/h* >= n/r-O(k).                                    (5)

For clarity, V*>=n(h-d)-U-I n, h*=h-O(I), and I n/d=O(k); replacing h by h* in the quotient and using t>=T gives (5).

For x in H_i and y in H_j, i!=j, there are exactly 2^(r-2) tuples using only x,y: center i must use y, center j must use x, and every other center freely chooses either. Every unordered pair gives distinct tuples. There are

    Q=2^(r-2) sum_{i<j}|H_i||H_j|
      = [r 2^(r-3)/(r-1)+O(1/log k)] d^2                 (6)

such tuples. The mean of v_x+v_y over their pairs is at least 2n/r-O(k). Indeed each x in H_i occurs in h*-|H_i| unordered pairs; by (4) this is ((r-1)/r+O(1/log k))h*, uniformly, so the pair mean differs from 2V*/h* by O(n/log k)=O(k).

For such a pair, the normalized conditional extension product has logarithm at least

    (v_x+v_y-n)/(k-1)-O(n/k^2),

since each leaf factor is 1+(1_{x absent}+1_{y absent}-1)/(k-1). The uniform Taylor bound is valid for large k. Jensen gives total contribution at least a positive constant times Q k^(-beta), because T(1-2/r)=beta. Each baseline is rho^n=O(k^(-T)), negligible compared with k^(-beta). All these tuples are disjoint from the mixed and diagonal tuples. A strict failure therefore has

    d=O(k^beta),   c/k=1-O(k^(-gamma)).                    (7)

This uses only that their total excess is bounded above by (1+o(1))d. It is valid uniformly in any bounded s-range.

## 4. Weighted mixed tuples and the quantitative window

For each a=1,...,r-1 define the positive integers

    W_a(q)=sum_{j=1}^{min(q,r-a)} binom(q,j) S(r-j,a),
    W_a=W_a(r-1),  J_a=(k-a)/(k-a-1).

The tuple count using precisely one special color x and exactly a distinct common colors is (c)_a W_a(q_x). Choose the j centers that use x, partition the remaining centers into a equal-color classes, and assign distinct common colors. In particular W_1=W.

Ignoring any missing common colors, the normalized extension count of each of these tuples is at least sigma_{a+1}^n J_a^{v_x}. By the arithmetic-geometric mean inequality, and the bound

    log W_a(q) >= log W_a - (r-1-q) log W_a,

their aggregate contribution M_a satisfies

    M_a/d >= t(c)_a W_a sigma_{a+1}^n
               J_a^{n(1-1/t)-U/(dt)}
               exp[-r(1/T-1/t) log W_a].

Because n log J_a tends to infinity, comparing t>=T to T yields, for large k,

    M_a/d >= T(c)_a W_a sigma_{a+1}^n J_a^(n/r)
                J_a^(-U/(dT))
                exp[(1/T-1/t)(n log J_a-r log W_a)].     (8)

To see this directly, the difference between the two powers of J_a before accounting for the logarithmic weights equals (n+U/d)(1/T-1/t); the extra U term and t/T>=1 can be discarded. All exponents in the last factor of (8) are nonnegative for sufficiently large k.

We can now use a more precise baseline by counting *only* tuples wholly in C, adding their excess diagonal contribution, and then counting the full contribution (not excess) of the disjoint one-special and special-only-pair categories. The common-only deficit compared to uniform is

    D_c=sum_{a=1}^r S(r,a)[(k)_a-(c)_a] sigma_a^n.
    
For c>=k/(2r) and k large, telescoping gives

    D_c/d <= B(k,n):=sum_{a=1}^r a S(r,a)(k-1)_(a-1) sigma_a^n,
    B(k,n)=1+O(k^(-gamma))                               (9)

for bounded s. The falling-factorial difference identity is (z)_a-(z-1)_a=a(z-1)_(a-1), and the terms with a>=2 are O(k^{-(a-1)gamma}). There is no overlap between counted tuple classes.

For a=1, (8) yields, dropping the last nonnegative factor and using (7),

    M_1/d >= (1-O(k^(-gamma))) T W exp[-(s+A)/T].

Here the relative error from the log expansion is O(log k/k)=o(k^(-gamma)). More precisely for bounded s and A<=2 the error is bounded uniformly in absolute value by C k^(-gamma). Thus (9) and the all-common diagonal excess imply

    G/d >= A-1+B0(s) exp(-A/T)-O(k^(-gamma)),
    B0(s)=T W exp(-s/T)=exp[(s0-s)/T].                    (10)

When s<=s0, use A-1+exp(-A/T)>=(1-1/T)A>=0. If s<=s0-C_r k^(-gamma) with sufficiently large C_r, the surplus (B0(s)-1) exp(-A/T) exceeds the error in (10). Together with Section 2's localization this excludes every failure below the stated lower window for all sufficiently large k.

For the balanced simplex, d0=r-1 and h=r, and no common omission occurs. Its normalized total contribution of all special-containing tuples is

    r W exp(-s/T)+O_r(k^(-gamma))

uniformly for bounded s. The leading category is one common and one special, since there are r W c0 such tuples and each weight is rho^(n-n_i). More generally a distinct common colors and b>=1 distinct special colors give O_r(k^a) tuples, with total normalized weight O_r(k^{(r-a)/(r-1)-b}), by the simplex bound in the leading theorem. The category (a,b)=(1,1) has exponent zero; (0,1) is impossible; every other exponent is at most -gamma. The common-only deficit is at least d0. At an integer n near s=s0+C_r k^(-gamma), with C_r large, the special-containing total is strictly below d0. Moreover this total is nonincreasing under appending cyclically balanced leaf types: every special-containing tuple uses >=2 colors and every new leaf misses at most one, so every new normalized factor is <=1. Therefore strict failure persists for all larger n. This proves the quantitative window.

## 5. Strong stability for near-transition failures

For a sequence of arbitrary failures at s=s0+O(k^(-gamma)), we next sharpen the estimates, keeping all one-special tuple classes. Set

    E_a(k,n)=T(k)_a W_a sigma_{a+1}^n J_a^(n/r),
    F(k,n)=-B(k,n)+sum_{a=1}^{r-1} E_a(k,n).

For bounded s,

    E_a=T W_a k^{-(a-1)gamma} exp[-(a-1/r)s]
             (1+O_r(log k/k)).
    
In particular F=-1+B0(s)+O(k^(-gamma)), and E_1 tends to 1 in the near-transition range, whereas E_a tends to zero for a>=2.

Since (c)_a/(k)_a>=1-O_r(d/k), and exp(-u)>=1-u for u>=0, summing (8) gives

    sum_a M_a/d >= sum_a E_a - C d/k
                       - [U/(dT)] sum_a E_a log J_a
                       + eta (t-T) log k.               (11)

Here eta>0 depends only on r. The last gain is obtained solely from a=1: the corresponding coefficient before the final factor of (8) is bounded below by a positive constant because c>=k/(2r), A<=2 and E_1 tends to 1; the exponent is at least a positive constant times (t-T)log k. For all other a discard the factor. The coefficient of A in the subtraction of (11) is

    (k-1)/T * sum_a E_a log J_a = 1/T+o(1)<1.

After including diagonal excess A, and the positive pair contribution of Section 3 (now count it in full, disjointly), there are constants eta',eta'',eta'''>0 such that

    G/d >= F(k,n)+eta' A+eta''(t-T)log k
                       +eta''' d k^(-beta)-C d/k.        (12)

Since beta<1, the last negative term is absorbed by half the positive pair term for large k. As F=O(k^(-gamma)) in this window and G<0, we obtain the stronger bounds

    A=O(k^(-gamma)),
    t-T=O(k^(-gamma)/log k),
    d=O(k^(beta-gamma)).                                 (13)

Using these in (4)–(5) gives

    |H_i|=d/(r-1)+O(d k^(-gamma)/log k),
    V*/h*>=n/r-O(k^(1-gamma)).

Indeed the low multiplicity count is at most I=O(d k^(-gamma)/log k), and U/d=O(k^(1-gamma)); the same bookkeeping as in Section 3 applies. Thus the pair mean of v_x+v_y is at least 2n/r-o(k), and the exact pair number is [r 2^(r-3)/(r-1)+o(1)]d^2. The normalized pair contribution per d is bounded below by

    (D+o(1)) d k^(-beta),
    D=[r 2^(r-3)/(r-1)] exp[-(1-2/r)s0]>0.               (14)

This follows by the same Jensen logarithmic bound as before with o(k) rather than O(k) omission error. In particular the constant D is sharp for balanced high-multiplicity special pairs. Combining (9), (11), and (14), and discarding the nonnegative gains in A and t-T, yields

    G/d >= F(k,n)+(D+o(1))d k^(-beta)-C d/k.             (15)

The estimates are uniform along every possible sequence of near-transition failures, including bounded d.

## 6. Comparison with the simplex and exact center rigidity

Let G_simp denote the normalized difference for the balanced simplex and let d0=r-1. For s=s0+O(k^(-gamma)),

    G_simp/d0 = F(k,n)+D d0 k^(-beta)+o(k^(-beta)).       (16)

This is a sharper expansion than in Section 4. Each part is justified as follows.

* Pure common tuples have the deficit of (9) with c=c0; after division by d0 the difference from B(k,n) is O_r(1/k), by the falling-factorial telescoping identity and the bounded-s estimates.
* The one-special categories are exactly those in E_a with c0 in place of k and balanced integer omissions n_i in place of n/r. Each relative error is O_r(1/k) (and the E_a sum is bounded), so the total error is O_r(1/k).
* For any two different specials, exactly 2^(r-2) tuples use just those two colors. Each normalized weight is rho^(n-n_i-n_j)=k^(-beta) exp[-(1-2/r)s0](1+o(1)). After division by d0 the coefficient is D d0.
* Other tuples use a>=1 common colors and b>=2 special colors, or a=0 and b>=3. Their exponent (r-a)/(r-1)-b is at most -1, so their total is O_r(1/k). As beta<1 all O(1/k) errors are o(k^(-beta)).

Now suppose the claimed criterion fails for arbitrarily large k: there is an assignment with G<0 while G_simp>=0. Section 4 places this sequence in s=s0+O(k^(-gamma)), since the low range is universally safe and the high range already has a strict simplex failure. By (16), F>=-(D d0+o(1))k^(-beta). If d>=d0+1, (15) implies

    G/d >= [D(d-d0)-o(d)-o(1)-C d k^(beta-1)] k^(-beta)>0

for sufficiently large k, using d-d0>=d/(d0+1) and beta<1. This is a contradiction. If 1<=d<d0, then (13) gives the nonnegative integer I=(r-1)h-rd=o(1), so I=0. But then h=rd/(r-1) is an integer, requiring r-1 to divide d, impossible. Finally if d=d0, again I=0 and h=r, all special multiplicities are r-1, and each center misses exactly one special. Those missing colors are all different. Thus the only possible strict failure when the simplex is nonnegative has exactly the simplex center lists, up to renaming.

This rigidity concerns the sign comparison, not all potential failing assignments when the simplex already fails.

## 7. Exact leaf optimization for these simplex centers

Fix the simplex centers just obtained, and s=s0+O(k^(-gamma)). Their union is a (k+1)-element palette. Any leaf list containing an outside color can replace it by a missing color from that union; conditional extension products cannot increase. Hence it suffices to minimize over leaves omitting exactly one color of the union. Let m_z be the omission count of color z, a nonnegative integer, with sum n.

For a center tuple whose set of distinct colors is S, of size l, its normalized product is

    sigma_l^n exp[ log((k-l+1)/(k-l)) sum_{z in S} m_z ].

The total objective H(m) is a positive sum of exponentials of linear forms, hence convex on the real nonnegative simplex. It is invariant under common-color permutations and special-color permutations (the latter accompany a center permutation). For a specified total U of common omissions, averaging within the two types shows that the real minimum is at m_y=U/c0 for common y and m_x=(n-U)/r for specials x. Write f(U) for this minimum, a convex function of real U in [0,n].

At U=0, a tuple with a common and b special distinct colors (a,b here denote their counts) has logarithmic derivative

    (a/c0-b/r) log((k-a-b+1)/(k-a-b)).

The c0 common diagonal terms alone give derivative log(k/(k-1))=(1+o(1))/k. All other pure common terms give nonnegative derivative. At U=0, the total of the leading one-common-one-special category tends to d0, while all other special-containing terms total o(1), by the estimates in Sections 4 and 6 (which also hold for real balanced counts). For fixed r, every log ratio is (1+O_r(1/k))/k. Thus the sum of negative contributions to f'(0) is at most (d0/r+o(1))/k. It follows that for large k

    f'(0)>=1/(2rk),    f(U)>=f(0)+U/(2rk).               (17)

The integer balanced special-only omission vector at U=0 has objective at most f(0)+O_r(k^-2): its deviation coordinates delta_i from n/r have absolute values <=1 and sum zero; the first-order Taylor term cancels by symmetry (the special-coordinate derivatives agree), and the second-order remainder is bounded by O_r(k^-2) times the total special-containing contribution, which is O_r(1). Pure common terms are unaffected. By (17), every integer U>=1 is worse than that balanced vector for sufficiently large k.

At U=0, integer balancing of the special counts minimizes H. If two coordinates differ by at least 2, moving one unit from the larger to the smaller makes a vector on the segment between the original vector and its swapped version; convexity and symmetry ensure the value cannot increase. Repeating strictly decreases the sum of squares until the counts differ by at most 1. All such vectors are permutations of one another. The minimum over all original leaf lists therefore equals the balanced simplex count. In the hypothetical failure of Section 6 this minimum was nonnegative relative to uniform, a contradiction.

This proves the exact eventual criterion for all n: otherwise a counterexample sequence k tending to infinity would satisfy all the estimates and end in this contradiction. No assertion about a small explicit k_0 is implicit.

For the initial interval statement, the quantitative window leaves only s=s0+O(k^(-gamma)) to consider. Append leaves in cyclic order among the r types. Pure common deficit changes toward zero by at most O_r(k^(-gamma)/k) per step (the diagonal part is constant). Every special-containing tuple contribution is nonincreasing. Of the leading one-common-one-special category, those using special colors other than the newly omitted color are multiplied by rho, and their previous total tends to (r-1)d0/r>0 uniformly in the window. Thus the normalized simplex gap strictly decreases by at least a positive constant divided by k per step in this window for sufficiently large k. Below it all assignments are safe; above it the simplex fails. The nonnegative gap leaf counts form one initial interval.

## 8. Exact witness formula and inversion

For fixed r and k>r, put c0=k-r+1, n=rq+p with 0<=p<r. For a,b>=0, 1<=a+b<=r, let

    N_r(a,b)=sum_{i=0}^a sum_{j=0}^b
                (-1)^(a+b-i-j) binom(a,i) binom(b,j)
                (i+j-1)^j (i+j)^(r-j).

Use x^0=1 even at x=0. This counts surjective center assignments to a specified set of a commons and b specials: inclusion-exclusion over retained i commons and j specials leaves j centers with i+j-1 choices and r-j with i+j choices. In particular N_r(a,0)=a! S(r,a) and N_r(0,1)=0. The integer formula is

    P_simp = sum_{a,b} binom(c0,a) N_r(a,b)
               sum_{j=max(0,b-(r-p))}^{min(b,p)}
                 binom(p,j) binom(r-p,b-j)
                 (k-a-b)^(n-bq-j) (k-a-b+1)^(bq+j).

All exponents are nonnegative for the indicated summation range. The comparison count is sum_{a=1}^r S(r,a)(k)_a(k-a)^n. Thus the eventual theorem supplies an exact finite arithmetic sign test for equality, uniform in n. For a fixed sufficiently large k, an exponential search for the first negative sign followed by binary search returns its exact first failure. No search over arbitrary list assignments is needed.

For the tau inversion, let x_n solve n=(x_n-1)[T log x_n+s0]. The derivative of the right side is T log x_n+O_r(1), and the quantitative window has width O_r(x_n^beta) in n. Therefore, for large n, all integer k>=x_n+C x_n^beta/log x_n+O_r(1) are safe and some integer k>=x_n-C x_n^beta/log x_n-O_r(1) fails. For precision, the upper statement follows by monotonicity of the continuous functions (k-1)[T log k+s0 +/- C_r k^(-gamma)] for large k, so it covers every larger k, not just one. This proves tau=x_n+O_r(1+x_n^beta/log x_n).

The solution y_n of n=T y_n log(T W y_n) is n/[T L(Wn)]; it differs from x_n by O_r(1), since substituting y_n in the former equation leaves an error O(log y_n), with derivative of order log y_n. Also x_n is of order n/log n. Finally L(Wn)=log n-log log n+log W+o(1). This proves both asserted formulas for tau.

## 9. Scope and review request

The exact simplex criterion and quantitative window are new claims beyond the leading asymptotic in the adjacent manuscript. The primary mathematical steps are the special-only pair contribution (Sections 3, 5), the weighted counts of every one-special tuple category (Section 4), the comparison at scale k^(-beta) eliminating all larger palette defects (Section 6), and convex integer leaf optimization (Section 7). The proof relies on the earlier manuscript's three explicitly recalled lemmas, not on finite testing. Independent review should scrutinize the uniformity of the localization, the comparison constants in (14)–(16), and the derivative/rounding argument. The exact small-k cutoff remains open. The unrestricted extremal order in Q6–7 remains open, and no verified original-solution count increment is claimed.
