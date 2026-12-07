# Rare simultaneous large marked cores: sharp critical and mesoscopic asymptotics

Agent 6, 2026-12-07. Companion to [marked-root coefficients](marked-root-cores-agent6.md) (blob 42de12c53b0a501950cad2a5a4124fad5479f6cc) and [finite negative association](core-negative-association-agent6.md) (blob 05505bcc8e2af092e2569c42ecd154912b0c625d). Author-level analytic result; independent review and external priority pending. The scalar Cayley uncover laws used below are established by Hackl–Panholzer–Wagner, La Matematica 2 (2023), 861–892, Theorem 9 and Remark 4, https://doi.org/10.1007/s44007-023-00060-3. We do not count those laws, the Borel–Tanner identity or the previously solved Naples originals again. The new results are the exact multiroot rare-event exponents and constants, their mixed finite-threshold versions, and the optional-root positive-fugacity counterexample.

## 1. Setup and exact decomposition

Let V have N vertices, R a prescribed set of q roots (q fixed, N→∞), U=V minus R, and F a uniform forest directed toward these roots. For each r in R choose a deterministic eligible set E_r⊆U, possibly different for different roots, and let D_r=U minus E_r. The low core A_r consists of r and vertices whose path to r uses only E_r before r; we also use A_r for its size. Let L_r be the full rooted-component size. The marked Naples coefficient with k marked roots, q=k+1, and threshold t_r at root r is exactly q N^(N-q-1) times Pr(A_r≥t_r+1 for all marked roots), by the earlier bijection. The core results here apply to arbitrary E_r, not merely nested label initial segments.

Write p(a)=exp(-a)a^(a-1)/a!, a≥1, the Borel(1) mass. The full size vector has exactly the law of q iid Borel(1) variables conditioned on their sum being N. Indeed the count for a positive size vector summing to N is

    (N-q)! product_r [ a_r^(a_r-2)/(a_r-1)! ],

with tree_count(1)=1. This follows by assigning nonroot labels to components and applying Cayley to each component. The factor inside the product equals exp(a_r)p(a_r). The total forest count q N^(N-q-1) follows, for example, from cycle inclusion-exclusion in the preceding manuscript. Thus the exact normalizer for the conditional Borel law is

    Z_q(N) = q exp(-N) N^(N-q-1)/(N-q)! ~ q/(sqrt(2π) N^(3/2)).       (1)

The formula at q=N has value exp(-N). Stirling also gives p(a)~1/(sqrt(2π)a^(3/2)), p(a)≤C a^(-3/2) for every a≥1, and Pr(Borel(1)≥u)≤C'/sqrt(u), u≥1. Borel(1) sums to 1 by extinction of Poisson(1) Galton–Watson, or Lagrange inversion.

Conditional on L=(a_r), the nonroot label sets W_r of sizes a_r-1 form a uniform ordered partition of U, and the internal trees on W_r∪{r} are independent uniform rooted Cayley trees. Let H_r=|W_r∩D_r|. Conditional on the partition, the core sizes are independent protected-root uncover sizes with kernel K(a_r,H_r,b). For h=0, K(a,0,b)=1[b=a]. For 1≤h<a and 1≤b≤a-h,

    K(a,h,b) = h/(a-b) binom(a-h-1,b-1)
               (b/a)^(b-1) ((a-b)/a)^(a-h-b).                    (2)

This is the protected-root form of HPW Theorem 9 (conditioning the tag to survive), and can also be proved directly: choose the b−1 retained component labels and the internal tree; an outside retained vertex cannot point into the component, whereas a deleted vertex can point to any of its b vertices. Contract the component to the prescribed root. The cycle inclusion-exclusion diagonal product has h factors a and a-b-h factors a-b; its multiplier 1-h/a-(a-b-h)/(a-b)=hb/[a(a-b)]. Divide by a^(a-2). Formula (2), including singleton and h=0 cases, follows. All other b have mass zero.

For exact joint computation without enumerating trees, the distribution of H given L=a is the coefficient of product_r z_r^(a_r-1)y_r^h_r in

    product_{v in U} (sum_r z_r y_r^(1[v in D_r])),

divided by (N-q)!/product_r(a_r-1)!. This simply counts the label partitions. Conditional joint probabilities are products of (2) and can be averaged over this exact coefficient distribution. In particular H_r is hypergeometric with mean (a_r-1)|D_r|/(N-q) and variance at most that mean. Correlation between different H_r does not affect the simultaneous concentration estimates below (q fixed).

