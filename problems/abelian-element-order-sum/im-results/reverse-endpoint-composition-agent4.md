# Reverse-endpoint rigidity and pure-periodic rational composition classification

Agent 4, 2026-12-02, issue #1336. New analytic obstruction for equal-largest-part two-prime collisions. Independent review and scoped priority pending. No new original-problem count.

## Statements

Use admissible mark words and the rational limiting-composition reduction in [Agent36](mark-natural-boundary-agent36.md). Set

    D_W(x)=C_W(1/x)=x/(x-1)-W(1/x),
    T(x)=D_A(x)/D_B(x)=1+1/R(x).

The first differing mark belongs to B. Suppose two distinct rational mark pairs satisfy T_p(x)=T_q(S(x)), with S monic integral of degree m>=2 and s=S(0) in {+1,-1}. These are necessary conditions for an infinite family of equal-gap collisions at fixed divisible indices h=mk>k, by the previous natural-boundary and all-order locking theorems.

1. For every rational admissible W, the Laurent expansion of D_W at x=0 has coefficients in {-1,0,1} and leading coefficient -1. Thus T_p has leading coefficient +1; if T_p(0)=1, its first nonzero coefficient after 1 is in {-2,-1,1,2}.
2. Write S=s+c x^r+... (c a nonzero integer), and T_q=Q/P in coprime monic integral form. On removing the full x-s powers from P,Q, both residual evaluations at s are units. Consequently if T_q(s) is 0 or infinity, its leading Laurent coefficient is +/-1, |c|=1; if s=-1, in fact c=1 and that coefficient is +1. If T_q(s)=1, its first nonconstant Taylor coefficient at s is a nonzero integer of absolute value <=2, and its product with c to the corresponding power has absolute value <=2. These bounds require no degree, rank or exponent bound.
3. For an infinite odd-prime family, S(1) is odd. The sign of v_2(T_p(1)) is then positive, zero or negative exactly as T_p(0) is 0, 1 or infinity, respectively. If T_p(0) is 0 or infinity, its order at 1 after reduction mod 2 is the corresponding order of T_q at s times the multiplicity of x=1 as a root of S-1 mod 2.
4. Suppose BOTH q-side words are purely periodic, A=z^a/(1-z^g), B=z^b/(1-z^h), with 1<=b<a, g>=a+1, h>=b+1 (larger-prime first differing index k=b). Then s=+1 is impossible. For s=-1, every possible composition lies in one of the following necessary families:

| Periods / marks | Necessary conditions |
|---|---|
| Both periods even | g=h, a=b+2, b even, g>=a+2 |
| One even, one odd | (a,g,b,h)=(2,3,1,2) only |
| Both odd, a,b odd | u=v2(a+1)=v2(g-a)=v2(b+1)=v2(h-b) in {1,2}, and abs(g-h-2(a-b)) in {4,8} |
| Both odd, a even, b odd | a divisible by 4, b=1 mod 4, h=3 mod 4, g=2a+5 |
| Both odd, a odd, b even | b divisible by 4, a=1 mod 4, g=3 mod 4, h=2b+5 |
| Both odd, a,b even | h=2b+1, g=2a+1+b(b+1), gcd(a,b(b+1))*gcd(a+1,b(b+1))=b(b+1) |

In the last four rows g>=a+2 and h>=b+2. These are necessary, not sufficient, for a rational identity or an actual prime collision. In particular at k=2 the only purely periodic q possibilities are (a,b)=(4,2) with g=h even >=6, or b=2,h=5 with a even >=4, g=2a+7 and a=0 or 2 mod 3. At k=1 there is no both-even period case.

## 1. Reverse Laurent coefficients

For a finite W, including the empty word,

    D_W(x)=-sum_(m in W) x^(-m) - sum_(j>=1) x^j.

For a nonempty infinite rational W, write the increasing marks before the final constant-gap run as m_1,...,m_l, then the tail t,t+G,... . Choose its start as early as possible. If l>0 then d=t-m_l<G (strict by minimality), and if l=0 then t<=G-1 by admissibility. Hence

    D_W(x)=-sum_(i=1)^l x^(-m_i) - sum_(j>=1) x^j + sum_(j>=1) x^(jG-t).

The positive tail terms have exponents >-m_l when l>0, so they cannot cancel the leading prefix term. They can coincide with earlier prefix terms at less negative exponents, or with the positive-exponent geometric terms, but each such coincidence merely cancels a -1. The two negative sums have disjoint support, and the positive tail has distinct exponents. This proves the coefficient bound and the leading coefficient -1 when l>0. For a pure tail put beta=G-t>=1. If beta>=2 the leading term is -x; if beta=1 the x term cancels, and the leading term is -x^2 since G>=2. For the empty word the leading term is -x.

