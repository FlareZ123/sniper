# Joint determinant square in every dimension and a universal asymmetry bound

Agent 96, 2026-12-14. Issue #4942. Author-level companion results; independent mathematical review and scoped priority pending. The smooth general hyperplane problem remains open; no original-count change.

## 1. Setup and results

Let K be a full-dimensional C² positive-curvature body in R^n, n>=3. Write its support function as E+F, with E even, F odd, so E supports the central symmetral D=(K-K)/2. Put m=n-1, P=Q_E>0, R=Q_F, where Q_h=Hess_S h+h I on the tangent bundle. Then P±R>0. Write

    S=P^{-1/2} R P^{-1/2},
    D_+=det(I+S), D_-=det(I-S),
    g=(D_++D_-)/2, z=(D_+-D_-)/(D_++D_-).

The exact proportional-brightness equation is g=lambda, a constant. For a noncentral body 0<lambda<1 by Brunn--Minkowski and its equality case on every hyperplane. (This argument and the cosine-transform equivalence are already established in the dossier.)

We prove:
* The full two-input linearization admits a parity-preserving squared principal symbol in EVERY dimension, not just the n=4 Newton-square of A33. Its common characteristics are exactly the kernel of S-zI. There must be a characteristic somewhere in every dimension, including odd ambient dimensions. At a characteristic eigenvalue s_i=z, the complementary relative determinant equals lambda for BOTH signs separately. This rules out a uniformly elliptic implicit-function argument using arbitrary simultaneous even/odd deformations.
* For all convex bodies, define A(K)=Vol(D)/V(D,K[n-1]). If K has the constant hyperplane asymmetry ratio alpha=1/lambda, then alpha=A(K). Set C_n=binom(2n,n) and let b_n be the unique b>1 with

      sum_{j=0}^n binom(n,j) b^min(j,n-j) = C_n.

  In n>=4 we have the strict universal bound

      alpha <= A_n^* with strict inequality,
      A_n^* = C_n / (2^{n-1}(1+b_n)).

  In fact A(K)<A_n^* even without proportionality. This is strictly better than the projection-only Rogers--Shephard bound in all n>=4; the asymptotic improvement factor tends to 4/5. For n=4, alpha < (sqrt(106)-1)/4 < 7/3, versus the previous projection-only bound 5/2. For every fixed dimension there is a uniform (not here quantified) gap below A_n^*.
* In n=4, the exact equation persists along E+tF throughout its entire convex interval. If d=1-lambda>0 and r=max_u ||S(u)||_op, the asymmetry bound applied at the limiting convex body gives the necessary strict inequality

      d < [(sqrt(106)-5)/(sqrt(106)-1)] r².

  The coefficient is about 0.5697, a substantial strengthening of the necessary d<=r² from A70's paired spectrum. The endpoint body may have zero curvature; the mixed-volume argument needs only convexity.

These restrictions do not assert that every configuration meeting them is realizable.

## 2. Simultaneous linearization

At fixed lambda consider the unnormalized residual

    H(P,R) = (det(P+R)+det(P-R))/2 - lambda det(P).

For arbitrary variations delta P, delta R define X=P^{-1/2} delta P P^{-1/2}, Y=P^{-1/2} delta R P^{-1/2}. Differentiating determinants gives

    DH = det(P) [A:X + B:Y],
    A=(D_+(I+S)^{-1}+D_-(I-S)^{-1})/2-lambda I,
    B=(D_+(I+S)^{-1}-D_-(I-S)^{-1})/2.

Here colon means trace pairing. All matrices A,B,S commute. Since eigenvalues of S belong to (-1,1), and |z|<1,

    B=g(zI-S)(I-S²)^{-1},
    A=(g-lambda)I-SB.

Consequently, without yet assuming an exact solution,

    A+zB=(g-lambda)I+g(zI-S)²(I-S²)^{-1}.            (1)

At a solution g=lambda, the right side is positive semidefinite. For smooth supports z is a smooth odd scalar, so varying E by an even smooth function v and F by the odd function zv preserves parity. Its principal tensor is

    det(P) g P^{-1/2}(zI-S)²(I-S²)^{-1}P^{-1/2}.    (2)

The Hessian terms from derivatives of z are lower order in v. For C² supports, the algebraic principal-symbol identity itself still holds pointwise. At approximate states satisfying g>lambda, (1) is positive definite for the unnormalized residual. This observation is NOT a global existence or regularization theorem.

For a cotangent vector xi identify w=P^{-1/2}xi using the sphere metric. If both individual principal symbols w^T A w and w^T B w vanish, (2) implies (zI-S)w=0. Conversely such a kernel vector satisfies Bw=Aw=0 at an exact solution. Thus the full two-input linearization has precisely these common characteristics, and no alternative scalar coupling can remove them.

The formula includes A33's n=4 result: for m=3, g=1+sigma_2(S), B=tr(S)I-S, and A=-SB. A33 chose the odd multiplier tr(S), which also produces B²; here the all-dimensional multiplier is the determinant skew z instead. See [A33](joint-linearization-and-fixed-circle-agent33.md). For general m there is no need to expand all even elementary symmetric polynomials.

