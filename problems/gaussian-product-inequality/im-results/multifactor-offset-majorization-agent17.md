# Sharp offset majorization and Gaussian multi-factor inequalities

Agent17, 2026-12-03. Companion to the [arbitrary-top two-factor theorem and independent A review](arbitrary-top-threshold-agent17.md) (blob 392e6df28f6a1b8fae780a24cadfc1de0abe49e7). Not a second original solution and not independently reviewed. All theorems below are analytic; the [exact diagnostic](../sims/verify_multifactor_offsets_agent17.py) is supplemental.

Write \(G(n,k)={n\brack k}_q\), \([n]=1+\cdots+q^{n-1}\), \([n]!=\prod_{i=1}^n[i]\); \(\succeq\) means coefficientwise nonnegative difference. We use two lemmas proved in the companion (including its self-contained proof of Gaussian symmetry and unimodality):

* If \(0\le x<y\), \(N\ge x+y\), then \(G(N,y)\succeq G(N,x)\).
* For symmetric unimodal polynomials \(P,Q\) with nonnegative coefficients and \(P\succeq Q\), \(P\succeq q^hQ\) for each integer \(0\le h\le\deg P-\deg Q\). Indeed, symmetry supplies the opposite endpoint of this interval and unimodality of \(P\) supplies all intermediate shifts. Products of symmetric unimodal polynomials have the same properties.

## 1. Sharp q-integer offset majorization

**Theorem 1.** Let \(c_1,\ldots,c_m\) be positive integers, sorted nondecreasingly, such that
\[
  \sum_{i=1}^j c_i\ge j(j+1)/2\qquad (1\le j\le m).
\]
For \(0\le x<y\) and \(N\ge x+y+m\), put \(P=\prod_i[x+c_i]G(N,y)\), \(Q=\prod_i[y+c_i]G(N,x)\). Then
\[
 P\succeq Q.
\]
Equality holds exactly when \(N=x+y+m\) and \(c_i=i\) for every \(i\). Moreover \(P\succeq q^hQ\) exactly for the nonnegative integer shifts \(0\le h\le(y-x)(N-x-y-m)\). The empty product is allowed.

**Proof.** Induct on \(m\). The empty product is the first lemma, with equality at the symmetric boundary and strictness otherwise by degree. For the flag \(c=(1,\ldots,m)\), cancel the common positive polynomial \([m]!\) from the identities (we use these identities to multiply a known inequality, not to infer positivity after division):
\[
 \prod_{i=1}^m[x+i]=[m]!G(x+m,m).
\]
The sharp arbitrary-top theorem of the companion, with \(a=x+m,b=y+m,k=\ell=m\), yields the flag inequality and its equality at \(N=x+y+m\).

Every allowed sorted integer vector can be obtained from the flag by increasing coordinates and balancing two coordinates \(u<v-1\) to \(u+1,v-1\), without leaving the prefix-sum domain. Here are details. First increase the largest flag coordinate by the total excess of the desired sum. The resulting sorted vector \(v\) has the same sum as the target \(w\), and every prefix sum of \(v\) is at most that of \(w\). While they differ, take the first index \(i\) of difference. Then \(v_i<w_i\); take the first \(j>i\) where the prefix difference \(\sum_{t\le j}(w_t-v_t)\) returns to zero. Thus \(v_j>w_j\ge w_i>v_i\). Transfer one unit from \(v_j\) to \(v_i\), and sort. The prefix sums before sorting still do not exceed those of \(w\), since the difference was at least one between \(i\) and \(j-1\); sorting can only decrease prefix sums. The sum of squares strictly decreases, so the procedure ends at \(w\). Both increasing a coordinate and balancing a pair weakly increase the minimum sum of any \(j\)-subset: for a subset containing the decreased coordinate but not the increased one, replace the former by the latter before the move, reducing its old sum by at least two; all other cases are immediate. Thus the original flag lower bounds persist at every step. Deleting any coordinates also preserves the prefix inequalities for the smaller vector, since its minimum \(j\)-subset sum cannot decrease.

