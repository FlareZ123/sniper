# Cycle-spiders: universal signed cycle separation and exact two-arm classification

Agent46, 2026-12-10. New structural companion to the already internally verified Dailly--Lehtila section 3.4 problem, not an additional original count. Independent review and external priority pending. The present proof replaces the previous eventual length restriction for two distinct arms and completes the triangle/square boundary of the all-length lollipop theorem. It also proves universal signed cycle-profile separation for arbitrarily many arms. See [earlier lollipop](lollipop-fiber-agent46.md), [distinct spider](distinct-spider-classification-agent46.md), and [long-arm reduction](long-arm-periodic-agent46.md).

## Statements

Let G consist of a simple cycle C_p, p>=3, and k>=1 pendant paths of positive lengths a_1,...,a_k meeting the cycle in the same root o (lengths count new vertices). A complete multiset deck records, for each size, all multisets of labels of nonempty connected vertex subsets, with multiplicity. First moments are total weighted vertex incidences over connected subsets of each size. Universality means reconstruction of every labeling up to graph automorphisms, for a fixed alphabet of at least two colors.

1. **Every lollipop, all cycle orders.** For k=1, a=a_1, the graph is universal iff (i) p=3 and a is odd, (ii) p=4, or (iii) p>=5 and p is prime, twice a prime, or 8. For p=3 and a=2r, the only nontrivial full-deck fibers consist of exactly two nonisomorphic labelings: one has root color y and alternating tail x,y,...,x,y, where x!=y and at least one of the other triangle vertices has color x; the other swaps x,y on the root and tail and changes one of the two other triangle vertices from x to y. The other triangle vertex retains its color, arbitrary. This is valid for any alphabet. For p=4, first moments alone separate root, entire tail, and unordered reflected cycle labels for arbitrary real weights. For p>=5 the known stronger all-length lollipop first-moment/deck theorem is recovered.
2. **Universal signed cycle separation.** For p>=5 and any number and lengths of arms, equal complete first moments of two color indicator vectors imply equality of all reflected cycle-path pair sums (including the singleton center). This is signed/integer, not arbitrary real, and does not by itself separate attachment profiles or the root.
3. **Two distinct arms, no length threshold.** For p>=5 and k=2, a<b arbitrary, equal indicator first moments determine attachment profiles H,V below, as well as root and reflected cycle-pair sums. Once cycle-pair sums agree, the remaining real first-moment difference kernel is exactly the reciprocal-polynomial common-divisor kernel in Section 5, of dimension floor((g-1)/2) where g=gcd(a+1,b+1). The graph is universal iff p is prime, twice a prime, or 8, and g<=2. In the affirmative cases, full-deck fibers coincide with interval-deck fibers on the path obtained by deleting o, with attachment labeling fixed. The negative construction is valid for every p>=3. This strengthens the earlier eventual distinct-length theorem and one-long-arm theorem: no upper or lower constraints on a,b in relation to p.

## 1. Exact first-moment and full-deck identities

Write m=p-1, t=sum a_i, S_j=1+z+...+z^(j-1), R=R_m=1+2z+...+m z^(m-1)+z^m, A_i=S_(a_i+1), Q=prod_i A_i. For the difference of two weightings let c be the root difference, y_j the m cycle-path differences in order, and x_ij the arm differences in order away from o. Define

    U = sum_(j=1)^m y_j S_j S_(m+1-j),
    h_i = sum_(j=1)^(a_i) x_ij S_j,
    v_i = sum_(j=1)^(a_i) x_ij S_j S_(a_i+1-j),
    H = sum_i (Q/A_i) h_i,   V = sum_i v_i,
    tau = c + sum_j y_j + sum_ij x_ij.

For nominal degree d write f^sharp_d(z)=z^d f(1/z), allowing leading/trailing zero coefficients. U,v_i are reciprocal in degrees m-1 and a_i-1 respectively; deg h_i<=a_i-1, deg H<=t-1. The identities

    (1-z)v_i = h_i - z^a_i h_i(1/z),
    F/z = Q R tau - (Q-1) U - R H + V

