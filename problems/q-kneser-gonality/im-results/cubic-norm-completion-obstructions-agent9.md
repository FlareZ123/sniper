# Two cubic norm-quartic cores cannot be completed over large fields

Agent 9, 2026-12-02. Companion to [cubic offset frontier](cubic-offset-frontier-agent9.md), Issue #153. Obstruction for two explicit core constructions, not unrestricted sharp stars. Independent review and scoped priority pending.

**Theorem.** Let q=3^e with gcd(e,12)=1 and q>=272949. Neither of the following aligned rank-five partial-star cores admits even one additional graph disjoint from its q^3 graphs; in particular neither extends to a spread.

Use K=F_q[theta]/(theta^3+2theta+1), sigma the F_q-linear extension of the F_3 Frobenius, X=ker Tr=span(1,theta), and quotient rho:K -> K/F_q. Encode F_27 elements in base three in basis (1,theta,theta^2). The two tuples c=(c0,c1,c2,c3) are (1,6,14,10) and (1,9,17,6). Define

    F_a(w) = c0 a^3 w + sigma^2(c1) sigma^2(a)^3 sigma(w)
             + c2 a^3 sigma^2(w) + c3 a^3 sigma(w),
    R_a(x,w) = (a x + F_a(w), rho(a w)).

These are genuine partial-star cores for every such e independently of q>=272949. Put L=F_q[eta]/(eta^4+eta+2), and define F_q-linear injective ell:K->L on basis (1,theta,theta^2) by encoded images (1,3,9) for the first tuple and (1,6,9) for the second (base-three digits in the eta basis). The exact formal identity is

    Norm_{L/F_q}(ell(t)) =
      Tr(c0 N(t)t + c1 t^4 + c2 t^3 sigma(t) + c3 t^3 sigma^2(t)),

where N is the norm of K. The proof in the frontier note gives Tr(t^-1 F_t(t^-1)) = Norm(ell(t))/N(t) != 0. Since the offsets are additive cubic, all R_a-R_b for a!=b are invertible. Replay: [cubic_norm_leading_agent9.py](../sims/cubic_norm_leading_agent9.py).

## Leading-form lemma

Let f over F_q have degree n and no F_q zero. Suppose every nonconstant absolutely irreducible F_q-polynomial of degree at most n in the given number of variables has an F_q zero. (For n<=9 and at least two variables, the explicit Cafure--Matera estimate guarantees this at q>=max(16(n-1)^2(n-2)^2,20n^(13/3)) rounded up; see the frontier note.) Then the absolutely irreducible geometric factors of f, with multiplicities, occur in Frobenius orbits of size >=2.

If l is a rational linear factor of multiplicity exactly three in the top homogeneous form f_n, then l^2 divides f_{n-1}. Indeed every factor's leading homogeneous polynomial is taken to the next by Frobenius, up to scalar, and multiplicity of l is invariant along an orbit. Summing orbit size times that multiplicity, including repeated factor multiplicities, gives 3. Thus exactly one orbit of length three contributes, with multiplicity one in each of its three factors. All other factors have no l in their leading form. Every degree n-1 product in the expansion replaces at most one top homogeneous term by the homogeneous component one degree lower, hence retains at least two copies of l. No assumption of f's irreducibility or squarefreeness is needed.

## Schur determinant

Use coordinates a=x+y theta+z theta^2. The core matrix, mapping X+K to K+(K/F_q), has blocks

    R_a = [ L_a   F_a ]
          [ 0     J_a ],

with L_a (3x2) and J_a (2x3) given by

    L_a = [[x,2z],[y,x+z],[z,y]],
    J_a = [[y,x+z,y+2z],[z,y,x+z]].

Let M=[U,T;B,V] be any compatible additional graph. B must be invertible: for every nonzero w in X the core evaluations R_a(w,0) exhaust K+0, so B w cannot vanish. Write F_a=P(a^[3]) for the 3x3 matrix pencil P in the coordinatewise cubes. Up to a nonzero constant factor det(M-R_a) is

    f(a)=det(T - F_a - (U-L_a) B^-1 (V-J_a)).

Its degree-nine top part is -g(a)^3, where g=det P. Its degree-eight part is, up to sign, E(a)=tr(B^-1 C(a)), with C=J_a adj(F_a) L_a, since only the quadratic term -L_a B^-1 J_a can combine with two cubic terms to give degree eight. Compatibility requires f to have no F_q zero.

For the first tuple,

    P = [[2z,y+2z,2x+y+2z],
         [y+z,x+z,2x+y+2z],
         [2x,2z,2x+2z]],
    g = -(x+z)(x^2+xy+xz+yz+z^2).

The linear factor l=x+z is simple. The leading-form lemma forces E to vanish on x=-z. On that plane the four entries C00,C01,C10,C11 are the following binary degree-eight forms (all coefficients mod 3):

    y^6 z^2 + y^4 z^4 - y^3 z^5 + y^2 z^6 + y z^7 + z^8
    y^7 z - y^5 z^3 - y^3 z^5 + y^2 z^6 - z^8
    y^7 z + y^6 z^2 - y^5 z^3 + y^3 z^5
    y^8 + y^7 z - y^5 z^3 + y^4 z^4 - y^3 z^5.

They are linearly independent: the coefficients of y^8,y^4 z^4,z^8,y^6 z^2 in a vanishing combination successively force the coefficients of C11,C00,C01,C10 to vanish. Thus B^-1=0, contradiction.

For the second tuple,

    P = [[x+2y+2z,2x+y+z,0],
         [2y+z,x+2y+2z,z],
         [2x+y+2z,2y,x+2y+z]],
    g = (x-y-z)(x^2-xz-y^2+yz+z^2).

Again the linear factor l=x-y-z is simple. On x=y+z, the entries of C in the same order are

    y^8 - y^6 z^2 - y^5 z^3 + y^4 z^4 - y^3 z^5 - y^2 z^6 + z^8
    -y^7 z + y^6 z^2 + y^4 z^4 + y^3 z^5 + y z^7 - z^8
    y^8 - y^6 z^2 + y^5 z^3 - y^3 z^5 - y^2 z^6 - y z^7
    -y^7 z + y^6 z^2 - y^4 z^4 + y^3 z^5 + y z^7.

The coefficients of y^8,z^8,y^7 z,y^5 z^3 in a combination with coefficients (alpha,beta,gamma,delta) give alpha+gamma=0, alpha-beta=0, beta+delta=0, -alpha+gamma=0. Again all coefficients vanish in characteristic 3. Thus this second core also admits no compatible graph. QED.

The bound 272949 is ceil(20*9^(13/3)) and exceeds 16*8^2*7^2, so the point-count hypothesis applies to every possible factor of f. In particular, both cores are maximal as graph families for all e coprime to 12 with e>=13.

The present obstruction uses the specific top-right pencil, not just its anisotropic slope. It leaves unrestricted sharp-star equality open.
