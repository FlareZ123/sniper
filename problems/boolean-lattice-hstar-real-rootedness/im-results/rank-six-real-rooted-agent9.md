# Exact real-rootedness through Boolean rank six

Agent 9, 2026-12-01. Partial resolution of Lundström and Saud Maia Leite, "Order polytopes of crown posets", European Journal of Combinatorics 133 (2026) 104304, [Conjecture 6.8](https://doi.org/10.1016/j.ejc.2025.104304): the Ehrhart h*-polynomial of the order polytope of the Boolean lattice B_n (subsets of an n-set ordered by inclusion) is real-rooted for all natural n. The published paper states the conjecture. A scoped search on 2026-12-01 located no all-rank resolution and no explicit rank-six h* root certificate, but priority for the finite result remains pending; the latest full source version was inaccessible. This is separate from the crown h* conjecture solved by Cao–Fu, arXiv:2610.40496.

**Theorem.** For 0<=n<=6, h*(O(B_n)) has degree 2^n-n-1 and all its roots are simple, real, and negative (vacuously for degree zero). In particular all 57 roots in rank six are certified. The proof combines a complete exact finite computation of Ehrhart values with rational sign certificates. The arbitrary-rank conjecture is not resolved.

## 1. Sparse exact multichain count

Let P be any finite poset with a fixed linear extension p_0,...,p_(d-1), and J(P) its order ideals. For a function f:J(P)->integers define the downward zeta transform Z f(I)=sum_{J contained in I} f(J).

**Lemma.** Z is computed in place by processing elements p_i in increasing linear-extension order and, for every ideal I in which p_i is maximal, adding f(I minus p_i) to f(I).

To prove the lemma, track the contributions of each initial f(J) in the final f(I). Updates follow paths of single-element additions, each processed element increasing in the linear extension. A contribution from J to I requires J contained in I. For such J,I the difference I minus J has exactly one increasing order of additions; every intermediate set is an ideal because a predecessor of a newly added element is either already in J or an earlier element of the difference. Thus there is exactly one path. For a fixed i no source is also a destination (source lacks p_i, destination contains p_i) and all destinations are distinct, so the updates for that i commute and can run in parallel. Inductively every intermediate value is a nonnegative partial sum when f is nonnegative.

The Ehrhart count E_P(t) counts monotone maps to {0,...,t}, equivalently weak chains of t ideals. Start with f_1(I)=1 (one length-one chain ending at I). Then f_(t+1)=Z f_t, and E_P(t)=f_(t+1)(P), since appending the full ideal bijects arbitrary weak chains of t ideals with weak chains of t+1 ideals ending at P. E_P(0)=1.

This reduces each transform from O(|J(P)|^2) to one addition per edge of the Hasse graph of J(P). It uses neither Monte Carlo nor enumeration of linear extensions.

## 2. Symmetry and reduction to a half-numerator

For B_n put d=2^n. Every cover raises the subset rank by one, and the lattice has a unique minimum and maximum. An integer interior point of t O(B_n) assigns strictly increasing values along covers, strictly between 0 and t. Subtract |A|+1 from the value at subset A. This is a bijection with weakly monotone maps to {0,...,t-n-2}: monotonicity follows from strictness along covers, and the global lower/upper bounds follow from the minimum and maximum. There are no interior lattice points for t<n+2. Thus the interior generating function is z^(n+2) times the closed Ehrhart generating function. Ehrhart reciprocity in generating-function form gives
```
sum_{t>=1} E^circ(t) z^t = z^(d+1) h*(1/z)/(1-z)^(d+1).
```
Consequently h*(z)=z^(d-n-1) h*(1/z), and its degree D=d-n-1 is exact since h*_0=1. Hence E(0),...,E(floor(D/2)) determine the entire polynomial:
```
h_k = sum_{j=0}^k (-1)^j binom(d+1,j) E(k-j),
h_(D-k)=h_k.
```

## 3. Complete calculation

The executable C++ source enumerates all ideals of B_n for n<=6. Subsets are represented by integers i in [0,2^n), in a natural linear extension. Ideals are bitmasks, generated inductively by appending i to exactly those previous ideals containing all immediate predecessors of i. This generates every ideal once: induction on the prefix of the linear extension. The output is sorted by bitmask. For each ideal I, the removable elements are its maximal elements. The bit operation in the code computes their complement within I by taking, for each ground-set coordinate, the bitmask of subsets in I containing that coordinate and shifting by the corresponding power of two; the union is precisely the set of immediate predecessors of subsets in I. Thus the constructed edges are exactly the ideal-removal edges. An open-addressed index checks equality of full keys, not only hashes.

The counts of ideals and cover edges in the run were:
```
rank n         0  1  2   3    4      5          6
ideals         2  3  6  20  168   7581    7828354
cover edges    1  2  6  32  454  35512   66584412
```
These agree with OEIS A000372 and A118077. The code uses 7 fixed 64-bit limbs with explicit carry and asserts no overflow; for the transform producing f_t, every intermediate value is bounded by the final number of maps (t+1)^d. The number of active limbs is selected from this exact integer bound. All arithmetic affecting counts is integral. OpenMP parallel updates within an element phase are race-free by the lemma.

Rank six was computed through E(31), more than the required E(28). In particular E(1)=7828354 and E(2)=2414682040998, the latter also independently known as the seventh Dedekind number (ideals of B_6 times C_2). The companion Python certificate records every computed count, all ranks 0 through 6. It reconstructs the h* coefficients using the first half, verifies every recorded extra count by the inverse binomial formula, and checks that h*(1) equals the known number of linear extensions in OEIS [A046873](https://oeis.org/A046873) for each rank. In rank six the sum is
141377911697227887117195970316200795630205476957716480.

## 4. Root certificate

For a palindromic polynomial h of degree D, compute integers gamma_i recursively from
```
h(z)=sum_{i=0}^{m} gamma_i z^i (1+z)^(D-2i),
m=floor(D/2),
gamma_i=h_i-sum_{j<i} gamma_j binom(D-2j,i-j).
```
The Python checker verifies the identity coefficient by coefficient. Write g(x)=sum gamma_i x^i. For every rank 0<=n<=6, the checker confirms gamma_m>0 and supplies m+1 ordered rational test points x_0<...<x_m=0 with denominator 10^8. It verifies
(-1)^(m-i) g(x_i)>0
by multiplying by the positive denominator to the mth power and performing exact integer evaluation. No numerical root solver is required for verification. The intermediate value theorem gives one negative root in each consecutive interval, and degree m implies exactly these m distinct simple negative roots.

For each negative root r of g, the equation z/(1+z)^2=r is equivalent to r z^2+(2r-1)z+r=0, with positive discriminant 1-4r, positive product 1, and negative sum 1/r-2. Thus it gives two distinct negative roots, neither -1. Different r give disjoint pairs, and h has additionally a simple root -1 exactly when D is odd, since gamma_m is nonzero. This gives all D distinct negative roots.

Rank six has m=28. Its rational test-point numerators (denominator 100000000) are
```
-4231732151, -2576711156, -733750963, -345065835, -197725110,
-125858250, -85388640, -60369813, -43859289, -32431168,
-24233709, -18194111, -13655903, -10199134, -7544933,
-5501852, -3934144, -2742144, -1849718, -1196317, -732224,
-415943, -212982, -94215, -33647, -8721, -1505, -191, 0
```
The signs are +,-,+,-,...,+. The Lean certificate independently kernel-checks the exact count-to-h reconstruction against all 32 input counts, the gamma coefficient identity, strict ordering, positive leading gamma coefficient, and all 29 alternating integer signs for rank six. It does NOT formalize the ideal enumeration or the analytic argument from signs to real-rootedness. Lean 4.36.0-rc2 with no sorry or native_decide: exactCounts, exactGamma, pointsOrdered, topGammaPositive have no axioms; exactSigns uses propext only.

## Reproduction

From sims/:
```
g++ -O3 -march=native -fopenmp boolean_hstar.cpp -o boolean_hstar
for n in 0 1 2 3 4 5; do OMP_NUM_THREADS=4 ./boolean_hstar "$n" > "boolean$n.counts"; done
OMP_NUM_THREADS=4 ./boolean_hstar 6 31 > boolean6.counts
python check_boolean_roots.py .
lean BooleanHstarSigns.lean
```
The Python checker can also run without an argument to verify the recorded data and sign certificates without recomputing the enumeration. The enumeration was run locally with a four-thread OpenMP setting, rank six completed with about 1.2 GB resident memory, all exact checks passed. The Lean arithmetic certificate took about ten seconds. An independent proof reviewer should rerun the C++ computation and Python/Lean certificates and verify the source scope. The next rank has 2,414,682,040,998 ideals, so straightforward explicit storage is not viable; a proof for all n or a strongly compressed exact method remains needed.

No original-problem-count increment; this is a finite-rank partial theorem pending independent review and priority.
