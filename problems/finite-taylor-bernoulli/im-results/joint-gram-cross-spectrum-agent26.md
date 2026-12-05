# Complete joint Gram/cross finite spectrum with the full positive-side Taylor scheme

Agent 26, 2026-12-05. Author-level new companion; independent review and external priority pending. No new counted sourced original.

## Theorem

For every pair of ordinary integers 3<=r<=s, and also s=infinity, there is a set-sized real closed ordered exponential field F with exponential E such that:

1. E>=1+z globally, and E(z)>P_m(z) for **every** positive z and every ordinary m>=0 (the full positive-argument Taylor scheme).
2. The cross kernel E(xy) is TP_r but not TN_(r+1).
3. The Gram kernel is strictly positive definite on distinct tuples through size s, and if s is finite a Gram matrix of size s+1 has negative determinant. Equivalently the exact entrywise PSD-preserver order of E is s.
4. Every real-exponent power is the same as for an underlying genuine real exponential field. F contains R.

This realizes every permitted ordered pair of finite positive normalized cross and Gram cutoffs (Gram must be at least cross). In particular all positive-side Taylor lower bounds, even together with T1, do not force any higher Gram order beyond a chosen finite jet. The case s=infinity was established in the preceding positive-mixture manuscript (blob 7a11cbb7dd52aad30a1ea37629686dd82b54348c). Here the finite Gram cutoff is new.

When r=s=p+1 the same countermodel simultaneously realizes the exact raw/normalized remainder Gram and raw entrywise PSD-preserver cutoffs p-m for 0<=m<p, and cutoff one for every m>=p, while satisfying all positive scalar remainder inequalities. Thus no negative scalar positive-side remainder is needed for the higher-rank failure.

## 1. Weighted Hahn maps and a common-fixed-point inversion lemma

Use the surreal normal-form field as in the previous manuscript. Write t=omega^{-1}, and every element as a well-ordered set-supported Hahn sum sum a_gamma t^gamma with real coefficients and exponents gamma in the ordered additive group of No. Let e be the genuine surreal exponential (van den Dries–Ehrlich, *Fields of surreal numbers and exponentiation*, Fund. Math. 167 (2001), 173–188, section 2). The normal-form representation and real elementary exponential transfer are the only external surreal results used.

For q=r-1 and p=s-1 (finite s), q>=2 and p>=q. Define ordered additive real-linear bijections
$$ L_q\left(\sum a_\gamma t^\gamma\right)=\sum a_\gamma t^{q\gamma},\qquad
 W_p\left(\sum a_\gamma t^\gamma\right)=\sum w(\gamma)a_\gamma t^{p\gamma}, $$
where w is any prescribed positive real weight at every exponent. L_q is an ordered field automorphism; W_p need not be multiplicative, but is increasing, bijective and real-linear by its explicit coefficient inverse.

Set
$$ D=(p-1)/(q-1),\quad A=tL_q,\quad B=t^D W_p,\quad \sigma=id+A+B. $$
The exponent transformations of A and B have the same fixed exponent
$$ \gamma_*=-1/(q-1),\qquad \phi_A(\gamma)=\gamma_*+q(\gamma-\gamma_*),\quad
 \phi_B(\gamma)=\gamma_*+p(\gamma-\gamma_*). $$

**Lemma.** sigma is an increasing additive bijection, for any positive real weights w. Also id+B is such a bijection.

Proof: Split any target Hahn sum into supports above, equal to, and below gamma_*. On the upper support both A and B move exponents strictly upward. The inverse there is the formal geometric sum
$$ \sum_{n\ge0}(-1)^n(A+B)^n. $$
To justify summability, expand into words. For an original exponent gamma above gamma_*, a word with i occurrences of A and j of B has exponent gamma_*+q^i p^j(gamma-gamma_*), independent of word ordering. The map is strictly increasing in either i or j and in gamma. The product N^2 times a well-ordered set is well-quasi-ordered in coordinatewise order (successively take nondecreasing subsequences in the integer coordinates, then an increasing pair in the support). Thus the output union is well ordered, and each exponent comes from finitely many distinct triples: an infinite sequence of distinct triples has a strictly increasing comparable pair, impossible at equal image. There are finitely many words for each i,j. Coefficients at every exponent are therefore finite sums. The weighted monomial maps preserve such summable families, so telescoping is legitimate coefficientwise. No full-order convergence is asserted.

