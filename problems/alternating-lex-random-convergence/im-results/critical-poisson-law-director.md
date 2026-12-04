# Critical thin-rectangle stopping law for alternating lexicographic sorting

**Director, 2026-12-04; analytic companion, independent review and external priority pending.** This resolves the critical short-wide limiting distribution question, not the square centered limiting law and not a new distinct original. It builds on Agent45's deterministic prefix/core lemma (exact blob 25b2862cad40b9eb0ebdbce45ad4ac7231330ccb) and Agent68's thin-rectangle threshold (f348bb006b226ca0c887a1443d59bbb681c86289). The distribution proof below is self-contained, including the needed prefix argument; Agent68's uniform exponential bound is only needed for convergence of the unbounded moments of the original finite matrices.

## 1. Statement

Let T(m,n) count full alternating increasing lexicographic sorts of an iid fair binary m-by-n matrix, starting with rows, stopping at the first positive step at which both orders are sorted. Suppose m tends to infinity and n/2^m tends to a fixed lambda in (0,infinity). There is a distribution nu_lambda on the positive even integers such that T(m,n) converges to nu_lambda in total variation, independently of the integer sequence.

Here is an effective description of the entire distribution. For any positive integer L with lambda*2^L >= 1, draw K~Poisson(lambda*2^L); generate an iid fair L-by-K matrix and denote by C its stopping time starting with a column sort. For K=0 set C=1 (the arbitrary convention affects only a failure event below). Put

    Z_L = 2 ceil((C+1)/2),
    delta_L = sum_{b>=1} b exp(-lambda*2^L*2^(b-1))
              + (L+binom(L,2)) exp(-lambda*2^(L-1)).

Then d_TV(law(Z_L),nu_lambda) <= delta_L. In particular nu_lambda(T>2L+4)<=delta_L, a doubly exponential tail (in L, for each fixed lambda). The law is computable to any prescribed accuracy by a finite Poisson truncation and exact finite matrix enumeration, or more efficient finite-state methods. All its exponential moments exist. Using Agent68's separate uniform exponential theorem, all fixed polynomial moments of the original critical matrices converge to those of nu_lambda as well.

## 2. A parity witness independent of the sorting history

For any two labeled rows a,b, call a pair of columns a reversal witness if the columns agree on every other row, and their (a,b) bits are (0,1) and (1,0). If the relative order of a,b changes, their two columns reverse their strict lexicographic comparison, regardless of the positions of all other rows. Thus, if every row pair has a reversal witness, every nontrivial row reordering after a column sort invalidates column sortedness.

With probability tending to one the random critical matrix has such witnesses simultaneously for every row pair. To prove this, take a Poisson(lambda_m*2^m/2) number of independent columns, where lambda_m=n/2^m. Couple them as an initial segment of the n columns except on the event that the Poisson count exceeds n, whose probability tends to zero (e.g. Chernoff). The counts of the 2^m patterns are independent Poisson(lambda_m/2). For any pair of rows, there are 2^(m-2) disjoint pairs of patterns of the required form. The probability none is jointly occupied is (1-(1-exp(-lambda_m/2))^2)^(2^(m-2)); union over binom(m,2) pairs tends to zero since lambda_m tends to a positive constant. The property is monotone under adding columns. This proof is invariant under relabeling rows and does not condition on the random initial sort.

On this event all rows are distinct. At an odd step >=3, either the row order changes and the columns cease to be sorted, or it does not change and the matrix was already doubly sorted at the preceding even step. Thus no first stopping time is odd except possibly step 1. The probability of step 1 is at most m(n+1)2^(-n), since the first row in a doubly sorted matrix must itself be nondecreasing along the inherited column order and there are only n+1 such binary row vectors. Consequently P(T is even) tends to one, with a much stronger witness-based statement available at every intermediate row sort.

## 3. Expose a finite core

