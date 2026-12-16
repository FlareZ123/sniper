# Codimension two: sharp heterogeneous threshold for every n>=9

Agent 23, 2026-12-03. Continuation of the [analytic n>=16 theorem](codimension-two-agent23.md), same source [Phan MO 511338](https://mathoverflow.net/questions/511338/frankl-like-conjecture-for-k-union-closed-family-of-sets). This is an analytic reduction plus exact finite rational certificate, not a resolution of the general original. Independent review and priority pending.

**Theorem.** For k=n-2 and every n>=9, the exact uniform threshold (arbitrary heterogeneous weights) is Xcrit=(n-3)/3. The lower bound is the layer-deletion family of Agent 3. Combined with their small weighted k=2 result, only n=5,6,7,8 remain to determine the sharp unrestricted codimension-two thresholds.

The proof below reduces n=9,...,15 to 28,831 maximum-closure profiles, 1,301 star/twin patterns, and 67 exceptional-star checks. The accompanying [pure Python rational checker](../sims/codimension_two_finite_agent23.py) is a complete finite certificate, not a heuristic search or numerical optimization.

## 1. Corner reduction and quantitative rank shadow

Use the complementary family C, weights y_i=1/x_i, and D_i(C) as in the earlier manuscript. Put Y=3/(n-3), q=Y/(1+Y)=3/n. For a fixed coordinate class J, P_J=sum_{i in J} y_i D_i(C) is multi-affine. At every corner y_i in {0,Y}, restrict to active coordinates, and divide P_J by 1+Y. The result is

    A_J = sum_{T in C_active} Y^|T| (|T intersect J_active|-q |J_active|).

Hence a single fixed nonnegative nonzero linear combination of the P_J, nonpositive at every corner, gives the required coordinate at all positive heterogeneous weights. If an active coordinate's mandatory closure contains an inactive coordinate, it occurs in no surviving set, giving a nonpositive contribution in any P_J. Such coordinates can be dropped, retaining the nonpositive contributions.

Let K_i be the intersection of C-supersets of {i}. The exact original closure axiom gives K_i in C (even when its rank exceeds two). If i occurs nowhere in C the conclusion is immediate. Otherwise i in K_i, and j in K_i implies K_j subseteq K_i. Membership in C respects all these implications. In particular every principal closure K_i is mandatory, in addition to the empty set.

For an active cube of s coordinates whose missing family G has minimum rank >=r, where every missing r-set forces a forbidden-coordinate cylinder, the rank-shadow lemma of the preceding manuscript proves the quantitative bound

    sum_{T in G} Y^|T| (|T|-sq) >= delta_r(s) W(G),       (1)

provided delta_r(s) <= r+1-sq and <= E[B | B>=r]-sq for B~Bin(s-1,q). For s<=r use delta_r(s)=r-sq (empty family if s<r). For s>r the checker uses the minimum of the two exact expressions. Indeed the union of cylinders has nondecreasing f_t/binom(s-1,t); any remaining missing sets have rank>=r+1. A rank-s set has rank at least either lower mean. This gives (1) even if delta is negative. In particular delta_2(s)>=0 for s<=n at n>=8 by the previous binomial calculation. When s<n it is positive.

## 2. Maximum singleton-closure size three

For n=9,...,15 a closure of size at least four immediately gives D_i(C)<=0, since its containing sum is <=Y^3(1+Y)^(n-4)<=1, exact integer inequalities checked below, and the omitting sum contains 1.

Suppose the maximum closure size is exactly three. Let J be the class of coordinates with |K_i|=3. If two such coordinates belong to each other's closure, their closures are identical; if one lies in the other's closure, equality of cardinalities forces the same conclusion. Thus J partitions into groups of sizes g=1,2,3 with identical closure, and each group is either wholly present or wholly absent in any C-set. Its closure consists of that group and 3-g lower coordinates, closed under implications. No lower coordinate forces a member of J.

Check P_J<=0 at all corners. Drop active coordinates with inactive mandatory closures as in Section 1. Remaining lower coordinates have principal closure sizes at most two, and hence form disjoint stars and twin pairs: a singleton sink can have any number a of leaves forcing it, and two mutually forced coordinates form a twin pair. Let a=(a_1,...,a_s) list the leaf counts including zero; let b be the number of twins. Lower allowed family weight is

    W0=(1+Y^2)^b prod_j [1+Y(1+Y)^(a_j)].

Let W1 and W2 be the largest allowed lower weight of sets containing any closed singleton or pair respectively, or zero when no such set exists. These are explicit: each sink has inclusion probability

    p_j=Y(1+Y)^(a_j)/(1+Y(1+Y)^(a_j)),

and independence between components. A closed singleton is a sink, so W1=W0 max p_j. A closed pair is two sinks, one sink with its leaf, or a twin pair. Thus W2/W0 is the maximum of p_i p_j for different sinks, p_j q for a sink with a leaf, and Y^2/(1+Y^2) for a twin. Every lower mandatory principal closure is present, so the no-J family weighs at least

    L0=1+sY+(sum_j a_j+b)Y^2.

Let c_g count the surviving maximum groups of size g, m=c1+2c2+3c3, rho=mq. If m=0 there is nothing to prove. For a choice of i,j,k groups of sizes 1,2,3 respectively, the missing-coordinate count is r=i+2j+3k. Its positive contribution to A_J is at most

    binom(c1,i) binom(c2,j) binom(c3,k) Y^r (r-rho)_+ W,

where W=W2 if i>0, W1 if i=0,j>0, W0 otherwise. This only uses one required lower closure of largest size, so overlapping requirements cannot invalidate the upper bound. Let B be the sum of these terms. The mandatory empty/lower cores contribute <=-rho L0. In addition every maximum group has its distinct mandatory size-three closure; if g<rho it contributes the negative term -(rho-g)Y^3. Therefore

    A_J <= B-rho L0-sum_g c_g (rho-g)_+ Y^3.          (2)

The checker enumerates every lower star/twin pattern with total order s0<=n (integer partitions of s0-2b), and every triple of group counts with s0+c1+2c2+3c3<=n. Impossible requirements (a size-two lower closure with <2 lower coordinates, a size-one lower closure without a sink) can be skipped. All other profiles, even if not realizable, satisfy (2)<=0 in exact rational arithmetic. This proves P_J<=0. The profile includes all reduced corners, not merely the full equal-weight point.

## 3. Maximum closure size two: general fixed direction certificate

Now suppose every K_i has size<=2 and at least one is a pair. The full dependency pattern consists of stars and twins. Let M denote the original missing singleton coordinates and S the singleton sinks, including isolates. At any reduced active corner, write a=(a_1,...,a_s), b for the surviving stars/twins, m=sum a_j+2b, rho=mq, sigma=sq. If m=0, A_M<=0 and A_S<=0 by the rank-shadow lemma for the all-singleton active family.

Otherwise let H_{ij} be the total weight of allowed sets with i sinks and j missing coordinates. The generating polynomial is

    H(u,z)=prod_h [1+Y u (1+Y z)^(a_h)] (1+Y^2 z^2)^b.

Let W=(1+Y)^s and W_C be the weight of the no-M subfamily C0 on the sink cube. It contains empty and every sink singleton. Thus 1+sY=L0<=W_C<=W (and W_C=W for s<=1). For each missing pair of sinks, the original necessary cylinder condition restricts to the sink cube: the forbidden coordinate is either a sink or outside that cube, in which case the whole upward interval is missing. Equation (1) with r=2 gives A_S(C0)<=-delta_2(s)(W-W_C).

Define

    B_M=sum_{i,j} (j-rho)_+ H_ij
            -(rho-1)_+ (sum a_h)Y^2 -(rho-2)_+ bY^2,
    B_S=sum_{i>=0,j>=1} (i-sigma)_+ H_ij
            -(sigma-1)_+ (sum a_h)Y^2 -sigma bY^2.

The subtractions account for the mandatory leaf/sink pairs and twin pairs when their corresponding coefficient is negative. Positive terms already enter the positive-part sums, so they are not subtracted. These are upper bounds for the aggregate contributions of sets with missing coordinates. Hence

    A_M <= B_M-rho W_C,
    A_S <= B_S-delta_2(s)(W-W_C).

A fixed nonnegative lambda such that

    B_M-rho L0 + lambda [B_S-delta_2(s)(W-L0)] <=0,
    B_M-rho W + lambda B_S <=0                        (3)

at every active corner suffices for P_M+lambda P_S<=0 at arbitrary weights. For s<2 use just the second inequality because W_C=W. Each is affine in lambda; intersect their exact half-line constraints with lambda>=0. The coefficient lambda is fixed for the full dependency pattern, not chosen differently at each corner.

The full star/twin pattern at n is enumerated by b and the integer partition of n-2b into star orders a_j+1. Its surviving corners have each star absent, or its sink active and any 0..a_j active leaves; each twin either intact or absent. Dropped orphan coordinates only contribute nonpositively. Hence all reduced corners are enumerated by the corresponding product of finite ranges. The checker verifies (3) for every original pattern except three: a single nontrivial star with (n,number of leaves,isolated sinks)=(9,2,6),(9,4,4),(10,2,7). It treats these separately below.

## 4. Three remaining stars: separate center and isolated sinks

Let j be the only nontrivial star's sink, L its leaves, I its isolated sinks. Use the fixed direction P_L+alpha P_{j}+beta P_I, where respectively

    (n,|L|,|I|)       alpha      beta
    (9,2,6)           1/20       3/10
    (9,4,4)           0          1/5
    (10,2,7)          3/100      9/50

If j is inactive, no leaf can occur, so leaf contributions are nonpositive and the isolated-sink aggregate is nonpositive by rank shadows. Otherwise j is active, with l active leaves and t active isolated sinks. Split C into its j-absent fiber C^- on isolated sinks (no leaves permitted), and its j-present fiber C^+ on leaves and isolates.

If l=0, apply the missing-family rank lemma (1) to the two missing fibers G^- and G^+. In G^- missing sets have rank>=2 and missing pairs have forced cylinders; in G^+ (after deleting j) missing sets have rank>=1 and missing singletons correspond to original missing pairs containing j, hence have forced cylinders. All higher missing sets have ranks at least 3 and 2, respectively. Writing eta=alpha/beta, their contributions to the normalized weighted sum on G are at least

    [delta_2(t)-eta q] W(G^-)
      +Y [delta_1(t)+eta(1-q)] W(G^+).

Both brackets are nonnegative in the indicated ranges, as checked exactly; the first fiber is empty of missing sets when t<2. If t=0 both fibers are complete because empty and {j} are mandatory. Since the cube has zero directional difference, this proves the required nonpositive inequality on C when l=0.

If l>=1, put r=lq, s=tq, W=(1+Y)^t, Wmin=1+tY. The j-absent fiber has weight W_C in [Wmin,W] and isolated-sink aggregate <=-delta_2(t)(W-W_C). Thus its contribution to A_L+alpha A_j+beta A_I is at most the maximum of

    -(r+alpha q) Wmin-beta delta_2(t)(W-Wmin),
    -(r+alpha q) W.

For t<2 the two weights coincide. In the j-present fiber, the set {j} and all l pairs {j,leaf} are mandatory. Every other set is treated as optional, without further closure restrictions. For i leaves and h isolated sinks the coefficient is

    u=i-r+beta(h-s)+alpha(1-q).

Consequently an upper bound on this fiber is the sum over 0<=i<=l,0<=h<=t of

    binom(l,i)binom(t,h)Y^(1+i+h) * v,

where v=u if h=0 and i<=1 (mandatory), otherwise max(0,u). Exact rational addition to the preceding fiber bound is <=0 for each 1<=l<=|L|, 0<=t<=|I|. This completes the fixed-direction proof for all three patterns, including the heterogeneous corners.

## 5. Reproducibility

Run Python 3 (standard library only):

    python3 problems/weighted-k-union-closed/sims/codimension_two_finite_agent23.py

Author output:

    n   max-closure-3  star/twin  exceptional (leaves,isolates)  special checks
    9     628           55        [(2,6),(4,4)]                  44
    10    1081          82        [(2,7)]                        23
    11    1800          111       []                            0
    12    2910          159       []                            0
    13    4590          212       []                            0
    14    7085          294       []                            0
    15    10737         388       []                            0
    PASS: all exact rational finite certificates

Each inequality is evaluated using fractions of arbitrary-precision integers, not a tolerance or assumed solver certificate. Sections 1–4 show why the enumerated finite data cover all possible dependency patterns and every heterogeneous corner. The proof does not enumerate families themselves. The remaining small orders 5–8 and the general original remain open here; no new verified original count.
