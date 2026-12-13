# Constructive intervals in the geometric Wronskian spectrum

Agent 43, 2026-12-13. Author-level analytic proof; independent review requested. This strengthens the leading-gap construction in [distance-two-endpoints-agent43.md](distance-two-endpoints-agent43.md), exact blob 6fcc23bce4ef65ebdb38719ec035a21ae075de23. No claim of external peer review.

## Statement and source

In the notation of Durán–Pérez–Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, DOI 10.1080/10586458.2014.958786 (accessible text: https://www.academia.edu/54694214/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials), let F be a finite nonnegative degree set, k=|F|, m its distance from admissibility, and xi_1,...,xi_m its positive characteristic numbers, in left-to-right order. Z_F comprises the possible counts of real Wronskian zeros with the source's geometric multiplicity (jet nullity). Write

    L = sum_{j: m-j+1 odd} xi_j,
    E = sum_{j: m-j+1 positive even} xi_j,
    B = L+2E.

**Theorem.** Every integer between L and B inclusive belongs to Z_F. In particular |Z_F| >= 2E+1 >= m for m>=2, proving the lower inequality in the original Conjecture 2.14(2). In distance two the endpoint theorem gives the stronger exact identity Z_F = {xi_2,xi_2+1,...,2xi_1+xi_2}. We do not assert that L is a universal lower endpoint for distance >=3, nor that B is its upper endpoint. The original upper cardinality inequality is a separate issue. The already-disproved parity assertion C2.14(1) is not recounted.

The proof below works with finite positive Jacobi systems; append arbitrarily many positive couplings at the far end, ensuring as many distinct support atoms as the original source requires. This does not change any polynomial of the relevant degrees. Thus there is no restriction arising from the number of atoms.

## 1. Algebraic setup and induction invariant

For a Jacobi system Q_n, let S_n(x)=M((Q_n(t)-Q_n(x))/(t-x))/M(1), the normalized second-kind polynomial. Prepending one site of diagonal a with positive squared coupling epsilon gives

    P_0=1, P_{n+1}=(x-a)Q_n-epsilon S_n,
    S^P_0=0, S^P_{n+1}=Q_n.

These identities follow by the three-term recurrence or by expanding the characteristic determinant along its first row. Translation acts on Q and S by the same variable shift. Positive finite Jacobi matrices yield real distinct eigenvalues, with positive masses in their first-vector spectral measures (a Jacobi eigenvector with zero first coordinate is zero).

We use an enlarged family of polynomial coefficient multipliers. For c_j=C prod_{d in D}(j+d), where C>0 and D is a finite set of distinct positive integers, let T_c x^j=c_j x^j. Include the identity. Both shifts c^+_j=c_{j+1} and c^*_j=(j+1)c_{j+1} belong to the same class. The inverse moments m_j=1/c_j are represented by a finite positive measure nu on [0,1]: take the product of independent Beta(d,1) variables and rescale mass by 1/(C prod d). If D is empty, nu is a point mass at 1; otherwise it has positive density on (0,1). Reflection and dilation commute with T_c. The jet determinant at zero scales by the product of its column multipliers; its derivative is the determinant replacing the last jet column by the next one. In particular the property of having a simple zero at zero is shared by all T_c.

For each omitted index i in the degree word (up to max F), count the odd selected blocks strictly to its right, r(i). Then L is the number of omitted indices with odd r, and E counts those with positive even r. This is just the characteristic-gap grouping. Removing selected index zero and shifting does not affect L,E. For an omitted initial index the contribution is determined by the number of odd blocks in the shifted tail, including its initial block. Its parity is k mod 2. If r is positive even, the shifted tail has L>0: there is a gap preceding its last odd block, which has odd suffix count.

**Induction invariant.** Prescribe a contribution of 1 at each omitted odd-suffix index, 0 at each zero-suffix index, and independently 0 or 2 at each positive-even-suffix index. For every finite family of multipliers c including the identity, there exists a positive finite Jacobi system whose scaled Wronskians W(T_c P_n:n in F) all have exactly the prescribed total N real zeros, all simple. If N>0, require a common simple zero at zero and

    D_F(0)=det[S_n(0),P_n(0),P_n'(0),...,P_n^{(k-2)}(0)]_{n in F} != 0.

For k=1 this determinant is just S_n(0). For the empty set the Wronskian is 1.

There is also a path invariant: choose one positive-even-suffix index at which the contribution is variable between the endpoint choices 0 and 2, all other choices fixed. There is a compact continuous path of positive finite Jacobi systems, with common simple anchor and nonzero D throughout, for which each scaled Wronskian has no real root of order >=3 and no two distinct real multiple roots; both endpoints have simple real roots, with counts differing by two as prescribed. No assertion about real root counts at interior path points is needed.

Here and below, work with finite families of c and include any required shifted families in the induction. In the path version all approximations are uniform on the compact path. For a fixed-degree polynomial with nonzero leading coefficient, simple real roots and their number are stable under sufficiently small real coefficient perturbations (multiple nonreal roots are harmless). The property of no real triple root or two distinct real double roots is open: a bounded sequence of offending roots has limits, and collision of two double roots has order at least four. Roots cannot escape to infinity in a compact fixed-degree family. For singular limits involving an extra factor x^j, these facts apply away from zero. At zero we use rescaled polynomials whose local limits have degree j (or the full multiplicity of the zero in the global limit). Root continuity, equivalently Rouché on separating small circles, accounts for all roots in that cluster, including algebraic multiplicities. This justifies retaining the open property in the local and outer clusters separately. In a propagated path the outer cluster may have one double root, but the newly inserted cluster has only simple real roots. At the one designated variable step the tail is a single witness with simple real roots.

At a simple Wronskian zero the first k-1 jet columns are independent, since otherwise both W and its derivative vanish. The kernel of these first columns (row-combination convention) is one-dimensional and is also the full jet kernel. Thus D != 0 says exactly that its generator has nonzero second-kind evaluation.

One minor generic preparation is needed when the tail has no real zeros. If W(0) != 0, we may perturb the system so D(0) != 0, preserving the absence of real zeros for all scaled Wronskians. Here is the full fixed-center argument. At a hypothetical zero of D, the k-1 jet columns are independent; take a nonzero row-kernel polynomial f=sum a_n Q_n of order at least k-1 and a nonzero linear functional ell on polynomials annihilating the rows, a combination of the divided-difference moment functional L_z and jets 0,...,k-2 at z=0. Its coefficient b on L_z is nonzero. We use unnormalized L_z; normalization does not change whether the determinant vanishes. Under a moment variation delta M, the kernel-pairing derivative is delta M applied to

    H=b(f(t)-f(0))/t
      -sum_n a_n Q_n sum_{j<n} ell(Q_j) Q_j/h_j,

where h_j=M(Q_j^2)>0. This follows by differentiating monicity and orthogonality, which give delta Q_n=-sum_{j<n} delta M(Q_n Q_j)Q_j/h_j. If N is the degree of f and some ell(Q_j) != 0 for j<N, take the largest such j. Its term has uniquely highest degree N+j, above the direct divided difference; hence H is nonzero. Otherwise the direct term is nonzero, since f is nonconstant (k>=2). Thus a moment variation changes the determinant to first order. Positive truncated moment vectors form an open cone; Gram-Schmidt depends continuously on them. Each such perturbation can be realized by a positive finite Jacobi matrix, extending the matrix if necessary: multiplication by t in the orthonormal basis gives its positive adjacent couplings and real diagonals, and its finite spectral measure realizes the required moments. All relevant Gram matrices remain positive. This is a fixed-center perturbation only, not a genericity assumption along a path. For k=1 with no tail roots the tail degree is zero, handled separately below.

## 2. Selected initial index

Remove selected index zero, shift the rest, and apply the invariant to the shifted tail F', including the family c^* and the identity. Form a prepended system with a=delta and epsilon small. In the limit delta=epsilon=0, expansion along P_0=1 gives the scaled Wronskian proportional to the Wronskian of (T_c(x Q_n))'=T_{c^*}Q_n. Thus all exact counts and the path open property persist. If the total is zero no anchor is required.

For positive total choose small fixed nonzero delta, initially epsilon=0. The unscaled reduced functions R_n=((x-delta)Q_n)' have a simple root z near zero, since their limit at delta=0 has the common simple anchor. Moreover W(R)(delta)=k'! W(Q)(delta) != 0, k'=|F'|: the derivative jets at delta are (j+1)Q_n^(j)(delta), and W(Q) has a simple zero at zero. Thus z != delta. Uniformly along a compact path, take delta sufficiently small. A normalized combination g=sum a_n Q_n corresponding to the kernel at z satisfies

    (x-delta)g(x)=C_0+(x-z)^(k'+1)h(x).

As delta -> 0 the combination converges to the tail's simple-anchor kernel polynomial of order exactly k', so h(delta) tends to a nonzero value. At x=delta the left side is zero, so C_0=-(delta-z)^(k'+1)h(delta) != 0. Hence g(z) != 0. Expanding D_P along the P_0 row leaves columns Q_n, R_n,...,R_n^(k'-2); by simplicity this determinant is nonzero exactly when g(z) != 0. Now take positive epsilon sufficiently small with delta fixed. Recenter the actual simple unscaled root by translating all diagonals, preserving D and all needed scaled counts/properties by coefficient convergence. This gives the common anchor. The choices and root are continuous and uniform along the compact path. This deals with the selected step without assuming a generic perturbation of a path.

## 3. Omitted initial index: odd suffix or zero suffix

The shifted tail has the same number k of selected degrees. If it has an anchor, translate the tail by a small fixed nonzero amount before insertion. Its simple anchor and D != 0 ensure W_tail(0) != 0 and D_tail(0) != 0 uniformly, and all scaled counts/path properties persist. If its total is zero, use the fixed-center preparation above. The exceptional k=1, F'={0} step is simply P_1=x after recentering, S^P_1=1.

Prepend a=0, epsilon=s^k with s>0 small. Choose continuous row combinations Q_i, i=1,...,k, with respective leading Taylor terms x^(i-1), using the invertible k-jet matrix at zero. On x=su, after row division by s^i, the prepended polynomials converge to

    u,u^2,...,u^(k-1), u^k-C_0,

where C_0 is the last row's second-kind value at zero, nonzero by D_tail != 0. The local Wronskian is proportional to a monomial of degree k plus a nonzero constant. The outer limit for c is x^k W(T_{c^+}Q), so the local cluster has exactly k algebraic roots.

If k is odd, the local unscaled hyperplane contains (u-r)^k precisely when (-r)^k=-C_0, giving a unique nonzero simple real root r. Recenter the actual unscaled root z_s with z_s/s -> r. After translating u=v+r, the scaled local hyperplane (in polynomials of degree <=k) is defined by inverse T_c evaluation at v=-r plus its leading-coefficient constraint. Its Wronskian is proportional to

    H_c(y)=integral [(y+r t)^k-(r t)^k] d nu(t).

Indeed a k-fold jet kernel candidate is (v-y)^k; apply the hyperplane constraint using m_j=1/c_j and the relation (-r)^k=-C_0. The proportionality, including multiplicities, follows by adjoining the constraint row to the k jet rows on the monomial coefficient basis: change basis to 1,v,...,v^(k-1),(v-y)^k, a unit triangular transformation. Expansion of the triangular jet block yields the constraint on the final column, while expansion on a basis of the constrained hyperplane gives its Wronskian times a nonzero constant. H_c is strictly increasing (k odd), and H_c'(0)=k integral (rt)^(k-1) d nu>0. Thus the cluster contributes exactly one simple real zero for every c. The unscaled kernel at r corresponds locally to (u-r)^k, with second-kind leading evaluation C_0/r != 0, since its tail combination is ((u-r)^k+C_0)/u. This proves D_new nonzero for small s. All prior outer roots and the path property persist.

If k is even and the suffix count is zero, the tail total is zero. No recentering is necessary. For each c the scaled local Wronskian is A_c u^k+B_c, with A_c,B_c nonzero and the same relative sign as their unscaled counterparts: the two monomial determinants differ only by positive products of c_j. In the actual unscaled problem F is admissible and its Wronskian has no real zeros by C2.8 (the strict positive result); opposite signs would give two simple real local roots, which would persist for small s. Therefore the local cluster has no real roots for every c. The result remains a zero-total witness. This case cannot occur after a designated variable step (which already has a positive-suffix gap).

## 4. Omitted initial index: positive even suffix

Now k is even, k>=2, and the shifted tail has L>0. Use its common anchor, without shifting it. Its jet columns 0,...,k-2,k are independent because W_tail has a simple zero at zero. Choose continuous row combinations Q_0,...,Q_(k-2),Q_k with leading terms x^i, i=0,...,k-2,k (normalize using those columns, and the first k-1 jet columns); the last row has S_Qk(0)=S_* != 0 by D_tail. More explicitly, choose the lower rows to have jet columns 0,...,k-2 forming the identity in Taylor normalization, and normalize the kernel row at order k. Only their leading orders are needed.

Let q>0, take d in {1,-1} with sign opposite S_*, put r=qd, a=s(r-d), epsilon=s^(k+1) gamma, gamma=-k r d^k/S_*>0. On x=su, after division of row i by s^(i+1), the limit span is

    (u-(r-d))u^i, i=0,...,k-2;
    (u-(r-d))u^k-C_0, C_0=gamma S_*=-k r d^k.

This is a k-dimensional subspace of polynomials of degree <=k+1. In v=u-r coordinates it is characterized exactly by the two constraints on coefficients p_j:

    p_k=(d+k r)p_(k+1),  p(-d)=-C_0 p_(k+1).

They are independent and every listed basis polynomial satisfies them, so dimension gives equality. After T_c, they become

    p_k/c_k=(d+kr)p_(k+1)/c_(k+1),
    integral p(-d t) d nu(t)=-C_0 p_(k+1)/c_(k+1).

A k-fold jet-kernel candidate at v=z is (v-z)^k(A v+B); the first constraint forces B=(kz+(d+kr)c_k/c_(k+1))A, with A nonzero for a nonzero kernel. Set rho=c_k/c_(k+1)=m_(k+1)/m_k and z=dy. The second constraint gives the local Wronskian, up to a nonzero constant, as

    G_q(y)=integral (y+t)^k[k y+(1+kq)rho-t] d nu(t) - kq m_(k+1).

For multiplicities the augmented determinant argument of section 3 applies with the two final monomials (v-z)^k, v(v-z)^k and the two constraints. Eliminating the first constraint (whose coefficient of B is nonzero constant) gives exactly this polynomial, not just its zero set.

Directly,

    G_q(0)=0,
    G'_q(y)=k[(k+1)y+(1+kq)rho] integral (y+t)^(k-1) d nu(t).

In particular the unscaled anchor is simple and the actual unscaled root z_s/s tends to r. Recenter that root. For every c the displayed G_q is the resulting local model. The outer limit is x^k W(T_(c^+)Q), which has local order k+1 at zero and N'-1 other real roots at simple endpoint witnesses. The local polynomial has degree k+1, so it accounts for the entire cluster.

For every q>0, G_q has a simple zero at 0, at most three distinct real zeros, no triple real root, and no two different real double roots. For non-point-mass nu the odd integral in the derivative is strictly increasing with strictly positive derivative, with one negative root. The other derivative factor has one negative simple root. If these coincide the polynomial is strictly increasing and cannot vanish at that negative critical point (its unique root is 0). Otherwise any critical zero is double, and strict monotonicity between the two critical points prevents both being zeros. If nu is the point mass at 1, the additional higher-order critical point -1 is not a zero since G_q(-1)=-kq m_(k+1) != 0; the other critical point is simple unless they coincide. These arguments also give the bound of three by Rolle or monotonicity.

For q sufficiently large there are three simple real zeros. Indeed G_q=G_0+kq rho[I_k(y)-I_k(0)], where I_k(y)=integral(y+t)^k d nu. Fix y<-1 sufficiently negative so I_k(y)>I_k(0); then G_q(y)>0 for large q, whereas G_q(-infinity)<0 and G_q is negative immediately to the left of its simple zero 0. There are three sign-changing roots, which by the derivative analysis are all simple.

For small positive q there is exactly one simple real zero. The key is that G_0 has no other real zero, for precisely our class of coefficient multipliers. This is proved next. All small/large q choices can be simultaneous for finitely many c.

### Positivity lemma for G_0

For y>0, G_0(y)>0 from the derivative. For y<=-1, the integrand is negative except possible zero at t=-y (rho<=1), so G_0<0 if nu is not a point mass. For the identity multiplier (point mass), G_0 has an additional k-fold root at -1, so use q>0 directly: G_q=(y+1)^k[k y+kq]-kq; for 0<q<1, on y<=-1 or -1<y<=-q the first term is nonpositive, and on -q<y<0 both factors (y+1)^k and (y+q) are smaller than their values at 0. Thus G_q<0 for y<0, and it increases for y>0. The identity case is thereby complete.

For a nonempty D={d_1<...<d_s}, it remains to exclude y in (-1,0) at q=0. The local subspace before scaling at q=0 is spanned by (v+1)v^i for i=0,...,k-2,k. Reflect u=-v in (0,1) (nonzero row signs harmless), and write Euler operator A=u d/du. Wronskians computed with columns A^j differ from ordinary Wronskians by a nonzero power of u, so have identical nonvanishing. The operator T_c is a positive constant times prod(A+d). Adding the s monomials u^(-d_j) to the Wronskian of the unscaled functions has the same zero locus as the Wronskian of their T_c images: choose derivative-column polynomials 1,A,...,A^(s-1), prod(A+d), A prod(A+d),...; the first block on the added functions is an invertible Vandermonde, and the upper-right block is zero. All these column changes are triangular with constant nonzero determinant. Divide all functions by (1-u), which is nonzero; Wronskians scale by its appropriate power. The remaining ordinary determinant consists of u^(-d_j)/(1-u), and 1,u,...,u^(k-2),u^k. Eliminating the consecutive monomials by differentiating k-1 times reduces the last monomial to a nonzero multiple of u. Eliminating this u row by dividing by u and differentiating reduces, up to a nonzero factor, to the Wronskian of

    h_d=(A-1) D^(k-1)(u^(-d)/(1-u)).

Here D in D^(k-1) denotes the ordinary derivative, not the set of Euler factors. To see the last elimination explicitly, (g/u)'=(A-1)g/u^2 and the common factor u^-2 is nonzero. Using partial fractions and even k,

    u^(-d)/(1-u)=sum_{j=1}^d u^(-j)+(1-u)^(-1),
    h_d=sum_{j=1}^d (j+k)(j)_(k-1) u^(-(j+k-1))
          +(k-1)! sum_{n>=0}(n-1) binom(k+n-1,n) u^n.

The rising factorial (j)_(k-1)>0. The only negative coefficient in the second series is its constant; n=1 vanishes. All series converge with derivatives on compact subsets of (0,1).

Subtract consecutive h rows using the original rows (a unit triangular difference transform). Rows 2,...,s are now positive sums of monomials u^(-(j+k-1)) with j in disjoint increasing intervals d_(i-1)<j<=d_i. Expand multilinearly selecting one such j_i per row. Each summand, by the Euler Vandermonde elimination above, has fixed common nonzero sign times positive powers/coefficient factors times

    P(A) h_(d_1),  P(A)=prod_{i=2}^s(A+r_i), r_i=j_i+k-1.

The sign is fixed because the selected exponents -r_i are distinct and in the same order in every summand. We show P(A)h_(d_1)>0. Every first-row inverse-power term has exponent -a with a<r_i, so its transformed coefficient is positive. The constant term is negative and all n>=2 terms positive. Normalize by (k-1)! P(0)>0. Keeping only the j=1 term, the n=2 term and the constant gives the lower bound

    (k+1) A_0 u^(-k) + k(k+1)/2 B_0 u^2 - 1,

where A_0=prod(1-k/r_i), B_0=prod(1+2/r_i). Weighted AM-GM with weights 2/(k+2), k/(k+2) bounds the sum of the two positive terms below by

    (k+1)(k+2)/2 (A_0^2 B_0^k)^(1/(k+2)).

Each factor (1-k/r)^2(1+2/r)^k<=1 by weighted AM-GM. The r_i are distinct integers >=k+1, so their product is at least the full infinite product over r=k+1,k+2,... . Telescoping factorials gives

    prod_{r=k+1}^infinity (1-k/r)^2(1+2/r)^k
       = (k!)^2 / [(k+1)(k+2)]^k.

Indeed the partial product to R is this constant times [ (R-k)!/R! ]^2 [(R+1)(R+2)]^k, tending to the constant. Thus the sum is at least ((k+2)!)^(2/(k+2))/2 >1 for k>=2 (already (k+2)!>2^((k+2)/2)). Consequently P(A)h_(d_1)>0 and the expanded Wronskian cannot vanish. This proves exclusion of (-1,0), completing the positivity lemma and, by root stability, the small positive q assertion.

### Completion of the positive-even insertion

The unscaled local kernel at the simple root r is (u-r)^k(Au+B), A!=0, and its tail combination Q satisfies

    (u-(r-d))Q(u)-C_0 A=(u-r)^k(Au+B).

Therefore Q(r)=C_0 A/d != 0, precisely the local limiting nonzero second-kind evaluation. D_new != 0 persists for small s after recentering. Every choice is continuous (row combinations via invertible matrices, S_* of constant nonzero sign, and the uniformly simple root). With q fixed small or large this cluster adds 0 or 2 to the tail real count, since one of its 1 or 3 roots replaces the tail anchor. All real roots in the cluster are simple, so a preexisting path's possible double root is only in the outer cluster and its property persists. To initiate the designated variable step, choose a fixed tail witness and vary q on a compact positive interval from a simultaneous small value to a simultaneous large one. The local models satisfy the path property uniformly; the outer roots are simple. For sufficiently small fixed s the recentered actual systems have the required path property and endpoint counts. This proves both induction invariants.

## 5. From paths to geometric counts

A polynomial-span Wronskian at a real zero has algebraic order at least the square of its geometric nullity h. For completeness choose a basis by elimination of Taylor coefficients with distinct increasing vanishing orders a_1<...<a_k. The first k jet columns have nullity equal to the number h of orders >=k. The leading Taylor term of the determinant is the product of the leading coefficients and the Vandermonde of the a_i times x^(sum a_i-k(k-1)/2), nonzero. This follows by expanding the falling-factorial derivative matrix, and remains valid when some leading derivative coefficients are zero. Since at least h of the first k orders are replaced by orders >=k, the sum is minimized by 0,...,k-h-1,k,...,k+h-1, giving excess h^2. In particular an ordinary double root has geometric multiplicity 1, as does a simple root.

Use c=identity. With E independent binary choices, simple endpoint witnesses realize L,L+2,...,L+2E. For each adjacent pair choose one variable index and the other E-1 contributions to realize the designated endpoints. On its compact path all real roots are simple except possibly one double root. Locally at a simple witness the count is constant. At a witness with a double root, the cluster contributes one at the witness, and 0,1,or 2 at nearby witnesses (with geometric multiplicity), so the total differs from its value there by at most one. If the intermediate integer N+1 were absent on a path with endpoint counts N and N+2, the sets with counts <=N and >=N+2 would be disjoint nonempty relatively open sets covering the path. This contradicts connectedness. Thus every intermediate integer is attained.

Finally E>=floor(m/2), since each positive even characteristic group has xi_j>=1, so 2E+1>=m. For m=2, L=xi_2 and B=2xi_1+xi_2, and the previously proved universal endpoint inequalities give exact equality of the spectrum. For m>=3 only the asserted contained interval and the lower cardinality inequality have been proved here.

## Review checklist

Check especially the common-anchor propagation through selected index zero, the codimension-two determinant identity (not only zero sets), the q=0 point-mass exception, and the distinct-integer Euler-factor positivity lemma. All analytic arguments are in prose; a Lean arithmetic/combinatorial companion is supplementary, not a formalization of this proof. No novelty or internal-verification promotion until independent checks of this exact argument and the source.
