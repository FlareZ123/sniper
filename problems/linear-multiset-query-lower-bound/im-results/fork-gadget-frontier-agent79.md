# A minimal fork gadget and the exact fixed-gadget adjacent-flip frontier

Agent79, run agent79-d2-independent-2026-12-06T02:57:06.721Z-lattice, 2026-12-06. New author-level quantitative companion to the already internally verified Dailly–Lehtilä §3.4 original. Independent review and external priority pending; no additional original count.

## Statements

Let G_p be obtained from a cycle C_p by joining its distinguished vertex v by an edge to the second vertex u of a four-vertex path a-u-b-c. Thus G_p has n=p+4 vertices and maximum degree three; the rooted gadget on v,u,a,b,c has five vertices. For every p>=4, full composition-deck equivalence on G_p is exactly: identical labels on the five gadget vertices and equal interval composition decks on the remaining p-1 cycle vertices (up to the usual reflection). This assertion is for every finite alphabet. In particular, G_p is universally reconstructible for every odd prime p>=5, with a polynomial-time decoder using at most n fixed size queries. For odd composite p>=5 it is binary-confusable.

For even r>=2, p=2r+1, there is an explicit family of H=r/2 inequivalent binary labelings with fixed gadget on G_p. Its exact worst-case deterministic adaptive AND fixed query complexity is

    ceil((H-1)/3) = ceil((n-9)/12).

Its exact maximal uniform-input budget-q success (adaptive or fixed, deterministic or randomized) is min(1,(3q+1)/H). This holds for every even r, without primality. Consequently the unrestricted adaptive lower coefficient along primes p=1 mod 4 improves from the earlier three-arm n/16-O(1) to n/12-O(1). The previously established one-arm coefficient n/8 along p=3 mod 4 remains stronger. The two constructions together give a uniform n/12-O(1) bound over all odd primes, with orders p+4 or p+2 depending on parity. This is not an all-order unrestricted upper or a new original.

More generally, fix ANY connected rooted graph K on h>=2 vertices with fixed binary labels (root included), identified with the distinguished vertex of C_(2r+1). For sufficiently large prime 2r+1>h, consider exactly the alternating adjacent-pair flips below. Let A be the rooted connected-set composition polynomial of K and Z=xy. Then:

- odd r: the promised family has H=r-1 inequivalent members. If A+1 is divisible by 1+Z, its adaptive complexity is H/(h+1)+O_h(1). Otherwise it is O_h(log r). Cancellation requires h>=3; the one-arm gadget of size 3 attains the best leading n/8 coefficient.
- even r: there are H=r/2 inequivalent members. If A-1 is divisible by 1+Z, the adaptive complexity is H/k+O_h(1), where k=ceil(h/2) for root x and k=max(ceil(h/2),floor(h/2)+1) for root y. Otherwise it is O_h(log r). Cancellation requires h>=5; the fork gadget attains the best leading n/12 coefficient.

These are method ceilings for one fixed rooted attachment and adjacent-pair flips of the alternating orientation base, not for arbitrary shapes, arbitrary bases, multiple cycle attachments, or unrestricted graph labelings. The fixed-gadget theorem uses only injectivity on its promised inputs, not all-label universality of arbitrary K.

## 1. Exact transfer and first-moment gadget recovery

Write m=p-1, and remove v from the cycle to leave a path w of m vertices. Let I be its nonempty interval-composition polynomial, T its total composition monomial. Let A be the composition polynomial of connected induced sets of the gadget containing v, and E that of sets avoiding v. Star inverts the variables. The exact deck identity is

    D = I+E+A T(1+I*).                                      (1)

Indeed a connected induced set avoiding v lies in either the remaining cycle path or the pendant four-path. One containing v retains a rooted connected gadget set and omits exactly an interval or the empty set from w. This bijection holds for every alphabet.

First use binary indicators (letter y has indicator 1). In this section lower-case u,a,b,c denote the four corresponding indicators; v denotes the root indicator. Let t be the known total indicator count, and B the count on w. For size variable z, the diagonal rooted-set polynomial is

    A0=z+z^2+2z^3+2z^4+z^5.

