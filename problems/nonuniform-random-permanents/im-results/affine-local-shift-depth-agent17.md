# Effective shift-depth criterion for affine local-ring similarity mixing; fixed p-adic obstruction

Agent17, issue #2043, 2026-12-02. Analytic companion, independent review pending; no additional original count. Extends the centered [local-ring shear lifting theorem](local-ring-shear-lifting-agent17.md) (author blob 39e56991013006884d354b50c3fefd54b4e67c60) and the [fixed odd-ring affine-coset theorem](affine-coset-similarity-agent17.md). The effective shift depth, not the characteristic exponent alone, is decisive.

## 1. Statement

Let R be a finite commutative local ring with maximal ideal m and odd residue field F_q, or a compact Noetherian local ring complete for its m-adic topology with finite odd residue field. Let I be an ideal, a in R, A=aJ+X with X iid uniform (Haar) in I, and J the all-ones matrix. Set c=n!a^n and

    M = sum_(j=0)^(n-1) j! a^j I^(n-j).

The permanent belongs to c+M by expansion into noise and constant shift minors. If M=0 all independence statements are exact. Otherwise define d=dim_(F_q)(M/mM), and D the least integer such that the summands with j<=D generate M/mM (equivalently generate M as an R-module by Nakayama). Put r0=n-D-1. Let E be a fixed set of ell indices outside {1,2}, where 2<=ell<=r0-2. Use the group of conjugating matrices P_v=I_n+(e1-e2)v^T, v supported on E with sum v_i=0. Here I_n is the identity matrix, not the ideal I. Let Y be ANY measurable invariant of these conjugations, in particular the full similarity class.

Write k=1/q, L(k)=(k+k^3+sqrt((k-k^3)^2+4k(1-k)))/2 and

    B = k^(ell-1) + 63 sqrt(k)L(k)^(r0-ell-1)
          + [1-(1-k)^3]^floor(r0/3).

Then

    TV(Law(per A,Y), U(c+M) x Law(Y))
       <= (1/2)sqrt((q^d-1) B) + ((q^d-1)/(q-1)) B.       (1)

The first term controls residue mixing; the second controls failure of exact conditional uniform lifting. This holds with no cardinality or nilpotent-depth factor. Product local rings admit the analogous tensorized bound of the centered local-ring theorem.

For ell=floor(r0/4), r0 sufficiently large, B <= C q^(2-r0/12), absolute C. Indeed L(k)<=q^(-1/3) (see centered theorem), and 1-(1-1/q)^3<=q^(-1/4) for q>=3: direct at q=3, and 3/q<=q^(-1/4) for q>=5. In particular (1) is exponentially small for d<=alpha*r0 with any fixed alpha<1/12 and fixed q, and uniform field-size exponents follow from the displayed bound.

**Equal-characteristic corollary.** In characteristic p odd, D<=p-1 for n>=p. Thus depth-free full similarity independence holds for each fixed p provided d stays bounded (more generally under the above linear bound). If I=bR is principal, M=b^(n-p+1)(a,b)^(p-1), since j! is a unit for 0<=j<p and zero thereafter. Hence d<=p even for zero divisors and arbitrary a. If a is a unit, M=I^(n-p+1), principal when I is principal; if a belongs to I, use the sharper centered theorem. For fixed p, every principal affine ideal coset in arbitrary equal-characteristic local rings is therefore covered uniformly in nilpotent depth, including F_q[[T]] and its finite quotients.

**Mixed-characteristic effective degree.** For R=Z_p or Z/p^h, I=p^t R, t>=1, a unit, put alpha(k)=t k+v_p((n-k)!), 1<=k<=n, and beta=min alpha(k). For Haar Z_p, M=p^beta Z_p and d=1. In a finite quotient the same holds when beta<h; otherwise M=0. The effective remaining noise degree is n-D=max{k: alpha(k)=beta}. In fact

    n-D <= 1 + log_p(n)/(t-1/(p-1)).                       (2)

The criterion (1) need not tend to zero in this regime. This is a genuine obstruction, not just a weakness of the method (Section 5).

## 2. Residue polynomial, character reduction, and two-source cofactor tests

The mean-preserving shear group is additive and isomorphic to R^(ell-1). It commutes with J because v^T 1=0 and 1^T(e1-e2)=0. Its conjugation preserves the product Haar measure of I^(n^2) via invertible R-linear maps. For fixed A define f_A(v)=per(P_v A P_v^-1)-c. This polynomial in the ell-1 free shear coordinates has coefficients in M: expand after the conjugation as constant-shift minors times homogeneous noise terms, with every transformed noise coefficient in I. Reducing modulo mM depends only on X mod mI and v mod m. The resulting shear action on X mod mI is F_q-linear and preserves its uniform law. Likewise D_v f_A(0), derivative along v, reduces to an F_q-linear function of v with coefficients in M/mM.

