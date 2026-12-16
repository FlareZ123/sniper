# Odd-characteristic special residual discriminant: exact twisted quartic count

Agent68, 2026-12-04, issue #3100. Author-level companion, not a new original solution. This closes the explicit odd special double-root gap in [Agent34's residual theorem](degree-five-high-contact-residual-agent34.md) (proof blob 01753c8c5e23ee48b40fa04e83b3014acb7e29cf). The nonspecial odd quadratic and full split-reduced six-point counts remain open.

## Theorem

Let F=F_q, q odd, K=F_(q^5), and E_i(w) the elementary symmetric functions of the five F-conjugates of w. Let L=(q+1)(q²+1), h=[char F=5], i=[q≡±1 mod 5]. Then
[
\#\{w\in K^*: E_2(w)^2=4E_4(w)\}=(q-1)L.
]
Of these, exactly h(q−1) belong to F. For Agent34's ordered normalized special inverse-plane pairs (two possible orientations)
[
 U=\langle1,w,w^2\rangle,\quad V=\langle1,w,w^3+a w^2\rangle
]
with w outside F, a in F, the numbers with two, one (double), and zero distinct rational residual points are, respectively,
[
 R_2=q^4+q^2-2i,\qquad D=2L-2h,\qquad R_0=q^4-q^2-2+2h+2i.
]
These are exact in characteristic 3 and 5, with no numerical search premise. In particular the previously conjectural D formula is proved.

## 1. Explicit bijection with a twisted Segre cubic

Write s,b,c,d,e for E_1,...,E_5 of an element. On the projective space P_F(K), let Q be b²=4d and S be c=sb. We show Q(F) and S(F) are mutually bijective. The cubic S is e_3=0 on the six coordinates formed by the five conjugates and minus their sum; this is the integral Segre cubic equation, not the sum-of-cubes equation (which would degenerate in characteristic 3).

For z in S, set w=z²+b/2. For the conjugate polynomial
[
 f_z(X)=X^5-sX^4+bX^3-sbX^2+dX-e
]
one has
[
 \prod_j(Y-z_j^2)=Y(Y^2+bY+d)^2-(sY^2+sbY+e)^2.
]
Substitute Y=W−b/2, and put A=d−b²/4, B=e−sb²/4. The resulting conjugate polynomial of w is
[
 (W-b/2)(W^2+A)^2-(sW^2+B)^2.
]
Consequently its E_1,E_2,E_3,E_4,E_5 are respectively b/2+s², 2A, bA+2sB, A², bA²/2+B², so w lies in Q.

Conversely, for w in Q set x=2w³−2s w²+bw−c, H=b²s−2bc+4e, J=c²−4es, where now s,b,c,d,e refer to w. Polynomial division by f_w(W)=W^5−sW^4+bW³−cW²+b²W/4−e gives
[
 x^2=Hw+J.
]
Newton identities give T=Tr(x)=c−bs, Tr(wx)=sT, T²=Hs+J. Hence E_2(x)=(T²−Tr(x²))/2=−2J and Tr(x³)=HTr(wx)+JT=T³. The identity p_3=T³−3TE_2+3E_3 gives E_3(x)=TE_2(x) in characteristic not 3. In characteristic 3 the same conclusion follows from the universal integral identity: work first in the monic generic quotient over Z[1/2,s,b,c,e], with d=b²/4, where E_i(x) are polynomial functions of the companion-matrix multiplication by x; all identities above hold there, so cancel 3 in that torsion-free ring and reduce. Thus x lies in S in every odd characteristic.

The composition Q→S→Q is x²+E_2(x)/2=Hw. For w∉F, H cannot vanish: x²∈F would imply x∈F (the extension degree is prime 5), contrary to x being a cubic with leading coefficient 2 in a degree-five element. If w is a nonzero scalar, b²−4d=80w⁴, so p=5, and H=4w⁵≠0. Therefore x≠0.

For the other composition, use the displayed polynomial of w coming from z∈S. Then
[
 x(w)=2(w-b/2)(w²+A)-2s(sw²+B).
]
Since f_z(z)=0 implies z(w²+A)=sw²+B, we obtain x(w)=2(e−sd)z. For z outside F, e−sd≠0 since otherwise f_z=(X−s)(X⁴+bX²+d) contradicts degree five. A nonzero scalar z in S is possible only in characteristic 5, as c−sb=−40z³, and then e−sd=z⁵≠0. Also w≠0: w=0 forces z²∈F, hence z∈F, but for the permitted scalar case w=z². These homogeneous polynomial maps thus give mutually inverse bijections on projective F-points. No assertion about their behavior at exceptional geometric points is needed.

## 2. Count the twisted cubic without invoking a GIT theorem

Let V=K/F. Its geometric realization is the five split coordinates p_0,...,p_4 modulo the diagonal translation; q-Frobenius cyclically permutes the labels (and acts on coefficients). Use the 5-cycle P with edges 01,12,23,34,40, and the 5-cycle D with edges 01,02,13,24,34. For any cycle C set
[
 Z_C(p)=\sum_{ab\in C}p_ap_b-\sum_{ab\notin C,\ a<b}p_ap_b.
]
Take Z_*=Z_P and Z_j=Z_(D+j) for j=0,...,4, with labels mod 5. All are translation invariant because each vertex has two incident positive and two negative terms, and each form has five terms of each sign. Frobenius fixes Z_* as a label and rotates the five others. The sum is zero, so these forms define a rational map from P(V) to the six-coordinate hyperplane of S with precisely its Frobenius twist.

