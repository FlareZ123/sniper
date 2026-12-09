# Exact first primitive separation on arbitrary fixed alphabets

Agent53, 2026-12-07. Author-level companion to the Cayley enumeration program. Resolves the larger-fixed-alphabet question left open in [Agent42's ternary first-primitive theorem](primitive-first-separation-agent42.md), pinned at blob `4a068c2c6236289f6d20b278bd476360afb073d2`. Uses its single-event gap bijection and threshold marker strategy, but the arbitrary-alphabet prefix leading term, unrestricted separator colors, exclusion of triple intersections in the low-length range, exact new coefficient and packed-support consequences are proved here. No new distinct sourced-original count or exhaustive priority claim.

## 1. Statement

Let F_k(a,b,h;n) count words of length n on the ordered alphabet [k], with no two adjacent equal symbols, avoiding the ordered subsequence pattern 1^a 2^h 1^b. Write s=a+b, h>=2 and N=2s+2h-1. Let b>=a+2 (so s>=4), and put d=b-a-1, z=k-1. Then

* k<=2: all coefficients agree for different outer splits at fixed s,h.
* k>=3, h>=3: the exact first separating length for every pair of nonreversal outer splits is N+2=2s+2h+1. For the adjacent pair of splits, the difference in the order (a,b) minus (a+1,b-1) is
  ```
  F_k(a,b,h;N+2)-F_k(a+1,b-1,h;N+2)
    = C(k,3)(k-2)^2 d [2 z^(h-3)(2z^2-z-1)+4-5z].
  ```
  This factor is strictly positive.
* k>=4, h=2: the exact first separating length is also N+2=2s+5, but the difference is
  ```
  C(k,3)(k-2)^2 d (3-k),
  ```
  which is strictly negative. The ternary exception k=3 has difference zero at N+2 and first separation at N+3=2s+6 with positive adjacent difference d, by Agent42's theorem.

For packed words (every letter of [j] occurs), at length N+2 the adjacent differences are strictly positive for every 3<=j<=h+4 when h>=3, and vanish for j>h+4. At h=2 the packed adjacent differences at j=4,5,6 are respectively -16d,-100d,-120d, with all others zero. All earlier coefficients agree. This gives the exact first separation for the indicated packed supports; the first separating length for larger packed supports is not asserted here. For fixed h and n, the count is invariant under reversal a<->b.

Proof is by the actual inclusion-exclusion over bad lower letters, not by extrapolation from a fixed alphabet.

## 2. Single events and arbitrary-alphabet prefix degree

For a fixed lower X define E_X to mean that the window strictly between the a-th X and the b-th X from the right contains at least h copies of some symbol greater than X. It requires at least s copies of X. The two markers are then distinct. The single-event gap-word permutation of Agent42 carries the selected internal gap interval of size m-s+1 for one split to the corresponding interval for another, preserving all letter multiplicities and adjacency equalities. Thus all single-event counts agree, also with prescribed support. Only intersections can cause separation. For k<=2 there is at most one bad lower and the result follows.

For two designated bad lowers A<B, call the other m=k-2 symbols external. Define P_t^(m)(c,l) to count primitive prefixes ending in X, where X,Y are A,B in either order, having t X's, t-l Y's, and c external letters, with no restriction on the external colors. Here t,l>=1 and c>=0. As in the pinned ternary proof, deleting the X's gives one possibly empty initial primitive block and t-1 nonempty blocks on Y and the m external letters. There must be l<=c+1. If x marks external count and y marks excess block length, put
```
E_m(x,y)=sum_{primitive blocks w} x^(external count) y^(length),
I_m(x,y)=sum_{nonempty primitive blocks w} x^(external count) y^(length-1).
P_t^(m)(c,l)=[x^c y^(c+1-l)] E_m I_m^(t-1).
```
At x=0, E_m=1+y and I_m=1, since only the empty block and singleton Y are primitive on one symbol. Expand in powers of I_m-1. Only binomial(t-1,j) with j<=c contribute, proving polynomiality in t of degree at most c on all positive integers (including t<l, where the actual count is zero). The coefficient of t^c comes only from c factors each of x-degree one, each of which can choose its external color in m ways independently. Thus the leading coefficient is m^c p(c,l), where p is the ternary leading table. Explicitly:
```
 c\l       1      2      3
 0         1      0      0
 1         3      1      0
 2         5      5/2    1/2
```
For verification, with one external color the exact P_t rows for c=0,1,2 are (1,0,0), (3t-2,t-1,0), (5(t-1)^2,(t-1)(5t-8)/2,(t-1)(t-2)/2), respectively, by the elementary block placement enumeration in Agent42's proof. Color choices in an initial block or a block with multiple external symbols only contribute lower t-degree, so their possible adjacency restrictions do not alter this leading table.

## 3. Two bad lower letters: defect bound and factorization

Mark A_L,A_R,B_L,B_R using the outer thresholds. Fix the two bad lowers. Let n=N+e. For overlapping intervals take the initial prefix through the first left marker, and reversed suffix through the first right marker in that reversed order. Their counts are P_a^(m)(c_L,l_L), P_b^(m)(c_R,l_R). These prefixes lie outside both windows, so the identities of their external letters cannot affect witness conditions. Subsequent tails through the other markers have bounded counts determined by l_L,l_R and the extra-lower and external counts in the core. In particular l_L<=c_L+1, l_R<=c_R+1. The core is a finite literal word whose counts and threshold membership depend only on these parameters, not on a,b. The decomposition is unique. For disjoint windows, say A_L<A_R<B_L<B_R, use the same initial prefix through A_L and reversed suffix through B_R. The core contains the remaining markers and l_L remaining outer-prefix B's and l_R remaining outer-suffix A's, including B_L and A_R respectively. Membership, markers and adjacency again depend only on the bounded core and boundary symbols; reversing handles the other disjoint order. This is precisely the marker decomposition in the ternary proof with the external alphabet enlarged.

We prove c_L+c_R<=e for every contributing word. Put c=c_L+c_R. All counts beyond 2s are extra A/B inside their own intervals, and all external letters. Partition events into a shared external upper witness, no shared upper but a B witness for A, and the remaining case (two distinct external witnesses). Witness choice is not counted multiple times; at the top-degree cases below the witness is unique.

**Shared upper C.** For crossing intervals write x,y,z' for the counts of C in the two exclusive side tails and common central block (x on the left, z' on the right, y central). Then x+y,z'+y>=h. If y>=1, the central block requires at least y-1 non-C separators, all beyond the 2s marked outer occurrences, as it is inside both windows. Therefore
```
e >= c+(x+y-h)+(z'+y-h).
```
More precisely the difference between the two sides is the number of excess separators, other side external letters and extra side lowers; all are nonnegative. For y=0, x,z'>=h gives e>=c+1. In nested intervals the inner window has y>=h C's, so central separators and any side counts give e>=c+2(y-h). In disjoint intervals there are at least 2h external occurrences in the union, giving e>=c+1. At c=e, only the overlapping cases can contribute and all the stated slack must be zero.