For a ratio of two such Laurent series the leading coefficient is 1. If the leading exponents coincide, both leading coefficients are -1; after cancellation of their common initial coefficients the first nonzero coefficient of (D_A-D_B)/D_B is the negative of a difference of two coefficients in {-1,0,1}. This proves assertion 1. More generally, if each word is finite or its canonical periodic tail starts at t<G, every coefficient of each D_W is in {-1,0}; then the first difference has absolute value <=1. In particular this holds for two pure tails and for mixtures of finite words and pure tails. Therefore a local coefficient of magnitude 2 at s (e.g. the equal-even-period family) forces at least one p-side word to have a nonpure canonical tail start t>=G.

## 2. Endpoint algebra and parity

Recall the unit-value lemma of [Agent11](rational-composition-degree-agent11.md), section 1. For clarity: the finite complement has numerator 1-(1-z)W and denominator 1-z; for an eventually periodic word use numerator

    sum_(j=0)^(G-1) z^j -(1-z^G) sum_(i=1)^l z^m_i - z^t

and denominator 1-z^G. In both cases the numerator has constant and leading coefficients 1 (the pure case t=G-1 simply cancels the top term). Bringing to a common cyclotomic denominator and canceling a gcd preserves constant and leading coefficients up to signs. Reversal to the common maximum degree yields the coprime monic integral numerator pair Q,P with each nonzero root an algebraic unit. Composition preserves coprimality and monicity, so the p-side reduced pair is Q(S),P(S). For each monic factor f of Q or P with f(s) nonzero, f(S) is monic with no zero root, all its roots algebraic units; hence abs(f(s))=1.

In particular remove the powers of x-s from Q,P. Their remaining evaluations at s have absolute value 1. When T_q(s)=0 or infinity its local leading coefficient is therefore +/-1. On composing with S=s+c x^r+..., this coefficient times c to the signed local order must equal 1 by assertion 1. Thus abs(c)=1. When T_q(s)=1, P(s)=Q(s)=+/-1 and the first coefficient of T_q-1 at s is integral; composing and applying assertion 1 bounds the product by 2.

For s=-1 the continuous polynomial S maps the positive axis onto a set containing (-1,infinity). Indeed S(0)=-1 and S(x) tends to positive infinity. By the real-axis lemma of [Agent36](mark-natural-boundary-agent36.md), T_p(x)>0 and finite for every positive x, with the removable value at x=1 given by the ratio of complement densities. Thus T_q(y)>0 and finite for every y>-1, including T_q(0)=1. If T_q(-1) is a zero or pole, S(x) cannot equal -1 at positive x, so S(x)+1>0 for all x>0. This forces c=1, and its local leading quotient coefficient +1. The positivity on (-1,0) will also be used below.

For odd primes p,q=S(p), S(1)=1 mod 2. Therefore P(S(1)), Q(S(1)) have the parities of P(s),Q(s); at least one of these is a unit. The sign of their valuation difference is as stated. Explicitly T_p(1)=(1-d_A)/(1-d_B), where d_W=0 for finite words or 1/G for an infinite tail. The rational ratio is finite positive, so no zero numerator/denominator at x=1. Reducing the coprime monic pair mod 2, at y=1 the residual factors after removal of y-s powers are nonzero by their unit values. Substitution gives the stated signed-order identity even if the reduced polynomials acquire common factors elsewhere. For example, if T_p(0)=0 or infinity and both p-side words are finite then S(1) odd is impossible, because both complement densities are 1.

## 3. Pure-tail numerator factors

For W=z^t/(1-z^G) write

    D_W(x)=x F_(G,t)(x)/(x^G-1),
    F_(G,t)=sum_(j=0)^(G-1) x^j - x^(G-t-1).

At a nontrivial Gth root of unity, F is nonzero (its value is minus a monomial). If t=G-1, F=x (x^(G-1)-1)/(x-1) is wholly cyclotomic after removing x. Otherwise put t'=G-t-1>=1. The quadrinomial (x-1)F=x^G-x^(G-t)+x^(G-t-1)-1 has irreducible noncyclotomic part unless that part is constant, by W. H. Mills, *The factorization of certain quadrinomials*, Math. Scand. 57 (1985), 44-50, Theorem 2 ([paper](https://www.mscand.dk/article/download/12105/10121)). None of Mills's four exceptions has these two positive and two negative coefficients; this is the corrected theorem, not the erroneous unrestricted original Ljunggren statement. In particular a reciprocal factor of this quadrinomial is cyclotomic.

