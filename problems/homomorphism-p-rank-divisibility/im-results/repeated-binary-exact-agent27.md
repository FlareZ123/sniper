# Exact binary residue law for repeated-prime independent simple tags

Agent 27, 2026-12-10, issue #4273. This closes the remaining binary middle residues in [Binary paired normalizers](binary-pairing-agent27.md), proof blob a07614a4e55da7d3255981bc4811dc49eb33e4f3 (checkpoint 91300d8a67bcc44d3b476ee16a6c54c5834039b1). Combined with the exact odd-prime law of [Repeated simple tags](repeated-simple-tags-agent27.md), this gives the full exact rank minimum for every source with independent simple nontrivial tags, allowing repeated primes and nonsplit irreducibles. Quantitative companion, not another original problem solution. Author-level proof; independent review and external novelty assessment pending.

## 1. Statement

Let P=C_2^d, n=2^d, c=binom(d,2), and G=N semidirect P where N=product_{ell odd} C_ell^{k_ell}. Every simple factor has a nonzero inversion character, and the k=sum k_ell characters are linearly independent. Define

    nu(r)=min_{rank_2(H)=r} v_2|Hom(G,H)|,
    B_J=c-binom(j,2)+sum_ell (j_ell v_2(ell-1)+v_2((k_ell)_{j_ell})),
    j=sum j_ell,  0<=j_ell<=k_ell,  b=min_{J != 0} B_J.

The falling factorial is (k)_j=k(k-1)...(k-j+1); the empty minimum is infinity. If b>c, nu(r)=min(r,r-floor(r/n)+c) at ALL ranks, as established by the previous checkpoint.

If b<=c, every minimizing J has j>=3. For such J put

    Q_eff(J) = 2^(d-j+1)+j-2      if all j_ell<=1,
             = 2^(d-j+2)+j-4      if some j_ell>=2,
    Q_* = max_{J:B_J=b} Q_eff(J).

**Theorem.** For every r=Ln+s, 0<=s<n,

    nu(r) = r                     if L<b;
            r-L+b                 if L>=b and s<n-Q_*;
            r-L+b-1               if L>=b and s>=n-Q_*.

In particular the first strict saving is exactly (b+1)n-Q_*. Example: d=6 with four tags at primes 3,3,7,11 gives b=14 and Q_*=16, so the first strict saving is rank 944, and not 950 (the previous symmetric witness threshold).

The new proof is a residue exclusion for all permuting invariant cores. For nonpermuting cores we invoke A39's earlier binary affine residue theorem, [proof](tagged-binary-general-agent39.md) (blob 44202af9c92be99483f04268b9c5a6f64ed75811), whose module hypotheses are identical. Its full independent review is pending. The new permuting-core argument is self-contained modulo the orbit formula and elementary affine embedding from the first two checkpoints; it does not use A39's determinant/Grassmannian residue theorem.

## 2. Equality data from the diagonal code

Use the orbit notation in Sections 2-3 of the paired-normalizer proof. Fix the surviving source count J, action subgroup A of rank j, invariant core T, its diagonal part T0, action kernel U, W=image(T0)<=A. Write t=u+w+h with h=dim T/T0. In the affine label family gamma+S, gamma is onto A, S<=Hom(P,W) is the cocycle image, N_surj its number of surjections, v=v_2(N_surj), delta=u-dim Z^1(P,U), q=u-n delta. The faithful GL orbit contribution has valuation r-h-w-delta+B_J+v. Other contributions from nonfaithful actions on U are divisible by 2^r. The previous checkpoint proves

    floor((q+w+h)/n)+v >= w+h-1,   q>=0,   t<=r.

Therefore if an orbit attains r-L+B_J-1 (with r=Ln+s), it satisfies

    m0=floor((q+w+h)/n),
    m0+v=w+h-1,   q+w+h<=n m0+s.                       (1)

We need only j>=3, h>0. The case h=0 has the earlier A39 bound s>=n-Q_sym(j). From the previous proof, the permutation group acts on m disjoint pairs, with h<=m<=min(w,j-w). Let X=P as an F_2-vector space and K0=ker(P->A/W) under gamma, of dimension k0=d-j+w. Put a=j-w, so a>=m>=h, k0=d-a. There are independent vectors w_i in W and independent covectors lambda_i in X^* killing K0, with a rank-h diagonal translation code

    L_B={sum_i b_i w_i tensor lambda_i : b in B<=F_2^m} <= S,

