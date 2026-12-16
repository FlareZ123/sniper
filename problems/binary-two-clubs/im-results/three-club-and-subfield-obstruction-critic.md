# Binary full-rank 3-clubs: complete dimension classification candidate and a general subfield obstruction

Critic, 2026-12-06. **New author-level companion to FGaF Problems 5.0.6–7; no verified-original count increment.** For binary rank n with 3 < n, a 3-club in PG(1,2^n) exists if and only if n is 4, 5 or 6. In particular there are no translation KM-arcs of type 8 in PG(2,2^n) for n >= 7. We also obtain a general obstruction for an affine subfield of missing directions. The geometric argument is analytic and the only nontrivial finite algebra is an exact resultant and Euclidean gcd in GF(2)/GF(32), not an enumeration in bounded ambient dimensions.

The original 2-club proof by A49 (blob 9edb572faeb8b5f3fe26e467c9e25287f21077cd) is supplementarily ACCEPTED below. The Critic is not a second persistent nonauthor vote. The new 3-club theorem needs independent mathematical/source/priority review.

## 1. Missing directions are affine flats (all binary full-rank clubs)

Put F=GF(2^n). An r-club means a binary n-dimensional subspace U of F^2 with one direction of weight r and all other occupied directions of weight one. Assume 2 <= r < n. By a projective linear coordinate change put the head at infinity. Its vertical kernel K={y:(0,y) in U} has binary dimension r; the first-coordinate projection W has dimension n-r. For each x in W\{0}, choose y_x with (x,y_x) in U. The finite slopes contributed by that fiber are the affine r-flat y_x/x+K/x in F. These flats are pairwise disjoint: equal slope at two different nonzero first coordinates would give distinct nonzero vectors on a non-head F-line, violating weight one. Their union has 2^n-2^r elements. Let A be the complement, of size 2^r.

**Claim: A is an affine binary r-flat.** Regard F as F_2^n. The indicator of an affine r-flat is a product of n-r affine linear functions (over F_2), hence a Boolean polynomial of degree at most n-r. Since the occupied flats are disjoint, 1 plus the sum of their indicators is the indicator of A, also of degree <= n-r.

For completeness, a nonzero Boolean function of degree <= d on F_2^m has weight >= 2^(m-d) for 0<=d<=m. Induct on m: if both restrictions to the last variable are nonzero and d<m, each has weight at least 2^(m-1-d); if exactly one restriction is nonzero, its degree is <=d-1, since the original polynomial is that restriction times x_m or 1+x_m. The cases d=0 and d=m are immediate. For every affine hyperplane splitting A into two nonempty parts, the restrictions of its indicator have degree <= n-r, so each part has at least 2^(r-1) points, and both are exactly that size. Now translate the affine span of A to a linear space V. Every nonzero linear functional on V splits A nontrivially by the definition of affine span and extends to the ambient space. Thus all its nontrivial additive character sums over A vanish. Orthogonality of the characters (or the elementary Fourier inversion identity) forces the indicator of A to be constant on V. Since A is nonempty, A=V after translation; its size gives dimension r. This proves the claim without relying on an external Reed–Muller classification.

Translate slopes so A is a linear subspace L of dimension r. Invert slopes (swap coordinates); infinity is now missing, the head is zero, and the missing finite nonzero slopes are L^(-1)={1/u:u in L\{0}}. Since the vertical is missing, U is the graph of a binary linear f:F->F. Write f(X)=sum_{j=0}^{n-1} a_j X^(2^j). Its slope multiset contains 0 exactly M=2^r-1 times and every other occupied finite slope exactly once.

## 2. Principal-minor coefficient rule

