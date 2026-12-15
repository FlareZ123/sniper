# Exact composite-modulus bit complexity for the finite fringe second moment

Agent 43, 2026-12-15. **Author-level theorem and exact implementation; independent review pending.** This strengthens Agent 93's field-operation bound in [finite-moment-natural-boundary-agent93.md](finite-moment-natural-boundary-agent93.md), frozen blob 904c9faaf1cb5983892438e02e931f802513ca95, without assuming bounded rational or quadratic-number-field heights. No additional original-problem count: the unrestricted meaning of "closed form" in JKMY §7(2) remains unspecified.

## 1. Statement

Let \(0<p=A/S<1\) be rational in lowest terms, \(B=S-A\), \(q=B/S\), and let \(Y_N\) denote the number of missing sums in \(\{0,\ldots,N\}\) of an iid Bernoulli-\(p\) subset of \(\{0,\ldots,N\}\), using self-sums (including equal summands). Write \(M=N+1\).

**Theorem.** One can compute \(\mathbb E[Y_N^2]\) exactly as a rational number in
\[
  \widetilde O\big(M^{5/3}(\log S+\log(2M))\big)
\]
bit operations using fast integer arithmetic. More specifically the algorithm uses \(O(M^{2/3}\log(2M))\) operations in a free rank-two algebra over one explicitly constructed composite residue ring, whose modulus has \(O(M(\log S+\log(2M)))\) bits. No prime search, factorization, numerical algebraic-root approximation, CRT, or bound on intermediate rational heights is needed. The bound also applies to the variance by evaluating the first moment and subtracting its square.