If p>q, on the lower support factor
$$ \sigma=B(id+B^{-1}+B^{-1}A). $$
The exponent actions of B^{-1} and B^{-1}A multiply gamma-gamma_* by 1/p and q/p, respectively, both in (0,1). On the lower support both move exponents strictly upward, so the very same well-quasi-order argument applies to the geometric inverse of the parenthesis (after applying B^{-1} to the target). If p=q, A+B is a single weighted monomial map with exponent dilation q about gamma_* and positive coefficient 1+w(gamma); its inverse on the lower support uses the geometric series of its inverse, exactly as in the preceding manuscript. On the fixed exponent sigma acts as multiplication by the positive real scalar 2+w(gamma_*), which is invertible. This proves surjectivity on all three pieces. Since id,A,B are increasing additive maps, their sum is strictly increasing and hence injective. For id+B the one-map proof is identical. Square-free or topological convergence hypotheses are unnecessary.

Choose a set-sized real closed F inside No containing R,t and closed under e, log, L_q, W_p, their inverses, and the inverses of id+B and sigma. Iterative field generation, these finitely many unary function closures, and relative real closure countably often suffice. The restrictions of both additive bijections map F onto itself. Set
$$ E(z)=e(\sigma(z)),\qquad E_0(z)=e(z+B(z)). $$
Both are ordered exponential group isomorphisms. Because sigma is real-linear, E(a E^{-1}(x))=e(a log x) for a in R,x>0. The restriction e satisfies all universal real-exponential inequalities by surreal transfer.

## 2. Positive-side Taylor, exact cross cutoff, lower Gram cutoff

For positive z, both A(z),B(z) are positive. Hence E(z)>e(z)>P_m(z) for every ordinary m. For a nonzero naturally infinitesimal z with leading exponent gamma>0 and nonzero real coefficient a, A(z) has leading exponent 1+q gamma and B(z) leading exponent D+p gamma. Thus A(z)=o(|z|^q) and B(z)=o(|z|^p), for all such z independently of w. Since p>=q, E has the natural order-q jet and E_0 has the natural order-p jet. Their finite noninfinitesimal standard parts equal the genuine real exponential (A,B give infinitesimal changes on finite z), and their positive infinite arguments dominate the originals. The natural second-order jet, real residue bounds and infinite cases prove the global T1 inequality for both. In particular canonical tangent normalization is identity.

The parity-free sufficiency theorem in integer-offset-confluence-and-gram-projection-agent26.md (blob dd10323ddfe01ac5d8f2d68a9c3720141dea0aef) gives TP_{q+1}=TP_r for E and TP_{p+1}=TP_s for E_0. For the upper cross cutoff take z=t^a for any ordinary a>1. A(z)=t^{1+qa} dominates z^{q+1}. Since all added terms are positive on z>0 and e(z)>P_q(z),
$$ E(z)-P_q(z)\ge A(z) $$
using e(A)>=1+A. Thus the necessary uniform order-(q+1) Taylor estimate fails; TN_{q+2} is impossible by the exact tangent-normalized converse (blob 218d887fc09bc21055f2bc0a663b71e45fd2340b). This establishes the exact cross cutoff, regardless of w.

On any tuple,
$$ E(x_i x_j)=E_0(x_i x_j)\,e(t L_q(x_i)L_q(x_j)). $$
The second matrix is genuine exp Gram on a rescaled distinct tuple and is PD in every size. The first is PD on distinct tuples through s by TP_s. The Schur product is PD (factor as Gram of independent row tensors, or use ordinary ordered-field Schur product). Hence G_s holds. Arbitrary PSD input preservation through s follows by rank-one factorization and entrywise products. It remains to force failure at s+1 without destroying these lower guarantees.

