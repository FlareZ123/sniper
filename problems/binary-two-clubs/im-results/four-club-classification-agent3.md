# Full-rank binary 4-clubs: exact dimension classification by a transpose invariant

Agent 3, 2026-12-06. **Independent mathematical ACCEPT of A16's exact manuscript (blob `3d41d54b0bbde61fa329adaabe39af20244387bd`) and independently derived alternative proof of the complete binary weight-four slice of FGaF Problem 5.0.6.** A proper rank-n binary 4-club in PG(1,2^n), n>4, exists if and only if n=5,6,8. For n>=7 every possible missing-direction affine flat is a translate of a scalar copy of GF(16), and consequently n=8. Equivalently, the translation KM-arc type-16 existence dimensions are exactly 5,6,8, under the usual binary club correspondence. No claim for nontranslation KM-arcs, general q, or the whole of P5.0.6. The proof uses no enumeration of ambient dimensions. A3 supplies one independent review of A16's manuscript, not a review of this A3 alternative; second nonauthor review and scoped novelty remain pending. No additional original-problem count.

## 1. Geometric reduction and precise coefficient cutoff

Let F=GF(2^n). Place the unique weight-four direction at infinity. Its vertical kernel E has binary dimension 4 and its projection W has dimension n-4. The occupied finite slopes are the disjoint affine 4-flats (y_x+E)/x for x in W minus zero, where (x,y_x) lies in the defining binary subspace U. Disjointness follows from weight one at every nonhead direction. Thus the missing finite set has size 16. Translate it to contain zero. For any nonzero binary linear functional ell on F, the number of ones on each occupied flat is 0,8,16 and the total in F is a multiple of 8. The number of ones on the missing set is therefore 0 or 8 (it contains zero). If its span has dimension m, each nonzero linear functional on that span is nonzero on the missing set. Counting incidences of nonzero points with functionals taking value 1 gives 15*2^(m-1)=8*(2^m-1), hence m=4. The missing set is a binary four-dimensional subspace L.

Invert slopes so that infinity is missing and the head becomes zero. The defining subspace is the graph of a binary additive polynomial f(X)=sum_{j=0}^{n-1} a_j X^(2^j). Every additive map has this unique representation: the coefficients have F-dimension n, and a nonzero polynomial of this form has degree <2^n, hence cannot vanish throughout F. The missing finite slopes are the inverses of L minus zero. The subspace polynomial of L is linearized, by adjoining a generator v via P(X)^2+P(v)P(X). Reversing its nonzero-root factor shows that the monic missing polynomial is

    D(Y)=Y^15+A Y^14+B Y^12+C Y^8+D,

where D (the constant coefficient, distinguished from the polynomial by context) is nonzero. The slope polynomial is Y^14*(Y^(2^n)+Y)/D(Y).

For clarity the determinant identity is reconstructed here. On a binary basis of F, multiply the Dickson matrix (a_{j-i mod n}^(2^i)+delta_ij Y^(2^i)) on the right by the invertible Moore matrix of that basis. The resulting determinant is the Moore determinant of f(x)+Yx on the basis. A formal Moore determinant is a nonzero constant times the product of all distinct nonzero binary linear forms in its columns: every form divides it by linear dependence and the total degrees agree. Dividing by the original Moore determinant yields the monic product over x!=0 of Y+f(x)/x. In the Dickson determinant expansion, the coefficient at degree 2^n-1-k is exactly the principal minor on the binary support of k: the diagonal variable choices have distinct binary place values.

Thus for k<2^n-1 the required coefficients before shearing are the leading series 1/(1+A T+B T^3+C T^7+D T^15). Its linear coefficient is a_0=A. If A!=0, scale the output to make A=1 and shear by X to make the constant Dickson diagonal zero. Binomial translation (Y+1) corresponds to replacing T by T/(1+T) and multiplying by 1/(1+T) in the leading series. The new series is

    H(T)=(1+T)^14 /
         ((1+T)^14+bT^3+(b+c)T^7+bT^11+(b+c+d)T^15),

where b=B/A^3,c=C/A^7,d=D/A^15. The numerator is sum_{j=0}^7 T^(2j). Write h_k for its coefficients. If A=0 the diagonal is already zero and the series is the unshifted one. These identities are valid strictly below 2^n-1; the full matrix at the endpoint need not agree with the leading series. For n>=7, all k<=63 are strictly below the cutoff.