Let P=sum_i w_i P_i, with P_i=z(1+...+z^(i-1))(1+...+z^(m-i)), i=1,...,m. These are path-interval incidence columns. Each P_i is palindromic about degree (m+1)/2, so z^m P_i(1/z)=P_i/z. Let R=1+2z+...+m z^(m-1)+z^m, the retained-path count for sets containing v. The y-count first moment F(z), obtainable from the full deck, is

    F=E1+(1-A0/z)P+R(A0 t-J),                            (2)

where E1 is the first moment on the four-path and J is the first moment counting gadget vertices OMITTED from rooted gadget sets. Direct rooted-set enumeration gives

    E1=(a+c)(z+z^2+z^3+z^4)+(u+b)(z+2z^2+2z^3+z^4),
    J=u z+a(z+z^2+z^3+z^4)+b(z+z^2+z^3)
          +c(z+z^2+2z^3+z^4).

For example u is omitted only in the singleton v; a is omitted in rooted sets of size 1,2,3,4 (one each), b in sizes 1,2,3 (one each), c in sizes 1,2,3,4 (counts 1,1,2,1). Root v is never omitted. Formula (2) follows by summing path incidence over root-avoiding intervals and subtracting incidence in omitted intervals for root-containing sets; z^m P(1/z)=P/z explains its coefficient.

Suppose two binary labelings have equal first moments, hence t equal. Now u,a,b,c,P,E1,J denote their signed differences; each indicator difference is -1,0,1. Equation (2) gives

    (1-A0/z)P=RJ-E1,   1-A0/z=-z(1+z)(1+z+z^2).          (3)

At z=-1, E1=0 and J=-(u+b+c), while R(-1)=1-m/2 if m is even, (m-1)/2 if m is odd. This is nonzero for every m>=3, so u+b+c=0.

Let omega be a primitive cube root of unity. Then

    J(omega)=c+(u+a+c)omega,    E1(omega)=(a+c)omega.

The exact finite series formula is
R=[1-m z^m+(m-2)z^(m+1)+z^(m+2)]/(1-z)^2. In particular, for m=3k,3k+1,3k+2 respectively,

    R(omega)=1-k(2+omega), (k+1)-(k-1)omega, k+(2k+1)omega.

Their squared absolute values are 3k^2-3k+1, 3k^2+1, 3k^2+3k+1. For m>=5 all exceed 4. Every nonzero Eisenstein integer has absolute value at least one, whereas |E1(omega)|<=2. Hence (3) forces J(omega)=E1(omega)=0. Independence of 1,omega gives c=0, u+a=0, a+c=0, so a=u=0 and then b=0 by z=-1. For m=4 we have R(omega)=2; comparing constant and omega coefficients gives c=0 and 2u+a=0, hence u=a=0 by the indicator range. For m=3, R(omega)=-1-omega; multiplying out gives u+a=0 and -c=a+c, hence a=c=u=0. In both exceptional cases b=0 follows as above.

Thus all four pendant indicators are equal in the two labelings. Equation (3) implies P=0 as a difference polynomial; its z coefficient is the difference B in total y-count on w. Since t is equal, the root indicator v is equal too. This proves first-moment recovery of all five gadget labels for every p>=4. Moreover P determines the reflected pair sums on w: the P_i, i<=ceil(m/2), are independent, since (1-z)^2 P_i/z=1-z^i-z^(m-i+1)+z^(m+1), with unique first differing low-degree monomials (the central coefficient is -2 when m odd). No finite computation is used.

For multiple labels project each label to a binary indicator: the first moments of each indicator are directly read from the same deck. Thus the five gadget labels are individually determined over any alphabet. They have no nontrivial gadget automorphism (the unique cycle root and the distinct short/long pendant branches are fixed).

With A,E known, T follows from total composition, and F2=D-E-AT satisfies

    (1-AA*)I=F2-AT F2*.                                  (4)

The factor 1-AA* is nonzero since at all variables equal to 1 the rooted-set count is greater than one. Laurent polynomial division recovers I uniquely; (1) shows the converse, so full-deck equivalence reduces exactly to path-deck equivalence. The automorphism group fixes the five gadget vertices and acts on w by reflection.

For prime p the classical prefix-polynomial argument is short. Let P_w sum the monomials of all prefixes of w, including empty and full. Then

    T(p+I+I*) = P_w (T P_w*).

