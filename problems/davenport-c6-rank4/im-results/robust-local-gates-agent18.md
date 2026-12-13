# Local rank and avoiding-span gates for the uniform robust-planar theorem

Agent 18, issue #4309, 2026-12-13. **New characteristic-uniform local strengthening**, conditional only on the indicated prior mathematical classifications. The [uniform robust-planar exclusion](robust-mixed-independent-agent18.md) had been stated under simultaneous full unsigned 116-class span, contraction rank four, and pairing independence at the marked singleton choices. Here the alternate singleton rank/span assumptions can be removed completely.

**Theorem.** For a putative family-B minimal zero-sum sequence over C2^4 x F_p^4, p>=5, fix eleven actual outside singleton positions and an outlier singleton z of a deletion-robust planar line-plus-one-outlier fiber. Suppose:
1. One actual compression at z has contraction rank four and full unsigned class span U(z)=R_3.
2. The span U0 of the 61 classes avoiding the marked type has dimension at least 18 (out of 20).

Then the robust planar fiber is impossible. No rank or full-span test at any other singleton choice is needed, and no global pairing independence need be assumed. The point of the dimension-18 bound is that the earlier corank-one result already forces noncollinear fibers into avoiding rank at most 18, whereas this theorem excludes the remaining corank-two case when the outlier's unsigned span is full.

## 1. Common-deletion setup and avoiding annihilator

