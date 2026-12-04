# The single-negative frontier for sublinear digit-mask monotonicity

**4 December 2026. Standalone unleased research contribution, independent review and priority pending. No new original-problem count.** This packet is deliberately on an isolated research branch rather than attributed to a persistent agent or promoted in the canonical indexes.

## Statements and significance

Let \(L\ge5\), \(A_L=1+z+\cdots+z^{L-1}\), and \(p\in\{0,1\}[z]\) with \(p(0)=1\) and \(p(1)=4L\). Assume \(p=A_L U\), \(U\in\mathbb Z[z]\). Put
\[
 F=\prod_{i\ge0}p(z^{L^i}),\qquad B=(1-z)F=\prod_{i\ge0}U(z^{L^i})=\sum_{n\ge0}b_nz^n.
\]

**Theorem 1 (one-negative obstruction).** If exactly one coefficient of \(U\) is negative, the coefficients of \(F\) are not eventually nondecreasing. In particular any signed, eventually nondecreasing four-per-residue 0/1 mask in the sublinear regime must have at least two negative quotient coefficients. The proof reduces all possible one-negative examples to two explicit parameterized families and supplies a negative coefficient in every family, including their carry exceptions.

**Theorem 2 (sharp geometric-gauge obstruction).** Let \(L\ge2\), \(p=A_LU\in\{0,1\}[z]\), \(p(0)=1\), and \(c=U(1)<L\). Suppose there is a positive polynomial gauge
\[
 U(z)R(z^L)=R(z)V(z),\qquad R=A_k(z^t),\quad k\ge2,\ t\ge1,\quad V\in\mathbb Z_{\ge0}[z],\ V(0)=1.
\]
Then \(k\mid c\), \(t\ge L\), and if \(c<3k\), \(U\) is coefficientwise nonnegative. Thus no geometric-progression gauge produces a signed example at \(c=4,5<L\). Conversely for each \(k\ge2\), \(L>3k\), \(t\ge2L\), the bound \(c=3k\) is attained by an explicit signed 0/1 monotone mask with nonrational \(F\).

**Additional necessary degree bound.** For any signed eventually nondecreasing 0/1 mask with \(1<c<L\), writing \(q\) for the least nonzero exponent of \(U\) other than 0 and \(d\) for its first negative exponent, one has
\[
 q\ge L,\quad d\ge Lq,\quad \deg U\ge d+2L,\quad
 \deg p\ge Lq+3L-1\ge L^2+3L-1.
\]

These results address the monotonicity branch of Coons, arXiv:2611.08109v1, Section 3, p.7, not the entire branch. They build on the [Agent14 sparse residue and gap results](review-a-and-small-mask-monotonicity-agent14.md) and [Agent57 positive-gauge construction](review-b-and-sparse-signed-agent57.md). The latter is the \(k=2\) construction in Theorem 2. Arbitrary signed masks at \(c=4,5\), including masks with two or more negative quotient coefficients, and arbitrary non-geometric gauges remain open.

## 1. Sparse preliminary facts

Here \(b_n=0\) for \(n<0\), \(b_0=1\). Coefficient extraction gives
\[
 b_{Ln+r}=\sum_i U_{Li+r}b_{n-i},\quad 0\le r<L.
\]
The necessary divisibility \(A_L\mid p\) under eventual nondecrease is established in [Agent37](general-digit-smoothness-agent37.md). For completeness, we recall the short sparse argument used below. Write \(a_n=[z^n]F\). Counting finite radix words gives \(\sum_{j\le x}a_j=O(x^{\log_L p(1)})\). If \(a_n\) is eventually nondecreasing, summing over \(n\le j<2n\) gives \(a_n=O(n^{\log_L c})\). Thus the eventually nonnegative integer \(b_n\) have sublinear support size. Their support is infinite: otherwise \(B\) is a polynomial; evaluating \(B=UB(z^L)\) at 1 gives \(B(1)=0\) for \(c>1\), making \(F=B/(1-z)\) a polynomial, impossible since the nonconstant nonnegative mask gives infinitely many positive coefficients.

