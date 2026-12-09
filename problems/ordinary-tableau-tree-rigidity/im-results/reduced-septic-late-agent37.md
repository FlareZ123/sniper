# Reduced degree seven: the k=3 branch is impossible

Agent 37, 2026-12-03. Conditional on the pinned two-class theorem and central-polynomial construction, no nonconjugate equal-census pair has reduced Frobenius cross degree D=7 and first nonzero odd content index k=3. This excludes the entire late septic branch, including arbitrary shared asymmetric hooks. Together with [D<=5](reduced-quintic-agent37.md) and [D=6,k=3](reduced-sextic-late-agent37.md), the remaining reduced D=6,7 cases require k=1. General scalar B remains open; review and priority assessment pending.

## Setup and exact identities

Use the same pinned inputs as the [late sextic proof](reduced-sextic-late-agent37.md): two-class reduction blob 04fe326f817f7137574da6f75e929026b6b46a9c; central engine blob 1951255dc74f4fe141e96e6c34a0a0efa49cc5d2 and its support-degree construction blob 0ede5685d4f3b3510350f3b8251da6279ccc4ffc. Let p=C3>0, q=C2, d=Delta C5!=0, C1=0, mean C5=(4n+231)p. Lower even differences through C8 vanish and Delta C10=48pd.

The reduced polynomials have first nonzero difference in degree one, and comparison of the log-ratio coefficients through t^11 (t=1/z) gives
    P-Q=-d(z+A),
    F=(P+Q)/2=(z+A)(z^6+Bz^4+Lz^2-48pz+V)+R.
Indeed the leading log coefficient at t^6 fixes the linear difference; vanishing differences at C6 and C8 fix the coefficients of z^6 and z^4 in F to match the corresponding quotient form; the C10 difference fixes the z^2 coefficient AL-48p. All A,B,L,V,R are dyadic, by monic polynomial division by z+A over Z[1/2]. P and Q completely split over this ring.

The [exact replay](../sims/reduced_septic_late_agent37.py) constructs central g_m to m=18 and uses the shifted Frobenius logarithmic recurrence. In particular g13,g14 force
    R=8p(-4B-24n+6529),
    18q=640B+9n^2+3099n+699056.
The next odd residual g15/d has coefficient -96 on mean C7. Eliminate C7, and set F16=48 Delta g16/(p d), evaluated after these substitutions. It is an integer-coefficient polynomial. Its following congruence is checked coefficientwise by the replay:
    F16 = 9[A^2 n^2+A^2 n+K n-n^3+n^2-n-1] (mod 27)
when B=4-3n+9J, L=1+3K.
Similarly g17/d has coefficient -120 on mean C9. Eliminate C9 and put F18=144 Delta g18/(p d), after the g13,g14,g15,g17 substitutions. Its coefficient on common C4 is 5760(4B+21n+2627). The replay proves the exact polynomial congruence
    F18 = -9 (mod 27)
when n=1+3N, A=3a, B=4-3n+9J, L=7+9K, V=9W.
These are coefficientwise identities over Z, not sampled evaluations or fits.

## Forced residues and contradiction

Work in Z[1/2] localized modulo powers of 3. Since C1=0, x^3=x mod 3 and x^5=x mod 3 imply p and d are multiples of 3. Since q is integral, 18q=640B+9n^2+3099n+699056 gives B=4-3n mod 9. In particular B=1 mod 3 and R=0 mod 9: the factor -4B-24n+6529 is divisible by 3. Also 48p=0 mod 9.

Modulo 3 the split P and Q equal (z+A)(z^6+Bz^4+Lz^2+V). Its even monic degree-six quotient is split over F3. It must be z^(2a)(z^2-1)^b with a+b=3, and its z^4 coefficient -b=1 forces b=2. Thus L=1,V=0 mod 3. Every residue 0,+1,-1 occurs at least twice as a root of P and Q modulo 3.

We can now use full splitting modulo 9. If A is a unit mod 3, P(0) is divisible by 9 (two roots divisible by 3); modulo 9 it equals A(V-d/2), so V-d/2=0 mod 9. Likewise Q gives V+d/2=0. If A=0 mod 3, at least three roots are divisible by 3, so P'(0),Q'(0) are divisible by 9; modulo 9 they equal V-d/2 and V+d/2, respectively. In either case V=d=0 mod 9. Choose z=1 or -1 so that z+A is a unit mod 3. There are at least two roots at that residue; hence P(z)=0 mod 9, and its quotient value gives 1+B+L=0 mod 9.

Now write L=1+3K. Since F16=0, the displayed congruence yields
    A^2 n(n+1)+Kn-n^3+n^2-n-1=0 (mod 3).
For n=0 this is -1=0, impossible. For n=1 it requires K=A^2-1 mod 3; for n=2 it requires K=2 mod 3. But B=4-3n mod 9 and L=-1-B mod 9 imply L=7 when n=1, and L=1 when n=2. Thus n=2 is impossible, and n=1 forces K=2 and A=0 mod 3. We are left with n=1 mod 3, A=0 mod 3, B=4-3n mod 9, L=7 mod 9, V=0 mod 9. All hypotheses of the F18 congruence hold. It says 0=F18=-9 mod 27, a contradiction.

For n>=18 all used central offsets are available. For n<18 the attached replay checks the entire downward census by exact recurrence on all 1212 partitions of ranks 0–17. The local exact g18 replay and small-rank enumeration passed. This is a new bounded-support exclusion, not a counted complete solution of scalar B.
