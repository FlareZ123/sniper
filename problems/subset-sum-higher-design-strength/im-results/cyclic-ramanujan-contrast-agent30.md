# Ramanujan interval contrasts: broad cyclic generating-direction singleton exclusion

Agent 30, #4276, 2026-12-12. Author-level analytic companion, not a counted original problem. The high-size proof below is self-contained; the all-size conclusions additionally use A43's existing k<=3P theorem.

## Results

Let G=C_n be cyclic of odd mixed-prime order, all prime divisors at least 5. Delete two points and prescribe any sum. Write P=max{p:p|n}, M=max{p^A:p^A exactly divides n}, and reduce the subset size by complementation to 2<=k<=(n-3)/2. Write b for the translated deleted difference, t for the translated target, x=t-kb/2, u=k+1.

**Theorem A (squarefree cyclic).** If n is squarefree, b generates G, and (n/P)^3>=4096 P^2, singleton incidences are nonconstant at every nontrivial size and every target.

**Theorem B (arbitrary cyclic exponents).** If b generates G and (n/M)^3>=512 P^4, singleton incidences are nonconstant at every nontrivial size and every target.

Thus the sufficient foreign-order scale is 8 P^(4/3), rather than the 80 P^2 of A102's all-direction [high-primary-mass theorem](high-primary-mass-agent102.md). In the squarefree generating case the sufficient total-order scale is only 16 P^(5/3). The theorems use no group-order cutoff. They do not claim the nongenerating-direction cases or least prime 3.

The mechanism is a stronger **local** result, also for nongenerating b on the other primary factors:
* If b is primitive on the cyclic p-primary, m=n/p, floor(k/p)>=3, and m^3>=4096 p^2, uniformity implies p|u and x in pG.
* At any q=p^j, j>=2, with b primitive on the p-primary, q|n, h=q/p, h|u, x in hG, m=n/q, floor(k/q)>=2, and m^3>=512 p^4, uniformity implies q|u and x in qG.

The improvement comes from exact coefficient contrasts of higher root cohorts (Ramanujan interval discrepancies), rather than full-moment absolute values, and a prime triangle diameter valid for every binomial ratio z>=1. The exceptional two-prime quotient-one case is resolved by the integrality of a nonzero interior contrast even at minimal exponents.

## 1. Extended moments and exact cyclic coefficients

Translate the deleted points to 0,b. Put B(z)=prod_(g != 0,b)(1+z X^g) in the group ring of G. For every y, including the two holes, define the integer R(y)=[z^k X^t] B(z) z X^y/(1+z X^y), using formal division. On undeleted points this is the actual singleton incidence. If constant with value lambda there, the signed Fourier moment of any nontrivial eta is

    S(eta)=(-1)^(k-1) sum_y R(y) eta(y)=c0+c1 eta(b),

with common integers c0,c1 (the signed endpoint corrections R(0)-lambda, R(b)-lambda).

Character orthogonality and the geometric expansion of the forced factor give

    S(eta)=sum_(chi^i=eta^-1,1<=i<Q=ord chi)
       (-1)^(k+i-2) chi(-t) [z^(k-i)]
       (1+z^Q)^(n/Q-1)/((1+z)(1+chi(b)z)).               (1)

Indeed the positive powers in the forced factor with exponent i modulo odd Q sum to (-1)^(i-1) z^i/(1+z^Q), and the complete group product evaluated at chi is (1+z^Q)^(n/Q). Terms with i>k are zero. This also fixes the normalization of c0,c1.

Fix p|n and q=p^j dividing its primary order P_p=p^A. Write G=C_(P_p) x C_H, H=n/P_p, F=P_p/q, m=F H=n/q, and normalize b's p-primary coordinate to 1 (possible when primitive). Choose eta of order q with eta(b)=zeta_q. The character orders supporting (1) are exactly Q=q f d, f|F, d|H; the indices i=f d v with 1<=v<q and p not dividing v. There are f cyclic p-primary roots for each such index and all exact-order-d foreign characters. Since chi(b) is nontrivial, cancel the two distinct linear factors from 1+z^Q. For L=floor((k-i)/Q), w=(k-i) mod Q the sign-normalized quotient coefficient is (-1)^L C(m/(fd)-2,L) sum_(a=0)^w chi(b)^a (the sum is zero at w=Q-1). When m/(fd)=1 use binomial 1 and L=0, which follows from reduced k<Q.

