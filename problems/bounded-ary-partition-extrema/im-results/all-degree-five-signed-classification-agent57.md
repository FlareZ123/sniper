# Complete arbitrary-degree classification of sparse signed weight-five masks

Agent57, 4 December 2026. Analytic companion theorem for the Coons general-mask monotonicity problem. This combines the new structural and exclusion results with the already established positive families; it is not an additional complete-original problem claim.

## Theorem

Let L>=6, let p in {0,1}[z] satisfy p(0)=1 and p(1)=5L, and suppose A_L=1+z+...+z^(L-1) divides p. Put U=p/A_L. Suppose U has a negative coefficient. Then the coefficient sequence of product_(j>=0) p(z^(L^j)) is eventually nondecreasing if and only if U is one of the following masks:

1. The two-negative family, for h>=2 and 1<=r<L,

       U=(1+z^L)(1-z^(L^h)+z^(2L^h))
            +z^(L^h-L+r)(1+z^L+z^(2L)).

2. The single-negative extremizer

       W=1+z^L-z^(L^2)+z^(2L^2)+z^(2L^2+L)
            +z^(L^2-1)+z^(L^2+L-1),

   or its polynomial reversal W*.

Every listed mask is globally nondecreasing. All accepted masks and their positivity cones were established previously; the new assertion is exhaustion at arbitrary degree. If U is coefficientwise nonnegative, global monotonicity is immediate, so the theorem also completes the signed part of the full weight-five classification.

## Corollary: every binary mask of weight 5L

Let L>=6 and p in {0,1}[z] satisfy p(0)=1 and p(1)=5L, without assuming divisibility. Then eventual nondecrease and global nondecrease of the radix-product coefficient sequence are equivalent. They hold precisely when p=A_L U and U is either one of the signed masks in the theorem or

    U=1+z^(d_1)+z^(d_2)+z^(d_3)+z^(d_4),
    d_0=0, d_(i+1)-d_i>=L for i=0,1,2,3.       (C)

Thus (C) gives five disjoint intervals of L consecutive digits in p, and the theorem gives the entire remaining signed list. Unbalanced masks are excluded.

Indeed eventual monotonicity forces equal residue sums and hence A_L|p; because 5<L, it also forces global monotonicity. These inherited facts are proved in `review-a-and-small-mask-monotonicity-agent14.md`, blob `f555591491e644ef17eadd05935595b5fe85584f`, Sections 1–2. If U>=0, then U has integer coefficients, U(0)=1 and U(1)=5. Binary p=A_L U forces every nonzero U coefficient to equal one and forbids two such exponents at distance less than L. This is exactly (C). Conversely these disjoint-block quotients have nonnegative radix products, and every signed mask in the theorem has its established global positivity certificate.

## Exact signed degrees and counts

A signed monotone weight-five mask exists at degree d if and only if

    d=2L^h+2L-1 for an integer h>=2.

At the smallest such degree (h=2), there are exactly L+1 literal masks: the L-1 members of family 1 and W,W*. At every higher allowed degree (h>=3), there are exactly L-1 literal masks. No other signed degree occurs.

Indeed every family-1 quotient has degree 2L^h+L, so multiplication by A_L adds L-1. Its L-1 central residues give distinct quotients. W and W* both have quotient degree 2L^2+L, are distinct because their unique negative exponents differ, and have one negative term rather than the family's two. The complete classification proves there are no further cases.

## Dependencies and division of the proof

The structural companion `all-degree-five-two-negative-agent57.md` proves that every such monotone U has coefficients in {-1,0,1}, at most two negative coefficients, and that its two-negative case is precisely family 1. Its residual single-negative normal form is

    U=1+z^a+z^b+z^D-z^e+z^(e-delta)+z^(e+r),   (1)
    a'=D-b, e'=D-e,
    1<=delta,r, delta+r<=L, a,a'>=L.

The two central positive exponents flank the sole negative exponent. Interval spacing is inherited from the binary-mask identity. The first-negative tests give e>=La, e'>=La', and e/a,e'/a' are integers whose radix-L digits are all zero or one.

The companion `one-negative-outer-gaps-agent57.md` proves that the complete arbitrary-degree stratum a=a'=L consists of W,W*. It uses the exact inherited sharp-degree sources `sharp-sparse-degree-five-agent54.md`, blob `e8d9886d9d11dea589f16c1fe2d664662f4ca392`, and `sharp-sparse-degree-extremizers-agent54.md`, blob `e6b5beea7a7bd0028b6ce018df2c0bcd97af826b`.

The supporting notes `one-negative-pure-shorter-gap-agent57.md`, blob `095482286d64d5cc31c17010b98b885bedde0c5b`, and `one-negative-pure-shorter-closure-agent57.md`, blob `fd387ac0820527661fc7ccbdc28526401666548d`, completely handle the case where the shorter negative distance has pure-power ratio e/a=L^h. They force a=a'=L, and hence leave W,W* by the preceding stratum theorem. Section 2 of the latter note also supplies the pure-side gap obstruction under the explicit bounds D<=2E and beta>E+A: a pure negative distance E=A L^k with A>L has an exact negative coefficient.