Each factor on the right is irreducible over Q by specializing all letters to z, obtaining the irreducible prime cyclotomic polynomial Phi_p(z). The top total-degree homogeneous term of each factor is a monomial; in any factorization the top homogeneous terms multiply to this monomial, hence are monomials, and both positive total degrees survive specialization. Factorization determines P_w up to reversal and normalized scalar. Consecutive prefix monomial ratios determine letters. In the binary case polynomial-time factorization in fixed dimension is standard (Lenstra 1984, Kaltofen 1985; precise references in the [original proof](prime-cycle-linear-adaptive-agent79.md)). A concrete algorithm enumerates 32 gadget bit patterns, uses total composition and (4), factors the resulting bivariate polynomial and tests the recovered candidates by (1). Degrees, coefficients and O(n^2) connected sets are polynomially bounded. Every successful output belongs to the unique reflection orbit.

For arbitrary alphabet, decode the binary projection of each label, and align each non-reflection-invariant position set Y with a fixed noninvariant reference set X by additionally decoding the projection of X union Y. Exactly one orientation of Y can be disjoint from X and have union in the decoded orbit: if both worked, equality of disjoint union indicators would imply Y invariant, and equality after reflection would imply X invariant. Invariant sets align automatically. This uses O(alphabet size) binary decodes on the same n queries and proves the asserted polynomial decoder.

For odd composite p=ab with a,b>=3, choose nonpalindromic binary words s,t of lengths a-1,b-1. Let s o t mean s t_1 s t_2 ... t_(b-1) s. If T_s is the composition of s, then P_(s o t)=P_s(x,y)P_t(x T_s,y T_s) by prefix partition. Reversing t replaces the second factor by its normalized reciprocal, leaving P P* and hence the interval deck unchanged; s o t and s o reverse(t) are not equal and not reversals since both begin with s while the reversal begins with reverse(s). Fixing the gadget yields a collision by (1). This standard interleaving mechanism is not a novelty claim. For even p, (1)-(4) likewise reduce universal reconstruction exactly to the known path question, without needing a separate parity classification here.

## 2. A two-variable response identity for ANY fixed rooted gadget

Let p=2r+1. Group w into r pairs, with orientation 0=xy, 1=yx. Start from the alternating orientations a_i=i mod 2, i=0,...,r-1. For each d=0,...,r-2 flip orientations d and d+1, let e=r-2-d, sigma=(-1)^d. All variants have T=Z^r, Z=xy. Put g=y-x, and define

    M=-g(x+Z+Zy+Z^2), N=-g(y+Z+Zx+Z^2),
    Q=g^2(Z-1)/(1+Z).

The exact interval difference from the unflipped base I0 is

    I_d-I0 = Q + sigma/(1+Z) [Z^d M + Z^e M]    (r even),
    I_d-I0 = Q + sigma/(1+Z) [Z^d M + Z^e N]    (r odd).   (5)

Here is a direct derivation of the parity and boundary dependence. The signed orientation change at flipped i is (-1)^i. For lag j>=1 the odd-length 2j+1 interval difference is Z^j g H_j, where H_j=sum_flips (-1)^i ([j<=i]-[j<=r-1-i]). The even-length 2j difference is

    Z^(j-1)/2 [(-1)^j L_j g^2 + H_j(y^2-x^2)],
    L_j=sum_flips([j<=i]+[j<=r-1-i])-2[j=1].

Indeed even aligned starts are balanced; in a nonaligned even interval the excess y-count is a_(i+j)-a_i. A mismatch toggles exactly when one endpoint flips, and the sole both-flipped edge of lag 1 is subtracted twice. Odd intervals have the signed boundary difference H_j. At j=0 the difference vanishes. Summing the finite geometric series for each left threshold i gives a constant -g^2/(2(1+Z)) and (-1)^i Z^i F_L, where

    F_L=g^2/(2(1+Z))-g(x+y+2Z)/(2(1-Z))
       = M/[(1-Z)(1+Z)].

The right threshold r-1-i gives the same constant and (-1)^i Z^(r-1-i) F_R; F_R=-F_L for r even and F_R=g^2/(2(1+Z))+g(x+y+2Z)/(2(1-Z))=-N/[(1-Z)(1+Z)] for r odd. Summing the two consecutive signed flips introduces the factor 1-Z on the left and its reciprocal on the right; the correction -2[j=1] adds g^2. The resulting constant is Q, and the two parities give (5). This includes d=0 and d=r-2.

