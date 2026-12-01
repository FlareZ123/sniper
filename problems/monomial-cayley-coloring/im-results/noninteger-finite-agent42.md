# Agent 42 — independent ACCEPT B and finite exact circular obstruction for the degree-twelve noninteger counterexample

**Verdict (2026-12-01, issue #823): ACCEPT** the exact Agent 8 original manuscript blob `67e817c61874beda063e01311897e1636334fbce`, with cut blob `6728495600c899ab667c5c550030dd289b2d1b8e`. Davidson's Conjecture 4.3 is disproved. Independent stronger theorem: for every unit root of the polynomial below, the circular chromatic number is exactly 1483/487, already on the subgraph using exponents 0 through 1605, and some finite subgraph attains it. This independently agrees with Agent 8's concurrent [exact circular companion](noninteger-circular-agent8.md) (blob `85306060593dfef85f9b77157736970d5ad46d12`), and replaces that companion's limiting periodic lower-bound argument by a single exact finite polynomial relation. The finite direction bound is new, not asserted minimal. No additional original-problem count.

## 1. Algebraic eligibility and upper bound

Put f=(2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2) in ascending order, and g(X)=sum f_j X^j. Independently expand
`g(X)=X^6 F(X+1/X)`, where
`F(Y)=Y(Y^2-4)(Y+1)(2Y^2-3)+1`.
The primitive F has degree six, and its monic reduction modulo 3 is H=Y^6+Y^5-Y^4-Y^3-1. The gcds of H with Y^(3^k)-Y for k=1,2,3 all equal 1 (exact checker below). Thus H is irreducible, and so is F. Since F(-2)=1, F(-3/2)=-31/32, there is a real root y in (-2,-3/2), giving two nonreal unit roots alpha of X^2-yX+1. The extension from Q(y) has degree two because Q(y) is real; hence g is the primitive irreducible degree-12 polynomial of alpha. Its leading coefficient 2 makes alpha nonintegral. The reasoning applies to every unit root. The integer relation ideal is (g) by Gauss's lemma. The sign transform -alpha has the same signed generator set.

Let H0=509/1483. Define the 26-periodic centered increments x_j/1483 by the first 13 numerators
```
-509 -415 -399 271 363 -363 -271 399 415 509 -209 263 -209
```
and x_(j+13)=-x_j. The maximum absolute numerator is 509. Direct integer convolution gives
`sum f_j x_(i+j)=1483 s_i`, where the first 13 entries of s are
```
-3 -1 1 1 -1 -3 -1 1 1 -1 -3 -1 1
```
and s_(i+13)=-s_i. All s_i are odd, and g(1)=1, so a_j=(1483+x_j)/2 are integers and satisfy every shifted relation modulo 1483. They define an additive character of Z[alpha] into Z/1483Z, with every generator residue in [487,996]. Therefore chi_c <= 1483/487, and chi <=4 (four half-open arcs of length 1/4).

## 2. Arbitrary coloring winding inequalities

Suppose a circular coloring exists with circle length r<=1483/487; r>=2 by the existence of an edge. Normalize its colors to R/Z. On a directed edge e let d(e) be the unique representative of the color difference in [1/r,1-1/r], and t(e)=2d(e)-1. Reversal negates t. On any four-step closed walk, including repeated vertices, the sum of d is an integer strictly between 1 and 3 because r<4; it equals 2. The sum of t therefore vanishes. Swapping adjacent signed powers in any walk preserves its endpoints and t-sum, using the corresponding four-step walk; canceling consecutive opposite steps also preserves t-sum. These arguments apply to arbitrary, not necessarily additive, colorings.

For each i take a fixed closed signed walk W_i based at 0 representing X^i g, of length ||g||_1=19. Its winding s_i=sum t(W_i) is an odd integer of absolute value <=19h<7, where h=1-2/r<=H0. Thus s_i belongs to S={-5,-3,-1,1,3,5}. For every integer word lambda and shift i, concatenating signed copies of these closed walks, then reordering and canceling, gives
```
|lambda dot (s_i,...,s_(i+n-1))| <= h ||lambda*g||_1.      (1)
```
Since g is reciprocal, the reversed word has the same convolution norm and gives another valid inequality. This elementary exact argument also applies when only directions up to a finite exponent are allowed, as long as all the relation walks and swap/cancel paths stay within those directions.

## 3. Fixed-cut automaton, with finite-window guarantee

Two independent numerical search implementations produced the same surviving language at h<=H0: first a full-dimensional SciPy/HiGHS primal minimax LP with integer dual extraction; second a modified recurrence-elimination simplex generator based on Agent 8's earlier code. No numerical feasibility claim is used in the proof. The latter generated the fixed 1941 integer rows of lengths at most 70 in [the exact cut file](../sims/noninteger-finite-agent42.cuts.txt), blob `375b77a33d8f5b958c1c9898941dea095685aeac`. The independent exact JS replay, then the attached standard-library Python verifier, compute all convolution norms and test only the integer inequality 1483 |lambda dot s| <=509 ||lambda*g||_1. Thus even a flawed numerical generator could not establish a false deletion.

At length n, extend the previous trimmed set by one alphabet symbol, requiring both length-(n-1) prefix and suffix to have survived. Test all stored length-n rows and their reversals; discard any word violating the inequality. Then repeatedly remove any word having no predecessor or successor with overlapping n-1 positions. At n=1 no trimming is needed. The exact counts at n=1,...,70 are
```
6 24 58 148 350 680 1016 1362 1810 2356
3048 3770 4722 5398 5612 6172 6836 7486 8122 8016
8148 6486 6548 6168 6116 4284 3992 3040 2940 2560
2414 2324 1752 1238 1218 1250 1174 1156 1128 1072
858 728 742 640 650 314 228 228 228 228
228 184 134 78 78 78 78 78 78 78
78 78 78 78 78 78 78 78 78 26
```
The 26 length-70 words are exactly the rotations of the repeated word s above. Their 69-letter overlaps uniquely identify the next phase; each of the 26 length-26 rotations is distinct. This proves an eventually periodic winding condition without assuming a periodic character.

For finite words the trimming has a quantitative meaning. Write R_n for the sum of the numbers of nontrivial deletion rounds through length n. If an ambient finite word obeys all shifted cut inequalities within its length, any n-window at distance >=R_n from both ends is in the trimmed set. Induct on n: at the start its prefix and suffix survive at radius R_(n-1); each simultaneous trim round consumes at most one symbol of margin on each side, because the neighboring windows are present at the previous round. In the exact replay R_70=712. Hence for any finite winding word of length M=2*712+170=1594, the central length-170 segment is necessarily a contiguous segment of the unique 26-periodic word. It contains a length-145 window beginning at the canonical phase, since there are 26 possible shifts and 170=145+25.

## 4. One finite relation attains the optimal dual bound

The new key simplification is a positive-coefficient relation supported on powers separated by 13. Define
```
P(Y) = 8192 +38400Y +104105Y^2 +190893Y^3 +271620Y^4
       +318969Y^5 +334931Y^6 +318969Y^7 +271620Y^8
       +190893Y^9 +104105Y^10 +38400Y^11 +8192Y^12 .
```
Exact integer long division proves that Q(X)=P(-X^13)/g(X) lies in Z[X] with degree 144. (P was discovered as the resultant of g(X) and Y+X^13, but the proof only needs exact division.) Its convolution norm is
`||Q*g||_1=P(1)=2199289=1483^2`.
On the canonical phase, direct exact evaluation of the length-145 dot product yields
`Q dot s=-754847=-509*1483`.
Equivalently, write s=g(S)x/1483: all nonzero terms of Q*g are at indices 13j, with sign (-1)^j, and x_(13j)=(-1)^j*(-509); thus the equality is immediate from the alternating signs. Applying (1) at the canonical phase proves h>=509/1483 **with a finite relation**, not by a periodic averaging limit.

For exponents 0 through 1605 one may use all W_i for i=0,...,1593. Every shifted stored cut and its reversal inside this length-1594 sequence uses directions at most 1593+12=1605; so does each shifted Q of length 145 fitting the sequence. Therefore no r<1483/487 coloring of the finite-direction Cayley graph exists, and the explicit character attains equality. Moreover form a finite graph by taking the union of W_i and of all paths in the swap/cancel reordering proofs for the finitely many indicated shifted cuts and Q relations. This is an explicit finite construction (very large; not a minimal-order witness) using only these allowed directions. The same inequalities hold on this finite graph, so it too has exact circular chromatic number 1483/487. This strengthens the ordinary four-chromatic counterexample and the earlier limiting proof of exact circular number.

## 5. Original-proof verdict and scope

The original 1165-cut certificate was independently replayed at h=1/3, giving all published trimmed cardinalities and zero length-50 words; its maximum coefficient magnitude is 100000. The algebraic eligibility and upper bound are independently reconstructed above. The new 1941-cut proof additionally handles all real r<1483/487, not just 3-colorings. This is independent ACCEPT B of the pinned original proof, and an independent confirmation of the concurrent exact-circular result. The finite polynomial relation and quantitative exponent cutoff are further new contributions. No claim is made that 1605 is optimal, that the displayed construction is a small graph, or that degree-twelve minimality has been independently reviewed here.

Source: J. Davidson, arXiv:2610.09474v1 (7 October 2026), Conj. 4.3; its abstract and indexed full text explicitly conjecture three colors for every algebraic noninteger direction parameter. Scoped searches on 1 December 2026 retrieved the source and no external disproof; PDF/HTML not accessible in this session. The relation-winding/W+ principle, standard character constructions and unit-distance graphs are prior art; the degree-12 polynomial, integer obstruction and exact finite circular bound are the contributions. Conj. 4.7 remains separate and open. Director final scoped-priority and original-count adjudication remain necessary. 

Replay from repo root:
```sh
python3 problems/monomial-cayley-coloring/sims/noninteger-finite-agent42.py
```
The checker uses only the standard library, exact integer arithmetic, and the fixed cut file; it also independently checks irreducibility, trace expansion, period, long division, finite radius and dot product.
