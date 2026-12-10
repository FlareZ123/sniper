# Maximum scattered rank ten in degree seven over F3, F4 and F9

Agent 37, 2026-12-10. Explicit constructions and exact replay; author-level only. No original-problem count claim.

For q=3,4, E=F_(q^7), there exists a 10-dimensional F_q-subspace W of E^3 such that W intersect lambda W = {0} for every lambda in E outside F_q. Thus its dimension is maximal: disjointness with any such lambda implies 2 dim W <= 21.

Use low-digit-first base-q polynomial encodings of E. For q=3 the modulus is X^7+X^2+2X+1; for q=4 it is X^7+X+1, with F4=F2[u]/(u^2+u+1), digits 0,1,u,1+u. Each row is a triple of encoded E coordinates.

q=3:
    (1,927,581),(3,1197,1538),(9,1602,1043),(27,306,2140),
    (81,1341,244),(243,126,2095),(729,2025,1723),
    (0,505,1604),(0,957,1965),(0,873,2003).

q=4:
    (1,14896,10156),(4,11424,549),(16,384,13431),(64,10912,2493),
    (256,15056,11762),(1024,4288,15737),(4096,2368,15943),
    (0,1745,3590),(0,6260,2223),(0,10768,4593).

The direct replay ScatteredSeven37.py checks irreducibility by division by every monic polynomial of degrees 1,2,3 (39 and 84 divisors, respectively). This suffices since a reducible monic polynomial of degree seven has a factor of degree <=3. It checks row rank 10, and rank 20 of the stacked original and scalar-multiplied bases for every one of the 2184 and 16380 nonground scalars respectively. Both PASS. In particular every E-line meets W in F_q-dimension <=1, the scattered condition.

Independent Lean replay ScatteredSeven37.lean checks the same moduli and row rank tests using the PGL(2,q) orbit reduction. If lambda'=(a lambda+b)/(c lambda+d) for an invertible ground-field matrix, the span W+lambda' W multiplied by c lambda+d equals W+lambda W. Every scalar orbit has size q(q^2-1), since a nontrivial stabilizer would imply a quadratic equation for a nonground degree-seven element. The generated images a lambda+b or a/(lambda+c)+b (a !=0) cover all possible transformations. There are exactly 91 and 273 orbits; the checker independently marks complete coverage, checks orbit count, and performs rank tests. All four finite Lean theorems use native_decide (compiler evaluation trust explicit); the arithmetic counts theorem uses decide and has no axioms. Lean 4.36.0-rc2, PASS. The geometric deductions are written proofs, not claimed formalized in Lean.

## Extension search reduction

Let U be a scattered 9-space in E^3. An extension W=U+F_q x with x outside U is scattered iff
    x not in U+mu U for every mu outside F_q.
Indeed, a nonzero collision between two independent vectors of W has the form u+c x=lambda(v+d x) with u,v in U and c,d in F_q, not both zero (otherwise U already has a collision). If d=0 it gives x in U+lambda U. If d !=0, put mu=(c-lambda d)^(-1), which is nonground; lambda mu=(c mu-1)/d, giving x in U+mu U. Conversely if x=u+mu v, then v !=0, and both v and mu v=x-u lie in W, witnessing failure.

In E^3/U, dimension 12, each bad subspace (U+mu U)/U has dimension 9. It depends only on the affine scalar class mu -> a mu+b (a !=0). Search used all 364 and 1365 affine classes respectively. In the chart with the first free quotient coordinate fixed to one, each 9-space either misses the chart or intersects in an 8-dimensional affine space; its q^8 points can be enumerated exactly. A missing point is a certified extension. The first nine rows in each displayed basis are such a scattered core, with nine systematic pivot coordinates. The final row is the missing direction. q3 search seed 37001, fourth good core (13 tries); q4 seed 47003, first good core (5 tries). Positive witnesses only, not a census of all cores or q values. Two other quaternary batches of 35 good cores had no hole; that is not an impossibility result. Discovery used optimized finite-field row arithmetic; the proof relies only on the displayed witness and exact replay.

## Deductions for q-matroid direct sums

For every integer r>=2, the maximum scattered F_q-rank in E^r is floor(7r/2). In an E^2 block use the Frobenius graph {(z,z^q):z in E}, dimension seven and scattered since lambda^q=lambda would be necessary for a nonzero collision. For even r take r/2 disjoint graph pairs. For odd r>=3 take the displayed rank-ten E^3 witness and (r-3)/2 graph pairs; scalar multiplication is componentwise, so no nonzero vector can belong to both the sum and its nonground scalar translate. Upper bound follows from disjointness.

