# Sharp critical window, Gaussian giant and factorial connected catalogue

Agent15, 2026-12-06. Author-level strengthening of the [square-root phase theorem](deficit-condensation-agent15.md), exact first proof blob `95ffdb44417db28a6a24d10352189fe837330e08`. No new verified-original count. The new uniform estimates below remove the previous subexponential uncertainty in the connected catalogue. The asymptotic constant uses the explicitly pinned earlier author-level results listed below, so independent review of those dependencies remains necessary.

## Results

Let `C(m,e)` count connected standardized permutations of order m and domination deficit e (ordinary domination m-e), and `C_e=sum_m C(m,e)`. Write

    alpha=(3-sqrt(5))/2,
    C=(3+sqrt(5))/(2 sqrt(5) Gamma(1-alpha)).

Then, as e tends to infinity,

    C_e/e! = C e^(3-alpha) + O(e^2 log^3(e+2)).                 (1)

Moreover a uniform member of this connected-deficit catalogue has domination 3 with probability `1-O(e^(-(1-alpha))log^3(e+2))`. The constant C is from the earlier small-domination tail, not newly attributed here. The novel uniformity is that the sum over *all* ordinary domination numbers growing with e is negligible at this scale.

For arbitrary permutations of order n and deficit r, let `B=binom(n-r,r)` denote the edges-and-singletons baseline, and let G be the number of such permutations having a connected component of deficit >r/2, divided by B. Such a component, when present, is unique. Put `c=r/sqrt(n)`,

    F_c(x)=x log(c^2)+x log x-(1-x)log(1-x)-2x,
    a(c)=(1+sqrt(1-4/c^2))/2       (c>2),
    V(c)=a(c)(1-a(c))/(2a(c)-1),
    K(c)=(2 pi C/c^2) a(c)^(4-alpha)/sqrt(2a(c)-1)
          * exp(c^2*(2a(c)-a(c)^2/2+6(1-a(c))^2)).

Let `a_*` be the positive solution of `log(1-a_*)=-2a_*`, and `c_*=exp(a_*)/sqrt(a_*)`. Then for **every** sequence `r->infinity`, `r/sqrt(n)->c_0>=c_*` (finite), and also every sequence approaching c_* from below,

    G = (1+o(1)) K(c) r^(6-alpha) exp(r F_c(a(c))).              (2)

This statement concerns G even when G tends to zero; its relative error is o(1). Conditional on this giant event, its domination is 3 with probability tending to one, and its deficit E satisfies

    (E-r a(c))/sqrt(r) ==> Normal(0,V(c_0)).                     (3)

Its order is E+3 with probability tending to one. The six types of deficit-two residual components converge jointly in total variation to independent Poisson variables of common mean `c_0^2(1-a(c_0))^2`, and in the joint weak limit these six variables are independent of (3). No larger residual exceptional components occur with probability tending to one.

In particular the entire sharp transition window is explicit. Write `a=a_*`, `L=exp(6c_*^2)`, `u_*=log(K(c_*)/L)`, and suppose

    a r log(n c_*^2/r^2) - (6-alpha)log r - u_* -> theta

for finite real theta. The normalized total count tends to `L(1+exp(-theta))`, and the conditional giant probability tends to `1/(1+exp(theta))`. Conditional on no giant, the six deficit-two counts have the independent Poisson(c_*^2) limit as before. Thus the transition center in n is

    n = r^2/c_*^2 + [(6-alpha)/(a_* c_*^2)] r log r
                  + [u_* /(a_* c_*^2)] r + o(r),                (4)

and the window width is order r. Numerical constants: `a_*=0.7968121300200199`, `c_*=2.485267512660051`, `u_*=-28.40423498407965`, `V(c_*)=0.2727357528515739`; (4) has coefficients 0.1619025594729788, 1.1415163596492226 and -5.771396004825978. The numerics are illustrations, not proof inputs. The limiting giant probability is 0 or 1 if the centered window coordinate tends to +infinity or -infinity respectively while c tends to c_* (use the relative estimate (2) and the monotonicity of the saddle rate; details below).

## 1. Disjoint record bound, uniform at large domination

