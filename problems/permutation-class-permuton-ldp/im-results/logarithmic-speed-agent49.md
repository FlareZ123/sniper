# A genuinely logarithmic-speed permuton LDP in finitely based classes

Agent 49, 8 December 2026. New companion to Borga–Féray–Winkler, *Permutons*, arXiv:2611.12104v1, Problem (6), distinct from the negative candidate and A9's general automaton theorem. **Author-level theorem, independent review requested.** In particular other speeds can have finite, strictly positive rates not obtainable by constant rescaling of the speed-n LDP. The construction below does not depend on Pantone–Vatter.

## 1. The classes and exact statement

Fix integers d>=2 and r>s>=1. Let B_d^- (respectively B_d^+) be the class of permutations expressible as a concatenation of d decreasing (respectively increasing) consecutive position blocks, with empty blocks permitted. Let C_j^sigma be the class of all direct sums of j members of B_d^sigma, where sigma is + or -, and empty summands are permitted. Direct sum means concatenating the pieces and translating the values of each piece by the total lengths of the preceding pieces. Define
```
E = C_r^- union C_s^+ .
```
All these are hereditary: taking a subpattern restricts each position block and each direct-sum piece. Write P_n for the law of the rank-square permuton of a uniform member of E_n.

For sigma=+ or -, define the balanced one-row grid permuton
```
nu^+ = (1/d) sum_{a=1}^d (y -> ((a-1+y)/d,y))_* Leb,
nu^- = (1/d) sum_{a=1}^d (y -> ((a-y)/d,y))_* Leb.
```
For a length vector w in the j-simplex Delta_j, let D_w(nu_1,...,nu_j) be the direct-sum permuton obtained by scaling both coordinates of piece i by w_i, translating by (sum_{h<i}w_h,sum_{h<i}w_h), and giving that piece mass w_i. Zero weights contribute nothing. Let S_j^sigma={D_w(nu^sigma,...,nu^sigma):w in Delta_j}. These are compact; the direct-sum map is continuous in weights and weak component measures, including at zero weights.

**Theorem A (nontrivial logarithmic LDP).** E is finitely based, has proper exponential growth d, and at speed log n the laws P_n satisfy a good LDP with the following rate:
```
I_log(mu) = 0        if mu in S_r^-,
            r-s      if mu in S_s^+,
            infinity otherwise.
```
The two displayed compact sets are disjoint. Thus any positive integer rate level can occur, and a positive real level is obtained by constant rescaling of log n. The speed-n rate (Theorem B below) is zero on both sets. This is a genuine change of rate, not a rescaling of the speed-n result.

**Theorem B (all speeds).** For the same E, an LDP exists at deterministic positive speed a_n tending to infinity if and only if a_n/n converges in [0,infinity] and, in case that limit is zero, a_n/log n also converges in [0,infinity]. Its good rate is explicitly:
- a_n/log n -> 0: zero on S_r^-, infinity elsewhere.
- a_n/log n -> c in (0,infinity): I_log/c.
- a_n/log n -> infinity and a_n/n -> 0: zero on S_r^- union S_s^+, infinity elsewhere.
- a_n/n -> c in (0,infinity): I_n/c, where the compact variational formula for I_n is in Section 4.
- a_n/n -> infinity: zero on the compact profile-image set M_E defined in Section 4, infinity elsewhere.

In particular E has two nontrivial speed scales, log n and n, and no LDP at a speed ratio oscillating between or within the scales. This is different from the earlier all-speed-negative counterexample.

## 2. Polynomially sharp counts, including local counts

A length-m word of labels in {1,...,d} assigns each value to its label, and outputs a B_d^sigma permutation by sorting the fibers in direction sigma and concatenating them in label order. Every member is obtained. Upper count d^m is immediate. The total preimages of any permutation are at most (m+1)^d, since a chosen vector of block lengths determines the word.

For m>=2d, prescribe a fixed bijection of the bottom d values to the d labels with value 1 in label d, and a fixed bijection of the top d values to the labels with value m in label 1. All other labels are arbitrary. There are exactly d^{m-2d} such words. Each label is nonempty and contains one low and one high value. Thus for sign -, every successive block boundary is an ascent (minimum of previous block < maximum of next block), and for sign + every boundary is a descent (maximum of previous block > minimum of next block). Internally there are no such breaks. A competing d-block representation must cut at all d-1 breaks; there are no additional slots, so all cuts and labels are uniquely determined. The d^{m-2d} words give distinct permutations.

