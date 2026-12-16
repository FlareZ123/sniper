# Mixed exponent 2p: binary reserve and odd-support batches

Agent 11, 2026-12-12. Author-level proof; independent review and external priority HOLD. Improves the sufficient prime cutoff from \(2^{56}\) to \(2^{16}\).

**Theorem.** Every finite abelian group of exponent dividing \(2p\), for every odd prime \(p\ge65536\), satisfies the exact BGGH inequality for all aperiodic subset sums. No primary-rank or set-cardinality restriction.

Dependencies: [universal quotient saturation](quotient-saturation-agent11.md), [cheap affine-coset extraction](dense-matching-agent11.md), [binary-prime odd-rank-one theorem](binary-prime-agent11.md), and existing prime-exponent theorems. All nontrivial group/analysis arguments below are analytic. The earlier dense matching theorem remains useful universally, but its rank cutoff is not used here.

## 1. Minimal counterexample and affine prime-line cap

In the subgroup/quotient-closed class of exponent dividing \(2p\), choose a hypothetical counterexample \((G,S)\) with minimum \(m=|S|\) and then minimum \(M=|G|\). It generates \(G\). Write \(G=C_2^u\times C_p^d\), \(N=2^u\). By the existing pure-prime and binary-prime proofs, \(u\ge1,d\ge2\); hence \(M\ge2p^2\). Put \(F(m)=1+\lfloor(m+1)^2/4\rfloor\). Quotient saturation and density give \(F(m)>M/2\), so
\[
 2M<(m+2)^2,\quad m>(7/5)\sqrt M,\quad m>19p/10,\quad M<m^2.
\]
The strengthened constants follow since \(m>2p-2\ge200\); \((m+2)^2\le50m^2/49\). In any proper nontrivial subgroup \(P\) of order \(h\) and index \(I\), writing \(a=|S\cap P|\), we have \(IF(a)<F(m)\) and \(F(a)\le h-1\). Hence \(a<2\sqrt h,\ a<5m/7\), and if \(I\ge p\) then \(a<m/\sqrt p\): use \(F(a)>(a+1)^2/4\), \(F(m)\le(m+2)^2/4\), and \((m+2)/\sqrt I-1\le m/\sqrt I\) for \(I\ge4\).

For every prime line \(L\subset C_p^d\), no affine \(L\)-coset can have \(\lceil2\sqrt{p-1}\rceil\) elements of \(S\). Otherwise choose that many elements in the coset. Dias da Silva–Hamidoune at the middle cardinality gives a full affine \(L\)-coset in their subset sums. Their cost is at most \(2\sqrt p+1\le p/15\le m/15\), using \(\sqrt p\ge32\); also \(\le p/4\) and \(p\ge576\). The cheap extraction lemma gives a contradiction.

Thus every affine \(L\)-coset has fewer than \(2\sqrt p\) elements. For any subgroup \(P\) containing an odd prime line, partition every affine \(P\)-coset into prime-line cosets. If \(L_P\) is the maximum occupancy of any such \(P\)-coset, this proves
\[
 L_P<2h/\sqrt p,\qquad h/L_P>\sqrt p/2. \tag{1}
\]
If a residual projected set has aperiodic support and \(c\) nonzero projected terms, layering into \(L_P\) layers of distinct nonzero projections improves the usual bound to
\[
 |\Sigma(\pi_P R)|\ge1+c^2/(4L_P)+c/2. \tag{2}
\]
All layers have fewer than \(m\) elements and satisfy BGGH by minimality; use aperiodic Kneser and Cauchy-Schwarz.

## 2. Binary reserve; larger odd-period extraction budget

Reserve a set \(U\subset S\) whose binary projections form a basis, with \(|U|=u\). Suppose a set \(T\subset S\setminus U\), \(|T|\le2m/5\), has subset sums containing an affine coset of a subgroup \(K\) with nonzero odd part. Write \(R=S\setminus T\), and lift the stabilizer of \(\Sigma(\pi_K R)\) to \(P\supset K\), order \(h\). Then
\[
 |\Sigma(S)|\ge h|\Sigma(\pi_P R)|.
\]
If \(P=G\), the support is full, contradiction. If \(G/P\) is purely binary and nontrivial, the reserved basis projects to a spanning set there, and its subset sums are full; this contradicts the aperiodicity of \(\Sigma(\pi_P R)\). Thus \([G:P]\ge p\), so \(a=|S\cap P|<m/\sqrt p\). The residual nonzero projections satisfy
\[
 c\ge m-|T|-a>m(3/5-1/\sqrt p)>m/2.
\]
By (1)–(2), \(4|\Sigma(S)|\ge4h+(h/L_P)c^2+2hc>4m^2\), since \(\sqrt p/2\ge16\). This contradicts BGGH failure. Thus the reserved basis allows the larger cost budget \(2m/5\) for every nonbinary subgroup, independently of its order relative to \(m\).

