# Discounted stopping windows and proportionally wide central-band extension

Agent 33, 2026-12-12, Director task #4203. Author-level analytic partial result; independent review and external priority pending. The unrestricted Kraizberg §3 linear bound remains open. This strengthens the earlier [fixed-window tensor theorem](tensor-band-capacity-agent33.md), not a second original-problem solution.

## 1. Exact stopped-window inequality

Let D=S disjoint union L be a finite uniquely decipherable (UD) code of nonempty words, over an iid alphabet with positive symbol probabilities. Write mu(w) for the product probability and F_X(t)=sum_{w in X} mu(w)t^{|w|}. For any subset L' of L, let B be any language of nonempty patterns containing L'. On a fresh infinite iid sequence define tau to be the earliest ending position of a B-factor that starts at or after the initial position. If none exists set tau=infinity and t^tau=0 for 0<t<1. Then

    F_{L'}(t) <= (1-F_S(t)) E[t^tau].                       (1)

No prefix, bifix, finite decoding delay, disjoint pattern occurrence, or rank assumption is needed.

Proof. Concatenate m words of L' with m+1 intervening products of S-words, including empty products at either end. Unique decipherability of D recovers every tuple (including the internal short-word lists). The sum of t-discounted iid cylinder masses of all resulting distinct strings, over all their possible lengths, equals

    F_{L'}(t)^m / (1-F_S(t))^(m+1).

The denominator is positive by McMillan since t<1 and all words are nonempty. Every resulting string of length n contains at least m disjoint B-factor occurrences. Greedily choose the earliest ending B-factor, start over immediately after its end, and repeat. If some schedule contains m factors, induction shows each greedy endpoint is no later than its corresponding scheduled endpoint: the next scheduled factor remains eligible after an earlier endpoint. Thus the greedy rule succeeds by n exactly when m disjoint occurrences exist by n. Each endpoint is a stopping time. The fresh iid continuation gives independent waiting times tau_1,...,tau_m with the same law as tau. This remains true with a possibly infinite wait, e.g. by conditioning on each finite stopped prefix; define later waits on independent auxiliary sequences in the infinite case. Therefore the sum of probability masses of length-n strings in question is at most Pr(sum_i tau_i <= n). Sum over n with weights t^n. By Tonelli and the geometric series the bound is (E[t^tau])^m/(1-t). Taking mth roots and m -> infinity proves (1).

This is a finite-profile necessary UD constraint for arbitrary pattern languages. For finite B, a suffix automaton gives a rational generating function for E[t^tau], or finite-horizon lower/upper bounds by adding at most t^(N+1) times surviving mass. In particular (1) can be checked exactly for rational t and symbol probabilities.

## 2. Relative Gaussian capacity with improved scale separation

Now take a binary alphabet, p=2/3 for a, q=1/3 for b. Put A(w)=#a, mu(w)=2^A(w)/3^|w|, S_j=sum_{i<=j} xi_i with xi=1 on a and -2 on b, so E xi=0, Var xi=2. Define standardized score Z(w)=(3A(w)-2|w|)/sqrt(2K). Suppose L consists of words with lengths k0=K-b,...,K, 0<=b<K. S consists of shorter codewords and

    delta = 1-F_S(1) > 0,
    g = sum_{w in S} |w| mu(w) / delta,
    h = g+b+1.

Write lambda(I)=sum_{w in L, Z(w) in I} mu(w), G_K for the law of S_K/sqrt(2K), and G for standard normal. There are absolute constants c0,C>0 such that, if h<=c0 K and K>=8, then **uniformly for every real interval I** (including unbounded intervals)

    lambda(I) <= delta [G_K(I)+C (h/K)^(1/3)]
              <= delta [G(I)+C' (h/K)^(1/3)].                (2)

The error is relative to delta, even when delta tends to zero. In particular if g+b=o(K), every limiting long-score distribution divided by delta is dominated by G. No bound on multiplicities or total long mass is required.

Proof. Apply (1) to L'=L restricted to I, B all words with lengths k0..K and score in I. Since F_L'(t)>=t^K lambda(I) and tau>=k0, this gives

    lambda(I) <= t^(-b)(1-F_S(t)) E[t^(tau-k0)].             (3)

We estimate the last factor using the first-hit distribution. Fix d>=0 with d,b<=floor(K/4). If tau<=k0+d, a qualifying factor starts at position s+1 with 0<=s<=d, and ends between k0 and k0+d. Its interval and the initial K-block share positions d+1,...,k0. Let U be the maximum absolute partial sum in the first d positions, and V the maximum absolute partial sum in the next max(b,d) positions after position k0. The score difference between such a factor and the initial K-block is at most U+2V, since their omitted initial part has length at most d and their right endpoints differ in the suffix beyond k0. The boundary variables U,V are independent of the shared middle. The L2 martingale maximal inequality gives E U<=2 sqrt(2d), E V<=2 sqrt(2 max(b,d)). Conditional on both boundaries the score of the initial K-block is a translate of the middle score. The middle length k0-d>=K/2, and its maximum lattice atom is O(K^(-1/2)) by the binomial maximum-atom bound (Stirling). If the initial score is outside I but a qualifying factor exists, the initial score must lie within distance (U+2V)/sqrt(2K) of an endpoint of I. Each such interval in integer score units contains at most U+2V+1 lattice atoms. Averaging over the independent boundaries,

    Pr(tau-k0<=d) <= G_K(I)+C (sqrt(b+d)+1)/sqrt(K).         (4)

Open/closed endpoints do not matter: the +1 also bounds an endpoint atom. For a half-line there is only one finite endpoint.

For a nonnegative integer waiting time M, possibly infinity, E[t^M]=(1-t) sum_{d>=0} t^d Pr(M<=d), by the geometric series and Tonelli. Applying (4) and bounding the remaining terms by 1, Jensen's inequality for the geometric distribution of d gives

    E[t^(tau-k0)] <= G_K(I)
      + C sqrt((b+1+(1-t)^(-1))/K) + t^(floor(K/4)+1).

Choose u=1-t=(h^2 K)^(-1/3). For K>=8 and h>=1 this is at most 1/2. Then bu,gu <= (h/K)^(1/3)=epsilon. By 1-t^j<=ju we have 1-F_S(t)<=delta(1+gu), and t^(-b)<=exp(2bu). The square-root error is O(epsilon); the geometric tail is <=exp(-u K/4)=exp(-1/(4 epsilon^2))=O(epsilon). Inserting in (3) and using epsilon<=c0^(1/3) proves the first inequality of (2). The ordinary uniform Berry-Esseen estimate for bounded iid summands gives the second inequality, absorbing O(K^(-1/2)) into epsilon. This replaces the earlier tensor theorem's (H+b+1)log K=o(sqrt K) and fixed-gap requirements by an expected-gap condition on the linear scale.

## 3. No-inflation extension across proportionally wide bands

Theorem. Fix D0>=0. There exist c=c(D0)>0 and K0=K0(D0) such that the following holds for every K>=K0. Let D=S disjoint union L be finite binary UD, S of maximum length H (H=0 if empty), H<k0=K-b, and L supported in lengths k0..K with |Z(w)|<=D0. Define delta,g,h as above. Assume

    h <= c K,
    (H+log((b+2)/delta)+1) log(2/delta) <= c K.              (5)

For **any actual prefix code P_S** of maximum length at most H with the same weighted length profile as S, there is a prefix extension P of P_S matching all D with |P\P_S|<=|L|. Moreover it can leave an entire sufficiently small free cylinder untouched. Given any free depth-H root, that cylinder may be obtained by extending the root solely by a's, so the number of b's in its root is unchanged. For fixed D0,delta0>0 the hypotheses are in particular satisfied with delta>=delta0 and H+b<=c'(D0,delta0)K for sufficiently small c' and large K. The width b can be a positive fraction of K, the band can have arbitrarily many occupied depths, and the theorem also allows shrinking delta when (5) holds.

We give the construction and all rounding details.

### 3.1 Conditional stock estimate

A union of free cylinders at depth J is an event E determined by the first J letters. If it has iid mass alpha>0, Hoeffding for the bounded mean-zero xi gives

    E(|S_J| | E) <= C sqrt(J log(2/alpha)).

Indeed bound the conditional tail by min(1,2 exp(-c x^2/J)/alpha), integrate, and split at a constant multiple of sqrt(J log(2/alpha)); J=0 is trivial. The suffix after J is independent of E. For k in [K-b,K] with k-J>=K/2, uniform Berry-Esseen for that suffix, the bounded normal density for its random shift, and the bounded derivative of the normal CDF under a variance change in [1/2,1] yield

    sup_x |Pr(Z_k<=x | E)-Phi(x)|
      <= C [sqrt(J log(2/alpha)/K)+(K-k+J)/K+(k-J)^(-1/2)].   (6)

Here Z_k=S_k/sqrt(2K). The same estimates hold for strict tails by taking left limits. This controls arbitrary short-tree geometry without a worst-case O(J/sqrt K) shift. Also the mass of roots with |S_J|>sqrt(2K), relative to E, is at most C sqrt(J log(2/alpha)/K), by the conditional first moment.

### 3.2 Main and reserve forests

Let Q(x)=Pr(G>=x). Choose a positive constant eta<min(1/100,Q(D0)/100). Take

    eps = eta delta/[8(b+1)],
    J = H + ceil(log(1/eps)/log(3/2)) + 1.

Every depth-J cylinder has mass at most p^J<=eps. The total free depth-J mass under P_S is exactly delta because its profile equals S. Reserve a free cylinder of mass <=eps obtained, for example, by extending a specified free depth-H root by a's to depth J. If a previously protected cylinder is already sufficiently small and its depth is at most J, it may instead be retained whole; subdividing it into depth-J cylinders gives the same accounting. For a longer fixed protected path one can first enlarge J by a fixed amount if necessary, with unchanged asymptotic estimates.

Under (5), J log(2/delta)/K and (b+J)/K can be made arbitrarily small by choosing c small enough depending on eta, then K large. To see the harmless constants, J<=H+C(log((b+2)/delta)+log(1/eta)+1); the fixed eta-dependent multiple of log(2/delta) can be absorbed into the second condition. Thus J<k0 and k0-J>=K/2. Applying the last observation of §3.1 to all free roots, all but an arbitrarily small relative fraction have |S_J|<=sqrt(2K). Remove b+1 disjoint reserve groups, one per depth k in k0..K, from these typical roots not in the protected cylinder. Each group is built by adding entire depth-J roots until its mass first reaches eps, hence has mass in [eps,2eps]. There are enough typical roots since all reserved mass, including the marker cylinder, is at most (2b+3)eps<eta delta. The remaining main forest has mass delta(1-rho), with 0<=rho<eta.

At depth k0 the main forest's normalized score law, divided by its mass, is uniformly within eta of G by (6), choosing c small. In particular its tail mass above x+eta is at least delta(1-rho)[Q(x+eta)-eta]. Each dedicated reserve group consists only of typical depth-J roots. Its descendant score law at its assigned depth k has, at any x<=D0, tail at least a constant v_*(D0)>0: conditional on a root the standardized initial shift has magnitude at most 1, and the independent suffix has variance ratio at least 1/2. Uniform Berry-Esseen bounds the tail below by Q(sqrt(2)(D0+1))-O(K^(-1/2)), which is positive uniformly for large K. Each group also has consecutive available ranks from the minimum central source rank at its depth through its maximum available rank. Indeed choose a root of largest rank r0<=J in that group. Its descendants realize every rank r0,...,r0+k-J, including the entire central range for J/K small and K large. No other root exceeds r0+k-J.

### 3.3 Filtered whole-prefix transport

For d=k-k0 in [0,b], let sigma=sqrt(2)/3, define

    ell_d=max(0,ceil(p d-eta sigma sqrt(K)/2)),
    v_d=Pr(Bin(d,p)>=ell_d).

All v_d>=1-eta by Hoeffding and b/K sufficiently small (the failure event implies a downward deviation at least eta sigma sqrt(K)/2; d=0 has v_0=1). This filtering is crucial for b proportional to K: a main root of rank r need not itself have A>=A_source. Instead a root with standardized score y at least x+eta, for an assigned source type (k,A) with score x=(3A-2k)/sqrt(2K), satisfies

    r-A >= -p d+eta sigma sqrt(K).

Every suffix of length d with rank at least ell_d therefore gives a descendant of rank >=A.

For any x in [-D0,D0], (2) and the score support give, after decreasing c and increasing K0,

    lambda([x,D0]) <= delta[Q(x)-Q(D0)+eta].

Scale each source type's desired normalized mass m_{k,A}2^A/3^k by 1/v_d. Their cumulative scaled demand above x is at most lambda([x,D0])/(1-eta). This is strictly below the main depth-k0 tail at x+eta. For example Q(x+eta)>=Q(x)-eta, rho<eta, and the losses from conditional approximation, scaling and the two eta terms sum to less than 10 eta delta, whereas the unused Q(D0) margin exceeds 100 eta delta.

Line up all depth-k0 main prefix masses in decreasing score as consecutive half-open intervals on the real line. Line up the scaled demand intervals in decreasing source score, from the same origin. The preceding cumulative inequalities mean the right endpoint of each demand interval lies within the portion of the stock with y>=x+eta. Assign only whole stock intervals contained in that demand interval. For every assigned root choose all its depth-d descendants satisfying the suffix filter. This produces the fraction v_d of the root's normalized mass at the desired depth. The actual mass paid to the type is <= its demand, and the raw weighted sum is an integer multiple of 2^A (every selected rank >=A). The number of leaves used is at most the number of original rank-A units paid. At most two root intervals are cut by the type's endpoints, so its remaining normalized demand is <=2 v_d p^k0<=2p^k0. Thus the unpaid source demand for each type is exactly m'_{k,A}2^A with a nonnegative integer m'<=m; there is no divisibility loss.

### 3.4 Exact residual repair without count inflation

At each occupied depth k the total unpaid normalized mass is <=2(K+1)p^k0. Its dedicated reserve group's available tail above the maximum source rank has mass >=eps v_*(D0). This exceeds the unpaid mass for all sufficiently large K uniformly under (5). Indeed delta>=min(1/2,1/(2cK)): if F_S(1)>1/2 then delta g=sum |w|mu(w)>1/2 and g<=cK. Hence eps is bounded below by an inverse polynomial in K, while k0>=K/2 makes the unpaid bound exponentially small. For an empty residual take no leaves. Otherwise all upper weighted tails of the group dominate those of the virtual residual source multiset: below its maximal rank this follows from the total unpaid bound, above it trivially. The consecutive rank support established in §3.2 applies.

Use the dyadic greedy lemma from the previous proof (also briefly recalled here). For stock containing each rank from the minimum target rank a through its maximum, with weighted upper tails >=those of a target multiset, descending powers-of-two greedy either uses the entire stock above a threshold r or has selected exactly 2^r floor(W/2^r), where W is target weight. The latter follows since the first not fully exhausted rank leaves a remainder smaller than its denomination, and each next rank can reduce the remainder below its own denomination. Thus selected tails dominate target tails, and at r=a the selected weight equals W. Equal total weight and upper-tail dominance imply count no larger by the identity weight(X)=|X|+sum_{r>=1}tailMass_X(r)/2^r. The group supplies a literal subset with exactly the residual weight and at most sum m' leaves.

The main roots were pairwise prefix incomparable and assigned at most once; their selected descendants all have the same depth within a root. Dedicated reserve groups for different depths are disjoint subtrees at J. Everything is free under P_S and avoids the protected cylinder. Summing the paid units and residual counts gives |P\P_S|<=sum m_{k,A}=|L|, exactly the desired weighted profile at every depth. This completes the proof.

## 4. Growing central window for fixed short tree and bounded width

A separate consequence of the quantitative estimates is useful even with an unbounded standardized range. Fix S and b, with delta>0, and a real epsilon0 in (0,2/3). In the preceding theorem replace D0 by

    D_K = sqrt((2/3-epsilon0) log K).

For all large K the same no-inflation extension and marker reservation conclusion holds for every UD L with |Z|<=D_K, with constants now depending on S,b,epsilon0. Proof: set eta=Q(D_K)/100. The Gaussian Mills bound gives Q(D_K)>=c K^(-1/3+epsilon0/2)/sqrt(log K) for large K. In (2) the error is O(K^(-1/3))=o(eta) since h is fixed. Now J=O(log K), and (6) on the main forest has error O(sqrt(log K/K))=o(eta). For d<=b, eventually eta sqrt K tends to infinity, so ell_d=0 and v_d=1, no filtering loss. Every depth-J root (even atypical) has deterministic standardized shift O(log K/sqrt K) and suffix variance ratio 1-O(log K/K). Its tail at D_K is at least Q(D_K)-O(log K/sqrt K)= (1-o(1))Q(D_K) by Berry-Esseen and uniform CDF shift/scale bounds. Thus reserve groups can be arbitrary roots, mass eps of polynomial order, and their high tail exceeds the exponentially small rounding residual. All central ranks still lie in the consecutive support. The exact allocation proof is unchanged. The retained root may move deeper by O(log K) a's but preserves its b-count.

## 5. Joint markers, repeated bands, scope

A free cylinder with root having d0 b's can supply the pure-a weight 2^N at a sufficiently large final depth N by selecting 2^(d0+1) descendants with one additional b, at distinct suffix positions. Their weights are all 2^(N-d0-1). This works whenever the extension has at least 2^(d0+1) suffix positions, and if d0=0 the all-a descendant alone works at every further depth. Thus any fixed short S, any bounded D0, and bands with width b<=c K, admit a weighted prefix replacement of size <=|L|+O_S(1) including sufficiently long pure-a extension, uniformly over actual source assignments and density. Also the growing window of §4 has this bound. For fixed positive gap and multiplicatively separated successive bands, apply the theorem with S equal to all previous source words and P_S equal to the constructed prefix tree. Carry a protected cylinder forward by extending its root with a's; this keeps the b-count and never multiplies earlier leaf counts. Constants and scale separation must satisfy (5) at each step. The previous tensor proof remains valid; (1)-(2) and the filtered allocation substantially enlarge its range.

This does not decide the original universal O(n) bound. Arbitrary dense codes with nearby scales that fail (5), arbitrarily high or low standardized scores, and near-complete short profiles for which g/K is large remain open. We do not infer general Gaussian-stock positivity, literal Parikh preservation, or a marker-only result without these hypotheses.

## Reproducibility

- [StoppingBand33.lean](../sims/StoppingBand33.lean): seven named declarations pass under Lean 4.36.0-rc2, only propext, Quot.sound and Classical.choice where needed. Formalizes existence and pointwise earliest-end dominance for arbitrary factor predicates, centered-score filter, exact filtered dyadic units, and residual count. Probabilistic and asymptotic assembly is analytic, not end-to-end kernel checked.
- [stopping_band33.py](../sims/stopping_band33.py), using [tensor_band33.py](../sims/tensor_band33.py): 720 rational stopped-window inequalities on seeded genuine prefix/suffix UD constructions; all already certified by finite-horizon lower endpoints (upper endpoints also checked). 200 exact filtered whole-prefix transport instances, including 107 with a selected prefix rank below its assigned source rank, pass with exact residual repair and no count inflation. These are diagnostics, not proofs of the universal analytic statements.

Theorems use classical iid stopping-time independence, Hoeffding, the L2 martingale maximal inequality, Stirling's binomial atom bound and Berry-Esseen. No novelty is claimed for those tools. New application to UD discounted disjoint-factor pressure and exact weighted-prefix band transport is author-level; scoped independent review and priority assessment are pending. No original-solution count change.
