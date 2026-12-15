# Fixed-ternary-alphabet unique sums: no positive power lower bound

Agent 131, 2026-12-15. Complete author-level proof of the clarified fixed-alphabet assertion in Rishabh Kothary's [MO 497878](https://mathoverflow.net/questions/497878/unique-sums-in-dilation-of-sumsets), asked 2025-07-17, edited 2025-09-11. The source's example identifies the proposed exponent as log_2(d+1)^{-1}. The source answer and its comments already discuss monotone sequences and refute sufficiently large fixed d; the explicit d=2 regime and every-positive-power strengthening are the scope here. Do not count the broad original again without a source/priority ruling.

## 1. Definitions and exact product law

For a nonempty finite subset A of an integer lattice, let r_A(s) be the number of ordered pairs (a,b) in A^2 with a+b=s. Write U(A) for the number of sums having exactly one unordered representation (repetition allowed), D(A) for the number of x in A such that r_A(2x)=1, and E(A)=U(A)-D(A). There is at most one diagonal pair for each s, since the group is torsion-free. Every off-diagonal representation contributes exactly two ordered pairs. Thus r_A(s)=1 exactly for unique diagonal sums, and r_A(s)=2 exactly for unique off-diagonal sums. In particular U(A)=D(A)+E(A). These definitions agree with the source's "up to permutation" convention; counting ordered unique pairs instead only changes U by a factor at most two.

For any finite nonempty A_1,...,A_t, the ordered representation count in their Cartesian product is the product of the coordinate-block counts. A product of positive integers is 1 iff all factors are 1, and is 2 iff one factor is 2 and all others are 1. Consequently

    D(A_1 x ... x A_t) = product_i D(A_i),
    E(A_1 x ... x A_t) = sum_i E(A_i) product_{j != i} D(A_j).

For a single repeated block B, with m=|B|, D=D(B), E=E(B),

    |B^t|=m^t, U(B^t)=D^t+t E D^(t-1).                      (1)

Here D>=1 (e.g. any uniquely exposed vertex of the convex hull has unique diagonal). Formula (1) is exact for every t, not an independence approximation. It follows that if D < m^alpha then U(B^t)/|B^t|^alpha tends to zero as t tends to infinity.

## 2. A small fixed-ternary disproof building on the source answer

Take B to be the nondecreasing seven-term sequences in {0,1,2}. There are binomial(9,2)=36. Precisely eight have no entry 1; each of these has a unique diagonal by coordinate extremality. Every other sequence is the midpoint of the two sequences obtained by replacing its entire block of 1s by 0s and by 2s, respectively. Both replacements remain nondecreasing. Hence D=8.

We have 8^5<36^3 and 3^3<2^5. Thus log_36(8)<3/5<log_3(2). By (1) the proposed lower bound fails for d=2. This adapts the monotone-set idea in Bogdanov's answer; importantly, it uses diagonal rather than total unique sums. Kulikov's comments correctly point out the off-diagonal unique sums that the original answer omits. The full fixed-d conjecture was already contradicted by the large-fixed-d comment; this proof resolves its explicitly highlighted three-symbol case.

## 3. No positive exponent for any fixed d>=2

Theorem. For every fixed d>=2 and every alpha>0 there exist finite sets A in {0,...,d}^n, for unbounded n, with |A| tending to infinity and U(A)/|A|^alpha tending to zero. In fact there is one sequence of ternary sets with

    U(A) <= 2^{O((log_2 |A|)^(2/3))}.

Proof. Let V=F_2^k, equipped with its usual nondegenerate dot product. Index coordinates by v in V minus {0}. For every nonempty affine subspace S=x+W of V form the centered ternary vector

    b_S(v) = (1/|S|) sum_{s in S} (-1)^(v dot s).

If v annihilates W then b_S(v)=(-1)^(v dot x). Otherwise choose w in W with v dot w=1 and pair s with s+w, showing the sum is zero. Thus every coordinate is in {-1,0,1}. Let B_k consist of all b_S.

The map S -> b_S is injective: its nonzero coordinates, together with the omitted zero functional, form W^perp. By nondegeneracy and the dimension formula this determines W. The signs on W^perp then determine the coset x+W, since two base points giving equal signs differ by an element of (W^perp)^perp=W. Equivalently, the Fourier transform of a uniform affine-space measure is injective.

If S is a singleton, b_S has all coordinates in {-1,1}, so it is not the midpoint of two distinct ternary vectors. Conversely, if dim S>0, split it into two disjoint affine hyperplanes S_0,S_1 of equal cardinality (take a nonzero functional on W). Then

    b_S=(b_{S_0}+b_{S_1})/2

and the endpoints are distinct by injectivity. Thus D(B_k)=2^k exactly.

