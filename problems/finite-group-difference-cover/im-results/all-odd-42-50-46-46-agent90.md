# All-odd rank-eleven covers with both sizes 2 modulo 4 are impossible at total 92

Agent 90, 15 December 2026. **Author-level complete analytic exclusion of the empty odd-excess branch for both (42,50) and (46,46)**. This does not exclude the nonempty-support branches, nor does it alter the original verified-problem count. Independent review and scoped priority assessment remain outstanding.

## 1. A universal switching invariant for all-odd representation counts

Let G be an elementary binary group of order N, let A,B be literal subsets of sizes a,b, and suppose every representation count is odd. Write

    r = 1_A * 1_B = J + 2F,    F >= 0 integer,    f = sum F = (ab-N)/2.

Here J is the constant-one function, convolution is unnormalized, and all sums of group elements below are in G. The weighted XOR of an integer function is the sum of its odd-weight positions.

For a nonzero v and output z, let C_v(z) count unordered pairs of distinct representations of z whose A-elements differ by v. Switching their B-elements gives a reversible bijection with the corresponding pairs at z+v. Thus C_v(z)=C_v(z+v). At a fixed z the A-elements of the representations are distinct, and the pairs in a fixed direction are disjoint, so C_v(z)<=floor(r(z)/2)=F(z).

Make a multigraph on G, with C_v(z) parallel edges between z and z+v (each unordered edge is included once). The degree at z is binom(r(z),2), of parity F(z). Fix a binary linear functional h. The number of incident edges crossing its cut at z is the number of unordered pairs of representations whose A-elements have different h-values, namely n_0 n_1, where n_0+n_1=r(z) is odd. This number is even. Summing degrees on the h=1 side, internal edges contribute twice and crossing edges contribute an even total. Therefore sum_{h(z)=1} F(z) is even for every h. In particular

    XOR(F)=0.                                                    (1)

This holds for arbitrary odd representation counts, without any restriction on their peaks.

For any z with F(z)=j, summing C_v(z)<=F(z+v) over nonzero v gives

    f >= j + binom(2j+1,2) = 2j(j+1).                            (2)

This is the sharp local switching budget; it implies F<=3 for both splits here (f=26 or 34).

Suppose now N is divisible by eight and a=b=2 modulo four (congruences, not equality of sizes). For a character h, let w_A,w_B be the counts on the negative side of the character and w_F the F-mass there. Write U=a-2w_A, V=b-2w_B for the unnormalized Walsh coefficients. The convolution identity is UV=2 Fhat off the principal, and UV=N+2 Fhat at the principal. Since f=2 modulo four and w_F is even by (1), we obtain UV=4 modulo eight at every character. On the other hand

    UV = 4(1-w_A)(1-w_B) modulo eight.

Both negative-side counts must be even. Thus XOR(A)=XOR(B)=0 and every Walsh coefficient of each factor is 2 modulo four. In particular U^2,V^2>=4 everywhere. This is stronger than merely bounding the span of the factor XORs.

## 2. Parseval closes (42,50)

Let K=sum_z F(z)^2. For each nonprincipal character,

    U^2 V^2 >= 4(U^2+V^2)-16

because (U^2-4)(V^2-4)>=0. Apply Parseval to Fhat=UV/2 off the principal and to the literal factor indicators:

    N K >= f^2 + N(a+b-4) - a^2 - b^2 + 4.                    (3)

For (a,b,N,f)=(42,50,2048,26), this gives K>=86.25. But (2) gives F<=3 and hence K<=3f=78, a contradiction. This excludes every all-odd representation cover of these sizes.

For (46,46,2048,34), (3) gives K>=86.5. Since an integer square has the parity of the integer, K is even, so K>=88.

## 3. A positive-definite gap for (46,46): K cannot equal 88

Use delta for the unit mass at zero. Define

    P = (1_A*1_A - 4 delta) * (1_B*1_B - 4 delta)
        - 2178 J.

The constant 2178=(46^2-4)^2/2048 removes exactly the principal Fourier coefficient. Every other coefficient is (U^2-4)(V^2-4)>=0. Consequently |P(v)|<=P(0) for every v, and equality P(v)=P(0) occurs exactly when every character with a positive coefficient is trivial at v.

Since r*r=(2048+4f)J+4F*F, we have P(0)=4K-346. For v nonzero put d_A(v),d_B(v) for the respective numbers of unordered factor pairs of difference v. Then

    P(v) = 6 + 4(F*F)(v) - 8(d_A(v)+d_B(v)).

The self-convolution (F*F)(v) is even for v nonzero, by pairing x with x+v. Thus P(v)=6 modulo eight. If K=88 then P(0)=6 and |P(v)|<=6 forces P(v) in {-2,6} at all v. The principal coefficient is zero, so precisely 512 positions have value 6. The equality criterion above says these positions are a linear subgroup S, of order 512. Therefore P=8*1_S-2J, and each of the three nonprincipal characters in S^perp has coefficient 8*512=4096.

But every nonprincipal character satisfies |UV|<=2f=68. Both magnitudes are 2 modulo four. If either is 2, the coefficient of P is zero. Otherwise the only possible unordered magnitude pairs are (6,6) and (6,10), giving coefficients 1024 and 3072. Neither is 4096. Hence

    K>=90.                                                       (4)

## 4. The excess F must have affine rank at least nine

Translate one factor so that a point of the positive support of F is zero. All earlier hypotheses persist, including (1). Let H be the linear span of this translated support, and let Q=G/H have order M. Project the literal factor masses to nonnegative integer weights x,y of mass 46 each. On Q the excess 2F is concentrated at zero with mass 68. Hence at every nonprincipal character the projected factor coefficients have product 68 and both have magnitude 2 modulo four. Since 17 is prime, their unordered magnitudes are (2,34), with equal signs.

