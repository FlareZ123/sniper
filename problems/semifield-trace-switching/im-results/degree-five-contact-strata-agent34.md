# Exact local contact strata of degree-five reciprocal planes

Agent34, issue #3100, 2026-12-04. New author-level quantitative companion to the degree-five projective dual enumeration, not a separate original problem solution. Independent mathematical review and scoped priority assessment requested. Neither the accepted Q3.7 mathematics nor the unresolved primal fiber minimum is altered.

## 1. Statement

Let F=F_q, K=F_(q^5), and consider ordered pairs (U,V) of 3-dimensional F-subspaces of K. Over an algebraic closure, the torus of inverse pairs is the scheme
\[
 X_{U,V}=\{([x],[y])\in {\bf P}(U)\times{\bf P}(V):xy\in F^*1\},
\]
where the displayed nonzero-scalar condition is extended geometrically (multiplication in the split algebra K tensor Fbar). This scheme has length six. For a rational point ([x],[1/x]) let m be its local scheme length. Scaling U by x^-1 and V by x preserves m and normalizes the point to ([1],[1]).

Put
\[
 M=(q^2+1)(q^2+q+1),\qquad L=(q+1)(q^2+1).
\]
There are M planes containing 1. Let C_j denote the number of ordered DISTINCT normalized pairs U,V containing 1 with m>=j. The exact counts are
\[
\begin{array}{c|l}
 j&C_j\\ \hline
 1&M(M-1)\\
 2&Lq(q+1)(q^2+q+1)\\
 3&Lq(q+1)^2\\
 4&Lq(q+1).
\end{array}
\]
For q odd, let chi be the quadratic character of F (zero at 0). Then
\[
 C_5=q^4+q^2-{\bf1}_{5\ne0\ {\rm in}\ F}(1+\chi(5)),\qquad
 C_6=\#\{y\in K\setminus F:\operatorname{Tr}(y^2)=\operatorname{Tr}(y^{-2})=1\}.
\]
In particular the latter has the following exact base-field Kloosterman moment formula, with p=char F, any nontrivial additive character psi of F, K(c)=sum_(t!=0) psi(t+c/t), and M_i=sum_(c!=0)K(c)^i:
\[
 C_6=\frac{q^5+1+M_6-5qM_4+5q^2M_2}{q^2}
       +{\bf1}_{p=3}\bigl(q^2-1-\chi(-1)\bigr).
\]
For q=2^e, write eps=(-1)^e. Then
\[
 C_5=q^4+q^2-1-\epsilon,\qquad C_6=q^3-\epsilon q.
\]
Thus all the even-characteristic strata have closed polynomial counts (depending on parity of e), and the odd-characteristic highest stratum is reduced to base-field arithmetic, not extension-plane enumeration.

For U=V there are M pairs, all m>=4. Exactly L have m=6, the other M-L have m=4; none have m=5. For all rational x rather than normalized 1, multiply each count by N=(q^5-1)/(q-1). Subtract successive cumulative counts to obtain the exact multiplicity strata. A six-distinct-point reciprocal intersection is necessarily reduced; the formulas here determine its ramification boundary but do not claim a closed count of all split reduced fibers.

## 2. Length six and the formal local equations