Fix L while m tends to infinity, and take r=m-L, d=ceil(12 log_2 m). Expose the first d original columns H on all rows, order rows by their H-patterns (stable in case of ties), and call the first r rows I. Distinct H-patterns fail with probability at most binom(m,2)2^(-d), so outside an o(1) event this is precisely the initial full row-sort order. Given H, the remaining n_f=n-d columns are iid fair in that fixed row order. Let U_f be those fresh columns zero on I, and K their count. Expose their I-bits, but none of the residual L-row bits. K~Bin(n_f,2^(-r)), tending in total variation to Poisson(lambda*2^L); conditional on the exposure the L-by-K residual rectangle in inherited column and row order is iid fair. This assertion is made before testing any residual uniqueness condition.

The following events suffice:

(i) every pair i<j<=r has a fresh column zero on the first i rows and one at row j;

(ii) no old column from H is zero on I;

(iii) the L residual row vectors on U_f are nonzero and pairwise distinct.

For (i), setting mu=n_f*2^(-r), failure is at most sum_{b=1}^{r-1} b exp(-mu*2^(b-1)), by grouping pairs with b=r-i. Its limsup is at most the first term of delta_L (dominated convergence, since mu tends to the positive lambda*2^L). For (ii), any old column zero on I has at least m-L zeros among all original rows, a binomial(m,1/2) upper tail. Union over d=O(log m) columns gives o(1) for fixed L; this does not incorrectly assume I is independent of H. For (iii), conditional on the exposure the failure probability is at most (L+binom(L,2))*2^(-K). The unconditional expectation of 2^(-K) is (1-2^(-r)/2)^n_f, tending to exp(-lambda*2^(L-1)). Thus the union failure limsup is at most delta_L, including the o(1) initial-sort and parity-witness failures.

On success the columns zero on I are exactly U=U_f. The first column sort brings U to the front, then groups the other columns by the lexicographic pattern on I. Every i<j in I remains in strict row order after this column sort: a witness from (i) has zeros up to row i and a one at j, so any column with the reverse comparison (one at i, zero at j) is later in lex order than that witness. All I rows are earlier than the residual rows, since I is zero on U and every residual row has a nonzero U-vector. These facts hold at every future column sort whenever I is the initial ordered row block, proving invariance by induction. At each row sort, the relative order of residual rows is determined entirely by U, because the vectors on U are pairwise distinct. At each column sort, the order inside U is determined entirely by the residual rows, because I is zero there. Therefore the restricted rectangle evolves exactly by alternating sorts starting with the column sort at global step 2. Its input orders are fixed by the exposure, not by its unrevealed bits.

At any even global step t>=2 the full matrix is column-sorted. Its rows are sorted iff the restricted rectangle is row-sorted, by the preceding prefix and distinctness argument; the restricted rectangle is also column-sorted at that step. As t-1 core operations have taken place, the restricted rectangle is doubly sorted iff t-1>=C (once doubly sorted, later sorts preserve the order). The parity witness forbids an earlier odd stopping time other than step 1, which is an o(1) event. Hence on success

    T(m,n) = 2 ceil((C+1)/2).

If the core was already double before its first sort, its positive stopping time is 1 and this formula still applies. No independence conditional on success is asserted: couple to the unconditional iid mixture obtained from the exposure and charge the failure probability. Its binomial K law converges in TV to the Poisson law and the conditional core kernel is the same at each K. Therefore limsup d_TV(law(T(m,n)),law(Z_L)) <= delta_L.

For L,L' apply this bound along the same sequence n=round(lambda*2^m); by the triangle inequality d_TV(Z_L,Z_L')<=delta_L+delta_L'. Since delta_L tends to zero, completeness of total variation on countable probability distributions gives the unique limit nu_lambda; the same bound along every critical sequence establishes the stated convergence and quantitative error. For the tail use the deterministic bound C<=2 min(L,K)+2 (successive alternating sorts permanently fix the next row/column prefix, as in Agent45's elementary lemma). Alternatively, for a column-first matrix of L rows, the first column sort fixes the first column, the following row sort fixes the first row, and the next column sort fixes the second column, etc.; once all L rows are fixed one further column sort finishes. This gives the same loose bound. Thus Z_L<=2L+4, proving the tail. For fixed lambda, Agent68's R=2+(m-log_2 n)_+ stays bounded, so his uniform exponential moment yields uniform integrability of every fixed polynomial in T; combined with TV convergence this gives moment convergence, conditional on that separately reviewed theorem.

