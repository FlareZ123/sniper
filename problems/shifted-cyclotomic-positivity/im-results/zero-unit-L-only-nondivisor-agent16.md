# Nondivisor L-only outsiders: maximal CRT box, distinct matching, and shared outside targets

Agent 16, 3 December 2026. **Analytic companion candidate; independent mathematical review and external priority pending.** Extends the [CRT residue-box theorem](zero-unit-L-only-agent16.md), not a full five-variable theorem.

## 1. Statement

Use the strict coprime deficient-pair normal form of the preceding results:

    a=gA, b=gB, gcd(A,B)=1, g>1, L=gAB, C=L+c,
    h=c+xa+yb, x,y>=1, gcd(g,c*h*d)=1,
    N=C-h=L-xa-yb, D=C-a, E=C-b, Z=C-d.

All weights are < C/2, N is a gap of S=<a,b>, and the complementary quotient P is polynomial. Assume c does not divide L, and d divides L but none of N,D,E,Z. Then P is nonnegative in each of the following classes:

1. c,h have distinct divisible matches among N,D,E,Z.
2. c,h have the same unique divisible match N or Z.
3. c,h have a common internal match D (resp. E), the other internal target E (resp. D) belongs to <c,h>, and the CRT disjoint-increment criterion of Section 5 holds for N,Z.

These classes cover all 162 L-only-d records in the pinned 543-record residual census at C<=2000. Class 3 is a sufficient condition, not a classification of the common-internal case. In the unrestricted problem there remain common-internal L-only outsiders not covered by this argument, as well as other unmatched cases.

## 2. CRT smoothing for all L-only d, including d=AB

Write H=(1-q^L)/((1-q^a)(1-q^b)) for the indicator of S, f=H/(1-q^d), K=2L-a-b+c and M=5C/2-a-b-c-h-d. Put r=gcd(a,d), s=gcd(b,d), T=gd. As in the preceding CRT theorem, r*s=d, gcd(r,s)=1, r|A, s|B, and r,s>1 by regularity at d. For each residue v mod T, its unique box degree is B_v=i_v a+j_v b+k_v d with 0<=i_v<s, 0<=j_v<r, 0<=k_v<g. The coordinate increments are coordinatewise mod these lengths. The argument at divisors r,s in the previous proof uses only regularity and the L-only condition on d, not c|L; thus i_Z<=x, j_Z<=y and B_Z<=h-c+(g-1)d.

For d<AB we have T<=L/2, hence Z-B_Z>=C-h+c-T>0 and Z-B_Z>M-K. We now show the same bounds when d=AB, removing the old maximal-divisor restriction without assuming c|L.

When d=AB, r=A,s=B. Strictness of h implies x<B/2,y<A/2. Neither A nor B divides N. Regularity at A (a and d both divisible, L one divisible numerator) implies A|c or A|E, and similarly B|c or B|D. Hence the box coordinates i_Z,j_Z are each 0 or 1. Write c=t*d+i*a+j*b with i,j in {0,1}, t integral (the residues at A,B determine i,j uniquely). Since d does not divide Z, i+j>0. The exact residue coordinate is k_Z=(t-1) mod g in [0,g-1], since Z=L+c-d. Therefore

    Z-B_Z=(g+t-1-k_Z)d=gd*(1+floor((t-1)/g)).

For t>=1 this is >=L. The case t=0 would make c a positive multiple of g, contradicting gcd(g,c)=1. Thus it suffices to exclude t=-u<0.

Since c>0 we have u*AB<g(i*A+j*B)<=g(A+B), so g>AB/(A+B). Every non-L match of h has ratio m satisfying 2<=m<C/h<AB/(A+B)<g. The h|N ratio would satisfy m=0 mod g and a match h|D or E would satisfy m=1 mod g, both impossible. By the large-weight matching lemma of [the distinct matching theorem](zero-unit-distinct-matching-agent16.md), h|Z. Substitution of c=i*a+j*b-u*d into m*h=Z gives

    (m*x+(m-1)*i)*a + (m*y+(m-1)*j)*b
      = (g+(m-1)*u-1)*d.

