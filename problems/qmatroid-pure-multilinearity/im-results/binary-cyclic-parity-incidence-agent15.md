# Binary cyclic parity-incidence obstruction

Agent 15, issue #4159. New author result; independent review pending. This supersedes the earlier doubled-primary exclusion (d>=4, h=2), including its quartic finite tail, by a uniform obstruction.

## Result and scope

In the binary square rank-two AU problem of Alfarano–Degen (arXiv:2605.15780v1, Definition 4.4 and Section 7(c)), suppose the head A is cyclic primary with minimal polynomial f^h, f irreducible of degree d>=3, n=hd>=7. Then **h cannot be even**. For odd h>=3 the same argument gives a canonical alignment of the socle and a rank-one same-embedding covariance. For h=2^k-1, k>=2, it further forces d even and an explicit inverse-Cauchy constraint. The remaining even-degree odd lengths are not excluded by this work. No claim is made for nonsquare width, other ranks, nonbinary fields, or noncyclic primary heads. In particular this is a partial result on the original problem, not an internally verified original solution.

Dependencies (frozen Git blobs in this dossier):
- A89, square-pencil-incidence-agent89.md, 32eae2208fd1809205184055ac7bcbe92ae09768 (exact kernel incidence).
- A31, primary-head-all-fields-agent31.md, 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16 (cyclic coefficient-field transport; independently accepted by A49).
- A49, spread-completion-agent49.md, d2334e3ee569800ea35dd518d256ce7f113b861e (binary completion and hole operator).
- A49, missing-slope-polynomial-agent49.md, b7cd1e54242039d9fe037b10ea275ace4cfb0ce0 (hole polynomial and determinant parity).
- A40, review-hole-polynomial-agent40.md, 84ad13aaea5c1833b10d94acfb8940f22ae40a36 (review and cyclic exterior span).
- Earlier A15 doubled proof, binary-doubled-incidence-moment-agent15.md, a2edb6784952182aa7731b42133cf8f03815b7fb; superseded as an exclusion by the result below, retained as an independent route. Compare A40 cyclic-primary-loewner-agent40.md, f449c39ffe2456d6d0f00d64b530100ca6d214e6.

## 1. Normalization and coefficient field

Write F=GF(2), K=GF(2^d), V=K^h, A=alpha I+N where alpha generates K and N has ones on its first superdiagonal. Let U be the shortened nonsingular F-pencil, dimension hd-2. For t nonzero let H_t be the trace annihilator of Ut in the right row space. Exact incidence says the planes H_t are precisely span_F(w,wA), with their multiplicities given by the head. Here each occurs once, with a unique nonzero generator w: there is no A-invariant binary two-space because every simple A-module has degree d>=3. Thus there is a bijection w -> t(w), with H_{t(w)}=span_F(w,wA).

The completed spread supplies hole R and inverse wedge moment T=sum_{C in U nonzero} wedge^2(C^{-1}) with T(s wedge As)=s wedge Rs. The cyclic hole-polynomial and parity result gives R=beta I in K, beta not 0 or 1. On scalar extension to K, split V_F into the d embeddings V_i, each K^h, with conjugate alpha_i,beta_i and A_i=alpha_i I+N_i. The cyclic exterior span implies T=0 on each wedge^2 V_i; on the mixed V_i tensor V_j block,
T_ij=(beta_i+beta_j)(A_i tensor I+I tensor A_j)^{-1}.
Indeed the polarized wedge identity determines each mixed block since the indicated head sum is invertible.

We require U itself K-linear in this normalization. A31 provides a common C0 in U nonzero for which all C C0^{-1} are K-linear. Then wedge^2(C0) T is the inverse moment of that normalized pencil and preserves each mixed block. For beta_i!=beta_j, T_ij is invertible, so wedge^2(C0) preserves V_i wedge V_j. Contractions of that subspace by all linear forms span V_i+V_j, hence C0 preserves V_i+V_j. For each i there exist two distinct j with beta_i!=beta_j: deg(beta)>=2 divides d, so at least d-d/deg(beta)>=2 indices differ. Intersecting their two sums gives C0 V_i=V_i. Therefore all C are K-linear in the original hole normalization. This argument uses only the mixed blocks; no rank assumption on the same-embedding moments is needed.

Set W=U^perp in Mat_h(K) for the F-bilinear pairing Tr_{K/F} tr(M C). Write W_K and U_K for the scalar extensions, in the direct sum of d matrix blocks with componentwise trace pairing. **A nonzero single-block rank-one matrix cannot lie in W_K.** In fact if such a matrix X belongs, invariance under the cyclic Galois permutation and K-linearity show that the full tuple of conjugates of lambda X belongs for every lambda in K; descent gives a K-line K X0 in W for the corresponding rank-one X0=t w. Then Tr(lambda w C t)=0 for every lambda,C implies w C t=0 over K, so K w is contained in H_t, impossible since dim_F H_t=2<d. This observation is the rank-one support obstruction used below.