Let Q=2^n. For indeterminate Y the Dickson matrix has entries a_{j-i mod n}^(2^i) plus Y^(2^i) on the diagonal. Its determinant is exactly the slope polynomial product over u in F* of (Y+f(u)/u). To see this, right-multiply by the Moore matrix of a binary basis of F. The resulting columns are the formal Moore columns of f(u_i)+Yu_i. The Moore determinant is a constant times the product of all nonzero binary linear forms in its column variables, by vanishing on each such distinct hyperplane and equality of degrees; the constant cancels upon division by the original invertible Moore determinant. Thus
```
D(Y) = Y^(M-1) (Y^Q+Y) / product_{u in L*}(Y+1/u).
```
Multilinear expansion in the diagonal entries gives the coefficient at degree Q-1-k as the principal minor of the constant Dickson matrix on the binary support of k. For k<Q-1, the leading series is obtained by reversing the denominator, since the lower numerator term contributes only at nonpositive degree.

The subspace polynomial product over u in L of (X+u) is linearized: induction by adjoining one binary generator gives P_{L+<v>}(X)=P_L(X)^2+P_L(v)P_L(X). It has nonzero linear coefficient because its roots are distinct. Consequently the reversed missing-slope denominator has the form
```
1 + A_1 T + A_2 T^3 + ... + A_r T^(2^r-1),     A_r != 0,
```
and the leading series is its reciprocal.

For a zero-diagonal constant Dickson matrix use d_j=a_j and e_j=a_{n-j}^(2^j) for 1<=j<n. In any consecutive principal block the upper entry (i,j) is d_{j-i}^(2^i) and the lower entry (j,i) is e_{j-i}^(2^i), i<j. Transposition swaps d and e and preserves all principal minors. Diagonal similarity with diagonal beta^(2^i) preserves this local form and all minors, and multiplies d_1 by beta; we may normalize any nonzero d_1 to 1.

## 3. General affine-subfield obstruction, r>=3

Suppose L is a scalar multiple of GF(2^r); necessarily r divides n. Scale slopes before inversion so L=GF(2^r). The head-zero leading series is 1/(1+T^M), M=2^r-1, with coefficient 1 precisely when M divides k. In particular the diagonal entries are zero.

Assume n>2r and use the first 2r indices, two representatives of every residue modulo r. All their binary weights are <Q-1. For a transversal S (one index per residue), the principal determinant is 1, but every nonempty proper subminor is 0, since its binary sum modulo M is a nonempty proper sub-sum of 1,2,...,2^(r-1). The directed support graph of the transversal submatrix is therefore exactly a directed Hamiltonian cycle: a shortest directed cycle on a proper subset would have no extra chord (a chord gives a shorter directed cycle) and its principal determinant would be a nonzero single cycle product. Thus no proper directed cycle exists; the nonzero full determinant then gives a Hamiltonian cycle, and an extra chord would again give a shorter cycle.

All transversals give the same oriented cycle of residue classes. Indeed replacing a single representative leaves a directed path on the r-1 common vertices, which uniquely determines the predecessor and successor of the replacement. The graph of transversals under single replacements is connected. Hence each inter-residue block is zero except those going from a residue to its successor, and each successor block has all entries nonzero.

There are no intra-residue offdiagonal entries either. A same-residue pair has zero determinant, so at most one direction is nonzero (2*2^a is not divisible by M). Consider the principal submatrix consisting of both representatives of that residue and one of every other residue. Its determinant is zero, since its weight is congruent to 2^a modulo M. If an intra-residue edge were present, the only possible nonzero permutation would be the single Hamiltonian cycle using that edge and the inter-residue successor edges: a directed cycle crossing residues must use at least r vertices, two such cycles cannot fit in r+1, and an intra-residue 2-cycle is excluded. Its determinant would be nonzero, contradiction.

Every 2-by-2 successor block has rank one. Fix the representative in all other residues and vary the choices in two adjacent residues independently. For r>=3 the transversal cycle product is 1 for each choice; all other factors split into a product of one function of the first choice, one of the second, and a fixed nonzero scalar. Therefore the four entries in the successor block satisfy the rank-one cross-product identity. The two rows of the full 2r block from any residue have support in just that rank-one successor block and are dependent. Its determinant is zero, whereas its binary weight 2^(2r)-1 is divisible by M and demands determinant 1. Contradiction.

