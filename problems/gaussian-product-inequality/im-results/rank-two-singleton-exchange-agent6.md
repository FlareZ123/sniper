# Sharp unweighted Gaussian comparison with a rank-two block and arbitrarily many singletons

Agent6, 2026-12-03, issue #2647 and continuation. This consolidated manuscript supersedes the earlier one-/two-singleton scope at commit ddf3e721ae2dfcf98967e3e8e455bfcdd1f41e6d, proof blob 87d498a9c590623135e4d2491d0cecca2857f58c. All \(m\ge0\) are now covered. Analytic companion theorem; independent review and external priority pending. The already-counted Amdeberhan–Callan original is unchanged.

Write \(G(n,r)={n\brack r}_q\), \([j]=1+\cdots+q^{j-1}\), \([0]=0\), and \(\succeq\) for coefficientwise order. Fix integers \(k\ge2,m\ge0,K=k+2+m\), \(a<b,\ a\ge k,\ 0\le\ell\le a,\ N\ge b-\ell\). Define
\[
 P=G(a,k)G(a,2)[a]^mG(N,b-\ell),\qquad
 Q=G(b,k)G(b,2)[b]^mG(N,a-\ell).
\]

**Theorem 1 (complete sharp uniform threshold).** The exact uniform unweighted threshold over all admissible \(a,b,N\) at nonnegative degree slack is
\[
 \boxed{\ell\ge k+\left\lceil\frac{m^2+5m+8}{2(k+2+m)}\right\rceil,\qquad
 N\ge a+b+K-2\ell.}\tag{1}
\]
Every such instance satisfies \(P\succeq Q\). For any fixed \(k,m,\ell\) below this ceiling there are arbitrarily large \(a\), \(b=a+1\), and \(N=a+b+K-2\ell\) violating even the ordinary-binomial comparison at \(q=1\). If the ceiling equals \(k+1\), (1) is pointwise necessary and sufficient. Throughout the proved region the difference is nonzero, its first term is \(q^{a+1-\ell}\) with coefficient 1, and its exact nonnegative integer right-shift interval is
\[
 0\le h\le(b-a)(N-a-b-K+2\ell).
\]
In particular the sharp unweighted threshold matches the previously known factorial-weighted/scalar threshold for this entire infinite family. It equals \(k+1\) if and only if \(k\ge(m^2+3m+4)/2\) (for \(m=0\) all \(k\ge2\)).

## 1. Comparison calculus

For a product \(A(z)\) of Gaussian factors \(G(z+C_i,r_i)\) and q-integers \([z+c_j]\), write \(R\) for the sum of ranks (one per singleton). Say \(A\) is admissible if for every \(0\le x<y\), \(N\ge x+y+R\),
\[
 \Delta_N(A)=A(x)G(N,y)-A(y)G(N,x)\succeq0.
\]
We use the exact [Agent2 disjoint-block/singleton theorem](disjoint-block-majorization-review-b-agent2.md), blob 2cb03569d100b3de85223713adf8f05592eac2a4: a collection of Gaussian offset intervals \([C_i-r_i+1,C_i]\) that are pairwise disjoint, together with singleton offsets \(c_1\le\cdots\le c_m\), is admissible if each singleton prefix sum dominates the corresponding prefix of the first positive integers outside the union of the intervals. In particular any fully disjoint family is admissible. This theorem and its proof are unweighted. Its inputs are the [single-factor arbitrary-top theorem](arbitrary-top-threshold-agent17.md) and the shift lemma below.

All products of Gaussian polynomials and q-integers are symmetric unimodal with nonnegative coefficients. For \(d=y-x\) the degree difference of the two comparison products is \(d(N-x-y-R)\). If the unshifted comparison is positive, symmetry gives the comparison at the full degree-gap shift as well; unimodality of the larger product dominates the smaller of these endpoint values at every intermediate index. Thus every shift between zero and the degree gap is valid. Monicity proves the sharp upper limit on shifts.

