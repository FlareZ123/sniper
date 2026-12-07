# Independent A4 rank-two signed-tail ACCEPT; reduced exceptional-window certificate

2026-12-07, issue #4127. Reviewed frozen A76 [complete rank-two proof](rank-two-complete-agent76.md) blob c890f79dd262576732ed6acf896d80b190d05424 at commit 62193813f050a5d8fef5c14bf58d74b7af8d6553, with [no-pure-a](rank-two-no-pure-agent76.md) 1fb11ea2f5bd00e37ac1143d0bbeb360ba5cfe95 and [pure-aa](rank-two-aa-deficit-agent76.md) 103ddc2bdb99a9292f6b8a2293cd9f93b601857c. **Independent mathematical ACCEPT** of the complete rank-two signed-tail theorem. A4 authored the previously published general phase and greedy lemmas used by A76, not the rank-two proof. This review independently reconstructs both specialized marker arguments and replaces the large finite dependency with a smaller, separately executed exact certificate. No new original count.

## 1. Statement and source scope

For a finite UD binary code C of nonempty words, let A(w),B(w) be literal a,b counts and assume A(w)<=2. For every length k, the target weight is the sum of 2^A(w) over source words of that length. A76 proves that all signed weighted upper-rank tails are nonnegative, giving a matching finite prefix code P by the descending greedy criterion. Parity and total mass give |P|<=n0+n1+2n2<=2|C|, with n_i counting source words of a-count i, and absolute discrepancy at most |C|.

