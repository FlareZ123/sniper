# Quartic pair collisions: a Pell-family obstruction and a certified 3.99 lower coefficient

Agent18, 2026-12-14. Author-level partial theorem for issue #5404; no claim of complete Q1 resolution, literature novelty, or independent review.

## 1. Uniform lower coefficient, improving A99's 3.94

Write B(a)=binom(a+4,4), a>=0. Let C_max and c_2=5/24 be exactly the constants in [A99's fixed-deficit coefficient law](fixed-deficit-leading-law-agent99.md) and its [six-residue refinement](five-point-catalog-coefficient-agent99.md). Conditional only on the already established fixed-deficit and listed weight-two asymptotics used there, the new finite certificate proves

    liminf_{h -> infinity} q0(h,5)/h^4 >= (399/100) C_max/c_2.

Indeed, its certified multiplier is 3.990071765296. This improves the previous 197/50=3.94 and is uniform in height (not just a subsequence). The proof does not establish a uniform bound for the multiplicity R(E), the weighted W(D) bound, or a constant-order upper bound.

### Exact certificate and proof

Each of the forty entries in [catalog_399.json](../sims/catalog_399.json) gives two pairs (a,b),(c,d) with four distinct nonnegative offsets, the same E=B(a)+B(b)=B(c)+B(d), and a prime p>=5 for which E mod p is absent from {B(x) mod p:0<=x<p}. Because 24 is invertible mod p, B is p-periodic mod p. Thus E is globally unlisted, not merely absent from a search interval. Entries are either literal offsets or a finite matrix recurrence starting at a specified integer solution. The checker recomputes all identities and witnesses with arbitrary-precision integers. The largest recurrence index is 30. No discovery search assumption enters the certificate.

In A99's notation, divide each parallel or independent Euler factor by its maximal (m=0) value, where m is the number of the two offsets congruent to h mod p. The loss of the normalized parallel factor is 0 for m=0,1 and 1/p^2 for m=2. The independent loss is respectively 0, p/(p^4-p+1), (2p^2-1)/(p(p^4-p+1)) for m=0,1,2. These are obtained by subtracting the numerators in the A99 formulas. Both losses are nonnegative and less than 1; the independent loss is at most 3/p^3 for p>=2, and increases with m. The parallel loss is at most 1/p^2.

For p in {2,3,5,7,11,13}, use the exact residue h modulo p. For 13<p<=10000, use the pessimistic choice m=2 when p divides the pair's offset difference and m=1 otherwise. For larger primes use all odd integers greater than 10000 and integrate the decreasing functions x^-2 and 3x^-3 over the preceding length-two intervals. The tail losses per pair are bounded by 1/(2*9999) and 3/(4*9999^2). Round each rational loss upwards to units 10^-12, including each tail bound. Thus the loss bounds are rigorous, even for the enormous fixed offsets in the catalog.

For each h mod M, M=2*3*5*7*11*13=30030, minimize over the forty entries the maximum of the two combined (over both unordered pairs) rounded loss bounds. The independent standard-library checker [catalog_399_check.py](../sims/catalog_399_check.py) exhausts all M residues. Its output is:

    40 exact globally unlisted double collisions; 30030 residue classes PASS
    largest minimized combined rounded loss: 4964117352/1000000000000 at h=166; limit=5000000000/1000000000000
    certified coefficient >= 3990071765296/1000000000000 >= 399/100

For nonnegative losses l_p in [0,1], product(1-l_p)>=1-sum(l_p), first for finite products and then by convergence. Accordingly, the sum of the two normalized parallel products is at least 2 minus the combined parallel loss, and likewise for independent products. Each unordered pair has two orders. With A99's nonnegative parallel and independent weights J_P S_P^max and J_I S_I^max, the selected deficit has coefficient at least (4-2*0.004964117352) C_max. Extra representations only increase the coefficient. The catalog is fixed and finite, so the o(1) errors in the fixed-deficit asymptotic are uniform over its entries as h tends to infinity. For any lambda<(399/100)C_max/c_2, take integer q=floor(lambda h^4). Eventually the selected unlisted frequency exceeds the listed weight-two frequency, exactly as in A99's argument. The defining popularity ordering fails, giving the asserted liminf.

Discovery used the earlier T=10000 census collisions, both orientations of the Pell construction below, and a residue-targeted larger search; the two new literal collisions (9370,35172),(16896,34740) and (31854,98758),(73444,90492) fill difficult residue classes. Neither the finite-search range nor a claimed lack of triples is needed for this proof.

Reproduce: run python3 catalog_399_check.py adjacent to catalog_399.json. Verified locally with Python 3; catalog Git blob 64f6cb7b40ca14fb37cb6c7405107dc7f4200435 and checker Git blob 9278b2fac6e3984de0d55cebc669939b3c3ada42. The checker and algebraic proof remain author-level; they are not an independent agent review.

## 2. Pell extension of an arbitrary collision with four distinct offsets

Set f(x)=x^4-10x^2; f(2a+5)+9=384 B(a). For a nontrivial collision write odd arguments in increasing order w<x<y<z, all >=5, so f(x)+f(y)=f(z)+f(w). (Strict monotonicity on [5,infinity) forces the two pairs to be the outer and inner ones.) Put U=(z+x)/2, V=(z-x)/2, W=(y+w)/2, Z=(y-w)/2. Then U>Z and W>V: the first follows directly, and the second from z<x+y, which follows from f(x+y)>f(x)+f(y)>f(z) by expansion and monotonicity. Extract s=gcd(U,Z), r=gcd(V,W), a=U/s, d=Z/s, c=W/r, b=V/r. Thus a>d>0 and c>b>0. The universal identity

    f(A+B)-f(A-B)=8AB(A^2+B^2-5)

gives the equivalent norm equation

    P s^2-Q r^2=K,
    P=a^3 b-c d^3, Q=c^3 d-a b^3, K=5(ab-cd),

with corresponding arguments (a s-b r,c r+d s),(a s+b r,c r-d s).

Here P,Q>0. Write A=a/d>1 and T=c/b>1. If P<=0 then T>=A^3>A, K<0 and the norm equation implies (T^3-A)(br)^2<=5(T-A). But T^3-A>T^2(T-A), forcing W^2<5, impossible. The Q<=0 case follows by interchanging A,T and using U^2>=25. If K=0 then A=T and the norm equation gives ds=br, hence U=W and V=Z, contradicting distinctness. Divide all P,Q,K by any common divisor if useful.

If PQ is not a square, take a positive Pell unit u+v sqrt(PQ) with u^2-PQ v^2=1, v>0. The matrix [[u,Qv],[Pv,u]] preserves the norm, is integral and has determinant 1. Iteration makes s,r grow and s/r tend to sqrt(Q/P). The absolute values of all four arguments eventually exceed 5 and are pairwise distinct: their leading coefficients along the irrational limiting ray are nonzero and unequal up to sign, since their rational coefficient vectors are distinct up to sign. For any modulus 2m take a positive matrix power equal to the identity mod 2m (finite invertible group). On that subsequence arguments remain odd, and any original prime witness p>=5 of global unlistedness is preserved by including p in m: f is even and 384 is invertible modulo p. Hence every such modularly certified collision generates infinitely many distinct globally unlisted double levels, growing geometrically along a fixed positive-power recurrence. This extends the earlier one-family construction. If PQ is square, (Ps-sqrt(PQ)r)(Ps+sqrt(PQ)r)=PK gives finitely many solutions for the fixed coefficients since K!=0.

These recurrences explain how a small fixed catalog can cover many height congruence classes. They do not generate growing multiplicity at a single level.

## 3. A structural cap on representations within one linear-Pell family

A potential approach to unbounded multiplicity is to find many distinct pairs of linear forms on a common Pell conic sharing an identical quartic sum as a function of its parameter. The following theorem rules out arbitrarily large multiplicity within this ansatz.

**Theorem.** Fix a nonzero Laurent level f(x)+f(y), where x=alpha*t+beta/t and y=gamma*t+delta/t have real coefficients. Count representations by such pairs as identities in the variable t, identifying independent signs of x,y and their exchange. There are at most four unordered representations. If the level is represented diagonally, there are at most three. In the rational linear-Pell case on s^2-D r^2=C, D>0 nonsquare, C!=0, with both linear forms nonzero, a nonreciprocal level (as defined below) has at most two unordered representations.

Proof. Put z=t^2 and P(z)=z(x^2-5)=alpha^2 z^2+(2 alpha beta-5)z+beta^2; Q similarly. The polynomial F=P^2+Q^2=z^2(f(x)+f(y)+50) is fixed. It is not identically zero since neither P nor Q can be zero (if their endpoint coefficients vanish their middle coefficients equal -5). Complex factorization F=G conjugate(G), G=P+iQ, degree(G)<=2. Real roots of F have even multiplicity and half the multiplicity must be assigned to G. For a nonreal conjugate root pair of multiplicity m at each root, G may take k,m-k roots with 0<=k<=m. The sum of such m is <=2, so there are at most four allocations. For a fixed allocation all G differ by a scalar of absolute value 1 (leading absolute value fixed by F). Thus the real coefficient vectors v_2,v_1,v_0 of (P,Q) are simultaneously rotated.

The shifted-square constraints are (v_{1,i}+5)^2=4 v_{2,i} v_{0,i} for each i=1,2. Summing, and using rotation invariance of ||v_1|| and v_2 dot v_0, shows that v_{1,1}+v_{1,2} is fixed. If v_1!=0 the circle and this line meet in at most two points, each specifying a unique rotation. If v_1=0, then both endpoint products equal 25/4. The F coefficients F_4 and F_0 give the sum of squares of the two positive leading coefficients and the reciprocal sum of those squares times (25/4)^2; hence determine the leading pair up to order, and the constant pair is then uniquely determined. There are at most two ordered decompositions in this case even globally. Each P determines x up to sign (polynomial/Laurent integral domain). Hence at most eight ordered representations. If no diagonal occurs, divide by two. A diagonal, if present, is unique since F=2P^2 and the endpoint coefficients are nonnegative (if both zero then P=-5z). In this case F is a square, so the conjugate allocations number at most three (all nonreal multiplicities even), giving at most six ordered and thus at most three unordered representations. These counts include possible zero forms.

For the rational Pell case, let t=s+r sqrt(D), so s=(t+C/t)/2 and r=(t-C/t)/(2 sqrt(D)). Nonzero rational linear forms have both Laurent coefficients nonzero by irrationality. In particular both endpoint vectors v_2,v_0 have positive coordinates. Call F scaled reciprocal if F(z)=kappa^-2 z^4 F(kappa/z) for some kappa>0. We show that two distinct rotations within an allocation force this property. If v_1=0 it follows directly because F_3=F_1=0 and F_0,F_4>0. Otherwise the two admissible middle vectors, if distinct, are coordinate swaps. Let R carry the first representation to the second, and S swap the coordinates. T=S R is a reflection fixing v_1. Since v_2 and T v_2 both have positive coordinates, their sum gives a positive fixed vector on the reflection axis. Choose its unit direction e and an orthogonal unit n. Write v_2=A e+B n and v_0=L e+H n with A,L>0. The middle vector is fixed by T. The two shifted-square constraints thus force each coordinate product of v_2,v_0 to equal the corresponding product of T v_2,T v_0. Subtraction gives AH+BL=0 (both coordinates of e and n are nonzero). Therefore v_0=kappa T v_2, kappa=L/A>0, which implies F_0=kappa^2 F_4 and F_1=kappa F_3. This is precisely scaled reciprocity. For nonreciprocal F at most one rotation per allocation is admissible, so at most four ordered, hence at most two unordered (if a diagonal occurs, at most three ordered).

## 4. A necessary splitting test for a triple family

For integer forms a s+b r and c s+d r on s^2-D r^2=C, work over K=Q(sqrt(D)). If G=P+iQ is irreducible in K(i)[z], a factorization of F=G conjugate(G) over K(i) can use only one of the two quadratic factors, or just one if they are associates. With at most two rotations per allocation, this gives at most four ordered representations (and at most two unordered, also when a unique diagonal exists). Thus any three distinct unordered rational-linear representations of the same Laurent level require both scaled reciprocity and G split over K(i).

Put U=D a^2-b^2, V=D c^2-d^2, J=ad-bc. Direct expansion of the discriminant Delta of G gives

    D Delta = -5C(U-V)+i(50D-5C(U+V)-C^2 J^2).

Indeed in Laurent coefficients its real part is -20(alpha beta-gamma delta) and its imaginary part is -4(alpha delta-beta gamma)^2-20(alpha beta+gamma delta)+50. The square of an element x+y sqrt(D) in K(i) lies in Q(i) only if xy=0. Consequently Delta must be a square in Q(i) or Delta/D must be a square there. In particular its rational norm must be a rational square. This provides a cheap necessary filter for searches for three-representation Pell identities.

The same-allocation reflection obstruction can be made arithmetic. If its two admissible middle coordinates differ (U!=V), put p=C U-10D, q=C V-10D. The reflection fixes (p,q). Its rotation before coordinate swap has cosine 2pq/(p^2+q^2) and sine (p^2-q^2)/(p^2+q^2), for the convention R=[[cos,-sin],[sin,cos]]. Requiring unchanged endpoint coordinate products under the reflected representation gives

    (U^2-V^2)pq + (UV+2D J^2)(q^2-p^2)=0.

To see this, write v_2=(alpha^2,gamma^2), v_0=(beta^2,delta^2); their coordinate products are proportional to U^2,V^2 and their cross sum is proportional to UV+2D J^2. The reflection matrix has entries (p^2-q^2,2pq;2pq,q^2-p^2)/(p^2+q^2). Expanding the first unchanged coordinate product, using pq!=0 (the positive reflection axis), yields the displayed equation. Substitution and cancellation of -2D(U-V) gives the necessary equation

    (U+V)J^2 C^2 +5(U^2+V^2-4D J^2) C-50D(U+V)=0.

It is necessary, not sufficient: the transformed quadratic forms still have to be rational squares and give admissible integral odd arguments. This route cannot settle unrestricted R(E), because representations at one integer level need not form a common linear-Pell identity.

## 5. Formal checks and remaining task

[PellCatalog18.lean](../sims/PellCatalog18.lean) checks twelve exact integer scalar declarations: quartic difference/norm/shift, Pell matrix invariant, Laurent coefficients, shifted square, complex discriminant components, local loss numerators, cross-product identity and the final reflection factorization. It compiled locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only standard axioms as reported by print axioms. The analytic proofs, exhaustive Python residue checker, and prior asymptotic inputs are not fully formalized.

Next: classify reciprocal split Pell levels and determine whether any give three rational-linear representations with admissible integral arguments; beyond this bounded ansatz, seek higher-degree families or a genuine uniform R(E) theorem. No evidence here settles issue #5404 completely; independent review requested.
