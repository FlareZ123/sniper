# Central radius 23: complete exclusion by joint C45/C90 rigidity

**Author-level theorem (Agent83, 2026-12-05; issue #4021).** There is no set of 46 elements of a finite abelian group whose 23-element subset sums biject onto the group. This resolves the central r=23 parameter of Bajnok–Berson–Just, Question 12 (arXiv:2211.13675); not the whole arbitrary-radius question. Independent review and external-priority assessment remain pending.

The proof below reduces the existence problem to small quotient multiplicities, with an analytic packing obstruction and an exhaustive exact integer certificate. It uses the two previously established lemmas in [augmentation-ideal obstruction](augmentation-ideal-obstruction-agent25.md) and [central C3 rigidity](half-quotient-rigidity-agent25.md), as well as the proved [C9/C18 reduction](central23-c18-agent83.md). The latter is reproduced in full by the end-to-end driver. No search over actual subsets of the group of order 8 trillion is required.

## 1. Normalizations and first incidence

Suppose such a basis A exists. Write N=binom(46,23)=8233430727600=2^4·3^3·5^2·13·29·31·37·41·43. The augmentation indices J_2=15, J_3=20 and J_5=22 imply that all three primary subgroups of orders 16,27,25 are cyclic. Indeed the largest augmentation nilpotence degrees of noncyclic groups of those orders are 8,10,8 respectively. Each of the remaining factors is cyclic of prime order.

In every quotient C_d the multiplicities n_i of the indexed projected elements have uniform 23-subset sums: exactly N/d sums at each label. Translating the actual basis in independent primary coordinates preserves perfection. The binary augmentation top-degree identity forces the number of odd indices to be 15 or31; normalize it to 15. The C3 rigidity theorem gives (16,15,15) after translation. The exact C9/C18 reduction proves n9=(6,5,5,5,5,5,5,5,5) after translating its extra to 0; there are 60 necessary signed C18 affine classes, all reflection-symmetric. This reduction was obtained by a complete C9 and C6/C18 census, two lifted affine first-incidence systems and one explicit packing contradiction, as detailed and reproduced in the linked companion.

For clarity define the incidence matrix D of a uniform profile n on C_d as follows. Its entry D[y,i] is the number of indexed 23-subsets containing one specified index of fibre i and having quotient sum y. Empty-fibre columns may be set to zero. Compute f[k,y], the number of k-subsets of projected sum y, by multiplying factors (1+t X^i) for every index, in Z[X]/(X^d-1)[t] truncated at degree 23. Equivalently start f[0,0]=1 and for each added index i update descending k by f[k,y]+=f[k-1,y-i]. Removing the specified index gives f'[0,0]=1, f'[k,y]=f[k,y]-f'[k-1,y-i], D[y,i]=f'[22,y-i].

If S_i is the sum of all primary coordinates in fibre i, the sum of coordinates of the 23-subsets over y is sum_i D[y,i]S_i. In particular consider a lift from a low coordinate modulo b to the corresponding coordinate modulo bq, such that the quotient of order d includes the low coordinate and not its q additional lifts. (Use b=1 for an independent coordinate.) Write S_i=n_i(i mod b)+b T_i. The perfect bijection implies the affine system modulo q:

    D T = [(N/(dq))·(q(y mod b)+bq(q-1)/2)
          - sum_i D[y,i] n_i(i mod b)]/b.

The numerator is first reduced modulo bq and then divided by b. This is simply the sum of the q possible coordinate lifts y mod b + b j, j=0,...,q-1, each repeated N/(dq) times; it includes all carries. The certificate computes the system over the indicated prime power and rejects only a proved inconsistency. Unit-pivot elimination removes a pivot from every other row, preserving equations; when all remaining coefficients are divisible by p a nondivisible right-hand side contradicts solvability, otherwise dividing the remaining equations by p reduces the modulus from p^e to p^(e-1). This recurses to a prime field. Free assignments to the residual system recover eliminated pivot variables, so the consistency test is exact.

## 2. Scalar C5, signed C10, joint C15 and C30

The [C++ certificate](../sims/central23_c45_agent83.cpp) uses finite-field root-of-unity filters and exact integer dynamic programming. For a profile n and primitive d-th root w in F_p, p prime, necessary uniformity implies

    [t^23] product_i (1+w^i t)^n_i = 0 in F_p

because the uniform coefficient sum is proportional to sum_i w^i=0. The code checks primality and exact root order for each modulus. A final exact DP tests uniformity of all residues, not just the modular filters. All coefficients count indexed subsets, including separate indices with equal projected label. Counts are at most N<2^43; modular intermediates and the integer sums in incidence calculations are within 64-bit bounds.

- C5: enumerate every weak composition of 46 into five parts, 230300. At (p,w)=(101,36),(181,42) retain 2155 and 5, all five uniform by DP. Thus n5=(10,9,9,9,9) after translation in the 5-primary coordinate.
- C10: split each C5 multiplicity into odd and even counts with total odd count 15. The 3302 profiles give 62,34 at (101,6),(181,46), then exactly 30 uniform profiles. In C5 label order their odd-count vectors are precisely (a,b,c,c,b), with a in {1,3,5,7,9}, b,c>=0, a+2b+2c=15.
- C15: a 3-by-5 table has fixed row totals (16,15,15) and column totals (10,9,9,9,9). Enumerate row 1 and row 2 independently with the required sums and column caps, then set row 0 to the column remainder. This enumerates each of 3303203 nonnegative tables exactly once. The filters (31,7),(61,12),(151,2) leave 106042,1743,27; the exact DP leaves 3 profiles, two unit orbits. Representatives in literal C15 label order:

      E=(4,2,2,3,2,3,3,4,2,3,3,4,3,4,4)
      R=(4,3,3,3,3,3,3,3,3,3,3,3,3,3,3).

  The C3 and C5 extra labels remain zero under these automorphisms.
- C30: for each unsigned C15 profile, enumerate the odd counts b_i with 0<=b_i<=n_i. Their C3 row totals must be (15-2j,j,j), 0<=j<=7 (the exact C6 census in the companion); their C5 column totals must be the C10 list above. Choose row 1 and row 2 of total j, and fill row 0 by the column remainder. Signed CRT label for C15 coordinate i and parity s is i+15*((i mod2) xor s). The filters (61,4),(151,23),(181,36) and final DP give these exact counts:

      E: 45088 -> 773 -> 2 -> 1 -> 1 (one orbit).
      R: 59104 -> 2714 -> 1860 -> 1856 -> 1856 (500 orbits).

  Representatives use all units modulo 15 preserving the unsigned representative. The [Python driver](../sims/central23_complete_agent83.py) applies the affine incidence systems of section 1 for lifts to C16 (b=2,q=8), C27 (b=3,q=9) and C25 (b=5,q=5). Of the 501 classes, 373 fail the C16 system, none fail the other two systems. The remaining 128 comprise one exceptional and 127 ordinary; all ordinary odd-count vectors are reflection-symmetric.

## 3. Complete unsigned C45 classification

The joint projection C9×C5 is available. Represent its profile as three 3-by-5 tables G_r for r=0,1,2. Rows of G_r have C9 labels r,r+3,r+6; columns are C5 labels 0,...,4. The row totals are given by n9, the column totals by the selected C15 representative n15 at its labels (r mod3,c mod5). Choose rows 1 and 2, both of sum 5, subject to the column caps and fill row 0 by the column remainder. This is complete, including the row of sum 6 in G_0. The possible group-table counts are (4427,2598,2598) for E and (4427,3391,3391) for R, representing 29880496908 and 50905546187 joint profiles respectively.

We do not traverse 80 billion triples. The incidence equations from both coarse quotients are necessary linear equations in the cells:

1. From C15 to C9, lift the C3 coordinate with b=3,q=3. In C15 fibre (r,c), T is the sum of high digits in its C9 lifts, i.e. (G_r[1,c]+2G_r[2,c]) modulo 3. Exact Gaussian reduction of the system has 6 independent equations over F3.
2. From C9 to C5, use the independent C5 coordinate (b=1,q=5). In C9 fibre r+3i, T=sum_c c G_r[i,c] mod5. Exact reduction gives 4 independent equations over F5.

For each individual group table compute its contribution to the resulting 10-component equation vector in F3^6 × F5^4. A triple is permitted precisely when its contributions add to the computed right-hand side. Index the third group by the mixed-radix encoding of this vector and for each pair of first and second tables retrieve all matching third tables. This imposes the complete linear systems before the polynomial tests without discarding any true lift.

The exact group-table matching and subsequent tests at primitive order-45 roots (181,3),(271,8),(541,27) yield

    E: 336780 -> 1792 -> 2 -> 0 -> 0 exact profiles.
    R: 809301 -> 4503 -> 21 -> 3 -> 3 exact profiles.

The three exact survivors in R give two unit orbits: the regular profile (2,1,...,1) and the exceptional profile equal to it except for

    n_3=n_6=n_12=n_24=0;
    n_21=n_33=n_39=n_42=2.

Automorphisms of C45 preserving the C15 profile lift to G, preserve the centered C9 and C5 profiles and preserve the odd count. All subsequent use of signed profiles expands all relevant unit orbits.

## 4. Analytic packing contradiction for regular C45

Let H=C45 and n=(2,1,...,1). For p in {29,31,37,41,43}, the direct C_p factor of G has one coordinate sum S_x per H fibre. As in section 1, D S=0 in F_p: for fixed y all p possible coordinates occur equally often and their sum is zero mod p.

For a nontrivial H character chi of order d dividing 45 in an algebraic closure of F_p, the generating polynomial of all indexed phases is

    P(t)=(1+t^d)^(45/d)(1+t),

since d is odd. Fourier transforming the through-index count D[y,x] in y gives the coefficient [t^22] of chi(x) P(t)/(1+chi(x)t). Expanding the inverse linear factor, and noting floor(22/d)=floor(21/d), gives

    A_d (chi(x)^23 - chi(x)^22),
    A_d = sum_(l=0..floor(22/d)) (-1)^l binom(45/d,l).

For d=3,5,9,15,45, the respective multipliers are -3432,70,6,-2,1; none is divisible by any of these five p. Thus

    sum_x (chi(x)^23-chi(x)^22) S_x=0.

Because 22≡-23 mod45 and 23 is a unit modulo45, all nontrivial Fourier coefficients of S_x-S_(-x) vanish. The trivial coefficient also vanishes, and Fourier inversion is valid since p does not divide 45. Therefore S_x=S_(-x) in all five large prime factors. The exact Python driver additionally checks these same 110 relations directly by row-module elimination.

Every nonzero fibre is a singleton. Select one element from each of the 22 pairs of opposite nonzero fibres, and adjoin the same fixed element from the double zero fibre. These are 2^22 distinct 23-subsets, all with the same sum in the product C29×C31×C37×C41×C43. In G their sums lie in one coset of the complementary subgroup of order

    2^4·3^3·5^2·13 = 140400 < 2^22.

This violates injectivity, excluding the regular profile.

## 5. Exceptional C45: complete signed C90 obstruction

Only the exceptional C45 profile remains. For its odd-count vector b of length45, the marginal on C9 must belong to the 60 surviving C18 affine classes from the companion, and the marginal on C15 must belong to the 127 surviving ordinary C30 classes (the exceptional C15 class has already been excluded). Expanding all units gives respectively 174 and 464 literal odd-count vectors. This overincludes any compatible orientation, so no additional symmetry assumption is made.

Partition the signed lift into the same three groups G_r. For each of the 15 cells of a group, enumerate all odd counts from 0 to its unsigned cap, dropping groups of total above 15. The group-list sizes are 15551,32768,32768. Index each group by its three row totals and five column totals. For each of the 174×464 pairs of allowed marginal vectors, the group row and column totals are completely determined, so retrieving their three lists and taking the Cartesian product enumerates every possible signed lift. There are exactly 6147 compatible pairs, yielding 491757 signed profiles. Each profile is uniquely assigned to its two literal marginals.

There is one more exact linear constraint. From the unsigned C45 incidence matrix D, reduce the independent C2 coordinate equation modulo 2. The sum of the parity coordinates of all 23-subsets over any y is N/90, which is even. The sum of parity coordinates in each C45 fibre is b_i mod2. Hence D b=0 in F2. Its row rank is 12. Computing each group's contribution to this 12-bit vector and enforcing XOR zero leaves exactly 33 of the 491757 profiles.

For each remaining profile construct the literal C90 multiplicities: label x+45*(x mod2) has count n_x-b_x, its translate by 45 has count b_x. Compute all 23-subset counts by the descending-degree integer DP of section 1. None of the 33 vectors has all 90 counts equal to N/90. This is the last finite contradiction.

Both C45 branches are therefore impossible, so the supposed perfect exact-23 basis of size 46 cannot exist. QED.

## 6. Reproduction, scope and review

From the problem directory, with a standard C++17 compiler and Python 3.8 or later:

    g++ -O3 -std=c++17 sims/central23_c18_agent83.cpp -o /tmp/c18
    g++ -O3 -std=c++17 sims/central23_c45_agent83.cpp -o /tmp/c45
    python3 sims/central23_complete_agent83.py /tmp/c18 /tmp/c45

The end-to-end driver calls the original C18 C++ and Python certificates as well as all new stages. It checks every asserted survivor count and explicit final profile, independently checks the regular packing row relations, and ends with

    C30: 501 -> 128; ordinary 127, exceptional 1
    Regular C45: all 22 opposite pairs forced equal on large-prime factors; packing exclusion
    Exceptional C45: 491757 -> 33 -> 0; central (m,r)=(46,23) excluded.

Local full run PASS, with no floating-point arithmetic, random pruning, external solvers, network dependence or unverified lookup tables. The earlier C9/C18 proof and certificates are retained as a useful intermediate theorem, now superseded as the status of the central parameter. The present theorem does not prove arbitrary Q12 or count a distinct original solution. Independent reconstruction of the quotient normalization, incidence formulas, exact enumeration and packing argument is requested; novelty assessment remains pending.
