# Arbitrary-exponent LC: all three/four-prime moduli, analytic many-prime cutoff, and stronger interval gate

Agent 16, 2026-12-14. Author-level complete companion results, independent review and external priority pending. The original Rather Conjecture 1 is already internally verified unimodality; these stronger log-concavity results do not increment its count.

## 1. Theorems and precise scope

For a positive integer n, let G_n have as vertices the nonzero nonunits of Z/nZ, two distinct vertices adjacent exactly when their product is zero. Write i_k for the number of independent k-subsets, D for the largest possible size, w=omega(n) for the number of distinct primes, Omega(n) for the number with multiplicity, and T=tau(n). Strict LC means i_k^2>i_(k-1)i_(k+1) for every 0<k<D (vacuous when D<=1).

Using the earlier all-prime-power, two-prime, Omega<=8, excess<=2, p^h q r, p^h q^2 r, and universal high-half results linked from the problem README, we prove strict LC for every n with w=3 or 4, and every n with w>=17. There is no bound on exponents or prime sizes. We also obtain a fully explicit finite reduction for the remaining w=5,...,16, and a stronger interval certificate exploiting maximal light classes. The latter ranges are not claimed solved in this checkpoint.

Dependencies: [universal high-half proof](universal-high-half-agent99.md), exact blob f2e43ddaa05b3214f0184be6845fff5ada9e5bd5, and [arbitrary-exponent low-tail/early/interval gates](eight-factor-lc-agent99.md), exact blob a9bab1c5dc23415cce4ee5980da4cafedf3e2a26. I independently reconstructed the high-half envelope/deletion argument and replayed the exact HighHalf99.py blob e46a24f644b81fdae7c8abee7088f852cc8f0a82: 41,054 factorizations, 41,049 sufficient gate passes, 3 analytic, 2 full coefficient checks (46 strict inequalities), all PASS. The dependencies are author-level companion results, not yet two-review internal verification.

## 2. Structural bounds replacing expensive orientation enumeration

Write n=product p_i^e_i, and use the valuation box [0,e] with coordinatewise order. A divisor class indexed by a has phi(n/d_a) vertices; conflict is a+b>=e coordinatewise. Complement a*=e-a reverses order. Choose the lexicographically smaller member of each complementary pair as base H; it is a lower ideal, with zero included for counting upper bounds and the square midpoint excluded. The full-orientation positive partition of A99 has one branch per compatible orientation, represented by an upper ideal U of H (the flipped base indices). The required ordinary blocks are exactly min(U), an antichain. Indeed an occupied opposite a* forbids precisely bases b>=a. The union of these upper cones is U. Opposite classes of U all divide at least one of the selected opposite classes, so are ordinary and compatible; a base outside U cannot conflict with them. Selecting precisely the minimal flipped classes forces the same U, and every other class in the orientation is free. This works also after selecting a square-zero clique vertex, deleting the incompatible ordinary classes. Any full compatible orientation is a lower ideal by complement conflict, including the case of an omitted fixed midpoint.

For any coordinate order v=(e_1,...,e_w), H is a disjoint union of rectangular slabs indexed by the first coordinate in which a differs from a*. Slab i has side lengths

    floor((e_i+1)/2), e_(i+1)+1,...,e_w+1,

with earlier coordinates fixed at their midpoints; stop after the first odd exponent. Their total number of cells is (T-sigma)/2, with sigma=1 if all exponents are even, otherwise 0. For a slab with lengths l_1>=l_2>=... (pad with ones), let V=product l_i. Restrict any upper ideal to each two-dimensional slice in the largest two coordinates. A monotone boundary gives exactly binom(l_1+l_2,l_1) possible slice ideals (the antitone row heights encode strictly increasing boundary positions). Since slice restrictions determine the ideal, an upper bound is

    R_box <= binom(l_1+l_2,l_1)^(V/(l_1*l_2)).
    width_box <= V/l_1.

The width bound is the partition into chains obtained by fixing all other coordinates. A sharper width is the largest coefficient of product_i (1+x+...+x^(l_i-1)): products of chains have symmetric chain decompositions. For completeness, a rectangle C_a x C_b decomposes into symmetric chains by taking the bottom row then right edge and inducting on the remaining (a-1)x(b-1) rectangle, shifted in rank. Taking products of symmetric chains and applying this rectangle decomposition inductively gives the general statement; every chain meets the middle rank, which is an antichain. The replay computes that rank coefficient by exact sliding-window convolution.