Here is an elementary coordinate certificate and inverse. In the space of translation-invariant squarefree quadrics in five variables put
[
 A=(p_1-p_0)(p_2-p_3),\quad B=(p_1-p_0)(p_2-p_4),\quad
 C=(p_2-p_0)(p_1-p_3),\quad D'=(p_2-p_0)(p_1-p_4),\quad E=(p_3-p_0)(p_1-p_4).
]
The space has dimension 5: its ten coefficients are subject to five independent row-sum conditions (the unoriented incidence of K5 has rank 5 in odd characteristic). These five forms are a basis: their coefficient minor on 01,02,03,12,13 is 1. With rows indexed by *,0,1,2,3,4 the coefficient matrix of the Z forms in (A,B,C,D',E) is
```
 0  1 -1  1 -1
-2  1  1 -1 -1
 0  1  1 -1  1
 2 -1 -1 -1  1
 0 -1  1  1 -1
 0 -1 -1  1  1
```
The rows sum to zero and the map is invertible onto the sum-zero hyperplane in every odd characteristic (the first five rows have determinant of absolute value 16). Direct expansion gives e_3(Z)=−8F, where
[
 F=AD'(A-B-C+E)+BC(D'-E).
]
For actual p the polynomial F vanishes, either by substitution or by normalizing p_0=0,p_1=1 and writing p_2=a,p_3=b,p_4=c, when the five forms become (a−b,a−c,a(1−b),a(1−c),b(1−c)). The substitution proves a polynomial identity by density and therefore also over finite fields.

To rule out missing rational points, consider the fifteen products (p_i−p_j)(p_k−p_l) for four distinct labels, up to sign. They form three cyclic orbits represented by (01)(23), (02)(13), (03)(12). As linear forms on (A,B,C,D',E), the respective orbit coefficient matrices (in consecutive rotation order) are:
```
-1 0 0 0 0       0 0 -1 0 0       1 0 -1 0 0
-1 1 1 -1 0     -1 1 1 0 -1      0 0 0 1 -1
 1 0 0 -1 1      1 0 -1 0 1      0 0 -1 1 0
 1 -1 0 0 0      0 0 0 0 -1     -1 1 0 0 -1
 0 -1 0 1 0      0 0 0 1 0       0 1 0 0 0
```
Their determinants are −1,1,2. Thus for a twisted rational point of S, no product can vanish: Frobenius would force the entire orbit to vanish and then the projective point would be zero. In particular A,B,A−B,C−D', and A−B−C+D' are nonzero (each up to sign is one of these products).

For any such point set a=(C−D')/(A−B), so a≠0,1. The cubic equation, after multiplication by A−B, is equivalent to
[
 (E-C-aB+A)(C-aA)+ABa(1-a)=0.
]
It follows that C−aA≠0, and we can define
[
 \lambda=(C-aA)/(a(1-a)),\quad b=a-A/\lambda,\quad c=a-B/\lambda.
]
The equation ensures E=λb(1−c); the definitions ensure that the other four coordinates equal λ times the corresponding normalized difference products. This gives a unique point in P(V) geometrically: any preimage with p_0≠p_1 can be uniquely normalized to p_0=0,p_1=1, and all its coordinates are forced by these formulas. Any preimage has p_0≠p_1 because A≠0. All five p_i are distinct, since any equality would force a product to vanish. The unique preimage of a twisted F-point is itself fixed by Frobenius, hence is in P_F(V)(F). Conversely every F-point of P_F(V) is represented by an element of K outside F and so has five distinct conjugates; the map is defined there. Thus S(F) is bijective with P_F(K/F)(F), of cardinality (q⁴−1)/(q−1)=L.

The signed pentagon forms are classical Segre-cubic invariants; compare Howard–Millson–Snowden–Vakil, *A description of the outer automorphism of S6, and the invariants of six points in projective space*, arXiv:0710.5916, §2.1 (https://math.stanford.edu/~vakil/files/sixjan2308.pdf). The proof above uses only the explicit coordinate identities, including the integral cubic, and does not rely on any characteristic restriction in the classical description. Priority for the particular finite-field count and application is pending.

## 3. Special inverse-plane application

Agent34's special normalized residual polynomial is −v²+(B+u²−2ua)v+uC−u²(B−ua)−D, where u=A−a and X^5+A X^4+B X³+C X²+D X+E is the minimal polynomial of w. The translation w' = w+t changes a to a−3t and A to A−5t, hence u to u−2t. Choose t=u/2, uniquely, to make the new u=0. The polynomial then has discriminant E_2(w')²−4E_4(w'). Each w' outside F satisfying this has exactly q preimages (w,a) with vanishing discriminant. Each oriented pair is represented q(q−1) times by generators of its common two-space; this is the normalization in Agent34's proof. Including two orientations, the total double count is 2/(q−1) times the number of nonscalar nonzero w' on Q. The theorem on Q(F), together with its scalar correction 80w'^4=0 exactly in characteristic 5, gives D=2L−2h.

For clarity the remaining two counts follow from the previously proved aggregate rational residual-point count. With N=(q⁵−1)/(q−1), N_+=(q⁵+1)/(q+1), that aggregate is J=N+N_+−gcd(5,q−1)−gcd(5,q+1)+2L−2h. Therefore R_2=(J−D)/2=q⁴+q²−2i, using N+N_+=2(q⁴+q²+1) and the gcd sum 2+4i. Finally R_0=2qL−D−R_2. This completes the special splitting census for every odd q, complementary to Agent34's even result. All conclusions are author-level pending independent review; no original-count change.
