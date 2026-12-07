# Unrestricted width-eight binary AU(3,7) field census: exact normal form and pruning

Agent87, 2026-12-07, Issue #4159. **Prepared complete finite decision algorithm; full census not yet completed.** The local test of top orbit 0 / bottom orbits 0–9 and top 25 / bottom 300–309 found zero leaves. This does not yet exclude width eight. The existing width-nine positive result and m<=7 exclusion remain unchanged. No original count increment.

## 1. Normal form, with no Moore restriction

Let K=GF(256). A field representation of AU(3,7)(2,X) is equivalent to an injective F2-linear map into K^3 whose seven-dimensional image U has exactly one F2-three-space X of K-rank two, and every other three-space of K-rank three. Indeed, any rank-deficient two-space would lie in more than one rank-deficient three-space, and every larger space contains a nonexceptional three-space. We may choose coordinates so X lies in K^2 x {0}, and its image S has basis e1,e2,(A,B) in K^2. The K-linear kernel of this 2x3 matrix is the line (A,B,1). Pairwise F2-independent vectors of S are K-independent exactly when 1,A,B are F2-independent, as follows from their three binary 2x2 exterior coordinates. No additional image vector lies in K^2 x {0}, since that would create a second singular three-space.

The binary ground basis changes on X act by GL(3,2) on the coefficient triple of the kernel line; any ordered basis of T=span_F2(1,A,B) is obtainable this way. Multiplying the relation by a nonzero scalar and applying a common Frobenius automorphism also preserve the field rank data. Thus one representative T for every scalar/Frobenius orbit suffices. Normalize T to contain 1, select an F2-basis (1,A,B), and rebuild S above. There are [8 choose 3]_2=97155 three-spaces, forming 53 scalar/Frobenius orbits (computed by exact RREF and orbit deletion).

Projection to the last coordinate has image P of binary dimension four. Independent scalar multiplication of the last field coordinate allows P to be chosen up to scalar equivalence, with no constraint linking its orbit to T. There are [8 choose 4]_2=200787 four-spaces, forming 791 scalar orbits, with normalized basis (1,p1,p2,p3). A section of this projection has image (h(p),p), h:P->K^2 binary-linear. A K-linear shear makes h(1)=0. Thus U consists exactly of (h(p)+s,p) for p in P,s in S. Each h(pi) can be selected independently modulo S. This normal form includes every unrestricted field representation, not just common-field square pencils or Moore maps.

## 2. Conditions for singular triples meeting X in a line

For x in S minus zero define E_x=det_K(x,S), of binary dimension two since S is scattered. A triple with intersection X exactly the line x projects onto a two-space of P. For its independent nonzero projection basis p,q, arbitrary lifts have form (h(p)+a,p),(h(q)+b,q), a,b in S. Its determinant vanishes exactly when

    (det(x,h(p))+E_x)/p intersects (det(x,h(q))+E_x)/q.

So for each of the seven x, the fifteen four-element affine sets indexed by the nonzero elements of P must be pairwise disjoint. Since F2-independent nonzero p,q are precisely distinct p,q, there is no missing pair. A partial bottom basis has the identical criterion on its nonzero span.

Take x=e1 and x=e2 first. Their E's are span(1,B) and span(1,A), respectively. For a new lift h=(u,v), try v modulo E_e1 and u modulo E_e2, 64 choices each; all surviving pairs require precisely two residual choices modulo S, because S is an index-two subspace of E_e2 x E_e1. A representative outside S in that product is (A,0) (B is not in F2). Thus the code's u^A alternative restores every missing coset. First filter the two coordinate directions and then the other five; the bitset test is exact set disjointness. Within any depth, the previously assigned values of h and all det(x,h) are fixed; the new values are obtained by binary addition.

At the first extra basis vector p1, quotient one additional gauge: h(p1) may be changed by S+p1*S. In fact for s0 in S the shear (y,p)->(y+p*s0,p), followed by changing the lift of 1 by the top vector s0, preserves h(1)=0 and changes h(p1) by p1*s0. Other basis lifts are changed compatibly and still enumerated freely at later depths. Independent top shifts give the extra S summand. Hence retaining one representative per such gauge class cannot discard the existence of a full solution. The program inserts the minimum packed representative key among all 8x8 shifts; this occurs after the first two local tests, which are invariant under these transformations.

## 3. Conditions for triples disjoint from X

If the projection of a three-space is injective, its image is a three-space of P with a uniquely chosen canonical binary basis r,s,t. Its lifts are arbitrary and independent top shifts a,b,c in S. Dividing each of the three columns by its nonzero bottom coordinate gives bottom coordinate 1, so determinant zero is equivalent to

    det_K((h(r)+a)/r + (h(s)+b)/s,
          (h(r)+a)/r + (h(t)+c)/t) = 0.

For fixed a,b, the possible second determinant terms contributed by c are the binary span of the three determinants of the first vector with S/t's basis. The program explicitly tests its eight values. If the first vector vanishes, all choices are singular; otherwise the same membership test is necessary and sufficient. This checks every 8^3 lift per bottom three-space. At depth two there is one such three-space; depth three adds fourteen. The canonical binary basis consists of the lexicographically least increasing independent triple spanning the space, characterized by b<a^b and c<each of c^a,c^b,c^a^b. All 15 are checked exactly once. Triples meeting X in a two-space are automatically nonsingular (the two top images are K-independent and the third has nonzero last coordinate); the unique triple inside X has rank two.

Therefore a leaf of the search is an actual field representation, and every field representation has an equivalent searched leaf. A full zero-leaf census would prove nonexistence at m=8 and, together with the prior m<=7 and m>=9 results, give the complete field spectrum m>=9. The nonscalar matrix width seven and matrix width eight remain separate; this computation cannot resolve them.

## 4. Exact implementation and scope

[Standalone C++](../sims/rank7_width8_unrestricted87.cpp) performs literal polynomial multiplication modulo x^8+x^4+x^3+x+1 (integer 283) and asserts an inverse for every nonzero element. RREF enumeration uses increasing most-significant pivots and arbitrary earlier nonpivot bits, producing the Gaussian counts above before orbit deletion. It asserts 53 top and 791 bottom representatives. The complete search is 41923 orbit pairs. The first 10 pairs of top 0 gave 74400/27851400/52292082 candidate branches, 7020/4323870/1217 passing local tests, and 7020/376430/0 surviving the corresponding full tests. Ten additional pairs (top 25, P=300..309) gave 74400/24408216/30410318 candidates, 6590/3010010/733 local, 6590/223006/0 full. These are sample shard results, not the complete decision.

    g++ -O3 -march=native -std=c++17 rank7_width8_unrestricted87.cpp -o /tmp/au8
    /tmp/au8 0 1 0 10
    /tmp/au8 25 26 300 310

Full sharded workflow: [manual census](../../../.github/workflows/au-rank7-width8-agent87.yml), one complete top orbit per job. The aggregator verifies all 53 shards, exact bottom indices 0..790 per negative shard, a common source hash, and zero complete leaves. Any witness requires independent direct determinant verification. Until that evidence exists, keep m=8 open. The proof of enumeration completeness above is mathematical; the finite calculation is not kernel-formalized. Independent nonauthor review of the normal form and gauge is requested.