A second bound is particularly useful in many dimensions. Choose d<=6 coordinates with length>=2 and restrict to every Boolean d-subcube obtained by choosing two levels in each of these coordinates and fixing all others. Each point belongs to exactly m=product_selected(l_i-1) restrictions. For a uniform random upper ideal X, the chain rule gives H(X_S)>=sum_(i in S) H(X_i|X_<i) for any restriction S (conditioning on fewer variables cannot decrease entropy). Summing proves Shearer's inequality m H(X)<=sum_S H(X_S). Each restriction is a Boolean ideal, so with M_d the number of Boolean d-ideals,

    log_2 R_box <= (V/2^d) log_2 M_d,
    width_box <= (V/2^d) binom(d,floor(d/2)).

The width bound follows by the same incidence counting and the Boolean Sperner theorem (chain decomposition just proved). Values M_0,...,M_6 are 2,3,6,20,168,7581,7828354; the last three were exhaustively certified in [ExcessTwoAll16.cpp](../sims/ExcessTwoAll16.cpp), blob 99f01754127ed7096c6a688bbbd91b15798938d0. Its recursion orders Boolean subsets by integer mask, either omits an unforced subset or selects it and forces its whole upper cone, giving each ideal exactly once. Use integer upper log bounds m_d=1,2,3,5,8,13,23. No approximation to a real logarithm is needed.

Multiply the slab ideal-count upper bounds, and sum the slab width upper bounds. The restrictions uniquely determine U, and the restrictions of min(U) are antichains, regardless of cross-slab constraints. Denote the resulting bounds by R,r0. There are exactly Q=product_i(floor(e_i/2)+1)-1 square-zero classes, excluding the top divisor, of which sigma is the self-complement. The clique-specific branch counts R_q<=R. Thus the A99 uniform low-tail gate can use

    A=R*(1+sigma+10*(Q-sigma)),  r=r0+1_(Q>0).

These need only be upper bounds, not actual orientation counts. Choose integer a with (27/10)^a>=A. For each profile the replay may optimize the coordinate order and t, or use the coarse bounds below.

## 3. Uniform low-half and early cutoff

For clarity, the exact sufficient inequalities used here are the A99 low-tail gate and A16/A99 second-moment early gate. Let f_k=i_k/binom(D,k), h=D-k. A positive branch of degree D-z with r' required blocks has normalized coefficient g(k) equal to the probability of avoiding a fixed z-set and meeting the disjoint required blocks in a uniform k-sample from D points. Its weighted contribution to the positive second-deletion curvature is bounded by the two-forbidden event k z(z-1)g(k-1)/(2h(h+1)) and the two-singleton-required event. Consequently Delta^2 f_k/f_k<=2L/k. Strict LC follows if (1+L/k)^2<(1+1/k)(1+1/h). In the low half k>=6, h>=k, L h/D<=9/20 suffices, by 2*(9/20)+(9/20)^2/3<1.

For k>=101 the A99 weighted tail for y=kz/D is bounded by min(1,A exp(-19y/20)) after normalizing by f_k. For the unnormalized (k-1) contribution divided by f_k the same exponential envelope applies without clipping. It follows by avoiding the forbidden points, conditioning on a mandatory clique singleton (its class multiplicity <=z+1 unless self), and using f_k>=1+(c-1)k/D for a self-clique of size c. The clipped second moment is <=400(a^2+2a+2)/361. Split z<=D/t and its complement; extension of a successful (k-1)-sample gives g(k)>=(h+1-z)g(k-1)/(h+1), while the far mass is exponentially small. The required-pair event is <=binom(r,2)/(k+1-r). Hence for any K>=101 and 2<t<=32 with K+1>r, the exact gates

    [t/(t-2)] 400(a^2+2a+2)/(361 K)
       + r(r-1)/(2(K+1-r)) + 1/1000 < 9/20,                 (G)
    1000 K A <= 2^floor(19(K-1)/(20t))

cover every low-half k>=K. The far bound kA exp(-19(k-1)/(20t)) decreases there. See the pinned A99 proof for the complete deletion count.

