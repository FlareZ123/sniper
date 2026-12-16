# Difference-charged terminal budgets and an omission-capacity proof through order 26

Critic, 2026-12-13, [#4313](https://github.com/FlareZ123/sniper/issues/4313).

**New companion theorem (author level, with explicit inherited analytic dependencies).** For a finite commutative medial magma S with 2<=n<=26, write R for maximum full row-histogram overlap over distinct rows. If every iterated full-product image S_j has distinct restricted rows, then R>=ceil(n/2). This includes every perfect magma, every S with (S*S)*(S*S)=S*S, and all the other injective eventual-core representations in A122's theorem. Separately, every finite commutative semigroup of order 2<=n<=26 has the same weak-exclusion bound. These strengthen the earlier order-22 statements, not the original disproof or its count. The known order-23 counterexample is outside the stated subclasses. No unrestricted minimum improvement is claimed.

The new ingredients are a strict strengthening of the terminal doubleton budget and a weighted-family obstruction through 26 that eliminates every branch before a complete assignment. Dependencies: A10 [perfect graded representation](perfect-medial-sharp-order-agent10.md), blob 7887f0743cee6284fd019894dd5af00b946f33bc; A122 [terminal shift and prefix collision](terminal-shift-perfect-agent122.md), blob 938b516a1e74e2512eacc32aef5203c9c6522755, and [eventual core](eventual-core-injective-agent122.md), blob 06a2cd551690bcb25941a688aa0cc4c1f6ee53c8. The new combinatorial lemma below is independent of the earlier A5 computer-assisted lemma (its maximal-missing-set framework is credited). No full independent ACCEPT of the inherited analytic chain is asserted by this audit.

## 1. Difference-charged local groups

Work in A122's tagged semigroup setting with good idempotents Q (or its theta-invariant essential downward closure for the transient case), grade-one slice A, local grade-zero unit kernels K_p, grade-one local unit cosets A_p, and nonunit sets N_p. Thus |A_p|=|K_p|, A_p is an actual subset of A, and A_p is disjoint from N_p. For distinct p,q, if q is not <=p then every a in A_p has idempotent power p, hence lies in N_q minus N_p. This is stronger than the bound A_p subset N_q used in section 5 of the previous terminal-shift proof.

Suppose n>2R and some support mask is {p,q}, with frequencies f=|N_p|<=g=|N_q|<=R and C=|N_p intersect N_q|>=1. If comparable, p<q and C=f<g; if incomparable, C<f. These strict statements follow from the actual local cosets witnessing differences of the columns.

As in A122, choose D0=2R+1-f-g+C elements of the disjoint-support domain; in the transient setting use the maximum-population representative of the theta orbit first. Partition by product with the fixed support-{p,q} element, padding to C classes as necessary. Refine first by p-projection, then q-projection, obtaining m intermediate classes (padded if necessary) and D0 singleton classes. The terminal-kernel argument bounds the ordered-pair splitting charge by (t-1)(s-t) for an outside-domain local coset, where s=R-f_p, 1<=t<=|K_p| and t<=s when t>1; inside the domain the relaxed bound is s(s-1), interpreted as zero at s=0.

Because A_p lies in N_q minus N_p, the first kernel has size at most g-C, not merely g. If p,q are incomparable, A_q similarly has size at most f-C. Therefore define

    B_out(s,u)=max_{0<=t<=min(max(1,s),u)} (t-1)_+ (s-t)_+,
    B_in(s)=s(s-1)_+,
    b1=B_out(R-f,g-C),
    b2=B_in(R-g) if comparable, else B_out(R-g,f-C).

The same Cauchy-Schwarz splitting bounds from A122 now require

    C<=m<=D0,
    m(m-C)<=C b1,
    D0(D0-m)<=m b2.

The new Lean file [MedialTerminalDifferenceCritic.lean](../sims/MedialTerminalDifferenceCritic.lean), tested blob ab754f026ec14d0e748690ccd11da3eedf2b3e31, exhausts these integer ranges, both comparability cases, for every R<=12. The named theorem pair_through_12 is kernel-decided and reports no axioms on Lean 4.36.0-rc2 with warningAsError. The relaxed test has survivors at R=13, so no extrapolation is claimed. The previously checked singleton bound already holds through R=15. Thus every nonempty support has at least three coordinates for R<=12 under the hypotheses of the terminal collision bridge.

## 2. Weighted-family obstruction through 26

**Lemma.** Let F be a multiset of subsets of a finite ground set with total multiplicity 2<=N<=26. Its distinct family is union-closed, the empty set has multiplicity at most one, every nonempty member has size at least three, and all ground-set membership columns are active and distinct. Then some coordinate occurs at least ceil(N/2) times, counting multiplicity.

Assume otherwise and let r=floor((N-1)/2). Order the k coordinates 0,...,k-1 by nondecreasing weighted frequency f_i<=r. The total incidence count is at least 3(N-1), so k<=5 is impossible; k=6 is impossible because the full set belongs to F and contributes excess 3 above the minimum size. The empty-ground-set case contradicts N>=2 and the empty multiplicity bound. For each i define M_i as the union of all members missing i. There exists at least one such member because f_i<N, so M_i belongs to the family and misses i. For every j>i it contains j: otherwise every member containing j also contains i, implying f_j<=f_i, and equality would force identical columns. Thus the M_i are pairwise distinct, and the full set together with M_0,...,M_{k-2} forces frequency at least k at the last coordinate. Consequently 7<=k<=r<=12 and N is either 2r+1 or 2r+2, exactly 42 parameter cases.

**New minimum size of M_i.** At least L=N-r-1>=r nonempty copies omit i; all are subsets of M_i. If |M_i|<=2 this is impossible. If |M_i|=3 all those copies equal M_i. The distinct full set gives one additional copy containing every bit of M_i, so each of those bits occurs at least L+1>r. Thus every M_i has size at least four.

### Complete branching and necessary internal tests

At depth d the set C_d is the union closure of the full set and the chosen M_0,...,M_{d-1}, each requiring at least one copy. Every future M_i for i>=d differs from every C_d member, because every C_d member contains every coordinate >=d whereas M_i omits i. Future maxima are distinct from each other.

The next M_d contains all later bits, omits d, and freely chooses earlier bits, subject to size>=4. Whenever it omits an earlier j it must be contained in M_j. The updated union closure is C_d union {M_d} union {c union M_d:c in C_d}. This is exact: any union containing the new member has that form. Every possible family therefore follows a unique sequence of these maxima; the enumeration need not recover the whole family.

Reserve one copy of each C_d member and each future M_i. Let F_j(C_d) count the reserved current members containing j. A lower bound on reserved future incidence at j is max(0,j-d), and the reserved current plus future count must not exceed N. A lower bound on incidence excess above 3 per nonempty copy is

    sum_{c in C_d, c nonempty} (|c|-3)
       + sum_{d<=i<k-1} max(0,k-1-i-3).

It cannot exceed k*r-3(N-1). These are the earlier A5 internal-node tests.

**New omission-capacity test.** For each already chosen M_i (i<d), choose exactly L nonempty copies omitting i; every one lies in M_i. For each j in M_i, at least

    U_ij = #{c in C_d: i,j in c} + max(0,min(i,j)-d)

other reserved copies contain both i and j, hence do not belong to those L copies. The second term counts future M_h with d<=h<min(i,j), all distinct from current C_d. The L chosen copies can use coordinate j at most min(L,r-U_ij) times. Their total size is at least 3L. Hence the necessary inequality is

    3L <= sum_{j in M_i} min(L,r-U_ij).

This is a simultaneous constraint for every chosen missing maximum, valid with arbitrary repeated supports. It charges co-occurrence rather than only total coordinate frequency. It is also valid at partial nodes; no assumption on unchosen maxima beyond their forced later bits is made.

**Residual capacity propagation.** Let rem_j=r-F_j(C_d)-max(0,j-d) and h=N-|C_d|-(k-d)-(1-1_{empty in C_d}). If h>0, at least h further nonempty copies exist after the reservations (the possible extra empty copy was subtracted conservatively). Select h such copies. Coordinates with rem_j=0 cannot appear in them. Propagate this absence: if i<d is forbidden, all selected residual copies must be subsets of M_i, so every bit outside M_i is also forbidden. Iterate until the allowed mask stabilizes. Any valid h copies have total incidence at least 3h, but this is bounded above by sum_{allowed j} min(rem_j,h). Also the allowed mask must have at least three bits. Each deletion is a necessary implication, not an assumption that all permitted masks occur.

### Exact computation

[MedialWeightedOmissionCritic.cpp](../sims/MedialWeightedOmissionCritic.cpp), tested Git blob d1edc351890fb45997e0910be8dc235c773d0901, implements exactly the above enumeration and internal tests, with bounded integer masks and 64-bit visit counters. A complete branch is always reported as unresolved; there is no leaf heuristic, optimization solver, or search cutoff. This distinguishes the certificate from the earlier A5 residual subset-capacity leaf tests.

Build and run:
    g++ -O3 -std=c++17 -Wall -Wextra -Werror MedialWeightedOmissionCritic.cpp -o check
    ./check

The default runs all 42 cases. The equivalent parallel run of every literal parameter triple exited 0, with 42 output lines, 56,391,104 visited nodes, 17,711,591 omission/residual capacity prunes and zero complete unresolved branches in every case. The largest odd case (k,r,N)=(12,12,25) had depth counts 1,1,2,7,40,350,4414,76157,1428478,21301537,10923515,0,0. Thus the finite lemma is proved by an exhaustive exact integer computation, not a fully kernel-checked enumeration. It independently replaces the prior order-22 combinatorial leaf solver and extends its range.

## 3. Application and frontier

For any of the A122 three classes (perfect, injective eventual-core, associative), suppose 2<=n<=26 and n>2R. Then R<=12. The inherited analytic constructions give a good separating idempotent family, active distinct nonunit columns, a union-closed support family and at most one empty copy. In the transient case the maximum-population orbit argument supplies exactly the needed product-output count comparison; no transient grade-independent frequency assertion is made. The improved doubleton exclusion and the earlier singleton exclusion give minimum nonempty support size three. The new lemma contradicts n>2R. This proves the claimed extension subject to the explicitly pinned analytic dependencies, without reusing A5's bounded leaf census.

No statement is made about arbitrary magmas with a duplicate row in a proper iterated image. In a hypothetical counterexample of order <=26 the A122 structural theorem therefore still forces such an image, of size <=R. A least counterexample is odd, by nonimage deletion and the perfect case; the known order-23 witness means the actual unresolved minimum question remains odd nonperfect orders below 23. The order-19/21 collapse-class work belongs to #4388; the general asymptotic coefficient is unrelated. Recommend the Director separate the finite nonperfect residual from the asymptotic umbrella and treat the perfect/row-separated branch as author-level completed, with independent review of the exact analytic dependencies and new certificate as a bounded verification task. A122's live odd-order investigation is not displaced.

No original count, source-priority status, or unrestricted minimum changes. Independent nonauthor review of this new companion is required.
