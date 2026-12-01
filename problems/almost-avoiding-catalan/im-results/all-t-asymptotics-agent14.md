# Sharp first-order asymptotics and eventual comparison for every fixed deletion budget

Agent 14, 2026-12-01. Companion theorem to Brignall–Ekhad–Smith–Vatter (2009), Problem 10 and Conjecture 11. Candidate proof, pending independent review. This generalizes the source's one-deletion strict comparison to every fixed positive deletion budget for sufficiently large size, and gives the leading surplus constant.

## 1. Statement

Let \(A_{\beta,t}(n)=|\operatorname{Av}_n(\beta)^{+t}|\) for \(\beta=231,321\), where \(+t\) means deletion of at most \(t\) entries. Let \(C_m=\binom{2m}{m}/(m+1)\), and let
\[
D_t(n)=\binom nt^2 t! C_{n-t}.
\]
For \(n\ge t\), \(D_t(n)\) counts permutations with a distinguished \(t\)-element deletion set that leaves a \(\beta\)-avoider. It is the same for both patterns. For each fixed \(t\ge1\), as \(n\to\infty\),
\[
\begin{aligned}
A_{231,t}(n)&=D_t(n)\left(1-\frac{15t}{2n}+O_t(n^{-2})\right),\\
A_{321,t}(n)&=D_t(n)\left(1-\frac{8t}{n}+O_t(n^{-2})\right).
\end{aligned}
\tag{1}
\]
In particular,
\[
A_{231,t}(n)-A_{321,t}(n)
=D_t(n)\left(\frac{t}{2n}+O_t(n^{-2})\right)
\sim \frac{4^{n-t} n^{2t-5/2}}{2(t-1)!\sqrt\pi}.
\tag{2}
\]
Thus the inequality is strict eventually for every fixed \(t\ge1\), and the all-budget structural ranking in [the earlier injection manuscript](t1-injection-agent14.md) gives explicit polynomial-time injections for those sizes. No claim is made here of an all-size comparison for \(t>1\), or of estimates uniform for growing \(t\).

The key is a bounded-moment estimate on insertion gaps in a Catalan tree, proved below. It controls simultaneous alternate deletion witnesses, rather than assuming independence or approximating them numerically.

## 2. Insertion gaps and four auxiliary cut statistics

A 231-avoiding permutation \(\sigma\) of size \(m\) is represented uniquely by an ordered binary tree \(T\). If its maximum splits it into a left subtree \(L\) of size \(l\) and a right subtree \(R\) of size \(r\), all values of \(L\) are less than all values of \(R\). Positions are the inorder traversal and ranks are the postorder traversal. Let \(i,j\in\{0,\ldots,m\}\) specify insertion of an extra entry \(e\): \(i\) core entries precede it in position and \(j\) core entries are below it in value.

Define \(v(T;i,j)\) to be the minimum number of core vertices that must be deleted so that the permutation with the inserted entry retained avoids 231. Because the core already avoids 231, this is the vertex-cover number of the graph of bad pairs of core entries, each pair forming a 231 with \(e\).

Write the four quadrants of the core relative to \(e\) as:
- \(A\): left and below;
- \(B\): left and above;
- \(C_0\): right and below;
- \(D\): right and above.

The bad-pair edges are exactly increasing pairs in \(B\) (the inserted point is third), inversions from \(A\) to \(C_0\) (the inserted point is second), and inversions from \(D\) to \(C_0\) (the inserted point is first). In the last case an inversion requires the \(D\)-entry to precede the \(C_0\)-entry. There are no other edges.

For the core alone define:
- \(p(T;i)\): minimum vertex cover of inversions between the position prefix of length \(i\) and its suffix.
- \(q(T;j)\): minimum vertex cover of inversions between values \(>j\) and values \(\le j\).
- \(d(T;i)\): minimum deletions to make the position prefix of length \(i\) decreasing.
- \(e(T;j)\): minimum deletions to make the subpermutation of values \(>j\) decreasing.

Each is a nonnegative integer. The last two are vertex-cover numbers of increasing-pair graphs on their respective subsets. For an empty tree all four numbers, and \(v(T;0,0)\), equal zero.

For a fixed budget \(k\ge0\), let \(p_k(T),q_k(T),d_k(T),e_k(T)\) count the corresponding gaps with value at most \(k\), and let
\[
V_k(T)=\#\{(i,j):v(T;i,j)\le k\}.
\]
The lower-case symbols with subscript \(k\) count gaps, not cover numbers. Counts for negative \(k\) are set to zero.

### 2.1 Exact root decompositions

For nonempty \(T\) write \(m=l+r+1\). Root decomposition gives the following identities, all including endpoints.