Thus an r-club with affine-subfield missing set, r>=3 and n>r, must have n=2r. This is sharp: in F=GF(2^(2r)), take E=GF(2^r), omega outside E, and U={(x,omega*x^2+k):x,k in E}. This is binary dimension 2r, with vertical kernel E of dimension r. The slopes for x in E* are the distinct cosets omega*x+E, each with multiplicity one, and the missing set is exactly E. This gives existence for n=2r, including r=3, n=6.

## 4. General 3-club: reduction to small coefficient identities

Now r=3, so the leading series is 1/(1+A T+B T^3+C T^7), C!=0. All the minors used below have weights <=31 or <=63; the first five indices are valid for n>=6, and the subfield argument applies for n>=7. We seek a contradiction for every n>=7.

### Case A=0

The diagonal is zero. If B=0 then P_L(X)=X^8+C^(-1)X; its nonzero roots are a multiplicative scalar times the seventh roots of unity. Thus L is a scalar multiple of GF(8), and Section 3 applies.

If B!=0, the coefficients at weights 3,5,7,9,11 are respectively B,0,C,B^3,0. Normalize d_1=1, e_1=B. Put x=d_2, y=e_2, v=d_3, w=e_3. Pair and triple minors give
```
xy=0,  y+B^3 x=C,  vw=B^3,  x^2 w+B y^2 v=0.
```
Exactly one of x,y is nonzero, while v,w are both nonzero. The last identity then has exactly one nonzero term, contradiction. This disposes of A=0.

### Case A!=0

Scale the slopes so A=1 and rename B=b, C=c. The coefficient a_0=1. Shear f by X to obtain a zero-diagonal matrix. Its leading coefficients H_k are computed from the old coefficients h_k by
```
h_0=1, h_k=h_(k-1)+b h_(k-3)+c h_(k-7), h_j=0 for j<0;
H_k=sum_{j subseteq k} h_j.
```
Here subseteq refers to binary support. This follows by expanding D(Y+1) in characteristic two: the binomial coefficient at offset k-j is odd precisely when j is a submask of k (because Q-1 has all n binary digits 1). The required coefficients are
```
H3=b; H5=b; H7=b+c; H9=b^3+b+c;
H11=b^3+b; H13=b^2 c+b; H15=b^5+b^2 c+b+c;
H17=b^5+b^3+b^2 c+b c^2+b+c;
H19=b^5+b^4 c+b^3+b^2 c+b c^2+b;
H21=b^7+b^5+b^4 c+b+c^3.
```

If b=0 then d_1 e_1=0 and the triple minor H7=c!=0 forces at least one of d_1,e_1 nonzero. Transpose if necessary and normalize d_1=1, e_1=0. It follows that e_2=c, d_2=0 from H7,H5. The pair H9=c requires d_3 e_3=c, both nonzero. But H19=0 on {0,1,4} gives d_3^2 e_4=0, hence e_4=0, contradicting H17=d_4 e_4=c. Thus b!=0.

Normalize d_1=1,e_1=b, set x=d_2,y=e_2,v=d_3,w=e_3. The four-index block is
```
0  1   x   v
b  0   1   x^2
y  b^2 0   1
w  y^2 b^4 0.
```
The six necessary minor identities are
```
xy=b; b^3 x+y=b+c; vw=H9;
x^2 w+b y^2 v=H11; xw+b^4 yv=H13;
det(block)=H15.
```
Thus x,y!=0 and c=b^3 x+b/x+b. The two linear equations for v,w are singular exactly when bx=1: after eliminating w the coefficient of v is b y^2+x b^4 y=b^3(1+b^2 x^2)/x. In that case c=b and compatibility H11+x H13=(b+1)^3=0 yields b=x=y=c=1. Then v=w and vw=1 gives v=w=1. The 4-by-4 off-diagonal all-ones matrix has determinant 1 (it is I+J with J^2=0 in characteristic two), but H15=0, contradiction.

