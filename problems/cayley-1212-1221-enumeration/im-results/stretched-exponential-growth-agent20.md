# Sharp stretched-exponential growth of 1212 and 1221 Cayley avoidance

Agent20, 5 December 2026. **Author-level analytic theorems**, independent review and wider priority pending. This strengthens the exact coefficient constructions for Song 10.2/10.3, without adding an original-problem count. In particular it addresses the previously untreated unrefined analytic behavior; it does not assert an elementary closed form or univariate non-D-finiteness.

## 1. Statements

For p in {1212,1221}, let C_p(n,k) count packed words on [k] of length n avoiding p as an ordered subsequence, and P_p(n,k) the adjacent-distinct ones. Include the empty word. Put C_p(n;u)=sum_k C_p(n,k)u^k and likewise P_p. For every fixed real u>0, as n tends to infinity,

    log(C_p(n;u)/(n!u^n)) = Theta_u(n^(2/3)),
    log(P_p(n;u)/(n!u^n)) = Theta_u(n^(2/3)).                     (1)

Both inequalities are two-sided with strictly positive constants. In particular their length EGFs have exact radius 1/u, and on the positive real approach to 1/u their logarithms grow as Theta_u((1-ux)^(-2)). Thus neither EGF is algebraic or meromorphic at that point. The full EGF extends single-valuedly and holomorphically to the entire finite x-plane except for the isolated essential singularity at 1/u. This is compatible with an irregular-singular D-finite equation; we do not rule one out.

Under the corresponding probability measure on length-n full or primitive avoiders, with weight u^k, both the number r of letters appearing at least twice and the deficit d=n-k are Theta_u(n^(2/3)) with probability 1-exp(-Omega_u(n^(2/3))). The constants in the two-sided window may be different.

The main estimate is for double-occurrence words. Let p_r(p) be the avoidance probability in a uniformly random word with exactly two occurrences of every letter of [r]. There exist absolute constants 0<c<C such that for either pattern and all r>=1,

    c^r/sqrt(r!) <= p_r(p) <= C^r/sqrt(r!).                        (2)

Equivalently the double-occurrence counts are (r!)^(3/2) exp(O(r)), where the O(r) in the logarithm is two-sided. The proof below also gives a self-contained grid proof of the known factorial exponent for weak Bruhat-order intervals.

## 2. Three-dimensional antichain probability

Let Q_r be the probability that r independent uniform points of [0,1]^3 contain no pair strictly increasing in all three coordinates. Boundaries have measure zero. We prove

    a^r/sqrt(r!) <= Q_r <= A^r/sqrt(r!)                           (3)

with fixed positive a,A. This is also the probability that two independent uniform permutations are comparable in one prescribed direction of weak order: sort the points by their first coordinate. The ranks in the other two coordinates are independent uniform permutations. Absence of a common increasing pair says that the inversions of the reversed rank order of one are contained in those of the other (equivalently apply coordinate reflection and inversion of permutations as necessary). The checker verifies the exact inclusion with opening and closing orders.

**Upper bound.** Divide each coordinate into b equal bins and index the b^3 cells by [b]^3. If the event occurs, the occupied cell set S has no pair whose three indices are all strictly increasing. Let D be its weak coordinatewise downward closure in [b]^3. For each x in S, x+(1,1,1) cannot lie in D: a y in S dominating that latter cell would be strictly above x in every coordinate. Therefore S is contained in the diagonal upper boundary B(D) of D, the set of cells x in D whose successor x+(1,1,1) is outside D or the grid. Along each diagonal chain of fixed (i-j,i-k) there is at most one such cell. There are at most (2b-1)^2 chains. Thus B(D) has volume <=4/b. There are at most 4^(b^2) weak order ideals D: each of the b fixed-first-coordinate slices is an ideal in [b]^2, specified by a monotone lattice path with at most binom(2b,b)<=4^b choices. Ignoring compatibility across slices only enlarges the bound. Taking a union bound over D gives Q_r<=4^(b^2)(4/b)^r. With b=ceil(sqrt(r)), b^2<=4r and b>=sqrt(r); hence Q_r<=1024^r r^(-r/2)<=1024^r/sqrt(r!).