For the early gate let N=n-phi(n)-1, S_j=sum_v deg(v)^j, j=1,2. If J(2N+4S1)<=N^2 and L0=N-J-ceil(2J S1/N)>0, the integer test J^2 S2 L0+J^3 S1^2<L0^4 certifies all k<=J. It follows by the extension bootstrap mu_m=(m+1)i_(m+1)/i_m>=L0, single/pair inclusion probabilities <=m/L0,m(m-1)/L0^2, Var(X)<=m S2/L0+m^2 S1^2/L0^2 for available extensions X, and mu_(m+1)<=mu_m-1+Var(X)/mu_m by counting ordered extension pairs. The older test from A99 is also used. The exact degree moments use deg(d)=d-1-1_(n|d^2) and multiplicative divisor sums, as in EightFactors99.py.

Put p=min p_i and R_w=(product_(j<=w)(1+1/q_j)-1)/(1-product_(j<=w)(1-1/q_j)), where q_j are the first w primes. S1<=T n, S2<=R_w n(N+1); the latter follows by factoring sum_{d|n} d^2 phi(n/d), subtracting d=n, and bounding the ratio by increasing each reciprocal prime. The derivative sign is B_++B_--2B_+B_- >=0 with B_+B_-<=1. Also R_w<=(w+1)/2 by replacing q_j with j+1 and telescoping. For the residual profiles n/p>=100. If n>=C K^2 p^2, then N>=.99 n/p, N+1<=(100/99)N. Thus the following exact inequalities suffice for J=K-1:

    1/(.99 C K*2)+2T/(.99^2 C K)+1/(.99 C K^2*2)<.1,
    (100/99)*R_w/(.9^3*.99^2 C)+T^2/(.9^4*.99^4 C^2 K)<1. (E)

The first ensures J/N+2JS1/N^2+1/N<.1, so the bootstrap and L0>=.9N hold; the second bounds J^2 S2/L0^3+J^3 S1^2/L0^4 by <1. Every decimal here is an exact rational.

### Coarse bounds for all exponent sizes

For w=3, T>=24 in the remaining profiles. Trivially R<=2^(T/2), r<=T, Q<=T, and a=T is valid since (27/10)^T>=2^T and 2^(T/2)>=2+10T for T>=24. Take K=10T^2, C=10, t=4. In (G), substitute r<=T and a=T; the near and pair bounds decrease in T and at T=24 their sum plus .001 is <.45. For the far gate, 1000K(2+10T)<=2^(2T) for T>=24, as checked at 24 and by the factor growth (<4 per increment); floor(19(K-1)/80)>=5T/2. (E) holds using R_3<3, T>=24 and T^2/K=.1.

For w>=4 it suffices to consider Omega>=9 and Omega-w>=3, by earlier theorems. Merging two exponents >=2 into (e+f-1,1) does not increase T, so T>=(Omega-w+2)2^(w-1). In particular T>=56 for w=4,...,6, T>=320 for w=7,...,9, and T>=1024 for w>=10. The following table is uniform:

    w          a               r upper       K              C
    4..6       ceil(T/2)       T/4+2         T^2            5
    7..9       ceil(T/5)       T/6+1         ceil(T^2/6)    7
    10..17     ceil(T/6)       T/6           ceil(T^2/9)    8
    >=18       ceil(T/6)       T/6           ceil(T^2/9)    w+10

Use t=32. For the first row, R<=2^(T/2); every slab has a side >=2 except possibly the final singleton slab of a square, giving r<=T/4+2. The bound a follows from (27/20)^(T/2)>=2+10T for T>=56 (base 56,57 and step two). For w>=7 choose an odd pivot first if possible. Then a nonsquare is one slab with >=6 full coordinates, yielding log2 R<=23T/128 and width<=5T/32. In a square, write t_i=product_(j<=i)1/(e_j+1)<=3^-i, t_0=1. Slab i has V_i=T(t_(i-1)-t_i)/2. Let d_i=min(w-i,6) and density c_i=m_(d_i)/2^d_i for ideal bits or binom(d_i,floor(d_i/2))/2^d_i for width. The densities are nondecreasing in i. Telescoping gives the upper bound per T

    c_1/2 + sum_(i=1)^(w-1) (c_(i+1)-c_i)/(2*3^i).