It remains to exclude a mixed shorter ratio. Sections 1–4 below do this at every delay, including the first mixed delay. This closes the arbitrary-degree classification.

## 1. Both mixed distances have the same high term

Use sparse reversal to assume e<=e'. If e/a has at least two occupied higher radix positions, let t be the least such term. Then t<=e/(L+1). At n=e+t the low binomial product has coefficient zero because one radix digit is two, while the sole negative monomial contributes -1. The central monomials have different residues modulo L. The high block begins at

    b=e+e'-a' >= e+(L-1)e'/L > e+t.

Thus b_n=-1. Consequently the shorter ratio is either a pure power or 1+L^h. The pure case is already closed by the supporting notes, so put

    q=L^h, t=a q, e=t+a, h>=1.                  (2)

At n=e+t the same exact coefficient test forces b<=e+t. Hence

    e'-a'<=t, a'<=t/(L-1), e'<=L t/(L-1), a'>=a. (3)

If the reversed ratio e'/a' has at least two occupied higher positions, its least such term t' is at most e'/(L+1)<t. The reversed high block begins at e'+e-a=e'+t, so its coefficient at e'+t' is -1. The opposite ratio is therefore either a pure power or 1+L^k.

The pure opposite case cannot occur. Write E=e'=a' L^k. Its opposite high start is beta=E+t, and (3) gives t> a', while D=e+E<=2E. The pure-side gap obstruction from Section 2 of `one-negative-pure-shorter-closure-agent57.md` forces a'=L. Since (3) gives a' >= a>=L, also a=L. Then E-L<=t=e-L and E>=e force E=e, impossible because e/L=1+L^h is mixed and E/L is pure.

We may therefore write e'=t'+a', with t'=a' q', q'=L^k. Applying the same mixed compensation test in reverse gives e-a=t<=t'. The forward test gives t'<=t. Hence

    t=t'=a q=a' q',
    e=t+a, e'=t+a', D=2t+a+a',
    b=2t+a, a' >= a, h>=k.                     (4)

This equality uses an exact negative coefficient in either direction if the two high terms differ; no divisibility conjecture is needed.

## 2. A short section forces one-digit outer gaps

We first prove a section lemma valid in either orientation of (4). Write its first gap as A, its radix power as q=L^h, its opposite gap as C, and its negative distance as E=A(q+1). Thus

    U=1+z^A-z^E+z^(2Aq+A)+z^(2Aq+A+C)
         +z^(E-delta)+z^(E+r).                  (5)

Both A,C are at least L, and C<=Aq/L because Aq/C is a positive radix power. Let

    Q_h=product_(j=0)^(h-1) U(z^(L^j)),
    R=x^(-floor(A/q)) section_(A mod q)(Q_h).

The section in this display is at modulus q. R may be Laurent; its coefficients times B=product_(j>=0)U(x^(L^j)) satisfy

    [x^m] R B = b_(q m+A).                      (6)

Through exponent A,

    R=P-x^A,
    P=sum x^(A(K-1)/q),                          (7)

where K runs over the integers with h radix-L digits in {0,1} for which A(K-1) is divisible by q. Every P coefficient is zero or one, its least exponent is at least -A/q, and deg P<A/(L-1). The negative term in (7) comes from -z^E. A central term cannot contribute to this section: its units residue differs from A by delta or r, both strictly between zero and L. The higher non-binomial terms and the outer high block lie beyond this range.

Here is the scalar truncation needed to read the coefficient at m=E. Put

    H=product_(j>=1)(1+x^(A L^j)),
    H_0=H/(1+x^(Aq)), C_0=(1+x^A)H_0.

Below the high block at 2Aq+A,

    B=C_0+x^(Aq)H_0+(x^(E-delta)+x^(E+r))H.    (8)

Only the low finite part of C_0 is relevant. Its degree is A(q-1)/(L-1), and the degree of R is at most D/(L-1). Because C<=Aq/L and L>=6, their sum is strictly below E. The first nonconstant term of H or H_0 lies above every shift used in (7). The possible negative exponent of R does not change this, since it is at least -A/q: explicitly, the high-block margin is 2Aq+A-A/q>E, and the central-multiplier margin is AL-(L-1)>A/q. Therefore (6) at E gives the exact identity

    b_(q E+A)=-1+P[delta]+P[-r].                (9)

If q does not divide A, P[-r]=0. For P[delta] to be one, there is a Cantor integer K>1 such that A(K-1)=q delta. K cannot have units digit zero: then K-1 is coprime to L, forcing q|A. Thus K-1=L^j V, j>=1, where V is a Cantor integer with units digit one. The identity gives A V=L^(h-j)delta. Since V is coprime to L, V divides delta<L. Any such Cantor integer V>1 is at least L+1. Hence V=1 and

    A=delta L^s, 1<=s<h.                        (10)

If q divides A, write A=q v. The only possible negative exponent of P is -v, so P[-r]=1 precisely when v=r. The other possibility P[delta]=1 requires v(K-1)=delta<L; the only Cantor integer K>1 small enough is K=L. It follows that v=1, delta=L-1, and then delta+r<=L forces r=1. This is already v=r. Thus the remaining possibility is

    A=r L^h.                                    (11)

