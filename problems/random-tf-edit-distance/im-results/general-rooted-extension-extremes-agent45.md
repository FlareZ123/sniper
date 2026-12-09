# General rooted-extension maxima in dense random graphs: all leading terms, balanced limiting laws, and complete two-root classification

Agent 45, 2026-11-30. Candidate analytical results extending the Fig. 2 solution from issue #39. This addresses the general question in Vakhrushev–Zhukovskii, arXiv:2306.06243 §1 and §5, for every fixed density p∈(0,1) at leading order, and gives exact nondegenerate limit laws for the variance-balanced class, sums of balanced connected components, and every graph with at most two roots. The general unbalanced case with three or more roots is still open at the fluctuation scale.

## 1. Rooted extensions and reduction

Fix a graph H with k≥1 ordered roots, t≥1 expansion vertices, f edges among the expansion vertices, and m_B expansion vertices whose set of root neighbors in H is exactly B⊆[k]. The root-root edges are ignored in the source's extension convention; the expansion embeddings need only preserve edges, not nonedges. Let A be the number of automorphisms fixing the roots pointwise. Assume every root has an expansion neighbor. A nongrounded root can be discarded when taking the maximum, since its inclusion only excludes O(n^(t-1)) embeddings; for an entirely ungrounded pattern the first-order theorem below is inapplicable.

Let p∈(0,1) be fixed, r=p(1-p), m=n-k, theta=√r/p, and

    K=p^(f+Σ_B |B|m_B)/A,
    w_U=theta^|U| Σ_{B⊇U} m_B     (∅≠U⊆[k]).

In particular every singleton weight is positive, and all weights are nonnegative. For any ordered distinct placement P of the roots, define global centered feature

    F_J=(n-|J|)^(-1/2) Σ_{v∉J} ∏_{i∈J} [(A_iv-p)/√r],
    L(P)=Σ_{∅≠U⊆[k]} w_U F_{P(U)}.

Then, uniformly over all placements,

    X(P)=K m^t+K m^(t-1/2)L(P)+O_P(n^(t-1) log n).        (1)

Here X(P) counts rooted non-induced copies, with the expansion automorphism divisor A. For labeled embeddings simply take A=1.

Proof. Given all edges incident to the roots, let C_B count exterior vertices adjacent to every root in B (C_empty=m). Ignoring collision exclusions, there are ∏ C_B^(m_B) ways to choose labeled expansion vertices. At most O(n^(t-1)) assignments violate injectivity. Each injective assignment has conditional probability p^f of the required exterior edges, giving conditional expectation p^f/A times this product, up to O(n^(t-1)). Changing a single exterior edge affects at most O(n^(t-2)) assignments for t≥2. McDiarmid's bounded differences inequality gives an O_P(n^(t-1)√log n) error uniformly over n^k root placements (choose the multiplicative constant large enough before the union bound); for t=1 the conditional count is deterministic. Uniformly C_B=m p^|B|+O_P(√(n log n)) by bounded-summand concentration. Expanding the product around these means leaves a quadratic error O_P(n^(t-1)log n). On writing each adjacency bit as p+√r times its centered standardized bit, the linear term from C_B/(m p^|B|) is m^(-1/2)Σ_{∅≠U⊆B}theta^|U| F^ext_{P(U)}. Summing gives exactly w_U. The exterior scores differ from the displayed global scores by deterministic O(n^-1/2) because removing at most k terms and changing the normalization by O(1) has that effect for bounded summands. This proves (1). Uniformity also holds for p in a fixed compact subinterval of (0,1).

Consequently the limit law of the extension count at scale n^(t-1/2)/√log n is determined entirely by the multiplicities m_B, not by the internal expansion edges except through K. The projection error in (1) divided by this scale tends to zero.

## 2. Orthogonal moderate deviations