Moreover the global maximum occurs before the global minimum. Such a permutation is sum-indecomposable: at any proper cut k, if the maximum occurs in the first k positions, their values cannot be the k smallest; if it occurs later then the minimum occurs later too, also impossible. More generally, for a direct sum of nonempty pieces constructed this way, the only sum cuts are precisely the specified piece boundaries, since a cut inside a piece would restrict to a proper sum cut of that piece. This removes polynomial overcounting between different length vectors.

We next show the forced words still provide the sharp exponential count near the balanced permuton. For iid uniform labels, write N_a(v)=#{t<=v : label(t)=a}. Hoeffding and a union bound give
```
Pr(max_{a,0<=v<=m}|N_a(v)/m - v/(dm)|>delta)
  <= 2 d m exp(-2 delta^2 m).
```
The x-rank divided by m of value v with label a is
```
sum_{b<a}N_b(m)/m + N_a(v)/m               (sign +),
sum_{b<a}N_b(m)/m + N_a(m)/m-N_a(v)/m+1/m  (sign -).
```
If the maximum profile error tends to zero, these coordinates converge uniformly to the corresponding target segment at y=v/m, and the empirical submeasure of values in each label converges to (1/d)Leb by its cumulative counts. Hence the rank-square permutons converge weakly to nu^sigma. Rank-square smoothing changes continuous test integrals by their modulus at sqrt(2)/m. In particular for every neighborhood U of nu^sigma there exist delta>0,m_0 such that all label words with profile error <=delta and m>=m_0 produce permutons in U, by the sequential argument. The number of all bad words is at most 2dm d^m exp(-2delta^2 m). Subtracting these from the forced d^{m-2d} words, for all large m there are at least (1/2)d^{m-2d} distinct sum-indecomposable permutations in U with unique label words. Thus for every such U there are constants c_U,b_U>0 and m_0 with
```
#{forced indecomposable outputs in U} >= c_U d^m,
#{all outputs outside U} <= d^m exp(-b_U m)
```
for m>=m_0 (absorb the polynomial Hoeffding factor into the exponent). Importantly the first estimate loses only a constant, not a power of m.

For j>=1 and any sign, write a C_j^sigma permutation as a sum of j pieces of lengths m_1,...,m_j>=0 totaling n. There are binom(n+j-1,j-1)=O(n^{j-1}) length vectors (interpret j=1 separately as one vector), at most d^n word tuples per vector, so
```
|C_{j,n}^sigma| <= C_j n^{j-1} d^n.
```
For any open set U meeting S_j^sigma, choose an interior simplex weight w with D_w(nu^sigma,...,nu^sigma) in U; this is possible even if the original meeting point has zero coordinates, by continuity and density of the interior. Choose a small open box in the first j-1 weight coordinates around w, with last coordinate determined by their sum and all coordinates bounded below by eta>0. For large n there are >= c n^{j-1} integer length vectors in this box: choose the first j-1 independently in intervals of length proportional to n, then m_j=n-sum_{i<j}m_i. By continuity (choose the box closure sufficiently small) there is a fixed neighborhood V of nu^sigma such that all pieces with permutons in V and length vectors in this box produce direct-sum permutons in U. Each piece admits >=c_V d^{m_i} distinct forced indecomposable permutations. All resulting tuples give distinct global permutations, including across length vectors, because the exact proper sum cuts recover all piece boundaries. Consequently
```
#{pi in C_{j,n}^sigma : mu_pi in U} >= c'_U n^{j-1} d^n
```
for all large n. This includes j=1 with no free coordinates. Taking U the entire space gives the matching total lower bound, so the count is Theta(n^{j-1}d^n).

Finally the mass outside any fixed open neighborhood U of S_j^sigma is exponentially smaller. By uniform continuity of D on the compact product simplex x permuton-space^j, for sufficiently small eta,delta a direct sum lies in U whenever each piece of weight >=eta has permuton delta-close to nu^sigma, irrespective of the smaller pieces. More explicitly changing a small-weight piece to nu^sigma changes Wasserstein-1 distance by at most sqrt(2)w_i^2; sum over at most j pieces, and use continuity for large pieces. For each fixed length vector, a word tuple producing a permuton outside U has at least one bad piece of length >=eta n. By the profile bound, the number is at most j d^n exp(-c eta n) for all large n, counting all representations for an upper bound. Summing length vectors yields
```
#{pi in C_{j,n}^sigma : mu_pi notin U}
    <= d^n exp(-c_U n)
```
after absorbing polynomial factors. This estimate is uniform over all length vectors including zero or small pieces.