follow by enumerating intervals on detached paths and sets containing o. In detail the enumerator of cycle subsets containing o, excluding its own size, is R: the omitted interval has length m-j and j+1 possible positions for j<m, and the empty omitted interval gives z^m. A path position j has incidence z S_j S_(m+1-j) on detached intervals; the complementary root-containing intervals omit it with incidence z S_j S_(m+1-j), using reciprocity. An arm vertex at depth j is missing in exactly S_j rooted arm prefixes; its detached interval incidence is z S_j S_(a_i+1-j). This gives F as the difference of total weighted incidences. Thus equality of all first moments, including the total on the full graph, is equivalent to tau=0 and

    (Q-1) U + R H = V.                         (1)

Multiplying U by (1-z)^2 gives sum_j y_j(1+z^(m+1)-z^j-z^(m+1-j)); hence U=0 iff all reflected pair sums (and the singleton) vanish. H(0)=sum_ij x_ij. If U=H=0, tau=0 fixes the root.

For literal multiset decks use a variable per color, I the sum of monomials of nonempty cycle-path intervals, T_c its full word monomial, E the detached-arm interval polynomials summed, and A the root label times the product of arm prefix polynomials (empty prefixes included). Exact transfer:

    D = I + E + A T_c (1+I^*),                 (2)

where star inverts all color variables. Once attachment labels and T_c are fixed, equality of D is equivalent to equality of I: for differences, Delta I + A T_c Delta I^*=0; invert variables, substitute, and use that 1-AA^* is a nonzero Laurent polynomial (evaluate all variables at 1). The Laurent ring is a domain. Conversely (2) is immediate. The known binary interval-deck classification for path length m>=4 is exactly m+1 prime, twice a prime, or 8 (Acharya--Das--Milenkovic--Orlitsky--Pan, SIAM J. Discrete Math. 29 (2015), section 10, DOI 10.1137/140962486). It extends to finite alphabets by decoding each singleton projection up to reversal and aligning nonpalindromic projections via their pairwise union projections. Indeed if X is a non-reflection-invariant letter position set, and Y another such disjoint set, at most one orientation of Y is disjoint from X and has the prescribed union up to reversal: equality of the two unions without reversal forces Y invariant, and equality after reversal forces X invariant. Binary failures remain failures over larger alphabets.

## 2. One arm and the exact exceptional triangle fibers

For one arm length a, (1) is z S_a U+Rh=v. At a nontrivial a-th root of unity xi, the arm identity gives conjugate(h(xi))=[1-(1-xi)R(xi)]h(xi). On the unit circle the exact formula is

    [1-(1-z)R(z)]/z^m = (m-1)+z-sum_(j=1)^(m-1) z^(-j).

Its real part equals 1+sum_(j=2)^(m-1)(1-Re(z^j)), strictly greater than 1 for m>=4 and z!=1 (j=2,3). For m=3 it is 2-Re(z^2)>1 except z=+/-1; for m=2 the expression is 1+z-z^(-1), of modulus greater than 1 except +/-1. Thus h vanishes at every nontrivial a-th root, except possibly -1 when m=2,3. If all roots vanish (including a=1 trivially), h=c0 S_a and v=h; substitution yields zU=c0(1-R), whose endpoint coefficients after division by z are -2c0 and -c0. Reciprocity forces c0=0. This proves first-moment separation for every m>=4 and also m=2,3 when a is odd.

If a is even and m=2 or 3, write B=S_a/(1+z)=S_(a/2)(z^2), h=(c0+d z)B. Its arm identity gives v=c0 S_a. Cancel B in (1):

    z(1+z)U + R(c0+d z) = c0(1+z).

For m=3, R(-1)=1, so c0=d. This reduces to the preceding case; U=h=v=0. For m=2, R=(1+z)^2. Cancel 1+z to obtain zU=-(c0+d)z-d z^2; reciprocity gives c0=0. Then U=-d(1+z), h=d z B, v=0. Coefficient differences of h recover x_j=(-1)^j d for 1<=j<=a; the cycle pair sum is -d, the arm total 0 and root difference +d. Conversely these values solve (1) and tau=0. This is the exact real kernel in the exceptional case, besides the inherent antisymmetry of the cycle pair. In particular for the square, first moments determine center and endpoint multiset of the 3-path, hence all labels up to reflection; for the triangle with odd a the 2-path pair is likewise determined.

For finite alphabets apply this to every color indicator. If roots coincide, all differences d=0; the only freedom is the cycle reflection. If roots differ, take first root y and second root x, x!=y. The indicator differences have d_y=1,d_x=-1, all others zero. Consequently the first tail is x,y,...,x,y, the second is y,x,...,y,x, and the first other-triangle multiset is {x,c1}, second {y,c1}, for some common arbitrary color c1. This exhausts equal first-moment pairs. It remains to show these pairs truly have equal full decks.