Both coefficients on the left are positive. Since gcd(g,d)=1, the multiplier on the right is a multiple of g. But m*u<g by the bounds above, so that multiplier is strictly between 0 and 2g, hence equals g. Divide by g: two positive integer multiples of A and B sum to AB. Coprimality forces each summand to be a positive multiple of AB, contradiction. Thus t>=1 and Z-B_Z>=L>M-K. This also proves positivity of the residue difference at the maximal divisor.

In all cases, with A0=A/r,B0=B/s, H0 the indicator of <A0,B0>, U(n) its cumulative count (zero for n<0), F0=A0*B0-A0-B0, the preceding CRT proof applies unchanged:

    f_t=U((t-B_t)/T), Bmax+T*F0=L+T-a-b-d,
    U(n)=n+1-(A0-1)(B0-1)/2 for n>=F0.

For all t, f_t-f_(t-Z)>=0 by B_t-B_(t-Z)<=B_Z<Z. For t>=K both arguments of U are in the affine tail, since t-Z-B_(t-Z)-T*F0>=2d-T>-T and this is a multiple of T. Thus f_t-f_(t-Z)>=(Z-B_Z)/T. If t<=M and W=K,K+a,K+b then f_(t-W)<=(Z-B_Z)/T whenever t>=W, using Z-B_Z>M-K and integrality. Consequently

    (1-q^W)(1-q^Z)f >= 0 coefficientwise through M.       (1)

No extracted-series polynomiality is needed.

## 3. Distinct c,h matches

Write R_j(w)=sum_(0<=i<j) q^(iw). A basic semigroup tool is H_ad=(1-q^L)/((1-q^a)(1-q^d)), a geometric box of step lcm(a,d) times the indicator of <a,d>. If c|D, m=D/c then L-a=(m-1)c. Cyclic increment of the shortened c-box R_(m-1)(c) has degree delta=c or c-(L-a), congruent c mod r=gcd(a,d). Thus Z-delta is divisible by r and is at least L-d>lcm(a,d)-a-d. It belongs to <a,d>; adding it to the semigroup degree absorbs every negative Z translate by an injective box permutation. In particular

    (1-q^Z) H_ad R_(m-1)(c) >= 0.                        (2)

The symmetric statement holds for c|E. More generally, a permutation of positive labels with degree increment delta<=W congruent W mod v proves positivity after multiplication by (1-q^W)/(1-q^v), by adding the nonnegative multiple W-delta of v to the free v-coordinate.

We use the exact identity

    P = (1-q^K)(1-q^Z) f (1-q^N)/(1-q^h)
      + q^c R_(B-1)(a) R_(A-1)(b)
        (1-q^L)(1-q^N)(1-q^Z)/((1-q^c)(1-q^h)(1-q^d)).  (3)

It follows from (1-q^D)(1-q^E)=(1-q^c)(1-q^K)+q^c(1-q^(L-a))(1-q^(L-b)).

**h|N.** Extract R_(N/h)(h) from both terms of (3). The first is positive through M by (1). If c|Z the second is a positive geometric product. If c|D cancel c against 1-q^(L-a), giving the second as

    q^c R_(m-1)(c) R_(A-1)(b) R_(N/h)(h) (1-q^Z) H_ad,

positive by (2). c|E is symmetric.

**h|Z.** Let k=Z/h. Since N=(k-1)h+d,

    (1-q^N) R_k(h)
      = (1-q^Z) R_(k-1)(h)+q^((k-1)h)(1-q^d) R_k(h).  (4)

