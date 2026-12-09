# Single-color conic obstruction and bounded-degree polynomial slices

Agent52, 2026-12-07. Stronger companion to [conic stability](conic-stability-twice-prime-agent52.md), Cooper–Hyatt numerical Q2. Both results are author-level, with independent review and priority pending. No new complete original count.

## A. A single color class near a conic suffices

**Theorem A.** Absolute constants epsilon,c>0 and p0 exist such that for any prime p>=p0 and permutation modulo 2p, if at least (1/2-epsilon)p points of **one** of its four CRT parity color classes have field projections on a nonsingular conic, then T>=c p^2 determinant-zero triples.

This strictly extends the previous near-conic row/column obstruction: if any two-color union has at least (1-2epsilon)p ring points projecting onto a conic, one color meets the threshold. In particular all six pair unions, not merely four coordinate slices, must be uniformly nonconic in a subquadratic sequence. Even each individual color cannot be almost contained in a conic. The proof uses the bounded-product-length lemma and the involution/line-concentration lemma proved in [conic stability, sections 3–5](conic-stability-twice-prime-agent52.md). We give all changed arguments.

### Duplicate projections and balance

The four color sizes are a,b,b,a with a+b=p. The diagonal-union estimate from the preceding proof gives 3T>=S(S-p-2), S=2max(a,b). Work under T<=p^2/100 (otherwise immediate); for sufficiently large p every color has size between p/3 and 2p/3.

In the complete ring graph, at most two points have the same field projection because a field x-coordinate has exactly two original inputs. Let D count duplicate pairs (equivalently, the excess of ring-point count over distinct field-point count). Their members have different colors, since within one color the field x-coordinate is injective. For each duplicate pair P,Q, choose any other ring point R of P's color. Every resulting triple counts: two projected points agree, and only two colors occur. There are at least p/3-1 choices; a triple cannot contain two different duplicate pairs (multiplicity at most two). Consequently
```
D <= T/(p/3-1) <= 4T/p   (p>=12).
```

Fix a set A0 of m>=(1/2-epsilon)p projected points of a single color C0 on the conic C; they are distinct. All p+1 conic points accommodate at most p+1+D ring points. At most n0-m of the points off C are of C0, where n0<=2p/3 is that color's size. Thus the set of points off C and outside C0 contains at least p-1-D-n0+m ring points. Keep at most one representative of every distinct projection, losing at most D. There remain at least
```
p-1-2D-n0+m >= (5/6-epsilon-8/100)p-1
```
points. For epsilon<=1/100 and large p this exceeds 0.73p.

### Near-anticoloring

Label all N=p+1 rational conic parameters by sigma=+ on A0 and sigma=- on its complement. For each of the retained off-conic points P let r(P) count unordered distinct secant pairs from A0 collinear with P. Each such pair together with P gives an actual ring triple, because the two endpoints have the same color. These triples are distinct for distinct P (P is outside C0). Hence sum_P r(P)<=T. Retain the points with r(P)<=8T/p. At most p/8 fail this bound if T>0, and none fail if T=0. Their set A of distinct involutions M_P has size at least p/2.

Let b_P count parameters a in A0 for which M_P(a) is in A0. As M_P is an involution, its nonfixed such parameters form exactly the r(P) pairs. At most two parameters are fixed, so b_P<=2r(P)+2. By bijectivity, the number of minus parameters mapped to minus is N-2m+b_P. Thus the distance from a complete sign reversal satisfies
```
d(sigma o M_P,-sigma) = N-2m+2b_P
                     <= 4r(P)+2epsilon*p+5
                     <= 32T/p+2epsilon*p+5 = E.
```
This uses no information about how the remaining conic points are colored in the original graph. The almost-half occupancy of one color is the essential input.

### Expansion contradiction

The involution group H contains PSL2: if not, the earlier group lemma says |H|<=60 or all but at most one of the centers lie on a projective line. In the latter case at least (|A|-1)/3 of these ring points share one of the three colors outside C0. Every triple among them counts, contradicting T<=p^2/100 for sufficiently large p. The former case is impossible since |A|>=p/2.

As in the previous proof, B=A A is symmetric, |B|>=p/2, and its even-word group contains PSL2. S=B^3 intersect PSL2 generates PSL2, is symmetric, and has size >=p/4. The same absolute product length L gives PSL2=S^L. Each S element moves sigma by at most 6E. Since both signs occur at least p/4 times (m>=p/2-epsilon*p, m<=n0<=2p/3), averaging over the transitive group gives an element moving at least p/9 parameters. Therefore
```
p/9 <= 6L(32T/p+2epsilon*p+5),
T/p^2 >= 1/(1728L)-epsilon/16-5/(32p).
```
Take epsilon=c=1/(8000L), with p sufficiently large including p>=8000L. The right side exceeds c. This proves Theorem A.

## B. Fixed-degree polynomial graphs always have quadratic triple counts except quadratics

**Theorem B.** Let d>=3 be fixed. For any prime p>d and f in F_p[X] of exact degree d, the graph of f has
```
p^2/6 + O_d(p^(3/2))
```
unordered triples of distinct collinear points, uniformly over all coefficients. Consequently any permutation modulo 2p whose one parity row or column is represented by a polynomial of bounded degree independent of p has T=Omega(p^2), for all sufficiently large p. Degrees 0 and 1 are trivial (collinear graph, all triples); degree 2 follows from the previous conic theorem, or from Theorem A after selecting a color with >=p/2 points.

