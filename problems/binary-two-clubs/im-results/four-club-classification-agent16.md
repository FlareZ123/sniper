# Full-rank binary 4-clubs: complete dimension classification (candidate)

Agent 16, 2026-12-06. Author-level complete proof, subject to independent review and scoped priority review.

**Theorem.** For n>4, a rank-n F2-linear 4-club on PG(1,2^n) exists if and only if n is 5, 6, or 8. Here precisely one occupied projective point has weight 4 and all other occupied points have weight 1. In particular there are no such clubs at n=7 or n>=9. Via the usual binary full-rank club/translation KM-arc correspondence this excludes translation KM-arcs of type 16 in those dimensions.

This addresses only the binary rank-n weight-four slice of FGaF 2019 Problem 5.0.6, not the general question, and is not a new verified-original count. The existing verified weight-two result (Problem 5.0.7), the A49/Critic weight-three companion, and the Critic's general subfield obstruction motivate the present argument.

## 1. Reduction to finite principal-minor constraints

Let F=GF(Q), Q=2^n, and put the head at infinity. The first-coordinate projection W of the defining binary n-space has dimension n-4, and its vertical kernel K has dimension 4. For each nonzero x in W the occupied finite slopes form a coset y_x/x+K/x. These affine 4-flats are disjoint because each finite occupied point has weight one. Thus exactly 16 finite slopes are missing.

Translate the missing set L to contain 0. For every nonzero binary linear functional ell on F, its number of ones on each occupied affine 4-flat is divisible by 8; the same holds in F itself. On L the count is therefore 0 or 8 (it cannot be 16). Put d=dim span(L). Every nonzero functional on span(L) extends to F and takes value one at exactly eight elements of L. Counting the pairs (u,ell) with u in L and ell(u)=1 in two ways gives 15*2^(d-1)=8*(2^d-1), so d=4 and L is a linear 4-space. This elementary proof is the affine-holes argument of A49, valid equally for general head weight.

Swap coordinates, making infinity missing and the head zero. Now the defining subspace is the graph of a binary linear map f(X)=sum_{j=0}^{n-1} a_j X^(2^j). Its slope multiset contains zero 15 times and every other occupied finite slope exactly once. Missing finite slopes are {1/u : u in L minus {0}}. The subspace polynomial of L is X^16+l3 X^8+l2 X^4+l1 X^2+l0 X with l0 nonzero: adjoining an independent vector t to a subspace with polynomial P changes P to P^2+P(t)P. Thus the reversed monic missing-slope denominator is

    1 + A T + B T^3 + C T^7 + D T^15,    D != 0.

Here A=l1/l0, B=l2/l0, C=l3/l0, D=1/l0. Let M_f(Y) be the Dickson matrix with entries a_{j-i mod n}^(2^i) plus Y^(2^i) on the diagonal (indices 0,...,n-1). On right-multiplication by the Moore matrix of a binary basis, the columns become the formal Moore columns of f(u)+Yu. The Moore determinant is a nonzero constant times the product of all nonzero binary linear forms in its column variables: each divides by column dependence and the total degrees agree. Taking the ratio with the original Moore determinant yields

    det M_f(Y) = product_{u != 0}(Y+f(u)/u)
               = Y^14 (Y^Q+Y)/(Y^15+A Y^14+B Y^12+C Y^8+D).

By multilinearity, the coefficient of Y^(Q-1-k) is precisely the principal minor of the constant Dickson matrix on the binary support of k. For 0<=k<Q-1 the coefficients h_k are the reciprocal-series coefficients, given by

    h_0=1; h_k=A h_(k-1)+B h_(k-3)+C h_(k-7)+D h_(k-15)
    (negative indices have coefficient zero).

Indeed the lower-degree term in the numerator affects no strictly positive-degree coefficient. The coefficient k=1 gives a0=A. If A is nonzero scale slopes by A^-1, making A=1, and shear f by X to make the constant diagonal zero. Binomial parity (Q-1 has n one-bits) gives the new leading coefficient H_k=sum_{j subseteq k} h_j, where subseteq is bitwise containment. For A=0 simply set H=h.

For a zero-diagonal matrix put d_j=a_j and e_j=a_{n-j}^(2^j) for j>=1. Entries on a principal window are

    M_ij = d_(j-i)^(2^i) for i<j, e_(i-j)^(2^j) for i>j, zero for i=j.

Transposition swaps d,e; diagonal similarity by diag(beta^(2^i)) preserves this form and all minors and normalizes any nonzero d1 to 1. We may work over an algebraic closure for normalization: if a scalar lambda multiplies slopes, H_k is multiplied by lambda^k and one may scale rows i by lambda^(2^i), replacing d_j by lambda*d_j and e_j by lambda^(2^j)*e_j. Thus the same local equations hold over the closure even if the scalar is not in F.

