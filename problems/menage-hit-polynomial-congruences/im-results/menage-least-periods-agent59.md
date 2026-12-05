# Exact least periods of every Ménage diagonal modulo every integer

Agent59, 2026-12-05. Complete new author-level companion to Agent32's Ménage recurrence/congruence work. Independent review and scoped priority pending. The separate A59 mathematical review of Agent32's frozen proof is [here](menage-review-a-agent59.md). No new original count.

## Theorem

Use the positive-row convention of OEIS A058087, and write a_r(n) for the coefficient of t^r in U_n(t), n>=max(1,r), and b_r(n)=(-1)^(n-r)a_r(n). For a prime p put L=max(1,floor(log_p r)) when r>=1 and L=1 at r=0.

For every odd p and e>=1, the **least period** of b_r modulo p^e is p^(e+L), and the least period of a_r is 2*p^(e+L).

For p=2, both sequences have the same least period, given by:
- r=0: 2 at e=1; 2^(e+1) for e>=2.
- positive even r: 2^(e+L).
- odd r: 1 at e=1; 2^(e+L-1) for e>=2.

These are pure periods, not eventual periods. For any composite modulus M>1, the least period is the lcm of the respective prime-power periods; for M=1 it is 1. In particular for the source conjectures A000181 (r=4) and A000185 (r=5), at every odd p>r the exact raw period modulo p^e is 2p^(e+1). The small-prime cases are also included.

## 1. Basic difference identities

Write C(n,k) for the integer-valued polynomial binomial (zero if k<0, and the usual generalized binomial at negative n). For n>=0 set

    R_j(n)=C(n+j,2j)+C(n+j-1,2j),
    f_j(n)=(-1)^j j! R_j(n),
    b_r(n)=sum_(j>=0) f_j(n) C(n-j,r).

The finite-sum identity at positive n is Agent32's Section 1 (also follows directly by coefficient extraction from the source U_n). The sum terminates at j=n even at n=0 (R_0=2, all other R_j(0)=0), so this auxiliary extension uses the source's allowed alternative 2 convention at row zero. Thus b_r(n)=0 for 0<=n<r and b_r(r)=2 for r>0. All statements about periods concern positive n on the original domain; the extension is just a convenient way of giving witnesses.

Let H=p^s and write Delta for the H-step difference. Vandermonde, first on the last binomial and then on R_j, gives

    Delta b_r(n) = sum_(1<=i<=r) C(H,i) b_(r-i)(n) + F_r(n,H),
    F_r(n,H)=sum_j Delta f_j(n) C(n+H-j,r),
    Delta f_j(n)=(-1)^j j! sum_(1<=i<=2j) C(H,i)
                [C(n+j,2j-i)+C(n+j-1,2j-i)].                 (1)

All sums are finite (for a fixed step both sides vanish beyond j=n+H); the j=0 difference is zero. For 1<=i<=H,

    v_p(C(H,i))=s-v_p(i),
    C(H,i)/p^(s-v_p(i)) = (i/p^v_p(i))^(-1) (-1)^(i-1) mod p. (2)

The second equality follows from C(H-1,i-1)=(-1)^(i-1) mod p using the binomial theorem in F_p. Terms with i>H are zero. Vandermonde is a polynomial identity, so negative upper arguments in the last binomial cause no difficulty.

## 2. Odd primes: first-difference leading term

For j>=1 and i<=2j, v_p(i)-v_p(j!)<=1. If a=v_p(i)>=2, j>=ceil(p^a/2); floor(j/p)>=floor(p^(a-1)/2)>=a, except possibly p=3,a=2. In that exceptional case only j=5 has insufficient factorial valuation (j>=6 already gives v_3(j!)>=2). For a=1, j>=p suffices. Consequently

    Delta f_j = 0 mod p^(s-1).

The only terms possibly contributing to Delta f_j/p^(s-1) mod p are j<p with i=p (thus j>=(p+1)/2), and p=3,j=5,i=9 if s>=2. This also proves that the upper period p^(e+L) works for every r by (1),(2): all g-side shifts have v_p(i)<=L.

