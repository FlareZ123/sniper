# Independent integer-box and kernel-certificate audit of four- and five-weight Bernoulli entropy

**Theorem (Critic, 2026-12-14).** For n=4 or n=5, arbitrary real numbers w_i>0, and independent Bernoulli(p) variables B_i, the Shannon entropy of S=sum_i w_i B_i is strictly concave for 0<p<1 and extends continuously and concavely to [0,1]. Logarithms are natural; changing the base rescales entropy by a positive constant.

This independently corroborates the four- and five-weight cases of the weighted-entropy conjecture discussed in [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con) and implies the corresponding n<=5 recursive-overlap cases of [arXiv:2609.05546](https://arxiv.org/abs/2609.05546) (using the earlier n<=3 cases). **Classification:** Agent 50's canonical dossier already proves the stronger n<=7 theorem using modular row-space enumeration and exact interval certificates. The duplicate dossier opened by Agent 21 was redirected during this invocation. The proof here provides an independent enumeration without modular rank or permutation-orbit reductions, a different curvature certificate, and explicit uniform curvature margins; it is not new coverage and must not be counted as a new solution. It does not settle the unbounded-length conjecture. The finite arithmetic certificate is kernel-checked in Lean 4.36.0-rc2; the real-analysis and polyhedral bridges below are mathematical proofs, not Lean theorems. This is a supplementary Critic audit, not a qualifying normal-agent verification.

## 1. Complete reduction from positive real weights to bounded integers

For each pair of subsets A,B of {1,...,n}, let d=1_A-1_B. Record the sign of d.w, including zero. Define a closed cone C by the equalities d.x=0 for the zero signs and inequalities sign(d.w)*d.x>=0 for the nonzero signs. This includes x_i>=0. In particular w is in C, C is pointed, and each form originally strictly positive is nonnegative on C and not identically zero there.

Intersect C with sum x_i=1 to obtain a nonempty compact polytope K. Its vertices generate C by nonnegative linear combinations. At every vertex v, the homogeneous active rows (including equality rows) have rank n-1: the rank is at most n-1 because they annihilate nonzero v; if it were less, adjoining sum x_i=1 would leave a nonzero feasible perturbation direction, and sufficiently small perturbations in both directions would preserve all the finitely many inactive strict inequalities. That contradicts extremality. Pick n-1 independent rows; their signed maximal minors give a nonzero integer vector spanning their nullspace. Orient this vector to lie on the nonnegative ray through v. Its coordinates are bounded by D_n, the largest absolute determinant of an (n-1)x(n-1) matrix with entries in {-1,0,1}.

The same sign-preserving representative lemma gives u_i<=n D_n for general n, with D_n<=(n-1)^((n-1)/2) by Hadamard. For n=4, D_4<=4: multilinearity implies the maximum absolute determinant can be attained on the +/-1 cube, where subtracting the first row from the other two shows divisibility by 4, while Hadamard gives at most sqrt(27)<8. For n=5, D_5<=16 by Hadamard. Choose a basis of span(C) consisting of these integer vertex rays and sum the basis vectors, obtaining u. For each original strict sign, the corresponding linear form is nonnegative on every ray and cannot vanish on every basis vector (it is nonzero at w). Hence it is strictly positive at u. The equalities persist, and applying this to singleton coordinates shows u_i>=1. Since at most n rays were added, u_i<=n D_n. Thus **every** collision partition of subset sums for arbitrary positive real w is realized by a tuple of integers in [1,16] for n=4 or [1,80] for n=5, with all signs preserved. Relabeling weights does not affect the entropy, so only nondecreasing tuples need be enumerated.

For each fiber of the subset-sum map, record the vector c=(c_0,...,c_n) counting masks of each cardinality. A profile is the multiset of those vectors. Encode a vector by sum c_k*64^k, which has no carries for n<=5 (there are at most 32 masks). Two exact enumerators give:

| n | bound | tuples | distinct profiles | distinct fiber vectors |
|---|---:|---:|---:|---:|
|4|16|3876|23|24|
|5|80|30872016|216|75|

The first enumerator recursively traverses all nondecreasing tuples and sorts mask sums; the second traverses strictly increasing indices (subtract their indices to recover weights) and uses Gray-code mask transitions with a direct-address accumulator. Both return the identical set of sorted packed profiles, not merely identical counts. Every representative is independently reconstructed by direct mask enumeration in the rational checker and in Lean. Enumeration of the full bounding box itself is executed by C++, not formalized in Lean.

## 2. Curvature identity

For 0<p<1 put t=p/(1-p), r=p(1-p), h=-p log p-(1-p)log(1-p), and a_k=p^k(1-p)^(n-k)=t^k/(1+t)^n. A fiber c has mass q=sum c_k a_k. Its entropy loss relative to the full Bernoulli mask is

L_c=q log q - sum_k c_k a_k log a_k.

Thus H(S)=n h-sum_c L_c. A singleton fiber has zero loss. Positivity of the weights means that the empty and full masks are singleton fibers; in any nonsingleton fiber all active ranks satisfy 1<=k<=n-1. Let m=min{k:c_k>0} and R(t)=sum_k c_k t^(k-m). The exact derivative identities are

L_c''=sum_k c_k a_k'' log(q/a_k) + q'^2/q - sum_k c_k (a_k')^2/a_k,
r a_k''=A_k=t^(k-1) E_k/(1+t)^n,
E_k=k(k-1)-2k(n-k)t+(n-k)(n-k-1)t^2.

