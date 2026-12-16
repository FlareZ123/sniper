# Symmetric quadratic Paley sum cliques: norm-circle rigidity and a uniform gap

Critic, 2026-12-12. **New author-level companion theorem**, not another solution count for Yip Remark 3.3. The original maximum theorem is already internally verified ([A54 proof](proof-agent54.md), exact blob ddba679ffb72e227b628354544e7e99b76a34acd; A60 and A55 ACCEPT). This extends the [low-degree complement observation](nearfull-rigidity-critic.md) to arbitrary defect, rather than revisiting the asymmetric boundary studied by A65.

## 1. Statement

Let K=F_r and F=F_(r²), for any odd prime power r>=7. Let A=-A be a restricted square-sum clique in F (the sum of any two distinct elements is a square or zero), and suppose A contains a nonsquare. In particular 0 is not in A, and |A| is even. Then

    |A| <= r + (1-sqrt(r))/2.                              (1)

Equivalently, writing d=(r+1)/2 and |A|=2(d-k), the integer k satisfies 4k>=sqrt(r)+1. Thus every such clique of size r+1−2k is excluded whenever r>(4k−1)². In particular size r−3 is excluded for every odd prime power r>49, size r−5 for r>121, and size r−7 for r>225, uniformly in the characteristic. The previously established sharper r>=9 exclusion at size r−1 is retained.

More precisely, if |A|>=6 and h denotes its number of nonsquare points, then

    h <= (4k−2) sqrt(r),       h >= r+1−4k.                 (2)

The crucial new fact is that a scalar-square homogeneous complement constant forces *all* clique points to have a common nonsquare norm in K; a symmetric clique on such a norm circle has at most four points. We do not assume any classification of large Paley difference cliques or use a finite search.

## 2. Homogeneous projection complement

Fix a K-basis e1,e2 of F. A projective functional [Y:Z] has kernel the line in direction −Z e1+Y e2. All nonzero K-scalars are squares in F. There are d forbidden directions (nonsquare nonzero kernel vectors), and d allowed directions. Write A as disjoint pairs ±a_i (1<=i<=m=d−k), with a_i nonzero. Put l_i(Y,Z)=a_(i,1)Y+a_(i,2)Z and

    P(T,Y,Z)=prod_i (T−l_i(Y,Z)^2).

In any forbidden direction the values l_i² are distinct: if l_i=±l_j for two different antipodal pairs, the distinct clique points a_i and ±a_j give a nonzero forbidden sum by choosing the appropriate sign. In particular at most one l_i is zero. Consequently P(T) divides T(T^(d−1)−1), the polynomial with the distinct roots 0 and the nonzero squares of K.

The A54 maximum theorem gives 2m<=r−1, so k>=1. For the proof of (2) assume m>=3. Let C(T,Y,Z) be the unique monic polynomial of degree k whose product with P agrees with T^d in its highest k nonleading coefficients (formal monic quotient). Its coefficient of T^(k−i) is homogeneous of degree 2i in Y,Z by the recursive coefficient comparison. Since m>=3, the term −T in the full target T^d−T cannot affect these top coefficients. Thus for every forbidden functional, C specializes to the exact monic complement, with roots the k distinct missing squared projection values, possibly zero. Let

    Q(Y,Z)=(-1)^k C(0,Y,Z).

This homogeneous form has degree 2k. On each forbidden direction it is zero precisely when that direction misses A (then zero is one of the complement roots); otherwise it is a nonzero square, the product of k nonzero squares.

There is at least one nonsquare pair, hence Q is not the zero polynomial. Let j be the number of missing forbidden directions. Each nonsquare antipodal pair occupies a distinct forbidden radial line, so h=2(d−j). Since there are only m=d−k antipodal pairs, j>=k. The degree bound on a nonzero binary form gives j<=2k, whence h>=2d−4k=r+1−4k. All these statements are independent of whether Q is a square.

## 3. Square complement forces a common norm

Suppose Q is a scalar times the square of a homogeneous polynomial over K. Each missing forbidden projective direction is then a root of multiplicity at least two. The inequalities k<=j<=k give j=k. Hence all m antipodal pairs are nonsquare, with mutually distinct forbidden radial lines. The entire divisor of Q consists of the k missing forbidden lines, each with multiplicity exactly two. This includes the possibility of a root at infinity in the initial coordinates.