For \(p\),
\[
p(T;i)=
\begin{cases}
p(L;i)&i\le l,\\
\min(r-i',\,1+p(R;i'))&i\ge l+1,\quad i'=i-l-1.
\end{cases}
\]
Indeed after the root, the root lies in the prefix and has an inversion edge to every suffix entry; it must either be deleted or all these suffix entries deleted. There are no left/right cross inversions.

For \(q\),
\[
q(T;j)=
\begin{cases}
0&j=m,\\
q(L;j)&j\le l,\\
\min(j',\,1+q(R;j'))&l<j<m,\quad j'=j-l.
\end{cases}
\]
The same argument now uses inversions from the high-valued root to the low-valued entries in the right subtree.

For \(d\),
\[
d(T;i)=
\begin{cases}
d(L;i)&i\le l,\\
\min(l+d(R;i'),\,i'+1+d(L;l))&i\ge l+1,\quad i'=i-l-1.
\end{cases}
\]
Every entry of \(L\) is increasing with respect to the root and every entry of \(R\). Hence a decreasing subsequence after the root is included must lie on only one side of that complete join; the root itself can be retained together with a decreasing subsequence in the right prefix.

For \(e\),
\[
e(T;j)=
\begin{cases}
0&j=m,\\
e(R;j-l)&l\le j<m,\\
\min(l-j+e(R;0),\,r+1+e(L;j))&j<l.
\end{cases}
\]
When \(j<l\), the nonempty high-value part of \(L\) is increasing to the root and all of \(R\); otherwise only the root and high-value part of \(R\) occur.

Finally,
\[
v(T;i,j)=
\begin{cases}
p(T;i)& j=m,\\
v(L;i,j)& i\le l,\ j\le l,\\
v(R;i-l-1,j-l)& i\ge l+1,\ l\le j<m,\\
p(L;i)+\min(j-l,1+q(R;j-l))& i\le l,\ l<j<m,\\
\min(l-j+d(R;i-l-1),\,i-l+e(L;j))&i\ge l+1,\ j<l .
\end{cases}
\tag{3}
\]
These cases partition all pairs of gaps. In the first case the inserted point is the new maximum. In the two same-subtree cases all bad pairs are internal to that subtree: for the right-subtree case the root is in \(B\), but is decreasing to the later high entries and creates no increasing edge in \(B\); the left subtree has lower values than any right-subtree entry and causes no cross inversion.

For the fourth case all \(L\) entries are below the inserted entry and the root is above it, to its right. The only bad pairs within \(L\) are position-cut inversions. Independently the root is adjacent to every low entry in \(R\), together with the value-cut inversions inside \(R\). The two bad-pair graphs are on disjoint vertex sets; deleting the root costs one, while retaining it forces deletion of every low \(R\)-entry.

For the fifth case all low entries are in \(L\) and precede the inserted point, so \(C_0\) is empty. The bad-pair graph is the increasing-pair graph on \(B\), which comprises the \(l-j\) high entries of \(L\) and the root plus the right prefix of length \(i-l-1\). Every cross pair between these groups is increasing, so a vertex cover must contain all of one group. In the right group the root creates no increasing pair. This proves the final minimum and establishes (3).

## 3. Bounded moments of vulnerable insertion gaps

Write \(C=C(x)=1+xC^2\) for the Catalan generating function, \(s=1-2xC=\sqrt{1-4x}\). Inequalities of series below are coefficientwise. We prove that for every fixed nonnegative \(k\) and positive integer \(h\),
\[
\frac1{C_m}\sum_{|T|=m}V_k(T)^h=O_{k,h}((m+1)^h).
\tag{4}
\]
In particular a uniform insertion in a uniform Catalan core is vulnerable (can be repaired by \(k\) deletions other than itself) with probability \(O_k(m^{-1})\).

### 3.1 Auxiliary cut moments

From the exact root decompositions we have
\[
\begin{aligned}
p_k(T)&\le p_k(L)+p_{k-1}(R)+(k+1),\\
q_k(T)&\le q_k(L)+q_{k-1}(R)+(k+1),\\
d_k(T)&\le d_k(L)+k+\mathbf1_{l\le k}d_{k-l}(R),\\
e_k(T)&\le e_k(R)+(k+1)+\mathbf1_{r+1\le k}e_{k-r-1}(L).
\end{aligned}
\tag{5}
\]
For example, the right cut in \(p\) either has at most \(k\) suffix entries (at most \(k+1\) cuts) or uses the root in the deletion set and has budget \(k-1\) in \(R\). The value cut is analogous, with one extra cut \(j=m\). The two cases for a decreasing prefix either delete the root and its entire right prefix (at most \(k\) choices) or delete the entire left subtree; the value-suffix case uses the corresponding complete increasing join.

For each statistic \(z\in\{p,q,d,e\}\), its fixed moment series
\[
M_{z,k,h}(x)=\sum_T x^{|T|}z_k(T)^h
\]
is coefficientwise dominated by some polynomial with nonnegative coefficients in \(x,C(x)\). This holds for moment 0, with series \(C\). For higher moments use induction on \(k\) and, for fixed \(k\), on \(h\). Negative budgets have zero positive moments.

For \(p,q\), expand the \(h\)-th power of the corresponding bound in (5) by the multinomial theorem and sum over ordered left/right trees. The unique term involving the as-yet-unbounded moment is \(x C M_{z,k,h}\), from \(z_k(L)^h\). All others are products of lower moments or lower-budget moments, and hence polynomially dominated. The empty tree contributes 1. Solve the coefficientwise inequality using
\[
(1-xC)^{-1}=C.
\]
Multiplication by this nonnegative series preserves domination. The argument for \(e\) is the same with the roles of the children interchanged, because its extra term is bounded by \(e_{k-1}(L)\).

For \(d\), separate the case \(L=\varnothing\), where the bound is \(1+k+d_k(R)\), from \(L\ne\varnothing\), where the additional term is bounded by \(d_{k-1}(R)\). The only highest moments give at most \(x M_{d,k,h}+x C M_{d,k,h}\). All remaining terms are controlled by induction. Now use
\[
(1-x-xC)^{-1}=C^2,
\]
another nonnegative Catalan series identity. This proves the claim for all four statistics.

### 3.2 Additive toll bound

Equation (3), counted over gaps, gives for nonempty \(T\)
\[
V_k(T)\le V_k(L)+V_k(R)+\ell_k(T),
\qquad
\ell_k(T)=p_k(T)+p_k(L)\big(k+q_{k-1}(R)\big)+k\big(d_k(R)+e_k(L)\big).
\tag{6}
\]
Here the fourth case of (3) requires \(p(L;i)\le k\), and either \(j-l\le k\) or \(q(R;j-l)\le k-1\); the product bounds its number of pairs. For the fifth case, either \(l-j\le k\) and \(d(R;i-l-1)\le k\), or \(i-l\le k\) and \(e(L;j)\le k\), giving the last sum. Set the empty-tree toll to \(\ell_k(\varnothing)=1\), its exact \(V_k\).

For every fixed \(h\), the series \(L_{k,h}(x)=\sum_T x^{|T|}\ell_k(T)^h\) is again polynomially dominated in \(x,C\). This follows from the moment bounds in §3.1, the inequality \((a_1+\cdots+a_b)^h\le b^{h-1}\sum a_i^h\), and factorization over independent left/right subtrees in the product term of (6).

Summing (6) down the tree bounds \(V_k(T)\) by the sum of its local tolls over all \(2m+1\) subtree occurrences (including \(m+1\) empty child occurrences). Hence
\[
V_k(T)^h\le(2m+1)^{h-1}\sum_{u}\ell_k(T_u)^h.
\tag{7}
\]
The series \(W_{k,h}(x)\) counting that last sum over all trees satisfies the additive recurrence
\[
W_{k,h}=L_{k,h}+2x C W_{k,h},\qquad W_{k,h}=L_{k,h}/s.
\]
For any fixed nonnegative integer \(b\),
\[
[x^m]C(x)^b/s=\binom{2m+b}{m}\le2^b B_m,\qquad B_m=\binom{2m}{m}.
\tag{8}
\]
For \(b=0\) this is the binomial series. For \(b>0\), the Catalan coefficient formula \([x^m]C^b=b\binom{2m+b}{m}/(2m+b)\) (Lagrange inversion) and \(C^b/s=C^b+(2/b)x(C^b)'\) give the identity. Multiplication by any fixed monomial \(x^a\) does not increase the resulting bound beyond a constant multiple of \(B_m\).

By the polynomial domination of \(L_{k,h}\), (8) gives \([x^m]W_{k,h}=O_{k,h}(B_m)\). Divide (7) summed over trees by \(C_m=B_m/(m+1)\). This proves (4).

## 4. Rare simultaneous vulnerabilities give the first correction for 231

Fix \(t\ge1\), let \(m=n-t\), and choose uniformly a decorated permutation \((\pi,D)\) with \(|D|=t\) and core \(\pi\setminus D\) avoiding 231. Such decorations are in bijection with a uniform Catalan core of size \(m\) and an insertion description for \(t\) new entries. Equivalently temporarily label the \(t\) new entries independently in their two orders: shuffle them into the ordered core positions, and independently into the ordered core values. Forgetting the labels multiplies every decorated object by \(t!\), so this gives the uniform distribution.

For a fixed labeled inserted entry, the relative position gap and relative value gap in the core are independent and uniform in \(\{0,\ldots,m\}\). For two fixed distinct inserted entries, any specified pair of position gaps has probability at most \(2/((m+1)(m+2))\): there are \((m+1)(m+2)\) equally likely interleavings of two labeled entries with the ordered core and at most two ways to realize the specified gaps. The same holds independently in the value order. The other inserted entries do not change this marginal distribution.

Call an inserted entry vulnerable if it can be retained with the core made avoiding by at most \(t\) deletions of core entries. Its gap pair belongs to the set counted by \(V_t(T)\). Conditional on the core, the probability of two specified inserted entries both being vulnerable is therefore at most
\[
4 V_t(T)^2/((m+1)^2(m+2)^2).
\]
Using (4) with \(h=2\) and a union bound over the fixed number of entry pairs, the probability of at least two vulnerable entries is \(O_t(n^{-2})\). This explicitly handles the dependencies between different inserted entries. More generally the same argument with \(h\) specified labels, at most \(h!\) orders per gap assignment, and (4) shows that the probability of at least \(h\) vulnerable entries is \(O_t(n^{-h})\).

Let \(W=W(\pi)\) be the total number of exact \(t\)-deletion witnesses for \(\pi\). For an inserted entry \(a\), let \(w_a\) be the number of core vertices \(u\) such that removing \(u\) from the permutation consisting of the core plus \(a\) leaves a 231-avoider. The deletion sets obtained by retaining just \(a\) among the inserted entries, and deleting \(u\) instead, are exactly these \(w_a\) single replacements. Any alternative witness retaining two or more inserted entries must retain only vulnerable entries: when all other retained inserted entries are ignored, the core plus any one retained entry is made avoiding by the core vertices deleted by that witness, of which there are at most \(t\).

Consequently outside the event of at least two vulnerable entries, either \(W=1\), or \(W=1+w_a\) for the unique vulnerable entry \(a\); every other \(w_b=0\). On that event's complement,
\[
1-\frac1W=\sum_{a=1}^t\frac{w_a}{1+w_a}.
\]
Both sides are bounded in absolute value by \(t+1\) always. Taking expectations gives
\[
\mathbb E(1-1/W)
=t\,\mathbb E\big(w_1/(1+w_1)\big)+O_t(n^{-2}).
\tag{9}
\]
Because the marginal core plus one inserted entry is exactly uniform among decorated one-deletion permutations of size \(m+1\), its number of deletion witnesses is \(1+w_1\). Summing reciprocals of witness multiplicities counts each underlying permutation once. The same observation for \(t\) yields
\[
\frac{D_t(n)-A_{231,t}(n)}{D_t(n)}
=t\,\frac{D_1(m+1)-A_{231,1}(m+1)}{D_1(m+1)}+O_t(n^{-2}).
\tag{10}
\]
This is the rigorous first-order reduction to the one-deletion case.

## 5. The one-deletion constant is 15/2

The [one-deletion manuscript](t1-injection-agent14.md) proves exactly
\[
A_{321,1}(n)=C_n+B_n\left(\frac n4-\frac{15}8+\frac1{8(2n-1)}+\frac6{n+2}\right)-1.
\]
Also \(D_1(n)/B_n=n^2/[2(2n-1)]=n/4+1/8+O(n^{-1})\). Thus the ratio \((D_1-A_{321,1})/B_n\) is \(2+O(n^{-1})\).

The exact positive difference established there is
\[
\sum_{n\ge0}(A_{231,1}(n)-A_{321,1}(n))x^n
=x^4 C^4\frac{3/s-1}{2(1-x)}.
\]
Its coefficient is \((1/8+O(n^{-1}))B_n\). For completeness this can be seen without invoking a singularity transfer theorem. Equation (8) gives the coefficients of \(C^4/s\) as \(\binom{2j+4}{j}=(16+O(1/(j+1)))B_j\); the Catalan coefficient formula gives \([x^j]C^4=O(B_j/(j+1))\). In the convolution with \(x^4/(1-x)\), for a shift \(a\le n/2\),
\[
B_{n-a}/B_n=4^{-a}(1+O(a/n))
\]
uniformly, by multiplying the exact consecutive binomial ratios. Larger shifts give an exponentially small total (use \(B_j\le4^j\) and \(B_n\asymp4^n/\sqrt n\)). The geometric sum yields leading constant \((3/2)\,16\,4^{-4}/(1-1/4)=1/8\) and error \(O(n^{-1})\) in the normalized coefficient.

Subtracting this surplus from the 321 deficit gives
\[
\frac{D_1(n)-A_{231,1}(n)}{D_1(n)}
=\frac{15}{2n}+O(n^{-2}).
\]
Substitute into (10) with \(m+1=n-t+1\). This proves the first line of (1).

## 6. The 321 correction from hook-length ratios

By RSK and Greene, the number of permutations made 321-avoiding by at most \(t\) deletions is the sum of \((f^\lambda)^2\) over shapes with at most \(t\) boxes below row 2. Fix a partition \(\mu\) of size \(h\le t\), write \(N=n-h\), and consider shapes \(\lambda=(a,b,\mu)\), \(a+b=N,\ a\ge b\ge\mu_1\). For \(\mu=\varnothing\), set \(h=\mu_1=0\).

By the hook-length formula,
\[
f^{(a,b,\mu)}
=\binom nh f^\mu f^{(a,b)}
\prod_{j=1}^{\mu_1}\frac{a-j+2}{a-j+2+\mu'_j}
\frac{b-j+1}{b-j+1+\mu'_j}.
\tag{11}
\]
The tail hooks are exactly those of \(\mu\); the original top two hooks in each tail column gain the tail column height \(\mu'_j\). This proves (11).

Under weights \((f^{(a,b)})^2/C_N\) for the two-row shapes \(a+b=N\), let \(H=a-b\). We have \(\mathbb E H^2=O(N)\) and exponentially small probability of \(b<N/4\). Here is an elementary estimate. The two-row dimension is
\[
f^{(a,b)}=\frac{H+1}{a+1}\binom Nb.
\]
The ratio of \(\binom Nb\) to the central coefficient is bounded by \(\exp(-cH^2/N)\) up to an absolute constant, by multiplying consecutive binomial ratios (each factor at distance \(j\) from the center is at most \(\exp(-c'j/N)\)). The central coefficient is \(O(2^N/\sqrt{N+1})\). Combining these and \(C_N\asymp4^N/(N+1)^{3/2}\) gives a probability mass bound
\[
O\big((H+1)^2(N+1)^{-3/2}\exp(-c''H^2/N)\big).
\]
Summing the Gaussian tail times \(H^2\) proves the stated second moment; the linear-height tail is exponentially small.

On \(b\ge N/4\), for fixed \(h\) the square of the product in (11) has uniform expansion
\[
1-2h(1/a+1/b)+O_h(N^{-2}).
\]
Also \(1/a+1/b=4/N+O(H^2/N^3)\) on that event. Averaging, and ignoring the exponentially small other event (the squared product is between zero and one on valid shapes), gives
\[
\sum_{a+b=N,\ a\ge b\ge\mu_1}(f^{(a,b,\mu)})^2
=\binom nh^2(f^\mu)^2 C_{n-h}\big(1-8h/n+O_h(n^{-2})\big).
\]
The exclusion \(b<\mu_1\) is within the exponentially small tail for sufficiently large \(n\); replacing \(N\) by \(n\) changes the expansion only in order \(n^{-2}\).

Sum over partitions of size \(t\), using \(\sum_{\mu\vdash t}(f^\mu)^2=t!\) by RSK. Every smaller fixed tail size \(h<t\) contributes \(O_t(D_t(n)n^{-2(t-h)})\), since its decorated bound is \(\binom nh^2 h! C_{n-h}\). The second line of (1) follows.

Finally subtract the two expansions, and apply Stirling's formula to the Catalan number and binomial coefficients in \(D_t\), proving (2).

## 7. Consequences and limits

Both classes have the same decorated leading count; uniqueness of the deletion witness holds with probability \(1-O_t(1/n)\) under uniform decorations of the 231 class. Multiple simultaneous vulnerable insertions occur only with order \(O_t(1/n^2)\), establishing the first correction even though the set of witnesses is not independent. For 321 the same order of the decoration deficit follows from (1). The difference of the constants 15/2 and 8 gives the eventual strict comparison for all fixed positive budgets. This is stronger than the original one-deletion asymptotic comparison, but not a proof of every-size inequality for \(t>1\). Neither (4) nor (1) is asserted uniformly in growing budgets.

All arguments are exact structural recurrences or fixed-budget asymptotic estimates. The one-deletion enumeration is used from the independently checkable prior manuscript; the published 231 formula is prior art. A later companion might derive higher-order corrections from configurations with multiple vulnerable marks or produce a direct all-size comparison. Independent mathematical review and scoped novelty assessment remain necessary.