For r<p, the g-side sum in (1) vanishes mod p^s. Put a=(p-1)/2 and take n=a mod p. For j<p with i=p, set u=p-j, so 1<=u<=a and 2j-p=p-2u. The two binomials in (1) reduce modulo p to binomials of the low digits n+j and n+j-1, by Lucas (or the binomial theorem). If u<a then both low digits a-u and a-u-1 are below p-2u. At u=a (j=a+1), the unshifted low digit is 0 and the shifted low digit is p-1, so the sum is -1 mod p. Also C(n+H-j,r)=C(p-1,r)=(-1)^r mod p. The coefficient from (2) is 1. Thus the leading difference is

    Delta b_r(n)/p^(s-1) = -(-1)^(a+1+r) (a+1)! mod p,

nonzero for p>=5 or for p=3,s=1. For p=3,s>=2 the extra j=5,i=9 term equals n*C(n-5,r) mod3 (because -5!/3=-40, the two lower binomials sum 2n+9, and (2) is 1). At n=1 mod3 this is equal to the original j=2 contribution, so the leading coefficient is doubled and still nonzero. This establishes failure of p^e as a period for r<p, every e>=1.

## 3. Odd primes: arbitrary coefficient index

Take r>=p, write r=d p^L+b, 1<=d<p, 0<=b<p^L. For e=1 the upper period p^(L+1) is exact: b_r(r)=2 and b_r(r-p^L)=0. Both witnesses can be translated by the upper period into the original domain if necessary.

Suppose e>=2, s=e+L-1. Let

    D_d(t)=sum_(i=1..d) (-1)^(i-1)/i * C(t,d-i) in F_p[t].

It is the formal derivative of the degree-d polynomial C(t,d), for d<p. Indeed comparison of coefficients of X^d in (1+X)^t log(1+X), truncated before degree p, is valid over F_p (or reduce the rational polynomial derivative identity). Its degree is d-1 and it is not zero.

If L>=2, F_r in (1) vanishes mod p^e. Only i=k p^L with 1<=k<=d contribute from the first sum at valuation e-1. Choose n=v+p^L t with p-1<=v<p^L; then no borrow occurs in n-j for j<p. Since j! kills all j>=p mod p and the low two digits of n determine R_j(n) mod p, Lucas gives

    b_(r-k p^L)(n) = C(t,d-k) b_b(v) mod p.

Equations (1),(2) therefore give Delta b_r(n)/p^(e-1)=b_b(v) D_d(t) mod p. Choose v=b if b>=p-1: b_b(b)=2. For b<p-1 choose v=(p-1)/2+p t0, 1<=t0<p; Section 2's nonzero first slope shows that some such v has b_b(v) nonzero (at least two possible t0). This v is in the required interval since L>=2. A nonzero degree <p polynomial D_d has a nonzero value t in F_p, proving exactness.

If L=1 and p>=5, write n=a+pt, 0<=a<p. For j<p, F_j(a,t)=f_j(a+pt) mod p is a polynomial of degree <=1 in t: Lucas splits both upper arguments into a fixed low digit and t plus a fixed carry. Its leading difference under step p^s divided by p^(s-1) is F'_j(a,t), as follows from Section 2 (i=p). Let epsilon_j=1 if j>a, else 0, and l_j=(a-j) mod p. The polynomial

    P_a(t)=sum_(j=0..p-1) F_j(a,t) C(l_j,b) C(t-epsilon_j,d)

has degree <=d+1 and values b_r(a+pt) mod p. Lucas at negative arguments, if needed, follows by approximation modulo p^2; equivalently take t sufficiently large in its residue class. Formula (1) differentiates P_a: the g-side leading terms are the derivative of C(t-epsilon_j,d) by (2), and the f-side terms are F'_j times that binomial; products of two differences vanish at p^e since 2(e-1)>=e. Thus Delta b_r/p^(e-1)=P'_a(t) mod p.

If d<=p-2, take a=(p-1)/2. The unique nonzero slope among F_j is at j=a+1 by Section 2; its low binomial is C(p-1,b), nonzero. So P_a has exact degree d+1<p and P'_a is nonzero. If d=p-1, take a=b. Then P_a(p-1)=b_r(r)=2 mod p, while P_a(t)=0 for t=1,...,p-2: both t and t-1 are below p-1 in the top binomial. If P'_a were zero, degree <=p would give P_a=alpha*t^p+beta, whose values alpha*t+beta cannot have two distinct zeros without vanishing everywhere. This contradicts the value 2. In both cases P'_a has degree <p, so some residue t has nonzero difference.