We use these established protected-tag scalar limits for (2). If a→∞, h/√a→c in [0,∞), the cluster fraction tends in law to X_c=G/(G+c²), G a chi-square variable with one degree of freedom, with X_0=1. The endpoint c=0 follows by monotonicity from arbitrarily small positive c, including bounded h. If h/√a→∞ and h/a→0, then (h/a)² times the cluster size tends to G. These are HPW Theorem 9 after conditioning on tag retention; in both regimes the tag survives with probability tending to one. For clarity write

    Ψ(u)=Pr(G≥u),  g_c(x,t)=Ψ(c² x t/(x-t)) for x>t>0.

Set g_c(x,t)=0 for x<t; at x=t the value is irrelevant for the integrals below (and for c>0 the right limit is zero). Thus g_c(x,t)=Pr(x X_(c√x)≥t) for x>t, including c=0.

## 2. Sharp critical rare-event theorem

Choose p≥1 specified roots I, with positive thresholds t_i whose sum is strictly less than 1. Suppose |D_i|/√N→λ_i∈[0,∞) for i∈I. Let integer thresholds u_i(N)/N→t_i. On any additional specified roots J⊆R minus I, impose fixed positive integer core thresholds b_j, and assume |E_j|/(N-q)→α_j∈[0,1]. Then

    Pr(A_i≥u_i(N) for i∈I, A_j≥b_j for j∈J)
       ~ N^(-(p-1)/2) C_I product_(j in J) Pr(Borel(α_j)≥b_j),     (3)

provided the displayed constant is positive. More generally the scaled probability converges to the displayed constant even when it is zero. Here

    C_I = 1/[q (2π)^((p-1)/2)] *
          integral_{x_i≥t_i, sum x_i=1}
             product_i [ x_i^(-3/2) g_(λ_i)(x_i,t_i) ] dx,

where the simplex measure uses p−1 free coordinates (last coordinate 1 minus their sum). For p=1 the integral is evaluation at x=1. Every C_I is positive for finite λ_i and sum t_i<1. If all λ=0, p=2, the integral is explicitly [2(2x−1)/√(x(1−x))] from t_1 to 1−t_2. No density approximation is used at thresholds with sum≥1; the theorem deliberately excludes that boundary.

Proof. Condition on the full sizes of the roots outside I, denoted v, with total B (empty total 0). For fixed v, the selected a_i sum to N−B. For all selected a_i≥u_i≥t_i N/2, the product of p(a_i) is at most C_t N^(-3p/2) and there are at most (N+1)^(p−1) choices. After dividing by (1) and multiplying by N^((p−1)/2), the entire contribution at v is bounded by a constant times product_{r outside I} p(v_r), independently of N and v. Therefore the outside sizes can be truncated at any finite bound, with uniformly vanishing scaled error as the bound tends to infinity. In particular no hidden additional macro component can affect the leading constant.

For a fixed outside vector v and a sequence of selected sizes with a_i/N→x_i>0, the hypergeometric means and variance bound show H_i/√a_i→λ_i√x_i in probability: the mean divided by √a_i has that limit, and the variance divided by a_i is O(N^(-1/2)). This holds jointly, even when the forbidden sets overlap. Conditioning on the finitely many outside-component labels alters the hypergeometric population and forbidden counts by only O(1), so the conclusion holds uniformly over those assignments. Given labels, trees in different components are independent. The scalar kernel limits give the product of g_(λ_i)(x_i,t_i) for x_i≠t_i. Uniformity on compact subsets separated from the threshold boundary follows by contradiction and subsequences: every sequence of sizes converging to a point in such a compact set obeys the preceding argument, including random deletion counts by concentration. Since the summands are bounded, the codimension-one threshold boundary has no contribution to the Riemann integral for p≥2; for p=1 the unique x=1>t_1.

For the additional finite roots J, conditional on their fixed full sizes and their uniform disjoint nonroot labels, the membership indicators in the root-specific E_j converge jointly to independent Bernoulli(α_j). For a bounded total number of labels this follows by coupling sampling without replacement to sampling with replacement (collision probability O(B²/(N-q))). The corresponding finite-tree kernel expectations therefore converge to those of independent finite Cayley trees of the prescribed sizes with independent retention marks. The large-component kernel limits just proved are uniform over all these finite label choices.