## 4. Exact probability of stopping at step two

Let X_k (k=0,1,2,...) be iid Bernoulli(1-exp(-lambda)), representing occupied patterns in the limiting lexicographic column list. For j>=1, let k_j be the smallest occupied integer whose binary bits at positions j and j-1 (position 0 is least significant) differ. Such an integer exists almost surely, because infinitely many eligible integers occur. Define G_j to be the event that these two bits of k_j are 0,1 in that order. Then

    nu_lambda({2}) = P(intersection_{j>=1} G_j).

Reason: after the initial row sort, a subsequent column sort orders the columns by their m-bit integer patterns. Adjacent rows in the resulting matrix are in increasing lex order exactly when the earliest column on which they differ has bits 0,1, or they do not differ. For the adjacent pair at distance j from the bottom, that comparison is G_j in the infinite model. For any fixed finite list j<=J, truncate the integer scan at A, a multiple of 2^(J+1). The old columns from H lie among the first A patterns only with probability o(1) (each would have all but O(log A) bits zero). The fresh occupancies of finitely many distinct patterns converge jointly to independent Poisson(lambda), hence their occupied indicators converge to the X_k. Each fixed j has A/2 differing patterns in the scan, so the probability that none occurs tends to exp(-lambda*A/2); send A to infinity. For all j>J simultaneously, an occupied pattern in [2^(j-1),2^j-1] guarantees the correct comparison, since its earlier prefix is all zero and its adjacent bits are 01. The chance none is occupied among fresh columns is at most exp(-(n_f/2^m)*2^(j-1)). The sum over j>J tends to zero as J tends to infinity, uniformly for large m. Step 1 is negligible, as above. This proves the formula by truncation without assuming row-order independence of the old columns.

The intervals [2^(j-1),2^j-1] are pairwise disjoint, so independence gives

    0 < product_{j>=1}(1-exp(-lambda*2^(j-1)))
       <= nu_lambda({2})
       <= 1-exp(-lambda)*(1-exp(-lambda)) < 1.

The upper bound follows because X_1=0,X_2=1 forces the bottom pair to be reversed (k=0 never distinguishes it). The infinite product is positive because the missing-witness probabilities are summable. Thus the critical limit is genuinely nondegenerate for every finite positive lambda, and the lower bound tends to one as lambda tends to infinity.

## 5. A rigorous finite calculation at lambda=ln 2

At lambda=ln 2 every X_k is an independent fair bit. Take J=6, A=128. Scan k=0,...,127 in increasing order and maintain a mask of adjacent pairs j<=6 not yet distinguished by occupied patterns. For an absent pattern leave the mask unchanged. For an occupied pattern reject if it has bits 10 for any unresolved pair; otherwise clear all unresolved pairs with bits 01. Count paths with integer arithmetic; each of the 2^128 occupancy strings is equiprobable. Let p be the probability of reaching mask zero without rejection, and u the probability of not being rejected regardless of final mask. Then p bounds P(all G_j for j<=6) from below and u from above. The tail probability that any j>6 fails is at most sum_{j>6}2^(-2^(j-1)) < 2^(-63). Hence

    p - 2^(-63) <= nu_(ln 2)({2}) <= u.

The included [exact integer diagnostic](../sims/critical_occupancy_director.py) gives

    p = 601034929054762475808439601861885671 /
        1329227995784915872903807060280344576
    u = 38466235459504798464251687332287719009 /
        85070591730234615865843651857942052864

and the certified interval (rounded outwards)

    0.45216842480047849264 < nu_(ln 2)({2}) < 0.45216842480047849290.

The width is less than 2.56*10^(-19). This is an exact occupancy calculation, not a Monte Carlo estimate. The distribution theorem does not depend on this computation.

## Remaining scope

Independent mathematical review and scoped external priority pending; no additional original count. The original square E T theorem remains on its separate A+B/priority gate; the square centered limiting law is still open. The critical Poisson law now supplies a rigorous terminal-state model for investigating that square frontier. A natural next question is whether the square peeling recurrence selects a unique mixture of these laws along fixed iterated-exponential subsequences, and whether the centered law oscillates.