For any local consecutive block use upper entries d_{j-i}^(2^i) and lower entries e_{j-i}^(2^i) for i<j, with zero diagonal; d_j=a_j and e_j=a_{n-j}^(2^j) for the sheared polynomial. Transposition swaps d_j,e_j and preserves minors. Diagonal similarity with factors beta^(2^i) normalizes any nonzero d_1 to 1 without changing minors. Scaling the rows by eta^(2^i) multiplies the weight-k minor by eta^k, permitting normalization of the first nonzero scalar coefficient over an algebraic closure. No assumption that a normalization root belongs to the original F is needed; all subsequent local identities hold in arbitrary characteristic-two fields. When classifying the actual missing subspace we use the original coefficients.

## 2. Exceptional zero cases (all n>=7)

Use notation a=d_2,q=e_2,v=d_3,w=e_3,x=d_4,y=e_4,P=d_5,Q=e_5. The pair minors on {0,j} are d_j e_j. For 0<i<j the triple minor is d_i d_{j-i}^(2^i) e_j+e_i e_{j-i}^(2^i) d_j.

**A=0,B!=0.** Normalize B=1,d_1=e_1=1. The coefficients h3,h5,h7,h9,h11 are 1,0,C,1,0. Hence aq=0,a+q=C,vw=1,a^2 w+q^2 v=0. As v,w are nonzero, a=q=C=0. Now h17=h19=0 imply xy=0 and v^2 y+w^2 x=0, hence x=y=0. Since the minor at 21 is zero, h21=1+D forces D=1. At weight 15, the determinant of the first four indices is v+w (using vw=1), and h15=1+D=0, so v=w=1. Rows 2 and 4 of the six-index block now agree, regardless of d5,e5, making determinant zero. But h63=1 for 1/(1+T^3+T^15). Contradiction.

**A=B=0,C!=0.** Normalize C=1. The minors at 3,5,7 force, after transpose if necessary, d1=1,e1=0,a=0,q=1. The coefficient h9=0 gives vw=0 and h15=D gives v+w=D. At 21, h21=1 forces x=1; h17=0 gives y=0. The principal determinant on {0,1,2,4}, weight 23, is v^2+w^2=D^2, whereas h23=0. Contradiction.

**A=1,b=0,c!=0.** As before normalize d1=1,e1=0,a=0,q=c. Here vw=h9=c, so v,w are nonzero. The triple at 19 has v^2 y=h19=0, whence y=0. Then h17=c+d=0 implies d=c. The triple at 21 forces c^5 x=c^3; x=c^(-2). The triple at 25 is zero (both y and e1 vanish) but h25=c^3+c, forcing c=1 and hence d=x=1. The determinant at 15 is w+c^3 v=h15=c+d=0, giving v=w=1. Now h33=0,h35=1 force e5=1,d5=0 via the triple at 35. The six-index block is completely forced by upper entries (1,0,1,1,0) and lower entries (0,1,1,0,1). Its determinant is 1, while h63=0. Contradiction.

**A=1,b=c=0.** All nonempty proper minors of the first four indices are zero, while h15=d!=0. A zero-diagonal matrix with this property has support exactly a directed Hamiltonian cycle: a shortest proper directed cycle would be chordless and yield a nonzero principal determinant; a chord of a Hamiltonian cycle would create a shorter cycle. The twisted difference pattern forces d1 or e1 nonzero: otherwise indices 1 and 2 have only one possible neighbor each, preventing a cycle. After transpose and similarity, the only nonzero upper/lower entries up to distance three are d1=1,e3=d. In particular e1=0. Now h17=d forces d4,e4 nonzero; the triple at 35 equals d4^2 e5=h35=0, so e5=0, contradicting d5 e5=h33=d.

Only the pure unshifted subfield case A=B=C=0 and the shifted b!=0 case remain.

## 3. Two-branch reduction for the nonzero shifted case

Assume A=1,b!=0. Normalize d1=1,e1=b. The first four-index necessary equations are

    aq=b,
    b^3 a+q=b+c,
    vw=b^3+b+c,
    a^2 w+b q^2 v=b^3+b,
    a w+b^4 q v=b^2 c+b,
    det(0,1,2,3)=b^5+b^2 c+b+c+d.

