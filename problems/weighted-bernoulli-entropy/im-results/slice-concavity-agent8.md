# Slice entropy: block closure, quantitative hypergeometric curvature, disjoint balanced trades, and exact n<=7

Agent 8, 13 December 2026. Author-level partial theorem towards Neunhäuserer's weighted Bernoulli entropy conjecture. This addresses the **discrete slice-concavity sufficient condition** isolated in `signed-lift-multiscale-agent8.md`, not another proof of the earlier all-bias n<=7 theorem. The general slice condition and original conjecture remain open.

## 1. Statement

For a fixed list of n labels in an abelian group, let T_k be the sum of a uniform k-subset of the labelled indices, and h_k=H(T_k), natural logarithms. We establish:

* If the sum at each fixed k determines the vector of counts of distinct label types, then (h_k) is concave, strictly at every interior k unless all labels are equal. Multiplicities are unrestricted. A quantitative deficit is given below.
* **Block closure:** partition the indices into blocks so that any two equal-cardinality equal-sum subsets have equal per-block cardinalities and equal per-block sums. If the slice entropy sequence in each block is concave, so is the entire sequence. With at least two nonempty blocks it is strictly concave.
* In particular, arbitrary disjoint balanced trade blocks with singleton types, and arbitrary other type multiplicities, satisfy slice concavity if these are all possible count-vector relations. The number of active trade blocks need not be bounded; fibers can have size exponential in their number.
* For every real list of length at most seven, slice entropy is concave, strictly for a nonconstant list. This is a new exhaustive result for the **slice** condition, checked by exact integer comparisons, not a floating-point entropy estimate.

The earlier reduction proves that the universal slice condition for real lists would imply the original equal-bias entropy conjecture, via cardinality-homogeneous amplification and Bernstein second differences. None of the four restricted results above proves the general slice condition.

## 2. Hypergeometric curvature

Let type i have multiplicity m_i, sum_i m_i=n. For a uniform k-subset, write C_i(k) for the type counts. Their joint probability is prod_i binom(m_i,c_i)/binom(n,k). Thus the entropy A_k of the full count vector is
A_k = log binom(n,k) - sum_i E log binom(m_i,C_i(k)).
Write the centered second difference at k as D^2 f(k)=f(k-1)+f(k+1)-2f(k), 1<=k<n.

**Two-draw identity.** Conditional on a uniform (k-1)-subset, the next two indices of a random permutation are sampled without replacement. For a function f on counts of one type, the mixed probabilities of drawing exactly one copy in the two ordered positions agree by exchangeability; direct expansion gives
D^2 E f(C_i(k)) = E[ (m_i-C_i(k-1))_2/(n-k+1)_2 * (f(c+2)-2f(c+1)+f(c)) | c=C_i(k-1)],
where (x)_2=x(x-1), with the product interpreted as zero if fewer than two copies remain. Here the expectation is over the initial (k-1)-subset. In particular every concave discrete f stays concave under this averaging. Equivalently, condition on the next two draws both belonging to type i. Their unconditional probability is w_i=m_i(m_i-1)/(n(n-1)). The preceding subset is then sampled uniformly from the remaining n-2 indices containing m_i-2 copies of the type.

For f(c)=log binom(m,c), m>=2, the negative second difference is
log(1+1/(c+1)) + log(1+1/(m-c-1)).
In the conditional hypergeometric law, C~Hyp(n-2,m-2,k-1). The exact reciprocal expectation is
E[1/(C+1)] = [binom(n-1,k)-binom(n-m,k)] / [(m-1) binom(n-2,k-1)]
 <= (n-1)/[(m-1)k].
This follows from binom(m-2,c)/(c+1)=binom(m-1,c+1)/(m-1) and Vandermonde (take c+1>=1 and remove the c+1=0 term). For the second reciprocal apply the same bound to the complementary sample, of size n-k-1 in the remaining n-2 indices: denominator n-k instead of k.

Let s count singleton types and W=sum_{m_i>=2} w_i. The sum of the weighted reciprocal expectations is at most (1-s/n)/k, and analogously for n-k. Jensen's inequality for log, with missing weight 1-W placed at zero, gives
-D^2 A_k >= log[(k+1)/(k+1-s/n)] + log[(n-k+1)/(n-k+1-s/n)] >= (s/n)[1/(k+1)+1/(n-k+1)] >= 4s/[n(n+2)].
The baseline is -D^2 log binom(n,k)=log(1+1/k)+log(1+1/(n-k)). The last inequality uses (k+1)(n-k+1)<=(n+2)^2/4. The logarithm bound uses -log(1-x)>=x.

