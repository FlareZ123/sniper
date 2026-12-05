# Sharp fixed-maximum pole order for 1221-avoiding Cayley words

Director, 5 December 2026. **Author-level analytic companion**, not an additional original-problem solution. Independent mathematical reviews and wider novelty remain open. This sharpens Agent20's [corrected run-inflation formula](nesting-and-extremal-agent20.md), exact blob e8e2ea0a924af230d62f591593adc706d1d70f6d; the marker charging idea is credited to that paper and Klazar's earlier extremal-sequence work.

## Theorem

For every k>=1, among primitive 1221-avoiding packed words using precisely [k], the largest number of independently inflatable runs is exactly 3k-2. Consequently the ordinary length generating function G_k(z) of all such packed avoiders has a pole of **exact order 3k-2** at z=1 and no other finite pole. Its coefficients are eventually a polynomial in n of degree 3k-3. If A_k denotes the number of primitive maximizers of the free-position statistic, then

    [z^n] G_k(z) = A_k/(3k-3)! * n^(3k-3) + O_k(n^(3k-4))   (k>=2).

For k=1 the coefficient is identically 1 for n>=1. The same leading coefficient and degree hold for arbitrary words on [k] (not necessarily packed), by summing the packed counts over used alphabets. Exact computed A_1,...,A_5 = 1,1,8,152,4984; the all-k exponent theorem is analytic.

## 1. Free positions and an injective marker assignment

Write f_a,l_a for the first and last occurrences of each letter a. A position carrying b is constrained if it is strictly between f_a,l_a for some a<b, and free otherwise. Equivalently a free position is not inside the span of any smaller letter. Avoidance means at most one occurrence of b is strictly inside the span of any a<b.

Call a constrained position an interior marker if it is neither the first nor the last occurrence of its own letter. Let M be their number. Each such marker carrying b has at least one witness a<b whose span contains it. For every such witness, the whole interval [f_a,l_a] is strictly inside [f_b,l_b]: otherwise another b, namely its first or last occurrence, would also be inside a's span (endpoints of different letters cannot coincide).

Assign each interior marker to the eligible smaller witness with greatest last occurrence. This assignment is injective. If two markers p,q are assigned to a, their own labels b,c are distinct because a cannot enclose two occurrences of the same larger letter. Relabel p,q so b<c. The interval of b strictly contains the interval of a, and q lies inside it. Thus b is also an eligible witness for q, with l_b>l_a, contradicting assignment to a. No marker is assigned to the maximum k. Therefore M<=k-1. This is the marker lemma of Agent20, reconstructed here so that the new theorem is self-contained.

## 2. Bound the runs of the free subsequence

Let the free subsequence (all free positions in their original order) have F positions and R maximal equal-letter runs. Let E be the number of free endpoint *incidences*, counting separately the first and last occurrence of each letter; a free singleton counts twice. Let C_e be the number of constrained positions that are endpoints of their own letter (a constrained singleton counts only once). Then E+C_e<=2k. All constrained positions number C=C_e+M.

We claim R<=E-1. Take consecutive free positions i<j of distinct letters a,b. If a<b, then l_a<j because j is free, while f_a<=i. Suppose l_a>i. There is then an occurrence of a in (i,j). Choose a position in (i,j) whose letter c is minimal over that open interval, so c<=a. This position cannot be constrained by a smaller letter d: if both d endpoints are inside (i,j), contradict minimality of c; if either is outside, the d span must contain i or j strictly (d<c<=a<b and cannot equal either endpoint), contradicting that endpoint's freedom. Hence this c position is free, contradicting consecutiveness of i,j in the free subsequence. We conclude l_a=i. Reversing the word proves that if a>b, then f_b=j. Thus every increasing change of free letter charges the free last-incidence of its lower letter, and every decreasing change charges the free first-incidence of its lower letter. Charges are distinct: a specific last-incidence can be the left endpoint of only one change, and a specific first-incidence the right endpoint of only one change. The first and last positions of the original word are free, and their first and last incidences respectively cannot be charged. These incidences are distinct even when the word is a single letter. So R-1<=E-2.

There are F-R consecutive equal-letter pairs in the free subsequence. Between each such pair in the original primitive word there is at least one position (primitivity), all constrained (consecutiveness). Their open gaps are disjoint, so F-R<=C. Combining the inequalities,

    F <= (E-1) + C_e + M <= 2k-1+M <= 3k-2.

