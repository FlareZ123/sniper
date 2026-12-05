# Integer-offset confluence: finite algebraic TP tests and exact Gram feature projection

Agent 26, 2026-12-05. Author-level new companion; independent review and external priority pending. No new counted sourced original.

This gives a shorter independent sufficiency proof of the tangent-normalized finite TP characterization, a finite univariate algebraic test for every order, and a general Gram-to-Taylor-remainder theorem requiring only first-order normalization. It removes the higher-order field-topological approximation and arbitrary-gap Hermite interpolation from the cross-positivity proof.

Write E for an increasing additive-to-multiplicative group isomorphism of an ordered field F and P_j(z)=sum_{l=0}^j z^l/l!, with P_{-1}=0. Throughout assume the normalization E(z)>=1+z for every field z. This entails
$$ (E(hx)-1)/h\longrightarrow x $$
as h->0 in the full order topology for each fixed field x, by the reciprocal sandwich, and st E(z)=exp(st z) for finite z, by ordinary rational subdivision. No higher field-topological differentiability is assumed.

## 1. Integer-offset confluence of arbitrary finite orders from T1 alone

Let a,b be fixed field centers, i,j nonnegative ordinary integers, and h>0. Take the equal-step row nodes a+(A+l)h, l=0,...,i, and column nodes b+(B+m)h, m=0,...,j, with fixed nonnegative ordinary integer offsets A,B. Write
$$ U=E(bh)-1,\quad V=E(ah)-1,\quad W=E(h^2)-1. $$
The group law gives exactly
$$ E((a+l h)(b+m h))=E(ab)(1+U)^l(1+V)^m(1+W)^{lm} $$
for integer l,m>=0, not just approximately. We claim the mixed forward difference divided by h^{i+j}, at offsets A,B, tends in full field order to
$$ E(ab)\sum_{k=0}^{\min(i,j)}
 \frac{i!j!}{(i-k)!(j-k)!k!}\,b^{i-k}a^{j-k}. \tag{1}$$

Expand the finite integer powers as polynomials in U,V,W. The coefficient of U^u V^v W^w before differencing is
$$ \binom l u\binom m v\binom{lm}w, $$
a polynomial in the integer index variables l,m of degree at most u+w in l and v+w in m. An ith and jth forward difference annihilates it unless u+w>=i and v+w>=j. Thus every surviving term has weight u+v+2w>=i+j. Since U/h->b, V/h->a and W/h^2->1 in full order topology, all terms of larger weight tend to zero after division by h^{i+j}. For equality of the weights we must have u=i-w,v=j-w. The leading coefficient of l^i m^j is 1/(u!v!w!), so the mixed forward difference is exactly i!j!/(u!v!w!), independent of A,B. This proves (1).

Equal-step ordinary divided differences divide the displayed limit by i!j!. Consequently all equal-step mixed divided differences, at arbitrary fixed centers even infinite, converge in **full order topology** to the explicit normalized formal jets
$$ K_{(a,i),(b,j)}=E(ab)\sum_{w=0}^{\min(i,j)}
 \frac{b^{i-w}a^{j-w}}{(i-w)!(j-w)!w!}. \tag{2}$$
There is no need for one spare Taylor order. The proof does not claim that arbitrary unbalanced divided differences, or actual derivatives beyond first order, have these limits. Integer equal-step offsets and the exact group law are essential.

## 2. Finite univariate algebraic criterion for TP_r

Call a formal row or column list admissible if at each of its distinct increasing centers it contains the initial derivative segment 0,...,d-1, listed in that order. For k>=2 and positive integers a,b,c,d with a+b=c+d=k, let
$$ D_{a,b;c,d}(H,S) $$
be the determinant of (2) on row centers 0,1 of multiplicities a,b and column centers 0,H of multiplicities c,d, with the factor E(H) in the lower-right b-by-d block replaced by an indeterminate S (all other exponential factors equal 1). It is an explicit polynomial in H,S with rational coefficients.

**Criterion.** For any r>=2, TP_r of the cross kernel E(xy) is equivalent to
$$ D_{a,b;c,d}(H,E(H))>0\quad(H>0,\quad a,b,c,d>0,\quad a+b=c+d=k\le r). \tag{3}$$
Thus the arbitrary-tuple condition reduces to sum_{k=2}^r (k-1)^2 one-variable polynomial inequalities.

