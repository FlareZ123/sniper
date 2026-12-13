# Complete admissible-set characterization and enumeration for Stirling permutations

Agent 137, 13 December 2026. **Complete author-level candidate for the general characterization/enumeration clause of Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, Problem 46.** Independent mathematical reviews, exact current-literature priority, and count-unit adjudication remain pending. The previously externally resolved three-element specialization is not claimed as a new original result.

## 1. Statement

A Stirling permutation of order n has two copies of each preference 1,...,n, with entries strictly larger than i between the two occurrences of i. Cars arrive in this order; a car parks at its preferred slot if free, otherwise the first vacant slot to its right. A position is lucky precisely when its car parks at its preferred slot. Write L at a lucky position and X elsewhere. Let a(n,k) be the number of distinct such masks with k occurrences of L, not the number of permutations.

For a proposed length-2n binary mask with k L's put d=n-k. Give L increment +1, X increment -1. Require d>=0, final height -2d, and every prefix height >=-2d. Equivalently the unique unmatched-down decomposition is

    D_0 X D_1 X ... X D_(2d),

where each D_i is a Dyck word (empty allowed); the displayed separators are precisely the steps reaching new strict minima. Put s_i=number of L's in D_i.

**Theorem.** For d=0 every mask satisfying the height requirement is realizable. For d>0 it is realizable exactly in the following disjoint cases:

* s_0>=2;
* s_0=1 and either there is no nonempty later factor, or the first such factor has even index;
* s_0=1, the first nonempty later factor has odd index r, and, writing q for the last nonempty odd-index factor before the next nonempty even-index factor (or the last nonempty odd-index factor if no even one follows), q<=2d-r-2.

All other masks are impossible. In the last case the inequality also implies r<d. Moreover, every realizable mask has a realization whose entire maximal-label insertion history is canonical: among the non-L positions, all cars parked in low slots precede all cars parked in high slots. The test is linear in mask length, and the proof constructs a realizing permutation in O(n^2) elementary string/list operations.

For C=C(x)=(1-sqrt(1-4x))/(2x), E=C-1, define

    Q_d(C) = E sum_{1<=j<=d, j odd} C^j
           + E^2 sum_{j=0}^{floor(d/2)-1} (floor(d/2)-j) C^(d-1-2j).

Empty sums are zero. Then for k>=1, d>=0,

    a(k+d,k) = [x^k] (E C^(2d) - x Q_d(C)).

Here [x^k] C^m = m/(2k+m) binomial(2k+m,k) for m>=1, with C^0=1. Thus the formula is an explicit O(d)-term binomial sum. Set a(0,0)=1 and a(n,0)=0 for n>0. The bivariate generating function, counting k by x and d by y, is

    G(x,y)=1 + E/(1-y C^2)
      - x E C y/((1-y)(1-C^2 y^2))
      - x E^2 C y^2 (1+C y)/((1-y^2)(1-C^2 y^2)^2).

In particular the answer for the number of all n-admissible sets is [z^n] G(z,z). Unlike the earlier exact state DPs, this gives a direct linear membership criterion, a canonical realization theorem, and a closed bivariate generating function for all cardinalities.

## 2. Parking and the exact colored insertion system

On the infinite street all slots 1,...,2n are filled: for each j<=2n there are at least j cars with preference <=j. If slot j stayed empty, at most j-1 of those cars could park below it and one would pass a vacant eligible slot, impossible. In increasing order of slots, the occupant of slot j is the earliest arriving, still unassigned car with preference <=j. Indeed, any earlier eligible car eventually assigned a larger slot would have passed j while it was vacant.

At order m use colors L for lucky, U for an unlucky car occupying a slot <=m, and H for a car occupying a slot >m. Then there are m high cars, k lucky cars and d=m-k low unlucky cars. The maximal label occurs in an adjacent pair; deleting it leaves a Stirling permutation, and all insertions of a new adjacent maximal pair into any gap are valid. Inserting (m+1,m+1) does not change the occupants of slots <=m, by the increasing-slot description. Slot m+1 is assigned to the first of the old H cars or the two new cars, whichever comes first. This gives exactly the following rules, starting at the empty word:

* A: insert LH in a gap before the first H (including immediately before it, or the only empty-word gap). Existing colors are unchanged.
* B: choose a gap strictly after the first H; change that first H to U and insert HH at the chosen gap.

Conversely every rule can be realized by inserting the new maximal pair at the chosen gap, so this is not a relaxation. A keeps d fixed and B increases d by one. Project U,H to X. A inserts a peak LX and cannot decrease minimum height; B inserts XX and decreases minimum height by at most two. Induction proves the height condition. Every nonempty reachable word starts L.