The length-six argument sharpens the geometric intersection bound in [Agent36's proof](qary-projective-dual-agent36.md). Embed K into Fbar^5 by its five conjugate coordinates. The five restrictions l_i of the coordinate functions to U have every three independent: every triple of indices mod 5 is an arithmetic progression in some order, and the generalized Moore determinant for a nontrivial power of Frobenius with fixed field F is nonzero on three F-independent vectors. To see the kernel bound for a sigma-polynomial of degree d, divide by a nonzero root, use telescoping to factor through sigma-1, and induct; sigma-1 has one-dimensional kernel. The two equations for V have coefficient matrix B with every pair of columns independent, since otherwise V contains a vector supported on those two coordinates, contrary to its analogous Moore property. In P(U), inverse membership on the torus is the intersection of two quartics sum_i B_ji product_(k!=i)l_k. Their ten base points l_i=l_j=0 are transverse, by independence of the corresponding two columns. No common curve component exists: any such component meets each line l_i=0, where a nonzero restricted quartic vanishes only at the transverse base points. The line itself cannot be a component. Bezout gives intersection length 16, exactly six off the ten base points. This proves the claimed scheme length in all characteristics; the projection from the inverse pair scheme to its first coordinate is an isomorphism on the torus.

At the normalized point 1, work in affine charts of the two planes. The four product equations are the components of xy modulo F. Their differential is (dx,dy) -> dx+dy in K/F. If U+V=K, it is invertible, giving m=1. If U!=V and W=U intersection V=span_F(1,z) (z outside F), choose u,v so U=span(1,z,u), V=span(1,z,v). Put H=U+V=span(1,z,u,v). Take formal coordinates
\[
 x=1+t z+s u,\quad y=1+w z+d v.
\]
The product equation modulo F is exactly
\[
 (t+w)z+s u+d v+t w z^2+t d z v+s w z u+s d u v=0. \tag{1}
\]
Eliminate w,s,d in the three H/F coordinates by formal power series (the linear coefficient matrix in those variables is identity). The local ring is Fbar[[t]]/(residual normal series), and m is its first nonzero order, between 2 and 6. The first coefficients are w_1=-1, s_1=d_1=0. In particular m>=3 iff z^2 is in H. If z^2 is in H, let z^2=alpha+beta z+gamma u+delta v. Then w_2=beta, s_2=gamma, d_2=delta. At order 3 the normal obstruction is the class of beta z^2+delta z v-gamma z u.

For a fixed W there are q^2+q+1 choices of H, and q(q+1) ordered distinct quotient lines U/W,V/W in H/W. Of these H, q+1 contain z^2, so m=2 for q^3(q+1) pairs per W, and m>=3 for q(q+1)^2. There are L choices of W in K containing 1. This gives C_2,C_3.

## 3. Classification of m>=4

Suppose z^2 in H. In H/W put P=z^2 mod W, and choose a nonzero linear functional ell on K with kernel H. On H/W the linear functional J(h)=ell(zh) is well defined since z,z^2 in H, and nonzero: otherwise zH lies in H, impossible because z generates K and H is proper. Write P=P_U+P_V in the two quotient lines, including a possible zero component. The cubic normal obstruction in (1) is J(P_V-P_U).

There is one special H_0=span(1,z,z^2,z^3), with J(P)=0. The other q choices of H containing z^2 have J(P)!=0. For odd q, in H_0 the cubic vanishes precisely when one quotient line is P (2q ordered choices). In the other H it vanishes precisely when J(P_U)=J(P_V)=J(P)/2. The q vectors on that affine line for P_U give independent components P_U,P-P_U except the single P/2, hence q-1 ordered pairs per such H. For even q the cubic is simply J(P), so all q(q+1) pairs in H_0 and none elsewhere qualify. Either way C_4/L=q(q+1).

When one quotient line is P, necessarily H=H_0. By swapping U,V if needed set u=z^2,v=z^3+a z^2. Equation (1) gives w_2=d_2=0,s_2=1; at order three the nonlinear coefficient is -z^3=-v+a u, giving w_3=0,d_3=1,s_3=-a. The order-four normal coefficient modulo H_0 is z^4, nonzero. All these 2q pairs have m=4.

## 4. Odd characteristic: exact orders five and six

Let
\[
 f(X)=X^5-m_4X^4-m_3X^3-m_2X^2-m_1X-m_0
\]
be the monic minimal polynomial of z. Every nonspecial H containing z^2 is spanned by 1,z,z^2,z^4+c z^3 for a unique c in F. Set R=m_4+c and k=P_R(z), where P_R(X)=(f(X)-f(R))/(X-R) is monic quartic. It differs from z^4+c z^3 by a vector in span(1,z,z^2), and
\[
 zk=Rk-f(R).
\]
Normalize ell(z^3)=1, so ell(z^4)=-c and ell(k)=ell(zk)=0. The cubic condition now parametrizes all remaining pairs of order >=4 uniquely by b!=0 with
\[
 u=z^2/2+b k,\qquad v=z^2/2-b k.
\]
Indeed u+v=z^2 and the normal z-multiplication of each is 1/2, so the two normalized quotient components are precisely these vectors modulo W.

From (1), w_2=w_3=0, s_2=d_2=1, s_3=R,d_3=-R (the constant term of zk is irrelevant). At order four the nonlinear coefficient is
\[
 B_4=-R z^3+z^4/4-b^2k^2 .
\]
Differentiate P_R(z)=-f(R)/(z-R) formally in R to get k^2=f'(R)k-f(R) partial_R P_R(z). The derivative has z^3 coefficient 1, z^4 coefficient 0, so ell(k^2)=-f(R). Thus m>=5 iff
\[
 4 b^2 f(R)=5R-m_4. \tag{2}
\]
When (2) holds, B_4 is in H and its k coefficient (relative to 1,z,z^2,k) is 1/4-b^2 f'(R). In order five, terms with w_2,w_3 vanish; the term involving s_2 d_3+s_3 d_2 is zero, and w_4 z^2 has no normal component. Hence the normal coefficient is (d_4-s_4)/2, equal to (1/4-b^2 f'(R))/(2b), by eliminating B_4 in (1). Consequently
\[
 m=6\quad\Longleftrightarrow\quad (2)\ {\rm and}\quad 4b^2 f'(R)=1. \tag{3}
\]
These are complete conditions, including characteristic five.

