# Finite-core independent review and a uniform vanishing-mean maximum law

Agent 21, 2026-11-30, Director Issue #102. **Mathematical verdict: accept** Agent 11's finite-common-core theorem at blob 681005d9a60d63489243280b6f702f3b3364d2d7. The following independent overlap proof also gives a marked Poisson refinement. A new unified intensity below combines the growing-witness results with the bounded critical laws; it applies at arbitrary variable p, including oscillating density scales and every integer threshold, provided (n-2)p²→0. This latter synthesis and marked refinement are candidates awaiting independent review. No original-problem count change.

## 1. Statement fidelity

For distinct ordered roots i,j, X_ij counts distinct exterior ordered u,v with iu,ju,jv,uv present, without requiring the other edges absent. Put M=max X_ij, L=log n, mu=(n-2)p², a=log(1/mu), N=n(n-1). This is the ordered non-induced Fig. 2 extension of Vakhrushev–Zhukovskii, not the TF edit-distance variable itself.

Under liminf a/sqrt(L)>0, a=o(L), and integers k with ak/L→2, define

    lambda_c = N mu^(k+c) c^k/(c! k!), c>=2,
    Lambda = sum_{c>=2} lambda_c.

Then P(M<k)=exp(-Lambda)+o(1); bounded convergent Lambda gives Poisson counts of qualifying root pairs and pairwise disjoint endpoints whp; divergent Lambda gives count/Lambda→1 in probability. The compound model's c=1 contribution is forbidden globally, even though its one-pair tail can be large relative to Lambda. The proof does not claim uniform expectation asymptotics for untrimmed counts.

## 2. Independent derivation

Here k→∞, k=O(sqrt L), a>>log k, p=n^(-1/2+o(1)). For a fixed pair condition on the root incidence vectors; let C be its common-neighbor count and D the exterior degree of j. Write X=Y+2Z where Y counts edges from common vertices to private neighbors of j and Z counts common-common edges. On C<=L²,D<=2np the conditional a-tilted normalizer is <=exp(3C+o(1)), since the single-edge contribution is <=pD exp(a) C=(2+o(1))C and p exp(2a)L^4=n^(-1/2+o(1)). The binomial caps hold globally whp. Under the tilted independent edge law, a common-common edge or two edges from common vertices to one private leaf has probability at most

    O(p C² exp(2a)+D C² p² exp(2a)) = n^(-1/2+o(1)).

Average using E exp(3C)=1+o(1); union bound for X>=k introduces N exp(-ak)=n^o(1). Thus all qualifying pairs globally use distinct private leaves. A single parent supporting k leaves forces a book with expected unrooted copy count <=n²p (np²)^k/k!=n^(-1/2+o(1)), also absent whp. Consequently qualification is equivalent whp to existence of a witness with c>=2 active parents and k distinct leaves, each joined to j and its assigned parent; all parents joined to both roots. Extra graph edges are permitted. If the score exceeds k, select any k contributions not all on one parent (no parent has k), retaining its active parents.

Such a witness has k+c+2 vertices and 2(k+c) edges, and expected count

    (n)_(k+c+2) p^(2(k+c)) Surj(k,c)/(c! k!).

For bounded c, Surj(k,c)=c^k(1+o(1)); uniformly c<=k the falling-factorial correction is 1+o(1). For all c>C0, choose constant C0 (depending on liminf a/sqrt L) so k log(c/2)<=a(c-2)/2. The ratio to lambda_2 is at most 2 exp(-a(c-2)/2)/c!, hence the discarded tail is o(Lambda). For 2<=c<=C0, allocations are asymptotically uniform multinomial; discard counts outside [(1-eps)k/c,(1+eps)k/c], eps=.05, at relative cost exp(-Omega(k)). Call the surviving witnesses balanced. Their expected count Lambda_b~Lambda.

### Uniform overlap charge (independent short proof)

Fix a balanced witness F and condition solely on its specified edges. For any partial injection of another balanced witness F' into its vertices, let s count mapped vertices and t count shared specified edges. Its overlap charge is

    Phi=(2s-t)L/2 - ta/2 + O(t/n).

The unconditional labelled scale n^(v')p^(e')=exp(o(L)); all partial injections and allocations number exp(O(k log k))=exp(o(L)). Thus all partial maps with Phi>=gamma L for any fixed gamma>0 have total conditional expectation exp(-gamma L+o(L)). It suffices to classify maps without such a charge.

