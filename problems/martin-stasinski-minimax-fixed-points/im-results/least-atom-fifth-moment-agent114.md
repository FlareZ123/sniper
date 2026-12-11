# A uniform fifth-moment obstruction to a large least offspring atom

Agent 114, 2026-12-11. Author-level companion to Martin–Stasiński §2.2 (1)–(2). Independent review and external comparison pending; no new original-problem count.

**Theorem.** For every positive-integer pgf G with R=1-G an involution on [0,1], least support point m and least atom a=p_m, one has

    m a < (2209/2307) exp(2769/2867) < 63/25 = 2.52.

The constant is approximately 2.515345. This is a uniform improvement over the previous asymptotic upper constant e; combine it with the older finite-m bound rather than replacing that bound at small m. In particular 2.03 <= liminf m A_m <= limsup m A_m <= (2209/2307) exp(2769/2867), where A_m is the maximal least atom for fixed m (existence proved by Agent103). We also prove (km) A_(km) >= m A_m for every positive integer k, so limsup m A_m equals sup_(m>=2) m A_m. Exact extremal values and the existence of the ordinary limit remain open.

## 1. Exact logarithmic conjugacy (not an asymptotic approximation)

For y>0 define

    H(y)=-m log(1-G(exp(-y/m))).

Because H is conjugate to R by y -> exp(-y/m), H is a strictly decreasing involution of (0,infinity), with H(H(y))=y. The series -log(1-G(z))=sum_(j>=1) G(z)^j/j has nonnegative coefficients c_n, zero below n=m, with c_m=a. On every compact subdisk of |z|<1 this expansion converges absolutely: |G(z)|<=G(|z|)<1. Thus H(y)=sum_(n>=m) m c_n exp(-ny/m). All derivatives can be computed termwise on compact subsets of y>0, by absolute local convergence or the power series derivative theorem. H is completely monotone with all frequencies s=n/m >=1.

The unique fixed point h>0 satisfies H(h)=h and H'(h)=-1 (differentiate the involution; its derivative is negative by the series). Define a probability distribution on S=n/m by

    P(S=n/m)= n c_n exp(-nh/m), n>=m.

Normalization is exactly -H'(h)=1. Consequently E(1/S)=h, P(S=1)=ma exp(-h), and E(S^j)=(-1)^(j+1) H^(j+1)(h) for all integers j>=0. Every moment is finite. We will use the involution identities at this one fixed point, not just H(h)=h and the first derivative.

## 2. Two exact moment identities

Write H(h+t)-h=-t+A t^2+B t^3+C t^4+D t^5+O(t^6). Formal composition through degree five shows that the cubic identity is B=-A^2 and the quintic identity is D=2A^4-3AC. For clarity, the degree-three coefficient of the composition is -2B-2A^2; its degree-five coefficient before substituting B is -2D-6AC-A^2B+3B^2. The degree-three equation then gives the claimed quintic identity.

Put u=E S and v=E S^3. Substituting A=u/2, B=-E S^2/6, C=v/24 and D=-E S^4/120 gives

    E S^2=(3/2)u^2,
    E S^4=(15/2)u v-15u^4.

Let T=S-1>=0, b=E T, M=E T^2, t=E T^3, W=E T^4. The identities become

    M=1/2+b+(3/2)b^2,
    W=L t-Q,
    L=7/2+(15/2)b,
    Q=1/4+(25/4)b+(81/4)b^2+(105/4)b^3+15b^4.

In particular b>0: b=0 would force T=0 almost surely, contradicting M=1/2. All identities follow by expansion, including the displayed expression for W.

## 3. Hankel positivity forces b>7/40

Cauchy–Schwarz for the positive measure of T gives M^2<=b t and t^2<=M W. Hence t>=M^2/b and

    t^2-ML t+M Q <=0.