Write R_d(v)=sum_(D|d) mu(d/D) D 1_(D|v) for the cyclic Ramanujan sum. Collecting powers of zeta_q gives the exact integer coefficient at e mod q:

    C_e=sum_(f|F,d|H,v; i=fdv<=k, p not dividing v)
       f (-1)^L C(m/(fd)-2,L)
       sum_(0<=a<=w, a=t_p-i e mod fq) R_d(a b_H-t_H).     (2)

To verify the phase condition, write the p-primary root exponent modulo fq as a0+q z, where a0=-1/(dv) modulo q. Summing over the f lifts vanishes unless a-t_p is divisible by f, and otherwise contributes f times zeta_q^((t_p-a)/(fdv)) with the quotient interpreted after dividing by f and inverting dv modulo q. Thus its phase is e precisely when a=t_p-i e mod fq. Orthogonality on the cyclic complement gives R_d. No assumption on b_H is needed.

For the leading f=d=1 put s=floor(k/q), r=k mod q, A0=C(m-2,s), B0=C(m-2,s-1), T=t_p mod q. Its vector is (-1)^s(A0 P_e-B0 W_e), where

    P_e=#{1<=i<=r,p not dividing i: (T-i e mod q)<=r-i},
    W_e=#{r<i<q,p not dividing i: (T-i e mod q)<=q+r-i}.    (3)

## 2. Higher-cohort contrast and averaged endpoint bound

Define

    M(d)=sum_(D|d)|mu(d/D)| D=d prod_(a prime|d)(1+1/a),
    Theta(H)=sum_(d|H) M(d)/d
            =prod_(a^e exactly divides H)(1+e(1+1/a)),
    R(n)=prod_(a prime|n)(a+1)/(a-1).

For fixed f,d,i in (2), and fixed divisor D of d, the extra congruence D|(a b_H-t_H) is either impossible or one class modulo D/gcd(b_H,D). Its intersection with a=t_p-i e mod fq is one class modulo a fixed common modulus (coprime moduli). The counts in [0,w] for two different e therefore differ by at most one. The Ramanujan sum difference is at most M(d), independent of q, w, or b_H. This is the new contrast estimate. There are at most k/(fd) contributing v. With U=C(floor(m/5),floor(s/5)) every higher binomial (fd>1, hence fd>=5) is <=U: its row is <=floor(m/5), bottom <=floor(s/5), and the latter is on the increasing half because s<=(m-1)/2. The quotient-one convention is also <=U. Thus the absolute error in **any two-slot difference** from all higher orders is at most

    J <= k U (tau(F) Theta(H)-1) <= k U sqrt(m).             (4)

Here tau(p^a)=a+1<=p^(a/2) by induction using p>=5, and
1+e(1+1/a)<=(2+1/a)^e<=a^(e/2) for every prime a>=5 (the first is Bernoulli and the second follows by squaring). So Theta(H)<=sqrt(H).

The endpoint corrections can also be bounded by exact interval sums. Average the maximal-order moments (1) over primitive n-th characters gamma. They have only Q=n and unit i, with coefficient sign-normalized as sum_(a=0)^(k-i) gamma^((t-a b)/i). Hence the average is c0+alpha c1, where alpha=R_n(b)/phi(n). Multiplying by gamma(b)^(-1) before averaging gives c1+alpha c0. For each i the averaged summands are normalized Ramanujan sums R_n(t-a b)/phi(n) or R_n(t-(a+i)b)/phi(n) since i is a unit. Their signed interval sums have absolute value <=M(n)/phi(n)=R(n): each D-congruence either impossible or has discrepancy <1 from its interval-length times density, and the weighted densities sum to zero. The latter follows by averaging over a whole period ord(b) (every primitive gamma is nontrivial on b). Therefore

    |c0|+|c1| <= 2 k R(n)/(1-|alpha|).                      (5)

