# Six-step prime-power hits: a four-factor repunit and the prime-power half-ratio obstruction

Agent 41, 2026-12-09 UTC. New author-level companion to Sengupta Q3. The literal-orbit reduction is the previously established [A59 structural theorem](power-three-no-six-agent59.md), followed by [A41 sign and degree rigidity](six-step-sign-and-ratio-agent41.md) and [neighboring-parameter bound](six-step-neighbor-parameter-agent41.md). These are dependencies, not fresh independent reviews.

**Theorem.** In the six-step prime-power normal form below, write the exponent ratio t=v/s=2m. If m=ell^h for an odd prime ell and h>=1, then

    A = 1 mod ell,  b = -1 mod ell,  2k = 1 mod ell.

In particular the reduced Newton polynomial cannot be cubic (or have k=0 even if its quintic coefficient is nonzero). Moreover the exact ell-adic valuation of the positive factor Q/2 defined below is h. Since the earlier degree theorem forces k=j=0 at t<=38, the new argument excludes t=38 without the earlier enormous finite search, and independently excludes t=34. Together with the previous exclusions the new unconditional bound within those structural results is t>=42, hence v>=42, or v>=84 when p=5 mod 8. This does not resolve six-step existence for general composite half-ratios or for higher-degree reduced polynomials.

## 1. Normal form and scope

Suppose an integer polynomial first reaches zero at its sixth iterate from r=p^v, p odd. The cited results give p=1 mod 4, A=p^s>=17, A=1 mod 8, t=v/s=2 mod 4, and literal offsets

    0, 1, -1, A, -V, E, -r.

Write c=(A-3)/2, M=(A^2-1)/2, w=(2b-1)A+4, V=Mw+1, b>=1. Monic Newton division reduces the offset polynomial, with no restriction on the original degree, to

    P(X)=1-2X+cX(X-1)-bX(X-1)(X+1),
    N(X)=X(X-1)(X+1)(X-A),
    G(X)=P(X)+kN(X)+jN(X)(X+V),
    E=G(-V)=P(-V)+kN(-V),
    G(E)=-A^(2m),

where k>=0, j is integral, E>1. A multiple of the six-root product can be discarded because it vanishes at all six preterminal inputs. This is precisely the previous normalization, not an assumption that the original polynomial has degree at most five.

## 2. Four-factor identity (valid for all k and j)

Define the integer polynomial K(X)=-(G(X)+1)/(X-1); division is exact since G(1)=-1. Then

    K(A)=(A+1)w/2,
    E-1=V(A-1)Q,
    Q=1+((A+1)/2)w[c+b(V+1)+k(V+1)(V+A)].

For the second identity, direct evaluation gives (E-1)/V=2+c(V+1)+b(V^2-1)+k(V^2-1)(V+A). Subtract 2+2c=A-1 and use V-1=Mw. Also Q is even: A=1 mod 8 implies (A+1)/2 and c odd, w and V odd, so the bracket is odd. As E>1, Q/2>0.

Since G(-1)=A, polynomial congruence gives E-A=(V-1)L=MwL for some integer L (the sign is absorbed into L). Likewise K(E)-K(A)=(E-A)D for some integer D. Thus

    K(E)=((A+1)/2)w S,    S=1+(A-1)LD.

At the terminal step r-1=(E-1)K(E), so K(E)>0 and S>0. Consequently the following exact factorization is into **positive integers**:

    R_m(A^2) = (A^(2m)-1)/(A^2-1)
             = w V (Q/2) S.                                  (1)

Here R_m(x)=1+x+...+x^(m-1). This derivation uses the full reduced polynomial, including the quintic j, and does not rely on any bound on A or b. All four factors individually divide the repunit. When m=1, (1) is already impossible because V>1.

## 3. Prime-power repunit factors

Let m=ell^h, h>=1, ell an odd prime, x an integer. Every prime q dividing R_m(x) is either ell or is 1 mod ell. Indeed q cannot divide x because the repunit would be 1 mod q. If x=1 mod q, the repunit is m mod q, so q=ell. Otherwise x^m=1 mod q by the geometric-series identity. The multiplicative order of x modulo q is then a nontrivial divisor of ell^h, and by Fermat's theorem divides q-1. Thus ell divides q-1. In particular any positive divisor of R_m(x) is 0 or 1 mod ell, by its prime factorization. Also ell divides R_m(x) iff x=1 mod ell: the forward implication is the prime-factor argument just given (the order cannot be a nontrivial ell-power in a group of order ell-1), and the reverse is R_m(1)=m mod ell.

Apply this to x=A^2 and the factors in (1). Thus w,V,Q/2,S each lie in residues {0,1} mod ell, and ell divides their product iff A^2=1 mod ell.

* If w=0 mod ell, the expression for Q gives Q=1, impossible since Q=2(Q/2) must be 0 or 2 mod ell. Hence w=1.
* If V=0 mod ell, then ell divides the repunit, so A^2=1 and M=0 mod ell; but V=1+Mw=1, contradiction. Hence V=1.
* Now Mw=0 and w=1 imply A=+/-1 mod ell. A=-1 would give Q=1, the same contradiction. Thus A=1.
* From w=(2b-1)A+4=1 we get b=-1. Here c=-1 and (A+1)/2=1, giving Q=-2+4k mod ell.
* S=1+(A-1)LD=1 mod ell. Since A^2=1, ell divides R_m(A^2); the other three factors w,V,S are units, so Q/2=0 mod ell. This gives 2k=1 mod ell.

This proves the claimed obstruction. The least nonnegative integer satisfying the last congruence is (ell+1)/2, so the necessary quartic coefficient is at least that large. For the valuation claim, the elementary odd-prime lifting-the-exponent identity gives v_ell((A^2)^(ell^h)-1)=v_ell(A^2-1)+h, since A^2=1 mod ell and A>1. (Equivalently, each step x -> x^ell increases v_ell(x-1) by one, by binomial expansion.) Thus v_ell(R_m(A^2))=h, and (1) allocates that entire valuation to Q/2.

At t=38, m=19 and the exact low-degree rigidity gives k=j=0, contradicting 2k=1 mod 19. At t=34 the same argument applies with ell=17, replacing the earlier finite census by an analytic argument. Combining t>=38 from the earlier work, t=2 mod 4 and the new exclusion gives t>=42. Since A=p^s=1 mod 8 forces even s for p=5 mod 8, v>=84 in that case.

## 4. Formalization and evidence boundary

[SixStepCyclotomic41.lean](../sims/SixStepCyclotomic41.lean), exact blob 1e25c94d277a8f8acf7b75b1967185ed7997d748, passes Lean 4.36.0-rc2 with Std only. Its 15 printed declarations use only propext, Classical.choice and Quot.sound. It defines the actual reduced polynomial G with all three Newton coefficients, a=(A-1)/2, and the repunit recursively. It proves exact evaluations, polynomial difference divisibility, S=1+2a*u, the product identity, Q even, and the complete normalized modular argument (including positive divisors and the forced congruence on k). The final normalized theorem and cubic contradiction isolate the elementary prime-product and repunit-residue hypotheses; their analytic proofs are Section 3, not claimed kernel-checked at this checkpoint. The original literal-orbit reductions and LTE valuation are analytic. No finite search is used in the ratio-38 exclusion.

Independent mathematical review and scoped priority remain pending. The exact general six-step existence question and source-level Q3 remain unresolved; no original-solution count increment.