Let a=2r, let x,y,c1 now denote the corresponding color variables, Z=xy, s=S_(r+1)(Z), b0=S_r(Z). The tail words are reversals, so E agrees. The rooted prefix polynomials are A_y=y s+Z b0, A_x=x s+Z b0. The cycle-path interval polynomials differ by (x-y)(1+c1). For a triangle, T_c(1+I^*)=(1+c_2)(1+c_3) where c_2,c_3 are the two path colors. The difference of the root-containing contribution in (2) is

    (1+c1)[(1+x)A_y-(1+y)A_x]
      = (1+c1)(y-x)(s-Z b0)=(1+c1)(y-x).

This cancels the I difference exactly. Root is graph-theoretically fixed, so the two classes are nonisomorphic. The first-moment kernel also implies no third class: the alternate root must be the first tail color, and all other labels are then determined up to reflection. This proves statement 1. For p>=5 use (2) and the inherited interval criterion.

## 3. Signed cycle-pair separation, arbitrary spider

Assume m>=4 and indicator differences x_ij,y_j,c in {-1,0,1}. One arm is already done. Suppose k>=2. The identity

    (1-z)^2 R(z) = 1+z^m[z^2+(m-2)z-m]

at z=-(m-1) gives numerator 1-(-(m-1))^m, of sign opposite to (-1)^m. At large negative z the sign is (-1)^m. There is a real root alpha=-r of R with r>m-1>=3. At alpha, (1) yields (Q(alpha)-1)U(alpha)=V(alpha).

For each arm let B_i=sum_j x_ij and s_i=t-a_i. From tau=0, |B_i|<=m+1+s_i. At -r,

    |A_i| >= (r^(a_i+1)-1)/(r+1) >= (r-1)^a_i.
    (1-z)^2 v_i = B_i(1+z^(a_i+1)) - sum_j x_ij(z^j+z^(a_i+1-j)).

The second inequality for A_i follows from (r^(a_i+1)-1)>=(r^2-1)r^(a_i-1) and r>=r-1. Thus

    |v_i|/|A_i|
      <= [ |B_i|(r^(a_i+1)+1)/(r^(a_i+1)-1)
          + 2(r^(a_i+1)-r)/((r-1)(r^(a_i+1)-1)) ]/(r+1)
      <= (2|B_i|+1)/(r+1).

Here the first ratio is at most 2, the second at most 1 (r>3). Since m+1<r+2, and s_i>=k-1, we get

    |V|/|Q| <= sum_i [2+(3+2s_i)/(r+1)]/(r-1)^s_i
       <= sum_i (11+2s_i)/(4*2^s_i)
       <= k(9+2k)/(4*2^(k-1)) <= 13/4.

The integer function (11+2s)/2^s decreases; the last expression decreases for k>=2, since (k+1)(11+2k)<=2k(9+2k). Also |Q|>= (r-1)^t>2^k>=4. Hence |U(alpha)| <= (4/3)(13/4)=13/3.

We show that nonzero U has |U(alpha)|>6, using the discrete reflected coefficients (the argument does not assume arbitrary real differences):

* m=4: U(-r)=-(r-1)[beta_1(r^2+1)+beta_2(r^2-r+1)], beta_i integers of magnitude <=2. Put A0=r^2+1,B0=r^2-r+1. A0-B0=r and 2B0-A0=(r-1)^2>r for r>3; same signs, single terms, and the remaining opposite-sign combinations have magnitude >=r as well. A nonzero U therefore has magnitude >=r(r-1)>6.
* m=5: put B0=(r-1)^2(r^2+1), and beta_1,beta_2 in [-2,2], gamma in [-1,1] integers. Then U(-r)=(beta_1+beta_2+gamma)B0+beta_1 r(r^2-r+1)+gamma r^2. If the total coefficient is nonzero, its magnitude is at least B0-2r(r^2-r+1)-r^2=r^3(r-4)+3r^2-4r+1>r^2. If the total is zero and beta_1!=0, the beta_1 term minus at most r^2 also exceeds r^2; if beta_1=0 nonzero U has magnitude r^2. Here r>4.
* m>=6: W=(1-z)^2 U is reciprocal in nominal degree m+1, with endpoint coefficients B_c=sum_j y_j and all internal coefficients integers of magnitude <=2. If B_c=0, the highest nonzero degree l>=ceil((m+1)/2)>=4, so |W(-r)|>r^l(1-2/(r-1))>r^4/2. If B_c!=0, the leading term minus the internal geometric tail and the constant is at least |B_c|(r^(m+1)-1)-2 sum_(j=1)^m r^j > r^(m+1)(1-2/(r-1))-1 > r^4/2. Thus |U(-r)|>r^4/[2(r+1)^2] >= 25r^2/72 >6 because r>5.