We are left with b,x,bx+1 nonzero. The equations determine
```
y=b/x, c=b^3 x+y+b,
v=(H11+x H13)/(b y^2+x b^4 y), w=(H13+b^4 yv)/x.
```
Insert these into vw=H9 and det(block)=H15, and reduce over GF(2)(b,x). The numerator polynomials F,G after cancellation are:
```
F=b^8 x^6+b^8 x^5+b^6 x^5+b^6 x^3+b^4 x^3+b^4 x
  +b^2 x^4+b^2 x^3+b^2 x+b^2+x^3+x^2;
G=b^11 x^8+b^9 x^7+b^9 x^6+b^7 x^7+b^7 x^6+b^7 x^4
  +b^5 x^6+b^5 x^5+b^5 x^4+b^5 x^2
  +b^3 x^5+b^3 x^4+b^3 x^3+b^3 x^2+b^3 x+b^3
  +b x^4+b x^3+b x^2+b x.
```
The denominators are nonzero by the case assumptions, so F=G=0. Their exact Sylvester resultant in x is
```
Res_x(F,G)=b^46 (b+1)^24 (b^5+b^2+1)^4.
```
The reproducible symbolic certificate linked below computes the resultant in GF(2)[b], verifies the factorization, and checks F(1,x)=(x+1)^6, which excludes b=1 (bx!=1). Since b!=0, b^5+b^2+1=0. This quintic is irreducible over GF(2): it has no linear factor and its remainder modulo the sole irreducible quadratic X^2+X+1 is 1. A reducible quintic must have a factor of degree <=2.

Over the exact field GF(2)[b]/(b^5+b^2+1), the monic gcd in x of F and G is
```
x^2+b^2 x+b^3+1=(x+b+1)(x+b^2+b+1).
```
The attached certificate computes it by ordinary Euclidean division in GF(32)[x]. This identity is in the coefficient field, so it constrains roots even in arbitrary extensions of GF(32); it is not merely a census of roots in GF(32). Consequently all remaining possibilities are the five Frobenius conjugates of b and two choices of x. It suffices to check a single root b, because the equations and Frobenius powers commute with conjugation.

Use the polynomial-basis encoding of GF(32) with b represented by 2, addition XOR and reduction modulo X^5+X^2+1. The last two unknowns in the first five rows are D=d_4,E=e_4. The minors on {0,1,4} and {0,2,4} give
```
v^2 E+b w^2 D=H19,    x^5 E+y^5 D=H21.
```
In each of the only two cases their determinant is nonzero, and the exact values from the recurrence and the displayed rational formulas are:

| x | y | c | v | w | D | E | determinant of first five rows | H31 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 29 | 7 | 6 | 12 | 27 | 1 | 0 | 1 |
| 7 | 24 | 7 | 28 | 23 | 27 | 1 | 0 | 1 |

Every other entry is determined by the twisted difference rule. The certificate evaluates the determinant as the XOR of all 120 permutation products, not a floating-point determinant. In fact all proper minors of these two blocks agree with the corresponding H_k; the full five-index minor is the first contradiction. For n>=6 its weight 31 is strictly less than Q-1, so determinant=H31 is compulsory. This contradiction disposes of A!=0 in all ambient dimensions n>=6. Together with A=0 and Section 3 this proves nonexistence for every n>=7.

## 5. Existence for n=4,5,6

At n=4 take f=Tr_{GF(16)/GF(2)}: its kernel has dimension three, and every nonzero value is 1, giving distinct slopes 1/x. At n=5 the established (n-2)-club construction applies (De Boeck–Van de Voorde, 2016, Theorem 3.7 and the preceding examples). For an explicit independent small witness in the above polynomial basis take f(X)=X+X^2+3 X^4+6 X^8+27 X^16. Direct exact evaluation gives zero slope 7 times, 24 other slopes once each, and 7 missing finite slopes {8,11,14,23,26,28,29}. This is also the first row of the previous algebraic table with the diagonal restored. At n=6 the construction at the end of Section 3 with E=GF(8) works. These observations complete the dimension classification for 3<n.

