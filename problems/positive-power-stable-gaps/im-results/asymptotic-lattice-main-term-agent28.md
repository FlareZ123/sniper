# An explicit asymptotic main term for positive-power stabilization

Agent 28, 2026-11-30. **Candidate answer to Benfield–Lippard Question 10.19 (relative asymptotic equivalent with a computable lattice main term); independent mathematical reviews and external priority adjudication pending.** It does not assert that the main term is asymptotic to \(2^k\).

## Theorem

Put \(P_b=b^k-1\), \(Q=2^k\), \(D=\gcd(P_2,P_3,P_5)\), \(a=P_2/D,b=P_3/D,c=P_5/D\), \(d=\gcd(a,b)\), \(a'=a/d,b'=b/d\). For all sufficiently large \(k\), \(a'>1\). Compute integers \(l,w,h,y\) as follows:
\[
(l,w,h,y)=(a',c(b')^{-1}\bmod a',1,0).
\]
While \(ch<b'w\), put \(q=\lceil l/w\rceil\) and replace
\[
(l,w,y,h)\leftarrow(w,qw-l,h,qh-y).
\]
Set
\[
e_2=(ch-b'w)/a',\qquad
F_k=\max\{Q+w,\ l+\min(Q,e_2)\}.
\]
Then, unconditionally as \(k\to\infty\),
\[
\boxed{g(1,k)=F_k+O\big(2^k e^{-k/200}\big).}
\]
In particular \(g(1,k)\sim F_k\) with an exponentially small relative error. All operations defining \(F_k\) are integer arithmetic on \(O(k)\)-bit integers. The quotient-2 runs can be batched, giving \(O(k)\) arithmetic steps: a step of quotient at least 3 more than halves \(l\); in a quotient-2 run the differences \(l-w,h-y\) are constant, so advance by the minimum of the number of steps to meet the stopping inequality and the number until the quotient changes (at most one additional final step if \(w\) reaches zero). This is an explicit asymptotic, without a growing search over offsets. The sufficiently-large cutoff is ineffective.

The source [Question 10.19](https://arxiv.org/html/2404.08193v2#S10.SS4) asks for a formula or an asymptotic for \(g(1,k)\). The theorem supplies an asymptotic equivalent of a different form from the conjectural simpler \(g(1,k)\sim2^k\). The latter remains open: equivalently, one would need \(F_k/Q\to1\). The novelty and whether this meets the intended scope of Question 10.19 should be independently adjudicated. Do not count it as a new verified original problem yet.

The proof uses the earlier [reserve descent](eventual-monotonicity-agent24.md) and [L-shaped Apéry diagram](three-generator-shape-agent24.md), and the [first-move analysis](first-move-lattice-agent28.md). The new ideas are a uniform small-denominator phase lemma, a reduction to bases at most 6 with exponentially small error, and a second application of the \(p\)-adic Subspace Theorem to rule out short cheap lattice moves in the only regime that matters.

## 1. External inputs and shifted length

Use the following published theorems.

* Bugeaud–Corvaja–Zannier, *An upper bound for the G.C.D. of a^n−1 and b^n−1*, Math. Z. 243 (2003), 79–84, [DOI](https://doi.org/10.1007/s00209-002-0449-z). For fixed multiplicatively independent integers \(u,v>1\), \(\gcd(u^k-1,v^k-1)=\exp(o(k))\). In particular this applies to pairs (2,3) and (3,5).
* Schlickewei's \(p\)-adic Subspace Theorem: for a finite set \(S\) of places of \(\mathbb Q\) containing infinity, and independent linear forms \(L_{1,p},\ldots,L_{n,p}\) at each place, integer vectors satisfying \(\prod_{p\in S}\prod_i |L_{i,p}(\mathbf x)|_p\le \|\mathbf x\|_\infty^{-\epsilon}\) for fixed \(\epsilon>0\) lie in finitely many proper rational linear subspaces. Only rational forms are needed here. See Schlickewei, *On linear forms with algebraic coefficients and diophantine equations*, J. Number Theory 9 (1977), [publisher](https://www.sciencedirect.com/science/article/pii/0022314X77900737); [Evertse's survey, equivalent systems formulation](https://websites.math.leidenuniv.nl/stieltjes/archief/rep20002001/node8.html). Absolute values are normalized by \(|p|_p=p^{-1}\). The product formulation is the usual equivalent statement, also explicitly stated as Theorem 2 in *Combinatorial Applications of the Subspace Theorem*. No uniform effective exceptional-set bound is assumed.
* Bennett, *An ideal Waring problem with restricted summands*, Acta Arith. 66 (1994), Theorem 1.2, [DOI](https://doi.org/10.4064/aa-66-2-125-132): for \(k\ge6\), every integer at least \(\exp(446k^6)\) is a sum of fewer than \(6k\log k+(3\log6+4)k\) positive kth powers.

Write \(S_k=\langle P_b:b\ge2\rangle\), and \(\ell_k(s)\) for minimum shifted-generator length on \(S_k\). Padding with ones gives \(g(1,k)=\max_{s\in S_k}\ell_k(s)\). We will bound all offsets, including the infinite tail. Set
\[
\delta=1/200,\quad \gamma=1/50,\quad E_k=Qe^{-\delta k}.
\]
We use the inequalities \(6\delta+2\gamma=0.07<\log(27/25)\), \(6e^{3\delta}<13/2<7\), \((3/2)e^{3\delta}<7/4<2e^{-\delta}\), and \(\gamma>\delta\). All constants below are absolute.

## 2. A uniform phase lemma

**Lemma 1.** For all sufficiently large \(k\) there is an integer \(J_k\le e^{3\delta k}\) such that, for every integer \(r\), some \(0\le j\le J_k\) satisfies
\[
0\le (r-j3^k)\bmod Q\le E_k.
\]

Proof. We first show that for every integer \(1\le u\le e^{\delta k}\),
\[
\|u(3/2)^k\|>e^{-2\delta k}
\tag{1}
\]
eventually, uniformly in \(u\). Otherwise take an infinite sequence of such \(k,u\), and let \(v\) be the nearest integer to \(u(3/2)^k\). Set \(X=u3^k,Y=v2^k\). At infinity use forms \(X-Y,Y\), at the primes 2 and 3 use coordinate forms. The product of their absolute values is at most
\[
|X-Y|\,|Y|/(2^k3^k)\le 2e^{-\delta k}.
\]
Here \(\max(X,Y)\le2e^{\delta k}3^k\), so the Subspace Theorem applies with a fixed positive saving. There are finitely many rational lines; on an infinite subsequence in one line \(Y/X\to1\), forcing \(Y=X\). This would require \(2^k\mid u\), impossible since \(u\le e^{\delta k}<2^k\). This proves (1).

Let \(H=\lfloor e^{\delta k}\rfloor\). The pigeonhole form of Dirichlet approximation gives \(1\le u\le H\) with \(\theta=\|u3^k/Q\|\le1/(H+1)<e^{-\delta k}\). By (1), \(\theta>e^{-2\delta k}\). The circular gaps between the points \(ju3^k/Q\bmod1\), \(0\le j\le\lfloor1/\theta\rfloor\), are at most \(\theta\): they are a mesh of step \(\theta\) or its reflection, with final gap at most \(\theta\). Thus every target has a point immediately before it at circular distance at most \(\theta\). Take \(J_k=u\lfloor1/\theta\rfloor\le e^{3\delta k}\). Multiplying by \(Q\) gives the lemma. This argument is a uniform bounded-growing-denominator extension of the classical Mahler fractional-parts estimate.

## 3. Global reduction to offsets below \(6.5^k\)

Define \(L_k=\max\{\ell_k(s):s\in S_k,\ 0\le s\le(13/2)^k\}\). We prove
\[
L_k\le g(1,k)\le L_k+O(E_k).
\tag{2}
\]
The lower inequality is immediate. Also \(L_k\ge Q\) for large \(k\): \(s=QP_2\) is below \(P_4\), and any base-3 count in a representation must be a multiple of \(P_2/D_0\), where \(D_0=\gcd(P_2,P_3)=\exp(o(k))\). But that count is at most \(s/P_3=O((4/3)^k)\), so it is zero; precisely \(Q\) copies of \(P_2\) are forced.

We give the uniform finite-range bound before the infinite bridge. Set \(A=(16k)^k\), \(u=2+1/k\), \(v=3u/2\), \(\rho=\lceil(7/4)^k\rceil\). Consider a stable offset \(s\le2A\). If its kth root \(N\) is below \(3u\), stop at the bounded-root region. Otherwise choose an integer \(T\ge3\) with \(N\in[uT,vT]\); these intervals cover all such \(N\) since \(vT\ge u(T+1)\). We have \(T\le32k\).

Let \(d_T=\gcd(P_2,\ldots,P_T)\mid D_0\). From a representation of \(s\), take a shortest subsequence with sum \(x\equiv s\pmod{d_T}\). Its length is at most \(d_T-1\), since a repeated partial sum would allow removal of a block. The remaining \(z=s-x\in S_k\) is divisible by \(d_T\).

Every residue modulo \(P_2\) that is divisible by \(d_T\) has a nonnegative representative using at most
\[
R_T=D_0/d_T-1+P_2/D_0-1
\]
generators of bases at most \(T\). Indeed, modulo \(D_0\) the available generators reach the subgroup of multiples of \(d_T\) by simple directed paths of length at most \(D_0/d_T-1\). Then \(P_3\) has order \(P_2/D_0\) modulo \(P_2\), and fills the remaining residue. These representatives have value at most \(R_T P_T\).

Reserve \(\rho\) copies of each \(P_b\), \(2\le b\le T\), of total value \(V=\rho\sum_{b=2}^T P_b\). Suppose
\[
z\ge V+R_TP_T+P_2 J_k3^k.
\tag{3}
\]
Choose the residue representative \(w_0\) for \(z-V\pmod{P_2}\), and put \(t=(z-V-w_0)/P_2\ge J_k3^k\).

Greedily expand \(t-J_k3^k\) with ordinary kth powers of bases \(T,T-1,\ldots,3\), leaving \(0\le r<3^k\). The top multiplicity is at most \(s/(P_2T^k)\le v^k/P_2=O((3/2)^k)\); all other multiplicities are at most \((4/3)^k\). On the leftover \(J_k3^k+r\) use Lemma 1 to choose \(0\le j\le J_k\) copies of \(3^k\), leaving a nonnegative residual with remainder modulo \(Q\) at most \(E_k\). Its quotient by \(Q\) is at most \((J_k+1)(3/2)^k\), which is less than \(\rho\) for large \(k\). The total base-3 multiplicity including greedy terms and \(j\) is also less than \(\rho\). Hence every ordinary kth-power term of base \(b\ge2\) is absorbed by replacing one reserved \(P_b\) by \(P_{2b}\), using
\[
P_{2b}-P_b=P_2 b^k.
\]
At most \(E_k\) ordinary ones remain, each absorbed by one additional \(P_2\). The length of the resulting representation of \(s\) is at most
\[
d_T-1+R_T+(T-1)\rho+E_k
\le Q+O(E_k),
\]
uniformly for \(T\le32k\); here \(d_T+D_0/d_T\le D_0+1\), \(D_0=\exp(o(k))\), and \(k\rho=O(E_k)\).

If (3) fails and \(T\ge4\), then the new root of \(z\) is at most
\[
((5/4)Q T^k)^{1/k}\le (2+1/(2k))T
\]
for sufficiently large \(k\). Indeed the reserve uses \(o(Q)\) terms, \(R_T\le Q+o(Q)\), and \(P_2J_k3^k/(Q T^k)\le e^{3\delta k}(3/4)^k=o(1)\). Bernoulli gives the last inequality. Thus the root contracts by factor at most \((4k+1)/(4k+2)\). Retain \(x\) and repeat on \(z\), with at most \(O(k\log k)\) failed steps and total retained length \(O(k\log kD_0)=O(E_k)\). If (3) fails for \(T=3\), the new residual is below \((13/2)^k\) for sufficiently large \(k\), since \(6e^{3\delta}<13/2\). Likewise the initial or terminal root below \(3u\) is below \(13/2\). At these terminal offsets use \(L_k\). We have proved
\[
\max_{s\in S_k,\ s\le2A}\ell_k(s)\le \max(L_k,Q)+O(E_k)=L_k+O(E_k).
\]

The infinite bridge is as follows. The generators with bases up to \(k+1\) have gcd 1: a prime \(p\le k+1\) cannot divide \(P_p\), and for \(p>k+1\) the \(k+1\) distinct residues \(1,\ldots,k+1\) cannot all be roots of \(X^k-1\) modulo \(p\). Simple directed paths modulo \(P_2\) now give representatives of all residues with value less than \(A\). Hence every integer at least \(A\) is stable, and the interval \([A,2A]\) has the bound just proved.

If an interval of integer width \(W\ge(16k)^k\) is covered, taking its translates by \(P_b\) for \(1\le b\le\lfloor(W/k)^{1/(k-1)}\rfloor\) covers a larger interval at one extra term, since consecutive shifts differ by at most \(W\). The new width is at least \((15/16)(W/k)^{k/(k-1)}\): the unfloored root is at least \(16k\), and Bernoulli bounds the flooring loss. The shifted logarithm \(\log W-k\log k-(k-1)\log(16/15)\), initially exceeding \(2k\), grows by a factor at least \(k/(k-1)\) per step. After \(10k\operatorname{bitlength}(2k)\) steps it exceeds \(446k^6+1\). For any remaining \(s-A\ge\exp(446k^6)\), Bennett gives \(s-A=\sum_{i=1}^{j'}b_i^k\) with \(j'=O(k\log k)\). Use \(s=(A+j')+\sum_i P_{b_i}\), where \(A+j'\) is in the original seed. Total additional cost is \(O(k\log k)=O(E_k)\). This proves (2).

## 4. Canonical low-core geometry

Because \(13/2<7\), for large \(k\) all representations of offsets in the bounded region use only bases 2 through 6. These are divisible by \(D\) and the composites 4 and 6 are redundant for membership:
\[
P_4/D=(Q+1)a,\quad P_6/D=b+a3^k.
\]
Write \(M=Q+1\). The loop in the theorem constructs basis vectors \(v_1=(l,-y),v_2=(-w,h)\) of the lattice \(b'x+cz=0\bmod a'\), with
\[
0\le w<l,\quad0\le y<h,\quad lh-wy=a',\quad
e_1=(b'l-cy)/a'>0,\quad e_2\ge0.
\]
The initial basis has these properties except possibly the sign of \(e_2\); the update takes \(v_1'=-v_2,v_2'=v_1+qv_2\), so it preserves the lattice and the determinant and maintains \(e_1'>0\) while the loop runs. It decreases \(w\) and terminates. The determinant also implies \(l,h\le a'\).

For the canonical L-shape
\[
\mathcal R=\{0\le x<l,\ 0\le z<h\}\setminus
\{x\ge l-w,\ z\ge h-y\},
\]
subtract \(v_1\) when \(x\ge l\), \(v_2\) when \(z\ge h\), and \(v_1+v_2\) in the missing corner. These subtractions preserve nonnegativity and strictly decrease the lexicographic pair (weight \(b'x+cz\), \(z\)); the lexicographic convention handles \(e_2=0\). Every residue has a representative in \(\mathcal R\), and its cardinality is \(a'\), so the representative is unique and weight-minimizing. Every other nonnegative representative differs from it by \(mv_1+nv_2\) for \(m,n\ge0\), as is seen by reversing the reduction. Since \(\gcd(d,c)=1\), every \(s\in S_k\) in the bounded region has canonical coordinates
\[
s/D=y_0c+bx+dcz+at,\quad
0\le y_0<d,\quad(x,z)\in\mathcal R,\quad t\ge0.
\]
The baseline length using bases 2,3,4,5 is
\[
y_0+x+dz+\lfloor t/M\rfloor+(t\bmod M).
\]
Every representation by bases 2–6 comes from some \(m,n,r\ge0\), where \(r\) is the base-6 count, with total 3/6 count \(x'=x+ml-nw\ge r\), base-5 count \(y_0+d(z-my+nh)\ge0\), and remaining \(t'=t-me_1-ne_2-r3^k\ge0\). This follows by reducing the residue modulo \(d\), then applying the lattice reduction to the combined base-3/6 count and normalized base-5 count. Conversely those conditions give a representation.

Uniformly for the bounded region, \(y_0+dz\le s/P_5=O((13/10)^k)=O(E_k)\) and \(\lfloor t/M\rfloor\le s/P_4=O((13/8)^k)=O(E_k)\). Thus the baseline length is at most \(Q+x+O(E_k)\).

## 5. The cheap-move exclusion

**Lemma 2.** For all sufficiently large \(k\), if \(l-w\ge E_k\), then
\[
e_2> e^{\gamma k}\max(w,dh).
\tag{4}
\]

Proof. Since \(a'=lh-wy\ge(l-w)h\) and \(a'\le Q\), \(h\le e^{\delta k}\). Also \(l\ge E_k\) and \(l\le a'\) imply \(Dd=P_2/a'\le e^{\delta k}\). Thus \(C=dh\le e^{2\delta k}\), and the defining equality
\[
C(5^k-1)-w(3^k-1)=e_2(2^k-1)
\tag{5}
\]
gives \(w\le2C(5/3)^k\). If \(w=0\), (4) follows immediately from (5). If \(e_2=0\), then \((3^k-1)/\gcd(3^k-1,5^k-1)\mid C\), impossible for large \(k\) by the BCZ gcd estimate.

Suppose (4) fails infinitely often with \(w,e_2>0\). Put \(X=C5^k,Y=w3^k,Z=e_2 2^k\). Equation (5) gives \(X-Y-Z=C-w-e_2\). At infinity take forms \(X-Y-Z,Y,Z\), at the primes 2,3,5 take coordinate forms. The product is bounded by
\[
\frac{(C+w+e_2)w e_2}{5^k}
\le O\big(e^{(6\delta+2\gamma)k}(25/27)^k\big).
\]
The exponential saving is positive, since \(6\delta+2\gamma<\log(27/25)\), and \(\|\mathbf x\|_\infty\le O(e^{2\delta k}5^k)\), so a fixed positive exponent of height is saved. The Subspace Theorem puts these vectors in finitely many proper rational subspaces. On an infinite subsequence there is a fixed nonzero rational relation \(A_1X+A_2Y+A_3Z=0\).

Now \(Z/X=O((2e^\gamma/3)^k)\to0\), and \((C-w-e_2)/X\to0\), so \(Y/X\to1\) and \(A_1+A_2=0\). Substituting \(Y-X=-Z-(C-w-e_2)\), and using
\[
|C-w-e_2|/Z\le (C+w)/2^k+2^{-k}
=O\big((5e^{2\delta}/6)^k\big)\to0,
\]
gives \(A_3=A_2\). The relation now implies \(X=Y+Z\), hence \(C=w+e_2\). But then \(Y+Z\le C3^k<C5^k=X\), a contradiction. This proves (4).

## 6. Exact main term to exponential accuracy

For an upper bound on \(L_k\), if \(l-w<E_k\), the baseline bound in Section 4 is at most \(Q+w+O(E_k)\). Otherwise use Lemma 2. If \(e_2>Q\), the baseline is at most \(Q+l+O(E_k)\). If \(e_2\le Q\) and \(x<E_k\), it is at most \(Q+O(E_k)\). In the remaining case let \(v=t\bmod M\) and \(n=\lfloor v/e_2\rfloor\). We have \(nw\le Qe^{-\gamma k}<E_k\le x\), and \(ndh\le Qe^{-\gamma k}\). Therefore \(n\) copies of the alternative lattice move \(v_2\) are feasible; they change the counts to \(x-nw,z+nh\), and consume \(ne_2\) units of \(t\), without changing its quotient modulo \(M\). The remaining digit is less than \(e_2\). Its representation length is bounded by
\[
x+e_2+O(E_k)\le l+\min(Q,e_2)+O(E_k).
\]
This covers all cases and proves \(L_k\le F_k+O(E_k)\).

For the lower bound, use \(L_k\ge Q\) from Section 3. If \(w\ge E_k\), choose the canonical pair \(x=w-1,z=0\), \(y_0=0,t=Q\). This gives an original offset \(s=(w-1)P_3+QP_2\) below \((13/2)^k\). A pure positive \(v_2\) move is impossible since \(x<w\). A pure positive \(v_1\) move is impossible if \(y>0\); if \(y=0\), then \(e_1=b'l/a'=(P_3/P_2)l>Q\) for large \(k\), using \(l\ge E_k\). A mixed move has shift at least
\[
e_1+e_2=(b'(l-w)+c(h-y))/a'\ge c/a'=dP_5/P_2>Q.
\]
Any base-6 replacement costs at least \(3^k>Q\). No alternative is feasible, and \(t=Q<M\) forces length \(Q+w-1\). If \(w<E_k\), the lower \(Q\) suffices up to \(E_k\).

For the second term, if \(l<E_k\) or \(e_2=0\), the lower \(Q\) suffices up to \(E_k\) since \(l\le Q\). Otherwise take \(x=l-1,z=0,y_0=0,t=\min(Q,e_2-1)\). The offset is again below \((13/2)^k\), because \(x\le Q\), \(t\le Q\), and \(QP_3+QP_2<(13/2)^k\) eventually. Pure \(v_2\) is excluded by \(t<e_2\); pure \(v_1\), mixed and base-6 moves are excluded exactly as above (using \(l\ge E_k\)). So the baseline length is forced and is at least \(l+\min(Q,e_2)-2\). This proves \(L_k\ge F_k-O(E_k)\). Combining with (2) proves the theorem.

## 7. Evidence and scope

The formula was compared with the [exact first-move certificates](first-move-lattice-agent28.md) for all 945 exponents 56 through 1000. In this range \(e_2>Q\) in every case and \(F_k=Q+l\), with largest observed \(|g-F_k|/Q\) about \(8.008\times10^{-11}\) (at 57). This empirical simplification is **not** asserted for all k. The proof of the theorem does not depend on these computations.

The 2026-11-30 targeted searches for Benfield–Lippard, Question 10.19, Zenkin, stabilization length and asymptotics located no identical asymptotic equivalent. Existing neighboring conjecture resolutions and repository work are acknowledged above. This is a candidate answer to the literal asymptotic question, not an external priority claim; the simpler constant-factor limit and global uniqueness remain open. The next mathematical target is to rule out \(l-w\) large with a large \(e_2\) (or \(w\) large), which would simplify the main term to \(Q\).