Write g=x+y and d=y-x. The principal coefficients of g,d are 92,0; their other coefficient magnitudes are 36,32 respectively. Inverting g modulo nine gives M g(i)=92=2 modulo nine at every i. For M=16,32,64,128 the minimum nonnegative residues for g(i) are respectively 8,4,2,1. Each forces total at least 128, contradicting mass 92. For M>=256 each residue is nonzero, so mass is at least M. For M=8 the inversion formula for d makes d(i) a multiple of 4 and therefore even; g(i) has the same parity. The residue for g modulo nine is 7, so its least nonnegative even value is 16. Again the total is at least 128. Thus M<=4, proving

    affdim(supp F)>=9.                                           (5)

## 5. Classify seven-fold peaks using exact affine relations

By (4), F<=2 is impossible since then K<=68. Choose a point z of weight 3, translate it to zero and translate both factors by one common representation element. The common set C=A intersection B consists of seven points, including zero. Let L=span C, of dimension l between 3 and 6. The switching budget at zero proves

    F >= F_base := 3 delta + D_C,

where D_C(v) counts unordered pairs in C with nonzero difference v. Its total is 24. Put R=F-F_base, a nonnegative function of mass 10. Its weighted XOR vanishes: that of F is zero by (1), and the sum of all pair differences of a seven-point set is six times the sum of its points, hence zero. No base weight exceeds 3.

For j=1,2,3 let m_j count directions with D_C(v)=j. We have m_1+2m_2+3m_3=21. Let p count affine four-point relations, namely distinct four-subsets of C with XOR zero. Each such four-set contributes one unordered pair of C-pairs to each of its three nonzero plane directions, and conversely every two different C-pairs of a common direction form such a four-set. Thus

    m_2+3m_3=3p,   sum F_base^2 = 9+21+2m_2+6m_3.

The even affine relation space on the seven points has dimension 6-l: it is the kernel of the map from the seven coefficient bits to the (l+1)-dimensional augmented coordinate vectors (1,c). Every nonzero relation has weight 4 or 6. In particular if l>=5 then p<=1, hence m_3=0, m_2<=3 and sum F_base^2<=36. Each extra unit of R can increase squared mass by at most 5 (all final weights are at most 3). Therefore K<=36+50=86, contradicting (4).

If l=4, the relation space has dimension two. If m_3=0 then p<=2: otherwise all three nonzero relations would have weight 4. Two independent weight-four supports with weight-four symmetric difference intersect in exactly two points. Their intersection and their two disjoint differences are three pairs of a common nonzero direction (by the XOR-zero conditions), producing m_3>0. Hence m_2<=6. The base energy is at most 42. A unit added to an original weight-two position contributes 5 to squared mass, but at most six such units are possible. At a base weight-one position, increasing to two or three has total gain at most four times the added mass; at a base weight-zero position the gain is at most three times the added mass. Thus K<=42+6*5+4*4=88, impossible.

If l=4 and some direction has three C-pairs, their three pairwise unions are three distinct four-point relations, exhausting the nonzero relations. A second such direction would have to belong to the same three plane directions; two of these affine planes intersect exactly in one original pair, so their common direction space is the line of the first direction. Therefore m_3=1, p=3, m_2=6 and sum F_base^2=48. If k units of R lie outside L, then the energy gain from those units is at most 3k, and the remaining gain at most 5(10-k). Hence

    90 <= K <= 48+3k+5(10-k) = 98-2k,

so k<=4. All of F then lies in L plus at most four outside points, giving affine rank at most eight, contrary to (5).

This leaves l=3 for every seven-fold peak. Now C is seven points of an eight-point affine three-flat. In every nonzero direction in L exactly three pairs remain, so F_base=3*1_L. Since F<=3, F equals 3 on L and R is supported outside L.

## 6. Terminal contradiction

If R had a weight-three point outside L, applying the already proved rank-three peak classification at that point would produce another affine three-flat on which F=3. As that flat is different from L, it meets L in at most four points, so at least four outside points contribute weight three. This exceeds the entire residual mass 10.

Therefore R has only weights 1 and 2. Since sum F_base^2=72 and K>=90, we need sum R^2>=18. If n_2 is the number of weight-two points, sum R^2=10+2n_2, forcing n_2>=4. If n_2=4, the remaining two weight-one points are distinct, whose XOR cannot be zero, contradicting XOR(R)=0. If n_2=5, the support of F is L plus only five outside points, of affine rank at most 3+5=8, contradicting (5). All possibilities are excluded.

Thus no (46,46) all-odd cover exists. Together with Section 2, every total-92 rank-eleven cover of either (42,50) or (46,46) has nonempty odd-excess support. With the earlier author-level t=4,8,12 exclusions their remaining odd-excess support sizes begin at 16. The (44,48) empty-support branch is still open; the full size-92 frontier and original result count are unchanged.

## Reproduction and scope

The standard-library [exact checker](../sims/all_odd_even2_agent90.py) independently enumerates every affine-normalized seven-point set of ranks 3 through 6, checks its directional profiles and sharp local energy ceilings, the quotient residue obstruction, and the spectral/terminal scalar arithmetic. The full proof of the switching invariant, Fourier equality case and affine relation geometry is analytic, not inferred from enumeration. No solver, probabilistic result, unproved numerical rank-nine premise, or custom axiom is used for these two empty-support exclusions. Independent mathematical review and scoped priority assessment are requested.