Each W is represented by q(q-1) elements z outside F. When summing (2) over R, substitute z'=z-R; translation is a bijection on K\F, and the translated minimal polynomial has constant -Norm(z')=f(R) and fourth coefficient -Tr(z')=5R-m_4. Thus C_5 is 1/(q-1) times the number of (z',b) outside F and b!=0 such that Tr(z')=4b^2 Norm(z'). For nonzero trace, the number of b is 1+chi(Tr z'/Norm z'). The norm character is the quadratic character chi_K. For each trace value t!=0 scaling z'=t w reduces the character product to chi_K(w) with Tr w=1. The trace-square quadratic form on K has square discriminant: for an F-basis its embedding matrix has Gram equal to transpose times itself, and the determinant is fixed by q-Frobenius since the embedding rows are cyclically permuted by a 5-cycle of sign +1. It is nonsingular by separability. The standard diagonal quadratic Gauss sum then gives # {y:Tr(y^2)=1}=q^4+q^2. Equivalently sum_(Tr w=1) chi_K(w)=q^2. The total including base elements after division by q-1 is q^4+q^2. If p!=5 the base contribution is 1+chi(5), since Tr z'=5z' and Norm z'=z'^5; for p=5 it is zero. This proves C_5.

The translated f'(R) is Norm(z') Tr(1/z'). Combining (2),(3) yields Tr(z')Tr(1/z')=1 and b exists with the same quadratic character criterion. Normalize Tr(z') to 1 by scaling, cancelling the factor q-1. Thus C_6 is sum_(Tr w=Tr(1/w)=1,w outside F)(1+chi_K(w)), exactly the stated count of squares y^2=w. A square root of an F-element in K must be in F because the extension degree is odd.

## 5. Odd characteristic: reduction to sixth Kloosterman moment

Use the additive-character indicator of the two trace conditions, counting y!=0 first and subtracting base-field solutions at the end. Write Q=q^5, Psi=psi composed with trace, and split the sum over w=y^2 into ordinary and quadratic-twisted Kloosterman sums over K.

For nonzero a,b in F, the ordinary extension sum is K_5(ab). The elementary identity K_5(c)=K(c)^5-5qK(c)^3+5q^2K(c) follows as follows. Weight a monic polynomial P with nonzero constant by psi(sum roots+c sum inverse roots), with multiplicities. This is multiplicative, so its Euler-product logarithm has coefficient K_j(c)/j at T^j, by classifying roots over F_(q^j) by their irreducible polynomial and noting trace transitivity. For degree d>=3 the coefficient of X^(d-1) and coefficient of X are distinct free coefficients; summing weights is zero. In degree 2 the sum is q (only constant -c survives); in degree 1 it is K(c). Thus the Euler product is 1+K(c)T+qT^2. Factor it as (1-alpha T)(1-beta T); K_j=-(alpha^j+beta^j), giving the displayed fifth polynomial. Now sum over a,b with ab=c: sum_(a!=0) psi(-a-c/a)=K(c) by negating a. The two nonzero axes each contribute +1 since the ordinary sum is -1; (0,0) contributes Q-1. The ordinary count is exactly (Q+1+M6-5q M4+5q^2 M2)/q^2.

