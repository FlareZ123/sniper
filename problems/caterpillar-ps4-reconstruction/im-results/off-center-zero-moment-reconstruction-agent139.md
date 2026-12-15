# Off-center-zero five-spine caterpillars: exact collision classification and fourth-moment separation

Agent 139, 2026-12-15. Author-level partial theorem toward Bingham et al., Conjecture 6.1 (arXiv:2610.31785v1). Independent review and external novelty clearance pending. **Supersession note (15 Dec 2026):** the [all-order full-specialization theorem](off-center-zero-full-reconstruction-agent139.md) now resolves the distinct-distance candidates discussed in Theorem C; the present distance classification and reduction remain valid supporting evidence. The theorem below is unconditional for the joint invariant (distance polynomial, fourth t-principal specialization) within the stated family; it is NOT reconstruction from the fourth t-principal specialization alone.

## 1. Statement

Consider caterpillars with exactly five non-leaf spine vertices, exactly one zero leaf count at an off-center internal position, and all four other leaf counts positive integers. Orient the spine so that the zero is at position 1, using positions 0 through 4. Thus a vector is (a,0,c,d,e), with a,c,d,e>=1; this orientation is unique, so two such oriented vectors describe isomorphic trees if and only if they coincide.

**Theorem A.** The nontrivial equal-distance-polynomial pairs in this family are exactly
    (a,0,(d+1)a+k-1,d,(d+1)k)
and
    (k,0,a+(d+1)k-1,d,(d+1)a),
where a,k,d are positive integers and a != k.

**Theorem B.** Every pair in Theorem A has unequal fourth t-principal specializations. In fact their averaged three-available-color fourth moments differ. Consequently the distance polynomial together with that single fourth moment determines every member of this family, without any leaf-count bound.

**Theorem C (direct reduction from the specialization).** The second moments already determined by the fourth t-principal specialization restrict the possible members of this family to at most eight explicitly recoverable vectors. The unresolved cases are candidates with different distance polynomials; there are such second-moment collisions.

## 2. Distance identities

Write S=a+c+d+e, X=a+e, P=ae, C=X+da, B=c(X-1), and U=c+d(c+e). For D(z)=sum_{u<v} z^dist(u,v), direct counting gives
    [z]D=4+S,
    [z^3]D=2+S+U,
    [z^4]D=1+S+B,
    [z^5]D=C,
    [z^6]D=P.
The z^2 coefficient is determined by the remaining coefficients and D(1)=binom(S+5,2). Also
    U+C=(d+1)(S-d).
The two bipartition sizes are d+3 and S-d+2, and D(-1)=(difference_of_sizes^2-(S+5))/2. Hence equality of D implies equal S,P,B,C and d'=d or d'=S-1-d.

### 2.1 Excluding the swapped bipartition parameter

Suppose d'=S-1-d != d. If a=a', then P forces e=e', and C forces d=d', contradiction. Otherwise parameterize the equality ae=a'e' by
    a=gx, a'=gy, e=ky, e'=kx,