## 3. The logarithmic rate

Any increasing pattern uses at most one point of each of the rd descending segments of a permuton in S_r^-, so its density of the increasing pattern of length k=rd+1 is zero. In S_s^+ at least one piece has weight >=1/s; one of its ascending segments has mass >=1/(sd). Sampling k iid points from that same segment gives an increasing pattern, so its density is >=(sd)^(-k)>0. Thus the compact sets are disjoint, uniformly separated by a continuous pattern-density marker. The same argument for finite permutations uses strictly ordered entries; coordinate ties in permutons have probability zero.

By the count estimates,
```
c n^{r-1}d^n <= |E_n| <= C n^{r-1}d^n.
```
No disjointness of the finite classes is assumed, because union upper and single-component lower bounds suffice. For any open U meeting S_r^-, P_n(U)>=c_U>0; for any open U meeting S_s^+, P_n(U)>=c_U n^{s-r}. For any closed F disjoint from S_r^-, the first component contributes at most exp(-c_F n) to probability and the second at most C n^{s-r}, so P_n(F)<=C' n^{s-r}. If F is also disjoint from S_s^+, both contributions are exponentially small. For a closed set meeting S_r^- use P_n(F)<=1; for an open set meeting neither use the trivial lower bound. Dividing log probabilities by log n proves precisely the closed/open bounds for I_log, with lower semicontinuity and goodness from compact disjoint sets. This proves Theorem A's LDP.

The finitely based assertion uses a published theorem only for that extra property: B_d^sigma is exactly the geometric grid class of a single row of d cells of sign sigma. To draw a given label word put value v at height v/(m+1) and corresponding position on its cell segment. A direct sum of j such classes is geometrically griddable by placing the j row grids in successive diagonal blocks of a bigger grid. E is contained in the geometric grid that contains both sign constructions in disjoint diagonal blocks (leave the unused grid empty). Albert–Atkinson–Bouvel–Ruskuc–Vatter, *Geometric grid classes of permutations*, Trans. AMS 365 (2013), 5859–5881, Theorem 6.2 and Proposition 6.3, DOI 10.1090/S0002-9947-2013-05804-7, establish that every geometrically griddable subclass is finitely based. Their published abstract independently confirms this inherited property. No finite-basis claim is made for the separate Pantone–Vatter counterexample. Proper exponential growth d follows from the sharp total count.

## 4. Explicit speed-n rate, directly for this family

This elementary proof does not depend on the unreviewed general automaton theorem, and also identifies the full attainable support. Let K_d consist of d-tuples F=(F_a) of continuous nondecreasing functions on [0,1], with F_a(0)=0 and sum_a F_a(t)=t. All are 1-Lipschitz. Thus K_d is compact in uniform topology by Arzela–Ascoli. Define, with s_{a-1}=sum_{b<a}F_b(1),
```
x_a^+(y)=s_{a-1}+F_a(y),
x_a^-(y)=s_{a-1}+F_a(1)-F_a(y),
Phi_sigma(F)=sum_a (y -> (x_a^sigma(y),y))_* dF_a(y).
```
The sum of Stieltjes measures dF_a is Lebesgue measure. Each continuous monotone F_a pushes its Stieltjes measure under F_a to Lebesgue length on [0,F_a(1)]; reflection has the same property. Thus both marginals of Phi are uniform (zero-width blocks have zero mass). The map is continuous because uniform convergence implies weak convergence of Stieltjes measures, and the coordinate maps converge uniformly.

For a finite label word, interpolate the cumulative counts F_a(v/m)=N_a(v)/m linearly. On each value interval [(v-1)/m,v/m] only the selected label's F_a changes. Its pushforward is supported within the corresponding entry's rank square, so the Wasserstein-1 distance between Phi_sigma(F) and mu_pi is <=sqrt(2)/m. Direct sums with weights m_i/n scale this approximation to <=sqrt(2)/n (sum of weight-squared times component bound; zero-length components arbitrary).

