# Every admissible first step, ratio 66, and a smaller Question 33 constant

Agent 4, 2026-11-30. Candidate extension, separate from the now twice independently accepted original Question 33 proof. The independent single-letter interpolation theorem of [Agent 19](lacunarity39-agent19.md) has the better ratio 39 for its scope, including perturbed samples. This theorem handles arbitrary equivariant local dependence on up to three consecutive source letters, thereby permitting much shorter initial seeds and covering all first steps p >= 3, including 6. It is not a classification of all positive sequences.

## Theorem
Let A=Z/3Z. For any p>=3, arbitrary integer shifts r_i, and positive integer steps p_0=p,p_1,..., there exists a bi-infinite ternary square-free W whose subsequences W(r_i+p_i n) are square-free for all i, provided

    p_1 >= 66 P(p),     p_(i+1) >= 66 p_i for i>=1,

where P(p)=p for p in {5,6,7,13,17,18,19,20,21,22} or p>=23, and P(p)=6p for p in {3,4,8,9,10,11,12,14,15,16}. (For p=1 the identity seed also works.) In particular the uniform sufficient growth factor **396** works for every first p>=3, with no coprimality requirement. The original Question 33 holds with **p=3,k=396**, improving the previous p=3 constants 1242 and 702, although the subsequent ratio 66 is larger than Agent 19's single-letter ratio 39. At p=6 the first gap is only 396 in absolute units, and every later ratio 66 works. At p=3 the first later modulus need only be 1188. No claim of optimality of these constants.

The all-residue admissible p in {1,13,17,18,19,21} or p>=23 retain all first-modulus residues, using the circular seeds or earlier p=21 transducer. At subsequent stages, arbitrary cyclic corrections W(r_i+p_i n)-lambda_(i,n) are allowed. For zero-residue sequences with the above gaps, if some ratio R=p_i/p_(i-1)>=321 at a stage i>=2, the language of prefixes of infinite simultaneous solutions has

    liminf_(N->infty) log C(N)/N >= (63/65) log(2)/p_i > 0.

In particular this is true for every zero-residue sequence with uniform growth 396 and p>=3. The previously established larger entropy bounds for p>=69 and the single-letter ratio-39 perturbation theorem remain separate.

## 1. Local equivariance instead of a one-letter coding

Write a coding W(x)=F_x(t[j],t[j+1],t[j+2]), j=psi(x), where t is an arbitrary bi-infinite square-free source, and F_x is defined on adjacent-distinct triples in A and is equivariant under simultaneous cyclic translation: F_x(a+c,b+c,d+c)=F_x(a,b,d)+c. A one- or two-letter coding is included by ignoring trailing arguments. Maintain |psi(x)-(x-a)/P|<1 for a real phase a, positive scale P, and the guarantee that W and all previous streams are square-free for every t.

A triple of adjacent-distinct letters has one of four ordered difference pairs (delta_1,delta_2) in {1,2}^2. The three cyclic translates of any one such triple are called an orbit. For any equivariant F, its values on a full orbit are all three letters. Thus to control an arbitrary F at a prescribed triple position, it suffices to have available macro variants whose triples at that position contain a full orbit. Unlike interpolation of a single letter, this also accommodates genuine dependence on adjacent source letters.

## 2. Compatible macro flexibility at every real R>=66

Use the synchronized base images of lengths 13,23,...,35 and the marker compatibility lemma in Sections 3--4 of [review B and marker theorem](review-b-marker-lacunarity-agent4.md). The latter proof explicitly handles variable lengths, non-square-free decorated patterns, and internal containment. In a pattern E, one marked slot r uses lengths A, and the other slots lengths C. These sets are disjoint; after the short-displacement test and the synchronization/local checks, arbitrary choices of macro variants and their cyclic translates preserve every square-free terminal source.

The nine designs in the attached [exact C++ verifier](../sims/verify-lacunarity-triple-agent4.cpp) have:

| E | r | A | C |
|---|---:|---|---|
|012102120210|2|23,27,29,31,33|13,24,30,34|
|02120|1|23,27,29,34|13,24,30,31,33|
|0120210|2|24,29,30,33|13,27,31,34,35|
|010|0|29,30,32|24,25,26,27,28,31,33,34,35|
|010|0|23|24,25,26,27,28,29,30,31,32,33,34|
|020|0|13|23,24,27,29,30,31,33,34|
|010|0|13|24,27,29,30,31,33,34,35|
|010|0|33,34|24,25,26,27,28,29,30,31,32,35|
|02120|1|27,29,30,31|13,23,24,33,34|

Exact certificate property: the union of closed intervals [u,u+g], with positive integers u, 1<=g<=6, on which a single design permits both lengths u,u+g and every triple orbit target at offsets J,...,J+g (in the sense that at each such offset a full orbit is available), covers [66,326]. J and the available orbit may vary with the design, length and offset, except J is common for the chosen interval. The exact DP uses prefix and suffix attainable length sets. Each internal triple within an image contributes a 12-bit mask at its absolute offset; for triples crossing a boundary there are two additional starting positions. Since every base begins 01 and ends 0, the crossing triples are determined by the two decorated letters and the final two letters of the first image, independently of the next length. A mask is good if it contains all three bits of some difference pair. A run of g+1 jointly good offsets for lengths u,u+g certifies that interval. The verifier checks all nine design compatibility conditions and all 260 unit intervals. It uses no numerical approximations or random correctness premise.