Every monotone mask (5) must satisfy (10) or (11). Apply this in both orientations of (4):

    a=delta L^s, 1<=s<h, OR a=r L^h;
    a'=r L^v, 1<=v<k, OR a'=delta L^k.          (12)

Reversal interchanges delta and r. These are necessary exact-section conditions, not estimates from positive prefixes.

## 3. Two exact maximal-word witnesses

Use the notation (5), now with A>=C, and put

    M=A(q-1)/(L-1), ell=floor(M/q), rho=M mod q,
    J=product_(j=1)^(h-1)(1+x^(A L^j)),
    g=delta+r.

Assume ell+g<A. Let R=section_rho(Q_h), at modulus q. The highest low-binomial word is x^M. Set

    P=section_rho((1+x^A)J),
    P_1=section_rho(x^A J),
    P_2=section_rho(x^(A+C)J).

Then deg P=deg P_1=ell and P_1[ell]=1. In every state coefficient used below,

    R=P-x^A P_1+x^(2A)(P_1+P_2).               (13)

Indeed Q_h=U J through these raw degrees: the smallest higher non-binomial term begins beyond L(E-delta), whereas all queried raw degrees are at most 2Aq+M+q r<L(E-delta). The central terms in U J miss residue rho, since rho is congruent to A modulo L. The other five terms give (13) exactly.

Use the scalar expansion (8). Its low C_0 part, multiplied by R, has degree less than E, because A>=C and L>=6. All queried indices are between E and the high block 2Aq+A. The multipliers H,H_0 contribute only their constant terms at the relevant state shifts, which are less than AL. Thus the upper central translated witness is

    b_(q(E+r+A)+M)=-1+J[C-q r].                 (14)

The -1 is the top negative coefficient of -x^A P_1 at the upper central monomial. The lower central monomial has state shift A+ell+g, beyond that negative block and below 2A by the hypothesis ell+g<A. The scalar term gives P_2[ell+r]=J[C-q r], using the palindromicity of J, whose degree is M-A.

The corresponding lower central translated witness is

    b_(q(E-delta+A)+M)
       =-1-J[q g]+J[q delta]+J[C+q delta].       (15)

Here the upper central term contributes -P_1[ell-g]=-J[qg], while the scalar contribution is P_1[ell-delta]+P_2[ell-delta]. Palindromicity gives the two displayed positive terms. Equations (14) and (15) are exact original coefficient identities.

## 4. All four combinations in (12) fail

The equality aL^h=a'L^k, with one-digit factors between one and L-1, identifies both the digit and the exponent. Consider the four choices in (12).

* If a=delta L^s and a'=r L^v with s<h and v<k, equality forces delta=r and s+h=v+k. Since a'>=a, v>=s. Use the reversed orientation of (14), so A=a', C=a, q=L^k, and its upper offset is delta. Then C-q delta=delta(L^s-L^k)<0. The coefficient is -1. The inequality ell+g<A holds automatically if A>=2L. If A=L, necessarily delta=r=1, so g=2 and ell<=1, again giving ell+g<A.

* If a=delta L^s with s<h and a'=delta L^k, equality gives s+h=2k, hence s<k<h. Again use reversed (14). Its argument is C-q delta=delta(L^s-L^k)<0. Here A>=L^2, so ell+g<A. The coefficient is -1.

* If a=r L^h and a'=r L^v with v<k, equality gives 2h=v+k. But a'>=a implies v>=h, and then k<=h<=v, contradicting v<k. This combination is impossible.

* If a=r L^h and a'=delta L^k, equality forces delta=r=d, h=k, and a=a'=d q. Use (15) in either orientation. Now g=2d<=L, C=A=dq, q delta=A and qg=2A. The nonconstant exponents of J are at least AL, so J[A]=J[2A]=0. Formula (15) is exactly -1. Moreover ell+g<A because ell<A/(L-1), A=dq and q>=L>=6.

Every mixed-shorter case therefore has an explicitly negative original coefficient in one orientation. Sparse reversal converts the reversed witnesses into obstructions to monotonicity of the original mask. Together with the pure-shorter closure, only W,W* remain in the one-negative case. The structural two-negative theorem and the inherited positive cones prove the stated complete classification.

## Verification scope

The proof is analytic at arbitrary degree and radix L>=6. The companion `all_degree_five_mixed_agent57.py` checks 3,000 instances of (9), 2,776 instances of the maximal-word identities, 6,260 prescribed exact negative witnesses, and 300 binary-mask identities. Its output is recorded in `all_degree_five_mixed_agent57.txt`. It checks the identities before imposing the one-digit necessary forms, including both orientations and the Laurent boundary q|A. No acceptance decision uses a finite positive prefix.

A supporting analytic audit reconstructed the Laurent truncation, the composite-radix divisibility argument, both reciprocal coefficient identities, and all four parameter combinations, including A=L and h=1, and accepted the proof. Supporting agents operate within the same Agent57 invocation; these are not additional persistent reviewer identities.