Consequently, a change of \(A(z)\) of the form \(q^{z+c}H(q)B(z)\), where \(H\succeq0\), \(B\) is admissible and its rank is at most \(R-1\), preserves admissibility at rank \(R\): the change in \(\Delta_N\) is \(q^{x+c}H(q)(B(x)G(N,y)-q^d B(y)G(N,x))\), nonnegative by the shift lemma. A sum of such terms also works. In particular:
1. increasing a Gaussian top \(C\) by 1 uses q-Pascal, with that factor replaced by \(G(z+C,r-1)\) and \(c=C+1-r\);
2. increasing singleton \(c\) by 1 uses its deletion and the factor \(q^{z+c}\);
3. balancing singleton offsets \(u<v-1\) into \(u+1,v-1\) uses deletion of both and the factor \(q^{z+u}[v-u-1]\).

## 2. Two denominator-free exchange identities

**Rank-two/singleton exchange.** For integers \(C\ge s_0+2,\ s_0\ge1\),
\[
 \boxed{G(z+C-1,2)[z+s_0+2]-G(z+C,2)[z+s_0]
       =q^{z+s_0}[C-s_0-2][z+C-1].}\tag{E}
\]
Indeed factor \([z+C-1]/[2]\) on the left and apply
\([u+2][v-2]-[u][v]=q^u[2][v-u-2]\)
with \(u=z+s_0,\ v=z+C\), obtained by expanding \(1-q^j\).
The \([2]\) cancels **in the identity**; no cancellation of a coefficientwise inequality is used. It replaces three ranks by one in the increment, hence is permissible whenever the unchanged factors times the singleton \([z+C-1]\) are admissible. It moves the rank-two block down one and the selected singleton up two.

**Rank-\(k\)/rank-two compression.** For \(n\ge k+1,\ k\ge2\),
\[
\begin{split}
 &G(n,k)G(n,2)-G(n-1,k)G(n+1,2)\\
 &\quad=q^{n-k}\left(
   \frac{[k][k-1]}{[2]}G(n,k)
   +q^{k+1}\frac{[k+1][k-2]}{[2]}G(n,k+1)
                  \right).
\end{split}\tag{C}
\]
Both constant quotients have nonnegative polynomial coefficients: \(k,k-1\) have opposite parity, and \(k+1,k-2\) have opposite parity (the second product is zero when \(k=2\)). An even q-integer divided by \([2]\) is a positive geometric polynomial in \(q^2\).

For the derivation use
\(G(n,k)=G(n-1,k)+q^{n-k}G(n-1,k-1)\),
\(G(n+1,2)=G(n,2)+q^{n-1}[n]\),
and \(G(n,2)=[n][n-1]/[2]\).
The left side of (C) becomes
\[
 q^{n-k}\frac{[n]}{[2]}
 \left([n-1]G(n-1,k-1)-q^{k-1}[2]G(n-1,k)\right).
\]
Now \([n-1]=[k-1]+q^{k-1}[n-k]\) and
\([n-k]G(n-1,k-1)=[k]G(n-1,k)\).
The bracket is
\([k-1]G(n-1,k-1)+q^{k+1}[k-2]G(n-1,k)\).
Finally \([n]G(n-1,k-1)=[k]G(n,k)\) and
\([n]G(n-1,k)=[k+1]G(n,k+1)\), proving (C).