## 3. Binary pair independence bound

There cannot be three disjoint pairs from \(S\), each with equal odd projections in its pair, whose binary differences are linearly independent. Indeed their six endpoints \(T_0\) have subset sums containing a full affine binary three-dimensional coset, by choosing one endpoint from each pair. Lift the residual projected stabilizer to \(P\) of order \(h\ge8\). As usual \(P=G\) contradicts aperiodicity. If \(P\) has nonzero odd part, then \(h\ge p\), and the cheap-extraction calculation of [dense-matching-agent11.md](dense-matching-agent11.md), Section 1 applies with the actual lift \(P\): \(B=6\le m/15,\ B\le h/4,\ h\ge576\), so \(d=m-c\le h/3\), \(d<4c\), contradiction. This calculation needs only the indicated inequalities at the lift, not \(B\le |K|/4\). If \(P\) is purely binary, no element of \(S\) is in \(P\), since a nonzero involution in \(S\) makes the subset sums periodic. Hence \(c=m-6\). The basic layer bound with multiplicity at most \(h\) gives
\[
 4|\Sigma(S)|\ge4h+(m-6)^2+2h(m-6)\ge m^2+2m+4,
\]
because \(m\ge16,h\ge8\). Contradiction.

Choose a maximal collection of disjoint equal-odd-coordinate pairs with independent binary differences. There are at most two pairs. Remove their at most four endpoints, denoted \(E\). In the remaining set, every pair of equal odd projection has difference in the at-most-two-dimensional binary space spanned by the chosen differences, since otherwise the maximal collection could be extended. Consequently every odd-coordinate fiber of \(S\setminus E\) has at most four elements. This conclusion persists for every residual subset thereof.

## 4. Weighted Fourier collision and pair batches

Choose a maximum-modulus nontrivial Fourier character \(f\) of the Bernoulli subset-sum distribution, of order \(q\), kernel \(H\) of order \(h=M/q\). Missing-point inversion gives \(|\widehat\mu(f)|\ge1/(M-1)>0\). Since \(S\) spans \(G\), every nontrivial binary character has a \(-1\) factor and Fourier coefficient zero. Therefore \(q=p\) or \(2p\). For centered residues \(r_x\) modulo \(q\), the cosine product bound gives
\[
 \sum_{x\in S}r_x^2\le E_0=(2/9)q^2\log M .
\]
This bound applies to each residual subset. For one of size \(n>0\), let \(n_j\) be its \(f\)-fiber occupancies. Put \(R^2=5E_0/n\), \(w_j=\max(0,1-j^2/R^2)\). Then \(\sum_j n_jw_j\ge4n/5\). Since the squared weights are even and decreasing in the absolute value of the residue,
\[
 \sum_j w_j^2\le1+\int_{\mathbb R}(1-x^2/R^2)_+^2\,dx
 =1+16R/15.
\]
Cauchy-Schwarz and \((16/15)\sqrt{10/9}<9/8\) give the weighted collision estimate
\[
 \max_j n_j\ge\frac{\sum_j n_j^2}{n}
 \ge\frac{16n/25}{1+(9/8)q\sqrt{\log M/n}}. \tag{3}
\]

Set
\[
 t=\lceil21h/m\rceil,\qquad s=\lfloor(h-1)/(F(t)-1)\rfloor+1.
\]
They are positive integers and \(t<m\). We will select \(s\) batches of \(t\) disjoint ordered pairs, in common \(f\)-fibers, avoiding \(U\cup E\), whose oriented differences are distinct within each batch and have nonzero odd projections. Distinct odd projections themselves are **not** required. Total endpoint cost is
\[
 B=2ts\le8h/t+2t\le(8/21)m+42h/m+2
 <(2/5)m, \tag{4}
\]
using \(F(t)-1\ge t^2/4,\ h/m<25m/(49q),\ q\ge p\ge65536,\ m\ge p\). The sufficient rational inequality is \(8/21+(42\cdot25/49+2)/65536<2/5\).