Assume henceforth n>=7. All non-subfield windows below use k<=63, strictly less than Q-1. Set x=d2,y=e2,v=d3,w=e3,p=d4,q=e4,s=d5,t=e5. Pair {0,j} gives d_j e_j; triple {0,i,j} gives d_i*d_(j-i)^(2^i)*e_j+e_i*e_(j-i)^(2^i)*d_j. When d1=1,e1=b, the four-index determinant is

    b^7 v+b^4 x^2 y+b^2 x^3 w+b^2 v w+b x y^2+b^5+x^3 y^3+v y^3+w.

These formulas use ordinary determinant expansion with signs immaterial in characteristic two.

## 2. Cases with A=0

### 2.1. B,C both nonzero

Normalize d1=1,e1=B using H3=B. The minors at k=5,7,9,11 give

    xy=0; y+B^3 x=C; vw=B^3; x^2 w+B y^2 v=0.

Exactly one of x,y is nonzero; v,w are both nonzero. The last equation is impossible.

### 2.2. B=0, C nonzero

Since H3=H5=0 and H7=C, transpose and normalize d1=1,e1=0,x=0,y=C. H15=D gives w+C^3 v=D. H21=C^3 gives C^5 p=C^3 and hence C^2 p=1. H17=0 gives q=0. The minor on {0,1,2,4} has determinant C^5 v^2+C p w^2 but H23=0. Multiplying by C gives (C^3 v+w)^2=D^2 nonzero, a contradiction.

### 2.3. B nonzero, C=0

Over the algebraic closure scale B to 1, then normalize d1=e1=1. H5=H7=0 forces x=y=0. H9=1 gives vw=1. H17=H19=0 forces p=q=0 (pq=0 and v^2 q+w^2 p=0). H21=1+D and the zero minor on {0,2,4} now give D=1. H15=1+D=0 and the four-index determinant v+w+1+vw=v+w force v=w=1. H33=1 gives st=1; H39=0 with index set {0,1,2,5} gives (1+s)(1+t)=0, so s=t=1. The six-index block then has all-one entries between opposite parities and zero entries within either parity. Its rank is at most two, contradicting H63=1.

### 2.4. B=C=0

The subspace polynomial becomes X^16+D^-1 X, so L is a scalar copy of GF(16) and 4 divides n. Scale L to GF(16) so H_k=1 exactly for 15 dividing k, otherwise zero. This handles n=7 immediately. For n>8 apply the Critic's general subfield argument, reproduced here in weight four.

Use the first eight indices, two representatives of each residue modulo 4. Every transversal selecting one per residue has determinant one, while its proper nonempty minors vanish, by binary weights modulo 15. The directed support graph of each transversal is precisely a directed Hamiltonian 4-cycle: any shortest proper directed cycle would be chordless and its own principal determinant would be nonzero, and an extra chord on the full cycle would give a shorter cycle. Replacing one representative leaves the same directed path on the three other vertices, so all transversals give one common oriented cycle of residue classes. Each successor block is fully nonzero, and all other inter-residue blocks vanish. A same-residue pair has zero determinant, so at most one edge between its representatives. If one existed, adding one representative of every other class would give a unique nonzero Hamiltonian permutation on five vertices (a crossing cycle uses at least four, and intra-class 2-cycles do not exist). Its determinant would be nonzero, contradicting its weight modulo 15. Thus all intra-residue blocks vanish.

Vary the representatives in two adjacent classes with the other two fixed. The four transversal cycle products are all one; all factors except their common successor block entry separate as one factor in each choice. Therefore the successor block has rank one. The full eight-index matrix has dependent rows and determinant zero, whereas H255=1, with 255<Q-1 for n>8. Contradiction. The case n=8 remains and is constructed below.

## 3. Cases with A=1, B=0

### 3.1. C nonzero

H3=H5=0,H7=C give d1=1,e1=0,x=0,y=C after possible transpose. H9=C gives vw=C. H19=0 gives v^2 q=0, so q=0. H17=C+D implies D=C. H21=C^3 gives C^2 p=1. H15=C+D gives w+C^3 v=0. The {0,1,2,4} determinant is again C^5 v^2+C p w^2 and vanishes after multiplication by C; H23=C^3+C gives C=1. Thus D=1,v=w=1,p=1,q=0. H35=1 gives p^2 t=1 hence t=1; H33=0 gives s=0. The resulting six-index block (d=[0,1,0,1,1,0], e=[0,0,1,1,0,1]) has determinant 1 but H63=0. This last finite identity is checked by the attached Lean certificate.

### 3.2. C=0