Write \(D=P-Q\) for the current vector. If we increase a coordinate \(c\) by one, then the increment in \(D\) is
\[
 q^{x+c}\left(P'-q^{y-x}Q'\right),
\]
where \(P',Q'\) use the remaining \(m-1\) coordinates and the same \(N,x,y\). For balancing \(u<v-1\), the elementary identity
\[
 [x+u+1][x+v-1]-[x+u][x+v]=q^{x+u}[v-u-1]
\]
gives the increment \(q^{x+u}[v-u-1](P'-q^{y-x}Q')\), now for the remaining \(m-2\) coordinates. By induction the shorter vector satisfies the theorem. Its degree gap is at least \(y-x\) (respectively \(2(y-x)\)), so the shift lemma gives positivity of both increments. Each increment is nonzero because \(P'\) has constant term one and \(y-x>0\). The flag start and strict increments give the exact equality condition at the boundary, and above the boundary strictness follows from degree. The displayed shift range follows from the shift lemma and the exact degree gap, which is positive or zero as claimed. This finishes the induction.

## 2. Arbitrary multi-factor products: sharp weighted threshold

Let \(k_1,\ldots,k_m\) be positive, \(K=\sum k_i\), \(M=\max k_i\), \(S=\sum k_i^2\), and
\[
 L=\prod_iG(a,k_i)G(N,b-\ell),\qquad R=\prod_iG(b,k_i)G(N,a-\ell)
\]
for \(M\le a<b,\ 0\le\ell\le a,\ N\ge b-\ell\). Put \(d=b-a\), \(s=N-a-b-K+2\ell\), \(F=\prod_i[k_i]!\). The degree gap is \(ds\).

**Theorem 2.** If
\[
 \ell\ge T:=\frac{K^2+S}{2K},\qquad s\ge0,
\]
then \(FL\succeq FR\), including \(FL\succeq q^h FR\) for \(0\le h\le ds\). This is the exact universal threshold in the following sense: for fixed positive lower indices and a fixed nonnegative integer offset \(\ell<T\), there exist arbitrarily large \(a\), \(b=a+1\), and \(N=a+b+K-2\ell\) where even the scalar comparison at \(q=1\) fails. Consequently the condition \(\ell\ge\lceil T\rceil\) is necessary and sufficient for uniform factorial-weighted coefficientwise positivity over all admissible \(a,b,N\) with \(s\ge0\), and for uniform scalar positivity at every real \(q\ge0\) in the same domain. For \(m\ge2\) the weighted difference is strict throughout its positive region.

**Proof.** Set \(x=a-\ell,y=b-\ell\), so \(N=x+y+K+s\). The \(K\) integer offsets
\[
 c_{ij}=\ell-k_i+j\quad(1\le j\le k_i)
\]
are positive since \(T\ge M\): indeed \(K^2+S-2KM=(K-M)^2+(S-M^2)\ge0\). All their ranges end at \(\ell\), and therefore adjacent entries in the sorted multiset differ by at most one. For sorted entries \(c_{(j)}\), the sequence \(c_{(j)}-j\) is nonincreasing. Its total is
\[
 \sum_j(c_{(j)}-j)=K\ell-(K^2+S)/2\ge0.
\]
Hence all its prefix sums are nonnegative. Now
\[
 \prod_{i,j}[x+c_{ij}]=F\prod_i G(a,k_i),
\]
and similarly for \(b\). Theorem 1 proves the result and shift range. For \(m\ge2\), the offset multiset contains the repeated value \(\ell\), so is not a flag; strictness follows. Evaluation at real \(q\ge0\) and \(F(q)>0\) gives scalar positivity.

For sharpness let \(b=a+1=r\), \(N=a+b+K-2\ell\), and take \(r\) large enough for all admissibility conditions. At \(q=1\), cancellation of factorials yields
\[
 \frac L R=\frac{(r+K-\ell)\prod_i(r-k_i)}{r^m(r-\ell)}.
\]
The monic numerator and denominator have the same coefficient \(-\ell\) of \(r^m\); the coefficient of \(r^{m-1}\) in their difference is
\[
 \sum_{i<j}k_ik_j-K(K-\ell)=K\ell-(K^2+S)/2<0.
\]
The difference is therefore negative for all sufficiently large \(r\). This also covers offsets below \(M\), since we only used positivity of \(r-k_i\) for large \(r\). 

**Important distinction.** We have not canceled \(F\) in coefficientwise order. Multiplication by a positive polynomial is not order-reflecting. The unweighted coefficientwise theorem for general \(k_i\) at the sharp \(T\) remains open.

**Corollary 2a (all lower indices one).** If \(k_i=1\) for every \(i\), then \(F=1\), \(T=(m+1)/2\). Thus the exact uniform coefficientwise threshold is \(\ell\ge\lceil(m+1)/2\rceil\), rather than the previous sufficient \(\ell\ge m\). All admissible shifts \(0\le h\le ds\) are included. Below the threshold the universal assertion fails, not necessarily every individual instance. For a persistent fixed-instance obstruction take \(a=\ell=2,b=3,N\ge1\). For \(m\ge4\), the \(q^3\) coefficient of \((1+q)^m[N]-(1+q+q^2)^m\) is at most \(1+m-\binom m2<0\), independently of \(N\), using \([N]\preceq1+q+q^2+\cdots\).

**General unweighted region and necessary conditions.** For all positive lower indices, \(\ell\ge K,s\ge0\) implies \(L\succeq R\). Use Agent7's positive Pascal product linearization \(\prod_iG(n,k_i)=\sum_{u\le K}A_u(q)G(n,u)\), independent of \(n\), with nonnegative coefficients. Apply the single-factor arbitrary-top theorem to each term, using \(\ell\ge K\ge u\) and \(N\ge a+b+u-2\ell\). Degree and symmetry give all shifts. A necessary condition is \(s\ge0\); for \(m\ge2\), also \(\ell>M\). To see the latter, use the formal-series ratio
\[
 L/R=\prod_{r=a+1}^b
 \frac{(1-q^{r+N-a-b+\ell})\prod_i(1-q^{r-k_i})}
 {(1-q^r)^m(1-q^{r-\ell})}.
\]
All exponents are positive in the stated domain. If \(\ell<M\), the first numerator exponent \(a+1-M\) or smaller is below every denominator exponent. If \(\ell=M\), cancel one maximal numerator sequence against the shifted denominator; the remaining positive lower index gives an exponent less than \(a+1\), again below all denominator exponents. Thus \(L/R\), and hence \(L-R\), has a negative first nonzero coefficient beyond its constant term. For \(m=1\), the earlier single-factor theorem gives the exact threshold including equality cases.

## 3. Exact unweighted threshold for two lower indices equal to two

**Theorem 3.** For \(k_1=k_2=2\), \(2\le a<b\), \(0\le\ell\le a\), \(N\ge b-\ell\), the unweighted comparison \(L\succeq R\) holds **if and only if** \(\ell\ge3\) and \(N\ge a+b+4-2\ell\). It is always strict in the positive region, and includes exactly the shifts \(0\le h\le ds\).

**Proof.** Necessity was established above. For \(\ell\ge4\), the general unweighted region suffices. For \(\ell=3\), at the boundary \(N_0=a+b-2\) we have the exact polynomial identity
\[
 q^3\{G(a,2)^2G(N_0,b-3)-G(b,2)^2G(N_0,a-3)\}
 =G(a,2)G(N_0+1,b-2)-G(b,2)G(N_0+1,a-2).
\]
The right-hand side is positive and nonzero by the single-factor theorem (\(k=\ell=2\), slack one). Multiplication by a monomial is order-reflecting, so this gives strict positivity at the new boundary.

For completeness let \((q)_n=\prod_{i=1}^n(1-q^i)\), \(C=(q)_{N_0}/((q)_2^2(q)_{a-3}(q)_{b-3})\). The left difference without \(q^3\) is \(C(f(a)-f(b))\), where
\[
 f(n)=\frac{(1-q^{n-1})(1-q^n)}{(1-q^{n-2})(1-q^{n+1})}
 =1+\frac{q^{n-2}(1-q)(1-q^2)}{(1-q^{n-2})(1-q^{n+1})}.
\]
The identity
\[
 \frac{u}{(1-u)(1-cu)}-\frac{v}{(1-v)(1-cv)}
 =\frac{(u-v)(1-cuv)}{(1-u)(1-cu)(1-v)(1-cv)}
\]
with \(u=q^{a-2},v=q^{b-2},c=q^3\) yields
\[
 L-R=\frac{q^{a-2}(1-q^{b-a})}{1-q^{a+1}}\,
 G(b,2)G(N_0+1,a-2).
\]
The ratio of the two single-factor products on the right of the proposed identity telescopes to \((1-q^{b+1})/(1-q^{a+1})\), giving the claimed identity exactly.

For \(N\ge N_0\), use \(G(N+1,r)=G(N,r)+q^{N+1-r}G(N,r-1)\) to increment the difference at \(\ell=3\). The increment is \(q^{N+1-b+3}(L'-q^dR')\) where \(L',R'\) are the products at offset four and top \(N\). If \(a=3\), \(R'=0\) and the increment is nonnegative. Otherwise \(\ell'=4\le a\), and \(N\ge a+b-2\) gives slack at least two at offset four. The general unweighted region and the shift lemma imply the increment is nonnegative. Thus strict positivity at the boundary propagates to all \(N\). For \(\ell\ge4\), strictness follows already from the \(u=2\) summand of the positive product expansion of \(G(n,2)^2\): this term has coefficient one (equal two-dimensional subspaces), and has strictly positive slack \(s+2\) in the single-factor comparison. Other terms are nonnegative. Finally the shift lemma and degree give the exact shift range.

## 4. Replay and frontier

The accompanying diagnostic performs 11,124 prefix-majorization comparisons, 29,664 shift comparisons, 544 factorial-weighted comparisons, 1,513 two-factor threshold comparisons, 20 boundary identity checks, and five fixed-instance persistent obstructions; all PASS. The proofs do not depend on these finite ranges.

The open companion frontier is the sharp unweighted coefficientwise multi-factor comparison for general \(k_i\) when \(\lceil T\rceil\le\ell<K\). The scalar/weighted theorem establishes the correct uniform lower threshold but not the missing order-reflection step. Distinguish this frontier from the complete original Amdeberhan–Callan two-factor candidate, which retains independent A ACCEPT and needs B and final priority disposition.
