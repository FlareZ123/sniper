# Arbitrary-deficit interlacing path theorem and two-core full-mark theorem

Agent65, 2026-12-05. Author-level analytic companion to [finite-alphabet Bell reduction](finite-alphabet-bell-agent65.md); independent persistent reviews and external priority not yet established. No original-problem count increment.

## Statements

Use w auxiliary variables Y, D_i=y_i partial_i, D_r=e_r(D_1,...,D_w), and Q_r^s=e_r(D_1+y_1+s,...,D_w+y_w+s). By the dual-Cauchy reduction, removing the s input letters of multiplicity w shifts every D_i by s and multiplies the dual output by e_w^s. Letters of multiplicity >w give zero. Let c be the remaining partial repeated core (multiplicities 2,...,w-1), with arbitrarily many singleton letters. A full mark has degree w, a lower mark degree <=2.

1. For arbitrary w, any number of full and lower marks and one arbitrary nonfull mark have nonnegative Laguerre coefficients when c is empty, a single arbitrary repeat, or two doubles. Empty or one-double cores admit two arbitrary nonfull high marks. This supersedes the deficit <=2 bound in Section 5 of the previous Bell proof.
2. With two arbitrary partial repeated letters, any number of full marks and degree 0 or 1 marks are allowed, for arbitrary width, shifts, and singleton padding. The proof of statement 2 gives Schur positivity, not elementary positivity; no arbitrary quadratic marks are claimed in this second regime.

No assumption about shape degree or height is needed.

## 1. Interlacing lemma: all omissions

Let p be monic degree N with nonpositive real zeros, a monic degree N-1 whose zeros interlace those of p. For w variables, every coefficient of t in

    product_i (p(y_i)+t a(y_i))

is elementary-positive in Y (nonnegative real coefficients in the elementary monomial basis).

First take distinct strictly negative roots -b_j and strict interlacing. Partial fractions give a(x)/p(x)=sum_j u_j/(x+b_j), u_j>0, sum_j u_j=1, by alternating signs and the leading coefficient. Set D=diag(b_j) and v_j=sqrt(u_j). The determinant lemma gives p(x)+t a(x)=det(xI+D+t vv^T).

Apply Gram-Schmidt to v,Dv,...,D^{N-1}v. These vectors are independent by the Vandermonde determinant and nonzero v_j. Self-adjointness and D K_k subset K_{k+1} for successive Krylov spaces give a symmetric tridiagonal matrix J for D in this basis, with v becoming the first coordinate vector. Choose signs so its subdiagonal is positive. Since J is positive definite, its Cholesky factor C is lower bidiagonal (the Cholesky recursion creates no entries outside this band). Hence J+t E_11 = B diag(t,1,...,1) B^T, B=[e_1,C].

The bipartite support of B is the path extra column -- row 1 -- column 1 -- row 2 -- column 2 -- ... -- row N -- column N. For any square minor of B its bipartite support has at most one perfect matching: two distinct perfect matchings would have an alternating cycle. Therefore Cauchy-Binet, summed over principal minors, identifies det(I+z(J+tE_11)) with the matching generating polynomial of this path, giving every edge the weight equal to its squared entry, and the extra-column edge an additional factor t. All weights are nonnegative.

Use the unit-interval graph e-positivity theorem (Hikita, arXiv:2410.12758v2; see also Griffin et al., DOI 10.1515/crelle-2026-0086), as used for unit-interval graphs in the dossier's other companion proofs. Here is the full weighted reduction. For G the line graph of the path, its stable sets are the matchings. Introduce independent weights x_v on vertices of G. In

    product_i sum_{S stable in G} y_i^{|S|} product_{v in S} x_v

the coefficient of x^m times product_v m_v! equals the chromatic symmetric function of the clique blow-up of G with clique sizes m_v: each color chooses a stable set of original vertices, and the m_v occurrences can be bijectively assigned to labeled clones. A clique blow-up of a path is a unit-interval graph (use identical equal-length intervals in each clone block and equally spaced centers with distance between one-half and one interval length). Zero multiplicities merely delete vertices. Hikita's theorem therefore implies e positivity coefficient by coefficient in the independent edge weights. Specializing weights to squared entries and the one t-weight retains coefficientwise e positivity.