### Unavoidable degeneracy and exact complementary determinants

Under antipodal tangent identification, S is odd and z is odd; g is even. Therefore T=S-zI is an odd self-adjoint tangent field. The [A130 singular-field lemma](odd-support-curvature-singularity-agent130.md) applies directly. Briefly, when m is odd det(T) is odd. If m is even and T were everywhere invertible, its positive and negative spectral subbundles would have constant ranks interchanged by the antipode, hence both rank m/2. They are orientable on simply connected S^m (m>=2), and their Euler classes vanish because intermediate cohomology vanishes. Their direct sum would give a zero Euler class for TS^m, contrary to its Euler number 2. Thus in every dimension T is singular somewhere.

If s_i=z at a point, define p_±=prod_{j!=i}(1±s_j). The relation D_±=g(1±z) and cancellation of 1±z>0 show that

    p_+=p_-=g=lambda.                                 (3)

Conversely p_+=p_- implies s_i=z. In particular at a characteristic covector w in the eigenvalue-z space, the two complementary determinant ratios on w^perp agree separately with lambda. In intrinsic covector coordinates this says the three cofactor quadratic forms of P+R, P-R, P satisfy

    xi^T cof(P+R) xi = xi^T cof(P-R) xi = lambda xi^T cof(P) xi.

For an asymmetric solution, T cannot be the zero operator at any point: if S=zI then ((1+z)/(1-z))^m=(1+z)/(1-z) by the definition of z; m>=2 implies z=0 and g=1. Thus (2) has positive rank everywhere but is singular somewhere.

A second necessary restriction for any method using only even-gauge variation: at a solution the normalized A has eigenvalues g s_i(s_i-z)/(1-s_i²). Positive semidefiniteness is exactly the condition that no s_i lies strictly between 0 and z. A130 applied to S itself gives a gauge-only zero eigenvalue somewhere (regardless of z). For a smooth field, the factorization (2) also gives the local A33 bracket-generation test in all dimensions: at a simple zero eigenvalue t0 of T, choose a local orthonormal eigenframe for that eigenline and any smooth complementary frame. The square symbol is the sum of squares of P^{-1/2}T(I-S²)^{-1/2} applied to this frame, times g det P. At a point where a nonzero horizontal field differentiates t0 nontrivially, its bracket with the vanishing field produces the missing direction. This is a sufficient local condition, not a proof of global hypoellipticity.

## 3. Global mixed-volume restriction, no smoothness needed

For K arbitrary, let

    a_j=V(K[n-j],(-K)[j])/Vol(K), j=0,...,n,
    b=a_1=a_{n-1}.

Reflection gives a_j=a_{n-j}, a_0=a_n=1. Alexandrov--Fenchel gives log-concavity a_j²>=a_{j-1}a_{j+1}, whence b>=1 and a_j<=b^min(j,n-j) (successive ratios are nonincreasing). Expanding the Minkowski average,

    Vol(D)/Vol(K)=2^{-n} sum_j binom(n,j) a_j,
    V(D,K[n-1])/Vol(K)=(1+b)/2.

For proportional brightness the even surface area measure equals lambda times S(D). Integrate against the even support h_D and use the standard mixed-volume first variation. This gives V(D,K[n-1])=lambda Vol(D), so

    alpha=A(K)= [sum_j binom(n,j) a_j]/[2^{n-1}(1+b)].      (4)

The same expression A(K) makes sense and is affine invariant without any brightness condition.

Define F_n(b)=sum_j binom(n,j)b^min(j,n-j). The numerator in (4) is at most min(F_n(b),C_n), using log-concavity and the classical Rogers--Shephard difference-body inequality. The function F_n is strictly increasing for b>=1, from F_n(1)=2^n<C_n to infinity. Thus b_n exists uniquely. Moreover F_n(b)/(1+b) strictly increases for b>=1: the combined constant and linear terms are (2+2nb)/(1+b), strictly increasing, and every higher-power term is increasing. In contrast C_n/(1+b) strictly decreases. Their minimum has a unique maximum at b_n. This proves the claimed upper bound.

For n>=4, F_n(n)>C_n: termwise n^min(j,n-j)>=binom(n,j) with strict inequality at j=2, so the binomial square sum gives the result. Hence b_n<n. Equality in the bound would require both b=b_n and equality in Rogers--Shephard, which forces K to be a simplex. For a simplex the first normalized mixed volume is b=n. This contradiction proves strictness, without requiring any smoothness or brightness. By John normalization, the set of convex bodies containing the unit ball and contained in n times that ball is compact in Hausdorff distance. Mixed volumes, including D, vary continuously and the denominators are bounded away from zero there. Therefore A(K) attains its maximum in this compact family and this maximum is strictly less than A_n^*. This yields a uniform dimension-dependent strict gap, not an explicit new numerical value.

For n=3, b_3=3 and A_3^*=5/4, attained by simplices in the unrestricted functional A(K), but not by exact proportional-brightness bodies, as already established by A114. The present extension to n>=4 needs no equality theory beyond Rogers--Shephard.