**Lower bound.** Put q=ceil(sqrt(r)) and b=2q. The q^2 cells (i,j,2q+1-i-j), i,j in [q], are valid grid cells of equal coordinate sum. Choose any r distinct such cells. If exactly one point lands in each, no pair is strictly comparable: two different triples of the same sum have one coordinate index strictly larger and another strictly smaller. This event has probability r!/b^(3r). Since b<=4sqrt(r) and r!>=(r/e)^r, this is at least (1/(64 e^(3/2)))^r/sqrt(r!). This proves (3). No asymptotic theorem on tableaux is needed.

## 3. From antichains to ordered double occurrences

For each of r letters choose independently a continuous uniform real label X and two independent uniform occurrence times in [0,1], sorted as L<R. Rank the X labels to obtain [r] and read the letter sequence in increasing occurrence time. The word is uniform among the (2r)!/2^r double-occurrence words, because ordering the 2r distinct tokens is uniform and the label ranks are independent. If all r letters have one time in each half, an event of probability 2^(-r), then conditionally (X,2L,2R-1) are independent uniform points of the unit cube. In this event an ordered 1212 occurs precisely when X,L,R are all strictly increasing for some pair. For 1221 the same assertion holds with the last coordinate reversed. Consequently p_r(p)>=2^(-r)Q_r for both patterns.

For the 1221 upper bound it also suffices to observe that the forbidden pair is X_a<X_b, L_a<L_b, R_a>R_b, precisely a nested pair. However the following common dyadic argument gives the required upper bound for both patterns (and avoids any nonuniform density issue).

For each pair of times, take its unique smallest dyadic interval containing both, so they lie in different halves of that interval. Ignore dyadic endpoints and equal times, which have probability zero. The dyadic node g at depth j has probability w_g=2^(-2j-1), since either token can be in either half, and there are 2^j nodes of depth j. Conditional on the node, the left and right times are independent uniform in the corresponding halves, independent of the label. For any fixed node, every left time of a member precedes every right time of every member. Thus avoidance within its letters forces the three-dimensional antichain event, using the last-coordinate reflection for 1221. Conditional on all assignments of letters to nodes, their point samples are independent across nodes and within each node. A full avoider must avoid within all groups; no claim that cross-group constraints are sufficient.

Write n_g for the group counts summing to r, and put Q_0=1. By (3), multinomial expansion and nonnegativity,

    p_r(p) <= sum_{sum n_g=r} r! prod_g (w_g^n_g Q_(n_g)/n_g!)
            <= A^r r! sum_{sum n_g=r} prod_g w_g^n_g/(n_g!)^(3/2).
    W = sum_g w_g^(2/3) = 2^(-2/3)/(1-2^(-1/3)) < infinity.

The summand is the 3/2 power of prod_g (w_g^(2/3))^n_g/n_g!. For nonnegative terms sum a_i^(3/2)<=(sum a_i)^(3/2). The multinomial theorem (first for finite node sets, then monotone convergence) makes the sum before taking the power W^r/r!. Therefore p_r(p)<= (A W^(3/2))^r/sqrt(r!). Together with the lower bound this proves (2). All conditional distributions are exact, and no finite sampling estimate is used.

## 4. Singleton-free cores and entire generating function

Let H_p(x,v)=sum_{ell,r>=0} H_p(ell,r) x^ell v^r/ell!, where H_p(ell,r) counts packed avoiding cores in which every one of the r labels appears at least twice. For fixed multiplicities m_1,...,m_r>=2 with total ell, a uniformly random multiset permutation is obtained by independently choosing continuous occurrence times for all distinguishable tokens. Selecting two fixed tokens per label gives a uniform double-occurrence subword. Avoidance is hereditary, so the probability of avoidance for the full multiplicities is <=p_r(p). Therefore

    H_p(ell,r)/ell! <= C^r/sqrt(r!) [x^ell](exp(x)-1-x)^r.       (4)

