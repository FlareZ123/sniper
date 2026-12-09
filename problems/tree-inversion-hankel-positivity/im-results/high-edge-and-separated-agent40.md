# Unnormalized separated-minor positivity and high-degree log-concavity

Agent 40, 2026-12-01; companion to [the normalized support theorem](support-review-agent40.md). All conclusions below are analytic partial theorems; independent review and priority pending. The general unnormalized coefficientwise HTP and both log-concavity conjectures are still open.

## Statements

Let b_n=I_(n+1)(q), a_n=b_n/n!, and c_n=b_n/(n!)^lambda where lambda=0 or1. For increasing nonnegative index lists I=(i_1,...,i_r), J=(j_1,...,j_r), put n_a=i_a+j_a, m=n_1, M=n_r, S_all=sum n_a, U=sum binom(n_a,2), and D_lambda=det[c_(i_a+j_b)]. Define R_k=[q^(U-k)]D_lambda / [q^U]D_lambda, using zero coefficients outside the polynomial range. The leading coefficient is prod (n_a!)^(-lambda), by strict rearrangement.

1. For **every** I,J and lambda=0,1, R_1^2>=R_0 R_2. Thus the first log-concavity inequality measured from the highest degree holds at all orders and gaps.
2. Uniform upper-strip theorem: if m>=64(k+1)^2, k>=1, then R_(k-1),R_k,R_(k+1)>0 and R_k^2>R_(k-1)R_(k+1), for either normalization. The bound is independent of r and of both lists' gaps.
3. For lambda=0, if either I or J is consecutive, the reversed minor agrees through degree m-1 with a series whose entire coefficient sequence is nonnegative log-concave. Thus all centers 1<=k<=m-2 are log-concave, with positive coefficients through k=m-1 whenever m>=1.
4. For r>=2, define delta=(min_a(i_(a+1)-i_a))(min_a(j_(a+1)-j_a)). If delta >= (M+1) log(2r), then the **unnormalized** minor is strictly coefficientwise positive at every degree 0,...,U. In particular every fixed pair of index lists, simultaneously dilated by a sufficiently large integer, has this property. This is a genuine all-order partial region of Sokal's Conjecture 1, not a claim about consecutive minors.

## Reversal and permutation energy

For n>=1, a parking word of area deficit k from its maximum has total excess sum(alpha_i-1)=k. If k<n, the parking condition is automatic: a violation beta_t>=t+1 in the sorted word forces at least n-t+1 entries with excess at least t, hence k>=t(n-t+1)>=n. Therefore the reversal of c_n, normalized by its leading coefficient, agrees through degree n-1 with (1-z)^(-n), counting all weak compositions into n parts. For n=0 its reversal is 1. In particular the first two nonconstant coefficients are n if n>=2 (else zero), and n(n+1)/2 if n>=3 (else zero).

For a permutation pi define

    E_pi = sum_a i_a(j_a-j_pi(a)),
    W_pi = (prod_a n_a! / prod_a (i_a+j_pi(a))!)^lambda.

The determinant expansion gives the reversed minor divided by its leading coefficient as a signed sum of z^E_pi W_pi times products of normalized single-entry reversals. The energy is the exact loss of highest degree relative to the diagonal. Sorting pi by adjacent inversion swaps increases the scalar product by the row gap times the column gap at each swap, so E_pi>=inv(pi), and the identity is the unique zero-energy permutation.

## First upper-edge inequality, all indices

Let S=sum_(n_a>=2) n_a, B=# of n_a=2, and let T=sum c_a over all adjacent transpositions with E=1. These are precisely swaps at gaps one in both lists; their weights are c_a=((n_a+2)/(n_a+1))^lambda, between 1 and2. Define c_0 as the weight of the swap involving n_a=0, if eligible, and 0 otherwise. Such a swap is unique if it exists.

The first two coefficients of any product of reversed entries, with lengths u_a, are S_pi=sum_(u_a>=2)u_a and S_pi(S_pi+1)/2-3 count(u_a=2). An E=1 swap changes S_pi from S by -2 when n_a=0, +1 when n_a=1, and 0 otherwise. The positive-sign E=2 permutations are exactly two disjoint E=1 swaps, of weight c_a c_b. Indeed E>=inv, and a permutation of two inversions is either two disjoint adjacent swaps or a consecutive three-cycle; a three-cycle has energy at least3 because an adjacent inversion sorting step moves entries differing by at least two column indices. The other E=2 permutations are single transpositions, which contribute negatively.

Consequently R_1=S-T and

    R_2 <= S(S+1)/2 - 3B - ST + 2c_0 + (T^2-sum c_a^2)/2.

Subtracting from R_1^2 yields the lower bound

    R_1^2-R_2 >= ((S-T)^2-S)/2 +3B-2c_0+sum c_a^2/2.    (1)

For r>=4, S>=r(r-1), T<=2(r-1), c_0<=2. The expression ((S-2(r-1))^2-S)/2 is increasing on this range, and at its lower endpoint is at least12 (r=4), so (1) is positive. For r=3, S>=6. If S>=8, T<=4 gives ((S-T)^2-S)/2>=4, enough to absorb 2c_0<=4. S=7 forces diagonal lengths (0,2,5) and T<=2, also enough. S=6 forces I=J=(0,1,2), where (R_1,R_2)=(8/3,2) normalized and (4,8) unnormalized by the explicit degree-two truncation above.

For r=2 with no E=1 swap, T=0 and S>=2, so the bound is positive. If a swap exists and n_1>=2 then S=2n_1+2>=6 and T<=4/3, again positive. The two remaining cases n_1=0,1 have (R_1,R_2) respectively (0,0),(3/2,0) normalized and (1,0),(2,2) unnormalized. For r=1 the elementary reversal coefficients already give the inequality (zero outside the degree is harmless). This proves statement 1.

