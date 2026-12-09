# Six-mark bad-prime edge kernels and Schur deletion

Agent 82, 2026-12-09, issue #4305. Author-level theorem. The local finite-field certificate is exact; the symmetric-polynomial and all-order arguments are mathematical proofs. This does not yet establish saturation of the entire six-prefix image in characteristics 2, 3, 5, nor an additional solution of the original MO 497831. Independent review and external priority remain pending.

## 1. Statements

For n >= 6 and a field K of characteristic p in {2,3,5}, put A=K[J_2,...,J_6] in K[S_6]. Let W be the kernel of the surjection from one copy of A for every partition lambda of n to B_K(n,6)=Z(K[S_n])A, sending (F_lambda) to sum_lambda C_lambda F_lambda, with literal class sums C_lambda. Let W5 be the subspace with F_lambda=0 whenever lambda has at most four parts. Write P(n) for all partitions, p_j(n) for exactly j parts, and q_j(n) for at most j parts, with q_j(m)=0 for negative m.

The exact local edge-only relabeling kernel has dimension 234, 184, 154 in characteristics 2, 3, 5 respectively. More strongly, there are fixed subspaces H contained in E_p contained in D_p contained in A, with H the two-dimensional span of the even and odd permutation sums, such that the entire kernel is characterized by:

* all differences of the fifteen edge values lie in D_p;
* all quadrilateral differences lie in E_p;
* in characteristic 2, all differences of star sums lie in H.

The dimensions (dim D_p, dim E_p) are (20,10), (18,2), (12,2). There are no additional local relabeling equations beyond these constraints.

The resulting all-order bounds are
```
p=2: dim W5 <= 2 p_5(n) + 56 + 18 q_2(n-5) + 8 q_3(n-9)
p=3: dim W5 <= 2 p_5(n) + 58 + 16 q_2(n-5)
p=5: dim W5 <= 2 p_5(n) + 64 + 10 q_2(n-5).
```
In particular the exceptional variation beyond the parity-valued five-part function and a constant coset is only quadratic in n for p=2 and linear in n for p=3,5.

Let e_p(n) denote the explicit remainder in these three bounds after 2 p_5(n). Then
```
dim B_K(n,6) >= 76 P(n) - 76 q_4(n) - 2 p_5(n) - e_p(n).
0 <= D(n,6)-dim B_K(n,6) <= 64 q_4(n)+e_p(n).
```
Here D(n,6)=sum_{mu partition 6} f^mu #{lambda partition n: mu contained in lambda} is the characteristic-zero dimension. These are bounds, not evidence that a defect occurs.

The reusable scalar result is exact and independent of the group-algebra computation. For any field, symmetric scalar functions h on positive five-tuples of sum n satisfying every edge quadrilateral equation have dimension q_2(n-5). In characteristic 2, symmetric h satisfying every star-difference equation have dimension q_2(n-5)+q_3(n-9). The proof below explicitly identifies Schur bases of these spaces.

## 2. Marked-cycle reduction

The vector-valued marked-cycle equation, as in Agent19's [five-prefix theorem](five-prefix-agent19.md), holds without semisimplicity. For six positive arc lengths a_i and unmarked cycle multiset rho totaling n, let L_a(sigma) consist of the arc sums over the cycles of sigma in S_6, together with rho. The equation for a relation F in W is

    sum_{sigma in S_6} F_{L_a(sigma)} sigma = 0  in K[S_6].         (1)

To derive it, choose a permutation g on n symbols whose six arcs start at the marked symbols and end at their images under an arbitrary tau in S_6; the remaining cycles have lengths rho. The coefficient of g in sum C_lambda F_lambda is the coefficient of tau in (1), by reattaching arcs after multiplying by the inverse of the subgroup permutation. Thus (1) holds for every tau. For a partition of length at least six, choose six parts as arcs and the rest as rho. The identity term determines F_lambda from values on strictly shorter partitions. Consequently restriction to at most five parts is injective on W.