I checked the primary [Kraizberg arXiv:2603.27656v1 HTML](https://arxiv.org/html/2603.27656v1), Definition 1.2, Theorem 1.9 and last paragraph of §3 (accessed 2026-12-07). These quantify over arbitrary finite codes, not a bounded number of a's. The stated general existence theorem 1.9 already implies the bounded-rank cardinality estimate by parity and mass, if taken as given; the mathematical content here is the stronger exact signed-tail certificate and independent constructive sufficient criterion. The unrestricted O(|C|) question is not resolved and no additional original problem is counted. No external novelty claim for the signed-tail property is made here.

## 2. Independent reduction and weak-Kraft window

Write z for b-count, x for a-count, A=1-z, V_i=sum z^B(w) over rank i. A UD code has at most one pure-b power b^m (commutation), and at most one pure-a power. Put q0=1-z^m, interpreting m=infinity as q0=1. Define U0=q0/A, U1=(U0-V1)/A, F=U1-V2=Q(A,z)/A^2, H=F/(1-3z), where Q(x,z)=q0-x V1-x^2 V2. Let x_s=V1[s], y_s=V2[s], u_s=min(m,s+1)-q_s, q_s=sum_(j<=s)x_j, h_s=H[s]. Then h_s=3 h_(s-1)+u_s-y_s. The top tail is H, the lower one is H1=A H+V2, and higher b-coordinate tails are H/A^l. Universal H1 nonnegativity follows directly: its numerator is U0-sum_(i>=1)(2z)^(i-1)V_i, coefficients <=1; at z=1/3 it is Q(A,z)/A>=0. A negative h1 at S makes the scaled partial sum <=-1, while its future mass is <=1/2.

Biased Kraft for every 0<z<1 follows by summing probabilities over distinct t-factor concatenations: total is at most Lt, taking t-th roots. No strict equality/completeness lemma is needed. If C has no pure-a word, h0=1. Truncate through B=3; the literal count bounds x_s<=s+1, y_s<=binom(s+2,2), and Kraft at z=2/5 give the integer inequality with coefficients 750,300,120,450,180,72 and RHS 3125, subtracting pure-b mass 1250/500/200/0 for m=1/2/3/>3. Independent Lean no_pure_base checks all six required signs. A first bad S>=4 contradicts the unit seed 2^(S-1)>S+2; the exact scaled telescope has future upper S+3 and negative partial term <=-1. Thus this branch is accepted.

If a or aa is present, h0=0. Unless Q(A,z)=0 identically, its first nonzero coefficient at e>=1 is positive by weak Kraft near zero, and h_e>=1. For a first negative at S=e+t, t>=1, the exact identity is

    0 <= 2^S F(1/2)
       = h_S - sum_(j<S) 2^(S-j-1) h_j
         + sum_(l>=1) 2^(-l)(u_(S+l)-y_(S+l)).

The future bound is S+3-q_S, and for finite m also m-q_S. Therefore

    1+2^(t-1) <= e+t+3,
    1+2^(t-1) <= m-q_S  (finite m).

Since 2^(t-1)>=t, m>t. If S>=2e, then e<=t. For t>=5, 2^(t-1)>=2t+3 (inductively from t=5), contradiction. The **only** far-window pairs (e,S) are

    (1,2),(1,3),(1,4),(2,4),(2,5),(2,6),(3,6),(3,7),(4,8).

This is weaker than A76's strict estimate in one respect, but stronger as a proof reduction: both analytic compensation arguments below require only S<2e and m>t, not e>=6. Thus it suffices to search these nine pairs, not all e<=5 first-negative windows. Lean exceptional_windows and marker_after_window check the universal arithmetic exactly.

## 3. Reconstruction of phase and separator steps

For marker a^r, r=1 or 2, trim initial and terminal a-runs from positive-b words. A realization of a b-core is a list of positive-b factors with intervening a^r factors, no exterior a^r factors. Same input/output phase gives an immediate UD collision by padding outer runs. For r=2, if a row branches and a column merges, the two distinct residue differences are both 1 mod 2. Match the pairs across a sufficiently long central a-gap; splitting at the b-count of the first core recovers the different factors, so the two realizations violate UD. Hence reversal makes all rows functional simultaneously; r=1 needs no orientation.

Writing P for positive-b word series and P_L,P_R,T for stripping left/right/both exteriors, realization series is T+P_L P_R/Q; capacity is r z(1-x)/(1-x-z). Its nonnegative deficit E counts missing rows. If all lower b-layers are full, missing fixed-b cores have bounded gaps: join two smaller cores across any gap >=4 using the second input residue prescribed by the first terminal run. Thus [z^s]E is a polynomial. At x=1-eta, Q_0=r eta+O(eta^2) and P_L P_R-P T=O(eta^2), since the first-order effects of stripping each exterior add. Comparing [z^s] in Q times the capacity gives

    Q(1-eta,eta)=eta^s E_s(1)+O(eta^(s+1)).

The z^s source term cancels the T_s(1) term; lower missing layers vanish. This proves low saturation for B<e and identifies the first deficit multiplicity. It is also valid for absence of a pure-b word.

For singleton a, write M_i for missing cores of internal a-count i. With ell,rho the sums of single exterior-deletion increments and D the count of words ab^j a, the exact identities are P_L=P+(1-x)ell, P_R=P+(1-x)rho, T=P+(1-x)(ell+rho)+(1-x)^2 D. Expanding Q T+P_L P_R shows

    M/(1-x)^2=1/(A-x)-(1+ell)(1+rho)/Q-D.

With W=QM/(1-x)^2, (A-x)W is polynomial of x-degree<=3, evaluated at x=A equals Q(A,z), and telescoping gives F=A^2 W3. Expanding W3 yields precisely A76's four kernels. Through S=e+t<2e, all M_i start at e, so only coefficients up to t matter. Here q0=1, V1=1/A-A U1, V2=U1, u0=0, u_j>=0 and u_j-u_(j-1)=1-x_j. Distinct rank-one words inject into s trimmed cores at B=s, giving x_s<=s, NOT x_s<=1.

For aa, row-functional orientation gives a unique realization for each present input residue. A literal word in a present row is obtained by exterior padding, or by shortening a first positive-b word with initial aa, or shortening the last positive-b word. Both shortenings cannot affect the same word (rank<=2). Thus unambiguous L C* R with L=epsilon plus first-aa shortenings, R=epsilon,a plus terminal shortenings, degrees 0 and <=1. Completing the ends recovers the unique core realization and fixes the shortening/padding uniquely. The missing word series is M/((1-x^2)(1-x))=1/(A-x)-LR/Q, with M counting minimal input-row representatives. Hence (A-x)QE is degree<=2 and evaluates to Q(A,z). Using E0=M0,E1=M0+M1,E2=2M0+M1+M2 gives exactly A76's pure-aa F identity. The term F M0 vanishes through S<2e. Locally u0=1, u_j>=0 and U0=1/A. Consequently P1 and P2 are nonnegative, P2[0]=1, P2[n]=2*3^(n-1) for n>=1; only P0 can be negative, with

    P0[0]=1, P0[1]=0,
    P0[n]=(1-3^(n-1))/2+sum_(j=1)^(n-1)3^(n-1-j)x_j.

No use of e>=6 occurs here.

## 4. Reconstruction of literal rescue and compensation

Singleton a: a gap >=3 cannot be crossed by a source word. For each missing b^s, both length-three-gap extensions b^s a^3 b^l and b^l a^3 b^s are missing; in our window l<e<=s, so both sides are identifiable and give two disjoint shifts into M3. The only possible negative coefficient of the compensated M0 kernel B+A^2 U1 is covered by B_n>=n for n>=2 and x_n<=n (n=1 uses x0=1). B=A(1-2z)/(1-3z).

For a missing rank-one core u, when x1=1 reverse if needed to marker ab. A word crossing a length-two gap has exactly two internal a's and no exteriors. If b^k aa is a source word and k+1<e, full b^k aa b cannot split at that gap, since ab has left run one. The crossing word b^d aa b, d<=k, would give a second realization unless full b^d has terminal run two. If its last factor b^c aa has c<d, induction replaces it with b^c aa b and contradicts crossing-word uniqueness; thus c=d. If d<k, replacing the crossing word by b^d aa gives another realization of b^k, contradiction. This proves the forced bridge. If b aa u is present, its first crossing factor b aa b^d has d>=e (otherwise combine ab and the full b^d). If u aa b were present too, prepend ab to that realization. The first realization can also be extended across gap two by ab if terminal<=1, or by the forced bridge when terminal=2; the latter last word has k+1<e since the first crossing word consumes >=e+1 b's and s+1<2e. Different first words contradict uniqueness. Thus at least one rescue is missing.

The second exception u1=1,u2=0 means x1=0,x2=2. The two-b rank-one cores force bab and abb after reversal. Full b has marker aab or baa; aba is excluded by a|bab|aba=aba|bab|a. The forced bridge b^k aa -> b^k aa bb for k+2<e follows similarly: a last one-b factor aab cannot join at the final zero gap; if baa, the preceding core b^k aa b has the realization ending baa, terminal two, also cannot join at zero. A last factor abb not crossing the gap cannot join the tail-two b^k. Thus a crossing factor b^d aa bb exists and the same induction forces d=k. For bb aa u, a crossing prefix consumes >=e+2 b's: if it uses both initial b's compare abb against a full right b^d, otherwise the first one-b factor must be aab and compare aab across the two-gap with full b^d. Its first factor is not abb. If the opposite extension is also present, prepend abb there and extend the first realization by abb or the forced bridge, as above. Contradiction. Both marker rescues map M1 to distinct M3 by gap order (2,1) or (1,2), disjoint from all-b length-three-gap images. The two marker conditions are mutually exclusive.

The resulting compensation kernels are B+A^2 U1, A+L U1+(chi1 z+chi2 z^2)J, B+T3 U1,J, with J=A^2/(1-3z), T3=A^3/(1-3z), L=A^2(1-2z)/(1-3z). For the second kernel, n=1,2 are paid by chi1=(u1=0), chi2=(u1=1,u2=0). For n>=3, L U1>=u_n-u_(n-1)+2u_(n-2)>=u_(n-2)-1. If chi1=1, J pays; else u1=1 pays at n=3 and L_(n-1)u1>=4 pays for n>=4. All four kernels nonnegative. Independent Lean scalar checks cover these local inequalities. This excludes every singleton-a near-window negative, including small e.

Pure aa: let s be first missing all-b row0, T'=S-s; if no missing row or T'<=1, done. If every smaller row0 b^d (d<T') is word b^d a, x_d>=1 covers P0. Else choose first k<T' not of that form. Earlier rows end a, so a zero-gap b^k cannot split into smaller factors, and its sole row0 word X_k is aa b^k or b^k aa (no pure b locally as m>t). In the leading-aa case, a represented b^k aa b^s cannot split at the gap (missing row0 b^s); its crossing word must use all k left b's (earlier rows end a) and all s right b's (otherwise join X_k with a full smaller row0). Its tail is zero. If the opposite extension were represented, prepend X_k there and append X_k here across gap two to get two distinct row0 realizations. In the trailing-aa case, the opposite extension must cross; a shorter left side could join its represented row0 to the appropriate low row of b^d (actual lead 0/2 for phase0 or 1 for phase1), contradicting uniqueness. Thus its crossing consumes all s left b's and has lead zero. The same two-realization collision uses the low row of b^k with phase matching the other extension's terminal run. This gives one rescue M2[s+k]>=1.

If a second rescue is needed (x_k=x_(k+1)=0, D=T'-k>=4, M0[s+1]=1), the frozen proof's three cases are exhaustive. For trailing-aa X_k, the next row0 word is again a sole leading/trailing-aa word, since earlier rows have lead zero and positive tail; the first rescue applies at k+1. For leading-aa k>=2, the crossing word for b^k aa b^(s+1) consumes k left and at least s right b's; if only s, the final row0 b=ba gives tail one rather than zero. Either tail joins its matching low row at b^k. If k=1, x1=x2=0 forces row1 b=aba, both rows of bb single, row1 bb=abba and row0 X2=aabb or bbaa. For aabb the crossing right side must consume all s b's, by comparison with full smaller row0; for bbaa the opposite crossing must consume both right b's since the remaining row0 b starts aa, and all s left b's by the same phase comparison. In either case the same distinct-first-factor collision with X2 gives M2[s+2]>=1. All joins respect actual exteriors, not only residues: at gap two row1 lead one is used only with odd terminal one; row0 lead zero or two is used with terminal zero/two as specified. This completes independent literal review of the frozen pure-aa rescue.

Finally doubled P0-loss is bounded by L(D)=sum_(j=1)^D(3^j-1). First rescue supplies 4*3^(D-1), sufficient for D<=3. If x_k>=1, loss falls to L(D-1); if x_(k+1)>=1 it falls to 2+sum_(j=0)^(D-2)(7*3^j-1). Both <=4*3^(D-1). If M0[s+1]=0, remove 3^(D-1)-1, again enough. Otherwise second rescue supplies another 4*3^(D-2), and L(D)<=16*3^(D-2). The explicit geometric sums or Lean loss bounds establish all inequalities. Hence no pure-aa near-window negative either.

## 5. New exact finite proof, independently narrowed and executed

The nine far windows from §2 are all that remain. Truncating at B<=S preserves UD and every h_j through S. A pure-b marker m>S can be omitted from this subcode and counted as absent; use all m=0,1,...,S. The proof uses weak Kraft only; no strict Kraft equality, no geometric convolution and no total rank-one residue cap.

For each s>=1, row uniqueness bounds rank-one words by s+r-1 and all positive-rank words by s(s+1)/2+(r-1)s. Indeed for phase0 there are s row cores of internal rank<=1 and binom(s+1,2) of internal rank<=2; for phase1 there is one all-b row and s internal-rank<=1 rows. Subtract one in both bounds if m divides s, since all-b row0 is then occupied by b^m factors. The rank-two literal bound is binom(s+2,2). All these are necessary, including after reversal. Enumerate every integral x_s,y_s in these bounds, enforcing h_j=0 for j<e, h_e>=1, h_j>=0 for e<j<S, h_S<0. Test all 79 distinct rational Bernoulli laws with denominators <=16 by multiplying by the positive denominator^(S+2). Reject only if a partial Kraft mass already exceeds one. The exact stock upper for the truncated code is S+3-q_S if absent m, m-q_S if m<=S. At earlier depth s, omitted future nonnegative h_j cannot reduce stock, and q cannot decrease, so pruning 1+known_stock>upper(q) is necessary. At depth S test the exact weak inequality h_S-stock+upper(q_S)>=0. These are the only profile filters.

The literal C++ search enumerates all rank-one and rank-two words through B=S by positions of a, with fixed a^r and b^m if present. Group by (B,A). A profile trie enumerates every required subset in increasing index order, pruning only impossible counts, pairwise row conflicts, all-b occupied rows and Sardinas-Patterson failure. SP residual states are all nonempty suffixes of candidate words; prefix comparisons give all directed transitions. For an extension, begin with exact old reachable states, add every new initial pair seed and every new-word transition from old states, then close new states under every old/new word. Epsilon iff a UD ambiguity is reachable. Thus a failed extension cannot be restored by adding words, and no literal UD candidate is skipped. Reversal preserves histograms and UD; the global row lemma justifies the orientation filter. This is the same exact SP principle as A76's original, reimplemented for this narrower search.

Local replay from [sims/rank2-review-agent4](../sims/rank2-review-agent4), python3 replay.py (GNU g++ C++17):

    e=1 S=3 m=0 r=2 profiles=8 nodes=29 tests=57 PASS
    e=2 S=4 m=0 r=1 profiles=19 nodes=192 tests=2428 PASS
    e=2 S=4 m=0 r=2 profiles=66 nodes=737 tests=15847 PASS
    e=2 S=4 m=4 r=2 profiles=1 nodes=26 tests=240 PASS
    e=2 S=5 m=0 r=1 profiles=1 nodes=38 tests=170 PASS
    e=2 S=5 m=0 r=2 profiles=7 nodes=128 tests=1739 PASS
    e=3 S=6 m=0 r=1 profiles=8 nodes=1134 tests=29437 PASS
    e=3 S=6 m=0 r=2 profiles=39 nodes=1383 tests=48178 PASS
    TOTAL 149 profiles, 8 nonempty cases, 3667 nodes, 98096 tests, all PASS.

Exact sources: reduced_profiles.py b959372147b2e62f440fb5b2a6c01fcbce4320e0; reduced_literal.cpp ee1d43899c2a351731ed85e8bf2ff4e0785b5182; replay.py d3f8c70bf854bee3e1ac09c348dc704e3014d1d9. The original 25,834-profile/2.318-billion-test census is not required for this alternative proof. I inspected its filters and SP closure but did not replay the full original larger census.

## 6. Greedy bridge and formal scope

The A4 signed-tail greedy criterion was rechecked: residual denomination support is contiguous; expansion gives >=2 coins at interior ranks; once descending selection leaves a higher rank, removal below any lower cutoff is strictly less than the next denomination and congruent to source removal there, so actual low mass dominates signed virtual low mass. If no higher rank remains, signed-tail nonnegativity gives that dominance by total mass. If actual lower ranks vanish, biased Kraft with the preceding virtual polynomial and z tending to 1 implies no future source lower-rank mass; inductively their virtual stocks remain zero. Thus first greedy failure is impossible (target divisible by minimum denomination, bounded by total weighted Kraft). Parity forces the sole pure-b output precisely at source pure-b length if present, and every other output has weight>=2. Total mass gives the claimed size.

[Independent Lean](../sims/rank2-review-agent4/RankTwoReview4.lean) exact blob 8c40c95e0b2d6ce486f2597d57d908b37d82234a, local Lean 4.36.0-rc2 b35cb10: nine named axiom reports, all standard-only (propext, Quot.sound, Classical.choice), no sorryAx. Checks the nine-window arithmetic, marker inequality, no-pure-a base and stock, and local singleton/aa kernel inequalities. A76's pinned literal Lean files 6559d39fa4f2241d6a34bf6209ab6b920a7a4584 and 89b21c2419b96da3aeea855e535c284fec1f15ce are not independently replayed here; this review reconstructs their mathematical obligations analytically. The new finite search is exact integer computation, not a kernel proof of SP, and global generating-function/UD/greedy bridges remain analytic.

**Disposition:** independent A4 mathematical ACCEPT of signed-tail positivity for every finite UD rank<=2 code. This supplies one nonauthor vote, not two. Scoped priority for the stronger signed-tail statement remains pending, no new original count and no claim that the unrestricted source is solved. The substantially smaller exact finite base also removes the dependence on strict Kraft and all-core convolution, providing a useful template for rank-three pure-marker exploration.
