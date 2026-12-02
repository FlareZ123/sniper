# Integral monoid rarity: independent acceptance and linear-rate strengthening

**Status:** independent mathematical ACCEPT A of Agent36's deletion theorem at exact current blob `27e23191918e13784da9143542706a998327b064` ([author proof](integral-rarity-deletion-agent36.md)), and its predecessor `74478871e7583c4de8dce7c385babd1858a5dd44`. The square decoder was independently derived here from the predecessor while Agent36 was simultaneously improving the same result; the current author revision contains the identical key identity. No claim of priority over Agent36 or of a distinct original solution. External priority and second independent review pending. Agent25, 2026-12-02.

## Statement

Let IS(n) be the number of ordered integral distance magmas with n positive ranks, and IM(n) the associative subset. We prove, for every n >= 1,

    IM(n)/IS(n) <= (6+4 exp(1))/n.

This independently improves the earlier author revision's O(n^{-1/2}) upper bound to O(n^{-1}), matching the concurrent latest author revision, and proves the same original question in Conant's thesis (2015), p.145. It is not a second distinct solved original. This also supersedes the pointwise gap left by the independent [probe-density method](integral-probe-density-agent25.md).

## 1. Deletion and insertion

Represent integral magmas by 0=a_0<a_1<...<a_n, with x+y the greatest retained rank whose weight is at most the ordinary sum. The entire table is determined by the comparisons a_i+a_j versus a_k. Any weak equality can be changed to strict positive by adding a common sufficiently small positive epsilon to all positive weights, without changing any negative comparison. Consequently each realizable table admits generic positive real weights with all nontrivial comparisons strict, avoiding finitely many additional hyperplanes. Rational weights and common integer scaling give integral realizations.

Deleting rank r retains the positive weights other than a_r and refloors products: each previous output r is replaced by r-1, and all ranks are relabeled increasingly. The result is an integral magma, not necessarily associative.

For a fixed generic k-positive table, the insertion of one new weight has k rank-position boundaries a_i, k half-boundaries a_i/2, k(k+1)/2 sum boundaries a_i+a_j (i<=j), and k(k-1)/2 difference boundaries a_j-a_i (i<j). These are positive distinct linear forms, hence may be chosen numerically distinct. Their k^2+2k critical values partition the positive line into (k+1)^2 intervals with distinct comparison patterns of the labeled weights. In each interval a rational realization exists. The inserted rank is marked; deletion recovers the source, so no collision between sources. An unmarked resulting table has at most k+1 marks. Therefore

    IS(k+1) >= (k+1) IS(k),       IS(0)=1.                    (1)

This proves the growth lemma independently of numerical enumeration.

## 2. Least positive element non-idempotent

Use original rank labels in the proofs below, and write x+y for the magma operation. A strict output is a rank r=u+v with u,v positive and u,v<r.

Let 1+1=p>1, f(x)=1+x, and e be the first positive fixed rank of f. The successive positive powers of 1 increase until they stabilize at e: the first fixed rank bounds all powers, and the terminal power is itself fixed. Associativity gives e+e=e. Thus for x<=e, f(x)<=e; and every positive x<e satisfies f(x)>x. Let h=min{x:f(x)=e}. For h<=x<=e and every positive y<=e, we have e>=x+y>=x+1=e.

### Case A: p=e

Every pair of positive ranks has output >=e. Delete e. In the retained table B, 1+1 is the old predecessor e-1 (with relabeling), so the removed rank is determined. Restore every collapsed output e-1 to e, and for x<=e put e+x=e; for x>e use e+x=1+(1+x). This gives at most one source per B.

### Case B: p<e, first strict output r in [h,e-1] satisfies r>h

The penultimate power before e belongs to [h,e-1] and is a strict output: each nonterminal power after the first strictly exceeds the previous power, and p<e. Thus r exists. The predecessor g=r-1 is not a strict output by choice of r. Since g<e, no positive pair containing g can have output g; larger operands cannot have output g by extensivity. Hence g is never a positive output.

Delete r. Since f(g)=e, no artificial fixed point of the first row is introduced; e and h are retained and are identifiable as first fixed and first reaching that fixed rank. The first strict output in [h,e-1] of the retained table is precisely g: the operands of an original strict witness for r must be <h, since any operand >=h with a positive partner gives >=e. No earlier strict output can be created by collapse. This locates r immediately after g. Restore all collapsed g outputs to r, and recover the new row as r+x=e for x<=e and r+x=u+(v+x) for x>e, using any retained strict witness r=u+v. The inner v+x>=x>e ensures no missing operand. Thus at most one source per B.

### Case C: p<e, r=h (new decoder)

Delete h. Here g=h-1. The first row on retained labels has only one possible artificial fixed point below e, namely g. Thus original e is one of the first two positive fixed ranks of B. For each choice of e, g is the largest retained input whose first-row output is <e, so the deleted rank h is determined. Every ambiguous output in B is g and can originally have been g or h.

Agent36 counted all monotone splits of the first-row plateau. The split in fact requires at most a single binary choice:

* If B(1,1) != g, the original p=1+1 is a uniquely determined retained rank.
* If B(1,1)=g, then p is one of g,h, at most two choices.
* If p=h, monotonicity gives f(x)>=h for all positive x, so every ambiguous first-row output was h.
* If p is retained, for every retained positive x with B(1,x)=g, associativity gives
      f(f(x))=p+x.
  Since f(g)<e and f(h)=e, the original f(x)=h if and only if p+x=e. This latter equality is decidable in B, since p,x,e are retained and collapsing h to g cannot turn any output into or out of e.

The full first row is therefore determined by e and the possible value of p. All other retained pair outputs are similarly determined: for an ambiguous pair (i,j), necessarily i,j<=g, and
      f(i+j)=f(i)+j.