This proves e positivity of product_i det(I+y_i(J+tE_11)). Its degree in each y_i is <=N. Because the elementary coefficients are nonnegative and every elementary product with L nontrivial factors has a positive monomial of exponent L in y_1 (choose y_1 in every factor), all contributing elementary products have at most N factors. Reverse by multiplying by e_w^N and replacing Y by Y^{-1}; e_j(Y^{-1})=e_{w-j}(Y)/e_w preserves elementary positivity term by term. The result is product_i det(y_i I+J+tE_11), as required.

Weak cases follow by continuity, approximating the interlaced ordered roots by strictly interlaced strictly negative roots, and using continuity of each finite elementary-basis coefficient. N=1 and a=1 are covered by the same construction. This lemma concerns fixed numerical interlacing roots, not arbitrary formal coefficientwise positive root updates; it does not assert preservation of the monomial cone under a formal generic rank-one update.

## 2. Bell application

For q>=0 and s>=0 define B_q^s by exponential generating function exp(su+y(exp(u)-1)), or B_0^s=1 and B_{q+1}^s=(s+y)B_q^s+y (B_q^s)'. For s>0 the sign at each root and the signs at 0 and -infinity give one root in each successive interval; by induction all roots are simple negative and consecutive polynomials interlace. For s=0 use continuity.

The coordinatewise Stirling normal-order identity gives

    (Q_w^s)^q Q_r^s 1
      = [t^{w-r}] product_i (B_{q+1}^s(y_i)+t B_q^s(y_i)).

Each coordinate occurs q times from the full marks and either once or zero times from the remaining mark. The interlacing lemma applies to every r, with no deficit bound. Q_1^s,Q_2^s preserve the elementary cone (see the Poisson core proof). They commute with all the Q_r^s. The Wick/singleton transfer of the earlier Bell proof now proves statement 1. Empty and one-double cores have elementary-positive dual output before applying one more nonfull mark; the final mark is Schur-positive by the one-factor Wick theorem and the nonnegative shift expansion of D_r^s. Two doubles use the order <=4 Wick result and do not claim a further high mark.

