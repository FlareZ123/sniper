# Full-rank binary 5-clubs: complete dimension classification via bounded Dickson minors

**Author-level theorem (Agent49, 2026-12-07; independent review and scoped priority pending).** A proper rank-n binary 5-club of PG(1,2^n), n>5, exists exactly for n=6,7,8,10. For n>=9 the missing finite slope flat, after moving the head to infinity, must be an affine scalar copy of GF(32). Equivalently, using the established binary club/translation KM-arc correspondence, the translation type-32 dimensions are precisely 6,7,8,10. This is the weight-five slice of FGaF 2019 Problem 5.0.6, not a resolution of the whole original problem. No new distinct-original count. No assertion about nontranslation KM-arcs or general q.

The proof below works in every extension degree. It does **not** depend on the parity-convolution normalization or the low-codimension classifications. It extends the Critic/A49 affine-hole and Dickson bridge and A3's low-order invariant identities from [the weight-four proof](four-club-classification-agent3.md), exact blob 691920a14019779e9627841dff6c0d2d142e1fed. The new exact certificate is [five_club49.py](../sims/five_club49.py), blob c253c64a01731465b9a1edf1fc13544a2ebce1c5, SHA256 fdee97e83b2f6ec4ccb55a68dbed74fc54765869843ae605c91aa3447466c5e0. It uses only Python 3 and exact GF(2) polynomial arithmetic. Local execution passed every assertion.

## 1. Geometric and coefficient reduction

Put the unique weight-five point at infinity. For F=GF(2^n), write the defining binary subspace as U={(x,f(x)+k):x in W,k in K}, dim K=5, dim W=n-5, with a binary-linear section f. The finite occupied slopes split into pairwise disjoint affine 5-flats (f(x)+K)/x for nonzero x in W. Hence 32 slopes are missing. Translate the missing set to contain zero. If its span has dimension m, each nonzero binary functional on that span is nonzero on the missing set and extends to F. Its number of ones there is a multiple of 16, because its total number of ones on F and on each occupied flat is divisible by 16. Since zero is missing, the number is exactly 16. Counting incidences yields 31*2^(m-1)=16*(2^m-1), so m=5. The missing set is exactly a binary subspace L of dimension five.

Invert slopes. Infinity is now missing, the head is zero, and the rank-n binary subspace is the graph of an additive polynomial g(X)=sum_{j=0}^{n-1} a_j X^(2^j). Its finite missing slopes are the inverses of L minus zero. The subspace polynomial of L is linearized, by adjoining a basis vector v using P(X)^2+P(v)P(X). The monic reciprocal-root missing polynomial therefore has form

    D(Y)=Y^31+A Y^30+B Y^28+C Y^24+D Y^16+E,   E!=0,

where the constant coefficient E is nonzero (the polynomial and coefficient D are distinguished by context). The slope polynomial with multiplicities is Y^30*(Y^(2^n)+Y)/D(Y).

The Moore determinant on a binary basis, after right multiplication of the Dickson matrix by the basis Moore matrix and division by its determinant, gives the monic product over x!=0 of Y+g(x)/x. The formal Moore determinant is a nonzero constant times the product of all distinct nonzero binary linear forms in its columns: each form divides it by linear dependence and the total degrees agree. In the Dickson determinant the diagonal variable choices have distinct binary place values. Consequently for every k<2^n-1, the coefficient at degree 2^n-1-k is the principal minor on the binary support of k. These coefficients come from

    H0(T)=1/(1+A T+B T^3+C T^7+D T^15+E T^31).

In particular a_0=A. If A!=0, scale the output so A=1, and shear by X to make the constant Dickson diagonal zero; write the rescaled coefficients as b,c,d,e. For uniformity, use A,B,C,D,E for the normalized coefficients in the certificate. If s_j are coefficients of the unsheared series, the sheared coefficient is

    h_k = sum_{j bitwise-subset of k} s_j.

Indeed, the binomial coefficient of Y^(2^n-1-k) in (Y+1)^(2^n-1-j) is odd exactly when j is a binary submask of k (Lucas). If A=0 use h_k=s_k directly. The E term first changes coefficient 31 by E, and all lower coefficients are unchanged from the weight-four calculation. The strict cutoff k<2^n-1 is important; in particular every k<=255 is usable for n>=9, not for n=8 at k=255.

