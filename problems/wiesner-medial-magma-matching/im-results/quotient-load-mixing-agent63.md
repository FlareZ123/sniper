# Arbitrary dense retention preserves typical one-bit quotient-code loads

Agent63, issue #4313, 2026-12-10. This removes the conditional AA-profile hypothesis from the preceding [good-pair mixing theorem](quotient-good-pair-mixing-agent63.md) for independent choices under any symmetric, binary-basis-equivariant one-bit assignment rule. It extends [A6's fixed-feature barrier](feature-barrier-agent6.md) in the retention/correlation direction, not to arbitrary coupled tie choices or other geometries.

## 1. Statement

Let K=GF(Q), Q=2^k, H={0,1}, pi:K->K/H, A0=K^3, P_a(v)=a1*v+a2*v^2+a3*v^4. Fix ell(x)=Tr(e*x) with ell(1)=1, and write f_a(v)=ell(P_a(v))=Tr(t_a*v). For d!=0 set W_d=ker(pi P_d), lambda_d=P_d|W_d=f_d|W_d. As in A6, dim W_d is 1,2 or 3. For each unordered pair a,b choose a nonzero common coordinate v in W_(a+b) by a symmetric rule whose probabilities depend only on the two endpoint binary forms on that kernel, equivariant under binary linear changes of basis. A6's uniform tie choice among max-active coordinates is such a rule. The rule may vary with Q.

Write w_v(a,b) for the probability of choosing v; set it zero for a=b or ineligible v. Define the load operator T from functions on A0 to functions on entries (a,v), v!=0, by

    (T F)(a,v)=sum_b w_v(a,b) F(b).

For EVERY deterministic retained subset X of A0, theta=|X|/Q^3,

    sum_(a,v!=0) |T(1_X-theta)(a,v)|^2 = O(Q^(15/2)),          (1)

with an absolute constant uniform in X, ell, and the equivariant one-bit rule. Thus the expected retained loads equal theta times the full-row loads up to o(Q^2) at all but o(Q^4) entries. If pair choices on retained unordered pairs are independent, the same statement holds for the actual AA counts with probability tending to one, uniformly over deterministic X.

For dense X, theta bounded away from zero, and arbitrary correlated private sets of mean density p_Q, the maximum overlap in A6's quotient geometry satisfies, with probability tending to one over these AA choices,

    R/Q^2 >= (203/32)*theta + p_Q^2/2 - o(1).                 (2)

The private sets may be chosen after observing the AA table. No random retention or independent private coins are required. The BB regular-load part of A6's 3.045 barrier still needs its separate hypotheses; (2) alone is an AA/private barrier. Arbitrarily dependent or adversarial AA tie assignments are not covered by the high-probability statement.

## 2. Spectral multiplicity on translation modes