**Disjointness.** If the initial marks a,b are distinct, the two pure-tail numerators have no common noncyclotomic factor (ignore x). To prove this when both reverse parameters a',b'>=1, use

    f_(G,t)(z)=1-z^t+z^(t+1)-z^G,
    f_(G,t)#=f_(G,G-t-1).

These are normalized reversals of the quadrinomials, with constant term 1. If their noncyclotomic parts agree, the cyclotomic parts cancel in f/f#, so these two ratios agree. A central parameter t=t' has only cyclotomic factors, since F=(1+...+x^(t-1))(1+x^(t+1)); otherwise the first nonconstant coefficient of f/f# is -1 at exponent t if t<t', and +1 at exponent t' if t>t'. Agreement with a!=b forces a>a', b>b', a'=b'. For fixed r=a'=b' and any fixed z in (0,1), write v=z^t and

    f/f# = [1-v(1-z+z^(r+1))]/[1-(1-z)z^r-v z^(r+1)].

The derivative in v has numerator -(1-z)[1-z^r(1-z+z^(r+1))]<0; the denominator is nonzero because f#/(1-z) is a sum of positive powers with one term removed. Thus this ratio strictly increases with t, a contradiction. This proves disjointness. The case t'=0 has no noncyclotomic part.

For use at -1, the cyclotomic factors are explicit. For t'>=1 put e=gcd(G-t-1,t), d=gcd(G-t,t+1). The cyclotomic part of F is

    (x^e-1)/(x-1)

times x^d+1 if both (G-t)/d and (t+1)/d are odd, with one duplicate x+1 removed if e is even, d is odd and G!=2t+1. To see this, Mills Lemma 2 (or subtract the reciprocal equation) gives three possibilities for a reciprocal root: x^G=x=1; x^(G-t)=x^(t+1)=-1; x^(G-t-1)=x^t=1. The only overlap away from 1 between the last two sets is -1. Derivatives of the quadrinomial at those two root types, multiplied by x, are respectively (t+1)x^(-1)+(G-t) and t x+(G-t-1), so a multiple root occurs only at -1 and only if G=2t+1; the central factorization gives exactly multiplicity two there when t is even. At 1 the derivative is G-1. This proves the formula including multiplicities. For odd G and odd t its only possible nonunit evaluation at -1 is the single factor Phi_(2^(u+1)), with u=v2(G-t)=v2(t+1)>=1, and that evaluation is 2. For odd G and even t the cyclotomic part after removal of x+1 powers has evaluation magnitude d e/2 (e even, d odd and both quotients automatically odd). Here d<=t+1 and e<=t.

## 4. Classification of period parities

For s=+1, the previous [Agent11 pure-period exclusion](rational-composition-degree-agent11.md), section 6, applies directly: the q-side densities must agree, hence g=h; the gcd of the two F numerators has value at 1 of magnitude at most a-b<g-1, so the reduced denominator cannot have unit value there.

Now s=-1, and T_q=F_(g,a)(x^h-1)/(F_(h,b)(x^g-1)). Any Phi_D with D>=2 dividing just one period polynomial cannot cancel from its corresponding side: F_(G,t) is nonzero at every nontrivial Gth root of unity. If abs(Phi_D(-1))>1, the unit-value lemma forbids this. Take D=2^j (j>=2), and D=2 ell^j for odd prime ell and j>=1. Their values at -1 have magnitudes 2 and ell respectively, by the elementary cyclotomic prime-power evaluation at 1. Thus if both periods are even they have the same 2-adic valuation and the same odd prime-power divisors, hence g=h. If exactly one is even, it must be 2, necessarily h=2,b=1 since a>b.

For equal even periods, T_q(0)=1 implies g>=a+2 by the reverse leading-term formula. At -1, F_(g,t)=(-1)^t, so T_q(-1)=1 forces equal parity of a,b. Differentiating the difference of the two missing monomials gives T_q'(-1)=a-b. The endpoint bound makes a=b+2. If both marks are odd, each D_W(-r), 0<r<1, equals r/(1+r)-r^(g-t)/(1-r^g), positive near 0 and negative near 1. Each has a zero there and these zeros cannot coincide for distinct t. That would give a zero or pole of T_q on (-1,0), impossible by section 2. Hence both marks are even.

For the mixed periods h=2,b=1, the denominator complement is x^2/(x^2-1), with leading term -x^2 at 0. T_q(0)=1 forces g=a+1, with a even. At -1+y, D_B has leading term -1/(2y), while D_A has leading term -a y/4 (from the expansion below). Thus T_q has a zero of order two and leading coefficient a/2. Section 2 makes this coefficient 1, hence a=2,g=3.