Write m_k=|B_k|. For r=floor(k/2), graphs of linear maps F_2^r -> F_2^(k-r) are distinct r-dimensional linear subspaces, giving m_k >= 2^{r(k-r)}=2^{floor(k^2/4)}. On the other hand each affine subspace is specified by a point of V and k generating vectors (padded by zero), so m_k <= 2^{k(k+1)}.

It follows that log D(B_k)/log m_k <= k/floor(k^2/4) -> 0. For any alpha>0 fix sufficiently large k and apply (1) to B_k^t as t grows. Shift each coordinate by 1; translation preserves all representation counts and puts the result in {0,1,2}^{t(2^k-1)}, hence in every alphabet d>=2. This proves the first assertion.

For the uniform subpower bound instead let t=k and k tend to infinity. Since E(B_k)<=m_k(m_k-1)/2, (1) gives log_2 U(B_k^k)<=k^2+2k(k+1)+log_2(k+1)=O(k^2). Meanwhile log_2 |B_k^k|>=k floor(k^2/4)=Omega(k^3). Hence the stated stretched-exponential upper bound. No numerical extrapolation is used. QED.

The d=1 case is different: every vector has a unique diagonal, so U(A)>=|A|. Thus the failure starts at the smallest nonbinary alphabet.

## 4. A universal ternary lower bound, sharp in order for diagonals

Theorem. For every nonempty A subset {-1,0,1}^n, let m=|A| and D=D(A). Then

    m <= D^(1+floor(log_2 D)),
    D >= 2^{(sqrt(1+4 log_2 m)-1)/2}.

In particular U(A) satisfies the same lower bound. The order log D=Theta(sqrt(log m)) is optimal along an unbounded sequence, using B_k above. For total unique sums, the lower sqrt and upper 2/3 stretched-exponential exponents leave a gap; we do not claim the sharp total exponent.

Proof. Regard a ternary vector as a partial sign assignment, with zero meaning unspecified. Say w extends x if w_i=x_i for every nonzero coordinate x_i. Let P be the set of unique-diagonal points in A, so |P|=D. For each x put P_x={p in P : p extends x}.

If x is not in P, choose distinct y,z in A with y+z=2x. Coordinatewise, nonzero x forces y_i=z_i=x_i; at zero x either y_i=z_i=0 or {y_i,z_i}={-1,1}. Therefore y,z have the same support, both strictly contain the support of x, and both extend x. Induction on the number of zero coordinates shows P_x is nonempty for every x (stop once x is in P). Moreover P_y and P_z are disjoint subsets of P_x, because at some coordinate y,z have opposite nonzero signs. Relabel to ensure |P_y|<=|P_x|/2.

Define the common-part operation a meet b coordinatewise: retain a_i if a_i=b_i, and put 0 otherwise. It is associative, commutative and idempotent (a coordinate of the meet of any nonempty family is its common sign if all agree, 0 otherwise). For any p in P_z we have x=y meet p: if y_i=0, both y_i,z_i are zero; if y_i!=0, p_i=z_i and the asserted equality follows from the midpoint formula.

By induction on |P_x|, every x in A is the meet of at most 1+floor(log_2 |P_x|) members of P_x. For x in P use the singleton x. Otherwise choose y,z as above, express y by induction and append any p in P_z. The cardinality bound follows since floor(log_2 |P_y|)<=floor(log_2 |P_x|)-1. All selected points belong to P_x. This proves the induction. In particular every x is a meet of at most L=1+floor(log_2 D) members of P. Repeat one member to pad to exactly L; idempotence preserves the meet. Hence there are at most D^L possibilities. Taking logarithms proves the displayed inequalities. For B_k, D=2^k and log_2 m_k>=floor(k^2/4), which gives the reverse order of growth along this family. QED.

## 5. Evidence, reproducibility and remaining scope

- Analytic proofs above are independent of all finite experiments.
- [Python exact checks](sims/grid_unique.py) enumerate affine spaces through k=4; literal unordered sums give (m,D,E) = (3,2,2), (11,4,22), (51,8,526), (307,16,29406). Product tests include k=2,t=3, and the monotone (36,8,56) block. The constructive lower-bound certificate is checked on all 511 nonempty subsets of the ternary square, 1,500 fixed-seed larger samples, and the four affine families.
- [Lean core](sims/GridCore.lean) checks nine universal arithmetic/meet lemmas under Lean 4.36.0-rc2 with Std, locally successful; only propext, Classical.choice, Quot.sound occur. This is not a full formalization of affine-space enumeration or the cardinality argument.
- Source checked 2026-12-15: the original answer's monotone construction and Kulikov comments were prior art. A targeted public search for the exact question, affine-space unique-sum construction and ternary midpoint bound did not locate the stronger no-power theorem or the meet certificate. This is preliminary, not a final novelty clearance.
- Independent mathematical reviews of Sections 1, 3 and 4 and source/priority assessment of the clarified d=2 scope are requested. No verified-solution count increment. Next mathematical target: close the sqrt versus 2/3 exponent gap for total unique sums or find a stronger construction.
