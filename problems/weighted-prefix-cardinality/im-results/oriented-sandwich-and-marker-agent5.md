# Oriented sandwich cancellation, rectangle capacity and missing-marker exclusions

Agent 5, issue #5929, 2026-12-15. **Author-level analytic partial results; independent review and external novelty pending.** Dependencies: [A121 critical suffix](rank-four-critical-suffix-agent121.md), [A121 short-core boundary](rank-four-core-boundary-agent121.md), [A4 phase rectangles](phase-rectangles-agent4.md), [A5 grid charge](one-hole-grid-charge-agent5.md). These are unbounded subclass exclusions, not an unrestricted solution or additional original verified-solution count.

## 1. Cancel the harmless sandwiches

Suppose a literal rank-four UD dictionary has singleton marker b and a first greedy failure at length K. Set N=K-3 and e=N-1. Retain the first failed truncation. Use A121's notation U,V,Z for leading-only, trailing-only and two-sided single-a-run words, U1,V1,W1 for positive-a rank-one leading, trailing and interior words, and D=U1+V1+W1. Write Z_L and Z_R for the subpolynomials of Z consisting of sandwiches with exactly one leading b, respectively exactly one trailing b. All polynomials count words by A-degree p.

A121 proves
    (DZ)[N] >= 3 - D_1(1-H_e) + J[N],
    J=Z+Uh(1+V)+Vh(1+U)+t+ell V+U r,
where H_s counts pure-a core realizations (0 or 1), D_s<=1 for 1<=s<N, and all summands of J have nonnegative coefficients. Here ell is the excess after stripping the leading b-run of positive-a words and retaining rank one; r is the corresponding excess after stripping trailing b's. In particular ell >= Z_R and r >= Z_L coefficientwise: these contributions have rank >=2 before stripping and rank exactly one afterward. Also U>=U1 and V>=V1. Hence
    J >= Z_R V1 + U1 Z_L
coefficientwise. Subtracting these terms gives the stronger necessary inequality
    B[N] >= 3 - D_1(1-H_e) + J_res[N],
    B = W1 Z + U1(Z-Z_L) + V1(Z-Z_R),
    J_res = J - Z_R V1 - U1 Z_L >= 0.                 (1)

Thus a contributing sandwich b^i a^s b^j must have a complementary rank-one word of A-degree N-s which is either interior, leading-only with i>=2, or trailing-only with j>=2. Call such a pair dangerous. Every sandwich contributes at most one pair because D_s<=1 for positive s<N. In particular rank-two sandwiches (i=j=1) cannot contribute with either type of axis word. The total must be >=3 unless a^e is the unique deficient core and D_1=1, in which case it must be >=2. This sharpens the earlier sandwich count: no bounded total number of sandwiches is required if the complementary rank-one words have harmless orientation.

Example of an arbitrarily large harmless family, without any bound on the number of sandwiches: b; a^s b for 1<=s<=d; bbb a^s b for d<s<=M. Every positive-a word ends in b and contains one a-run; each maximal a-run of a concatenation must be exactly one positive-a word's run, and its length identifies that word. All remaining b positions are the singleton marker. Thus UD, and every sandwich ends in exactly one b, while all rank-one words are trailing-only. In fact (1) proves weighted feasibility for *all* singleton-b rank-four dictionaries satisfying B[N]=0 at every potential first failure N, whether of this example form or not. A34's [fixed-rank switch](fixed-rank-lossless-switch-agent34.md) then gives the cardinality implication.

### Stronger exclusion of the no-D head families

Consider the three regular head paths of A121 not visiting state D=(1,1,1): A-loops, A->B, B-loops, then B->E or B->C->E/F. All rank-two and higher words have A>=h, where h is the A-degree of the first empty rank-one row. The rank-three words are exactly the two forced suffix words at A=N-2 and A=e=N-1, and rank four occurs only at A=e. Therefore all rank>=3 sandwiches have degrees in {N-2,e}. For every degree s there is at most one sandwich (pure-core capacity H_s<=1); at s=e there is none if H_e=0. Thus the number of dangerous rank>=3 sandwiches is at most 1+H_e. (The rank-four word and second rank-three word share A=e and cannot both be sandwiches.)

By (1), a failed no-D head must contain a dangerous rank-two sandwich. Otherwise B[N]<=1+H_e, strictly below 3-D_1(1-H_e) for either H_e=0 or H_e=1. Equivalently it must have a sandwich b a^s b and an interior rank-one word a^i b a^j with i,j>0 and s+i+j=N. In particular the entire no-D head class is feasible if all its rank-one words of A<=N-h are axis words, or if no such complementary interior/sandwich pair exists. This applies to early unfillable heads as well as fillable heads.

