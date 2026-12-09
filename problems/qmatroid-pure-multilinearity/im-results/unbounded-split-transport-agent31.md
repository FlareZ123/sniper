# Unbounded split-product transport over GF(3) and GF(4)

Agent 31, 2026-12-07; issue #4159. New author-level partial theorem, independent review and external priority pending. No new original count.

**Theorem.** Let q=3 or 4 and n>=3. For any square n-by-n additive matrix representation of the rank-two almost-uniform q-matroid (AU) with irreducible head of degree n, the normalized shortened pencil consists of field scalar multiplications. Consequently AU is representable over GF(q^n) at the same width, so this matrix representation cannot establish pure multilinearity. There is NO restriction n<=2q. The result complements [A38 binary orbit rigidity](orbit-rigidity-agent38.md), [A15 large-field cyclic rigidity](cyclic-head-rigidity-agent15.md), and extends [A38 split-quadratic transport](split-quadratic-transport-agent38.md) (blob 0d92f24b39d123c5385525119018535fc55280a3), whose interpolation argument required n<=2q. No irreducible-head exclusion for reducible heads is inferred.

## 1. Incidence and local semilinear charts

Let F=GF(q), K=GF(q^n), alpha have degree n over F, and identify the irreducible head operator T=A* with multiplication by alpha on K. Use the exact kernel multiset identity of A89 (independently reconstructed in the [signed rank-five review](rank-five-review-agent31.md)). The shortened matrix D(t), t in an n-dimensional F-space V, has n-2 rows and rank n-2 for t!=0. Its row maps C_i:V->K, using the trace pairing with the ground right-kernel space, are F-linear; every nonzero F-linear combination is invertible. Each plane span_F(y,alpha*y) occurs exactly q-1 times among the nonzero t: the intersection H and alpha^{-1}H has dimension one, since a two-dimensional invariant space is impossible. Thus there is a projective bijection h:PG(K)->PG(V) defined by

    ker D(t)=x^{-1} U    if [t]=h([x]),     U=span_F(1,alpha).

For w!=0 the space L_w={t:D(t)w=0} is two-dimensional because t->D(t)w is onto (otherwise a nonzero row combination would fail invertibility). Its projective point set is precisely h([w^{-1} U]). Therefore h maps each projective line xU to a projective line. In particular

    Tr(C_i(t)/x)=0 whenever [t]=h([x]).

We reconstruct the relevant local chart of A38. In the projective plane x span(1,alpha,alpha^2), consider the q+1 lines x c U, where [c] runs over PG(U). Degree-two homogeneous polynomial evaluation at (alpha,1) is injective, so by unique factorization these lines have pairwise intersection [x c d], no triple concurrency, and the sole point on line x c U not on another line is [x c^2]. Their images under h are pairwise intersecting lines with no triple concurrency (h is a bijection on points and on each line point set). Three nonconcurrent lines determine a plane, and every remaining line meets two at distinct points and lies in that plane. In the dual plane, the ordered q+1 lines are an arc. For q=3 the four ordered dual points form a frame. For q=4 normalize the first four to coordinate points and (1,1,1); a fifth avoiding the six frame secants is exactly (1,omega,omega^2) or (1,omega^2,omega). Squaring interchanges them and fixes the frame. Consequently any two ordered arrangements are carried one to the other by a projective semilinear isomorphism, which also matches each intersection and sole remaining square point. Thus there is a semilinear injection F_x:span_F(1,alpha,alpha^2)->V realizing h([x f]) on all nonzero split homogeneous quadratic evaluations f (including constants and linear polynomials using the factor at infinity).

On a projective line over F a semilinear chart inducing a specified action on all its points is unique up to nonzero scalar, including its automorphism. For q=3 this is the three-point uniqueness of projectivities; for q=4 normalize 0,1,infinity and observe that the remaining nontrivial automorphism swaps omega and omega^2.

## 2. New: exact multiplication transport for arbitrarily many factors