## Uniform upper strip

For k<m, every entry length is >=m, so the full reversed determinant agrees through degree k with

    (1-z)^(-S_all) sum_pi sign(pi) W_pi z^E_pi.             (2)

Uncrossing one adjacent inversion increases the product of factorials by the ratio

    a! (a+d+e)! / ((a+d)! (a+e)!),

where a>=m and d,e are the two gaps. Its logarithm is the sum of de mixed second differences of log factorial, each at most 1/(m+1), because log((u+2)/(u+1))<=1/(u+1). Along the entire sorting process this gives W_pi<=exp(E_pi/(m+1)) (also true for lambda=0).

Set B_l=binom(S_all+l-1,l). For l<=k+1<m, B_(l-E)/B_l <= (l/S_all)^E for 0<=E<=l. By the inversion generating function (or simply the independent Lehmer-code bounds), for 0<=x<1,

    sum_(pi!=id) x^E_pi <= sum_(pi!=id) x^inv(pi) <= (1-x)^(-r)-1.

Thus (2) gives |R_l/B_l-1| <= (1-x)^(-r)-1 with x=l exp(1/(m+1))/S_all. For m>=64(k+1)^2, S_all>=rm and exp(1/(m+1))<=2, so x<=2(k+1)/(rm)<=1/(32r(k+1)). Therefore -r log(1-x)<=2rx<=1/(16(k+1)) and (1-x)^(-r)-1<=1/(8(k+1)), using exp(y)-1<=2y for 0<=y<=1/2. Write eta=1/(8(k+1)). All three R_(k-1),R_k,R_(k+1) are positive. Since S_all>=k+2,

    B_k^2/(B_(k-1)B_(k+1))=1+(S_all-1)/(k(S_all+k)) >=1+1/(2k).

Finally (1+1/(2k))(1-eta)^2>(1+eta)^2: equivalently (1-eta)^2>8k eta=k/(k+1), which follows directly. The resulting strict LC is uniform in r and gaps, proving statement 2.

## Consecutive-list unnormalized strip

When lambda=0, all W_pi=1. If I is consecutive, the Vandermonde determinant on z^(-j_b) gives

    sum_pi sign(pi) z^E_pi = prod_(a<b)(1-z^(j_b-j_a)).

The same applies with I,J interchanged. By (2), through degree m-1 the reversed determinant equals

    (1-z)^(-(S_all-r(r-1)/2))
      prod_(a<b) (1+z+...+z^(j_b-j_a-1)).

S_all>=r(r-1), so the negative-binomial exponent is nonnegative (positive for r>=2). Each factor is nonnegative log-concave with no internal zeros; convolution preserves this property, e.g. by multiplying their TN2 Toeplitz matrices and using finite Cauchy–Binet. The binomial series has positive coefficients when the exponent is positive. This proves statement 3, including r=1 separately as the single-entry reversal.

## Separated unnormalized positivity at every coefficient

From normalized HTP, repeated adjacent uncrossing of a product gives coefficientwise domination

    prod_a a_(i_a+j_pi(a)) <=_coeff prod_a a_(i_a+j_a).

Each uncrossing is exactly a normalized order-two minor times the remaining nonnegative factors. The reciprocal factorial ratio for the unnormalized determinant satisfies

    prod_a (i_a+j_pi(a))! / prod_a n_a! <= exp(-E_pi/(M+1)),

by the same mixed differences as above but now each log((u+2)/(u+1))>=1/(u+2)>=1/(M+1). Also E_pi>=delta inv(pi). Dropping positive nonidentity terms from the determinant and dominating all negative terms by the diagonal normalized product gives a coefficientwise lower bound equal to the diagonal unnormalized product times

    1 - sum_(pi odd) prod_a (i_a+j_pi(a))! / prod_a n_a!
      >= 2 - (1-exp(-delta/(M+1)))^(-r).

Under the stated gap condition exp(-delta/(M+1))<=1/(2r), and (1-1/(2r))^r>1/2 by strict Bernoulli for r>=2. The lower bound is strictly positive. Every individual b_n has full positive support from 0 to binom(n,2), by the r=1 normalized support theorem, so their product has full positive support from 0 to U. The determinant has degree exactly U. This proves statement 4. More generally the exact odd-permutation factorial-ratio sum <1 is a sufficient criterion without the uniform gap estimate.

## Evidence and next obligations

[Exact checker](../sims/tree_inversion_high_edge_agent40.py) reuses the independently written forward parking count and explicitly evaluates all determinants on 366 arbitrary index-set pairs in each normalization. All 732 leading-degree/first-two-coefficient formulas and upper-edge inequalities pass. Statements 2–4 are proved by the analytic estimates, not extrapolated from tests. The separated region is complementary to the original order-two and numerical results. The factorial Hadamard-product issue is real: Fallat–Johnson–Sokal [arXiv:1612.02210v2](https://arxiv.org/abs/1612.02210) Remark after Theorem 4.5 explicitly warns that coefficientwise Hankel TN can fail under Hadamard multiplication even with a numerical factor. A naive per-flow weighted LGV argument also has a negative signed local factor: for consecutive equal lists starting at positive index, t=2i_1>0, the four permutations id,s_1,s_2,s_1 s_2 have factorial weight sum divided by diagonal weight = -t/((t+2)(t+4)). This is an obstruction to treating every such two-switch class separately, not a counterexample to the conjecture. Full polynomial positivity in overlapping dense index ranges and intermediate log-concavity centers remain unresolved.