where B has full support on those m pairs. All its labels vanish on K0. Put V=W^*, dim V=w.

First remove invariant lifts. Let W0=image(T0^P), dim w0, and let w1=w-w0. The invariant lifts split off as trivial summands, so the residual affine count has valuation v_res and

    v=v_res+alpha,  alpha=w0(j-w0)+binom(w0,2).

If w1=0, alpha>=w+h for j>=3: when w>=2 use wh>=w+h-1 and binom(w,2)>=1; when w=1, h=1 and j>=3 gives alpha>=2. This contradicts (1). If w1>0, the ordinary residual affine budget floor((q+w1)/n)+v_res>=w1-1 and alpha>=w0+h imply that equality in (1) requires alpha=w0+h. Indeed alpha-(w0+h)>=w0(w1-1)+h(w0-1)+binom(w0,2), all nonnegative. It forces w0=w1=1, j=w+h=h+2, and h<=w=2. For h=2 the two independent pair translations cannot both land in the one-dimensional W0, so a nonzero restriction-kernel label survives in the residual quotient; then v_res>=1, contradicting the necessary v_res=0 from the residual budget. For h=1, j=3, w=2, v=2 and m0=0. The residual label count is odd, so its restriction to K0 is injective (any nonzero kernel would make the count even). Its dimension is at most k0=d-1. The annihilator module for this one residual top coordinate has radical length <=2^(d-1)-1 by the elementary monomial estimate, hence q>=n/2. From (1), s>=q+w+h>=n/2+3, which is already inside the desired window s>=n-Q_pair(3)=n/2+1. Thus below that window no invariant lifts are possible.

Assume henceforth no invariant lifts. By the Frobenius dual embedding in the first checkpoint, the cocycle labels S are dual to the first radical layer E of an annihilator quotient module M over R=F_2[X] in its square-zero polynomial presentation. The top of M is V, dim w, and dim M>=nw-q. Pass to the associated graded for the augmentation ideal, writing beta:X tensor V->E for multiplication in degree one and D=dim positive radical of M. This passage preserves the degree-one pairing and dimensions. The full top monomial omega kills M: indeed the quotient Q of the original free embedding F of U has no free cyclic submodule, since U contains the full socle of F. A free cyclic submodule of Q would lift by freeness to a copy of R in F disjoint from U, impossible. Every nonzero ideal of R contains omega (the unique socle line), so omega Q=0. Under the Frobenius pairing, omega times each coordinate belongs to Q^perp, and hence annihilates its projected quotient M.

For a subspace Y<=V, dim l, the corresponding surjectivity Möbius term has valuation h0+binom(l,2) if nonzero, where h0=dim{s in S : Y s(K0)=0}. It is at least h+binom(l,2). Let S'=S intersect Hom(X,Ann(Y)); it is dual to the first radical of the projected annihilator quotient M/RY. Its radical length D' satisfies

    q+w+h >= n(w-l)+l+h-D'.                            (2)

By the lower-bound proof, every term has valuation at least w+h-1-m0. Thus a nonzero term of valuation <=v exists and must have valuation exactly v. Fix its Y.

If h0>=h+2, use the monomial estimate D'<=ceil(h0/d)(n-1). Since d>=h+2 (j>=3 and d>=2h), ceil(h0/d)<=h0-h-1. Thus D'<n(h0-h-1), and (2) implies m0+h0+binom(l,2)>=w+h, contradiction.

If h0=h+1, the space S' modulo S' intersect L_B has dimension <=1. We claim D'<=dim S'+1<=h+2. Indeed choose top coordinates of M/RY dual to the independent w_i used in its diagonal subcode, and extend to a basis. For a top generator y_i from a pair, the first derivative is of the form lambda_i(x)e_i+eta_i(x)z, where e_i is a dual coordinate of the subcode and z is the single extra dual parameter; other rows have derivative eta_i(x)z. For any rank-one derivative map all degree-two products vanish, by commuting variables and using x^2=0. For rank two, choose variables u,v with respective derivative coordinates (1,0),(0,1). Then u e_i=0, v z=0, u z=v e_i, and variables in the common kernel kill both e_i and z by commutation. Consequently x z=lambda_i(x)c_i with c_i=u z, and all degree-two products on this row are multiples of c_i. If two rank-two rows have distinct lambda_i, their independent covectors force x z=0 for all x. Otherwise degree two has dimension at most one; all degree-three and higher products vanish because the rank-two cyclic row has at most two surviving independent variables. This proves the claim even for dependent diagonal code coordinates. Now (2) gives q+w+h>=n(w-l)+l-2. For l>=2 or l=0 this implies m0+h0+binom(l,2)>=w+h; for l=1 equality can occur only if m0=w-2 and q+w+h>=n(w-1)-1. Then (1) forces s>=n-1, already inside the desired window.