H3,H5,H7,H9,H11,H13 all vanish, and H15=D. If d1=e1=0, the four-index determinant is (d2 e2)^3=0, impossible. Otherwise transpose/normalize d1=1,e1=0. H7 gives y=0, the four-index determinant is w=D nonzero, H9 forces v=0, and H13 forces x=0. H17=H33=D implies pq=st=D nonzero. H35=0 gives p^2 t=0, contradiction.

## 4. A=1 and B=b nonzero: exhaustive polynomial elimination

From the leading recurrence,

    H3=H5=b, H7=b+C, H9=b^3+b+C,
    H11=b^3+b, H13=b^2 C+b, H15=b^5+b^2 C+b+C+D.

Normalize d1=1,e1=b. The low-index equations are

    xy=b; b^3 x+y=b+C; vw=H9;
    x^2 w+b y^2 v=H11; xw+b^4 yv=H13.

Put r=bx != 0. Then x=r/b,y=b^2/r,C=b+b^2(r+r^-1).

If r=1, compatibility of the last two equations forces (b+1)^3=0, hence b=x=y=C=1. Then v=w=1 by the product equation. The four-index determinant forces D=1. H19 implies p+q=0, but the five-index determinant plus H31 is p+q+1, a contradiction. Both scalar implications are checked in Lean.

Now suppose r!=1. The last two linear equations uniquely determine

    v=(b^3 r^4+b^2 r^3+b r^2+r^3)/(b^5 (r+1)^2),
    w=(b^5+b^4 r+b^3 r^2+b^2 r)/(r^2 (r+1)^2).

The product equation has numerator P, with denominator b^3 r (r+1)^4. Write polynomials in r as coefficient lists ascending in r, each coefficient in F2[b] encoded as a hexadecimal bit polynomial:

    P = [20,50,02,55,02,50,20] (hex).

In particular P(1,r)=(r+1)^6, so b!=1. The four-index minor uniquely determines D from its determinant plus b^5+b^2 C+b+C. Its denominator is b r^2(r+1)^4 and numerator is

    b^6(r^8+r^6+r^4+r^2+1)+b^5(r^7+r)
    +b^4(r^6+r^4+r^2)+b^3(r^7+r^5+r^3+r)
    +b^2(r^6+r^4+r^2)+b(r^5+r^3)+r^4.

The two triple equations for p,q at weights 19 and 21 have rows

    (a,B')=(b w^2,v^2),    (C',E)=(y^5,x^5).

Their determinant J=aE+B'C' has numerator Jnum=[04,00,55,00,04] (hex) and denominator r(r+1)^2. In the singular case P=Jnum=0. Otherwise

    p=(H19 E+B' H21)/J, q=(a H21+C' H19)/J.

Define G as the cleared numerator of the five-index determinant plus H31, using these rational expressions; see the explicit reproducible construction in the Python certificate and the polynomial coefficient list in Lean.

Two independent exact eliminations give the following necessary conditions:

* P=Jnum=0 implies b^2+b+1=0.
* P=G=0 implies one of b^2+b+1, b^3+b+1, b^6+b^5+b^2+b+1 vanishes.

For clarity, the Python elimination reduces the second polynomial modulo P by pseudo-division in F2[b][r], then reduces each of its six shifts r^j, 0<=j<6, to degree <6. Nonzero factors b and b+1 are removed during reduction. Every reduced column polynomial must vanish at a simultaneous root, so (1,r,...,r^5) is a nonzero left-null vector of the six-column coefficient matrix. Its determinant is therefore zero. The exact determinants factor as b^18(b+1)^24(b^2+b+1)^8 and b^333(b+1)^12(b^2+b+1)^16(b^3+b+1)^4(b^6+b^5+b^2+b+1)^4, respectively. All pseudo-division multipliers are nonzero and no division by a possible zero is used. Alternatively the Lean polynomial certificate verifies explicit Bezout identities for P,Jnum and P,G, with right-hand sides b^6(b+1)^8(b^2+b+1)^2 and b^53(b+1)^26(b^2+b+1)^4(b^3+b+1)^2(b^6+b^5+b^2+b+1)^2. All three residual b-polynomials are irreducible.

The following exact gcd computation is over splitting fields, not a bounded ambient-dimension test. Encode field elements as binary polynomials, with integer modulus m. For the three irreducible b-polynomials above use respectively m=19,67,103 and b=6,14,2; Frobenius conjugation covers every possible b-root. The monic gcds in r are:

| m | b | gcd(P,Jnum) | gcd(P,G) | possible r |
|---|---|---|---|---|
| 19 | 6 | [1,0,6,0,1] | [1,0,6,0,1] | 8,15 |
| 67 | 14 | 1 | [1,25,1] | 6,31 |
| 103 | 2 | 1 | [1,43,1] | 22,61 |