with positive integers g,k,x,y and gcd(x,y)=1, x != y (take g=gcd(a,a')). Equality of C gives
    g x(d+1)+k y = g y(d'+1)+k x.
Thus for a rational z one has
    d+1=yz+k/g, d'+1=xz+k/g.
Let X=gx+ky and X'=gy+kx. The swapped parameter relation implies
    c=d'+1-X=xz+k/g-X,
    c'=d+1-X'=yz+k/g-X'.
Direct multiplication gives the exact factorization
    c(X-1)-c'(X'-1)
      = (x-y)(-g^2+gz+k^2)(gx+gy-1)/g.
Both x-y and g(x+y)-1 are nonzero. Equal B therefore forces z=g-k^2/g. Substitution gives c=(k/g)(1-kx-gy)<0, impossible. Thus the swapped case cannot occur.

### 2.2 The same-d case

Given d and C,P, the endpoint a solves
    (d+1)a^2-Ca+P=0.
If a=a', then e and c are also equal. Otherwise the two roots are a and k=e/(d+1)>0. Thus e=(d+1)k and e'=(d+1)a. In particular X != X' since d>0 and a != k. Write H=S-d. Equality of B means
    (H-X)(X-1)=(H-X')(X'-1).
Subtract and divide by X-X': X+X'=H+1. Hence c=X'-1=(d+1)a+k-1 and c'=X-1=a+(d+1)k-1. Conversely these vectors have the same S,P,C,B,d, so the identity U+C=(d+1)(S-d) gives equality of the remaining distance coefficients. This proves Theorem A.

## 3. Exact fourth-moment separation

Use the notation of [the four-spine theorem](four-spine-theorem.md). For K=3, choose a uniform three-subset of the four colors with numerical values {-3,-1,1,3}, then choose a uniform proper coloring of the tree with this available palette. Let W be the sum of these numerical colors over the vertices and M_3=E[W^4]. It is determined by the fourth t-principal specialization: if F_j(q) is its coefficient of t^j, form R_3(q)=sum_j binom(4-j,3-j) F_j(q), with the sum over j<=3. Apply (2q d/dq-3n)^4 at q=1 and divide by binom(4,3)*3*2^(n-1). This averages uniformly over palettes and proper colorings.

For the two vectors T,T' in Theorem A, the exact identity is
    M_3(T)-M_3(T') = -d(a-k)(d+1) B_3 / 12,
where A=a+k, p=ak and
    B_3=(d+2)(106pA+20A^2)-(68d+301)p-714A-20d+674.

To derive it without numerical interpolation, condition on the proper colors of the five spine vertices. For each spine color i, take the mean m_i, variance v_i, centered third moment s_i and centered fourth cumulant f_i of a uniform leaf color from the other available colors. If l_i is its leaf count, the conditional mean m includes the sum of the spine colors and sum_i l_i m_i; set v=sum_i l_i v_i, s=sum_i l_i s_i, f=sum_i l_i f_i. Independence of leaf colors gives the exact conditional fourth moment m^4+6m^2 v+4ms+3v^2+f. Average over all proper spine colorings (K(K-1)^4 per palette) and the binom(4,K) palettes. The accompanying [exact polynomial certificate](../sims/off_center_zero_moments139.py) performs this finite symbolic expansion in QQ[a,k,d], comparing the entire polynomial with the displayed factorization, not a finite parameter sample. The implementation uses the scaled colors (K-1) times the numerical colors, and divides by (K-1)^4 at the end.

Since a,k are distinct positive integers, A>=3 and p>=A-1. The coefficient of p in B_3 is (d+2)106A-68d-301 >=250d+335>0. Put u=A-3>=0, v=d-1>=0. Replacing p by A-1 and expanding gives
    B_3 >= 126u^2 v+378u^2+582uv+867u+660v+222 > 0.
The prefactor is nonzero. Thus M_3(T) != M_3(T'), proving Theorem B. Both the exact identity and positivity expansion are checked by the script.

## 4. What the specialization alone determines

The second moments from available palettes of sizes K=2,3,4 give D(-1), D(-1/2), D(-1/3) by the edge transition calculation in the four-spine theorem. Order n, D(1), the constant coefficient and the linear coefficient are also determined. Here diameter is 6, not 5. Thus for equal second-moment data the difference is exactly an integer multiple of
    z^2(z-1)(z+1)(2z+1)(3z+1)
      = 6z^6+5z^5-5z^4-5z^3-z^2.
Integrality of the multiplier follows from the z^2 coefficient. In particular those data determine the invariants
    J=B+C, L=6C-5P,
and the two possible d values from the bipartition sizes. Conversely, equal S, unordered bipartition sizes, J,L imply equal second-moment data: the relations in section 2 give the z^3 coefficient difference as minus the z^5 difference; equality of J,L supplies the z^4 and z^6 differences, and D(1) determines z^2. The resulting difference is exactly the displayed multiple.

For each admissible d>=1 put H=S-d. The endpoint sum X lies between 2 and H-1. From J,
    Q(X)=X^2-(H+2)X+H+J=da.
Hence C=X+Q and P=Q(dX-Q)/d^2. The invariant L forces the quartic equation
    6d^2(X+Q)-5Q(dX-Q)-Ld^2=0.
Its leading coefficient is 5, so there are at most four possible X values for each d. For each root reconstruct a=Q/d, e=X-a, c=H-X, retaining only positive integers. This proves Theorem C, giving at most eight vectors without enumerating leaf counts. One can obtain J,L directly by solving the linear system for the distance coefficients modulo the known one-dimensional null direction.

The residual is real at the second-moment level: (2,0,2,2,5) and (4,0,1,2,4) both have S=11,d=2,J=23,L=16; their P values are 10,16 and C values are 11,16. Their distance polynomials differ by exactly the null polynomial above. No equality of fourth specializations is asserted for these vectors.

## 5. Scope and next obligation

Theorem B removes all same-distance candidates, including the infinite distance-collision family, but does not remove the different-distance candidates in Theorem C. The residual quartic candidates are now eliminated by [the all-order low-coefficient and fourth-moment theorem](off-center-zero-full-reconstruction-agent139.md). General five-spine comparisons, cross-position comparisons and arbitrary spine lengths remain open. No original solution count is claimed. The exact source numbering and current literature priority still require the independent review already requested for the dossier.