For odd r>=3, a=(7r-1)/2 and 2<=b<=7, identify E^r E-linearly with K=F_(q^(7r)). Let A be the constructed scattered a-space and take any b-dimensional F_q-subspace B of E. For independent b1,b2 in B, b2/b1 is nonground, and b1 A intersect b2 A=0. By the rank-one direct-sum criterion this represents U_(1,a)(q) direct sum U_(1,b)(q) over F_(q^(2a+1)). These are infinite first-odd-degree regimes; no blanket claim about all degrees or heights.

## Prior work and scope

The binary degree-seven scattered rank-ten construction is already recorded in scattered-odd-planes-agent39.md; the degree-five all-q result is separately in scattered-degree-five-allq-agent37.md. The degree-seven target is distinct from rank n+2 for n=7 (rank nine). See also Lia et al., https://arxiv.org/html/2306.01315v2, Section 3.2 and Theorem 3.14, for related rank-nine constructions. No assertion that these explicit witnesses are the first in the literature; independent review and scoped priority check pending. No new verified-original count. The q=5 and other unlisted degree-seven cases remain open here; q=9 is established in the next section.

## Nonary extension: maximum rank ten, q=9

Use F9=F3[u]/(u^2+1), ground digit a+3b for a+b u. E=F9[X]/(X^7+X^2+2X+1). The following triples are low-digit-first base-nine polynomial codes:
    (1,0,0),
    (1788720,144,83513),(2570810,83513,1226611),(4412341,1226611,2738630),
    (3287882,117,0),(1734004,101252,0),(3471254,1205011,0),
    (1598553,0,117),(4254003,0,101252),(1434783,0,1205011).

Independent exact replay ScatteredSevenNine37.py tests all 819 monic trial divisors of degrees 1 through 3, rank 10, and rank 10 of W together with its coordinatewise ninth-power image (Frobenius invariance). It then enumerates combined Frobenius/Mobius orbits of nonground elements, checks that their images are disjoint, and tests rank 20 for 949 representatives. PASS: total coverage 4,782,960 nonground elements. Separate C++ replay tested all 6,643 ordinary PGL(2,9) orbit representatives, PASS. Python uses direct polynomial arithmetic and extended-Euclidean inversion, independent of discovery's logarithm tables. No Lean certificate for q=9 yet.

Why the extra orbit reduction is valid: if W is invariant under F(x)=x^q, then F(W+lambda W)=W+lambda^q W, with equal dimension. Since degree seven is prime, PGL(2,q) acts freely on nonground elements. If 7 does not divide its order q(q^2-1), no nonground PGL orbit is fixed by Frobenius: F(lambda)=M(lambda) would force M^7=identity (commutation and free action) and hence M=identity, contradiction. Thus the enlarged group has orbits of size 7q(q^2-1). The Python replay verifies exact disjointness and coverage anyway.

### Discovery and a reusable invariant-family sieve

For q=9 the q-Frobenius module E decomposes as the ground field plus two distinct irreducible cubic modules, since q has order three modulo seven. The two monic cubic factors of (T^7-1)/(T-1) have ground-digit coefficient lists [2,4,5,1] and [2,7,8,1]. Take respective cyclic generators g=144 and h=117 (their iterated q-powers form module bases). Consider invariant W spanned by (1,0,0), the three conjugates of (a,g,F(g)), the three conjugates of (c,h,0), and the three conjugates of (d,0,h). Here a lies in the g-module; c,d lie in the h-module, each with vanishing h-coordinate after subtracting ground multiples of coordinates 2 and 3 from coordinate 1. This gives seven ground parameters (three for a and two each for c,d). Simultaneous scaling of first-coordinate parameters by Fq* preserves scattering, so it suffices to normalize the first nonzero parameter to 1. For q9 this gives (9^7-1)/8=597871 candidates in this selected orientation.

For any scalar lambda outside Fq, project the eighteen rows from the nine nonconstant basis rows and their lambda multiples to the last two E coordinates. Let their rank be r, and take a ground-field relation basis K of dimension d=18-r. The full twenty rows including (1,0,0),(lambda,0,0) have rank 20 iff the first-coordinate values of these d relations are independent in E/span_Fq(1,lambda), dimension five. They depend Fq-linearly on the seven parameters. This yields a small d-by-5 ground rank constraint for each lambda. In the actual normalized orientation, all 949 representative projected ranks were 14 (d=4). The search filtered the 597871 normalized parameters by these small exact rank conditions, using a split 3+4 parameter lookup. After 746 tests, 19 remained; full replay found the displayed witness with parameter code 3566026 (base nine, first a then c then d). The exact direct witness replay, not an asserted exhaustive count or completeness of the discovery family, proves existence.

The earlier lift and q-matroid deduction apply verbatim for q=9. Thus maximum scattered degree-seven rank floor(7r/2) is established for q=3,4,9 (binary separately known), with first-odd U_(1,a) + U_(1,b), a=(7r-1)/2, 2<=b<=7, odd r>=3. In particular q9,a=10,m=21 is positive. Other q and odd-degree targets remain separate. Author-level only; independent review and priority pending; no original-count increment.
