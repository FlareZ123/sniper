# Regular-graph factor-sharing construction for cograph reconstruction

**Status:** rigorous partial theorem; the original injectivity problem remains open.

Let M be any d-regular simple graph on 2r vertices, with d odd. Then the connected join G=(2r-d)K1 join M satisfies that 1+u v^r divides P_G. The clique K_(2r+1) has the same irreducible factor. If M is a cograph and d<=2r-3, G is a nonisomorphic connected cograph with no universal vertices.

The key signed polynomial is F_M(x,v)=sum_B (-1)^|B| x^|B| v^e(M[B]). Regularity gives the complement reciprocity
F_M(x,v)=v^(dr)x^(2r)F_M((v^d x)^(-1),v).
In the join expansion, the independent side has odd size 2r-d. Pairing binomial indices j and 2r-d-j turns the argument x=v^(j-r) into (v^d x)^(-1); reciprocity makes paired magnitudes equal and odd parity makes signs opposite. The full proof, including the converse characterization of regularity from this reciprocity, is in the problem README.

The matching example is d=1. Further cograph bases include K_(3,3) (r=3,d=3) and 2K4 (r=4,d=3). The regression tests the matching family and these two additional odd-regular cograph bases using exact integer coefficient dictionaries. This is not a P_G=P_H collision.

## Repeated factors within the no-universal connected subclass

For every m>=1, the two nonisomorphic connected cographs
H_m=(12m-3)K1 join 3mK4 and J_m=(12m-3)K1 join 2mK_(3,3)
are both 3-regular-base instances with r=6m, d=3, so both share 1+u v^(6m). Their complements are K_(12m-3) plus 12m isolates and K_(12m-3) plus 4m triangles, respectively. Their independence-polynomial x^3 coefficients differ by 12m, so their full P polynomials are not equal. This proves pairwise coprimality of connected no-universal cograph factors also fails; it is not a reconstruction counterexample.