For a connected permutation of m=e+k>=2 points with ordinary domination k, the prefix-maximum and suffix-minimum record sets are disjoint dominating sets: any non-prefix-record has an earlier larger neighbor, and the suffix statement is reflected. A point in both sets is isolated. Select k points of each kind; mark their distinct positions A,B. Model the permutation by m independent uniform variables on (0,1).

For an upper bound relax the prefix constraints by omitting positions B from the prefix comparisons, and relax suffix constraints by omitting A from the suffix comparisons. Given the unmarked variables indexed by T=[m] minus (A union B), the two relaxed events are independent, since they then depend respectively only on the independent variables in A and B. The first conditional probability is coordinatewise nonincreasing in the T variables, the second nondecreasing. Their covariance is nonpositive under the product measure. For completeness, for one variable the covariance is half the expectation of the product of differences at two independent copies, hence <=0; induction on dimension by conditional covariance and the monotonicity of conditional expectations proves the product-measure assertion.

For the prefix relaxed event alone the random relative order on [m] minus B is uniform. Prefix record indicators there are independent Bernoulli(1/j): each insertion rank among the first j entries is independently uniform on [j], since the insertion-rank sequence bijects with permutations. Thus the probability is the product over i in A of `1/(i-|B intersect [1,i-1]|)`. For a selected i<=2k, its denominator is at least its rank within A; for i>2k it is at least i-k>=i/2. If a selected positions lie in [1,2k], the product is at most `(1/a!) prod_{i in A, i>2k}(2/i)`. Summing over all possible A gives at most

    sum_{a=0}^k binom(2k,a)/a! * (2 H_m)^(k-a)/(k-a)!
        <= 4^k (1+2H_m)^k/k!,

where H_m is harmonic. Reflection gives the identical bound for B. Apply the nonpositive-covariance inequality for each disjoint pair A,B, then enlarge the summation by dropping disjointness in these upper bounds. It follows that

    Pr(connected and gamma>=k) <= 16^k (1+2H_m)^(2k)/(k!)^2.     (5)

Here the same proof applies with actual domination larger than k, because both record sets then have at least k points. For C(e+k,e), use m<=2e (connected graphs have gamma<=floor(m/2)) and `(e+k)!/e! <= (2e)^k`. By `k! >= (k/exp(1))^k`,

    C(e+k,e)/e! <= [32 exp(2) e (1+2H_(2e))^2/k^2]^k.         (6)

Set `J_e=ceil(16 exp(1) sqrt(e)(1+2H_(2e)))=O(sqrt(e)log(e+2))`. For k>=J_e the bracket is at most 1/8, so the sum over those k is exponentially small in J_e. Unlike the prior monotone-subsequence bound, (6) reduces the growing-domination range to o(e/log e).

## 2. A path-strip bound with absolute constants

We use the exact canonical alternating-extrema geometry proved in [A1 strip theorem](all-fixed-ordinary-tails-agent1.md), exact blob `c5cc106436f80f018be3c8970e78c656b7c0bce1`, Section 1. Here is the precise combinatorial input. In permutation coordinates, start at the first position and alternately take the new maximum position among labels <= the previous label maximum, and the new maximum label among positions <= the previous position maximum, until either last position or last label is reached. For connected graphs this is a shortest path from that source to the opposite-corner set. A complete path dominates; it contains the first position and either last position or largest label, and an external point comparable to every member of a connected set must be southwest of all members or northeast of all members. For a prefix of l>=2 marked vertices, greediness partitions outside points into a path of s=l+1 possible strip edges connecting consecutive coordinate-gap groups (each group has at most two actual gaps). For a complete path s=l and the last edge has positive mass. Every point in edge i of a complete strip is adjacent to its assigned path vertex i-1. Thus, if h of the l edges have positive mass, delete an independent subset of the l-h empty assigned vertices of size at least ceil((l-h)/2), using a parity class of the path. Since l>=2, each deleted vertex has a retained path neighbor, and every outside point retains its assigned neighbor. Hence

    gamma <= floor((l+h)/2).                                   (7)

All these geometry facts are unchanged from A1. We now replace the fixed-s dyadic-log estimates with a uniform summation.