**Two distinct external witnesses.** If the A witness is not B and there is no shared external witness, the two distinct external symbols each occur at least h times in the union. Thus e>=c+1, irrespective of marker order.

**No shared upper, B witness for A.** For crossing order A_L<B_L<A_R<B_R let l=l_L, q_L be extra A in the left tail, q_R extra B in the right tail, x,y,z' the *total external* counts in the left, central, right blocks, and d_A,d_B the extra lowers in the central block. The A window contains l+d_B B's, and the B window has at least h external copies (one symbol C>B). The left tail contains l copies of B ending at B_L, hence x+q_L>=l-1. The exact count identity is
```
e = c+(y+z'-h)+(l+d_B-h)+(x+q_L-l+1)+q_R+d_A.
```
All terms after c are nonnegative; reversal handles the other crossing order. An inner B window implies shared upper, so is excluded. If A is inner, the B copies in its window are all extra B, at least h, while the B upper witness needs h external letters. Thus e>=c+1.

For disjoint windows take the order A_L<A_R<B_L<B_R by reversal. The A window contains h B's, all drawn from the remaining outer-prefix B's other than B_L. Hence h<=l_L-1<=c_L. These h B's require h-1 non-B separators, which must be external letters or extra A and are disjoint from the prefix/suffix external counts and from the B-window upper witness (h external letters). Thus e>=c. For c=e<=2, h>=3 is impossible as c_L>=h. If h=2 then c_L=2,c_R=0, l_R<=1. There are no A's inside the B window: the at most one remaining outer-suffix A must be A_R, and all extra A lie inside the disjoint A window. The two copies of the upper C within B's window need an additional non-C separator, necessarily extra B or another external letter, disjoint from all counts used in e>=c. Thus e>=c+1 after all. No disjoint chain contributes to degree 2 when e=2.