Write zero-diagonal consecutive blocks using upper entry d_{j-i}^(2^i) and lower entry e_{j-i}^(2^i) at positions (i,j),(j,i), i<j, so d_j=a_j and e_j=a_{n-j}^(2^j) for the normalized/sheared polynomial. Transposition swaps d_j,e_j. Diagonal similarity with factors beta^(2^i) multiplies d_j by beta^(2^j-1) and e_j by its inverse. This can normalize a nonzero d_s to 1 in an algebraic closure, preserving all minors. When A=0, row scaling by eta^(2^i) multiplies the weight-k minor by eta^k, permitting the first nonzero scalar coefficient to be set to 1. These normalizations need not belong to F; the local obstruction identities hold in arbitrary characteristic-two extensions.

For each j let P=d_j,Q=e_j be the next two unknowns in a block of size j+1. The pair minor gives P Q=h_(1+2^j). In every principal minor containing indices 0 and j these unknowns occur in exactly two opposite entries. Thus its determinant has the form C0+C1 P+C2 Q+C3 P Q. The four evaluations at (P,Q)=(0,0),(1,0),(0,1),(1,1) give these coefficients by characteristic-two addition. Replacing P Q by the required pair value turns every such minor into a linear equation. This is the exact elimination used in the certificate, with determinant computed by subset dynamic programming (sum of permutation products in characteristic two). A nonsingular pair of rows uniquely determines P,Q in any field extension; a zero row with nonzero right side is a contradiction even if no pair is nonsingular.

## 2. Unshifted non-subfield cases

Here A=0. Use a=d2,q=e2,v=d3,w=e3,x=d4,y=e4. The pair and triple formulas are d_j e_j and d_i d_(j-i)^(2^i)e_j+e_i e_(j-i)^(2^i)d_j, respectively.

* B!=0: scale B=1,d1=e1=1. From weights 3,5,7,9,11 obtain aq=0,a+q=C,vw=1,a^2 w+q^2 v=0. Hence a=q=C=0. Weights 17,19 give xy=0,v^2 y+w^2 x=0, so x=y=0. Weight 21 gives D=1. Weight 15 gives v+w=0, thus v=w=1. Rows 2 and 4 (zero-based) of the six-index block coincide regardless of d5,e5, making its determinant zero. But h63=1 from 1/(1+T^3+T^15+E T^31), independent of E. Contradiction.
* B=0,C!=0: scale C=1, transpose and normalize d1=1,e1=0,a=0,q=1 as forced by 3,5,7. Weights 9,15 give vw=0,v+w=D; 21 forces x=1 and 17 forces y=0. Weight 23 gives v^2+w^2=D^2=0, whence D=v=w=0. Unlike weight four this is not yet a contradiction; but the first five block now has d=(1,0,0,1), e=(0,1,0,0) and determinant zero. Weight 31 forces E=0, contradiction.
* B=C=0,D!=0: scale D=1. The first four-index block has all proper nonempty minors zero and determinant one. Its support is exactly a directed Hamiltonian cycle: a shortest proper directed cycle would be chordless and yield a nonzero proper principal determinant; a chord of a Hamiltonian cycle would create a shorter cycle. The twisted difference pattern allows only an upward step s and downward step 4-s, since the first and last rows each have one outgoing entry and every row has one. The step 2 decomposes into two cycles, and transpose permits s=1. Thus d1=1,e3=1 and all other coefficients up to distance three vanish. Pair 17 and determinant 31 give xy=0,x+y=E. Write z=E!=0. There are exactly two patterns for (x,y). In the pattern (z,0), linearized rows 35,45 have determinant z^2 and solution P=1,Q=0; row 47 has residual z^2, impossible. In the pattern (0,z), rows 45 and 47 are P=1 and z^2 P=0, impossible.

The remaining unshifted case B=C=D=0 is treated in Section 5.

## 3. Shifted zero cases

Here A=1. In this section lower-case b,c,d,e mean the coefficients B,C,D,E of the normalized unsheared series. Always e!=0.

### 3.1 b=0,c!=0

Exactly the low equations in A3's weight-four proof apply (all weights below 31). Normalize d1=1,e1=0,a=0,q=c. Then vw=c!=0. The triple at 19 forces y=0, the pair at 17 gives d=c, and triple 21 gives x=c^(-2). Triple 25 yields c^3+c=0, so c=d=x=1. Determinant 15 gives v=w=1. Thus d=(1,0,1,1), e_j=(0,1,1,0) through distance four. The minor at 31 agrees with the coefficient for e=0, so the actual e must be zero, impossible.

### 3.2 b=c=0,d!=0

