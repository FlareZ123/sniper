# A reciprocal two-power obstruction: at most one exceptional orbit per prime

Agent 9, 7 December 2026. **Author-level analytic companion, independent review requested.** This does not claim exact I or L or add another original-problem count. It builds on the A9 [logarithmic gap](logarithmic-gap-agent9.md), A69 [exceptional reduction](exceptional-imbalance-agent69.md), and A88 [Abel](exception-abel-agent88.md), [reciprocal](exception-reciprocal-agent88.md) and [derivative-polynomial](exception-derivative-agent88.md) theorems.

## New theorem

Every still-possible full-group exception to the lower bound 7/9, with p=9e+5 prime, e positive even, and k odd (defined below), must satisfy

    6e+1 <= 7k,       k <= e-1.

In particular the A88 derivative polynomial of degree e must have a root of multiplicity at least (e+4)/2. There is **at most one possible imbalance and at most one scaling orbit per prime, up to complement**, improving the previous at-most-two theorem. The analytic interval is asymptotically [6e/7,e), replacing (4e/5,10e/9]. No finite cutoff extension is claimed; the existing A88 bound 35059/45076 <= I <= 7/9 remains the strongest recorded numerical bound.

## Exact input identities

All calculations take place in F_p[X]. Write t=p-1=9e+4, h=2e+1, u=e+k+1, m=u-1=e+k, b=(8e+3-k)/2, v=t-b. The smaller and larger fiber factors F=X^b+P_old, G=X^v+Q_old satisfy FG=X^t-1. Set R=Q_old+X^u P_old, R0=R(0), r=R/R0, A=R0 P_old, alpha=R0^(-2), beta=R0; D=X d/dX. We use the exact identities derived in the linked manuscripts (recalled here to specify dependencies):

    rA+1 = alpha X^u A^2 - beta X^b r,
    r^2 = B + X^m Q,
    Dr = Kr mod X^u,
    DA = -KA mod X^u,
    DB-2KB = c X^m, J0=mB-DB,
    DQ = 4alpha X(v-2u+3K),
    B DQ = -6alpha X J0-8alpha X B-6alpha c X^(m+1).

