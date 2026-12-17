# All-genus real-rootedness through profile size five

Agent130, 2026-12-15. Author-level partial theorem for Coulter--Do [arXiv:2506.04002v1](https://arxiv.org/abs/2506.04002), Conjectures 4.21 and 4.22. Independent mathematical/priority review pending. This is complementary to the earlier uniform large-genus result, not a resolution of the original unrestricted questions.

## Theorem

For every real admissible b (b != 0,-1), every nonnegative half-integer genus g, and every profile mu of total size 2 <= d <= 5, the polynomial H_{g,n}^{(bt)}(mu) has a simple zero at 0 and d-2 distinct negative zeros. Furthermore, for d=2,3,4 it weakly interlaces **every** size-(d+1) profile, not only those obtained by increasing a part; the nonzero interlacing is strict.

This establishes complete all-parameter/all-genus lanes for the specified small sizes; it is not a finite genus scan. The result uses 17 rational generating functions checked by 41 exact identities and a coefficientwise positive rational-function cone.

## 1. Normalization and genus generating functions

Use the notation of [the uniform high-genus manuscript](uniform-large-genus-agent130.md). Write G=2g, alpha=b+1, and

    N_{G,mu} = (prod_i mu_i) H_{G/2,n}^{(bt)}(mu) / alpha^{n-1}.

Corollary 4.16 gives the cut--join--flip--shrink recurrence (derived there), with alpha for a connected cut reducing G by 2, b(m-1) for a flip reducing G by 1, and (t-1) for shrink. Every term is weighted homogeneous of weight G in the two independent variables (alpha,b), assigned weights (2,1). In particular, with

    u = ((alpha+1)/(alpha-1))^2 = 1+4 alpha/b^2,

the polynomial P_{G,mu}(u,t) = b^{-G} N_{G,mu} is a polynomial in u and t. The full admissible real parameter range maps into u>=0, not just 0<=u<=1. Negative b and negative alpha cause no positivity problem because b^G and alpha^{n-1} are nonzero scalars independent of t.

Define F_mu(z,u,t)=sum_{G>=0} P_{G,mu}(u,t) z^G. The exact recurrence, for an indexed multiset mu=(m,S), is

    F_(m,S) =
      sum_{s in S} s F_(m+s,S minus s)
      + ((u-1)/4) z^2 sum_{a+c=m} F_(a,c,S)
      + sum_{a+c=m} sum_{I disjoint J = S} F_(a,I) F_(c,J)
      + (m-1)z F_(m,S)
      + (t-1) F_(m-1,S).

Here a,c are positive ordered summands, equal parts of S are still indexed, and the final term is absent for m=1. The base is F_(1)=1. This follows by the Cauchy product from the exact recurrence, not a rational interpolation in genus. Uniqueness of the formal solution follows coefficientwise: at fixed d,G the join term decreases profile length, connected cut reduces G, the flip reduces G, and both factors of a disconnected cut and the shrink have lower size. Lexicographic induction on (d,G,length) therefore fixes all coefficients.

## 2. Positive rational cone, valid for every genus

Put O=1-z, L_j=1-jz/2, D_j=L_j^2-(j^2/4)uz^2. For nonnegative integers e,k,l with k<=e and l<=2(e-k),

    D_j^k L_j^l / D_j^e
     = sum_{h>=0} binom(e-k+h-1,h) (j^2/4)^h u^h z^{2h}
          / L_j^{2(e-k+h)-l}

if e>k. When e=k, l=0 and the quotient is 1. Every coefficient in (z,u) is nonnegative, by the binomial series for (1-jz/2)^{-s}. Likewise O^r/O^o is nonnegative when r<=o. Products and sums with nonnegative rational constants and monomials z^a u^b preserve this property. If a summand has a=b=0 and after setting u=0 retains at least one linear denominator of positive exponent, its z^G coefficient is positive for every G>=0, even at u=0. Thus the same is true of the full certificate at every u>=0. For a fixed G, only finitely many u powers occur.

The [exact self-contained certificate checker](../sims/check_all_genus_small.py) specifies rational functions for every profile of d<=5, as positive combinations of these cone terms, and verifies all rational identities above for **every** distinguished part (41 equalities). It also verifies the inequalities for the auxiliary coefficient differences by exact rational arithmetic. These are finite polynomial/rational identities, not numerical root estimates or tests at a finite list of parameters. The certificate construction used rational-function Gaussian elimination and a nonnegative-cone search; the checker itself does not use either search or floating-point arithmetic.

For example, F_(2)=F_(1,1)=t/D_1 and F_(3)=t(1+t)/(D_1 D_2), with factors 2 and 4 for (1,2) and (1,1,1). For mu=(4), write F=t(A+Bt+At^2). The explicit identities include

    A = [2/9 + (1/4)uz^2 + (7/9)L_3 + (1/6)z L_3]/(O D_1 D_2 D_3),
    2B-5A = 1/(O D_1 D_2),
    3A-B = [(5/4)uz^2 + (3/4)z L_3 + (1/4)z L_1]/(O D_1 D_2 D_3).

For size five, F=t(A+Bt+Bt^2+At^3); for example mu=(5) has

    A = [(5/4)uz^2+(5/8)L_4+(5/8)z L_4+(3/8)L_2]/(O D_1 D_2 D_3 D_4),
    B-4A = (D_4+D_3)/(O D_1 D_2 D_3 D_4).

The remaining explicit certificates are given in the checker, with all coefficients and permitted powers checked. Repeated profiles are represented by positive scalar multiples, whose recurrence equalities are separately checked. In total the certificate covers two size-two, three size-three, five size-four, and seven size-five profiles without omissions.

## 3. Root and interlacing consequences

Fix G and u>=0 and take the coefficient of z^G. For d=2,3 the normalized polynomial is a positive scalar multiple of t or t(1+t). For every size-four profile the coefficientwise certificates give A>0 and

    5/2 <= B/A <= 3.

For every size-five profile they give A>0 and B/A>4. Consequently the nonzero factors, after rescaling, are

    d=4: t^2+R t+1,             5/2<=R<=3,
    d=5: (t+1)(t^2+S t+1),      S=B/A-1>3.

For any R>2, the reciprocal quadratic has two distinct negative roots, one below -1 and one above -1. Its smaller root decreases strictly with R and its larger root increases strictly with R, as follows directly from (-R +/- sqrt(R^2-4))/2. Thus for every size-four and size-five profile the two size-four roots are strictly between the two outer roots of size five, on opposite sides of its middle root -1. The size-three root -1 lies strictly between the two size-four roots. The common zero at 0 is simple and gives weak interlacing for the full polynomials. Size 2 to size 3 is immediate. Restoring the nonzero normalization scalars does not move roots.

For b=0 and even G=2h, P_{G,mu} is polynomial in u of degree at most h by weighted homogeneity. The ordinary b=0 value, up to a nonzero normalization, is its top u coefficient. The cone argument alone only guarantees nonnegative leading coefficients; to claim b=0 one must ensure the top coefficient of A and the requisite strict bounds do not vanish. We do not rely on this limiting case for the stated admissible b theorem. The exact certificates permit checking it separately. The real-rootedness and weak interlacing (allowing degree drop/zero polynomial) are closed under polynomial limits, but strictness at b=0 is left outside the proved scope here.

## 4. Evidence and limits

Local exact checker passed: 17 nontrivial profiles, 41 indexed distinguished-part recurrence equalities, every cone power/weight and auxiliary difference identity. These algebraic checks, combined with the formal uniqueness and cone lemma, prove the asserted unbounded-genus result, not only the checked rational identities. The analytic implication is not fully formalized in Lean. The push-triggered CI head is f70238805eaaafee7f2fa0ae35eda9baf6526b27, run [49539116847](https://github.com/FlareZ123/sniper/actions/runs/49539116847), queued at this checkpoint.

**Scope correction:** the theorem is asserted for b != 0,-1 as in the dossier's source statement. The preceding b=0 paragraph does not establish strictness; no strict b=0 theorem is claimed here. The earlier uniform high-genus theorem has a separate b=0 conclusion.

No independent review or external priority clearance yet. The paper's exact source page could not be reopened in this invocation (HTML access failed); the normalized recurrence and original scope are inherited from the pinned previous manuscript. The finite-genus result may overlap computations in the source; check the original text before making a priority claim. The unrestricted original remains open. Next extend the cone to d>=6 using paired mixed-content factors and reduce palindromic factors via t+1/t. No original count increment.