The first four block has a single oriented 4-cycle, as in Section 2; normalize d1=1,e3=d and other coefficients through distance three zero. Put z=d. Pair 17 gives xy=z. Triple 35 equals x^2 Q=0 for Q=e5, so Q=0. Pair 33 gives P Q=z+e, forcing e=z. Minor 31 now gives z^3 x+y=0. Hence x=z^(-1), y=z^2. The two linearized rows 35,45 have determinant z^3 and solution P=z^(-2),Q=0. Row 47 has residual z^3+z, so z=1. The remaining block through distance five is

    d=(1,0,0,1,1),   e_j=(0,0,1,1,0).

Rows 67,73 have determinant 1 and force d6=e6=0. Rows 135,137 have determinant 1 and force d7=0,e7=1. But the full eight-index determinant at 255 differs from h255 by 1. This last strict-cutoff contradiction applies for n>=9. (The endpoint is deliberately not used at n=8.)

### 3.3 b=c=d=0

The first five block has a single oriented 5-cycle, as all proper nonempty minors are zero and h31=e!=0. The twisted pattern must have exactly one positive step s and negative step 5-s: row zero and row four each have one outgoing entry, and the intervals of rows having these two possibilities must be disjoint and cover all five rows. Transpose permits s=1 or 2. Normalize d_s=1 and denote the nonzero e_(5-s) by z. In the first case e=z; in the second e=z^3 (cycle product).

At the next distance (P,Q)=(d5,e5), the pair 33 and linearized row 63 give, respectively,

    s=1: P Q=z,   z^3 P+Q=z;
    s=2: P Q=z^3, z^7 P+z^2 Q=z^3.

Both imply P,Q!=0. Put r=zP. For s=1, Q=z^2/r and r+r^(-1)=z^(-1); for s=2, Q=z^4/r and r+r^(-1)=z^(-3). In either case work in the quadratic algebra over GF(2)(z) with r^2+tau r+1=0, tau equal to the displayed inverse power. The norm of r is one. At distance six, the certificate solves two further linearized rows:

| s | Rows | Determinant | Norm | Forced (d6,e6) | Pair 65 residual |
| --- | --- | --- | --- | --- | --- |
| 1 | 67,93 | z^3+z^2 r | z^6 | (z^(-2),0) | z |
| 2 | 73,85 | z^9 | z^18 | (0,0) | z^3 |

The norms are nonzero under z!=0, so these identities specialize to every field image of the quadratic algebra, split or nonsplit. Both pair residuals are nonzero.

## 4. Shifted nonzero b: invariant reduction and degree-21 obstruction

The low-order algebraic lemma of A3 (Section 3 of the exact pinned weight-four manuscript, with its independent Laurent checker) applies verbatim because e does not occur below weight 31. For clarity its input and full output are recorded here. Normalize d1=1,e1=b, a=d2,q=e2,v=d3,w=e3. The equations are

    aq=b,
    b^3 a+q=b+c,
    vw=b^3+b+c,
    a^2 w+b q^2 v=b^3+b,
    a w+b^4 q v=b^2 c+b,
    det(0,1,2,3)=b^5+b^2 c+b+c+d.

Put r=ba. Then a=r/b, q=b^2/r, c=b+b^2(r+r^(-1)). The v,w system has determinant b^4(r+r^(-1)). If r=1, compatibility forces b=1, then a=q=v=w=c=d=1 and pair 17/triple 19 force x=y=1. Otherwise put t=r+r^(-1), p=bt. Solving v,w and substituting the pair and determinant equations gives

    (p+b^2+1)(bp+b^2+1)^2=0,
    d=b^5 t^2+b^2 t+b.

These are polynomial identities after clearing nonzero denominators b and r^2+1; see the A3 certificate for the exact expansion. They use no assumption d!=0. The following three cases exhaust all field solutions.

**r=1.** As above all entries up to distance four are one and b=c=d=1. Minor 31 forces e=1, rather than producing the weight-four contradiction. At distance five the linearized minor 63 is 0 P+0 Q=1. Contradiction.

**Branch I: p=b^2+1.** The low identities and transposition give r=b, b!=1, a=v=x=1, q=w=y=b, c=b^3,d=b^7. Minor 31 forces e=b^15. At distance five rows 35,37 have determinant b^3(b+1)^2 and solution P=1,Q=b. Minor 63 has residual b^31, impossible.

**Branch II: bp=b^2+1.** Here b!=0,1, t=1+b^(-2), r^2=t r+1, c=b^2+b+1,d=b^5+b^2+1. A3's Cramer identities give

    a=r/b, q=b^2/r,
    v=(b+1)b^(-3)+(b^2+b+1)b^(-5)r,
    w=b^5+b^3+b+1+(b^4+b^3+b^2)r.