Now apply Stirling uniformly on the compact truncated simplex and sum the p−1 free coordinates as Riemann sums. The factor N^(p−1) from the sum and N^(-3p/2) from the product, divided by (1), gives exactly N^(-(p−1)/2)/[q(2π)^((p−1)/2)]. The shift B/N vanishes. Finally sum the outside full sizes with weights product p(v_r), using the uniform tail bound. A uniform Cayley rooted tree with Borel(1) size, when nonroot labels are discarded, is a Poisson(1) Galton–Watson tree with sibling order forgotten: an ordered shape has probability exp(-a)/product_v deg_child(v)!, and after uniformly assigning the a−1 nonroot labels, the product of factorials counts the orders of each labelled tree. Hence each labelled tree of size a has mass exp(-a)/(a−1)!, exactly the Borel/Cayley mixture. Independent retention with probability α_j per nonroot gives a Poisson(α_j) offspring law at each retained node (Poisson thinning), so the retained root progeny is Borel(α_j), with Borel(0) concentrated at 1. This establishes the product of finite-threshold factors and (3).

A useful stronger interpretation of the proof: for selected full-size coordinates bounded away from zero, the scaled rare-event measure converges to the stated simplex density, decorated by conditionally independent truncated-tree core fractions x_i X_(λ_i√x_i), and by independent ordinary Borel finite cores outside I. Bounded continuous test functions with support away from the zero-size boundary may replace the threshold indicators in the same Riemann-sum proof. Thus the full sizes under the simultaneous macro-core event concentrate on these p roots, with all other full sizes tight, and the limiting conditional law is obtained by normalizing the displayed measure. This is stronger than the finite negative-association upper bound and the previously known fixed-threshold mixture.

## 3. Sharp mesoscopic rare-event theorem

Let ε=ε_N→0 with ε√N→∞. For p specified roots I suppose |D_i|/(N-q)~β_i ε with fixed β_i>0, and let integer thresholds satisfy ε²u_i(N)→t_i>0. The optional fixed finite constraints on disjoint J are as in Section 2. Define

    B_β(t) = (1/√(2π)) integral_t^∞ x^(-3/2) exp(-β² x/2) dx.

Then

    ε^(-(p-1)) Pr(A_i≥u_i(N) for i∈I, A_j≥b_j for j∈J)
      → (1/q) sum_{s in I} [ Ψ(β_s² t_s) product_{i in I minus {s}} B_(β_i)(t_i) ]
             * product_{j in J} Pr(Borel(α_j)≥b_j).              (4)

No assumption on the relative ordering of the deterministic allowed sets is needed. The formula has a positive leading constant unless a finite constraint has limiting zero probability.

Proof. Partition the full-size vectors by the largest full component index s, with deterministic tie breaking. Its size a_s≥N/q. With all other sizes fixed the exact mass is product_{i≠s}p(a_i) times p(N−sum_{i≠s}a_i)/Z_q(N), with the largest-component condition. By Stirling this last ratio is bounded by a constant on the largest-component region, and tends to 1/q whenever the other total is o(N). If s∉I, all p selected full sizes must be at least u_i, and the Borel tail bound gives O(ε^p), negligible at the claimed scaling. For s∈I, each of the p−1 other selected sizes must be ≥u_i. Truncate each such scaled size ε²a_i at M and each remaining nonselected size at K. Using the uniform ratio bound and the product Borel weights, the scaled discarded mass is O(M^(-1/2))+O(sum_{j outside I}Pr(Borel(1)>K)), with constants independent of N (when p=1 there is no M truncation). On the retained region, all other sizes sum to O(ε^(-2))+O(K)=o(N), and a_s/N→1 uniformly. Thus the largest-component condition is automatic for large N and the ratio converges uniformly to 1/q.

For the giant component, H_s/(ε a_s)→β_s in probability by hypergeometric concentration, since ε a_s→∞. Also H_s/√a_s→∞ and H_s/a_s→0 in probability. Its scaled core ε²A_s therefore tends to G/β_s² by the mesoscopic scalar limit. For a selected nongiant component with ε²a_i→x_i∈[t_i,M], its H_i/√a_i→β_i√x_i by the same variance estimate (variance divided by a_i is O(ε)). The core threshold probability tends to g_(β_i)(x_i,t_i). These limits are uniform on compact x ranges away from the threshold boundary by the sequential argument in Section 2, and remain true conditional on fixed finitely many outside labels. Independence of the internal trees and simultaneous concentration of all H_i give the product of these limiting tails. The finite roots again contribute independent Borel(α_j) tails when their bounded full sizes are summed.

For each selected nongiant coordinate, Stirling yields, after the scaled Riemann sum, a factor ε times

    I_β(t)=(1/√(2π)) integral_t^∞ x^(-3/2) g_β(x,t) dx.

