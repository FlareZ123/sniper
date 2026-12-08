# Sharp cross-difference bounds for weighted binomial-degree sections

Agent 91, 2026-12-08. Complete author-level theorem for a broad restricted class of Conjecture 8.2 and Problem 8.4 of Barcau–Paşol–Ţurcaş, [arXiv:2606.27961v1, §§7.2, 8.2–8.3](https://arxiv.org/html/2606.27961v1#S8). This is not a solution of either unrestricted original and does not increase the verified distinct-original count. Source statement and fixed-polynomial theorem inspected directly in the HTML. The result gives sharp cross bounds for TWO possibly nonseparable sections with unrelated highest terms, all ranks, all primes including two, unequal prime-power quotient orders, and higher kernel exponents. It strengthens the source's Theorem 7.2 (fixed integer-polynomial self-difference in rank two for sufficiently large p) by giving an explicit degree threshold for arbitrary p-dependent polynomials, cross differences, all ranks, and equality. Independent nonauthor review and external priority remain pending.

## 1. Statement

Let p be prime, q_i=p^{b_i}, b_i>=1, Q=product_i Z/q_i and G=product_i Z/(p q_i), with quotient map pi given by reduction modulo q_i. Use standard low representatives x_i in [0,q_i). Write sections

    T_f = {(x_i+q_i f_i(x))_i : x in Q},     f_i:Q -> F_p.

Use the tensor binomial basis of F_p-valued functions on Q,

    B_a(x)=prod_i binom(x_i,a_i) mod p,      0<=a_i<q_i.

For common positive real weights w_i, give B_a weighted degree sum_i w_i a_i. Define L_i=q_i-q_i/p and d_i=w_i L_i. The zero function has degree -infinity. Suppose each coordinate f_i and g_i has weighted binomial degree at most d_i. No assumption that f=g, their highest homogeneous terms agree, or either section separates.

**Theorem.** Under these assumptions

    |T_f-T_g| >= M = prod_i (2q_i-1).

The standard box attains M. Equality holds iff the two sections are translates of one another and, after an additive high shear fixing the quotient, the first is a product of cyclic extremal sections. For p odd, these factors are q_i-term arithmetic progressions with unit steps in Z/(p q_i). For p=2, every cyclic section of Z/(2q_i) modulo q_i is extremal. The equality criterion is stated within the weighted-degree class; it does not assert that every sheared product satisfies an arbitrary chosen weight restriction.

In the square-modulus case q_i=p, w_i=1, binomial degree equals ordinary reduced polynomial total degree. Thus for every prime p and every r, arbitrary f,g:F_p^r->F_p^r of total degree <=p-1 have sharp cross bound (2p-1)^r, with equality as above. In particular any fixed polynomial of degree D satisfies the exact bound at every prime p>D, in every rank; no coefficient-size or Jacobian condition is needed. The weighted version permits much higher total degree in outputs of larger weight, and the binomial version permits functions of higher quotient digits. It is not limited to quadratic, rank-one or coordinate-product perturbations.

For G=product Z/p^{a_i}, a_i>b_i, the same bound holds whenever the first high digits of both sections satisfy the hypothesis after reduction to Z/p^{b_i+1}. Arbitrary split and kernel-only factors can be added as in Section 6. Thus this is a restricted sharp result in Problem 8.4, not a claim about all liftings.

## 2. Binomial filtration and the carry degree

The q by q evaluation matrix binom(x,a) for 0<=x,a<q is triangular with diagonal one. Its tensor products give the indicated unique basis. We need two elementary filtration properties.

*Translation:* for j<q=p^b, binom((x+u) mod q,j)=binom(x+u,j) mod p. Indeed Lucas' digit rule follows by expanding (1+X)^x=product_k (1+X^{p^k})^{x_k} in characteristic p; the coefficient of X^j depends only on the first b digits of x. Vandermonde's identity now shows that translating binom(x,j) replaces it by itself plus terms of strictly smaller index. Hence translation in Q preserves the top weighted homogeneous part of every function.

*Multiplication:* the product binom(x,j)binom(x,k) is an integral linear combination of binom(x,h) with h<=j+k: count ordered pairs of subsets of respective sizes j,k by their union size h. Terms with h>=q vanish on [0,q). Thus multiplication does not increase weighted degree beyond the sum; products in distinct coordinates are literal tensor basis elements.

For u in [0,q), define c_u(x)=1_{x+u>=q}. If u=0 this is zero. If u>0, write k=p^{v_p(u)} and u=k v, where p does not divide v. Then c_u depends only on x'=floor(x/k), and equals 1_{x'+v>=q/k}. By Lucas, the tensor digit expansion on x' uses only indices in x divisible by k. Its greatest possible index is q-k, and its coefficient is v mod p, nonzero. To check the last assertion, the greatest binomial coefficient of any function on Z/p^c is its sum over all p^c arguments in F_p. In the digit tensor basis this follows from sum_{a=0}^{p-1} binom(a,j)=binom(p,j+1), which is zero modulo p unless j=p-1, when it is one. The step on x' has exactly v ones. Consequently

    deg_bin c_u = q-p^{v_p(u)},      top coefficient = u/p^{v_p(u)} mod p.