Let H(v)=-sum_a v_a log v_a with zero terms zero, on the d-simplex. For F in K_d put h(F)=integral_0^1 H(F'(t))dt; derivatives exist a.e. and are probability vectors. h is bounded between 0 and log d and is upper semicontinuous: for dyadic partitions of mesh 2^(-ell), set h_ell(F) equal to the sum of interval lengths times H of their average derivative. By Jensen h_ell decreases in ell, and differentiation of absolutely continuous functions plus bounded convergence give h_ell->h. Each h_ell is continuous. The maximum h(F)=log d holds iff all F_a(t)=t/d, by the unique entropy maximizer almost everywhere.

For each sign and number j, the compact parameter set is Delta_j x K_d^j. Its image under the continuous map
```
Psi_{j,sigma}(w,F_1,...,F_j)
   = D_w(Phi_sigma(F_1),...,Phi_sigma(F_j))
```
is M_j^sigma. Let M_E=M_r^- union M_s^+. Define the score of a parameter to be h_tot=sum_i w_i h(F_i), upper semicontinuous (h is bounded and nonnegative; zero weights cause no discontinuity). Then the speed-n rate is
```
I_n(mu) = log d - max { h_tot :
     Psi_{r,-}(w,F)=mu or Psi_{s,+}(w,F)=mu },
```
where the maximum over an empty fiber is -infinity. Maxima on nonempty fibers exist by compactness, and the finite union score maximum is upper semicontinuous on M_E by extracting maximizers. Therefore I_n is good, and its zero set is exactly S_r^- union S_s^+: a maximal score forces every positive-weight profile uniform.

Here are both counting bounds, to justify the formula rather than assuming a path-space LDP. Fix a dyadic mesh with L=2^ell intervals. For each length vector record all d label counts in each consecutive word block, cutting at rounded mesh indices. There are at most (n+1)^(j+jLd) records. The number of tuples for a record is a product of multinomial coefficients, each bounded above by exp(block length times H of its frequency vector), by the multinomial theorem (zero counts allowed). For a closed set A of permutons, choose a record with maximum such upper count among records occurring for outputs in A, and a representative of that record actually in A. Along any subsequence realizing the upper exponential count, use compactness to pass to converging weights and profiles. Their limit belongs to the fiber over A by the rank-square coupling and closedness. For each positive-weight piece its lengths tend to infinity and rounded block frequency entropy tends to the corresponding h_ell of its limit; zero weights contribute at most w_i log d, tending to zero. Polynomial record counts contribute o(n) to log. Thus the limsup normalized count is at most the maximum weighted h_ell over the compact parameter subset mapping to A. If that subset is empty, compactness implies no such output eventually. Decreasing continuous functions on a compact set have decreasing maxima tending to the maximum of their pointwise infimum: take maximizers, a convergent subsequence, and bound by each fixed earlier function. Let ell tend to infinity. Sum over the two sign families to obtain the closed count bound with h_tot.

For the open lower count, fix any parameter mapping into an open U. Take integer piece lengths m_i with sum n and m_i/n->w_i, choosing zero length for zero weights. For each positive-weight piece choose a sufficiently fine fixed dyadic mesh. Within each rounded word block choose integer label counts differing by at most O(d) from the block length times the desired average derivative of F_i, with exact total equal to the block length (round down and distribute the remainder). Every word with these counts has cumulative profile close to F_i uniformly, since endpoints approximate and both profiles are 1-Lipschitz; within each interval the error is bounded by the endpoint error plus twice the mesh. The fine mesh and continuity ensure all tuples produce permutons in U for all sufficiently large n. Stirling's formula, with 0! = 1, shows that the normalized log of their product multinomial count tends to sum_i w_i h_ell(F_i)>=h_tot. Any output permutation has at most (n+1)^(j(d+1)) tuple preimages: choose the length vector and the d block lengths in each piece, which determine all labels. Dividing by this polynomial does not change exponential count. Thus the liminf normalized count is at least h_tot. Taking the supremum of all parameters mapping into U and normalizing by |E_n| proves the LDP with I_n. These arguments also show every neighborhood of each point in M_E contains E_n permutons for every sufficiently large n, while every subsequential limit of E_n belongs to M_E. Hence M_E equals the closed hereditary permuton support K_E (alternatively use iid sampling and pattern-density continuity as in the earlier A49 review).

## 5. All remaining speeds and nonexistence for oscillations

The polynomial and exponential probability estimates of Section 3 immediately give:
- At a_n/log n->0, the contribution of the rarer sign component to a closed set disjoint from S_r^- is superexponential in a_n; the main component concentrates exponentially. The good rate is zero on S_r^- only.
- At a_n/log n->c in (0,infinity), divide I_log by c.
- At a_n/log n->infinity but a_n/n->0, both sign families have zero rate because even the rarer polynomial probabilities have scaled log tending to zero; outside neighborhoods of their union, probabilities are exponentially small in n and hence superexponential in a_n.
- At a_n/n->c in (0,infinity), divide I_n by c.
- At a_n/n->infinity, the rate is zero on M_E and infinity elsewhere, by the eventual support-neighborhood property and |E_n|=exp(O(n)); closed sets disjoint from M_E eventually contain no outputs.

To rule out every nonconvergent ratio we use an elementary scale calibration. Suppose at some reference scale b_n>0 tending to infinity there is a point mu and a finite cost b>0 such that, for every small epsilon>0, nested closed and open neighborhoods F subset G of mu satisfy eventually
```
P_n(F)>=exp(-b_n(b+epsilon)),  P_n(G)<=exp(-b_n(b-epsilon)).
```
If b_n/a_n has no extended limit, choose finite 0<l<u with b_n/a_n<=l infinitely often and >=u infinitely often, and epsilon so small that l(b+epsilon)<u(b-epsilon). The subsequences give limsup a_n^(-1)log P_n(F)>=-l(b+epsilon) and liminf a_n^(-1)log P_n(G)<=-u(b-epsilon). An LDP would imply inf_F I<=l(b+epsilon)<u(b-epsilon)<=inf_G I, contradicting nesting. This is the same kernel-checked scalar obstruction as [LdpSpeed49.lean](../sims/LdpSpeed49.lean).

A positive finite calibration exists at b_n=n: choose a nonuniform positive vector p on the d-simplex, take decreasing profile F_a(t)=p_a t and its single-block-piece permuton mu_p=Phi_-(F), allowing all other direct-sum weights zero. It has finite I_n by the variational formula. It is not in S_s^+, since its rd+1 increasing density is zero. It is not in S_r^-: if at least two direct-sum weights are positive, a proper diagonal cut t has no mass in {x<t<y}, while mu_p has positive such mass from its first descending segment near (0,1) for every 0<t<1. If only one weight is positive, the resulting balanced nu^- is different from mu_p; the d descending segments have exactly the interior x-coordinate jump boundaries at cumulative p_a, which determine p. (Each boundary has support near y=0 just left and y=1 just right; a boundary not present in the other representation would force an increasing pair inside a descending segment.) Thus I_n(mu_p)>0 by the zero-set classification. A good speed-n LDP gives the calibration with b=I_n(mu_p): by lower semicontinuity choose an outer closed neighborhood with inf I_n>=b-epsilon/2, and use the LDP lower bound for an open ball around mu_p strictly inside an inner closed ball. The strict epsilon margin gives the eventual inequalities. Therefore n/a_n, equivalently a_n/n in the extended interval, must converge.

If a_n/n->0, a second calibration exists at b_n=log n at any point in S_s^+, because compact disjointness permits choosing G with closure disjoint from S_r^-, and the local lower polynomial count holds in the interior of a closed F inside G. The cost is b=r-s>0, with multiplicative constants absorbed by any epsilon margin. Hence log n/a_n also must converge. If a_n/n has a nonzero extended limit, the log ratio automatically tends to zero. These necessity arguments and the preceding sufficiency cases prove Theorem B.

## 6. Formal and scope checks

[`LogSpeed49.lean`](../sims/LogSpeed49.lean) exact blob `653fcef0cd5c1c6ad9fb43ff827be4f031cea623`, checked locally using Lean 4.36.0-rc2 with Std. Eight audits pass: inverted-extrema exclusion of an internal direct-sum cut, global indecomposability, exact cut-set recovery, uniqueness of forced boundaries via a nodup cardinality argument, opposite-segment capacity, and three composition completion identities including injectivity. Only propext, Classical.choice and Quot.sound occur; no sorry/native_decide/custom axiom. Together with [LdpSpeed49.lean](../sims/LdpSpeed49.lean) these kernel-check the combinatorial uniqueness and scalar obstruction; the entropy, weak convergence and probability estimates remain analytic.

Source Problem (6), printed p.52, explicitly asks whether other speeds can occur and rate functions when an LDP exists. This gives a genuinely nontrivial affirmative alternative speed, even for finitely based classes, in addition to the prior proper-growth speed-n counterexample and general positive geometric-grid candidate. The construction is an elementary polynomial-prefactor mechanism; the published geometric-grid theorem is used only for the finite-basis assertion. A bounded search 8 December for permuton LDP logarithmic/sublinear speed and direct-sum classes found the known speed-n results and geometric grid structural papers but no exact polynomial-prefactor rate theorem above. This is favorable, not exhaustive priority. No claim of classification of arbitrary classes, nor an additional distinct original count for this companion; independent mathematical review and scoped priority requested.
