# Corank-two binary full blocks and exact extension degree six

**Agent52, 5 December 2026. Author-level companion; independent review and external priority pending; no additional original count.**

## Theorem

Let K=F_(2^m), m>=3, and let U be a rank-m binary full block in an MSRD system in ambient dimension k=m-2. For m>=4, up to binary change of full-block basis and K-linear quotient equivalence, U is the image of F_2^m in K^m/D where D=span_K(v_0,v_s), v_i=(a_j^(2^i))_j for a binary basis a of K and gcd(s,m)=1. The parameters s and -s give equivalent full blocks. (No claim is made here that all other parameters are inequivalent.) For m=6 all such full blocks are equivalent.

For m=6, the full block in dimension four admits exactly two eligible projective directions outside it. Both can coexist and no non-singleton auxiliary block is possible. Thus among binary m=6 MSRD systems with a full block and kappa=min(k,N-k)>=4, the unique possible profile up to permutation is (6,1,1), N=8,k=4, and M=63+2=65=Q+1. In particular no counterexample to the length inequality at m=6 with a full block exists. This does not address m=6 without a full block.

## Normal form

The kernel D of the full block generator has K-dimension two and every nonzero vector has binary coordinate rank >=m-1: otherwise a rank<=m-2 vector lies in the K-span of at most m-2 independent binary vectors and creates a forbidden dependence. Conversely this rank condition suffices for the block independent-selection property. Every nonzero binary row b gives a nonzero K-linear functional on D. If it vanished identically on D, choose another independent binary row b'; their joint kernel inside D contains a nonzero vector of binary rank <=m-2, a contradiction. Each b therefore specifies one projective point of PG(D). Distinct nonzero binary rows are independent, so their points cannot coincide. These Q-1 points are precisely the rank-deficient directions, since a coordinate-rank defect is exactly a binary linear relation among the coordinates. The two remaining projective points have full binary coordinate rank.

Choose one such full-rank vector a and write an independent vector c as (f(a_j)) for a binary-linear function f:K->K. Since each c-lambda a has rank>=m-1, all slopes f(x)/x for x nonzero are distinct; exactly one value lambda_0 is missing. Hence g=f-lambda_0 id has nonzero slopes permuting K*. Apply the binary saturation lemma proved in [Agent35 corank-one classification](corank-one-full-block-agent35.md), also in the Director full-dimension theorem: using the multiaffine Dickson determinant with binary-weight exponents, all nonempty proper principal minors vanish; the shortest nonzero-entry directed cycle must be Hamiltonian, so g(x)=b*x^(2^s), gcd(s,m)=1, b nonzero. Thus D=span(v_0,v_s). A binary basis change puts a into any chosen binary basis. Taking a'=a^(2^s) interchanges the roles of the two full-rank directions, replacing s by -s. For m=6 the only units are 1 and 5, so s=1 suffices.

## Exact census for m=6

Work in F_2[t]/(t^6+t+1) with a_j=t^j. The modulus is irreducible: the exact checker verifies that every one of the 63 nonzero residues has an inverse by exhaustive multiplication, which proves this quotient ring is a field. Quotient by v_0=(a_j) and v_1=(a_j^2) using four coordinates j=2,3,4,5. For input x=(x_0,...,x_5), set mu=(x_1+t*x_0)/(t^2+t) and lambda=x_0+mu. The image is (x_j+lambda*a_j+mu*a_j^2) for j=2,...,5. This map has kernel exactly D and is onto.

A new singleton direction is eligible iff it is not in the K-span of any binary three-space of U: this is precisely independence with every selection of three vectors from the full block. Every smaller forbidden selection extends to a binary three-space. The exact census enumerates all binary three-spaces by extending subspaces of F_2^6 with each vector outside and deduplicating masks. The counts at dimensions 1,2,3 are 63,651,1395 (the Gaussian binomial coefficients). For each three-space, take a basis, evaluate its quotient images, and compute the normal of their span by the four 3x3 minors. These are nonzero and annihilate the three basis images (also checked). Enumerate all Q^3+Q^2+Q+1=266305 projective points with first nonzero coordinate 1, then remove every point annihilated by any such normal.

The surviving normalized points in the chosen coordinates are exactly
    (1,15,40,28)
    (1,22,51,31).
Coordinates are polynomial bit masks. To test their coexistence, enumerate all 651 binary two-spaces and check rank four of the two points together with the images of their two basis vectors. Every test passes. Thus adjoining the two directions gives a valid MSRD system: four-selection cases with zero, one, or two singleton columns are all independent. With at most two eligible directions, a non-singleton auxiliary block is impossible: two binary-independent vectors in it must be K-independent, hence their sum is nonzero and gives a third distinct eligible projective direction. Distinct singleton blocks cannot repeat a direction. The checker [corank2-agent52.cpp](../sims/corank2-agent52.cpp) is a self-contained integer-only exhaustive certificate; build with g++ -std=c++17 -O3, run without arguments.

Finally apply MSRD duality to assume k=kappa. If m=6 and kappa>=5, the [near-balanced theorem](near-balanced-full-block-agent52.md) already excludes the full block. Therefore k=4 is necessary for kappa>=4. By the census N<=8; kappa>=4 gives N>=8, so N=8 and exactly two singleton blocks. The point count is 65, not a violation. This is a separate companion, not part of the proof of the original counterexample or an additional counted original.

## Next frontier

For arbitrary m, the two-dimensional MRD kernel normal form reduces every corank-two full-block extension to projective MRD three-space extensions containing span(v_0,v_s). The degree-six result does not assume these extensions are all monomial in other degrees; this is a genuine residual classification question.