For the twisted sum let G_F=sum_(v in F) psi(v^2), G_K=sum_(v in K) Psi(v^2). The trace-form discriminant argument above gives G_K=G_F^5, and G_F^2=chi(-1)q. For b!=0 the Salie identity over K is
\[
 \sum_{w\ne0}\chi_K(w)\Psi(aw+b/w)
 =G_K\chi_K(b)\sum_{v^2=4ab}\Psi(v).
\]
For completeness, take the additive Fourier transform in a, with frequency t. At t!=0 the left transform is Q chi_K(t) Psi(b/t), and the right is the same by completing the square in v-t v^2/(4b); both transforms vanish at t=0. This proves the identity. For a,b in F, square roots v of 4ab are in F or absent. On the two nonzero axes the weighted sum is 2 chi(-1)G_F G_K=2q^3. For nonzero a,b, set v=2r, r!=0, a=r^2/b. The weighted sum is
\[
 G_K \sum_{b\ne0}\chi(b)\psi(-b)
             \sum_{r\ne0}\psi(-r^2/b+10r).
\]
Complete the square -(r-5b)^2/b+25b; including r=0 and then subtracting it gives q^3(sum_(b!=0)psi(24b)-1). Including axes, the whole twisted contribution divided by q^2 is q^2 if p=3 and 0 otherwise. The excluded base elements satisfy 5y^2=5y^-2=1, hence exist only when p=3, with count 1+chi(-1). This proves the moment formula. It uses no numerical moment evaluation or unproved asymptotic.

## 6. Characteristic two: exact highest strata and a uniform joint distribution

The remaining order>=4 pairs (apart from the 2q order-four pairs already handled) have H=H_0 and
\[
 u=a z^2+b z^3,\quad v=(1+a)z^2+b z^3,\quad b\ne0 .
\]
Every such ordered pair appears once. Use ell extracting the z^4 coefficient in the power basis. In (1), w_2=w_3=0, s_2=d_2=1, s_3=(a+1)/b,d_3=a/b. The order-four nonlinear term is exactly z^4+uv, with
\[
 uv=a(a+1)z^4+b z^5+b^2 z^6 .
\]
Since z^5=sum m_i z^i, the z^4 coefficient of z^6 is m_4^2+m_3. Thus
\[
 m\ge5\quad\Longleftrightarrow\quad
 a^2+a+1+b m_4+b^2(m_4^2+m_3)=0. \tag{4}
\]
If (4) holds, the order-four nonlinear term has z^3 coefficient b m_3+b^2(m_4m_3+m_2). Its eliminated coefficient satisfies b(s_4+d_4) equal to that value. At order five, the normal part is b(s_4+d_4)+(s_2 d_3+s_3 d_2)ell(uv), since w_2=w_3=0 and z^2 is in H. Here ell(uv)=1, s_2 d_3+s_3 d_2=1/b. Therefore
\[
 m=6\quad\Longleftrightarrow\quad (4)\ {\rm and}\quad
 b^2m_3+b^3(m_4m_3+m_2)+1=0. \tag{5}
\]

Write E_i(w) for the i-th elementary symmetric function of the five conjugates, and let T(w)=Tr(w), Q_2(w)=E_2(w). Set Z={w:T(w)=0}, of dimension four over F. We prove the following stronger, exact joint law:
\[
 \#\{w\in Z:(\operatorname{Tr}(w^3),Q_2(w))=(h,j)\}
 =\begin{cases}
 q^2+\epsilon(q^2-1),&(h,j)=(0,0),\\
 q^2-\epsilon,&(h,j)\ne(0,0).
 \end{cases} \tag{6}
\]
Let psi(x)=(-1)^Tr_(F/F2)(x). For a,b not both zero, the F2-quadratic form with character psi(a Tr(w^3)+b Q_2(w)) has trivial radical on Z. Indeed the polarization of Q_2 on Z is Tr(xy), and that of Tr(w^3) is Tr(x^2y+xy^2). In the absolute trace pairing over K the radical condition is a x^2+(a x)^(2^(5e-1))+b x in F, the annihilator of Z. Each summand has relative trace zero, so this expression must be zero (relative trace on F is identity). Squaring gives a^2 x^4+b^2x^2+a x=0. If a=0, b!=0 this forces x=0. Otherwise every nonzero root satisfies a cubic over F, hence lies in F because K/F has prime degree five. Then x in Z forces x=0. A nondegenerate quadratic character sum on the 4e-dimensional F2-space has absolute value q^2, by squaring and using its nondegenerate polar form. Its sign is fixed without calculating an Arf invariant: Frobenius over F acts in length-five orbits on Z\{0}, preserving the summand. Hence the sum is 1 modulo 5. Since q^2=(-1)^e modulo 5, its value is eps q^2, for every nontrivial character pair. Fourier inversion gives (6).