Let G=T^*T, a positive semidefinite matrix on the Q^3 coefficient triples, using ordinary unnormalized l2 norms. Each row pair has total selection probability one. Hence G_(b,b)<=Q^3. If b!=b', any nonzero summand in G_(b,b') requires a common coordinate of b,b'; there are at most seven. For each such coordinate v there are at most 2Q^2 choices of a, by the two lifted values of the surjective K-linear evaluation map. Thus

    G_(b,b') <=14Q^2,  ||G||_F^2=O(Q^10).                     (3)

The trace pairing is nondegenerate, and the coefficient map a->t_a is a surjective binary linear map onto K (vary a1 alone). Its kernel H0 has size Q^2. The simultaneous translation a,b -> a+h,b+h for h in H0 preserves both endpoint forms and difference kernels. Also, for c in K^times, the scaling

    S_c a=(c*a1,c^2*a2,c^4*a3)

satisfies P_(S_c a)(v)=P_a(cv) and t_(S_c a)=c*t_a. It transports the coordinate v to c^(-1)v and preserves all assignment probabilities by equivariance. Therefore G commutes with H0 translations and these scalings.

Complex functions on A0 decompose orthogonally into the character subspaces for H0 translations. G preserves them. For any nontrivial H0 character, its orbit under K^times has length Q-1: for c!=1, S_c-I is injective on K^3 (the powers 1,2,4 are coprime to Q-1), and is a bijection on H0 since it preserves H0. A character fixed by S_c would therefore be trivial. If an eigenvalue of G occurs in any nontrivial H0 character space, scaling transports it to Q-1 mutually orthogonal spaces. By (3) and the spectral theorem this eigenvalue is at most O(Q^5/sqrt(Q-1))=O(Q^(9/2)). This uses no cancellation estimate for these modes.

## 3. The remaining multiplicative characters

The H0-invariant space consists of functions of t_b. Nontrivial multiplicative characters chi of K^times, extended by chi(0)=0, are one-dimensional scaling-character spaces in it. We prove uniformly in a,v,chi that

    |sum_(b!=a) w_v(a,b) chi(t_b)|=O(Q^(3/2)).                (4)

By scaling it is enough to take v=1; the multiplicative character acquires only a unit phase. Write d=a+b, so t_b=t_a+t_d.

### 3.1. Bounded subspace expansion

For any binary space W of dimension at most three containing the marked coordinate 1, let g_W be the probability at coordinate 1 prescribed by the rule for the endpoint forms f_a|W and f_a|W+lambda. Recursively define c_W=g_W-sum_(1 in U proper subset W)c_U, with restrictions of the forms to U in each term. Equivariance of g makes c equivariant; all coefficients are bounded by an absolute constant since the dimensions are at most three. For every eligible d!=0,

    w_1(a,a+d)=sum_(1 in W subset W_d) c_W(f_a|W,lambda_d|W).

This is just finite-poset inversion, and it applies even if the rule changes with Q. Expand the sum in (4) by W and the finitely many lambda:W->F2, then sum over d!=0 satisfying P_d|W=lambda. We bound the contributions of dimensions one, two, three separately.

### 3.2. Dimensions one and two

For j=dim W=1 or 2, the prescribed evaluations are j independent K-linear equations on d, by the Moore evaluation rank argument of A6. The affine solution space has size Q^(3-j). The map d->t_d sends it onto the affine space of functionals with f_d|W=lambda, with constant fibre size.

Indeed for W=span(1), the polynomial x^2+x vanishes exactly on W and has image of binary codimension one. Its scalar multiples among the homogeneous solutions give all binary functionals annihilating W after composition with ell, by nondegeneracy of trace. For W=span(1,u), u notin {0,1}, the polynomial x(x+1)(x+u)(x+u+1) is linearized, has kernel exactly W, and has image of codimension two; its scalar multiples give all annihilating functionals by the same argument. Conversely every homogeneous solution has a functional annihilating W. This proves surjectivity and fibre sizes 2Q (j=1), 4 (j=2).

The sum of a nontrivial multiplicative character on an affine binary codimension-j space, after any translate, is O(sqrt(Q)) for fixed j: express the affine indicator by its 2^j additive characters; the constant term sums to zero, and each other Gauss sum has absolute value sqrt(Q). Thus j=1 contributes O(Q^(3/2)), and each of O(Q) spaces with j=2 contributes O(sqrt(Q)), again total O(Q^(3/2)). The possible d=0 terms are explicitly omitted, costing at most O(Q) in these two dimensions.

### 3.3. Dimension three via a rational character sum

Represent W as span(1,u,z), with u notin {0,1}, z outside V0=span(1,u). Each W is counted exactly 6*4=24 times. Specify lambda by bits l1,l2,l3 on this basis. If all three are zero there is no nonzero d (a nonzero degree-four polynomial cannot vanish on eight points). Otherwise there is a unique d, by the evaluation isomorphism, and W_d=W.

Set

    B=u^2+u, A=1+u+u^2,
    L(x)=x(x+1)(x+u)(x+u+1)=x^4+A*x^2+B*x,
    b=(l2+l1*u)/B, a0=l1+b, P0(x)=a0*x+b*x^2,
    C(z)=(l3+P0(z))/L(z).

The interpolating polynomial is P_d=P0+C(z)*L, hence its coefficients are (a0+B*C,b+A*C,C). Moving Frobenius powers through trace and taking fourth powers gives

    (t_a+t_d)^4
      = t_a^4+e^4*a0^4+e^2*b^2
         +e^4*B^4*C(z)^4+e^2*A^2*C(z)^2+e*C(z)
      =: F(z).

Here F is a rational function with numerator and denominator degrees at most 16. Because lambda is nonzero, there exists z0 in V0 with l3+P0(z0)!=0: if l3=1 take z0=0; otherwise one of l1,l2 is one. The denominator L has a simple zero there, so C has a simple pole. The c^4 term has nonzero coefficient e^4 B^4, and lower terms cannot cancel its order-four pole. Therefore F is not an ord(chi)-th power in the algebraic closure: ord(chi)>1 is odd and does not divide 4. Raising the character to the inverse of 4 modulo its order gives a nontrivial character chi' with chi(t_a+t_d)=chi'(F(z)), including zeros.

Fix u and the three lambda bits. The coefficient c_W is determined by the bits of f_a on 1,u,z and the marked coordinate 1, by equivariance of the subspace expansion. Thus as z varies it is constant on each of the two trace classes Tr(t_a*z)=0,1. The sum of chi'(F(z)) on each class is O(sqrt(Q)), uniformly in all parameters. For the unrestricted sum use the classical multiplicative Weil bound for a bounded-degree rational function not a character-order power. For a nontrivial additive trace restriction use the hybrid Weil bound after expanding the indicator in its two characters. The additive phase is the linear polynomial t_a*z, which for t_a!=0 is not of Artin-Schreier form (its pole at infinity has order one). One explicit hybrid reference is Lai, Marino, Robinson and Wan, "Moment subset sums over finite fields", FFA 62 (2020) 101607, Theorem 5, [full text](https://pmc.ncbi.nlm.nih.gov/articles/PMC10941333/); its multiplicative polynomial factors can be the numerator and denominator of F, with inverse characters for the latter. The excluded four points of V0 and any removable poles change a sum by O(1). When t_a=0 there is simply one trace class. All degrees and the number of roots/poles are bounded absolutely.

There are O(Q) choices of u and seven nonzero lambda bit triples, with a fixed factor 1/24 for the basis multiplicity. Therefore the entire dimension-three contribution is O(Q^(3/2)). This completes (4).

## 4. Mean-square retention theorem

For a multiplicative character vector F(b)=chi(t_b), its norm squared is Q^2(Q-1). Equation (4) gives ||T F||^2=O(Q^7), so its eigenvalue for G is O(Q^4). It is an eigenvector because the simultaneous H0-invariant, nontrivial scaling-character space is one-dimensional.

Now take f=1_X-theta. Its squared norm is O(Q^3) and its mean is zero. Decompose into the orthogonal nontrivial H0 modes, nontrivial multiplicative modes of the H0-invariant space, and the two-dimensional trivial-scaling part (functions constant on t!=0 and independently constant on t=0). The first two parts contribute at most O(Q^(15/2)) and O(Q^7) respectively to <f,G f>. For the last part, the projection is obtained by averaging over H0 and scaling. Its value c0 on t=0 satisfies |c0|<=1, and mean zero forces its value on t!=0 to be -c0/(Q-1). Its squared norm is <=2Q^2. By (3) the operator norm of G is O(Q^5), so this part contributes O(Q^7). All spaces are G-invariant and no cross terms remain. This proves (1).

For example, the number of entries at which |T f|>Q^(15/8)=Q^2*Q^(-1/8) is O(Q^(15/4))=o(Q^4). Exclude also the Q^2 rows with f_a=0, only O(Q^3) entries. By A6's exact GL-invariant kernel/lift enumeration, the full expected coordinate load for a nonzero f_a depends only on the bit i=f_a(v); write it Q^2*w_i(Q). Therefore at all but o(Q^4) entries the expected retained count is theta*Q^2*w_i(Q)+o(Q^2).

If assignments are independently sampled on the retained unordered pairs, each such row-coordinate count is a sum of at most 2Q^2 independent Bernoulli variables. A two-sided Hoeffding or Bernstein bound at error Q^(3/2), followed by a union bound over O(Q^4) entries, gives the same asymptotic profiles for actual AA counts, uniformly for the deterministic X. The excluded diagonal only contributes a separate star entry. This establishes the promised profile assertion without independent row retention.

## 5. AA/private barrier for all equivariant one-bit rules

The two full weights satisfy w0+w1=2+O(1/Q), because active coordinates number Q/2, inactive nonzero coordinates Q/2-1, and the row's total load is Q^3-1. From A6's kernel counts and equivariant assignment, active endpoint mass can never exceed that of the max-active rule: the dimension-j contribution is at most the fraction of W on which the endpoint form is nonzero as a restriction. The limiting maximal active fraction is 39/64, so w1<=39/32+o(1). The dimension-one kernels alone force active fraction (7/12)*(1/2)+o(1)=7/24+o(1), so w1>=7/12-o(1) and w0<=17/12+o(1). These bounds are uniform over all one-bit rules.

If w1>=w0, every good dim-three pair (both forms nonzero) has two common active coordinates and five other nonzero common coordinates, so with typical loads its AA overlap is at least theta Q^2*(2w1+5w0)-o(Q^2), which is at least theta Q^2*(203/32)-o(Q^2). If w0>w1, use instead bad dim-three pairs (one endpoint form vanishes). Their common-zero coordinates number three, opposite bits four, and AA overlap is at least theta Q^2*(3w0+4w1)-o(Q^2) >= theta Q^2*(79/12)-o(Q^2), strictly stronger than 203/32.

The predecessor proves uniform good-pair count |Y|^2/32+O(Q^(11/2)) for every subset Y, and uniform total dim-three pair count |Y|^2/24+O(Q^5). Thus the bad graph also has uniform ordered pair count |Y|^2/96+O(Q^(11/2)). Either graph, selected according to the weights, has positive density in dense X. Deleting good/bad edges touching an exceptional entry removes at most o(Q^6) ordered pairs, since each (a,v) has at most 2Q^2 eligible partners. In the chosen graph, the arbitrary private-set intersection argument of the predecessor applies verbatim (the constant density cancels on division): some remaining edge shares at least m0*p_Q^2-o(m0), where m0=Q^2/2. The estimate is uniform over all private sets, including assignments depending on the sampled AA table. Add the AA and private overlap by superadditivity of min. This proves (2).

## 6. Status and remaining construction gap

New contributions: spectral multiplicity from the free scaling action on translation characters, bounded-dimensional subspace inversion, and the rational character-sum interpolation that controls all remaining multiplicative modes. Together these remove the independent-retention assumption for every equivariant one-bit assignment rule with independent pair choices. The proof uses classical character-sum theorems and finite-dimensional spectral theory; it is analytic, not end-to-end Lean-formalized. Independent mathematical review requested.

This does not show robustness under arbitrary correlated AA choices, higher-dimensional features, or arbitrary regular mixed-row distributions. In particular A6's BB bound uses typical regular loads; adversarial reassignment of those loads may improve the upper constant. The optimal coefficient, minimum order and general-medial problem counts remain unchanged.