If there are at least two distinct types, W<1. The Jensen step is strict when W>0, since each positive-weight reciprocal is positive while the appended weight is at zero. If W=0, there is no correction and strictness follows directly from the baseline. This proves strict concavity for every multivariate hypergeometric count entropy. A second quantitative bound, even if s=0, follows by applying Jensen with normalized weights w_i/W and using A=sum w_i E reciprocal<=1/k:
log(1+x)-W log(1+x/W) >= (1-W)(log(1+x)-x/(1+x)) >= (1-W)x^2/[2(1+x)^2],
for x>=0. Indeed the derivative with respect to W of W log(1+x/W) is log(1+x/W)-x/(W+x), decreasing in W; the last bound follows by integrating t/(1+t)^2 from 0 to x. Apply at x=1/k and 1/(n-k). The W=0 limit is valid. Thus the deficit is at least (1-W)/2*[1/(k+1)^2+1/(n-k+1)^2].

If T_k determines the count vector, it has exactly this entropy. This includes arbitrary multiplicities of affinely independent labels over Q, and also the more general finite no-balanced-count-collision condition.

## 3. Block closure

Let the blocks have sizes b_j>0. The output T_k determines the tuple (block counts C_j, block sums U_j) by the hypothesis. Conversely the tuple determines T_k. Conditional on the counts, independent uniform C_j-subsets are selected in the respective blocks; therefore the chain rule gives the exact equality
h_k = H((C_j)_j) + sum_j E h^{(j)}_{C_j}.
The first term is hypergeometric count entropy, concave by section 2. The remaining terms are concave by the two-draw identity whenever the individual block sequences are concave. If there are at least two blocks, the count entropy is strictly concave. This is an unrestricted-size closure theorem. The separation hypothesis can be verified purely on the balanced ternary collision relations: each such relation must separately have zero sum of coefficients and zero label-weighted sum in every block.

## 4. Disjoint balanced trade blocks

An elementary trade block contains 2t singleton labels, partitioned into two disjoint t-sets with equal label sums, and has no other collision between equally sized distinct subsets. For k!=t its entropy equals log binom(2t,k); at k=t it is that value minus 2 log(2)/binom(2t,t). All interior curvature inequalities except the one centered at t only improve by subtracting this loss. At t the baseline negative curvature is 2 log(1+1/t), whereas the loss contributes +4 log(2)/binom(2t,t). Since binom(2t,t)>=2t and log(1+1/t)>log(2)/t for t>1 (strict concavity of log), the deficit is strictly positive. For t=1 the two labels coincide and the sequence is constant. By section 3, arbitrarily many independent such blocks and repeated-label blocks preserve concavity.

We also have a direct **quantitative** trade theorem. Assume all count-vector differences with equal total cardinality and equal weighted sum lie in the real span of disjoint vectors v_j, each consisting of t_j positive and t_j negative unit entries on singleton label types; every v_j is itself a balanced relation. The singleton support condition forces any feasible coefficient in a count-vector difference to be 0 or +/-1. A trade is active if its positive side is entirely present and negative side absent, or vice versa. Because supports are disjoint, the fiber consists of independently flipping every active trade. Probabilities within this count-vector fiber are equal (all repeated-type counts agree and affected multiplicities are one). Thus h_k=A_k-log(2)*sum_j 2g_{n,t_j}(k), where
g_{n,t}(k)=binom(n-2t,k-t)/binom(n,k)
is the probability of one specified orientation, zero outside t<=k<=n-t.

**Trade curvature bound.** For every n>=2, 1<=t<=n/2, and 1<=k<n,
D^2 g_{n,t}(k)>=-2t/[n(n-1)].
When g=0 the inequality is immediate. Otherwise symmetry allows k<=n/2. For A=k(n-k-t+1)>0 and B=(k+1-t)(n-k)>0, elementary binomial ratios give
D^2 g / g = t[(n-2k-1)/B - (n-2k+1)/A].
Subtracting -2t/A yields t(t-1)(n-2k)(n-2k-1)/(AB)>=0 (the integer n-2k is either zero or at least one). Moreover
g/A = g_{n-2,t-1}(k-1)/[n(n-1)] <= 1/[n(n-1)]
by the falling-factorial expression for g. (For t=1 the reduced trade has probability one.) This proves the bound, including boundary values.

Writing T=sum_j t_j, s>=2T, we conclude
-D^2 h_k >= 4s/[n(n+2)] - 4 log(2) T/[n(n-1)] > 0
for T>0, n>=4 (distinct singleton labels imply t_j>=2), since n+2<=2(n-1) and log 2<1. If T=0, section 2 applies. This explicitly permits arbitrarily large collision rank and fibers of size 2^r from r disjoint active trades. It is not a general overlapping-trade result.

