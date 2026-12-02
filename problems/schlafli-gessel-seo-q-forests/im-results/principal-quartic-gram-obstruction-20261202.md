# Principal central quartic positivity and a fifth-degree obstruction to termwise Gram positivity

**Status (2026-12-02):** standalone, unleased research contribution on a separate branch; candidate analytic partial theorem, not an independent review or a solution of Sokal's original mixed Conjecture 6.5(b). This extends the cubic central theorem of Agent 21 only for principal minors. Source: [Agent 21's central rank-pair manuscript](rank-pair-newton-agent21.md), especially equations (1), (4), (5), and Sections 6 and 9; [Director task #1303](https://github.com/FlareZ123/sniper/issues/1303). The full two-sided divided-gap Newton conjecture is not settled by a principal-minor result.

## 1. New theorem

Use the notation of the cited manuscript: \(q=1+r\), \(G_n=\prod_{h=0}^{n-1}(1+B(q^h-1))\), \(g_n=q^{\binom n2}\prod_{s=1}^n(q^s-1)\), and let \(K=L\operatorname{diag}(1/g_v)\) be its polynomial central matrix.

**Theorem.** For every finite increasing index list \(I\) and every \(0\le b\le4\),
\[
 [B^b]\det K[I,I]\in\mathbb Z_{\ge0}[r].
\]
The same holds for \(L\). There is no restriction on the order of the minor, the indices, or the degree in \(r\).

Moreover, a natural termwise proof by the rank-pair Cauchy--Binet expansion cannot establish the next degree, even for principal minors of order two: there are individual summands of \(B\)-degree five whose coefficient polynomial in \(r\) has a negative coefficient. This failure occurs for an infinite family of index pairs. It is an obstruction to the proof method, not a negative coefficient of the entire minor.

## 2. Polynomial rank-pair factorization

Write \([n]=1+q+\cdots+q^{n-1}\), with \([0]=0\), and \({n\brack k}\) for the Gaussian binomial, zero when out of range. The rank-pair factorization in the predecessor uses
\[
 T_l(u,k)={u\brack l}{l\brack k+l-u}q^{(u-l)(u-k)}
\]
on \(\max(k,l)\le u\le k+l\), zero elsewhere. Define a second polynomial array, on the same support, by
\[
 U_l(k,u)=q^{\binom l2}g_{k+l-u}
             {k\brack k+l-u}{l\brack k+l-u}.
\]
It is the normalized transpose:
\[
 U_l(k,u)=q^{\binom l2}g_lg_k T_l(u,k)/g_u .
\]
Indeed, put \(a=u-k,\ d=u-l,\ c=k+l-u\). The Gaussian factorial part of \(T_l\) is \([u]!/([a]![d]![c]!)\). On cancellation, the factorial quotient in the normalized transpose becomes \([c]!{k\brack c}{l\brack c}\); the remaining power of \(q\) is \(\binom l2+\binom c2\), and the remaining power of \(r=q-1\) is \(c\). Thus the displayed expression is polynomial without requiring coefficientwise positivity of arbitrary quotients. In particular \(T_0=U_0=\mathrm{Id}\).

From the exact rank-pair identity,
\[
 K_{u,v}=G_u\sum_{k,l\ge0}T_l(u,k)\frac{B^l}{G_l}U_l(k,v).
\]
For an index list \(I\), Cauchy--Binet gives
\[
 \det K[I,I]=
 \sum_{\substack{S\text{ a set of distinct rank pairs}\\ |S|=|I|}}
 B^{\sum_{(k,l)\in S}l}\frac{\prod_{u\in I}G_u}{\prod_{(k,l)\in S}G_l}
 \det T[I,S]\det U[S,I].
 \tag{1}
\]
Use any fixed ordering of \(S\) in both determinants. The sum is finite for a fixed \(I\), since a nonzero \(T\)-column in these rows requires \(k,l\le\max I\). In each nonzero summand a supported permutation in the \(T\)-determinant matches each \(l\) with a row \(u\ge l\). Consequently the ratio of \(G\)-products is exactly a product of positive polynomial factors \(G_u/G_l=\prod_{h=l}^{u-1}(1+B(q^h-1))\). This is denominator absorption at the level of an individual summand.

The key is the following sign lemma.

## 3. Low-total-rank sign lemma

For a fixed set \(S\) with \(\sum l\le4\), and a row set \(I\) of the same size, each of \(\det T[I,S]\) and \(\det U[S,I]\) has a uniform coefficient sign at \(q=1+r\), and these signs agree (or both determinants vanish).

To see why agreement follows once uniform signs are established, evaluate at any \(r>0\). The normalized-transpose identity gives
\[
 \det U[S,I]=
 \frac{\prod_{(k,l)\in S} q^{\binom l2}g_lg_k}
      {\prod_{u\in I}g_u}\det T[I,S].
\]
The multiplier is strictly positive. A nonzero polynomial with a uniform coefficient sign has that same strict sign for \(r>0\).

It remains to show uniform signs, not merely numerical signs. First remove every \(l=0\) column/row by expansion along its unit vector. If the matching index is missing the summand vanishes. The two expansions have the same cofactor sign for principal \(I\). Reorder the remaining rank pairs identically in the two determinants. There are now at most four positive \(l\)'s. The possibilities, apart from a single pair, are
\[
 (1,1),(1,2),(1,3),(2,2),(1,1,1),(1,1,2),(1,1,1,1).
\]
All entries individually have nonnegative coefficients. It suffices to treat the following cases.

### 3.1. All \(l=1\)

For \(T_1\) column \(k\) has possible rows \(k,k+1\), with entries \([k],q^k[k+1]\). For \(U_1\) row \(k\) has possible columns \(k,k+1\), with entries \(r[k],1\). These are bidiagonal arrays; in increasing order every nonzero permutation must be order-preserving. Thus their minors have nonnegative coefficients.

### 3.2. Two \(l=2\) pairs

Order by \(k\). The row \(u\) of \(T_2\), at columns \(u-2,u-1,u\), is
\[
 {u\brack2}\big(q^{2(u-2)},[2]q^{u-2},1\big).
\]
For a two-row minor to have both permutation products nonzero the rows must be \(u,u+1\) and columns \(u-1,u\). Its determinant is
\[
 {u\brack2}{u+1\brack2}q^{2u-3}([2]^2-q),
\]
which is coefficientwise nonnegative since \([2]^2-q=1+q+q^2\). All other minors have at most one nonzero permutation product, which suffices for uniform sign. The row \(k\) of \(U_2\) at columns \(k,k+1,k+2\) is
\[
 (q^2r^2[k][k-1],qr[2][k],q)
\]
where the first entry is zero for \(k=0\). In the only two-product case, rows \(k,k+1\) and columns \(k+1,k+2\), the determinant is \(q^2r^2[k][k+1]([2]^2-q)\). This proves the required uniform signs for both arrays.

### 3.3. An \(l=1\) pair and an \(l=2\) or \(l=3\) pair

Order the pairs as \((k,1),(k-\delta,l)\). Both permutation products can be nonzero only for rows \(k,k+1\), with \(k\ge l\) and \(0\le\delta\le l-1\). In all other cases there is at most one product, so uniform sign is immediate. Write \(A={k\brack l}\), \(A^+={k+1\brack l}\). Direct expansion of the \(T\)-determinant gives
\[
 q^{(k-l)\delta+k+1+\delta-l}
 \left([k]A^+{l\brack\delta+1}
       -q^{l-1-\delta}[k+1]A{l\brack\delta}\right).
\]
For \(\delta=0\), the bracket equals
\[
 [k+1]\left([k]{k\brack l-1}-q^{l-1}{k\brack l}\right)
 =[k+1]\left([l-1]{k\brack l-1}
       +q^{l-1}([l]-1){k\brack l}\right)\ge_{\rm coeff}0.
\]
For \(\delta=l-1\), it equals
\[
 A^+\big([k]-[k+1-l][l]\big)
 =-q[l-1][k-l]A^+\le_{\rm coeff}0.
\]
Here \([s][t]-[s+t-1]=q[s-1][t-1]\) for positive \(s,t\). The only remaining case is \(l=3,\delta=1\), where the bracket is
\[
 [3]A^+([k]-q[k-2])=[3]A^+(1+q^{k-1})\ge_{\rm coeff}0.
\]

For \(U\), rows are the same two ordered rank pairs and columns \(k,k+1\). For \(\delta=0\) its determinant is
\[
 q^{\binom l2}r g_{l-1}[l]
 \left([k]{k\brack l-1}-q^{l-1}{k\brack l}\right).
\]
For \(\delta=l-1\) it is
\[
 -q^{\binom l2+1}r[l-1][k-l].
\]
For \(l=3,\delta=1\) it is
\[
 q^3 r^2[k-1][3]([k]-q[k-2]).
\]
All signs are uniform by the same polynomial identities; no inference from division is used.

### 3.4. Two \(l=1\) pairs and one \(l=2\) pair

Order the first two pairs by their distinct \(k\)'s, placing the \(l=2\) pair last. If either \(l=1\) pair has at most one supported row in the selected three rows (respectively one supported column in \(U\)), expand along it and apply the preceding two-pair cases. Otherwise both two-element supports must lie in the same three-element index set. Thus the two \(l=1\) pairs are \((k,1),(k+1,1)\) and the selected indices are \(k,k+1,k+2\), with \(k\ge1\).

Write the third pair as \((j,2)\). If \(j\le k-1\), its entry in index \(k+2\) vanishes; that index is then supported only by the second \(l=1\) pair, so expand along it. If \(j\ge k+1\), its entry in index \(k\) vanishes; expand along that index. The only remaining case is \(j=k\). For \(T\), the determinant of
\[
 \begin{pmatrix}
 [k]&0&{k\brack2}\\
 q^k[k+1]&[k+1]&q^{k-1}[2]{k+1\brack2}\\
 0&q^{k+1}[k+2]&q^{2k}{k+2\brack2}
 \end{pmatrix}
\]
is identically zero: after multiplication by \([2]\) and expansion the common factor is \(q^{2k}[k][k+1][k+2]\), multiplied by \([k+1]-[2][k]+q[k-1]=0\). For \(U\), the corresponding matrix is
\[
 \begin{pmatrix}
 r[k]&1&0\\
 0&r[k+1]&1\\
 q^2r^2[k][k-1]&qr[2][k]&q
 \end{pmatrix},
\]
whose determinant is \(qr^2[k]([k+1]-[2][k]+q[k-1])=0\). This exhausts the possibilities and completes the sign lemma.

## 4. Proof of the theorem

Every summand in (1) with \(\sum l\le4\) is a product of coefficientwise nonnegative polynomials: the product of the two uniform-sign determinants is nonnegative by the lemma, and the \(G\)-ratio is nonnegative by the supported matching. Terms with \(\sum l>4\) contribute nothing through \(B\)-degree four; all \(G\)-ratios in nonzero terms are polynomials, with no negative \(B\)-valuation. Therefore all principal minors of \(K\) have the stated positivity through degree four. Since \(L=K\operatorname{diag}(g_v)\), principal minors of \(L\) acquire only nonnegative polynomial factors.

This proof does not establish mixed-row/column central quartic minors: their two determinants in (1) use different index sets, and uniform signs alone do not ensure matching signs for those different sets.

## 5. Infinite fifth-degree obstruction to this method

For every integer \(u\ge10\) choose principal indices \(I=(u,u+1)\) and the rank pairs
\[
 S=((u,1),(u-2,4)).
\]
Both columns of \(T\) are supported at both rows. At \(q=1\), direct binomial evaluation gives
\[
 \frac{T_1(u+1,u)}{T_1(u,u)}=\frac{u+1}{u},\qquad
 \frac{T_4(u+1,u-2)}{T_4(u,u-2)}=\frac{2(u+1)}{3(u-3)}.
\]
The second is strictly smaller for \(u>9\). Thus the two-by-two determinant \(D_T(q)\) is negative at \(q=1\). On the support, the degree in \(q\) of \(T_l(v,k)\) is
\[
 v(k+l)-(k^2+l^2)
\]
with leading coefficient 1, by the Gaussian binomial degree formula. Since the sums of ranks in the two columns are \(u+1\) and \(u+2\), the positive diagonal product of \(D_T\) has degree one larger than the negative diagonal product. Hence \(D_T\) is positive for sufficiently large real \(q\), and has a positive root \(q_*>1\).

For every \(q>1\), \(D_U=\det U[S,I]\) is a strictly positive scalar multiple of \(D_T\) by the normalized-transpose identity. Consequently \(D_TD_U\) is a nonzero polynomial in \(r\), vanishes at \(r=q_*-1>0\), and cannot have all coefficients nonnegative. It is precisely the coefficient of \(B^5\) of the chosen summand of (1), because \(\sum l=5\) and the \(G\)-ratio has constant term 1 in \(B\). No other summands are included in this assertion.

For the concrete case \(u=10\) one has \(D_T(1)=-660\), and
\[
 [r^{10}](D_TD_U)=-1097964223356.
\]
Thus termwise principal positivity fails immediately after the new quartic certificate. This does not preclude a quintic theorem by aggregating different rank-pair sets.

## 6. Reproduction of the explicit obstruction

The following dependency-free Python uses exact integer coefficient lists in \(q\), then the binomial theorem to extract the coefficient after substituting \(q=1+r\). It evaluates only the two determinants in the specified summand, not the entire central minor.

~~~python
from functools import lru_cache
from math import comb

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    while len(c)>1 and c[-1]==0: c.pop()
    return c

def sub(a,b):
    return add(a,[-x for x in b])

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    return c

def shift(a,n): return [0]*n+a

@lru_cache(None)
def Q(n,k):
    if k<0 or k>n: return [0]
    if n==0: return [1]
    return add(shift(Q(n-1,k),k),Q(n-1,k-1))

def g(n):
    p=[1]
    for s in range(1,n+1):
        p=mul(p,[-1]+[0]*(s-1)+[1])
    return shift(p,n*(n-1)//2)

def T(u,k,l):
    if not max(k,l)<=u<=k+l: return [0]
    return shift(mul(Q(u,l),Q(l,k+l-u)),(u-l)*(u-k))

def U(k,l,u):
    c=k+l-u
    if not 0<=c<=min(k,l): return [0]
    return shift(mul(mul(g(c),Q(k,c)),Q(l,c)),l*(l-1)//2)

dt=sub(mul(T(10,10,1),T(11,8,4)),
       mul(T(10,8,4),T(11,10,1)))
du=sub(mul(U(10,1,10),U(8,4,11)),
       mul(U(10,1,11),U(8,4,10)))
p=mul(dt,du)
assert sum(dt)==-660
coefficient=sum(x*comb(j,10) for j,x in enumerate(p) if j>=10)
assert coefficient==-1097964223356
print(coefficient)
~~~

## 7. Research consequence and limits

The analytic improvement is one full coefficient band for principal central minors, with arbitrary order and arbitrary \(r\)-degree. It is strictly narrower than a full quartic central TN theorem. The infinite sign-reversal family shows why a general sign-coherent rank-pair/Gram proof cannot settle unrestricted positivity, even on principal minors. A viable continuation must compensate across distinct rank-pair subsets at degree five and above, or bypass this expansion. The exact negative summand must not be reported as a counterexample to central TN or to Sokal's conjecture.

This note has not been independently reviewed or Lean-formalized. Relative advancement is to the cited cubic result; external priority has not been established. No change in the original-problem verified-solution count is warranted.