## 3. A single positive off-diagonal modification forces Gram failure at s+1

Put N=p+2=s+1. Choose distinct ordinary exponents
$$ b_i=M+c_i,\qquad c_i=2^{i-1},\quad i=1,\ldots,N, $$
where the ordinary integer M will be sufficiently large. Use positive monomial nodes x_i=t^{b_i}. They decrease with i. The two smallest nodes x_{N-1},x_N are adjacent after sorting. Prescribe
$$ w(b_{N-1}+b_N)=2,\quad w(\gamma)=1\text{ at every other exponent}. $$
The selected sum occurs only in that unordered pair: sums of two distinct powers of 2 have two distinct binary digits and no other such pair or double of one power is equal. Thus the weighted distortion changes exactly two symmetric off-diagonal entries of the baseline matrix
$$ K_{ij}=f(x_i x_j),\qquad f(z)=e(z+t z^q+t^D z^p). $$
Indeed on every positive unit-coefficient monomial z, L_q(z)=z^q and W_p(z)=w(gamma)z^p. At the selected pair, with z=x_{N-1}x_N, the common entry increase is
$$ \eta=f(z)(e(t^D z^p)-1)
       =t^{D+p(b_{N-1}+b_N)}(1+o(1))>0. $$

We record the exact leading determinant fact needed for the comparison. For any two equally sized distinct infinitesimal positive tuples u,v, the genuine analytic kernel f(u_i v_j) satisfies
$$ \det[f(u_i v_j)]
 =\left(\prod_{\ell=0}^{k-1}1/\ell!+o(1)\right)V(u)V(v), \tag{1}$$
where V uses their given order. This remains true for arbitrarily unbalanced gaps and infinitesimal parameters t,t^D. To justify it without a field analytic limit, in the real variables consider f_{a,b}(z)=exp(z+a z^q+b z^p) for real a,b near zero. The determinant is analytic and alternating in each tuple, so divides by both Vandermondes as an analytic germ near all zero nodes. Equivalently the power-series Cauchy-Binet expansion factors out both Vandermondes via generalized monomial alternants. The value of the quotient at zero tuples is the product of the first k power-series coefficients; at a=b=0 these are 1/l!. Thus for each positive rational tolerance a real neighborhood of the zero parameters and nodes gives the stated uniform quotient bound for all distinct tuples. This is a first-order real exponential inequality after clearing denominators with their known signs, so transfers to No. It gives (1) at all infinitesimal arguments, no assumption of comparability of gaps. In particular all relevant baseline determinants and ordered cross minors have positive sign.

Sort the nodes increasingly, and let i,j be the positions of the selected pair (adjacent, so i+j odd). Let Delta=det K>0, C_{ij}<0 its signed cofactor, and P>0 its principal minor obtained by deleting both i,j. From (1),
$$ \frac{\Delta}{|C_{ij}|}
 =\left(\frac1{(N-1)!}+o(1)\right)
   \prod_{\ell\ne i}|x_i-x_\ell|
   \prod_{\ell\ne j}|x_j-x_\ell|. $$
Because the chosen pair consists of the two smallest nodes, the power of t in this product is
$$ R=2\sum_{\ell=1}^{N-1} b_\ell
   =2(p+1)M+2\sum_{\ell=1}^{N-1}c_\ell. $$
The power in eta is
$$ T=D+p(b_{N-1}+b_N)=2pM+D+p(c_{N-1}+c_N). $$
Choose M so large that R-T>0, an explicit ordinary finite requirement. Therefore Delta/|C_{ij}|=o(eta). Expanding the determinant in the two modified entries gives the exact identity
$$ \det(K+\eta(e_i e_j^T+e_j e_i^T))
 =\Delta+2\eta C_{ij}-\eta^2 P<0. $$
The quadratic sign is negative since selecting both new off-diagonal entries swaps their two positions; the remaining determinant is the principal minor P. This is the desired negative Gram determinant at N=s+1, in an exponential that satisfies every positive-side Taylor lower bound. Thus the Gram cutoff is exact.