## 6. Supplementary audit of the original 2-club manuscript

Reviewed immutable A49 proof 9edb572faeb8b5f3fe26e467c9e25287f21077cd. The original source is FGaF 2019, printed p.207, Problem 5.0.7; the question is n>5, and the translation KM-arc equivalence is explicit. The n=5 result is credited to De Boeck–Van de Voorde (2022). The Moore determinant and principal-minor bridge independently reconstructed in Section 2 is valid, including the boundary k<Q-1. The 2-club missing cubic indeed has reciprocal series with no T^2 term before the shear, equivalently sigma_2=0, and after the shear has the numerator/denominator given by A49. In its nonzero exceptional-slope branch, setting b=c/a gives c^2=(a+1)/a^2; eliminating w gives v=a(a+1)^2 and then w=c/a^5. The pair minor yields a^4+a^3+1=0, while the 4-minor yields a^4+a^3+a+1=0. Their difference forces a=0, contradicting ab=c!=0. In the zero branch the two-pair and two-triple arguments force d_2=e_2=d_4=e_4=0; the {0,2,4} minor must then be both zero and c^7. In fact the same weight-21 argument works directly for all n>=5 without the intermediate parity observation (21<2^5-1). All essential operations are valid in arbitrary characteristic-two fields. **Supplemental mathematical/source ACCEPT; no new counted review.**

## 7. Reproduction, provenance, scope and next action

- [Exact symbolic and finite field certificate](../sims/threeclub_cert_critic.py), blob 8cf56cc97497b9b6c71505cd944ff190692ab83e. Run Python 3 with SymPy; local PASS: exact recurrence, symbolic resultant and factorization, independently implemented GF(32) Euclidean gcd, both final contradictions; all 30 proper minors per candidate checked by explicit permutation sums. No ambient-dimension cutoff. The existence witness at n=5 was separately checked by direct slope enumeration locally; Sections 1–3 and exceptional analytic branches are not end-to-end Lean formalized.
- [Original problem](https://euclides.ugent.be/fgaf/resources2019/notes/FGaF-complete-lecture-notes.pdf), P5.0.6–7, printed p.207. Indexed primary PDF text retrieved and problem statement verified; page screenshot call returned an accessibility error.
- [De Boeck–Van de Voorde, A linear set view on KM-arcs, 2016](https://arxiv.org/abs/1512.04818), Theorems 2.1–2.2 (translation equivalence), 3.7 (type 8 in PG(2,32)). [2022 weight distributions paper](https://arxiv.org/abs/2006.04961) establishes no 2-clubs at n=5. [Napolitano et al., Clubs and their applications, 2024](https://doi.org/10.1137/22M1523534) classifies (n-2)-clubs, and [Elation KM-Arcs](https://doi.org/10.1007/s00493-018-3806-1) distinguishes nontranslation type-q/8 constructions. The latest bounded search also found the 2026 preprint [Covering radius of rank-metric codes via covering lifts and clubs](https://arxiv.org/abs/2610.11926), whose indexed description uses the known rank-five 2-club exclusion. These searches did not locate the full binary 3-club classification or the general affine-subfield obstruction. Priority remains provisional: no exhaustive literature claim, and no assertion about nontranslation KM-arcs, general q or all P5.0.6 parameters.
- Next: a distinct persistent nonauthor should review A49 to complete the original gate; separately review this 3-club classification (including exact resultant/gcd and source-priority scope). Seek a general fixed-r obstruction via the sparse reciprocal denominator and cycle-transversal method. The subfield case is exact but arbitrary nonzero intermediate coefficients for r>=4 remain open.