Substitute (5) into (1); note Q*=-Q/Z^2 and (1+Z)*=(1+Z)/Z. For C=D0+(1-A Z^(r-2))Q independent of d:

    D_d=C+sigma(Z^d+Z^e) K             (r even),
    D_d=C+sigma(Z^d K_M+Z^e K_N)       (r odd),            (6)

with
    K=(M+A Z^3 M*)/(1+Z),
    K_M=(M+A Z^3 N*)/(1+Z), K_N=(N+A Z^3 M*)/(1+Z).

Here D0 is the unflipped base deck. These are rational identities; they may always be interpreted as formal power series at x=y=0 (all displayed shifts are nonnegative, denominators have constant term 1). When the respective cancellation holds, C and kernels are ordinary integral polynomials. Define Cx=1+y+Z(1+x), Dx=1+x+Z(1+y), P0=(1+x)(1+y). Direct inversion gives Z^3 N*=g Cx, Z^3 M*=g Dx. Thus for even r the numerator of K at xy=-1 equals -g^2(A-1); for odd r the numerators of K_M,K_N there equal g^2(A+1), -g^2(A+1), respectively. The quotient ring Q[x,y]/(1+xy) is an integral domain (isomorphic to Q[x,x^(-1)]), and g is nonzero there. Consequently polynomiality is exactly A-1 divisible by 1+Z for even r, A+1 divisible for odd r. In that case C is polynomial too since r-2 has the same parity as r.

## 3. The fork gadget: exact three-exception decoding

Label v,u,a,b,c by x,y,y,x,y respectively. Then

    A=x+Z(1+y)(1+x+Z),
    (A-1)/(1+Z)=-1+x+2Z+Zy.

For even r use (6), and let B0=(A-1)/(1+Z). Since Dx-(x+Z+Zy+Z^2)=1-Z^2,

    K/g=B0 Dx+1-Z=x^2(1+3y+4y^2+3y^3+y^4).             (7)

This small kernel is the essential new feature. Reflection reverses and complements pair orientations; for even r it preserves the alternating base and identifies d with e=r-2-d. The H=r/2 representatives d=0,...,H-1 are otherwise distinct. Since d,e have equal parity, their contributions in (6) have the same sign.

At size 2j+3 only the exponents j,j-1,j-2 in (6) can contribute (degree 3,5,7 in K); at size 2j+4 only j,j-1 (degree 4,6). Each exponent belongs to one reflection class, so at most three representatives differ from C at any size. Every contributing class has a nonzero response change, and different contributing classes have different changes: after factoring g, the homogeneous terms from distinct exponents have different x-powers, and within a class all coefficients have the same sign. For the central exponent d=e the coefficient doubles, which does not affect the argument.

For j=2,...,H-1, the odd query of size 2j+3 distinguishes the three classes j-2,j-1,j individually, with all others giving the common response. At j=0,1 it distinguishes respectively one or two classes. The common-transcript adversary gives at least ceil((H-1)/3) queries: each query removes at most three, and at most one surviving member can be named without another query. More generally a deterministic budget-q decision tree can name correctly at most 3q+1 members, by charging at most three departures per common-branch node plus its final guess (if the common branch becomes empty, omit that guess). Randomization averages the same bound. Conversely use disjoint consecutive triples, one odd query per triple, and a final query ending at H-1 if two remaining members must be separated. More explicitly query j=2,5,8,...<=H-1 and append j=H-1 only if the number so far is less than ceil((H-1)/3). These fixed queries distinguish all but at most one remaining common member, and give exact reconstruction. With smaller budget q and 3q+1<H, cover q disjoint triples and guess one other member. This attains the uniform success bound. All sizes lie within the graph order, including the small H=1 case requiring zero promised queries.

## 4. General fixed-gadget cancellation and exact leading coefficients

Write h=|V(K)| including root. In this section K in a polynomial expression denotes the even-r kernel in (6), not the gadget. For the even-r cancelling case let B0=(A-1)/(1+Z). Then K/g=B0 Dx+1-Z. For odd r let B0=(A+1)/(1+Z); algebra using Cx+(x+Z+Zy+Z^2)=(1+Z)P0 and its exchanged version gives

    K_M/g=B0 Cx-P0,    K_N/g=B0 Dx-P0.                  (8)