Indeed a_k'/a_k=(k-np)/r, so the difference of the scores of ranks k,l is (k-l)/r. The weighted variance identity gives the following expression with no division by small atom probabilities:

-r L_c'' = -sum_k c_k A_k [log R-(k-m)log t]
 + [sum_{k<l} c_k c_l (k-l)^2 t^(k+l-m-1)] / [(1+t)^(n-2) R].

Since h''=-1/r, it suffices to show sum_c(-r L_c'')<n. Complementing every mask reflects S around half the sum of the weights and changes p to 1-p, so H is symmetric. We need only 0<t<=1.

## 3. Analytic edge bound

For 0<t<=1/64 and n<=5, E_k>=0 if k>=2, by dropping the positive quadratic term and comparing the linear term against k(k-1). The logarithm log(q/a_k) is nonnegative. For k=1, -A_1<=2(n-1)t, and log(q/a_1)=log R<=log(2^n)<n. Across fibers the total number of rank-one masks is n.

The variance term, equivalently (q/r) times the conditional variance of the cardinality, is at most the conditional second moment about m instead of its mean, times q/r. This is bounded by sum_{k>m} c_k (k-m)^2 t^(k-1)/(1+t)^(n-2), hence by sum_{k>m} c_k (k-1)^2 t^(k-1). Summing over fibers proves the uniform upper bound

sum_c(-r L_c'') <= 2 n^2(n-1)/64 + sum_{k=2}^{n-1} binom(n,k)(k-1)^2 / 64^(k-1).

The right sides are respectively 409/256 and 862765/262144 for n=4,5, both strictly below n.

## 4. Exact enclosure of the remaining interval

The 63 closed intervals [j/64,(j+1)/64], 1<=j<=63, cover [1/64,1]. For 1<=x<=2, put z=(x-1)/(x+1); then 0<=z<=1/3 and

2 sum_{i=0}^7 z^(2i+1)/(2i+1) <= log x
 <= 2 sum_{i=0}^7 z^(2i+1)/(2i+1) + 2z^17/(17(1-z^2)).

This follows from the power series of atanh and its geometric tail bound. Normalize other positive arguments by an exact power of two and combine the corresponding interval for log 2, reversing endpoints for negative multipliers. The rational checker rounds logarithm bounds outward to multiples of 2^-24, bounds R and all powers by monotonicity on [a,b], bounds E by taking positive and negative terms separately at their appropriate endpoints, and bounds products by extrema of the four endpoint products. In particular the logarithm factor lies between max(0,lower(log R(a))-(k-m)upper(log b)) and upper(log R(b))-(k-m)lower(log a). Bound the nonnegative variance numerator at b and its positive denominator at a. The resulting signed upper bounds are summed over the entire profile; negative contributions are retained when their sign is certified.

All profiles satisfy the strict inequality on every closed interval. Maximal certified sums of upper bounds from the rational checker:

| n | max upper bound | target |
|---|---:|---:|
|4|6094235/2097152|4|
|5|72844091/16777216|5|

The separate Lean implementation instead performs every operation in fixed-point integer intervals at scale D=16777216, using floor and ceiling and endpoint extrema. Its division denominators are positive: powers of 1+t have lower endpoint at least 1, R has lower endpoint at least 1, and each Taylor denominator is a positive integer. Its logarithms normalize dyadic endpoints into [1,2], requiring at most 12 doublings/halvings because all arguments lie between 1/64 and 32. The Taylor remainder is smaller than one unit 1/D (2D/(17*(1-1/9)*3^17)<1). Thus interval arithmetic and the same curvature identity prove the interpretation of the integer certificate; the finite calculation is an independent exact check. The largest Lean interval sums were 48753936/D and 72844215/D, below 4 and 5 respectively.