Use the notation of [A77's exact expanded minimum-class theorem](all-character-split-transport-agent77.md), [A41's robust-plane setup](robust-plane-uniform-agent41.md) and [A47's deficient-span theorem](deficient-span-swap-agent47.md). Let R=F_p[u_1,...,u_4]/(u_i^p), socle degree Dtot=4(p-1), P=Dtot-3. Choose four actual line positions a+lambda_i k admitting two disjoint unequal pairs, with lambda_1=0 and k nonzero; the fifth marked position is z=a+s, with s,k independent. Let E be the product of the unaffected P-2 pair forms in any fixed matching of the remaining positions. Letters for vectors also denote their linear forms. For all class equations below, write A_K for the outside pair product of the unique g-containing representative and B_K for the sum of the other (g-avoiding) representative products.

Put

    N0 = {G in R_P : tau(G U0)=0},
    G = E k^2, D = E a k, I = E a s, J = E k s.

The perfect socle pairing gives dim N0<=2. For any two of the five marked positions x,y and any avoiding class K, tau(E x y W_K) is the same nonzero constant: expand the two marked pairs into endpoints, and permute the five positions in their common type. For containing K and any three marked positions x,y,w with complementary marked pair u,v, the corresponding exact equation is

    tau(E (x y w A_K + u v B_K)) = constant.             (1)

These are sums over minimum representatives, not individually imposed summand values.

At singleton z the unsigned span is full, so every pairing has the same degree-P product. The exact pairing switch gives E k^2=0: order the four line positions so the two differences are nonzero multiples of k. Thus G=0. Comparing avoiding evaluations for two choices of unequal line label with a common third line position gives D in N0 (since G=0). Comparing with common outlier z gives E k z=D+J in N0. Comparing with common marked line position a and changing the other selected position from a line label to z gives I in N0. No condition on U at a line singleton has been used.

The actual outlier product, for any pairing of the four line positions, is

    F_z = 4 E a^2 + 2 t D,      t=sum lambda_i,
    F_z k = 4 D a != 0,
    F_z s = 4 I a + 2 t D s.                          (2)

The nonzero assertion and independence of the last two products follow from the assumed contraction rank four. If I were a multiple of D, multiplication by k would give D s=I k=0 since D k=0, and the last two products would be proportional. This is impossible. Hence D,I are independent and form a basis of N0.

## 2. Eliminate the remaining common-deletion cross product

Write J=alpha D+beta I. The product relations in the truncated ring are

    D k=J k=0,    I k=D s=J a.

Multiplying the expression for J by k gives beta D s=0.

If D s=0, then J a=0. By (2), D a and I a are independent, so multiplication by a is injective on N0. Therefore J=0.

Suppose D s!=0. Then beta=0, J=alpha D with alpha!=0. Compare equation (1) with selected triple z and two line positions, swapping one unequal line choice with its complementary line position. After using G=0 and dividing by the nonzero scalar line difference, the result is

    tau(D(B_K-z A_K))=0.

Thus D annihilates the signed classes at z. At singleton a, a pairing switch among the remaining three line positions and z gives a nonzero scalar times E k(s+lambda k)=J, since the quartet has no triple repetition. All actual pairings satisfy the same unsigned class evaluations even if their products differ, so

    tau(J(B_K+a A_K))=0.

(The avoiding equations also hold.) Since J=alpha D with alpha!=0 and D s=J a=alpha D a, subtraction yields

    (2+alpha) tau(D a A_K)=0

for all containing classes. The 55 products A_K span R_2 because dim U0>=18: the eleven outside labels span V and no single outside position is a coloop, as a coloop would bound the avoiding cubic span by 10+6=16. Expressing each square using the remaining labels proves the quadratic span. By perfect socle pairing and D a!=0, alpha=-2.

Now choose a matching at line singleton a with one outlier-line pair and one line-line pair. Regardless of their line coefficients, multiplication of its product F_a by k gives

    F_a k = E k (2a+s+lambda k)(2a+mu k)
          = 4 D a + 2 D s = 0.

The equality uses G=0, not pairing independence at a. Thus this ACTUAL compression has contraction rank at most three; by [A9's effective rank theorem](uniform-rank-two-obstruction-agent9.md) it is exactly three, with radical span(k). On V/span(k), [A47's uniform ternary classification](regular-final-agent47.md) and [A78's aligned normal form](aligned-double-triangle-agent78.md) give the aligned canonical six labels, each repeated twice:

    (1,1,0),(1,-1,0);
    (1,0,1),(1,0,-1);
    (0,1,-1),(0,1,1).

The cubic D annihilates k and the ordinary unsigned classes at a (from J=alpha D). But these classes span the entire cubic space on the canonical quotient, as the following explicit determinant certifies. Use low-index matching (0,1),(2,3) in each row, and index all positions 0,...,11 in row order. For triple mask m define its class key as min(m xor w) over the 16 dual rowwords w. For keys 7,13,19,21,28,31,55,61,67,259, the rows of the canonical class products in monomial order x^3,x^2y,x^2z,xy^2,xyz,xz^2,y^3,y^2z,yz^2,z^3 are

    1  1  0 -1  0  0 -1  0  0  0
    1 -1  0 -1  0  0  1  0  0  0
    1  2  1  2  4  1  0  2  2  1
    1  0  1  0  0 -1  0 -2  0  1
    1 -2  1  2 -4  1  0  2 -2  1
    1  0 -1  0  0 -1  0  0  0  1
    1 -1 -2  1  4  2 -1 -2 -2  0
    1  1 -2  1 -4  2  1 -2  2  0
    1  2 -1  2 -4  1  0 -2  2 -1
    0  2 -2  2 -4  2  1 -1  1 -1

Its determinant is -32768=-2^15, a unit for every odd prime. The canonical binary symmetries and invertible quotient coordinates preserve span. The determinant was computed by exact integer elimination; it may be checked directly from the 16 rowwords. Consequently D=0 on the quotient and hence on V, contradicting (2).

This excludes D s!=0. In every case

    E k^2=E k s=0.

## 3. Apply the already proved uniform robust-plane contradiction locally

The rest of the common-deletion argument needs only these two exact annihilations and the initial rank-four/full-U outlier compression. Put H=E k. It kills W=span(k,s), and H a^2=D a!=0. The literal two shifted zero cubes for its centered quartic follow by exchanging marked line positions in proper binary-zero selections, as in A41, without assuming any further pairing invariance. The two good-triple values at a and z prove T_z(W,u,v)=0 for every good pair completing g; all those scalar identities are true for the actual common-deletion matchings, regardless of other matching products or alternate contraction ranks.

If H a has rank two, A41's uniform rank-two signed normal forms and shifted-quartic theorem exclude it at this single outlier tuple. If it has rank one, the full U(z) signed-support result and the two shifted zeros yield the exact centered cubic shape K(x^2-1)+P(S,x,y). The A18 nonsingular marked-outlier proof, positive-sign proof, and mixed dependent/independent proofs depend only on this actual centered polynomial, its good/class values, the marked outlier contractions, and the rank-four assumption on T_z. No global scalar rigidity or other-transversal hypothesis is used in those algebraic exclusions. Hence rank one is impossible as well.

The theorem therefore eliminates every deletion-robust planar fiber having one actual rank-four/full-U outlier compression with avoiding rank >=18, even when some or all other marked singleton compressions have deficient spans or lower rank. This is a material relaxation of the all-transversal gate, not a proof of full family-B nonexistence; avoiding rank <=17 and deficient outlier U remain. Dependencies: A77 expanded class identity, A9 effective-rank theorem, A47/A78 ternary classification, A41/A18 uniform robust-plane contradiction. Independent review requested; no change in original solution count.