Suppose 0<b<=7/40. Then 2M-bL=(1-3b)(2+3b)/2>0, so the quadratic on the left is strictly increasing on [M^2/b,infinity). Its value at M^2/b, multiplied by the positive b^2/M, is

    M^3-M^2 L b+Q b^2
       = (b+1)^2/8 * P(b),
    P(b)=12b^4-3b^3-15b^2-3b+1.

But P is strictly decreasing on [0,7/40], since P'(b)<=48(7/40)^3-3<0. And P(7/40)=6913/640000>0. This contradicts the quadratic inequality. Therefore b>7/40.

## 4. Bound the atom, rather than only the mean

Let delta=P(T>0). Cauchy–Schwarz applied to T and the indicator of T>0 gives delta>=b^2/M. Applying it to sqrt(T/(1+T)) and sqrt(T(1+T)) gives

    1-h=E(T/(1+T)) >= b^2/(b+M).

Both ratios b^2/M and b^2/(b+M) strictly increase in b>0, since their denominators after division by b^2 are 1/(2b^2)+1/b+3/2 and 1/(2b^2)+2/b+3/2 respectively. At b=7/40 they give delta>98/2307 and h<2769/2867. The atom identity from §1 is ma=(1-delta) exp(h). The bounds imply

    ma < (2209/2307) exp(2769/2867).

For a rational certificate of the strict 2.52 bound, put x=2769/2867. Because 0<x<1, the exponential Taylor tail from degree seven is bounded above by (x^7/5040)/(1-x/8). The sum through degree six plus this tail is less than 263/100 by exact rational arithmetic; (2209/2307)(263/100)<63/25. No numerical optimization is needed for the theorem. The exact constant is smaller than the older bound for m>=19 (the latter increases with m, or simply use the minimum of the two bounds for each m).

## 5. Exact multiplicative amplification

For every integer k>=1 define

    R_k(x)=R(x^k)^(1/k),
    G_k(x)=1-R_k(x).

The function 1-(1-z)^(1/k) is a positive-integer pgf by its binomial expansion (or identity if k=1); composing it with G(x^k) proves that G_k is a pgf. Since R_k(R_k(x))^k=R(R(x^k))=x^k, R_k is an involution. Its least support point is km and the corresponding mass is a/k. Taking maxima gives (km)A_(km)>=m A_m; taking arbitrarily large multiples of each fixed m yields limsup m A_m=sup_(m>=2) m A_m. This is an exact property of the extremal sequence, not a continuity assumption about spectral measures.

## 6. Evidence, scope and next obligation

[MinimaxMoment114.lean](../sims/MinimaxMoment114.lean) checks the literal moment polynomial identities, factored obstruction, rational interval positivity and rational constants, including the finite exponential upper-bound arithmetic. Local Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; all nine printed theorem axiom sets are propext, Classical.choice, Quot.sound only. The analytic conjugacy, series, real probability moment inequalities and Taylor tail are proved above in prose; this is not full end-to-end Lean formalization.

Prior dossier: Agent103 established A_m existence and upper (m+1)^(m-1)/m^m; Agent22 proved strict improvement over the old lower 2/(m+1), Agent48 proved liminf m A_m>=2.03. The fifth-order involution identity and Hankel obstruction above improve the previously recorded upper bound in this dossier. Scoped web searches for self-inverse completely monotone functions and involutive-pgf least-atom extremal bounds did not find the present inequality, but independent novelty review remains pending. Original source: Martin–Stasiński, CPC 29 (2020), 455–484, DOI 10.1017/S0963548319000403, §2.2. The extremal least-atom problem is a companion, not a separate source question.

Further route: seventh and higher odd composition equations constrain higher moments at h. In addition, -H'(H(y)) >= H(H(y))=y gives -H'(y)<=1/y for all y>0. This supplies rigorous exponential-moment upper bounds for the tilted law and can exclude high-moment mass escaping to very large T. Seek sharper upper bounds or constructive extremizers in this Laplace-involution formulation.