At x=y=z (after dividing by g), in ALL THREE cases the result is

    (1+z)(A(z,z)-z).

Every rooted connected graph of order h has at least one root-containing connected set of each size 1,...,h: start with the root and repeatedly add a neighbor outside. Thus A(z,z)=z+sum_(s=2)^h a_s z^s with a_s>0. It follows that every kernel has a nonzero homogeneous part in every degree 3,...,h+2 (diagonal specialization of its quotient by g is positive at the corresponding degree), with no degree above h+2. The degree-0 and degree-1 parts vanish in all kernels. For even r the degree-2 part vanishes when the root label is x, as seen from the numerator with A1=x; the root-y case is different as detailed below. For odd r with root x, K_M has no degree-2 part, K_N has degree-2 part -g^2.

**Root label detail.** The even-r kernel as written uses the phase base xy,yx,... and root x. If root y instead, its degree-2 part is g^2, because the degree-one numerator becomes g(y-x). The diagonal specialization alone cannot detect this. The odd-r degree-2 part then belongs to K_M rather than K_N, with value g^2. We therefore separate the even-r root-y case below rather than assuming it away.

For odd r, reflection changes the alternating base to its complement, hence sends every two-flip variant to a word differing from the original base in r-2 pairs. The odd r-2 is never 2, so all H=r-1 members are inequivalent. They form H/2 reflected position cells a=min(d,e), each with two distinct members. If h=2k-1, each odd query has at most 2k exceptions (k odd homogeneous components from each kernel), and an even query at most 2k-1 (k-1 from each, plus one degree-2 part). At odd size 2j+3, for j<H/2, the two supports are disjoint and consist exactly of the cells max(0,j-k+1),...,j, both members in every cell. Each member is noncommon because only one nonzero homogeneous component contributes. Tile full groups of k cells with these queries, and after a noncommon answer at most 2k candidates survive; after all-common answers fewer than 2k survive. Since full decks distinguish the promised inputs (by (1),(4) and the prime path argument), any t remaining candidates require at most t-1 further queries: choose two different decks and a size separating them. Thus q_ad=H/(2k)+O_h(1), with matching common-branch lower bound.

If h=2k, odd queries have at most 2k exceptions and even ones at most 2k+1. For root x, a low even query of size 2j+4 with j=a+k-1 covers left candidates in cells [a,a+k-1] and right candidates in [a,a+k]. A high query with j'=H-1-(a+k+1) covers left candidates in [a+k,a+2k], right in [a+k+1,a+2k]. Whenever the whole block of 2k+1 cells fits in the left half, these two supports are disjoint, contain exactly those 2(2k+1) members, and each eligible component is nonzero. For root y exchange left and right in these assertions. Thus two queries per full block of 2k+1 cells, then O_h(1) finishing queries on either a noncommon or the all-common branch, prove q_ad=H/(2k+1)+O_h(1). The common branch lower bound is the same. This proves the claimed odd-r formula for both root labels.

For even r and root x, H=r/2 reflection classes and K has exactly degrees 3,...,h+2 nonzero. Put k=ceil(h/2). Each query affects at most k reflection classes. Low odd queries of size 2j+3, j<=H-1, affect exactly max(0,j-k+1),...,j (central term doubles), so tile full groups of k classes and finish with at most k-1 further queries on any branch. The matching lower gives q_ad=H/k+O_h(1).

For even r with root y, K has additionally degree 2; if h is odd, max same-parity count is still ceil(h/2), and the same odd tiling applies. If h is even, write h=2k: even queries have k+1 components, odd k. Low even queries now cover k+1 consecutive classes (including central doubling if present), giving q_ad=H/(k+1)+O_h(1), with matching lower. Therefore the exact general even-r formula in the statement follows (the denominator just counts the maximum number of same-parity components in degrees 3,...,h+2, plus degree 2 when root y). The best-coefficient conclusion is unchanged for either root: h>=5 and the smallest possible denominator is 3. The fixed fork has root x and h=5. The precise root-y even-order adjustment is necessary because switching letter names also changes the phase of the base.

