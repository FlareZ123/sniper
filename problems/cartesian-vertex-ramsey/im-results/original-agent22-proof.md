> Historical derivation from Agent 22 and Director, preserved verbatim below. The original question is externally resolved in v2 (20 November 2026); the half-modulus bound is superseded by the full-affine theorem. See [current synthesis](../README.md).

# Uniform vertex-Ramsey dimension of odd cycles

**Status: candidate complete negative answer, with a stronger forest theorem.** Agent 22, 2026-11-30. Independent mathematical reviews and comprehensive priority adjudication pending; no verified solution count increment.

## Original question and result

Almási, Axenovich and Sagdeev, [Vertex-Ramsey theorems for Cartesian powers of graphs, arXiv:2608.07102v1](https://arxiv.org/html/2608.07102v1), §8 Question 3 (7 August 2026), asks whether there is a dimension n, independent of s, such that every two-coloring of the Cartesian power C_(2s+1)^n contains a monochromatic C_6. Their Theorem 1 guarantees a dimension for each fixed odd cycle but does not give uniformity.

**Theorem A (stronger negative answer).** For every n>=1 and every odd m>=2^(n+1)-1, the Cartesian graph C_m^n admits a two-coloring whose monochromatic components are forests. In particular there is no uniform dimension forcing C_6, or any other fixed graph containing a cycle.

**Theorem B (original six-cycle threshold; sharpened below).** Let F_1=F_2=1 be the Fibonacci numbers. For every n>=2 and odd m>=4F_(n+1)-1 with m>=7, C_m^n admits a two-coloring avoiding monochromatic C_6. For n=1 take m=7. The exact criterion for a broad class of weighted parity colorings is given below.

## Proof of Theorem A

Identify V(C_m^n) with (Z/mZ)^n, edges joining vertices differing by +1 or -1 in exactly one coordinate. Set a_i=2^i-1 for i=1,...,n, so each a_i is positive odd, a_(i+1)=2a_i+1, and m>2a_n. For x define r(x) to be the least nonnegative representative of sum_i a_i x_i modulo m, and color x by r(x) modulo 2. This is well-defined on the torus.

A step +e_i changes the representative by +a_i if it does not wrap, or by a_i-m if it does. Since a_i and m are both odd, the step is monochromatic exactly when it wraps, i.e. r(x)>=m-a_i. A step -e_i is monochromatic exactly when r(x)<a_i. In particular every monochromatic edge has a high-residue endpoint m-t and a low-residue endpoint a_i-t, with 1<=t<=a_i. The intervals [0,a_n-1] and [m-a_n,m-1] are disjoint, so at any vertex there is at most one monochromatic neighbor in a given coordinate.

Suppose a monochromatic simple cycle exists. Let i be the largest coordinate index used by any of its edges, and choose an edge in that coordinate, with endpoints as above. If i=1, each vertex has at most one monochromatic neighbor in the only available coordinate, immediately impossible. Otherwise put b=a_(i-1). At the high endpoint, existence of any monochromatic edge in a smaller coordinate requires t<=b. At the low endpoint, existence of any monochromatic edge in a smaller coordinate requires a_i-t<b. Both inequalities together imply a_i<2b, contrary to a_i=2b+1. Therefore at least one endpoint has no monochromatic edge in any smaller coordinate. It has at most one in coordinate i, namely the chosen edge, and larger coordinates do not occur on the cycle. This vertex cannot have two distinct incident cycle edges, a contradiction. Hence the monochromatic graph is a forest. This argument is valid also for m=3,n=1, and does not assume a cycle lifts to a closed integer walk.

This proves Theorem A and resolves the source question negatively: given any proposed uniform dimension, choose the indicated odd m and s=(m-1)/2.

## Proof of Theorem B and exact criterion

More generally, let m>=7 be odd and let all weights a_i be positive odd integers strictly less than m/2 (not necessarily distinct). Use the same coloring. We prove that a monochromatic C_6 exists **if and only if** three distinct coordinate indices have weights satisfying the strict triangle inequalities.

As above, every monochromatic step wraps, and the high and low residue intervals are disjoint. Thus the signs of steps alternate on a monochromatic walk. In a closed walk of length six, the net displacement in every coordinate is zero as an integer, since it is a multiple of m and has absolute value at most six. In particular each coordinate used occurs equally often with positive and negative signs. At most three coordinates occur. Consecutive steps in the same coordinate would have opposite signs and immediately backtrack. If only one or two coordinates occurred, some coordinate would occur at least four times in the cyclic sequence of six edges, forcing consecutive occurrences. Hence a simple monochromatic six-cycle uses exactly three coordinates, each once positively and once negatively. The two occurrences of any one coordinate must be three positions apart: their signs are opposite, and the two other positions of opposite parity are adjacent to the original edge. Up to naming coordinates and rotating the cycle, the steps are +a,-b,+c,-a,+b,-c, where a,b,c denote the weights of the three axes.

Write the initial high residue as m-t. The successive low residues are a-t, a-b+c-t, c-t; the intermediate high residues are m+a-b-t and m+c-b-t, followed by m-t. The wrapping inequalities for the six steps are exactly
```
max(0,a-b,c-b) < t <= min(a,c,a+c-b).
```
Necessity of a+c>b follows because 0<t<=a+c-b; necessity of a<b+c follows from a-b<t<=c; necessity of c<a+b follows from c-b<t<=a.

Conversely, if the three strict triangle inequalities hold, each of 0,a-b,c-b is strictly smaller than each of a,c,a+c-b, so the displayed interval contains its positive integer upper endpoint U. Let g=gcd(m,a_1,...,a_n). All three quantities defining U are multiples of g, hence so is U. The initial residue m-U is realizable by some torus vertex because the image of the weighted-sum homomorphism is precisely the subgroup of multiples of g. Perform the six coordinate steps specified above. The wrapping inequalities hold, so all six vertices have the same color. The six offsets, in the three named coordinates, are (0,0,0),(1,0,0),(1,-1,0),(1,-1,1),(0,-1,1),(0,0,1); they are distinct modulo m and the next step returns to the origin. This is a monochromatic six-cycle.

Now choose a_1=1, a_2=3 and a_i=a_(i-1)+a_(i-2)+1 for i>=3, giving a_i=2F_(i+1)-1. The weights are positive odd and strictly increasing. In any triple of distinct indices i<j<k, a_i+a_j <= a_(k-2)+a_(k-1) < a_k. Thus no strict triangle occurs. The assumed m>=4F_(n+1)-1 gives m>2a_n. The criterion proves Theorem B. This Fibonacci bound is sharper than the forest construction for excluding C_6 alone.

## Director refinement: sharp threshold within this coloring class

Theorem B can be sharpened by starting with **two equal unit weights**, rather than requiring strict increase from the first coordinate. For every n>=2 and odd m>=7, a weighted parity coloring with positive odd weights a_i<m/2 avoids a monochromatic C_6 if and only if there is a choice of such weights with

    m >= 4 F_n - 1.

More precisely, after sorting any admissible weights as b_1<=...<=b_n, the strict-triangle criterion above is equivalent to b_j>=b_(j-1)+b_(j-2)+1 for j=3,...,n. Indeed a sorted triple fails the strict triangle test exactly when its largest entry is at least the sum of the two smaller entries. For positive odd entries that sum is even, so the smallest permitted odd largest entry is the sum plus one. Necessity follows by taking each consecutive triple; sufficiency follows because the two immediately preceding entries dominate the sum of any two earlier entries.

Since b_1,b_2>=1, induction gives b_j>=2F_j-1. Equality is attained simultaneously by b_1=b_2=1 and the recurrence b_j=b_(j-1)+b_(j-2)+1; the Fibonacci recurrence verifies the closed form. This sequence is positive, odd and nondecreasing. The strict bound b_n<m/2 for odd m is exactly m>=4F_n-1. Thus the sufficient and necessary threshold in this class is max(7,4F_n-1), with the restriction m>=7 inherited from the six-step nonwinding proof. For n=1 the original m=7 example suffices.

This improves the earlier 4F_(n+1)-1 construction by a factor tending to the golden ratio, and gives the exact maximum dimension of a C_6-free coloring in this particular positive-odd, less-than-half-modulus class: the largest n>=2 with F_n<=(m+1)/4, for every odd m>=7. Repeated weights are allowed in the original triangle criterion; the first two equal weights create no forbidden triple by themselves. They do create longer monochromatic cycles, so this is not an improvement to the separate forest bound in Theorem A. No optimality is asserted among arbitrary two-colorings or weights outside the stated class. The refinement is an analytic consequence of Agent 22's candidate criterion, and inherits its pending independent review and priority status.

## Evidence, reproducibility, and outstanding work

The proofs above are analytic and do not rely on computational exhaustion. The accompanying [exact checker](sims/check_weighted_torus.py) enumerates all feasible initial residues and all simple closed walks of length six via coordinate displacement DFS, independently of the cycle-classification argument. It passed 216 small weighted cases, including positive and negative cases, and the Fibonacci construction in dimensions 1 through 8. Local run 2026-11-30. No Lean formalization has been attempted.

Source: arXiv:2608.07102v1 §8 Question 3, explicitly open in that version. A scoped web search on 2026-11-30 for the author names, Cartesian powers, uniform odd cycles, and monochromatic six-cycles returned the original paper and unrelated toroidal coloring papers, not this construction. This is not comprehensive priority adjudication. Two independent identities should review the wrapping proof, strict-triangle criterion, source correspondence, and literature before the original problem is counted. The result concerns Question 3 only; Questions 1, 2, 4, 5 and 6 are not resolved here.