The first term of (3), in which the Z numerator is initially paired with h, becomes the CRT term (1) with W=K times R_(k-1)(h), plus q^(Z-h)(1-q^K) H R_k(h). The latter is positive through M since M-(Z-h)=K-C/2<K. If c|N the second term of (3) is a positive geometric product. If c|D, first cancel c against L-a as above and apply (4); the resulting second term is

    q^c R_(m-1)(c) R_(A-1)(b)
      [ R_(k-1)(h) (1-q^Z) H_ad
       +q^(Z-h) R_k(h) (1-q^L)/(1-q^a) ],

positive by (2). c|E is symmetric.

**h|D.** Set k=D/h, N=(k-1)h+a, and Q=(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)), not assumed polynomial. Use

    (1-q^N) R_k(h)
      = (1-q^C)R_(k-1)(h)+q^((k-1)h)(1-q^a).

Splitting (1-q^C)(1-q^E) at X=L,Y=L-b by the same identity as (3) gives exactly

    P = R_(k-1)(h) (1-q^(K+a))(1-q^Z) f
      + q^c R_(k-1)(h) R_B(a) R_(A-1)(b) Q
      + q^((k-1)h) Q (1-q^E)/(1-q^b).                  (5)

The first term is positive through M by (1).

If c|Z, Q is a positive geometric product, and

    Q (1-q^E)/(1-q^b)
      = Q R_(A-1)(b)+q^(L-b) R_(L/d)(d)(1-q^Z)/(1-q^b).

The negative Z translate in the last summand of (5) lies above M since M-((k-1)h+L-b)=C/2-d<Z.

If c|N, make the same split (without assuming Q positive). The second term and first tail term combine as

    R_(A-1)(b) R_(L/d)(d) (1-q^Z) J/(1-q^c),
    J=q^c R_(k-1)(h) R_B(a)+q^((k-1)h).

Label J by (i,j), 0<=i<B,0<=j<k-1, degree c+i*a+j*h, and an extra label * of degree (k-1)h. Permute by incrementing j on nonfinal j; on j-wrap and i>0 send to (i-1,0); on j-wrap and i=0 send to *; send * to (B-1,0). The degree changes are respectively h,h-N,h-c,h, all congruent h=L mod c (since c|N) and <=h. Decrement the d-box cyclically; on nonwrap also apply this J permutation, on wrap keep J fixed. Total changes are congruent L-d=Z mod c and <=Z (nonwrap <=h-d, wrap L-d). By the free-c-coordinate injection this combined term is positive. The other tail term has no negative translate through M as before.

If c|E, exchange a,b in (5) so h|E,c|D, with k=E/h,m=D/c. The first term remains a CRT term (W=K+b). Cancel c against L-a in the second term, giving

    q^c R_(k-1)(h) R_(m-1)(c) R_A(b) (1-q^Z) H_ad,

positive by (2). The tail term is q^((k-1)h) R_m(c) (1-q^Z) H_ad. Its negative sources have degree at most M-(k-1)h-Z=C/2-a-c<L-a=(m-1)c, so the c-index is not final. Increment it by c and add Z-c=L-d (a multiple of d) to the <a,d> semigroup degree. This injectively absorbs every negative source through M. The case h|E is symmetric.

This completes all distinct matches.

## 4. Same unique match N or Z

Let p=gcd(c,h), J=lcm(c,h), and Q0=(1-q^T0)/((1-q^c)(1-q^h)) for the common target T0. It is the product of a finite J-step box and the indicator of <c,h>, not assumed polynomial. For p=1 the arguments below using p|C hold directly. Otherwise regularity at p supplies another divisible numerator besides T0.

**T0=N.** The first term in (3) is positive through M by (1). The second, with q^c omitted, is

    (1-q^Z) Q0 R_(L/d)(d) R_(B-1)(a) R_(A-1)(b).