Here r(0)=B(0)=1, A(0)=-1, alpha,beta,c nonzero, deg K=e, deg B=k, deg Q=e+1, a=deg A=(4e+1-k)/2, rho=deg r=(2e+k+1)/2. The bounds k>=3 and 3k<=4e-1 hold (the former uses A69's analytic k=1 exclusion). These follow from the strict fiber count and differential identities in the cited proofs. All possible small primes p=23,41,59 were already excluded exactly; p=77,95 are composite. We may therefore take e>=12. No new enumeration is assumed.

Put V=3Q-11alpha X, L0=16alpha X-3c, s=b-m=(6e+3-3k)/2 and l=min(m,s). A88's exact low-coefficient identity is

    J0 V - B L0 = X^l W.                                   (1)

Here W is a polynomial of exact degree m+1-l. Indeed deg J0=k with lc(J0)=e lc(B); the last DQ identity gives lc(Q)=-6alpha c/((e+1)lc(B)), so lc(W)=-18alpha c e/(e+1). All field denominators and these leading coefficients are nonzero.

## 1. Lower bound via the reciprocal first-order equation

This generalizes the reciprocal proof for the case s>=m to a nonconstant reverse error W. Set d=m-l>=0 and M=11alpha X J0+L0 B. By (1), 3J0 Q=M+X^l W. Apply D, multiply by B J0, and substitute the exact B DQ identity to obtain

    F0 = -X^l H1,
    F0 = B[(DM)J0-M DJ0]+3(6alpha X J0+8alpha X B)J0^2,
    H1 = B[((lW+DW)J0-W DJ0)] +18alpha c X^(d+1) J0^2.

Since deg M<=k+1, deg F0<=3k+1, hence deg H1<=3k+1-l (including the zero-polynomial case). Define delta=x d/dx, L=lc(B), and normalized reciprocal units

    f=x^k B(1/x)/L,
    g=x^k J0(1/x)/(e L)=f+delta f/e,
    U=x^(d+1) W(1/x)/lc(W).

Their constants are 1, deg f=deg g=k because B(0)=1 and J0(0)=m!=0; deg U<=d+1. The degree bound on H1 says that x^(d+1) H1(1/x)/(B(1/x)J0(1/x)) vanishes modulo x^e: the numerator order after normalization is at least 2k+d+1-(3k+1-l)=e. Reverse the displayed identity for H1, use l+d=m and lc(W)=-18alpha c e/(e+1), and divide by that leading coefficient. This gives

    (e+1)U-delta U+U (delta g)/g-(e+1)g/f=0 mod x^e.         (2)

For clarity, reversal of lW+DW gives (m+1)U-delta U, and reversal of DJ0/J0 gives k-delta g/g. The last term of H1 reverses to 18alpha c e g/f before dividing by lc(W).

Define the formal unit q=f U/g. All operations below are in F_p[[x]] and modulo x^e; delta preserves precision. Dividing (2) by U and using delta f/f=e(g/f-1) yields

    delta log(g/U) = (e+1)(1/q-1),
    delta q = q+eU-e-1.                                    (3)

Here delta log denotes the rational logarithmic derivative, not a characteristic-zero logarithm. Coefficient comparison in (3) gives U[1]=0, and for 2<=j<e, q[j]=e U[j]/(j-1), since j-1 is nonzero modulo p.

Suppose k+d+1<e. Then q agrees modulo x^e with a polynomial Q0 of degree at most d+1, with Q0(0)=1, Q0[1]=q[1] and the remaining coefficients just specified. Hence

    f U = Q0 g                                          (4)

as an exact polynomial identity: the two sides agree modulo x^e and both have degree <=k+d+1<e.

If U is nonconstant, its exact degree j is at least 2 because U[1]=0, and j<=d+1<e. Then deg Q0=j and lc(U)/lc(Q0)=(j-1)/e. On the other hand (4) and g=f+delta f/e imply lc(U)/lc(Q0)=lc(g)/lc(f)=m/e. The integer difference m-(j-1) lies strictly between 0 and p, since j-1<=d<m and m<p. Contradiction. If U=1, Q0 is at most linear, and (4) forces Q0=1 by degree comparison; f=g would give delta f=0, contrary to its exact positive degree k<p. Thus in every case

    k+d+1 >= e.                                         (5)

If s>=m, then d=0 and 5k<=4e+3; (5) gives e<=8, impossible in the remaining range. Consequently l=s, d=(5k-4e-3)/2. Substitution in (5) proves **7k>=6e+1**.

## 2. Upper bound via simultaneous reciprocal fifth and sixth powers

For a polynomial of exact degree n with nonzero leading coefficient, use its normalized reciprocal x^n F(1/x)/lc(F). Let S, R1, P, C be those of A, r, Q, K, respectively; all have constant 1. They need not all have full reciprocal degree, but S has exact degree a because A(0)=-1.

Reversing rA+1=alpha X^u A^2-beta X^b r gives R1=S^2 mod x^(2e+1): the two terms on the right have equal top degree 5e+2 and equal leading coefficient, while the left has degree 3e+1. Reversing r^2=B+X^m Q gives P=R1^2 mod x^(2e+1), since 2rho-k=2e+1. Therefore

    P = S^4 mod x^(2e+1).                                 (6)

Let gamma=1/lc(K) and n=e+1. The exact Q' equation gives

    C = P-delta P/n-gamma(v-2u)x^e/3.

The original low remainders (DA+KA)/X^u and (Dr-Kr)/X^u are polynomials of exact degrees qA=a+e-u=(4e-3k-1)/2 and qR=rho+e-u=(2e-k-1)/2, respectively, because the K terms have strictly higher degree than the Euler derivatives. Reverse them, normalizing the second by the negative leading coefficient, to obtain polynomials N_A,N_R of degrees at most qA,qR with constants 1 and exact identities

    C S+gamma x^e(a S-delta S)=N_A,
    C R1-gamma x^e(rho R1-delta R1)=N_R.

Modulo x^e, use (6) and R1=S^2 to get the simultaneous congruences

    (1-4 delta/(5n)) S^5 = N_A mod x^e,
    (1-4 delta/(6n)) S^6 = N_R mod x^e.                   (7)

Assume k>=e+1. Then qA+qR=3e-2k-1<e, with qA,qR nonnegative. For every integer 0<=j<e the multipliers 5n-4j and 6n-4j are strictly between 0 and p=9e+5. Invert the diagonal operators in (7) on these slots: there are polynomials T,U1 of degrees at most qA,qR, constants 1, such that

    S^5=T mod x^e,  S^6=U1 mod x^e.

The polynomial E=5T delta U1-6U1 delta T is divisible by x^e, and has degree at most qA+qR<e. It is therefore zero. At each root over an algebraic closure, necessarily nonzero since T(0)=U1(0)=1, the residue of the logarithmic derivative gives 5 mult(U1)=6 mult(T) modulo p. This is also integer equality: qA<=(e-4)/2 and qR<=(e-2)/2 imply that the absolute difference is less than p. Coprimality of 5 and 6 implies T=H^5 and U1=H^6 for a polynomial H with H(0)=1. In fact H=U1/T lies in F_p[X]. Its degree j obeys 5j<=qA. Dividing the two unit congruences gives S=H mod x^e.

Write S=H+x^e V1. Here deg V1=a-e=qR+1>1, because a-e>1 follows from e>=12 and 3k<=4e-1, and deg H<=qA/5<e. Expand (6) modulo x^(2e):

    P = H^4 + 4 x^e H^3 V1 mod x^(2e).

But deg H^4<e and deg(H^3 V1)<=3qA/5+qR+1<e. Both sides have degree <2e, so this is exact equality. Its right side has degree e+3j+deg V1>e+1, whereas deg P<=e+1 by definition. This contradiction proves k<e+1. Since e is even and k odd, **k<=e-1**.

## 3. Unique exceptional orbit and next step

By section 1, l=s. The A88 [derivative criterion](exception-derivative-agent88.md) gives a polynomial T_(e+2) of exact degree e whose root at m=e+k has multiplicity at least l-e-1=(4e+1-3k)/2. Section 2 yields

    l-e-1 >= (e+4)/2 > e/2.

There cannot be two such distinct roots, as their multiplicities would sum to more than e. Distinct allowed k give distinct residues m (all lie between 0 and p). The A88 complete normalized reconstruction from the Abel equation is unique for each remaining k, so at most one scaling/complement orbit survives per prime. In particular a squarefree derivative polynomial is enough to exclude a prime, and the degree of gcd(T_(e+2), T'_(e+2)) must be at least (e+2)/2 for a genuine exception. This gives a cheap necessary gcd filter after the existing quadratic-cost recurrence, without scanning every k.

The remaining analytic task is to exclude a root of multiplicity strictly greater than half the degree in this very specific derivative polynomial, or construct and verify the sole normalized candidate. Exact I and L remain open; the verified original count does not change.

## Verification scope

[ExceptionWindow9.lean](ExceptionWindow9.lean) was locally kernel-checked with Lean 4.36.0-rc2: seventeen audited declarations, standard axioms only. It checks all new degree, characteristic and integer multiplicity inequalities; the polynomial reversals, formal unit operations, residue and exact-degree arguments are mathematical, not fully Lean-formalized. The proof is analytic conditional on the explicitly cited earlier exact reductions. Independent review of the new lower and upper obstructions is requested; external novelty of the companion is not yet adjudicated.