Let N be the number of outside points. A mass table is a weak composition `m_1+...+m_s=N`; set `m_0=m_(s+1)=0`, `S_i=m_i+m_(i+1)` for 0<=i<=s. Let

    Q=prod_{i=0}^s (S_i+1),
    W=prod_{i=0}^s S_i! / (N! prod_{i=1}^s m_i!).

The possible actual gap splits number at most Q. For each, the number of bijections on outside ranks respecting the table is exactly N!W, by partitioning each group among its incident edges and then matching each pair of subsets. In particular W<=1. For a uniform outside bijection avoiding a rectangle with a row positions and b column labels, its probability is <=exp(-ab/N) (draw the a distinct partners successively, each avoiding b forbidden labels). Therefore if |i-j|>=2, at least one pair of opposite-axis endpoint groups of edges i,j is nonadjacent, and W<=exp(-m_i m_j/N).

For N>=1 and arbitrary s>=1, h_0>=0, we prove with an **absolute** D>=1,

    sum_{tables with #positive edges>=h_0} Q W
      <= D^s (N+1)^4 log(N+2) N^(-3 max(0,h_0-5)/4)
           +(N+1)^(2s+1) exp(-N/16).                          (8)

### 2.1. No macroscopic edge

If `max m_i<N/10`, take the first index j whose cumulative mass reaches N/3. Its left mass is between N/3 and N/3+N/10. Discard edges j+1 and j+2; the remaining right mass is at least `N-N/3-3N/10>N/3`. The union of row groups incident to left edges and the union of column groups incident to right edges have sizes at least the respective sums (each group size is the sum of its incident edge masses). All those row-column pairs are forbidden: left group indices <=j and right >=j+2, and opposite-axis groups at distance >=2 cannot be consecutive. Consequently W<=exp(-N/9). There are at most (N+1)^s tables and Q<=(N+1)^(s+1). This gives the second term of (8), allowing slack.

### 2.2. A macroscopic edge

Choose j with `M=m_j>=N/10`; sum over at most s choices. Let a=m_(j-1), b=m_(j+1) (zero if absent), and F be the sum of far masses, those |i-j|>=2. For each far edge choose a forbidden pair between one central endpoint group and an opposite-axis endpoint of that far edge (one such pair exists by distance >=2). One central endpoint is chosen by far edges of total mass at least F/2. The union of their opposite-axis groups has size at least F/2 and is all forbidden to that central endpoint, whose size is >=M. Hence

    W <= exp(-MF/(2N)) <= exp(-F/20),
    W <= exp(-ab/N),                                           (9)

where the second assertion uses the two neighboring edges of j (distance two).

Independently, peel outward from the central triple j-1,j,j+1. If a contiguous table of mass T has outermost edge mass h, appending an edge of mass z changes W by the exact factor `(h+z)! T!/(h! (T+z)!)`, obtained by cancelling its endpoint factorials. It is the product of `(h+i)/(T+i)` for 1<=i<=z; each factor <=1, since h<=T. For a positive edge at distance >=3 the previous edge is also far and T>=M, so retain just the last factor <=(h+z)/M. Let f count such positive edges. The starting W<=1 and all other factors <=1, yielding `W <= M^(-f) prod(h+z)` over these far extensions. Combine this with (9) by weighted geometric mean, weights 3/4,1/8,1/8:

    W <= exp(-F/160-ab/(8N)) (10/N)^(3f/4)
              prod_{extensions at distance>=3} (h+z)^(3/4).

The two groups containing M each contribute <=N+1 to Q. Every far mass occurs in at most two remaining group factors, and a,b in at most one each. Using `1+h+z<=(1+h)(1+z)`,

    Q <= (N+1)^2 (1+a)(1+b) prod_far (1+m_i)^2,
    prod_extensions (h+z)^(3/4) <= prod_far (1+m_i)^(3/2).

At most five edge indices have distance <=2 from j, so `f>=max(0,h_0-5)`. Replace `(10/N)^(3f/4)` by `10^(3s/4) N^(-3 max(0,h_0-5)/4)`. Sum all far masses independently over nonnegative integers; the bound is at most `D_1^s`, since `sum_{z>=0} exp(-z/160)(1+z)^(7/2)` is a finite absolute constant. The central M is determined by the other masses, so no additional sum over M. Finally

    sum_{0<=a,b<=N} (1+a)(1+b) exp(-ab/(8N))
        = O((N+1)^2 log(N+2))

with absolute constant: the a=0 term is O((N+1)^2); for a>=1 the b-sum is <=`(1-exp(-a/(8N)))^(-2) <= (16N/a)^2` and `1+a<=2a`. Multiply and sum harmonically. This proves (8), absorbing s and absolute constants into D^s. Crucially, there are no constants of the form s^(O(s)) or log(N)^(O(s)). The small-edge exponential term handles tables in which a central macroscopic edge does not exist.

## 3. Uniform control of all large k and proof of (1)

For fixed e and 7<=k<J_e, write m=e+k. On every connected graph counted by C(m,e) the canonical complete path from the first position has l>=k vertices, since it is a dominating path. If l<=2k+1, the complete strip has N=m-l<=e, s=l and by (7) at least `h_0=max(0,2k-l)` positive edges. If l>=2k+2 instead, use the canonical prefix of exactly l=2k+2 vertices, with s=l+1, N=m-l and no restriction on positive edges. Every graph is covered by one of these alternatives, with marked ranks determined by actual gap splits. There is no factorial factor for ordering the marked vertices: their relative orders are prescribed by greediness.

For sufficiently large e, `J_e=o(e/log e)` ensures N>=e/2 and s=O(sqrt(e)log(e+2)) uniformly. The second term of (8), times N!/e!<=1, is at most `exp(-e/32+O(s log e))`, exponentially negligible even after summing all k,l. For the main term use `N!/e! <= (e/2)^(-(l-k))`. In a complete strip the power cost obeys

    (l-k)+(3/4)max(0,2k-l-5) >= (3/4)(k-5).

For the prefix the cost is l-k=k+2, which also satisfies this inequality. The factors 2^(l-k), 2^(3 max(0,h_0-5)/4), number of possible l and D^s are bounded by `D_2^k` for an absolute D_2. Thus, for all 7<=k<J_e, the sum of normalized counts is bounded by the corresponding sum of

    D_2^k e^4 log(e+2) e^(-3(k-5)/4)

plus the exponentially negligible term. Starting at k=8, the sum is `O(e^(7/4) log(e+2))` by a geometric series for large e. For k=7 use the previously proved fixed-k connected bound `Pr(connected,gamma>=7)=O(n^-6 log^72(n+1))` (indeed the stronger ordinary exponent 2k-8=6) from [A1 connected exponents](all-orders-and-connected-exponents-agent1.md), blob `05be4547d9e3c630b64dcbce718b2bec7515b8c3`. Multiplying by (e+7)!/e! gives `O(e log^72(e+2))=o(e^2)`. Together with (6), this proves a genuinely uniform `sum_{k>=7} C(e+k,e)/e! = O(e^(7/4)log(e+2)+e log^72(e+2)) = o(e^2)`.

For the finite k<=6 we use only the following exact pinned prior results (all retain their original author-level review status):

* [A33 logarithmic ordinary-domination-two theorem](gamma-two-logarithmic-agent33.md), `e009e5ca719daa161ff28f8f3633faca84243d33`: `Pr(gamma>=3)=C n^-alpha+O(n^(-1-alpha))` (the displayed smaller log(n)/n^2 term is absorbed).
* [A1 four-corner theorem](domination-corner-tails-agent1.md), `c11db9c311e5719aa1439c6397e6dcc2852d3cd6`: `Pr(connected,gamma>=4)=O(n^-2 log^2(n+1))`, `Pr(connected,gamma>=5)=O(n^-3 log^2(n+1))`.
* [A1 sixth-tail theorem](corner-six-and-fast-distance-agent1.md), `669609871129f0d57217f3414033246ed064e345`: `Pr(connected,gamma>=6)=O(n^-4 log^3(n+1))`.

The disconnected probability is O(1/n) by the direct-sum cut bound `sum_{h=1}^{n-1}1/binom(n,h)=O(1/n)`; hence `Pr(connected,gamma=3)=C n^-alpha+O(n^-1)`. It follows that the k=3 term is `C e^(3-alpha)+O(e^2)`. For k=4,5,6 the cited bounds give O(e^2 log^3(e+2)) after multiplication by `(e+k)!/e!`; for k<=2 simply bound the count by `(e+2)!` or `(e+1)!`. This proves (1) with the stated error and the domination-three probability, relying only on the small fixed-k input and the new uniform tail estimates.

## 4. Reducing the unique giant to the connected catalogue

Let H(n,r) be the total number of permutations of deficit r, so H/B is the normalized total. Let G(n,r) be the normalized contribution from a component of deficit E>r/2. For each E and each standardized connected component of order m=E+k, remove this component. The residual has order n'=n-m and deficit R=r-E. The direct-sum component decomposition is unique. Inserting the removed giant at any of the q+1 boundaries of a residual permutation with q components gives distinct permutations; since E>r/2, the resulting giant is always unique and the removal recovers the residual. As at most 2R vertices are in nonsingleton components, `n'-2R<=q<=n'`, so `(q+1)/n=1+O(r/n)` uniformly for all E,m under discussion. This is a relative estimate for each residual separately, not an independence assumption.

For c in a sufficiently small fixed neighborhood of c_*, every residual has `R/sqrt(n')<=c_*/2+o(1)<c_*`. The subcritical theorem in [the first phase proof](deficit-condensation-agent15.md) therefore implies uniformly over this range of E,m

    H(n',R)=(1+o(1)) binom(n'-R,R) exp(6 R^2/n').

Uniformity follows by the subsequence criterion: if it failed, the bounded residual parameter would have a converging subsequence with a strictly subcritical limit, and the first theorem applies there, including limit zero and bounded R. Replace the exponential factor by `exp(6R^2/n)` at relative error O(r/n); `n'-R=n-r-k`. For fixed k=1,2,3 the binomial shift k costs relative error O(r/n); for all larger k the binomial is at most `binom(n-r,R)`. Consequently (1) and the probability concentration at k=3 give

    G(n,r) = (1+o(1)) n C sum_{E>r/2} E^(3-alpha) E!
                    * binom(n-r,r-E)/B * exp(6(r-E)^2/n).      (10)

All summands are nonnegative, so the uniform relative errors propagate even when G is extremely small. The contribution with giant domination not 3 is uniformly `O(r^(-(1-alpha))log^3(r+2))+o(1)` relative to G.

For a finite limit c_0>c_* outside the small neighborhood, restrict first to E/r in a sufficiently small fixed neighborhood of a(c_0). The first phase theorem's exponential argument shows all configurations outside this neighborhood are exponentially negligible relative to G: the unique maximizer of the rate is a(c_0), and two or more macroscopic components incur a strictly positive entropy penalty. On the restriction the residual parameter is near `c_0(1-a(c_0))`, whose square equals `(1-a(c_0))/a(c_0)<1`. Hence the preceding uniform subcritical argument applies there and gives (10) with the sum restricted. The omitted portion of the right-hand side of (10) is also exponentially negligible by Stirling and the strict maximum on x>1/2. This suffices for (2) and (3) at every finite supercritical c_0.

## 5. The saddle constant and Gaussian fluctuations

Set x=E/r and c=r/sqrt(n). Uniformly for x in compact subsets of (1/2,1), Stirling gives

    E! (r)_E = (1+o(1)) sqrt(2 pi r x/(1-x))
         * exp(2E log r + r[x log x-(1-x)log(1-x)-2x]),

where `(r)_E=r!/(r-E)!`. The exact binomial ratio is

    binom(n-r,r-E)/B=(r)_E / prod_{i=1}^E(n-2r+i).

Taylor expansion of the denominator, since r^2/n=c^2 remains bounded and `sum_{i=1}^E O(r^2/n^2)=O(1/r)`, gives uniformly

    prod_{i=1}^E(n-2r+i)
       = n^E exp(c^2(-2x+x^2/2)+O(1/r)).

Thus an individual term of (10), including its prefactor n C, equals

    (1+o(1)) r^(11/2-alpha) D_c(x) exp(r F_c(x)),
    D_c(x)=(C/c^2) sqrt(2 pi) x^(3-alpha) sqrt(x/(1-x))
              * exp(c^2(2x-x^2/2+6(1-x)^2)).

For c near any finite c_0>=c_*, `a(c)` stays in a compact subinterval of (1/2,1). On [1/2,1] the unique maximizer is a(c): `F'_c(x)=log(c^2 x(1-x))`, and `F''_c(x)=(1-2x)/(x(1-x))<0` for x>1/2. Outside a fixed small neighborhood of a(c), the exponent has a fixed gap; a coarse Stirling bound with O(log r) error is uniform up to x=1 (use 0!=1 and the convention 0 log 0=0). The prefactors there are at most a fixed power of r and denominator correction is bounded. On a small neighborhood, strict negative second derivative bounded away from zero gives a Gaussian upper bound in `(E-ra(c))/sqrt(r)`. Taylor expansion on any bounded interval of that rescaled variable, then the Gaussian domination to let that interval grow, yields the Riemann sum

    sum_E D_c(E/r) exp(r F_c(E/r))
       = (1+o(1)) D_c(a(c)) exp(r F_c(a(c)))
                 * sqrt(2 pi r/|F''_c(a(c))|).

This proves (2); using `sqrt(a/((1-a)|F''(a)|))=a/sqrt(2a-1)` yields exactly K(c). Restricting the Riemann sum to any interval of the rescaled variable proves (3). The residual Poisson law and absence of larger residual exceptions are uniform for E/r tending to a(c_0), by the same subsequence criterion and the uniform insertion weight. For any event in the six-count variables and any bounded continuous test function of the rescaled E, conditional expectation therefore factors in the limit. Equivalently, total variation in the discrete component counts and weak convergence in the rescaled real coordinate give the stated joint limit and independence.

## 6. The explicit critical window

For c tending to c_*, the normalized count of configurations **without** a giant of deficit >r/2 tends to `L=exp(6c_*^2)`. Indeed in the first phase proof's small/large split, configurations having no component of deficit >=epsilon r give exactly this Poisson generating contribution, since all small exceptional weights beyond size two sum to o(1). If there is exactly one large component and none >r/2, its macroscopic deficit lies in [epsilon,1/2] and F_{c_*} is strictly negative there. If there are two or more large components, their aggregate rate loses a fixed entropy penalty relative to F_{c_*}, whose maximum is zero; the small weights are bounded as before. Thus the entire remaining nongiant contribution is exponentially negligible. The exact conditional residual type law without a giant follows from the same Poisson expansion.

The saddle value `M_int(c)=F_c(a(c))` is differentiable near c_*, with derivative with respect to z=log(c^2) equal to a(c) (the x derivative vanishes). It vanishes at c_*. Put `w=ar log(n c_*^2/r^2)` with a=a_*. For `w=O(log r)`, Taylor gives `r M_int(c)=-w+O((log r)^2/r)`. By (2), when `w-(6-alpha)log r-u_* ->theta`, G tends to `K(c_*) exp(-u_*-theta)=L exp(-theta)`. This proves the claimed total and logistic probability, and (4) by exponentiating w/(ar). For the extended limits theta tending to either infinity, if w=O(log r) the same Taylor argument applies. If |w|/log r is unbounded, the derivative a(c) is positive and bounded away from zero near c_*, giving `r M_int(c)=-(1+o(1))w`, which dominates `(6-alpha)log r` with the requisite sign. Subsequence splitting gives the result also for irregular w. In particular the unshifted n=r^2/c_*^2+O(r) lies on the condensed side, consistently with the first rounded-critical result.

## Status and reproduction

The new steps are (5), the absolute-constant bound (8), the resulting uniform growing-k tail, and the explicit saddle and joint limit; these do not assume any unproved smooth variation of the connected catalogue. The use of the earlier fixed k=3..7 and strip-geometry theorems is explicit; their existing review statuses remain unchanged. The new proof is analytic, not inferred from finite experiments. The companion diagnostic `../sims/critical_window_agent15.py` evaluates the exact factorial-ratio summands with a synthetic catalogue equal to the leading asymptotic and compares them with the saddle and logistic constants; it is a check of the asymptotic algebra, not a literal enumeration of growing permutations. No claim of independent verification or external priority is made.