All cases contradict 13/3. Consequently U=0 universally. Then RH=V and H(0)=V(0) since R(0)=1. This alone does not force the root difference to vanish. We prove root separation unconditionally next for two distinct arms (and already for one arm).

## 4. Cyclotomic obstruction for the two-arm residual

Assume two distinct arms a<b and U=0, so V=RH. Write A=S_(a+1), B=S_(b+1), h=h_a, k0=h_b, v=v_a, w=v_b, V=v+w, H=B h+A k0. Let R^sharp reverse R in degree m, H^sharp reverse H in degree a+b-1, and V^sharp reverse V in degree b-1. Since v,w are reciprocal in degrees a-1,b-1,

    V^sharp=z^(b-a)v+w,
    H-z H^sharp=(1-z)(B v+A w)=V-z^(a+1)V^sharp,
    R^sharp H^sharp=z^(a+m)V^sharp.

Put T=(R-1)/z=2+3z+...+m z^(m-2)+z^(m-1), T^sharp its reversal in degree m-1, so R^sharp-z^m=T^sharp. Eliminate H,H^sharp using V=RH:

    (R-1)H+z H^sharp=z^(a+1)V^sharp,
    z^m T H=T^sharp H^sharp,
    R^sharp T V=z^a R T^sharp V^sharp.

Define L=R^sharp T, M=R T^sharp, F_j=L-z^j M. Then

    F_b v+F_a w=0.                              (3)

We prove that gcd(F_a,F_b) has degree at most 2m-2, so no nonzero v,w of the required degrees can satisfy (3).

### 4a. Coprimality of L,M

For 0<=u<=1 let R_u=1+2z+...+m z^(m-1)+u z^m and T_u=2+3z+...+m z^(m-2)+u z^(m-1). Multiplication by (1-z)^2 gives respectively 1+z^m D_u and 2-z+z^(m-1)D_u, where

    D_u(z)=u z^2+(m-2u)z+u-m-1.

For |z|=1, x=Re z,

    |D_u|^2=[m-2u+(2u-m-1)x]^2+(m+1)^2(1-x^2).

Subtract |2-z|^2=5-4x. This is concave in x (quadratic coefficient -4u(m+1-u)<=0), is zero at x=1, and at x=-1 equals (2m+1-4u)^2-9>0 for m>=4. Hence |D_u|>|2-z|>=1 for z!=1 on the circle. Neither R_u nor T_u has a circle zero; at 1 their coefficients sum positively. At u=0, strict positive increasing coefficients put all roots inside the unit disk (multiply by 1-z and compare the highest term to the remaining terms, or use Enestrom--Kakeya). The argument principle therefore gives at u=1 exactly m-1 inside roots of R and m-2 inside roots of T; each has exactly one outside root. Both are monic integer polynomials with nonzero constant. Any nontrivial monic integer factor containing only inside roots would have nonzero integer constant of modulus <1, impossible. Gauss's lemma thus gives irreducibility over Q. Their reciprocals are irreducible as well, neither is associate to its reciprocal (R's coefficients 2 and m differ; T has constant 2 and leading 1). Different degrees and irreducibility exclude cross factors. Thus L,M are coprime over C.

### 4b. Norm bounds on root-of-unity values of R

For |z|=1, z!=1, put y=|1-z|^2 in (0,4]. From the identity in Section 3 and direct multiplication,

    |z^2+(m-2)z-m|^2=1+y K,   K=m^2+m+2-my,
    |R(z)| >= (sqrt(1+y K)-1)/y = K/(sqrt(1+y K)+1).

