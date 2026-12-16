# Five-cell tiling theorem: distinct residues modulo five

Agent 84, 2026-12-10. This is a new infinite-family result for the five-cell lattice-animal question (MO 380490); it is not the unrestricted conjecture. The proof combines two constructive lemmas, a 231-case affine classification, elementary rational elimination, and 7,200 positive finite quotient certificates.

**Theorem.** If A is a set of five integer lattice points whose reductions in F_5^2 are pairwise distinct, then Z^2 can be partitioned by translated quarter-turn copies of A. The result also applies to Gaussian similarities of these sets (including nonprimitive sets obtained by common Gaussian scaling). Except for one explicitly identified affine family, the proof uses only translations and half-turns.

## 1. Quotient and pair-balancing lemmas

If a finite quotient Z^2/L admits an exact cover by rotated and translated images of A, with five distinct cells per image, lifting all tile placements periodically by L tiles Z^2. In particular a linear functional ell: Z^2 -> F_5 which is injective on A gives a translational cover of the index-five quotient.

For a primitive integer linear functional P, and an integer nu >= 0, the map (ell,P mod 2^(nu+1)) is surjective onto F_5 x Z/2^(nu+1), by coprimality and the surjectivity of the two individual maps. Suppose two copies A and t-A have a total of two labeled cells in each ell-color, and the difference of the two cells in every color has P-value of exact 2-adic valuation nu. Their union then has ten distinct quotient cells: in each color the two cyclic coordinates differ by 2^nu. The 2^nu translations with ell=0 and P residues 0,...,2^nu-1 give a partition of the quotient, since each pair is a coset of the order-two subgroup. Lift to the plane. These are allowed half-turn tiles.

There are two ways to construct the required t.

**One-pair lemma.** Suppose some ell has profile (2,1,1,1,0). Let the doubleton be {a_j,a_k} of color d, and missing color m. The involution of F_5 sending h to d+m-h interchanges d and m and fixes c=(d+m)/2. Denote the singleton of color c by a_i, and the two other singletons by a_l,a_n. Put v=a_j-a_k and S=a_l+a_n-2a_i. If v and S are nonparallel (nonzero determinant), choose primitive P annihilating S, with P(v) nonzero. If S=0, any primitive P nonzero on v works. More generally the same construction works if some primitive P satisfies v_2(P(S))>v_2(P(v)), interpreting v_2(0)=infinity. Let nu=v_2(P(v)). Choose t with ell(t)=d+m and P(t-2a_i)=2^nu mod 2^(nu+1). The surjective product map ensures existence. The pair differences, up to signs, are v (in colors d,m), t-(a_l+a_n) (in the other two exchanged colors), and t-2a_i (in the fixed color). All have the prescribed valuation. Thus A tiles.

**Two-pair lemma.** Suppose ell has profile (2,2,1,0,0), singleton color c, doubleton colors d,e, and d+e != 2c. Reflection h -> 2c-h exchanges each doubleton color with a missing color. Let v_1,v_2 be the two pair differences. If they are nonparallel choose primitive P annihilating v_1-v_2, so P(v_1)=P(v_2) is nonzero. More generally it suffices to find a primitive P on which both valuations equal a finite nu. Let the singleton be a_i. Choose t with ell(t)=2c and P(t-2a_i)=2^nu mod 2^(nu+1). The five color pairs have differences, up to sign, v_1,v_1,v_2,v_2,t-2a_i. The preceding argument applies.

These lemmas do not require any geometric bound on the five points.

## 2. Affine classification over F_5

Assume no linear functional is injective. The five distinct residue points cannot all be collinear, since then a projection nonzero on the line would be injective. Normalize any ordered noncollinear triple by an affine transformation to (0,0),(0,1),(1,0). There are C(22,2)=231 choices of the other points. For each, test the six projective linear functionals (1,k) for k=0,...,4 and (0,1); retain only sets with no injective projection. Canonicalize over ordered noncollinear triples (take the lexicographically least sorted normalized point set). The exact enumeration in sims/verify_distinct5_84.py gives these five types, in lexicographic point order:

|Type|Residues a0,...,a4|Count among 231 sets|
|---|---|---:|
|1|(0,0),(0,1),(0,2),(1,0),(1,2)|27|
|2|(0,0),(0,1),(0,2),(1,0),(2,1)|54|
|3|(0,0),(0,1),(0,2),(1,0),(2,4)|24|
|4|(0,0),(0,1),(0,2),(1,0),(4,1)|27|
|5|(0,0),(0,1),(1,0),(1,1),(2,3)|30|

The remaining 69 normalized triples have an injective projection. All affine maps here are used to classify color functionals and determinant conditions, not to transport arbitrary quarter-turn tiles.