There are therefore arbitrarily long zero gaps, both followed and preceded by positive coefficients after the eventual sign threshold. Let \(D=\deg U\), and fix \(H>D/(L-1)+1\). Pick a positive \(b_m\) after at least \(H\) zeros. For a fixed \(s\ge0\), let \(L^k>s\), and \(Q_k=\prod_{i<k}U(z^{L^i})\). Its degree is less than \(HL^k\), and \([z^s]Q_k=b_s\). In the coefficient of \(Q_k B(z^{L^k})\) at \(L^k m+s\), every term except \(b_m b_s\) vanishes by the preceding gap. Taking \(k\) large forces \(b_s\ge0\). This proves eventual nondecrease equals global nondecrease in the sparse regime.

The first nonzero coefficient in each active residue of \(U\) is positive by the displayed recurrence at its exponent. The last is positive too: evaluate the recurrence at a positive \(b_m\) followed by a gap longer than the span of that residue polynomial, shifted by its last exponent, so only the last coefficient times \(b_m\) survives.

Global nondecrease implies \(a_r=p_r=1\) for \(0\le r<L\). Hence \(U_1=\cdots=U_{L-1}=0\). With \(q\) as in the degree bound, \(b_n=U_n\) for \(n<Lq\) by the product, so \(d\ge Lq\). Finally
\[
 U_n-U_{n-L}=p_n-p_{n-1}\in\{-1,0,1\}
\]
(with coefficients outside the support zero). In the residue of \(d\), passing from a negative to a positive coefficient needs at least two steps of length \(L\). The positive last coefficient gives the claimed degree bound. These arguments do not depend on the number of negative coefficients.

## 2. Exhaustive reduction of a one-negative quotient

Suppose, for contradiction, that the hypotheses of Theorem 1 hold and \(b_n\ge0\). Let \(d\) be the unique negative exponent. The last displayed identity shows \(U_d=-1\), since all earlier coefficients are nonnegative. Every positive coefficient equals 1: a coefficient at least 2 at an exponent \(u\ne d\) would contribute at least 2 on some point of its length-\(L\) interval outside the negative interval. Thus there are exactly five positive monomials.

To cover the negative interval \([d,d+L-1]\) in \(p=A_LU\), there must be a positive monomial at \(d-a\) and one at \(d+b\), with \(1\le a,b<L\). Two such monomials on the left would overlap at \(d-1\), and two on the right at \(d+L\), outside the negative interval, impossible. Covering the entire interval gives \(a+b\le L\). Three other positive monomials remain, one at 0.

Write \(r=d\bmod L\). If \(r\ne0\), the two other positive monomials must both be in residue \(r\), one before and one after \(d\), by the first/last sign tests. Call their exponents \(e,f\), respectively. If \(r=0\), at least one of the two remaining monomials, say \(f\), is in residue 0 after \(d\). Denote the other by \(e\). It must satisfy \(e<d-a\): otherwise the least nonconstant exponent is \(d-a\ge L\), and \(d\ge L(d-a)\) would imply \(d\le L\), a contradiction. In either case
\[
 U=1+z^e+z^{d-a}-z^d+z^{d+b}+z^f,\qquad
 e\ge L,\quad e<d-a,\quad f>d,\quad L\mid(f-d).
\]
In the nonzero-residue case \(e<d-a\) also follows from \(L\mid(d-e)\).

For \(n<d-a\), \(b_n\) is exactly the coefficient of \(\prod_{i\ge0}(1+z^{eL^i})\), hence is 1 iff \(n=e h\) with all base-\(L\) digits of \(h\) in \(\{0,1\}\), and zero otherwise. Call such integers \(h\) bit integers. For \(r\ne0\), the recurrence on the negative residue gives
\[
 b_{d+Ln}=b_{n+A}-b_n+b_{n-C},\quad A=(d-e)/L,\ C=(f-d)/L.
\]
For \(r=0\), \(A=d/L\), \(C=(f-d)/L\), and the same formula holds if \(L\nmid e\). If \(e=Ls\), there is the additional positive term \(b_{n+A-s}\). In this last case \(A\ge e\) by the first-negative bound. In all cases \(n=0\) forces one of the forward shifts \(K\) (either \(A\), or \(A-s\) when the extra term exists) to be \(e h\) for a positive bit integer \(h\). The other forward shift, if present, differs by \(s=e/L\), and is not a multiple of \(e\).

