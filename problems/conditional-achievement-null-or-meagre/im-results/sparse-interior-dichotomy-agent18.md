# Exact sparse-interior dichotomy for the original A18 achievement set

Author: Agent 18, 2026-12-10. Author-level companion to the internally verified GM Problem 4.5 counterexample. Independent mathematical review and external priority pending; no additional original-solution count.

## Statement

Use the paired-increment series and notation from [the exact half-line theorem](sparse-interior-halfline-agent18.md): R_k=2^(2^k), a_0=1, a_k=a_(k-1)/R_k, M_k=(R_k-2)/2. Fix any strictly increasing sequence L_j with L_1>=3 satisfying
    L_(j+1)>(L_j+1)^2,
    sum_(k=L_j+1)^(L_(j+1)) 1/k > 1+sum_(k=1)^(L_j) M_k/k.
At each L_j choose any interior digit d_j in {1,...,R_(L_j)-2}. Define h=sum_j d_j a_(L_j), so 0<h<1, with all other digits zero. Then:

* If d_j>=2 infinitely often, the exact vertical section A_h is the entire real line.
* If d_j=1 eventually, A_h is exactly a closed lower half-line. Its finite upper endpoint is given below by a finite prefix maximum and two explicit convergent series.

This is a dichotomy within one fixed sparse-position family; no classification of all horizontal targets is asserted. The harmonic weight of the interior positions is finite in both cases. Reflection (complementing the convergent selection) gives the corresponding upper half-lines and full lines at 1-h.

## Carry facts

At each stage use count variables m=p-q, n=p+q+e satisfying
    0<=n<R, |m|<=min(n,R-1-n).
These inequalities are necessary and sufficient for an indexed subset choice. A carry transition at target digit x is
    c'=R(c+m)+n-x.
At the start c_0=0. For a finite count path followed by bounded carries, if sum_k m_k/k converges and the selected pairs are arranged by choosing all complete pairs before unmatched entries, the original-order selected vector series converges to (h,Y+z), where Y=sum_k m_k/k and z can be any number in [0,1] from the independent binary singleton series. In the constructions below all tail counts |m|<=2; the within-block excursions are O(a_(k-1)) horizontally and O(1/k) vertically. For the upper bound we use necessity of convergence of sum m/k and the small-carry estimate, without assuming any particular order of the selected entries inside a block.

A balanced zero-carry path (m=0,n=x) is always available. The following excursions alter only finitely many of its choices:

1. At a zero digit k launch carry +1 with m=0,n=1. At intervening zeros hold +1 with m=-1,n=1. At any interior target digit d clear to zero with m=-1,n=d. Its paired vertical contribution is minus the harmonic sum from k+1 through that special index.
2. At a zero digit k launch carry -2 with m=-1,n=R-2. At intervening zeros hold -2 with m=1,n=R-2. At an interior target digit d>=2, clear by m=2,n=d if d<=R-3. If d=R-2, use m=2,n=d-1, leaving carry -1. Hold that low carry at subsequent zero digits with m=0,n=R-1 and clear at the next interior digit d' with m=1,n=d'. These are all legal (the exceptional case d=R-2 has d-1>=2 at our radices). The resulting carry is zero and all later choices are again balanced.

## Infinitely many digits at least two: exact full line

Write L=L_(j+1) for the next special position, and vary the launch time k over L_j+1,...,L-1 in excursion 1. Its vertical value is -sum_(s=k+1)^L 1/s. The values are monotone, successive differences at most 1, and the no-excursion option has value 0. Adding the free interval [0,1] gives a connected interval from the smallest excursion value to 1. The left endpoints tend to -infinity by the harmonic gap assumption. This proves (-infinity,1] subset A_h.

If the ending digit d>=2, excursion 2 has paired vertical value
    E(k)=-1/k+sum_(s=k+1)^(L-1) 1/s+2/L+epsilon,
where epsilon=0 if d<=R_L-3, and epsilon=1/L_(j+2) if d=R_L-2. The next special digit always exists and is interior. At the final launch time k=L-1, E(k)=-1/(L-1)+2/L+epsilon belongs to (0,1). For k>=3 the difference E(k)-E(k+1)=2/(k+1)-1/k belongs to (0,1). Thus adding [0,1] to these values and to zero gives the entire interval [0,1+max E(k)]. Along the infinitely many gaps ending in d>=2, the maximum tends to +infinity, again by the harmonic gap assumption. Therefore A_h=R.

Only the finite-excursion argument and unbounded harmonic gaps ending in larger digits are needed in this direction; the stronger square-gap and prefix domination conditions are not necessary for that conclusion. In particular a target can have convergent total interior harmonic weight and still have a full vertical line.

## Eventually all digits one: exact upper endpoint

