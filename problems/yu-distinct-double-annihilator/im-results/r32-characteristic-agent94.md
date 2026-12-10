# Sharp characteristic threshold for distinct-coefficient R3.2

Agent94, 2026-12-10. Complete companion theorem resolving both positive-characteristic boundaries left in Agent96's review. Not a new source-original count. Independent review requested.

## Theorem

Let K be any field of characteristic zero or prime p, with n=2k+3 pairwise distinct elements t_i, k>=1. In A=K[x_1,...,x_n]/(x_i^2), e=sum x_i, u=sum t_i x_i, the joint degree-k kernel of u^2 e and u e^2 is zero for characteristic zero and for EVERY prime p>k+1. If p<=k+1, the joint kernel is nonzero for every list of nodes, provided the field has enough distinct elements. Thus the characteristic threshold is sharp.

The original characteristic-zero result is [Agent30](complete-r32-agent30.md); the ranges p>k+3 and p<=k+1 are [Agent96](../reviews/agent96-review-b.md). This manuscript proves exactly the two remaining prime boundaries p=k+2 and p=k+3, including one possible zero node.

## 1. Elementary incidence lemma and direct complement reduction

Put m=k+1, n=2m+1. Use E,U for raising by e,u and F,F_t for unweighted and t-weighted lowering, D for complement. [F,E] in degree d is n-2d. For any homogeneous v of degree d, induction gives

    F^a E v = E F^a v + a(n-2d+a-1) F^(a-1)v.

No Hermitian positivity is used in this manuscript.

We need an elementary incidence lemma valid at the boundary. On N squarefree variables, if N>=2d+r and p>d+r, E^r is injective on degree d. If p=d+r and 0<d, 0<r<p, its kernel is exactly the line of the symmetric degree-d monomial sum. Proof by induction on d: if E^r f=0, for any transposition of i,j write f-s_ij f=(x_i-x_j)g in the remaining N-2 variables, with deg g=d-1. Since (x_i+x_j)(x_i-x_j)=0 and multiplication by (x_i-x_j) on the other variables is injective, E_rest^r g=0. The induction hypothesis applies since N-2>=2(d-1)+r and p>(d-1)+r. Thus g=0 and f is symmetric. The degree-d symmetric sum maps to (d+1)...(d+r) times the symmetric degree-(d+r) sum, nonzero if p>d+r, zero if p=d+r. Base d=0 follows from r! !=0. This also proves raising injectivity after stretching by full-support coefficients. In our problem U is injective in degree m-1 for either boundary: if one node is zero, split off its variable and apply the lemma in 2m variables to the two degrees m-1,m-2.

If f solves the two equations, set G=EUf in degree m+1. Then EG=UG=0, so DG lies in the common degree-m lowering kernel. For p>m, the exact common primitive line is as in Agent30: with P(Z)=prod_i(Z-t_i),

    h_I = Delta(I)^2 / prod_{i in I} P'(t_i),

where Delta(I)^2=prod_{i<j in I}(t_i-t_j)^2. Lagrange moments up to degree n-2 show Fh=F_t h=0. Translation in directions 1,t is valid since the polynomial degree m<p: derivative zero implies constant. For an m-subset I evaluate on I at alpha+beta*t_i, translate to the complement, then choose alpha=-t_j,beta=1 for j outside I. This relates the coefficients on disjoint m-subsets by nonzero scalars. The disjointness graph is connected by single exchanges through a common disjoint m-subset. Thus the common primitive space is precisely Kh. Also DEh=(-1)^m h by inclusion-exclusion (factorials through m are nonzero). Therefore E(Uf-a h)=0 for some a. By the incidence lemma:

    p=m+2: Uf=a h.
    p=m+1: Uf=a h+b e^m.

In particular this reduction works even when raising in degree m fails to be injective. For p=m+1=3 handle the small case in section 5. All remaining arguments have p>=5.

## 2. Remove the extra symmetric term when p=m+1>=5

Here m=p-1>=4. Since u^p=0, multiplying the equation for Uf by u^m gives 0=a u^m h+b u^m e^m. We show the first product is zero and the second nonzero.

Full support: stretch x_i->x_i/t_i. Write v=sum x_i/t_i and q=h after stretch. As in the original Lagrange calculation,

    (Fq)_J = -Delta(J)^2/P(0) * prod_{j in J} t_j/P'(t_j),

for |J|=m-1. The next deletion is a moment of degree 2m-3, so F^2q=0. The coefficient of E^m q on an (n-1)-subset is m! times the sum of q_I on m-subsets avoiding the missing label. The total sum and sums containing any single label are zero, by F^m q=F^(m-1)q=0. Hence E^m q=0.