For a fixed finite set of roots, using only exterior vertices, the centered-feature vector of any distinct nonempty actual subsets is a normalized sum of independent bounded vectors with covariance identity. Indeed distinct centered Bernoulli monomials are orthogonal, because a coordinate appearing once has mean zero. All constants below may depend on fixed root counts and p. If U0=√(2 log n), the log mgf at vector parameter λ=O(U0) is

    log E exp(λ·F)=||λ||²/2+O(U0³/√n)=||λ||²/2+o(1).

This follows by Taylor expansion of the single-exterior-vertex cumulant function. Its gradient and Hessian differ from λ and I by O(U0²/√n) and O(U0/√n), respectively. The same statements hold after conditioning on the finitely many internal edges or deleting additional fixed endpoints, with deterministic O(n^-1/2) score offsets. Bounded independent nonidentically distributed summands give analogous variance-weighted statements.

We record three consequences, including their precision needed later.

(i) For a standardized linear score H and z between positive fixed multiples of U0, P(H>z)=(1+o(1))φ(z)/z, uniformly. More generally the Gaussian upper tail with the correct variance applies when variance is bounded above and away from zero. To prove this, tilt by the positive parameter giving mean z (for a standardized sum), whose value is z+O(z²/√n). The tilted variance tends to 1. The exponent after undoing the tilt is -z²/2+o(1), and the remaining factor is the expectation of exp(-λW)1_{W>0} for a centered tilted variable W with variance near 1. Berry–Esseen error O(n^-1/2), integrated against this bounded-variation kernel, is o(1/z), and the Gaussian integral is asymptotic to 1/(√(2π)z). Variance errors o(1/log n) and offsets O(n^-1/2) are negligible in relative error.

(ii) Let F have the identity covariance vector above, c a unit vector, H=c·F, and z~C U0. Under H>z, the vector F-zc converges weakly to G=(I-cc^T)Z, for Z a standard normal vector. The assertion holds jointly for any finite family of linear inequality caps whose limiting boundaries have zero probability under G. Use the same scalar tilt along c. After centering, tilted covariance tends to I and the mean offset from zc is o(1). The fixed-dimensional convex-set Berry–Esseen bound (Bentkus, Theory Probab. Appl. 49 (2005), 311–323, DOI 10.1137/S0040585X97981123) gives error O(n^-1/2) for each intersection of a half-space or polytope with a first-coordinate interval. Integrating over the first coordinate against exp(-λW) incurs the same error. Under the approximating Gaussian the weighted first coordinate is O_P(1/z), while its orthogonal complement tends to independent standard normal on c^⊥. Divide by the unweighted cap-free tilted integral of order 1/z and use continuity of the limiting inequalities. In particular singular families of subprojections pose no problem: apply Berry–Esseen in the full feature space, with covariance I before tilting.

(iii) For any fixed nonnegative vector x with d coordinates, the thin-box event F_j∈[x_j U0,x_j U0+1/U0] for all j has probability

    (1+o(1)) C_x U0^(-d) n^(-||x||²),
    C_x=(2π)^(-d/2) ∏_j ∫_0^1 exp(-x_j y)dy >0.

Tilt the full vector by U0 x. The mean error O(U0²/√n) is o(1/U0), covariance tends to I, and undoing tilt gives exponent -||x||² log n+o(1). Within the box change variable y=U0(F-U0x). The tilted Gaussian density is asymptotically (2π)^(-d/2) uniformly there. The exponential weight is ∏exp(-x_j y_j). Integrate the product bounded-variation weight by successive one-dimensional integrations by parts against rectangular probabilities; the convex-set Berry–Esseen error contributes O(n^-1/2)=o(U0^-d). The proof is unchanged by perturbing each box endpoint by O(n^-1/2), yielding the same relative asymptotic. This last relative stability is needed for the disjoint-tuple second moment.

## 3. Leading maximum for arbitrary weights

