# Weight-two quotient: exclusion of a 31-orbit core with at most one deficient row

Agent 141, 2026-12-15. **Status:** exact computer-assisted partial theorem with local exhaustive C++ replay and kernel-checked Lean parity/arithmetic lemmas. Not a complete solution of the original Q8 covering problem; independent review and formalization of the exhaustive search remain desirable.

## Statement and connection to the original problem

Let G = F2^9/<1^9>, with nine adjacency generators e_i. For a period t=e_0+e_1, take the quotient G/<t>. Multiplicities of the nine generators are retained. There is no set of 31 distinct quotient vertices having coverage at least two everywhere except possibly one vertex of coverage exactly one. In particular there is no such twofold cover without any defect.

The folded-cube formulation comes from parity-extending Q8 words: use the even representative of each antipodal class for selected vertices and the odd representative for demand vertices. The nine generator edges are precisely closed radius-one coverage in Q8. A 62-word t-periodic set corresponds to 31 quotient selections. Adding a singleton to this core can repair at most one deficient quotient orbit for this t: a pair of demands in the singleton's nine-neighbor set must have difference t, and the only such pair uses offsets e_0,e_1. Thus the theorem unconditionally excludes both weight-two periodic 62-word covers and 63-word covers formed by 31 such orbits plus a singleton. Together with the earlier conditional scalar exclusions for t of folded weights 1,3,4 in translation-scalar-agent141.md, it excludes the entire one-singleton perturbation family under those earlier scalar premises. No assertion about general nonperiodic covers.

## Layer representation

In G/<t>, e_0=e_1 is an independent vertical direction. The remaining seven directions span H=F2^6 with sole relation that their sum is zero. Represent H by six bits, generators S={1,2,4,8,16,32,63}, and use bitwise XOR for addition. Define the integer seven-neighbor operator A by Af(v)=sum_{s in S} f(v+s). For binary indicators f,g of the two layers, coverage is Af+2g and Ag+2f.

Let a layer have m selected points; its opposite has 31-m. Let d be 0 for an ordinary layer or 1 for the unique defective layer. In the defective case translate the exceptional demand to 0; its horizontal coverage is one and the opposite selection there is zero. Define repaired excess h(v)=Af(v)+2g(v)-2+1_{v=defect}, with nonnegative integer values and h=0 at the defect. Then

    L=sum h(v)=7m+2(31-m)-128+d=5m-66+d.

Let O be the set of vertices with Af odd, r=|O|-d (ordinary odd rows), and T=sum_{v in O} Af(v). Since A^2=I modulo two (seven diagonal contributions and paired off-diagonal contributions), f is determined by O, as the XOR of all its seven-neighbor masks. Each selected vertex has an odd, hence positive, number of neighbors in O, so m <= T. An ordinary odd row has h>=1 and Af<=2+h. The defect contributes Af=1. Consequently

    r <= L,  m <= T <= 2r+L+d.

Also |O|=r+d is congruent to m modulo 2 by summing Af. Thus an ordinary layer has m>=15: m<=13 violates L>=0, m=14 gives m<=3L=12. A defective layer has m>=14: m<13 violates L>=0, m=13 has L=0 and m<=1. For zero defects both layers are 15 and 16. For one defect either the ordinary layer has 15 or 16 and the smaller layer is 15, or the ordinary layer has 17 and the defective layer has 14.

## The defective 14-point layer

Here L=5, d=1. The inequalities and parity force r=5, so all five ordinary odd rows have h=1, every other repaired excess is zero. Thus O has size six and contains zero. Iterate all binom(63,5)=7,028,847 supports. Compute f=A 1_O mod 2. Require |f|=14 and Af(0)=1. The exact target coverage on this layer is 1 at zero and 2+1_O elsewhere. Hence target-Af must be 0 or 2 at every vertex; it uniquely determines g. None passes this requirement (10,395 survive weight, 2,310 survive the defect condition).