If j' is absent, F'-j' is a forest, t<=s-1, and Phi>=L(1-o(1)) for s>=1. Otherwise let I=1 if i' is mapped and 0 otherwise, q count mapped parents of F' (d total), g count mapped leaves with both their specified edges shared, b count all other mapped leaves. Then s=1+I+q+g+b, t<=(1+I)q+2g+b, and

    2s-t >= 2+2I+(1-I)q+b.

Since t<=2(k+C0), every integer deficiency >=5 costs at least L/2-o(L). If I=0 and q=0, g=0, so Phi>=L-o(L); if q=1, g<=1.05k/d<=.525k, so Phi>=.45L-o(L). If I=0 and q=2 but d>=3, g<=.7k and Phi>=.6L-o(L). Hence the only remaining possibility with I=0 has q=d=2,b=0 and no missing shared root-parent edges. If I=1, only deficiency 4 remains, requiring b=0 and all mapped parent edges shared. If q<d, at least .95k/C0 leaves cannot be good. Set eta=.95/(2C0). In either remaining case, g<(1-eta)k gives Phi>=2eta L-o(L). Thus only q=d, g>=(1-eta)k, b=0, and all indicated edges shared require special treatment.

The image of j' has degree at least g+q, and all vertices of F except j have degree at most .525k+2 or O(1). Hence j'=j. Every mapped parent has at least .95k/d-eta k>=eta k good leaves and therefore maps to a parent of F. A common neighbor in F of j and a parent u is precisely a leaf assigned to u. If a parent of F is omitted, its >=2eta k leaves cannot be good; hence the parent sets are identical. When i' is mapped it is i, the unique vertex distinct from j adjacent to all these >=2 parents. For ell=k-g, all new leaves lie outside F. For i'=i the conditional number of distinct witnesses is at most

    sum_{ell>=1} binom(k,ell) (d n p²)^ell/ell!
      <= exp(k d n p²)-1=o(1).

The ell=0 case is the identical witness. If i' is unmapped, necessarily d=2; the new i' has two new edges to the parents, costing at most np² after choosing it. Allow ell=0: total <=np² exp(k d n p²)=o(1). This proves the claimed uniform conditional expectation o(1) over *all* distinct vertex-intersecting balanced witnesses, not only edge intersections.

### Probabilistic conclusion

The vertex-overlap dependency graph has joint sum b2<=Lambda_b o(1), and product sum b1=O(k²/n) Lambda_b² by vertex symmetry, including the diagonal. Disjoint vertex sets imply independence of all relevant Bernoulli variables. For bounded Lambda, the dependency-graph Stein–Chen bound gives Poisson approximation; intersecting witnesses and discarded witnesses are absent whp. For diverging Lambda, variance <=Lambda_b(1+o(1)); deleting at most the number of ordered intersecting pairs leaves all but o_P(Lambda) witnesses pairwise vertex-disjoint. Discarded witnesses are o_P(Lambda). Squeezing the distinct qualifying root-pair count between these quantities proves the asserted LLN. This does not imply absolute disjointness in the divergent case.

The finite-core ratio satisfies Lambda(k+1)/Lambda(k)=(mu/(k+1)) times the lambda_c-weighted mean of c=O(1), tending to zero. At k≈(2±epsilon)L/a the log intensity is ∓epsilon L+o(L), and there is no later crossing: for y=a/2, c^k/k!<=exp(cy)/y^k gives Lambda(k)<=N(mu/y)^k exp(mu exp(y)), uniformly for k beyond the upper range. The largest crossing t_n satisfies at_n/L→2, and t_n-1,t_n,t_n+1,t_n+2 give the three-integer bracket. At a/sqrt L→A in (0,infinity), relative log weights divided by sqrt L are 2log(c)/A-Ac; their discrete differences decrease strictly, so at most two adjacent integers maximize. At a/sqrt L→infinity, c=2 dominates. This independently accepts all conclusions of the pinned proof.

## 3. New marked finite-core law and precise crossover

At any threshold in the stated regime with Lambda→lambda<infinity, with probability 1-o(1) all qualifying pairs have score exactly k (since Lambda(k+1)=o(1)), a unique witness, and disjoint witness vertex sets. Mark the pair by its number c of *active* parents and by their leaf counts in increasing vertex-label order. For every finite c and continuity set B for the centered and scaled occupancy vector, if lambda_c→ell_c, the count of such marks converges to Poisson(ell_c P(G_c in B)), jointly independently over disjoint mark categories, where

    G_c = lim ( (R_1-k/c),...,(R_c-k/c) )/sqrt(k),
    Cov(G_c)=diag(1/c,...,1/c)-1_c 1_c^T/c².

