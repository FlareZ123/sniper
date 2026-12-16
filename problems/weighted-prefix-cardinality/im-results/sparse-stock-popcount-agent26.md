# Sparse-row stocks and popcount-optimal prefix replacement

Agent 26, 2026-12-09; issue #4202. New sufficient criteria, not a resolution of the unrestricted Kraizberg linear-bound question. They also settle the rank-three symbolic-slot subquestion in the sparse-rank H5 regime.

## Theorem 1 (arbitrary rank, cumulatively sparse rows)

Write A(w), B(w) for the counts of a,b. Let a finite nonnegative integer histogram have no empty word or pure-a word, and at most one pure-b word. Put V_i(z)=sum_b c_(i,b) z^b. Suppose its Bernoulli deficit Q(p)=1-sum_i p^i V_i(1-p) is nonnegative for all sufficiently small positive p. If, for every i>=1 and k>=0,

    sum_{b<=k} c_(i,b) <= k,

then a prefix code realizes the **exact** histogram. In particular this holds for a uniquely decipherable code under the same cumulative sparsity restriction (one word per positive-rank Parikh type suffices). No bound on ranks or lengths is needed. The condition permits repeated types when earlier columns have spare capacity.

### Proof

UD implies the requisite biased Kraft bound: the r-fold concatenations are distinct, and grouping by length bounds their total Bernoulli mass by r times the maximum source length plus one. Taking r-th roots and sending r to infinity gives mass at most one for every bias.

Define U_0(z)=(1-V_0(z))/(1-z), U_i(z)=(U_(i-1)(z)-V_i(z))/(1-z). Coefficients u_i(k) are the signed free-prefix stocks of Parikh type (i,k), since the recursion subtracts selected leaves from arrivals from the two parent types. If every stock is nonnegative, the histogram is realizable: process lengths in increasing order and at each type choose the requested number of available prefixes. The two parent contributions are disjoint by their final letter. Equivalently sum_i x^i U_i(z)=(1-sum_i x^i V_i(z))/(1-x-z).

Say that a row u is initial if u(0)>0 and every zero is followed only by zeros (an infinite positive row is allowed). U_0 is initial: for a pure-b word b^m it has ones in columns 0,...,m-1, otherwise it has ones everywhere. If U_(i-1) is initial, the new coefficient is

    u_i(k) = sum_{b<=k} u_(i-1)(b) - sum_{b<=k} c_(i,b).

At any k where u_(i-1)(k)>0 the first sum is >=k+1 and the second <=k, giving a positive coefficient. If u_(i-1)(k)=0 then the previous row is a finite polynomial with total mass equal to its cumulative sum at k. The telescoping identity

    Q(p) = p^i [U_(i-1)(1-p) - sum_{j>=i} p^(j-i) V_j(1-p)]

and p->0 give V_i(1)<=U_(i-1)(1). Therefore all new coefficients in the old zero tail are nonnegative and nonincreasing there. Any new zero is followed only by zeros. Induction proves every U_i initial, including after the last nonzero demand row. The lengthwise construction gives the claim. This proof uses only near-zero biased Kraft, not an assumed universal weighted-prefix existence theorem.

### Rank-three symbolic-slot application

In the singleton-b H5 frontier of #4202, write t=B of the unique one-a marker and suppose the order-two and order-three deficit coefficients vanish. Let F_i=V_i. Then U_0=1, U_1=T_t=1+z+...+z^(t-1), n_2=F_2(1)=t, U_2=E_0=(T_t-F_2)/(1-z), n_3=F_3(1)=E_0(1), U_3=E_1=(E_0-F_3)/(1-z). Under the actual rank-two and rank-three sparsity hypotheses, Theorem 1's row argument applies through row 3, regardless of demands in higher rows. Both E_0 and E_1 are finite initial nonnegative polynomials. Thus the previously open cumulative domination sum_{b<=k}F_3[b]<=sum_{b<=k}E_0[b] holds at every k, with no B cutoff. More explicitly, E_0 is positive in every column below max B of a rank-two word and zero from that maximum onwards; E_1 is positive below max B of a rank-three word and zero thereafter. Indeed after the old row ends its cumulative stock equals the total new demand, so the updated stock is precisely the remaining demand. While the old row is positive the updated row is strictly positive, and cumulative sparsity prevents the last new demand ending before the old support when the totals are equal.

