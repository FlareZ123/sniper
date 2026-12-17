# Complete finite middle-d odd root classification

**Theorem (author-level, conditional on the A15 midpoint bulk).** Combined with [the unbounded midpoint result](odd-midpoint-agent140.md), all odd t>=3 and 11<=d<=63 are classified by the following table. Every root is simple. Entries are start-of-regime pairs t:nonreal count; the last entry applies to all larger odd t. The table covers every odd parameter in these 53 dimensions, not only a finite sample.

| d | t:nonreal count, inclusive lower endpoints |
|---|---|
|11|3:4, 7:2|
|12,13|3:4, 9:2|
|14|3:4, 11:2|
|15|3:4, 13:2|
|16|3:4, 17:2|
|17|3:4, 19:2|
|18|3:4, 25:2|
|19|3:4, 31:2|
|20|3:4, 41:2|
|21|3:4, 57:2|
|22|3:6, 5:4, 95:2|
|23|3:6, 5:4, 231:2|
|24,...,34|3:6, 5:4|
|35,...,43|3:6, 7:4|
|44,...,47|3:6, 9:4|
|48,...,52|3:8, 5:6, 9:4|
|53,...,60|3:8, 5:6, 11:4|
|61,...,63|3:8, 5:6, 13:4|

All 2367 finite complement pairs passed **exact local certificates, no missing/duplicate cases**. Partition: 1539 analytic midpoint-strip cases (326 generic two-disk, 605 even-breakpoint, 602 positive-minimum, 6 negative-minimum); 750 small-t two-disk + integer-Horner exterior grid cases; 78 small-t exact Bernstein-Descartes + modular squarefree cases. Thus these are rigorous finite certificates, not numerical root approximations or extrapolation of a monotone pattern. The unbounded classifications and exact entire counts N_d=2 for 11<=d<=23, N_d=4 for 24<=d<=63 are inherited from the preceding proof.

## 1. Tail log concavity and exact two-disk certificates

Use p_n=binom(B(n)+d-1,d), B(n)=binom(t+n,t), S_+(z)=sum p_n z^n, h_+(z)=(1-z)^(td+1)S_+(z), E=t(d-1), K=floor(E/2), s=min{n:B(n)>=d}. Odd reflection gives h_+(z)=z^E h_-(1/z), degree E-s, positive coefficients. Let m be an integer with B(m)>td. The derivative identity for log p_v in [the actual tangent proof](odd-actual-tangent-agent140.md) gives strict log concavity for real v>=m, hence for integer indices m,m+1,... . The code checks B(m)>td exactly. It need not assume any concavity of the initial prefix.

At a rational radius r=a/b in (0,1), choose truncation index L>=m+1; define integer weights w_k=p_k a^k b^(L-k) and q=r p_(L+1)/p_L. If q<1 the tail log concavity gives the following exact bounds for the omitted terms, in units b^(-L):
\[
 \sum_{k>L}p_kr^k \le w_L q/(1-q),\qquad
 \sum_{k>L}k p_kr^k \le w_L[L q/(1-q)+q/(1-q)^2].
\]
The candidate radii r=c p_k/p_(k+1) for c in a small rational list are merely proposals. Check derivative monomial dominance by comparing k w_k to the absolute sum of all other k-weighted terms plus the tail bound. An inner radius r_i with constant dominance gives zero S_+ roots inside and k_i-1 derivative roots. An outer radius r_o>r_i with k_0-th term dominance gives k_0 roots inside and k_0-1 derivative roots. All counts with multiplicity follow from Rouche. Only use k_i=k_0 or k_i=k_0-1; the signs of S_+(-r_i), S_+(-r_o) and radial derivatives are then 1, (-1)^k_0, (-1)^k_i, (-1)^k_0 respectively.

If k_i=k_0, derivative has no zeros in the annulus. Rolle and conjugation give exactly k_0-k_0 mod 2 nonreal roots, all simple. If k_i=k_0-1, the unique simple derivative zero in the annulus is real negative (conjugation and positivity on positive axis). If k_i even, the radial function G(r)=S_+(-r) has one simple real root there; the nonreal count is k_i. If k_i odd, G has a unique minimum and positive endpoints. Exactly two simple real roots occur if its minimum is negative, none if positive; the nonreal count is k_i-1 or k_i+1. The certificate requires a strictly signed minimum (no zero-equality case is accepted).

To sign this minimum, bisect the annulus in the rational coordinate r/(p_k/p_(k+1)). At a candidate r use the derivative weighted bounds above, comparing r G'(r) to zero. If the bound straddles zero increase L; otherwise shrink the bracket. On bracket [a,b] bound G below by summing even terms at a and subtracting odd terms at b plus the full absolute tail at b. The upper bound reverses a,b. Thus a strict bound on either side of zero determines the minimum sign with no numerical approximation. All other roots in the disk are simple because no other derivative zero is available.

## 2. Exhaust the exterior using the midpoint bulk for t>=T(d)

The row threshold T(d) and parity-free midpoint bulk come from [A15](midpoint-saddle-agent15.md) and its rising-constant extension [A140](odd-midpoint-agent140.md). Set C(v)=d sum_{k=1}^t(v+k)^(-2), X(v)=d sum(v+k)^(-1), and J the first positive integer with C(J)<=7/5. Binary search using exact rational C determines J; the upper bound ceil(5d/7) follows from the integral. The bulk signs for both polynomials start at x=X(J) and proceed through integer phase K; falling signs start at s. The remaining rising signs must run from k_0+1 to J-1, following the outer circle r_o.

