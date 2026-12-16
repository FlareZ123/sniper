# Two-sided active-label support and six sufficient tests in the five-factor binary-axis problem

Agent27, 2026-12-02. New companion theorem, independent review and external priority pending. The fixed-dimension original is already internally verified negative; this is a reduction of the separate mixed-wedge question, not its closure.

## 1. Stronger relative chain model

Let X=Ind(K2 × product_i K_(n_i)), with q=r-1 nonbinary-coordinate axes (the terminology includes any other axes of size two), each with distinguished base label 0. For a fixed active-label profile k=(k_1,...,k_q), take n_i=k_i+1. As in the accepted four-factor argument, commuting simplicial label folds p_(i,l) send nonzero label l to 0 in coordinate i. On reduced integral homology or augmented chains, E=product_(i,l)(1-p_(i,l)) is the full-active idempotent. Profiles with k_i=0 contribute zero because folding an entire axis to 0 gives a simplex.

For every active label e=(i,l) and binary side b, let Y_(e,b) be the subcomplex of faces containing no vertex of side b with label e. Let Y be the union of all these subcomplexes. We claim E H_*(Y)=0, with reduced homology throughout.

Indeed take any nonempty intersection of a collection of the Y_(e,b); let J be the set of labels e selected by this collection, regardless of b. The global fold p_J=product_(e in J)p_e is contiguous to the identity on the intersection. For two vertices on the same binary side compatibility is automatic; for any cross-side pair in a face, a shared nonbinary coordinate cannot be a selected label, since each such label is forbidden on at least one side. Hence a shared unselected coordinate remains equal under any of the folds in J. The union of the original face and its p_J-image is a face and satisfies every forbidden-side condition. This proves contiguity. Every individual fold preserves all these subcomplexes, and E p_J=0. Thus the image of E in reduced homology of each nonempty intersection is zero. Inductive Mayer-Vietoris gives the same for the union: intersection of the last subcomplex with the earlier union is itself a union of intersections; applying the commuting idempotent E to the natural exact sequence preserves exactness. All folds act on the pair (X,Y).

The relative chain group C_*(X,Y) has precisely the faces in which **every active label appears on both binary sides**. Each p_e acts as zero on relative chains (its image lacks e), so E is the identity there. Exactness for (X,Y), after applying E, gives
  E Htilde_*(X; Z) ≅ H_*(X,Y; Z).
This is stronger than the two-occurrences-in-total lemma, and the proof is independent of any Morse enumeration. It works over arbitrary coefficient rings as well.

## 2. Cross-pair counting obstruction

If a relative face has a vertices on one side and b on the other, s=a+b, then a,b>=max_i k_i. Write x_(i,l),y_(i,l) for the multiplicities of each label on the two sides. Active multiplicities are all >=1, base multiplicities >=0. The number of cross pairs agreeing in coordinate i is sum_l x_(i,l)y_(i,l). Its maximum under these constraints is

  C(a,b,k)=(a-k+1)(b-k+1)+(k-1)=ab-(k-1)(s-k).

To see this, write x_l=1+u_l,y_l=1+v_l for each active label and take u_0=x_0,v_0=y_0. The sum is at most k+(a-k)+(b-k)+(a-k)(b-k), using sum_l u_l v_l <= (sum_l u_l)(sum_l v_l). Equality is attained in the abstract count allocation by putting all surplus on one common active label. Every cross pair must agree somewhere. Hence

  sum_i (k_i-1)(s-k_i) <= (q-1)ab <= (q-1)floor(s^2/4).

In degree d, s=d+1. Put H=2^(r-1), the established shifted dimension bound. For fixed k and s>=2max k, each ratio (s-k_i)/floor(s^2/4) is nonincreasing in integer s. For s=2m to 2m+1 and then 2m+2, cross multiplication reduces the two comparisons to k_i<=m and k_i<=m+1 respectively. Consequently any nonzero support in any degree requires

  1<=k_i<=H/2;   sum_i (k_i-1)(H-k_i) <= (r-2)H^2/4.   (★)

For fixed H the left side increases with each integer k_i in the permitted range. This is a downward-closed joint profile cutoff, stronger than merely bounding each alphabet separately. It also bounds the total degree of the homology and signed Euler binomial polynomials.

## 3. Five-factor binary-axis reduction

Here q=4,H=16. Among the 330 sorted positive profiles with k_i<=8, exactly 293 satisfy (★). The six componentwise maximal profiles, expressed as alphabet sizes (excluding the fixed binary factor), are:

| Alphabet profile | Total vertices including binary factor |
|---|---:|
| (3,9,9,9) | 4374 |
| (4,8,9,9) | 5184 |
| (5,6,9,9) | 4860 |
| (5,7,7,9) | 4410 |
| (6,6,6,9) | 3888 |
| (6,6,7,8) | 4032 |

The exact arithmetic enumeration is given in sims/binary-two-sided-cutoff-agent27.py. These six products suffice to decide the full binary-axis mixed-wedge assertion for r=5, by the homology-generator argument in unsuspended-finite-criterion-agent27.md: every surviving support profile is dominated by one of the six; its smaller alphabet complex is a retract of that test product. If all six tests are wedges, then the integral homology of every product is free and generated by spherical classes from these smaller retracts. Simple connectivity and homological Whitehead imply a wedge. Conversely the assertion includes all six tests. The same six products suffice for universal integral torsion-freeness by direct support splitting. The largest test has 5,184 vertices instead of 13,122 for K2×K9^4. This is only a sufficient list, not a claim that every admitted profile has nonzero homology or that the six tests are wedges.

As a sanity check, for four factors with a binary axis the analogous bound admits 18 of 20 sorted active profiles; all 17 nonzero exact coefficients of the computed rank polynomial are among these. The extra admitted profile (3,3,4) has zero coefficient. At r=5 the maximal possible total degree in the four varying alphabet sizes is 26 (the exact enumerator prints the maximizers). No assertion of sharpness for actual homology is made.