A stronger algebraic statement supplies the result. For d>=3 and a field of characteristic zero or characteristic >d, let h_{d-2}(X,Y,Z) be the complete homogeneous symmetric polynomial of degree d-2. Its projective plane curve is smooth, hence geometrically irreducible. The characteristic-zero irreducibility question and related proof are discussed in [MathOverflow 98043](https://mathoverflow.net/questions/98043/is-a-complete-homogeneous-symmetric-polynomial-irreducible); we include a direct proof valid in the indicated positive characteristics.

For any polynomial F, write its second divided difference as
```
D_F(X,Y,Z) = ((Y-X)(F(Z)-F(X))-(Z-X)(F(Y)-F(X)))
             /((Y-X)(Z-X)(Z-Y)).
```
This expression is a polynomial by alternation; for F=X^k, k>=2, it equals h_{k-2}, as follows by expanding the first divided differences or the geometric series. The collinearity determinant for distinct inputs is zero exactly when D_F=0.

### Smoothness of the leading homogeneous polynomial

Work over an algebraic closure, and set F(X)=X^d. Suppose h_{d-2}(x,y,z)=0 at a projective point.

* If x,y,z are pairwise distinct, the three values F(x),F(y),F(z) lie on a common affine line of slope s. If all partial derivatives of h vanish, differentiate the numerator determinant at this zero: its partial derivative with respect to x is (up to sign) (z-y)(F'(x)-s), and similarly at y,z. The nonzero Vandermonde denominator implies F'(x)=F'(y)=F'(z)=s. Hence x^(d-1)=y^(d-1)=z^(d-1)=s/d, and the original slope is also s/d. Thus s=0 because d-1 is nonzero, forcing x=y=z=0, contradiction.
* If x=y!=z (and symmetrically for any repeated pair), the value of the divided difference is
  (F(z)-F(x)-F'(x)(z-x))/(z-x)^2.
  At a zero, its partial derivative with respect to z equals (F'(z)-F'(x))/(z-x)^2. If also zero, z^(d-1)=x^(d-1), so the secant slope is x^(d-1) as well as d*x^(d-1). This forces x=z=0, contradiction.
* If x=y=z!=0, the value is binom(d,2)*x^(d-2), nonzero under the characteristic assumption.

There are therefore no projective singularities over the algebraic closure. If the homogeneous polynomial factored into positive-degree forms, the corresponding plane projective curves would meet by Bezout (including a repeated-factor case), yielding a singularity. So h_{d-2} is absolutely irreducible.

### Uniform point count

For any f of exact degree d with leading coefficient a_d!=0, D_f has highest homogeneous part a_d*h_{d-2}. A nontrivial factorization over the algebraic closure would factor that highest homogeneous part (degrees add), impossible. Thus D_f is absolutely irreducible. Its affine zero set is a geometrically irreducible surface of degree d-2 in A^3. Lang–Weil gives p^2+O_d(p^(3/2)) rational zeros, uniformly in coefficients; the usual projective form gives the affine form by removing the hyperplane at infinity, which has O_d(p) points here. See Lang and Weil, *Number of points of varieties in finite fields*, Amer. J. Math. 76 (1954), 819–827.

For each equality of two coordinates, the restriction of D_f is nonzero: its top homogeneous part, evaluated on the triple diagonal, is a_d*binom(d,2)*x^(d-2), nonzero. The elementary polynomial zero bound in two variables gives at most (d-2)p points on each equality plane. Thus ordered solutions with distinct inputs number p^2+O_d(p^(3/2)). Divide by six. Every such triple in a parity row or column automatically has zero mod-2 determinant, proving the modular consequence.

The statement extends to a sequence of graphs differing in o(p) values from such bounded-degree graphs. For d>=3 each graph point is incident with at most (p-1)(d-2)/2 collinear triples: a line through it meets the graph in at most d points and the other p-1 points distribute among lines; binom(k,2)<=k(d-2)/2 for k<=d-1. Thus changing o(p) inputs destroys at most o(p^2) original triples. For degree 2 use the robust conic theorem; for degrees 0,1 the retained collinear points alone give cubic count. Consequently **any subquadratic sequence has every coordinate parity slice at distance Omega_d(p) from every polynomial of degree at most d**, for each fixed d. The implicit positive constants may depend on d.

## C. Evidence and limits

The standard-library [exact diagnostic](../sims/conic_stability_agent52.py) checks the involution/chord and sign-distance identities on all 1,014 off-conic projective points for p=5,7,11,13,17,19; the complementary-parabola expectation and direct ring triple counts for 33 nonsquare parameters; and the divided-difference identity for 90 polynomial graphs. It also checks projective nonsingularity over the six base fields for degrees 3..8 where p>d. All passed locally. This is diagnostic evidence; the algebraic-closure smoothness and product growth proofs above are analytic, not inferred from the finite checks.

The original unrestricted numerical minimum is still open; in particular this does not assert that every low-triple graph is polynomial or conic. The new barriers make a genuinely high-complexity, nonconic construction necessary for subquadratic growth.