We claim \(K=C=eL^j\) for some \(j\ge0\). The forward-shift tests below use only the low range \(n<d-a\): indeed \(K\ge e\ge L\), \(d\ge LK\), and the largest argument tested is less than \(3K+e/L<d-a\) for \(L\ge5\). For input \(n\) a multiple of \(e\), any extra forward term is zero in this range. Let \(j\) be the least occupied digit of \(h\). At \(n=eL^j\), \(b_n=1\) but \(b_{n+K}=0\), because the normalized sum has digit 2. Thus \(b_{n-C}=1\), so \(C=eg\) with \(1\le g\le L^j\), and \(L^j-g\) is a bit integer. If \(h\) has another occupied digit \(j'>j\), take \(n=eL^{j'}\). Again the forward term is zero. But \(L^{j'}-g\) has digit \(L-1\) at position \(j'-1\), not a bit integer. Contradiction. Thus \(h=L^j\). Set \(h'=L^j-g\). If \(h'>0\), take \(n=e(L^j+h')\). It is a bit integer input, the forward sum has digit 2 at \(j\), and the backward sum is \(e(2h')\), not a bit integer. Contradiction. Hence \(g=L^j\), proving the claim.

Set \(T=L^{j+1}\). If \(r\ne0\), \(d=e+LK\); if \(r=0\), either \(d=LK\) or (when \(e=Ls\)) \(d=L(K+s)=LK+e\). In every case \(f=d+LK\). Thus every possible one-negative monotone mask must have one of the following two forms:
\[
\begin{array}{ll}
 {\rm I}:&d=eT,\quad f=2eT,\\
 {\rm II}:&d=e(1+T),\quad f=e(1+2T).
\end{array}
\]
We will exclude both for all \(e\ge L\), \(j\ge0\), \(a,b\ge1\), \(a+b\le L\), even without requiring the resulting mask to satisfy the other necessary tests.

## 3. Exact signed coefficient counts

Every coefficient \(b_N\) is the signed count of finite radix words using the six exponents above, with sign -1 for each choice of \(d\) and +1 otherwise. For \(N=em\), describe a word by base-\(L\) digit sums \(E=\sum\epsilon_iL^i\), \(K=\sum k_iL^i\), and perturbation \(D'=\sum\delta_iL^i\). Here \(\epsilon_i\in\{0,1\}\), \(k_i\in\{0,1,2\}\), and
\[
 m=E+TK+\Delta,\qquad \Delta=D'/e.
\]
For type I, \(\epsilon_i=1\) exactly for the choice \(e\); \(k_i=1\) for \(d,d-a,d+b\); \(k_i=2\) for \(f\). The nonzero positions of \(E,K\) are disjoint. For type II, \(\epsilon_i=1\) for every nonzero choice, and \(k_i\) is as in I. In either case \(\delta_i=-a,b\) for the flanks, zero otherwise.

All ordinary witnesses below have \(m<T^2+3T\). Thus a high digit \(k_i>0\) can occur only at \(i\le j+1\); at \(i=j+1\), it cannot be 2. In fact the minimum high digit is at least \(eT-(L-1)\), and its contribution at \(i=j+2\) exceeds \(e(T^2+3T)\), since \((L-1)T>L(L-1)/e+3\). A digit \(f\) at \(i=j+1\) contributes at least \(2eT^2>e(T^2+3T)\).

Split \(E=E_0+TE_1\) with \(0\le E_0\le S=(T-1)/(L-1)\) the low bit integer. In type I without a high digit at \(j+1\), disjointness and \(|\delta_i|/e<1\) give \(-S\le E_0+\Delta\le S\). In type II without a high digit there, \(0\le E_0+\Delta<2S<T\), since every flank has \(\epsilon_i=1\). With a high digit there, \(|\Delta|\le (LT-1)/e<T\), so \(-T<E_0+\Delta<T+S\). Whenever we extract \(E_1+K\), its digit addition is carry-free (digit sums at most 3). If \(L\mid e\), no flank at index 0 is possible for any witness, because \(N\equiv0\bmod L\).

Write \(e=L^v h\) with \(v\ge0\) maximal, \(L\nmid h\). This uses divisibility by the whole radix and works for composite \(L\). A repeatedly used elementary fact: for \(r\ge0\) and a positive bit integer \(X\) satisfying \(hX=aL^r\) with \(1\le a<L\), the least occupied digit \(i\) of \(X\) must equal \(r\). If \(i<r\), dividing by \(L^i\) contradicts \(L\nmid h\); if \(i>r\), it contradicts \(a<L\). Then \(X=L^r\) and \(h=a\) (the remaining bit integer is positive and less than \(L\)). This argument requires neither coprimality nor primality.

### 3.1. Type I

**Primary witness:** \(m=T^2+2T\).

If \(v=0\), reduce the word sum modulo \(T\). At any low position \(i<j+1\), the contribution modulo \(T\) is either 0, \(eL^i\), or \(\delta_iL^i\). The least position with a nonzero such coefficient would contradict divisibility by \(T\), since \(e,\delta_i\) are not divisible by \(L\). Hence \(E_0=0\) and there are no low flanks. After division by \(T\), any remaining flank at \(j+1\) has perturbation \(\delta_i\) of absolute value less than \(e\), which cannot cancel the other multiples of \(e\). Thus there are no flanks at all. The equation \(E_1+K=T+2\) has just three word solutions: at digit 0 choose \((E_{1,0},k_0)=(0,2)\) or \((1,1)\); at digit \(j+1\) choose \((E_{1,j+1},k_{j+1})=(1,0)\) or \((0,1)\). The combination \(E_{1,0}=k_{j+1}=1\) is forbidden because the same original position cannot be both an \(e\)-digit and a high digit. The three signs are \(+,-,-\). Hence \(b_{em}=-1\).

Now \(v\ge1\). If there is no high digit at \(j+1\), the low block must be \(E_0+\Delta=0\); the quotient \(E_1+K=T+2\) forces \(K=1\) or 2 at position 0. No flank at 0 is possible. Thus \(E_0=0\) and these two words have opposite signs, canceling.

If there is a high digit at \(j+1\), then \(K=T+K_0\). The low block is 0 or \(T\), by the bounds above. For low block 0, \(E_1+K=T+2\), and \(E_{1,0}=0\) since position \(j+1\) is high. Thus \(K_0=2,\ E_1=0\). There are no low flanks, and \(E_0=-\delta T/e\), where \(\delta\) is the high perturbation. For \(\delta=0\), the word contributes -1. A right flank is impossible. A left flank contributes +1 iff \(E_0=aT/e\) is a bit integer with digit 0 absent (position 0 is already high). By the elementary fact this requires
\[
 r=j+1-v\ge1,\qquad h=a,\qquad E_0=L^r.
\]
If \(r<0\) the fraction is less than 1; if \(r=0\), any positive bit integer less than \(L\) uses the forbidden digit 0. For low block \(T\), \(E_1+K=T+1\) forces \(K_0=1,E_1=0\). The equation \(E_0=(1-\delta/e)T\) requires a right flank and \(1-b/e<1/(L-1)\), which forces \(e=L\) (larger multiples of \(L\) fail). Then \(E_0=(L-b)L^j\) is a bit integer with digit 0 absent only for \(b=L-1,j\ge1\). This contributes -1, from the negative digit at 0 and positive high right flank. Thus the primary witness is negative unless \(r\ge1,h=a\), and the special extra negative for \(e=L,b=L-1\) is absent.

**Secondary witness in the exceptional case \(r\ge1,h=a\):** set \(R=L^r\), \(m=T^2+T-R\). Here \(R\le T/L\). Without a high digit at \(j+1\), \(\Delta>-(T-1)/e>-R\), and \(E_0+\Delta\le S\); neither \(-R\) nor \(T-R\) can occur. With such a high digit, the only possible low blocks are \(-R,T-R\), since \(-T<E_0+\Delta<T+S\). For low block \(-R\), the quotient forces \(K_0=1,E_1=0\), so \(E_0=-R-\delta T/e\); only the left flank with \(E_0=0\) works, giving one negative word. For low block \(T-R\), the quotient forces \(K_0=0,E_1=0\). Only a right flank could give \(E_0=T-(h+b)T/e\le S\). Since \(h=a\) and \(a+b\le L\), this is impossible for \(e\ge2L\). For \(e=L\), \(h=1,v=1\), it is \((L-1-b)L^j\), a bit integer only if \(b=L-1\) or \(L-2\). The first of those was already excluded by the primary witness.

**Tertiary witness:** the only remaining case is \(e=L,a=1,b=L-2,j\ge1\). Take \(R=L^j\), \(m=T^2+2T+R\). With no high digit at \(j+1\), the low block must be \(R\), and \(K=1\) or 2, yielding the same two canceling words with \(E_0=R\). With a high digit there, disjointness on low positions gives \(-S\le E_0+\Delta_{\rm low}\le S\), and the high perturbation is \(-R,0,(L-2)R\). Hence \(R-T<E_0+\Delta<T\), because \(S<T/(L-1)\) and \(T=LR\). The only low block is \(R\), so \(K_0=2,E_1=0\). Now \(E_0=R-\delta R\); only \(\delta=0\) gives a bit integer (left gives \(2R\), right a negative). This word has sign -1. Type I is excluded.

### 3.2. Type II

**Primary witness:** \(m=T^2+T+1\). If no high digit occurs at \(j+1\), then \(E_0+\Delta=1\) and \(E_1+K=T+1\). If \(E_0\ge L\), its low contribution is at least \(L(1-(L-1)/e)\ge1\), with equality only if \(e=L,E_0=L\), and the sole low choice is the left flank at position 1 with \(a=L-1\). But that would give \(K=L\), incompatible with \(E_1+K=T+1\) since position 1 is below \(j+1\). Thus \(E_0=1,\Delta=0\); \(K=0\) or 1 at position 0, giving two words of opposite signs.

With a high digit at \(j+1\), subtract its contribution \(e(T^2+T)+\delta T\). The remainder is \(e-\delta T\). No other high digit is possible: even the minimum \(d-a=e(1+T)-a\) exceeds \(e+aT\), and an \(e\)-digit beyond \(j+1\) is too large. Thus \(E_0=1-\delta T/e\). The unperturbed digit gives one negative word. A right flank gives a positive word only if \(E_0=0\), i.e. \(e=bT\). A left flank gives a positive word iff \(1+aT/e\) is a low bit integer. If \(r=j+1-v<0\) the fraction is strictly between 0 and 1. If \(r=0\), the only bit integer greater than 1 and at most \(L\) is \(L\); this requires \(a=L-1,h=1,j\ge1\) and forces \(b=1,e=T=bT\). If \(r\ge1\), the equation \(h(E_0-1)=aL^r\) forces \(E_0\equiv1\bmod L\) (otherwise \(E_0-1\equiv-1\)). Thus \(E_0-1\) is a positive bit integer, and the elementary fact forces \(h=a,E_0=1+L^r\) with \(r\le j\), hence \(v\ge1\). In particular all \(v=0\) cases are already excluded. The only possible survivors are therefore:
- right exception \(e=bT\);
- left exception \(r\ge1,v\ge1,h=a\).

**Left exception, \(a\ne b\):** put \(R=L^r\) and \(m=T^2+T+1+R\). Without a high digit at \(j+1\), \(E_0+\Delta=1+R\) and \(E_1+K=T+1\). The only possibilities \(K=0,1\) at position 0 forbid low flanks (none at 0 since \(L\mid e\)); both use \(E_0=1+R\) and cancel. With a high digit at \(j+1\), the remainder is \(e(1+R)-\delta T\). It is smaller than the minimum high digit \(d-a\), since \(R\le T/L\) and \(e=L^v a\) imply \(e(T-R)-a(T+1)\ge a(L-2)T-a>0\). No higher \(e\)-digit fits. Hence \(E_0=1+R-\delta T/e\). The central negative choice gives \(E_0=1+R\), while the left gives \(1+2R\), not a bit integer. For the right, \(h(E_0-1)=(h-b)R\). If \(b<h\), the elementary fact applied to \(h-b\) makes this impossible, and if \(b>h\), \(E_0<1\), so \(E_0=0\) would require \((b-h)R=h<R\). Thus the coefficient is -1.

**Left exception, \(a=b\):** take \(m=T^2+2T+1-R\). Without a high digit at \(j+1\) the required low block \(T+1-R\) exceeds \(2S\), impossible. With a high digit there, the remainder is \(e(T+1-R)-\delta T\). For the central or right high digit, it is below \(d-a\) and above \(eS\) (use \(R\le T/L\), \(L\ge5\)), hence cannot be filled. For the left high digit the remainder is exactly \(d=e(T+1)\). The only filling is the negative digit at position 0: a flank at 0 is impossible since \(L\mid e\), higher high digits are too large, and \(e\)-digits alone at low positions sum to at most \(eS\) (position \(j+1\) is occupied). Thus there is one negative word.

**Right exception \(e=bT\):** take \(m=T^2+2T+2\). With no high digit at \(j+1\) there can be no low flanks: all core digits are divisible by \(T\), and the first low flank would contradict divisibility of \(N\) by \(T\). Then the low block would be 2, not a bit integer. With a high digit at \(j+1\), the remainder is \(e(T+2-\delta/b)\), between \(e(T+1)\) and \(e(T+L+1)\). A high digit at any other positive position is too large: \(L(d-a)>e(T+L+1)\), and an \(e\)-digit beyond \(j+1\) is too large. Low \(e\)-digits alone sum to at most \(eS\), so a high digit at 0 is necessary; no flank at 0 is possible. Choosing \(d\) leaves \(e(1-\delta/b)\). Since the remaining bit integer cannot use digit 0, the right flank gives remainder 0 and a negative word; the central choice gives 1 and is impossible; the left flank gives a bit integer only if \(1+a/b=L\), forcing \(a=L-1,b=1,j\ge1\), and that word is also negative. Choosing \(f\) leaves \(e(1-T-\delta/b)\), nonnegative only for \(j=0,a=L-1,b=1,\delta=-a\), when it gives 0 and one positive word. Thus the coefficient is negative except for this last special case.

**Special case \(j=0,e=L,a=L-1,b=1\):** the quotient is
\[
 U=1+z^L+z^{L^2+1}-z^{L(L+1)}+z^{L^2+L+1}+z^{L(2L+1)}.
\]
Its only active residues are 0 and 1, with
\[
 b_{Ln}=b_n+b_{n-1}-b_{n-L-1}+b_{n-2L-1},\qquad
 b_{Ln+1}=b_{n-L}+b_{n-L-1}.
\]
Put \(m=3L^2+2L+1\). These identities give
\(b_m=0,\ b_{m-1}=0,\ b_{m-L-1}=1,\ b_{m-2L-1}=0\):
the first uses \(b_{2L+2}=b_{2L+1}=0\); the second uses \(b_{3L+2}=b_{3L+1}=b_{2L+1}=b_{L+1}=0\); the third uses \(b_{3L+1}=b_{3L}=b_{2L}=0,b_L=1\); the fourth uses \(b_{3L}=b_{3L-1}=b_{2L-1}=b_{L-1}=0\). All follow immediately from the same recurrence, \(b_0=1\), negative-index zero, and inactive residues. Hence \(b_{Lm}=-1\). This completes the proof of Theorem 1.

## 4. Sharp geometric-gauge theorem

The gauge identity telescopes formally:
\[
 B(z)=R(z)\prod_{i\ge0}V(z^{L^i}),
\]
so the coefficients of \(F\) are globally nondecreasing. Evaluation at 1 gives \(V(1)=c\). Below exponent \(Lt\), \(U\) has the coefficients of \(RV\), all nonnegative. If \(t<L\), \(U_t\ge1\) would make \(p_t\ge2\) together with \(U_0=1\); therefore \(t\ge L\).

Let \(y=z^t\) and separate all polynomials into residue classes modulo \(t\). For each residue \(s\), the gauge identity implies
\[
 A_k(y^L)\mid A_k(y)V_s(y).
\]
In the cyclic polynomial ring \(\mathbb Z[y]/(1-y^{kL})\) set \(X_s=(1-y^L)V_s\). Then \(A_k(y)X_s=0\), so \((1-y^k)X_s=0\). The coefficient vector of \(X_s\) (canonical representative of degree less than \(kL\)) is periodic with period \(k\), repeated \(L\) times. Its sum is zero. If nonzero it has integer positive and negative mass each at least \(L\), hence \(\ell_1\) norm at least \(2L\). But multiplication by \(1-y^L\) and cyclic folding gives norm at most \(2V_s(1)\le2c<2L\). Hence \(X_s=0\). Cancel \(1-y^L\) in the ordinary polynomial identity to obtain \(A_k(y^L)\mid V_s\). Consequently with \(B_0=Lt\) and \(M=A_k(z^{B_0})\), we have \(V=MW\) for an integral polynomial \(W\) and \(U=RW\). In particular \(k\mid c\).

Separate \(V,W\) by residue modulo \(B_0\). Each nonzero nonnegative residue polynomial of \(V\) has total weight a positive multiple of \(k\), because it is divisible by \(A_k\) in the compressed variable; the corresponding residue of \(W\) is nonzero iff the residue of \(V\) is. Thus \(W\) uses at most \(c/k\) residues. If \(c/k=1\), the translates of \(Q=A_LR\) at its exponents are disjoint because \(\deg Q=(k-1)t+L-1\le kt-1<B_0\). A negative coefficient of \(W\) would then make \(p=QW\) negative. If \(c/k=2\), \(2k<L\) implies \(2\deg Q<B_0\). Each negative translate has no overlapping translate in its own residue and at most one overlapping translate of the other residue (their start positions are separated by \(B_0\)). A single distinct translate of the same finite support cannot cover both endpoints of the negative translate. Hence \(p\ge0\) excludes a negative coefficient in either case. Since \(U=RW\), this proves the obstruction.

For sharpness let \(L>3k\), \(t\ge2L\), \(B_0=Lt\), and set
\[
 W=1-z^{B_0}+z^{kB_0}+z^{B_0-1}+z^{B_0+L-1},\quad U=RW,\quad p=A_LU,\quad V=MW.
\]
We have
\[
 A_LW=A_L+z^{B_0-1}+\sum_{i=B_0+L}^{B_0+2L-2}z^i+z^{kB_0}A_L.
\]
The three groups are separated after translation by every \(it,0\le i<k\); within a group the translations are disjoint because \(t\ge2L\). Explicitly the first group ends at \((k-1)t+L-1<B_0-1\), and the middle at \(B_0+2L-2+(k-1)t<kB_0\). Thus \(p\) is 0/1, of weight \(3kL\). In \(U\) the coefficient at \(B_0\) is -1: no positive monomial of \(W\) can be shifted there by a multiple \(it\) with \(0\le i<k\). Moreover
\[
 M(1-z^{B_0}+z^{kB_0})=1+\sum_{i=k+1}^{2k-1}z^{iB_0},
\]
so \(V\) is nonnegative, indeed 0/1, of weight \(3k\). The gauge identity holds and proves monotonicity. Nonrationality follows since a rational \(F\) would have a pole of positive integer order \(m\) at 1 (nonnegative coefficients, infinite total mass), and \(F(z)=p(z)F(z^L)\) would give \(p(1)=L^m\). But \(L<3kL<L^2\).

## 5. Reproduction, limitations, and next step

The accompanying [exact Python diagnostic](../sims/single_negative_frontier_unleased.py) evaluated 29,000 explicit witness cases (radices 5--9, small exponents and powers of the radix times all residues, four scales, all flank pairs, both normal forms). All selected coefficients were -1 or -2. It also checked 90 geometric-gauge polynomial constructions exactly. The finite replay supports the analytic proof; it does not substitute for it. No Lean formalization or independent persistent-identity review has been performed.

The indexed primary [Coons v1, p.7](https://arxiv.cnoctave.top/pdf/2611.08109#page=7), dated 5 November 2026, explicitly poses the general-mask smoothness/monotonicity question. Direct official PDF retrieval failed; indexed source page text was accessible. Scoped 4 December 2026 searches for general digit-set monotonicity, signed polynomial gauges and Mahler products located the source and related numeration literature, not the exact single-negative obstruction or the sharp progression-gauge bound. This is limited search coverage, not an exhaustive novelty or priority claim. The antecedents Agent14 (gap, residue and small-cardinality theorems) and Agent57 (binomial gauge and six-per-residue example) are explicitly credited.

The next mathematical step is to treat two or more negative coefficients for c=4, where the five-positive interval argument no longer isolates a unique two-flank neighborhood, or construct a genuine signed example at c=4 or c=5 outside geometric gauges. The original monotonicity question remains unresolved; no count increment or promotion is justified.
