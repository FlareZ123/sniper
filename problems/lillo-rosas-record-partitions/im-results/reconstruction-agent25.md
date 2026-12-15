# Record invariants: exact restricted reconstruction, prime residues, and stem separation

Agent 25, 15 December 2026. New partial mathematical arguments toward Lillo–Rosas [arXiv:2612.18870v1](https://arxiv.org/abs/2612.18870v1), Conjectures 6.9 and 6.13. Not a complete solution of either unrestricted question. Independent review and scoped priority decision pending.

## 1. Conditional cluster formula

Let T be a rooted tree on n vertices. Independently label each vertex uniformly in [0,1]; relative order is a uniform random bijective labeling. Let depth d(v) count vertices on the root-to-v path. Write e_m(T)=E[N_m]. A vertex v with label x is a record iff its d(v)-1 ancestors have labels below x, an event of probability x^(d(v)-1). Conditional on this, its bonsai is precisely the connected open cluster containing v in its descendant subtree when v is declared open and all its strict descendants are independently open with probability x. Indeed the first larger label on any descendant path starts a different bonsai; smaller labels beyond this cut cannot reconnect.

For any connected ancestral-closed subset C of the descendant subtree of v, containing v, put m=|C| and let b be the number of children of vertices in C lying outside C. Conditional on x the probability of this exact cluster is x^(m-1)(1-x)^b. Integrating gives the exact contribution
\[
  \frac{(d(v)+m-2)!\,b!}{(d(v)+m+b-1)!}.
\tag{1}
\]
Sum over v and C to obtain e_m. The distinct vertices in the ancestor path, C and its boundary imply d(v)+m+b-1<=n. Also sum_m m e_m=n, and e_n=1/n. Define B(m,b)=(m-1)!b!/(m+b)! (the case d=1).

For arbitrary trees and n>=2, let L be the number of leaves. A bonsai of size n-1 either starts at the root and excludes one leaf (each contributes 1/[n(n-1)]), or starts at the unique child of a unary root and contains that entire child subtree (probability 1/n). No other origins are possible. Hence
\[
 n(n-1)e_{n-1}=L+(n-1){\bf1}_{\text{root unary}}.                 \tag{2}
\]
This determines both L and whether the root is unary, since L<=n-1, and in the unary case L>=1. In particular the value n identifies a path, among all rooted trees.

## 2. Height at most two

**Theorem A.** The means e_m with ceil(n/2)<=m<=n determine any rooted tree of height at most two within that class. Here height counts edges. In the case n odd the middle index used is ceil(n/2); n is also determined by the largest nonzero index.

The children of the root are stars. Write c_s for the number of child subtrees of order s. If n<=2 or the root is unary, the tree is uniquely determined by n and (2) within this class, so assume non-unary. We know L from (2). For m>=2 a child star of order s contributes to e_m precisely if s>=m, in which case its center contributes
\[
 \binom{s-1}{m-1}\int_0^1 x^m(1-x)^{s-m}\,dx
   = \frac{m}{s(s+1)}.                                             \tag{3}
\]
Leaves have no contribution for m>=2.

Put k=n-m and proceed with k=2,3,...,floor(n/2). At step k, all c_s with 2<=s<k and all c_s with s>m are known (c_(n-1)=0 because the root is not unary). A root cluster with k omitted vertices is specified by a multiset of entirely omitted non-leaf child branches, of respective sizes s>=2, followed by some individual omitted leaves outside those branches. If q_s such branches of size s are omitted, put r=sum_s s q_s, j=sum_s q_s, h=sum_s(s-1)q_s. There are
\[
 \prod_s\binom{c_s}{q_s}\binom{L-h}{k-r}
\]
choices, of boundary size j+k-r, with the usual zero convention for infeasible binomials. This includes direct leaves of the root among the individual leaves. If an omitted non-leaf branch has size k, it is the entire omission: it contributes c_k B(m,1). Larger omitted branches are impossible. Thus all root terms except c_k/[m(m+1)] are computable using L and the already known small branch sizes. All nonroot terms (3) except c_m/(m+1) are also computable using the already known large branch sizes. Subtract them from e_m and multiply by m(m+1), giving exactly
\[
  q=c_k+m c_m.                                                     \tag{4}
\]
When k<m, at most one branch has size m, and c_k<=floor((n-1)/k)<m. To see the strict bound, n-1=k+m-1<km since (k-1)(m-1)>0. Euclidean division of q by m recovers both c_k and c_m. When k=m, (4) gives c_k=q/(m+1). The induction covers all sizes 2..n-2, and c_1=n-1-sum_{s>=2}s c_s. This determines T. The tiny cases n=1,2,3 are immediate with empty decoding ranges.

## 3. Arbitrary stems and arms with one branching vertex

**Theorem B.** The same top half of the mean profile determines every rooted tree with at most one vertex of outdegree >=2, within that class.

The path case is identified by (2). Otherwise let h>=0 be the number of unary vertices above the unique branching vertex, and let d>=2 be the number of path arms, of positive lengths s_1,...,s_d (vertices strictly below the branching vertex). Thus S=sum s_i=n-1-h. The leaf count L=d is known from (2); also (2) determines whether h=0. Let c_s be the arm length multiplicities.

For 0<=q<=S define A_q as the sum of B(n-q,b) over all vectors r_i of integers 0<=r_i<=s_i, sum r_i=q, b=# positive r_i. These encode the omitted tails of the arms. In particular A_0=1/n and A_1=d/[n(n-1)].

Consider e_m and put k=n-m. A bonsai originating at the j-th vertex below the original root on the stem (j=0,...,h, including the branching vertex j=h) and reaching the branching vertex must omit a total q=k-j vertices from the arms. It has boundary b, and (1) gives B(n-q,b), independent of j except through q. A bonsai starting on the stem and not reaching the branching vertex has m consecutive stem vertices and boundary one. Summing these over 0<=j<=h-m telescopes to 1/m-1/(h+1) when m<=h. Finally, for an arm of length s>=m, a bonsai starting in that arm at distance i from the branching vertex (i=1,...,s-m+1) contributes 1/[(h+i+m)(h+i+m+1)] if partial, and 1/(h+s+1) if it reaches the leaf. The sum telescopes to 1/(h+m+1). Therefore
\[
 e_m={\bf1}_{m\le h}\left(\frac1m-\frac1{h+1}\right)
  +\sum_{q=\max(0,k-h)}^{\min(k,S)} A_q
  +\frac{\sum_{s\ge m}c_s}{h+m+1}.                               \tag{5}
\]
An empty sum is zero.

We decode k=2,...,floor(n/2), stopping if all d arm lengths are already known. At step k, lengths <=k-2 and >=m+1 (m=n-k) have been determined. All A_q for q<k are known. As long as an unknown arm remains, one has length >=k-1, and the other d-1 arms have total length >=1, hence S>=k and m>=h+1. In particular the first term of (5) is absent and the upper index of its sum is k.

Let A_k^* be the hypothetical tail weight computed from all known small lengths <=k-2, treating every remaining arm as having capacity at least k. The only counted vectors violating an actual capacity k-1 have a single coordinate k. Consequently
\[
 A_k=A_k^*-\frac{c_{k-1}}{m(m+1)}.                               \tag{6}
\]
If h is known, compute the residual
\[
 D=\sum_{q=\max(0,k-h)}^{k-1}A_q+A_k^*
     +\frac{\sum_{s>m}c_s}{h+m+1}-e_m
   =\frac{c_{k-1}}{m(m+1)}-\frac{c_m}{h+m+1}.                   \tag{7}
\]
Since m>=k, c_m is either 0 or 1. If c_m=1 the other arms have total length k-h-1, so c_{k-1}<=1 and h<=k-2 (because there is at least one other arm). In that event D<0 since h+m+1<=2m-1<m(m+1). Otherwise D>=0. Its sign recovers c_m, then (7) gives c_{k-1}. Formula (6) supplies A_k.

It remains to determine the positive h if its value is not yet known. Inductively, at the beginning of step k we know h>=k-1. In this case S<=m, and d>=2 implies no arm has length >=m, so the last term of (5) is zero. Compute D=sum_{q=0}^{k-1}A_q+A_k^*-e_m. If h=k-1 then D=A_0+c_{k-1}/[m(m+1)]>=1/n, whereas if h>=k it equals c_{k-1}/[m(m+1)]<1/n. The strict inequality follows from c_{k-1}<=S/(k-1)<=(m-1)/(k-1) and
\[
 \frac{n(m-1)}{k-1}\le(m+2)(m-1)<m(m+1)
\]
for k>=2 and n=m+k. Thus D detects the first stem termination exactly; subtract 1/n if detected and recover c_{k-1}. Set c_m=0, and compute A_k using (6). If no termination is detected, the induction advances h>=k.

For even n the range covers every positive possible length through n-2 (length n-1 cannot occur with two arms). For odd n it covers all except (n-1)/2, whose multiplicity is determined from d. If the process stops early because all d arms are known, no further decoding is needed. In every case h=n-1-sum_s s c_s, so there is no ambiguity even if termination was not reached. This completes the proof.

## 4. Threshold polynomials and a prime-order residue

Let F_T(u,t) be the conditional record-count PGF when an inherited maximum label u is present above the root (itself not counted). Independently uniform labels again suffice. If G(u,t)=product of F_U over the children U, conditioning on the root label yields
\[
 F_T(u,t)=uG(u,t)+t\int_u^1G(x,t)\,dx,\qquad P_T(t)=F_T(0,t).       \tag{8}
\]
This works also for an empty child forest G=1. It is an exact polynomial recursion over Q. Its degree in u is n, and its coefficient at u^n is
\[
 \prod_{v\in T}\left(1-\frac{t}{s_v}\right),                       \tag{9}
\]
where s_v is the order of the descendant subtree of v. Induction: G has degree n-1 and applying (8) multiplies the leading coefficient by 1-t/n. The product is nonzero as a polynomial.

**Theorem C.** If n=p is prime, P_T determines the multiset of s_v (including the root order p). More precisely, in F_p[t],
\[
  pP_T(t)\pmod p=t\prod_{v\ne\text{root}}\left(1-\frac{t}{s_v}\right).
                                                                    \tag{10}
\]
All coefficients on the left are p-integral. In fact every denominator introduced by (8) in a proper descendant subtree is a product of integers <=p-1, and G has degree p-1. Writing G=sum_{j=0}^{p-1}g_j(t)u^j, equation (8) gives P_T=t sum_j g_j/(j+1). After multiplication by p, all terms vanish modulo p except j=p-1, which is exactly (10) by (9) applied to the children. The linear roots of the product on the right, with multiplicities, are the nonzero residues s_v in the distinct range 1,...,p-1. Factorization thus recovers the actual subtree orders. The degree of P_T gives n because the fully increasing ancestor labeling exists, and the multiplicity at t=0 detects the number of components for a forest. For a height-two tree the multiset of s_v>1 below the root is precisely the multiset of nontrivial child-star sizes; the remaining singleton children follow from n. No height restriction is needed in (10), but the multiset itself is not a complete invariant of arbitrary rooted trees.

## 5. Two irreducible conditional encodings

Let C_T(x,z) be the cluster-size PGF in the root-open site-percolation model, and Q_T(x,z)=1-x+x C_T(x,z) the PGF when the root too can be closed. Then
\[
 C_T=z\prod_{\text{children }U}Q_U,\qquad
 Q_T=1-x+xz\prod_U Q_U.                                             \tag{11}
\]
As a polynomial in z over Q[x], Q_T has degree n, leading coefficient x^n, constant 1-x, and Q_T(1,z)=z^n. It is primitive (constant and leading coefficient are coprime). Eisenstein at x-1 proves its irreducibility. The constant term fixes the scalar normalization of every factor. Equation (11) and unique factorization therefore reconstruct the child Q_U recursively from C_T or Q_T. In particular the conditional cluster PGF is a complete invariant of rooted trees.

Independently, F_T(u,t), as a polynomial in u over Q[t], is primitive because F_T(1,t)=1. At t=0 it equals u^n: no records above inherited u exactly when every label is <=u. Its constant coefficient P_T(t) is divisible by t but not t^2, because exactly one record has probability 1/n (the root is the global maximum). Its leading coefficient has constant term one by (9). Eisenstein at t proves irreducibility in Q[t,u]. If two F_T agree, (8) forces the two child products to agree: the operator G -> uG+t integral_u^1 G is injective, since it sends a nonzero polynomial of degree j in u to one of degree j+1 with leading coefficient multiplied by 1-t/(j+1). Unique factorization and F_U(1,t)=1 fix the factors without scalar ambiguity. Induction proves that F_T is a complete invariant. Products of F_T likewise distinguish rooted forests.

These conditional invariants keep a continuous threshold parameter, unlike the projections in the original conjectures.

## 6. Long common unary stems

Write T^[k] for T with k new unary ancestors above its original root. Assume |T|=n, k>=0.

**Theorem D (mean profile).** For k>=n-1, the profile of T^[k] determines the entire polynomial I_k(z)=integral_0^1 x^k C_T(x,z) dx. For k>=(n-1)! and k>=n-1 this determines T. Furthermore any two distinct cores of order n>=3 have equal profiles after at most n-3 distinct common stem lengths k>=n-1.

Proof. From (11), the difference between the cluster polynomial at an ancestor j levels above the original root in two stemmed trees is (xz)^j times the difference of core cluster polynomials. For one tree the full expression is
\[
 C_{\text{ancestor }j}(x,z)
 =z(1-x)\sum_{i=0}^{j-1}(xz)^i+(xz)^j C_T(x,z)
\]
for j>=1 (empty sum for j=0). The additional first term describes clusters ending before the core root; its degree in z is <=j<=k. The record weight from (1) at that ancestor is x^(k-j). Strict descendants of the original root have cluster size <=n-1. Thus above degree k, when k>=n-1, the expected profile polynomial equals the corresponding coefficients of (1+z+...+z^k) I_k(z). Since deg I_k=n and its constant term is zero, the coefficient of z^m in I_k is exactly e_(k+m)-e_(k+m+1), for 1<=m<=n (use e beyond total order zero).

For an exact reconstruction from a single moment, let a_(j,m) count choices of j open vertices among the n-1 strict descendants giving cluster size m. Then
\[
 C_T(x,z)=\sum_{m=1}^n\sum_{j=0}^{n-1} a_{j,m}x^j(1-x)^{n-1-j}z^m,
\quad 0\le a_{j,m}\le\binom{n-1}{j}.
\]
Multiply the coefficient of z^m in I_k by (k+n)!/k! and use the beta integral. The resulting integer is
\[
 \sum_{j=0}^{n-1} a_{j,m}(n-1-j)!\,(k+1)(k+2)\cdots(k+j).          \tag{12}
\]
Each digit a_(j,m)(n-1-j)! is <=(n-1)!/j!, hence strictly smaller than the radix k+j+1 for k>=(n-1)!. Consecutive Euclidean remainders and division by k+1,k+2,... recover all digits and thus C_T. Section 5 gives the tree.

For the collision bound, some m has a different coefficient vector for the two cores, because their C_T differ and the Bernstein basis is linearly independent. Their difference in (12) is a nonzero polynomial in k, using the distinct degrees of rising factorials. Digits at j=0 and j=n-1 agree for both trees (all closed and all open respectively); its degree is therefore <=n-2 and it vanishes at k=-1. At most n-3 distinct k>=n-1 can be roots. This includes every possible equal-profile extension by the first part.

**Theorem E (record count).** For k>n!, the record-count distribution of T^[k] determines T. For any two distinct cores of order n>=2, at most n-2 distinct positive k can yield the same stemmed record distribution.

Proof. For k>=1, the relative order of the stem's k independent labels is independent of their maximum M, whose density is k x^(k-1). The stem record PGF is the usual path polynomial
\[
 H_k(t)=\prod_{i=1}^k(1+(t-1)/i),
\]
since successive relative ranks are independent and uniform. Below that stem the inherited maximum is M. Consequently
\[
 P_{T^{[k]}}(t)=H_k(t)\int_0^1 k x^{k-1}F_T(x,t)\,dx.             \tag{13}
\]
Divide by the known nonzero H_k.

For j=0,...,n let b_(j,r) count ordered selections of n-j high vertices (in increasing label order) whose relative record count, ignoring the j low vertices, is r. Conditional on exactly that subset of high vertices, all (n-j)! relative orders are equiprobable. Thus
\[
 F_T(x,t)=\sum_{j,r}\frac{b_{j,r}}{(n-j)!} x^j(1-x)^{n-j}t^r,
 \qquad 0\le b_{j,r}\le n!/j!.
\]
For each t coefficient of the integral in (13), multiply by (k+n)!/k!. Beta integration now gives the integer
\[
 \sum_{j=0}^n b_{j,r}\, k(k+1)\cdots(k+j-1).                      \tag{14}
\]
Its digits are strictly below the corresponding radix k+j when k>n!, so repeated Euclidean division decodes all b_(j,r), hence F_T and then T. If T and T' are distinct, choose r with a differing vector. The digits at j=n (all low) and j=n-1 (one high, always a record) coincide; the difference of (14) is a nonzero polynomial in k of degree <=n-2. At most n-2 positive integers can be roots. All equal stemmed record PGFs must be among these roots.

Corollary: fixing total order N and a common stem lower bound k with residual core order n=N-k and k>n!, either projected invariant distinguishes all trees of order N possessing at least k unary ancestors. This does not require the exact number of unary vertices to be the same: remove the common prefix of k from both. The factorial threshold is sufficient, not claimed sharp.

## Evidence and limits

Local exact Python checks: [check.py](../sims/check.py) (2,087 shallow shapes through n=20, 1,902 prime-order trees through p=11, and 85 brute permutation cross-checks through n=7); [spider.py](../sims/spider.py) (8,076 paths and stemmed spiders through n=20); [stem.py](../sims/stem.py) (85 cores through n=7, independently enumerating ordered high subsets and open subsets; modest actual stem comparisons and exact mixed-radix decoding at k=n!+1). The finite tests corroborate identities; the all-order statements rely on the proofs above, not on enumeration. Neither new complete original count nor full formalization is claimed. The paper's prior pruning recursion and random cutting interpretation are compatible with (1) and (8); the original conjectures still need unrestricted reconstruction or a genuine counterexample.