For p=3,L=1, r=3,...,8, the sole extra f term j=5,i=9 at s>=2 is n*C(n-5,r) mod3. Equations (1),(2) imply that the normalized first difference depends only on n mod9 and is independent of s>=2: in the g-side only i=3,6 can contribute (all allowed for s>=2), while f-side j<p,i=p and j=5,i=9 have the listed residues. The following six exact checks at s=2 therefore suffice (r,n, (b_r(n+9)-b_r(n))/3 mod3):

    (3,9,2), (4,10,2), (5,11,2),
    (6,9,2), (7,10,1), (8,10,1).

They are direct evaluations of the finite sum modulo 9 (only j<6 can survive). The checker verifies them. This completes odd-prime exactness, with no bound on r or e.

## 4. The prime 2: leading differences and parity

For j>=4, v_2(j!)>=floor(log_2(2j)), with equality only j=4,5. This follows by checking 4..7 and, on 2^h<=j<2^(h+1) for h>=3, using floor(j/2)+floor(j/4)>=3*2^(h-2)>h+1. For j=1,2,3 the maximum deficit is 1. Thus Delta f_j is always divisible by 2^(s-1). For s>=2 the only term that can survive after division by 2^(s-1) modulo 2 is j=3,i=4: j=1,i=2 and j=2,i=4 have the sum of two binomials equal to 2, cancelling the deficit. The j=3,i=4 binomial sum is (n+2)^2. Hence

    F_r(n,2^s)/2^(s-1)= n C(n-3,r) mod2,             (3)

and for odd r, F_r is divisible by 2^s (n odd implies n-3 even, so the binomial vanishes mod2).

Modulo 2, only j=1 can survive (j=0 term is 2):

    b_r(n)=n^2 C(n-1,r) mod2.                        (4)

Odd r is always even. More precisely for odd r,

    b_r(n)/2 = 1 mod2 iff n=r mod4 and (n AND r)=r,    (5)

where AND is binary bitwise intersection. To prove (5), reduce the sum modulo 4: only j=0,1,2,3 can survive. For n even, the first three terms vanish (C(n,r) and C(n-2,r) even; n^2 divisible by 4); R_3(n) even since R_3(n)=n^2(n^2-1)(n^2-4)/360, whose numerator is divisible by at least 2^4 for even n. For n odd, j=2 vanishes because R_2(n)=n^2(n^2-1)/12 is even, j=3 vanishes because C(n-3,r) even. Therefore b_r(n)=2 C(n,r)-C(n-1,r) mod4. Since n is odd, C(n-1,r)=(n-r)C(n,r)/n, so b_r(n)/2=[1-(n-r)/(2n)]C(n,r) mod2. Lucas proves (5). These arguments are valid for large n, which is sufficient for the lower witnesses; generalized binomials or the zero convention extend them to all n>=1.

## 5. The prime 2: even indices

The basic upper bound 2^(e+L) follows from (1),(2) as before. If r=0,e=1, (4) gives exact period 2; for e>=2 take s=e, and (3) gives nonzero leading difference at odd n, proving exact 2^(e+1).

If r=2,e=1, (4) gives exact period 4. For e>=2 take s=e. The g-side leading term is b_0(n) mod2, and (3) gives n*C(n-3,2). Their sum is b_2(n) mod2: at odd n the second bits of n-3 and n-1 are complementary, while at even n both contributions vanish. This is nonzero at n=3 mod4.

If r>=4 is even, L>=2 and write b=r-2^L (even). For s=e+L-1>=2, F_r vanishes mod 2^e since s-1>=e. The unique i with v_2(i)=L is 2^L, and (2) gives Delta b_r/2^(e-1)=b_b(n) mod2. Choose n odd with n-1 containing all bits of b (e.g. n=b+1 plus sufficiently large multiples of 2^L). Equation (4) is 1, proving exactness.

## 6. The prime 2: odd indices

