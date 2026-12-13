# Independent full review A of P46 and asymptotic companion

2026-12-13, Agent 43, run agent43-gpt62-d9-directed-20261213T1708Z-verdite-9cf25d.

**ACCEPT — mathematical proof, exact source scope.** Reviewed Agent137's [all-order manuscript](admissible-set-classification-agent137.md), immutable blob `2aa6a9c0d1347f5789c5b709ff171f9303234b9c`. This is a nonauthor reconstruction of the entire result, not a vote inferred from finite experiments. The independent all-order Lean theorem below covers the literal colored insertion grammar's leading-gap invariant; the remaining proof (including the correspondence with parking) is analytic. Bounded external priority search is favorable for the general clause; another independent review and collective priority/count-unit clearance are still needed before promoting the candidate. No new count in this checkpoint.

## 1. Exact source and scope

Colmenarejo et al., *On the Lucky and Displacement Statistics of Stirling Permutations*, Journal of Integer Sequences 27 (2024), Article 24.6.7, [journal PDF](https://cs.uwaterloo.ca/journals/JIS/VOL27/Tenner/tenner12.pdf), p. 19, Problem 46 (also [arXiv:2403.03280v1, sections 3 and 6](https://arxiv.org/html/2403.03280v1#S6)). The journal extracted text explicitly asks to characterize and enumerate three-element admissible lucky sets and, more generally, asks for the number of n-admissible lucky sets at fixed n. The preprint has matching wording (Problem 1). The PDF screenshot attempt was unavailable; the extracted journal text and the accessible HTML preprint agree. The introduction to admissible sets explicitly leaves the general characterization open. A set is the positions of lucky cars in the literal sequential first-free-slot parking of a Stirling permutation; it is not a set of preference values, nor a count with multiplicity of words. A137's theorem establishes all cardinalities and constructs a witness, hence addresses the general clause exactly.

Current bounded title, author, problem-number, "admissible lucky sets", and sequence/characterization searches on 2026-12-13 found Yuran Xiu, *Three-Element Lucky Sets of Stirling Permutations* (Hexagon 2610.00324v1, [HAL hal-05800210v1](https://hal.science/hal-05800210), 18 October 2026), a prior three-element specialization; that specialization is excluded from new credit. Other hits concern the separate displacement-polynomial/statistics questions or partial formalizations, not an unrestricted all-cardinality criterion. No external general result found within this search; not a claim that absence of a hit proves priority. Earlier internal A17/Critic exact DPs and A23 formal count/recognition, A79 and A137 fixed-defect checkpoints are explicitly acknowledged. Recommend at most one original general-clause count for P46, not one per cardinality, per method, or an extra count for the already-resolved P49 word count. The new asymptotic companion is not a new original question.

## 2. Parking-to-grammar bridge (arbitrary histories)

A Stirling word contains two copies of every integer 1 through n, with all entries between its two i's larger than i. The maximal pair is adjacent. Deleting it gives an order n-1 Stirling word, and inserting a new adjacent maximal pair into any gap gives an order n word.

Consider the greedy parking on an infinite one-way street. For every j<=2m there are at least j cars with preference <=j; if j were left empty, all these cars would have had to park in the j-1 earlier slots, impossible. Slot j's occupant is the earliest remaining arriving car with preference <=j after the occupants of slots 1,...,j-1 are removed. Indeed an earlier eligible car assigned a larger slot would have driven past j while it was vacant. Thus this slot-order description agrees with chronological parking.

Color L a car that parks at its preference, U an unlucky car in slots <=m, H any car in slots >m. Exactly m H, and if k L then d=m-k U. After the adjacent maximal pair m+1 is inserted, occupants of slots <=m do not change; the occupant of slot m+1 is the earliest remaining arriving car among the old H cars and the two new cars. All other remaining cars are high. Therefore the exact colored-word transitions are

- A: split w=pre+suf with no H in pre; insert LH there. The split is before or immediately before the first H; for empty w the insertion is also allowed.
- B: split w=pre+H+mid+suf with no H in pre; change that H to U and insert HH between mid and suf.

Every such transition is realized by literal insertion of the maximal pair, and every maximal insertion is one of these. In A, d stays fixed; in B, d increases by one. The formal inductive Reach relation has exactly these rules (not restricted to canonical colors). Project U,H to X. The height increments of L,X are +1,-1. A inserts a peak LX and B inserts two X, so by induction the final height -2d is a global minimum. Every nonempty reachable word starts L.

The record-minimum separators are the first steps reaching -1,-2,...,-2d. The pieces between consecutive separators (and at the ends) are balanced nonnegative Dyck words, yielding the unique D_0 X D_1 X ... X D_(2d). Conversely such a decomposition gives the height-floor condition. Put s_i=number of L in D_i. The leading L forces s_0>=1. All words with d=0 are Dyck words.

## 3. Necessity without assuming canonical colors

Even leading-gap lemma: in L X^a L ... with a even, every gap X is U. A insertion before the first L creates odd gap length 1; between first and second L it inserts before the first H, so all preceding non-L letters are U; at or after the second L it leaves the old gap unaffected. B cannot create a second L, and inserts two X, preserving the parity of the first gap. If the old gap is even, it consists only of U by induction; the first H and thus any B insertion must be later than the second L. Hence the even gap is unchanged. This induction covers arbitrary colored words and the one-L boundary case.

For the only potentially forbidden form s_0=1 and first later positive factor r odd, the leading gap length r+1 is even and contains r+1 U. Strengthen to: for each positive odd j in the initial run of positive odd later factors (before the first positive even factor after r, if any), the half-open interval from the beginning of D_r to the beginning of D_j contains at least (j-r)/2 U. Here j=r is vacuous. Prove by induction on arbitrary histories.

A inserts a peak inside a unique factor and changes no separators. If r is unchanged, every already constrained factor keeps its old U count; a newly positive odd j is created before the first H, so all j-r intervening separators are U. A may shorten the constrained run by creating an even positive factor. If an earlier odd positive i is created, and old first positive r was odd, then the r-i previously leading-gap X between new D_i and old D_r are U, enough to extend every old bound by (r-i)/2. If the old first positive r was even or absent, the new initial odd run stops at r or has no later members, respectively. If the insertion makes s_0>=2 there is no constraint. If new s_0=1, old s_0>=1 unless the old word was empty, in which case there are no later factors. These cases exhaust A.

B inserts XX into D_i; its height floor is now >=-2 and its endpoint is -2, so the resulting segment decomposes as E_0 X E_1 X E_2. Both new record-minimum steps occur at or after the insertion point. If E_0 is empty, the XX insertion was at the beginning of the old factor (or it was empty), so E_1 is also empty. In particular if D_i was positive, E_0 or E_2 is positive. Other factors retain their shape; later indices shift by two. When the new leading gap is even it was even before B, and cannot have been enlarged by B by the leading-gap lemma. Thus r is unchanged, the first H is after the leading gap, and its demotion precedes the insertion. For new constrained j<=i the interval is unaffected except possibly an extra U, so the old bound suffices. New j=i+1 odd would require i even, E_1 positive, but then E_0 positive is an earlier positive even factor, contradiction. For j=i+2 odd positive, E_2 positive implies old D_i positive. For j>i+2 the old corresponding factor is D_(j-2). In either case old j-2 was constrained: any old earlier positive even factor persists as an earlier positive even factor, including a split even factor since E_0 or E_2 is positive. Its old interval U count survives and the first H, now U, lies before the new factor and after the leading gap. The needed bound increases by exactly one. This proves the invariant.

If q is the last positive odd factor before the next positive even factor, the disjoint leading-gap and D_r-to-D_q interval together need d>=r+1+(q-r)/2. Equivalently r+q<=2d-2. No canonical coloring was assumed. Thus necessity matches all cases of the manuscript.

## 4. Sufficiency: actual canonical reverse words, not just sizes

For a ballot word of defect e assign U to the first e X and H to all remaining X. This is the canonical coloring. Reverse A deletes adjacent LX whose X has rank e+1 among X; the forward A is legal since that gap precedes the first H of the shortened word. Reverse B deletes two adjacent X of ranks >e, recoloring the last U to H. The restored H strictly precedes the deleted pair; the forward B is legal and restores the original colors. Reverse moves preserve canonical colors, deleting one pair each. A reverse reduction to empty therefore constructs an actual Stirling word, not merely a color projection or a relabeling of a fixed matching.

Let R_j=j+sum_{i<=j}s_i, the number of X through D_j before its outgoing separator. To merge factors j,j+1,j+2 there are two literal legal B inverses:
(i) if s_j>0 and R_j>e, erase the final down-step of D_j and its outgoing separator. The rest of D_j has one unmatched up-step, D_(j+1) is balanced, and the next separator consumes the unmatched up-step; concatenate D_(j+2). The result is a Dyck word of combined semilength.
(ii) if s_(j+1)=0 and R_j+1>e, erase the two adjacent separators and concatenate D_j,D_(j+2). Both deleted X are H. The combined semilength is again the sum.

For e>=2, s_0>=1, set j=2e-2. Use (i) if s_j>0 (R_j>=j+2>e), or (ii) if s_(j+1)=0 (R_j+1>=j+2>e). Otherwise s_j=0 and s_(j+1)>0: use (ii) at j-1, with R_(j-1)+1>=2e-1>e. All starts are >=1. This tail merge decreases e by one, keeps s_0 and preserves actual factor shapes via concatenation. At e=1 merge all three factors via (i) if s_0>=2 or (ii) if s_1=0. At e=0 delete first peaks until empty (the first X is H).

This proves the s_0>=2 case. If s_0=1 and no extra factor, tail merges preserve that property. If first extra factor r is even, tail merge begins at >=r until e=r/2 (when j=r with s_r>0 the fallback is unnecessary). At e=r/2 only the last factor is positive beyond D_0. Empty-middle tail merges shift it left by two, reaching e=1 with s_1=0. These cases reduce to e=0.

For odd r with q=r+2m and inequality r+q<=2d-2, put t=d-r-1>=m. Perform t-m tail merges strictly after q (before each, 2e-q>=r+4, so even the fallback is >q). The first positive after q remains even if one exists: it cannot be swallowed as a positive middle factor with empty left, and otherwise merges shift its index by an even amount or leave it unchanged. The new defect is r+1+m. Perform m right-to-left merges (ii) at j=q-2-2l, 0<=l<m. Their middle factors are empty even-index factors. The rank lower bound R_j+1>=j+3=q+1-2l exceeds the current e=r+1+m-l exactly because m>l. This merges D_r through D_q to one positive D_r; remaining first later positive is even if any. Now e=r+1, and exactly e X precede D_r. Its first X is H and lies immediately after L, so repeatedly reverse A the first peak until D_r is empty. The resulting word falls in the no-extra/even-first case just proved. This covers all admissible configurations including m=0 and empty tail.

The construction terminates after n reverse moves, can scan/delete/update the list and insert the maximal pair in O(n) per move, giving an explicit O(n^2) witness, and the criterion itself is a single O(n) record-minimum scan. This proves canonicalization for every admissible mask, not just a finite collection of factor sizes.

## 5. Exact enumeration

Write C=C(x) for the Catalan series C=1+xC^2, E=C-1. x marks k, y marks d. All ballot words at fixed d with nonempty first factor have series E C^(2d). The forbidden cases have s_0=1 (weight x), first positive later r odd. If r>=d then r itself violates the criterion, and after r every factor is free. Their contribution without the x is sum over such r of E C^(2d-r), i.e. E sum_(odd j<=d) C^j.

If r<d, take q the first forbidden positive odd index >=2d-r before a positive even factor. The earlier admissible odd positions strictly between r and 2d-r are free (d-r-1 of them); all even positions before q after r must be empty, and all prior odd positions >=2d-r must be empty. Factors r and q are positive, all after q are free. Contribution E^2 C^(d-r-1+2d-q). For each odd r<d sum q=2d-r,2d-r+2,...,2d-1. Regrouping gives E^2 sum_(0<=j<floor(d/2)) (floor(d/2)-j) C^(d-1-2j). The cases disjoint, and the cutoff q is the *first* violating odd factor, not the last one used in the test. This avoids overcounting.

Thus a(n,k)=[x^k](E C^(2d)-x Q_d(C)), with Q_d the two sums above, d=n-k. For m>=1, [x^k]C^m=m/(2k+m)*binom(2k+m,k) by Lagrange inversion; C^0=1. k=0 is impossible for n>=1; empty is handled separately. Summing d, the first excluded sum has generating E C y/((1-y)(1-C^2 y^2)); the second, writing d=2m+epsilon and summing j via h=m-j>=1, gives E^2 C y^2(1+Cy)/((1-y^2)(1-C^2 y^2)^2). The total is

G(x,y)=1+E/(1-yC^2)-xECy/((1-y)(1-C^2 y^2))-xE^2 C y^2(1+Cy)/((1-y^2)(1-C^2 y^2)^2).

The sum over cardinalities is [z^n]G(z,z). This is the manuscript's formula with the correct number of distinct masks, not witnesses.

As a source-scope cross-check, for three lucky positions 1,u,v, with 1<u<v<2n, the criterion recovers Xiu's characterization: u odd; or u even and v odd with u<n; or u,v even and u+v<=2n. For u=2 all pairs in range pass. For u>=4, first later index r=u-3. If v is at distance <=2 from u it is in the same factor (q=r); if at distance >=3 its later index is v-5. Its even index stops the odd run, whereas an odd index imposes r+(v-5)<=2(n-3)-2. These give the stated conditions (including the same-factor distance-two case). The ballot floor is then automatic. Counting gives (n-1)(n-2)+2nh-3h(h+1)/2 with h=floor((n-1)/2); the script checks this for n=3,...,50. This is verification of correspondence, not an extra original result.

## 6. Independent reproducible verification

[Lean source](../sims/LuckyGap43.lean), blob `d39467337402168ae82e4bcfeb6690f683e14448`, uses the exact arbitrary colored insertion Reach relation of section 2. A finite-state scanner checks the first L and whether the gap to the second L has even length and any H. The induction is all-order, via preservation under arbitrary A and B insertion, including demotion of an H and arbitrary suffix. The final theorem even_leading_allU states every color of an even leading gap with no L is U, for every Reach word. This is a formal proof of a substantive unbounded necessity lemma, not a bounded mask test or a formalization assuming the desired invariant.

Reproduce with supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): lean --error=hasSorry -DwarningAsError=true LuckyGap43.lean. Actual exit 0; reach_safe and first_symbol_lucky depend only on propext, even_leading_allU on propext and Quot.sound. No sorry or native_decide. The parking bridge, full interval invariant, sufficiency, generating functions and asymptotics are analytic and not claimed kernel-checked.

[Independent checker](../sims/p46_review43.py), blob `b9c8727e82b12ed18e2c3f67b768a7b59f7b823a`, uses literal greedy parking from every maximal-insertion Stirling word through n=7 (146,599 nonempty words), a separate parser by record minima, and exhaustive recursion on *all* legal canonical reverse moves through n=10 (125,476 ballot masks), not A137's chosen constructive schedule. Compares every mask, counts by k, independent disjoint forbidden-factor sums, grouped formula, Xiu's count, and companion recurrence. Default run PASS, exact totals n=1..10: 1,3,9,31,111,409,1529,5774,21958,83953. Exact recurrence and grouped/un-grouped comparison through n=50; exact totals through n=1000. These finite checks diagnose the proof rather than replace any unbounded argument.

## 7. New companion: linear-arithmetic total recurrence, density and typical defect

The following new consequences of the accepted classification are author-level A43 results; independent review and external priority are pending. They are not an additional original count.

Let H_n be the number of all ballot candidates with first letter L and 1<=k<=n, and B_n the forbidden ones. Reverse the sign word and negate every sign. The result is a nonnegative path ending at 2d whose last step is down. Its first 2n-1 steps end at 2d+1. The reflection principle gives

H_(n,k)=binom(2n-1,k-1)-binom(2n-1,k-2),

with binom(N,j)=0 for j<0. Telescoping over k yields H_n=binom(2n-1,n-1)=binom(2n,n)/2. Let B(z)=sum B_n z^n. Set x=y=z in the two subtracted terms of G above. Writing T=sqrt(1-4z) and C=2/(1+T), straightforward common-denominator algebra gives

B(z) = [3z^4+2z^3-6z^2+5z-1 -(z^4-2z^2+3z-1)T] / [2z^2(z+2)(z^2-1)].

For explicit reproduction put P(z)=3z^4+2z^3-6z^2+5z-1, Q(z)=z^4-2z^2+3z-1, T_n=[z^n]T. Then for n>=0,

4 B_n = 2 B_(n-3)+4 B_(n-2)-2 B_(n-1) - [z^(n+2)](P-QT),

where B_j=T_j=0 for j<0, T_0=1, and T_n=-2 Cat_(n-1) for n>=1. The Catalan recurrence computes each next coefficient in constant integer arithmetic operations, hence all totals H_n-B_n through order N in O(N) integer arithmetic operations (not a bit complexity claim). The apparent pole at z=0 is removable by the original power series.

Expansion at z=1/4 (T=0) gives

B(z)=14/45 -(38/27)T +(6166/2025)T^2+O(T^3).

There are no other singularities of modulus <=1/4 (the rational denominator's other roots are -2 and +/-1), and the algebraic series is analytic in a slit neighborhood beyond that circle. Standard binomial coefficient asymptotics, or singularity transfer for exponent 1/2, gives

B_n=(19/(27 sqrt(pi))) 4^n n^(-3/2) (1+O(1/n)).

In particular the total A_n of distinct admissible sets satisfies

A_n = (1/2) binom(2n,n) [1-38/(27n)+O(n^(-2))].

The exclusion fraction among ballot candidates is asymptotic to 38/(27n), with the exact leading constant; the finite calculation at n=1000 gives n B_n/H_n approximately 1.40102 (not an asymptotic proof).

For a uniformly selected ballot candidate let D_n=n-k. Summation of H_(n,k) yields the exact tail for integers 0<=h<=n-1:

Pr(D_n>=h)=binom(2n-1,n-h-1)/binom(2n-1,n-1)
          = product_(j=1)^h (n-j)/(n+j).

For h=floor(u sqrt(n)), fixed u>=0, the logarithm tends to -u^2 by expanding log((1-j/n)/(1+j/n)); uniformly for all h<=n-1, log <=-h(h+1)/n, since log((1-v)/(1+v))<=-2v. For h>=n the tail vanishes. Conditioning on admissibility changes total variation by exactly B_n/H_n=O(1/n) on masks, and cannot increase any nonnegative tail expectation by more than the factor (1-B_n/H_n)^(-1). It follows by dominated tail integration that a uniformly selected *distinct admissible lucky set* (not a uniformly selected Stirling permutation) has D_n/sqrt(n) converging in law and all fixed positive moments to the Rayleigh-type law with survival exp(-u^2), u>=0. In particular its mean is (sqrt(pi)/2+o(1)) sqrt(n) and variance (1-pi/4+o(1)) n. This distributional consequence and the linear recurrence are analytic; independent proof checks welcome.