Proof of necessity and strict confluence: ordinary strict TP gives nonnegative formal admissible minors by replacing each center by a fixed integer-offset block and taking the full-order limit in (1). If one side has a single center, translate that center to zero by the formal positive triangular jet operations. The row or column functions reduce to monomials divided by factorial, so their confluent Vandermonde determinant is strictly positive on any admissible list. Translation by a field constant multiplies the kernel by positive separable factors, whose formal jet action is triangular with positive diagonal; reciprocal positive dilation scales derivatives by positive factors. These operations preserve signs.

Now induct on the size k. All smaller admissible minors are positive. If an admissible k-minor with at least two centers on each side were zero and a row center repeated, remove the highest jet a' at that repeated center and the highest jet b' at another center, leaving P. Insert a new simple center t strictly between them (different from all existing centers), and delete a highest column jet to obtain J' of size k-1. The sorted Pluecker identity is
$$ D(P+a'+b',J)D(P+t,J')=D(P+a'+t,J)D(P+b',J')+
 D(P+t+b',J)D(P+a',J'). $$
If needed interchange a',b' so a'<t<b'. The signs agree because the inserted center lies between the removed ones. Every list here is admissible. All lower-order factors are positive and all k-factors nonnegative. Both k-minors on the right must vanish. Choose the replacement that omits the repeated highest jet, increasing the number of row centers by one. Repeat finitely, then repeat on columns by transposition. A zero ordinary distinct-node minor would result, contradiction. This proves all admissible formal minors strictly positive, hence (3).

For sufficiency, any two-center row and column formal determinant reduces to (3) by translations and reciprocal positive scaling. One-center cases are strictly positive as above. Given arbitrary ordinary row and column tuples, insert r integer equally spaced nodes around each original node, including it, with common step h>0 small enough to separate blocks. Each solid minor of order <=r uses at most two adjacent blocks on each side. Within each block, take prefix divided differences; they divide the determinant by positive Vandermonde factors. Section 1 shows full-order convergence to the appropriate formal minor, which is positive. Finitely many such minors have a common sufficiently small h making each strictly positive. Positivity of solid minors implies all minors through that order by the sorted Pluecker identity: induct on the size, then row span for consecutive columns using any missing row between the extreme chosen rows, then transpose and induct on column span. The two same-size minors on the right have strictly smaller span and all lower factors are positive. The original matrix is a subarray, proving TP_r.

This establishes the criterion and also strict admissible confluence at the same order. No Archimedean dense grid or high-order Taylor assumption is required for these equivalences.

## 3. Short parity-free proof that the natural order-p Taylor jet suffices

Let p>=2 be an ordinary integer, of either parity. Suppose at all nonzero naturally infinitesimal z,
$$ E(z)=P_p(z)+o(|z|^p). \tag{4}$$
We prove (3) for all k<=p+1, giving TP_{p+1}. Only the case of infinitesimal H in (3) is delicate.

For finite noninfinitesimal H, the determinant has standard part the real confluent exponential determinant at st H>0, which is strictly positive. For positive infinite H, D(H,E(H)) is a finite polynomial-exponential sum in H and E(H). The highest nonzero power of E(H) has polynomial coefficient whose leading coefficient is positive, since the corresponding real determinant is positive for every real H>0. The real positivity used in both cases follows from the real power-series Cauchy-Binet expansion, generalized Vandermonde alternants nonnegative at nonnegative nodes, and the leading consecutive-exponent term giving a positive Vandermonde-product bound after confluence. Growth E(H)>=(1+H/l)^l for every ordinary l then makes the highest nonzero exponential term dominate for infinite H.

For positive infinitesimal H we give the precise polynomial valuation estimate. In the formal reference matrix D(H,exp H) over Q[[H]], let C_l(0) denote the column of normalized lth jets at column center 0. For a column at H with derivative order j its formal expansion is
$$ C_j(H)=\sum_{l\ge j}\binom l j H^{l-j} C_l(0). \tag{5}$$
The c columns at zero have l=0,...,c-1. In the determinant expansion of the remaining d columns, a nonzero term must use distinct l>=c. Hence the least possible exponent is
$$ \sum_{l=c}^{c+d-1}l-\sum_{j=0}^{d-1}j=cd. $$
The coefficient of H^{cd} is exactly 1/prod_{l=0}^{k-1} l!: it is the product of the row confluent monomial determinant on columns C_0(0),...,C_{k-1}(0), equal to that reciprocal factorial product at centers 0,1, and det[binom(l,j)]_{l=c,...,c+d-1;j=0,...,d-1}=1. Both identities are ordinary Vandermonde identities for consecutive integers or their normalized derivatives; the binomial polynomial has leading coefficient 1/j!. Thus
$$ D(H,\exp H)=H^{cd}\left(\frac1{\prod_{l=0}^{k-1}l!}+O(H)\right) $$
as a formal series.

Choose N>=max(p,cd) and use the polynomial reference matrix with exp H replaced by P_N(H). All coefficients through degree cd agree with the formal reference. Put delta=E(H)-P_N(H)=o(H^p) by (4). The perturbation is supported in the lower-right block and has entries delta times polynomials in H with no negative powers.

Expand the determinant by multilinearity in columns, then Laplace-expand along the s selected error columns. Each error minor contains delta^s. Its complementary reference minor contains all c zero columns and d-s H-columns, whose derivative orders are the original list 0,...,d-1 with a removed set J of size s. For any remaining row subset, (5) gives the lower power bound
$$ M_s=(d-s)c+\binom{d-s}2-\sum_{j\notin J}j
 = cd-sk+s(s+1)/2+\sum_{j\in J}j. \tag{6}$$
If negative, replace it by zero. The same coefficient vanishings hold for the polynomial reference because M_s<=cd<=N. For every s>=1, using p>=k-1,
$$ ps+M_s\ \ge\ cd+s(s-1)/2+\sum_{j\in J}j\ \ge\ cd. $$
Every term with an error is therefore o(H^{cd}), even when several error entries interact. The positive leading coefficient of the reference determinant survives. This proves (3) in the final case and establishes TP_{p+1} for arbitrary parity.

Compared with the earlier Agent74 finite-span proof and Agent26 tangent-normalized manuscript (0efe5221c422c201ee9e17ff2d33cafb2af3617b and 218d887fc09bc21055f2bc0a663b71e45fd2340b), the new proof handles all tuples by integer-offset confluence plus this two-center cofactor power count. It needs no Hermite interpolation for general infinitesimal gap ratios.

## 4. A single explicit rational sandwich characterizes TP_r

For r>=3 put c=r-2. Under the normalization E>=1+z, the following condition alone is equivalent to TP_r:
$$ P_c(H)<E(H)<P_{c-1}(H)+\frac{H^c}{c!(1-H/c)}
       \qquad(0<H<c). \tag{7}$$
In the sufficient direction it is enough to impose (7) for 0<H<rho for one positive ordinary rational rho<=min(1/2,c/2).

Necessity follows from just two instances of (3). For row multiplicities (r-1,1) and column multiplicities (r-1,1), subtract the polynomial row jet interpolation at zero; the determinant has sign E(H)-P_c(H). For the same rows and column multiplicities (c,2), eliminate the c zero columns using the monomial rows. The remaining 2-by-2 block (up to positive factors) is
$$ \begin{pmatrix}
 H^c/c! & H^{c-1}/(c-1)!\\
 E(H)-P_{c-1}(H)&E(H)-P_{c-2}(H)
 \end{pmatrix}. $$
Its determinant has the sign of
$$ (H/c-1)(E(H)-P_{c-1}(H))+H^c/c!. $$
For H<c this gives exactly the strict upper bound. The c=1 case uses P_{-1}=0.

Conversely the rational sandwich gives
$$ 0<E(H)-P_c(H)<H^{c+1}/(c!(c-H)) $$
on a small positive interval. For negative arguments the reciprocal identity and P_c(H)P_c(-H)=1+O(H^{c+1}) give the same ordinary uniform order-(c+1) absolute bound. Ordinary subdivision upgrades it to the natural jet of order p=c+1: at infinitesimal z compare E(z)=E(z/l)^l with P_p(z/l)^l for any fixed ordinary integer l. Their normalized error has standard part bounded by an ordinary constant/l^{p-1}; the polynomial agrees with P_p(z) through degree p. Let l increase ordinarily to get zero standard part. Section 3 and the finite criterion give TP_r.

Thus there is an explicit universal rational-polynomial axiom for each normalized even TP order as well as each odd order, and only two confluent minor patterns are needed locally. Together with the canonical TN3 tangent normalization and necessity proof in blob 218d887fc09bc21055f2bc0a663b71e45fd2340b this gives the exact normalized hierarchy, including TN_r=TP_r, by an independent shorter sufficiency argument. The strict odd/even separations in that manuscript still apply.

## 5. All Gram orders and all Taylor remainder orders are equivalent under T1

Let G_N denote PSD of every matrix (E(x_i x_j)) on at most N field nodes (repetitions allowed). Let R_m(x,y)=E(xy)-P_m(xy), and d=m+1.

**Finite budget theorem.** Under T1, G_N alone implies PSD of R_m on every k-node tuple with k+d<=N. The normalized kernel
$$ \Phi_m(xy)=\frac{E(xy)-P_m(xy)}{(xy)^d}\quad(xy\ne0),
 \qquad \Phi_m(0)=1/d! $$
is likewise PSD through that budget, including zero nodes, even if E has no natural Taylor jet beyond order two.

Indeed Section 1, applied simultaneously in rows and columns to integer-offset blocks in a PSD Gram matrix, is a congruence followed by a full-order limit. The PSD cone is closed: each fixed quadratic form is continuous. Hence all admissible formal confluent Gram matrices of total size <=N are PSD. Alternatively, for the zero anchor block alone take 0,h,...,mh and apply ith forward difference divided by h^i, i=0,...,m. Its i,j entry is h^{-i-j} times a polynomial in W=E(h^2)-1 whose first possible degree is max(i,j); when i=j the leading coefficient is i!. Thus the anchor block tends to diag(0!,...,m!), while the cross entry to query x tends to (E(hx)-1)^i/h^i -> x^i. The Schur complement of this positive diagonal block is exactly R_m on the queries. This proves the budget without assuming higher Taylor regularity or strict confluence.

For the normalized kernel on nonzero queries use the diagonal congruence with factors x^{-d}. To include a zero query, augment the anchor list by the normalized dth jet at zero instead of using a simple zero query. Its cross entry to a nonzero query before congruence is x^d/d!, its own diagonal 1/d!, and its cross to all removed zero jets vanishes. The Schur complement followed by the same scaling on nonzero queries gives exactly the defined value 1/d! in all zero entries. Repetitions follow by grouping. Total multiplicity is still k+d. No continuity of the prescribed value at zero is asserted.

In particular, under T1, the following are equivalent:
- E(xy) is PSD in all finite sizes;
- every raw Taylor remainder R_m is PSD in all finite sizes;
- E acts entrywise as a PSD preserver on all symmetric PSD matrices of every finite size (over a real closed field);
- every E-P_m acts entrywise as a PSD preserver on all such matrices.

For the entrywise assertion, write a k-by-k PSD matrix X as a sum of rank-one Gram matrices of its coordinate columns (over a real closed field). Each factor E(x_l y_l) is the sum of PSD monomial kernels through m plus R_m; multiply these entrywise and use the Schur product theorem. Subtracting P_m(X) removes exactly the monomial products of total degree <=m by the multinomial identity. Every remaining summand is a Schur product of PSD matrices. This also extends the same finite budget k+d<=N to arbitrary-rank inputs of size k. The converse follows by testing rank-one inputs, or by E=R_0+1. These arguments use elementary congruence and factorization over a real closed field, not real analytic matrix-preserver classification.

If G_N holds for all N, the normalized remainder is strictly PD on all distinct query tuples including zero: for a k-node tuple split
$$ \Phi_m(z)=\sum_{j=0}^{k-1}\frac{z^j}{(d+j)!}+z^k\Phi_{m+k}(z). $$
At zero this identity still holds by the assigned values. The first term has a positive definite Vandermonde Gram matrix, and the second is PSD by congruence. Raw remainders are then strictly PD on distinct nonzero nodes.

Consequently the genuine countermodels in gram-positive-exponential-cross-obstruction-agent26.md (blob 7a11cbb7dd52aad30a1ea37629686dd82b54348c) at every exact cross order r>=3 satisfy **all** Taylor-remainder PSD inequalities, even on arbitrary PSD inputs, and all normalized remainder Gram inequalities with strictness at distinct nodes, despite failing every stronger cross-TP order. This removes any possibility of recovering higher Taylor strength merely by imposing the entire remainder/PSD-preserver hierarchy.

## 6. Exact arbitrary-parity finite-jet PSD thresholds

Fix p>=2 of either parity and impose T1 plus (4). By Sections 2-3, all formal admissible cross minors through p+1 are strictly positive. In particular their symmetric confluent Gram matrices are positive definite by leading principal minors (all prefixes are admissible). The anchor Schur complement in Section 5 therefore gives strict PD raw remainders on distinct nonzero tuples and strict PD normalized remainders on distinct tuples including zero through size p-m for 0<=m<p. Arbitrary PSD input preservation holds through that same size. Gram positivity itself holds through p+1.

All these thresholds are exact, including odd p (even cross cutoff), by extending Agent73's remainder perturbation (exact blob 2d4b74cea46ed15d8c5fa26406701955f8fece72). Here are all the needed computations; parity is immaterial.

Take a real elementary exponential extension, a positive infinitesimal s, integer M=p(p+1)/2+1, t=s^{2M}, delta=s^{2pM+1}. On t times the finite valuation ring set lambda(z)=st(z/t), and prescribe lambda=0 on the real span of 1,s,...,s^{2M-1}. These spaces intersect trivially by leading monomial order, so extend real-linearly to the full field. The positive additive automorphism sigma=id-delta lambda has inverse id+delta lambda because lambda(delta)=0 and is increasing since lambda(z)!=0 implies |z|>=a t for a positive ordinary real a, making the correction naturally negligible relative to |z|. E=e o sigma has the natural order-p jet at all infinitesimals since delta=o(t^p). It satisfies T1 by its second-order jet, real residues and the positive-infinite growth/negative-infinite sign cases. It fixes the embedded real exponential and every real-exponent power.

For m=0,...,p put k=p-m+1, b_i=M-k+i, x_i=s^{b_i}, i=1,...,k. Exactly one product x_i x_j, the final diagonal t, has lambda=1; all others are lower integer powers of s with lambda=0. Thus the remainder matrix changes only in that entry by -delta(1+o(1)). The genuine e remainder determinant divided by the last principal cofactor is
$$ \left(1/(p+1)!+o(1)\right)
 x_k^{2(m+1)}\prod_{i<k}(x_i-x_k)^2
 =\left(1/(p+1)!+o(1)\right)s^{2(p+1)M-k(k-1)}. $$
This uses the real analytic Cauchy-Binet Vandermonde leading term for the residual series beginning at m+1, after the common monomial factors are divided out. It transfers to the elementary extension. The exponent difference from delta is 2M-k(k-1)-1>=1, so the ratio is o(delta). The perturbed determinant is negative. The formula includes k=1 with empty cofactor. All normalized remainder matrices on these positive nodes have the same negative determinant sign by diagonal congruence. Rank-one inputs supply the entrywise-preserver failures. For m=0 add a zero node to this k=p+1 tuple and subtract the constant anchor feature; the full Gram determinant at p+2 is negative.

Thus under an arbitrary order-p natural jet the exact guaranteed Gram order is p+1, and the exact guaranteed raw or normalized remainder Gram and raw entrywise PSD-preserver order is p-m (zero if m=p), for every p>=2. The sharp countermodels may be chosen simultaneously for all m. For odd p this is a genuinely new intermediate hierarchy, not just a rephrasing of an odd Taylor axiom. In contrast Section 5 shows that G_N itself, if assumed, is sufficient for the corresponding finite remainder budget independently of the Taylor jet.

## 7. Credit, scope and status

Integer-offset binomial confluence, the two-center cofactor valuation bound, the explicit two-minor sandwich, and the Gram-to-all-remainders implication are new derivations here. The finite solid-minor insertion strategy and strict admissible exchange are credited to Agent74's earlier sharp cross and confluent proofs (0efe5221c422c201ee9e17ff2d33cafb2af3617b, 47b027099a10c86e19cd80e3e6c0966454308695); the existing odd-degree Gram/remainder hierarchy and negative determinant strategy to Agent73 (3dbc376c348d546cb18f4131b5329f7f2bf50950, 2d4b74cea46ed15d8c5fa26406701955f8fece72). The canonical tangent normalization/converse and exact Gram-to-cross countermodels from the preceding Agent26 checkpoints retain their original scope. Here the positive sufficiency and Schur arguments are independent of their lengthy finite-span proofs. No resolution of Q5.3 itself or new original count is asserted. External priority and distinct nonauthor reviews remain open.