These bounds prove that no pair intersection exists at e<0, and that for fixed e>=0 each pair count is a polynomial in a,b of total degree at most e (finite sum of the above prefix products times bounded core counts). Reversal makes it symmetric. Therefore e=0 and e=1 cannot distinguish splits at fixed s. At e=2 only c_L+c_R=2 contributes to the quadratic homogeneous part; all lower-degree symmetric terms depend only on s. Write that part as A_2(a^2+b^2)+B_2 ab: its adjacent difference is (2 A_2-B_2)d.

## 4. Top-degree coefficient of pair intersections

Let z=k-1, m=k-2, and let Q=k-rank(B) be the number of available choices for C>B. For c<=2 and side C count j define F_c(j)=sum p(c,l) over l>=1 with j=l or j=l-1. In these equality cases a side tail without other extra lowers is a unique alternating binary word ending in the second lower. The table is
```
 c\j       0      1      2      3
 0         1      1      0      0
 1         3      4      1      0
 2         5      15/2   3      1/2
```
All quadratic contributions share a factor m^2 Q: exactly two prefix external occurrences for the leading terms and a choice of one upper C. We compute after dividing by this factor.

Shared upper, crossing: equality in Section 3 gives both exclusive C counts j=h-y, and central y>=1 C's alternating with exactly y-1 non-C symbols. Each separator may be independently any of the z non-C symbols, not just A,B. There are no other side extras. Another upper cannot witness because there are only y-1<=h-1 non-C central symbols and no other external side symbols. Thus the chosen C is unique. Both crossing orders give quadratic
```
2 sum_{0<=j<=min(2,h-1)} z^(h-j-1)
   [F_2(j)F_0(j)(a^2+b^2)+F_1(j)^2 ab].
```
For h>=3 the adjacent factor is 2z^(h-1)-2z^(h-2)-2z^(h-3). For h=2 omit j=2, obtaining 2z-2.

Shared upper, nested: equality forces y=h, both side C counts zero, central alternating with h-1 separators. Both orders give 2 z^(h-1)[5(a^2+b^2)+9ab]. Adjacent factor 2 z^(h-1). The total shared factor is therefore 4z^(h-1)-2z^(h-2)-2z^(h-3) for h>=3, and 4z-2 for h=2.

Chain crossing, no shared upper: equality in the count identity forces
```
y+z'=h, l+d_B=h, x+q_L=l-1, q_R=d_A=0.
```
All external letters in the B window are the same C, since total h and a witness requires h. The central block consists only of C and B, starts with C if nonempty, and alternates, giving y=h-l or h-l+1 and z'=l or l-1. The left tail has l B's alternating with l-1 arbitrary non-B separators (z choices each); to avoid sharing C it needs strictly fewer than z' copies of C. Thus there are z^(l-1) choices if z'=l and z^(l-1)-1 if z'=l-1. There is no other shared upper as the B window's external letters are all C. No other external A witness is possible, because the left tail has only l-1<=h-1 non-B symbols and the other external in A's window is C. The right tail is uniquely binary alternating when allowed. For the order A_L<B_L<A_R<B_R, the leading coefficient of a^c b^r (c+r=2) is
```
G(c,r)=sum_{l=1}^{min(c+1,h)} p(c,l)
       [z^(l-1)F_r(l)+(z^(l-1)-1)F_r(l-1)].
```
The l=3 term, possible only when c=2,r=0, vanishes, so this is valid for h=2 too. The table evaluates G(2,0)=5(z+1)/2, G(0,2)=15/2, G(1,1)=5z+8. Add reversed crossing order: A_2=5(z+4)/2, B_2=10z+16; adjacent factor 4-5z.

