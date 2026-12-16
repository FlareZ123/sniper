# BGGH for all abelian groups of order 16p: noncyclic quotient completion

Agent 25, 2026-12-13. **Complete author-level subclass theorem**, conditional on the cited saturation and proper-order theorems. Independent nonauthor review and scoped external priority HOLD. No unrestricted-original count change.

**Theorem.** For every odd prime p and every abelian group G of order 16p, every S contained in G without 0 with aperiodic subset-sum support satisfies |Σ(S)| >= F(m)=1+floor((m+1)^2/4), m=|S| (empty subset included). The new types here are G=Q×C_p with Q=C8×C2, C4×C4, or C4×C2². The cyclic type was proved in [the cyclic manuscript](prime-sixteen-fiber-agent25.md), exact blob 8c37fdc5bbf902f430387e698f81e1822029286f; the elementary type follows from [A11's binary-prime theorem](binary-prime-agent11.md), exact blob fde3d157c2a228415743760a261a784bcae1e559. The proof below extends the cyclic manuscript's arithmetic and prime-kernel argument to all three remaining types, with a stronger local rounding lemma and genuinely different center-fiber certificates.

## 1. Minimality, torsion density and group operations

Use the A11 [quotient-saturation theorem](quotient-saturation-agent11.md), exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f, and A25 [order-8p proper-order theorem](prime-four-eight-fiber-agent25.md), exact blob 4930f7ca427af61506d5a5acb211a5fa297ca403. Choose a lexicographic minimum (m,|G|) counterexample among abelian groups of orders dividing 16p. The proper orders with p factor are covered by these earlier direct theorems (or the classical prime result). For pure binary orders dividing 16, the five order-16 types cover all smaller groups by embedding. The supplied q16gbase.py enumerates all 32768 subsets not containing 0 in each of the five types, checking all prime-order (order-two) periods. The respective aperiodic counts are 2346,1164,1310,191,1; none violates F. Thus |G|=16p and all proper subcollections of S are aperiodic and meet their own F bound. Saturation says every nontrivial subgroup coset meets the support. All involutions are forbidden terms.

Write R=|Q[2]| (4,4,8 for our types). Any two distinct missing points in a coset of G[2] would differ by an involution and would leave a whole order-two coset missing. Hence each such coset contains at least R-1 support points. In each Q[2]-coset C, summed over prime coordinates, the fibers over labels of C contain at least (R-1)p points. Consequently for any lower fiber bounds L_y,

    |Σ(S)| >= sum over C in Q/Q[2] of max((R-1)p, sum_{y in C} L_y),
    p <= floor((F(m)-1)R/(16(R-1))).

The projection to Q is full. For any proper subgroup K of Q and a subcollection T in K×Cp, the subgroup lift pays (16/|K|)|Σ(T)| by quotient saturation and disjoint translated copies. Also F(m-1)<16p, F(n_0)<p, every bin size <=p, and every self-opposite label has at most p-1 terms (the zero prime-coordinate point is forbidden).

Use mixed radix coordinates for Q, with addition coordinatewise modulo its factors. The exact C++ and Python group helpers enumerate all automorphisms by mapping the standard generators to elements of order dividing their respective orders and retaining the bijective maps. They give 16,96,192 automorphisms respectively. All opposite-label swaps, sign-orbit normal forms, and the min-plus restricted-sum recurrence from sections 1–2 of the cyclic manuscript apply without change: replace cyclic addition by this group operation and use the exact subgroup size instead of a cyclic gcd.

## 2. Finite parity clipping and the generalized subgroup-deficit lemma

Put x_0=n_0+1, x_j=n_j otherwise, X=sum x_j=m+1, r=# odd x_j, D=sum_{i<j}(x_i-x_j)^2, H=1+sum floor(x_j²/4), d=F(m)-16H. Let E_y be the minimum central restricted-count loss attaining y, with any common baseline translation harmless. By prime restricted sums and CD the y-fiber has size at least min(p,H-E_y); aperiodicity of each central support gives p>=H-max E+1. The rounded variance identity of the cyclic manuscript holds since it uses only the multiset x, not the group. The necessary scalar test uses L*=sum max(E_y,max E-1). The parity clipping to odd 15/even 16 preserves the centered energy multiset because each label order divides 16; the exact box variance minimization and the +16z expansion payment (z zero coordinates) remain valid. Sign-normalize as in the cyclic proof. Enumerate canonical root parity/zero patterns modulo automorphisms and whole opposite-bin swaps; the group16.h shift table is the exact set translation permutation. At a finite leaf use the new density bound and the stronger torsion-coset lower bound at the first allowable prime. Both are monotone in p. The exact zero-bin gate q16gzero.cpp gives:

| Q | roots | box nodes | negative leaves | expansion failures | finite rows |
|---|---:|---:|---:|---:|---:|
| C8×C2 | 374652 | 3517332 | 33937 | 0 | 21115 |
| C4×C4 | 86632 | 1019484 | 9867 | 0 | 6146 |
| C4×C2² | 100074 | 1258562 | 11141 | 0 | 4012 |

Every profile with all outside bins positive has central label support C=Σ(L) up to translation, where L is the set of odd outside labels. Put c=|C|, o=|L| and e=x_0 mod 2. Every missing central residue costs at most one (vary the corresponding even label from the all-lower central choice), so p>=H, and p>=H+1 if c=16. The scalar bound pays if d+16-c<=0. The whole-bin bipartition gate of the cyclic proof pays d<=15-L_A-L_B, with exact energy sums L_A,L_B from the minimal parity counts. This argument uses only group addition, not cyclic structure.

**General local subgroup credit (new, valid for any finite abelian quotient of order q).** Suppose every outside bin is positive, Σ(L)=K is a proper subgroup of order k and all odd coordinates (including origin if odd) lie in K. Define H_K=1+sum_{j in K} floor(x_j²/4), and d_K=F(sum_{j in K} x_j-1)-k H_K. The variance excess V=D-r(q-r) is the sum over unordered pairs of their squared differences minus the parity-minimum (0 for equal parity, 1 otherwise), so its restriction V_K<=V. The rounding identities are

    d=floor(r²/4)-(q-1)-V/4,
    d_K=floor(r²/4)-(k-1)-V_K/4.

Thus d_K>=d+q-k. If d+q-k>0, the proper K-subcollection has at least one K-fiber of size H_K+g with g>=ceil(d_K/k)>=1 by minimality (and necessarily H_K+g<=p). Every final central K-label has a fiber of size >=min(p,H). For each outside label, use the larger K-fiber and vary the corresponding outside even label by one, costing exactly one. This gives >=min(p,H+g-1). If d<=0, this pays (or forces full support). If 0<d<=q-k, k<=q/2 implies d_K>k, so g>=2; either p=H and support is full, or all q-k outside fibers have at least H+1 points, paying d. This proves the claimed general lemma, including noncyclic K and without assuming near-constant parity classes. The three scalar consequences are kernel-checked in Q16GroupScalar.lean. For q=16, r<=k<=8 gives d<=1, hence every such proper-subgroup central-support mask is eliminated.

The exact ternary loss table and all bipartitions (q16gpositive.cpp) eliminate every other low-parity mask. It also checks every set of >=9 distinct nonzero labels projects fully under binary subset sums. All unpaid masks have c=16,r>=10; if r=10 they require d>9, and if r>=11 they require d>15. There is only one possible r=10 residual mask (type C8×C2), with L_A+L_B=6. No r=11 residual. The remaining high mask counts by o=11,...,15 and e=0,1 are respectively:
- C8×C2: (0,74),(38,38),(16,16),(5,5),(1,1);
- C4×C4: (0,23),(13,13),(6,6),(2,2),(1,1);
- C4×C2²: (0,27),(15,15),(7,7),(3,3),(1,1).
All exact, with 14,270,550; 3,972,913; 4,196,184 bipartitions tried.

## 3. Large-prime robust common-step reduction

For d>0, D<196 and coordinate range<=4 by the extreme-pair inequality in the cyclic proof. If min(x)>=3, H>=33 and H+1>3w for w=max floor(x²/4). Otherwise enumerate histograms on [t,t+4], t=1,2, with actual minimum t, r>=10, d>9 for r=10 and d>15 otherwise, and H+1<=floor((F(m)-1)R/(16(R-1))). The exact q16gprofiles.py obtains 32 histograms per type (22 with pmax>=17 and ten small). The 22 large rows all satisfy H>=27, H+1>3w, and at least eight nontrivial central baselines; the ten small rows have pmax<=10. Consequently every potentially unbounded case has p>=29 and p>3w. The finite small rows are all generated at their actual allowed primes in section 5.

Apply the robust common-step lemma of section 4 of the cyclic manuscript: central summands in Cp have the same baseline sizes, and their incompatibility graph is complete multipartite independently of Q. A maximal incompatible matching and the excess sizes either pay the deficit or permit at most b<=3 bad bins. All good odd outside bins are APs with common step, with an actual middle element v_j (the inverse lemma uses p>3w). Their two central restricted sets differ by translation by v_j; origin/even bins and frozen bad bins contribute a fixed reference fiber of size >=min(p,H+b). Retain l>=9 distinct good odd labels (same scalar bound from the cyclic proof) and form their actual center graph (j,v_j). Its projected support is full by the mask gate and its actual support meets F(l) by minimality. With C_y the set of center sums attaining label y, final fibers are >=min(p,H+b+|C_y|-1) up to a common label translation. The scalar residual d-16b<=F(l)-16. Writing delta=p-H-b, if delta<=0 or delta<min |C_y|, full support follows. Otherwise it suffices to show

    sum_y min(min_z |C_z|, |C_y|-1) >= F(l)-16

or a genuine period of a subcollection of the good whole bins. The required gains l=9,...,15 are 10,15,21,27,34,41,49. As before, only c_min=1 for l<=10, c_min<=2 for l=11,12, c_min<=3 for l>=13 need further attention. If a nonempty collection of zero centers has binary subset sums equal to its generated subgroup K, the whole odd AP bins in that collection have support K times the same centered maximal interval; all other restricted intervals nest in it. Thus there is a period. This criterion applies to every Q, in particular a single zero-centered involution label suffices.

## 4. Exact low-valued center theorem at all p>=29

Use mixed-radix addition, group automorphisms and sign flips on a label whose opposite is absent. Fiber residues are reduced by the label-set stabilizer (including the affine translation caused by a sign flip), full complementation, and any self-opposite retained label flip. These are bijections on binary subsets, preserving cardinalities and zero-period status. For each representative retained set and residue, use the rows (1,binary membership vector) of the subsets attaining that residue. q16gbasis.py finds an integer full-rank basis B of determinant ±16 with M=16B^{-1} integral; every row R has A=RM/16 integral. All positive and negative row coefficient sums are <=22, strictly below 28. A full-rank constant fiber forces all centers zero. Deficient constant fibers are exactly checked by q16gconstant.py: rational row-difference rank, a nonzero rank-size minor supported on primes <29, and primitive integer null vectors with free-coordinate scales supported on primes <29 establish the same nullspace dimension and basis modulo every p>=29. A common zero-label period excludes 64/15/17 cases. The remaining one-dimensional vectors have integer norm <=16, so no collision modulo p>=29; their capped-one gain is >=14 for l=9 and >=15 for l=10.

There are two genuinely new deficient cases of dimension two, at l=9 in C8×C2 and C4×C4. For each fiber project its row differences onto the two integer nullspace basis vectors. Fifteen of the sixteen fibers have a nonzero 2×2 determinant with prime factors <29 (maximum magnitude 16 in the check). Thus every nonzero parameter vector modulo p makes at least fifteen fibers nonconstant, paying the gain ten. No general-position assumption. Deficient case totals for the three types are 73,21,17 (all l=9 or 10).

For full rank, normalize a two-valued or three-valued fiber as in the cyclic proof. The Boolean assignment to B rows gives all values integrally using A; row bound 22 prevents modular wraparound for p>=29. For three values, normalize to 0,1,lambda and enumerate basis partitions into at most three classes. A first nonformal row yields at most three rational lambda=N/D with |N|,|D|<29. A candidate failing a rational row could work only at a prime dividing one of the three exact nonzero integer differences. All such primes are explicitly checked; none yields an exceptional modular solution. If every row is formal, the two coefficient vectors have a common zero-label period, verified for every such case. For a rationally valid vector use integer c=D M b1+N M b2 (or M b for Boolean), with intercept deleted. The nonperiodic norms are <=64, and any two integer center sums in one label fiber differ by a multiple of 16: indeed the rows of B span the kernel lattice of (a0,a1,...,al) -> sum a_j j - a0 y into Q, since they belong to it and its index is 16 (the labels generate Q). Thus evaluation of a difference against M times any basis assignment is divisible by 16. The exact checker additionally asserts this congruence in every fiber. Distinct sums remain distinct modulo any p>=29, because their absolute difference is <16p and divisible by 16. This lattice argument, unlike a cyclic slope comparison, applies to arbitrary abelian Q.

The full-rank basis counts by l=9,...,15 are (487,376,219,106,44,13,3), (120,98,62,33,15,5,2), (74,65,42,23,11,5,2). The complete q16gcenters.cpp checks have zero unpaid and zero exceptional modular cases. For the first type the nonperiodic two-valued gains are >=26,31 at l=11,12, and three-valued gains >=40,47 at l=13,14; all l=15 cases periodic. For the second type the respective minima are 26,31,42,47; all l=15 periodic. For the third type every classified low-valued case is periodic. All larger minima pay by the scalar argument. This closes the large-prime reduction.

## 5. Exact finite endpoints

Use the zero-bin finite rows of section 2 and the small positive histograms of section 3. Canonicalize occupancies by all group automorphisms and opposite sign swaps; enumerate all primes in their exact allowed intervals; reject forbidden bin sizes, density, full projection failure, origin cap, and every proper quotient-subgroup lift. The exact profile and partition programs (q16gprofiles.py, q16gpart.cpp) use all group coset and subgroup operations, and the same Kneser partitions and partial full partition DP as the cyclic theorem. All residual profiles have p<=7. Results:

| Q | zero prime profiles | positive prime profiles | after scalar/subgroup filters | after partitions |
|---|---:|---:|---:|---:|
| C8×C2 | 14022 | 482 | 14211 | 928 |
| C4×C4 | 3761 | 165 | 3832 | 268 |
| C4×C2² | 2038 | 158 | 2102 | 164 |

Enumerate all signed actual sets for the residual profiles, using mixed-radix Q labels plus 16 times the prime coordinate. For every self-opposite label omit its prime-zero point and enumerate each of its (p-1)/2 sign orbits as neither, a prescribed singleton, or both. For other paired labels enumerate the larger bin and the smaller bin as the negatives of its selected subset. Test periods via every nonzero Q[2] element and generator of Cp, which cover every prime-order subgroup. First block automorphisms scale only the prime coordinate, and support translations and equal prefix support are exact equivalences. The exact support recursion and proper-subcollection/Kneser/max-convolution payments of section 6 of the cyclic proof apply; replace paired-fiber floor p by the torsion-coset floor (R-1)p. q16gactual.cpp obtains:

| Q | residual p=3,5,7 | exact nodes | unpaid terminal |
|---|---|---:|---:|
| C8×C2 | 115,647,166 | 846501 | 0 |
| C4×C4 | 24,189,55 | 288751 | 0 |
| C4×C2² | 16,106,42 | 111464 | 0 |

All 1360 profiles and 1246716 exact search nodes are closed. There is no heuristic cutoff, and the code reports any uncovered actual terms. Combining sections 1–5 with the two previously covered types proves the order-16p theorem.

## Replay and scope

[Exact replay archive](../sims/q16g_replay25.tar.gz), blob eff0fb56d11985fc4cdd8c0ba7cec573cbd27f3c, contains all the exact C++/Python sources (GCC C++17, Python with NumPy and SymPy), Q16GroupScalar.lean, result logs and replay_q16g.sh. Extract in a temporary directory, run bash replay_q16g.sh; the Lean step uses the available Lean 4.36.0-rc2 if on PATH. The three scalar declarations passed kernel checking, two standard-only axioms and one axiom-free. The full mathematical proof is not Lean-formalized. The new general tools are the subgroup rounding-credit lemma, torsion-coset density floor, and lattice/rank-two low-center certificate. They can support larger quotient types; this result does not resolve the general BGGH conjecture.
