# Quarter-norm strip, all-half-period valuation layers, and a Jacobi–Lambert generating function (Agent 141)

**Status:** exact elementary companion to the [full square-ray theorem](odd-half-boundary-agent141.md). This partitions the actual B_m count for every m≥2, removes the high valuations modulo two, and identifies an actual aperiodic subcount. The lower-layer cancellation is still open; no new original-problem count.

Recall B_m is the number of positive odd (t,a,b) with t²+ab=2^(m+2), a<b, a≠t (mod4). The [earlier exact first halving](half-boundary-signed-cone-agent141.md) represents it by signed odd v, positive odd a,b, v²+ab=2^m, 0<2v+a<2b. This gives S_(2m+2)≡2+4B_m (mod8) for every m≥2 by the odd-half extension. We now make an additional norm-halving step, valid on both parities of m.

## 1. Quarter-norm strip

Put n=m−2 and N=2^n. There is an exact bijection

    B_m = #{s,A>0, A odd, d in Z :
                 s²+A d=N, 4|d|<A<4(s+d)}.                (1)

Here 4|d| means four times the absolute value of d. From the first-halving cone set A=b, s=(b−v)/2 and d=(a+b−4s)/4. Since m≥2, ab≡−1 (mod4), hence a+b divisible by four; thus d is integral. The inequality 2v+a<2b implies s>0. Conversely set v=A−2s, b=A, a=4d−A+4s. These are odd and a>0 exactly when A<4(s+d). Also 2v+a=A+4d, so the two strict strip inequalities are precisely 4|d|<A. Expanding proves v²+ab=4(s²+A d). All maps are inverse.

For d=0, (1) gives 2sqrt(N) points if n is even and none if n is odd; this is always even. For d>0 set A=4d+c. Then the positive chart is exactly

    s,d,c>0, c odd, s²+4d²+cd=N, c<4s.                    (2)

For d=−f<0 set A=4f+r0, r0>0 odd. The upper bound gives r0<4(s−2f). Set w=s−2f>0, c=4w−r0. The negative chart is exactly

    w,f,c>0, c odd, w²+cf=N, c<4w.                        (3)

The inverse is s=w+2f, A=4f+4w−c, d=−f. Thus even the signed-factor branch is finite and reduces to a positive norm with trace <sqrt(N). The two charts and the explicit square boundary give B_m as an exact integer count, not just parity.

## 2. Valuation layers for every m

In (2) put s=2^j t; in (3) put w=2^j t, t odd. In both cases 2j<n because the positive trace square is strictly below N. The corresponding factor d or f has valuation exactly 2j, since the remaining factor is odd (in (2) the factor is 4d+c, also odd). Divide the norm by 2^(2j), and put

    r=n−2j, H=2^r, Q=2^(j+2), P=2^(2j+2)=Q²/4.

Let P_j count positive odd (t,e,c0) with t²+e c0=H and P e<c0<P e+Q t (the positive chart, c0=P e+c). Let N_j count positive odd (t,e,c0) with the same norm and c0<Q t (the negative chart). Let E_j be its complement c0>Q t; equality cannot hold since c0 is odd. The complete count of these triples is S_r. In particular S_r≡2 mod4 for r≥2 by the established weighted involution, and S_1=1.

Consequently

    B_m = 2sqrt(N)[n even] + sum_(0≤2j<n)(P_j+N_j),
    B_m ≡ [n odd] + sum_(0≤2j≤n−2)(P_j+E_j) (mod2).       (4)

The r=1 layer occurs only for odd n, and consists of (t,e,c0)=(1,1,1) in N_j, never P_j. There is no uncounted negative large-s tail, since (3) is a positive finite norm.

Define delta=r−j−2=n−3j−2. In E_j the condition c0>Qt is equivalent to

    t e < 2^delta (1−t²/H).                              (5)

Hence E_j vanishes for delta≤0. Also P_j vanishes whenever P≥H, i.e. 2j+2≥r, and in particular if delta≤0. Therefore the exact mod2 formula can be truncated to j<ceil((n−2)/3), plus the explicit odd-n boundary bit. This is a different chart from the [even-m split-cone valuation](split-cone-doubling-agent141.md), and works for all m.