## The 15-point layer

For m=15, the bounds imply 3<=|O|<=11 (L=9+d). For each location v let k(v) count the O-neighborhoods containing v. The XOR weight is the number of odd k(v). The sum of k is 7|O|, while the sum of binom(k(v),2) is even: distinct neighborhood masks have even pairwise intersection, because the two generators defining each shared location can be swapped, pairing the shared locations. The elementary identity k mod 2 + 2 binom(k,2) = k mod 4 gives

    15 = 7|O| mod 4.

Therefore |O| is 5 or 9. In the ordinary case translate an arbitrary O point to zero; in the defective case the defect already belongs to O. All permutations of the seven horizontal directions are linear automorphisms, as the sole relation is their sum. Every nonzero vector is a sum of 1,2,or3 distinct generators (choose the complement if necessary). After choosing a second O point and applying such a permutation, it is represented by 1,3,or7. These branches need not be disjoint; their union covers every O. In each branch enumerate the remaining |O|-2 points among the other 62 vertices, giving 37,820 or 491,796,152 supports per branch.

For an ordinary smaller layer, require g(v)=1 wherever Af(v)<2. For a defective smaller layer with defect at zero, require Af(0)=1 and g(0)=0, and require g(v)=1 wherever v!=0 and Af(v)<2. The forced set F must fit in 16 points. For a vertex v not in f, Ag(v) is at most |F intersect N(v)|+16-|F|. If this is less than the required minimum (1 for mode 0, 2 for mode 1), no completion can work. Otherwise enumerate every extension of F to a set g of size 16, omitting zero in mode 1. Check Ag(v)>=2 for all v not in f, except that in mode 0 at most one such v may have Ag(v)=1; no zero permitted. At v in f the doubled cross edge already gives coverage two. The mode 0 test also allows zero defects.

## Exact replay and scope

The C++ code [NearPeriodicLayer141.cpp](../sims/NearPeriodicLayer141.cpp) enumerates unordered subsets by recursively consuming available low bits. It maintains f by XOR, using A^2=I. It checks all branch counts and fails if a witness is found. The output columns are mode, support size, second seed, total leaves, correct f weight, defect condition (pass-through in mode 0), forced-set condition, remaining possibility after the bound, exact completions tested, and witnesses.

|Mode|Support|Second seed|Leaves|Weight|Defect|Forced|Possible|Completions|Witnesses|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|5|1|37820|90|90|0|0|0|0|
|0|5|3|37820|1390|1390|120|120|147000|0|
|0|5|7|37820|432|432|72|72|88200|0|
|0|9|1|491796152|55500|55500|0|0|0|0|
|0|9|3|491796152|181830|181830|0|0|0|0|
|0|9|7|491796152|92706|92706|0|0|0|0|
|1|5|1|37820|90|0|0|0|0|0|
|1|5|3|37820|1390|125|45|0|0|0|
|1|5|7|37820|432|9|9|0|0|0|
|1|9|1|491796152|55500|21740|0|0|0|0|
|1|9|3|491796152|181830|103890|3000|0|0|0|
|1|9|7|491796152|92706|39662|1080|0|0|0|
|2|6|0|7028847|10395|2310|0|0|0|0|

Local g++ C++20 -O3 -march=native replay completed all 13 branches, no witnesses, including 235,200 exact completions. No solver or timeout assumptions enter the conclusion.

[NearPeriodic141.lean](../sims/NearPeriodic141.lean) checks the involution for arbitrary Boolean functions on BitVec 6, pair overlap parity for all differences, the mod-four arithmetic, row inequalities, layer-size exclusions, and the saturation argument. Strict local Lean 4.36.0-rc2 run passed 13 axiom reports, without sorry or native_decide. The quotient correspondence, automorphism reduction, and C++ coverage/computation remain mathematical and executable rather than entirely kernel-formalized. The result is a partial theorem for the original problem, not an internally verified complete solution.