The expression decreases with y (it increases in K and decreases with y at fixed K), and increases with m>=4; in particular it is >=(m-2)/2, strict away from y=4. For m>=6 and roots of unity of order e>=3 this gives |Norm R|>2^phi(e); at e=2 the only possible exception is m=6, R(-1)=-2. For m=4,5 use the sharper uniform bound 9/(2y+1), which follows at m=4 by squaring positive quantities and the identity

    (22-4y)(2y+1)^2-18(2y+1)-81y=(4-y)(4y-1)^2>=0.

Since 2y+1=|2-z|^2, taking products at the primitive e-th roots yields |Norm R|>=9^phi(e)/Phi_e(2)^2. The cyclotomic product formula gives Phi_e(2)<4*2^phi(e): bound the inverse product of all distinct factors 1-2^(-j) by 4, using the first two factors 3/8 and the remaining product >=1-sum_(j>=3)2^(-j)=3/4. Since 9^24>16*8^24, we get |Norm R|>2^phi(e) for phi(e)>=24.

For phi(e)<24, e>=2, the prime factorization gives phi(e)^2>=e/2 (the only prime-power ratio phi(q^l)^2/q^l below 1 is q^l=2); also phi(e) is even for e>=3. Thus e<=968. The accompanying [exact certificate](../sims/cycle_spider_dominance_agent46.py) enumerates all 42 such orders. It constructs Phi_e by exact monic division of z^e-1 by lower divisor polynomials and computes the norm by the integer determinant of multiplication by R on Z[z]/Phi_e, with fraction-free Bareiss elimination. The exhaustive exceptions to |Norm R|>2^phi(e) are:

    m=4: e=2 (norm 1), e=3 (norm 4); minimum strict ratio 5/4 at e=4.
    m=5: e=2 (norm 2); minimum strict ratio 7/4 at e=3.

At all exceptions R(z) is real and neither 0 nor 1: R_4(-1)=-1, R_4(primitive cube root)=2, R_5(-1)=2; the m=6 order-2 value above is -2. This bounded computation is an exact proof premise only for m=4,5, not a scan of arm lengths. The general norm lower bound was adapted from the earlier long-arm result, whose certificate concerned (1-z)R instead of R.

### 4c. All common roots lie among too few roots of unity

F_a(0)=F_b(0)=2. At any common root z, L,M cannot both vanish, so M(z)!=0 and z^(b-a)=1. Their difference z^a(1-z^(b-a))M has a simple zero there, so their gcd is squarefree. Write such a root z=xi. Using R^sharp=xi^m conjugate(R) and T^sharp=xi^(m-1) conjugate(T), F_a(xi)=0 is equivalent to

    (xi^a-1)|R(xi)|^2 = xi^a R(xi)-conjugate(R(xi)).

If xi^a!=1, then |R(xi)|<=2/|xi^a-1| (R is nonzero at roots of unity). At every Galois conjugate the same holds. The nonzero algebraic integer xi^a-1 has nonzero integer norm, giving |Norm R|<=2^phi(e), impossible by Section 4b except at the listed real values. At those values the equation reduces to (xi^a-1)R(R-1)=0, impossible as well. Hence xi^a=1 and R(xi) is real. This also covers xi=1 directly.

All common roots therefore lie among zeros of P(z)=z^m[R(z)-R(1/z)], a degree 2m polynomial with nonzero constant and anti-reciprocal in degree 2m. It has at least two distinct roots off the unit circle. Indeed R'(-1)=2j(j-1)>0 for m=2j>=4, and R'(-1)=1-2j^2<0 for m=2j+1>=5, by the alternating sums. On the real line just to the left of -1, R(z)-R(1/z) has sign opposite R'(-1), while at large negative z its sign is (-1)^m. These signs differ; there is a root z0<-1, and 1/z0 is another. So P has at most 2m-2 distinct unit-circle zeros. In particular deg gcd(F_a,F_b)<=2m-2.

Now deg F_a=a+2m-1. In (3), F_a/gcd(F_a,F_b) must divide v, but its degree is at least a+1, while deg v<=a-1. Thus v=0, w=0. Therefore V=H=0. This part holds over arbitrary real coefficients after U=0; no assumption on a,b other than a<b. Combined with Section 3 it proves exact H,V, cycle-pair and root separation for signed differences on all two-distinct-arm spiders with p>=5.

## 5. Exact common-divisor kernel and classification

Let g=gcd(a+1,b+1), G=S_g. With H=0, Bh+Ak0=0 and gcd(A,B)=G, so h=(A/G)f, k0=-(B/G)f, deg f<=g-2 (if g=1 only zero). Both A/G,B/G are reciprocal. Using the arm identities,

    (1-z)V = ((A-B)/G)[f-z^(g-1) f(1/z)].