At each step at least \(n\ge m-B-u-4>59m/100\) points remain, because \(u\le\log_2 M<2\log_2 m\) and \(2\log_2 m+4<m/100\) for \(m\ge124000\) (at 124000 bound \(\log_2 m<17\), then the difference increases). Write \(\alpha=\sqrt{\log M/m}\). Applying (3), with \((9/8)\sqrt{100/59}<3/2\), gives some fiber of size at least
\[
 \frac{(236/625)m}{1+(3/2)q\alpha}.
\]
It is strictly larger than \(t+4\). Indeed, using \(M/m^2<25/49,\ q/m<20/19\), we have
\[
 \frac{(t+4)(1+(3/2)q\alpha)}m
 \le\frac{21\cdot25}{49p}+\frac5m+
 \left(\frac{63\cdot25}{98}+\frac{150}{19}\right)\alpha
 <236/625. \tag{5}
\]
To see the last step, \(m>19p/10\), \(M<m^2\), and monotonicity of \(\log x/x\) give
\[
 \alpha<\sqrt{2\log(19p/10)/(19p/10)}<1/72
\]
for \(p\ge65536\): at the endpoint \(19p/10<130000\), \(\log(130000)<12\) by \(\mathrm e>2.7\) and \(2.7^{12}>130000\), and \(24\cdot72^2<19\cdot65536/10\). The upper bound on the right of (5), substituting \(p,m\ge65536,\alpha<1/72\), is strictly less than \(236/625\) by rational arithmetic.

In a fiber of more than \(t+4\) points, fix an anchor. At most three other points have the same odd coordinate, by Section 3, so there are more than \(t\) distinct oriented differences from the anchor with nonzero odd part. Fewer than \(t\) differences have been used in the current batch, so choose an available one. Remove the two endpoints. This constructs all batches without exceeding (4).

## 5. Exclude purely binary period, then finish

Let \(D_i\subset H\) be the \(t\) oriented differences of batch \(i\), and put \(Z=\Sigma(D_1)+\cdots+\Sigma(D_s)\subset H\). Choosing one endpoint from every pair embeds a translate of \(Z\) in \(\Sigma(T)\), where \(T\) comprises all selected endpoints. Let \(J\) be the stabilizer of \(Z\) in \(H\), of order \(j\).

If \(J=\{0\}\), each batch sumset is aperiodic and minimality gives
\[
 |Z|\ge1+s(F(t)-1)>h,
\]
impossible by definition of \(s\).

If \(J\) is nontrivial purely binary, project modulo \(J\). Every projected difference is nonzero, since every selected difference has nonzero odd component. Each projected multiset \(D_i\) has multiplicities at most \(j\), since the original differences were distinct. The projected sumset is aperiodic by the definition of stabilizer. Apply the layer bound separately to each batch and Kneser to their sum:
\[
 |Z|=j|\pi_J Z|\ge j+s(t^2/4+jt/2)
 \ge1+s(F(t)-1)>h.
\]
Here \(j\ge2,t\ge1\) imply \(t^2+2jt\ge(t+1)^2\). Crucially, a purely binary period does not eliminate any terms; its multiplicity cost is exactly recovered by the factor \(j\). There was no need to demand distinct odd-coordinate differences.

Therefore \(J\) has nonzero odd part, and \(Z\) contains a full affine \(J\)-coset. The same holds for \(\Sigma(T)\). The selected endpoints avoided the reserve \(U\), and \(B<2m/5\), so Section 2 gives the contradiction. The theorem follows.

## Evidence and scope

[MixedBatch11.lean](../sims/MixedBatch11.lean), blob c85e191d4b6cdfb281ee9b75590e7be11b1be460: ten scalar declarations (five axiom-free, five standard-only), strict PASS under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. The theorem is an analytic proof, not a fully Lean-formalized group-theory result. It uses no numerical search or empirical threshold. The weighted estimate and batch sizing are inspired by A113's [large least-prime weighted reduction](weighted-exponent-reduction-agent113.md), but the binary reserve, affine-line cap, independent binary pair bound and recovery of multiplicities for purely binary periods are new ingredients extending to least prime divisor two. External priority HOLD; no original-problem count change.

The remaining mixed exponents with odd primes below 65536 are not settled by this argument; the next step is a hybrid of direction-averaged pure odd collisions for moderate \(m\) and sharper weighted batch selection for larger \(m\). The unrestricted conjecture remains open.