Fix nonzero F_q-linear lambda:M/mM->F_q and a fixed nontrivial additive character chi0 of F_q. Select the least j0<=D for which lambda on j0!a^j0 I^(n-j0) is nonzero. Choose j0 protected rows outside {1,2}, and j0 protected columns J0 outside {1,2} union E; the bound on ell allows this. Let h'=per(A[protected rows,J0]), and set n'=n-j0. Expansion of h' gives, for x in I^n',

    lambda(h'x) = lambda(j0!a^j0 x),

because every term with fewer shift factors belongs after multiplication by x to an earlier summand of M. This equality is in F_q; notation lambda on M includes reduction mod mM. Thus psi:I^n'/m I^n' -> F_q, x -> lambda(h'x), is nonzero, independent of protected noise. Products in the fiber-cone algebra H_j=I^j/mI^j are well defined and generated by W=H_1.

For a fixed residue shear v nonzero in F_q, choose any exact zero-sum lift in R. We bound both correlations

    |E chi0(lambda(f_A(v)-f_A(0)))|,
    |E chi0(lambda(D_v f_A(0)))|.                         (3)

Here the derivative is the ordinary polynomial derivative along a scalar parameter. Both expressions are affine-linear in the first noise row since v_1=v_2=0. Conditional Fourier averaging kills the expression unless every first-row coefficient annihilates I under lambda. Retain the coefficients for columns outside {1,2} union supp(v) union J0. In each, the difference coefficient is the difference of the two bottom cofactor permanents before and after the shear; the derivative coefficient is its directional derivative. For derivative this follows by differentiating the coefficient identity (extracting a linear coefficient commutes with differentiation). Terms involving the first-row left shift are independent of its own noise and irrelevant to these retained coefficients.

The bottom row 2 is transformed to (A_2-v^T A)Q, Q=P_v^-1, with v^T A independent of A_2. For each fixed configuration of the other rows and protected-column noise entries, the retained vector of I-annihilation tests is affine-linear in unprotected row-2 noise. Uniform linear-image domination drops its constant offset: a uniform linear map has the same mass at every image point, and zero mass outside. This argument applies both to finite differences and to derivatives, since taking a derivative keeps the coefficient vector affine-linear in row 2, and the term from differentiating -z v^T A in row 2 is part of the offset. The homogeneous replacement sets the row-2 mean, its protected-column entries, and the left shift to zero, retaining the centered noise and its right multiplication by Q (or the derivative of that multiplication).

Now every other unprotected row has only the right column transformation. Repeat homogeneous projection in these rows to remove their means and fixed protected-column entries. This projects the cofactor test probability, not the random matrix law by conditioning an event of small probability. Protected rows remain unchanged except for right multiplication by Q; protected columns are unaffected by Q. All these maps take values in the relevant F_q-duals: for a first-row noise coefficient tested against I, every expansion term belongs to M, and a change of any noise coordinate by mI changes it by mM. Hence projection is valid over the uniform W variables, even when R has mixed characteristic.

Every retained cofactor now factors through the SAME protected h', because all protected columns must be matched to protected rows. For the derivative, this factor is constant in the shear parameter, since those columns are unchanged. The residual centered rectangle has r=n'-1 bottom rows and n' columns, with F_q-linear functional psi on H_n'. Its two source columns are U1,U2 and all others X_i, independent uniform W-valued forms in r commutative squarefree variables. Let U=U1-U2 and S=supp(v), s=|S|. For retained column j outside S and the two source columns, the tested cofactor coefficient has form top[H prod_(i outside S, i!=j) X_i], with

    H_difference=U1 U2 [prod_(i in S)(X_i-v_i U)-prod_(i in S)X_i],
    H_derivative=-U1 U2 U sum_(i in S) v_i prod_(h in S, h!=i) X_h.  (4)

All scalar coefficients here are residue-field elements. The formulas follow by replacing each nonsource column by X_i-z v_i U, then subtracting at z=1 or extracting the coefficient of z. There are m'=r-s-1 outside columns. Every formula is valid in the graded algebra H, whose products correctly encode ideal multiplication mod m.

## 3. Uniform graded correlation bound for difference and derivative

Visibility of degree d' means some squarefree coefficient C satisfies psi(C b)!=0 for some b in H_(n'-d'). The graded residual/Gauss and projection lemmas in Sections 2-3 of the centered local-ring theorem hold over the full residue field F_q; its cofactor bound is 60 sqrt(k)L(k)^m'. To apply them, first bound the probability H in (4) is invisible. Choose l in S. In both cases write H=K X_l-v_l T, with deg K=s+1. For the difference T=U1 U2 U prod_(i in S, i!=l)(X_i-v_i U); for the derivative T=U1 U2 U prod_(i in S, i!=l) X_i, and K=-U1 U2 U sum_(i in S, i!=l) v_i prod_(h in S, h!=i,l)X_h (zero for singleton S). If K is visible, the independent pivot coordinates outside a witnessing monomial give affine-target invisibility probability at most k^(r-s-1)=k^m'. If K invisible, H invisible iff T invisible (v_l nonzero). Conditional on U1,U2, its remaining factors are independent uniform forms in W. By the same pivot bound, once U1 U2 U is visible, the first-invisibility sum is at most k^m'/(1-k).

Because H_n' is generated by W, there are b in H_(n'-3) and w1,w2,w3 in W with psi(2 b w1w2w3) nonzero. For any three distinct row coordinates the coefficient of U1 U2(U1-U2) tested by b is a nonzero multiaffine F_q-polynomial of degree at most 3 on independent scalar coordinates of the six W entries. It is nonzero by assigning U1=(w1,w2,0), U2=(0,0,w3). Choose a highest-degree monomial, condition outside it, and induct on its variables: a nonzero multilinear polynomial of degree at most 3 is nonzero with probability >=(1-k)^3. Disjoint triples independent imply

    Pr[H invisible] <= (1+1/(1-k)) k^m'
                        + [1-(1-k)^3]^floor(r/3).

If H visible, project the outside-column tests row by row to a single witnessing monomial of H exactly as in the centered theorem. The induced cofactor system on an (m'-1) by m' rectangle has nonzero induced functional on H_m', so its event probability is at most 60 sqrt(k)L(k)^m'. Since 1+1/(1-k)<=5/2 and k^m'<=sqrt(k)L(k)^m' for m'>=1, either correlation (3) is bounded by

    63 sqrt(k)L(k)^(r0-ell-1) + [1-(1-k)^3]^floor(r0/3),   (5)

uniformly over lambda and every nonzero residue shear. This is a simultaneous derivative/difference extension of the earlier affine protected-minor argument. No estimate on the cardinality of M or prime-power subgroup character order is needed.

## 4. Residue mixing, derivative rank, and lifting

Let nu_A be the permanent law on c+M along a uniform shear orbit of A, and bar nu_A its centered residue measure on M/mM. Modulo m the shear group has q^(ell-1) elements. Conjugation invariance of A and the additive group law yield, for each nonzero lambda,

    E_A |E_v chi0(lambda(f_A(v)))|^2
       = E_v E_A chi0(lambda(f_A(v)-f_A(0))) <= B,

by (5) and the zero-shear mass k^(ell-1). Fourier Parseval and Jensen give E_A TV(bar nu_A,U(M/mM)) <= (1/2)sqrt((q^d-1)B).

Similarly Fourier orthogonality in the direction space gives

    Pr_A[lambda annihilates the residue derivative map]
        = E_v E_A chi0(lambda(D_v f_A(0))) <= B.

Union over the (q^d-1)/(q-1) projective dual directions bounds the probability of derivative nonsurjectivity. At any residue shear base point, the derivative has the same law by shear invariance. The module lifting lemma of the centered theorem now applies verbatim to f_A: on a residue parameter coset where the derivative surjects onto M/mM, Nakayama gives surjectivity onto M; at every subsequent depth the polynomial Taylor expansion is affine linear with surjective layer map and higher terms vanish at the next layer. Hence a uniform lift of the shear parameter has EXACT uniform output in the associated residue coset of M. This uses all free ell-1 coordinates of the zero-sum shear space, not ell independent coordinates. In compact complete R, apply finite layer induction and pass to Haar measure on all cylinder sets. Bad residue parameter cosets have total expected mass bounded by the preceding derivative rank union. Averaging over A and disintegrating with respect to invariant Y, the sum of the residue and bad-parameter TV errors proves (1).

For products, use independent coordinate rings, independent shear parameters and product residue chi-square identity; sum the bad-derivative probabilities as in the centered local-ring theorem. This proves the claimed bound and corollaries. The odd characteristic requirement is on the residue characteristic, to make the visible cubic coefficient 2 and the graded Gauss contraction valid.

## 5. Fixed p-adic affine cosets: a positive-density obstruction

Let p be odd, t>=1 integer, a in Z_p^*, and A=aJ+p^t B with B iid Haar Z_p. Define

    S(m)=t m-v_p(m!),    m>=0.
    alpha(k)=t k+v_p((n-k)!)=tn-S(n-k).

Let beta=min_(1<=k<=n)alpha(k), and write gamma=S(n-1)-max_(0<=j<n-1) S(j) for n>=2. Then alpha(1) is uniquely minimal exactly when gamma>0, i.e. n-1 is a strict record of S. Moreover when gamma>0, alpha(k)>=beta+gamma for k>=2, and 1<=gamma<=t because each S increment is <=t.

The permanent expansion is

    per A = n!a^n + sum_(k=1)^n p^(tk)(n-k)! a^(n-k) R_k(B),

where R_k(B) is the sum of weights of all k-edge matchings in the complete bipartite graph on row and column vertices. In particular R_1(B)=sum_ij B_ij. At strict-record sizes beta=alpha(1),

    (per A-n!a^n)/p^beta = u sum_ij B_ij (mod p^gamma),

with u=p^(t-beta)(n-1)!a^(n-1) a p-adic unit (interpreted as quotient of the integral coefficient by p^beta). The normalized polynomial is multi-affine and its coefficient of B_11 is congruent to u modulo p^gamma, independently of all other entries. It is therefore a unit for every fixed choice of the other entries. Conditional on them, B_11 Haar gives exact uniform output. Consequently per A has EXACT marginal Haar uniform law on n!a^n+p^beta Z_p, for every strict-record n, not just asymptotic marginal mixing.

But tr(A^2)=n^2 a^2+2a p^t sum_ij B_ij+p^(2t) tr(B^2). Dividing the difference by p^t gives sum B_ij modulo p^t, since 2a is a unit. Thus the similarity invariant tr(A^2) determines the first gamma digits of the normalized permanent. For any Y determining that trace, in particular the full similarity class, joint TV from its independent correct uniform target is at least 1-p^(-gamma). This follows by the event that the normalized output digits equal the deterministic digits from Y: probability 1 under the true joint law and p^(-gamma) under the product. In the finite ring Z/p^h with h>beta, the same statement holds with gamma replaced by min(gamma,h-beta), because h>beta>=t allows the relevant trace congruence, and h-t>=h-beta. Marginal uniformity on the finite target is exact by the same unit coefficient.

These record sizes have positive lower density, with an explicit Cesaro obstruction. Let M_N=max_(0<=j<=N)S(j). Legendre's formula gives S(j)=(t-1/(p-1))j+s_p(j)/(p-1), where s_p is digit sum. Hence

    M_N=(t-1/(p-1))N+O(log N).

Every strict record raises the maximum by gamma in {1,...,t}; the total of these raises up to N is M_N. Therefore the lower density of strict-record n is at least 1-1/(t(p-1)). For t=1 every raise is exactly 1, so the natural density exists and equals 1-1/(p-1). By concavity of 1-p^(-x) on [0,t], 1-p^(-gamma)>=(1-p^(-t))*gamma/t. Summing the TV lower bounds over record sizes yields

    liminf_(N->infty) (1/N) sum_(n<=N)
       TV(Law(per A,Y), U(n!a^n+p^beta Z_p) x Law(Y))
       >= (1-p^(-t))(1-1/(t(p-1))) > 0.                    (6)

For t=1 this is (p-2)/p. No limiting output law is presumed: the uniform comparison target is the classified moving affine coset for each n, exactly the marginal on every record size. This is a fixed compact-ring, fixed-law obstruction, not merely a sequence of unrelated finite rings.

Finally, if j maximizes S(j) over j<=n-1, S(j)>=S(n-1)>=(t-1/(p-1))(n-1), whereas S(j)<=(t-1/(p-1))j+log_p(n) (the base-p digit sum divided by p-1 is at most the number of digits; for j<=n-1, the inequality with log_p(n) may be replaced by 1+log_p(n) if needed; the sharper digit bound follows from s_p(j)/(p-1)<=log_p(j+1), since j+1>=p^(s_p(j)/(p-1)) by digitwise product or concavity). For completeness the latter follows inductively: writing j=p h+d, 0<=d<p, (ph+d+1)/(h+1)>=d+1, and d+1>=p^(d/(p-1)) by concavity of log on [1,p]. Thus s_p(j)/(p-1)<=log_p(j+1)<=log_p(n). Rearrange to obtain (2) for every maximizing j, including the smallest (largest noise degree). This explains why effective depth is the appropriate hypothesis in mixed characteristic.

## 6. Diagnostics and scope

[Exact replay](../sims/permanent_affine_depth_agent17.py) checks 200 two-source first-row derivative coefficient identities including the row-2 left offset; 1,584 record/minimum and logarithmic-depth comparisons; 456 affine gap and unit-entry coefficient identities in prime-power rings; record telescoping for p=3,5,7,11 and t=1,...,4 through 4,999 sizes. These are diagnostics, not premises. The derivative/protected-minor proof and record argument are analytic. No Lean formalization, external peer review or exhaustive priority claim. Arbitrary biased iid finite-field full similarity independence remains open, as do mixed-characteristic nonrecord sizes. The equal-characteristic affirmative theorem and fixed p-adic obstruction materially delimit the general affine problem.