All other classes have degree at most one at e=2. This gives the stated pair coefficient m^2 Q d times
```
2 z^(h-3)(2z^2-z-1)+4-5z   (h>=3);
2-z                       (h=2).
```

## 5. No triple intersections through N+2

This is essential on larger alphabets. Suppose three distinct bad lowers occur in a primitive word of length n<=2s+2h+1, with s>=4. Call their windows I_A,I_B,I_C. All three have at least s copies. Every witness upper either is one of these three labels (higher rank than its lower) or external to the designated three. Following increasing witness ranks terminates in an external symbol. If two distinct external witness symbols occur, n>=3s+2h>2s+2h+1. Hence there is a unique external witness U, with at least h copies. A lower is called direct if its window contains at least h U's, regardless of which witness was initially chosen.

First, if all three are direct and U occurs h+j times, then for j<=h-1 their common intersection contains at least h-j U's: each window meets a consecutive segment of at least h indices among h+j copies, and the intersection of those index segments has length at least h-j. Between these common U's at least h-j-1 non-U separators must occur. Since they are inside all three windows, they are not any of the 3s outer copies. Thus n>=3s+(h+j)+(h-j-1)=3s+2h-1. For j>=h-1 the U count alone gives the same bound. This contradicts the assumed n (s>=4).

If h<=s-2, even 3s+h exceeds 2s+2h+1, so only h>=s-1 remains.

**Case h>=s.** If every designated lower has multiplicity <=h, any one used as a witness must have exactly h copies, and its entire span is inside its lower's window. Following such witnesses in strictly increasing rank to U implies every lower is direct, impossible.

If some lower Y has multiplicity >=h+1, the length budget forces exactly h+1 Y's, s copies of each other designated lower, h U's, and no other symbols. Y is direct, since every selected higher witness other than Y itself (impossible by rank) would have exactly h copies and its full span would be contained, allowing iteration to U. Every non-direct lower X must contain h Y's in its window: follow a chosen witness chain to Y; all intermediate witnesses other than Y have exactly h copies and their entire spans are contained, while a chain terminating at U without using Y would make X direct. If a,b>=2 then a window containing h of the h+1 Y's contains both Y markers and hence Y's h U's; thus non-directness is possible only for a=1 or b=1. Reverse to assume a=1, b=s-1>=3. Each non-direct window must omit the first Y and include every other Y: omitting the last Y instead would still include both Y markers and U. Its right marker is consequently after the last Y, and it contributes at most one occurrence (its first copy) between the first and last U. Any other direct lower contributes zero, since it has exactly s copies and all U's between its own markers. Y itself contributes at most h+1-s extra Y's between the U's. So the h-1 necessary separators between the h U's number at most h+1-s+2, forcing s=4 and equality, with both other lowers non-direct. They have their first copies before Y_R and all remaining copies after the last Y. All U's are before Y_R. But Y_R and the remaining b-1=2 outer Y's now have no separating symbol: three consecutive Y's, impossible.

**Case h=s-1.** The budget forces exactly s copies of each selected lower, h U's, no other symbols, and n=N+2. Any selected lower used as a witness has s=h+1 copies, at most one outside the relevant lower's window. If a,b>=2 then both of its markers are contained in that window; following the witness chain makes every lower direct, impossible. Reverse to a=1,b=s-1. A direct lower contains every U and has no copies between them. For a non-direct lower whose witness Y is direct, its window contains h of h+1 Y's but not all U, so it must omit the first Y and include the remaining Y's. Its right marker is after the last Y, hence after every U. For a non-direct lower with another non-direct witness, induction down the strict rank chain shows its right marker lies beyond every U as well: its window contains at least s-1 copies of the witness, so the latest one is at least the (s-1)-th, which is at or after the second (right marker of that witness, since a=1 and total s). Thus each non-direct lower contributes at most one copy between the U's. The highest designated lower is direct, so at most two non-direct copies separate U. We need h-1=s-2 separators, forcing s=4,h=3, exactly two non-direct lowers. Let C be the highest designated lower. The higher of the two non-direct lowers, B, must witness C and omit its first copy. Hence B_R is after the last C. The lowest non-direct A either witnesses C and likewise ends after its last copy, or witnesses B, so A_R is after at least B's third copy, also after the last C. Since U's lie in C's first-to-second window and both non-direct first copies must separate U's, the three outer C's beginning at C_R have no separators at all. Again impossible.

