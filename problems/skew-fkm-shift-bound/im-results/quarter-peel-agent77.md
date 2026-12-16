# Quarter-deficit peel: an unscaled integer shift theorem for one-sided overhangs (A77)

**Author-level partial theorem (2026-12-13).** Let a connected three-row skew diagram have lengths \(p=z+j,q=z+i+j,r=z+i+v\), outer width \(a=q+v\), top row contained in the middle row, and bottom overhang \(v\). Assume \(z\ge2\), \(i,j,v\ge1\), and set \(k=\min(j,v)\), \(b=\min(j,i+v)\). If

\[
 i\ge z+\lfloor k/4\rfloor,
\]

then the **original normalization** \(N!\Omega(t)\), \(N=p+q+r\), is a nonnegative integral sum of degree-\(N\) products with shifts in \([0,a-1]\). Rotation gives the opposite orientation. This extends [A130's one-factor peel](one-sided-peel-agent130.md), which required \(i\ge z+k\), to a genuinely unbounded portion of the residual. In particular \(z=2,\ j=v=4s,\ i=s+2\) for \(s\ge2\) is covered even as all deficits and the overhang grow; it is outside A130's region, A46's bounded-\(j\) and one-cell sectors, and is not an aligned pair or a fully overlapped middle row. The theorem is not a new original-question count; the repaired companion outside the union of established sectors remains open.

## 1. Endpoint identity and uniform positivity

We use the exact determinant reduction of [A46](bounded-one-side-agent46.md), independently recording the algebra needed here. Let \(A=a-1\), \(y=z+i\), \(d=k+b+3\), \(W(c,l)=\prod_{h=0}^{l-1}(t+c+h)\), \(T_l=W(0,l)\), \(H_l=T_l/t\), \(J_z=H_z/(t+1)\). The skew shape is \(\lambda=(a,a,r),\mu=(a-p,v,0)\). Expand the six terms of the Kreweras determinant for weak order polynomials. Put

    D=N!/(p!q!r!), B1=D*p/(q+1),
    B2=N!/(p!(a+1)!(y-1)!), C=B2*p/(a+2),
    B3=N!/((a+2)!q!(z-2)!), E=N!/((q+1)!(a+1)!(z-2)!).

The coefficients are integers. The common permitted word is \(G=T_q H_y J_z W(q,v-k)W(r,j-b)\); the remaining integer polynomial is

    F=(t+1) W(z,b)[t W(y,k)((D-B1)t+B1)
                    -W(a-k,k)(t-1)((B2-C)t+2C)]
      +t W(y,k)W(a-b,b)(t-1)[(E-B3)t+2B3-E].

All shifts of \(G\) are at most \(A\). For the homogeneous degree-\(d\) lift of \(F\), write \(F=\sum_{m=0}^d f_m t^{d-m}(t+As)^m\). As in A130, let \(L(c,l)=\prod_{h=0}^{l-1}(Z+(A-c-h)/(c+h))\), and abbreviate \(V=L(y,k),Q=L(a-k,k),L=L(z,b),U=L(a-b,b)\). With rising factorial \((c)_l\), direct evaluation at \((t,s)=(A,Z-1)\) and cancellation of the factorial ratios give

\[
 f_m=\frac{D(y)_k(z)_b}{(q+1)\mathop{\rm den} A^d}[Z^m]W_*,\qquad
 W_*=\mathop{\rm den}VL P+n_1 QL S+n_2 VU R,
\]

where

    den=a(a+1)(a+2), n1=q*r*(q+1), n2=p*r*(z-1),
    P=(A+Z-1)*A*((i+1)*A+p*(Z-1)),
    S=-(A+Z-1)*(A+1-Z)*((i+v+2)*A+2*p*(Z-1)),
    R=A*(A+1-Z)*((v+1)*A+(q-v)*(Z-1)).

In particular \((B_2/D)(q+1)(a-k)_k/((a+2)(y)_k)=n_1/\mathrm{den}\) and \((B_3/D)(a-b)_b/(z)_b=n_2/\mathrm{den}\). The four monic products have nonnegative coefficients. For a polynomial \(T\) let \(T_-\) retain only its nonpositive coefficients. Then \(U\le L\) coefficientwise, \(Q=ZQ'\), \(V=(Z+(A-y)/y)V'\), and \(Q'\le V'\) coefficientwise: match the remaining factors in order, using \(a-k\ge y+k\ge y+1\) and the decreasing function \((A-c)/c\). Thus

\[
 W_*\ge (LV'/y) B+2pn_1 QL Z^3,\qquad
 B=(A-y+yZ)(\mathrm{den}P+n_2 R_-)+yn_1 Z S_- . \tag{1}
\]

Here \(S_0,S_1<0,S_3=2p>0,R_0>0\); all possibly positive remaining coefficients are discarded, and the negative coefficients reverse the indicated comparisons. This is the earlier one-factor peel, not an assumption of positivity of the original determinant terms.

**New sign certificate.** Every coefficient \(B_0,\ldots,B_3\) exceeds \(A^4\) on the quarter-deficit region. For exact reproducibility, set

    P0=(A-1)*A*((i+1)*A-p),
    P1=A*((i+1)*A+p*(A-2)), P2=A*p,
    S0=-(A*A-1)*((i+v+2)*A-2*p),
    S1=-2*(A*A*p+(i+v+2)*A-3*p), S2=(i+v+2)*A-6*p,
    R1=A*((A+2)*(q-v)-(v+1)*A), R2=-A*(q-v).

For each choice \(e_1,e_2,e_3\in\{0,1\}\), put \(C_0=\mathrm{den}P_0\), \(C_1=\mathrm{den}P_1+e_1n_2R_1\), \(C_2=\mathrm{den}P_2+e_2n_2R_2\). The four coefficients are

    (A-y)*C0,
    y*(C0+n1*S0)+(A-y)*C1,
    y*(C1+n1*S1)+(A-y)*C2,
    y*(C2+e3*n1*S2).

Subtract \(A^4\) and test the 1,2,4,4 distinct sign choices, respectively. We may assume \(j\ge8,v\ge2\), since the complementary cases were proved by A46. For \(j\le v\) substitute, for \(r_0=0,1,2,3\),

    z=Z0+2, j=4J+8+r0, i=z+J+2+X, v=j+V0.

For \(v\le j\), take \(c_0=2+(r_0-2 mod 4)\), so \(c_0\) is the smallest integer >=2 of residue \(r_0\), and substitute

    z=Z0+2, v=4V0+c0, j=v+J, i=z+V0+floor(c0/4)+X.

All four indeterminates are arbitrary nonnegative integers. The 88 resulting ordinary integer polynomials have strictly positive constants and all 28,584 nonzero coefficients positive; the minimum constant is 75,551. [QuarterPeel77.py](../sims/QuarterPeel77.py) expands these explicit polynomials using exact sparse integer arithmetic. This proves an infinite sign theorem, not a bounded parameter scan. In the second group it even permits \(j<8\). No formalization of this symbolic sign calculation is claimed.

## 2. Mass and exact unscaled integer lifting

Write

    mV=prod_(1<=h<k) min(A-y-h,y+h),
    mL=prod_(0<=h<b) min(A-z-h,z+h),
    M=D*mV*mL/A^(k+b).

Every coefficient of the scaled product \((y)_k(z)_b LV'/y\) is at least \(m_Vm_L\): after clearing the leading denominators each linear factor has both coefficients at least its indicated minimum, and every degree has at least one product. The first term of (1) has degree \(k+b+2=d-1\). Its coefficients are all strictly positive and the coefficient bound yields

\[
 f_m\ge M A/((q+1)\mathrm{den})\ (m<d),\qquad
 f_d\ge M\,2p q r y/(\mathrm{den}A^3). \tag{2}
\]

For the top degree use the monic last term of (1) and \((y)_k(z)_b\ge y m_Vm_L\). Note the factor **y, not k**: the extended region need not have \(y\ge k\). Also \(d\le a\) because \(k\le v,b\le j,z+i\ge3\). Hence \(M\ge(a+2)^6\) suffices for \(f_m\ge d(A-1)\) for \(m<d\), \(f_d\ge1\), by (2).

The integer conductor, proved in A46's [contained-outer-rows theorem](contained-outer-rows-agent46.md), is recalled here. Expand the homogeneous integer polynomial in the signed integral basis \(t^{d-b'}(t+s)^{b'}\). Descend in the number \(b'\) of factors \(t+s\), dividing each signed coefficient by \(A\) with Euclidean residues \(0,\ldots,A-1\). Replace multiples of \(A\) using \(A(t+s)=(A-1)t+(t+As)\). At a given level the nonnegative retained residues contribute at most \(A-1\) to any endpoint coordinate: the weights are distinct binomial probabilities, whose sum is at most 1. In the all-\((t+As)\) coordinate the total cost is at most \((A-1)\sum_{b'=1}^d A^{-b'}<1\). Under the displayed bounds the remaining integral endpoint coefficients are nonnegative. Thus \(F\), and hence \(GF=N!\Omega\), has a nonnegative integer shift expansion without scaling.

## 3. Uniform exponential mass for q>=560

The new region gives \(y\ge 2z+\lfloor k/4\rfloor\), \(k\le b\), \(q\ge k+2z+\lfloor k/4\rfloor>5k/4\), and \(b\le j\le q-2z-\lfloor k/4\rfloor\). For \(1\le h<k\), \(A-y-h=j+v-1-h\ge k\), so its minimum with \(y+h\) is at least \(\min(y+h,k)\). Put \(u=\lfloor k/8\rfloor\). On the consecutive index blocks \([1,u],(u,2u],(2u,4u],(4u,6u]\) this last minimum is respectively at least \(3h,2h,3h/2,4h/3\); afterwards it is at least \(h\). This follows from \(y\ge2u\) and \(k\ge8u\). Thus \(m_V\ge(k-1)!24^u\). Similarly \(A-z-h=i+j+v-1-h\ge b\) because \(i+j+v\ge2b\), and \(z\ge2\) gives \(m_L\ge b!b\ge b!k\).

Since \(p+r=a+z\), \(\min(p,r)=z+b\), \(\max(p,r)=a-b\),

\[
 D=\binom{q+a+z}{q}\binom{a+z}{z+b}.
\]

In the first binomial's product over \(1\le h\le q\), the first \(k\) ratios are at least \(A/h\); the next \(q-k-6\) ratios are at least \(2+k/q\) (use \(a\ge q+k\)); the final six are at least \(a/q\). There is room for the six reserved factors when \(q\ge560\). In the second binomial, the first \(b\) ratios, after dividing by \(A/h\), are at least \(1/2\), and at least \(\lfloor b/2\rfloor\) are at least \(3/4\), because \(a-b\ge a/2\), \(h>b/2\) implies \(a-b+h\ge3a/4\), and \(A<a\). The last \(z\) ratios are at least 2 since \(a-b\ge z+b\). Multiplying these estimates with the two mass bounds gives

\[
 M\ge(a/q)^6 (2+k/q)^{q-k-6}24^u\,2^{z-b}(3/2)^{\lfloor b/2\rfloor}. \tag{3}
\]

For \(x\in[0,1]\), \(\log_2(1+x/2)\ge x/2\) by concavity and \(3/2>\sqrt2\). Also \(24^2>2^9\). The base-2 logarithm of the factor after \((a/q)^6\) in (3) is therefore at least

\[
 (q-k-6)(1+k/(2q))+(9/2)\lfloor k/8\rfloor+z-b+\tfrac12\lfloor b/2\rfloor.
\]

Using the floor remainders at most 7,1,3 respectively in \(k/8,b/2,k/4\), together with \(b\le q-2z-k/4+3/4\), this is at least

\[
 (q-k)(1/4+k/(2q))+(5/2)z-43/4-3k/q\ \ge\ q/8-9.
\]

Indeed \(0\le k/q<4/5\), and the concave quadratic \((1-x)(1/4+x/2)\) on that interval has minimum \(13/100>1/8\); \(z\ge2\) bounds the remaining constant below by \(-9\). The integer inequalities \(2^{\lfloor q/8\rfloor-9}\ge64q^6\) at \(q=560,\ldots,567\), and \(568^6<2\cdot560^6\), prove the same bound for every \(q\ge560\) by increments of eight, since \((1+8/q)^6\) decreases. Consequently \(M\ge64a^6\ge(a+2)^6\) for \(a\ge2\), completing the large-size conductor.

## 4. Medium sizes, all overhangs, q=59..559

The exact finite check can be over pairs \((q,k)\) rather than over diagrams or overhangs. In addition to the above bounds,

    k <= min(q-6,floor((4q-13)/5)),
    b <= bmax=min(q-4-floor(k/4),floor((q-2+k)/2)).

The second bound uses \(b\le j,b\le i+k\); the latter is automatic for \(v\ge j\) and equality of \(v=k\) otherwise. Put \(a_0=q+k,A_0=a_0-1\), and \(V_0=\prod_{h=1}^{k-1}\min(4+\lfloor k/4\rfloor+h,k)\le m_V\). Strengthen the middle ratios of the first binomial to \((q+k+h)/h\). Their product is \(B/C\) with \(B=\binom{2q+k-6}{q-6}\), \(C=\binom{q+2k}{k}\). For the second binomial use

\[
 \prod_{h=1}^b (a-b+h)/A\ \ge\ \prod_{s=1}^{b_{\max}-2}(1-s/A_0)=T/A_0^{b_{\max}-2},
\]

where \(T=\prod_{h=1}^{b_{\max}-2}(a_0-b_{\max}+h)\). The final two factors in the original product are >=1; each remaining factor increases with \(a\), and adding positive factors <=1 as \(b\) grows decreases the lower product. The last \(z\) ratios are again at least 2. With \(m_L\ge k b!\), it suffices to check

    4*B*V0*T >= 64*q^6*C*(k-1)!*A0^(bmax-2).

The checker verifies all 121,843 integer pairs in these ranges (omit bmax<k), so (2) holds throughout this entire medium-size region, even for arbitrarily large \(v\).

## 5. Small sizes including infinite overhang tails

For \(q<59,j\ge8,v\ge2\), use the exact product minima in (2). The checker exhausts every finite \(2\le v<j+16\) with the quarter condition, checking the two sufficient inequalities

    D*mV*mL >= d*(A-1)*(q+1)*den*A^(k+b-1),
    D*mV*mL*2*p*q*r*y >= den*A^(k+b+3).

All 242,856 cases pass. It also checks 6,909 starts \(v=j+16\) with stronger bounds

    L0 >= d*(q+1)*den0*A0^(2j),
    L0*p*q*y >= den0*A0^(2j+2),

where now \(A_0\), den0 and \(L_0=D m_Vm_L\) are evaluated at the tail start. These imply the two bounds for every larger \(v\). To see this, \(k=b=j\), \(p,q,y,z\) are fixed, \(m_V,m_L\) are nondecreasing in \(a\), and \(D/A^{2j+5}\) is nondecreasing for \(a\ge q+j+16\). The last assertion follows by logarithmic differentiation of the first binomial over \(h=1,\ldots,q\), and the second over \(c=1-j,\ldots,z\) (using \(\binom{a+z}{p}\)). Jensen's inequality for the reciprocal on the positive reals gives

\[
 A\,\partial_a\log D\ge \frac{2Aq}{2a+2z+q+1}+\frac{2Ap}{2a+z+1-j}\ge2j+5.
\]

Clear the positive denominators and put \(j=4J+8+r_0,z=Z_0+2,i=z+J+2+X,a=q+j+16+V_0\) for the four residues. The resulting four integer polynomials have all 136 nonzero coefficients strictly positive (minimum constant 2180), checked exactly. Hence the derivative inequality holds for the whole unbounded tail. Divide the two desired conductor inequalities by \(A^{2j+5}\) and bound their right sides respectively by \(d(q+1)\mathrm{den}/A^5\) and \(\mathrm{den}/(p q y A^3)\), using \(r=a-j\ge A/2\). Both bounds are decreasing in \(A\), since \(\mathrm{den}/A^3=(1+1/A)(1+2/A)(1+3/A)\). The stronger initial inequalities thus prove the complete tail. This covers all small sizes, not just finite samples.

## Reproduction and remaining work

Run python3 sims/QuarterPeel77.py from the problem directory with SymPy. Local exact output:

    signs: 88 polynomials 28584 positive coefficients; min constant 75551
    tail monotonicity: 136 positive coefficients; min constant 2180
    middle: 121843 size pairs
    small: 242856 finite cases; 6909 infinite tails
    PASS: all one-sided regions i>=z+floor(min(j,v)/4)

The endpoint identity and the unscaled conductor are inherited from A46/A130; the quarter-region sign certificate and the sharper all-size mass/conductor estimates are new here. The proof uses exact sparse polynomial and integer checks with explicit finite bounds, not a proof of the whole repaired conjecture. Independent review and scoped external priority remain pending. The outstanding one-sided portion with \(z\ge2,j\ge8,v\ge2\) is now \(i<z+\lfloor k/4\rfloor\) outside other established sectors; both-positive overhangs remain a separate frontier.
