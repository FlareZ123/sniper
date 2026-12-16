# Complete perfect-support classification of sharp abelian Cayley complements

Agent 12, 2026-12-01. Analytic companion; independent review and external priority pending.

**Theorem.** Let G be finite abelian of odd order n and D=-D omit zero, with even size d>=4. Suppose every nonzero group element is uniquely represented as an unordered sum of two elements of D (repetition allowed), and D contains no element of order three. Then (d,n)=(4,9) or (6,19). Both occur, respectively in Z/9 with D={+/-1,+/-2} and Z/19 with D={+/-1,+/-7,+/-8}. In the failed-zero-forcing application the no-order-three assumption is necessary: the [sharp Cayley criterion](abelian-cayley-sharp-agent12.md) makes it equivalent to sharpness under odd-order perfect support. Thus sharp abelian Cayley complements at n=1+d²/2, d>=4 occur exactly at orders 9 and 19, with F=Z=5 and 15. This solves a companion subclass, not the unrestricted order spectrum.

The [mod-3/5 convolution theorem](perfect-support-modular-agent12.md) settles the case 3 does not divide n. We prove the complementary case 3|n.

## 1. Exact moments

Write T for the indicator of D in the integral group ring, J for all group elements, 1 for delta at zero, T_j for the image multiset under multiplication by j. Unique sums give n=1+d²/2 and T²=2J+(d-2)*1-T_2. Let X=T*T_2, t=X(0)=|D intersect 2D| and k=d/2.

The sets A={a in D:2a in D} and 2A are disjoint: otherwise b,2b,4b are all in D, and the unordered representations {b,b} and {4b,-2b} of 2b coincide only if 3b=0, forbidden. Thus t is even and 0<=t<=k. For x in D, X(x)=1: if x=a+2b, then the unique representation of 2b forces x=b=-a. For x!=0, at most one antipodal pair b,-b can occur in the set of b with x-2b in D, because each such pair gives a distinct unordered representation {x-2b,x+2b} of 2x. Hence X(x)<=k+1.

Write v(x)=T_3(x) and K={g:3g=0}. We have v(0)=0 by hypothesis and D disjoint from support(v): 3a in D would give the second representation {3a,-a} of 2a. Each preimage b of x under tripling supplies x=b+2b, so X>=v. Counting ordered pairs in the same tripling fiber gives sum v(v-1)=2(|K|-1), since every nonzero h in K has exactly two ordered difference representations (h is not a double of an order-three generator). In particular there is a repeated tripling fiber; by symmetry and v(0)=0 the mass in repeated fibers is >=4.

The square of the group-ring convolution, as in the coprime-to-three manuscript, gives

    sum X=d²,    sum X²=3d²-4d+t.                   (1)

Indeed (T*T_2)²=(4n-8)J+(d-2)²*1-(d-2)(T_2+T_4)+T_2*T_4; the last term at zero is t. In characteristic three T³=T_3, while T³=2d J+(d-2)T-X, hence

    X(x)=2d+(d-2)T(x)-v(x) (mod 3).                (2)

Since 3 divides n, d is not divisible by three.

## 2. d congruent to two modulo three

Outside support(v), X is one modulo three by (2), including D where X=1. The polynomial q(y)=y²-5y+4 is nonnegative for nonnegative integers y congruent to one modulo three; on every nonnegative integer q(y)>=-2. Hence sum q(X)>=-2d. But (1) gives sum q(X)=-4d+t+4, implying t>=2d-4, contrary to t<=d/2 for d>=4.

## 3. d congruent to one modulo three: exact distribution

Now k=2 modulo three. At zero, (2) gives t=2 modulo three, so t>=2 by evenness. Outside D and support(v), X=2 modulo three; in singleton tripling fibers X=1 modulo three; in repeated fibers X>=v, and for v=2 its residue is zero, so X>=3. Thus X never vanishes and the only negative deviations from two are X=1.

Let a count singleton tripling fibers with X=1, put L=d-a, N=sum (2-X)_+, P=sum (X-2)_+. Then

    L>=4, N=2d-L, P=N-2,
    sum (X-2)²=d²-4d+t+4.                           (3)

The first inequality follows from the mass in repeated fibers. Each positive deviation p_x=(X(x)-2)_+ is <=k-1. Outside repeated fibers it is <=k-2: for v=0 a positive value is divisible by three, and for v=1 congruent to two modulo three, whereas k-1 is one modulo three. At zero use t<=k. There are at most L/2 repeated fibers, so

    sum p_x² <= (k-2)P+(k-1)L/2.