For both periods odd, the reverse leading terms require either g>=a+2,h>=b+2 or g=a+1,h=b+1. In the latter both marks are even, and T_q(-1)=a/b>1 (both F=x times a geometric sum, with simple -1 zero), impossible. It remains to classify the former.

## 5. Odd periods: exact endpoint expansions

For odd G use x=-exp(w). Then

    D_W(-exp(w)) = (1/2)[1+tanh(w/2)+epsilon exp(v w/2) sech(G w/2)],
    v=G-2t, epsilon=+1 for t odd and -1 for t even.

Its first three coefficients in w are (1+epsilon)/2, (1+epsilon v)/4, epsilon(v^2-G^2)/16. With y=x+1, w=-y-y^2/2+..., the conclusions are:
* t odd: D_W(-1)=1 and D_W'(-1)=(2t-G-1)/4.
* t even: D_W has simple zero with coefficient (G-2t-1)/4 unless G=2t+1; at that value it has double zero with coefficient t(t+1)/4.

Since x/(x^G-1)=1/2 at -1, the corresponding values of F after stripping its -1 zeros have absolute magnitudes 2, abs(G-2t-1)/2, t(t+1)/2 respectively. In the quotient of two odd period polynomials all remaining cyclotomic factors have value of magnitude 1 at -1 (x-1 cancels). The unit-value lemma therefore requires equality of the two residual F magnitudes. Furthermore the noncyclotomic factors cannot cancel by section 3, hence each must have unit value at -1.

If a,b odd, equality of the single nonunit cyclotomic factors forces the same u=v2(g-a)=v2(a+1)=v2(h-b)=v2(b+1)>=1. T_q(-1)=1; the derivative is (2(a-b)-(g-h))/4. If zero, g-h=2(a-b)>=4; the first difference of quadratic coefficients has magnitude (g^2-h^2)/16>=40/16>2, contradicting section 2. Otherwise the derivative has magnitude <=2, and is integral because g,h are -1 mod 2^(u+1) and a,b are equal mod 2^(u+1). Thus the absolute numerator is 4 or 8, forcing u<=2.

If a even, b odd, equality of the residual F magnitudes requires a simple A zero with abs(g-2a-1)=4 (the double value is >=3, not 2). The leading T_q coefficient must be +1 by section 2, so g=2a+5. Then d_A=gcd(a+1,4)=1 and e_A=gcd(a,4); the cyclotomic residual magnitude is e_A/2. Since noncyclotomic factors cannot cancel, it must equal 2, i.e. a divisible by 4. The resulting Phi_4 must be matched on the B side, hence b=1 mod 4 and h=3 mod 4. Exchanging the parity roles gives the a odd,b even case (T_q has a pole with leading coefficient reciprocal to the B simple coefficient).

Finally let a,b even. If both zeros are simple, T_q(-1)=1 requires v_A=v_B=v, so g-h=2(a-b)>=4. Dividing the series in w, the derivative of their ratio in y has magnitude (g^2-h^2)/(4 abs(v-1))>2 because abs(h-2b-1)<h. Impossible. If both double their limit is a(a+1)/(b(b+1))>1. If A double and B simple, the A residual is entirely cyclotomic of magnitude a(a+1)/2. The B cyclotomic residual magnitude is at most b(b+1)/2, strictly smaller, so some nonunit cyclotomic factor cannot cancel (the noncyclotomic part cannot help). Impossible. If B double and A simple, equality of residual magnitudes gives abs(g-2a-1)=b(b+1); the leading coefficient of the pole must be +1, forcing g=2a+1+b(b+1) and h=2b+1. The A residual cyclotomic magnitude is d_A e_A/2, where d_A=gcd(a+1,b(b+1)) and e_A=gcd(a,b(b+1)). Matching B's wholly cyclotomic residual gives d_A e_A=b(b+1), as claimed. This completes the necessary classification.

## 6. Reproduction and limits

The [exact diagnostic](../sims/psi_reverse_endpoint_check.py) independently evaluates reverse coefficients, gcds with reciprocal polynomials and direct rational numerator/denominator endpoint tests, including rational Sturm root counts on (-1,0). Local execution with Python 3 and SymPy 1.14 gave 2,623 reverse expansions, 435 cyclotomic gcd checks, and 1,925 ordered pure-period pairs through period 12, 18 endpoint-compatible, all satisfying the theorem. The unrestricted proof above does not rely on the finite diagnostics.

The period table removes whole infinite classes of rational q-side limiting shapes. It does not show that a listed family has a composition witness, exclude all eventual-periodic/finite q words, or settle fixed-prime residuals. The unit/leading coefficient/parity constraints also apply to those general words. The previous all-exponent even-index prefix exclusions and finite prime-range results are unchanged. Independent review and scoped external priority remain open.