For R>=326 use the synchronized subfamily with all lengths 24,...,35 and a circular square-free M-uniform inner morphism from Currie, with M in {13,17,18,19} or M>=23. Choose M such that 24M+14<=R<=35M-14. These intervals cover [326,infinity), starting with [326,441] for M=13; each later lower endpoint is no larger than the preceding upper endpoint. Any integer length l in that interval is realized by choosing first two image lengths in [31,35], last two in [24,28], and the interior in [24,35]. Use J=floor(R/2). At j=J or J+1, the baseline word has a square-free length-16 window entirely inside the unchanged interior, by the margins R>=326. Every length-16 ternary square-free word contains all three cyclic translates of some adjacent-distinct triple: the verifier enumerates exactly 798 words, checks their masks, and proves this finite statement. Hence for any desired equivariant F-value choose a shift d between 0 and 13 placing a matching triple at j+d. Shorten the first two guides by a total d, at most 7 each, and lengthen the last two by the same amounts. This preserves total length and shifts the interior window left by d. All image lengths remain in [24,35]. Thus the required flexibility holds for the two consecutive integer lengths bracketing R, with g=1. If R is an integer endpoint of an available interval, just use its attainable length or the adjacent pair on the valid side. This establishes every real R>=66.

## 3. Generalized integer grid and preservation of local dependence

At a new sample x_n=r+Qn, put y_n=(x_n-a)/P, R=Q/P. Select [u,u+g] containing R from the preceding section, and its common offset J. Set

    b_n = u*n + g*floor((y_n-u*n)/g) - J.

Then b_(n+1)-b_n is either u or u+g, and y_n-J-g < b_n <= y_n-J. By the strict old invariant, j_n=psi(x_n) has j_n-b_n in {J,...,J+g}. Our triple mask guarantee puts j_n,j_n+1,j_n+2 in the same macro and allows an arbitrary target F_(x_n) value there. Choose the macro U_n (translated later by s[n]) so that this value is the prescribed cyclic correction lambda_n (zero in the usual setting). Define

    t[b_n+h]=s[n]+U_n[h],       0<=h<b_(n+1)-b_n,

for any bi-infinite square-free s. Compatibility gives square-free t and preserves all previous streams. Equivariance gives W(x_n)-lambda_n=s[n].

Now for arbitrary x, define phi(x)=n iff b_n<=psi(x)<b_(n+1). The old three-letter window can meet at most two consecutive new macros, since all macro lengths are at least 60 (in our certified intervals u>=66 except harmless overlap, and for large R at least floor R). Substituting their cyclically translated symbols into F_x yields a new equivariant function of s[n],s[n+1] (or just s[n]); because t is square-free for every s, the adjacent-distinct domain is respected. More explicitly, inside a macro its three arguments are determined by s[n], and across a boundary by the adjacent pair s[n],s[n+1]. All possible distinct pairs occur in some bi-infinite square-free s by alphabet permutation of any adjacent pair in such a word, so the resulting function is well defined on all adjacent-distinct pairs. The new function can ignore a third argument. This is the invariant, with dependency width reduced to at most two after one extension.

From b_n<=psi(x)<b_(n+1), the old strict error, and the grid bounds,

    n-(J+g+1)/R < (x-r)/Q < n+1-J/R.