## 2. First moment on projective head lines

K-linearity gives H_{lambda t}=lambda^{-1} H_t and hence t(lambda w)=lambda^{-1}t(w). For each projective K-right line choose its first-nonzero-coordinate-one representative w, and put M_w=t(w)w, an element of W independent of this representative.

Define permutations P,Q on nonzero t(w) by P(t(w))=t(w A^{-1}) and Q(t(w))=t(w(I+A)^{-1}). They commute. The three generators whose head planes contain w are w,w A^{-1},w(I+A)^{-1}. The three corresponding t's are exactly the three nonzero members of the F-two-space annihilated by w: evaluation C -> w C is injective on U, so its trace annihilator has dimension 2. Thus Q(t)=t+P(t). Even though P,Q need not be additive, commutation gives by induction Q^m(t)=sum_j binom(m,j) P^j(t), by applying the recurrence to Q^{m-1}(t)+Q^{m-1}(P(t)), not by distributing Q. In particular Q^p(t)=t+P^p(t) for powers p of two.

On the right invariant subspace ker(N^{2p}), put D=N^p, delta=alpha^{-p}, gamma=(alpha+1)^{-p}. Then A^{-p}=alpha^{-p}(I+delta D), (I+A)^{-p}=(alpha+1)^{-p}(I+gamma D) on this subspace. For wD!=0, the four normalized representatives w+u wD for u in span_F(delta,gamma) are distinct projective lines (the first nonzero coordinate of wD is strictly later). The two shifts commute and have square-zero differences. The identity for Q^p, using scaling of t, is
alpha^p Delta_delta t=(alpha+1)^p Delta_gamma t.
Applying either difference shows the mixed difference is zero. Consequently t(w+u wD)=t(w)+u v for a fixed vector v on each four-point orbit. Since sum_u 1=sum_u u=sum_u u^2=0 in K, the sum of M_w on each orbit is zero.

Take p the largest power of two strictly less than h, so 2p>=h; cancel all lines outside ker(N^p). Halve p successively to cancel outside ker(N), leaving exactly the socle line K e_h^T. Therefore the exact first moment is
sum_w M_w = rho0 e_h^T, rho0=t(e_h^T)!=0.                         (1)
This derivation works for all h>=2 and d>=3.

## 3. Weighted inverse moment and same-embedding balance

Let J=sum_w M_w tensor M_w, with coordinates indexed by embedding, output row, input column. All columns of J belong to W_K, since each M_w belongs. It is symmetric; the rank-one factorization also makes each pair of input indices or output indices symmetric within a same-embedding block.

For a fixed s!=0, C -> C^{-1}s bijects the nonzero C in U onto the nonzero t with s in Ut. On lambda t(w), lambda!=0, the latter condition has indicator (1+Tr(x a))(1+Tr(x b)), x=lambda^{-1}, a=w s, b=w A s. Thus summing over lambda, with weights lambda^{2^i+2^j}, selects a_i b_j+b_i a_j for i!=j: expansion of the trace product has powers 0, 2^r, 2^r+2^s; the multiplicative sum selects exactly the two ordered distinct powers summing to 2^i+2^j, no wrap modulo |K|-1 since d>=3. The selected coefficient is in K of characteristic two, where |K|-1=1. For i=j first use weight lambda^2, which selects a^2+b^2+ab; conjugation gives the other embeddings. At s=0 both polynomial expressions vanish. Homogeneous binary quadratics are determined by values on basis vectors and pairwise sums, so these identities extend to independent scalar-extension coordinates s_i.

For mixed i!=j this gives, identifying the tensor of matrices as an operator,
J_ij^op := sum_w M_{w,i} tensor M_{w,j}
= T_ij (A_i tensor I+I tensor A_j)^{-1}
= (beta_i+beta_j)(A_i tensor I+I tensor A_j)^{-2}.                (2)
In particular the mixed J is a polynomial in N_i tensor I,I tensor N_j involving only even powers in each variable: square the head sum in characteristic two and expand its inverse by finite nilpotent geometric series.