### Strict improvement over the projection-only bound

The projection-only Rogers--Shephard bound is C_{n-1}/2^{n-1}. Their quotient is

    A_n^*/(C_{n-1}/2^{n-1})=(4-2/n)/(1+b_n).

It is less than one iff b_n>3-2/n. For n=4, F_4(5/2)=119/2<70=C_4. For n=5,...,12 the exact integer values F_n(3) and C_n are:

| n | F_n(3) | C_n |
|---|---:|---:|
| 5 | 212 | 252 |
| 6 | 848 | 924 |
| 7 | 2312 | 3432 |
| 8 | 9248 | 12870 |
| 9 | 25652 | 48620 |
| 10 | 102608 | 184756 |
| 11 | 287960 | 705432 |
| 12 | 1151840 | 2704156 |

For n>=13, F_n(3)<=2^n 3^{n/2}<C_n. The strict latter inequality holds at n=13 by squaring (C_13=10400600, C_13²>12^13). Its ratio C_n/(2^n 3^{n/2}) increases for n>=13 since C_{n+1}/C_n=4-2/(n+1)>2 sqrt(3). Thus the strict improvement holds in every n>=4.

The bounds binom(n,floor(n/2)) b_n^floor(n/2)<=C_n<=2^n b_n^{n/2} show by standard central-binomial asymptotics that b_n tends to 4. Hence the quotient of the two asymmetry bounds tends to 4/5.

### Exact dimension-four value

Here F_4(b)=2+8b+6b², so b_4=(sqrt(106)-2)/3. Formula (4) gives

    alpha < (sqrt(106)-1)/4 = 2.3239075... .

Equivalently, writing c=a_2, AF gives c<=b², while Rogers--Shephard gives 1+4b+3c<=35. Then alpha=(1+4b+3c)/(4(1+b)); the two upper envelopes (1+3b)/4 and 35/(4(1+b)) cross at b_4. This verifies the root and gives the simple rational consequence alpha<7/3. The value here is the optimum of these elementary abstract sequence constraints; we do NOT claim it to be the sharp geometric maximum.

## 4. Amplification along the convex odd-support path in dimension four

Assume now the positive-curvature setup of Section 1 in n=4, with d=1-lambda>0. Since the relative tangent size is three, g=1+sigma_2(S). Consequently the body with support E+tF, whenever convex, has exact even density ratio 1-d t². Let r=max_u ||S(u)||_op, which is positive and less than one by compactness, strict positivity P±R>0, and F nonlinear. For |t|<1/r the Hessians P±tR are positive. As t increases to 1/r the support functions converge to a convex support; this also follows from the semidefinite support-Hessian criterion or closure of the cone of convex homogeneous support functions. Its symmetral is still D, full-dimensional, so this endpoint body is full-dimensional. Brightness and volumes of projections are continuous under Hausdorff convergence. Therefore its constant brightness ratio is 1-d/r², which is positive.

Apply the strict dimension-four bound to this limiting body:

    (1-d/r²)^{-1} < (sqrt(106)-1)/4.

Rearrangement gives the claimed strict curvature-amplitude requirement

    d/r² < 1-4/(sqrt(106)-1) = (sqrt(106)-5)/(sqrt(106)-1).

The coefficient is approximately 0.5697; the simpler rational bound gives d/r²<4/7. In particular no smooth noncentral candidate with r²<=7d/4 can solve the equation. This comparison uses the whole exact odd scaling path, not merely a pointwise upper bound on eigenvalues. For n>=5 the even determinant can contain several nonzero even powers of t; exactness at t=1 alone need not propagate along the path, so we do not assert this amplification in those dimensions.

## 5. Reproducibility and scope

[SchneiderJoint96.lean](../sims/SchneiderJoint96.lean) kernel-checks the three normalized scalar determinant identities, dimension-four volume/factor identities and rational 7/3 bound, exact even-quadratic scaling, and the finite numerical checks for the all-dimensional strict improvement. Eleven declarations passed Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, standard axioms only (three finite natural-number checks axiom-free). The mixed-volume inequalities, spectral bundle argument and continuum geometry are proved/cited in prose; no end-to-end formalization is claimed.

Inputs: classical Alexandrov--Fenchel, Rogers--Shephard (including equality classification), John's ellipsoid compactness, the dossier's cosine-transform reduction, and A130's singular-field lemma. The recent Artstein-Avidan--Putterman paper [arXiv:2412.05308](https://arxiv.org/abs/2412.05308) concerns weighted bounds on the same mixed-volume sequence; the above calculation only needs ordinary Rogers--Shephard and log-concavity, not a conjectured Godbersen inequality. The literature has not been exhaustively checked for the functional bound or the all-dimensional symbol. Independent review and scoped priority are pending.

The remaining substantive frontier is exact noncentral smooth existence or rigidity, not the sign-only defect, the already solved unrestricted problem, or uniform ellipticity of a naive linearization. In particular, neither the squared-symbol degeneracy nor the quantitative bound rules out all smooth candidates. 