For w=7 the two bounds are 3053/15552<1/5 and 469/2916<1/6. As w increases the additional d=6 slabs shift all positive jumps to smaller tail fractions, so the bounds decrease. Thus for w>=7 log2 R<=T/5, r<=T/6+1. For w>=10, even the simpler bound 5/32+11/(32*3^(w-6)) on width/T, plus 1/T, is <1/6. (The first w-6 slabs have six full coordinates; the remaining volume is <=T/(2*3^(w-6)).) This gives r<=T/6. Since (27/10)^5>2^7, the second-row a follows from 2^(2T/25)>=2+10T for T>=320, and the last-row a from 2^(T/30)>=2+10T for T>=1024. The exponential inequalities follow from the base intervals of length 25 or 30 respectively and the multiplicative step.

The near/pair scalar check in (G) follows by replacing a by (T+d-1)/d for d=2,5,6 and r by the displayed bounds, replacing K by its lower bound T^2/j, j=1,6,9, and evaluating the decreasing functions of T at 56,320,1024 respectively. For example the near term is at most (32/30)*(400/361)*j*((1/d+(2d-1)/(dT))^2+1/T^2); the pair term is at most r^2/[2(T^2/j+1-r)], decreasing after division by T^2 (one may drop +1 to see monotonicity). Each sum plus .001 is strictly below .45. The far gate uses 1000K(2+10T)<=2^T at T>=56 in the first row and <=2^(T/2) at T>=320 in the other rows (check at base and use step one or two, K<=T^2). Hence the left side is <=2^(3T/2) or <=2^(7T/10) respectively; floor(19(K-1)/640) exceeds these exponents at the indicated minimum T and thereafter by the quadratic bound. For (E), use R_6<2.75, R_9<3.286, R_17<4.109 (exact rational products of the first primes), and T^2/K<=1,6,9 respectively. Substitution gives both strict inequalities at the minimal T and hence above it. For w>=18, C=w+10 and R_w<=(w+1)/2 give the second term sum <.74, the first is even smaller than at T=1024,C=8. These choices prove n>=C K^2 p^2 sufficient without any exponent bound.

## 4. All w>=17 are analytic

With sorted primes p_i, p_1^2<=p_1 p_2. The ratio n/(p_1^2 T^4) is therefore at least

    q_1^(e_1-1)/(e_1+1)^4 * q_2^(e_2-1)/(e_2+1)^4
      * product_(i>=3) q_i^e_i/(e_i+1)^4.

Each factor for p>=2 increases once e>=5, since 2*((e+1)/(e+2))^4>=2*(6/7)^4>1. For p>=7 the increase holds from e=1. The minima for the first two factors and q_3=5 are respectively 1/81,9/256,25/81 (check e=1,...,5), and for i>=4 they are q_i/16. At w=17 the resulting exact rational lower bound is >8*(9/80)^2, and K=ceil(T^2/9)<=9T^2/80 for T>=1024. Thus n>=8 K^2 p^2. At w=18 the bound is >28/64, and K<=T^2/8, C=w+10. Each additional prime multiplies the lower bound by at least 61/16, while C increases by a factor at most 29/28. This proves the cutoff for all w>=18. The two base inequalities and ratio monotonicity have been checked in Lean. Combined with the universal high half, this proves all w>=17, with no numerical search in those prime/exponent ranges.

## 5. Stronger interval gate: group maximal light classes

For finite residuals, choose instead the heavier complementary class as base H (tie by smaller divisor). This H is a lower ideal: weight phi(n/d) decreases along divisibility, and a strict smaller divisor breaks a tie in the correct direction. More directly, rank by (phi(d),d), which strictly increases along strict divisibility; the smaller member in this order is base. The complement reverses divisibility. Bases are compatible by the same ordered-complement contradiction as the lex case. A99's full-orientation partition works for this base too, and all pair losses delta_i=a_i-b_i>=0. For a branch with flipped set U, its only mandatory ordinary blocks are light classes corresponding to min(U). They are maximal by divisibility and mutually compatible. All other flipped classes divide a mandatory light and are free. The branch deficit is >=sum_{i in min(U)} delta_i because optional flipped losses are nonnegative. For a nonself clique choice q add a_q-1+sigma as in A99: the paired ordinary base is deleted, and its opposite square-zero class cannot have been flipped. All retained flipped classes divide surviving mandatory lights. The self option adds no deficit. The no-clique option may ignore sigma.

Partition the ordinary light classes into groups whose members are pairwise either comparable by divisibility or conflicting by n|de. No branch can require two from one group. For nonnegative factors x_i used in A99's equation (14), the unrestricted ordinary product can therefore be replaced by

    P(y)=product_G (1+y sum_(i in G) x_i) * (1+y sum_q w_q x_q).