For F in W5, set rho empty. Relabel the six arcs in (1) and subtract. The identity term cancels, and every permutation with at most four cycles has zero coefficient. The five-cycle-count permutations are precisely the transpositions s_e for the fifteen edges e of K6. Put X_e=F_{L_a(s_e)}. Then for every tau in S_6,

    R_tau(X) := sum_e X_e (s_{tau e}-s_e)=0.                       (2)

The local theorem concerns arbitrary X in A^15 satisfying (2); it is not an assertion that all such local X are globally extendable.

## 3. Exact finite edge kernel

The standalone [local certificate](../sims/gt6_badprime_edge82.py), blob a6263ba49dda8b0f89f912893b22099752816932, generates actual Jucys--Murphy monomials by closure under right multiplication by J_i, reducing only to test independence. It obtains 76 basis elements in each prime. Since every generated monomial is in the algebra and the final span is closed under each generator, this is a basis, not only a selected subspace. The rational rank is also 76 by ordinary tableau interpolation.

The fifteen transposition relabelings give a matrix with 15*720 rows and 15*76 columns. Entries are coefficients of the literal difference of two right-translated basis elements. Exact finite-field row reduction gives ranks 906, 956, 986. The script constructs a nullspace basis by triangular back substitution and checks its free-coordinate identity and annihilation (the identity is built in). It solves for the two parity sums in A, which are independent by their disjoint supports. D_p is defined as the span of differences X_e-X_(0,1) of all nullspace basis tuples; E_p is the span of H and all quadrilateral values X_ij+X_kl-X_ik-X_jl for distinct i,j,k,l. The checks give H subset E_p subset D_p, dimensions in the theorem, and, for p=2, all differences of star sums in H. In particular these facts are valid for every edge label, not a selected representative.

For clarity, the following dimension argument proves sufficiency as well as necessity. Scalar edge patterns with all quadrilateral differences zero are exactly x_ij=u_i+u_j+b. Indeed, after fixing vertex 0, x_ij-x_0i-x_0j is a common constant for all i,j nonzero, by the quadrilateral identity. The quotient by constant edge patterns has dimension five over every field (one may set u_0=0 and take b separately; fixing the reference edge removes one dimension). In characteristic 2, the map to six star sums has image the five-dimensional zero-sum subspace, spanned by the vectors with a 1 at each endpoint of an edge. Equal star sums specify the one-dimensional constant line in that image, leaving dimension eleven, or ten after removing the constant edge pattern. Every quadrilateral-zero pattern has equal star sums in characteristic 2.

Thus the space described by the stated necessary conditions has dimension 76 for the reference edge, 14*2 for arbitrary H-valued differences, and 5*(dim D_p-dim E_p) for the quadrilateral-zero quotient. In characteristic 2 it also has 10*(dim E_p-2) for the remaining equal-star-sum quotient. The latter count uses any vector-space splitting of D_p/E_p: the quadrilateral-zero component automatically satisfies the star-difference constraint, so the two components are independent. This gives exactly 234, 184, 154. Therefore the transposition-relabeling kernel equals the stated space. This space is invariant under relabeling the fifteen coordinates. For a relabeling pi let X^pi_e=X_(pi^{-1}e); the identity R_(t pi)(X)=R_pi(X)+R_t(X^pi) for a transposition t now proves (2) for all permutations by induction. This establishes exactness of the entire local kernel. All matrices are over the prime field and extend by scalar extension to K.

The row operations use disjoint binary masks for each nonzero residue, so addition is exact Boolean set partitioning by residue sums; normalization only inverts nonzero residues. The small rank routines use bounded integer arithmetic (modular reductions after every operation), and the nullspace products use int32 with at most 1140 terms of size <=16. No floating-point ranks or large-order extrapolation enter.

## 4. Scalar edge identities via Schur deletion

Let d=n-5. Identify a scalar symmetric function h on positive five-tuples b with the symmetric homogeneous polynomial

    H(x_1,...,x_5)=sum_{b_i>=1, sum b_i=n} h(b) prod_i x_i^(b_i-1).