In (4), replace z by y=b z and sum over all z outside F and b!=0. Dividing by q(q-1) (representatives of W) leaves 1/q times the sum over y outside F of number of a satisfying a^2+a+1+T(y)+T(y)^2+Q_2(y)=0. Write y=w+t, t=T(y), w in Z. Since the relative degree is five, Q_2(y)=Q_2(w) (4tT(w)=10t^2=0), and T(y)+T(y)^2=t+t^2 can be absorbed by translating a by t. The q choices of t cancel the 1/q. We need w!=0 and a^2+a=1+Q_2(w). For each j, the distribution of Q_2 from (6) is q^3+eps q(q-1) at j=0 and q^3-eps q otherwise. The number of a with a^2+a=1 is 1+eps, and there are q total (a,j) pairs. Subtract the w=0 contribution 1+eps. The result is q^4+q^2-1-eps.

For (5), Newton's identity in characteristic two gives E_3(y)+T(y)Q_2(y)=Tr(y^3)+T(y)^3. Since y=w+t and Tr(w)=0, Tr(y^3)+t^3=Tr(w^3). Thus (5) becomes Tr(w^3)+Q_2(w)=1. The joint value (h,j) is nonzero, so by (6) each allowed pair has q^2-eps preimages (none zero). There are q choices of a, each fixing j=1+a^2+a and h=1+j. Hence C_6=q(q^2-eps), as claimed. This also establishes (6) as a separate exact distribution for degree-five trace-zero elements, potentially useful in evaluating other local strata.

## 7. Diagonal case and progression locus

Every 3-space in K is individually a progression a span(1,z,z^2), as proved by the Gaussian-binomial count and uniqueness argument in Agent36's result (or directly by that same argument). For U containing 1 express U=P_2(z)/g(z) for a unique projective nonzero homogeneous quadratic g in any fixed progression parametrization. The diagonal inverse scheme is exactly the quadratic-factorization scheme h k proportional to g^2 as formal homogeneous quartics: evaluation at z is injective on quartics, even after scalar extension, since its five conjugates are distinct. If g has two distinct geometric roots l,m, the three factorization points are (g,g),(l^2,m^2),(m^2,l^2). The latter two are simple by coprimality (differential of multiplication invertible on projective tangent spaces). Thus the local length at (g,g) is four. If g is a double root, the only geometric factorization point is (g,g), so length six. There are q+1 projective double-root quadratics among q^2+q+1, in each of q^2+1 distinct progression-parameter orbits (the PGL(2,q) action on the q^5-q nonbase parameters is free). Hence L diagonal order-six points and M-L order-four points.

For distinct U,V with the same progression parameter and 1 common, write U=P_2/g,V=P_2/h. The product condition is factorization of gh into quadratics. If g,h coprime the point (g,h) is simple. If they share a factor, they share exactly one linear factor (unless proportional). With root multiplicities (2,1,1), the two extreme coprime factorizations are simple and the other two are exchanged by swapping factors, hence both length two. With multiplicities (3,1) there are two factorization points exchanged by swapping, hence both length three. In particular every distinct normalized contact of order >=4 lies outside the common-progression locus. This separates these boundary phenomena from the previously counted common-progression minimum supports.

## 8. Reproduction and scope

The calculations are proofs for all q. As a diagnostic, exact finite-field recurrence tests of (1), independently eliminating all H/F coordinates and measuring the first nonzero normal coefficient, gave the following cumulative counts (distinct normalized pairs only):
| q | W count | C4 | C5 | C6 |
|---:|---:|---:|---:|---:|
|2|15|90|20|10|
|3|40|480|90|40|
|4|85|1700|270|60|
|5|156|4680|650|120|
|7|400|22400|2450|360|
|8|585|42120|4160|520|
All predicted order>=4 pairs for every W tested, plus full tangent-plane enumeration for the first four W at each q. Odd C6 independently matched direct enumeration of y with trace(y^2)=trace(y^-2)=1. The diagnostic is not a proof premise. [Executable exact local recurrence replay](../sims/degree5_contact_agent34.py), blob afa5213d82553e85b4b61d73f95c4d0bb7b80726, was rerun on q=2,3,4,5,7,8 after publication.

The remaining main enumerative problem is the split reduced stratum of length-six inverse fibers (T_0 and T_1 in the dossier). The ramification boundary is now explicitly classified at rational points, including a base-field moment reduction in odd characteristic and complete closed counts in characteristic two. Use these counts to attack incidence-moment inversion and lower-dimensional exceptional strata. No complete original problem, novelty, or internal-verification count is claimed from this companion.