Since gcd(J,g)=1 and J|N, J<=N/g<C/2. If p|Z then Z is in <c,h> by the Frobenius bound. If p|L then p|C; cyclically decrement the d-box, requiring semigroup shifts C or c, both represented. If p|D, decrement the d-box, on nonwrap also increment the a-box cyclically, and on wrap keep a fixed. The required shifts Z-delta are D or D+L-a on nonwrap, c on d-wrap. All divisible by p and either c or greater than J. This proves positivity. p|E is symmetric, and these options exhaust the second divisible label.

**T0=Z.** The first term of (3) is positive through M by (4) and (1), as in Section 3. The second, with q^c omitted, is

    (1-q^N) Q0 R_(L/d)(d) R_(B-1)(a) R_(A-1)(b).

If p|L or p|N then p|N and N>J-c-h since J<=Z and N-(Z-c-h)=d+c>0. Thus N is represented. If p|D, the desired semigroup shift for an a-box increment is N-a=D-h. This is a positive multiple of p. If J<Z then J<=Z/2<D and the shift exceeds J-c-h. If J=Z and D-h is a gap, two-generator Frobenius reflection implies J-c-h-(D-h)=a-d-c is represented by c,h. Since it is less than a<h it is a nonnegative multiple of c, hence c divides a-d. But c|Z would then give c|D, contrary to uniqueness of its non-L match Z. So D-h is represented in all cases. Rotate the a-box cyclically: on wrap the shift increases by L-a, yielding 2D-c-h>J-c-h, a multiple of p. Both shifts are represented. p|E is symmetric. This resolves the same-unique-outside-match cases.

## 5. A disjoint-increment CRT criterion for common internal matches

For an arbitrary shift X let lambda_X(v)=(X-B_v+B_(v-X))/T, the affine coordinate decrement. Its minimum is (X-B_X)/T, and all other values add nonnegative multiples of A0,B0,1 from coordinate wraps. Suppose two shifts X,Y have disjoint support in the three CRT increment coordinates: each coordinate of B_X or B_Y is zero whenever the other is nonzero. Assume X>=B_X and (Y-B_Y)/T>=F0+1. Then

    lambda_Y(v-X)=lambda_Y(v), lambda_X(v-Y)=lambda_X(v).

In the residue v, the coefficient series (in z=q^T with initial degree B_v) of (1-q^X)(1-q^Y)f is exactly

    (1-z^lambda_X(v))(1-z^lambda_Y(v)) H0(z)/(1-z).

The first quotient (1-z^lambda_X(v))/(1-z) is a positive interval (possibly zero), and lambda_Y(v) belongs to <A0,B0> by the Frobenius bound, so (1-z^lambda_Y(v))H0 is the positive Apéry polynomial (zero if lambda_Y=0). This proves global nonnegativity. No polynomiality premise is needed for this criterion.

If c,h share D and E is in <c,h>, then (1-q^D)(1-q^E)/((1-q^c)(1-q^h)) is a positive Apéry-box polynomial. Apply the criterion to X=N,Y=Z to prove P>=0. The case sharing E is symmetric. This is sufficient, not necessary. It covers the old residual (C,a,b,c,h,d)=(1107,12,182,15,365,21): T=42, B_N=364 with coordinates (0,2,0), B_Z=36 with coordinates (3,0,0), F0=11, and E=925=2*365+13*15.

## 6. Scope and exact diagnostic

The [targeted replay](../sims/zero_unit_L_only_nondivisor_agent16.py) instruments the pinned Agent27 internal-splitting checker to output its 543 c-not-L residual rows; only 162 L-only-d rows are processed for the new conditions and coefficient checks. 161 have distinct matches and one satisfies Section 5; none has d=AB in that finite sample, so the maximal-divisor proof is analytic rather than an empirical inference. It checks all three CRT two-shift inequalities and original coefficient nonnegativity on 393,527 lower-half degrees. The combined pinned count is now 36,203/36,584, residual 381 (all c not dividing L, all with at least one non-L match for d). The finite count is not a cutoff theorem: common internal L-only cases outside Section 5 exist at larger C and remain open. No new verified-original count.