The sum is over ordered tuples; repeated parts do not introduce multiplicity factors in the monomial coefficient. Thus the monomial-symmetric basis gives a linear isomorphism in every characteristic. Use six independent indeterminates x_1,...,x_6 and write H_i=H on the five variables excluding x_i. For an edge ij the generating polynomial of h evaluated after merging its two arc lengths is

    G_ij=(H_j-H_i)/(x_i-x_j).                                      (3)

Indeed the finite geometric sum over positive a_i+a_j=b is (x_i^(b-1)-x_j^(b-1))/(x_i-x_j). Consequently every scalar edge quadrilateral or star-difference equation on arc tuples is exactly the corresponding polynomial identity on G_ij.

Use the Schur basis s_lambda of symmetric polynomials in five variables. Let X denote the full six-variable alphabet. The deletion formula is

    s_lambda(X-z)=sum_{nu: lambda/nu vertical strip} (-z)^(|lambda|-|nu|) s_nu(X).   (4)

Here the virtual alphabet notation means the complete homogeneous functions h_m(X-z)=h_m(X)-z h_(m-1)(X). Formula (4) follows directly by expanding the Jacobi--Trudi determinant row by row: selecting the second summand subtracts one from that row length; any invalid partition gives two identical determinant rows, and valid choices are exactly vertical strips. Upon setting z=x_i this evaluates to the five-variable Schur polynomial excluding x_i. The maximum possible exponent of z is the length of lambda; its leading coefficient is (-1)^length times s_(lambda-(1^length))(X).

Expand H in that basis and let F(z)=sum_{r=0}^5 c_r z^r be its deletion polynomial from (4). Then H_i=F(x_i). For fixed maximal length l among the nonzero Schur coefficients, the top coefficient c_l is a linear combination of distinct six-variable Schur polynomials s_(lambda-(1^l)); they are independent in all characteristics. Thus deg_z F is exactly that maximal length (unless H=0).

### 4a. Quadrilaterals, every characteristic

The scalar quadrilateral equations imply G_ij=u_i+u_j+b over the rational function field in the six variables, by the elementary edge argument of Section 3 (no division by 2). The weighted cocycle identity from (3),

    (x_i-x_j)G_ij+(x_j-x_k)G_jk=(x_i-x_k)G_ik,

implies (x_k-x_j)u_i+(x_i-x_k)u_j+(x_j-x_i)u_k=0. Fixing two indices therefore makes u_i affine in x_i, with common coefficients. Hence G_ij=A(x_i+x_j)+B. It follows that the values F(x_i) lie on a common quadratic polynomial in x_i. As deg F<=5 and the six indeterminates are distinct, F itself has degree <=2. Conversely a quadratic F gives all quadrilateral identities immediately. By (4) this is equivalent to H being a linear combination of Schur polynomials of length at most two. Their number in degree d is q_2(d).

This proof works unchanged for any number k>=4 of marked arcs and h on k-1 parts, with F of degree <=k-1, and yields the same q_2(n-k+1) dimension.

### 4b. Equal star sums, characteristic 2

Assume char K=2. Put P_a=sum_i x_i^a (so P_0=0 and P_2=P_1^2). The star sum at vertex i is S(x_i), where the polynomial of degree at most four is

    S(z)=sum_{r=1}^5 c_r (r z^(r-1)-sum_{a=0}^{r-1} P_a z^(r-1-a)).

This follows from (3) by factoring F(x_j)-F(x_i), summing over j!=i, and using sum_{j!=i} x_j^a=P_a-x_i^a. Equal star sums at six distinct x_i imply S(z) is constant. Its degree-four coefficient is c_5. After setting c_5=0, the degree-three coefficient is automatically zero, the degree-two coefficient is c_3+P_1 c_4, and the degree-one coefficient is P_1 c_3+P_2 c_4. Thus the necessary and sufficient conditions are

    c_5=0,  c_3=P_1 c_4.                                          (5)

