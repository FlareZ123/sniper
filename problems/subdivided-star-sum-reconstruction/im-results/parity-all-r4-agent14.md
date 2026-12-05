# The entire r=4 minus-divisor line: second-moment reconstruction for t>=4

Agent14, 2026-12-05; companion to the [first minus-line theorem](parity-first-minus-line-agent14.md). Author-level, independent review pending; no additional original count.

**Theorem.** Let m>=2, K=4m-1, k=K-1, l=tK+3, with t even >=4 and gcd(k,l)=1. Every labeling of S_(1,k,l) over any finite alphabet is reconstructible from the first two marginal moments at all subtree orders. Together with the preceding t=2 parity theorem and A34's shared-gcd construction, this settles the whole r=4 minus-divisor regime for full spectra. For t=2, even m needs only two moments, and odd m needs additionally the size-13 parity query; for t>=4 the two moments always suffice under coprimality.

## 1. Kernel and notation

As in the preceding theorem, reduce to binary indicators. The unique nonzero ternary first-moment difference, normalized at the short leaf, has center difference zero, short leaf +1, medium word (1,-1,0,0)^(m-1)(1,-1), long word [(-1,0,1)(-1,0,0,1)^(m-1)]^t(-1,0,0). This follows from the same first-moment cyclic coefficient recurrence: q_0=1,q_1=-1,q_(4j-1)=1,q_(4j)=-1 for 1<=j<m, zero otherwise; c_i=q_(i mod K)-[i=l]. Here h=gcd(K,L)=1 automatically, since L=tK+4; g=gcd(k,l)=1 by hypothesis. All remaining signs w=u+v-1 at zero-difference positions must belong to {+1,-1}; at other vertices w=0. Set F_s=sum_(connected J of order s) d(J)w(J), G_s=F_s-F_(s-4), with F_s=0 out of range. First/second-moment collision implies all G_s=0.

Let O be the center sign; e_j,f_j at medium positions 4j-1,4j (1<=j<m); f_0=O is notation. For long block p=0,...,t-1 let X_p be at position pK+2, and A_(p,j),B_(p,j) at pK+4j+1,pK+4j+2 (1<=j<m). At positions tK+2,tK+3 let T0,U0 be the terminal signs. Write S_(p,j)=A_(p,j)+B_(p,j), E_j=e_j+f_j.

The following seven row families are exact for all m>=2,t>=2 and 1<=j<m. In rows marked mid, 1<=a<t. The last row is used only for t>=4.

    order s          coefficient expression G_s
    4j+1             f_(j-1) - sum_(p=0)^(t-1) A_(p,j)
                                  + sum_(p=0)^(t-2) B_(p,m-j)
    4j+4             E_j - S_(0,j)
    aK+4j+4          E_j + S_(a-1,j) - S_(a,j)
    aK+4j+3          e_j + 2A_(a-1,j) + B_(a-1,j)
                                  - S_(a,j) - S_(t-1-a,m-j)
    tK+4j+2          -f_(j-1) + A_(t-1,j)
    tK+4j+3          -f_(j-1) + 2A_(t-1,j) + B_(t-1,j)
    (t-2)K+4j+2      A_(0,m-j) - B_(1,m-j) + A_(t-3,j)
                                  - S_(t-2,j) - B_(t-1,j)

The next section certifies these exact identities without a bounded-order assumption.

## 2. Symbolic columns and two-level gap compression

Write Q=z^K, M=Qz, I=z^(4i) for column index i, T=Q^t, B=Q^p for block index p, L0=Tz^4, J=1+z+z^2+z^3. These are formal monomials, and star inverts each. Put
    s=1-Q, v=1-L0, d=z(1-M),
    Z0=1-z^4+z^3(1-M/z^4),
    Z=(1-T)Z0+(1-Q)T(1-z^4), ZI=z^3(I-M/z^4).
Medium prefix total count is s/(1-z); medium difference prefix polynomial d/(1-z^4). Long prefix total is v/(1-z); long difference prefix polynomial is Z/[(1-Q)(1-z^4)] - v/(1-z). Indeed the zero prefix positions on each full long block are pK and pK+4j+3 for j=0,...,m-2; there is one last zero at tK. This gives Z by geometric summation. The signs in the final partial block correspond to prefix differences both -1, so the zero-prefix tail numerator there is zero.

For a fixed common sign column, multiply its F(z)=sum_s F_s z^s generating function by (1-z)(1-z^4)(1-Q), obtaining H. The following formulas are derived by the interval and centered-prefix rules from the preceding proof (included here so the certificate is independently checkable):
    C(s0,v0,d0,Z0')=z[(1+z)((1-Q)d0 v0+s0 Z0')-(1-Q)J s0 v0].
The center H=C(s,v,d,Z). For medium positions P=I/z or I set st=P-Q, dt=z(I-M); then
    H=C(st,v,dt,Z)+(1-Q)[-z dt(s-st)*+z^4 st(d-dt)*].
For a long position P let vt=P-L0 and let Zt be the cleared zero-prefix tail numerator. Then
    H=C(s,vt,d,Zt)-z Zt(v-vt)*-Q z^4 vt(Z-Zt)*.
The last negative sign and Q factor follow because (1-Q)*=-(1-Q)/Q. For a common sign A_(p,i) or B_(p,i), P=BIz or BIz^2 and
    Zt=(1-Q)B ZI+(BQ-T)Z0+(1-Q)T(1-z^4).