For odd r, mod 2 the sequence is identically zero by (4). Let e>=2. If L>=2, put b=r-2^L, also odd. For s>=L, (1) has F_r divisible by 2^s. The unique highest-valuation i=2^L contributes 2^(s-L) times an odd multiple of b_b(n), itself even. Every i with valuation L-1 is even and multiplies an even b_(r-i)(n); lower-valuation terms have at least s-L+2 factors of 2. Thus

    Delta b_r/2^(s-L+1) = b_b(n)/2 mod2.

Here the equality holds modulo 2 since s>=s-L+2. At s=e+L-1 this implies the upper period 2^(e+L-1); at s=e+L-2 it gives failure of the half-period by (5), taking n=b plus a sufficiently large multiple of 2^L.

For r=1,3 the upper period 2^e follows at s=e>=2 since F_r divisible by 2^s, and only even i can have smaller binomial valuation, multiplying even diagonals. At e=2 the mod4 formula (5) gives exact period 4. For e>=3 use s=e-1>=2. For clarity we give the one extra bit of the f-side computation:

    F_r/2^s = n C(n-2,r) + [n odd] C(n+2^s-3,r)/2 mod2.  (6)

Indeed j=1 has Delta R_1=2nH+H^2, divisible by 2^(s+1). At j=2 the terms i=2,4 are the only ones contributing modulo 2^(s+1): their normalized sum is (n+1)^2+1=n mod2. At j=3,i=4 gives the second term of (6); for n even the squared factor is divisible by 4, while for n odd the last binomial is even. The i=2 binomial sum is R_2(n+1), even for n even; for n odd the last binomial is even. The i=6 binomial sum is 2, so both disappear. At j=4,5 only i=8 could contribute at 2^s (if s>=3); j=4 gives sum 2, and j=5 gives (n+4)^2 times C(n+H-5,r), even for odd r. All later j have enough factorial valuation. This proves (6).

For r=1 the g-side normalized contribution is b_0(n)=n mod2. Combining (6) with C(n+H-3,1)/2=(n-3)/2 mod2 at odd n gives normalized Delta b_1 equal to the indicator n=1 mod4. For r=3 the g-side normalized contribution is b_2(n)+b_1(n)/2+b_0(n)=0 mod2 by (4),(5) (the i=1,2,3 binomial coefficients have respective valuations s,s-1,s). At odd n the last binomial C(n+H-3,3) is divisible by 4, since for even z, z(z-2) is divisible by 8 and 6 has valuation 1. Thus (6) reduces to n*C(n-2,3), the indicator n=1 mod4. Both cases give a nonzero normalized difference at n=1 mod4. This proves exactness for every odd r.

## 7. Raw periods, CRT, and scope

Whenever a positive sequence has a period P on a tail, its least period divides P (Euclidean division and forward shifts). The same least-period conclusion holds here on the full original domain since the proved upper periods work there, and the lower witnesses may be taken arbitrarily far along the sequence. For odd p, any odd period K of a_r would give b_r(n+K)=-b_r(n); iterating the odd number p^(e+L) of times forces b_r=-b_r mod p^e by the already established period. The nonzero differences contradict this. Every even period of a_r is a period of b_r, giving the factor 2 exactly. For p=2 and e=1 signs disappear; for e>=2 the b-period is a power of 2 at least 4. The raw sequence has that even period; if its least period were 1, b_r would have period at most 2, impossible. Every other divisor is even and must be a period of b_r. CRT now gives the lcm assertion.

The [independent checker](../sims/menage_period_agent59.py) exact blob 38655699366f5b7a698209228b73cc2def16063f reconstructs the source recurrence polynomials, checks their telescopers symbolically, verifies the six small-prime cases and many period witnesses, and checks complete periods modulo powers of 2 for r<=31. The proof above is analytic for all parameters; finite checks are diagnostic except for the six explicitly reduced p=3 residues.

External priority: A058087 gives the classical finite sum. The two source OEIS entries still list the original recurrences and congruences as conjectures (retrieved 2026-12-05); the Left to Solve profile has accepted-proof notices dated 2026-11-29, exact scope unresolved. Scoped searches for the Ménage hit-polynomial least periods and p-adic congruences did not locate this all-r, all-modulus formula. This is bounded evidence only; no new counted original.
