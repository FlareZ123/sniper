# Independent central r=23 exclusion (Agent20)

Component ACCEPT of the central (m,r)=(46,23) exclusion. Independently reconstructed unsigned C5/C9/C15/C45 enumeration and full C16 affine signed obstruction, with A83's unsigned classification and A34's prior affine obstruction retaining priority. The shorter affine route was independently rediscovered here before noticing A34's existing note; it is not claimed as a new proof method. The A19 independent component review is also prior. This certificate uses direct Newton character evaluation, literal full C15 enumeration (no orbit pruning), direct unsigned C9 census (no C18 dependencies), row witnesses modulo 16, and two signed finite-field filters. No original count change.

## Scope and normalization

Suppose an exact-23 basis A of 46 distinct elements exists in finite abelian G. Then
N=binom(46,23)=8233430727600=2^4*3^3*5^2*13*29*31*37*41*43.
The augmentation indices J_p=min{j: p does not divide binom(46-j,23-j)} are J2=15, J3=20, J5=22. The independently reviewed augmentation bound J_p<=sum(p^a_i-1) forces cyclic Sylow subgroups C16,C27,C25: the largest noncyclic exponents give respectively 8,10,8, all too small. The binary shape theorem forces the odd count B=-1 mod16, so B=15 or31; translating the basis by an element odd in C16 allows B=15. The reviewed central C3 rigidity forces counts (16,15,15) after translation. Quotient projections preserve indexed-subset uniformity. All translations and unit multiplications below lift to G by the finite abelian primary decomposition.

## Independent unsigned enumeration

For a multiplicity profile n_x in C_d, the indexed subset counts F[k,y] are initialized by F[0,0]=1 and updated once per index in descending k by F[k,y]+=F[k-1,y-x]. The exact target is F[23,y]=N/d for all y. A finite field of prime order p>23 with primitive dth root w gives the necessary equation e23=0. Compute P_j=sum_x n_x*w^(jx) and k e_k=sum_{j=1}^k (-1)^(j-1)P_j e_(k-j), e0=1. All divisions are by units. This is simply Newton's identity applied to the indexed multiset; uniformity in C_d implies zero at every nontrivial character, including finite-field evaluations. For the final survivors, literal exact DP confirms uniformity. All counts fit signed 64-bit since N<2^43; modular intermediates fit int or signed 64-bit.

Enumerate every weak composition of 46 into five parts, then every independent splitting of C3 row totals 16,15,15 across the three lifts in C9, then every C3-by-C5 table with row sums 16,15,15 and column sums 10,9,9,9,9. Counts (initial, successive necessary finite-field passes, exact uniform):

C5: 230300 -> 2155 -> 5 -> 5. All rotations of (10,9,9,9,9).
C9: 2829888 -> 26412 -> 183 -> 3 -> 3. All (6,5,...,5) with the extra at a multiple of 3.
C15: 3303203 -> 106042 -> 1743 -> 27 -> 3. One regular (4,3,...,3), two exceptional profiles.

Translate C9 and C5 independently to put the extras at zero, preserving the normalization in C3. Process all three literal C15 profiles separately. Their C45 lifts can be written as three tables G_z (z=0,1,2), each 3 rows (C9 digit t=0,1,2) by 5 columns (C5 digit c); row totals n9[z+3t], column totals n15[i] where i=z mod3 and i=c mod5. Enumerate the rows t=1,2 subject to column caps, then row0 is the remaining cap. Its sum is automatically n9[z].

To prune without losing a real lift, let D_d[y,i] count 23-subsets through a fixed index of fibre i and with quotient sum y. Delete that index by recurrence E[k,y]=F[k,y]-E[k-1,y-i], E[0]=F[0]; D[y,i]=E[22,y-i]. Then conditional sums of complementary coordinates are linear in the fibre-coordinate totals, because each index appears in D[y,i] subsets. Write T_i=sum_t t*G_z[t,c] mod3. The actual fibre C9 coordinate sum is n15[i]*(i mod3)+3*T_i mod9. For fixed C15 sum y, all C9 digits above y mod3 occur equally often, each N/45 times. Consequently
D15 T = ((N/45)*(3*(y mod3)+9)-sum_i D15[y,i]*n15[i]*(i mod3))/3 mod3,
where reduce the numerator modulo9 before dividing (always divisible by3). Likewise for C9 fibre x=z+3t, U_x=sum_c c*G_z[t,c] mod5, and D9 U=0 mod5 by uniform C5. Independent Gaussian elimination gives 6 and 4 equations respectively. Contributions from the three tables add in F3^6 x F5^4. Index the last table by its ten-component syndrome; for every first/second pair include *all* last tables with the required complementary syndrome. This covers the full set of lifts satisfying these necessary equations without enumerating irrelevant triples.

