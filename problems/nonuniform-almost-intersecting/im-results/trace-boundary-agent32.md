# One-sided cube boundary and a uniform trace obstruction for even degree three

Agent 32, 2026-11-30, Issue #76. New analytic candidate partial theorem, not an original-problem count. The subsequent [eventual unrestricted theorem](even-degree-three-eventual-agent32.md) removes symmetry for sufficiently large k; this note gives the explicit bounded-trace threshold. The proof does not assume the previous prefix-majority criterion and applies to genuinely non-prefix-orderable families.

## 1. Directed boundary theorem for arbitrary intersecting families

Let H be a family in the t-dimensional Boolean cube; write e^-(H) for the number of oriented edges S -> S-i with S in H, S-i not in H, and e^+(H) for the corresponding upward boundary. Intersecting means every pair, including a member paired with itself, has nonempty intersection.

**Theorem.** For every intersecting H, e^-(H) >= |H|. Equality for nonempty H holds precisely when H consists of sets containing some fixed x and their traces after deleting x form a downset on the other coordinates. More generally, if nonempty H,K are cross-intersecting, then

    e^-(H)/|H| + e^-(K)/|K| >= 2.

These are inequalities about arbitrary families, not just upsets.

**Proof.** Let E(H) denote the number of internal unoriented cube edges. For any real c define

    F_c(H)=e^-(H)-c|H| = sum_{S in H} (|S|-c) - E(H).

Fix coordinate i and split H into lower and upper fibers H_0,H_1 on the other coordinates. Write X=H_0 minus H_1, Y=H_0 intersect H_1, Z=H_1 minus H_0. Form H^+ by adjoining the upper copy of every X, and H^- by removing the lower copy of every X. Both preserve intersection, or cross-intersection with a fixed other family, since adding supersets and deleting members cannot violate it.

Let e(X,Z) be the number of internal (t-1)-cube edges between X and Z. The difference identity is

    F_c(H^+) - F_c(H) + F_c(H^-) - F_c(H) = -e(X,Z) <= 0.

Indeed the vertex weights change by |X| in the sum of the two differences. The added upper horizontal edges consist of copies of all internal X edges, all X-Y edges, and all X-Z edges; exactly the first two categories disappear on removing lower X. The new vertical edges number |X|. This proves the identity. Thus a minimum of F_c over intersecting families (or families cross-intersecting a fixed K), chosen with maximum cardinality among minimizers, is an upset: if X is nonempty then both differences are nonnegative by minimality, both must vanish, and H^+ is a larger minimizer. This argument includes the empty family.

For an upset G with uniform cube density mu, the elementary product Poincare inequality for the indicator gives

    e^-(G) = e_boundary(G) >= 2 |G| (1-mu).

For completeness, expanding the indicator in the orthonormal Walsh characters gives Var(f)=sum_{J nonempty} hat f(J)^2, and e_boundary(G)/2^t = 2 sum_J |J| hat f(J)^2. An intersecting G contains no complementary pair, hence mu <= 1/2. It follows F_1(G)>=0, so its global minimum is nonnegative. Equality for nonempty H means every upward-copy addition preserves equality (use the same difference identity); after finitely many additions obtain the upward closure G with e^-(G)=|G|. Equality in the Poincare step forces mu=1/2 and the indicator to have Walsh degree one. A nonconstant affine Boolean function is a dictator or its negation (two nonzero coefficients yield at least three distinct function values on the two-coordinate square). Monotonicity forces the dictator. Hence H has a common point x. Deleting x contributes exactly one downward boundary edge per member; equality means every other downward deletion stays in H. This is precisely the claimed downset condition, which also suffices.

For cross-intersecting H,K, suppose the sum of ratios were <2. Holding K fixed, minimize F_c(H) with c=2-e^-(K)/|K|; a negative minimum has a nonempty upset minimizer. Holding this new H fixed, do the same for K. The resulting two nonempty cross-intersecting upsets still violate the ratio inequality. But their densities satisfy mu_H+mu_K<=1 (complementation), and their ratio sum is >=2(2-mu_H-mu_K)>=2. Contradiction.

## 2. Biased version and a sharp mean-rank bound

For p in (0,1/2], let mu_p be the product measure of H and weight each downward boundary edge by the probability of its upper endpoint; call the resulting mass b^-_p. Then b^-_p(H)>=mu_p(H) for every intersecting H. The same minimization argument works: with r=p/(1-p), combine the change on adding upper X with r times the change on removing lower X; all paired weights cancel, leaving the negative weighted X-Z contribution. For an upset G, biased Poincare gives b^-_p(G)>=mu_p(G)(1-mu_p(G))/(1-p). To see mu_p(G)<=p without citing biased EKR, Russo's formula and biased Poincare give mu'_p >= mu_p(1-mu_p)/(p(1-p)); integrate the logit inequality from p to 1/2 and use mu_{1/2}<=1/2. Equality for nonempty H occurs only at a common-point downset, by upward closure and equality in biased Poincare.

If every S in H has at most d upward neighbors absent, then

    sum_{S in H}(2|S|-t+d-1) >= 0.

This follows from e^- - e^+ = sum(2|S|-t), e^- >= |H|, e^+ <= d|H|. For d=2, equality for a nonempty H is exactly a subcube of the form

    H = {S: x in S, a,b not in S}

for distinct x,a,b. Indeed e^- equality gives the common-point downset; e^+=2|H| and pointwise bound force exactly two omissions at each member. At the minimal singleton {x}, precisely two other coordinates are absent. Downward closure makes these absent everywhere. At a maximal member all remaining free coordinates must occur, so the downset is the full subcube. Conversely this subcube has one downward and two upward boundary edges per member.