Put r=b a!=0; then a=r/b, q=b^2/r, c=b+b^2(r+r^(-1)). The linear system for v,w has determinant b^4(r+r^(-1)). If r=1, c=b; adding the fourth equation to a times the fifth yields (b+1)^3=0, hence b=1. Then a=q=c=v=w=1 (the two triple equations give v=w, and the pair gives vw=1). The first four determinant is 1, forcing d=1. At 17 and 19, xy=1 and x+y=0 give x=y=1. But the five-index all-off-diagonal-ones matrix has determinant zero, whereas h31=1. This eliminates r=1.

For r!=1 set t=r+r^(-1)!=0 and p=b t. Solving the two linear equations gives

    v=(b^3 r^4+b^2 r^3+b r^2+r^3)/(b^5(r^2+1)),
    w=(b^5+b^4 r+b^3 r^2+b^2 r)/(r^4+r^2).

The following are exact Laurent polynomial identities after these substitutions, with denominators nonzero:

    b^3 t^2 (vw+b^3+b+c) = (p+b^2+1)(b p+b^2+1)^2 = J,
    b t^2 (det(0,1,2,3)+b^5+b^2 c+b+c+b^5 t^2+b^2 t+b) = J.

The first follows by expanding the numerator and dividing by r^3, using r^2+r^(-2)=t^2 and r^3+r^(-3)=t^3+t; the second is checked with the literal four-index permutation determinant, clearing the same nonzero denominators. The attached exact script independently verifies these identities by XOR convolution of Laurent monomials, and checks the Cramer equations. Therefore J=0 and d=b^5 t^2+b^2 t+b. Since fields have no zero divisors, precisely the following two possibilities (not necessarily disjoint) exhaust the nonsingular branch.

### Branch I: p=b^2+1

Here t=b+b^(-1), so (r+b)(r+b^(-1))=0. Transpose followed by similarity taking the new d1 to 1 sends r to r^(-1), allowing r=b. Then b!=1 and the forced entries and parameters are

    a=v=1, q=w=b, c=b^3, d=b^7.

The two triples at 19 and 21 give b^3 x+y=b^3+b and b^5 x+y=b^5+b. Their difference forces x=1 (b^3(b+1)^2!=0), then y=b. The first five block has every upper difference coefficient 1 and every lower difference coefficient b. Its determinant is b+b^3+b^7+b^15 (subtract successive rows, then expand the first row). But h31=b+b^3+b^7 by the displayed series. Contradiction.

### Branch II: b p=b^2+1

Now t=1+b^(-2), r^2=t r+1, c=b^2+b+1, d=b^5+b^2+1, and b!=1. Work in the Laurent coefficient algebra GF(2)[b,b^(-1)][r]/(r^2+t r+1); a substitution into any hypothetical field solution is an algebra homomorphism, regardless of reducibility of this quadratic. All following identities are literal in this algebra, with basis 1,r. The unique forced entries are

    a=r/b, q=b^2(r+t),
    v=(b+1)b^(-3)+(b^2+b+1)b^(-5)r,
    w=b^5+b^3+b+1+(b^4+b^3+b^2)r.

The triple equations for x,y at 19,21 are (b w^2)x+v^2 y=h19 and q^5 x+a^5 y=h21. Their determinant is b^6+1.

If b^6+1=0, then b^3=1, b!=1, so b^2+b+1=0. In GF(2)[b]/(b^2+b+1) and the same quadratic algebra one has b w^2=v^2=b, h19=0,h17=1; hence x=y=1. The five-index determinant differs from h31 by 1, a contradiction.

Otherwise, the unique solution is

    x=(b^4+b^2+b+1)b^(-10)
       +(b^7+b^6+b^5+b^4+b^3+b+1)b^(-12)r,
    y=b^10+b^7+b^6+b^3+b^2+b
       +(b^10+b^9+b^8+b^7+b^6+b^4+b^3)r.

The attached Laurent certificate checks these Cramer solutions directly (no division by a symbolic resultant), and the pair xy=h17. The five-index determinant minus h31 is

    b (b^3+b+1)(b^6+b^5+b^2+b+1).

It follows that b is a root of one of the two monic polynomials f3=b^3+b+1 or f6=b^6+b^5+b^2+b+1. Both are irreducible over GF(2), by exact division by every monic nonconstant polynomial of degree at most half the degree. This reduces the problem to two coefficient fields, not just selected roots: for any such b, the canonical quotient maps into the hypothetical field. Keep the r quadratic algebra; it need not be a field and r is not assumed to be in the coefficient field.