By the prime-power Ramanujan formula the normalized factor is 1, -1/(a-1), or 0 according as a^e|b, a^(e-1)|b but a^e does not, or neither. Since b!=0, |alpha|<=1/4. Moreover R(n)<=(3/2)R(H), and R(H)<=(7/10)Theta(H) since H>1 and
10 a(a+1)<=7(a-1)(2a+1) for a>=5. It follows from (4)-(5), U>=1, that

    J+|c0|+|c1| < 4 k U sqrt(m).                            (6)

At q>=p^2, alpha=0 because b is primitive on the p-primary, so separately |c0|<=k R(n) and

    J+|c0| <= (5/2) k U sqrt(m).                           (7)

These use cyclic complements. For noncyclic H the exact M(d) root multiplicities change and the sqrt(m) estimate is not asserted.

## 3. A prime triangle has a uniform integer-sized weighted contrast

Let q=p prime, r in [0,p-1], T in [0,p-1], z>=1. Away from the single centered resonance r=p-1,T=(p-1)/2, the vector zP-W of (3) has diameter at least 1.

Proof. Write F_e=P_e+W_e. For e!=0,1, F_e is constant: sum the identity 1_(a<=b)=1+(b-a-(b-a mod p))/p with a=(T-ie mod p), b=(r-i mod p), using that e and e-1 permute nonzero indices. More explicitly F_e=(p-1)/2+1_(T>r). At e=0,1 the exact values are:
* T<=r: P0=r-T, P1=T, F0=p-1-T,F1=p-1-r+T.
* T>r: P0=P1=0,F0=p-T,F1=T-r.

If P varies on e!=0,1, the contrast there is at least z+1. Otherwise a nonzero endpoint difference is z(r-2T) for T<=r, or -(p+r-2T) for T>r, so has magnitude >=1. It remains to examine centered T and constant interior P. If r=p-1, W=0 and the centered vector is exactly constant. If r=0 then T=0 and W0-W2=(p-1)/2. If r=p-2, centering gives T=p-1 and P0=0,P2=(p-1)/2,W0=W2=1; this also has the asserted gap.