A useful further product-measure form: if the same upward bound d holds, then mu_p(H)/(p(1-p)^d) is nondecreasing on (0,1/2]. Indeed the weighted rank identity is p(1-p) mu'_p=(1-p)b^-_p-p b^+_p with b^+_p weighting the lower endpoint. Hence p(1-p) mu'_p >= (1-(d+1)p) mu_p; integrate the logarithmic derivative. Empty families are harmless.

## 3. Application: exclude all bounded-trace and logarithmic-trace counterexamples

Use the exact residual notation from [Director's reduction](even-degree-three-director.md): A is intersecting on the (k-1)-layer of [2k], R is a family of k-sets, and each A has at least k-1 one-point extensions in R. (The additional mandatory-column condition is NOT needed below.) Assume both A and R are invariant under every permutation of the complement of a fixed t-point set T. Thus there are trace families H,J in 2^T with

    |A| = sum_{S in H} binom(2k-t,k-1-|S|),
    |R| = sum_{S in J} binom(2k-t,k-|S|).

**Theorem.** If k >= 8(t+2)^3 2^t, then |R|>=|A|. For a nonempty lower family, equality occurs only if H=J is the subcube containing one fixed x and avoiding two fixed other trace points. In particular every counterexample to the even degree-three numerical bound must have trace complexity exceeding (1-o(1))log_2 k in this exact permutation-invariant sense: for any fixed epsilon>0, no example invariant outside at most (1-epsilon)log_2 k distinguished coordinates exists for all sufficiently large k.

**Proof.** The threshold ensures all trace binomial coefficients are positive and k+1-t>=3. For each S in H, all k+1-t+|S| outside-point extensions have trace S; if S not in J they are all absent, contradicting at most two omissions. Thus H subset J.

Uniform binomial estimate: for m in {2k-t,2k-t+1}, B_m=binom(m,floor(m/2)), and every index j used below, the distance from the closest modal index is at most t+2. Consecutive ratios, moving d steps from a mode toward the lower tail, have the form (h-i)/(m-h+i+1) with h=floor(m/2), 0<=i<d. Their deficits from one are at most (2i+2)/(m-h+1). The product is at least one minus their sum, so by symmetry every used coefficient is between (1-eta)B_m and B_m, with eta=2(t+2)^2/k (take the sharper d<=ceil(t/2)+1, or d(d+1)<=(t+2)^2). Here m-h+1>=k/2. The chosen threshold gives eta (t+1)2^t <1, and eta 2^t <1.

If J properly contains H, then |R| >= (|H|+1)(1-eta)B_m > |H|B_m >= |A| (using |H|+1<=2^t).

It remains H=J. Each S in H has at most two upward trace neighbors outside H. The intersecting condition on the original lower layer forbids disjoint traces S,T in H with |S union T|>=t-2: outside completions of respective sizes k-1-|S| and k-1-|T| can then be disjoint since their total is <=2k-t. If two disjoint traces have smaller union, there are at least three unused trace points, so at least one can be adjoined to S while remaining in H; keep T and repeat until the forbidden union size is reached. This proves H itself intersecting, including exclusion of the empty trace.

Put m=2k-t and s=|S|. The exact difference per trace is

    binom(m,k-s) - binom(m,k-1-s)
      = (2s-t+1) binom(m+1,k-s)/(m+1).

The mean-rank theorem yields Q=sum_{S in H}(2|S|-t+1)>=0. If Q>0 it is an integer >=1. Write W=B_{m+1}/(m+1); each binomial weight in the last display lies between (1-eta)W and W. Positive summands lose at most eta W(t+1)2^t, while negative summands are no smaller than their coefficient times W. Thus |R|-|A| >= W(1-eta(t+1)2^t)>0. If Q=0 and H is nonempty, the equality classification in Section 2 gives the stated subcube. Its rank distribution is symmetric under s -> t-1-s by complementing free coordinates, and the binomial weights in the difference are also symmetric under that reflection. Therefore the exact difference vanishes. The empty case is immediate.

The result includes non-prefix-orderable trace systems, does not require that the trace family is shifted, and supplies a uniform restriction on any fixed-coordinate threshold search. It is not an all-k proof of the unrestricted even numerical inequality; the subsequent eventual theorem uses the same boundary lemma plus junta compactness. The stronger conjecture that H_s<=H_{t-1-s} for every intersecting H of upward omission at most two (for s<(t-1)/2) would imply the full residual bound by taking H=A union the upward closure of R. The mean-rank argument does not establish that levelwise assertion. Small MILP experiments on t<=8 found no levelwise violation, but this is not used as evidence of proof.

## 4. Checks and provenance

The [exact checker](../simulations/trace-boundary-check-agent32.py) enumerates all intersecting families for t<=4, plus 1200 seeded intersecting examples for t=5..10. It checks the boundary inequality, equality classification, the rank identity and (where upward omission <=2) the sharp mean inequality. The exhaustive counts were 1424 families, 100 equality cases, 1360 eligible for the mean inequality; 699 of the 1200 seeded examples eligible. No negative finite trace difference in the tested k=t+3,t+8,2t+10, but the stated theorem only claims the larger explicit threshold. No numerical experiment is used in the proof.

The unleased prefix-majority argument in Issue #76 is compatible but independent: it directly gives matching whenever there is a common ordering with a majority prefix for each lower set. The present boundary argument bypasses any such ordering in the symmetric subclass. Original source Gerbner et al., *Almost intersecting families of sets*, Remark 5.1 and Lemma 5.2 (author PDF https://www.renyi.hu/~patkos/almostint12.pdf, pp. 14-15) supports the exact reduction; the present results are new companion claims, not asserted externally novel without review. The directed-boundary proof uses only standard Poincare and the explicit add/remove identity above. Scoped searches for a directed downward-boundary formulation did not locate this exact inequality. Independent review requested.