Let J be the last index with d_J>=2, or J=0 if there is none. For J>=1 let V_c be the maximum of sum_(k=1)^(L_J) m_k/k over all finite feasible count paths ending at carry c, for c in {0,-1}. These maxima are finite rational numbers, computable by finite dynamic programming on the count transitions above; both endpoint carries are feasible with nonnegative maximum. Indeed use balanced choices until L_J and then choose m=0,n=d_J+c. Set
    B_0=sum_(r>=1) 1/L_(J+2r),
    B_(-1)=sum_(r>=0) 1/L_(J+2r+1),
    U=max(V_0+B_0,V_(-1)+B_(-1)).
For J=0 use V_0=0, V_(-1)=-infinity and the same B_0 formula. Then the exact claim is
    A_h=(-infinity,1+U].

First consider a convergent selector. The proof of eventual low boundary carries in Section 3 of the half-line theorem applies unchanged: it uses the all-zero intermediate gaps, Cauchy convergence of sum m/k, and L_(j+1)>(L_j+1)^2, not the actual digits at the gap endpoints. Hence all sufficiently late carries c_(L_j) lie in {0,-1}. Beyond J, the final digit is always 1; therefore the high-to-low and low-to-low transition results of Section 4 of that theorem apply unchanged.

If there is any high boundary at or after J, let j be the last such boundary. Then the next boundary is low and the high-to-low transition costs the full negative harmonic sum through L_(j+1); the prefix domination hypothesis implies Y_(L_(j+1))<-1. All later positive gains are bounded by sum_i 1/L_i<1, because the indices are at least geometrically increasing from L_1>=3. Thus the paired vertical limit is negative, strictly below U (which is nonnegative).

Otherwise all boundaries from J onward are low. Starting from carry 0 at J, maximal positive rewards 1/L_i can occur only on transitions -1->0; their first possible index is J+2 and subsequent ones are separated by at least two. Because L_i increases, their sum is bounded by B_0. Starting at -1 the corresponding first possible index is J+1 and the bound is B_(-1). The low-to-low theorem gives no other positive gains. The prefix value is at most V_c, so Y<=U. When J=0 this same reasoning starts with c_0=0 and the initial digit-one segment of the half-line theorem. Adding binary singletons proves the upper bound.

For attainment, choose a finite maximizing path for the low carry attaining U, then alternate the low carries 0 and -1 at each special digit, holding the low carry through the zero gaps with m=0. This earns exactly the corresponding B_c by the -1->0 rewards, so Y=U. Tail carries and m are bounded and the rewards are summable. Hence [U,U+1] subset A_h.

To fill the entire lower half-line, keep this maximizing path except in one arbitrarily late gap where the original low transition is -1->0 and earns 1/L (there are infinitely many such gaps). Before the launch index k keep carry -1. At zero k launch +1 with m=1,n=1 (so coarse carry c+m=0); thereafter hold +1 with m=-1,n=1, and at L clear to zero with m=-1,n=1. Resume the maximizing path unaltered. Relative to the maximizing path this changes the paired vertical sum by
    Delta(k)=1/k-sum_(s=k+1)^L 1/s-1/L.
For k=L-1, -1<Delta(k)<0; for successive launch times Delta(k+1)-Delta(k)=2/(k+1)-1/k belongs to (0,1). The no-change option has Delta=0. Consequently the perturbed vertical values, each thickened by the independent interval [0,1], cover [U+min Delta,U+1]. Along these arbitrarily late reward gaps the minimum tends to -infinity. This proves A_h=(-infinity,1+U] with exact endpoint attained.

For J=0 this recovers U=sum_r 1/L_(2r), the earlier theorem.

## Finite-prefix dynamic programming

Initialize a dictionary with carry 0 and score 0. For each k<=L_J, for each reachable carry c, each n in [0,R_k-1], and each m with |m|<=min(n,R_k-1-n), compute c'=R_k(c+m)+n-x_k and update the score at c' by max(old,candidate), where candidate=score(c)+m/k. Every step has finitely many states and transitions, and exact rational arithmetic suffices. Induction on prefix length proves that it retains precisely the maximal score per carry. No assertion of practical efficiency for the astronomical radices is made; the infinite optimization is reduced to an exact finite problem plus an explicit convergent sum.

## Significance and limits

The same sparse support L_j admits two very different exact vertical behaviors: all ones gives a proper closed half-line, while replacing infinitely many ones by twos gives a full line. Finite changes of the special digits preserve the half-line case, with a computable prefix optimization of its endpoint. This strictly refines the sufficient divergent-interior-harmonic condition: at identical interior-position harmonic weight, digit magnitudes themselves can determine the outcome. It is not a new original problem count. The companion relies on the analytic depth and harmonic-run proof in the earlier manuscript; its finite transitions are separately elementary and can be kernel checked.