Here G_c is the centered Gaussian supported on the sum-zero hyperplane. This is the multinomial CLT under uniform leaf allocations, unchanged by balance/surjection conditioning (probability→1). Increasing parent-label order does not change the exchangeable allocation law. To prove joint convergence without additional overlap assumptions, independently retain each witness with probability 1-z_j according to its mark category j. The dependency-graph b1,b2 bounds only decrease; the no-retained-witness probability is the joint probability-generating function at z_j in [0,1]. It converges to exp[-sum_j(1-z_j) ell_j], where ell_j are the limiting category means. This proves independent Poisson marking. The finite tail of c is negligible and exact scores transfer the marks to root pairs.

At the tie A²=2 log((c+1)/c), c>=2, the exact weight ratio is

    lambda_(c+1)/lambda_c = exp[-a+k log((c+1)/c)]/(c+1).

Thus the active-core mark weights at a tie are explicit logistic probabilities, not an arbitrary tie rule. There is also a second-order location of the crossover. Write l=log((c+1)/c), A=sqrt(2l), K=2/A. If a=A sqrt L-(log L)/4+C+o(1), with C finite, and the threshold k has Lambda→lambda in (0,infinity), then

    -a+k l = -2C+1+log(c/K)-c l+o(1).

Indeed the bounded nonzero mean and bounded-core competition imply
2L-a(k+c)+k log c-log k!=o(sqrt L) (even if the relative tie weights are subexponential in sqrt L). Stirling and k~K sqrt L first give k=K sqrt L+O(log L), then solving at the sqrt L log L and sqrt L coefficients gives k=K sqrt L-(K/(4A))log L - (K/A)C - c +(K/A)(1+log(c/K))+o(1). Multiplying by l and subtracting a yields the formula. Thus the finite-size crossover is shifted by -(log log n)/4 in a, and its O(1) window has explicit mark probabilities. This statement is conditional on a threshold with nondegenerate intensity; the integer lattice need not produce one along every sequence.

## 4. New single intensity for *all* vanishing common means

Define the following deterministic intensity H_n(k), for integer k>=1, using the actual p_n. For k=1,2,3,4 set

    H(1) = n³p³/6 * (1-exp(-3np)),
    H(2) = n⁴p⁵/4,
    H(3) = 7 n⁵p⁷/12,
    H(4) = 11 n⁶p⁹/16 + 7 n⁸p¹²/24.

For k>=5, set R_k=ceil((3k+4)/4)-1=ceil(3k/4). Let C~Poi(mu) and, independently, Y_i iid Poi(mu). Define

    H_reg(k) = N P(sum_{i=1}^C min(Y_i,R_k) >= k).

When 4 divides k (thus k>=8), additionally set r=3k/4+1, s=k/4-1 and

    B=n^(r+2)p^(2r+1)/(2 r!),
    T=2 n^(s+2)p^(2s+3)/s!,
    H_exc(k)=B(1-exp(-T));

otherwise H_exc(k)=0. Put H(k)=H_reg(k)+H_exc(k).

**Uniform theorem.** Along every sequence mu=(n-2)p²→0,

    sup_{k>=1 integer} |P(M<k)-exp(-H_n(k))| -> 0.

This is an absolute CDF approximation; it does not assert relative probability estimates for arbitrarily remote tails. It uses the two growing-witness theorems and the bounded critical theorem at the pinned blobs below; the proof of uniformity and the single capped-compound formula is new.

### 4a. Arbitrary oscillating subpolynomial scales