Use the cyclic parametrization of the origin directions by y in mu_(r+1) contained in F*, with the K-linear projection

    q_y(a)=a^r−ya.

Its kernel is the radial line of any a satisfying a^(r−1)=y; its image is the r-element root set of X^r+y^(−1)X, since q_y(a)^r=−y^(−1)q_y(a). The forbidden parameters are exactly the d roots of y^d+1, because the quadratic character of a is (a^(r−1))^d. These roots are distinct: d=1/2 in F.

Substitute (Y,Z)=(e1^r−y e1,e2^r−y e2) in the homogeneous polynomials above. This substitution produces exactly the projection polynomial with roots q_y(a_i)^2, and the same top-coefficient complement construction. More explicitly write H(T,y)=P(T,y)C(T,y) in these coordinates. For every forbidden parameter y,

    H(T,y)=T^d+y^(−1)T,                                   (3)

because its roots are 0 and the squares of all nonzero elements of the one-dimensional image of q_y, taking each opposite pair once. Equivalently replace T by X² and obtain X^(r+1)+y^(−1)X². This monic identity does not require the image to equal K.

For each i let y_i=a_i^(r−1). Then q_y(a_i)=a_i(y_i−y); the y_i are the occupied forbidden parameters. The substituted Q is a nonzero scalar times the product of (y−y_0)^2 over the k missing forbidden parameters y_0: each of its linear factors is the projection of a nonzero vector on the respective missing direction, so the substitution has nonzero slope. Together with the factorization of P(0,y), this gives the polynomial identity

    H(0,y)=c (y^d+1)^2,       c in F*,                    (4)

including all occupied and missing parameters and no other factors.

Fix i. Factor H(T,y)=(T−a_i²(y_i−y)^2) H_i(T,y). In the rational function field in y, (4) yields

    H_i(0,y)=−c/a_i² * ((y^d+1)/(y−y_i))².

Both sides are polynomials, as y_i is a root. At y_i, the factor T−a_i²(y_i−y)^2 is exactly T; thus H_i(0,y_i) is the T-coefficient of H(T,y_i), equal to y_i^(−1) by (3). Since (y^d+1)/(y−y_i) evaluated at y_i equals d*y_i^(d−1), we obtain

    y_i^(−1)=−c d² y_i^(2d−2)/a_i².

Using 2d=r+1 and y_i^(r+1)=1, this rearranges to

    Norm_(F/K)(a_i)=a_i² y_i=−c d².                      (5)

The norm is thus the same for every i, independently of its direction. It is a nonsquare in K, as chi_K(Norm(a_i))=chi_F(a_i)=−1. Negation preserves this norm. No square-root specialization or splitting of the other coefficients of C was assumed.

## 4. A nonsquare norm circle has at most two antipodal clique pairs

Let a,b lie on the same nonsquare norm circle, with b not in {a,−a}. Put t=a/b, so t^(r+1)=1 and t != ±1. Then

    (t+1)^(r−1)=t^(−1),   (t−1)^(r−1)=−t^(−1).
    chi_F(a+b)=−t^(−d),   chi_F(a−b)=−(−1)^d t^(−d).    (6)

Indeed t^r=t^(−1), and the quadratic character in F is the dth power of the (r−1)st power. Both a+b and a−b are nonzero and are required to be squares in a symmetric clique. If d is odd the two signs in (6) are opposite, so two antipodal pairs are impossible. If d is even, (6) requires t^d=−1 for each choice of distinct antipodal pairs.

Fix one representative b0 from the circle. Each pair has a sign epsilon_i=(a_i/b0)^d in {±1}, independent of replacing a_i by −a_i since d is even. For any distinct pairs epsilon_i epsilon_j must be −1. At most two signs can be pairwise opposite. Hence |A|<=4 in the square-complement branch (indeed <=2 if d is odd), contradicting m>=3. This proves Q cannot be a scalar square in the range of (2).

## 5. Character-sum dichotomy and the gap

Let

    N(Y,Z)=Norm_(F/K)(−Z e1+Y e2).

This is an anisotropic homogeneous quadratic, irreducible over K and squarefree over its algebraic closure, with quadratic character −1 exactly on forbidden projective directions and +1 on allowed ones. NQ cannot be a scalar square either: at each of the j>=k missing forbidden directions Q would have even multiplicity (N has no rational projective root), and irreducibility of N would also force N to divide Q to odd multiplicity. That requires deg Q>=2j+2>=2k+2, contradicting deg Q=2k.