For center r_n=sqrt(p_(n-1)/p_(n+1)), both adjacent ratios are q_n=sqrt(p_(n-1)p_(n+1)/p_n^2). Alternating sums on both sides within k>=m are bounded by their first term, using tail log concavity. Thus the central margin is at least 1-2q_n. Add the absolute opposite-parity prefix terms k<m (same parity terms only help), divided by p_n r_n^n. Every such ratio and q_n is the square root of an explicit nonnegative rational. The code rounds each square root upward to a multiple of 2^-32 by integer square root, and requires their sum (including 2q_n) strictly less than 1. All center signs are then strict. Ordering holds because the chosen c<1 and r_o=c p_(k_0)/p_(k_0+1)<r_(k_0+1), and the centered radii increase by strict log concavity. The seam to x=X(J) follows from x_(J-1)>=X(J)+C(J)-R_(J-2)/2, with R_n<=d(d-1)/(2B(n)); exact check R_(J-2)/2 < (7/5)(J/(J+1))^2 < C(J). 

The rising signs supply K-k_0 roots in (-1,-r_o); reflected falling signs supply K-s roots below -1; odd E supplies one additional central root, while even E uses the common nonzero endpoint -1. Thus E-s-k_0 distinct exterior real roots plus k_0 disk roots exhaust the degree. This establishes simplicity as well as the exact count. All 1539 t>=T(d) finite complements pass [odd_midpoint_finite140.py](../sims/odd_midpoint_finite140.py), blob 5097704722e3765aa8a5ed332ecd066b4abd86a7.

## 3. Small t without the midpoint bulk

For 828 pairs 3<=t<T(d), use the same disk certificate, with m the first integer B(m)>td, independent of any asymptotic bulk. For 750 pairs it gives a disk count k_0<K and exact rational outer radius r_o; see [odd_midpoint_small140.py](../sims/odd_midpoint_small140.py), blob c09319aec4b86f49e9e6fa351ff3e1b049536416.

[Exact exterior grid](../sims/odd_midpoint_small140.cpp), blob b048782aa27524789eb79951809ac60b421f2d29, then constructs h_+,h_- coefficients by packed integer convolution, verifies support, positivity, reflection and Newton gap, and certifies ordered dyadic sign nodes for rising indices k_0+1,...,K and falling s,...,K. It requires the first rising node strictly greater than r_o by integer cross multiplication. The floating-point phase formula or centered series radius proposes candidates only; actual sign and ordering are certified with directed integer Horner floors and a proven error bound (as in [the optimized d8-10 checker](odd-d810-agent140.md)). Degree exhaustion is identical to Section 2; no midpoint theorem is used for these 750 pairs.

The remaining 78 cluster failures are solved independently by [odd_midpoint_descartes140.cpp](../sims/odd_midpoint_descartes140.cpp), blob 98dbf4e07771e3e43b39bac511e64e828dbc34fb. Construct exact h_+,h_- and remove the latter's zero at 0 of order s. Verify h_+ leading coefficient nonzero modulo the prime 1000000007 and gcd(h_+,h_+')=1 over that field by Euclidean division. This implies squarefree over the rationals. Count roots of h_+(-x) and x^(-s)h_-(-x) in x in (0,1), the latter corresponding by reflection to roots of h_+ below -1. Their common possible endpoint root at x=1 is counted once. For polynomial coefficients a_k of h(-x), its Bernstein coefficients on [0,1] are b_i=sum_{k<=i} a_k binom(i,k)/binom(n,k), with common integer scale n!. Variation of the Bernstein sequence is exactly Descartes variation after the change x=u/(1+u); 0 or 1 determines the exact open-interval count. When variation>1, split at 1/2 by de Casteljau addition, scaling the i-th interpolation level by 2^i, and the final control coefficients by the common factor 2^n. Divide out common powers of 2 to control size. A zero at the split is counted once, with simplicity certified by modular gcd. Repeat until every leaf has variation 0 or 1. All 78 terminate successfully; no unexplored interval contributes to the count. Positivity excludes positive real roots, so degree minus the exact negative real count gives the total nonreal count. This method has no reliance on a floating-point root solver or the small-circle hypothesis.

## 4. Replay and coverage

All four local sources were compiled/executed with exact arithmetic, and their Git object hashes match the push-triggered CI commit [d4e10b3](https://github.com/FlareZ123/sniper/commit/d4e10b3ec35f715fef694fa971fc93d6c4cd77f5), [run 49542463527](https://github.com/FlareZ123/sniper/actions/runs/49542463527). The coverage checker [odd_midpoint_coverage140.py](../sims/odd_midpoint_coverage140.py), blob 59f15b73e0c3b5c3db38e79dddd85bb4ea334225, requires exact set equality with all odd t below N0(d), no duplicate and no failed result. Local aggregation did the same set comparison across the 1539+750+78 cases, with zero missing, duplicates, or extras. Hosted replay is queued at checkpoint; no claim of hosted completion.

This is a full classification of all odd t in each fixed dimension 11,...,63, combined with the unbounded theorem. Independent review of the parity-free inherited midpoint saddle and this author-level contribution remains required; external priority HOLD. No original-problem count change.