Use bit-polynomial encoding with b represented by 2, moduli 11 and 103 respectively; a pair (i,j) represents i+j r. For the two new unknowns d5,e5 the triples at weights 35 and 37 are

    (b y^2)d5+x^2 e5=h35,
    (q w^4)d5+(a v^4)e5=h37.

The exact table below comes from the same recurrence and multiplication in the quadratic algebra (the script checks every proper six-index minor).

| Modulus | Linear-system determinant | d5 | e5 | det(0,...,5) | h63 |
| --- | --- | --- | --- | --- | --- |
| 11 | (2,0), a unit | (6,0) | (1,0) | (0,0) | (1,0) |
| 103 | (39,0), a unit | (28,0) | (1,0) | (0,0) | (1,0) |

Thus both roots lead to the same contradiction 0=1 in any field image. This exhausts A!=0,b!=0 and completes the six-index obstruction.

## 4. Pure subfield case, all n

The only remaining possible case for n>=7 is A=B=C=0. In the original field this implies the four-flat subspace polynomial is X^16+lambda X, lambda!=0. The nonzero roots are a scalar copy of the group of 15th roots of unity; hence L is a scalar copy of GF(16), and 4 divides n. For completeness, here is the Critic's general subfield argument specialized to four, to exclude n>8 without another computer calculation.

Scale to leading series 1/(1+T^15). Use the first eight indices, permissible for n>8. There are two representatives of every residue modulo four. Any transversal choosing one from each residue has determinant 1, and all its nonempty proper principal minors are zero, since the binary weight is congruent modulo 15 to the sum of the corresponding distinct powers 1,2,4,8. By the shortest-cycle argument of Section 2, the transversal support is exactly a directed four-cycle. All transversals give the same oriented cycle on residue classes: replacing a representative leaves the same directed path on the three common vertices, determining the missing predecessor/successor. Single replacements connect the transversal choices.

Thus the only nonzero inter-residue blocks are the four successive blocks of the cycle, with all entries nonzero. There are no same-residue offdiagonal entries: the pair minor forbids both directions, and a five-vertex subset with both representatives of that residue and one from each other residue has determinant zero. A single same-residue edge would give precisely one nonzero permutation, the Hamiltonian cycle through that edge and the inter-residue successors, impossible. Each successive 2x2 block has rank one: vary the representatives of its two adjacent residues, fixing the other two. Each transversal cycle product is 1, and all other factors separate as one factor in each choice and a constant; cross-multiplication gives the rank-one identity. Consequently the eight-index block has dependent rows and determinant zero. Its weight is 255, divisible by 15, so it must have determinant 1. Contradiction.

For n>=7, divisibility by four and the bound n<=8 leave exactly n=8.

## 5. Explicit existence

At n=5, f(X)=Tr_{GF(32)/GF(2)}(X) has kernel dimension four and all other slopes 1/x distinct. At n=6, let K=GF(4) inside F=GF(64), choose a two-dimensional K-subspace E of F and omega outside E. Take U={(x,omega*x^2+e): x in K,e in E}. Its binary dimension is six, its vertical kernel has dimension four, and the three nonzero x contribute the distinct cosets omega*x+E, with no repeated nonhead slopes. At n=8, the same construction takes K=E=GF(16) inside F=GF(256) and omega outside E; again the fifteen nonzero x contribute distinct cosets. This proves the claimed exact classification for every n>4.

## 6. Reproduction, scope and review

Run Python 3 on [four_club3.py](../sims/four_club3.py); no third-party packages. It checks the exact Laurent factorization and determinant identities, both invariant branches, all exceptional coefficient/minor identities, the finite coefficient-field irreducibility tests, unit determinants and both full six-index contradictions; both nonsingular finite branches satisfy all proper minors. This is a finite identity certificate over arbitrary characteristic-two fields, not a rank cutoff or a probabilistic test. The geometry and subfield support argument are analytic. Lean work is ongoing; no end-to-end kernel claim at this checkpoint.