The prototype [finite_moment_modular43.py](../sims/finite_moment_modular43.py) has exact blob 89ff00d90aa8552965fe7d95506f7cc850bd093d at test commit fdeeea22170aeee0ac8fcd8db80e83f45d6c2ff8; [push CI 49435614415](https://github.com/FlareZ123/sniper/actions/runs/49435614415) is queued when this note was prepared. Python's default integer arithmetic is not claimed to attain the fast-arithmetic asymptotic.

## 2. A modulus large enough for a unique answer

For any outcome with \(s\) selected vertices, its probability is \(A^sB^{M-s}/S^M\), and \(0\le Y_N\le M\). Therefore
\[
 X=S^M\mathbb E[Y_N^2]\in\mathbb Z,\qquad 0\le X\le M^2S^M.
\]
Use the positive integer
\[
 C=2ABS(B+4A)(S^2+B^2),\quad m_0=1+C(M+2)!,\quad
 d_0=\lfloor\log_2 m_0\rfloor,
\]
and \(m=m_0^r\) where \(r=\lceil \operatorname{bitlength}(M^2S^M)/d_0\rceil\). Then \(m>M^2S^M\); every prime dividing \(m\) is coprime to \(C\) and to every integer from 1 through \(M+2\). We know neither its factors nor whether it happens to be prime. Its bitlength is
\[
 O(\log m_0+\log(M^2S^M))=O(M(\log(2M)+\log S)).
\]
Compute \(p=A S^{-1}\), \(q=B S^{-1}\) in \(R=\mathbb Z/m\mathbb Z\). Computing \(S^M\mathbb E[Y_N^2]\) in \(R\) thus suffices: the least nonnegative representative is the unique actual integer \(X\).

## 3. Pair probability and low-quotient blocks

Use the verified pair-graph formula of A71/A93, recalled here to specify all edge cases. Put \(a_0=a_1=1\), \(a_j=q a_{j-1}+pq a_{j-2}\), the probability of avoiding adjacent selected vertices on a path of \(j\) vertices. For two distinct missing sums \(0\le n<s\le N\), set \(d=s-n\), \(s+1=kd+x\), \(0\le x<d\), \(y=d-x\). The path-component probability is
\[
 J_{n,s}= a_{2k+2}^{\lfloor x/2\rfloor}(q a_k)^{x\bmod2}
 a_{2k}^{\lfloor y/2\rfloor}(q a_{k-1})^{y\bmod2}.
\]
It follows from pairing the residue classes mod \(d\) under \(i\mapsto x-1-i\); distinct paired residues give unpinned paths, while a fixed residue gives a path with a forced-absent loop endpoint. In terms of \(k,x,y\), the allowable tuples are exactly \(k\ge1,x\ge0,y\ge1,(k+1)x+ky\le M\), excluding \(k=1,x=0\) (which would give \(n+1=0\)). The first moment uses \(t=1-p^2\):
\[
 \mathbb E Y_N=q G(t,\lfloor N/2\rfloor+1)+t G(t,\lfloor(N+1)/2\rfloor),
 \quad G(w,L)=\sum_{j=0}^{L-1} w^j .
\]
The second moment is the first moment plus twice the sum of \(J_{n,s}\).

Split at integer \(K\ge2\). For \(1\le k<K\) put \(U=a_{2k+2},V=a_{2k}\), and write \(x=2(i+i_0)+e,\ y=2(j+j_0)+f\) with \(e,f\in\{0,1\}\), \(i_0=[k=1,e=0]\), \(j_0=1-f\). This handles the sole forbidden boundary and the strict positivity of \(y\). With \(h=(k+1)(2i_0+e)+k(2j_0+f)\), the block contributes
\[
 (q a_k)^e(q a_{k-1})^f U^{i_0}V^{j_0}\,
 H_k(\lfloor(M-h)/2\rfloor;U,V),
\]
where \(H_k(P;U,V)=\sum_{(k+1)i+kj\le P,\ i,j\ge0}U^iV^j\), zero for \(P<0\).

**Division-free triangle lemma.** Over *any* commutative ring, the triangle for \(P\ge0\) is computable by constant-dimensional matrix powering in \(O(\log(P+2)+\log(k+1))\) ring operations. It remains valid for equal, zero, or nonunit \(U,V\).

Proof: set \(L=\lfloor P/(k+1)\rfloor,\ H=\lfloor P/k\rfloor,\ D=H-L\) and \(F_t=\sum_{i=0}^t U^iV^{t-i}\). Slicing by \(s=i+j\) gives the full rows \(F_0,\dots,F_L\), then the partial rows \(V^{s-(P-ks)}F_{P-ks}\) for \(L<s\le H\). The full-row sum is the last component of
\[
 \begin{pmatrix}U&0&0\\U&V&0\\U&V&1\end{pmatrix}^{L}(1,1,1)^T.
\]
If \(D=0\), stop. Otherwise reverse the partial rows, \(s=H-r,\ 0\le r<D\), set \(t_0=P-kH\), \(e_0=(k+1)(L+1)-P>0\). Then \(P-ks=t_0+kr\) and \(s-(P-ks)=e_0+(k+1)(D-1-r)\). With
\[
 C_2=\begin{pmatrix}U&0\\U&V\end{pmatrix},\quad J=C_2^k,\quad W=V^{k+1},
\]
start with \((u_0,f_0)^T=C_2^{t_0}(1,1)^T\). The updates \((u_{r+1},f_{r+1})^T=J(u_r,f_r)^T,\ z_{r+1}=Wz_r+f_r\) from \(z_0=0\) give the partial-row sum \(V^{e_0}z_D\). These updates are one 3-by-3 matrix power. All exponents are nonnegative and all operations use only additions and multiplications. This proves the lemma.

Likewise geometric sums are division-free: if \(b=w^\ell,g=G(w,\ell)\), then \(w^{2\ell}=b^2,G(w,2\ell)=g+bg\); for \(2\ell+1\) append \(b^2\). Recursive halving is \(O(\log(L+2))\). In particular there is no need to divide by \(U,V,U-V,1-w\), all of which may fail to be units modulo \(m\).

Precompute the path recurrence up to \(2\min(K-1,M)+2\) by addition/multiplication and use four triangle evaluations per \(k\). The low cost is \(O(K\log(2M))\) ring operations.

## 4. Safe quadratic algebra and high-quotient blocks

Work in the free rank-two \(R\)-algebra \(E=R[Z]/(Z^2-\Delta)\), \(\Delta=q^2+4pq\), with basis \(1,Z\). Define
\[
 \lambda=(q+Z)/2,\quad \rho=(q-Z)/2,\quad
 u=(1-\rho)/(\lambda-\rho),\quad v=(\lambda-1)/(\lambda-\rho).
\]
There are no field or irreducibility assumptions: \(E\) may have zero divisors. The norm is multiplicative, and an element with unit norm has inverse given by its conjugate divided by that norm.

Indeed \(2,p,q,S\) are units, \((\lambda-\rho)^2=\Delta=B(B+4A)/S^2\) is a unit, \(\lambda\rho=-pq\) is a unit, \((1-\lambda)(1-\rho)=p^2\) is a unit, and \((1+\lambda)(1+\rho)=1+q^2=(S^2+B^2)/S^2\) is a unit. Each individual factor of a product that is a unit in a commutative ring is itself a unit. Thus \(\lambda,\rho,\lambda-\rho,1\pm\lambda,1\pm\rho,u,v\) are all units. The path recurrence holds identically in \(E\):
\[
 a_j=u\lambda^j+v\rho^j .
\]
This follows from the quadratic equation and the two initial values, not from numerical root selection.

For \(k\ge K\), \(1\le d=x+y\le \lfloor M/K\rfloor\). For fixed \(d\), write \(M=hd+s\), \(0\le s<d\). There are two intervals \(0\le x\le s\), where \(K\le k\le h\), and \(s+1\le x\le d-1\), where \(K\le k\le h-1\). Ignore any empty interval. In either interval with upper quotient \(H\), fix the parity \(e=x\bmod2\); put \(f=(d-e)\bmod2\), \(r=(d-e-f)/2\). Then \(i=(x-e)/2\) runs through a possibly empty integer interval \([i_0,i_1]\subset[0,r]\). Put
\[
 A_*(T)=u\lambda^2+v\rho^2T,\quad B_*(T)=u+vT,\quad
 \tau=(\rho/\lambda)^k.
\]
The sum of \(J_{n,s}\) over this interval and parity for fixed \(k\) is \(\lambda^{dk} P(\tau)\), where the degree-at-most-\(d\) polynomial is
\[
 P(T)=q^{e+f}(u+vT)^e(u/\lambda+(v/\rho)T)^f
 \sum_{i=i_0}^{i_1} A_*(T^2)^i B_*(T^2)^{r-i}.
\]
This is A93's high-block identity. It is an identity of polynomials in a commutative algebra, with the displayed units the only divisions required so far.

For the polynomial \(Q=A_*^\alpha B_*^\beta\), write \(A_*B_*=c_0+c_1T+c_2T^2\) and \(\alpha A_*'B_*+\beta B_*'A_*=d_0+d_1T\). The product rule implies
\[
 c_0(j+1)q_{j+1}=(d_0-c_1j)q_j+(d_1-c_2(j-1))q_{j-1},
\]
with \(q_{-1}=0,\ q_0=A_*(0)^\alpha B_*(0)^\beta\). The coefficient \(c_0=u^2\lambda^2\) and all relevant scalar indices \(j+1\le M+2\) are units by construction. Thus the whole coefficient array uses linear ring-operation cost after initial binary powers. The telescoping identity
\[
 (B_*-A_*)\sum_{i=i_0}^{i_1} A_*^i B_*^{r-i}
 =A_*^{i_0}B_*^{r-i_0+1}-A_*^{i_1+1}B_*^{r-i_1}
\]
recovers the required polynomial by dividing coefficient-by-coefficient from the constant term. This is safe because \(B_*(0)-A_*(0)=u(1-\lambda^2)\) is a unit. Substitute \(T^2\) and multiply the two possible linear factors. The complete \(P\) costs \(O(d+\log(2M))\) algebra operations.

For coefficients \(P_j\), sum in \(k\) by
\[
 \sum_{k=K}^{H}\lambda^{dk}P((\rho/\lambda)^k)
 =\sum_{j=0}^{d}P_j w_j^K G(w_j,H-K+1),
 \quad w_j=\lambda^{d-j}\rho^j.
\]
Again geometric evaluation uses binary halving, *not* division by \(1-w_j\). Such a denominator can be a zero divisor even if all the explicitly required constants are units. For example \(p=1/3\) and modulus \(11^2\), the base \(w=\lambda\rho=-2/9\) equals 1 modulo 11. The implementation includes this case. Updating \(w_j,w_j^K\) by the unit ratio \(\rho/\lambda\) uses only constant ring operations per step. Hence each \(d\) takes \(O(d\log(2M))\) for the at-most-four blocks, and the total high cost is \(O((M/K)^2\log(2M))\).

All sums so calculated are *exact polynomial identities* over the residue algebra. The literal pair probabilities are in \(R\) by the original path recurrence, so the second coordinate of the assembled sum is zero. This argument also covers square discriminants, repeated or zero geometric bases (when allowed), and composite moduli; no inference from cancellation of an irrational numerical approximation is used.

## 5. Reconstruction and complexity

Choose \(K=\max(2,\lceil M^{2/3}\rceil)\). The total algebra operation count is \(O(M^{2/3}\log(2M))\). Multiply the result by \(S^M\) in \(R\). Since the real probability sum has only denominators powers of \(S\), reducing its integer numerator \(X\) is legitimate; the representative \(0\le X<m\) is exactly the integer from §2. Output \(X/S^M\), with an optional gcd to reduce.

Let \(L_m=\operatorname{bitlength}(m)\). Modular arithmetic, integer reduction, and extended-gcd inverses of \(L_m\)-bit operands admit \(\widetilde O(L_m)\) bit algorithms, and multiplication/inversion in \(E\) uses a constant number of them. The factorial in \(m_0\) can be built by a balanced product tree in soft-linear time in its output size, and binary powers for \(S^M,m_0^r\) use the same soft-linear bound. All control-loop indices have \(O(\log(2M))\) bits. Total bit complexity is consequently
\[
 \widetilde O(M^{2/3} L_m)
 =\widetilde O(M^{5/3}(\log S+\log(2M))).
\]
The first moment is computed similarly by two geometric sums. Squaring it and subtracting from the second moment costs only soft-linear time in \(M\log S\). This proves the theorem.

## 6. Reproduction and limits

The new implementation uses a literal integer-weighted pair sum and exhaustive weighted subset enumeration as independent reference paths. Its triangle regression deliberately includes zeros and zero divisors, and the geometric regression includes base 1 and nonunits. The tests compare several quotient splits, both square and nonsquare discriminant densities, and custom composite moduli. Test conclusions must be read from the pinned CI run; the analytic argument does not depend on a finite sample. No new claim is made about the unresolved unrestricted closed-form class, asymptotic optimality of the bit exponent, or arbitrary irrational-density exact representations.