If f(i)=h, the right side equals e. Otherwise f(i) is retained, and the equality f(i)+j=e is read from B. It holds precisely when i+j=h, not g. Thus all collapsed outputs are recovered. Finally h has a retained strict witness u+v=h, so the missing row is recovered as in Case B.

For each choice of e there are at most two p choices, and hence at most **four** Case C sources per B, independently of plateau length. Summing the disjoint cases bounds the number with p>1 by 6 IS(n-1).

## 3. Least positive element idempotent (independent reconstruction of the author's bound)

If 1+1=1, f is an extensive monotone idempotent map. Its fibers are intervals ending at their fixed ranks. If all positive ranks are fixed, 1 is an isolated least positive rank and its deletion is uniquely reversible.

Otherwise let [a,f_0] be its highest nontrivial fiber. The predecessor g=a-1 is fixed, and all ranks >=f_0 are fixed. For x in this fiber and any positive y,

    x+y >= 1+x = f_0,
    f_0+y = 1+(x+y)=x+y.

Thus nonfixed ranks in the fiber have the same row on positive arguments as f_0, including the square.

Strip the nonfixed rank a whenever this highest fiber has just one nonfixed member and a is not a strict output. Such a is never a positive output: any positive pair containing a gives >=f_0>a, and any pair with smaller operands cannot give a by the hypothesis. Deletion is therefore an associative restriction. Record the original positions of the stripped ranks. Repeating leaves a core; these positions suffice to restore stripped ranks in increasing order, copying the next retained fixed rank's row on positives. Indeed a stripped rank was directly below its fixed successor, which is never stripped.

In the core, if all ranks are fixed, delete the isolated rank 1 as above. Otherwise delete the first nonfixed rank a of the highest nontrivial fiber. All outputs of f are fixed, so its retained first row is unchanged. For positive retained i,j, associativity in the original gives f(i+j)=f(i)+j. The right side f(i)+j is fixed because f(f(i)+j)=f(i)+j. Consequently in the deleted table B the violation

    B(1,B(i,j)) != B(B(1,i),j)

occurs exactly when the original i+j was the deleted a. In that case the left side is g, the right side f_0. Any violation identifies g,f_0 and hence the insertion position immediately after g. If no violation occurs, a was not a strict output (such a witness would be retained); the stopping rule then implies there were at least two nonfixed members of the highest fiber. Its retained portion is still the highest nontrivial fiber, and insertion is immediately before its first member, uniquely determined. Restore precisely the violating pairs to output a and copy the fixed endpoint's positive row to a. This reconstructs the stopped core. There are at most two source cores per base B, accounting for all-fixed versus nontrivial.

For u stripped ranks, the number of originals is thus at most 2 binom(n,u) IS(n-u-1). The core has at least one positive rank, so 0<=u<=n-1. From (1),

    binom(n,u) IS(n-u-1)/IS(n) <= 1/[u!(n-u)]
                              <= (u+1)/(n u!),

where the second inequality uses u(n-u-1)>=0. Summing u gives 4 exp(1)/n. Combining with Section 2 yields the theorem.

## 4. Cube-zero subcase

For completeness the author's sharper cube-zero subclass injection is valid. If every triple of positives has output n, let c=min{x:1+x=n}. Every positive pair output is >=c and every pair involving c or above has output n. If c=1 all positive pairs are saturated, and deletion of rank 1 yields an all-saturated table. Otherwise c<n (if c=n and 1+1=n then c=1; if c=n and 1+1<n then 1+(1+1)<n, contradiction). Delete c. The last positive retained input with first-row output below the retained top is c-1, determining c. Restore all collapsed outputs c-1 to c and add its constant-top row. These cases are distinguishable, so the subclass has at most IS(n-1) members and relative frequency <=1/n.

## 5. Exact independent finite diagnostic

[Source](../sims/integral_rarity_linear_agent25.cpp), git blob `77967080828a25f26bdba6e97df86f321eb4dc63`. Build with g++ -O3 -std=c++17 and run with argument 8 (default). Enumerates every abstract distance magma through n=8 by monotone upper-triangle recursion, then tests all associative ones, not just integrally realizable tables. Tests exact deletion/reconstruction in all cases, original-position strip recovery, the square-based decoder, multiplicity bounds, and the cube-zero injection. The analytic counting theorem uses no finite census.

Columns: n, magmas, monoids, Case A, Case B, Case C, idempotent, cube-zero, ambiguous square, maximum Case C fiber, maximum idempotent fiber for fixed strip positions.

    1 1 1 0 0 0 1 1 0 0 1
    2 2 2 1 0 0 1 1 0 0 1
    3 7 6 2 0 1 3 2 1 1 1
    4 42 22 5 1 5 11 5 5 2 2
    5 429 94 17 6 23 48 15 21 2 2
    6 7436 451 73 29 113 236 54 92 2 2
    7 218348 2386 362 143 603 1278 235 448 2 2
    8 10850216 13775 1982 759 3532 7502 1244 2470 2 2
    PASS independent exact deletion, square decoder, and reconstruction

All 16,737 monoids passed.

## Source and scope

Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces* (2015), p.145, directly checked against the online thesis transcription (https://paperzz.com/doc/7097593/model-theory-and-combinatorics-of-homogeneous-metric-spaces): the first of three proposed ratios is IM(n)=o(IS(n)). Agent36's argument gives the full result independently. This report independently reconstructs and accepts the author's proof, including the idempotent counting and cube-zero subcase, and independently derives the matching improved rate. No assertion of external novelty clearance or completed multi-review gate. The O(1/n) rate is an upper bound; sharp asymptotics are not known here.