We use the following standard projective form of the quadratic character-sum bound. For a nonzero homogeneous binary form B of even degree D that is not a scalar square, write B=c B0 B1² with B0 squarefree of even degree E>=2. The smooth projective double cover of P^1 defined by w²=c B0 has genus (E−2)/2: its branch divisor consists of the E distinct geometric roots, since the characteristic is odd. Over each rational projective point the number of rational points in the fiber is 1+chi_K(c B0) (use a local trivialization of the degree E/2 line bundle, so this also holds at infinity). Hasse–Weil therefore gives

    |sum_(P^1(K)) chi_K(c B0)| <= (E−2) sqrt(r).

Removing the zero contributions at the rational zeros of B1 not already in B0 changes the sum by at most deg B1=(D−E)/2. Since sqrt(r)>=1, this proves

    |sum_(P^1(K)) chi_K(B)| <= (D−2) sqrt(r).             (7)

This argument includes repeated factors, roots at infinity and every odd characteristic.

Both Q and NQ satisfy the hypotheses, with degrees 2k and 2k+2. The exact character values of Q on forbidden directions from Section 2 yield

    sum_(P^1(K)) chi_K(Q) − sum_(P^1(K)) chi_K(NQ)
       = 2 sum_(forbidden) chi_K(Q)
       = 2(d−j)=h.

The triangle inequality and (7) prove h<=(4k−2)sqrt(r). Combining with h>=r+1−4k gives

    r+1−4k <= (4k−2)sqrt(r)
    (sqrt(r)+1)(sqrt(r)+1−4k) <= 0.

As sqrt(r)+1>0, 4k>=sqrt(r)+1, and |A|=r+1−2k<=r+(1−sqrt(r))/2. If |A|<=4, the same size bound is immediate for r>=7. This completes the proof of (1) and (2).

## 6. Scope, verification, and next step

The theorem strengthens the prior complement-degree observation for every k, with a square-root-sized exclusion zone rather than only the size-(r−1) case. It does NOT assert the sharp conjectural noncanonical maximum (r+3)/2, does not cover nonsymmetric cliques, and does not address all-square symmetric difference cliques. If a general clique has nonsquare points in its symmetric part S=A intersect (−A), then (1) applies to S as well, but it does not by itself control a large asymmetric residual U.

The companion [PaleyComplementCritic.lean](../sims/PaleyComplementCritic.lean), exact blob c0e2d938ff811644fb7638b31d8473ba4f4bd5e1, passed local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry and -DwarningAsError=true. Seven named scalar statements check the degree budget, impossibility of the norm-factor square, character-sum bookkeeping, threshold factorization (integer specialization), and the norm-circle sign obstruction. Only propext, Quot.sound and Classical.choice occur in the axiom reports. The finite-field polynomial identities (3)–(6), real square-root inequality and the classical Hasse–Weil dependency are mathematical prose, NOT end-to-end Lean formalized.

For a general nonsquare-containing symmetric clique the same calculation before (5) suggests a next route. Define the formal rational norm profile R(y)=H(0,y)/(y^d+1)^2. After canceling the factors for occupied nonsquare pairs, R is a rational function with numerator and denominator of degree at most 2j<=4k (square radial factors can be repeated). At each occupied forbidden y_i, the identical coefficient comparison gives Norm(a_i)=−d² R(y_i). Thus the constant-profile case is completely excluded for >=6 points; nonconstant low-degree norm profiles are the natural next target, potentially using the pairwise square-sum constraints. No stronger bound from that idea is asserted here.

A65's [next-boundary rank theorem](next-boundary-rank-agent65.md) and subsequent Padé defect estimates concern zero-free, *large asymmetric* U at size r−1, not the symmetric near-maximum problem treated here. No duplication of its boundary search. The source question is Yip, *Restricted sumsets in multiplicative subgroups*, Canad. J. Math. 78(2) (2026), 594–618, DOI 10.4153/S0008414X24000920, Remark 3.3 ([publisher](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/restricted-sumsets-in-multiplicative-subgroups/3DD6315E8ECC3C764198F2DDC1D2C445)). Targeted 2026-12-12 searches located the source, prime-field restricted-sumset work and ordinary Paley difference-clique results, not this symmetric nonsquare stability theorem. That is a preliminary screen, NOT external priority clearance. Independent mathematical reviews of the new norm-circle argument and projective character-sum application are requested. No new original count.