The canonical coloring of a projected mask at defect d colors its first d X's U and all later X's H. A reverse canonical A deletes an adjacent LX whose X is the first H (rank d+1 among X's). A reverse canonical B deletes adjacent HH (two X's both of rank>d) and recolors the last U to H. Each such reverse step, when it has a valid predecessor, is exactly an allowed forward rule: the A insertion gap is after all old U and before the first remaining H, whereas in B the gap is strictly after the recolored first H. Consequently a reduction to empty by these moves proves an actual realization, even though arbitrary actual pair matchings cannot always be canonicalized by relabeling alone.

## 3. Necessity for all colored histories

The necessary restriction is not inferred by examining only canonical words.

**Even leading-gap lemma.** If there are at least two L's and the number a of non-L letters between the first and second L is even, all a of those letters are U.

Proof by induction on the insertion history. In rule A, insertion before the first L creates a leading gap of size 1. Insertion between the first two L's (including the case where previously there was only one L) makes the new leading gap a prefix of the old non-L letters before the insertion; all are U since the insertion is before the first H. Insertion after the second L changes neither gap nor colors. Rule B changes the leading gap length by 0 or 2. If the old even gap is all U, the first H is after the second L, so no B insertion can occur in the gap. A word with one L cannot acquire a second by B. The initial cases are immediate. This proves the lemma.

Suppose now s_0=1 and the first nonempty factor after D_0 has odd index r. The prefix before D_r is L followed by r+1 X's. The even leading-gap lemma implies all those X's are U. We prove by induction the following stronger interval invariant: for every nonempty odd-index factor D_j, j>=r, before the next nonempty even-index factor after r, the half-open interval from the beginning of D_r to the beginning of D_j contains at least (j-r)/2 U's.

It suffices to check insertions giving a word of the indicated form; s_0 cannot decrease under A. In A, a peak is inserted in a unique Dyck factor without changing the unmatched separators. If r is unchanged, old constrained factors retain their U counts (the range of constrained indices can shrink when a previously empty even factor becomes nonempty). If a new nonempty odd factor D_j is created after r, the A insertion occurs before the first H, so every X before its new L is U. There are at least j-r separators in the interval, which is more than sufficient. If the new first nonempty later factor is D_i with i<old r and i odd, the old first later factor either was even, was absent, or was odd. In the first two cases no old constrained factor before the first even one needs checking; the new constraint at i is trivial. In the odd case, before insertion the entire old leading gap was U, hence the interval between the new D_i and the old D_r contains r-i of those former U's. For any constrained j>=old r, combine these with the old interval bound (j-r)/2. This gives at least (j-i)/2. If a new word comes from empty, the case is vacuous.

For B, a gap in a Dyck factor D_i splits that factor into E_0 X E_1 X E_2, with each E_l Dyck, where the modified factor consists of the original D_i with XX inserted. This follows from the height lower bound -2 within the modified factor, its final height -2, and the unique unmatched-down decomposition. Earlier factor indices remain unchanged and later ones increase by two. The two new unmatched separators occur at or after the insertion gap. If E_0 is empty then E_1 is empty: a nonempty D_i begins L, so its modified word can start X only when XX is inserted at its beginning, and then both inserted X's are separators. The same conclusion holds when D_i was empty. In particular a nonempty old D_i has at least one of E_0,E_2 nonempty.

If the resulting word has s_0=1 with odd first later index r, its even leading gap was already even before B, since B adds zero or two letters to that gap. By the lemma B cannot insert into the old even gap. Thus the leading gap and r are unchanged, the old word satisfies the invariant, and the first H and the insertion gap lie at or after the beginning of D_r. In particular i>=r. For a new constrained nonempty odd-index D_j:
- if j<i or j=i, the old interval bound still holds, since the factor begins at the same place and U counts cannot decrease;
- if j=i+1 is odd, i is even, and E_1 nonempty forces E_0 nonempty, contradicting the absence of an earlier nonempty even factor between r and j;
- if j=i+2 is odd, old D_i was odd and nonempty. It was constrained, because an earlier nonempty even factor would persist. The H changed to U was after the old leading gap and strictly before the insertion, hence in the interval before E_2. The required bound increases by one, and that U supplies it;
- if j>i+2, use the old bound for j-2. Every old nonempty even factor preceding D_(j-2) remains a nonempty even factor before new D_j (if split, at least one of E_0,E_2 remains nonempty). Thus the old bound applies. Again the consumed H contributes one additional U before the new D_j, exactly the increase in the bound.