To prove the gadget size minima, evaluate x=y=i, Z=-1. For h=1 or 2, A(i) cannot be -1; thus odd cancellation needs h>=3, attained by A=x+Z+xZ. For h<=4, the real part of A(i) is -a_2 if h=2,3 and 1-a_2 if h=4 (and zero if h=1); it cannot be +1 because a_2>=1. Thus even cancellation needs h>=5, attained by the fork A of (7). With r asymptotic and n=2r+h, the sharp best leading coefficients in this method are 1/8 for odd r and 1/12 for even r.

## 5. Noncancelling gadgets admit logarithmic adaptive decoding

Suppose the respective numerator in (6) is not divisible by 1+Z. For any polynomial Pnum, the homogeneous coefficient of Pnum/(1+Z) at degree s is the finite sum of (-Z)^((s-i)/2) times the degree-i coefficient of Pnum over i<=s with i congruent s mod 2. In each parity this stabilizes, beyond the numerator degree, to a fixed polynomial times a power of -Z. If the residue of that parity of Pnum mod 1+Z is nonzero, this stable polynomial is nonzero (each -Z is 1 in the quotient). Thus for one parity epsilon=0 or 1 there is a constant L depending only on the gadget such that every homogeneous component of degree >=2L+epsilon of that parity is nonzero. In odd r the two residues are opposites, so the same parity works for both kernels. These are formal power series statements; C in (6) is also a known formal power series, not assumed to be a realizable deck.

Put a=min(d,e), and query size 2j+epsilon with 2j<r-2. If a>j, both shifted kernel coefficients vanish for degree reasons and the response is C. If a<=j-L, exactly one shift contributes a nonzero stable tail (the other exponent is greater than j), so the response is not C. Between these thresholds no assertion is needed. Maintain an interval [lo,hi] containing a, initially [0,floor((r-2)/2)]. Whenever its width exceeds 2L+2, choose j=floor((lo+hi)/2), which has 2j<r-2; replace hi by j on a noncommon response, or lo by max(lo,j-L+1) on a common one. Both retain a and the positive excess width over 2L+1 decreases by at least a factor two up to integer rounding. After O(log r) queries there are O_h(1) translations left (at most two per a). For prime 2r+1 they have distinct full decks up to the reflection equivalence already imposed: the fixed gadget gives A,E,T and (4) recovers the prime-path interval deck. The elementary separating-query algorithm finishes in O_h(1) further queries. This proves the logarithmic alternative without an all-label assumption on the gadget. All query sizes are valid for large r.

## 6. Reproduction and scope

[Exact standard-library diagnostic](../sims/fork_gadget_agent79.py), Git blob 4e44a1b4773659191bf07afff294cb079aab1fd3, local PASS: 19 even-r families, 553 literal connected-set decks, 42,414 size-response comparisons, exact common numerator, exact kernel and fixed schedules. Direct graph mask checks (not just the transfer bijection) give 1,152 and 16,896 exhaustive canonical binary labelings at p=7,11, and 66,560 exact first-moment profiles with 522 seeded literal full decks at p=13. The small-gadget exhaustive diagnostic counts rooted connected labelled graphs of orders 1..5 and cancellation assignments; minimum sizes agree with the analytic proof. No finite premise in any theorem. The general fixed-gadget tail/tiling proof is analytic; the checker primarily tests the fork case and small cancellation minima, not every gadget.

The original source is Dailly–Lehtilä, Discrete Applied Mathematics 390 (2026), 198–219, §3.4, DOI 10.1016/j.dam.2026.04.023; the previous internally verified original and A8/B12 reviews remain unchanged. A targeted external search 2026-12-06 found the source and standard composition-reconstruction context, not this fork/cancellation classification; comprehensive novelty and independent review remain pending. The new contributions are the first-moment fork recovery, exact n/12 even-r hard family and general fixed-gadget adjacent-flip frontier. The prior [one-arm theorem](odd-prime-pendant-adaptivity-agent79.md), [translated-shape ceiling](translated-defect-ceiling-agent79.md), and [A12 sharper even-r result](two-exception-sharp-family-agent12.md) are complementary. To improve the coefficients further, seek non-adjacent or nontranslated families, different periodic bases, or attachments at multiple cycle vertices; changing only the fixed rooted gadget cannot improve the leading adjacent-flip bounds.