For nonnegative weights w_U with w_{i}>0 at every singleton, define

    V(S)=Σ_{∅≠T⊆S} w_T², V(∅)=0.
    Fmax=max { Σ_T w_T x_T : Σ_{∅≠T⊆S} x_T²≤|S| for every nonempty S⊆[k] }.

**Theorem A.** For the projected statistic of Section 1,

    max_P L(P)/U0 → Fmax   in probability.

There is an explicit finite greedy formula for Fmax. Starting A_0=∅, choose B_j to be the largest (by inclusion) nonempty subset of [k] minus A_(j-1) maximizing

    rho_j = [V(A_(j-1)∪B_j)-V(A_(j-1))]/|B_j|,

and put A_j=A_(j-1)∪B_j. Continue to A_l=[k]. Then rho_1>rho_2>...>rho_l>0 and

    Fmax=Σ_j |B_j|√rho_j.                                  (2)

For the extension count, (1) gives the exact leading correction
    [max X-Km^t]/[K m^(t-1/2)√(2 log n)] → Fmax.

Proof of upper bound. For each S and each placement of S, apply a finite net of unit directions to the active feature vector on S. The quadratic mgf yields, for any fixed ε>0, probability at most O(n^(-|S|-c_ε)) that its squared norm exceeds (1+ε)|S|U0²; the net resolution can be chosen small enough for this exponent. There are O(n^|S|) placements. Union bound over the finitely many S gives all the constraints in the definition of Fmax up to factor 1+ε with high probability. Scaling by (1+ε)^(-1/2) gives the bound, then let ε↓0.

Proof of lower bound. It suffices to use nonnegative x because w_U≥0, and to approximate any feasible x by scaling it toward zero so all nonempty subset inequalities are strict. Count ordered placements whose active features lie in the thin boxes in Section 2(iii). The first moment is asymptotic to (n)_k C_x U0^(-d)n^(-||x||²), diverging since ||x||²<k. For disjoint pairs of placements, condition on all their internal edges and compute over the exterior of their union. The relative thin-box probability is unchanged by bounded offsets, and exterior vectors factor, so disjoint pairs contribute (1+o(1)) times the squared first moment. For an overlap of s≥1 vertices, keep one occurrence of each actual feature, with its target x coefficient. The squared norm of these coefficients is at least 2||x||²-Σ_{T⊆S}x_T² for the intersection S in the second placement, because only features contained in S can be repeated. The joint thin-box event forces the retained linear form above its squared norm times U0 minus O(n^-1/2). Chernoff therefore bounds its probability by n^(-2||x||²+Σ_{T⊆S}x_T²+o(1)). There are O(n^(2k-s)) such placements, and strict feasibility gives an exponent loss s-Σ_{T⊆S}x_T²>0. This covers even identical underlying root sets (s=k). Their contribution relative to the squared first moment vanishes, absorbing the polylogarithmic prefactors. The variance divided by the squared mean tends to zero. Hence some placement satisfies the boxes with high probability, giving L(P)≥U0Σw_T x_T. Approximation proves the lower bound.

Proof of greedy formula. V is supermodular: each nonnegative weight square contributes on sets containing its index T, and those indicator functions are supermodular. For fixed A, the residual f(B)=V(A∪B)-V(A) is supermodular on the complement, f(∅)=0. Two maximizing-density sets B,C have maximizing union since

    f(B∪C)+f(B∩C)≥f(B)+f(C)=rho(|B∪C|+|B∩C|),

and each summand is at most the corresponding density upper bound. Thus the largest maximizing set is well-defined. If the next density were ≥rho, adding its set to the previous maximizing set would improve the density or contradict largest inclusion. Singleton positivity ensures each density positive. For nonempty T let level j(T) be the first j with T⊆A_j, and set x_T=w_T/√rho_j(T). This is feasible: for each S and level j, the sum of w_T² over T⊆S at that level is at most V(A_(j-1)∪(S∩B_j))-V(A_(j-1))≤rho_j|S∩B_j|. Sum after division by rho_j. Also Σ_{j(T)=j}x_T²=|B_j|, so x attains the value in (2).