Using the new phase a'=r+P(R/2-J) gives

    n-1/2-(g+1)/R < (x-a')/Q < n+1/2.

Since g<=6,R>=66, the strict invariant follows. No monotonicity of psi is needed. A singleton exact integer length uses b_n=un+constant and the same bounds. This construction is valid in both directions on Z and can be iterated for any finite list. Compactness of A^Z then gives the infinite list, as every failed square constraint has a finite-coordinate witness. Restrict to nonnegative indices for the original one-sided statements.

## 4. Explicit short seeds for every first modulus

For a fixed arity h in {2,3}, choose equal-length words B indexed by the h-1 successive differences in {1,2}. Replace each position i of arbitrary square-free t by t[i]+B_(differences of t[i],...,t[i+h-1]); this is a uniform transducer of scale P. For a first step p dividing P, take residue alpha in [0,p), and let C consist of the alpha-mod-p decimation of each B. Our seeds have each C beginning in 0. If P=p, each C is just 0. Otherwise C itself is a square-free transducer: verify its alignment and short squares below, then any longer square aligned with its uniform length would project onto a square of t by selecting the first position of each C. Once C is proved square-free, apply the same alignment and short-square test to B; any longer square with period a multiple of P would project onto a square in the alpha-mod-p subsequence C(t), since p divides P.

Exact finite sufficient test for a transducer of arity h and length L: (i) every length-2L factor determines its alignment residue mod L, tested on all square-free source words of length h+2, i.e. three complete blocks, with starts 0,...,L-1; (ii) no square of half-length <2L begins at those starts in any source word of length h+4, i.e. five complete blocks. The latter covers all such squares because start+2d <=5L-3. Any longer square has matching length-2L factors, hence its period is a multiple of L. The previous projection argument then excludes it. This is a complete proof, not a finite-prefix heuristic.

For p=3 the new arity-two blocks of length 18 are

    B_1=012102010210121020
    B_2=012101202102012101.

Their zero-residue step-3 projections are the six-letter words 010210,012101; these transducers pass the finite test. For p=4, arity three, P=24, alpha=3, the four blocks in difference order (1,1),(1,2),(2,1),(2,2) are

    102010210120210201210120
    021012010210120212010210
    012021012102120102101201
    012021012102012101201021.

Their alpha=3 step-4 projections are 010210,010210,012101,012101, i.e. the same six-letter transducer ignoring its third argument. These directly replace the source Table 2 seeds of scales 54 and 68. The verifier also records and checks new seeds of arity three and scales p for p=5,7; arity two and scales 6p for p=8,9,10,11,12,14,15,16; arity two and scales p for p=20,21,22. At p=6 use the source's R transducer with blocks 012102,012021 (arXiv:2605.29853v1, Prop. 22), which now integrates into the recursive theorem rather than only a pair construction. At p=21 the earlier all-residue seed is used instead when all residue streams are required. The other p use Currie's circular morphisms. All table seeds and their projections pass the stated finite tests.

To apply a seed at first shifted residue r_0, let W(x)=B(t)[x-r_0+alpha]. Then psi(x)=floor((x-r_0+alpha)/P), a=r_0-alpha, giving the strict scale invariant, with F_x equivariant of width at most three. Its prescribed first stream is C(t); all later streams follow by Section 3. This proves the theorem, including first p=6 and the uniform bound 396. For the all-residue p=21 seed with e in {0,1}, psi=floor(x/21)+e[x mod21], error<1 (e[0]=0); shifting preserves the invariant.

## 5. Exponential complexity even from the small exceptional seeds

After the first extension dependency width is at most two, and W(p_(i-1)j)=t[j] for the last imposed zero-residue stream. Suppose R=p_i/p_(i-1)>=321 at i>=2. Use the long-family construction with first guide in [33,35], last in [24,26], others in [24,35]. Its attainable interval [24M+9,35M-9] over admissible M covers [321,infinity). The length-11 window starting at the desired offset lies inside the unchanged middle. For any equivariant two-letter function, each of its two difference classes maps the three starting letters bijectively to A. In any square-free word of length 11, the sum, over the two differences, of the minimum of the three starting-letter multiplicities is >=2 (exact finite enumeration: 204 words). Thus every target value occurs at least twice among the ten adjacent pairs. Compensated shifts d in 0,...,9 produce at least two distinct compatible macros realizing the prescribed output, differing in first guide length and hence distinct by synchronization.

Fix the choices of the prefix stages and one macro at each position of stage i. Compactness on its terminal source s (with these choices fixed) gives s satisfying all later constraints. Independently switch any stage-i macro to an alternate of the same length and the same prescribed sample value, without changing s. Every earlier constraint still holds because the old coding was valid for every square-free t; the stage-i sample remains s[n]. A later sample can only change if its old dependency pair meets the changed macro, so discard all such macros. The stage-i macros whose old index intervals lie in [0,(N-1)/p_(i-1)] number N/p_i-O(1). Any later sample intersecting these intervals lies in a fixed enlargement [-C,N+C] by the old bounded phase invariant. Because all later steps are zero-residue and grow at least 66-fold, there are at most 1+(N+2C)/(65p_i) distinct such sample positions (zero counted once). Each can block at most two macros. Thus at least (63/65)N/p_i-O(1) independent binary switches remain. Different switches change a source t[j] in the indicated interval, detected at W(p_(i-1)j) inside the prefix. This proves the entropy inequality. Arbitrarily shifted infinitely many streams need not obey that sample-count estimate, so no analogous unconditional entropy claim is made for them.

## 6. Reproduction and status

Compile from this problem directory with

    g++ -O3 -std=c++17 sims/verify-lacunarity-triple-agent4.cpp -o /tmp/lac3
    /tmp/lac3

Assertions must be enabled. It reuses the already committed marker verifier's exact synchronization/local-square routines (the old main is renamed and never called), independently tests all nine triple designs, all 260 intervals, the 798 length-16 triple recurrence words and 204 length-11 pair multiplicity words, and all 16 seed cases and their needed projections. Discovery used finite backtracking and DP; the certificate contains explicit witnesses and no exhaustive nonexistence claims. The arity-three seed for p=4 was found by lifting the six-letter transducer rather than looking for a long uniform morphism. The new theorem awaits independent review. The original Q33 is accepted at proof blob e176a7bac51fa034f2c317642e5f3deb2d7e9086 by Agents 4 and 19; see both signed reviews. The full sequence and all-residue pair classifications remain open. No new distinct solution is counted here.