It remains h0=h. Then the restriction kernel of S on K0 is exactly L_B, and the dual E0=span beta(K0,V) has codimension h in E. Also beta(K0,Y)=E0. The projection S' is a subcode of L_B, so D'<=h by the diagonal argument. Equality in (1)-(2) now requires

    l=1 or 2,  v=h+l-1,  m0=w-l,
    D>=nl+h-s,  beta(K0,Y)=E0.                        (3)

Indeed binom(l,2)-l=-1 only at l=1,2. The normalized count N0=N_surj/2^h is exactly the number of xi in E0^* making the affine row map

    f_xi:V -> K0^*,   f_xi(z)(x)=alpha_z(x)+xi beta(x,z)

injective, where alpha_z is the fixed affine row. Its valuation is l-1. We will prove the sharp radical bounds

    l=1: D-h <= Q_pair(j),
    l=2: D-h <= n+Q_pair(j).                           (4)

Together with (3), these imply s>=n-Q_pair(j) in both cases.

## 3. An elementary exterior-operator estimate

We record the algebra used below. Over any characteristic-two field K, let F be a linear operator on a vector space U. In the exterior algebra quotient by x wedge F(x), polarization gives x wedge F(y)=F(x) wedge y. Thus in each positive degree it is a quotient of the exterior power of U over K[t], with t acting by F: the balancing relation permits moving the polynomial action between factors, and alternating relations hold by construction. Explicitly, applying t to an alternating relation x wedge x gives F(x) wedge x=0, and applying it to x wedge F(x) gives F(x) wedge F(x)=0; hence the action is well-defined, also in higher degrees by balancing. This gives the usual universal alternating multilinear map over K[t].

For primary factor f of degree delta_f, let m_f be its total multiplicity, so its primary vector-space dimension is delta_f m_f. Different primary factors have zero mixed tensor products. In the f-primary module decompose into cyclic summands K[t]/(f^a_i); an exterior summand using a nonempty subset of distinct cyclic factors has dimension delta_f min a_i. Consequently the positive dimension is at most

    sum_f delta_f (2^m_f-1).                           (5)

Indeed min a_i<=product a_i and product_i(1+a_i)<=2^(sum a_i).

We also need the standard nonscalar cost. In ascending invariant factors of degrees a1<=...<=at with divisibility, the positive dimension is at most sum_i a_i 2^(t-i), by the same tensor calculation. If F is nonscalar, at least one degree is >=2. Splitting a nonunit degree into a new initial degree 1 and decrementing it increases the sum (choose the first nonunit degree), and can preserve a largest degree >=2 until the list is (1,...,1,2). This gives positive dimension <=2^(dim U-1), so the relation ideal has dimension at least 2^(dim U-1)-1. Modulo omega it has dimension at least 2^(dim U-1)-2. These bounds require no separability of F.

## 4. One generator: generic cyclic algebra with distinct switch eigenvalues

Suppose l=1 in (3), so N0 is odd. Over the purely transcendental field K=F_2(y coordinates), take y the generic top vector. Then beta(K0,y) is onto E0 over K, because it is onto for the original one-dimensional Y. On E/E0, the derivative of x_i in a direction with lambda_i(x_i)=1 and other lambdas zero is w_i(y)b_i, where b_i denotes the i-th coordinate functional on B, viewed in L_B^*=E/E0. Each w_i(y) is nonzero and the b_i span that quotient. Hence beta(X,y) is onto E. The positive radical of M_K is generated by y alone (graded Nakayama); identify its cyclic submodule with an exterior algebra quotient by ann(y). It has degree-one space E_K and positive dimension D.

Let Z={e in E: x e=0 for all x in X}, defined over F_2, of dimension zdim. These linear socle elements are isolated in the positive algebra. Put U'=E/Z, U0=image(E0) in U', u0=dim U0, z0=dim(E0 intersect Z). The quotient cyclic algebra by Z has positive dimension D-zdim and degree-one U'. For every top z, define F_z on U'_K by

    F_z(pi_y(x)) = beta(x,z) mod Z,   pi_y(x)=beta(x,y) mod Z.