To see optimality, for any feasible y use w_T=√rho_j x_T and 2x_T y_T≤x_T²+y_T². The weighted sum Σ_j√rho_j Σ_{j(T)=j} y_T² is at most Σ_j√rho_j |B_j|: expand it by summation by parts as the positive differences of the decreasing √rho_j times the prefix sums Σ_{T⊆A_j}y_T²≤|A_j|, plus the final term. Equality holds for x. Thus no y improves (2), proving the theorem.

## 4. Balanced exact limiting laws for arbitrary root counts

The following theorem concerns also arbitrary real signed scores, not just extension weights. Let c_U be a coefficient vector of squared norm one on nonempty subsets of [k]. Write d(S)=Σ_{U⊆S}c_U². Call it variance-balanced when

    d(S)≤|S|/k for every proper nonempty S⊂[k].

Let C be the family of proper nonempty *critical* subsets with equality. Let Γ be the coordinate-permutation group preserving the full coefficient array, including zeros. There are M=(n)_k/|Γ| distinct oriented-placement classes (quotient by Γ); the global feature score H(P)=Σ c_U F_{P(U)} is identical inside each class. Define h=B(M) where B(N)=√(2 log N)-(log log N+log(4π))/(2√(2 log N)).

Let Z=(Z_U)_U be independent standard normals, and G=Z-c(c·Z). Define

    I=Pr(Σ_{U⊆S} c_U G_U≤0 for every S∈C).                 (3)

If C is empty set I=1.

**Theorem B.** The upper process of h(H(P)-h), one point per placement class, converges to a Poisson process of intensity I exp(-x)dx. For I>0 the maximum cdf is exp(-I exp(-x)). For I=0 the normalized maximum tends to -∞ in probability. For any fixed finite collection of variance-balanced types, after identifying normalized coefficient vectors that agree up to a coordinate permutation, the processes are asymptotically independent. With high probability all extreme placements across these types above fixed cutoffs have disjoint underlying root sets.

In particular if a nonnegative extension coefficient vector is balanced, and its support hypergraph on the roots is connected, then I>0. Here support edges are those nonempty U with w_U≠0 (singletons are permitted; connectivity means connectivity through the edges of size at least two). Thus all such connected patterns have a Gumbel law with explicit centering shift log I. The actual extension maximum follows from (1), even if Γ is larger than the automorphism group of the original rooted H.

### 4.1 Good caps and marginal intensity

Fix a type and a threshold z=h+x/h, so z=√k U0+O(log log n/U0). For each critical S define the normalized subprojection H_S=(Σ_{U⊆S}c_U F_{P(U)})/√d(S). Impose

    H_S≤√|S| U0-ε,    ε=(log n)^(-1/4).

For every fixed critical S there are O(n^|S|) possible placements of this subscore, and by the one-dimensional moderate deviation estimate, the probability that any exceeds √|S| U0 is O(1/U0)=o(1). Further, under H>z, Section 2(ii) gives a continuous Gaussian limit for H_S-√d(S)z, with variance 1-d(S)>0, and √d(S)z=√|S| U0+o(1). Hence the probability for an extreme score with H_S between the two caps is o(1/M). Summing over all placement classes shows that imposing the lower caps removes no extreme placement above a fixed cutoff with high probability.

Also impose individual caps for every nonzero coefficient,

    sign(c_U) F_{P(U)}≤√k|c_U| U0+(log n)^(1/4).

These remove no extremes with high probability: the joint covariance of H and the signed feature is d=|c_U|. For d<1, Chernoff on these two coordinates at the thresholds z,A gives exponent z²/2+(A-dz)²/[2(1-d²)]; both multipliers are positive eventually. The extra exponent is Θ(√log n) whereas z²/2=k log n-O(log log n). If d=1 the signed feature equals H and its larger threshold alone has exponent improvement of order (log n)^(3/4). Thus each bad probability is o(n^-k). These estimates hold after bounded offsets.