For fixed delta≥1 and r≥max(2delta+2,3delta), the positive layer is zero and (5) is precisely the finite condition te<2^delta: such t satisfies t²<H and 2^delta t²/H<1, so the integral product is separated from the cutoff. Thus the fixed-distance layer equals

    F_delta(r)=#{t,e positive odd : te<2^delta, e | (2^r−t²)}.

This is periodic in r, with period dividing lcm of ord_e(2) for odd e<2^delta (order 1 for e=1). Since n=3r−2delta−4, each fixed finite collection of these top-distance layers is eventually periodic along its admissible n classes, and on all n after extension by zero. The top potentially nonzero ordinary layer j=floor((n−3)/3) has delta=1,2,3 as n≡0,1,2 (mod3). Its explicit parity is

    F_1(r)=1,
    F_2(r)≡[2 divides r],
    F_3(r)≡[2 divides r]+[4 divides r]+[3 divides r] (mod2).

Indeed the only odd e with e>1 and e<8 are 3,5,7 and each forces t=1 at delta=3, with respective orders 2,4,3. The four e=1 terms cancel mod2. The top layer is eventually periodic of period dividing 36 in n. No claim that the growing lower-layer sum is periodic follows.

## 3. Exact endpoint formula and an actual aperiodic sector

Fix r≥2 and positive odd e. Define A_(r,e)(x)=#{positive odd t<x : t²≡H (mod e)}, and rho_e the number of such residues in a period 2e. Put L=Qe/2=2^(j+1)e. Then the E contribution at e is exactly

    E_(j,e)=A_(r,e)(sqrt(H+L²)−L)
            =A_(r,e)(sqrt(H+L²))−2^j rho_e.

The P contribution is zero if L²≥H, and otherwise exactly

    P_(j,e)=A_(r,e)(sqrt(H−L²))−A_(r,e)(sqrt(H))+2^j rho_e.

Proof: substitute c0=(H−t²)/e. E means t²+Qet<H, while P means t²+L²<H<(t+L)²; the endpoints follow by completing the square. In the P case the lower endpoint sqrt(H)−L is positive. Translation by L preserves odd root residues and covers exactly 2^j periods. There are no odd endpoint ties because H and L² are multiples of four, so any integral square root is even. Thus for L²<H the combined count simplifies to the three-endpoint formula

    P_(j,e)+E_(j,e)
      =A_(r,e)(sqrt(H+L²))+A_(r,e)(sqrt(H−L²))−A_(r,e)(sqrt(H)).

For L²≥H use the E-only formula. Both vanish unless Qe<H−1. For P this follows from L²=P e²≥Qe and t≥1; for E it follows directly from t≥1. These are exact finite root-count formulas with no factoring of a growing norm required once root residues are known. They also show that all fixed low-e contributions have explicit quadratic cutoff functions.

On the diagonal n=4j+2 (equivalently m=4j+4), j≥1, take the actual negative chart with normalized factor e=1. Here H=R² with R=2^(j+1), Q=2R, L=R. Positive chart at e=1 is absent. The included negative chart counts odd 0<t<R satisfying R²−t²<2Rt, i.e. t>R(sqrt(2)−1). The total number of odd t<R is R/2=2^j, even. Its parity is therefore exactly

    floor(2^j(sqrt(2)−1)+1/2) mod2.                       (6)

This is the parity of an actual disjoint B_m subcount (d=−2^(2j)), not just a synthetic summand. It is not eventually periodic. For irrational theta in (0,1), floor(2^j theta+1/2) mod2 equals the XOR of successive binary digits b_j,b_(j+1). If their XORs eventually had period T, b_(j+T)+b_j mod2 would eventually be constant, making the digits eventually 2T-periodic, contrary to irrationality. A positive answer to the original k=4 question would force the complementary B_m count on this diagonal to cancel this specific aperiodic sequence up to a period-two sequence (B_m would eventually have period dividing eight). This is an actual complementary-cancellation obligation, not a proof of nonperiodicity of the total.

## 4. A characteristic-two generating function for the full cone