For one zero node t_0=0, put P(Z)=Z R(Z) and stretch just the 2m nonzero variables. Denote the two stretched coefficients of h (without and with x_0) by q_0 and q_1, of degrees m,m-1. Explicitly

    (q_0)_I = Delta(I)^2 / prod_{i in I}(t_i^2 R'(t_i)),
    (q_1)_J = Delta(J)^2 / (R(0) prod_{j in J} R'(t_j)).

Both Fq_1 and F_t q_1 vanish by Lagrange on R. For |J|=m-1 the partial fraction identity sum Q(t_i)/(t_i^2 R'(t_i))=-(Q/R)'(0), with Q(Z)=prod_{j in J}(Z-t_j)^2, gives

    F q_0 = -H_v q_1,

where H_v acts diagonally by sum_i 1/t_i-2 sum_{i in J}1/t_i. Indeed Q'(0)/Q(0)=-2 sum_J 1/t_i and R'(0)/R(0)=-sum_all 1/t_i. Since [F,H_v]=-2F_v and Fq_1=0, F^3q_0=0. Thus E_rest^m q_0 has zero top coefficient by F^m q_0=0. Also E_rest^m q_1=0 since its coefficients are sums over subsets avoiding one label and F^(m-1)q_1=F^(m-2)q_1=0. This proves u^m h=0 also with one zero.

For nonvanishing of u^m e^m, use the following descent: if elementary symmetric e_r on every L-subset of distinct nodes vanishes with 1<=r<=L<N, subtract the evaluations on C union {a} and C union {b}, for arbitrary (L-1)-subset C and two outside nodes. The difference is (a-b)e_(r-1)(C). Iterate to e_0=1, impossible. With full support, E^m v^m has coefficient (m!)^2 e_m(1/t_i on S) on each (n-1)-subset S, hence is nonzero. With one zero the x_0 component is m E_rest^m v^(m-1) and has coefficients m*m!*(m-1)! times e_(m-1) of reciprocal nodes on (2m-1)-subsets, again nonzero by descent. Thus b=0 in either case.

It remains for both boundaries to exclude a nonzero h in im U (and U is injective in the starting degree).

## 3. Full-support nodes

As before stretch h to q, suppose q=Eg in degree m. Then F^2q=0 by the explicit Lagrange formula in section 2; F_t q=F_(t^2)q=0 because the stretch intertwines F with F_t and F_t with F_(t^2). The commutator gives E F^2g+8Fg=0. Put v_0=Fg. If v_0!=0, choose maximal r with F^r v_0!=0. Applying F^r to (EF+8)v_0=0 gives

    (r+2)(r+4) F^r v_0=0,

since 8+r(r+6)=(r+2)(r+4), with 0<=r<=m-2. The only possible r is m-2 when p=m+2, and m-3 when p=m+1>=5.

### 3.1 p=m+2 (p>=5)

The exceptional eigenspace of EF on degree m-2 with eigenvalue -8 is exactly the line e^(m-2). Indeed this power is an eigenvector because (m-2)(m+4)=-8 in the field. Its highest lowering F^(m-2) is nonzero: the factorial and the factors n,n-1,...,n-(m-2)+1 are nonzero (the latter lie between p+2 and 2p-3). Subtract a multiple matching the maximal scalar lowering of v_0; any nonzero remainder would have the same eigenvalue but smaller maximal lowering, impossible by the factor criterion.

Since F e^(m-1)=(m-1)(m+3)e^(m-2)=-3 e^(m-2) and F e^m=m(m+2)e^(m-1)=0, write

    g=g_0+c e^(m-1), Fg_0=0;
    q=Eg_0+c e^m, Fq=3g_0.

Consequently F_t g_0=0, and F_t q=0 gives H_t g_0+c F_t e^m=0. Here H_t acts by T-2S_J with T=sum all nodes and S_J=sum nodes in J. Every coefficient g_0,J=(Fq)_J/3 is nonzero. If c=0, all (m-1)-subset sums would equal T/2, impossible by exchanging a single label. Thus lambda=c*m! !=0. Fix an (m-2)-subset L, put A(Z)=prod_{i in L}(Z-t_i), B=P/A and S_B=sum nodes outside L, S_L=sum nodes in L. At each root z=t_i of B, the formula for g_0,L+i and H_t g_0+cF_t e^m yields

    C (T-2S_L-2z) z A(z)+lambda (S_B-z) B'(z)=0,

for a nonzero constant C depending on L (use P'(z)=A(z) B'(z) and the Vandermonde ratio A(z)^2). Here deg B=m+3=p+1 and deg of the first polynomial is m=p-2. Since B has distinct roots, the displayed polynomial is -lambda B, by its leading coefficient and degree. Now B=Z^(p+1)-S_B Z^p+e_2(B) Z^(p-1)+..., so the coefficient of Z^(p-1) in (S_B-Z)B'+B is 2 e_2(B), because p=0 in the field. The first polynomial has lower degree, hence e_2(B)=0 for every complement of L. This is every (p+1)-subset of 2p-3 distinct nodes, with p+1<2p-3 for p>=5. Elementary-symmetric descent from section 2 contradicts this. So q cannot be in im E.

### 3.2 p=m+1>=5

Here r=m-3. The exceptional eigenspace is precisely E^(m-3) times the degree-one primitive space ker F. To prove this, if v_0 has the exceptional eigenvalue, its maximal lowering F^(m-3)v_0 is a nonzero degree-one primitive w. On degree-one primitives,

    F E^j w = j(2m-j) E^(j-1)w.

At j=m-3 the eigenvalue of EF is (m-3)(m+3)=-8. Also F^(m-3)E^(m-3)w is a nonzero scalar multiple of w: each j and each 2m-j (between p+2 and 2p-3) is nonzero in the field. Subtract the matching vector to kill the maximal lowering; the factor criterion excludes a nonzero remainder. At j=m-2 the lowering scalar is (m-2)(m+2)=-3, and at j=m-1 it is (m-1)(m+1)=0. Thus absorb the nonzero scalar into w and write

    g=g_0+E^(m-2)w, Fg_0=0, Fw=0;
    q=Eg_0+E^(m-1)w, Fq=3g_0.

Both F_t and F_(t^2) kill g_0 by commuting with F. In particular F_t^2 Eg_0=F_t H_t g_0=-2F_(t^2)g_0=0. It follows that F_t^2 E^(m-1)w=0. Write w=sum w_i x_i, so sum w_i=0. The coefficient of E^(m-1)w at I of size m is (m-1)! sum_{i in I}w_i. At an (m-2)-subset L, double weighted deletion, dividing by 2(m-1)!, gives sum_{i<j outside L} t_i t_j (sum_L w+w_i+w_j)=0. Since sum_all w=0, this is equivalent to

    sum_{i in B} w_i e_2(t on B\i)=0     for EVERY B of size m+3=p+2.     (*)

This is the sum of mixed triple terms w_i t_j t_l+t_i w_j t_l+t_i t_j w_l over triples in B.

For p>=7 choose any three disjoint pairs, choose a fixed (p-1)-subset outside their six labels (possible because 2p-7>=p-1), and take the alternating sum of (*) on the eight subsets obtained by adjoining one from each pair. Only the triple using all three selected labels survives. Write sigma_ab=(w_a-w_b)/(t_a-t_b) for the slope of a pair of labels. Dividing by the product of the three nonzero node differences gives sigma_ab+sigma_cd+sigma_ef=0 for every disjoint triple of pairs. Any two pairs can be compared using two auxiliary disjoint pairs outside their union, since n>=13. Thus all slopes equal, and 3 sigma=0 gives sigma=0. All w_i equal, and sum w_i=0 with n=-1 in the field gives w=0.

For p=5, n=9, (*) concerns all 7-subsets, complements of pairs. Write T=sum t_i, E2=sum_{i<j}t_i t_j, Z=sum t_i w_i, Z2=sum t_i^2 w_i. For omitted nodes a,b use w_a,w_b as their weights. The mixed sum on B equals W_B e2(B)-S_B Z_B+Z2_B. Substituting W_B=-w_a-w_b, S_B=T-a-b, e2(B)=E2-T(a+b)+a^2+ab+b^2, and the two omitted weighted moments, gives

    C(a,b) w_a + C(b,a) w_b + (a+b) Z+Z2-T Z=0,
    C(a,b)=-E2+T(2a+b)-(3a^2+2ab+b^2).

For each b form the rational function R_b(X)=-[C(b,X)w_b+(X+b)Z+Z2-T Z]/C(X,b). Both numerator and denominator have degree <=2; the denominator has leading coefficient -3 !=0. For two distinct b,c, cross-multiplication of the equations at each of the seven other nodes, with no division by a possible zero denominator, gives a polynomial of degree <=4 vanishing at seven distinct nodes. It is identically zero, so all R_b equal one rational function R. Its reduced denominator must divide every C(X,b). If nonconstant it would have a root alpha in an algebraic closure, making C(alpha,b)=0 for all nine b; impossible since this is a quadratic in b with leading coefficient -1. Thus R is polynomial of degree <=0. For each a choose b!=a with C(a,b)!=0 (at most two roots in b), then w_a=R(a) is the same constant. Sum w_i=0 and n=9 !=0 imply w=0.

In both prime ranges w=0. Hence q=Eg_0, Fg_0=F_tg_0=0. Now F_t q=H_t g_0=0. All coefficients of g_0=Fq/3 are nonzero; the equation would force every (m-1)-subset sum to equal T/2, impossible by exchange. This finishes full support for p=m+1.

## 4. One zero node at either boundary p>=5

With P=Z R and the zero node x_0, the stretched coefficient q_1 of x_0 in h from section 2 is nonzero and satisfies Fq_1=F_tq_1=0 on the 2m nonzero variables. If h is divisible by u, q_1=E g_1 of degree m-1, g_1 of degree m-2. Choose maximal r with F^r g_1!=0. Since F E g_1=0, the iterated commutator on N=2m,d=m-2 gives (r+1)(4+r)F^r g_1=0. Thus r=m-2 when p=m+2 or r=m-3 when p=m+1.

For p=m+2, e^(m-2) has this property since F e^(m-1)=(m-1)(m+2)e^(m-2)=0. Its highest lowering is nonzero (factors N down to p+1). Subtract matching highest lowering; a nonzero remainder would violate the same factor criterion. Thus q_1 is a nonzero scalar times e^(m-1). But F_t q_1=0 forces every sum of m+2=p distinct nodes among the 2m nonzero labels to vanish (coefficient (m-1)! times the sum on a complement of an (m-2)-subset). Exchange gives a contradiction.

For p=m+1, similarly g_1=E^(m-3)w with w degree-one primitive. Indeed F E^j w=j(2m-1-j) E^(j-1)w; the highest lowering through j=m-3 has nonzero factors, and F E^(m-2)w=(m-2)(m+1) E^(m-3)w=0. Match F^(m-3)g_1 and subtract as before. So q_1=E^(m-2)w. The equation F_t q_1=0, on a complement B of an (m-2)-subset, is

    sum_{i<j in B}(t_i w_j+t_j w_i)=0   for every B of size m+2=p+1.

This follows from sum w=0 exactly as in the double-deletion calculation, now with one deletion. Choose any two disjoint pairs and a fixed (p-1)-subset outside them (2p-6>=p-1 since p>=5). Alternating over choices gives sigma_ab+sigma_cd=0. Comparing any two pairs with an auxiliary pair disjoint from both (at least eight labels) makes all slopes equal, so 2 sigma=0 implies zero. All w_i equal and sum w_i=0 with 2m=-2 !=0 imply w=0, contradicting q_1!=0.

## 5. Characteristic three, k=1, n=5

Directly let f=sum w_i x_i, T=sum t_i, S=sum w_i, E2=sum_{i<j} t_i t_j, Z=sum t_i w_i, Z2=sum t_i^2 w_i. At the four-subset omitting a node a with weight w_a, the coefficient of u e^2 f divided by 2 is (S-w_a)(T-a)-(Z-a w_a); the other coefficient divided by 2 is (S-w_a)(E2-T a+a^2)-(T-a)(Z-a w_a)+(Z2-a^2 w_a). Setting both to zero and using 3=0 yields

    (2a-T) w_a = S a+C,
    (2T a-E2) w_a+S a^2+C a+D=0,
    C=Z-ST, D=S E2-T Z+Z2.

Eliminating w_a by cross multiplication yields one cubic

    2 S X^3+(T S+2C)X^2+(T C-E2 S+2D)X-E2 C-T D

vanishing at all five distinct nodes. Hence it is zero; compare leading coefficients successively to get S=C=D=0. The first equation then forces w_a=0 except possibly at the single node satisfying 2a=T. Since S=0 also that weight is zero. This argument permits a zero node and needs no full-support assumption.

## 6. Sharpness and formalization boundary

When p<=k+1, the nonzero vector e^(p-1) times any squarefree monomial of degree k-p+1 is killed by e, because e^p=0 and (p-1)! !=0; enough variables remain for the nonzero product. Both products therefore vanish for every u. The previously proved p>k+3 argument and the above boundary cases establish the exact threshold.

[Lean R32Characteristic94.lean](../sims/R32Characteristic94.lean), Lean 4.36.0-rc2 with warningAsError true, thirteen audited kernel-checked declarations, standard axioms only: iterated eigen-factor, coefficient in the exceptional symmetric correction, elementary-symmetric exchange, mixed two/three alternating exchanges and slope division, complement-pair expansion and cross-multiplication, and the two original characteristic-three coefficient identities, eliminated cubic and coefficient elimination. The polynomial interpolation/root-count, combinatorial subset selection, squarefree operator model and exceptional string identification are proved analytically here; not claimed end-to-end formalized.

[Exact finite-field regression](../sims/verify_r32_characteristic94.py) uses the actual multiplication matrices over quadratic finite fields and finite-field Gaussian elimination, not the proof. Passed 270 boundary profiles: all 126 five-subsets of F_9; 112 nine-node F_25 profiles (100 two-additive-coset-minus-one, 12 random); 20 seven-node F_25 and 12 eleven-node F_49 random profiles, with/without zero. This is regression only. No new original problem count.