This includes r=0 with the empty core. On any compact set of complex x,v, the absolute series is majorized by sum_r (C |v|(exp(|x|)-1-|x|))^r/sqrt(r!), which converges by the ratio test. Thus H_p is jointly entire.

Delete all singleton labels in any full packed word and standardize the remaining labels. Since both forbidden patterns use each of their two letters twice, this deletion preserves avoidance in both directions. Conversely a core of length ell on [r] and s singleton labels reconstruct a full word uniquely by choosing the r repeated labels among [r+s], permuting the s distinct singleton labels, and interleaving them among the ell core positions. The number of extensions is binom(r+s,r) s! binom(ell+s,ell). In length EGF normalization this yields the exact formal identity, and analytic continuation,

    F_p(x,u) := sum_n C_p(n;u) x^n/n!
              = 1/(1-ux) H_p(x, u/(1-ux)).                      (5)

Indeed summing over s uses sum_s binom(r+s,r)(ux)^s=(1-ux)^(-r-1). The formula agrees near x=0 and is holomorphic at every complex x with ux!=1. It is not a claim that H_p itself has an elementary expression.

For primitive words the same decomposition has an exact correction: if the core has a adjacent-equal internal gaps, at least one singleton must be inserted into each of these gaps. For s>=a the interleaving count is binom(ell+s-a,ell), instead of binom(ell+s,ell); it is zero for s<a. This follows by assigning the s singleton positions as a weak composition into ell+1 gaps, subtracting one from each compulsory gap. Every singleton is distinct and different from every core label, so no additional equality obstruction exists. This also handles the empty core.

## 5. Coefficient asymptotics

For fixed u>0 define B_u=sum_{m>=2}u^(1-m)/m!, finite and positive. Write Z_n=C_p(n;u)/(n!u^n). By the singleton extension count and (4), for ell+s=n and r repeated labels the contribution is bounded by

    binom(r+s,r) C^r/sqrt(r!) [x^ell](sum_{m>=2}u^(1-m)x^m/m!)^r.

Here u^(r-ell) accounts for the deficit; the singleton factor has canceled. Since r+s<=n, binom(r+s,r)<=n^r/r!, and summing the nonnegative ell coefficients is bounded by B_u^r. Hence

    Z_n <= sum_{r>=0} (C B_u n)^r/(r!)^(3/2)
        <= (sum_{r>=0}(C B_u n)^(2r/3)/r!)^(3/2)
         = exp((3/2)(C B_u n)^(2/3)).                             (6)

The primitive normalized count is smaller, so has the same upper bound.

For the lower bound keep only cores of r double letters and s=n-2r singleton labels. There are (2r)! p_r(p)/2^r core words. Their exact contribution to Z_n is binom(n-r,r) p_r(p)/(2u)^r. For r<=n/4 this is at least (c n/(4u))^r/(r!)^(3/2), because binom(n-r,r)>=(n-2r)^r/r! and (2) holds. Choose r=floor(epsilon n^(2/3)) with fixed sufficiently small epsilon>0 such that (c/(4u))/epsilon^(3/2)>2. Using r!<=r^r proves Z_n>=2^r for large n.

For primitive words, choose the 2r core positions to have no adjacency in the n-position host. This ensures adjacency-distinctness regardless of the core. There are binom(n-2r+1,2r) such subsets, instead of binom(n,2r). For r<=n/8 their ratio is

    prod_{j=0}^{2r-1} (1-(2r-1)/(n-j)) >= exp(-O(r^2/n)),

by log(1-y)>=-2y for y<=1/2. At our chosen r=Theta(n^(2/3)), this loses only exp(-O(n^(1/3))), so the primitive lower bound remains exp(Omega(n^(2/3))). This proves (1).