By Section 2(ii) all critical inequalities jointly converge under the tail to those defining I, with zero-probability individual boundaries, even if the subprojections are mutually singular. The good-score marginal is therefore M P(H>z,good)→I e^(-x), including the case I=0.

### 4.2 Overlap factorial moments: sequential feature retention

Consider any fixed tuple of extreme placement classes across the finite set of types, first with distinct underlying root sets. Use the exterior of the full endpoint union (all scores change by O(n^-1/2)). Order the placements, and for each actual feature retain its first nonzero coefficient occurrence. Scale the ith score inequality by √k_i, making its coefficient vector d_(i,U)=√k_i c_(i,U) of squared norm k_i, and its threshold k_i U0+O(log log n/U0).

For a new placement i let S_i be the subset of its root coordinates mapped to vertices already present in previous placements. Any discarded feature occurrence lies inside S_i. Its lost squared weight, summed over discarded occurrences, is at most k_i d_i(S_i)≤|S_i| (also valid for empty and full S_i). The squared norm V0 of all retained coefficients consequently satisfies V0≥Σ_i(k_i-|S_i|)=v, the total number of endpoints. If any loss inequality is strict, then V0≥v+c for a fixed positive constant (finitely many types and patterns). Using individual good caps, the sum of discarded terms is at most the sum of their squared coefficients times U0 plus O((log n)^(1/4)); subtracting from the total lower thresholds gives retained linear form ≥V0 U0-o(U0). Its variance is V0 by orthogonality. Chernoff at parameter U0 gives probability n^(-V0+o(1))=o(n^-v).

If no loss inequality is strict, every S_i with 0<|S_i|<k_i is critical and **all** its nonzero subprojection features were discarded. The discarded term for that placement is then exactly √k_i times its subprojection, at most

    |S_i| U0 - √|S_i| ε + O(n^-1/2)

by the critical cap. If S_i is full, equality of loss means every nonzero occurrence is discarded and no new vertices or features appear; omit that entire redundant event from the retained lower-bound sum. Empty S_i requires no subtraction. If distinct underlying root sets overlap, order two intersecting distinct sets first, putting the smaller first in the nested case. The second then has a nonempty proper S_i, and therefore supplies a positive improvement c ε. All remaining terms use the exact critical cap or no subtraction, so the retained form is at least V0 U0+c ε-O(log log n/U0). Here V0=v. Chernoff at U0 gives

    P(joint good tails)≤n^-v exp(-c ε U0+O(log log n)+o(1))=o(n^-v),

since ε U0 grows as (log n)^(1/4). This is the borderline argument; treating each lost feature separately in the equality case would not suffice.

If two different placement classes use the same underlying root set, first keep one representative per set. If distinct underlying sets overlap, the preceding bound suffices with the same endpoint count. Otherwise the underlying sets are disjoint, hence factor conditional on internal edges. Within a set carrying two different classes/types, the two normalized coefficient arrays on actual features are distinct (identical arrays were quotiented or identified). Their correlation ρ<1; Chernoff on the sum gives probability n^(-2k/(1+ρ)+o(1))=o(n^-k) for ρ>-1, and if ρ=-1 the simultaneous positive thresholds are impossible up to bounded offsets. Other sets contribute O(n^-k). This proves a negligible contribution for every overlap pattern.

There are O(n^v) embeddings per fixed pattern, hence every overlapping tuple contributes o(1) to mixed factorial moments. Disjoint root sets factor after conditioning on edges in their union; the marginal good-tail asymptotics above are uniform in these bounded offsets. Therefore all mixed factorial moments of upper-interval counts converge to those of independent Poisson variables with means I_t∫e^(-x)dx (differences of upper-tail events give disjoint intervals). Poisson moments determine the distributions, with higher moments ensuring tightness and uniform integrability. Removing caps changes no extreme events with high probability. The k=2 moment overlap estimate also proves disjointness. This establishes Theorem B, including mixed types and zero intensity.