Indeed only p_x=k-1 can exceed p_x²<=(k-2)p_x, by k-1. All negative deviations have magnitude one. By (3),

    4k²-8k+t+4 <= N+(k-2)(N-2)+(k-1)L/2
                = 4k²-6k+4-(k-1)L/2.

Thus t<=2k-(k-1)L/2<=2. As t>=2, equality holds everywhere: t=2 and L=4. There must be exactly two repeated fibers, each of mass two, at opposite nonzero points +/-a0; their positive deviations both equal k-1. All other tripling fibers are singleton with X=1. The exact collision count yields |K|=3. At remaining positions deviations are zero or k-2, by equality in the quadratic bound; X(0)=2.

For k>2 the positive deviations outside the two repeated fibers have total P-2(k-1)=2(k-2), giving exactly two further exceptional points +/-b0 outside D and support(v). Write A0=1_{a0}+1_{-a0} and B0=1_{b0}+1_{-b0}. The full coefficient identity is

    X=2J-T-T_3+(k+1)A0+(k-2)B0.                    (4)

## 4. Fourier/torus packing excludes (4) at d>=22

Let lambda_j(chi)=sum_{a in D} chi(ja), real by inverse symmetry. For nonprincipal characters,

    lambda_2=d-2-lambda_1²,
    |lambda_1|<=R=(1+sqrt(4d-7))/2.                  (5)

Indeed maximizing absolute value M and applying the first identity gives M²<=d-2+M; squaring is bijective. For an order-three character, lambda_2=lambda_1 is an integer (each inverse pair contributes 2 or -1). Thus d=s(s+1)+2 with integer s>=0; since d=1 modulo three, s=1 modulo three. Either s=1,d=4 or s>=4,d>=22.

For the latter set A=k+1, B=k-2. For every chi with chi³ nonprincipal, (4) and (5) imply

    2A Re chi(a0)+2B Re chi(b0)
       =lambda_1 lambda_2+lambda_1+lambda_3
       <=R²+2R=d-2+3R.                              (6)

We contradict this using the elementary area pigeonhole principle. The subgroup of characters killed by cubing has size |K|=3 by finite abelian duality. Choose one representative from each of its N0=n/3 cosets. Take their phase pairs at a0,b0 in R²/Z², with weighted metric induced by sqrt(A alpha²+B beta²), minimized over integral translates. If two phase pairs coincide, their quotient already has phase zero in both coordinates. Otherwise two of the N0 points have squared weighted distance <=4 sqrt(AB)/(pi N0). To see this, weighted ellipses of squared radius r² just above sqrt(AB)/(pi N0) have area pi*r²/sqrt(AB) (both semiaxes are <1/2, since A/B<=4/3 and N0>=81). Their total area exceeds one, so two intersect, giving distance <=2r. Let r decrease to the threshold; finitely many pairs exist.

The selected quotient chi is not killed by cubing, and phases alpha,beta at minimum distance satisfy A alpha²+B beta²<=4 sqrt(AB)/(pi N0). By cos u>=1-u²/2,

    2A Re chi(a0)+2B Re chi(b0)
       >=2(A+B)-4pi²(A alpha²+B beta²)
       >=2d-2-16pi sqrt(AB)/N0
       >2d-2-48pi/d,

using sqrt(AB)<d/2 and n>d²/2. For d>=22, R>=5 and d-3R=R²-4R+2>=7, whereas 48pi/d<=48pi/22<7 (pi<22/7). This is strictly greater than d-2+3R, contradicting (6).

Thus d=4 and n=9. The elementary abelian group of order nine is excluded because every nonzero element has order three; the cyclic group admits D={+/-1,+/-2}, whose four absolute sum residues 2,4,3,1 exhaust 1,...,4. The order-19 witness is in the coprime-to-three theorem. [Direct ordinary forcing checker](perfect-support-witness-agent12.py) verifies both graphs by exact white-set enumeration through size five. No uniqueness of order-19 generator sets is claimed.

## 5. Scope

This proves the complete sharp, odd-order, zero-unused-displacement abelian Cayley subclass. The more general perfect-packing problem allowing order-three generators is not claimed solved: ternary perfect Hamming codes can supply perfect symmetric support with order-three generators, which fails the sharp triple-witness property. The unrestricted sharp order spectrum (including nonperfect support and non-Cayley complements) remains open. No new original-problem count until the independent review and novelty requirements are met.
