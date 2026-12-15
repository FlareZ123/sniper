# Sharp near-column obstruction and asymptotically exact double-star padding

Agent65, 2026-12-15. **Author-level analytic partial result; independent review and external-priority assessment pending.** Source: Lillo–Rosas arXiv:2612.18870v1, final question (c). Uses the [previous sign/near-column formulas](double-star-schur-obstruction-agent139.md) and [finite-character estimate](double-star-eventual-schur-agent65.md). This does not claim a solution of the unrestricted forest question.

Let D(a,b), a,b>=1, have a leaves adjacent to its upper center and b leaves adjacent to its lower center. Put d=a+1, e=b+1, n=d+e, h=n-1, m=n-2. Let R be its normalized record-bonsai symmetric function. Adjoining M isolated singletons yields p_1^M R, of degree N=n+M. Write M_min for its least Schur-positive padding (infinity if none).

**Theorem A (exact two-coefficient bound).** For same-parity a,b, M_min=infinity. For opposite parity, the sign and near-column Schur coefficients are simultaneously nonnegative exactly when M>=M_*, where
* a odd, b even: M_*=0 if a>=b-1 or (a,b)=(1,4), and M_*=1 otherwise;
* a even, b odd: M_*=2 if a>b, and M_*=3 if a<b.

**Theorem B (sharp proportional asymptotic).** For each fixed eta>0 there exists n_0(eta) such that, if n>=n_0(eta) and a,b>=eta n, then M_min=M_* (including infinity). In particular, in this regime the full unpadded classification agrees with the sign/near-column criterion. The proof does not give a numerical n_0. The arbitrarily imbalanced regimes are settled by the [uniform follow-up](double-star-uniform-sharp-padding-agent65.md), leaving only a finite possible exceptional set with no effective cutoff.