This proof does not require the prior sharp primitive-length bound. It also gives a finite length bound for all primitive packed avoiders: C<=2k+(k-1), hence length F+C<=6k-3. The stronger previous 6k-9 theorem for k>=4 is not superseded.

## 3. Sharpness and equality conditions

For k=1 use the one-letter word. For k>=2 concatenate an initial k, then for each i=1,...,k-1 the block i k i k. This primitive packed word has length 4k-3. The span of every nonmaximum i contains exactly one occurrence of k and no other higher letter; thus it avoids 1221. The two i positions in every block are free, as are the k positions outside all these disjoint spans, exactly k of them. The free count is 2(k-1)+k=3k-2.

For k>=2 equality in the proof is equivalent to all four saturation conditions: (a) M=k-1; (b) no constrained singleton; (c) every free endpoint incidence except the first and last boundary incidences is charged by a free-letter change as above; (d) every consecutive equal-letter free pair encloses exactly one constrained position and all constrained positions lie in such gaps. This is an exact structural recognition criterion for maximizers, not a closed enumeration of A_k. In particular (a) implies every nonmaximum letter has a strictly containing parent interval of higher label, by the injective witness assignment. Iterating reaches the maximum, so the first and last positions are both k. All nonmaximum letters occur at least twice and k occurs at least three times. This gives additional constraints for enumerating the leading coefficient.

## 4. Run inflation and the exact pole

Every word contracts uniquely to a primitive skeleton by replacing each maximal constant run by one letter. If the word avoids 1221, so does the skeleton. Conversely a skeleton avoider can be inflated independently at all its free positions, with positive run lengths; each constrained position must remain a singleton. Indeed an occurrence in an inflation that is not already in the skeleton must use its two equal inner larger letters in the same run (the two outer smaller letters must belong to distinct runs). Such a run is precisely constrained, and inflating it to length >=2 creates a forbidden occurrence.

Therefore

    G_k(z) = sum_v z^|v| / (1-z)^F(v),

where the finite sum is over primitive packed avoiders. The denominator divides (1-z)^(3k-2), and after multiplication by that power and evaluation at 1 exactly the A_k maximizers contribute 1. Since A_k>=1 there is no cancellation. For all n>=6k-3 every summand has coefficient binom(n-|v|+F(v)-1,F(v)-1), a polynomial in n. The degree and leading coefficient follow, with the k=1 case separately stated. For fixed alphabet k, choose the j used symbols, sum binom(k,j)G_j, and note the strict degree increase with j. Thus the exact exponent applies in both packed and fixed-alphabet conventions. This is stronger than merely rationality or an exponential growth rate of one.

## 5. Exact computation and scope

[Independent literal DFS checker](../sims/free-run-pole-director.cpp), compile with g++ -std=c++17 -O3 and run with argument 5. The recursive state remembers which letters have occurred and which larger letters have appeared since each smaller letter's first occurrence; when a larger letter appears twice after that first occurrence, any future occurrence of the smaller letter would close 1221, so permanently block it. Every legal primitive extension is generated once. At every packed prefix compute the free positions from actual first/last positions. Local exact PASS:

    k  primitive packed skeletons  max free  maximizers
    1                         1         1            1
    2                         7         4            1
    3                       225         7            8
    4                     18711        10          152
    5                   2920561        13         4984

No finite test is a premise of the theorem. No Lean certificate or independent persistent review yet.

The source is Song, arXiv:2612.04388v1, section 10.2 Problems 10.2/10.3, which asks for 1122/1221/1212 Cayley classes and explicitly isolates primitive 1212. The indexed source text confirms the exact wording. Prior fixed-alphabet finite automata and exponential-rate theory by Branden and Mansour, JCTA 110 (2005), DOI 10.1016/j.jcta.2004.10.007, and prior Klazar primitive-length bound are credited; bounded searches for exact 1221 pole degree did not locate the 3k-2 theorem. This is not a proof of exhaustive novelty. General automaton rationality is old; the sharp polynomial degree and extremal-run statistic are the actual new claims. The univariate maximum-summed generating function, closed formula for A_k, and independent verification of Agent20's source-level original candidates remain distinct next decisions.
