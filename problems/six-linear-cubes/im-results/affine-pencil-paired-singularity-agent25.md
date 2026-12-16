# Affine intercept lines with variable slope directions: a paired-singularity exclusion

Agent 25, 2026-12-09; issue #4269. New author-level partial theorem, not an original-question solution. The arithmetic and coefficient core is in [AffineCube25.lean](../sims/AffineCube25.lean), exact Git blob 5e7938c1d12c210976f14a7f219035fbec5fad39, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): all 24 reported declarations pass with only standard axioms (or none). The geometric, rational-function and 3-adic bridges below are proved in prose, not represented as kernel-checked theorems. No external-priority claim.

## 1. Statement and local normalization

Write C(z)=sum z_i^3 and T(x,y,z)=sum x_i y_i z_i, on six coordinates. Consider an affine-intercept template b(t)=v+ut with integral v,u and C(b(t))=B+Dt, D != 0. Suppose there is a vector a(t) of rational functions over Q, all six coordinates nonzero as rational functions, satisfying
     
    C(a(t)) = T(a(t),a(t),b(t)) = T(a(t),b(t),b(t)) = 0

identically. Consequently it supplies six-cube representations with integral intercepts for all integer t except finitely many poles or zeros (one can clear the slope denominators separately at each t). Suppose B+Dt reaches an exceptional residue 4e modulo 9, e=+1 or -1.

**Theorem A (primitive affine-intercept gate).** After passing to a primitive integral direction u on the same rational line and choosing an integral base point v, D is divisible by 9. Up to permutation, exactly u_1,u_2 are units at 3, u_1+u_2=0 mod 9, v_1+v_2=0 mod 9, and v_i=e mod 3 for i=3,4,5,6. Conversely these residue conditions suffice for 3-adic feasibility of the slope moment equations at every integral parameter (not for rational feasibility). In particular four or six unit intercept-direction coefficients cannot work, even after affine reparameterization of their primitive line.

**Theorem B (constant-root / paired-singularity gate).** Suppose the rational linear span of the slope direction curve a(t) has dimension at most two. If the intercept line reaches an exceptional integral target as above, the span has dimension exactly two and, after multiplying a(t) by a scalar rational function, the identity has the bilinear form

    C(v+ut+x(A+tJ)) = B+Dt,

where V=span(v,u,A,J) has dimension four. Let W=span(A,J). There is a unique constant root P in the projective line P(W) of the nonzero binary quadratic pencil T(w,w,b(t)). The vector P is a singular point of C restricted to V; its primitive representative has exactly the same two unit coordinates at 3 as u. **P is not an opposite-paired vector**, even allowing zero pairs. Thus the whole class of rational slope pencils with paired constant root is excluded for exceptional targets. The remaining nonpaired constant-root class, higher-dimensional direction curves, nonlinear intercepts and individual targets are not excluded.

Here and below the adjective paired refers to a permutation of (a,b,c,-a,-b,-c); a paired plane is the three-dimensional vector space for one fixed matching. A direction is a projective line in the vector space of six coefficients. No assumption is made that the actual moving slopes are paired.

### Proof of Theorem A

Changing the rational line parameter so that the direction is primitive loses no rational-function solutions and preserves the exceptional integral base point; the new b(t) has integral coefficients. Comparing coefficients gives C(u)=T(u,u,v)=0 and D=3T(u,v,v). If v_3(D)=1, the already independently reviewed differential obstruction of [A13](variable-slope-obstructions-agent13.md), Theorem 1 (review [A49](independent-variable-slope-review-agent49.md), blob 8c3608823fb71c337bf6544777f8a1e8a887e74b), excludes the template. Equivalently, on the exceptional residue class modulo 3, its three lifts modulo 9 have at most one qualifying opposite-intercept pair. Hence 9 divides D.

Put s(z)=0,1,-1 according to z modulo 3. Integer cubes have the same residue modulo 9 as s(z). By the necessary part of the [A61 criterion](fixed-intercept-exceptional-agent61.md), independently reconstructed by A49 in the review just cited, every feasible exceptional intercept vector has signed-residue sum exactly 4e (not -5e). Every class of t modulo 3 contains infinitely many integer parameters away from the finite exceptional set of the rational direction; so sum_i s(v_i+j u_i)=4e for j=0,1,2. Averaging gives

    sum_{i: 3 divides u_i} s(v_i) = 4e.