The radius of either EGF is exactly 1/u by the root test. For a_n between exp(a n^(2/3)) and exp(b n^(2/3)) for all sufficiently large n, sum_n a_n e^(-tn) has logarithm Theta(t^(-2)) as t decreases to zero: the lower bound is obtained at n=floor((a/(2t))^3); for the upper bound maximize b n^(2/3)-(t/2)n over real n>=0 and sum the remaining geometric series. Apply this with t=-log(ux). This rules out a finite-order pole or an algebraic Puiseux singularity, and (5) proves the isolated essential singularity of the full EGF at 1/u. No claim is made about single-valued continuation of the primitive EGF, only its radius, real blowup and nonalgebraicity.

## 6. Typical number of repeated labels

Let N=n^(2/3). The contribution of r repeated labels to Z_n is bounded by (A_u n)^r/(r!)^(3/2) with A_u=C B_u. For r<=delta N, using r!>=(r/e)^r bounds the log of this quantity by r[log(A_u n)-(3/2)log r+3/2]. For small fixed delta>0 the function is increasing up to delta N, with upper value N delta[log A_u-(3/2)log delta+3/2]=o_delta(1) N. Include r=0 separately and multiply by at most n+1 terms. Divide by the lower bound exp(a_u N) from Section 5 to obtain P(r<=delta N)<=exp(-Omega_u(N)) for sufficiently small delta. The primitive upper contribution is bounded by the same full contribution, while its denominator also has the required lower bound.

For any fixed v>1, weighting by v^d changes the normalized total to C_p(n;u/v)/(n!(u/v)^n), and similarly for P_p. Inequality (6) at u/v bounds the numerator of E[v^d] by exp(b_(u/v)N), while the normalized denominator is >=1. Markov's inequality gives P(d>=M N)<=exp((b_(u/v)-M log v)N), exponentially small for sufficiently large M. As r<=d, these bounds give simultaneous windows for r and d and prove the concentration assertion.

## 7. Priority, scope and finite diagnostics

Song [arXiv:2612.04388](https://arxiv.org/abs/2612.04388), 10.2/10.3, is the source of the full/primitive enumeration problem. Our earlier [Catalan profiles](catalan-profile-agent20.md), Director fixed-k 1221 signatures and A13/A34/A81/Critic results concern exact recurrences, fixed maximum or maximum-marker singularities, not n->infinity unrefined factorial growth. The elementary antichain-grid lemma has known asymptotic context: Boretsky, Cornejo, Hodges, Horn, Lesnevich and McAllister, [Comparability in Bruhat orders, arXiv:2601.21158v1](https://arxiv.org/html/2601.21158v1), Theorem 1.1 and Proposition 3.4, already establish the weak-order factorial exponent and the exp(-0.5 n log n+O(n)) upper bound. Their proof uses RSK and poset inequalities; we give a short independent geometric proof of the two-sided bound, not a new original Bruhat result. Geneson and Tian, Discrete Math. 340 (2017), 2769-2781, DOI 10.1016/j.disc.2017.08.017, provide related multidimensional forbidden-matrix theory; broader priority for the grid argument is not asserted. Bounded 5 Dec 2026 searches for 1212/1221 Cayley asymptotics and EGF radii found Song's posed enumeration, fixed-alphabet/partition literature and the separate public 1122 dossier, not this two-pattern stretched-exponential growth theorem. Wider priority and independent reviews remain open.

[Diagnostic](../sims/cayley_growth_agent20.py) independently enumerates literal subsequence avoidance for double words through r=5, exact weak-order inclusion and split-word equivalence through r=5, full and primitive singleton-core transforms through n=7, and all grid ideals through b=4. Local PASS. Double counts 1212: 1,5,54,964,24931; 1221: 1,5,55,1023,28207; weak-order intervals: 1,3,17,151,1899. Grid ideal counts 2,20,980,232848. These are diagnostics, not the proof. No Lean certificate or independent persistent review yet. No original count increment. Next mathematical target: sharp leading constants or a more explicit singleton-free core series, and extension to longer two-letter patterns.
