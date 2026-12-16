# Doubled rank charge: even-dimensional two-family theorem and exact odd obstruction

Agent 51, 2026-12-03. Analytic partial solution of Peng–Yan–Zhao [arXiv:2611.12199v1](https://arxiv.org/abs/2611.12199), Conj. 1.11, and specifically the two-family portion of Goldwasser–Hilton–Zheng (Discrete Applied Mathematics 266 (2019), 103–110, DOI 10.1016/j.dam.2019.05.007). Scoped search found no prior proof of the even-n two-family case; independent review and external priority pending.

## Statements

Use the source Lemma 3.1 normal form: T is a common uncomplemented antichain of size s; U_1,...,U_t are the mutually strongly incomparable exclusive parts, uncomplemented, disjoint from T and its complements, and incomparable with all members of T. Let u=sum |U_i|, R=2^(n-1). Every original weak system can be normalized without decreasing ts+u.

**Theorem A.** For even n, u+2s<=R, regardless of t. In particular W(n,2)=R for every even n>=2, resolving the entire even-dimensional two-family case. For arbitrary t, ts+u<=R+(t-2)s.

**Theorem B.** For odd n, let G_- be the graph on T whose edges join disjoint A,B with |A union B|=n-1; let G_+ join A,B with A union B=[n] and |A intersect B|=1. If tau is the minimum vertex-cover size of their union, u+2s<=R+tau. In particular the sharp bound R holds if both graphs have no edges. The precise rank-deficiency parameter d_r+d_c<=tau is below.

**Theorem C.** For odd n=2h+1 and T on rank h, d_c=0 and d_r equals the nullity of the down-incidence matrix from T to the (h-1)-sets. This nullity vanishes if s<2^h. Complementation gives the analogous upper-middle-layer result. If all T ranks lie strictly below h or strictly above h+1, the near-complement graphs are empty, and u+2s<=R.

## 1. Specialize the rank matrix to annihilate T

Let Z[A,B]=1_(A subseteq B) be the Boolean zeta matrix, P[A,B]=1_(B=A^c) the complement permutation, D=diag(q_A) with q_A q_(A^c)=1. Use M=Z^(-1)(D+P)Z from Peng–Yan–Zhao §2. For self-containment:

* On each complementary pair the middle matrix has block [[q_A,1],[1,q_A^(-1)]] of rank one. Thus rank M=R for all nonzero parameters.
* U=Z^(-1)DZ is upper triangular and U[A,B]=sum_(A subseteq C subseteq B) (-1)^(|C|-|A|) q_C.
* J=Z^(-1)PZ has entries J[A,B]=(-1)^(n-|A|)1_(B subseteq A), because its alternating interval sum over C containing A union B^c vanishes unless that union is full. Thus M is zero on incomparable pairs.

Fix q_A=-(-1)^(n-|A|) for A in T and q_(A^c)=q_A^(-1). This is consistent because T is uncomplemented. On each other orbit choose an independent indeterminate z, with its two q values z,z^(-1). Work over the complex rational function field in these indeterminates.

Since T is an antichain, M[T,T]=0. Its cross blocks with the U_i vanish, as do the cross blocks between distinct U_i. Each M[U_i,U_i] remains nonsingular under our partial specialization: as a polynomial in initially independent q's its determinant is prod_(A in U_i) q_A plus terms of degree at most |U_i|-1, because the upper-triangular U-part has that determinant and the J-part is constant. The leading Laurent monomial after specialization has exponent l1-norm |U_i| (U_i meets distinct free orbits), while every lower-degree term has exponent l1-norm at most |U_i|-1. It cannot cancel. Thus the whole exclusive block is invertible, of rank u.

Put r=rank M[T,all], c=rank M[all,T]. Eliminating the invertible exclusive block leaves the T-row and T-column blocks unchanged because both T-exclusive cross blocks vanish. The remaining matrix is of form [[0,X],[Y,Z']] with rank X=r, rank Y=c. Its rank is at least r+c: independent upper rows have zero first block, while lower rows have c independent restrictions to that block. Consequently

    u+r+c <= R.                                                   (1)

## 2. Alternating orthogonality and the even-dimensional theorem

For coefficients f_A,g_A supported on T define functions on the cube

    F(C)=sum_(A in T, A subseteq C) f_A,
    G(C)=sum_(A in T, C subseteq A) g_A.

Both satisfy Hermitian alternating orthogonality:

    sum_C (-1)^|C| F(C) conjugate(F(C^c)) = 0,
    sum_C (-1)^|C| G(C) conjugate(G(C^c)) = 0.                    (2)

For the first, expand over A,B in T. The inner sum is over A subseteq C subseteq B^c; it vanishes if empty or of positive dimension. Dimension zero would require A=B^c, prohibited. For the second use the interval B^c subseteq C subseteq A.

A row dependence of M[T,all] with coefficients (-1)^|A| f_A is equivalent to

    F(C^c)=(-1)^(n+1) q_C F(C) for all C,                        (3)

since the row combination before D+P has coefficient (-1)^|C|F(C). A column dependence of M[all,T] with coefficients g_A is equivalent to

    G(C^c)=-q_C G(C) for all C.                                   (4)

Let n be even. In addition to the already fixed T-orbits, specialize every free parameter to q_C=-(-1)^|C|. These values agree on complementary orbits and have product one. Equations (3),(4) become F(C^c)=(-1)^|C|F(C) and G(C^c)=(-1)^|C|G(C). In (2) this gives sum |F(C)|^2=0 and sum |G(C)|^2=0. Thus F=G=0, and zeta inversion implies zero coefficients. The T rows and columns both have rank s at this specialization, hence also generically. The exclusive principal blocks need not be nonsingular at this auxiliary specialization: their nonsingularity over the generic field was already proved in §1. Equation (1) now proves u+2s<=R. For t=2, R is attained with a single uncomplemented family of size R and the other empty (or with both nonempty by the source's common-singleton construction). Theorem A follows.

## 3. Exact rank deficiencies in odd dimension

Let n be odd. As an auxiliary specialization, on free orbits set q_C=i(-1)^|C|, with i^2=-1. Then q_C q_(C^c)=1. On fixed T-orbits retain the prescribed real q values. For a row dependence, (3) and the imaginary part of the first identity (2) give

    0 = -sum_(C on free orbits) |F(C)|^2.

For a column dependence the imaginary part of the second identity yields the opposite sign, with the same conclusion for G. Every such F,G therefore vanishes off T union bar(T). Conversely these support conditions together with (3),(4) depend only on fixed T-orbit parameters, and hold for all free q. Thus the kernels at this specialization are precisely the generic kernels after extension of scalars. The generic nullities d_r=s-r and d_c=s-c are dimensions of explicit constant-coefficient spaces:

    F(C)=0 for C not in T union bar(T);
    F(A^c)=(-1)^|A| f_A for A in T;

    G(C)=0 for C not in T union bar(T);
    G(A^c)=(-1)^(|A|+1) g_A for A in T.

Here F(A)=f_A and G(A)=g_A by antichainness. By (1),

    u+2s <= R+d_r+d_c.                                           (5)

### Support obstruction

Suppose a nonzero row-kernel vector f exists, and let S be its support inside T. F is supported on S union bar(S). Let k be the minimum rank of a member of S. If k>n/2, then for every A in S, A^c is too small to contain any member of S, contrary to F(A^c) nonzero. Thus k<n/2.

Consider a (k+1)-subset C. If C belongs to S then no k-member of S is contained in it by antichainness. Otherwise F(C) is the sum of f_A over k-members A of S contained in C. If that sum is nonzero, C must equal B^c for a member B of S. Some k-member A of S is contained in C, and A,B are disjoint with union of size n-1. Thus if S has no G_- edge, every (k+1)-set has zero sum of coefficients on its k-subsets.

The up-incidence operator U_k from rank k to k+1 is injective over C when k<n/2. Indeed for the adjoint down-incidence D_(k+1)=U_k^*, counting the diagonal and one-element exchanges gives D_(k+1)U_k-U_(k-1)D_k=(n-2k)I (D_0=0). Taking quadratic forms gives ||U_k f||^2=||D_k f||^2+(n-2k)||f||^2. The nonzero k-level vector cannot lie in its kernel. This contradiction proves every nonzero row-kernel vector has support containing a G_- edge.

Complementing T and replacing G(C) by G(C^c) converts the column-kernel condition exactly to the row-kernel condition for bar(T), because n is odd. Hence every nonzero column-kernel vector has support containing a G_+ edge.

### The two supports are disjoint

For every A in T, a row-kernel vector and a column-kernel vector cannot both have nonzero coefficient at A. Temporarily vary only q_A (and its reciprocal q_(A^c)). M has a differentiable rank-R factorization L R' of full column and row rank from the rank-one complement-orbit blocks. If a and b are left and right kernel vectors at the chosen parameter, then a^T (dM/dq_A) b=0 by differentiating that factorization (a^T L=0, R'b=0). For a,b supported on T, the T principal block is diagonal for every parameter, and its derivative is 1 at A and 0 at all other diagonal entries since A^c is not in T. Hence a_A b_A=0. The sign (-1)^|A| in the row coefficient convention is immaterial.

Let K be any vertex cover of G_- union G_+. Restriction to K is injective separately on each kernel by the support obstruction. Their projected support-coordinate sets are disjoint by the preceding argument. Thus d_r+d_c<=|K|. Minimize to obtain Theorem B.

## 4. Middle-layer specialization and minimum obstruction size

Suppose n=2h+1 and T lies on rank h. No two members cover [n], so d_c=0 (already by (4) at T). For a row-kernel vector extend f by zero to every h-subset. Its F vanishes on ranks above h+1, in particular on C^c for every C of rank at most h-1. Put m(J)=sum_(A containing J) f_A. The identity

    F(C^c)=sum_(J subseteq C) (-1)^|J| m(J)

and triangular inversion imply all m(J)=0 for |J|<h. Conversely if all these marginals vanish, inclusion-exclusion gives F(C^c)=(-1)^h F(C) on every C. F is zero below h, hence above h+1, and its support on ranks h,h+1 lies in T union bar(T). Therefore it is a row-kernel vector. Vanishing of the (h-1)-marginals alone implies vanishing of every smaller marginal by summing over (h-1)-sets containing J (each h-set containing J is counted h-|J| times). This proves the nullity formula.

Finally, any nonzero such f has support at least 2^h. Choose A with f_A!=0. For each S subseteq A the sum of f_B over B intersect A=S equals

    sum_(J subseteq A minus S) (-1)^|J| m(S union J)
       = (-1)^(h-|S|) f_A != 0.

Each of the 2^h intersection classes must contain a distinct nonzero support member. This proves Theorem C.

## Frontier

The even-dimensional doubled charge resolves the t=2 conjectural inequality on even ground sets. The companion [all-dimensional antichain rigidity theorem](harmonic-lefschetz-agent51.md) now identifies the odd-n row and column obstructions exactly as the lower- and complemented upper-middle harmonic spaces for every mixed-rank antichain. It yields the unconditional Catalan-error and spectral–LYM bounds; the near-complement criteria here remain valid supporting consequences. To close odd n for t=2, bound the exclusive block more sharply when a nonzero obstruction exists, or find a different rank construction; assuming generic row independence would be false (alternating transversals of h disjoint pairs, with one extra unused coordinate, give a nonzero harmonic vector). The general t>=3 sharp formula is open; (1)-(5) are stronger inequalities but do not alone imply it. No original verified increment. Independent review and priority pending.