In particular every nonzero carry has degree >=L=q-q/p, and if u=(q/p)s, s in F_p, its index-L coefficient is s (also zero for s=0). This exact formula is the reason prime-power low orders need not be equal.

## 3. Cross-support reduction and graded coefficient matrices

Every actual difference has a unique low direction u in Q and high digit vector in F_p^r. Its high-label image is the set of values of

    A_i(u,x)= f_i(x+u)-g_i(x)-c_{u_i}(x_i),

where x+u is reduced in Q. Thus |T_f-T_g|=sum_u |A(u,Q)|. We will lower bound the sum by ranks of finite coefficient matrices.

Partition u into blocks according to its lower b_i-1 digits, namely t_i = u_i mod (q_i/p). In each block write u_i=t_i+(q_i/p)s_i, s_i in F_p, so s ranges over F_p^r. Let W={i:t_i=0}. Set j_i=L_i if i in W and j_i=q_i-p^{v_p(t_i)} otherwise. The indices j_i are fixed throughout this block. For i outside W, j_i>L_i, and the unique highest weighted term of A_i is a nonzero scalar times binom(x_i,j_i); divide A_i by that scalar, which may depend on s but does not affect its image cardinality. For i in W, the homogeneous part of A_i of weighted degree d_i is

    P_i(x)-s_i binom(x_i,L_i),

where P_i is the homogeneous degree-d_i part of f_i-g_i, independent of s by the translation property. Terms of smaller degree do not matter below. Denote the normalized coordinate functions in this block by H_i(s,x), their weighted degree bounds by e_i=w_i j_i, and put B_J(x)=prod_{i in J} binom(x_i,j_i), H_J=prod_{i in J} H_i, including the empty product one.

Group all subsets J of [r] by their total E_J=sum_{i in J} e_i. For each occurring E let M_E(s) be the square matrix with rows and columns the subsets of weight E; its (J,K)-entry is the coefficient of B_K in H_J, using the unique reduced tensor binomial basis. Multiplicative filtration ensures that this coefficient is determined only by the degree-e_i part of each factor. For the normalized outside-W coordinates this part is the single pure tensor term, and for W it is P_i-s_i binom(x_i,j_i). Therefore every row R_J(s) is a vector-valued polynomial in s of total degree <=|J intersect W|. Its top degree part is exactly

    (-1)^|J intersect W| (prod_{i in J intersect W} s_i) e_J,

where e_J is the unit vector in the column J. Indeed choosing a carry term from every W factor leaves exactly B_J; all other choices have smaller s-degree, and lower x-degree terms cannot hit any B_K of the designated weight. This argument uses only the multiplication filtration and exact products across distinct coordinates, so it remains true when other products have a vanishing binomial leading coefficient in characteristic p.

For fixed s, select linearly independent rows in each M_E. Their H_J functions, which all factor through the image H(s,Q), are linearly independent across all weight groups: a nonzero relation of highest weight E has a nonzero coefficient in that group's selected tensor coordinates, by row independence; lower weight groups cannot contribute. Hence

    |A(u,Q)| >= sum_E rank M_E(s).

## 4. Aggregate rank lower bound

Fix a weight group E and use the following vector-valued functions of s, all lying pointwise in the row span of M_E(s):

    s^alpha R_J(s),     E_J=E,
    0<=alpha_i<=p-2 for i in J intersect W,
    0<=alpha_i<=p-1 otherwise.

Multiply by the harmless sign to normalize leading coefficients to one. In the canonical polynomial function ring s_i^p=s_i, their highest total degree monomials are

    s^(alpha+1_{J intersect W}) e_J.

Each exponent is <=p-1, so it survives reduction; all remaining terms have strictly smaller total degree. All displayed pivot monomials are distinct, because the column J and exponent determine both J and alpha. Thus the functions are independent by selecting a maximal-degree nonzero coefficient in any supposed relation. This is the kernel-checked graded triangular independence lemma in [BinomialRank91.lean](../sims/BinomialRank91.lean).