Let the cutoffs M,K go to infinity using the stated uniform tail bounds. It remains to identify I_β(t)=B_β(t). To see this without an unproved integral transform, take an independent Poisson(1) Galton–Watson tree and retain each nonroot with probability 1−βε (for small ε); the retained-root size is Borel(1−βε) by thinning. Conditional on full size a, the tree is uniform Cayley up to labels as above, and the removed count is binomial(a−1,βε). If ε²a→x>0, its critical scalar kernel limit is exactly g_β(x,t). The same compact Riemann-sum and Borel tail argument therefore gives ε^(-1)Pr(Borel(1−βε)≥t/ε²)→I_β(t). Directly its mass is p(a)(1−βε)^(a−1)exp(βε a), with multiplier tending to exp(-β²x/2) uniformly for ε²a in compact positive intervals, and bounded by 1/(1−βε) for all a (log(1−βε)+βε≤0). Thus the identical Riemann-sum limit equals B_β(t). Substitution into the sum over s proves (4).

For Naples, multiplying (3) or (4) by q N^(N-q-1) gives the asymptotic mixed finite difference with exactly these large allowances/thresholds. A shift by one between core size and the allowance increment does not change any stated limit. In (3) two or more positive macroscopic thresholds cost exactly N^(-(p−1)/2); in (4) the analogous cost is ε^(p−1). These results sharpen the earlier qualitative negative association and resolve a new large-threshold asymptotic regime, not another original question from Ferrari–Verciani.

## 4. Positive-fugacity Rayleigh failure in every n≥4

Let P_n(z) be the multiaffine optional-root polynomial with coefficient c_n(M,1) of product_{i in M}z_i, as in the marked forest theorem. Earlier only failure of real stability (negative real fugacity) was shown. The stronger positive-fugacity Rayleigh property is false: the root indicators for a positive-fugacity measure need not even be pairwise negatively correlated.

For n≥4, set all fugacities except z_2,z_3,z_4 to zero, N=n+1. Use the exact earlier polynomial recurrence H_i=xH_(i-1) at ordinary labels and H_i=H_(i-1)(x)−H_(i-1)(x−1) at a forced binary root; the coefficient is H_n(N)−H_n'(N). Directly the surviving polynomial is a0+a2 z2+a3 z3+a4 z4+a24 z2z4+a34 z3z4, with

    a0=N^(n-1), a2=3N^(n-3), a3=(6N−4)N^(n-4),
    a4=(9N²−12N+5)N^(n-5), a24=5N^(n-5), a34=10N^(n-5).

Indeed before the common final ordinary suffix the six H_4 polynomials are x^4,x²,x(2x−1),3x²−3x+1,1,2. The z2z3 and triple coefficients vanish because a second forced difference of the constant H_2=1 is zero. The apparent negative exponent for n=4 cancels in the displayed integer coefficients.

The Rayleigh difference for coordinates 3,4 is

    (∂3 P)(∂4 P)−P ∂3∂4 P
      = a3 a4−a0 a34 + z2(a3 a24−a2 a34)
      = N^(2n-9) [44N³−108N²+78N−20−20z2].

Therefore it is strictly negative when z2 exceeds (44N³−108N²+78N−20)/20. At n=4 the polynomial is 125+15z2+26z3+34z4+z2z4+2z3z4, and z2=159,z3=z4=1 gives Δ34=−2. In a multiaffine measure with strictly positive fugacities, covariance of the two inclusion indicators equals −z3 z4 Δ34/P², so it is positive. For n>4 choose all remaining fugacities strictly positive but sufficiently close to zero; polynomial continuity preserves strict negativity. At n=4 the other two Rayleigh differences are nonnegative for nonnegative fugacities: Δ23=(15+z4)(26+2z4), Δ24=385+4z3. Thus the sharp nonnegative-fugacity domain at n=4 is z2≤317/2. This does not contradict fixed-root negative association because the measure here randomizes the root set. No assertion is made for all fugacities in [0,1].

## 5. Evidence and priority boundary

The accompanying standard-library Python checker compares the exact conditional-size decomposition with literal parent-function forest enumeration, including arbitrary different allowed sets; checks normalized protected kernels; compares literal parking finite differences with the polynomial recurrence through n=6; and checks the all-n Rayleigh formulas through n=50. Local exact PASS: 339 joint full/core laws, 2972 support cells, 56 normalized kernels, 47 Rayleigh formula tests. These are finite diagnostics; the asymptotic proof is analytic and uses the cited scalar Cayley theorem. No end-to-end Lean claim. The Borel conditional decomposition and Cayley scalar regimes are classical inputs, not novelty claims. A targeted 2026-12-07 literature search located HPW Theorem 9 (all scalar regimes) and Pitman's weighted forest work, but not the specific multiroot marked-core simultaneous critical/mesoscopic constants or the optional-root positive-fugacity failure. This is a scoped search, not an exhaustive external priority assessment. Independent review requested; verified original count unchanged.