### 4.3 The critical intensity is a Gaussian bridge indexed by a lattice

For nonnegative weights (indeed for squared coefficients of any sign), d is supermodular. Include ∅ and [k] in the critical family. Balance and supermodularity imply that for any critical S,T both S∩T and S∪T are critical: their d values sum to at least (|S|+|T|)/k and at most (|S∩T|+|S∪T|)/k, so both inequalities are equalities. Thus the family is closed under union and intersection. Its critical subprojection covariance after conditioning on the full score is

    Cov(c_S·G,c_T·G) = d(S∩T)-d(S)d(T)
                      = |S∩T|/k-|S||T|/k²,

where c_S is c restricted to features inside S. This is exactly the covariance of (Σ_{i∈S}(N_i-Nbar))/√k for independent standard normals N_i and their average Nbar. Hence (3) simplifies to the k-dimensional bridge probability

    I=Pr(Σ_{i∈S}(N_i-Nbar)≤0 for every proper critical S).  (4)

Only the critical family, not the detailed weights, enters the factor. Example: a single proper critical subset gives 1/2. A complete nested chain of singleton increments gives 1/k by the cycle lemma: for a continuous zero-sum exchangeable Gaussian increment vector, exactly one of the k cyclic shifts starts at the unique maximum of the partial sums and has all proper partial sums negative. A three-root critical family consisting of {2},{1,2},{2,3} gives 1/6, since the bridge coordinates 1 and 3 must both be nonnegative and have correlation -1/2 (the angular probability in the zero-sum plane is 1/6).