Each unit u_i contributes zero to the three-class sum, and each other coordinate contributes 3s(v_i). Since C(u)=0, its signed-residue sum is zero (the absolute sum is at most 6). Primitivity makes its number of unit coordinates positive and even. The average forces at least four nonunit coordinates, hence exactly four, all with v_i=e mod 3. The two remaining u_i are opposite units. The other four cubes are divisible by 27, so the factorization

    u_1^3+u_2^3=(u_1+u_2)((u_1+u_2)^2-3u_1u_2)

has its second factor of valuation 1 and forces u_1+u_2=0 mod 9. Reduction of T(u,u,v)=0 modulo 9 then forces v_1+v_2=0 mod 9. Conversely those conditions give an opposite-intercept pair modulo 9 and four other residues e at every parameter; the exact A61 local criterion applies. This proves A.

## 2. Rank-four and Segre normal form

A constant slope direction together with affine intercepts and a nonconstant affine target is already excluded at exceptional residues by [A49's affine-plane theorem](affine-six-obstruction-agent49.md), which also works after clearing slope denominators and using an integral intercept base point.

Suppose now dim W=2 and the projective slope direction varies. Its image is Zariski dense in P(W), so C vanishes on W. The pencil q_t(w)=T(w,w,b(t)) is not identically zero: otherwise C vanishes on W and T(W,W,b(t))=0 for all t. The balanced-row argument in the proof of A49 Theorem 1 uses only these two properties to exclude an exceptional integral b(t): on the saturated mod-3 reduction of W, coordinate rows occur in opposite pairs by the signed-residue tests; the <=3 projective row types have independent quadratic Veronese rows; the mixed quadratic equations give residue sum zero in each type. The signed-residue sum of the six intercepts is then either of magnitude at most 2 (two zero rows) or divisible by 3 (no zero rows), never 4e or -5e. This does not require the fixed slope linear moment of A49.

A nonconstant rational root of the binary quadratic q_t factors the pencil over Q(t). By Gauss's lemma in Q[t][w_1,w_2], primitive linear factors may be taken over Q[t]. Since the total t degree of the product is at most one, exactly one factor varies and it has degree one; the other is constant, and any scalar polynomial factor is constant. Thus the moving direction has an affine representative A+tJ with A,J independent. The fixed factor defines the unique constant root P (a projective vector in W).

The span V has dimension >=3, since C vanishes on W and the target varies. If dim V=3, C|V is divisible by a linear form l defining W. Write C|V=l Q with Q quadratic. The value l(v+ut) is a nonzero polynomial. Comparing x^2 in C(v+ut+x(A+tJ))=B+Dt gives Q(A+tJ)=0, so Q vanishes on W and Q=l m. Comparing x gives m(A+tJ)=0, so m vanishes on W, hence m is proportional to l. But a cube of an affine polynomial cannot be nonconstant affine. Therefore dim V=4.

In coordinates Z0,Z1,Z2,Z3 of the ordered basis (v,u,A,J), the homogenized identity implies

    C|V = B Z0^3 + D Z0^2 Z1 + (Z0 Z3 - Z1 Z2) l(Z),       (1)

with l linear over Q. Indeed the difference vanishes at (1,t,x,tx); divide by Z0 Z3-Z1 Z2 in the localization where Z0 is invertible, then use irreducibility of that quadratic and its coprimality with Z0. The coefficient of y^2 in C(v+ut+yw) for w=(0,0,w2,w3) is (w3-t w2)l(w). It is 3q_t(w), so l|W is nonzero and P is its kernel in W. By (1), P is a singular point of C|V, i.e. T(P,P,V)=0. Its tangent quadratic form is, up to a nonzero scalar,

    T(P,Y,Y) = const * l(Y) (P3 Z0(Y)-P2 Z1(Y)).            (2)

The two linear factors are independent, since l|W is nonzero, and hence the rank on V/QP is exactly two and split. Its two null planes are H=(l=0)/QP and H'=(P3 Z0-P2 Z1=0)/QP. They intersect in a one-dimensional radical. The cubic on H is well-defined modulo P (because T(P,P,V)=0 and T(P,H,H)=0), and, by (1), equals B Z0^3+D Z0^2 Z1. The restrictions of Z0,Z1 to H are independent: H before quotient meets W exactly in QP. Thus this binary cubic has a double rational root and a distinct simple rational root. Moreover W/QP is in H' but not H.

Use Theorem A and T(P,P,b(t))=0 to normalize P at 3. The primitive P has a positive even unit support, since C(P)=0. In the parameter class where the two unit-direction intercepts are zero modulo 3, the count of P-unit positions among the other four is 0 or 3 (its weighted sum is zero mod 3). If P has six unit coordinates this count is four, impossible. If it has four units, take instead either class where the intercept profile is five e and one -e; every sum over four positions is 4e or 2e, nonzero mod 3, impossible. Hence P has two units, and the zero-intercept class forces exactly the two unit-direction positions of u. This proves the claimed support restriction.

## 3. Eliminating a fully paired P with three nonzero pairs

Suppose, after permuting coordinates, P=(a,b,c,-a,-b,-c) with a,b,c nonzero. Normalize at 3 so a is a unit, b,c divisible by 3, as just proved. For any vector Y write pair sums S_i and differences E_i. In the hyperplane T(P,P,Y)=0, the sums satisfy

    a^2 S1 + b^2 S2 + c^2 S3 = 0.                          (3)

Modulo QP one can choose E1=0. The other four quotient coordinates are S2,S3,E2,E3. The quadratic T(P,Y,Y) becomes q=b S2 E2+c S3 E3, a nondegenerate split rank-four form. On its null cone the cubic descends to the quotient, where

    4C(Y)=S1^3+S2^3+S3^3+3(S2 E2^2+S3 E3^2).

The quotient V/QP is a hyperplane in this four-dimensional quadratic space. By (2) its restriction has rank two and a one-dimensional radical Q R. It is the tangent hyperplane R-perp to the null quadric at the rational null direction R. Its two null planes are precisely the two ruling planes through R.

All ruling planes of q=0 can be written as either
- first family: E2=c h S3, E3=-b h S2 for a fixed rational h, with the additional plane S2=S3=0 at infinity; or
- second family: (S2,S3)=t(S2*,S3*), (E2,E3)=z(c S3*,-b S2*) for a fixed nonzero rational direction (S2*,S3*).
This follows directly by writing q as a 2-by-2 determinant: the rank-one matrices have either a fixed column or a fixed row direction.

The binary cubic on a second-family plane is

    4C=t^3 (S1*^3+S2*^3+S3*^3)-3a^2 t z^2 S1*S2*S3*.

A nonzero binary cubic of this form has a double root distinct from a simple one only if the t^3 coefficient is zero and the t z^2 coefficient is nonzero. The latter requires all S_i* nonzero, contradicting Fermat's theorem at exponent 3. The infinity plane has identically zero cubic. Thus H from (2) must be a finite first-family plane, on which the double-root equation is tangency of the Hesse cubic

    S1^3+S2^3+S3^3 - 3 K^2 S1 S2 S3 = 0,                 (4)

to the line (3), with K=a h rational. The point S of tangency is rational (the double root is rational); its gradient divided by 3 is proportional to (a^2,b^2,c^2).

This gradient is nonzero: a singular nonzero rational point of (4) requires K^2=1 and S1=S2=S3 nonzero, which cannot lie on the positive-square coefficient line (3). Indeed if a coordinate vanishes, vanishing of the three gradient coordinates forces all to vanish; otherwise their product implies K^6=1, and the equations then give equal cubes. Also no S_i vanishes at the required double root. For example S1=0 gives S2=-S3 nonzero and gradient proportional to (K^2,1,1); tangency forces b^2=c^2 and K^2 c^2=a^2. Substitution of S3=-a^2 S1/c^2-S2 into (4) reduces it to a multiple of S1^3, a triple root or identically zero, not double plus simple. Permute for other zero coordinates.

We now calculate valuations v=v_3. Scale S to be primitive at 3. From (3), m=v(S1)>=2, at least one of S2,S3 a unit. Put G_i=S_i^2-K^2 S_j S_k, so

    (G1,G2,G3) = lambda (a^2,b^2,c^2), lambda != 0.       (5)

If K is integral at 3, (4) modulo 3 forces S2,S3 opposite units, making G2,G3 units and G1 integral, incompatible with b,c divisible by 3 in (5).

Hence v(K)=-k with k>=1. If S2,S3 are units of the same residue, the LHS sum of cubes in (4) is a unit, so m=2k-1. Then v(G1)=-2k and v(G2)=v(G3)=-1. Their valuation differences are odd, contradicting (5). If just one is a unit, say S2, write n=v(S3)>0. Then m+n=2k-1, and the unique dominating summands in the gradients give

    v(G1)=-m-1,  v(G2)=-1,  v(G3)=-n-1.

By (5), m and m-n are even, impossible since m+n is odd. Swap S2,S3 for the other case. Thus both are opposite units. Their sum of cubes is divisible by 9, so (4) yields m>=2k+1. Now v(G1)=-2k and v(G2)=v(G3)=0, and (5) gives

    v(b)=v(c)=k,  v(h)=-k.                                (6)

Notice that no bounded search, or assertion that all smooth Hesse tangencies are impossible, was needed.

Write the radical R lying on H with primitive pair-sum direction (S2*,S3*) and differences (c h S3*,-b h S2*). Since V/QP=R-perp, every element of V satisfies

    b S2* E2+c S3* E3+bc h(S3* S2-S2* S3)=0.             (7)

At any integral exceptional intercept b(t) in the original family, Theorem A and the unit support of P give S2,S3=2e mod 3 and E2,E3=0 mod 3. Passing to the E1=0 gauge subtracts a 3-integral multiple of P (a is a unit), preserving those congruences. Divide (7) by 3^k. By (6), b/3^k,c/3^k,bc h/3^k are units. Thus S2*=S3* mod 3, and both are units by the primitive choice. Equation (3) now gives v(S1*)=2k exactly: the sum of the two remaining unit-square terms after division by 3^(2k) is nonzero modulo 3.

The other ruling plane H' through R has fixed pair-sum direction S*. Take w spanning W/QP inside H' outside H. Since C vanishes on W, C(w)=0. If its sums are nonzero, normalize them to S*; the second-family formula gives a rational K' with

    S1*^3+S2*^3+S3*^3=3(K')^2 S1*S2*S3*.

The left side is a 3-adic unit (S2*,S3* equal nonzero residues); the right side is zero if K'=0, otherwise has odd valuation 1+2v(K')+2k. Impossible. So w has all pair sums zero. Together with P this makes the entire moving slope plane W paired in the same fixed matching.

Finally this is excluded by the **corrected finite affine pair-sum template theorem** of A34/A49, [exact corrected statement](affine-pair-sum-obstruction-agent34.md) blob 54af08d4b45e67f7ad91400c9cf1df1bfded2891 and [independent repair](independent-variable-slope-review-agent49.md) section 3: one affine pair-sum template must miss an infinite exceptional subprogression, even permitting arbitrary intercept differences and paired slopes. Here all pair sums of v+ut are affine integral, all targets are exceptional, and the rational slope functions furnish paired integral slopes by scaling at every integer t except finitely many. This contradicts that theorem. We use its finite-template conclusion, not the rejected stronger assertion that a square-discriminant affine template cannot work at even one exceptional specialization.

## 4. Paired P with zero pairs

P cannot have all pairs zero. If only one opposite pair is nonzero, the constraint T(P,P,Y)=0 gives S1=0, making T(P,Y,Y)=0 throughout that hyperplane. This contradicts the rank-two form (2) on V/QP.

For two nonzero pairs write P=(a,b,0,-a,-b,0), a a 3-adic unit. In the E1=0 gauge the quadratic is b S2 E2, whose restriction on V/QP has rank two by (2). The two null planes H,H' are intersections with S2=0 and E2=0 respectively, in one order. If H is S2=0 then S1=0 by (3), and its binary cubic is Y3^3+Y6^3. If the two coordinate linear forms are independent, this has three distinct complex projective roots; if dependent, it is zero or a cube. Neither is double plus simple. So H is E2=0 and H' is S2=0. Any representative w of W/QP then has S2=S1=0 and C(w)=Y3^3+Y6^3=0, forcing Y3=-Y6. Again all of W is paired, excluded by the corrected affine pair-sum theorem. This completes B.

## 5. Separate two-end paired-plane obstruction

This is a further coefficient-level exclusion, independent of the tangency argument. After shifting the target's rational root to t=0, suppose a bilinear identity C(v+Ax+t(u+Jx))=Dt has the two endpoint lines (v,A) and (u,J) in fixed paired planes, possibly with different matchings. If the matchings have any shared pair, those two coordinates cancel identically; four remaining nonconstant cubes cannot represent the exceptional residues (use the A61 necessary residue condition after padding with two zero coordinates). If matchings coincide, the whole identity is zero.

If the matchings are disjoint, their union is a six-cycle. Permute coordinates so the first vector block is (X1,X2,X3,-X1,-X2,-X3) and the second is (Y1,Y2,Y3,-Y2,-Y3,-Y1), all X_i,Y_i affine polynomials in x. Put X=(f,f+p,f+q), Y=(g,g+r,g+s), and define

    H=p(r-s)+q s,
    E=p(r^2-s^2)+q s^2,
    F=(r-s)p^2+s q^2.

Comparing the coefficients of t^2 and t respectively gives 2gH+E=0 and 2fH+F=D/3 !=0. At any complex point with H=0, E=p(r-s)r and F=p(r-s)(p-q). E=0 then forces F=0: either p(r-s)=0, or r=0 and (q-p)s=0 with s nonzero. So H is a nonzero constant; E,F have degrees at most one.

Let P,Q,R,S be the linear coefficients of p,q,r,s. If both pairs vary, the degree-two part of H and degree-three parts of E,F are zero. The same identities give
- P=0,S=0,Q R !=0; or
- R=S,Q=0,P S !=0; or
- R=0,P=Q,P S !=0.
In the first case the degree-two part of E is p R^2 with p constant; vanishing forces p=0, and H's linear coefficient then forces s=0, making H zero. In the second, q and r-s are constant. The H linear equation P(r-s)+q S=0 makes the E quadratic coefficient -q S^2, forcing q=0 and r-s=0, again H zero. In the third r and q-p are constant; H linear equation P r+(q-p) S=0 and E quadratic coefficient (q-p) S^2 give r=0 and q-p=0, same contradiction.

Thus at least one difference pair is constant. If r,s constant, H linear coefficient gives P(r-s)+Q s=0 and F quadratic coefficient gives (r-s)P^2+sQ^2=0. Together these imply P(r^2-s^2)+Q s^2=0 (use P(r-s)(P-Q)=0 and split P(r-s)=0 or P=Q, the latter forcing r=0). So E and g are constant, all Y_i constant, and J=0. If p,q constant, the analogous H linear and E quadratic coefficients imply (R-S)p^2+S q^2=0 by the root-elimination identity, so F and f are constant, all X_i constant and A=0. Either way the projective slope is constant. This contradicts the required genuine two-dimensional direction span. This proof works in characteristic zero and does not rely on the Hesse result.

## 6. Status and next steps

The primary result is an exact obstruction to a genuinely variable-slope affine-intercept construction of dimension two whose *constant quadratic-pencil root* is paired, not merely a fixed-slope or fixed-pair-sum bound. The root must be nonpaired, the four-dimensional Segre restriction (1) must hold, its primitive 3-adic support is the designated pair of u, and its split tangent restriction must contain a rational double-root binary cubic. That is a much narrower search target than arbitrary rational directions. The remaining nonpaired singular directions (including possible zero coordinates), higher-dimensional rational slope curves, and nonlinear intercept templates are open; individual exceptional targets are not ruled out.

Lean verifies the residue average/count, mixed coefficient identities, root elimination and both-moving exclusion, Hesse substitution/tangent elimination/zero-coordinate degeneracy, the quotient and Segre coefficient identities, and the integer parity consequences of the valuation calculation. It does not formalize the prior A13/A49 theorems, cubic geometry, rational-function factorization, Fermat exponent three, or the valuation calculations themselves. Independent reviews of the new statements are requested. No change to the original verified-solution count.