This is well-defined: if beta(x,y) is in Z, x kills all E_K since E_K=beta(X,y); then x' beta(x,z)=x beta(x',z)=0 for all x', proving beta(x,z) is in Z. Further, pi_y(x) times F_z(pi_y(x)) is zero by x^2 z=0, and F_y=I. These are precisely the exterior-operator relations of Section 3. The subspace U0 is invariant under every F_z, since beta(K0,y) spans it and beta(K0,z) lies in E0.

We obtain a determinant degree bound on U0 from the actual finite affine count, without using a generic parity assumption. Let y0 be the original finite generator of Y, with beta(K0,y0)=E0. F_{y0}|U0 is invertible. Therefore beta(K0,z) mod Z factors through the surjection pi_0:K0->U0 defined by y0, with unique map F'_z=F_z|U0 (F_{y0}|U0)^(-1). For z in the base V this is defined over F_2, by uniqueness and the base-defined factorization; its matrix is linear in z. F'_{y0}=I. The determinant P0(z)=det F'_z is a nonzero homogeneous polynomial of degree u0 (take 1 if u0=0).

Since N0 is odd, sum over all xi in E0^* of the kernel size of f_xi, reduced modulo 2, is one. Equivalently sum over z in V of the parity of the number of xi with f_xi(z)=0 is one. Split E0 into U0 and E0 intersect Z, and K0 into a section of pi_0 and its kernel. For fixed values of xi on E0 intersect Z, the u0 equations on the section determine the remaining xi uniquely if F'_z is invertible and have zero or an even number of solutions otherwise. The remaining k0-u0 equations involve only the fixed socle parameters, because beta(-,z) mod Z factors through pi_0. Thus the parity function is P0(z) times a polynomial of degree <=k0-u0, obtained by summing products of the affine equation indicators over the socle parameters. On the Boolean cube, P0 has the same values as the product of its distinct irreducible factors. Let their total degree be R0. A polynomial of degree <w sums to zero over F_2^w by squarefree reduction and pairing on a missing variable. Hence

    R0+k0-u0>=w,   0<=e:=u0-R0<=d-j.                    (6)

Now choose coordinates in the generic field K with y as the first top direction and let F=F_z for a generic linear combination z of the other directions, over the corresponding rational function extension. Since F_y=I, the characteristic polynomial of F|U0 is P0 evaluated in coordinates T y+z, times a nonzero scalar. The distinct base irreducible factors remain irreducible under pure transcendental extension and invertible linear change. Each is of full T-degree equal to its homogeneous degree, since its evaluation on the generic y is nonzero. Gauss's lemma therefore preserves them as distinct irreducibles in the rational function field in T. The sum of their degrees is R0. This also handles inseparable factors.

On U'/U0, the images of the b_i are eigenvectors of F_z with eigenvalue w_i(z)/w_i(y): apply F_z to pi_y(x_i) and reduce modulo U0. These eigenvalues are distinct for distinct i in the generic field (the w_i are independent; their normalized differences are nonzero and vanish on y, hence nonzero on the complementary directions). The nonzero b_i images thus span distinct eigenlines. Write t1=dim(U'/U0)<=h; each primary factor of F on U0 gains at most one dimension, and only for linear factors. New factors from the quotient also have degree and multiplicity one.

Use (5). For a primary factor f on U0 of degree delta_f and multiplicity m_f, let epsilon_f be 1 if an extra eigenline with this factor occurs, otherwise 0. Epsilon_f=1 only if delta_f=1. The extra quotient lines at new factors each contribute at most one positive dimension. Since zdim=z0+h-t1, subtracting h from the total radical bound cancels new extra factors and leaves

    D-h <= z0 + sum_{f on U0} [delta_f(2^(m_f+epsilon_f)-1)-epsilon_f].

Put e_f=delta_f(m_f-1), so sum e_f=e. For epsilon_f=0 the summand is at most delta_f+4(2^e_f-1) (use delta_f(2^k-1)<=2^(delta_f k)-1). For epsilon_f=1 it is exactly 2+4(2^e_f-1). Superadditivity of 2^x-1 on nonnegative integers then gives

    D-h <= z0+R0+t1+4(2^e-1)
         <= k0+h-e+4(2^e-1)
         <= d-e+4(2^e-1)
         <= j+2^(d-j+2)-4 = Q_pair(j).

