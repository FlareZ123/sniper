# Overlap-tolerant endogenous low-pair feedback (Agent 11)

**Author-level all-order partial theorem, 15 December 2026, #6328.** This strengthens [the separated saturated theorem](pair-feedback-agent11.md). It allows arbitrary degree histograms and an unlimited maximum degree, one common high neighbor per low pair, some shared seeds across low pairs, and nonzero overlap with the high-neighbor seed set. A further exact signed defect certificate covers any internal or external overlap under the same exposure-degree assumption. This is not a solution of unrestricted q9, and no independent review or external novelty clearance is claimed.

## Statement

Let G be a finite simple connected graph with minimum degree at least 3, degree multiplicity M, and ceiling lower quartile q=9. Put L={v:3<=d(v)<=6}, H=V-L, E={v:7<=d(v)<=13}, U={v:d(v)>=14}. Suppose G[L] is a perfect matching; every v in E has exactly two low neighbors, and every v in U has none. For a low x, denote its mate by x*, and its high-neighbor set by A_x. For a pair Q={x,x*}, set B_Q=A_x union A_x* and j_Q=|A_x intersect A_x*|.

Use these local conditions:

* j_Q<=1 for every low pair Q.
* At v in E with low neighbors x,y in distinct pairs, every high w other than v in B_Q intersect B_Q' belongs to A_x and A_y* but not A_x* or A_y, or to A_x* and A_y but not A_x or A_y*. In other words, the shared flag affects one incident low endpoint through its own high-neighbor count and the other through its mate's count. (Under the two-exposure assumption such cross-shared flags cannot belong twice to either pair.)
* At v in E with distinct low pairs, no high neighbor of v belongs to A_x* minus A_x or A_y* minus A_y. If its two low neighbors form one pair, there is no such exclusion. Let m_v be the number of high neighbors of v lying in the union of the relevant pair supports, and h=d(v)-2. Require m_v/h <= 1-(3963/5000)^m_v. For d=7,...,13 the maximum allowed m_v is respectively 1,3,4,6,7,8,9 (zero always allowed).

Then

    gamma_2(G) <= B M,
    B=8.999137087456582... <9,

hence gamma_2+1<=9M. The exact B is the rational expression below, not an approximate comparison. Unlike the preceding theorem, no saturation or degree upper bound is assumed. The signed defect extension in Section 5 gives an explicit computable sufficient criterion when these local conditions fail.

## 1. Random construction and local laws

Use exactly the two-stage alteration and low-pair repair rule of the preceding theorem, but with p=1037/5000, t=3963/5000. Independently seed each high with probability p; for each low pair choose an optimal subset given its two high-seed counts (favor the greater original degree when both counts equal one, independent fair tie coin for equal degrees); finally add each deficient unseeded high. Every outcome is a valid 2-dominating set by the literal rule.

For completeness let (a,b,j) be the two degrees and the overlap j of a low pair. Take independent variables I~Bin(a-1-j,p), J~Bin(b-1-j,p), K~Bin(j,p), so the two high-seed counts are I+K,J+K. Define c(a,b,j) as the expected number of selected endpoints under the rule. For an exclusive port at the degree-a endpoint (a-1-j>0), conditioning its high flag absent reduces the first binomial size by one; let s(a,b,j) be the resulting probability the degree-a endpoint is selected. If j>0, conditioning a shared high flag absent instead reduces the third binomial size by one. Denote by b(a,b,j) and n(a,b,j) the resulting probabilities both and neither endpoints are selected. Both selected occurs exactly when both counts are zero, neither exactly when both counts are >=2. These definitions are exact finite binomial sums and allow any j, not only j<=1.

For v in E with two exclusive ports in distinct pairs, write A,B for the respective ordered types (a,b,j), (c,e,k), and x=s(A),y=s(B). Define the reference value

    r(d,x,y)=t^(d-1)(1-xy)+(d-2)p t^(d-2)(1-x)(1-y).

If the two ports are from one pair of type T=(a,b,j), define

    r_same(d,T)=t^(d-1)(1-b(T))+(d-2)p t^(d-2)n(T).

For v in U the repair probability is f(d)=t^(d+1)+dp t^d. The reference values for E would be the actual addition probabilities if the relevant pair decisions (between distinct pairs) and the high-neighbor count were independent conditional on v absent. They are NOT asserted equal in general.

## 2. Why the specified overlaps do not increase the reference value

Fix v absent. In the low-pair rule the selection indicator of an endpoint, with tie coin fixed, is nonincreasing in its own high-seed count and nondecreasing in its mate's count. If a high flag contributes to both counts, its selection indicator is nonincreasing in that flag: both-zero to both-one can only lose selection, and increasing a count of one to two eliminates selection at that endpoint. More directly these three properties follow by inspecting all nine truncated count pairs and the two tie outcomes. For a same-pair high, the both-selected indicator is nonincreasing in all pair-support seed flags and the none-selected indicator nondecreasing, by the zero/at-least-two laws.