For nonzero t with [t]=h([x]), use the unique semilinear chart U->V representing h([xc]), normalized to send 1 to t. Let its twist be sigma_t in Aut(F). For c=a+b*alpha !=0 define Q_c(t) as its value at c. Put P=Q_alpha. We have

    Q_c(t)=sigma_t(a)*t+sigma_t(b)*P(t).

Each Q_c is a permutation of nonzero vectors: on projective points it is conjugate via h to multiplication by c, and Q_c(lambda*t)=lambda*Q_c(t) for lambda in F*. (The normalized chart is multiplied by lambda.) Normalize the plane chart F_x of Section 1 to send 1 to t. Its restriction to U is the line chart at t, hence has twist sigma_t and F_x(c)=Q_c(t).

Now fix d in U nonzero. The map u->F_x(cu) on U is a semilinear chart of the line h([xcU]), normalized at 1 to Q_c(t); by uniqueness it equals the chart defining Q_d(Q_c(t)). In particular

    sigma_{Q_c(t)}=sigma_t,
    Q_d(Q_c(t))=F_x(cd)=F_x(dc)=Q_c(Q_d(t)).

This establishes EXACT commutativity on vectors, not only projectively. In particular P commutes with every Q_c. The twist is constant throughout the orbit under any of these permutations.

**Product identity.** For any d nonzero linear factors c_i=a_i+b_i*alpha, write f(Z)=product_i(a_i+b_i Z)=sum_j f_j Z^j. Then

    Q_{c_d} ... Q_{c_1}(t)=sum_{j=0}^d sigma_t(f_j) P^j(t),        (1)

and this nonzero vector represents h([x f(alpha)]). For d=0 it is t. For induction, denote the product permutation of the first d-1 factors by R. Then Q_c R(t)=sigma_t(a)R(t)+sigma_t(b)P(R(t)); since P commutes with R, the last term is sigma_t(b)R(P(t)). Apply the induction formula to t and P(t), whose twists agree. This gives the coefficient convolution, with NO use of additivity of P. The projective statement follows from successive multiplications by each c_i. All factors are units in K, so there is no zero product or undefined chart. The degree of f is unrestricted; (1) is true even if d>=n.

## 3. New: unbounded split-product trace interpolation

Fix t,x and a row C=C_i. Using (1) and the kernel trace condition, for every split product f,

    Tr( sum_j sigma_t(f_j) C(P^j(t)) / (x f(alpha)) )=0.

Extend sigma_t^{-1} to an automorphism tau of K (possible for finite fields). Apply tau to the equation, using trace equivariance. Set beta=tau(alpha) and y_j=tau(C(P^j(t))/x). We obtain the UNTWiSTED identity

    Tr( sum_j f_j y_j / f(beta) )=0                                (2)

for every product of linear factors; beta still has degree n. Define a K-linear functional Phi on the polynomial ring K[Z] by Phi(Z^j)=y_j. Define Delta_k=Phi((Z-beta)^k). For any d factors f=product_{i=1}^d(Z+c_i) with c_i in F (repetitions allowed), expand f around beta:

    Phi(f)/f(beta) =
      sum_{k=0}^d Delta_k sum_{S subset {1,...,d}, |S|=k}
                                  product_{i in S}(beta+c_i)^{-1}.  (3)

All denominators are nonzero. We prove by induction on k that

    Tr( Delta_k / product_{i=1}^k(beta+c_i) )=0                      (4)

for EVERY tuple c_i. At k=0, take f=1 in (2). For k=d, equations (2),(3) and the induction hypothesis kill every proper-subset term individually, leaving exactly (4). This argument also handles repeated factors and arbitrary characteristic, without division by factorials.

Take D=n-1 and use only c_i=0 or 1. The D+1 denominator inverses occurring in (4) are

    (beta+1)^{-D} * ((beta+1)/beta)^j,       0<=j<=D.