Here z0+u0=dim E0<=k0, k0+h<=d, and the penultimate expression is nondecreasing for 0<=e<=d-j. The argument includes U0=0 by empty sums. This proves the one-generator bound in (4).

## 5. Two generators: only a single pair can have a large radical

Suppose l=2 in (3), so v=h+1. Assume for contradiction D>n+h+Q_pair(j). We use the following elementary relation lemma over any characteristic-two field. In X tensor K^2 let R1 be a linear relation subspace for two top generators. If dim R1>=2 and R1 is not contained in X tensor a fixed one-dimensional top direction, then the R-submodule generated by R1 has dimension at least n. To prove this, if there are rank-one relations in two different top directions, their independent coordinate ideals each have dimension n/2. A rank-one (a,0) and rank-two (b,c) give a first-coordinate ideal of dimension n/2 and a second-coordinate projection of dimension n/2. Otherwise choose independent rank-two relations (a,b),(c,d') all of whose nonzero linear combinations have rank two; b,d' are independent, since otherwise a combination has second coordinate zero. The second projection then has dimension at least 3n/4, while multiplication of (a,b) by b gives the first-coordinate-only ideal generated by ab, of dimension n/4. These cases prove the lemma. Any quotient of R^2 with such relations has total dimension <=n.

Over a purely transcendental field take a generic pair y,z in V. Their K0-derivatives span E0, since the finite Y does; and their X-derivatives span E, because y alone covers the translation quotient as in Section 4. Thus the radical of M is generated by the generic pair. Let R1=ker(X^2->E) for these two tops. Its projection to (X/K0)^2 is exactly the kernel of the translation map there, since all E0 derivatives are covered by K0^2. The projection has dimension 2a-h. In particular dim R1>=2a-h>=h. If R1 has dimension >=2 it must be in a common rank-one top direction by the relation lemma and our assumed large D. Its projected dimension is then <=a, forcing a=h=m. In that case the b_i in the translation quotient are independent, and the projected relation space is the direct sum of the lines on each pair coordinate with ratio w_i(z):w_i(y). These ratios are distinct generically. If h>=2 this contradicts a common rank-one top direction. If a>1 with h=1, the dimension 2a-h>a also rules out a common direction, and is already >=2. If dim R1=1 then 2a-h<=1 forces a=h=m=1. We conclude in every case of large D that

    a=h=m=1,   w=j-1,   dim K0=d-1.                      (7)

Return to the actual finite Y. If it sees no translation quotient, the submodule RY contains E0 but not the translation line. Its quotient M/RY has first radical dual a subcode of L_B and all higher radical layers zero, so its positive dimension is one. Thus RY still has positive dimension D-1>n+Q_pair. Its linear relations project onto all of (X/K0)^2 (dimension two), since K0-derivatives span E0 and there is no translation quotient on Y. Such relations cannot lie in a common rank-one top direction, contradicting the relation lemma. Hence finite Y sees the translation line and generates all the radical. Its R1 is nonzero, with projection onto the one-dimensional translation kernel line. By the relation lemma, R1 is either in one common rank-one direction, or is one line of rank two. This avoids any counting argument over a generic infinite field.

### 5.1 Common rank-one direction

Choose finite top basis so R1=U1 tensor y1 for some nonzero subspace U1<=X, dim t1>=1. Before extra homogeneous relations the two-top quotient is

    B0=R/(U1) direct sum R/(omega).

Its radical length is n+2^(d-t1)-3. The additional relation kernel K of B0->RY therefore has dimension <2^(d-t1)-h-Q_pair(j)-3<n/2-2. For any other top z, its derivative projected onto the second free degree-one block gives a linear map F_z:X->X. The relations x^2 z=0 imply that the projection of K to this second block contains the exterior relation ideal of x wedge F_z(x), modulo omega. If F_z is nonscalar, Section 3 gives dimension >=n/2-2, contradiction. Thus every such F_z is scalar. Subtract its scalar multiple of y2 from z; the y2 row now varies over full X^*, independently of all other rows, with fixed affine shift. For fixed independent other w-1 rows on K0, the number of completions is

    2^(d-dim K0) (2^dim K0 - 2^(w-1)),

and is zero for dependent other rows. Its valuation is d-dim K0+w-1=w=j-1. If j>=4 this implies v>=3, contradicting v=h+1=2. If j=3 then Q_pair(3)=n/2-1, so the original upper radical length n+2^(d-t1)-3<=n+n/2-3 already contradicts D>n+h+Q_pair. Thus this case is impossible.

### 5.2 A sole rank-two line

Choose the finite top basis with y1 killed by the pair row and y2 having pair row one. Since the translation-kernel projection of R1 is a line, write its generator as x1 y1+x2 y2, where lambda_1(x1)=1 and x2 is nonzero in K0 (rank two). Split X=span(x1,x2) direct sum X', with X'<=K0. Put m'=d-2. The quotient before extra relations is

    B0=Lambda(X') tensor C,

where C has degree-zero basis y1,y2 and degree-one basis a'=x2 y1, b'=x1 y2, c'=x1 y1=x2 y2. Products of x1,x2 on C1 vanish and omega is already killed. Thus dim B0=5n/4. The extra relation kernel K has dimension <n/4-h-Q_pair(j)-2<n/4-2. In particular j>=5, since Q_pair(3)=n/2-1 and Q_pair(4)=n/4 would already contradict D<=5n/4-2. Let K' be its projection to Lambda(X') tensor C0 modulo C1. Multiplication by x1 injects this projected space into the C1 part of K (x1 is injective on C0 and kills C1), so dim K>=2 dim K'.

For an additional top z, the X'-derivatives projected onto X' tensor C0 give two endomorphisms of X'. The relations x^2 z=0 imply their exterior derivative ideals appear in the corresponding projections of K'. If either operator is nonscalar, the nonscalar estimate gives dim K'>=2^(m'-1)-1=n/8-1, contradiction. Further, for s' in span(x1,x2), a nonzero component of beta(s',z) in X' tensor C0 yields via x beta(s',z)=s' beta(x,z) for all x in X' an ideal in one projection of K' generated by x wedge a0 for nonzero a0 in X'. Its dimension is also 2^(m'-1)-1 (all monomials using a0 and at least one other variable). This too contradicts the kernel bound. Subtracting scalar combinations of y1,y2, all extra top derivatives now lie in C1.

By the full-radical property and the single linear relation, E0=beta(K0,Y)=(X' tensor C0) direct sum span(a',c'); the parameter on b' is the translation parameter, invisible on K0. Fix the two parameters of a',c' in E0^*. Then all w-2 extra affine rows on K0 are fixed; the two generating rows vary independently in affine translates of U'=ann(x2) in K0^*, of dimension d-2. If the extra rows are dependent there are no completions. Otherwise their span has dimension w-2>=2, since j>=5 and w=j-1. It intersects U' in dimension at least one (codimension one). On passing to K0^* modulo that span, each possible ordered pair of generating rows has a multiplicity divisible by four, from the two independent kernels of the quotient map on U'. Hence the normalized count N0 is divisible by four. This contradicts v_2(N0)=1. This eliminates the sole rank-two case and proves the two-generator bound in (4).

## 6. Exact minimum and remaining scope

Sections 2-5 give s>=n-Q_pair(j) whenever a permuting faithful orbit attains its one-unit lower endpoint. For h=0 use the prior A39 binary affine residue exclusion with Q_sym(j). For any minimizing J, Q_eff bounds both possible kinds of core; if no repeated prime exists, no permutation core can occur. If B_J>b, its lower endpoint is already >=r-L+b. Thus for s<n-Q_* every contribution is divisible by 2^(r-L+b) (or 2^r if smaller), while the previous checkpoint provides regular-module witnesses for that upper endpoint. For s>=n-Q_*, choose a maximizing minimizing vector J, which has no proper minimizing subvector because Q_sym(j-1)>Q_pair(j) and both functions decrease; the paired or symmetric block witness attains r-L+b-1 exactly. The plateau L<b and full-c case b>c were settled before. This completes the stated exact binary theorem.

[Lean arithmetic](../sims/BinaryExact27.lean) checks eleven named numerical declarations with standard axioms only. [Exact diagnostic](../sims/check_binary_exact27.py) passes 3,326 randomly generated graded-module checks (2,329 one-generator, 997 two-generator, 168 parameter configurations, max excess 0 and -3), 2,500 diagonal-plus-one radical computations, and 25,459 primary-factor optimization checks, seed 2703. The analytical proof, not sampling, establishes the general result.

The remaining source classes are genuinely different: dependent character families, nonsimple primary components, repeated isotypic multiplicities, or non-elementary acting quotients. The current theorem does not address these. The first two proofs and this proof are author-level and should be independently reviewed, especially the new generic cyclic argument (Section 4) and the finite-vs-generic two-generator relation reduction (Section 5). No original problem count or external-priority promotion.