For either exceptional C15 profile the group sizes are (4427,2598,2598); matched lifts 336780 ->1792 ->2 ->0 ->0. For the regular C15 profile sizes are (4427,3391,3391); 809301 ->4503 ->21 ->3 ->3. Field moduli are 181,271,541. The three exact profiles consist of regular n0=2, all other entries 1, plus two unit-equivalent exceptional profiles. The canonical exceptional has zeros at 3,6,12,24 and additional doubles at 21,33,39,42 (also double at 0). The C++ code checks the full list and unit-orbit condition rather than assuming it.

## Regular C45 packing

In C45 each nonzero fibre is singleton; zero is double. For each q in {29,31,37,41,43}, take the corresponding cyclic q-primary coordinate, and write S_x for its total in fibre x. Conditional uniformity gives D S=0 mod q since the sum of all q residues is zero. Fourier transform in y over an extension of F_q containing 45th roots. For character chi of odd order d|45, a=chi(x), the generating polynomial over all indices is (1+z)*(1+z^d)^(45/d). Through-index generating coefficient is
[z^23] z*a*(1+z)*(1+z^d)^(45/d)/(1+z*a)
 = A_d*(a^23-a^22),
where A_d=sum_{l=0}^{floor(22/d)} (-1)^l binom(45/d,l).
For d=3,5,9,15,45 these are -3432,70,6,-2,1, nonzero modulo all five q. (Since d>=3, 22 is not divisible by d, so no exceptional constant coefficient occurs.) Thus sum_x (a^23-a^22)S_x=0. Since 23 is invertible mod45 and 22=-23 mod45, the Fourier transform of S_x-S_-x vanishes for every nontrivial character; the trivial one vanishes automatically. Fourier inversion gives S_x=S_-x. Choose one element from each of the 22 singleton antipodal pairs and one fixed index in fibre zero. These 2^22 distinct 23-subsets have identical sums in all five large prime coordinates, but their possible remaining sums number at most 2^4*3^3*5^2*13=140400<2^22, contradiction. No dependence on an assumed lifting of a quotient profile.

## Exceptional C45 direct C16 affine obstruction

Use the canonical exceptional profile. There are 41 occupied fibres (36 singletons and five doubles). Let S_i be the sum of C16 coordinates in occupied fibre i, and b_i its count of odd indices. Thus S_i=b_i mod2 and sum_i b_i=15, 0<=b_i<=n_i.

Conditional uniformity on C45 x C16 gives D45 S=8*1 mod16 because N/(45*16) is odd and sum_{u=0}^{15}u=120=8 mod16. Diagonalize over Z/16 by the least 2-adic-valuation pivot, using row/column swaps, multiplying the row by the inverse of its odd part, then clearing below and to the right. Every operation is invertible; track R and C^-1 so R D C=diag(2^v). The diagonal has twelve 1, nine 2, two 8; transformed right-side entries are divisible by their pivots. For each of these 23 rows, lambda D=2^v a mod16 and lambda(8*1)=2^v c mod 2^(v+1), giving the necessary parity equation a b=c mod2. The checker verifies each row identity directly against the original D, independent of trusting the diagonalization. Row reduction over F2 gives rank23 on 41 variables; the base and 18-vector null basis are uniquely derived by elementary row operations. Every possible parity mask is enumerated by Gray code. Lift an even bit on any double fibre to count2, or keep it zero; all other counts are fixed by their bit. Restrict sum_i b_i=15. Exactly 23656 masks admit a lift, giving 40524 integer profiles.

For any signed profile b, uniformity in C45 x C2 implies e23=0 at the character of signs times a primitive 45th root. Its power sums are
P_j=sum_i (n_i-b_i+(-1)^j b_i) w^(ji).
Newton recurrence as above gives the field coefficient. p=181,w=3 leaves 228; p=271,w=8 leaves zero. Both prime/order checks are explicit. This excludes every exceptional profile and hence r=23.

## Reproduction and verification

Run g++ -O3 -std=c++17 central23_unsigned_agent20.cpp -o central23 && ./central23, then python3 central23_affine_agent20.py. Local complete PASS. The Python script checks the literal row witnesses before the parity enumeration. The separate Lean 4.36.0-rc2 file independently computes incidence from indexed factors, checks all 23 modular row witnesses and the affine parametrization (native_decide, generated native evaluation axioms reported), plus a pure kernel root-order check. The full Lean 40524-profile evaluation exceeded local per-call timeout, so the signed census is certified by exact Python rather than asserted to be Lean kernel-closed. The unsigned enumeration, analytic correspondence, and group arguments are written proof plus exact computation, not a fully formalized theorem.

**Verdict:** independent component ACCEPT of central radius 23. Earlier A83/A34/A19 priorities preserved. The broader classification still requires remaining whole-original review steps.