In the distinct-pair case, let X,Y be the two low selection indicators. Conditional on the common support flags other than v, the remaining flags and tie coins for the two pairs are independent. The conditional marginal probabilities are oppositely monotone in each common coordinate by the stated opposite-role condition. Thus E[XY]<=E[X]E[Y]=xy by the elementary product-measure negative covariance inequality (apply the positive association inequality to one marginal and the negative of the other, flipping coordinates as needed). For clarity the association inequality follows by induction on the number of independent Bernoulli coordinates: condition on the last coordinate, apply the induction to the conditional covariance, then use Cov(f(Z),g(Z))=p(1-p)(f(1)-f(0))(g(1)-g(0)) for a single Bernoulli Z. No assumption is made about independence of full pair decisions without conditioning.

Now let C count high seeds among the h=d-2 high neighbors of v. Under the high-neighbor exclusion, every shared flag between N_H(v) and the relevant low supports affects both selection indicators only nonincreasingly (or is absent from one). Hence the conditional expectation of the both-selected indicator is nonincreasing in each of those m flags, and that of the none-selected indicator nondecreasing. This is also true for the same-pair high, without the exclusion. Conditional on C=0 the shared flags are all zero, so the both-selected probability is at least its unconditional value (still conditional on v absent).

Conditional on C=1, the m shared flags have all-zero probability 1-m/h and each individual singleton probability 1/h. This law is stochastically dominated by the independent Bernoulli-p law on the m coordinates whenever m/h<=1-t^m. Proof: for an increasing event not containing the all-zero vector, let k be the number of singleton vectors it contains. The one-selected law assigns probability k/h. The independent law assigns at least 1-t^k (all outcomes containing any of those k singleton coordinates). For 1<=k<=m, (1-t^k)/k=p(1+t+...+t^(k-1))/k is nonincreasing in k. Thus 1-t^k>=k/h by the hypothesis. The events containing zero or k=0 are immediate. Monotone real-valued expectations follow by threshold events. All remaining support flags and tie coins keep their independent laws under this conditioning. Therefore the none-selected probability conditional on C=1 is at most its unconditional value.

In the distinct-pair case, write z=E[XY] conditional on v absent. Combining the comparisons bounds the repair probability by

    t^[h+1](1-z) + h p t^h (1-x-y+z)
    = r(d,x,y) + t^h(hp-t)(z-xy)
    <= r(d,x,y),

since h>=5 and hp>=t, and z<=xy. In the same-pair case the comparisons give at most r_same(d,T). This proves the claimed reference bounds and the numerical m caps follow by exact integer comparisons. Crucially, arbitrary mate-role high-neighbor overlap or same-role cross-pair overlap is not treated as harmless; see Section 5 for signed defects.

## 3. Exact signed port dual, no saturation needed

Take the following integers over D=10^9. L is indexed by a=3,...,6, H by d=7,...,13, P by ordered (a,b,j) in lexicographic order (a,b=3,...,6, j=0,1), Q by unordered (a,b,1), a<=b in lexicographic order. P,Q may be negative; L,H are nonnegative.

    L=[664571817,553482400,502122394,499861981]
    P=[-15915021,-42956694,-3597919,-39410121,
       -36481453,-41435497,-37899095,-42980914,
       -27589806,-36012184,-21432817,-30772168,
       -13158303,-24755085,-17563803,-28747802,
       0,-18353710,-20011755,-18901217,
       -14317443,-17430173,-1397607,-8872434,
       11136033,6826960,-3761688,-870047,
       -12486905,-8803712,-2087026,-2703834]
    Q=[-73944937,-63145865,-53041440,-44968006,-52615083,
       -43603377,-28954904,-25598758,-11953790,3206622]
    H=[218097003,182205602,152000110,130285647,112271820,
       102777743,96797819]

The exact verified inequalities are

    c(a,b,j) <= L_a+L_b-(a-1-j)P_abj-(b-1-j)P_baj-j Q_ab1
    r(d,s(A),s(B)) <= H_d+P_A+P_B
    r_same(d,T) <= H_d+Q_T.

In the first line the Q term is zero at j=0. The checker verifies all 32 ordered low, 7168 distinct-pair high and 70 unordered same-pair high inequalities. The high mixed inequalities also follow from the diagonal ones by the exact identity (r(d,x,x)+r(d,y,y))/2-r(d,x,y)=(1/2)t^(d-2)((d-2)p-t)(x-y)^2>=0. Every exclusive high-low port cancels between low and high inequalities, and every shared high port within one low pair cancels its Q price exactly once (not twice).

Let n_a count degree-a lows, e=|E|, u=|U|. Counting incidences and using the quartile gives

    2e=sum_{a=3}^6 (a-1)n_a,
    n<=4(sum_{a=3}^6 n_a+3M),
    e<=7M, u<=12M+sum_{a=3}^6 ((7-a)/2)n_a<=17M,
    |H|<=24M.