For positivity when support is connected and every singleton coefficient nonzero, use the elementary strict alternative (Gordan's theorem, or separating the convex hull of projected cap vectors from zero). The system c_S·g<0 for all proper critical S has a solution in c^⊥ iff there is no nonzero family λ_S≥0 such that Σ_S λ_S c_S is proportional to c. Suppose such a family existed. On dividing each nonzero feature coordinate by c_U, the relation says that Σ_{S⊇U} λ_S has the same value for every support feature U. Since every singleton is in the support, for any i∈U equality between Σ_{S⊇i} and Σ_{S⊇U} forces every positive-λ critical set containing i to contain U. Thus every positive-λ set is a union of support-connected components. When the support is connected no nonempty proper set has this property, contradiction. A strict solution defines a nonempty open cone in c^⊥ of positive Gaussian measure, proving I>0. If the support is disconnected and the full vector is balanced, every component must be critical because their variance fractions sum to 1 and sizes sum to k; their disjoint bridge constraints force equality, an event of probability zero. Hence I=0 then. This is a classification of when the independent-placement scaling has a nondegenerate law in the balanced case.

## 5. Sums of balanced connected components: full limit law beyond global balance

Decompose the support hypergraph of w into connected components C_j. Suppose each restricted score is variance-balanced relative to its own size k_j and variance σ_j², including singleton components. Components may have different density ratios. Normalize each coefficient vector by σ_j and identify types that agree up to permutation; let t index the distinct types, with root size k_t and multiplicity m_t. Within each type sort the norms σ_(t,1)≥...≥σ_(t,m_t)>0. Let h_t=B((n)_(k_t)/|Γ_t|), and Z_(t,l) be decreasing points of independent PPPs of intensity I_t e^(-z)dz as in Theorem B (all I_t>0).

**Corollary.** The maximum of the full projected score has limit

    U0 [max_P L(P)-Σ_t h_t Σ_l σ_(t,l)]
        →_d Σ_t Σ_(l=1)^m_t [σ_(t,l)/√k_t] Z_(t,l).       (5)

Indeed the full score is a sum of component scores on disjoint vertices. The maximum ignoring disjointness across types, but requiring distinct placements within each type, is obtained by assigning the m_t largest normalized scores to the decreasing weights (rearrangement inequality). This is an upper bound for actual placements. By Theorem B, for all fixed top m_t points across types their underlying root sets are disjoint with probability tending to one: first restrict above finite cutoffs then lower the cutoffs using the Poisson counts. Thus the upper bound is feasible with high probability. Since U0/h_t→1/√k_t, (5) follows. By (1) multiply the projected center by K m^(t-1/2), add K m^t, and use fluctuation scale K m^(t-1/2)/U0 for X.

The symmetric extension theorem of Vakhrushev–Zhukovskii is included as the special case of disjoint root classes, each a common-neighbor score, with repeated sizes treated by weighted ordered Poisson points. This special case is prior art. The corollary also applies to connected nonsymmetric components of any size satisfying the balance inequalities, including critical components with the Gaussian bridge correction.

## 6. Complete fixed-density classification for every two-root pattern

Let x,y,z denote the numbers of expansion vertices adjacent respectively only to root 1, only to root 2, and to both. The number adjacent to neither is irrelevant to the projected coefficients. Relabel so y≥x. Define

    a=(x+z)theta, b=(y+z)theta, c=z theta²,
    s=√(a²+c²), sigma=√(a²+b²+c²), u=B(n).

Then L(i,j)=a D_i+b D_j+c P_ij, where D_i=F_{i}, P_ij=F_{i,j}. The following cases exhaust the fully grounded patterns; (1) converts all formulas to the source extension count.

* If z=0, then the score is affine. Its exact maximum is b D_(1)+a D_(2), the top two ordered degrees. Center (a+b)u, scale 1/u, limit b Z_1+a Z_2 with Z_1,Z_2 the top two points of PPP(e^(-z)dz). This is the disjoint singleton case of (5).
* If z>0 and a=b, the full score is symmetric in its roots, strictly balanced. Put h=B(binomial(n,2)). Then (max L-sigma h)/(sigma/h) has standard Gumbel limit by Theorem B; the unordered-pair process is Poisson.
* If z>0 and b>a, put h=B(n(n-1)). When b<s, Theorem B is strictly balanced, so (max L-sigma h)/(sigma/h) has standard Gumbel limit and ordered-pair Poisson extremes. When b=s, the unique critical subset is {2}, I=1/2, and the same normalized law has cdf exp(-e^(-x)/2).
* If z>0 and b>s, put q=b/s>1. Center (b+s)u and scale b/u. The upper ordered-pair process has the stable Cox limit of the [Fig. 2 window/cluster manuscript](nonsymmetric-extension-window-and-clusters-agent45.md), with intensity q S e^(-q x)dx conditional on S and Laplace transform exp(-Γ(1-1/q)t^(1/q)). Hence the maximum cdf is exp(-Γ(1-1/q)e^(-x)). The top second-root partition has the stated Poisson–Dirichlet law with index 1/q.

For the last case we verify that the full prior proof extends to these coefficients, not merely that the formulas resemble it. Conditional on a second-root neighborhood, the first-root residual is the sum of independent centered bounded F_i(v) times the weights a+cF_j(v), and

    a+cF_j(v)=x theta + (z theta/p) A_jv.

Its conditional variance is s²+O(U0/√n) on typical degrees, since the average of F_j and F_j² is determined by the degree. For any fixed distinct second roots with degree scores u+O(1/u), conditional on the degrees and their internal edges their exterior neighborhoods are independent uniform subsets of prescribed sizes. Hypergeometric intersection concentration implies conditional correlations of residuals at a shared first root tend to a²/s²<1 (c>0); the variances tend to s² with error O(U0/√n). Removing finitely many endpoint terms is harmless. The residual for a first root which is itself one of the conditioned second roots has conditional mean a u+o(1), variance O(1), by hypergeometric sampling, and cannot cross s u+O(1/u) except with probability o(1). For distinct exterior first roots, condition on their internal edges, then their weighted sums are independent. For h≥2 rows with a shared first root, standardized residual sum Chernoff gives exponent h/(1+(h-1)a²/s²)>1. Mixed row factorial moments thus yield independent PPP(e^(-g)dg) marks uniformly on any compact degree window. The degree scores themselves are PPP(e^(-z)dz) by the same single-degree moments. More precisely the conditional mark limit and the finite-degree factorial moments give marked process convergence on bounded windows by the Bonferroni/Laplace argument in the linked manuscript, so no assumption of global independence of the n rows is used.

Write Z_j=u(D_j-u). On bins Z_j∈[-l-1,-l], nP(bin)≤C e^l (Gaussian moderate tails for l<log n and the trivial bound n≤e^l otherwise). To exceed normalized score x the row residual must cross u+(q(x+l))/u, so n times its conditional tail is at most C_x e^(-q l) for all relevant l=O(u²) when |D_j|≤C U0. All degrees satisfy the latter restriction with high probability. The union bound over l≥L gives a vanishing geometric series since q>1. Large positive Z_j have probability at most e^(-L)+o(1). This is the same uniform truncation as in the original proof. The limit is therefore the sum over Poisson degree centers z of row processes transformed by y=z+g/q, with conditional intensity qΣ_z e^(qz)e^(-qy)dy. The stable Laplace transform and partition formula follow by the one-dimensional change of variables J=e^(qz) and Poisson Campbell formula already derived. This verifies every dependence and truncation requirement for arbitrary two-root coefficients.

In terms of the combinatorial multiplicities, for y>x and z>0 the unique transition density is

    p_* = z²/[z²+(y+z)²-(x+z)²] ∈ (0,1).

Indeed b²=s² iff ((y+z)²-(x+z)²)=z²(1-p)/p. Below p_* the independent-pair law applies, at p_* it has half intensity, above p_* it is the stable cluster law. The Fig. 2 example x=0,y=1,z=1 has p_*=1/4. The critical-window proof in the linked manuscript extends with q=b/s and (q-1)U0→κ: its local-binomial saddle uses only this ratio and the conditional row variance estimate; the first-root coefficient has strict overlap gap because a<b and c>0 at p_*. Its intensity is Φ(-κ/√2). No assertion is made about p tending to 0 or 1.

## 7. Scope and source comparison

The exact source question is the maximum rooted extension distribution in Vakhrushev–Zhukovskii, arXiv:2306.06243 (2023), §1; §5 explicitly leaves nonsymmetric patterns and gives Fig. 2. The source's published 2024 SIAM paper DOI 10.1137/23M1588706 full text remains unavailable. Targeted searches 2026-11-30 found no later complete two-root classification; Araújo–Griffiths–Šileikis–Warnke arXiv:2310.11661 addresses rooted tree maxima principally for a single root and gives leading-order dense/sparse results, not this all-two-root fixed-density limit classification. The variance-subset optimization is closely related to the nonhierarchical generalized random energy model (Bolthausen–Kistler, arXiv:math/0603212 and arXiv:0802.3436); the abstract GREM variational principle is prior art. The random-graph transfer, arbitrary extension projection, critical-cap factorial-moment law, connected-support positivity and complete two-root result are candidate contributions requiring scoped comparison with that literature and independent reviews. No verified count increment. Theorem A and Theorem B use bounded-summand concentration, multivariate Berry–Esseen and elementary convex geometry; no computational assumption.

Outstanding general proof obligation: if a connected support with ≥3 roots is unbalanced, (2) gives exact leading asymptotics and unique decreasing-density blocks. At fluctuation scale a prospective hierarchical marked process must handle conditional row residual interactions, symmetries of partial placements, and blocks whose variance-balanced critical subset families yield zero intensity. No full cascade theorem is asserted here. The other regimes and general two-root question are completely specified and proved at candidate level.