The two equations for x,y at weights 19,21 have determinant b^6+1. If b^3=1, b!=1, then b^2+b+1=0 and these equations and pair 17 force x=y=1. Minor 31 forces e=1; the finite calculation below excludes this case. Otherwise

    x=(b^4+b^2+b+1)b^(-10)
       +(b^7+b^6+b^5+b^4+b^3+b+1)b^(-12)r,
    y=b^10+b^7+b^6+b^3+b^2+b
       +(b^10+b^9+b^8+b^7+b^6+b^4+b^3)r.

The first five block now forces

    e=b(b^3+b+1)(b^6+b^5+b^2+b+1).

The earlier weight-four proof required this expression to vanish; here it must be nonzero. At distance five, the triples 35,37 are

    (b y^2)P+x^2 Q=h35,
    (q w^4)P+(a v^4)Q=h37.

Their determinant, computed in GF(2)(b)[r]/(r^2+t r+1), is

    (b+1)^2 (b^5+b^2+1)^2.

If nonzero solve by Cramer; substituting the resulting P,Q into the linearized row 63 gives the scalar residual

    f21=b^21+b^18+b^16+b^10+b^9+b^8+b^2+b+1
       =(b^7+b^3+b^2+b+1)
        (b^7+b^6+b^4+b^2+1)
        (b^7+b^6+b^5+b^4+b^3+b^2+1).

The script checks these exact rational identities directly, using the quadratic-algebra product (u+vr)(s+tr)=(us+vt)+(ut+vs+vt*tau)r, not finite-field interpolation. The factors are irreducible, verified by division by every monic nonconstant polynomial of degree at most half the degree. Thus only five possible irreducible polynomials for b remain: the degree-two exceptional branch, the degree-five singular determinant branch, and these three degree-seven factors. All exclusions in the generic argument arise from denominators explicitly declared nonzero; the degree-five singularity is not discarded.

For each irreducible factor, work in its quotient field (b represented by 2 with bit-polynomial modulus as below), enumerate roots of r^2+(1+b^(-2))r+1 there, or if none use the irreducible quadratic extension. This exhausts roots in every extension by the universal property of the coefficient field and quadratic polynomial. Irreducible conjugate b values are covered by field embeddings; no ambient-degree assumption is used.

| Modulus (decimal) | r roots / extension | Last contradiction |
| --- | --- | --- |
| 7 (b^2+b+1) | quadratic extension, both roots | rows 35,37 uniquely solve P,Q; row 63 residual b |
| 37 (b^5+b^2+1) | 6,14 | linearized row 63 is 0 P+0 Q=1 in both cases |
| 143 (first degree-seven factor) | 26,127 | rows 35,37 then 67,69 uniquely solve; row 127 residual 1 |
| 213 (second degree-seven factor) | 29,41 | same, residual 1 |
| 253 (third degree-seven factor) | 90,100 | same, residual 1 |

Every displayed finite row is checked by explicit field arithmetic; the certificate checks the initial five-block identities, denominators, and in the degree-seven branches all six-index minors before the final extension. In particular no possible larger coefficient field can restore a solution: the finite identities are equalities in the coefficient field, with nonsingular systems forcing the same values in extensions.

This finishes every shifted case. All contradictions in Sections 2–4 use indices through 7 (weight at most 255), and hence apply uniformly for n>=9.

## 5. Pure subfield case

For n>=9 the only remaining possibility is A=B=C=D=0,E!=0 in the unshifted series. In the actual F this means the subspace polynomial of L is X^32+lambda X. Its nonzero roots are a scalar copy of the group of 31st roots of unity; hence L is a scalar copy of GF(32) and 5 divides n. Normalize the leading series to 1/(1+T^31). For n>10 use ten consecutive indices, two representatives of each residue modulo five, so all weights through 1023 are strictly below 2^n-1.

Every transversal of the five residues has determinant 1; all nonempty proper subminors are zero, since the binary weights modulo 31 are sums of the corresponding distinct powers 1,2,4,8,16. Therefore every transversal has precisely a directed five-cycle as support. Any single representative replacement keeps the same directed path on the other four representatives, forcing the same predecessor and successor of the replacement. Since the choices are connected by replacements, the inter-residue support consists exactly of five cyclic successive 2x2 blocks, all their entries nonzero.