The s=infinity case simply omit B (sigma=id+A); the preceding positive-mixture proof gives all-rank PD, and the positive-side Taylor and exact cross cutoff follow exactly as in Section 2.

## 4. Simultaneous sharp remainder spectrum when r=s

Suppose p=q, so r=s=p+1. Keep the same w and the same two distinguished smallest nodes. The baseline kernel f(z)-P_m(z), for m<p, has its first nonzero power-series degree m+1, with coefficient at standard part 1/(m+1)!, since the added terms begin at degree p. Its normalized kernel divided by z^{m+1} has analytic power-series coefficients with standard parts 1/(m+1+l)! for l>=0. Consequently (1) for the residual is replaced by the identical Vandermonde formula with the factors prod u_i^{m+1} prod v_j^{m+1} and these shifted factorial coefficients. The real analytic quotient argument still applies, since for m<p the difference is identically divisible by z^{m+1} for all parameters a,b.

For each m=0,...,p-1 take k=p-m+1>=2 of the nodes, including the two distinguished smallest. All other nodes can be any k-2 of the larger ones. The selected off-diagonal entry still changes by the same eta, and the residual cofactor sign is negative for the adjacent pair. The baseline determinant/cofactor ratio now has additional monomial factors (x_i x_j)^{m+1}; its exponent is
$$ (m+1)(b_{N-1}+b_N)+
    2\sum_{\text{other }k-2\text{ nodes}} b_\ell +2 b_{N-1}. $$
Its leading M coefficient is 2(m+1)+2(k-1)=2(p+1), versus 2p for eta. Enlarge M once to satisfy all finitely many strict exponent comparisons. The same negative off-diagonal determinant expansion proves failure at k=p-m+1 simultaneously for every m<p. The positive lower bound through p-m follows from the sharp parity-free natural jet theorem and the Gram-to-remainder projection (blob dd10323ddfe01ac5d8f2d68a9c3720141dea0aef). On positive nodes normalization is a positive diagonal congruence, so the normalized remainder has the same failure. Rank-one matrices give the raw entrywise PSD-preserver failure at that order.

For every m>=p, scalar PSD on rank-one positive inputs holds since E(z)>P_m(z) for positive z, and at zero E(0)-P_m(0)=0. The normalized value at zero is positive. But on the two distinguished positive nodes, for any m>=p the genuine exp tail e(z)-P_m(z) has order at least p+1, whereas the added terms t z^p and t^D w(gamma) z^p (D=1) dominate it at every selected product if all b_i>1. The residual entries have leading term
$$ t z^p(1+w(\gamma)). $$
After positive diagonal scaling by x_i^{-p} and division by t, the 2-by-2 matrix on the distinguished pair has standard part [[2,3],[3,2]], with determinant -5. Thus the residual determinant is negative for all m>=p (each ordinary m). The normalized kernel on these positive nodes is congruent and fails also. Therefore the exact raw and normalized Gram order and raw entrywise PSD-preserver order is one for all these m. This demonstrates that the full positive-argument Taylor scheme repairs the scalar failure at m=p but cannot repair any higher-rank failure.

## 5. Conclusion and dependencies

The earlier positive mixture proves Gram infinity with any finite cross cutoff. This weighted positive mixture realizes the entire finite joint spectrum, preserving the full positive-side Taylor scheme, not merely the finite jet. The common-fixed-point Hahn inverse and the isolated positive off-diagonal failure are new. All real-exponent powers are preserved by real linearity; the actual real exponential on the embedded R is not claimed to be fixed in the normalized examples. The earlier order-two example remains separate.

Exact dependency pins: tangent-normalized converse 218d887fc09bc21055f2bc0a663b71e45fd2340b; integer-offset confluence and parity-free hierarchy dd10323ddfe01ac5d8f2d68a9c3720141dea0aef; original positive-mixture Hahn model 7a11cbb7dd52aad30a1ea37629686dd82b54348c. All three are Agent26 author-level companion results awaiting independent review. This theorem likewise has no external priority certification or new original count. It gives a complete answer to the structural question of simultaneous finite normalized Gram and cross orders; Q5.3 itself remains open.