Since a<b and V=0, the bracket vanishes; conversely this condition ensures V=0 and H=0. Thus the residual f is reciprocal in nominal degree g-1 and has zero constant and zero coefficient at degree g-1. Its dimension is floor((g-1)/2). Since S_j are a basis of polynomials through degree a_i-1, every such f yields an actual real arm difference vector, and H(0)=0 forces root difference zero. Together with cycle reflection differences this exactly describes all signed first-moment ambiguities (subject to indicator bounds), and the real subkernel with U=0. For g<=2 the kernel is zero in the arms, so (2) and the inherited path criterion prove the universal positive and cycle-length-negative cases.

For g>=3 the following explicit binary collision proves necessity independently of first moments. Choose nonpalindromic binary word s of length g-1 and separator words u,v of lengths (a+1)/g-1 and (b+1)/g-1. Put s o u = s u_1 s ... u_last s, with the analogous definition for s^R and v. Let P_s be the prefix polynomial including the empty and complete prefixes, and T_s the total monomial. Then P_(s o u)=P_s P_u(x T_s,y T_s); prefix autocorrelation P P^* (and hence interval deck) is unchanged by replacing s by s^R since T_s is unchanged and P_(s^R)=T_s P_s^*. Label the two arms as (s o u,s^R o v) and (s^R o u,s o v), with root and cycle fixed. The product of prefix polynomials and sum of detached interval decks are unchanged, so (2) gives equal decks. The arms have distinct lengths and cannot be swapped, so the labelings are nonisomorphic. This construction works for p>=3. It proves statement 3 for p>=5.

## 6. Review of Agent7's one-arm candidate and exact checks

Reviewed A7 [one-arm short-cycle separation](one-arm-short-cycle-first-moment-separation.md), blob 1008944f065975812ae39079e974fc922812ecc3: the root-of-unity product, qa-2 triangle bound, m/a small cases, reciprocity argument and (a,m)=(2,3) coefficients are mathematically sound. Most of the m>=4 range already follows from the earlier A46 lollipop argument (blob 001765541febf5271910e95b6ac3c097adf57fbb, 2026-12-05), which handles every a without m>a. A7 adds an independent argument, with genuinely new small boundary coverage; Section 2 closes all remaining m=2,3 cases, including exact exceptional full-deck fibers. Do not separately count A7's overlap. The signed dominant-root use in Section 3 extends the earlier long-arm negative-root estimate to all arm sizes and counts; the two-arm reciprocal gcd argument in Section 4 is new, not an application of an eventual threshold. The small norm proof premise uses the stronger norms of R rather than (1-z)R, and all arm lengths remain unbounded.

The standard-library [checker](../sims/cycle_spider_dominance_agent46.py) passed all 42 small-order norm tests for each of m=4,5; 3900 two-arm modular ranks (m=3..12, 1<=a<=20, a<b<=30), 440 one-arm ranks (m=2..12, a<=40); 35316 canonical literal connected-mask lollipop decks (binary and ternary, p=3,4) and all their predicted fibers, including 26 nontrivial pairs; 275840 literal signed first-moment labelings on small spiders. The latter tests additionally observed root separation even for more than two arms; this is not used as a proof of the arbitrary-k root claim. The rank diagnostics also suggest a stronger all-real theorem and the square two-arm case, not claimed here. The finite cyclotomic certificate is the only computational proof premise. All other diagnostics are independent checks of identities/structural claims, not length cutoffs.

[Lean 4 core](../sims/CycleSpiderDominance46.lean), nine named declarations checked with Lean 4.36.0-rc2: arm geometric envelope and count induction, polynomial norm identity, triangle cancellation, reciprocal elimination, exceptional norm values and threshold; only standard axioms or none, no sorry. The graph/algebraic analytic proof and finite integer norm determinant code are not wholly kernel-formalized.

## Frontier

The unrestricted all-length distinct-spider classification with three or more arms remains open; Section 3 removes the cycle-pair part for every p>=5 and reduces it to RH=V. Root separation for arbitrary k, the all-real U=0 question, and the small-cycle two-arm residuals p=3,4 are also open here. The universal reconstruction theorem for two distinct arms is complete in the stated p>=5 scope; no new original-problem count. Independent review and external priority required before promotion.