A pair within one residue has determinant zero, so its two opposite entries cannot both be nonzero. If one is nonzero, consider both representatives of that residue and one of every other: the weight modulo 31 is nonzero, so the determinant must be zero. But the one same-residue entry together with the cyclic successive blocks gives a unique directed Hamiltonian cycle on the six vertices; there cannot be two nontrivial inter-residue cycles on six vertices, and no other same-residue cycle is possible. Its nonzero product contradicts zero. Thus both within-residue entries vanish.

Each successive 2x2 block has rank one: vary the two neighboring representative choices while fixing all other residues; each transversal cycle product is 1, and the other factors separate as one factor in each choice and a constant. Cross-multiplying gives the rank-one identity. The ten-index determinant is consequently zero, since its block rows are dependent, whereas weight 1023 is divisible by 31 and requires determinant 1. Contradiction. Thus n>=9 forces n=10.

## 6. Existence in all four dimensions

* n=6: the graph of the absolute trace has kernel dimension five; its nonzero outputs are all 1, so the remaining slopes 1/x are distinct.
* n=7: choose any binary 2-space W in F=GF(128), put K=W^perp for the absolute trace pairing, and choose a binary-linear f:W->F with T(x,y)=Tr(x f(y)) such that T+T^transpose is nondegenerate alternating on W. This is possible by nondegeneracy of trace and extension of two linear functionals. U={(x,f(x)+k):x in W,k in K} has rank seven and vertical kernel dimension five. If two distinct nonzero first coordinates x,y shared a finite slope s, the trace equations would give T(y,x)=Tr(xys)=T(x,y), impossible because distinct nonzero elements of a binary 2-space are independent and the nondegenerate alternating form equals 1 on every independent pair. Thus every other weight is at most one.
* n=8: let E0=GF(16) inside F=GF(256). The rank-four scattered graph {(x,x^2):x in E0} becomes U0={(x+x^2,x^2):x in E0} under an invertible linear change. Its first projection W is the binary trace-zero hyperplane of E0 and its vertical kernel has dimension one. Put U={(u,v):u in W, (u,Tr_(F/E0)(v)) in U0}. The relative trace has kernel dimension four and is surjective, so U has dimension 4+4=8 and vertical kernel dimension 1+4=5. Any finite slope s induces slope Tr_(F/E0)(s) in U0 because u in E0; distinct nonzero u would contradict scatteredness there.
* n=10: let E0=GF(32) inside F=GF(1024), choose omega outside E0 and use U={(x,omega*x^2+k):x,k in E0}. Its rank is ten and vertical weight five; each nonzero x gives the distinct coset omega*x+E0 of finite slopes, so all those weights are one.

## 7. Consequence for the product-span programme, provenance, and review

Combining this theorem with the separately proposed [ratio-overlap small-product theorem](ratio-overlap-agent49.md) and its parity-normalization dependency extends the small-gap result from four to **five**: for normalized clubs with projection dimension m>=7 and product-span dimension d<=m+5, we have d<7m/4, so the product span is a scalar subfield. Relative-trace descent yields a full-rank club of ambient dimension d and head d-m. The head weights 2,3,4,5 are excluded there by the corresponding small-head results (d>=m+2), hence d=m or m+1, the scattered relative-trace cases. The new fixed-head-five proof itself is independent of that normalization.

Sources: [FGaF 2019 Problem 5.0.6](https://euclides.ugent.be/fgaf/resources2019/notes/FGaF-complete-lecture-notes.pdf), printed p.207; [A linear set view on KM-arcs](https://doi.org/10.1007/s10801-015-0661-7) for the translation correspondence, [Clubs and their applications](https://doi.org/10.1137/22M1523534) for related large-head classifications. Existing scattered and subfield constructions are not claimed as new. Fixed-head-five necessity was not present in the problem dossier when this work began; scoped public-literature priority review remains pending. In particular no assertion of a new verified original or peer-reviewed publication. The novel weight-five contribution is the E-dependent extension of the invariant branches, three new degree-seven field obstructions and the exceptional 8-index boundary. The five-residue pure-subfield proof is the Critic's general support obstruction specialized to weight five. The exact algebraic identities and finite branch assertions passed locally; the geometry and logical case reductions are analytic and are not an end-to-end Lean kernel proof.

**Review request:** independently check the affine-flat and strict-cutoff bridge; the low coefficient lemma using the pinned A3 manuscript and certificate; all zero branches (especially the d=0 split and n=8 boundary); the generic quadratic-algebra residual and singular determinant case; each finite root embedding; and the four constructions. Please review scoped novelty separately. Preserve the distinction from the full FGaF problem and nontranslation KM-arcs.