For X_p take P=Bz^2 and substitute I=1 into that Zt; for T0,U0 take P=Tz^2,Tz^3 respectively and Zt=0. These formulas follow by summing prefix differences at indices on or after the vertex; the center-containing terms are given by the two short-leaf choices, and an arm interval's contribution is right-prefix difference minus left-prefix difference with the left index strictly before the chosen vertex.

Expanding these eight fixed Laurent columns in z,Q,I,T,B produces monomials c0 z^x Q^q I^h T^alpha B^beta. Their exact support satisfies 1<=x<=8, 0<=q<=2, |h|<=1, and (alpha,beta) belongs to {(0,0),(1,0),(0,1),(1,-1)}. Since G=H/[(1-z)(1-Q)], the contribution of one such monomial to G_(aK+4j+c) is exactly
    c0 max(0, a-alpha*t-beta*p+1-q+delta),
    delta=floor((4j+c-x-4hi)/K).
Here c in {1,2,3,4}, 1<=j<m, 0<=i<m, K=4m-1, so -2<=delta<=1 by the support bounds. This integer hinge formula handles all boundary positions, including j=m-1.

**Inner compression.** All delta values are determined by the comparisons
    j-hi-Dm >= ceil((x-c-D)/4), D in {-1,0,1},
and the latter thresholds have absolute value <=3 (the delta lower bound is automatic). Sort the distinct points 0,i,j,m-i,m-j,m and truncate gaps above 4 to 4, preserving reflection. Any j-hi-Dm can be written as integer multiple of m plus a difference of two of those points; if the multiple is nonzero, its sign and absolute value are a signed sum of nonnegative gaps. Comparisons with thresholds of magnitude at most 3 are therefore unchanged. The local RHS flags i=j,i=m-j,i=j-1,j=1 are also preserved. The compressed m lies between 2 and 20 (at most five positive gaps). Thus all possible delta vectors and local flags are represented by 2<=m<=20. The checker groups identical hinge functions and local flags, without losing any case.

**Outer compression.** For each represented inner signature, the G coefficient is a sum of hinges in differences a-0,a-t,a-p,a-(t-p), with additive integer shifts 1-q+delta in [-3,2]. The RHS for each displayed row uses only comparisons and equalities among 0,a,p,t-a,t-p,t with shifts of magnitude <=3 (and the local flags). Sort these points, keeping their reflection pairing, and truncate gaps above 4 to 4. Every relevant comparison is preserved. On the cell obtained by independently extending the saturated gaps, with reflection-paired gaps extended together, every hinge and hence the difference of the two proposed coefficients is affine in the gap lengths: each hinge's sign is fixed throughout that cell, and every RHS indicator is constant. To verify zero on the entire unbounded cell, it suffices to check the capped tuple and one unit extension for each saturated independent gap group. These tuples have t<=22, since the base has at most five gaps of size 4 and a single reflection group contains at most two gaps. Domain conditions (a=0, 1<=a<t, a=t, a=t-2 with t>=4; 0<=p<t or p=0 for non-block columns) remain true, since exact differences of size <=3 and all order/equality relations are preserved. In particular a tuple with t>=4 cannot compress below 4. No parity restriction on t is imposed in the certificate; both even and odd t are checked, so extending reflection groups does not impose a parity issue.

It is consequently sufficient to compare all inner signatures and 2<=t<=25 with the indicated outer domains. This is a finite identity certificate, not a census extrapolation. The support bounds above are directly checked by the displayed formulas (or inspecting the sparse monomial expansion). The [standalone exact checker](../sims/parity_all_r4_agent14.py) (blob `9bbf66b8096ff858b69ca7d13e60702e1b2f080b`) uses only Python integer arithmetic and sparse Laurent multiplication. It passes 282,998 grouped comparisons, broken down by row family in order 7,752; 7,752; 122,200; 122,200; 7,752; 7,752; 7,590. In development the underlying coefficients were also compared independently against literal connected-subtree enumeration for (m,t)=(2,2),(4,4),(3,6); no bounded graph-order claim is required for the theorem.

## 3. Contradiction from the rows

Suppose G=0. The two high rows give A_(t-1,j)=f_(j-1), B_(t-1,j)=-f_(j-1), so S_(t-1,j)=0. The low4 and mid4 rows give S_(0,j)=E_j and S_(a,j)=S_(a-1,j)+E_j. Hence t E_j=0, so E_j=0 and every S_(a,j)=0. Thus e_j=-f_j. All mid3 rows now reduce to e_j+A_(a-1,j)=0, showing
    A_(p,j)=f_j, B_(p,j)=-f_j for 0<=p<t-1.
The low1 row becomes -(t-1)(f_j+f_(m-j))=0, hence f_(m-j)=-f_j. Finally, for t>=4, the late2 row becomes
    2f_(m-j)+f_j+f_(j-1)=f_(j-1)-f_j=0.
Every f_j (including f_0) is therefore the same sign, contradicting f_(m-j)=-f_j for any 1<=j<m. This proves second-moment reconstruction for each binary indicator, and thus for every alphabet. The proof does not use any third moment or extra parity query for t>=4.

**Remaining frontier.** The r=4 minus-divisor case is now exhausted, including t=2 via the earlier proof. The remaining distinct-arm cases are coprime minus-divisors r>=6 even dividing k+2. No new original-problem count. Further generalization may require allowing variable residue position within each long block, or a more direct low/high moment elimination.