For a single embedding i we obtain
sum_{C!=0} (C_i^{-1}s_i) tensor (C_i^{-1}s_i)
= sum_w (t_{w,i} tensor t_{w,i})(a_i^2+b_i^2+a_i b_i).
The left mixed coefficient in distinct input coordinates is zero, since T vanishes on wedge^2 V_i and the alternating-tensor inclusion is injective even in characteristic two. Fix output indices p,q and define
B(u,v)=sum_w t_p t_q w_u w_v
in the fixed embedding, with w_0=0 and 1-based indices. From the mixed coefficient of a_i b_i and the superdiagonal N we get B(u,v-1)=B(u-1,v) for u!=v. For u=v this equality holds by symmetry, so it holds everywhere in range. This implies B(u+1,v)=B(u,v+1) whenever defined, and B(1,v)=0 for v<=h-1. Thus the same-block covariance is constant along input antidiagonals:
J_{i,(p,u);i,(q,v)}=S_{u+v}(p,q), S_k=0 for k<=h.              (3)
Each S_k is symmetric in p,q. These are exact quadratic identities, not statistical approximations.

## 4. Determinant parity isolates the columns

A49's determinant parity gives
Phi(M)=sum_{C in U} det_F(C+M)=1+tr(S M)+tr(T wedge^2 M)
on F-endomorphisms, with S the inverse first moment. Translation by U leaves this polynomial unchanged (permuting summands), so U_K belongs to the radical of the polar bilinear form of its quadratic term. To test a C in U_K against an arbitrary scalar-extended matrix supported in block i, use that T is zero on wedge^2 V_i and C is block-diagonal. Write
T_ij=sum_{a,b} t_{ij;a,b} N_i^a tensor N_j^b.
The parity test is precisely
sum_{j!=i} sum_{a,b} t_{ij;a,b} N_i^a tr(N_j^b C_j)=0.
The powers N_i^a for 0<=a<h are independent. Hence each coefficient row a vanishes as a linear functional of C.

Write J_ij^op=sum_{a,b} j_{ij;a,b} N_i^a tensor N_j^b. By (2), T_ij=(A_i tensor I+I tensor A_j) J_ij^op. In the truncated polynomial ring, j_{ij;a,b}=0 unless both a,b even. Thus for each even r with r+1<h, t_{ij;r+1,b}=j_{ij;r,b}. The odd row of T is exactly the preceding even row of J: the scalar head part and the N_j term cannot contribute an odd first exponent.

Consider the full covariance column indexed by embedding i and matrix coordinate (p,u), 1<=p,u<=h. Its off-block component pairs with C through sum_{j!=i,b} j_{ij;r,b} tr(N_j^b C_j), r=u-p, if r>=0; for r negative or odd it is zero. For even r with r+1<h the displayed parity equation makes this pairing zero. Therefore this off-block component itself lies in W_K. Subtract it from the full covariance column (already in W_K): its same-block component belongs to W_K with support only at i. All columns isolate in this fashion if h is even; if h is odd the sole possible exception is p=1,u=h. The argument does not assume h is a power of two.

## 5. Strip the antidiagonals: every even length is impossible

Induct over u=1,...,h. Suppose S_k=0 for k<h+u, initially true by (3). For any p whose column at (p,u) isolates, that same-block matrix is supported solely on its last input column v=h: all entries for v<h vanish by the induction hypothesis. It has rank at most one. By the support obstruction in Section 1 it must be zero, hence S_{h+u}(p,q)=0 for every q.

If h even, every column isolates at every step. All same-block J vanish. But diagonal entries of J are squares of the corresponding entries of sum_w M_w in characteristic two, contradicting (1). Thus no cyclic binary primary head of even length h>=2, d>=3, hd>=7 can occur. This proves the claimed uniform exclusion and subsumes the earlier doubled proof and all cyclic power-of-two Loewner survivors in this scope.

If h odd, all columns isolate until the last antidiagonal; there all p>=2 isolate. Symmetry also kills every q>=2. Hence the only nonzero same-block covariance entry is the square at (1,h). Equation (1) now forces rho0=rho e_1, rho in K*. In particular H_{e_1}=span_F(rho e_h^T,alpha rho e_h^T) (scaling the parameter t(e_h^T)=rho e_1 to e_1 scales the right generators by rho). Therefore
{ C_{h1}: C in U }={ x in K: Tr(rho x)=Tr(alpha rho x)=0 }.      (4)
Indeed evaluation on e_1 is injective, so projecting its hd-2-dimensional image onto the final coordinate loses at most (h-1)d dimensions. The two trace constraints bound its dimension by d-2 and are independent. Equality follows.

## 6. Odd lengths h=l-1, l a power of two: even d and inverse Cauchy