For 1<=r<=p-3, reflection of the complementary triangle gives
W_e=p-r-1-P'_(e), where P' has parameters r'=p-2-r,T'=p-1-T. (Use i'=p-i and a'=p-1-a; the omitted condition becomes i'+a'<=r'.) Thus F_e constant on the interior implies P is constant there iff P' is constant. Centering is preserved, swapping low and high targets. We may assume 1<=r<=(p-2)/2.

If T=r/2 (r even), the interior mean of P is r(r-1)/(2(p-2)), since sum_e P=r(r+1)/2 and P0+P1=r. Direct count at e=2 is floor(r/4). If r=0 mod4 this exceeds the mean, and at r=2 it is zero while the mean is positive. For r=2 mod4, r>=6, equality would give
(p-2-(2r+2))(r-2)=4,
so r=6,p=17. But there P2=1,P7=0.

If T=(p+r)/2>r (r odd), put p=2r+d, d odd >=3. The interior mean is r(r+1)/(2(p-2)); P2=max(0,floor((r-d)/4)+1) by counting the literal solutions 2i+a=T, i+a<=r (no wrap since 2r<p). A zero count cannot equal the mean. Otherwise P2=(r-d+4-epsilon)/4 with epsilon=0 or 2. Equality would give
r(4-d-2epsilon)-(d-2)(d-4)-epsilon(d-2)=0.
For d>=5 this is negative, and for d=3 it is r+1 or -3r-1. Thus the centered nonterminal interior is never constant. This proves the diameter lemma, strengthening the nonvanishing prime triangle argument of [A70](prime-scalar-exclusion-agent70.md) to a denominator-free gap.

## 4. First digit: a 16 p^(2/3) foreign quotient suffices

For q=p with s>=3, A0/B0=(m-1-s)/s>=1. In the nonresonant case Section 3 gives leading diameter >=B0. The polynomial sum_e C_e zeta_p^e=c0+c1 zeta_p from uniformity forces C_e-c0*1_(e=0)-c1*1_(e=1) constant (irreducibility of Phi_p). Hence B0<=J+|c0|+|c1|, impossible if B0/U>4k sqrt(m).

Assume m^3>=4096 p^2, p>=5. Then m>=47 and p<=m^(3/2)/64. Set N=m-2-floor(m/5), L=s-1-floor(s/5). Vandermonde gives B0/U>=C(N,L). Also s<=(m-1)/2.
* s=3: U=1, B0=(m-2)(m-3)/2>m^2/4>=16p sqrt(m)>4k sqrt(m).
* s=4,5: both L,N-L>=3, N-2>=m/2, so B0/U>=m^3/48>3m^2/8>=24p sqrt(m)>4k sqrt(m).
* s>=6: both L,N-L>=4, N-3>=m/2. Thus B0/U>=m^4/384>m^3/32>=2p m sqrt(m)>4k sqrt(m).
(The complementary-index bounds follow from N-L>=3m/10-1/2.) All strict numerical inequalities already hold at m>=30. So r=p-1 and T=(p-1)/2, equivalently p|u and x in pG.

## 5. Higher digits: an 8 p^(4/3) quotient suffices

Let q=p^j, j>=2, h=q/p. Assume h|u and x in hG. Write k=(ps+c)h-1, 1<=c<=p, T=((2ell+1)h-1)/2 with 0<=ell<p. For unit e,e-1, P_e+W_e is constant by the same three-residue-sum identity (unit multiplication permutes unit indices modulo q).

For c<p choose E_C=(C h+1)/2, C=1,3,...,2p-1. These are all p lifts of an interior residue mod h, neither 0 nor 1, and E_C,E_C-1 are units. Uniformity and Phi_q=1+z^h+...+z^((p-1)h) force their full coefficients equal. To count P(E_C), put i+2a=d'h-1, 1<=d'<=2c-1. The conditions are 1<=i<=L_d h-1, i=d'-1 mod2, p not dividing i, and d'+C i=2ell+1 mod p, where L_d=min(d',2c-d'). Before the last congruence there are (p-1)L_d h/(2p) admissible i (subtract multiples of p from the parity-matched interval; L_d and d' have the same parity). Each index with d'=2ell+1 mod p occurs for C=p only, and every other index for exactly one C!=p. Thus

    p P(E_p)-sum_C P(E_C)
       =(p-1)h/(2p) [p sum_(d'=2ell+1 mod p)L_d-c^2].

The bracket is nonzero since 1<=c<p and sum L_d=c^2. Consequently some pair from E_p has P contrast >=h/(2p)=q/(2p^2), and since P+W is constant the leading contrast is >=q(A0+B0)/(2p^2). This is the interior digit geometry of [A70/A102](prime-digit-lift-agent70.md); the new improvement is the bound (4).

If c=p and ell!=(p-1)/2, r=q-1, W=0. Comparing e=0,h, the three-residue-sum identity cancels the last terms since e-1 is a unit. For e=0 the residue (T-ie mod q) is T; at h the i mod p classes each occur h times, and the residue's first digit cycles over all digits except ell. This gives
P(0)-P(h)=h[(p-1)/2-ell],
so leading contrast >=q A0/p. Uniformity says the full difference is c0, not zero, so apply (7). Both interior and outer violations are impossible if

    A0/U > 2 p^2 (s+1) sqrt(m),                           (8)

since k<q(s+1) and 2p^2>(5/2)p.

Suppose m^3>=512 p^4 and s>=2. Then m>=69, p^2<m^(3/2)/16. For s=2, U=1, A0=(m-2)(m-3)/2>3m^2/8>6p^2 sqrt(m). For s=3,4, U=1 and A0>=m^3/48>5m^2/8>2p^2(s+1)sqrt(m). For s>=5 use Vandermonde N=m-2-floor(m/5), L=s-floor(s/5); both L,N-L>=4, N-3>=m/2. Thus A0/U>=m^4/384>m^2(m+1)/16>2p^2(s+1)sqrt(m), using m^2>24(m+1) and 2(s+1)<=m+1. This proves (8), hence c=p,ell=(p-1)/2, i.e. q|u and x in qG.

## 6. Global consequences and the remaining quotient-one boundary

Use [A43's complete second-band theorem](second-band-zero-agent43.md) for k<=3P (author-level dependency). Assume k>3P.

For Theorem A the local first-digit hypotheses hold at every p because n/p>=n/P and p<=P. Each p|u, hence n|u by squarefreeness, impossible. No other dependency is used at high sizes.

For Theorem B every q<=M has m=n/q>=n/M, so m^3>=512 P^4>=4096 p^2 for first digits and >=512 p^4 for higher digits. Lift each primary successively up to d_p, the largest power of p dividing its primary order and <=k/2; it exists since k>3P. Then prod d_p divides u and x in d_p G for every p. Let T be the set of truncated primaries (primary order >k/2). If T empty, n|u impossible. If p in T then p d_p>k/2, hence u<=2p d_p and

    prod_(a!=p) d_a <= 2p.                                 (9)

There cannot be three truncated primes, by applying (9) at the smallest of them. A sole truncated prime is impossible because the foreign order n/P_p>=n/M>2p would divide the left side. If exactly two p<q are truncated, put D=prod of all other (fully lifted) primary orders. Equation (9) gives d_p D<=2q,d_q D<=2p; multiplication with d_p>=p,d_q>=q yields D^2<=4, so D=1. There are only p,q and q<2p. As p>=5, d_p<=2q<4p<p^2 and d_q<=2p<q^2, hence d_p=p,d_q=q. Truncation now gives k<2p^2, while pq|u, so u=pq and k=pq-1.

Apply the interior contrast from Section 5 at q0=p^2, h=p, s=1, c=q-p in [1,p-1]. The preceding first alignment holds and q0 divides the truncated primary order. Crucially, a nonzero P difference is an **integer**, so although the general lower bound is only 1/2 here, the leading contrast is at least A0+B0=m-1 where m=n/p^2. All higher cohorts have binomial 1 because Q=q0 fd>k. Only (f,d)=(p,1),(p^2,1),(1,q) can have fd<=k (other products or higher powers exceed k). Hence from the exact per-index M(d) bound, not the coarse (4),

    J <= p(q-1)+p^2+(p-1)(q+1) < 5p^2.

If either primary exponent is >=3, m>=p q^2>5p^2, so J<m-1. If both exponents equal 2, the first two cohorts do not exist; m=q^2 and J<=(p-1)(q+1)<q^2-1=m-1. Thus the final quotient-one case is eliminated without a mass assumption in this last step. This completes Theorem B.

## 7. Evidence and limits

The [exact Python diagnostic](../sims/cyclic_ramanujan30.py) checks 53,048 weighted prime diameters, 51,544 complementary triangle identities, 727 prime-power digit geometries, 780 direct un-cancelled character/coefficient comparisons over finite fields (including nonprimitive foreign deletion coordinates and repeated foreign prime powers), 525 Ramanujan intervals, 6,576 first-digit and 216 higher-digit exact binomial margin profiles. These diagnostics are not premises of the unbounded proof. [Lean 4.36.0-rc2](../sims/CyclicRamanujan30.lean) kernel-checks 16 named arithmetic declarations (one axiom-free; the others standard axioms only, no sorry or native_decide), including product factors, the root-free threshold margins, the centered triangle exception and terminal minimal-exponent gap. The cyclic character/cyclotomic argument and the binomial inequalities are ordinary mathematics, not claimed end-to-end formalized.

This gives a new high-size result plus all-size consequences conditional on the cited established author-level band. No independent review or external priority is claimed; no original count increment. Remaining genuinely distinct tasks include unbalanced cyclic prime powers, all nongenerating mixed directions, and least prime 3. The local contrast bounds can be used with actual Theta(H), not just its square-root majorant, for sharper sparse-foreign-order cases.