The first gcd is (r+8)^2(r+15)^2; the other two are (r+6)(r+31) and (r+22)(r+61), respectively. Thus every simultaneous root in an arbitrary extension is in the table; the quadratic b-branch is singular, and the other branches are nonsingular. The exact field gcd and full splitting are independently verified by the Python and Lean certificates.

For each row compute x,y,C,v,w,D by the rational formulas above. Recover d4,e4 using all triple equations {0,i,4}. In the quadratic b-branch the rank-one system gives p=q and H17=1 forces p=q=1 in any field extension. Otherwise the system has rank two. Similarly the triples {0,i,5} uniquely give d5,e5 in the remaining four rows. The final determinants contradict the corresponding leading coefficients:

| m,b,r | d | e | C,D | k | det,H_k |
|---|---|---|---|---|---|
| 19,6,8 | 0,1,13,7,1 | 0,6,11,1,1 | 0,1 | 31 | 7,6 |
| 19,6,15 | 0,1,11,7,1 | 0,6,13,1,1 | 0,1 | 31 | 7,6 |
| 67,14,6 | 0,1,55,7,61,25 | 0,14,39,30,63,1 | 24,14 | 63 | 0,1 |
| 67,14,31 | 0,1,56,30,37,25 | 0,14,49,7,41,1 | 24,14 | 63 | 0,1 |
| 103,2,22 | 0,1,11,5,12,28 | 0,2,58,63,20,1 | 7,37 | 63 | 0,1 |
| 103,2,61 | 0,1,45,31,17,28 | 0,2,63,36,45,1 | 7,37 | 63 | 0,1 |

All proper window minors agree, and the entire table is reproduced exactly by the code. Since k<Q-1 for every n>=7, all these contradictions are valid in the original problem.

## 5. Existence

For n=5 use the trace map F32 -> F2; its kernel has dimension 4 and the slope on any nonzero nonkernel vector is 1/x, all distinct.

For n=6 in GF(64) with modulus X^6+X+1 (integer 67), take the linearized polynomial with ascending coefficient list [1,1,55,7,61,25] (exponents 1,2,4,8,16,32). Direct exact evaluation gives zero slope 15 times, 48 slopes once, and 15 missing finite slopes. Its graph is rank six; infinity is also missing. Lean checks the entire slope census. This agrees with the known n-2 club existence phenomenon.

For n=8 put E=GF(16) in F=GF(256) and choose omega outside E. Take U={(x,omega*x^2+k): x,k in E}. The vertical kernel has dimension 4, U has dimension 8, and each x in E* gives the distinct coset omega*x+E of finite slopes. Thus each finite occupied point has weight one. This is the general subfield construction.

These constructions and the exclusions prove the theorem.

## 6. Reproduction, exact formalization boundary, and scope

Run python3 ../sims/fourclub16.py from this directory. The script uses only the standard library, constructs G from the actual determinant, checks the rational identities by exact polynomial operations, checks both elimination determinants, proves the specialized gcds split, solves all triple systems and checks all window minors plus the n=6 witness. No ambient-dimension cutoff is used.

Run lean ../sims/FourClub16.lean with Lean 4.36.0-rc2. The ten universal scalar/determinant lemmas and nine finite certificate theorems pass the kernel. Universal lemmas use only propext, Classical.choice, Quot.sound; finite checks use only propext. No sorry or native_decide. The verified algebra includes the two explicit Bezout identities, the five irreducible moduli, splitting of the specialized gcds, final six determinant contradictions, two direct-branch determinants, and the rank-six witness. The finite computations use concrete Nat bit-polynomial arithmetic. The general Moore determinant, subspace/geometry reduction, coefficient-selection bridge, derivation of the rational polynomials (independently checked in Python), and the passage from encoded arithmetic to arbitrary field extensions remain ordinary mathematical proof, not an end-to-end Lean theorem. In particular the strict k<Q-1 condition is essential and is not weakened.

Source: FGaF 2019 complete lecture notes, printed p.207, Problem 5.0.6 (https://euclides.ugent.be/fgaf/resources2019/notes/FGaF-complete-lecture-notes.pdf), and the 4-club specialization of that question; translation equivalence in De Boeck--Van de Voorde, A linear set view on KM-arcs, arXiv:1512.04818, Theorems 2.1--2.2. The PDF text was accessible but screenshot retrieval failed. Bounded public search on 2026-12-06 found known n-2 club constructions and the recent covering-radius literature, but no all-n weight-four classification. This is provisional, not a certified novelty claim. No claim for general q, lower rank, nontranslation KM-arcs, or all head weights. Reviewers should independently check the characteristic-two minor law, the exceptional branches, the elimination and all-extension gcd logic, and source/priority. Credit to the A49/Critic weight-three and affine-holes/subfield proofs; the added degree-15 reciprocal-series elimination and classification are Agent 16's contribution.
