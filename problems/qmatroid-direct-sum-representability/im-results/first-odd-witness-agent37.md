# Exact quinary unequal-height (5,4) degree spectrum (Agent37)

2026-12-10, issue #4126. Author-level new partial theorem on AJNZ §5 first bullet, not a new original-problem count. Independent review and priority pending.

**Theorem.** The direct sum of uniform rank-one q-matroids U_{1,5}(5) ⊕ U_{1,4}(5) is representable over F_{5^m} exactly when m >= 10.

Use the established rank-one block criterion: F_q subspaces A,B of the indicated dimensions in K=F_{q^m} represent the sum iff every pair of independent b,c in B satisfies bA intersect cA={0}. Equivalently a nonzero product cannot have distinct projective factorizations between the two spaces. Necessity follows immediately by taking any such b,c: their two disjoint n-dimensional translates have total dimension 2n.

## Critical odd degree eleven

Work in F_5[X]/(p), where

    p = X^11+X^10+4X^8+2X^7+3X^5+3X^4+X^3+X^2+1.
    A = <1,X,X^2,X^3,X^4>
    B = <1, X^5+X^4+2X^2+4X, X^6+3X^3+X^2+X, X^7+4X^4+X^3>.

In base-five coefficient encoding (least significant digit is constant term), p=60323901 and B generators are [1,3820,16030,80750].

The standalone Python certificate [first_odd_witness37.py](../sims/first_odd_witness37.py) is a direct replay, not an assertion about the search. It checks all five gcds gcd(p,X^(5^i)-X)=1 for 1<=i<=5. Any proper factorization of the monic degree-eleven polynomial would have an irreducible factor of degree at most five, which would divide X^(5^i)-X for its degree i. Thus p is irreducible. The code enumerates one representative of each of the 156 projective points of B by normalizing the last nonzero coordinate to one. For each representative b it constructs the five polynomial residues X^j b modulo p, 0<=j<5, and checks rank five over F_5. For every unordered pair of distinct representatives it checks the combined ten rows have rank ten by explicit modular Gaussian elimination. All 12,090 pair ranks pass, with no numerical approximation. This proves the block criterion at m=11.

## Other degrees

For m=10 (indeed every even m>=10), choose the quadratic subfield E=F_(5^(m/2)) and theta outside E. Take a five-space A inside E and a four-space W inside E; put B={u+theta*u^5:u in W}. The map is injective and F_5-linear. If b(u)=lambda*b(v) for nonzero u,v and lambda in E, comparison in the E-basis 1,theta gives u=lambda*v and u^5=lambda*v^5; hence lambda^5=lambda, so lambda is in F_5. A nonzero collision between two independent b,c would require their ratio to lie in E, impossible.

For every m>=12, use precisely the displayed polynomial spaces, evaluated modulo any irreducible monic polynomial of degree m. A polynomial relation a*b+c*d=0 between two independent b,d of B would remain a nontrivial relation modulo the degree-eleven witness p (individual factors have degrees below eleven), contradicting its rank certificate. All product degrees are at most 4+7=11, so reduction modulo degree m>=12 cannot turn a nonzero relation polynomial into zero. Dimensions are preserved. Therefore every m>=10 is covered, and m<10 is impossible.

## Discovery

The exact carrier search was restricted to B=<1,b1,b2,b3> with leading degrees 5,6,7, tails in degrees 1..4 and affine-variable orbit reduction. The search prefiltered divisibility rank conditions at degree-three homogeneous divisors and then tested every two-plane by full polynomial gcd (the full test is essential, since higher-degree irreducible common factors can escape the degree-three prefilter). This yielded 12,817 rationally compatible constant-low-pivot affine carrier representatives. For each rational carrier, membership of a monic degree-eleven polynomial in any coprime two-plane product span is an exact two-equation linear test; split-coordinate bit masks cover the entire monic coefficient space. The first irreducible witness observed was zero-indexed orbit 8337. The search was stopped after a positive result, so no complete count of irreducible witnesses is asserted. The direct rank replay above independently verifies the selected witness regardless of the discovery algorithm or orbit enumeration.

Combined with A101's n>=7 theorem, this leaves n=6,m=13 as the only missing first-odd unequal-height quinary case at the author-level dossier state. The equal-height n=4,m=9 problem is separate. This does not resolve the entire AJNZ question. No independent nonauthor review or priority determination has yet been obtained; no original count increment.