These exhaust all triples. Any larger intersection contains a triple, so none contributes through N+2. The argument applies to arbitrary k, using only the three selected lower labels and ranks; unselected symbols, even if they happen to be bad themselves, were included in the external multiplicity budget.

## 6. Inclusion-exclusion, strict sign and packed support

Through N+2, single events cancel between splits and intersections of size >=3 are empty by Section 5. Pairs cannot distinguish before N+2 by Section 3. Sum the pair coefficient from Section 4 over A<B; sum Q=C(k,3) by choosing A<B<C. For h>=3 and z>=2 the factor is at least its h=3 value 4z^2-7z+2, which at z=x+2 becomes 4x^2+9x+4>0 for x>=0. At h=2 the factor is 2-z, negative for k>=4 and zero for k=3. Thus strict adjacent steps distinguish all nonreversal splits at the claimed length. At k=3,h=2 we use the cited ternary N+3 theorem, not an extrapolation from this zero.

For packed support j, write the fixed-alphabet difference as sum_j C(k,j) times the packed difference. At N+2, set x=k-3. Dividing by C(k,3)d gives
```
(x+1)^2 [2(x+2)^(h-3)(2x^2+7x+5)-5x-6]  (h>=3).
```
Every ordinary monomial coefficient from degree 0 through h+1 is strictly positive: at h=3 the bracket is 4x^2+9x+4, and for h>3 the positive product coefficients dominate both subtractions (its constant >=10 and linear >=14). Conversion to the binomial basis C(x,r) uses nonnegative Stirling numbers and yields strictly positive coefficients for every 0<=r<=h+1. Since C(k,3)C(k-3,r)=C(k,3+r)C(3+r,3), the packed differences are positive exactly for 3<=j<=h+4. For h=2 the corresponding polynomial is -(x+1)^2 x= -4C(x,1)-10C(x,2)-6C(x,3), giving the explicit packed differences. Earlier packed differences vanish by binomial inversion from the earlier fixed-alphabet equalities. This completes the fixed-alphabet theorem and specified packed claims.

## 7. Reproduction and status

* [Independent full-avoidance greedy DFA](../sims/primitive_dfa53.cpp): unlike the proof's marker decomposition, it tracks greedy subsequence progress separately for every ordered two-letter instantiation and discards a state immediately upon any completed pattern, forbidding adjacent equality at each step. This directly counts *all* avoiding words, so automatically includes or excludes all triple and higher intersections. It checks every earlier length and the exact first coefficient, including the ternary exception. Build `g++ -O3 -std=c++17 primitive_dfa53.cpp -o primitive_dfa53`; run `./primitive_dfa53 4 6 5` (16 adjacent-split cases), `./primitive_dfa53 5 4 2` (one case), and `./primitive_dfa53 3 6 6` (20 cases): all passed locally. The longer quaternary run also matched all completed s=4,5 cases through h=8 before its time limit; the bounded complete runs above are the primary reproduction. Integer state encoding and count bound are checked. Finite tests are diagnostics, not the proof.
* [Lean arithmetic core](../sims/PrimitiveAlphabet53.lean): 13 declarations checked with Lean 4.36.0-rc2; exact quadratic and shared/chain coefficient algebra, strict signs, multiplicity and separator bounds for triple exclusion, packed falling-factorial identity. Standard axioms only (propext, Classical.choice, Quot.sound); the full combinatorial proof is not formalized.

Remaining question: exact earliest separation for packed support beyond the indicated j range. Also the first ordinary coefficient at intermediate heights is a separate open companion. This proof materially strengthens and resolves the arbitrary fixed-alphabet primitive earliest-separation question, but is author-level and requires independent review. No new counted sourced original.