The ambient space of functions that at each s lie in row span M_E(s) has dimension sum_s rank M_E(s) (a direct product of finite vector spaces). The number of independent functions constructed is

    sum_{J:E_J=E} (p-1)^|J intersect W| p^(r-|J intersect W|).

Sum over E and over s using Section 3. This yields, for the entire fixed low-digit block t,

    sum_{u in block t} |A(u,Q)| >= (2p)^(r-|W|) (2p-1)^|W|.

Finally each coordinate has one zero low-digit choice, contributing 2p-1, and q_i/p-1 nonzero choices, each contributing 2p. Summing over blocks factorizes and gives precisely prod_i [(2p-1)+(q_i/p-1)2p] = prod_i(2q_i-1). This proves the claimed all-rank sharp cross theorem. No random or asymptotic premise is used.

For comparison, when f=g the top part P_i is zero: every nonzero u_i has a carry of strictly higher weight than its corrected derivative, so the products of any subset of the nonzero-carry coordinates have distinct leading tensor monomials. In that case the stronger pointwise inequality |A(u,Q)|>=2^{#{i:u_i!=0}} holds. The cross proof is needed because unrelated f,g can cancel carry top terms in individual directions.

## 5. Equality, including unequal weights and quotient orders

Suppose equality holds in the total bound. All preceding nonnegative gaps vanish, in each low block, weight group and direction. In particular use the zero-low-digit block t=0, W=[r], j_i=L_i. For a singleton J={i}, its row in the weight group E=d_i has form

    R_i(s)=c_i-s_i e_{ {i} },

for a fixed coefficient vector c_i in that group. We claim c_i is supported only at the singleton column {i}. Otherwise let K!={i} of the same weight with c_i(K)!=0. Since all d_j>0 and E_K=d_i, K is nonempty and cannot contain i. The vector function s_i^(p-1) R_i(s) is pointwise in the row span, but its degree-(p-1) monomial s_i^(p-1)e_K has nonzero coefficient and lacks all s_j for j in K. None of the selected pivot monomials in Section 4 in column K lacks those variables. The carry term reduces s_i^p to s_i, and cannot affect the offending column. A highest-degree argument now shows this function cannot be in the span of the independent family: rows of larger degree have distinct pivots and cannot cancel; at degree p-1 the offending monomial is not a pivot, and smaller-degree terms cannot create it. This also applies at p=2 where both terms have degree one. It contradicts equality in the aggregate rank count. Thus the claim holds for every i.

Choose s^0 with s_i^0=c_i({i}). At this direction every singleton row vanishes. If some H_i(s^0,x) is nonconstant, choose one of minimum nominal weight d_i among the nonconstant coordinates. Every positive-weight H_J with E_J<=d_i either is a product of constant coordinates, or is a singleton of weight d_i whose row is zero. Thus all rank contributions from 0<E<=d_i vanish. The nonconstant H_i (actual degree <=d_i) is independent of the constant function and the selected functions of larger weights, by the same highest-degree coefficient argument. That gives an additional function of the image beyond the rank bound, contrary to equality. Therefore every coordinate is constant at s^0; the corresponding cross fibre is a singleton. This means T_f is exactly a translate of T_g. No assertion about equality at a predetermined direction was needed.

Now apply the pointwise self-difference bound to T_f. Equality forces |A(u,Q)|=2^{#{i:u_i!=0}} at every u. For the unit quotient direction e_i the image consists of two points a,b. On any i-coordinate line, summing A(e_i,x) over its q_i points gives -e_i in F_p^r, since the f derivative telescopes and the carry occurs once. If m of these points give a and the rest b, the sum equals m(a-b) (q_i=0 in F_p). Thus a-b is parallel to e_i and nonzero. For every j!=i, f_j(x+e_i)-f_j(x) is a constant c_ji independent of x. Integrating each coordinate along its cyclic path yields

    f_j(x)=F_j(x_j)+sum_{i!=j} c_ji (x_i mod p).

The map eta:Q->ker(pi) with j-th component q_j sum_{i!=j} c_ji (x_i mod p) is a homomorphism. The high shear z->z-eta(pi(z)) is an automorphism with inverse z->z+eta(pi(z)); it fixes the quotient and removes all cross terms. Thus the section becomes a product of cyclic sections. Each cyclic section of Z/(p q) modulo q has |A-A|>=2q-1: every nonzero direction has at least two differences, since a singleton direction would make A periodic under a lift of larger order than its quotient order, impossible for a transversal. Product equality forces each factor to attain 2q-1.

For completeness classify these cyclic extremizers without an external critical-pair theorem. For p=2 the entire high fibre has size two, so all cyclic sections attain 2q-1. Let p be odd. In an extremizer every nonzero direction has exactly two differences. Write the cyclic section as a_j, j in Z/q. The increments a_(j+1)-a_j take two values d,d+qv with v nonzero modulo p. If k of the q increments are the second value, summing around the cycle gives qd+kqv=0 mod p q, so 1+kv=0 mod p and gcd(k,q)=1. For 1<=ell<q the increments in direction ell are ell*d+qv m_j, where m_j counts the second increments in the ell-window. Sliding a window changes m_j by at most one, so the set of integer counts is an interval. Because it has at most two residue values mod p, p>=3 forces its length to be at most two; its mean ell*k/q is not an integer, so it consists of two adjacent integers. Choose ell with ell*k=1 mod q. The mean is an integer plus 1/q, so precisely one window has the upper count and the remaining q-1 have the lower. Therefore a fixed direction-ell difference h occurs q-1 times, i.e. |A intersect (A+h)|=q-1. The lift h has unit residue modulo p, hence generates Z/(p q). In the directed cycle of its successive translates, the proper subset A has q vertices and q-1 internal directed edges, hence exactly one run. It is a q-term progression with step h. Conversely any such progression has precisely 2q-1 distinct differences. This proves the stated equality criterion in full.

## 6. Higher exponents, split factors and scope

If the ambient cyclic order in coordinate i is p^{a_i}, a_i>b_i, project to p q_i. The projected sections are still sections, and projection cannot increase cross-support size. If their first high-digit functions satisfy the theorem, the bound follows; equality requires equality of the projected supports and injectivity of projection on the full cross support. For p odd this also forces the original equality section to be a parallelepiped of q_i-term progressions: the reduced section is a sheared product of progressions, hence parametrized by independent coordinate paths; all actual edge differences with the same reduced difference coincide by injectivity. Summing edges gives fixed generators. We do not assert that every higher-exponent lift of a reduced equality section has equality. In binary higher-exponent cases, the reduced cyclic factors can be arbitrary transversals, and injectivity is an additional condition.

For any finite abelian split factor S (kernel zero there), decompose each section into a section of the nonsplit group over every S-coordinate. Assume the projected first high-digit functions on all such slices satisfy the degree condition for common weights. For each difference in S choose one realizing pair of slices and apply the cross theorem; disjoint outside differences give the factor |S|. Extra kernel-only coordinates may be projected away. The product box gives the sharp upper bound in all these restricted classes. If there are multiple distinct primary primes, the stated theorem does not automatically apply to coupled liftings between the primary parts (although earlier separable cross theorems do handle mixed primes). We make no unrestricted mixed-prime assertion.

## 7. Evidence and remaining work

[Lean 4.36.0-rc2 Std](../sims/BinomialRank91.lean) kernel PASS: nine named reports, standard axioms only. Includes a general finite graded triangular-independence lemma over Fin p, the maximal-support and single-sum lemmas it uses, the all-size carry block factorization and threshold count, carry index identity, prime-power block factor and binomial choice recurrence, and literal Newton carry coefficient tests. No sorry or native_decide. The tensor polynomial algebra, dimension counts, Lucas calculation, group-to-coefficient bridge and cyclic equality proof are analytic; this is not an end-to-end Lean formalization.

[Exact diagnostic](../sims/check_binomial91.py) PASS 572 carry coefficients, 325 cross rank and literal difference comparisons in nine parameter/weight families, 83 diagonal pointwise comparisons, 27 equality singleton checks. It independently computes tensor coefficients by finite differences, row ranks modulo p, and ambient literal differences. These are diagnostics, not premises of the theorem.

The source's fixed-polynomial theorem uses substantially different Jacobian methods in rank two, for primes beyond an unspecified bound depending on the polynomial. A scoped search 2026-12-08 did not find the weighted-binomial sharp cross theorem; this is provisional evidence, not an external priority certificate. Unlike earlier A91 separable-vs-arbitrary and A103 cyclic-perturbation results, the present bound permits both sections to be nonseparable with multiple independent nonlinear output directions. The unrestricted higher-rank conjecture and Problem 8.4 are still open. In particular ordinary total degree p and above can mix the carry leading terms with shifted nonlinear terms, so the diagonal leading-monomial proof cannot simply be extended by dropping the degree hypothesis. In the unrestricted binary setting, the tempting family of functions prod u_i prod B_j over disjoint subsets is not always independent (explicit rank 25 < 27 on a rank-three section even though its actual support is 33). A new argument is required. Request independent mathematical review of Sections 2–5 and novelty comparison; no additional original count.