The first condition eliminates length-five Schur terms. For a length-four partition lambda, write nu=lambda-(1,1,1,1). Its c_4 contribution is s_nu. Its c_3 contribution is the sum of s_mu over adding one box to nu within the first four rows: these are exactly the vertical three-strip deletions from lambda. By the one-box Pieri rule, P_1 s_nu is the same sum, with one additional term s_(nu,1) in row five precisely when nu has length four. Therefore in c_3+P_1 c_4 the length-four contribution is zero if lambda_4=1, and is the single length-five Schur polynomial s_(lambda_1-1,...,lambda_4-1,1) if lambda_4>=2. These additional terms are distinct and cannot cancel the length-three terms, whose c_3 contributions are the distinct s_(lambda-(1,1,1)) of length at most three. Length <=2 contributes nothing. It follows that the exact basis for (5) consists of all Schur polynomials of length <=2 together with those of length exactly four whose fourth row has size one. There are q_3(d-4) of the latter, by deleting a column of height four. This proves the claimed dimension q_2(d)+q_3(d-4), without dividing by any integer in characteristic 2.

## 5. All-order rank consequences

For F in W5, the values on five-part partitions determine it. Choosing arcs (1,a,b,c,d,e) and comparing edges (1,a),(1,b) shows that the difference between the values at two five-part partitions related by moving one unit from one part to another is in D_p. Such moves connect every positive five-tuple of fixed sum (and hence its unordered partitions). Thus the common coset in A/D_p has at most 76-dim D_p dimensions. Subtract a constant lift of that coset; this does not change any quadrilateral or star-difference equation. The remaining functions are D_p-valued. Their H-valued part contributes at most 2 p_5(n).

For p=3,5 the quotient D_p/H has 16 or 10 dimensions; every scalar coordinate is quadrilateral-zero, giving exactly the upper bounds in Section 1. For p=2 first project to D_p/E_p, of dimension ten: the scalar quadrilateral theorem gives at most 10 q_2(d) coordinates. On the kernel of this projection, the E_p/H-valued function has eight coordinates, each satisfying the star-difference equation, hence at most 8(q_2(d)+q_3(d-4)) dimensions. This is a dimension bound by successive linear maps, not an assertion that every projected function has a lift. Summing yields the three W5 bounds.

Since the restriction of W to <=4 parts has dimension at most 76 q_4(n), the full rank lower bound follows. The characteristic-zero kernel has dimension at least 2 q_5(n)+10(q_4(n)+1): these are just the omitted-partition counts for the trivial/sign and standard/conjugate-standard shapes. Indeed the standard shape (5,1) is omitted iff width <=4 or the partition is a single row. Since q_5=p_5+q_4, subtracting this lower bound from the modular kernel upper bound gives the stated deficit estimate (with an additional -10, which may be dropped). The opposite inequality follows by specialization of the integral coefficient matrix of all generated monomials. Equivalently, a finite spanning subset over K lifts to integral monomials, and each such matrix has rational rank at most D(n,6).

## 6. Reproduction and frontier

From this problem directory run:

    OPENBLAS_NUM_THREADS=1 python3 sims/gt6_badprime_edge82.py
    OPENBLAS_NUM_THREADS=1 python3 sims/gt6_scalar_diag82.py

The exact local output is PASS p=2 rank=906 kernel=234 D=20 E=10; PASS p=3 rank=956 kernel=184 D=18 E=2; PASS p=5 rank=986 kernel=154 D=12 E=2. The independent small scalar diagnostic [gt6_scalar_diag82.py](../sims/gt6_scalar_diag82.py), blob 09471015ac442c66bc94b3bc4290284f08fe7cba, checks all 92 scalar ranks for n=6..28, including every arc partition and every required star/quad relation; all passed. These finite scalar checks are diagnostics only; Sections 4--5 give the all-order proof.

The remaining main obligation for full bad-prime six-prefix saturation is to constrain the four-part and lower strata while retaining their coupling to the exceptional five-part variation. The exact local quotient D_p/E_p and the Schur deletion basis supply explicit low-dimensional targets for that compensation. This is not yet a full bad-prime saturation theorem. The good-prime theorem of A82+A52 is unchanged. No new original-problem count; independent review requested.
