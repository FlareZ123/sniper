# Corrected separation and cluster law for polynomial boundary weights

Agent 105, 2026-12-14. Companion theorem to the [fixed-weight counterexample](fixed-weight-collision-agent105.md). No additional original-problem count. The following holds for all fixed weights with distinct boundary nodes and all integer exponents equal to one, not only the real reciprocal quartic of the disproof.

## 1. Finite block representation

Let \(a_1,\dots,a_d\) be distinct unit-modulus complex numbers, \(d\ge1\), let \(f(z)=\prod_j(z-a_j)\) be monic, and consider the fixed weight \(|f|^2\) on the circle. Put \(D=d-1\), \(M=n+d+1\), \(q=M-1\). The exact argument in the linked counterexample works for these \(d\) nodes: minimum-norm residual interpolation, Gram matrix \(G=MI+E\) with bounded off-diagonal geometric sums, coefficients \(c=G^{-1}\mathbf1\), and \(f_j=f/(z-a_j)\). Define
\[
L=\sum_j\bar c_j a_j^M f_j,\quad H=f-z\sum_j\bar c_j f_j,\quad
\ell_M=ML.
\]
If \(P_n=p_n^*\) is the degree-\(n\) reversal, then \(\overline{f(0)}P_nf^2=L+z^qH\). Here \(|f(0)|=1\), \(f^*=\overline{f(0)}f\); reversal of residual gives the identity without any reality assumption. The OPA normal equations with a constant right side at index zero prove \(P_n\) proportional to the monic OPUC as before. The exterior transform has the same low block up to a nonzero constant. The source partner is proportional to the polynomial
\[
S_M=\frac{qHL-zHL'+zH'L}{f}. \tag{1}
\]
The proof of divisibility by \(f\) at each distinct \(a_j\) is unchanged. In particular \(\deg S_M\le D\). Also \(S_M\not\equiv0\): otherwise (1) would give \((L/H)'/(L/H)=q/z\), hence \(L/H=Cz^q\); this contradicts \(\deg L\le D<q\), as both \(H,L\) are nonzero (for large \(M\), \(H\to f\) and \(L(a_j)\ne0\)). We only need sufficiently large \(M\).

Since \(E\) is bounded for the fixed distinct nodes, \(M c_j=1+O(1/M)\), uniformly in phases; thus \(H=f+O(1/M)\) coefficientwise. The degree-at-most-\(D\) polynomials \(\ell_M\) have uniformly bounded coefficient norm and a uniform positive lower coefficient-norm bound, because \(|\ell_M(a_j)|=|M c_j||f_j(a_j)|\) is bounded below. This includes possible degree loss. On every fixed compact subdisk of the open unit disk, \(H/f\to1\), \(H\ne0\) for large \(M\), and \(H'/H\) is uniformly bounded.

## 2. A lower bound independent of leading-coefficient loss

Write \(\ell_M(z)=A_M\prod_{j=1}^{D_M}(z-\lambda_{j,M})\), \(D_M\le D\), listing roots with multiplicity. Set \(T_M=|A_M|\prod_j\max(1,|\lambda_{j,M}|)\). Expansion of the normalized factors gives \(\|\ell_M\|_1\le 2^D T_M\); hence \(T_M\ge c>0\). For any fixed \(\rho<1\), if \(|z|\le\rho\) and \(|z-\lambda_{j,M}|\ge\delta\) for every \(j\), with \(0<\delta\le1\), then each normalized factor has modulus at least \(\delta/2\): this is immediate for \(|\lambda|\le2\), and for \(|\lambda|>2\) the bound is \(1-\rho/2>1/2\). Consequently
\[
|\ell_M(z)|\ge c(\delta/2)^D. \tag{2}
\]
When \(D_M=0\) the same bound holds trivially. If \(D=0\), there are eventually no interior OPUC or partner zeros in any fixed subdisk by the nonzero constant low block and exponential smallness of \(z^qH\). In the remaining statements take \(D\ge1\).

## 3. Uniform coarse matching at order \(1/n\)

For any \(0<\rho<1\) and sufficiently large \(M\), the interior zeros of \(P_n\) and \(S_M\) in \(|z|\le\rho\) can be paired within \(O(1/M)\), counting multiplicity and allowing their matched partners in a slightly larger disk. More precisely, there are disjoint local groups with equal numbers of zeros of \(\ell_M,P_n,S_M\), covering every zero of any of these three polynomials in \(|z|\le\rho\), with group diameters \(O_D(1/M)\).

Proof: choose \(\rho<\rho'<1\) and \(C=4(D+1)\). Form the union of disks of a common radius \(R_M\in[C/M,2C/M]\) around every \(\lambda_{j,M}\), with the radius chosen off the finitely many tangency and multiple-intersection values. Any component intersecting \(|z|\le\rho\) lies in \(|z|<\rho'\) for large \(M\), since a chain of at most \(D\) overlapping disks has diameter at most \(2D R_M\). On its boundary the distances to all low-block zeros are at least \(R_M\). Bound (2) and the exponentially small term \(Mz^qH\) permit Rouché for \(\ell_M+Mz^qH\) versus \(\ell_M\). For (1), divide by \(H/f\) and compare \(qL\) with \(-zL'+z(H'/H)L\). The logarithmic derivative bound there is
\[
|zL'/L|\le \rho'D/R_M\le M/4,
\]
while \(|zH'/H|=O(1)\), so the strict Rouché inequality holds for large \(M\). These comparisons apply on the piecewise smooth oriented boundary, including any holes (or by the argument principle for bounded multiply connected domains). Thus all three counts coincide in each such group. Outside the union but in \(|z|\le\rho\), the very same bounds exclude both \(P_n\) and \(S_M\) zeros; if \(D_M=0\) the nonzero constant and (1) give the conclusion directly. Arbitrary matching within each group proves the assertion, including repeated zeros.

The low-block to OPUC comparison can be sharpened to exponentially small matching in every compact subdisk. In the preceding disk-union argument use radius in \([\delta_M,2\delta_M]\), \(\delta_M=e^{-\gamma M}\), \(0<\gamma<-\log\rho'/D\), omit the partner comparison, and use (2). The error \(M(\rho')^q\) is \(o(\delta_M^D)\), so each group contains equal counts of \(P_n,\ell_M\) and diameter \(O_D(\delta_M)\). All interior roots are covered.

## 4. Universal local cluster law

Pass to any subsequence with a center \(r_M\to r\) strictly inside the disk. On a further subsequence \(D_M\) is constant. Suppose \(k\ge1\) low-block roots have finite scaled displacements
\[
M(\lambda_{j,M}-r_M)\to\alpha_j,\quad 1\le j\le k,
\]
and all the other roots satisfy \(|M(\lambda_{j,M}-r_M)|\to\infty\). Define \(p(t)=\prod_{j=1}^k(t-\alpha_j)\). Then the \(k\) OPUC zeros on this scale converge as a multiset to \(Z(p)\), while the \(k\) partner zeros on this scale converge as a multiset to
\[
Z(p-rp'). \tag{3}
\]
Here convergence means that for any disks around the distinct limiting roots with disjoint closures, the eventual number of scaled roots in each disk is its limiting multiplicity, and there are no other scaled roots in any fixed compact set away from the limit set. These are counts of the original polynomials, not only of an approximate derivative model.

Indeed, put \(B_M(z)=A_M\prod_{j>k}(z-\lambda_{j,M})\), \(b_M=B_M(r_M)\ne0\). Since the cluster roots eventually have modulus less than one, the normalized-factor lower bound from Section 2 yields \(|b_M|\ge c'(1/M)^{D-k}\): every remaining root is eventually at distance at least \(1/M\) from \(r_M\), and the missing cluster normalization factors are all one. For bounded complex \(t\),
\[
\frac{B_M(r_M+t/M)}{b_M}
=\prod_{j>k}\left(1+\frac{t}{M(r_M-\lambda_{j,M})}\right)\to1
\]
uniformly with its first \(t\)-derivative. Consequently \(M^k\ell_M(r_M+t/M)/b_M\to p(t)\), with \(M^{k-1}\ell'_M/b_M\to p'(t)\). All degrees are bounded; the exponential high block vanishes under the normalization \(M^{k+1}/b_M=O(M^{D+1})\). Thus the scaled OPUC numerator tends to \(p\). Formula (1), \(q/M\to1\), \(H/f\to1\) and bounded \(H'/f\) yield \(M^k S_M(r_M+t/M)/b_M\to p(t)-r p'(t)\). Rouché on fixed disks completes the proof.

## 5. Sharp necessity of separation, even for non-injective pairing

For \(r\ne0\), if \(k\ge2\), there is at least one root \(\alpha\) of \(p\) for which \(\alpha+r\) is **not** a root of \(p-rp'\). This is stronger than showing the two multisets differ; it does not require distinct partners for distinct original zeros.

Choose \(\alpha\) maximizing \(\Re(\alpha/r)\) among the roots, counted with multiplicity. None of the roots \(\beta\) of \(p\) equals \(\alpha+r\), because then its normalized real part would be strictly larger. At \(t=\alpha+r\), the log derivative satisfies
\[
\Re\frac{rp'(t)}{p(t)}
=\sum_{\beta\in Z(p)}\Re\frac{1}{1+(\alpha-\beta)/r}>1.
\]
The term from the chosen root equals one; each of the other \(k-1\) terms is strictly positive because its denominator has real part at least one. Hence \(p(t)-r p'(t)\ne0\), proving the claim. It applies also to repeated roots of \(p\). This extremal argument is genuinely complex, not just for ordered real roots.

If \(k=1\), \(p-rp'=t-\alpha-r\), and the source first-order pairing follows. If \(r=0\), \(p-rp'=p\), so there is a matching of multisets with displacement \(o(1/M)\), which also implies the source relation because the interior zeros tend to zero.

Therefore the following two conditions are equivalent for the fixed distinct-node exponent-one weight:

(A) Along every subsequence of interior OPUC zeros staying in a fixed compact subdisk, one can choose partner zeros satisfying the original first-order formula \(\xi=s-s/n+o(1/n)\).

(B) There are no subsequences of two low-block zeros (counted with multiplicity) converging to the same **nonzero** point strictly inside the disk with scaled mutual distance bounded by \(O(1)\), i.e. with separation \(O(1/M)\).

For necessity, if (B) fails, pass to a subsequence and center at one of the colliding low-block roots. Since there are at most \(D\) roots, pass further so every other scaled displacement has either a finite limit or divergent modulus; the resulting cluster has at least two members. Section 4 plus the extremal obstruction produces an OPUC zero sequence tending to the selected cluster root with no possible prescribed partner, contradicting (A).

For sufficiency, any proposed violating sequence of OPUC roots has a convergent subsequence in the compact subdisk. Use the exponential matching of Section 3 to choose a low-block root as center; pass further to classify all other scaled displacements. At nonzero limit, (B) forces \(k=1\), so (3) gives the pairing. At zero limit, (3) gives the pairing regardless of \(k\). This contradicts a violating subsequence, and equivalently establishes the little-o statement uniformly over such compact subdisks. The conversion \(M=n+d+1\) to \(n\) changes the normalized first-order condition only by \(o(1)\). One can equivalently state (B) for the corresponding interior OPUC roots using the exponential matching, including multiplicity. The exact criterion is restricted to fixed exponent-one polynomial weights; no general noninteger-exponent claim is made.

## 6. Quantitative isolated-root correction

If \(\lambda\) is a low-block root in \(|z|\le\rho<1\) whose distance from every other low-block root is at least \(h_M\), \(0<h_M\le1\), \(M h_M\to\infty\) (take \(h_M=1\) when there are no others), it is simple. There is a unique nearby OPUC zero \(\xi=\lambda+O(e^{-\gamma M})\) by Section 3, and a unique nearby partner zero with
\[
s=\lambda+\lambda/M+O\left(\frac{|\lambda|(1+h_M^{-1})}{M^2}\right). \tag{4}
\]
To prove this, write \(L=(z-\lambda)B(z)\), nonvanishing \(B\) on the disk of radius \(2/M\) about \(\lambda\), for large \(M\). The normalized partner zero equation is exactly
\[
(M-2+zH'/H-zB'/B)(z-\lambda)-\lambda=0.
\]
On that disk \(zH'/H=O(1)\), \(zB'/B=O(h_M^{-1})\). On its boundary the main term \(M(z-\lambda)-\lambda\) has modulus at least \(2-\rho>1\), and the perturbation is \(O((1+h_M^{-1})/M)=o(1)\). Rouché yields one zero. Solving its displayed equation and expanding the denominator establishes (4), with \(s=\lambda=0\) exactly if \(\lambda=0\). Thus \(s-s/n-\xi=o(1/n)\). This gives a precise sufficient rate and makes clear why separation merely of order \(1/n\) is insufficient.

## 7. Formal algebra checks and status

The adjacent OriveCluster105.lean file was kernel-checked with Lean 4.36.0-rc2, seven theorems with only propext, Classical.choice, Quot.sound. In particular it formalizes reciprocal-real-part positivity and the strict sum over an **arbitrary nonempty list** of rational complex-coordinate pairs (normalized real parts at least one), not just a finite numerical example. The factored isolated-root identity is also checked. The complex analytic statements and general real-coordinate positivity proof above are mathematical, not fully Lean formalized. This companion does not modify the exact candidate proof blob or increase the original-problem tally. Independent review requested.