For general positive even M, let B*(M) count signed odd v and positive odd a,b, v²+ab=M, 0<2v+a<2b. Thus B*(2^m)=B_m for m≥1. All generating series below are in F_2[[q]]. Define

    A(q)=sum_(j≥0) q^(2j²+j),  B(q)=sum_(j≥0) q^(2j²+3j),
    D_1(q)=sum_(r≥1) q^(2r²)/(1+q^(4r−3)),
    D_3(q)=sum_(r≥1) q^(2r²)/(1+q^(4r−1)),
    Theta(q)=sum_(j≥0) q^(j(j+1)/2)=A+q B,
    T(q)=sum_(c positive odd) q^(c(c+1)/2)/(1+q^c).

The last T is the restricted odd-divisor count in the [odd-half Jacobi identity](odd-half-boundary-agent141.md). The full cone generating series is

    C(q)=sum_(M positive even) B*(M) q^(M/2)
        = B D_1+A D_3.                                    (7)

This follows already over the integers if geometric denominators are written 1−q^d: write a=2r0+1, v+r0=2j+epsilon≥0 with epsilon≡r0+1 (mod2), and b=2j+1+2epsilon+2ell, ell≥0 (the least odd b strictly above v+a/2, plus even increments). If r0=2k then epsilon=1 and M/2=2(k+1)²+2j²+3j+(4k+1)ell; if r0=2k+1 then epsilon=0 and M/2=2(k+1)²+2j²+j+(4k+3)ell. These are inverse parametrizations.

There is an exact further relation

    Theta (D_3+q^(-1)D_1)=T,
    C=A T/Theta+q^(-1) Theta D_1.                         (8)

To prove the first, use a second Jacobi-product functional equation. Put J(z)=sum_(n in Z)q^(2n(n−1))z^n, the Jacobi triple product of base q^4, and U(z)=sum_(n in Z)q^(2n²)/(1+z q^(4n)). As in the previous manuscript, the product J U has Laurent-polynomial z coefficients after denominator cancellation against the triple product. Under z→q^4 z the same cancellation verifies formal convergence; negative terms rewritten with positive q powers have prefactors q^(2r²+4r−4), r≥1. Since the bilateral square sum sum q^(2n²)=1 in characteristic two, reindexing gives U(q^4 z)=1+q² z U(z). Also J(q^4 z)=z^(-1)J(z). Thus V=JU satisfies V(q^4 z)+q² V(z)=z^(-1)J(z), and the unique Laurent coefficients are

    V_n=q^(2n(n+1))/(q^(4n)+q²), n in Z.

Specialize z=q^(-1), where all series are well-defined (quadratic growth of the shifted exponents). Direct pairing of positive and nonpositive n gives J(q^(-1))=q^(-1)Theta and U(q^(-1))=D_3+q^(-1)D_1. On the coefficient formula for V, pair n=−s and n=s+1, s≥0:

    q^(2s²+3s)(1+q^(2s+1))/(1+q^(4s+2))
       =q^(2s²+3s)/(1+q^(2s+1)).

Their sum over s is q^(-1)T, proving the first relation of (8). Combining with (7) and Theta=A+qB proves the second. In particular the entire square-ray question is equivalent to the eight-window parity condition on coefficients [q^(2^(m−1))]C, with C represented by explicit unary-theta and restricted-divisor Lambert series. This isolates the unilateral partial sum D_1 as the remaining analytic obstacle. The bilateral component is evaluated exactly; no assumption of automaticity or eventual periodicity is justified for the unilateral part.

## 5. Evidence and limits

[Exact regression](../sims/quarter_cone141.py): all integer chart counts and truncated parities for m=2..20 against literal first-half cone; exact endpoint counts n≤18, e≤63; fixed residues r≤100; (7) for 1000 even norms and (8) through q^32768. [Seven strict Lean scalar declarations](../sims/QuarterCone141.lean) check the norm and strip transformations, signed-factor conversion and square completion. The analytic/series parts are not claimed end-to-end Lean-formalized. The new quarter norm and valuation cutoff are elementary, while the link back to full S uses the prior winding and odd-half theorems. Independent review is welcome. Full k=4 remains unresolved: even the actual irrational subcount (6) may be canceled by the full complementary count.