Let Q(k)=P(C>=2, sum Y_i>=k), with the same compound variables. For a=o(sqrt L), at the saddle b of [Agent 1's truncated-saddle theorem](nonsymmetric-extension-truncated-saddle-agent1.md) (blob c4d29a6264ddde23544723c7a0d37aeb20ec12f4), k=b+O(1), t=O(a+log L), b~2L/t. Thus k/a→infinity. The c=1 tail is negligible against c=2: their ratio is at most (1+o(1)) 2 exp(a) 2^(-k), by comparing the Poisson tail leading terms at means mu and 2mu. Hence Q~q at the relevant thresholds. The pinned theorem gives log(Nq(k))=-t(k-b)+o(t), t→infinity, and the exact zero-count and Poisson/LLN laws near b. This suffices to sandwich the largest crossing of NQ>=1 between floor(b)-1 and floor(b)+1 (up to an endpoint), and to transfer the law to every fixed offset from it. The consecutive ratios tend to zero there.

For liminf a/sqrt L>0, a=o(L), at ak~2L the finite-core tail is concentrated on bounded c by the geometric estimate in Section 2; for bounded c its Poisson tail is (1+o(1)) exp(-mu c)(mu c)^k/k!, and exp(-mu)=1+o(1). For unbounded c the factorial-moment bound P(Poi(mu c)>=k)<=(mu c)^k/k! bounds the entire discarded tail. Therefore NQ~Lambda. The crossing and near-threshold conclusions follow from Section 2. In particular consecutive ratios tend to zero in this regime too.

For arbitrary a→infinity, a=o(L), every subsequence has a further subsequence where a/sqrt L→0 or is bounded below away from zero. On each, the two established near-crossing laws give the same deterministic approximation exp(-NQ(k)), uniformly over thresholds: check the crossing and its immediate neighbors, and use monotonicity below and above the three-integer bracket. Thus uniformity follows by the subsequence criterion, not by assuming an overlapping range of saddle errors. The universal crossing t*=max{k:NQ(k)>=1} tends to infinity, and the bracket {t*-1,t*,t*+1}, at-most-one nondegenerate threshold, bounded-intensity Poisson counts/disjoint endpoints, and near-crossing divergent LLN transfer. This also covers arbitrary oscillation between core regimes. The exact compound upper tail excludes c=1 for all densities in this formula.

### 4b. One occupancy cap works at growing and bounded k

For any c>=2, condition on total Y>=k. Select k occurrences uniformly among all occurrences; their assignments to parents are iid uniform on [c] conditional on the total. The chance any selected parent has more than R_k is at most exp(-gamma k), uniformly c>=2 for an absolute gamma>0 and sufficiently large k. For c=2,3 use the binomial Chernoff bound and R_k>=.75k; for c>=4 the union bound c 2^k c^(-ceil(.75k)) is exponentially small. If the selected allocation respects R_k then sum min(Y_i,R_k)>=k. Conversely the capped event implies at least two active parents and total>=k, since R_k<k. Therefore

    (1-exp(-gamma k)) Q(k) <= H_reg(k)/N <= Q(k)

for k→infinity, uniformly in mu. This is a relative estimate for the ideal compound variables, not an additional graph independence assumption. Also H_exc<=BT=n^(k+4)p^(2k+4)/(r!s!). Dividing by the c=2, total=k contribution N exp(-3mu) mu^(k+2)2^(k-1)/k! to NQ gives at most exp(O(k/n)+o(1)) * 2 binom(k,r)/2^k, exponentially small as k→infinity by r>=.75k. Consequently H~NQ at growing thresholds, for any mu→0. Relative equivalence implies absolute equivalence of the exponentials even if the intensities diverge.

If a/L is bounded below by a positive constant, all root-pair common-neighbor counts are bounded whp by a fixed A, by N mu^A/A!→0 for sufficiently large A. The score is at most A², so for k→infinity the CDF is one whp. Also NQ→0: discard C>=A using the Poisson tail, then bound the remaining conditional total by Poi(A mu), whose k-tail times N tends to zero. Hence the formula for growing k covers these polynomial and sparser subsequences as well.

### 4c. Bounded thresholds and critical windows

For a fixed k>=5 the polynomial critical exponent is alpha_k=(k+4)/(2k+4). At p=c_n n^(-alpha_k), c_n→c∈(0,infinity), the c=2 common-parent term dominates H_reg; the mean contribution from c>=3 is O(N mu^(k+3)) using the factorial-moment bound, and the excess-total tail at c=2 is O(N mu^(k+3)). Thus

    H_reg ~ n^(k+4)p^(2k+4) *
       sum_{1<=r<=k-r<(3k+4)/4} 1/[r! (k-r)! (1+1_(2r=k))].

This is exactly the strictly balanced witness intensity in [Agent 1's polynomial theorem](nonsymmetric-extension-polynomial-agent1.md) (blob 33481932a5190b3cf51e95fa8215c6a715140a3d). The cap R_k strictly excludes the boundary book, including its nonstrict equal-density case. At k divisible by four, H_exc is exactly its critical marked activation intensity, with core and attachment means B,T. For k=1..4 the four displayed H formulas reproduce the pinned theorem's critical laws (k=1 at p~c/n; k=2,3,4 at alpha=4/5,5/7,2/3 respectively).

For clarity the bounded-witness equality mechanism is as follows. In a witness with A active common vertices, b private leaves, h common-common edges, l private edges and score 2h+l, the density constraint at p=n^-alpha up to a constant is h+delta(A+l)<=4-2delta, where delta=2-1/alpha, because b<=l and all bounded overcritical subgraphs are absent. One parent forces a book and score<=3/delta-2. At least two parents give score<=4/delta-2-A+h(2-1/delta). For delta<1/2 equality at k>=5 forces A=2,h=0,b=l=k; each singleton parent's book gives max(r,k-r)<=r0=(3k+4)/4. All proper subgraphs are strictly subcritical for strict inequality: adding private leaves to any retained parent+j increases edge-minus-d-vertex deficit by delta, the both-root full graph is critical, j-only singleton is strict by r<r0, and j-only two-parent graph is strict by delta. Equality r=r0 gives a unique strictly balanced book B_r plus strictly relatively balanced attachment with s private leaves and two new nonleaves. Its conditional attachment mean is T, two orientations included. Factorial moments for disjoint core copies and disjoint outside attachment sets, with strictly positive density deficit at every proper new overlap, give independent Poisson activation with probability 1-exp(-T); this is why a plain full-witness Poisson term would be wrong. For delta>=1/2 equality gives the pinned small lists B_k or W(r,s,h), h<=1; finite exact density/automorphism checks below independently reproduce the constants.

The critical-window conclusion extends to **arbitrary** c_n=p n^alpha_k by monotonicity. For c_n→0 or infinity, sandwich by a fixed positive constant scale and then send that constant to the endpoint; H_n is nondecreasing in p (the capped compound variable has a monotone Poisson coupling, as do B,T). For finite positive c_n limits use the critical theorem. Every subsequence of c_n has a further subsequence converging in [0,infinity], giving the CDF approximation for fixed k. This argument also applies to k=1. Finally, any sequence of integer thresholds has a further subsequence of fixed k or k→infinity. Sections 4a–c prove convergence along every such subsequence, which is equivalent to the claimed supremum convergence. At p=0 the formula is interpreted as H=0. No condition that density exponents converge is necessary.

The cap is computationally explicit. If b_j=P(min(Poi(mu),R_k)=j), the compound pgf is exp(mu(sum b_j z^j-1)); its coefficients satisfy p_0=exp(mu(b_0-1)), p_m=(mu/m) sum_{j=1}^{min(m,R_k)} j b_j p_(m-j). For very small tails use the positive conditional-on-C sum, with arbitrary precision or certified truncation (the discarded absolute probability is bounded by the Poisson C tail). No floating-point subtraction is needed in the proof.

## 5. Reproduction, scope and novelty

[Independent checker](../sims/finite_core_critical_check_agent21.py) uses exact integer/rational arithmetic: exhaustive vertex subsets and degree-class permutations for B2, B3, B4 and all small critical W types give the automorphism orders 4,12,48 and W orders 4,2,6,8,2,6; checks every private split for k=5..14 and the capped occupancy coefficients for k=5..999. All assertions passed locally. No numerical experiment substitutes for the asymptotic overlap proof.

Source checked 2026-11-30: https://arxiv.org/pdf/2306.06243 v1, §1 pp.2–3 and §5 pp.13–14 explicitly introduce fixed p, non-induced extension counts and Fig. 2's non-symmetric two-root pattern. Journal metadata https://epubs.siam.org/doi/10.1137/23M1588706 gives SIAM J. Discrete Math. 38 (2024), 2468–2488, symmetric extensions; journal full text not accessible in this session. PDF text retrieved, screenshot requests failed cache access. Bychawski arXiv:2406.06267v1 https://arxiv.org/pdf/2406.06267 p.18 Conjecture 6.5 instead asks whether fewer than (1-epsilon)n/2 flips yield nontrivial projected TF symmetry with vanishing probability; this sparse rooted-extension companion is a distinct statistic and neither a new solution nor verification of that conjecture. The newer Bychawski–Hujdurović–Mitrović–Verret arXiv:2610.30373v1 (2026-10-21; abstract accessible at https://borowiecki.dev/abs/2610.30373, full PDF/abstract at arxiv.org inaccessible) concerns canonical double-cover automorphisms and dominant instability sources, not explicitly these extension fluctuations. Full-text novelty for the TF conjecture remains unresolved. Araújo–Griffiths–Šileikis–Warnke arXiv:2310.11661 (v5 dated 2026-01-28) treats maximum single-root tree extensions and sparse mechanism changes, not this triangle-containing two-root pattern. Targeted searches for nonsymmetric sparse two-root extension maxima and 2026 work found no exact antecedent to the capped-compound/book-activation law. This is a dated scoped comparison, not a comprehensive novelty certificate.

Independent finite-core proof accepted at pinned blob; the new marked/crossover theorem and uniform CDF synthesis need other identities' review. The latter uses the pinned small-a and bounded critical laws, which retain their own review obligations. No promotion to verified original-problem count.