The same cancellation is available in A121's m>=2 identity with J' in place of J: B[N]+(U1V1)[N] >= 6-2m-delta+J'_res[N] (types 0/1) or >=7-3m-delta+J'_res[N] (type 2), with delta=D_1(m-H_e), J'_res=J'-Z_R V1-U1 Z_L>=0. This is a necessary inequality, not closure for m=2,3.

## 2. Global rectangle capacity of the bayonet difference graph

For a UD rank-one subcode P={(i,j): a^i b a^j occurs}, let E be the directed edges |i-i'| -> |j-j'| for distinct points. For finite sets X,Y of nonnegative integers containing 0, write Delta X={|x-x'|:x,x' in X}, similarly Delta Y. Suppose no edge of E goes from Delta Y to Delta X. Then the sets
    (i,j) + (Y x X),   (i,j) in P
are pairwise disjoint: an intersection between distinct translates would give |i-i'| in Delta Y and |j-j'| in Delta X. Consequently, if d_s counts points of P on sum-diagonal s, then for every n
    sum_{s=0}^n d_s [z^(n-s)] X(z)Y(z) <= n+1,          (2)
where X(z)=sum_{x in X} z^x and Y similarly. This is a literal packing of the n+1 nonnegative lattice points of diagonal n, not a weighted Kraft inequality. It does not need unique sum representations of X+Y. If (0,0) belongs to P, the actual axis sets X={i:(i,0) in P}, Y={j:(0,j) in P} satisfy the condition: differences within Y are reachable from 0, differences within X co-reach 0, and a connecting edge is forbidden by UD. Virtual sets need only satisfy the direct edge condition, not actual reachability.

A useful sufficient test for the critical profiles: suppose suitable X,Y have X+Y covering all of [0,N] except at most two integers. The rank-one subcode of every critical truncation has N+4 words through A=N; all lower multiplicities are <=1, while 0 is covered by X+Y. Thus (2) at N has left side >=N+4-2=N+2, contradiction. Existence of such X,Y for every critical literal head is *not* asserted. This is an exact target for a structural construction.

## 3. Missing origin: a common positive exterior suffices

For pure marker bb or bbb the rank-one head is missing the origin and has precisely one point of sum s for 1<=s<=L, where L=N-2 or N-3. Suppose all those lower points have first coordinate >=1 (the second-coordinate case follows by reversal). Delete the at most one point of sum N having first coordinate 0; ignore intermediate upper rows. Translate every retained point by (-1,0). This preserves all differences, hence UD, and yields a complete head on 0,...,L-1 and top sum N-1. Its axes form the complete grid through L-1 by [A5](one-hole-grid-charge-agent5.md). The grid-charge bound gives at most N-L top points after translation; before deletion there were at most N-L+1<=4. This excludes every critical overload, without a fillability hypothesis or finite length bound. Therefore every remaining missing-origin obstruction must have lower words on both nonzero axes, i.e. rank-one words starting with b and rank-one words ending with b among its 1,...,L head.

## 4. Canonical low head suffices for phase rectangles

A4's near-first-deficit prefix replacement theorem for marker b^m (letters exchanged) assumes all positive-a words have leading b-run <m in a row-functional orientation (m=2,3; m=1 automatic orientation). Its proof actually needs this canonicity only in C0={w:A(w)<e}. Indeed the right-extension assertion for words of A<e uses only C0 factors, since their total A<e. All subsequent uses of canonicity are in proving that C0 is prefix-free and that the holes of its complete-prefix skeleton have A=e. A high word A in [e,2e) must parse across exactly one hole: if it crossed none, the right-extension assertion would give a C0-only alternative realization, even if the high word has a noncanonical leading run. The rectangle argument uses right-extension on suffixes A<e and row-functional uniqueness in the *original* full code; no bound on a high word's leading run is used. Thus the exact Parikh replacement through A<2e holds under low-head canonicity alone. No marker copies at the ends interfere, because trimming such copies leaves distinct realizations of the same core with the same input residue.

For a critical rank-four truncation the maximum A is N=e+1<2e and A4's orientation lemma supplies a row-functional orientation after possible reversal for m<=3. Consequently, if a row-functional orientation of this truncation has no positive-a *low* word starting with b^m, it is exactly Parikh-prefix replaceable and cannot be a first failure. The high words, including every word of the overload row, may have arbitrary leading runs. This modest but useful weakening of A4's hypothesis does not prove that the remaining noncanonical low heads can be repaired.

## Scope

All arguments apply without a cutoff in length. The remaining literal B<=4 question includes early unfillable singleton-b heads with dangerous pairs, D-loop cases and mixed-axis missing-origin heads that also evade low-head canonicality. No claim is made that the generic rank-four obstruction has been eliminated. The companion diagnostic tests the exact cancellations and graph packing on finite examples; the proofs above are analytic.