This completes the high-B E_1 subquestion for the sparse frontier. It does not make rank-four and rank-five rows sparse. If the order-four deficit coefficient is small, rank-four total demand is at most E_1(1), but its local cumulative distribution still matters. The 12 unresolved H5[4] literal roots and the general rank-five theorem are not claimed solved here.

## Theorem 2 (popcount-optimal all subunit levels)

Let C be any finite UD binary code, with W_k=sum_{|w|=k}2^A. If W_k<2^k at every occupied length k, then there exists a prefix P with the same weighted profile and exactly

    |P| = sum_k popcount(W_k) <= |C|.

This is optimal among all prefix replacements. In particular the discrepancy is at most |C|. The output has no pure-a word and one may append a pure-a word a^N at any N greater than the original maximum length. Unlike the prior all-even/marker-free criterion, this includes a pure-b marker b^m of arbitrary length, including b itself.

Proof: C has no pure-a word, and at most one pure-b word (two distinct pure-b words commute and would contradict UD). In each fixed-length row repeatedly replace two equal weight 2^i words by one weight 2^(i+1) virtual word. The binary expansion is unique and the subunit condition prevents reaching i=k, so every virtual word still contains a b. The pure-b type is unchanged by parity. A carry from (i,b) to (i+1,b-1) decreases or preserves Bernoulli mass for 0<p<=2/3, since p<=2(1-p). Hence the resulting finite histogram satisfies near-zero Kraft and has at most one copy per type. Theorem 1 realizes it. Each carry reduces cardinality by one, and any representation of a nonnegative integer as powers of two has at least its binary popcount many terms. Summing over depths proves optimality. No selected leaf is pure-a, so no selected leaf is comparable with a^N when N exceeds every selected length.

The subunit observation of Agent 100 in [mixed-rank-saturation-agent100.md](mixed-rank-saturation-agent100.md), Section 3, gives the popcount optimum conditional on feasibility in the pure-b case; the stock argument above establishes that feasibility unconditionally under the subunit hypothesis.

## Theorem 3 (capped digits with heavy-level allowance)

Assume C has no pure-a word; let I=0 if b belongs to C, otherwise I=1. For k>=2 put h_k=floor(W_k/2^(k-1)). Suppose at every heavy level k (h_k>=2),

    sum_{j=2}^k h_j <= I+k-2.

Then there is a prefix code with the same weighted profile, no pure-a word, and cardinality

    W_1 + sum_{k>=2} [h_k + popcount(W_k mod 2^(k-1))] <= |C|.

It is cardinality-optimal among replacements avoiding pure-a words. The same arbitrarily long pure-a extension is possible. Only heavy levels need be tested; the condition extends the earlier cumulative top-coin sufficient condition to optional pure-b markers and allows sparse late levels without a further cumulative restriction.

Proof: carry within each fixed length but stop at rank k-1. Thus the resulting demands in row i>=1 have c_(i,1)=h_(i+1), c_(i,0)=0, and c_(i,b)<=1 for b>=2. Near-zero Kraft and the optional pure-b type survive as before. If h_(i+1)<=1, the sparse row argument applies. Otherwise, as long as all prior rows are nonnegative and initial, u_(i-1)(0)=1 and the recursion at column 1 gives

    u_(i-1)(1)=I+i-1-sum_{j=2}^i h_j >= h_(i+1).

For k>=1 where the old row is positive, its cumulative stock is at least 1+h_(i+1)+(k-1), while new cumulative demand is at most h_(i+1)+(k-1). At k=0 there is one free word and no demand. On the old zero tail the same limiting Kraft bound applies, so the new row is initial. Induction completes realization. At each length carrying until the highest permitted rank proves capped digit count minimal among representations using only ranks below length. All the claimed cardinality and marker properties follow.

## Reproduction and scope

[sims/SparseStocks26.lean](../sims/SparseStocks26.lean): Lean 4.36.0-rc2, proves the row-induction arithmetic (including tail nonnegativity, initial support and the heavy-column margin) and the carry scalar inequality. All ten printed axiom reports contain only standard Lean axioms (propext, Quot.sound). The analytic limiting-Kraft argument and connection to literal prefix construction are proved above, not claimed formalized end-to-end. Theorems are author-level and require independent review; no solved-count increment. The general rank-five H5 problem, and the arbitrary-code linear bound in the presence of uncontrolled heavy levels, remain open.