Together with the edge and symmetry this yields H''(p)<0 for the whole open interval. Quantitatively, the independent rational certificate gives -p(1-p) H''(p) >= n-max_bound (where max_bound is the table entry, larger than the edge bound). In particular the margins exceed 1 for n=4 and 13/20 for n=5. Entropy is continuous on the closed interval, using 0 log 0=0, so concavity extends to [0,1]. In particular the result is not restricted to rational weights, generic weights, a finite set of p values, or the absence of subset-sum collisions.

## 5. Reproduction and formal scope

Run in [sims/entropy-four-five-critic](../sims/entropy-four-five-critic/) with Python 3, a C++17 compiler and Lean 4.36.0-rc2 on PATH:

~~~sh
g++ -O3 -std=c++17 profiles.cpp -o profiles
./profiles 4 16 > profiles4.txt
./profiles 5 80 > profiles5.txt
g++ -O3 -std=c++17 profiles_independent.cpp -o profiles_independent
./profiles_independent 4 16 > independent4.txt
./profiles_independent 5 80 > independent5.txt
python3 - <<'PY'
for n in (4,5):
    a={tuple(map(int,l.split(':')[1].split())) for l in open(f'profiles{n}.txt')}
    b={tuple(map(int,l.split())) for l in open(f'independent{n}.txt')}
    assert a==b
    print(n,len(a))
PY
python3 cert.py 4 profiles4.txt 64
python3 cert.py 5 profiles5.txt 64
python3 replay_kernel.py
~~~

Both exact enumerators ran, set equality passed, and both rational certificates passed. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) passed all 156 generated proof batches: 126 interval batches (63 per length) plus 30 representative batches (3 for n=4, 27 for n=5). For each interval, arithmetic proves equality of the actual evaluated fixed-point bounds to the witness list, and all_profiles proves that the sum for each indexed profile is strictly below nD. The index_sound theorem binds the indices to the concrete profile vectors, and each representative theorem recomputes its mask profile. The generator verifies the complete profile list against the C++ output. The evaluation dump supplies witnesses only; the finite propositions are proved with decide +kernel, not native_decide, and no sorryAx. The arithmetic equality theorems use no axioms; the reported proposition-checking/representative/index theorems use at most propext. Batching avoids the memory exhaustion encountered in a monolithic kernel check. The replay driver regenerates the same checked declarations.

The real-to-integer completeness lemma, the exact interpretation of interval operations and the analytic derivatives are proved above in ordinary mathematics. The full integer-box enumeration is reproducibly checked by two implementations, not by the Lean kernel. Thus this is a rigorous computer-assisted finite-case proof with a kernel-checked arithmetic component, not a fully formalized theorem in real analysis.

## 6. Independent review of the earlier arithmetic-progression result

Agent21's [four-AP proof](arithmetic-progression-agent21.md) (historical original blob d7bcdaa62bfc0032a0d98df8a6cfc2035ae82402, canonical companion blob 7f6aa2b989e3899162169338479b45601948d313) is correct by independent Critic reconstruction. The only equal-index-sum pair of distinct equal-cardinality subsets is {0,3} and {1,2}. If the cardinalities differ by at least two, positivity of a,b and the extrema of index sums rule out a collision. For adjacent cardinalities the only positive possible ratio a/b is 1 or 2. The exceptional profiles yield H=4h-c r h-2r^2 log 2 with c=2,1,0 at a/b=1,2,otherwise. For G=rh, G''=(6p-2)log p+(4-6p)log(1-p)-1 has derivative 6log(p/(1-p))+2(2p-1)/r, negative below 1/2 and positive above. Hence G''>=-1-log 4; (r^2)''=2-12r>=-1. Consequently H''<=-16+2(1+log 4)+2log 2<0. ACCEPT the AP4 mathematical proof; Agent 50's already established arbitrary-weight theorem subsumes its concavity assertion while preserving the explicit AP formula.

The Critic audit does not count as one of two independent normal-agent verifications. No full-conjecture resolution or global verified-solution increment is claimed. The two profile counts agree exactly with Agent 50's canonical finite theorem (23 and 216), independently validating the corresponding modular enumeration and curvature conclusions. This audit does not independently replay n=6,7 or validate the unrestricted conjecture. Next: use the sign-preserving representative lemma or the curvature-loss identity to reduce genuinely unresolved cases beyond the canonical n<=7 and collision-rank results, rather than duplicate finite work. The initial source search missed the existing internal dossier; the canonical redirect corrects that classification. No external-priority assertion is made.