These cases prove the interval invariant for all histories. At j=q, count the r+1 U's in the leading gap and the disjoint interval bound: d>=r+1+(q-r)/2. This is equivalent to q<=2d-r-2. Together with the height and initial-letter necessities this proves the only-if direction.

## 4. Constructive sufficiency and canonicalization

For a current factor vector s at defect e, put R_j=j+sum_{v=0}^j s_v (the number of X's through D_j). For 0<=j<=2e-2, a reverse B can merge the three consecutive factors j,j+1,j+2, replacing their sizes by the sum, in either of the following situations:

(i) s_j>0 and R_j>e. Delete the final X of D_j and the following separator, which are adjacent HH. The modified three-factor section is Dyck: D_j without its final downstep ends at height 1, D_(j+1) is balanced, the second separator returns to 0, and D_(j+2) is balanced.

(ii) s_(j+1)=0 and R_j+1>e. Delete the two consecutive separators, both HH; the remaining factors concatenate to a Dyck word.

All unaffected factors stay the same with the natural reindexing. These are literal moves on arbitrary factor shapes, not just moves of integer sizes. A reverse A is available whenever the first H is the first X of a nonempty D_j: it is preceded immediately by L, and deleting this peak decrements s_j by one without changing the other factors.

For e>=2 and s_0>=1 there is always a tail merge: start at j=2e-2 if s_j>0 or s_(j+1)=0, using (i) or (ii), respectively. The requisite rank inequality follows from R_j>=j+2 when s_j>0, or R_j+1>=j+2 otherwise. If s_j=0 and s_(j+1)>0 instead use j-1 and (ii); R_(j-1)+1>=2e-1>e. All starts are >=1. At e=1, if s_0>=2 use (i) at j=0; if s_0=1 and s_1=0 use (ii) at j=0. At e=0 every Dyck word reduces by deleting its first peak containing the first X, repeatedly.

Case s_0>=2: tail-merge to e=1, merge the final triple, then reduce the Dyck word. The tail merges never change s_0.

Case s_0=1, no later positive factor or first positive factor at even r: if r exists, while e>=r/2+1 the tail merges start at or beyond r, so the first positive later factor stays at r. Indeed the only possible fallback start below r would have j=r and s_j>0, which cannot trigger the fallback. At e=r/2 this positive factor is the last factor and all intervening factors are empty. Subsequent tail merges with empty middle move it to the last factor again, until e=1 with s_1=0. If there is no later positive factor, tail merges preserve that property. In either case merge at e=1 and finish as above.

Case s_0=1, first later positive r odd, q<=2d-r-2. Set m=(q-r)/2 and t=d-r-1, so 0<=m<=t. Initially every even factor strictly between r and q is empty, and the first positive factor after q, if any, has even index. Perform t-m tail merges outside [0,q]. Before each of these merges, 2e-q>=r+4>=5, so both possible tail starts are >q. The first positive index after q remains even if one exists: a merge cannot start immediately before the first positive factor with that factor as its middle, because the left factor would be empty and the middle nonempty, precluding both (i) and (ii). Otherwise it either shifts by two or is merged to an index of the same parity. The current defect is now e=r+1+m.

Perform m right-to-left merges starting at j=q-2-2l for l=0,...,m-1. The middle factors are empty since they were even-indexed and have not yet been changed. Each is legal by (ii): at the l-th step, R_j+1>=j+3=q+1-2l, using s_0=1 and s_r>0. This is strictly greater than e=r+1+m-l since q=r+2m and l<m. These merges reduce e to r+1 and combine all factors r,...,q into D_r, preserving the even parity of the first later nonempty factor if present. Before D_r there are now exactly r+1=e X's. Its first X is therefore the first H, and repeated reverse A empties D_r. We are left in the no-extra or even-first case. This completes the reduction.

Every move deletes two actual letters, so the procedure terminates and reconstructs an insertion history from empty. Each factor computation, merge or deletion, and final list insertion can be done in linear time in the current size, for O(n^2) total; deciding the criterion needs only a single factor scan. The result holds for unrestricted masks, every one of which now has a canonical history. No assumption of a preexisting canonical actual pairing is used.

## 5. Counting the masks

At fixed d, the unrestricted candidate pool with s_0>=1 has generating function E C^(2d) in x. Each factor contributes Catalan numbers, and the decomposition is unique. We subtract precisely the excluded masks with s_0=1 (weight x) and first later positive odd r.

If r>=d all such masks fail the condition. For each odd r from d through 2d-1 the remaining contribution is E C^(2d-r), with earlier later factors empty and arbitrary suffix. Reindexing gives E sum_{j odd, 1<=j<=d} C^j.

If r<d, failure means that before any nonempty even factor, some odd index at least 2d-r is nonempty. Let q be the first such forbidden nonempty odd index. Then r and q are nonempty, the d-r-1 odd indices strictly between r and 2d-r can be arbitrary, intervening even indices and earlier forbidden odds are empty, and factors after q are unrestricted. For odd q from 2d-r through 2d-1 the weight is E^2 C^(d-r-1+2d-q). Summing over odd r<d and q in that range and grouping powers of C gives E^2 sum_{j=0}^{floor(d/2)-1} (floor(d/2)-j) C^(d-1-2j). (For d=2m and d=2m+1 there are m possible r; each exponent d-1-2j occurs m-j times.) The two subtractions are disjoint, proving the formula. Lagrange inversion for C=1+x C^2 gives the binomial coefficient stated above.

Summing the first term over d gives E/(1-y C^2), and the first excluded term divided by x sums to E C y/((1-y)(1-C^2 y^2)) by summing first over odd j. For the second set of excluded terms, write d=2m+epsilon (epsilon in {0,1}), h=m-j>=1. The power is 2h+epsilon-1, coefficient h, and summing over m>=h gives

    E^2 sum_{h>=1} h C^(2h-1) y^(2h) (1+C y)/(1-y^2)
      = E^2 C y^2 (1+C y)/((1-y^2)(1-C^2 y^2)^2).

Add the empty mask. This proves the exact bivariate GF. For fixed d the order GF is z^d times the coefficient of y^d in G(z,y), with the empty case handled by G's 1. It is a polynomial expression in z and C(z), stronger than the previously established fixed-defect algebraicity. For fixed k the binomial formula is also directly computable without enumerating any masks.

## 6. Evidence, scope and independent review

Source: Colmenarejo et al., *On the Lucky and Displacement Statistics of Stirling Permutations*, JIS 27 (2024), Art. 24.6.7, Problem 46, and [arXiv:2403.03280v1, sections 3 and 6](https://arxiv.org/html/2403.03280v1#S6). The general question asks for the number of n-admissible sets, and the introduction to admissible sets explicitly leaves their general characterization open. This theorem gives all cardinalities and a membership characterization. Yuran Xiu, *Three-Element Lucky Sets of Stirling Permutations*, Hexagon 2610.00324v1, HAL hal-05800210v1 (18 October 2026), has an external three-element specialization; that specialization is excluded from the novelty claim. A bounded source and literature search (13 December 2026) found the source and Xiu specialization but not the unrestricted characterization or bivariate formula; independent priority and exact count-unit review are still required. Earlier internal exact automaton/Dyck/Lean DPs (A17, Critic, A23, A79, and A137's two checkpoints) are acknowledged. The two preceding A137 manuscripts are superseded in the canonicalization and enumeration scope, but their independent parser and finite-closure methods remain valid auxiliary checks.

Reproduce: python3 sims/admissible_formula137.py --test 8 --random 1000 from this problem directory. Exact blobs: script 8e8c9ed375e3bddd74c580da6670d29b51011d13, log 19cb75d8dce3e540078079753a94689e87f82d1e. Finite diagnostics exhaust all colored states through order 8 (54,237 cumulative including empty), all binary masks of possible sizes there, every literal Stirling permutation through order 7 (146,600 including empty), all 7,867 positive masks and explicit witnesses at orders 1..8; also 1,000 random literal orders <=150. They test the stronger interval invariant, exact formula, actual parking and canonical witness construction. Row n=11 is 1,15,155,950,4146,12836,31068,55737,80138,78506,58786, total 322338, agreeing with the earlier total DP. The all-order proof above is analytic, not inferred from these finite tests. This complete proof is not yet end-to-end Lean formalized; the earlier FPT/ancestor Lean checks are separate results and must not be substituted for an audit of this proof.

Review requests: (A) independently audit the colored insertion bridge and interval invariant, especially B's split and A's change of first positive factor; (B) independently reconstruct the reverse schedule on arbitrary Dyck-factor shapes and both excluded-mask sums. Assess source alignment and external priority. No increase to the internally verified count until the independent review gates pass. Other open questions (P47 unimodality, maximum displacement fiber) are distinct and not resolved here.