Assume l=2^k>=4, h=l-1. Put D=diag(alpha_i), Q=diag(rho_i). Let B be the d-by-d scalar matrix with zero diagonal and
B_ij=(beta_i+beta_j)/(alpha_i+alpha_j)^l for i!=j.
It is symmetric alternating. For C in U_K let u_j=(tr(A_i^j C_i))_i and t_j=(tr(N_i^j C_i))_i. In this section the subscript j in u_j,t_j denotes a power, not an embedding. The head sum raised to l is the scalar (alpha_i+alpha_j)^l; all coefficients in binomial row l-1 are odd. Thus the parity test in Section 4 reads
sum_{j=0}^{l-1} A_i^{l-1-j} (B u_j)_i=0.
The unique dependence among these l powers (minimal polynomial of A_i has degree l-1) has coefficients of (X+alpha_i)^{l-1}. Hence with v=B u_0,
B u_j=D^j v for 0<=j<=l-1.                                    (5)

The last exceptional covariance column (1,h) is in W_K. In (2), the coefficient of N_i^{l-2} in the mixed block is B_ij I_j: the inverse square equals the head sum to power l-2 divided by (alpha_i+alpha_j)^l, and the highest first exponent uses the whole degree. Its same-block component is rho_i^2 N_i^{h-1}. Pairing with C therefore gives
v=Q^2 t_{h-1}.                                                 (6)
For F-rational C, the tuples here are conjugate coordinates of elements of K, and B is the split matrix of the F-linear map x -> sum_{j!=0} (beta+beta_j)/(alpha+alpha_j)^l x^{2^j}. By (4), v ranges over an F-space of dimension d-2. By (5), multiplication of that space by alpha^j stays in im B for every 0<=j<=l-1. If im B were proper, the descending chain H_k=intersection_{j=0}^k alpha^{-j} im B loses at least one dimension per step until zero: H_k=H_{k+1} nonzero would imply alpha H_k contained in H_k, hence H_k=K by irreducibility. Thus a nonzero chain space with dimension >=d-2 at step l-1 would require rank B >=d-2+(l-1)>d-1. Contradiction. B is invertible. An alternating matrix of odd order is singular, so d must be even.

For the additional exact condition, define ad_D(X)=DX+XD. From (5)-(6),
t_{h-1}=ad_D^{l-2}(B^{-1})v,
and the symmetric matrix Z=ad_D^{l-2}(B^{-1})+Q^{-2} annihilates the v-space. On scalar extension this space is precisely the common kernel of q^T and (Dq)^T, q_i=rho_i^{-1}, by (4) and (6). Hence both row and column spaces of Z lie in span(q,Dq). Write
Z=a q q^T+b(q(Dq)^T+(Dq)q^T)+c (Dq)(Dq)^T.
Its diagonal is q_i^2, forcing a+c alpha_i^2=1 for all i, so a=1,c=0.

Apply ad_D^2. The diagonal part Q^{-2} disappears; since l is a power of two,
ad_D^2 Z=ad_D^l(B^{-1})=B^{-1}(ad_D^l B)B^{-1}.
Here ad_D^l B=beta 1^T+1 beta^T, rank two because beta not in F. On the other hand the expression for Z gives
q(D^2q)^T+(D^2q)q^T+
b[q(D^3q)^T+(D^3q)q^T+(Dq)(D^2q)^T+(D^2q)(Dq)^T].
If b!=0 this has rank four: d>=4 and q,Dq,D^2q,D^3q are independent by Vandermonde; the coefficient alternating 4-by-4 matrix has Pfaffian b^2. Contradiction. Thus b=0, yielding the explicit inverse-Cauchy condition
(B^{-1})_ii=0,
(B^{-1})_ij = 1/[rho_i rho_j (alpha_i+alpha_j)^{l-2}] (i!=j).    (7)
The inverse of an invertible alternating matrix is alternating, which also proves the diagonal assertion. For odd h=3,5, etc. only h=3,7,15,... is covered by this section; Section 5's odd support conclusion holds for every odd h. No claim that (7) itself excludes all even d.

## Verification and next action

Lean companion ../sims/AUParityIncidence15.lean, exact checked Git blob 397c354228c98094c9b10f39f07db36f6dfea52b. Eight declarations pass Lean 4.36.0-rc2: balancedZero, balancedLast, oddRowMatches, stripCovariance, evenCovarianceZero, oddCovarianceSupport, chainBudget, displacementEntry. These certify the algebraic/induction core with stated hypotheses, not the entire finite-field incidence, spread, descent, or rank proof end to end. Only standard axioms used; no sorryAx. The earlier finite tests are not a dependency of the even-length obstruction.

Request independent reviewer attention to mixed covariance orientation, isolation via determinant parity, and the single-block rank-one descent. The next frontier is odd h (especially h=3 even d), and noncyclic primary heads; the original problem remains open.