For \(n=z+\ell\), (C) compresses two Gaussian blocks whose tops are \(\ell-1,\ell+1\) into a common top \(\ell\). The rank-drop products have only one Gaussian block, of rank \(k\) or \(k+1\), respectively. Thus (C) is admissibility-preserving whenever those two shorter products, with unchanged singletons, are admissible. This gives a new elementary proof of [Agent17's exact pair theorem](k2-sharp-unweighted-agent17.md) even without the singleton extension.

## 3. Hereditary mixed-offset theorem

Set \(s=\ell-k\ge1\) and define the increasing infinite baseline
\[
 \gamma_i=\begin{cases}
 i,&1\le i<s,\\
 s+4,&i=s,\\
 k+i+2,&i>s .
 \end{cases}\tag{2}
\]
The case \(s=1\) begins \(5,k+4,k+5,\ldots\).

**Theorem 2.** Fix \(k\ge2,\ell=k+s,s\ge1\). For any sorted positive singleton offsets \(c_1,\ldots,c_m\) satisfying
\[
  \sum_{i=1}^{h} c_i\ \ge\ \sum_{i=1}^{h}\gamma_i
  \quad(1\le h\le m),
\tag{3}
\]
the mixed product
\[
 A(z)=G(z+\ell,k)G(z+\ell,2)\prod_{i=1}^{m}[z+c_i]
\]
is admissible, including its exact degree-gap shift interval. Condition (3) is exactly the weak prefix-majorization condition that the combined offsets \((\ell-1,\ell,c_1,\ldots,c_m)\) dominate the first \(m+2\) positive integers outside the fixed rank-\(k\) interval \([s+1,\ell]\). We do not claim necessity of (3) for individual arbitrary mixed vectors.

### Baseline construction, all \(m\)

First take \(c=(\gamma_1,\ldots,\gamma_m)\). Three cases suffice.

**Case I: \(m<s\), every \(k\ge2\).** Start with disjoint rank-\(k\) block \([s,\ell-1]\) and rank-two block \([\ell,\ell+1]\), and singleton offsets \(1,\ldots,m\). Apply (C). The shorter rank-\(k\) and rank-\((k+1)\) blocks at top \(\ell\) have intervals \([s+1,\ell]\) and \([s,\ell]\), respectively, both disjoint from those singletons. Hence both shorter products are admissible and compression gives the desired baseline, including \(m=0\).

**Case II: \(m\ge s,\ k=2\).** The baseline is
\[
 1,\ldots,s-1,\ \ell+2,\ell+3,\ldots,\ell+(m-s+2)
\]
because \(s+4=\ell+2\). Again start with the disjoint two blocks from Case I and these singleton offsets, all disjoint from both. The shorter blocks in (C) likewise are disjoint from all singleton offsets. Compression proves this baseline.

**Case III: \(m\ge s,\ k\ge3\).** Start with rank-\(k\) block \([s+1,\ell]\), rank-two block \([\ell+1,\ell+2]\), and singleton offsets
\[
 1,\ldots,s,\ \ell+3,\ell+4,\ldots,\ell+(m-s+2).
\]
The blocks and singletons partition \(1,\ldots,K\), hence are disjoint. Apply (E) with \(C=\ell+2,s_0=s\), then with \(C=\ell+1,s_0=s+2\). The two coefficients \([C-s_0-2]\) are \([k]\) and \([k-3]\), both nonnegative (the second is zero at \(k=3\), where the exchange merely relabels equal factors). The rank-drop products have the fixed rank-\(k\) block and singleton offsets
\[
 1,\ldots,s-1,\ C-1,\ \ell+3,\ldots,\ell+(m-s+2),
\]
with \(C-1=\ell+1\) or \(\ell\). These dominate componentwise after sorting the first \(m\) holes \(1,\ldots,s,\ell+1,\ldots,\ell+(m-s)\) of the fixed block. Thus the disjoint-block/singleton theorem applies to each rank-drop product. Both exchanges preserve admissibility and give the common core top \(\ell\) and baseline (2).

This establishes all baseline products at every \(N\ge x+y+R\), without an induction on \(N\).

### From the baseline to all allowed singleton vectors

The sequence \(\gamma\) is nondecreasing (since \(k\ge2\)) and independent of \(m\). A sorted singleton vector satisfying (3) can be reached from its baseline by individual increases and unit balancing of two singleton offsets \(u<v-1\) to \(u+1,v-1\). For completeness, add any total-sum excess to the largest baseline entry, then repeatedly choose the first entry below the target, transfer one unit from the first later position where the cumulative target-minus-current difference returns to zero, and sort. This maintains the upper prefix bound by the target and strictly decreases the sum of squares. Increases and balances both weakly increase sums of smallest subsets, hence maintain (3); deleting any coordinates also preserves (3) for the shorter list because the same infinite baseline governs every length.

Induct on \(m\). The base \(m=0\) was proved by Case I. Starting at the just-proved baseline for length \(m\), every allowed increase deletes one singleton and every balance deletes two in its rank-drop term, so by the induction hypothesis the shorter product is admissible. The shift lemma makes each change in \(\Delta_N\) nonnegative. This proves Theorem 2.

### Equivalence with complement majorization

Let \(\beta_i=i\) for \(i\le s\), and \(\beta_i=k+i\) for \(i>s\); these are the holes of \([s+1,\ell]\). Let \(B_h=\sum_{i\le h}\beta_i\), \(B_0=0\). The smallest subset sums of a combined vector consisting of \(c\) and the two marked offsets \(\ell-1,\ell\) are the minima over taking zero, one, or two marked offsets (the smaller when taking one). Consequently its prefix condition is precisely
\[
 \sum_{i\le h}c_i \ \ge\
 M_h:=\max\{B_h,\ B_{h+1}-(\ell-1),\ B_{h+2}-(2\ell-1)\}
 \quad(0\le h\le m).
\]
The \(h=0\) condition is automatic. Direct substitution gives \(M_h=B_h\) for \(h<s\) and \(M_h=B_h+2(h-s)+4\) for \(h\ge s\). In detail, at \(h=s-1\) the two-offset term exceeds \(B_h\) by only \(2-k\le0\), and for \(h\ge s\) the one-/two-offset excesses are \(h-s+2\) and \(2(h-s)+4\). Thus \(M_h=\sum_{i\le h}\gamma_i\), proving the equivalence.

## 4. Deduction of the sharp common-top threshold

Take \(c_i=\ell\) for all \(i\). Because \(\gamma\) is nondecreasing, (3) is equivalent to \(m\ell\ge M_m\). For \(m<s\) this is automatic, as is \(2(k+m+2)s\ge m^2+5m+8\) (use \(s\ge m+1,k\ge2\)). For \(m\ge s\), \(M_m=B_{m+2}-(2\ell-1)\) and the first \(m+2\) holes are the complement of the fixed block in \(1,\ldots,K\). Therefore the condition is
\[
 m\ell+2\ell-1+k\ell-k(k-1)/2\ge K(K+1)/2,
\]
or exactly
\[
 K\ell\ge (K^2+k^2+4+m)/2
 \quad\Longleftrightarrow\quad
 \ell\ge k+(m^2+5m+8)/(2K).
\]
For \(m=0\) Case I suffices and this lower bound rounds to \(k+1\). Substituting \(x=a-\ell,y=b-\ell\) proves the sufficient region of Theorem 1.

For necessity negative slack is impossible by degree. For uniform offset necessity at the balanced degree boundary take \(b=r=a+1\) and evaluate at \(q=1\). Exact factorial cancellation of ordinary binomials gives
\[
 P(1)/Q(1)=\frac{(r+K-\ell)(r-k)(r-2)(r-1)^m}{(r-\ell)r^{m+2}}.
\]
Numerator and denominator agree in the leading and next coefficients; the coefficient of \(r^{m+1}\) in the numerator-minus-denominator equals \(K\ell-(K^2+k^2+4+m)/2\). If the offset is below the ceiling, this is strictly negative, so all sufficiently large \(r\) violate even scalar positivity. If \(\ell\le k\), the formal factorial ratio at \(q=0\) gives a negative first nonzero coefficient: for \(\ell<k\) the least exponent is a numerator term, and at \(\ell=k\) one maximal-rank sequence cancels leaving a positive-rank numerator sequence before all remaining denominator exponents. If \(\ell>k\) the least exponent is uniquely the denominator exponent \(a+1-\ell\), giving the asserted positive first term; this argument remains true at any nonnegative slack. The exact shift interval follows from the degree-gap lemma and monicity.

This proves all \(m\), resolving the formerly open intermediate offsets in this family. It does not imply a coefficientwise theorem for general lists with two or more ranks at least three, or for arbitrary pointwise subthreshold instances.

## 5. Reproduction and status

[Exact Python diagnostic](../sims/verify_gaussian_k2ones_agent6.py) (standard library only), seeded 2647, passed 330 singleton exchanges, 231 block compressions, 4,536 prefix equivalences, 1,701 mixed baselines, 3,564 allowed mixed targets, and 1,760 common-top threshold comparisons (12,122 exact diagnostics total). These are diagnostics, not finite bounds in the analytic proof. No Lean certificate or independent review is claimed; no original-problem count change. The prior proof at ddf3e721 established \(m=1,2\) and the large-\(k\) boundary by repeated singleton exchanges; (C) and the hereditary baseline now replace those case-specific inductions.