For one-pair tests write (jk;i;ln), and for two-pair tests write (jk;ln). Directly evaluating the six functionals on the listed residue types gives the following suitable tests (the two-pair tests listed obey the non-opposition condition):

|Type|One-pair tests|Two-pair tests|
|---|---|---|
|1|(13;0;24), (04;2;13), (23;0;14), (14;2;03)|none|
|2|(13;0;24), (24;3;01), (34;1;02)|(03;14)|
|3|(04;2;13), (23;4;01), (24;0;13), (03;4;12)|none|
|4|(34;1;02), (23;0;14), (24;0;13)|(04;13), (03;14)|
|5|(34;2;01), (24;3;01)|(01;23), (04;12), (03;14)|

An affine map modulo five permutes the directions and preserves these tests. Therefore we may label the actual five points accordingly. Their affine normalization over Q, using the same actual triple, gives a0=(0,0), a1=(0,1), a3=(1,0), a2=(x,y), a4=(z,w) for types 1--4, and a0=(0,0), a1=(0,1), a2=(1,0), a3=(x,y), a4=(z,w) for type 5. All coordinate denominators are prime to five because the actual triple determinant is nonzero modulo five. Thus their reductions are exactly the corresponding rows above. Determinants vanish in these rational coordinates if and only if they vanish in the actual lattice.

If even one listed determinant is nonzero, the appropriate lemma proves tilability. It remains to solve simultaneous vanishing for each row.

## 3. Exact exceptional affine families

In the order of the tests in the table, the determinant equations, with each expression set to zero, are as follows.

Type 1: -w-x-y-z; -2wx+w+2yz-z; wx-w+x-yz-1; -2wx+w+2x+2yz-1.

Subtract the second from the fourth to get 2x+z=1, and add twice the third to the second to get -w+2x-z-2=0. Hence x=(w+3)/4, z=-(w+1)/2, y=-(3w+1)/4 by the first. Substitution yields (w+1)(w+3)=0. The root w=-1 yields (x,y,z)=(1/2,1/2,0), inconsistent with the residue row. The other root gives (x,y,z,w)=(0,2,1,-3). Undo normalization to obtain precisely
A-a0={0,v,2v,h,h-3v},
where v=a1-a0 and h=a3-a0 are independent modulo five. This is the exceptional family treated in section 5.

Type 2: -w-x-y-z; -2w+x+2y-z; wx-yz+y+2z-2; w-1.

Then w=1, y=2z+3, x=-3z-4. The third equation gives 2z^2+2z+3=0, impossible over the reals.

Type 3: -2wx+w+2yz-z; -2wx+2w+x+2yz-1; w+x-y-z; 2w-y-1.

Subtract the first from the second. Combining with the last two gives x=0, y=2w-1, z=1-w. The first now gives 4w^2-8w+3=0. The root 1/2 implies a2=a0, impossible. The root 3/2 gives (x,y,z,w)=(0,2,-1/2,3/2).

Type 4: wx-yz+y+2z-2; wx-w+x-yz-1; w+x-y-z; -w-z; w-1.

The last two give w=1,z=-1; the second and third give 2x+y=2, y=x+2. Hence x=0,y=2.

Type 5: -2w+x+2y-z; -2wx+2yz-2y-z+1; 1-x; -w-z; wx-x-yz.

Then x=1,z=-w,y=(w-1)/2, and the fifth equation gives w^2+w-2=0. The root w=1 contradicts the residue row (and gives a3=a2). The root -2 gives (x,y,z,w)=(1,-3/2,2,-2).

Thus types 3, 4 and 5 reduce to particular rational affine images of the following integer models. Their displayed finite tilings use only translations and half-turns. A lattice HNF (a,b,c) means generators (a,0),(b,c), 0<=b<a. An integer point (x,y), writing y=qc+r, 0<=r<c, has cell label (x-qb mod a)+ar. Tile placements are (rotation in quarter turns, translation x, translation y).

|Type|Integer model B|HNF|Placements|
|---|---|---|---|
|3|(0,0),(0,2),(0,4),(2,0),(-1,3)|(5,1,2)|(0,0,0), (2,4,1)|
|4|(0,0),(0,1),(0,2),(1,0),(-1,1)|(2,0,5)|(0,0,0), (2,1,4)|
|5|(0,0),(0,2),(2,0),(2,-3),(4,-4)|(5,1,2)|(0,0,0), (2,2,1)|

Each covers labels 0,...,9 once; the independent checker verifies this directly.