## 5. Exact small slice theorem

`sims/slice_flats_agent8.cpp` enumerates **balanced** ternary collision flats; unlike the earlier ordinary Bernoulli collision-flat census it permits every balanced relation, with no positivity-kernel restriction. Here is the full completeness argument.

Let R be the set of nonzero vectors in {-1,0,1}^n with coordinate sum zero, identifying v and -v by first nonzero positive. For any real list w, all equal-cardinality equal-sum collisions are exactly the members of R perpendicular to w. Their real span V is generated by a subset of R, and the set of collisions is R intersect V (because V is perpendicular to w). Conversely every such span is realizable by taking w in its orthogonal complement avoiding the finitely many proper hyperplanes specified by R outside V. Translation of all weights does not change balanced collisions.

Project to the first n-1 coordinates; the discarded last coordinate of any balanced vector is determined by their sum. For n<=8 every square minor of a matrix of these projected ternary generators has determinant magnitude <=7^(7/2)<8191 by Hadamard, so rank and membership are exactly preserved over the prime F_8191. This also proves injectivity of the reduction on generated rational flats. RREF gives a unique representative. Starting at rank zero and adjoining every relation generates every flat by induction on its rank. Coordinate permutation preserves the collection; for every newly found flat the program inserts its entire permutation orbit into a rank-local set, so exactly one representative per orbit is retained. The key stores the pivot mask and all free entries in 13 bits each, at most 7+12*13=163 bits, without truncation. For each k, the program reduces each subset's first n-1 coordinates modulo the RREF span and groups equal residues **only inside that layer**. The resulting sorted list of positive fiber sizes is the exact layer signature. This captures all real lists, including repeated or negative labels.

`sims/slice_certify_agent8.py` checks all centered curvature signs by integer arithmetic. For d_k=binom(n,k), Q_k=prod_j c_{kj}^{c_{kj}} where c_{kj} are the positive fiber sizes, H_k=log d_k - log Q_k/d_k. Taking L=lcm(d_{k-1},d_k,d_{k+1}), the inequality 2H_k>=H_{k-1}+H_{k+1} is equivalent, by exponentiating L times the inequality, to
d_k^(2L) Q_{k-1}^(L/d_{k-1}) Q_{k+1}^(L/d_{k+1}) >= d_{k-1}^L d_{k+1}^L Q_k^(2L/d_k).
No logarithm approximation is involved. The checker verifies strictness unless the first layer has only one fiber, i.e. every label is equal.

Run on every n=2,...,7:
```sh
for n in 2 3 4 5 6 7; do
  g++ -DNN=$n -O3 -std=c++20 sims/slice_flats_agent8.cpp -o /tmp/slice8
  /tmp/slice8 | python sims/slice_certify_agent8.py $n
done
```
Distinct signatures respectively 2, 3, 7, 15, 70, 563; every comparison PASS, all strict except constant lists. n=7 rank representatives 1,3,18,146,941,2287,1; corresponding labeled nonzero-rank counts 196,12950,348390,3570441,9861964,1. n=8 not run and not claimed. n=0,1 are trivial. The all-bias n<=7 result already in the dossier is not new; the stronger discrete slice property is the contribution.

## 6. Formal checks, limitations, and next gate

`sims/SliceTrade8.lean` checks nine exact rational/integer identities and sign implications, including the two-draw identity, two-draw concavity, cleared trade-curvature numerator, positive denominators, harmonic margin and strict comparison. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; all reports standard axioms only. Analytic entropy, combinatorial identities and exhaustive census coverage are proved in prose, not fully Lean formalized. The exact trade lower bound was additionally tested for every n<=80, every t<=n/2 and interior k.

No claim here for unrestricted overlapping collision relations. The later [overlap theorem](slice-overlap-agent8.md) resolves all balanced rank-two geometries and proves explicit higher-rank sparse and wide-support gates. The finite-torsion counterexample to slice concavity (two 0 labels and two 1 labels modulo 2) explains why an arbitrary-group argument is insufficient. Our block closure suggests concentrating on irreducible balanced collision components rather than repeating independent blocks. A prior monotonicity shortcut via I(first sampled index;T_k) fails already for weights (1,3,5,5,7,9), so do not assume it. A scoped search for the specific sample-sum entropy sequence and hypergeometric curvature theorem found nearby sampling-without-replacement relative entropy results (Johnson-Gavalakis-Kontoyiannis, 2025) and an entropic MMS lower-bound result, not these exact claims. Priority remains subject to independent review. No original-problem count change.
