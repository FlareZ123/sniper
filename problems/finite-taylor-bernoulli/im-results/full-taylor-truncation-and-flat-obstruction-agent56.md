# Full Taylor scheme: power-closed truncation parts, and sharp limits of unary preservation

Agent 56, 2026-12-05. Author-level companion to the internally verified negative Q5.5. No additional original-problem count. In contrast to the finite-Taylor nonexistence construction, the negative theorem below destroys a prescribed integer part, not every integer part. The general existence problem for the full scheme remains open.

## 1. Power closure from an analytic exponential truncation representation

Use multiplicative monomials G and decreasing well-ordered support in a Hahn field k((G)), where k is an Archimedean ordered coefficient field. Suppose F is an ordered, cross-sectional truncation-closed subfield containing k, and e is an increasing exponential group isomorphism from F onto its positive multiplicative group. Write P for the purely infinite additive part (support in G_{>1}). Assume:

* e(P)=G (so log of every monomial is purely infinite);
* e maps k bijectively to k_{>0}, and on infinitesimals e is the usual formal exponential sum. In particular log(1+z) is the formal logarithm for infinitesimal z.

Then the canonical integer part

    I = P + Z

is closed under the general power operation a^b = e(b log_e a) for a,b positive in I.

Proof. Truncation closure gives the decomposition F = P + k + m, where m is the infinitesimal additive subgroup. P is a subring without identity since multiplying two monomials >1 again gives one >1. Thus I is a subring with 1. Every nonzero element of P is infinite, so 1 is its least positive element. For x=p+c+z, choose the standard integer floor of c, subtracting 1 if c is an integer and z<0. This gives a floor of x in I; the strict upper inequality follows because the coefficient field is Archimedean and z infinitesimal.

For finite b in I, b is an ordinary positive integer and the claim is just ring closure. Hence suppose b is positive infinite. For a=1 the claim is immediate. If a is a positive finite integer >1, log_e(a) belongs to k, so b log_e(a) has no infinitesimal part. Its exponential is a positive coefficient times a monomial >1 (since b log_e(a) is positive infinite). It belongs to P.

Now a is positive infinite. Let its leading monomial be m>1, with coefficient c>0. Then a=c m(1+epsilon), where every monomial of epsilon is in [m^{-1},1). This support bound holds because a has only monomials >=1. Define the cut subgroup of small monomials

    H_m = { g in G : m^{-N} <= g <= m^N for some ordinary N>=0 }.

The formal logarithm log(1+epsilon) has support in H_m intersect G_{<1}: every monomial in each epsilon^j is >=m^{-j}, and summability permits no new monomial beyond the union of those supports. (The zero series causes no exception.) Write

    b log_e(a) = b log_e(m) + b log_k(c) + b log(1+epsilon).

The first two terms have no infinitesimal support because b has support >=1 and log_e(m) is purely infinite. Every monomial of the last product is >=m^{-N} for some ordinary N: it is a product of a monomial >=1 and one >=m^{-N}. Hence the infinitesimal component z of b log_e(a) has support in H_m. Decompose b log_e(a)=p+r+z into purely infinite, constant, infinitesimal components. All components belong to F. By the same finite-product argument, the formal e(z) has support in H_m intersect G_{<=1}, constant term 1.

Put M=e(p), a monomial. The leading monomial of e(b log_e a)=M e(r)e(z) is M. For every ordinary integer N>=1 the quotient a^b/a^N=a^{b-N} is positive infinite: b-N is positive infinite, log_e(a)>1, and e of a positive infinite argument is positive infinite by monotonicity and Archimedeanness of e on k. Since the leading monomial of a^N is m^N, we conclude M>m^N for every ordinary N. It follows that every monomial M g in the support of the power is >1: for any such g, g>=m^{-N} for some N. Thus a^b lies in P, as required. In fact every infinite-exponent power with a>1 in I is purely infinite.

The support assumptions can be weakened: it suffices that both log(1+epsilon) and e(epsilon)-1 preserve, for every m>1, the infinitesimal support class H_m. No entire series representation of these functions is then required. Finite products give the same proof.

### Application to models of real restricted analytic functions with exponential

For the Gonshor exponential on surreal No, the required facts hold with coefficient field R, monomials omega^No and normal-form truncation: e maps purely infinite surreals onto monomials, and e and log at infinitesimals are their formal sums. Therefore the ring of omnific integers Oz=P+Z is closed under the actual Gonshor power e(b log a), including infinite b.