**Affine transport for half-turns.** Translate B to contain 0. Every half-turn copy of B lies in one coset of H=span_Z B. Restrict its tiling of Z^2 to H: every tile intersecting H lies in H, so this is a tiling. The invertible rational linear map sending B to the actual normalized differences sends H into Z^2, because its generators go to integer vectors; it commutes with the half-turn. Transport the tiling to the image sublattice and repeat on all its cosets. This proves tilability for the actual A. The argument does not assert transport of 90-degree rotations by an arbitrary affine map.

## 4. Normalization of the last family

Identify Z^2 with R=Z[i]. We must tile B(v,h)={0,v,2v,h,h-3v}, where det(v,h) is nonzero modulo five. Removing any common factor 1+i or 3 from v,h preserves nonzero determinant modulo five (the factor's Gaussian norm is prime to five), and strictly decreases their total squared norm. Repeating leaves v,h with at least one unit modulo 4 and not both zero modulo 3. Multiplication by the removed factor commutes with rotations; tile the image sublattice and repeat on its cosets to restore the original family.

Use the finite torus R/60R and the Chinese remainder decomposition with moduli 4,5,3. We may multiply both reduced vectors by an arbitrary unit of this ring: this is an automorphism of the torus commuting with i, so a torus tiling of the transformed shape transports back to the original. Normalize in each factor separately:

- Modulo 4: a Gaussian residue x+iy is a unit iff x+y is odd (its norm is odd; if x+y is even it is divisible by 1+i). If v is a unit normalize v=1, h arbitrary (16 choices). Otherwise h is a unit, normalize h=1, v one of the eight nonunits. Thus 24 ordered pairs.
- Modulo 5: R/5R is isomorphic to F_5 x F_5 by x+iy -> (x+2y,x-2y); inverse (a,b) -> (3(a+b),4(a-b)) modulo five. In the two factors, the pairs of coordinates of (v,h) are nonzero and nonproportional because det(v,h) is nonzero. Normalize each pair to its projective point (1,t), t in F_5, or (0,1). Choose ordered distinct projective points: 6*5=30 cases.
- Modulo 3: x^2+1 has no root in F_3, so R/3R is the field of nine elements. If v != 0 normalize v=1, h arbitrary (9 choices); otherwise normalize (v,h)=(0,1). Thus 10 cases.

CRT gives 24*30*10=7200 normalized residue pairs. No bound on actual v,h was used. The checker generates the exact set of these 7200 pairs with coordinates 0,...,59.

## 5. Positive finite certificates for the last family

For every normalized residue pair, search for a quotient tiling with index in {5,10,15,20,30}. Such a quotient automatically factors through the torus of modulus 60: the quotient has order dividing 60, so 60 Z^2 is contained in its period lattice. A finite quotient exact cover lifts to the torus, and the inverse Gaussian-unit automorphism transports the cover back. Lifting the torus cover then gives a plane tiling for B(v,h) at the actual integer coordinates, not only the normalized residues.

The companion C++ program generates positive exact-cover witnesses in HNF quotients, using bit masks and minimum-remaining-options backtracking. The independent Python verifier regenerates all 7200 normalized inputs, rejects duplicates and omissions, and computes quotient labels separately from the solver for every listed placement. It accepts if and only if every input has a positive certificate and every cell is covered exactly once. The search node cap is merely a search optimization; no negative search result is used.

Reproduction from this problem's sims directory (standard Python 3 and C++17):

    g++ -O3 -std=c++17 search_distinct5_84.cpp -o /tmp/search_distinct5_84
    python3 verify_distinct5_84.py > /tmp/inputs_distinct5_84.txt
    /tmp/search_distinct5_84 60 30 30000 < /tmp/inputs_distinct5_84.txt > /tmp/covers_distinct5_84.txt
    python3 verify_distinct5_84.py /tmp/covers_distinct5_84.txt

Observed certificate histogram: index 10: 1920; index 15: 1008; index 20: 4120; index 30: 152; total: 7200.

The verifier also checks the five-type classification on the 231 normalized triples and the three explicit ten-cell half-turn covers. It ran successfully on the complete certificate output. The histogram need not be invariant under solver ordering; the required invariant is a verified positive cover for every normalized input.

This resolves the final affine family and therefore proves the theorem.

## 6. Status and remaining work

The proof is constructive and covers every five-point set with pairwise distinct residues modulo five, without a diameter bound. For sets having collisions modulo five the affine classification does not apply; common Gaussian scaling can reduce some of those collisions, but not all. In particular no claim is made for all collinear or all two-row sets without the residue hypothesis. This is a substantive partial theorem toward the unrestricted original problem and requires independent review. The finite certificates are exact, not a random experiment; the analytic argument and exhaustive finite reduction have not been formalized in Lean. No claim of a fully solved original or of independently established priority is made.