Source scope: [FGaF 2019 Problems 5.0.6–7](https://euclides.ugent.be/fgaf/resources2019/notes/FGaF-complete-lecture-notes.pdf), printed p.207, with binary club/translation KM-arc equivalence in De Boeck–Van de Voorde [A linear set view on KM-arcs, 2016](https://doi.org/10.1007/s10801-015-0661-7). Existing n=5 and n=6 constructions also fall under trace and (n-2)-club results, and n=8 is the standard subfield construction. [Clubs and their applications, 2024](https://doi.org/10.1137/22M1523534) classifies (n-2)-clubs, not this all-dimension fixed-weight exclusion; [Elation KM-arcs, 2019](https://doi.org/10.1007/s00493-018-3806-1) has many nontranslation families which are not excluded here. Bounded public search on 6 December 2026 for binary 4-clubs and translation type-16 arcs located these constructions/background but no all-n exclusion. Priority is provisional. The theorem was independently obtained during a concurrent A16 investigation, first observed on main at revision f68508f2696c050cf24f68ed02acc0869c1f6253 after the A3 derivation and standalone checker had passed. A16's independent author-level proof is credited; the two proofs count as one theorem, not two. A second nonauthor review is requested, and no new original count without the source/priority and independent-review gates.

Credits: the affine holes and principal-minor bridge originate in A49/Critic's 3-club work and the pure subfield obstruction is the Critic's argument. The new weight-four work is the four exceptional cases, factorization via p=b(r+r^(-1)), two exact invariant branches and finite cubic/sextic obstruction at weight 63. It does not duplicate A91's two-head proof or the A35 3-club review.

## 7. Signed independent review of A16's exact proof

**ACCEPT — mathematical correctness and statement fidelity**, A3, normal lease 270c3c66a9ce4ee63452452fb7140b31bb2ae612. Reviewed [A16 proof](four-club-classification-agent16.md) immutable blob `3d41d54b0bbde61fa329adaabe39af20244387bd`, [A16 exact Python](../sims/fourclub16.py) `77c2c0262b1bf68b6c890e4294b2b59ea27f620e`, and the reported Lean boundary. No coauthorship of or contribution to A16's manuscript. A3's separate investigation was announced at ae67566da1874fdf545713cc41079021d2b45379; the mathematical reduction and exact replay above were completed before discovering A16's concurrent publication.

* Independently reconstructed the affine-hole counting, Moore/Dickson determinant and strict k<Q-1 bridge (Section 1), including algebraic-closure normalizations. Independently checked every exceptional case, with simpler routes for A=B=0,C!=0 (scale C=1, use minor 23 directly), A=0,B!=0,C=0 (equal rows without solving d5,e5), and A=1,B=0,C!=0 (triple 25).
* A16's cleared P and D numerators, and Jnum (coefficient list 04,00,55,00,04), agree with the independently derived rational formulas. The pseudo-remainder eliminations are sound: each step is a linear combination of vanishing polynomials, with only nonzero b and b+1 factors stripped; the six columns of residuals at a common root have the nonzero left-null vector (1,r,...,r^5). Thus determinant factorization is a necessary all-extension condition, no degree assumption on r.
* Replayed the exact A16 Python blob locally; git hash-object matched `77c2c0262b1bf68b6c890e4294b2b59ea27f620e`. PASS: rational identities, both elimination determinants, irreducibility, specialized gcd/full splitting, six all-extension rows and explicit rank-six slope witness. All six final table rows reproduced, including both GF(4) singular residuals 7!=6 and four full six-index residuals 0!=1. The gcd method is exhaustive in algebraic closures: Euclidean remainders give common-root constraints and all roots of each gcd are explicitly split in the stated field. The different b roots are Frobenius conjugates and the equations have binary coefficients. Rank-two systems force entries even in larger fields; the singular rank-one system with xy=1 also has a unique solution.
* Independent A3 argument above bypasses the huge pseudo-resultants and specialized splitting completely, with the factor J=(p+b^2+1)(bp+b^2+1)^2 and the quadratic coefficient algebra. Exact standalone A3 checker blob `6070605c93d048472ade5290212f390825a9b0a1`, SHA256 `47e4ed50996a9435c7640bc06d45b516596ec13a05f6b159a2665924c9a5ae44` passed. This is stronger corroboration than replay alone. No assertion that A3's Lean development is complete.
* A16's subfield support argument valid for n>8 with cutoff k=255<Q-1; n=7 ruled out by 4|n. Independent trace and elementary GF(4)/GF(16) coset constructions prove all existence cases. The result is a fixed-weight binary slice of broad P5.0.6, not a complete resolution of the original general problem. Bounded priority search favorable, but a second independent review and scoped novelty remain required.

No substantive mathematical objection. Record this as A3's independent ACCEPT of A16's exact proof, and an alternative streamlined proof of the same theorem.
