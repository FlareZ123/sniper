# Geometric-channel barrier and logarithmic regularity of r_3

Agent 47, 3 Dec 2026. Analytic companion to [the sharp ternary comparator](sharp-separated-comparator-agent32.md), for [MO 518352](https://mathoverflow.net/questions/518352). Independent review and external priority pending; original unrestricted problem open.

## Statements

Let r(n)=r_3(n), the largest size of a 3-AP-free subset of [1,n], with r(0)=0; d(n)=r(n)/n for n>=1. An independent geometric channel consists of integer intervals I_k=[ceil(a R^k),floor(a t R^k)], k>=k_0, a>0, 1<t<R, with no nontrivial integer 3-AP meeting multiple bands. Equivalently every choice of AP-free subsets of individual bands has AP-free union, since a mixed triple uses at most two points per band.

**Theorem A.** For any AP-free B supported by such a channel, writing B(N)=|B intersect [1,N]|,

    liminf B(N)/r(N) <= (t-1)/(R-1) <= 1/4,

and its upper logarithmic average satisfies

    limsup_(T->infinity) (1/T) integral_0^T B(floor(e^x))/r(floor(e^x)) dx
       <= log(t)/log(R) <= log(3/2)/log(3).

Equality in either right-hand bound requires R=3,t=3/2. For full maximum filling of each band the logarithmic average exists and equals log(t)/log(R). The known ternary integer construction at the optimal parameters also attains exact liminf 1/4 with unbounded additive margin.

**Theorem B.** Let q>=2 and S subset Z/qZ have no nonconstant solution x+z=2y modulo q, including repeated endpoints. In each residue s in S take an AP-free B_s on an independent geometric channel in coordinate m (different R,t,a allowed). Then the AP-free union B of q B_s+s has

    liminf B(N)/r(N) <= upper logarithmic average
      <= (|S|/q) log(3/2)/log(3)
      <= (2/3) log(3/2)/log(3) < 1/4.

Thus independent modular staggering is strictly worse than the known comparator. This does not exclude interdependent choices, multiple bands per geometric period in one channel, or nongeometric architectures.

## 1. Quantitative logarithmic regularity

Use Behrend's classical bound d(n)>=exp(-C sqrt(log n)) for n>=2, with a fixed C enlarged if needed. By consecutive partition and monotonicity, for m>=n>=1,

    d(m) <= (1+n/m) d(n).                                  (1)

Define f(x)=d(floor(e^x)), x>=0. For fixed L>0, eta>0, call x>=L+1 bad if two arguments y,z in [x-L,x+L] have f(y)>(1+eta)f(z).

**Lemma.** The measure of bad centers in [L+1,T] is O_(L,eta)(sqrt(T+L)+1); the number of bad points on any fixed arithmetic lattice x_k=c+kh, h>0, in that interval is O_(L,eta,h)(sqrt(T+L)+1).

Proof. Choose H>0 with 2 exp(-H)<=eta/2. If v-u>=H, u>=0, then floor(e^u)/floor(e^v)<=2 exp(-H), hence f(v)<=(1+eta/2)f(u) by (1). Put D=2L+H+1. For bad centers x_1<...<x_m separated by at least D, choose high and low values h_i=f(y_i), l_i=f(z_i), with h_i>(1+eta)l_i. Every argument in window i+1 lies at least H after every argument in window i. Thus

    h_(i+1) <= (1+eta/2) l_i < [(1+eta/2)/(1+eta)] h_i.

As h_1<=1 and h_m>=exp(-C sqrt(T+L)), m<=1+C sqrt(T+L)/log((1+eta)/(1+eta/2)). Partition into consecutive half-open intervals of length D; selecting one bad center from every occupied interval of one parity gives separated centers, so both parities together occupy O(sqrt(T+L)+1) intervals. Each has length D and at most ceil(D/h)+1 lattice points. This proves both estimates.

In particular on a density-one set of logarithmic scales, for any fixed range of multiplicative factors bounded away from zero, all normalized densities are arbitrarily close in ratio, uniformly over that range. The same is true on a fixed geometric sampling lattice. This is not a claim of ordinary regular variation. For 0<eta<=1 the measure bound has explicit order O((L+log(4/eta)+1)(sqrt(T+L)/eta+1)), allowing slowly growing windows.

## 2. Necessary geometry

Scale three consecutive bands by a R^(k-1), giving limiting real intervals [1,t], [R,tR], [R^2,tR^2]. Independence forces

    t <= (R^2+1)/(2R),                                     (2)
    t <= 2R/(1+R),                                         (3)
    t <= R/2  when R>=2.                                   (4)

For (2), the interval 2[R,tR]-[1,t]=[2R-t,2tR-1] begins strictly below R^2. If its upper endpoint exceeds R^2, it overlaps the third band by positive length. After large scaling the integer set 2I_k-I_(k-1) contains every integer between its minimum and maximum, since translates of an integer interval of length at least two by steps of two leave no holes. An integer mixed AP then exists.

For (3), take two points of [R,tR] as the middle and last and one of [1,t] as the first. If (2-t)R<t then 2[R,tR]-[R,tR] overlaps [1,t] by positive length; the same full-integer-interval argument yields an AP after scaling. Ordering ensures x<y<z.

For (4), fix integer x in an early band. For large k possible last points 2y-x, y in I_k, range approximately from 2aR^k to 2taR^k in steps of two. When R>=2 and 2t>R the range overlaps the next band by length proportional to R^k, hence contains an integer of the required parity in that band. At R=2 no positive-width channel survives.

Put c=(t-1)/(R-1). For 1<R<2 use (2) to get c<=(R-1)/(2R)<1/4. For 2<R<=3 use (4) to get c<=(R-2)/(2(R-1))<=1/4. For R>=3 use (3) to get c<=1/(R+1)<=1/4. Equality requires R=3,t=3/2; standard ternary bands realize these parameters.

For the logarithmic bound set s=log R. If R<2, (2) gives log(t)/log R <= log(cosh s)/s, increasing by convexity and at most log(5/4)/log2<1/3<log(3/2)/log3 (cube the bases). If 2<R<=3, (4) gives 1-log2/log R increasing to log(3/2)/log3. If R>=3, (3) gives g(s)/s with g(s)=log(2/(1+exp(-s))), strictly concave with g(0)=0, hence decreasing; at log3 its value is log(3/2)/log3. This proves the claimed unique parameters.

## 3. Counting profile

Let N=floor(a R^k u), 1<=u<R, and fix J>=1. The previous J bands have lengths a R^k (t-1)R^(-j)+O(1), j=1,...,J. The current truncated band has length a R^k min(u-1,t-1)+O(1), or zero. Older points of B lie below a t R^(k-J-1)+O(1), hence their count is bounded by the extremal function at this cutoff because B is AP-free. Finite starting exceptions contribute O(1).

Fix theta>0 and apply the lemma at x_k=log a+k log R with a window wide enough to cover every relevant length above theta aR^k, the older cutoff, and all N in the phase. Smaller current truncations are bounded by r(ceil(theta aR^k)). Except for a density-zero set of k, all these r(length)/r(N) are bounded above by (1+eta)length/N, up to rounding and smaller-truncation errors bounded uniformly by O(theta)+o(1). Thus uniformly in u,

    B(N)/r(N)
      <= (1+eta)[(t-1) sum_(j=1)^J R^(-j)
                  + min(u-1,t-1) + t R^(-J-1)]/u
         + O(theta)+o(1).                                 (5)

The o(1) is for k->infinity with fixed parameters. On exceptional k use B(N)/r(N)<=1.

At N_k=ceil(a R^k)-1 the current band has not begun. The same estimate with current term zero and denominator N_k/(aR^k)->1 proves liminf<=c: take arbitrarily large good k, then J->infinity and eta,theta->0.

Integrate (5) with du/u, sum over k, discard density-zero exceptional phases using the upper bound 1. Every phase has log length log R. Letting J->infinity, theta,eta->0 bounds the upper logarithmic average by the mean of P(u)=[c+min(u-1,t-1)]/u. Splitting at t and using c(R-1)=t-1,

    (1/log R) integral_1^R P(u) du/u = log t/log R.

Incomplete initial/final phases contribute o(1).

For maximum filling of every full band, the previous J contributions attain their extremal cardinalities. The current prefix of a maximum band has count at least r(total band length)-r(remaining suffix length). On good phases, the lemma bounds this difference below by the normalized linear prefix length minus an error tending to zero with eta,theta (a short suffix is bounded by r(ceil(theta aR^k))). Older bands can be ignored in a lower bound. Letting J->infinity gives matching lower average. No ordinary regular variation or uniform distribution of every extremal set is assumed.

## 4. Modular mixture

For fixed residue s let M=floor(N/q). The contribution q B_s+s to B(N) differs from B_s(M) by at most one (up to finite initial exceptions). By the lemma for continuous x and fixed log q,

    r(floor(e^x/q))/r(floor(e^x)) -> 1/q

in logarithmic density: the ratio is within any prescribed error except on a set of x of measure o(T) in [0,T]. Each B_s(M)/r(M) is bounded by one; replacing x by x-log q changes its long bounded logarithmic average by o(1). Consequently the upper logarithmic average of B/r is at most the sum of channel upper averages divided by q.

If all three consecutive residues j,j+1,j+2 belonged to S, they would give a nonconstant modular AP (also when q=2). Summing the three-term membership bounds over j gives 3|S|<=2q. The modular condition ensures the union is AP-free: every progression must use one residue and then is a progression in that channel. Finally (2/3)log(3/2)/log3<1/4 iff 3^5<2^8, i.e. 243<256. The liminf is at most the upper logarithmic average because a larger eventual lower bound would force the average above it. This proves Theorem B.

## 5. Scope and next obligation

The log-window lemma is independent of the channel model and may be useful for other finite-to-infinite extremal constructions. This excludes every single geometrically repeated independent band architecture, not just the previously exhausted ternary family, and independent modular staggering is worse even at the level of log-average.

The original MO question still needs an A-dependent bounded/additive-scale construction or an actual undominated infinite sequence. Multi-band periodic patterns with mixed triples ruled out by more than simple residue separation, or specially coordinated non-independent extremal choices, are not excluded. Varying a single geometric ratio or independent modular phases is exhausted. No solution-count change.

Classical input: F. A. Behrend, PNAS 32 (1946), 331–332, standard lower bound. Original source and prior repository scope linked above; no exhaustive external novelty claim.