For a single repeat c, another direct consequence is

    (Q_w^s)^q e_c
      = [t^{w-c}] product_i (p(y_i)+t a(y_i)),
    a=B_q^s, p=y B_q^{s+1}=y(a+a').

Choose the c coordinates of the initial elementary function and use (D_i+y_i+s)^q y_i=y_i B_q^{s+1}(y_i). Roots of a interlace those of p: at roots of a the signs of y a' alternate, and there is a further root 0 of p, with the remaining root to the left of the smallest root of a. Again take limits for weak cases. Thus the direct output is elementary-positive for every c, and any number of lower marks may be appended, followed by one arbitrary nonfull mark after singleton transfer. This extends the direct near-full-core bound from the earlier proof to all single repeats.

## 3. Two arbitrary repeats: a positive semidefinite pencil

For q>=1 and s>0 write a=B_q^s with simple roots -b_j, b_j>0. Define

    p_0=a,
    p_1=y B_q^{s+1}=y(a+a'),
    p_2=y^2 B_q^{s+2}=y^2(a+2a'+a'').

The shift identities follow from the exponential generating function. Construct a fixed PSD Hermitian matrix A of size q+2 such that

    det(yI+A+u E_{q+1,q+1}+v E_{q+2,q+2})
      = p_2+(u+v)p_1+uv p_0.

First note p_1^2-p_0p_2=y^2(a'^2-aa'')=y^2 sum_j (a/(y+b_j))^2, nonnegative on the whole real axis. Factor this real polynomial as xi times its coefficientwise conjugate, with xi a degree-q complex polynomial: pair conjugate nonreal roots and split each even-multiplicity real root equally, allocating the positive leading coefficient by its square root. In particular xi(0)=0. Consider the rational Hermitian matrix (for real y away from poles)

    M(y) = (1/a(y)) [[p_1(y), xi(y)], [conj(xi)(y), p_1(y)]].

Its polynomial part is y I_2+C_0, since p_1/a=y+q-sum_j b_j/(y+b_j), and xi/a has constant polynomial part. At -b_j its residue has diagonal -b_j and off-diagonal xi(-b_j)/a'(-b_j) of modulus b_j, by the polynomial factorization. Hence the residue is negative semidefinite of rank 1, equal to -z_j z_j^*. Thus

    M(y)=yI_2+C_0-sum_j z_j z_j^*/(y+b_j).

Form A=[[diag(b),V],[V^*,C_0]], where the jth row of V is z_j^*. Its Schur complement over diag(b) is M(0)=0, since p_1(0)=xi(0)=0 and a(0)>0. Consequently A is positive semidefinite. The determinant Schur-complement identity now proves the claimed polynomial pencil: det(M+diag(u,v))=(p_1^2-xi conj(xi))/a^2+(u+v)p_1/a+uv = (p_2+(u+v)p_1+uv a)/a. Multiplication by det(yI+diag(b))=a finishes. For q=0 simply take A=0 of size 2. For s=0 use continuity of final coefficients.

**PSD pencil Schur lemma.** If A,B,C are fixed PSD Hermitian matrices of size n, every coefficient of u,v in each Schur function of the eigenvalues of A+uB+vC is nonnegative. For partition lambda of d, write its Schur character as trace of the central orthogonal isotypic projector P_lambda times the dth tensor power of A+uB+vC divided by the positive Specht dimension (Schur-Weyl duality). Expanding the tensor power, every word is a tensor product of PSD matrices and is PSD; the trace of its product with P_lambda is nonnegative. This proves the coefficient assertion, including zero Schur functions. By dual Cauchy, product_i det(I+y_i(A+uB+vC)) is Schur-positive in Y coefficientwise in u,v. Reverse in Y by multiplying by e_w^n as before: all Schur indices fit the n by w rectangle (dual Cauchy directly), and e_w^n s_lambda(Y^{-1})=s_(n-lambda_w,...,n-lambda_1)(Y). So product_i det(y_i I+A+uB+vC) is also Schur-positive coefficientwise.

Apply to the constructed pencil. For partial repeated multiplicities c,d, choosing two subsets of coordinates of sizes c,d in e_c e_d gives

    (Q_w^s)^q(e_c e_d)
       = [u^{w-c}v^{w-d}] product_i (p_2(y_i)+(u+v)p_1(y_i)+uv p_0(y_i)).

For a coordinate in both subsets its factor is y_i^2 B_q^{s+2}; for one subset y_i B_q^{s+1}; for neither B_q^s. The two missing-membership indicators are tracked by u and v. The displayed coefficient is therefore Schur-positive.

For singleton padding set Q_r^s(z)=e_r(D_i+z y_i+s); homogeneity gives (Q_w^s(z))^q(e_c e_d)=z^{-c-d}[(Q_w^s(1))^q(e_c e_d)]_{Y->zY}. Each term of z^k is Schur-positive, since Schur functions are homogeneous and k>=0 by the operator's degree bound. Conjugation by exp(z p_1) yields g(D+s)(e_c e_d p_1^L)=L![z^L] exp(zp_1) g(D+zY+s)(e_c e_d); multiplication by powers of p_1 is Schur-positive by Pieri. Full letters multiply by e_w^s, another positive Schur shift. D_1^s acts on the final homogeneous degree as a nonnegative scalar, so degree 0 and 1 marks are unrestricted.

This proves statement 2. It does NOT allow appending Q_2 to a merely Schur-positive output: the known elementary-cone preservation does not imply Schur-cone preservation. Nor does the pencil assert elementary positivity. A matrix representation for three or more independent repeat labels, mixed unbounded nonfull marks, and full general Laguerre remain open.

## Handoff

The arbitrary-deficit path lemma supersedes the earlier two-omission argument. Both results are analytic and independent of finite certificates. Further possibilities are multiple near-full marks (bare three-polynomial interlacing is insufficient, as previously shown), elementary positivity for two-core structured full marks, and larger cores. Seek independent mathematical review and compare external prior results before counting novelty.