**Theorem C (bulk localization without balance).** For every fixed rho<1, for all sufficiently large n, uniformly over positive a,b with a+b=n-2, all M>=0, and all partitions lambda of N=n+M with max(lambda_1,lambda'_1)<=rho N, the coefficient of s_lambda in p_1^M R is positive.

## 1. Exact near-column threshold

Write K(p,q)=int_0^1 z^p(2z-1)^q dz. For positive integral p and nonnegative integral q, K(p,q)>0, by pairing z and 1-z in the odd-q case. Integration of the derivative of z^(p+1)(2z-1)^q gives 1=(p+q+1)K(p,q)+qK(p,q-1), so K(p,q)<1/(p+q+1) for q>0.

The sign coefficient s and near-column coefficient c before padding are as evaluated in the previous obstruction note. The character of the conjugate standard representation is sign(g)(F-1), with F the number of fixed points. Padding therefore leaves s unchanged and changes c to c+Ms. Same parity has s<0. For a odd,b even we have s=(b+2)/(2n(b+1)), and
\[
 2dne c=d(d-b)+e[3-n(2K(d,b)+K(b,d))].
\]
The bracket is strictly positive by the K bounds. If c<0, then -c/s<(b-d)/(b+2)<1. The previous exact sign criterion for c gives the claimed M_*.

For a even,b odd, put A=a+1 and B=b (both odd). The previous formulas give s=a/(2n(a+1)) and
\[
 Q=-c/s=2+\frac n a\left[2K(A,B)+K(B,A)-\frac1{B+1}\right].
\]
The K bounds imply Q>2-n/[a(b+1)]>=1 except (a,b)=(2,1), where direct evaluation gives Q=7/4. They also give Q<2+[3-n/(b+1)]/a<3.

For fixed odd B the sum 2K(A,B)+K(B,A) strictly decreases as positive odd A increases. Indeed on z>1/2, z^A-(1-z)^A decreases when A increases by 2: setting w=1-z, the inequality z^A(1-z^2)>w^A(1-w^2) follows from z/w>(1-w^2)/(1-z^2)=z(1+w)/(w(1+z)). The other K decreases by the paired integral with power A of 2z-1. At A=B>=3, write w=z(2z-1); integration of w^B w' gives
\[
 3K(B,B)-1/(B+1)=4\int_0^1 (1-z)w^B dz>0
\]
by pairing (the positive half is proportional to z(1-z)(2z-1)^B[z^(B-1)-(1-z)^(B-1)]). At A=B+2 the sum is int_0^1 w^B[2z^2+(2z-1)^2] dz. The negative half can only decrease this integral; on (1/2,1), the weight is strictly less than w'=4z-1, so the sum is strictly less than 1/(B+1). For B=1 the unused A=B case need not be considered. Hence Q<2 iff a>b, and Q>2 iff a<b. This proves Theorem A.

## 2. Record weights and bulk localization

For a uniform relative labeling, the two centers have either merged or split bonsai. In the merged case there is one nonsingleton cycle of length k>=2 with probability w_k=(k-1)/(nh); this is the beta integral with the upper center the larger of the two center labels. In the split case let i,j be the numbers of retained upper and lower leaves respectively, 0<=i<=a, 0<=j<=b. The cycle lengths are i+1,j+1 (length one means singleton) and the probability is
\[
 w_{ij}=\frac{1}{de}\Pr\{(i+1)\text{th upper item precedes }(j+1)\text{th lower item}\},
\]
in a uniform interleaving of d upper and e lower items. The ranks of the two centers within their own groups are independently uniform, and the interleaving is independent of the internal ranks. Equivalently the event is that among the first i+j+1 interleaved positions at least i+1 are upper. The identity probability is w_00=1/(ne). In particular
\[
 w_k/w_{00}\le k-1,\qquad w_{ij}/w_{00}\le j+1
\]
(the latter follows because the event implies at least one upper item among the first j+1 positions, then use a union bound).

Use the classical Roichman character estimate (Y. Roichman, *Upper bound on the characters of the symmetric groups*, Invent. Math. 125 (1996), 451–485, DOI 10.1007/s002220050083): absolute normalized characters are bounded by max(q_0,lambda_1/N,lambda'_1/N)^(c_0 supp(g)), for absolute q_0<1,c_0>0. Here supp means number of moved letters. In the bulk of Theorem C this is theta^supp for fixed theta<1.

Let X,Y be independent signed diagonal-hook moment variables of lambda, as defined in the previous note. They lie in [-rho,rho]. Its finite-character estimate bounds the difference between the normalized character of any fixed collection of cycles and the product of their moments by supp(g)^2/N. The weights divided by w_00 are polynomially bounded as above, and the moment products and normalized characters have exponentially summable tails in the cycle lengths. Consequently the normalized Schur coefficient divided by w_00 differs by o(1) from the sum of the signed-moment evaluations with the same weights, uniformly in the bulk. This follows by truncating the cycle lengths at a fixed constant, taking N>=n to infinity, and then increasing the constant. No uniformity in rho approaching 1 is assumed.

For any sequence n->infinity pass to a subsequence with d/n->r in [0,1], e/n->s=1-r. For 0<r<1, the limiting split coefficient w_ij/w_00 is Pr(Bin(i+j+1,r)>=i+1)/r. View the event via independent Poisson arrivals at rates r,s; the coefficient equals
\[
 s\int_{0<x<y}e^{-rx-sy}\frac{(rx)^i(sy)^j}{i!j!}\,dx\,dy.
\]
Thus the limiting split moment kernel at fixed X,Y is
\[
 \frac{1}{(1-Y)[r(1-X)+s(1-Y)]}.
\]
The same conclusion holds when r=0: for i>=1 the divided hypergeometric probability is O((d/n)^i), by a union bound over i+1 upper positions; for i=0, inclusion-exclusion gives limit j+1. When r=1 all valid fixed i,j have coefficient tending to 1. If b->infinity the kernel again has the displayed form; if b is bounded take b constant on a subsequence and obtain (1-X)^(-1) sum_{j=0}^b Y^j. The merged kernel is s X/(1-X)^2. Termwise limits are justified uniformly at the current X,Y in [-rho,rho] by the polynomial weight bounds and geometric tails.

For the untruncated kernel, its first summand is >=1/(1+rho)^2, and the merged expectation is >=-s rho/(1+rho)^2 because x/(1-x)^2 increases on [-1,1]. Their sum is >=(1-rho)/(1+rho)^2>0. In the truncated case the finite geometric sum is >=(1-rho)/(1+rho) and the merged kernel is zero. Thus every sequence of allegedly nonpositive bulk coefficients leads to contradiction. This proves Theorem C.

## 3. Long first rows

For a partition lambda=(N-k,nu), nu a partition of k, use the Bernstein operator formula (equivalently Jacobi–Trudi)
\[
 s_{(N-k,\nu)}=\sum_{j=0}^k(-1)^j h_{N-k+j} e_j^\perp s_\nu,
 \qquad e_j^\perp s_\nu=\sum_{\nu/\omega\ {\rm vertical}\ j\text{-strip}}s_\omega.
\]
Here N-k>=nu_1. Branching implies the sum of f^omega over each indicated set is at most f^nu: each skew standard-tableau multiplicity is at least one. Under the Frobenius map, h*s_omega is the induced character from a trivial representation on the complementary letters times chi^omega on the selected letters. Its value is obtained by summing over all invariant selected subsets of size k-j. Every such subset is a choice of fixed points and at most two nonsingleton cycles. On a selection of only fixed points the value is f^omega.

Suppose M<=3, k=o(n). Put F=number of fixed points including padding and U_l=E binom(F,l). The leading contribution to the Schur coefficient of R at lambda is f^nu U_k. The absolute contribution of all j>=1 terms selecting only fixed points is at most f^nu sum_{l<k} U_l. Those selecting a nonsingleton cycle collection of total size D>=2 have total absolute contribution bounded by 3f^nu sum_{j>=0,D>=2,j+D<=k} U_{k-j-D}, since each permutation has at most three nonempty selections of nonsingleton cycles and absolute characters <= dimensions.

Uniformly in a,b, P(F>=n/3)>=1/32 for sufficiently large n: both center labels <=1/4 with probability 1/16, and then conditional expectation of retained leaves is at most m/4. Markov's inequality yields probability at least 1/2 that at least m/2 leaves are singleton. For 1<=l<=k=o(n), the ratio U_{l-1}/U_l is O(l/n) uniformly. On F>=n/6 use the binomial ratio l/(F-l+1). On F<n/6 the contribution to U_{l-1} is at most binom(floor(n/6),l-1), whereas U_l>=binom(floor(n/3),l)/32; their ratio is at most 32l/(floor(n/3)-l+1). The preceding error sums are therefore o(f^nu U_k). For k=0 the coefficient is 1. This proves positivity along every sequence with k=o(n).

## 4. Long first columns: signed moments

Now assume a,b>=eta n, a+b odd, and M<=3. Write G(t)=E[sign(g)t^F] and S_l=[u^l]G(1+u)=E[sign(g)binom(F,l)]. Set B_t(x)=t-(t+1)x and define
\[
 U(t)=t^a\int_{0<x<y<1}(1-x)^a B_t(y)^b\,dx\,dy,\qquad
 V(t)=t^b\int_{0<x<y<1}B_t(x)^a (1-y)^b\,dx\,dy .
\]
An exact formula is
\[
 G(t)=t^M\{B_0(t)+(t-1)(U(t)+V(t))+(t-1)^2w_{00}t^m\},
\]
\[
 B_0(t)=\frac{\alpha t^n-\sigma\beta t^d+t/h+a/(dn)}{(t+1)^2},
 \quad \alpha=\frac{a}{enh},\quad\beta=\frac1{de},\quad\sigma=(-1)^e.
\]
To derive it, a split upper center contributes B_t(x)^a+(t-1)t^a(1-x)^a, since each retained leaf changes the sign, each unretained leaf is fixed, and the center is itself fixed if none is retained. Likewise for the lower center. Their product integrated over x<y gives the cross terms and the identity correction. The merged-center integral is -int_0^1 x B_t(x)^m dx. Integrating the two base terms using B_t(1)=-1 and n odd yields B_0 as displayed.

For k=o(n), 2<=k, and L=N or d+M (both proportional to n),
\[
 [u^k]\frac{(1+u)^L}{(2+u)^2}
 =\tfrac14\binom Lk(1+O_\eta(k/n)).
\]
Indeed the jth coefficient of (2+u)^(-2) is (-1)^j(j+1)/2^(j+2), while binom(L,k-j)/binom(L,k)<=(k/(L-k+1))^j. If a odd,b even, sigma=-1 and both high-degree numerator terms give positive leading contributions. If a even,b odd, sigma=+1 and for k>=3 their relative sizes satisfy
\[
 \frac{\beta\binom{d+M}k}{\alpha\binom Nk}
 \le \frac{nh}{ad}\left(\frac{d+M}N\right)^k
 \le 1-\eta/2
\]
for sufficiently large n, because the k=3 upper bound is a/n+O_eta(1/n). In both cases the remaining low-degree numerator terms contribute O((k+1)2^(-k)/n), negligible compared with binom(N,k)/n^2 for k>=2. For the cross terms,
\[
 |[u^l](1+u)^M U(1+u)|\le \frac{\binom Nl}{d(b-l+1)}
\]
for l<=k, by integrating the (1-x)^a factor over x, expanding B_(1+u)(y)=(1-2y)+u(1-y), using int_0^1 |1-2y|^(b-j)dy=1/(b-j+1) and Vandermonde. The V bound interchanges a,b. At l=k-1 these are O_eta(k/n) relative to binom(N,k)/n^2. The identity correction has nonnegative coefficients. It follows that
\[
 S_k\ge c_\eta\binom Nk/n^2
\]
for k>=2 when a odd and for k>=3 when a even, along every sequence k=o(n), with c_eta>0. The same estimates give |S_l|<=C_eta binom(N,l)/n^2 for all 2<=l<=k (including l=2 when a even), and |S_0|,|S_1|<=C_eta/n by the exact formula.

For a fixed nonempty multiset kappa of at most two nonsingleton cycle lengths, write D for its total size and C_r for the number of r-cycles. Define
\[
 T_{\kappa,l}=E\left[\operatorname{sign}(g)\binom Fl\prod_{r>=2}\binom{C_r}{m_r(\kappa)}\right].
\]
Uniformly for l,D<=k=o(n),
\[
 |T_{\kappa,l}|\le C_\eta(D+1)\binom Nl/n^2. \tag{1}
\]
To see this for selection of one cycle r, the merged case has probability (r-1)/(nh) and fixed F=N-r. The split case selecting the upper cycle i+1=r has signed pgf
\[
 (-1)^i t^{M+a-i}\int_{x<y}\binom ai x^i(1-x)^{a-i}
 [B_t(y)^b+(t-1)t^b(1-y)^b]\,dx\,dy.
\]
The full beta integral of the selected upper factor is 1/d. Bounding the other factor as in the cross term calculation gives coefficient magnitude at most (1/d)[binom(N,l)/(b-l+1)+binom(N,l-1)/e]. The lower selection is symmetric with exchanged a,b and dropping the order restriction. If two cycles are selected, the split rank weights are bounded by 1/(de) per orientation, with at most two orientations, and the remaining fixed-point count is fixed. This proves (1).

For lambda with first-column deficit k, take the transpose partition (N-k,nu) and twist its character by sign. Apply the same Bernstein decomposition as in section 3. Leading term f^nu S_k is positive in the indicated ranges. All remaining fixed-point-only terms are bounded in magnitude by f^nu sum_{l<k}|S_l|, which is o(f^nu binom(N,k)/n^2) for the stated ranges: the l>=2 terms form a decreasing geometric-ratio tail O(k/n), and l=0,1 are O(1/n), negligible when k>=2. For each total D>=2 the number of possible cycle multisets of length at most two is at most D. By (1), dimensions from vertical strips, and character absolute values, the other error is at most
\[
 \frac{C_\eta f^\nu}{n^2}\sum_{j>=0,D>=2,j+D<=k}D(D+1)\binom N{k-j-D}.
\]
This is O_eta((k/n)^2) relative to f^nu binom(N,k)/n^2, again by binomial ratios. Thus all these long-column coefficients are positive.

## 5. The remaining column deficit two when a even,b odd

This is the borderline in which the leading binomial terms cancel. Use unpadded moments S_l first. For sigma=+1 the coefficients of u and u^2 in the numerator of B_0(1+u) vanish exactly, since alpha n-beta d+1/h=0 and alpha binom(n,2)-beta binom(d,2)=0. Hence
\[
 S_1=-S_0+U(1)+V(1),\qquad S_2=\tfrac34 S_0+U'(1)+V'(1)+w_{00}.
\]
Along a/n->r in [eta,1-eta], put s=1-r. The following elementary Laplace integral limit is useful: if p/n->P>0, q/n->Q>0, then
\[
 n\int_0^1(1-x)^p(1-2x)^q dx\to (P+2Q)^{-1}.
\]
On x<=1/2 rescale x by n, bound by exp(-p x-2q x), and use dominated convergence; on the other half the absolute integral is <=2^-p. The same statement holds after bounded shifts of p,q.

Set J_(p,q)(t)=int_0^1(1-x)^p B_t(x)^q dx and L_b(t)=int_0^1 B_t(x)^b dx. Direct integration yields U=t^a(L_b-J_(d,b))/d and V=t^b J_(e,a)/e. Here L_b(1)=0, L_b'(1)=1/2. Applying the limit to these expressions and their derivatives gives
\[
 nU'(1)\to -1/[2(2-r)],\qquad nV'(1)\to 1/(1-r^2).
\]
Also U(1),V(1)=O_eta(n^-2), nS_0->1/2 by the exact sign formula. Therefore nS_1->-1/2 and
\[
 nS_2\to L(r)=3/8+1/(1-r^2)-1/[2(2-r)]>1 .
\]
For r<=1/2 the lower bound is 25/24; for r>=1/2 it is 29/24. The unpadded T_{(2),0}=E[sign(g)C_2] is O_eta(n^-2) by (1).

The two deficit-two characters before sign twist are
\[
 \chi^{(N-2,2)}=\binom F2+C_2-F,\qquad
 \chi^{(N-2,1,1)}=\binom F2-F+1-C_2.
\]
These follow from the permutation action on two-subsets and the exterior square of the standard representation. Padding changes S_1 to S_1+M S_0, and S_2 to S_2+M S_1+binom(M,2)S_0. For M=2 or 3, the first signed coefficient times n tends to L(r)-1 and the second tends to L(r)-1/2, both strictly positive. This covers the remaining deficit two at M=M_*.

## 6. Conclusion and reproducibility

Suppose Theorem B fails along n->infinity with both proportions >=eta and M=M_*. By Theorem C, along a subsequence either the first row or first column has length N-o(N). The row case contradicts section 3. The column case of deficit 0 or 1 is excluded by Theorem A; for even a and deficit 2 use section 5; all other cases contradict section 4. The lower bound M_min>=M_* was exact, so equality follows. Schur positivity persists under additional padding by Pieri.

The companion [exact diagnostic](../sims/check_double_star_sharp_padding65.py) checks the hypergeometric weights, signed-pgf identity, precise sign/near-column threshold, and the full Schur expansion at the proposed minimum for bounded parameters. Such finite computations are not used in the asymptotic argument. In particular any finite failure of sufficiency must be reported, not silently excluded. No complete source-question count is incremented. The [uniform follow-up](double-star-uniform-sharp-padding-agent65.md) completes the imbalanced edge analysis. The remaining task is a finite-exception classification or effective uniform cutoff.