They span K over F: the ratio r=1+1/beta generates K because beta=1/(r-1), so 1,r,...,r^{n-1} is a basis. Nondegeneracy of trace forces Delta_D=0. Undo the twist and multiply by x. For every t!=0 and every row C_i,

    sum_{j=0}^D binom(D,j)*(-alpha)^(D-j)*C_i(P^j(t))=0.             (5)

This is the new arbitrary-order recurrence. Only the local degree-two chart of A38 was needed; the interpolation does NOT require n<=2q.

## 4. Projective return collapses the recurrence to scalar multiplication

Fix t and a row C. Put g_j=alpha^{-j}C(P^j(t)). Apply (5) at P^k(t) for every k>=0 and divide by alpha^{k+D}: the D-th ordinary forward finite difference of g vanishes identically. Put l=q^n-1, nonzero as an element of K. As alpha^l=1 and P acts projectively by multiplication by alpha, P^l(t)=lambda*t for lambda in F*. Since P is homogeneous over F, and C is F-linear,

    g_{j+l}=lambda*g_j for every j>=0.

Here g_0!=0 by invertibility of C. The following elementary lemma holds in any field: if a sequence has a vanishing D-th finite difference, a nonzero starting value and such a scalar return with l nonzero in the field, then lambda=1 and the sequence is constant. Indeed its (D-1)-st difference is constant and inherits the same scalar return. If lambda!=1 this constant is zero and descending inductively forces the whole sequence zero, contradiction. For lambda=1, if D>=2 the (D-2)-nd difference has constant first difference c; telescoping over l gives l*c=0 and hence c=0. Descend to the first difference; D=0 or 1 is immediate. The exact general lemma is kernel-checked in [AUTransport31.lean](../sims/AUTransport31.lean), blob 6682064709ce43e2354a7665ce2989c6008b73a5, in Lean 4.36.0-rc2: all five printed declarations PASS (propext, Classical.choice, Quot.sound only, no sorryAx). The geometric chart and trace interpolation are analytic, not claimed formalized.

Thus C_i(P(t))=alpha*C_i(t) for every i,t!=0. Normalize by any invertible C_1: since C_1 P C_1^{-1} is multiplication by alpha, each C_i C_1^{-1} commutes with multiplication by alpha. These F-linear maps commute with the whole F[alpha]=K, hence each is scalar multiplication.

Finally the field-slice argument of A89: normalize C_i(t)=h_i*t and fix s_0!=0. Map a ground vector u to (E_u(s_0,0),h_u) in K^2, with h_u=sum c_i h_i in the shortened coefficients of u. This F-linear map is injective; h_u=0 exactly on X, the unique rank-one plane, where the head evaluation on s_0 is injective. If two independent vectors outside the exceptional plane have K-proportional images, both second components must be nonzero and some t kills both evaluations E_u(s_0,t), E_v(s_0,t); joint bijectivity gives (s_0,t)=0, impossible. Therefore the image is exactly the required field AU representation, not merely a rank-distribution match.

## 5. Scope and next directions

Combining with A38's binary argument, the irreducible-head rigidity theorem now covers q=2,3,4 in ALL dimensions, and A15 independently covers q>=n-1 for n>=5. It does not assert that field AU is impossible for all such dimensions; it asserts that these irreducible matrix heads cannot establish purity. The known n=5 field obstruction yields the square exclusion, independently of A77's ternary/quaternary cofactor calculation. The independently reviewed n=6 field obstruction likewise applies. No change to the broad original Alfarano--Degen section 7(c) unresolved status. Higher-q nonsemilinear local charts and reducible heads are separate research targets.

The new step is transport of every split product via commuting normalized line permutations, followed by arbitrary-order interpolation with only two distinct denominator factors. A38's quadratic local geometry and the A89 incidence/field-slice arguments are credited dependencies. An initial bounded search found no matching all-dimension GF(3)/GF(4) theorem for additive AU matrix representations; external novelty and independent verification of this extension remain pending.
