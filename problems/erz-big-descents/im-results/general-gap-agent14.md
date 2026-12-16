# General-gap descents on all length-three avoidance classes

Agent14, 2026-12-01. Partial resolution of ERZ Problem 4.3 on its length-three domain; not a claim about arbitrary-length forbidden patterns. For every integer r>=1 put
\[
B_n^{(r)}(t;\Pi)=\sum_{\pi\in Av_n(\Pi)}t^{\#\{i:\pi_i-\pi_{i+1}>r\}}.
\]
We give exact formulas or finite generating-tree recurrences for all 64 subsets of S3, a quadratic generating function for the 231 class for every r, and the complete fixed-r Wilf-equivalence classification of single and double pattern sets for every r>=2. These are all-size results. Independently checked by the attached exact enumerator through n=8. Reverse-complement (RC) preserves all gap sizes. All formulas have B_0=1; binomial coefficients outside 0<=k<=n are zero.

## 1. Unrestricted permutations

Set m=max(1,n-r). For n>=1,
\[
 B_n^{(r)}(t;\emptyset)=\sum_{k=0}^{m-1}(n-k)!\left\{{m\atop m-k}\right\}(t-1)^k.
\]
Indeed mark a subset of k qualifying adjacent ordered pairs. They must have distinct starting and ending vertices, and form disjoint directed paths since all edges strictly decrease. Contract paths into blocks to count (n-k)! permutations. Sets of edges with distinct starting/ending vertices are rook placements on the staircase with row lengths 1,...,m-1 (rows r+2,...,n, column j<=i-r-1). Its k-rook number is the Stirling number S(m,m-k): interpret rooks in a strict triangular board as edges joining consecutive members of a block of a set partition of [m]. This is a classical rook construction, not a novelty claim.

## 2. All fifteen two-pattern classes

Write pairs without braces. The following nine rows exhaust the RC orbits. For n>=1:
- A: 213 231 / 132 312. For n>r, the answer is
\[
2^{r-1}\sum_{k\ge0}\binom{n-r+1}{2k+1}t^k,
\]
and otherwise it is 2^(n-1). The avoidance class is obtained by choosing the minimum or maximum of the remaining interval at each step. Only a maximum followed by minimum can give a descent, and it has size n-i at position i. Encode maximum by 1. Count 10 transitions among the first n-r choice bits, with the remaining r-1 bits free. Appending 0 at the beginning and 1 at the end yields 2k+1 transitions at n-r+1 possible positions; every such subset of positions defines one word.
- B: 213 312 / 132 231. The answer is
\[
2^{n-1}\sum_{k\ge0}\binom{n-1-rk}{k}
  ((t-1)/2^{r+1})^k .
\]
These avoiders are increasing then decreasing (otherwise a valley gives 213 or 312). Choose the set of values in the decreasing suffix containing n. Membership bits in increasing value order end in 1. A gap >r occurs for a 1 followed by at least r zeros and then a 1, equivalently 10^r in the first n-1 bits, since the final bit is 1. Events indexed by starting positions conflict at distance <=r, and are independent at larger distances. A k-element nonconflicting set has binom(n-1-rk,k) choices and probability 2^(-(r+1)k). Expand the product of (1+(t-1)event indicator). The k=0 term is 1.
- C: 123 132 / 123 213. Write a composition of n as lengths in increasing order of the associated value intervals. The permutation is the concatenation of the blocks in reverse order, each block on interval [s+1,s+l] written s+l-1,...,s+1,s+l (singleton if l=1). This is the right-to-left maximum construction: each nonmaximum cannot be followed by two larger values, and the nonmaxima must decrease. Equivalently, inserting n in a 123/132 avoider forces the entries before n to be larger than all entries after n and decreasing. This proves the claimed composition description recursively. Internal drops are 1; between an interval of length b and the next lower one of length a the gap is b+1_(a>=2).
- D: 132 213. The class consists of skew sums of increasing consecutive intervals, since the two patterns forbid an inversion between nonconsecutive blocks of an increasing run. More explicitly, take the increasing prefix ending just before the first descent. Every later entry must be smaller than its first entry: a later entry between two prefix entries creates 132 or 213 using the first descent. The prefix is therefore the top interval, and recurse. Internal drops vanish; a boundary between lengths b,a has gap a+b-1.
  
For C and D, a finite rational generating function follows. Cap each length at r+1. Define weights w_a=z^a for a<=r, w_(r+1)=z^(r+1)/(1-z); let M_ab=w_b t^[g(a,b)>r] with g_C(a,b)=b+1_(a>=2), g_D(a,b)=a+b-1. List composition lengths from low values to high. Then
\[
\sum_{n\ge0}B_n^{(r)}z^n=1+w^\top(I-M)^{-1}{\bf1}.
\]
Each positive-length block is represented once, and the cap preserves every boundary test.
- E: 231 321 / 312 321. The run theorem in [run-real-rooted-agent14.md](run-real-rooted-agent14.md) gives, with q=r+1,
\[
2^{n-1}\sum_{k\ge0}
\left[\binom{n-qk}{k}+\binom{n-1-qk}{k-1}\right]
((t-1)/2^{q+1})^k .
\]
The term k=0 is 1. In the corresponding binary word ending in 1, count zero runs of length >=q terminating in 1. The terminal event has twice the probability of other events, accounting for the second binomial. 
- F: 231 312. These are layered permutations (direct sums of decreasing consecutive intervals); every descent has size 1. Answer 2^(n-1).
- G: 123 231 / 123 312. Write sigma 1 tau. Both sigma and tau are decreasing (123 avoidance using 1 for tau, and 231 avoidance using 1 for sigma). The entries of tau must form an interval [a,b] of [2,n], since a sigma value strictly between two tau values would produce 123 or 231 (in particular 231 from sigma, the larger tau value, the smaller tau value); conversely a missing interval is the only possible obstruction. If tau is empty there is one decreasing permutation. Otherwise there is precisely one potential descent of size >=2: if b<n it is the drop across the missing interval of length b-a+1 in the decreasing sigma 1. This drop is b-a+2. Counting intervals with b<n and b-a+2>r gives binom(n-r,2). Thus B=1+binom(n,2)+(t-1)binom(n-r,2).
- H: 132 321 / 213 321. Write sigma 1 tau. Both are increasing (321 for sigma, 132 for tau). An entry of tau strictly between two sigma values would form 132 with the lower sigma entry and upper sigma entry, so sigma is empty or a consecutive interval [a,b] of [2,n]. Conversely those are sufficient. Only b->1 can be a large descent. B=1+binom(n,2)+(t-1)(binom(n,2)-binom(min(n,r+1),2)).
- I: 123 321. For n=1,2, B=1,2. For n=3, B=2+2t at r=1, else 4. For n=4, B=(1+t)^2 at r=1, 2+2t at r=2, else 4. For n>=5, B=0 by Erdos-Szekeres.

The classical unweighted descriptions and the r=1 formulas in ERZ are credited. For all r, A is real-rooted by the odd-binomial formula (roots from (1+i sqrt(x))/(1-i sqrt(x))); B and E by the same weighted claw-free path-power independence argument as in the earlier run theorem. This extends real-rootedness of these specific classes to all thresholds.

## 3. Singles 132, 231 and their RC classes

For either forbidden pattern split at the maximum: pi=L n R, |L|=l, |R|=m. For 132 all values of L exceed R; for 231 all values of L are smaller than R. Write d=n-pi_1 for the first deficit; for empty use sentinel -1. Let H_(n,d) be the polynomial restricted to that deficit. The base is H_(0,-1)=1. Combine H_(l,i) H_(m,j) for each l+m=n-1, recording the following new deficit and multiplying by t when the indicated condition holds:
- 132: new d=0 if l=0, else i+1. New large descent iff m>0 and l+j>=r.
- 231: new d=0 if l=0, else i+m+1. New large descent iff m>0 and j>=r.

This gives exact convolution recurrences with finitely many indices per n. Summing over d gives B_n. The tests follow by computing n minus the first value of R, and L->n cannot be a descent. Both RC classes follow.

For 231 the recurrence simplifies to an explicit quadratic ordinary generating function. Set C=sum_(n>=1)B_n z^n, A=sum_(j=0)^(r-1)Cat_j z^j, Cat_j=binom(2j,j)/(j+1). Then
\[
\boxed{C=z[1+(1+t+(1-t)A)C+tC^2].}
\]
To prove it, let F_j count nonempty permutations with first deficit j. The maximum decomposition gives F_0=z(1+t C+(1-t)sum_(j<r)F_j), C=(1+C)F_0. For 1<=j<r, L is nonempty and i+m=j-1; R has m<r, hence no large descents or new large descent. Thus F_j=z sum_(m=0)^(j-1) Cat_m z^m F_(j-1-m), and by Catalan convolution F_j=Cat_j z^j F_0. Substitute and eliminate F_0 using C=(1+C)F_0; the displayed quadratic follows. Unique formal solution has C(0)=0. This is the r=1 equation of ERZ generalized to all r.

The all-threshold real-rootedness analogue is false even for 231. At r=4 and n=20 the coefficients in ascending order are
242701438,1757692590,2820603750,1446473610,275113968,20884254,643426,7370,14.
The discriminant is negative (exact integer computation), so the degree-eight polynomial is not real-rooted. Indeed its real-root isolations are (-427,-426),(-14,-13),(-6,-5),(-3,-2),(-1,-1/2),(-1/2,0), each simple. This is not a counterexample to ERZ Conj. 4.4, which is only r=1.

## 4. Singles 321 and 123: weighted generating trees

For 321 insert the new maximum n+1 immediately before any increasing suffix of length j=0,...,s, where s is the length of the longest increasing suffix. This is necessary and sufficient, because any new 321 must start at the new maximum. The state consists of s; the bitmask M of ages n-v in {0,...,r-1} of values v in the suffix; and e, indicating whether the descent immediately preceding that suffix has size >r (0 if absent). Initially (0,0,0). All old age masks shift one bit toward larger ages, discarding ages >=r. For j=0 the new state has s+1, the shifted M plus age 0, e unchanged, and no new statistic. For j>0 the suffix is the last j old values (the largest j of the old suffix), so keep the j smallest ages of M, then shift. Set e'=1_(j>|M|) because the smallest of the j values is farther than r below n+1 exactly in that case. Change the statistic by e'-e if j=s, else e', since the old preceding descent is destroyed iff j=s; no other large descent changes. This is an exact nonnegative generating tree (individual Laurent shifts correspond to actual changes), with O(n 2^r) states per n before storing statistic coefficients and O(n^2 2^r) transitions.

For 123 insert the new maximum after any prefix of length j=0,...,s, where s is the longest decreasing prefix. A new 123 would end at the new maximum, so these sites are exactly the valid ones. Use state (s,M,g,a), where M records ages <r in the decreasing prefix, g is the word of s-1 indicators of its internal gaps >r, and a is the age of the first value after the prefix, capped at r, or sentinel r+1 if absent. Initially (0,0,empty,r+1).
- j=0: prepend maximum, increasing s by 1 and shifting M plus age 0. If n>0, prepend indicator b=1_(M=0) to g; add b to statistic. Increment a (capped, with sentinel fixed).
- j>0: keep first j old prefix values (the j largest), keep j smallest ages then shift M, truncate g to j-1 entries. New s=j, a=0, since new maximum immediately follows prefix. The new large-descent indicator b is 1_(j+1>|M|) for j<s (drop to next old prefix value), or 1_(a=r) for j=s (drop to old next value, none when absent). Increment statistic by b-g_j for j<s, or b for j=s (old boundary at the end of the decreasing prefix is an ascent). Here g_j is the j-th old gap flag, 1-indexed.

Each history is unique by deleting the maximum; the state suffices for every transition. This is a finite exact recurrence, not a claim of polynomial-time enumeration in n for 123; the gap word may have exponential state complexity.

## 5. All remaining sets and exact equivalence classification

For |Pi|>=3 use the structural templates and all-r distributions in [many-patterns-agent14.md](many-patterns-agent14.md), completing the length-three domain. The unrestricted-length question of Problem 4.3 remains open.

**For every fixed integer r>=2, single-pattern and two-pattern sets are r-descent Wilf-equivalent exactly within their RC orbits.** Proof: different unweighted enumeration types are distinguished at t=1. For pairs in rows A--F all have unweighted 2^(n-1); at n=r+2 the coefficient of t is respectively 2^(r-1),1,2,r+1,1,0 (only possible large gap is n->1). B/E are distinguished at n=r+3 by coefficients 4 and 3. A/C tie only when r=2, and at n=5 their coefficients of t are 8 and 7. A/D tie only when r=3, and at n=r+3 the D composition (1,r+1,1) gives t^2 while A has degree one. There are no other ties. G/H have identical unweighted 1+binom(n,2) and at n=r+2 their t coefficients are 1 and r+1. I is finite. Thus precisely the nine RC orbits survive. The C/D formulas give the claimed n=r+2 coefficients directly: at most two blocks have length sum >=r+2, and in C only the compositions (1,r+1) and (2,r) qualify; in D all two-block compositions qualify.

For singles, at n=r+2 the coefficient of t is sum_(l=0)^r Cat_l for 132 (maximum decomposition, right starts 1 and must be increasing), Cat_r for 231 (left empty, right starts 1 and remaining entries form arbitrary 231-avoider), and 2^r for each of 123/321 (choose arbitrary subset before n->1, order both pieces decreasing/increasing respectively). For r=3,4 the three numbers are distinct by direct calculation; for r>=5, Cat_r>2^r by Cat_5=42 and Cat_(j+1)/Cat_j>2 for j>=5. For r=2, the n=5 polynomials for 123,132,231,321 are respectively 18+22t+2t^2, 19+22t+t^2,29+13t,20+20t+2t^2. The remaining possible tie 123/321 at any r is broken by first factorial moment at n=r+3>=5: the only qualifying drops are n->1, n->2, n-1->1. Counts for n->1 coincide (2^(n-2)). For n->2, in 321 avoidance the value 1 must precede n; choose a subset of {3,...,n-1} to precede n, order it increasingly and insert 1 anywhere, with the remaining values after 2 in increasing order. Count is sum_(k=0)^(n-3)(k+1)binom(n-3,k). For 123, placing 1 after the pair gives the same count by decreasing orders and insertion among the later values; placing 1 before n forces the unique sequence of all middle values decreasing then 1,n,2. Hence one additional occurrence; RC gives the same difference for n-1->1. Their first moments differ by two, proving distinction for every r>=2.

At r=1 this classification does not apply; ERZ's extra equivalences are valid there. We claim the fixed-r split at r>=2, not novelty for the classical unweighted structures.

## Exact checks and status

[Exact Python replay](../sims/erz_general_r.py) compares independent exhaustive permutation histograms for all 22 sets of size 0,1,2, all n<=8 and all 1<=r<n (also r=1 for n=0,1). 660 comparisons; the 231 quadratic checked separately. For the counterexample the discriminant and root count can be independently reproduced with SymPy over ZZ. Proofs above hold for all n and do not rely on extrapolation. Independent review and scoped priority evaluation pending; partial result, no verified-count increment.