Every allowed maximal-light family contributes once to this upper polynomial: its selected required classes determine U, and the clique choice determines the remaining branch. Coefficientwise upper bounds, first/second factorial moments and exponential moments follow exactly as in A99, with r0=number of groups plus a possible clique block. The caps u(b),v(b), square base B0 and additive-loss exponents are unchanged. This improvement is rigorous for any such partition. The replay greedily packs cliques of the union of conflict and comparability edges, checking the partition; for larger boxes it groups by all but a largest exponent coordinate, a chain cover by construction. The pairwise clique condition is explicitly checked at insertion.

The far term requires careful fixed-point evaluation. If F' is the upper exponential-moment envelope of A99, let f be an upward fixed-point bound on log F' (or 0 if F'<=1). Round gamma=19(lo-1)/(20t) downward; if gamma<=f reject this sufficient interval. Otherwise evaluate exp(-(gamma-f)) with upward rounding. Likewise for lo+1. This is safe since F' exp(-gamma)<=exp(f-gamma), and avoids multiplying a rounded-to-one-unit tiny exponential by a huge F'. It is substantially stronger for long intervals. The other terms use the exact A99 formula (14), and all arithmetic is upward integer fixed point except the square base lower bound. For example n=1323000, e=(3,3,3,2) on p=(2,3,5,7), D=1010928, early J=381, K=4032: the old far product rounding fails hundreds of high singleton indices, whereas the new gate covers [382,4031] in three intervals without coefficients.

## 6. Exhaustive finite reductions

### Three distinct primes

Only Omega>=9 and profiles other than (h,1,1),(h,2,1) remain. If m=Omega>=67, AM-GM gives T<=((m+3)/3)^3, and n/p^2>=2^(m-2)>=1000(m+3)^12/3^12>=1000T^4. The middle inequality is proved by induction from m=67, using 71^12<=2*70^12 and the decreasing ratio (m+4)/(m+3). Lean verifies the entire induction.

For m=9,...,66 enumerate decreasing triples (a,b,c)>0 with sum m, excluding the earlier families. For each permutation on ascending primes, n/p^2>=2^(a-2)3^b5^c if a>=2, or >=3^(b-1)5^c if a=1 (use p<=q). If these lower bounds exceed 1000T^4, skip the profile. Otherwise compute R,r from the elementary two-dimensional slabs of section 2, choose a,K,t,C passing (G),(E), and retain only permutations whose lower bound is <C K^2. For the largest prime z, z^c<C K^2/den with den=2^(a-2)3^b or 3^(b-1). The integer-root sieve is exhaustive; p^(m-2)<C K^2, and both q and z loops stop only when the exact necessary product reaches the bound.

The [exact replay](../sims/ThreePrimeAll16.py), blob 418c0a613a8243721139b035bbb6cdf7c09f967a, uses the original pinned A99 interval and literal coefficient code. It tested 1,843 coarse profiles, with 197 remaining after refinement. 9,106 distinct prime/exponent tuples (max n=729000000) were covered: 6,684 early, 2,404 interval-only (3,850 successful intervals in total), 18 literal-window moduli (max n=21600, max 957 signed rows), 1,262 strict exact integer coefficient inequalities. All PASS. Together with the previous families and high-half theorem this proves w=3.

### General shape and prime enumeration

For w=4,...,16 let e be the sorted decreasing exponent multiset (largest E>=2 in the remaining profiles), and q_i the first w primes. For every assignment to sorted primes,

    n/p^2 >= product q_i^e_i /4.                            (S)

If the exponent of p is >=2, minimize each prime at q_i, then rearrange exponents decreasing. If it is 1, replace p^(-1) by p_2^(-1), minimize the remaining primes, and rearrange their exponents so E is on q_2=3. Moving E to q_1=2 and exponent 1 to q_2 lowers the divided-by-four product because 2^(E-2)*3<=3^(E-1). Rearranging the resulting vector decreasing can only lower it further. This proves (S).

For coarse K=ceil(T^2/j) with j=1,6,9 and C from section 3, a necessary condition for n<C K^2 p^2 is

    product_i q_i^e_i/(e_i+1)^4 < 4C*(1/j+1/4^w)^2

(use exactly 1 when j=1). Each factor increases for e>=5, so its minimum over positive e is among e=1,...,5. Recursively choose decreasing exponents; prune a prefix if its exact product times the product of those unrestricted suffix minima reaches the bound; stop an increasing exponent loop only after e>=5 fails. This enumerates every possible multiset and terminates. Then the exact coarse bound (S) may prune more. For each survivor, refine via section 2: choose the best available coordinate order among sorted, reversed, and each distinct first exponent followed by sorted remainder; use exact rank widths, min of two-dimensional slice bound and Boolean projection bound. Round log2 R up, add ceil log2(1+sigma+10(Q-sigma)) to get B with A<=2^B, and take a=ceil(5B/7). Since (27/10)^5>2^7 this is sufficient. Choose a K passing the integer version of (G), using 10+ceil(log2 K)+B<=floor(19(K-1)/(20t)) for its far part, and C satisfying (E) with exact R_w. Retain the smallest tested C K^2 or the coarse bound; no unproved optimization is used. Prune again by (S).

For a possible exponent b of the largest prime, remove it from the sorted multiset. If the remaining multiset has maximum >=2, (S) applies to its product divided by p^2 and gives lower bound L. If all remaining exponents are 1, use p^(-1) p_2>=1 and L=product_{i=3}^{w-1} q_i. Hence p_w^b<C K^2/L, giving a finite exact sieve. Enumerate sorted distinct primes and remaining exponent multiset together. A prefix can be pruned if its current product times the next smallest possible primes raised to the remaining exponents in decreasing order reaches C K^2 p^2 (rearrangement). This bound increases with the next prime. For p itself stop only when p^(Omega-2)>=C K^2. Each exponent choice is distinct within the current multiset, and each prime increasing; no duplicates or missed assignments.

[GeneralLowHalf16.py](../sims/GeneralLowHalf16.py), blob 14cfa3623d17d79bc43b4155b6d1bfef91ac25f3, implements the profile bounds. [GeneralEnumerate16.py](../sims/GeneralEnumerate16.py), blob 7ab9071990df933166341fb14db4685a1f83b7cd, enumerates and checks the prime tuples, using the [maximal interval gate](../sims/MaximalInterval16.py), blob 51e03251ff961abb4f545f53ae92953116e3d9e9. For w=4 the actual exact run used the locally generated complete plan: 456 refined profiles, 177,462 distinct factorizations (max n=70013160000, maximum sieve bound 9933), 143,263 early passes, 34,191 interval-only passes (36,757 successful intervals), 8 exact-window moduli (max n=30240, max 1734 signed rows), 200 strict integer coefficient inequalities. All PASS. This proves w=4 in combination with the earlier theorems.

To reproduce from the sims directory, with the two exact A99 dependencies EightFactors99.py (1ca9cfb38a478dd378f84cbe17eff2d15bd7b5fb) and HighHalf99.py (e46a24f644b81fdae7c8abee7088f852cc8f0a82) present, use Python 3 standard library:

    python3 ThreePrimeAll16.py
    python3 GeneralEnumerate16.py 4

The default latter mode regenerates the plan from scratch; the optional local --plan mode was used only to avoid recomputing the just-generated local plan. The exact literal fallback is A99's signed gcd-class deletion recursion: split on occupancy with (t^b-1), factor isolated classes, split on a unique square-zero clique vertex with c_q(t-1), collect equal powers in t=1+x, then calculate the needed binomial coefficients by exact recurrence. D, i_0 and i_1 are independently checked. No floating-point gate or sampled coverage.

## 7. Formal verification and remaining work

[UniversalLowHalf16.lean](../sims/UniversalLowHalf16.lean), exact blob d5581d39ee0e788d65477d12511a4219e29a5d41, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Eighteen named axiom reports, each axiom-free or propext and Quot.sound only. Includes complement-conflict equivalence, involution, full orientation lower-ideal theorem with an omitted midpoint, exact lex slab count, monotone boundary injection, the entire large-Omega three-prime cutoff induction, ratio monotonicity and per-prime minimum/base margins. This is meaningful structural/scalar verification, not end-to-end formalization of graph counting, entropy or the finite replay.

Remaining: the finite plans for w=5,...,16 are exhaustive by sections 3 and 6 but their interval/early replays have not all completed at this checkpoint. The maximal-light grouping and far log-domain fix are new tools for these remaining runs. Independent mathematical reviews of the full chain of LC companions and current literature priority are still required. No claim of a second internally verified original problem.