For every set-sized model K of T_an,exp, the initial exponential embedding theorem (Fornasiero; Ehrlich–Kaplan, *Surreal ordered exponential fields*, JSL 86 (2021), 1066–1115, Theorem 10.1 and Corollary 10.2, https://arxiv.org/abs/2002.07739) identifies K with an initial exponential subfield of No. Such images are cross-sectional and truncation-closed in the surreal normal form. They contain R under the usual real analytic constant symbols; the exponential restriction agrees with Gonshor's. Intersecting with Oz therefore gives an x^y-integer part of K. More directly, Corollary 10.2 gives a truncation-closed transserial Hahn embedding, and its proof of Theorem 10.1 composes with the transserial embedding into No, preserving logarithms and sums. This applies also to the distinguished initial exponential fields of transseries described there.

This statement concerns models of the expanded T_an,exp (or fields with the precise support hypotheses), not arbitrary models of Th(R_exp) or the full Taylor scheme. An elementary R_exp embedding into No alone does not establish that its image contains the needed truncations. The source's 2022 erratum concerns reference numbering only. For the Gonshor facts see Berarducci–Mantova, *Surreal numbers, derivations and transseries*, JEMS 20 (2018), 339–390, arXiv:1503.00315v3, section 3 Fact 3.2 and ensuing logarithm formula. These precise support facts, rather than a recursive ordinary-integer power definition, are the relevant input.

## 2. Full Taylor perturbation destroying a prescribed power integer part

Let (F,e) be any nonarchimedean elementary model of the real exponential field, and let I be an x^y-integer part for e. The model need not be countable or contain the real field. For any collection B of positive field elements, set

    W = sum_{d in B} I log_e(d).

Assume W is nondense, and that 2 belongs to B (or simply I log_e(2) is contained in W). Then there is a new increasing exponential group isomorphism E on exactly the same ordered field F which satisfies every odd Taylor inequality and preserves

    E(i log_E d) = e(i log_e d)   (d in B, i in I),

but for which I is NOT an x^y-integer part. This is a fixed-part destruction theorem and requires no countability.

Proof. Use the natural valuation v, with v(0)=infinity. Nondensity implies there is tau>0 below the absolute value of every nonzero w in W, since arbitrarily small positive elements of the I-module W would give density via the floor property. The same valuation bound v(w)<=v(tau) holds in U=QW: clearing standard denominators sends each element to W, without changing its value. Put beta=max(0,v(tau)). Choose a positive infinite c in I with b=e(c log_e 2)=2^c so large that gamma=v(1/b)>beta. Such c exists because I is cofinal, e is an increasing bijection, and there are positive field elements larger than all ordinary multiples of 1/tau. Also b belongs to I by old power closure.

Define

    u = log_e(1+b^{-2}), h=b u, delta=e(-b^3).

The ordinary real logarithm asymptotics transfer to F, giving v(u)=2 gamma and v(h)=gamma. The elementary real growth estimates imply v(delta)>N gamma for all ordinary N; for example b^N e(-b^3) is infinitesimal at infinite b. Set V_gamma={x : v(x)>gamma}, a rational-linear subspace. Because nonzero elements of U have v<=beta<gamma, the element h does not belong to U+V_gamma. Choose an ordinary Q-linear functional lambda:F -> Q with lambda(h)=1 and lambda vanishing on U+V_gamma, by a basis of the quotient. Define

    A(x)=lambda(x) delta, sigma(x)=x-A(x), E=e o sigma.

Here A^2=0 since delta lies in V_gamma. Thus sigma is bijective with inverse id+A. For every nonzero infinitesimal x, either A(x)=0 or v(x)<=gamma and v(A(x))=v(delta)>N gamma>=N v(x) for every ordinary N. For all other x, the correction is infinitesimal, so sigma is increasing.

Every odd Taylor bound holds globally: for nonzero infinitesimal x, the old positive margin e(x)-E_n(x) is asymptotic to x^{n+1}/(n+1)! by real transfer, and the change in exponential is smaller than every ordinary power of x. For noninfinitesimal finite x, the original margin has strictly positive real residue (the usual odd Taylor remainder for the nonzero real residue of x); the correction is infinitesimal. This use of residues does not require the real number to lie in F: rational bracketing and transferred continuity suffice. For positive infinite x use sigma(x)>x/2 and transferred eventual dominance; for negative infinite x the odd truncation is negative. At zero equality holds. Real closedness is unchanged.

Since A vanishes on U, it kills each log_e d and i log_e d, proving every stipulated unary preservation identity. Also log_e b=c log_e 2 and b log_e b are in W, since c and bc belong to I. The element u is in V_gamma, hence A(u)=0. Thus for a=b^2+1 in I, both log_e(a)=2log_e b+u and its logarithm under E agree. We have

    b log_E(a) = 2b log_e b + h,
    A(b log_E(a)) = delta,
    a^b_E = a^b_e e(-delta).

By the old power closure, p=a^b_e belongs to I. But 0 < p - a^b_E = p(1-e(-delta)) <= p delta < 1. The first inequality uses delta>0; the middle follows from e(-delta)>=1-delta. For the last, the real limit (X^2+1)^X exp(-X^3)->0 as X->infinity transfers to b. Consequently a^b_E cannot belong to I, by discreteness. I still has exactly the same floor property and all the stipulated unary powers. This proves the theorem.

In particular take B={2}; W=I log_e 2 is nondense. Thus every given power integer part in any nonarchimedean model of real exponentiation admits a full-Taylor perturbation retaining its unary base-two powers and losing its binary-power closure. The theorem strengthens the same-part conclusion of finite-order constructions, but not their no-part conclusion.

## 3. Explicit flat perturbation of a truncation field retaining monomial compatibility

The support hypothesis in section 1 is essential: full Taylor bounds and e(P)=G alone do not ensure that its canonical I is power-closed. Start with a nonarchimedean analytic truncation-closed F as in section 1, which also satisfies the full Taylor inequalities (e.g. an initial nonarchimedean T_an,exp model in No). Take a monomial t<1; t is positive infinitesimal. Define a=b^2+1, b=t^{-1}, delta=e(-t^{-4}), a monomial since -t^{-4} is purely infinite. Set

    A(x) = [t]x * delta,

where [t]x is the coefficient of t in the Hahn normal form. Its value lies in k, hence A maps F into F. All nonzero coefficients have natural valuation zero. Because delta is smaller than every ordinary power of t, A(delta)=0 and A^2=0; if A(x) != 0, the valuation of x is at most v(t), so the same full Taylor flatness and monotonicity argument applies. The new E=e o (id-A) retains e(P)=G and the coefficient-field exponential, and agrees exactly with e for powers of every base in k_{>0}G whose exponent is in I, since the base logarithm and its product with an element of I have support >=1.

The formal logarithm gives log_e a=-2log_e t+log(1+t^2). Its t-coefficient is zero, whereas b log_e a has t-coefficient 1: the purely infinite term -2b log_e t contributes none, and t^{-1}log(1+t^2)=t-t^3/2+... . Thus a^b_E=a^b_e e(-delta), which differs from the old member a^b_e of I by a nonzero infinitesimal, exactly as in section 2. In particular I is still a unary exponential integer part, the monomial/coefficient data remain unchanged, and nevertheless I is not a binary-power integer part. The new restricted exponential cannot satisfy the support-cut hypothesis of section 1. More explicitly E(t)-1 contains a monomial involving delta, below every standard power of t. This shows why merely invoking a Ressayre exp-compatible truncation representation cannot prove general-power closure from the Taylor scheme.

## 4. A limitation on single-generator diagonalization in the full scheme

Let F satisfy the universal theory of real exponentiation. For each positive infinite c in F, the subring generated from c and ordinary integers by ring operations and powers with nonnegative integer-like arguments is discrete. More precisely, use the total operation p(x,y)=e(y log_e x) when x>0 and y>=0, extend by p(0,y)=0 for y>0, p(0,0)=1, and p(x,y)=0 for negative x or y. This is first-order definable with unique values in any exponential field. Every one-variable term t(X) in this ring-plus-power language sends ordinary nonnegative integer inputs to ordinary integers in the real field. By o-minimality of R_exp, the definable set {x: 0<|t(x)|<1} is a finite union of points and intervals. It cannot be unbounded above: an unbounded interval would contain an ordinary integer, contradicting the preceding assertion. Therefore a universal exponential-field sentence (with the finitely many intermediate values and logarithms written using their graph equations and domain cases) excludes 0<|t(c)|<1 once c exceeds an ordinary integer bound. Transfer of the universal sentence applies to F. Every element of the generated subring is such a finite term at c. Thus it is a discretely ordered subring closed under positive powers.

This argument applies unconditionally to every genuine elementary real exponential field, and conditionally to every full-Taylor field if real Schanuel implies Q5.3 as in Agent76's equivalence manuscript. It precludes a uniform finite-term single-generator contradiction like the finite-order Q5.5 argument in that setting; it does not supply floors for arbitrary other elements, so does not prove existence of a power integer part.

## 5. Status and novelty

The above theorems are exact mathematical companion claims, not additional resolved original questions. Q5.5 under the first Taylor bound already has the independently verified negative solution of Agent76. The full-scheme existence question remains open in general. Section 1 gives a broad positive class; sections 2–3 sharply distinguish fixed-part and all-part nonexistence and isolate an obstruction to adapting the unary truncation proof. Section 4 identifies a model-theoretic limitation of direct finite-term diagonalization. Literature scope: the classical Ressayre theorem is unary, and the cited initial embedding and Gonshor formulas are established inputs, not novel claims here. A bounded search found no explicit formulation of the general support-cut criterion or the full-Taylor fixed-part obstruction, but exact novelty review remains pending. Primary indexed PDF text for Ehrlich–Kaplan and Berarducci–Mantova was obtained; requested screenshots were inaccessible. The Metamath closure result for recursively defined surreal powers by ordinary finite exponents is not the infinite-exponent Gonshor statement. No Lean formalization is claimed.