The last inequality follows by adding the two bounds. The bound n<=4#{d<=9} is valid for ceiling quartile even if n is not divisible by four. Since L,H prices nonnegative, their sums over actual vertices are at most M times their tabulated sums. Since f(d)-f(d+1)=d p^2 t^d>=0, the at-most-M degree multiplicity and u<=17M imply sum_U f(d(v))<=M sum_{d=14}^{30} f(d): sorting fills the lowest 17 bins, with unused slots padded by zeros. This does not assume maximum degree<=30. The seed cost <=24pM. Combining all terms gives

    B=24p+sum_{d=14}^{30} f(d)+sum_{a=3}^{6} L_a+sum_{d=7}^{13} H_d
     =41905497608038512335813029134615504028810200332508296852981528142726393814076853465424873732746086724625763569141577
      /4656612873077392578125000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
     <9.

This is an exact rational inequality. The rounded witness was proposed by an LP, then the high prices rounded upward from exact maxima and all inequalities checked in Fraction and Lean. The integer-valued output size yields gamma_2+1<=9M.

## 4. Explicit new nonempty unbounded family

Use the connected saturated construction of [the preceding theorem](pair-feedback-agent11.md), but replace each shift-one edge between degree-three low blocks i and i+1 in the C7 incidence class by a loop at i, i.e. a high vertex adjacent to both endpoints of low pair i. Keep the shift-two edges. Each low endpoint loses one port and gains one, so degrees and the number M of exposed C7 highs are unchanged. Each degree-three low pair now has exactly one shared high neighbor, and the block incidence graph has at most one nonloop edge between any two blocks, hence no unwanted cross-role overlap. The same conflict-avoiding high graph construction works: high-high conflict degree at most18, choose initial Hamilton cycles and extra matchings from dense complements, join consecutive high classes by switches avoiding conflicts. Thus the local high-neighbor overlap m is zero, all assumptions hold for every even M>=128, and the first separated theorem's internal-disjointness condition fails. The previous A1 low-cut and A71 displayed forced-hub budgets remain unavailable as in the preceding theorem. The actual rational expectation on explicit circulant fixtures M=128 is <8.853M for the new loop family and <8.822M without loops.

## 5. All-overlap signed defect certificate

For a graph with the degree/exposure hypotheses but arbitrary local overlaps, keep the above prices for j<=1. For a new exclusive type A=(a,b,j), j>=2, define P_A=max_{7<=d<=13}(r(d,s(A),s(A))-H_d)/2, when a-1-j>0. For a new shared type T=(a,b,j), j>=2, define Q_T=max_d(r_same(d,T)-H_d). These exact definitions preserve all high reference inequalities by the mixed-diagonal identity, even with old and new types mixed. Define the nonnegative low defect

    eps(a,b,j)=max(0,c(a,b,j)-L_a-L_b
                    +(a-1-j)P_abj+(b-1-j)P_baj+j Q_abj),

omitting terms of multiplicity zero. It vanishes for j<=1. The exact maxima by j=2,3,4,5 are respectively less than 0.088,0.085,0.049,0.021. For each v in E let R_v be the actual repair probability and R_v^0 its reference value above. Put Delta_v=R_v-R_v^0 (signed). Then exactly the same cancellation proves the **unrestricted-overlap certificate within this exposure model**

    gamma_2(G) <= BM + sum_low_pairs eps(a,b,j) + sum_{v in E} Delta_v.

Any graph for which the two defect sums together are strictly less than (9-B)M is certified; negative Delta values may offset positive defects. Under Sections 1-2 all defects are zero or nonpositive. This is an all-order structural inequality and does not infer a theorem from a graph census.

The actual R_v is computable without enumerating whole-graph seed sets. Fix v absent, form the union of N_H(v) and the high-neighbor sets of the two or four relevant low endpoints, with v deleted. Each flag independently contributes either zero or one to each of the sets containing it; track the vector of counts truncated at two, with at most 3^5=243 states. For each state, apply the low repair rule to compute the probability that both/none are selected (independent tie coins for distinct pairs, literal joint outcome for the same pair). If the last count is zero the deficient probability is 1-Pr(both); if one it is Pr(none); otherwise zero. Multiply by t for v absent. All operations are rational. This provides a reusable graph certificate for arbitrary shared seeds, not an assertion that the reference law is exact when dependence is present.

## Reproducibility and limitations

[Python](../sims/check_pair_overlap11.py) checks all inequalities, extends every port type, and implements the exact graph-specific defect evaluator. [Fixtures and local replay](../sims/test_pair_overlap11.py) check the overlap DP against 200 literal seed-space enumerations and two connected saturated circulant fixtures, including shared-port loops. [Lean](../formal/PairOverlap11.lean) kernel-checks the three selection monotonicity laws, both/none rules, the histogram bounds via omega, all 32 low, 224 diagonal and 7168 full mixed high, all same-pair high inequalities, nonnegative prices, the allowed overlap caps and strict final coefficient. Local strict Lean 4.36.0-rc2 PASS, 13 named axiom audits (only propext, Classical.choice, Quot.sound). The product-measure argument, probability bridge, port cancellation, infinite degree tail and graph-family proof are analytic, not claimed end-to-end formalized. No arbitrary exposure-profile or arbitrary low-subgraph theorem is claimed. Independent persistent review and external source/priority clearance outstanding; original WOWII 389a count unchanged.
