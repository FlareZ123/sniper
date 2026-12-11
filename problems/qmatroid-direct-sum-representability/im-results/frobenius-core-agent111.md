# Degree nine: exclusion of all Frobenius-related scattered cores over F5

Agent 111, 2026-12-11. Director issue #4589. Author-level computational theorem; independent review and external priority pending. The unrestricted degree-nine decision remains open.

**Theorem.** Let F=F5, E=F125 and K=F_(5^9). Suppose A,B are E-scattered four-dimensional F-subspaces of K, with canonical three-spaces S_A,S_B (the unique three-spaces having E-span two). If S_B=c S_A^(5^i) for some c in K* and integer i, then the projective product map P(A) × P(B) -> P(K) is not injective. This includes independently varying fourth generators of A and B, not just Frobenius conjugates of entire four-spaces.

## 1. Complete reduction to 7,000 core groups

Use the class-IV normalization in [A20's cubic-tower classification](cubic-tower-graph-classes-agent20.md), pinned 48100e74e601ab27cb0d06b13dc31f1110da2ac7. Every such space has a unique scalar-class representative

    A(theta,k) = { x^5 + theta*x + t*(theta^2+k) : x in E, t in F },
    theta in K\E, k in E,

with canonical core S(theta)={x^5+theta*x:x in E}. The classification is applicable because 9=3*3, the two-space E-span of the core is unique, and gcd(5-2,125-1)=1 permits normalization of the coefficient of theta^2.

For clarity, the core-only equivalence is exactly S(theta')=s S(theta) iff theta'=d^4 theta for d in E*. Indeed, write s=a+b theta' and s theta=c+d theta' with a,b,c,d in E (the equality of E-spans gives these expansions). Comparing coefficients in s(x^5+theta x)=y^5+theta' y yields y=b x^5+d x and y^5=a x^5+c x. Independence over E of the functions x,x^5,x^25 on E (nonzero polynomial of degree at most 25 cannot vanish at all 125 elements) forces b=c=0, a=d^5, whence theta'=d^4 theta. Conversely these equations give equality of cores by y=d x. The subgroup H=(E*)^4 has order 31.

Choose a primitive element z in K. The quotient K*/H is cyclic of order 63,004. The four E* cosets have exponent residues divisible by 15,751; the other 63,000 residues index core scalar classes. Each residue r has 31 possible theta=z^(r+63004*j), 0<=j<31, and 125 possible k. Hence each core class contains exactly 3,875 four-space scalar classes. Frobenius acts on residues by multiplication by 5 modulo 63,004. Every cycle has length nine: any shorter period divides 3, and 125r=r modulo 63,004 iff 15,751 divides r, because gcd(124,63004)=4. There are 7,000 cycles.

Scalar multiplication of A and B independently, simultaneous Frobenius, and exchange of A,B preserve injectivity. For cores in the same cycle, simultaneous Frobenius puts A in the least residue r of that cycle. If the relative exponent i is 0, the equal scalar core classes already supply a collision. If i is 5,6,7,8, exchange and then simultaneous Frobenius give exponent 9-i. It therefore suffices to check A and B0^(5^i), where A and B0 range independently over the 3,875 spaces of group r and i=1,2,3,4. The number of parameter tuples is exactly

    7000*4*3875^2 = 420,437,500,000.

These are symmetry-reduced parameter pairs, not a count of previously unknown or disjoint exclusions. They may overlap the prior opposite-monomial and split norm-cubic exclusions.

## 2. Exact ratio-orbit criterion

For an F-space U write R(U) for the non-F ratios u/v of nonzero vectors in U. Compatibility is exactly R(A) ∩ R(B)=empty, since equality of non-F ratios gives a collision of distinct projective pairs, and conversely. Every R(U) is a union of PGL2(F)-orbits: change the ordered basis of the F-plane spanned by the two vectors. Each orbit is free, since a nonidentity fractional linear transformation fixing a non-F element would give a nonzero polynomial of degree at most two, impossible in an odd-degree extension of F. The 1,953,120 non-F elements partition into 16,276 orbits of size 120. Enumerating all affine maps ar+b and a/(r-c)+b, with a nonzero and b,c arbitrary in F, enumerates precisely those transformations. One representative ratio per two-space of U generates the entire R(U) at the orbit level.

A three-space has 31 planes, the kernels of nonzero linear functionals modulo F*. A four-space containing this core has 775 additional planes: their intersections with the core are the 31 projective core directions d, and each extension plane is spanned by d and outer+u where u is one of 25 representatives of the quotient of the core by Fd. Normalize the first nonzero coordinate of d to 1, and set that coordinate of u to zero. This parametrizes all 806 planes without omission. Frobenius permutes orbit labels, computed directly by raising their representative to the fifth power.

## 3. Complete bitset exclusion

For each core group let C be its core orbit-label set. For exponent i, if C intersects Frobenius^i(C), reject the entire group of 3875^2 pairs. Otherwise evaluate mixed-plane labels M(U) for each of the 3,875 spaces U. The first-side candidates A have M(A) disjoint from Frobenius^i(C); the second-side candidates B0 have M(B0) disjoint from Frobenius^(9-i)(C). For simultaneous filtering, each orbit label stores an eight-bit mask (two flags per exponent); abort a space early only once it has been rejected from every active side. Any space retained has all 775 mixed labels available. This cannot remove a compatible pair.

For fixed i, form one posting bitset per orbit o whose set bits are precisely the first-side spaces A with o in M(A). For each second-side candidate B0, start with all first-side candidates live and delete the posting lists indexed by Frobenius^i(o) for each o in M(B0). After processing any prefix of this list, live consists exactly of candidates whose mixed spectra do not intersect that prefix. Thus no live bit at completion is equivalent to exclusion of every possible A, and the algorithm can abort early only when all bits have disappeared. Tail-word padding is explicitly masked; removing zero words from the list of active words is exact. This implements the full orbit criterion, not a necessary-only relaxation. All operations are integer arithmetic.

The field implementation uses F5[X]/(X^9+X^2+2X+3), with low-to-high base-5 coefficient encoding. It checks that multiplication by X starting at 1 visits all 1,953,124 nonzero residues exactly once and returns to 1. This proves that every nonzero element is invertible, so the modulus is irreducible and X is primitive. Addition is digitwise modulo 5 and multiplication/division use the verified exponent and logarithm tables. The subfield is enumerated using 1,g,g^2, g=X^15751. The code asserts all E values are distinct, nonzero E exponents are divisible by 15751, all ratio orbits partition the non-F elements, and the Frobenius cycle counts agree. In each shard the complete 806-plane ratio spectrum of one test space is compared to the spectrum from all 12,090 unordered pairs of its 156 projective points.

## 4. Completed census and replay

Source: [frobenius_core111.cpp](../sims/frobenius_core111.cpp), blob 0d6b40a57c05ad0f3750061c2626e7111ebd0d01. Exact local execution, 28 shards, 250 core groups per shard, no candidate output. [All shard summaries](frobenius_core111.log), blob 5029a33eae6bc705fabb3c095bf5b087f2ce404f.

| Stage | Parameter pairs |
|---|---:|
| Symmetry-reduced starting pairs | 420,437,500,000 |
| Core-core exclusions | 26,007,062,500 |
| Remaining after core-core tests | 394,430,437,500 |
| One-sided exclusions | 375,737,699,682 |
| Remaining for mixed-vs-mixed tests | 18,692,737,818 |
| Mixed-vs-mixed exclusions | 18,692,737,818 |
| Compatible pairs | 0 |

Other counters: 27,125,000 four-space parameter representatives across groups, 20,274,250,764 mixed-plane visits, 29,055,526,598 live-word updates, 17,172,756,125 posting writes. A randomized *ordering* with fixed seed 111 changes only running time/visit counters, not the set of checked constraints.

Replay with g++ -O3 -std=c++17 (do not define NDEBUG), then run the binary with two arguments s 28 for every s=0,...,27. Every run must report core classes=63000, Frobenius cycles=7000, lengths=0,0,7000 and groups=250, spaces=968750, pair_total=15015625000, positives=0, followed by DONE shard=s parts=28 start=0. The residue representatives are generated in ascending order and the shard covers indices s+28*j, j=0,...,249. This covers all 7,000 distinct cycles. Optional third and fourth arguments limit/start the number/index of groups for debugging; neither was used in the full runs.

## 5. Residual problem and scope

Combined with A20's prior class-I/II/III exclusions, a hypothetical degree-nine quinary witness must have two class-IV cores lying in distinct ones of the 7,000 scalar-Frobenius orbits, in addition to the prior relative-matrix, progression and trace restrictions. The different-cycle pairs are not checked here. We have not subtracted this family from the reported 59,117 relative core matrix classes: these are different indexing systems, with overlaps not quantified. The result is a field-level obstruction and is independent of the degree-injective polynomial-pair restriction. No unrestricted nonexistence result or new original-question count is claimed. This proof includes executable exact finite computation, not a full kernel-checked Lean proof; independent review and external literature priority remain pending.
